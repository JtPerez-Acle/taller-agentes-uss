# Ideas para el taller

Apunten alto. Con un agente, el límite ya no es cuánto código saben escribir: es qué tan bien saben
**pedir** lo que imaginan.

**La regla para que funcione:** primero la **versión mínima** (que ande en 10 minutos), después agreguen
un giro a la vez. Cada giro es una historia nueva con sus criterios de aceptación.

---

### 0 · Elige una API y constrúyele una app
Hay 666 APIs gratis listas para usar en [apis.md](apis.md). Elijan un tema que les guste y pídanle a Pi:
*"busca una API gratis de [tema] con `../apis.sh`, pruébala y propónnos 3 apps que podríamos construir"*.
Pi investiga, verifica que la API responda y propone; ustedes eligen.
- **Versión mínima:** una página que muestra datos reales de la API, bien presentados.
- **Para sorprender:** combinen dos APIs (el clima de cada feriado, la radio del país de un Pokémon…),
  agreguen filtros, gráficos o un juego con los datos.

### 1 · Sismos de Chile en vivo
Un mapa con los sismos reales de la última semana, usando los datos públicos del USGS (✅ probada,
ver [apis.md](apis.md)).
- **Versión mínima:** lista de los sismos en Chile de los últimos 7 días, con magnitud, lugar y hora.
- **Para sorprender:** mapa donde cada sismo es una onda que crece según su magnitud; filtro por
  magnitud; "el más fuerte de la semana" destacado.

### 2 · Ecosistema simulado
Conejos y zorros en un campo: los conejos comen pasto y se reproducen, los zorros cazan conejos.
- **Versión mínima:** animales moviéndose en un canvas y un contador de cuántos hay de cada uno.
- **Para sorprender:** gráfico de poblaciones en vivo, deslizadores para cambiar las reglas, un botón
  de "incendio" o "sequía".

### 3 · Sobrevive al semestre (juego)
Un juego original: esquivas certámenes, juntas cafés y llegas vivo a fin de semestre.
- **Versión mínima:** un personaje que se mueve con el teclado, obstáculos que caen y un puntaje.
- **Para sorprender:** dificultad que sube cada "semana", un jefe final (el examen), ranking guardado
  en el navegador.

### 4 · Armador de horarios sin topes
Ingresas tus ramos y sus secciones; la app arma todos los horarios posibles sin choques.
- **Versión mínima:** 3 ramos con 2 secciones cada uno → lista de combinaciones válidas.
- **Para sorprender:** grilla semanal de colores, preferencias ("sin clases los viernes", "sin
  ventanas") y los horarios ordenados del mejor al peor.

### 5 · Laberinto que se resuelve solo
Dibujas muros en una grilla y ves al algoritmo buscar la salida, paso a paso.
- **Versión mínima:** grilla donde pintas muros con el mouse y un botón que encuentra el camino
  (búsqueda en anchura) animado.
- **Para sorprender:** carrera lado a lado entre dos algoritmos (BFS contra A\*), laberintos aleatorios,
  contador de casillas visitadas.

### 6 · Caja de ritmos
Un secuenciador de 16 pasos que suena en el navegador.
- **Versión mínima:** 4 instrumentos × 16 pasos; haces clic en las casillas y suena en loop.
- **Para sorprender:** control de tempo, guardar y cargar patrones, una visualización que late con
  el ritmo.

### ★ · Su propia idea
Mientras más ambiciosa, mejor. Si no cabe en 20 minutos, definan cuál es su versión mínima y partan
por ahí.

---

## Plantilla de historia

> **Como** [usuario], **quiero** [algo], **para** [lograr algo].
>
> Criterios de aceptación:
> 1. …
> 2. …
> 3. …
