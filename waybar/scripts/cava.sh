#!/usr/bin/env bash
conf=$(mktemp)
cat > "$conf" <<CFG
[general]
bars = 12
framerate = 30
[input]
method = pipewire
source = auto
[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 7
bar_delimiter = 59
CFG
trap 'rm -f "$conf"; kill 0' EXIT
cava -p "$conf" | sed -u 's/;//g;s/0/▁/g;s/1/▂/g;s/2/▃/g;s/3/▄/g;s/4/▅/g;s/5/▆/g;s/6/▇/g;s/7/█/g'
