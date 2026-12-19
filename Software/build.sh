#!/bin/zsh
# Build a Solar E-Ink application with MCUboot, using nRF Connect SDK v3.0.2 (under /opt/nordic/ncs).
#
#   ./build.sh <app>           build            (app = clock or uart_test)
#   ./build.sh <app> usb       build, then update the application over USB (no J-Link) and set the clock
#   ./build.sh <app> jlink     build, then program bootloader + application through the J-Link
#
# common/ holds what every application shares: the board description (dts/), the DK overlay that
# includes it (boards/), the MCUboot settings (sysbuild*) and the frozen flash layout (pm_static.yml).
# Zephyr cannot build from a path that contains a space ("Solar E-Ink"), so the application and
# common/ are copied to $BUILD_ROOT first. Results are copied back into the application's folder:
#   <app>.signed.bin    application image for USB updates (tools/usb_flash.py)
#   <app>_merged.hex    bootloader + application, for J-Link programming
# Images are signed with the project's key when this computer has it (~/.solar-eink-keys/signing-key.pem,
# never in the repository): boards whose bootloader trusts that key start only images signed with it.
# Without it, MCUboot's public sample key is used. SIGNING_KEY=<file.pem> picks a key, for example the
# sample key (/opt/nordic/ncs/v3.0.2/bootloader/mcuboot/root-ed25519.pem) for boards that still trust it.
set -e
HERE="${0:A:h}"
APP="${1:?usage: build.sh <app> [usb|jlink]}"
[[ -f "$HERE/$APP/CMakeLists.txt" ]] || { echo "no application '$APP' in $HERE"; exit 1; }
NCS=/opt/nordic/ncs/v3.0.2
T=/opt/nordic/ncs/toolchains/ef4fc6722e
BUILD_ROOT="${BUILD_ROOT:-$HOME/.cache/solar_eink_fw}/$APP"
KEY="${SIGNING_KEY:-$HOME/.solar-eink-keys/signing-key.pem}"
if [[ ! -f "$KEY" ]]; then
  [[ -z "$SIGNING_KEY" ]] || { echo "no key file $KEY"; exit 1; }
  KEY="$NCS/bootloader/mcuboot/root-ed25519.pem"
fi
echo "signing with $KEY"
# The version in <app>/VERSION goes into the image header. Passed explicitly: Kconfig is not run again when
# only that file changes, and would keep the previous version.
VERSION_ARG=()
if [[ -f "$HERE/$APP/VERSION" ]]; then
  VERSION=$(awk -F' *= *' '/^VERSION_MAJOR/{a=$2} /^VERSION_MINOR/{b=$2} /^PATCHLEVEL/{c=$2} /^VERSION_TWEAK/{d=$2}
                          END{print a "." b "." c "+" (d == "" ? 0 : d)}' "$HERE/$APP/VERSION")
  VERSION_ARG=(-D${APP}_CONFIG_MCUBOOT_IMGTOOL_SIGN_VERSION=\"$VERSION\")
  echo "version $VERSION"
fi

export PATH="$T/bin:$T/usr/bin:$T/usr/local/bin:$T/opt/bin:$T/opt/nanopb/generator-bin:$T/opt/zephyr-sdk/arm-zephyr-eabi/bin:$PATH"
export ZEPHYR_TOOLCHAIN_VARIANT=zephyr
export ZEPHYR_SDK_INSTALL_DIR="$T/opt/zephyr-sdk"
export ZEPHYR_BASE="$NCS/zephyr"
export GIT_EXEC_PATH="$T/Cellar/git/2.37.3/libexec/git-core"

mkdir -p "$BUILD_ROOT/$APP"
rsync -a --delete --exclude build.sh --exclude '*.hex' --exclude '*.bin' \
      --exclude /dts --exclude /boards --exclude /sysbuild --exclude /sysbuild.conf --exclude /pm_static.yml \
      "$HERE/$APP/" "$BUILD_ROOT/$APP/"
rsync -a --delete "$HERE/common/dts" "$HERE/common/boards" "$HERE/common/sysbuild" "$BUILD_ROOT/$APP/"
rsync -a "$HERE/common/sysbuild.conf" "$HERE/common/pm_static.yml" "$BUILD_ROOT/$APP/"
cmake -GNinja -B "$BUILD_ROOT/build" -S "$ZEPHYR_BASE/share/sysbuild" \
      -DAPP_DIR="$BUILD_ROOT/$APP" -DBOARD=nrf54l15dk/nrf54l15/cpuapp \
      -DSB_CONFIG_BOOT_SIGNATURE_KEY_FILE=\"$KEY\" $VERSION_ARG ${=EXTRA_CMAKE_ARGS}
ninja -C "$BUILD_ROOT/build"
cp "$BUILD_ROOT/build/$APP/zephyr/zephyr.signed.bin" "$HERE/$APP/$APP.signed.bin"
cp "$BUILD_ROOT/build/merged.hex" "$HERE/$APP/${APP}_merged.hex"
echo "built: $HERE/$APP/$APP.signed.bin and ${APP}_merged.hex"

case "$2" in
  usb)
    python3 "$HERE/tools/usb_flash.py" "$HERE/$APP/$APP.signed.bin" --set-time ;;
  jlink)
    nrfutil device program --firmware "$HERE/$APP/${APP}_merged.hex" --options chip_erase_mode=ERASE_ALL,verify=VERIFY_READ
    nrfutil device reset ;;
esac
