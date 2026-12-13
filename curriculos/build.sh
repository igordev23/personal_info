#!/usr/bin/env bash
# Gera o PDF de um currículo em HTML usando o Chrome headless.
# Uso: ./build.sh <curriculo.html> [saida.pdf]
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "uso: $0 <curriculo.html> [saida.pdf]" >&2
  exit 1
fi

html="$1"
pdf="${2:-${html%.html}.pdf}"
cd "$(dirname "$0")"

google-chrome \
  --headless=new \
  --disable-gpu \
  --no-sandbox \
  --no-pdf-header-footer \
  --virtual-time-budget=3000 \
  --print-to-pdf="$pdf" \
  "$html" >/dev/null 2>&1

paginas=$(pdfinfo "$pdf" | awk '/^Pages:/ {print $2}')
echo "$pdf — $paginas página(s)"
[ "$paginas" = "1" ] || echo "aviso: passou de uma página, corte conteúdo" >&2
