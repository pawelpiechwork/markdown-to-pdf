#!/bin/sh
set -e

INPUT_DIR="/data/markdown_documents"
OUTPUT_DIR="/data/output"
LATEX_DIR="/data/latex_components"

mkdir -p "$OUTPUT_DIR"

for f in "$INPUT_DIR"/*.md; do
  [ -f "$f" ] || continue
  name=$(basename "$f" .md)
  echo "Converting $name.md -> $name.pdf..."

  pandoc "$f" -o "$OUTPUT_DIR/$name.pdf" \
    --from=markdown --to=latex --pdf-engine=xelatex \
    --include-in-header="$LATEX_DIR/header.tex" \
    --resource-path="$INPUT_DIR:."

done

echo "All files converted successfully."
