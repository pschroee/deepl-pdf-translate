#!/bin/bash
set -e

echo "Installing deepl-pdf..."
echo ""

# Check if uv is installed
if ! command -v uv &> /dev/null; then
    echo "UV not found. Installing UV..."
    curl -LsSf https://astral.sh/uv/install.sh | sh

    # Source the env to get uv in PATH
    source "$HOME/.local/bin/env" 2>/dev/null || true
fi

# Install the tool globally
echo "Installing deepl-pdf with uv tool..."
uv tool install . --force

# Check if ~/.local/bin is in PATH
if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    echo ""
    echo "⚠️  ~/.local/bin is not in your PATH."
    echo "   Add this to your shell config (.zshrc, .bashrc, etc.):"
    echo ""
    echo '   export PATH="$HOME/.local/bin:$PATH"'
fi

echo ""
echo "✓ deepl-pdf installed successfully!"
echo ""

# Detect shell config file
detect_shell_config() {
    if [[ -n "$ZSH_VERSION" ]] || [[ "$SHELL" == *"zsh"* ]]; then
        echo "$HOME/.zshrc"
    elif [[ -n "$BASH_VERSION" ]] || [[ "$SHELL" == *"bash"* ]]; then
        if [[ -f "$HOME/.bash_profile" ]]; then
            echo "$HOME/.bash_profile"
        else
            echo "$HOME/.bashrc"
        fi
    else
        echo "$HOME/.profile"
    fi
}

SHELL_CONFIG=$(detect_shell_config)

# Ask about API configuration
echo "Would you like to configure your DeepL API key now? (y/n)"
read -r CONFIGURE_API

if [[ "$CONFIGURE_API" =~ ^[Yy]$ ]]; then
    echo ""
    echo "Which DeepL API plan do you have?"
    echo "  1) Free API (default)"
    echo "  2) Pro API"
    read -r -p "Enter choice [1]: " API_PLAN
    API_PLAN=${API_PLAN:-1}

    if [[ "$API_PLAN" == "2" ]]; then
        BASE_URL="https://api.deepl.com"
    else
        BASE_URL="https://api-free.deepl.com"
    fi

    echo ""
    read -r -p "Enter your DeepL API key: " API_KEY

    if [[ -n "$API_KEY" ]]; then
        echo ""
        echo "Adding configuration to $SHELL_CONFIG..."

        # Check if already configured
        if grep -q "DEEPL_AUTH_KEY" "$SHELL_CONFIG" 2>/dev/null; then
            echo "⚠️  DEEPL_AUTH_KEY already exists in $SHELL_CONFIG"
            echo "   Please update it manually if needed."
        else
            {
                echo ""
                echo "# DeepL PDF Translator"
                echo "export DEEPL_AUTH_KEY=\"$API_KEY\""
                if [[ "$API_PLAN" == "2" ]]; then
                    echo "export DEEPL_BASE_URL=\"$BASE_URL\""
                fi
            } >> "$SHELL_CONFIG"

            echo "✓ Configuration added to $SHELL_CONFIG"
            echo ""
            echo "Run this to apply changes:"
            echo "  source $SHELL_CONFIG"
        fi
    fi
fi

echo ""
echo "Setup complete! Run 'deepl-pdf --help' to get started."
