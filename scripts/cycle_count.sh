#!/usr/bin/env sh
set -eu
url="${1:?missing url}"
curl -fsSL "$url" | awk '
/TXT/ && /cycles=/ {
    total++; match($0, /cycles=([0-9]+)/, m); if (m[1] + 0 >= 500) high++
}
END { printf "records=%d high_cycles=%d\n", total + 0, high + 0 }
'