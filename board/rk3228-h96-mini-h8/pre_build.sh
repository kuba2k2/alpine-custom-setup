#!/bin/bash
set -e

RKBIN_TEE_FILE="rk3228_tee_ta-51.1.0-333-gc9d95d1.bin"
RKBIN_TEE_URL="https://github.com/ilmich/rkbin/raw/refs/heads/le/rk32/${RKBIN_TEE_FILE}"
RKBIN_TEE_PATH="${BINARIES_DIR}/${RKBIN_TEE_FILE}"

if [ ! -f "${RKBIN_TEE_PATH}" ]; then
	wget -O "${RKBIN_TEE_PATH}" "${RKBIN_TEE_URL}"
fi
