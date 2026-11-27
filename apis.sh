#!/usr/bin/env bash
# Busca APIs gratis (sin clave, usables desde una página web) en apis.md.
# Uso: ./apis.sh clima     ./apis.sh "pokemon"     ./apis.sh   (sin tema: las probadas antes del taller)
set -euo pipefail
cd "$(dirname "$0")"

if [ $# -eq 0 ]; then
  echo "APIs probadas antes del taller (para buscar otras: ./apis.sh <tema>):"
  grep '^- ✅' apis.md
  exit 0
fi

# Sin tildes (y en minúsculas, incluso Á É…): plain s/// so it works whatever the terminal's locale.
tema="$(printf '%s' "$*" | sed 's/á/a/g;s/Á/a/g;s/é/e/g;s/É/e/g;s/í/i/g;s/Í/i/g;s/ó/o/g;s/Ó/o/g;s/ú/u/g;s/Ú/u/g;s/ü/u/g;s/Ü/u/g;s/ñ/n/g;s/Ñ/n/g' | tr '[:upper:]' '[:lower:]')"
# El catálogo está en inglés: los temas en español se traducen a las palabras que usa.
case "$tema" in
  clima|tiempo|lluvia|temperatura|pronostico) patron='weather|forecast|climate|meteo' ;;
  musica|canciones|cancion|radio|radios) patron='music|song|radio|lyric|chord' ;;
  juego|juegos|videojuegos|trivia) patron='game|trivia|pokemon|card|puzzle' ;;
  espacio|astronomia|planetas|nasa|estrellas) patron='space|nasa|planet|iss|astronom|satellite|rocket|launch' ;;
  comida|recetas|receta|cocina|bebidas) patron='food|recipe|meal|drink|cocktail|nutrition' ;;
  animales|animal|perros|gatos|mascotas) patron='animal|dog|cat|bird|fish|pet' ;;
  arte|museo|museos|pintura) patron='art|museum|painting|artwork' ;;
  libros|libro|lectura|frases|citas) patron='book|library|poem|quote' ;;
  deportes|deporte|futbol) patron='sport|football|soccer|nba|f1|fitness' ;;
  salud|medicina) patron='health|medic|covid|nutrition' ;;
  dinero|finanzas|monedas|dolar|cambio|economia) patron='currency|exchange|finance|stock|crypto' ;;
  paises|pais|geografia|mapas|mapa|ciudades) patron='country|countries|geo|map|city|cities' ;;
  peliculas|series|cine|tv|anime) patron='movie|film|series|tv|anime|show' ;;
  noticias) patron='news' ;;
  palabras|diccionario|idiomas|traducir) patron='word|dictionary|language|translat' ;;
  transporte|vuelos|trenes|aviones) patron='transport|flight|train|bus|airport|aircraft' ;;
  ciencia|matematicas|quimica|fisica) patron='science|math|chemistry|physics' ;;
  sismos|terremotos|temblores) patron='earthquake|quake|seism' ;;
  feriados|calendario|fechas) patron='holiday|calendar' ;;
  *) patron="$tema" ;;
esac

resultados="$(grep -iE '^- ' apis.md | grep -iE -- "$patron" || true)"
if [ -z "$resultados" ]; then
  echo "No encontré APIs sobre \"$*\". Prueba otra palabra (en inglés también sirve), o ./apis.sh sin tema."
  exit 0
fi
total="$(wc -l <<<"$resultados")"
head -n 25 <<<"$resultados"
[ "$total" -gt 25 ] && echo "… y $((total - 25)) más. Afina la búsqueda o abre apis.md."
echo "($total encontradas · ✅ = probada antes del taller · prueba la API antes de construir)"
