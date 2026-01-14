# deepl-pdf

CLI tool to translate PDF documents using the DeepL API.

## Installation

```bash
uv sync
```

## Usage

```bash
# Basic usage
deepl-pdf document.pdf --target-lang DE

# With all options
deepl-pdf document.pdf \
  --target-lang DE \
  --source-lang EN \
  --output translated.pdf \
  --token "your-api-key"
```

## Configuration

Create a `.env` file (see `.env.example`):

```bash
DEEPL_AUTH_KEY=your-api-key-here
DEEPL_BASE_URL=https://api-free.deepl.com  # optional
```

## Options

| Option | Short | Description |
|--------|-------|-------------|
| `--target-lang` | `-t` | Target language (required) |
| `--source-lang` | `-s` | Source language (auto-detect) |
| `--output` | `-o` | Output file path |
| `--token` | | DeepL API key |
| `--base-url` | | DeepL API URL |
