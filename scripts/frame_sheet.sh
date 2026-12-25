#!/bin/sh
# Makes one picture with 4 frames a second of a video, so Claude can check it. Usage: frame_sheet.sh video.mp4 [sheet.jpg]
set -eu
[ -f "${1:-}" ] || { echo "usage: frame_sheet.sh video.mp4 [sheet.jpg]" >&2; exit 1; }
command -v ffmpeg >/dev/null || { echo "ffmpeg is not installed" >&2; exit 1; }
out="${2:-${1%.*}-sheet.jpg}"
d=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$1")
rows=$(awk -v d="$d" 'BEGIN{n=int(d*4+.999);r=int((n+5)/6);if(r<1)r=1;print r}')
ffmpeg -v error -y -i "$1" -vf "fps=4,scale=320:-2,tile=6x$rows:padding=4" -frames:v 1 -q:v 3 "$out"
echo "$out (left to right, one frame every 0.25 s)"
ffprobe -v error -select_streams a -show_entries stream=codec_name -of csv=p=0 "$1" | grep -q . && echo "sound: yes" || echo "sound: none"
