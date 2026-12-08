#!/bin/sh
# Refuses to build voice/video calls against a vendored tgcalls that still has
# the MediaState out-of-bounds read fixed upstream in tgcalls a6ea40e ("Fix
# camera rotation", April 2026). The old parser reads the video rotation through
# the "videoState" iterator, which points past the end of the JSON map when a
# peer leaves that field out; a crafted call can use that to read memory it
# shouldn't (the Telegram for Android call RCE disclosed by NebuSec, fixed there
# in 12.10.4). GTgram registers the v2 instances that use this parser.
#
# Fix: patch -d vendor/tgcalls -p1 < patches/tgcalls/0001-Fix-camera-rotation.patch
#
# Usage: check-tgcalls.sh <path to vendor/tgcalls>
dir="$1"
status=0
for f in "$dir/tgcalls/v2/Signaling.cpp" "$dir/tgcalls/v2_4_0_0/Signaling_4_0_0.cpp"; do
    [ -f "$f" ] || continue
    if grep -q -F 'videoState->second.int_value() ==' "$f"; then
        echo "UNPATCHED: $f still has the MediaState videoRotation bug" >&2
        status=1
    fi
done
exit $status
