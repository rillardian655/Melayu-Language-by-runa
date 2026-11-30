#!/usr/bin/env bash
set -euo pipefail

echo "=========================================================="
echo "  Pemasang Rasmi Bahasa Pemrograman MELAYU (v1.0.0)"
echo "=========================================================="

if ! command -v cargo >/dev/null 2>&1; then
  echo "Ralat: Rust/Cargo tidak ditemui. Pasang melalui https://rustup.rs/ terlebih dahulu."
  exit 1
fi

echo "[1/3] Membina binari release (cargo build --release)..."
cargo build --release

BIN_SRC="target/release/melayu"
if [ ! -f "$BIN_SRC" ]; then
  echo "Ralat: Binari '$BIN_SRC' tidak ditemui selepas kompilasi."
  exit 1
fi

DEST_DIR="${MELAYU_INSTALL_DIR:-$HOME/.local/bin}"
mkdir -p "$DEST_DIR"

echo "[2/3] Memasang ke '$DEST_DIR/melayu'..."
cp "$BIN_SRC" "$DEST_DIR/melayu"
chmod +x "$DEST_DIR/melayu"

echo "[3/3] Selesai!"
"$DEST_DIR/melayu" versi

case ":$PATH:" in
  *":$DEST_DIR:"*) ;;
  *)
    echo ""
    echo "Nota: Tambahkan '$DEST_DIR' ke PATH anda jika perintah 'melayu' belum dikenali:"
    echo "  export PATH=\"$DEST_DIR:\$PATH\""
    ;;
esac

