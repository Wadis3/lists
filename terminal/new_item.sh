#!/bin/bash

if [ -z "$1" ]; then
    echo "Ingen kategori eller namn angivet">&2
    exit 1
fi
if [ -z "$2" ]; then
    echo "Ingen kommentar angiven"
    exit 1
fi

local category = "$1"
shift
local info = "$*"


local dir="${XDG_DATA_HOME:-$HOME/.local/share}/snippets"
mkdir -p "$dir"

jq -nc --arg cat "$category" --arg info "$info" '{category:$cat, info:$info}' >> "$dir/data.jsonl"
