#!/usr/bin/env bash
# Pide la clave de tu equipo, la comprueba con OpenRouter y abre Pi en la carpeta proyecto/.
# Uso: ./empezar.sh                (la primera vez pide la clave; después la recuerda)
#      ./empezar.sh --nueva-clave  (para cambiar la clave)
set -euo pipefail

MODELO="anthropic/claude-haiku-5.5"
CLAVE_ARCHIVO="${TALLER_CLAVE_ARCHIVO:-$HOME/.config/taller/clave}"
API="${OPENROUTER_API:-https://openrouter.ai/api/v1}"
cd "$(dirname "$0")"

# Devuelve el crédito que le queda a la clave, o falla si OpenRouter no la acepta.
credito_de() {
  local respuesta
  respuesta="$(curl -s -w '\n%{http_code}' -H "Authorization: Bearer $1" "$API/key")" || return 1
  [ "$(tail -n1 <<<"$respuesta")" = "200" ] || return 1
  head -n -1 <<<"$respuesta" | node -e '
    let s = ""; process.stdin.on("data", (d) => (s += d)).on("end", () => {
      const r = JSON.parse(s).data.limit_remaining;
      console.log(r == null ? "sin límite" : "US$" + Number(r).toFixed(2));
    });'
}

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
    if credito="$(credito_de "$clave")"; then break; fi
    echo "  OpenRouter no reconoce esa clave. Revisa letra por letra, o pide ayuda."
  done
  mkdir -p "$(dirname "$CLAVE_ARCHIVO")"
  (umask 077 && printf '%s' "$clave" > "$CLAVE_ARCHIVO") # solo tú puedes leerla; nunca entra al repositorio
  echo "  Clave correcta. Tu equipo tiene $credito para el taller."
fi

clave="$(cat "$CLAVE_ARCHIVO")"
# Pi usa este proveedor y modelo por defecto.
mkdir -p "$HOME/.pi/agent"
printf '{\n  "defaultProvider": "openrouter",\n  "defaultModel": "%s"\n}\n' "$MODELO" > "$HOME/.pi/agent/settings.json"

echo
echo "Abriendo Pi en la carpeta proyecto/. Escríbele qué quieres construir."
echo "Para ver tu app: pídele que la sirva en el puerto 8000 y abre la pestaña \"Tu app\"."
echo "Para salir de Pi: Ctrl+C dos veces."
echo
mkdir -p proyecto
cd proyecto
OPENROUTER_API_KEY="$clave" exec pi
