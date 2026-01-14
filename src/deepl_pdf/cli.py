"""CLI for DeepL PDF Translator."""

import os
from pathlib import Path
from typing import Annotated, Optional

import typer
from dotenv import load_dotenv
from rich.console import Console

from deepl_pdf.translator import FREE_API_URL, translate_document

# Load .env file if present
load_dotenv()

app = typer.Typer(
    name="deepl-pdf",
    help="Translate PDF documents using DeepL API.",
    no_args_is_help=True,
)
console = Console()


def get_default_output_path(input_path: Path, target_lang: str) -> Path:
    """Generate default output path with language suffix."""
    return input_path.with_stem(f"{input_path.stem}_{target_lang.upper()}")


@app.command()
def translate(
    input_file: Annotated[
        Path,
        typer.Argument(
            exists=True,
            file_okay=True,
            dir_okay=False,
            readable=True,
            help="Path to the PDF file to translate.",
        ),
    ],
    target_lang: Annotated[
        str,
        typer.Option(
            "--target-lang",
            "-t",
            help="Target language code (e.g., DE, EN-US, FR). Defaults to DE.",
        ),
    ] = "DE",
    source_lang: Annotated[
        Optional[str],
        typer.Option(
            "--source-lang",
            "-s",
            help="Source language code. Auto-detected if not specified.",
        ),
    ] = None,
    output: Annotated[
        Optional[Path],
        typer.Option(
            "--output",
            "-o",
            help="Output file path. Defaults to input_LANG.pdf.",
        ),
    ] = None,
    token: Annotated[
        Optional[str],
        typer.Option(
            "--token",
            help="DeepL API authentication key. Can also be set via DEEPL_AUTH_KEY env variable.",
        ),
    ] = None,
    base_url: Annotated[
        Optional[str],
        typer.Option(
            "--base-url",
            help="DeepL API base URL. Can also be set via DEEPL_BASE_URL env variable.",
        ),
    ] = None,
) -> None:
    """Translate a PDF document using DeepL."""
    # Resolve auth key: CLI > ENV
    auth_key = token or os.getenv("DEEPL_AUTH_KEY")
    if not auth_key:
        console.print(
            "[red]Error:[/red] No API key provided. "
            "Use --token or set DEEPL_AUTH_KEY in environment or .env file."
        )
        raise typer.Exit(1)

    # Resolve base URL: CLI > ENV > Default
    server_url = base_url or os.getenv("DEEPL_BASE_URL") or FREE_API_URL

    # Resolve output path
    output_path = output or get_default_output_path(input_file, target_lang)

    # Translate with spinner
    with console.status(f"[bold blue]Translating {input_file.name}...[/bold blue]"):
        try:
            translate_document(
                input_path=input_file,
                output_path=output_path,
                target_lang=target_lang,
                auth_key=auth_key,
                source_lang=source_lang,
                server_url=server_url,
            )
        except Exception as e:
            console.print(f"[red]Error:[/red] {e}")
            raise typer.Exit(1) from e

    console.print(f"[green]Success![/green] Translated document saved to: {output_path}")


if __name__ == "__main__":
    app()
