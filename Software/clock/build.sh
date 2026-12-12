#!/bin/zsh
# The device's clock firmware. See ../build.sh:  ./build.sh [usb|jlink]
exec "${0:A:h}/../build.sh" clock "$@"
