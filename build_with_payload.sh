#!/bin/bash
#
# Copyright (c) 2025 DefKorns
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.

#!/bin/bash
PAYLOAD_TYPE="poops"
prompt_iso() {
  echo
  read -rp "Do you want to build the ISO now? [y/N]: " BUILD_ISO
  if [[ "$BUILD_ISO" =~ ^[Yy]$ ]]; then
    make iso
  else
    echo "ISO build skipped."
  fi
}

make_clean() {
  make clean PAYLOAD_TYPE="$PAYLOAD_TYPE"
}

make_payload() {
    if [ -d "discdir" ]; then
      echo "discdir exists, running make distclean..."
      make_clean
    fi
    make build PAYLOAD_TYPE="$PAYLOAD_TYPE"
}

echo "Select payload type (default: poops in 5s):"
echo "1) poops (default)"
echo "2) lapse"
echo "3) Build ISO"
echo "4) exit"
read -rt 5 -p "Enter number [1-4]: " PAYLOAD_NUM
PAYLOAD_NUM=${PAYLOAD_NUM:-1}
case "$PAYLOAD_NUM" in
  1)
    echo "Building poops payload..."
    make_payload
    prompt_iso
    ;;
  2)
  PAYLOAD_TYPE="lapse"
    echo "Building lapse payload..."
    make_payload
    prompt_iso
    ;;
  3)
    make iso
    make_clean
    ;;
  4)
    echo "Exiting."
    exit 0
    ;;
  *)
    echo "Invalid selection: $PAYLOAD_NUM"
    exit 1
    ;;
esac
