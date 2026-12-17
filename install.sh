#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://raw.githubusercontent.com/Mahan-pourkami/mktree/main/bin/mktree"
INSTALL_DIR="${HOME}/.local/bin"
TARGET="${INSTALL_DIR}/mktree"

mkdir -p "$INSTALL_DIR"

echo "Downloading mktree..."
if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$REPO_URL" -o "$TARGET"
elif command -v wget >/dev/null 2>&1; then
    wget -qO "$TARGET" "$REPO_URL"
else
    echo "Error: curl or wget is required to install mktree." >&2
    exit 1
fi

chmod +x "$TARGET"
echo "Installed mktree to $TARGET"

if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo ""
    echo "Warning: $INSTALL_DIR is not in your PATH."
    echo "Add the following line to your ~/.bashrc or ~/.zshrc:"
    echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
fi
