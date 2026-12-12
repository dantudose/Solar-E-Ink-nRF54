#!/bin/zsh
# Bring-up test firmware. See ../build.sh:  ./build.sh [usb|jlink]
exec "${0:A:h}/../build.sh" uart_test "$@"
