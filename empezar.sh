#!/usr/bin/env bash
# Pide la clave de tu equipo, la comprueba con OpenRouter y abre Pi en la carpeta proyecto/.
# Uso: ./empezar.sh                (la primera vez pide la clave; después la recuerda)
#      ./empezar.sh --nueva-clave  (para cambiar la clave)
set -euo pipefail

MODELO="anthropic/claude-haiku-5.5"
CLAVE_ARCHIVO="${TALLER_CLAVE_ARCHIVO:-$HOME/.config/taller/clave}"
cd "$(dirname "$0")"

[ "${1:-}" = "--nueva-clave" ] && rm -f "$CLAVE_ARCHIVO"

if [ ! -s "$CLAVE_ARCHIVO" ]; then
  echo "Bienvenido al taller. Necesitas la clave de tu equipo (está en la tarjeta)."
  while true; do
    read -rp "Escribe o pega la clave (empieza con sk-or-v1-): " clave
    clave="$(printf '%s' "$clave" | tr -d '[:space:]')" # la tarjeta la muestra en grupos con espacios
    if [[ ! "$clave" =~ ^sk-or-v1-[0-9a-f]{64}$ ]]; then
      echo "  Esa clave no tiene el formato correcto: sk-or-v1- seguido de 64 letras y números. Revísala."
      continue
    fi
    if OPENROUTER_API_KEY="$clave" ./saldo.sh >/dev/null; then break; fi
    echo "  OpenRouter no reconoce esa clave. Revisa letra por letra, o pide ayuda."
  done
  mkdir -p "$(dirname "$CLAVE_ARCHIVO")"
  (umask 077 && printf '%s' "$clave" > "$CLAVE_ARCHIVO") # solo tú puedes leerla; nunca entra al repositorio
  echo "  Clave correcta."
fi

clave="$(cat "$CLAVE_ARCHIVO")"
OPENROUTER_API_KEY="$clave" ./saldo.sh || true # el saldo no debe impedir abrir Pi
# Pi usa este proveedor y modelo por defecto.
mkdir -p "$HOME/.pi/agent"
printf '{\n  "defaultProvider": "openrouter",\n  "defaultModel": "%s"\n}\n' "$MODELO" > "$HOME/.pi/agent/settings.json"

echo
echo "Abriendo Pi en la carpeta proyecto/. Escríbele qué quieres construir."
echo "Para ver tu app: pídele que la sirva en el puerto 8000 y abre la pestaña \"Tu app\"."
echo "Para ver cuánto crédito les queda: abre otra terminal (botón +) y escribe ./saldo.sh"
echo "Para salir de Pi: Ctrl+C dos veces."
echo
mkdir -p proyecto
cd proyecto
OPENROUTER_API_KEY="$clave" exec pi
