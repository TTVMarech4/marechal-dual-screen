#!/usr/bin/env bash
# MDS — Marechal Dual Screen v1.0.1 — Official 1-Click Binary Installer
# Copyright (c) 2026 Marechal Dual Screen. All Rights Reserved.
# Proprietary Closed-Source Software.
set -euo pipefail

REPO="TTVMarech4/marechal-dual-screen"
VERSION="1.0.1"
ARCHIVE="mds-v${VERSION}-linux-x86_64.tar.gz"
BASE_URL="https://github.com/${REPO}/releases/download/v${VERSION}"

echo "=== MDS — Marechal Dual Screen v${VERSION} (Proprietary Closed-Source) ==="
echo "Baixando pacote binário oficial de ${REPO}..."

TMP_DIR="$(mktemp -d -t mds-install-XXXXXX)"
trap 'rm -rf "$TMP_DIR"' EXIT

if command -v curl >/dev/null 2>&1; then
    curl -fsSL "${BASE_URL}/${ARCHIVE}" -o "${TMP_DIR}/${ARCHIVE}"
    curl -fsSL "${BASE_URL}/SHA256SUMS.txt" -o "${TMP_DIR}/SHA256SUMS.txt"
elif command -v wget >/dev/null 2>&1; then
    wget -qO "${TMP_DIR}/${ARCHIVE}" "${BASE_URL}/${ARCHIVE}"
    wget -qO "${TMP_DIR}/SHA256SUMS.txt" "${BASE_URL}/SHA256SUMS.txt"
else
    echo "[ERRO] Instale 'curl' ou 'wget' para baixar o MDS." >&2
    exit 1
fi

echo "Verificando integridade SHA-256..."
(
    cd "$TMP_DIR"
    grep " ${ARCHIVE}$" SHA256SUMS.txt | sha256sum -c -
)

tar -xzf "${TMP_DIR}/${ARCHIVE}" -C "$TMP_DIR"
bash "${TMP_DIR}/mds-v${VERSION}-linux-x86_64/install.sh"
