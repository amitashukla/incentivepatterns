#!/bin/bash
set -e  # Exit on any error

echo "🔍 Downloading and installing Quarto..."
curl -LO https://quarto.org/download/latest/quarto-linux-amd64.tar.gz

echo "📦 Extracting Quarto..."
mkdir -p quarto
tar -xzf quarto-linux-amd64.tar.gz -C quarto --strip-components=1

echo "🔧 Setting up PATH..."
export PATH=$PWD/quarto/bin:$PATH

echo "✅ Verifying Quarto installation..."
quarto --version

echo "🏗️  Building Quarto book..."
quarto render

echo "🎉 Build completed successfully!" 