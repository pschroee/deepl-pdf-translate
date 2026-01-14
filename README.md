# deepl-pdf

CLI tool to translate PDF documents using the DeepL API.

## Installation

### Global install (recommended)

```bash
chmod +x install.sh
./install.sh
```

This will:
1. Install [UV](https://docs.astral.sh/uv/) if not present
2. Install `deepl-pdf` globally via `uv tool install`
3. Optionally configure your API key

### Manual install

```bash
# Install UV (if needed)
curl -LsSf https://astral.sh/uv/install.sh | sh

# Install deepl-pdf globally
uv tool install .

# Or run directly without installing
uv run deepl-pdf --help
```

### Uninstall

```bash
uv tool uninstall deepl-pdf
```

## DeepL API Key

To use this tool, you need a DeepL API key:

1. **Create a free account**: [DeepL Pro Developer](https://www.deepl.com/en/pro#developer)
   - Select "DeepL API Free" for 500,000 characters/month
   - Credit/debit card required for verification (no charges for Free plan)

2. **Get your API key**: [DeepL Account Keys](https://www.deepl.com/en/your-account/keys)

## Configuration

The API key can be configured in three ways (in order of priority):

### 1. Command line argument

```bash
deepl-pdf document.pdf --token "your-api-key"
```

### 2. Project-local `.env` file

Create a `.env` file in your project directory (see `.env.example`):

```bash
DEEPL_AUTH_KEY=your-api-key-here
DEEPL_BASE_URL=https://api-free.deepl.com  # optional
```

### 3. Shell environment (permanent)

Add to your `~/.zshrc` or `~/.bashrc`:

```bash
# DeepL PDF Translator
export DEEPL_AUTH_KEY="your-api-key-here"

# Only needed for Pro API (Free API is default)
# export DEEPL_BASE_URL="https://api.deepl.com"
```

Then reload your shell:

```bash
source ~/.zshrc  # or ~/.bashrc
```

### API URLs

| Plan | URL |
|------|-----|
| Free | `https://api-free.deepl.com` (default) |
| Pro | `https://api.deepl.com` |

## Usage

```bash
# Basic usage (translates to German by default)
deepl-pdf document.pdf

# Specify target language
deepl-pdf document.pdf -t EN-US

# With all options
deepl-pdf document.pdf \
  --target-lang EN-US \
  --source-lang DE \
  --output translated.pdf \
  --token "your-api-key"
```

## Options

| Option | Short | Default | Description |
|--------|-------|---------|-------------|
| `--target-lang` | `-t` | `DE` | Target language |
| `--source-lang` | `-s` | auto | Source language |
| `--output` | `-o` | `input_LANG.pdf` | Output file path |
| `--token` | | | DeepL API key |
| `--base-url` | | Free API | DeepL API URL |
