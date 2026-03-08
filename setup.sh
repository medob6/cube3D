#!/bin/bash
set -e

# Set your target directories
OPENSSL_DIR="$HOME/goinfre/openssl"
FFMPEG_DIR="$HOME/goinfre/ffmpeg_build"

mkdir -p "$OPENSSL_DIR" "$FFMPEG_DIR"

# Versions
OPENSSL_VERSION="1.1.1w"
FFMPEG_VERSION="6.1.1"

# Clean old sources
rm -rf /tmp/ffmpeg_build
mkdir /tmp/ffmpeg_build
cd /tmp/ffmpeg_build

echo "==> Downloading and building OpenSSL..."
curl -LO https://www.openssl.org/source/openssl-$OPENSSL_VERSION.tar.gz
tar xzf openssl-$OPENSSL_VERSION.tar.gz
cd openssl-$OPENSSL_VERSION

./Configure linux-x86_64 --prefix=$OPENSSL_DIR no-shared no-tests
make -j$(nproc)
make install_sw  # installs headers, libs, and pkgconfig

# Export pkg-config path
export PKG_CONFIG_PATH="$OPENSSL_DIR/lib/pkgconfig"
export LD_LIBRARY_PATH="$OPENSSL_DIR/lib:$LD_LIBRARY_PATH"

cd /tmp/ffmpeg_build

echo "==> Downloading and building FFmpeg..."
curl -LO https://ffmpeg.org/releases/ffmpeg-$FFMPEG_VERSION.tar.gz
tar xzf ffmpeg-$FFMPEG_VERSION.tar.gz
cd ffmpeg-$FFMPEG_VERSION

./configure \
  --prefix="$FFMPEG_DIR" \
  --pkg-config-flags="--static" \
  --extra-cflags="-I$OPENSSL_DIR/include" \
  --extra-ldflags="-L$OPENSSL_DIR/lib" \
  --extra-libs="-lpthread -lm" \
  --enable-openssl \
  --enable-nonfree \
  --enable-gpl \
  --disable-debug \
  --disable-doc \
  --enable-static \
  --disable-shared \
  --disable-programs \
  --enable-shared

make -j$(nproc)
make install

echo "✅ Done! FFmpeg and OpenSSL installed."
echo ""
echo "==> Adding LD_LIBRARY_PATH to shell configuration..."

# Detect shell
SHELL_RC=""
if [ -n "$ZSH_VERSION" ] || [ -f "$HOME/.zshrc" ]; then
    SHELL_RC="$HOME/.zshrc"
elif [ -n "$BASH_VERSION" ] || [ -f "$HOME/.bashrc" ]; then
    SHELL_RC="$HOME/.bashrc"
fi

if [ -n "$SHELL_RC" ]; then
    # Check if the line already exists
    if ! grep -q "export LD_LIBRARY_PATH=\$HOME/goinfre/ffmpeg_build/lib" "$SHELL_RC"; then
        echo "" >> "$SHELL_RC"
        echo "# FFmpeg library path" >> "$SHELL_RC"
        echo "export LD_LIBRARY_PATH=\$HOME/goinfre/ffmpeg_build/lib:\$LD_LIBRARY_PATH" >> "$SHELL_RC"
        echo "✅ Added LD_LIBRARY_PATH to $SHELL_RC"
    else
        echo "⚠️  LD_LIBRARY_PATH already exists in $SHELL_RC"
    fi
    
    echo ""
    echo "🔄 Please run one of the following to apply changes:"
    echo "   source $SHELL_RC"
    echo "   OR restart your terminal"
else
    echo "⚠️  Could not detect shell config file (.zshrc or .bashrc)"
    echo "Please manually add the following line to your shell config:"
    echo "   export LD_LIBRARY_PATH=\$HOME/goinfre/ffmpeg_build/lib:\$LD_LIBRARY_PATH"
fi

echo ""
echo "📝 You can also run this now to use immediately:"
echo "   export LD_LIBRARY_PATH=\$HOME/goinfre/ffmpeg_build/lib:\$LD_LIBRARY_PATH"

