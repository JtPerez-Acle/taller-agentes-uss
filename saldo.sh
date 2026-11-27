#!/usr/bin/env bash
# Muestra cuánto crédito le queda a tu equipo. Ábrelo en otra terminal mientras Pi trabaja: ./saldo.sh
# Usa la clave guardada por empezar.sh (o la de OPENROUTER_API_KEY). Sale con error si OpenRouter no la acepta.
set -euo pipefail

CLAVE_ARCHIVO="${TALLER_CLAVE_ARCHIVO:-$HOME/.config/taller/clave}"
API="${OPENROUTER_API:-https://openrouter.ai/api/v1}"
clave="${OPENROUTER_API_KEY:-$(cat "$CLAVE_ARCHIVO" 2>/dev/null || true)}"
if [ -z "$clave" ]; then echo "Todavía no hay clave: corre ./empezar.sh primero."; exit 1; fi

respuesta="$(curl -s -w '\n%{http_code}' -H "Authorization: Bearer $clave" "$API/key")" || { echo "Sin conexión con OpenRouter."; exit 1; }
if [ "$(tail -n1 <<<"$respuesta")" != "200" ]; then echo "OpenRouter no reconoce esta clave."; exit 1; fi

head -n -1 <<<"$respuesta" | node -e '
  let s = ""; process.stdin.on("data", (d) => (s += d)).on("end", () => {
    const { limit, limit_remaining: left, usage } = JSON.parse(s).data;
    const usd = (x) => "US$" + Number(x ?? 0).toFixed(2);
    if (limit == null) return console.log(`Saldo del equipo: sin límite (usado ${usd(usage)}).`);
    const pct = Math.round((100 * left) / limit), bar = "█".repeat(Math.round(pct / 5)).padEnd(20, "░");
    console.log(`Saldo del equipo: ${usd(left)} de ${usd(limit)}  ${bar} ${pct}%  (usado ${usd(usage)})`);
    if (left < 0.5) console.log("Queda poco: avísale al profesor.");
  });'
