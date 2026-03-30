#!/bin/bash

# Clone NoneBot2 documentation only using sparse checkout
# This script ONLY downloads the website/docs directory

REPO_URL="https://github.com/nonebot/nonebot2.git"
TARGET_DIR="nonebot2"
DOCS_PATH="website/docs"

echo "🚀 Cloning NoneBot2 repository (docs only)..."

# Partial clone without blobs and without checkout
git clone --filter=blob:none --no-checkout "$REPO_URL" "$TARGET_DIR"

# Enter the repository directory
cd "$TARGET_DIR" || exit 1

# Enable sparse checkout
git config core.sparseCheckout true

# Create sparse-checkout file with patterns (non-cone mode pattern)
# This explicitly includes only website/docs/**
mkdir -p .git/info
echo "/$DOCS_PATH/" > .git/info/sparse-checkout

# Checkout the files
git checkout

echo "✅ Done! Documentation is available in: $TARGET_DIR/$DOCS_PATH"
