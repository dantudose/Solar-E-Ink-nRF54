#!/usr/bin/env python3
"""Update the Solar E-Ink board's firmware over its USB-C port (CP2102N), no J-Link.

    usb_flash.py app.signed.bin [--port /dev/cu.usbserial-XXX] [--manual] [--monitor SECONDS] [--set-time]

How it works: the CP2102N's DTR / RTS lines reset the nRF54L15 with BOOT (P0.02) held low, MCUboot
then stays in serial recovery and takes the image with the MCUmgr (SMP) protocol on the console UART.
With --manual the DTR / RTS sequence is skipped: hold BOOT, tap RESET, release BOOT, then run this.
Only the Python standard library is used. Close any terminal program on the port first.
"""
import argparse, base64, fcntl, glob, os, select, struct, sys, termios, time

CHUNK = 256                     # image bytes per request (MCUboot's receive buffer is 1024 bytes)


def crc16(data, crc=0):         # CRC-16/XMODEM
    for b in data:
        crc ^= b << 8
        for _ in range(8):
            crc = ((crc << 1) ^ 0x1021) & 0xFFFF if crc & 0x8000 else (crc << 1) & 0xFFFF
    return crc


# ---- minimal CBOR (maps with text keys; unsigned ints, byte strings, text strings, arrays) ----
def _head(major, n):
    if n < 24:
        return bytes([major << 5 | n])
    if n < 0x100:
        return bytes([major << 5 | 24, n])
    if n < 0x10000:
        return bytes([major << 5 | 25]) + struct.pack('>H', n)
    return bytes([major << 5 | 26]) + struct.pack('>I', n)


def cbor_encode(d):
    out = _head(5, len(d))
    for k, v in d.items():
        out += _head(3, len(k)) + k.encode()
        out += _head(2, len(v)) + v if isinstance(v, (bytes, bytearray)) else _head(0, v)
    return out


def cbor_decode(buf, i=0):
    ib = buf[i]; major, info = ib >> 5, ib & 31; i += 1
    if info < 24:
        n = info
    elif info in (24, 25, 26, 27):
        size = 1 << (info - 24); n = int.from_bytes(buf[i:i + size], 'big'); i += size
    elif info == 31:
        n = None                                    # indefinite length
    else:
        raise ValueError('bad CBOR')
    if major == 0:
        return n, i
    if major == 1:
        return -1 - n, i
    if major in (2, 3):
        v = bytes(buf[i:i + n]); i += n
        return (v.decode('utf-8', 'replace') if major == 3 else v), i
    if major in (4, 5):
        items = []
        while n is None or len(items) < (n if major == 4 else 2 * n):
            if n is None and buf[i] == 0xFF:
                i += 1; break
            v, i = cbor_decode(buf, i); items.append(v)
        return (items if major == 4 else dict(zip(items[0::2], items[1::2]))), i
    if major == 7:
        return {20: False, 21: True, 22: None}.get(info, n), i
    raise ValueError('unsupported CBOR')


class Port:
    def __init__(self, path):
        self.fd = os.open(path, os.O_RDWR | os.O_NOCTTY | os.O_NONBLOCK)
        a = termios.tcgetattr(self.fd)
        a[0] = a[1] = a[3] = 0                                      # raw
        a[2] = termios.CS8 | termios.CREAD | termios.CLOCAL         # 8N1, no flow control, no hang-up on close
        a[4] = a[5] = termios.B115200
        termios.tcsetattr(self.fd, termios.TCSANOW, a)
        self.buf = b''

    def lines(self, dtr, rts):
        """True = asserted = pin LOW. Both lines change in one request."""
        m = struct.unpack('I', fcntl.ioctl(self.fd, termios.TIOCMGET, struct.pack('I', 0)))[0]
        m &= ~(termios.TIOCM_DTR | termios.TIOCM_RTS)
        m |= (termios.TIOCM_DTR if dtr else 0) | (termios.TIOCM_RTS if rts else 0)
        fcntl.ioctl(self.fd, termios.TIOCMSET, struct.pack('I', m))

    def write(self, data):
        while data:
            _, w, _ = select.select([], [self.fd], [], 2.0)
            if not w:
                raise TimeoutError('serial write timed out')
            data = data[os.write(self.fd, data):]

    def read_some(self, timeout):
        r, _, _ = select.select([self.fd], [], [], timeout)
        if r:
            try:
                self.buf += os.read(self.fd, 4096)
            except BlockingIOError:
                pass

    def readline(self, deadline):
        while b'\n' not in self.buf:
            left = deadline - time.time()
            if left <= 0:
                raise TimeoutError('no answer from the bootloader')
            self.read_some(min(left, 0.2))
        line, self.buf = self.buf.split(b'\n', 1)
        return line.rstrip(b'\r')

    def flush_input(self):
        self.read_some(0.05); self.buf = b''


def enter_bootloader(p):
    """Q4: DTR high + RTS low pulls NRESET low. Q5: RTS high + DTR low pulls BOOT low."""
    p.lines(dtr=False, rts=True)        # reset
    time.sleep(0.1)
    p.lines(dtr=True, rts=False)        # release reset with BOOT held low (reset rises slowly: 1 uF on NRESET)
    time.sleep(0.6)                     # MCUboot reads BOOT right after it starts
    p.lines(dtr=False, rts=False)       # release BOOT; both lines idle


def hard_reset(p):
    p.lines(dtr=False, rts=True)
    time.sleep(0.1)
    p.lines(dtr=False, rts=False)


class Smp:
    def __init__(self, port):
        self.p, self.seq = port, 0

    def request(self, op, group, cmd, payload, timeout=5.0):
        self.seq = (self.seq + 1) & 0xFF
        body = struct.pack('>BBHHBB', op, 0, len(payload), group, self.seq, cmd) + payload
        pkt = struct.pack('>H', len(body) + 2) + body + struct.pack('>H', crc16(body))
        out = b''
        for i in range(0, len(pkt), 93):             # 93 bytes -> 124 base64 characters -> 127-byte frames
            out += (b'\x06\x09' if i == 0 else b'\x04\x14') + base64.b64encode(pkt[i:i + 93]) + b'\n'
        self.p.write(out)
        deadline, data = time.time() + timeout, b''
        while True:
            line = self.p.readline(deadline)
            if line.startswith(b'\x06\x09'):
                data = base64.b64decode(line[2:])
            elif line.startswith(b'\x04\x14') and data:
                data += base64.b64decode(line[2:])
            else:
                continue                             # not a protocol frame (e.g. text from the application)
            if len(data) >= 2 and len(data) - 2 >= struct.unpack('>H', data[:2])[0]:
                n = struct.unpack('>H', data[:2])[0]
                body, crc = data[2:n], data[n:n + 2]
                if crc16(body) != struct.unpack('>H', crc)[0]:
                    raise IOError('bad CRC in the bootloader answer')
                if body[6] != self.seq:
                    data = b''; continue             # stale answer
                return cbor_decode(body[8:])[0] if len(body) > 8 else {}


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('image', help='signed application image (…signed.bin)')
    ap.add_argument('--port')
    ap.add_argument('--manual', action='store_true', help='board is already in the bootloader (BOOT + RESET by hand)')
    ap.add_argument('--monitor', type=float, default=4.0, help='seconds of serial output to show after the update')
    ap.add_argument('--set-time', action='store_true',
                    help="after the update, set the device's clock from this computer (clock firmware: T<unix seconds>)")
    a = ap.parse_args()
    if not a.port:
        ports = sorted(glob.glob('/dev/cu.usbserial-*') + glob.glob('/dev/cu.SLAB_USBtoUART*'))
        if len(ports) != 1:
            sys.exit('found %d USB serial ports %s: pass --port' % (len(ports), ports))
        a.port = ports[0]
    image = open(a.image, 'rb').read()
    if image[:4] != bytes.fromhex('3db8f396'):
        sys.exit('%s is not an MCUboot image (use the .signed.bin file)' % a.image)

    p = Port(a.port); smp = Smp(p)
    for attempt in range(3):
        if not a.manual:
            enter_bootloader(p)
        p.flush_input()
        try:
            state = smp.request(0, 1, 0, cbor_encode({}), timeout=2.0)       # image list = "are you there?"
            break
        except TimeoutError:
            if attempt == 2:
                sys.exit('the bootloader does not answer on %s' % a.port)
    print('bootloader on %s; installed: %s' % (a.port, ', '.join(
        'slot %s v%s' % (i.get('slot'), i.get('version')) for i in state.get('images', [])) or 'nothing'))

    t0, off = time.time(), 0
    while off < len(image):
        req = {'data': image[off:off + CHUNK], 'off': off}
        if off == 0:
            req = {'image': 0, 'len': len(image), **req}
        rsp = smp.request(2, 1, 1, cbor_encode(req), timeout=10.0)
        if rsp.get('rc', 0) != 0:
            sys.exit('\nupload refused at offset %d: rc=%s' % (off, rsp.get('rc')))
        off = rsp['off']
        sys.stdout.write('\rupload %3d %%  %d / %d bytes' % (100 * off // len(image), off, len(image))); sys.stdout.flush()
    print('  in %.1f s' % (time.time() - t0))

    try:
        smp.request(2, 0, 5, cbor_encode({}), timeout=2.0)                    # reset into the new firmware
    except TimeoutError:
        hard_reset(p)
    if a.set_time:
        # the clock firmware prints READY once it is idle on USB; then send the time on a whole second
        print('--- board output ---')
        seen, end = b'', time.time() + 25
        while time.time() < end and b'READY' not in seen:
            p.read_some(0.2)
            if p.buf:
                seen += p.buf
                sys.stdout.write(p.buf.decode('ascii', 'replace')); sys.stdout.flush(); p.buf = b''
        if b'READY' in seen:
            time.sleep(1.0 - (time.time() % 1.0))
            p.write(b'T%d\n' % int(round(time.time())))
        else:
            print('\nthe firmware did not report READY: clock not set')
    if a.monitor > 0:
        print('--- board output ---')
        end = time.time() + a.monitor
        while time.time() < end:
            p.read_some(0.2)
            if p.buf:
                sys.stdout.write(p.buf.decode('ascii', 'replace')); sys.stdout.flush(); p.buf = b''
        print('\n--- end ---')


if __name__ == '__main__':
    main()
