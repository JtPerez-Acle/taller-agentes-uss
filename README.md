# Taller: construye sin escribir código

Masterclass *Del Ctrl+C al Orquestador* · Universidad San Sebastián

En 20 minutos tu equipo construye una app real con un agente de IA (**Pi**). La regla: **nadie escribe
código a mano**. Ustedes especifican, el agente construye, ustedes verifican.

## 1. Abre tu entorno (2 minutos)

[![Abrir en GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/JtPerez-Acle/taller-agentes-uss?quickstart=1)

Haz clic en el botón e inicia sesión con tu cuenta de GitHub. Se abre un editor en el navegador con todo
instalado. No necesitas instalar nada en tu computador.

## 2. Arranca el agente

En la terminal de abajo escribe:

```bash
./empezar.sh
```

Pega la **clave de tu equipo** (está en la tarjeta). El script la comprueba y abre Pi.

## 3. Construyan (siguiendo los 4 pasos de la clase)

| Tiempo | Paso | Qué hacer |
|---|---|---|
| 3′ | **Historia** | Elijan una idea de [IDEAS.md](IDEAS.md) o traigan la suya: apunten alto. Escriban la historia de su **versión mínima**: *"Como [usuario], quiero [algo], para [lograr algo]"*, con 3 criterios de aceptación. |
| 2′ | **Plan** | Péguenle la historia a Pi y pídanle un plan **antes** de que escriba código. Corríjanlo. |
| 10′ | **Construir y verificar** | Pi construye. Ustedes prueban cada criterio en la pestaña **"Tu app"**. Si algo está mal, explíquenselo como a un compañero. ¿Funciona? Agreguen un giro de "Para sorprender". |
| 5′ | **Mostrar** | Dos o tres equipos, un minuto cada uno: qué funcionó y qué no. |

## ¿Necesitan datos reales?

[apis.md](apis.md) tiene **666 APIs gratis** que su app puede usar sin clave: clima, sismos, libros, arte,
juegos, radios… Búsquenlas en español:

```bash
./apis.sh clima
```

Sin tema (`./apis.sh`) muestra las 17 **probadas antes del taller**. Pi también sabe buscar ahí: pídanle
*"busca una API de [tema] y pruébala"*.

## ¿Cuánto crédito nos queda?

Abran otra terminal (botón **+** de la terminal) y escriban:

```bash
./saldo.sh
```

```
Saldo del equipo: US$4.50 de US$6.00  ███████████████░░░░░ 75%  (usado US$1.50)
```

También aparece cada vez que corren `./empezar.sh`.

## Si algo falla

- **La clave no funciona:** revisa letra por letra. Para cambiarla: `./empezar.sh --nueva-clave`.
- **Saliste de Pi:** vuelve a escribir `./empezar.sh`.
- **No ves la app:** pídele a Pi *"sirve la app en el puerto 8000"* y abre la pestaña **Puertos** → 8000.
- **Se acabó el crédito:** avísale al profesor.

La clave de tu equipo tiene un límite de gasto y deja de funcionar después del taller.
