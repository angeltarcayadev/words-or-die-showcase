# 📘 Documento de diseño · Words or Die

> Versión del documento: 1.0.0 · Diciembre 2026 · Autor: Angel Tarcaya

## 1. Resumen

| | |
| --- | --- |
| **Género** | *Survivors-like* educativo (acción 2D vista desde arriba) |
| **Objetivo pedagógico** | Practicar gramática básica de inglés: pronombres, presente simple y demostrativos |
| **Público** | Estudiantes de secundaria y visitantes de la expo (desde 11 años) |
| **Duración de una partida** | Entre 2 y 3 minutos por isla |
| **Plataforma** | Windows 10 / 11 · teclado o mando |
| **Idioma** | Interfaz en español rioplatense; las oraciones del juego en inglés |
| **Motor** | Godot 4.7 · GDScript |

## 2. Historia

La placa madre fue invadida por virus. **BYTE**, un robot de mantenimiento, recorre cada chip para limpiarlo. Los chips solo aceptan órdenes en inglés bien escritas, así que cada mejora del robot es un **comando en inglés** que el jugador tiene que completar correctamente. Al final de cada isla espera **FAGO.EXE**, un virus bacteriófago con escudo.

## 3. Ciclo de juego

```text
Moverse y esquivar ──► Juntar cristales ──► Subir de nivel
        ▲                                         │
        │                                         ▼
   Mejora activa ◄── Respuesta correcta ◄── Elegir comando + completar oración
```

1. El robot **dispara solo** al virus más cercano. El jugador solo se mueve, así puede concentrarse en el inglés.
2. Los virus sueltan **cristales**: dan experiencia y una pequeña curación.
3. Al subir de nivel el juego se pausa y aparecen **3 comandos al azar**.
4. El jugador elige uno y completa la oración. Si acierta, se activa la mejora. Si falla, ve la regla y pierde la mejora.
5. La **zona** se cierra en 3 fases (unos 90 segundos en total). Al terminar aparece el **jefe**.
6. El escudo del jefe se rompe **respondiendo una pregunta**. Vencerlo da la victoria y de 1 a 3 estrellas.

## 4. Las islas

| Isla | Tema | Mecánica de la pregunta | Ejemplo |
| --- | --- | --- | --- |
| **CPU** (verde) | Pronouns | Se muestra un nombre y hay que elegir el pronombre que lo reemplaza. | MARIA → **SHE** shoots fast |
| **RAM** (azul) | Present Simple | Se muestra el sujeto y hay que elegir la forma correcta del verbo. | HE **SHOOTS** fast / THEY **SHOOT** fast |
| **GPU** (violeta) | Demonstratives | Un dibujo muestra virus cerca o lejos, uno o varios. | **THOSE** viruses are far |

Las islas se desbloquean en orden. Antes de cada partida, BYTE explica la regla de la isla en dos pantallas de texto, sin voz, para que se pueda leer al propio ritmo.

### Cómo se arma cada pregunta

Las oraciones **no están escritas a mano una por una**: se generan combinando el comando elegido con el tema de la isla.

- Comando **SHOOT FAST** + isla **RAM** + sujeto al azar **SHE** → *"SHE ___ FAST"* → opciones **SHOOT / SHOOTS**.
- El verbo con *-s* se calcula con la regla real: *-es* para los verbos terminados en *sh, ch, s, x, o* (*FIX → FIXES*).
- Cada respuesta incorrecta muestra **la pista con la regla**, no solo "incorrecto".

## 5. Comandos (mejoras)

| Comando | Efecto |
| --- | --- |
| **SHOOT FAST** | Dispara más rápido |
| **FIRE TWICE** | Un proyectil más por disparo |
| **HIT HARD** | Más daño |
| **AIM FAR** | Más alcance |
| **FIGHT TOGETHER** | Un dron aliado acompaña al robot |
| **SMILE AGAIN** | Recupera vida |

## 6. Habilidades

| Habilidad | Botón | Recarga | Efecto |
| --- | --- | --- | --- |
| 💣 **Bomba** | Q · X · L1 · L2 | 6 s | Se lanza en arco hacia el virus más cercano y explota en área. |
| ⚡ **Mega Rayo** | E · Y · R1 · R2 | 14 s | Carga un instante y dispara un rayo que atraviesa todo en línea recta. |

## 7. Enemigos

| Enemigo | Rasgo |
| --- | --- |
| Virus normal | Equilibrado |
| Virus rápido | Poca vida, mucha velocidad |
| Virus tanque | Lento y resistente |
| **FAGO.EXE** (jefe) | Mucha vida y un escudo que solo se rompe respondiendo bien |

La cantidad de virus crece de a poco con el tiempo y tiene un máximo en pantalla, para que siempre se pueda leer la pregunta sin caos.

## 8. Balance

Todo el balance vive en un archivo JSON ([ver ejemplo](../code_snippets/balance.json)) para poder ajustarlo en la expo sin recompilar:

- **Robot:** 150 de vida, un disparo cada 0,45 s, invulnerable 0,8 s después de cada golpe.
- **Zona:** 3 fases, de 25 + 12 s, 20 + 12 s y 12 + 9 s (espera + cierre).
- **Oleadas:** empiezan con un virus cada 1,5 s y bajan hasta 0,7 s. Máximo 70 en pantalla.

El balance se ajustó con **partidas automáticas**: un bot de prueba juega solo y se verifica que llegue al jefe en unos 90 segundos.

## 9. Interfaz y accesibilidad

- **Todo el juego se maneja con mando o con teclado**, incluido el nombre del jugador (teclado en pantalla) y el ranking.
- Si un menú pierde el foco, el juego lo devuelve solo al botón principal de la ventana que está arriba de todo.
- Asistente **Opciones → MANDO** para probar y reasignar botones en mandos genéricos.
- Botones con estados normal, hover y presionado, y textos que se achican solos para no salirse del botón.
- Avisos y textos en tamaños parejos, con fondo oscuro para leerse sobre la acción.

## 10. Audio

- **Música:** un tema para el menú, uno por isla, uno para el jefe, y otros para la victoria y la derrota.
- **Efectos:** disparo, cristal, daño, explosión, escudo, zona, subir de nivel, respuestas correcta e incorrecta, y clic y hover de los menús.
- **Voces de locutor:** *LEVEL UP*, *PERFECT*, *WARNING* y *BOSS*.

## 11. Ranking

Ranking **local** por isla (top 10), con nombre, puntos, estrellas y tiempo. Se abre desde el menú, el mapa, la victoria o el Game Over con **R** o **SELECT**.

## 12. Próximas ideas

- Más islas: Past Simple, Can / Can't, Prepositions.
- Modo para dos jugadores en la misma pantalla.
- Versión web para jugar desde el navegador.
- Interfaz en inglés como opción.
