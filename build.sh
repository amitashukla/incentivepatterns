#!/bin/bash
set -e  # Exit on any error

QUARTO_VERSION="1.5.57"

echo "🔍 Downloading Quarto $QUARTO_VERSION..."
curl -LO "https://github.com/quarto-dev/quarto-cli/releases/download/v$QUARTO_VERSION/quarto-$QUARTO_VERSION-linux-amd64.tar.gz"

echo "📦 Extracting Quarto..."
mkdir -p quarto
tar -xzf "quarto-$QUARTO_VERSION-linux-amd64.tar.gz" -C quarto --strip-components=1

echo "🔧 Setting up PATH..."
export PATH=$PWD/quarto/bin:$PATH

echo "✅ Verifying Quarto installation..."
quarto --version

echo "🏗️  Building Quarto book (HTML only for web deployment)..."
quarto render --to html

echo "🎉 Build completed successfully!" 