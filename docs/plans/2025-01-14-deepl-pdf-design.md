# DeepL PDF Translator - Design

## Überblick

CLI-Tool zur Übersetzung von PDF-Dokumenten via DeepL Document Translation API.

## Entscheidungen

| Aspekt | Entscheidung |
|--------|--------------|
| CLI Name | `deepl-pdf` |
| API Ansatz | Document Translation via DeepL SDK |
| Package Manager | UV |
| CLI Framework | Typer + Rich |
| Config Priorität | CLI > ENV/.env > Defaults |
| Output-Benennung | Auto (`input_DE.pdf`) oder `--output` |
| Quellsprache | Auto-detect, optional `--source-lang` |
| Feedback | Rich Spinner |

## Projektstruktur

```
deepl-pdf-translate/
├── pyproject.toml
├── src/
│   └── deepl_pdf/
│       ├── __init__.py
│       ├── cli.py
│       └── translator.py
├── .env.example
├── .gitignore
└── README.md
```

## Dependencies

**Runtime:**
- `deepl` - offizielles SDK
- `typer` - CLI Framework
- `rich` - Spinner & Ausgabe
- `python-dotenv` - .env Unterstützung

**Dev:**
- `ruff` - Linting & Formatting

## CLI Schnittstelle

```bash
deepl-pdf document.pdf --target-lang DE
deepl-pdf document.pdf -t DE -s EN -o translated.pdf
```

### Argumente

| Argument | Typ | Pflicht | Beschreibung |
|----------|-----|---------|--------------|
| `input_file` | Path | ✓ | PDF-Datei |
| `--target-lang` / `-t` | String | ✓ | Zielsprache |
| `--source-lang` / `-s` | String | ✗ | Quellsprache (auto-detect) |
| `--output` / `-o` | Path | ✗ | Output-Pfad |
| `--token` | String | ✗ | API-Key |
| `--base-url` | String | ✗ | API-URL |

### Environment Variables

- `DEEPL_AUTH_KEY` - API Token
- `DEEPL_BASE_URL` - Base URL (Standard: Free API)

## Programmablauf

1. `.env` laden (falls vorhanden)
2. Config zusammenbauen (CLI > ENV > Defaults)
3. Validierung (Datei, Token, Sprache)
4. Übersetzen mit Spinner
5. Erfolgsmeldung

## Fehlerbehandlung

- Kein Token → Fehlermeldung mit Hinweis auf `.env` / `--token`
- Datei nicht gefunden → Fehler mit Pfad
- Ungültige Sprache → Fehler mit Liste gültiger Sprachen
- API-Fehler → DeepL SDK Exception durchreichen
