"""DeepL Document Translation wrapper."""

from pathlib import Path

import deepl


# DeepL Free API URL
FREE_API_URL = "https://api-free.deepl.com"


def translate_document(
    input_path: Path,
    output_path: Path,
    target_lang: str,
    auth_key: str,
    source_lang: str | None = None,
    server_url: str | None = None,
) -> None:
    """Translate a PDF document using DeepL Document Translation API.

    Args:
        input_path: Path to the input PDF file.
        output_path: Path for the translated output file.
        target_lang: Target language code (e.g., "DE", "EN-US").
        auth_key: DeepL API authentication key.
        source_lang: Source language code (None for auto-detection).
        server_url: DeepL API server URL (None for Free API).
    """
    translator = deepl.Translator(
        auth_key=auth_key,
        server_url=server_url or FREE_API_URL,
    )

    translator.translate_document_from_filepath(
        input_path=str(input_path),
        output_path=str(output_path),
        target_lang=target_lang,
        source_lang=source_lang,
    )
