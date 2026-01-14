# deepl-pdf

CLI tool to translate PDF documents using the DeepL API.

## Installation

### Global install (recommended)

```bash
./install.sh
```

This will:
1. Install [UV](https://docs.astral.sh/uv/) if not present
2. Install `deepl-pdf` globally via `uv tool install`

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

## Configuration

Create a `.env` file (see `.env.example`):

```bash
DEEPL_AUTH_KEY=your-api-key-here
DEEPL_BASE_URL=https://api-free.deepl.com  # optional
```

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
