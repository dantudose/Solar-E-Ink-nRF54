#!/usr/bin/env python3
"""Replace the Solar E-Ink board's bootloader over its USB-C port, without a J-Link.

    update_bootloader.py [--port /dev/cu.usbserial-XXX] [--check] [--new-key]

It installs the bootloader_update program as the application (through the bootloader that is on the
board), lets it change the bootloader, checks the result and measures how fast the bootloader starts
before and after. The application has to be installed again afterwards (build.sh <app> usb).

Only the case "the new bootloader differs from the installed one inside one 16-byte flash line, plus
the blank space past the end of either one's contents" is automated: the blank space nothing refers to
is written first, then the line in one write, so the board holds a complete bootloader at every moment.
With --check the script stops before that change (everything up to and including the rehearsal on a
copy).

--new-key: the new bootloader trusts a different signing key (mcuboot_new.bin in images.txt). The update
program is signed with the old key, so after the change the board no longer starts it: the script checks
that, and that the new bootloader answers over USB, and stops. Then install an application signed with
the new key (build.sh signs with ~/.solar-eink-keys/signing-key.pem): build.sh clock usb.

Keep the USB cable plugged in while it runs.
"""
import argparse, glob, os, subprocess, sys, time, zlib

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import usb_flash as u

APP = os.path.join(HERE, '..', 'bootloader_update')


def read_lines(p, seconds, until=None):
    """Collect text lines for `seconds`, or until one starts with one of the words in `until`."""
    end, text, lines = time.time() + seconds, b'', []
    while time.time() < end:
        p.read_some(0.1)
        text += p.buf; p.buf = b''
        while b'\n' in text:
            line, text = text.split(b'\n', 1)
            line = line.decode('ascii', 'replace').strip()
            if line:
                lines.append(line)
                if until and line.split(' ')[0] in until:
                    return lines
    return lines


def status(p, wait=2.5, ask=True):
    if ask:
        p.flush_input(); p.write(b's\n')
    for line in read_lines(p, wait, until=('BLUPD',)):
        if line.startswith('BLUPD'):
            return dict(kv.split('=', 1) for kv in line.split(' ')[2:] if '=' in kv)
    return None


def command(p, name, wait=20):
    p.flush_input(); p.write(name.encode() + b'\n')
    lines = read_lines(p, wait, until=('OK', 'ERR'))
    for line in lines:
        print('    ' + line)
    last = lines[-1] if lines else ''
    if not last.startswith('OK ' + name):
        sys.exit('step "%s" failed: nothing was changed after this point' % name)


def recovery_start_ms(p, tries=3):
    """Reset with BOOT held low; time from releasing reset to the bootloader's first answer.

    The request is one that the bootloader answers at once ("console echo control"). The image list,
    which usb_flash.py uses, is answered only after the installed image has been checked, and that
    takes longer the bigger the image is.
    """
    smp, out = u.Smp(p), []
    for _ in range(tries):
        p.flush_input()
        p.lines(dtr=False, rts=True); time.sleep(0.12)
        p.lines(dtr=True, rts=False)
        t0, got = time.time(), None
        while time.time() - t0 < 2.5 and got is None:
            try:
                smp.request(2, 0, 1, u.cbor_encode({}), timeout=0.02)
                got = (time.time() - t0) * 1000
            except TimeoutError:
                pass
        p.lines(dtr=False, rts=False); time.sleep(0.3)
        out.append(got)
    return out


def back_to_updater(p):
    u.hard_reset(p)
    st = status(p, wait=4, ask=False) or status(p)
    if st is None:
        sys.exit('the board does not come back after a reset')
    return st


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--port')
    ap.add_argument('--check', action='store_true', help='stop before the bootloader is changed')
    ap.add_argument('--new-key', action='store_true', help='the new bootloader trusts a different signing key')
    a = ap.parse_args()
    if not a.port:
        ports = sorted(glob.glob('/dev/cu.usbserial-*') + glob.glob('/dev/cu.SLAB_USBtoUART*'))
        if len(ports) != 1:
            sys.exit('found %d USB serial ports %s: pass --port' % (len(ports), ports))
        a.port = ports[0]
    new = open(os.path.join(APP, 'mcuboot_new.bin'), 'rb').read()
    new_crc = '%08x' % zlib.crc32(new + b'\xff' * (0x10000 - len(new)))

    p = u.Port(a.port)
    st = status(p, wait=1.5)
    if st is None:
        print('installing the update program through the present bootloader')
        os.close(p.fd)
        r = subprocess.run([sys.executable, os.path.join(HERE, 'usb_flash.py'),
                            os.path.join(APP, 'bootloader_update.signed.bin'), '--port', a.port, '--monitor', '0'])
        if r.returncode:
            sys.exit('could not install the update program')
        p = u.Port(a.port)
        st = status(p, wait=4, ask=False) or status(p)
        if st is None:
            sys.exit('the update program does not answer')
    print('update program answers: installed bootloader crc %s, new one %s, %s byte(s) differ (0x%s to 0x%s), USB %s'
          % (st['partition_crc'], st['new_crc'], st['diff'], st['first'], st['last'], st['usb']))
    if st['new_crc'] != new_crc:
        sys.exit('the update program was built with a different bootloader (%s) than mcuboot_new.bin (%s)'
                 % (st['new_crc'], new_crc))
    if st['usb'] != '1':
        sys.exit('the board does not see USB power')

    if st['diff'] == '0':
        print('the bootloader is already the new one')
    elif int(st['first'], 16) < 16:
        sys.exit('the vector table differs: this needs the staged update, which this script does not automate')
    else:
        before = recovery_start_ms(p)
        print('bootloader start (reset to first answer), before: ' + ', '.join('%.0f ms' % t if t else 'no answer' for t in before))
        st = back_to_updater(p)
        for step in ('probe', 'backup', 'rehearse'):
            print('  ' + step); command(p, step)
        if a.check:
            print('--check: stopped before the change')
            return
        print('  patch'); command(p, 'patch')
        if a.new_key:
            print('  wipe (the backup: the update program cannot start any more to use it)'); command(p, 'wipe')
            u.hard_reset(p)
            if status(p, wait=4, ask=False) or status(p):
                sys.exit('the update program still starts: the new bootloader accepts the old key')
            print('reset: the new bootloader refuses the update program, which is signed with the old key')
            after = recovery_start_ms(p)
            if not all(after):
                sys.exit('the new bootloader does not answer in USB recovery')
            print('bootloader start (reset to first answer), after: ' + ', '.join('%.0f ms' % t for t in after))
            print('done. Install the application signed with the new key: ./build.sh clock usb')
            return

    st = back_to_updater(p)                 # a real reset: the board now starts through the new bootloader
    if st['diff'] != '0' or st['partition_crc'] != new_crc:
        sys.exit('after the reset the bootloader partition is not the new bootloader: %s' % st)
    print('reset: the board starts through the new bootloader; all 64 KB match (crc %s)' % st['partition_crc'])
    after = recovery_start_ms(p)
    if not all(after):
        sys.exit('the new bootloader does not answer in USB recovery')
    print('bootloader start (reset to first answer), after: ' + ', '.join('%.0f ms' % t for t in after))
    st = back_to_updater(p)
    if st['backup'] == 'ok':
        print('  wipe'); command(p, 'wipe')
    print('done. Install the application again: ./build.sh clock usb')


if __name__ == '__main__':
    main()
