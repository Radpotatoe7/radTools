#!/usr/bin/env bash
set -euo pipefail

WORDLIST_BASE="$HOME/radTools/wordlists"
MODE="dir"
URL=""
EXT=""
THREADS=40

usage() {
    echo "Usage: $(basename "$0") -u <url> [-m dir|files|vhost|api] [-x ext1,ext2] [-t threads]"
    echo "Example: $(basename "$0") -u http://10.10.10.10 -m dir -x php,txt,bak"
    exit 1
}

while getopts "u:m:x:t:h" opt; do
    case "$opt" in
        u) URL="$OPTARG" ;;
        m) MODE="$OPTARG" ;;
        x) EXT="$OPTARG" ;;
        t) THREADS="$OPTARG" ;;
        *) usage ;;
    esac
done

[[ -z "$URL" ]] && usage

WL_DIR="$WORDLIST_BASE/$MODE"
if [[ ! -d "$WL_DIR" ]]; then
    echo "Error: Wordlist directory '$WL_DIR' not found."
    exit 1
fi

shopt -s nullglob
WORDLISTS=("$WL_DIR"/*.txt)
if [[ ${#WORDLISTS[@]} -eq 0 ]]; then
    echo "Error: No .txt wordlists found in '$WL_DIR'."
    exit 1
fi

EXT_ARGS=()
[[ -n "$EXT" ]] && EXT_ARGS=(-x "$EXT")

GOBUSTER_SUBCMD="dir"
EXTRA_ARGS=()
if [[ "$MODE" == "vhost" ]]; then
    GOBUSTER_SUBCMD="vhost"
    EXTRA_ARGS=(--append-domain)
fi

for wl in "${WORDLISTS[@]}"; do
    name="$(basename "$wl" .txt)"
    out_file="gobuster-${MODE}-${name}.txt"
    echo "==> [$MODE] Running $name against $URL"
    gobuster "$GOBUSTER_SUBCMD" -u "$URL" -w "$wl" "${EXT_ARGS[@]}" "${EXTRA_ARGS[@]}" -t "$THREADS" -o "$out_file"
done
