#!/bin/bash
#
# Simple command-line QR code utility for MacOS.

# Generate QR code from given text and display it in terminal.
# This function takes text as an argument.
# Requires qrencode, ImageMagick, and viu.
qrshow() {
  local image=$(qrencode -s 1 -o - "${@}")
  local width=$(identify -format "%w" - <<< "${image}")
  viu -bw ${width} - <<< "${image}"
}

# Capture QR code from camera and display it in terminal.
# Requires ffmpeg and zbar.
qrcat() {
  ffmpeg -loglevel warning -f avfoundation -r 30.000030 -i default -frames:v 1 -f apng - \
    | zbarimg --raw -
}

# Capture QR code from camera and open using the default application.
# Requires ffmpeg and zbar.
qropen() {
  qrcat | while read line; do
    echo "Opening ${line}"
    open ${line}
  done
}

