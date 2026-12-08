#!/usr/bin/env bash
# Termux CLI para instaladores_pcem
# Uso: bash termux/instaladores-pcem.sh [--install|--list|--run N] [argumentos...]
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
if [[ "${1:-}" == "--install" ]]; then
  pkg install -y git tar unzip 2>/dev/null || true
  echo "Dependencias básicas instaladas. Los scripts de instalación piden sudo/root."
  exit 0
fi
mapfile -t CANDS < <(find scripts -maxdepth 1 -type f -name '*.sh' -printf '%p\n' 2>/dev/null | sort)
if [[ ${#CANDS[@]} -eq 0 ]]; then
  echo "No se encontraron scripts en scripts/." >&2
  exit 1
fi
if [[ "${1:-}" == "--list" ]]; then printf '%s\n' "${CANDS[@]}"; exit 0; fi
CHOICE=""
if [[ "${1:-}" == "--run" ]]; then
  CHOICE="${2:-}"; shift 2 || true
else
  echo "== instaladores_pcem =="
  i=1
  for c in "${CANDS[@]}"; do printf '%2d) %s\n' "$i" "$c"; i=$((i+1)); done
  read -r -p "Elige [1-${#CANDS[@]}]: " CHOICE
fi
if ! [[ "$CHOICE" =~ ^[0-9]+$ ]] || (( CHOICE < 1 || CHOICE > ${#CANDS[@]} )); then
  echo "Opción inválida." >&2
  exit 2
fi
TARGET="${CANDS[$((CHOICE-1))]}"
exec bash "$TARGET" "$@"
