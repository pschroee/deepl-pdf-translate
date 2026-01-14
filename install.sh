#!/bin/bash
set -e

echo "Installing deepl-pdf..."

# Check if uv is installed
if ! command -v uv &> /dev/null; then
    echo "UV not found. Installing UV..."
    curl -LsSf https://astral.sh/uv/install.sh | sh

    # Source the env to get uv in PATH
    source "$HOME/.local/bin/env" 2>/dev/null || true
fi

# Install the tool globally
echo "Installing deepl-pdf with uv tool..."
uv tool install .

# Check if ~/.local/bin is in PATH
if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    echo ""
    echo "⚠️  ~/.local/bin is not in your PATH."
    echo "   Add this to your shell config (.zshrc, .bashrc, etc.):"
    echo ""
    echo '   export PATH="$HOME/.local/bin:$PATH"'
    echo ""
    echo "   Then restart your shell or run: source ~/.zshrc"
else
    echo ""
    echo "✓ deepl-pdf installed successfully!"
    echo "  Run 'deepl-pdf --help' to get started."
fi
