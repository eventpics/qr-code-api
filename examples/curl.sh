#!/usr/bin/env sh
# Download QR codes from the EventPics QR code API. No key, no sign-up.
# Encode the link with --data-urlencode so its own ?, & and # stay intact.

# PNG, 1024 x 1024
curl -sG https://event.pics/qr.png --data-urlencode "data=https://example.com/menu?table=4" -o menu.png

# Heart design as SVG for print
curl -sG https://event.pics/qr.svg --data-urlencode "data=https://example.com/wedding" -d design=heart -o wedding.svg

# Round code with a logo in the middle, without the thin outer ring
curl -sG https://event.pics/qr.png --data-urlencode "data=https://example.com" \
  -d design=circle -d ring=0 --data-urlencode "logo=https://event.pics/favicon.png" -o round.png

# Own colour and shapes, transparent background, no border
curl -sG https://event.pics/qr.png --data-urlencode "data=https://example.com" \
  -d fg=1a3c6e -d dots=classy-rounded -d eyes=dot -d bg=transparent -d margin=0 -o custom.png
