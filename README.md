# 🦠 Words or Die: sobreviví a los virus, ganá en inglés

### Juego 2D educativo para practicar inglés jugando · hecho en Godot 4 para la expo

[![Words or Die](./assets/banner.png)](https://github.com/angeltarcayadev/words-or-die-showcase/releases/latest)

![Estado](https://img.shields.io/badge/estado-versi%C3%B3n%201.0%20jugable-E02D2D?style=flat-square)
![Versión](https://img.shields.io/github/v/release/angeltarcayadev/words-or-die-showcase?style=flat-square&color=F2A900&label=versi%C3%B3n)
![Descargas](https://img.shields.io/github/downloads/angeltarcayadev/words-or-die-showcase/total?style=flat-square&color=2D8CE0&label=descargas)
![Godot](https://img.shields.io/badge/Godot-4.7-478CBF?style=flat-square&logo=godotengine&logoColor=white)
![GDScript](https://img.shields.io/badge/GDScript-3.8k%20l%C3%ADneas-355570?style=flat-square)
![Windows](https://img.shields.io/badge/Windows-10%20%2F%2011-0078D4?style=flat-square&logo=windows&logoColor=white)
![Mando](https://img.shields.io/badge/mando-compatible-6A1B9A?style=flat-square&logo=steamdeck&logoColor=white)
[![Licencia](https://img.shields.io/github/license/angeltarcayadev/words-or-die-showcase?style=flat-square&label=licencia)](https://github.com/angeltarcayadev/words-or-die-showcase/blob/main/LICENSE)

> 🔒 Este repositorio es una **muestra**: tiene capturas, el diseño del juego y fragmentos de código. El proyecto completo es privado. El juego se descarga gratis desde **Releases**.

---

## Jugalo

[![Descargar para Windows](https://img.shields.io/badge/DESCARGAR_PARA_WINDOWS-E02D2D?style=for-the-badge&logo=windows&logoColor=white&labelColor=101010)](https://github.com/angeltarcayadev/words-or-die-showcase/releases/latest)
[![Diseño del juego](https://img.shields.io/badge/DISE%C3%91O_DEL_JUEGO-6A1B9A?style=for-the-badge&logo=readthedocs&logoColor=white&labelColor=101010)](documents/diseno_del_juego.md)
[![Portafolio](https://img.shields.io/badge/PORTAFOLIO-F2A900?style=for-the-badge&logo=vercel&logoColor=white&labelColor=101010)](https://angeltarcaya.vercel.app)

1. Entrá a **[Releases](https://github.com/angeltarcayadev/words-or-die-showcase/releases/latest)** y bajá `WordsOrDie-vX.Y.Z-windows.zip`.
2. Descomprimilo y abrí **`Words or Die.exe`**. No hace falta instalar nada.
3. Si Windows muestra *"Windows protegió tu PC"*: **Más información → Ejecutar de todas formas** (pasa con cualquier juego que no está firmado digitalmente).

---

## 📊 En números

| | |
| --- | --- |
| 🏝️ **3 islas** | Pronouns · Present Simple · Demonstratives |
| ⚡ **6 comandos en inglés** | SHOOT FAST · FIRE TWICE · HIT HARD · AIM FAR · FIGHT TOGETHER · SMILE AGAIN |
| 💥 **2 habilidades** | Bomba y Mega Rayo |
| 🦠 **4 enemigos** | Virus normal, rápido, tanque y el jefe **FAGO.EXE** |
| 🎬 **35 escenas** | y **36 scripts** (≈ 3.800 líneas de GDScript) |
| 🎵 **23 audios** | 7 temas musicales, 12 efectos y 4 voces de locutor |
| 🎮 **2 formas de jugar** | Teclado o mando, en todo el juego |

---

## 🧩 El problema

Practicar gramática en inglés suele ser repetir ejercicios en una hoja: es aburrido y se olvida rápido. En una expo, además, la gente se acerca un par de minutos y necesita entender qué hacer **sin que nadie le explique**.

## 💡 La idea

Un *survivors-like* (el género de *Vampire Survivors*) donde **cada mejora es una oración en inglés**. El robot dispara solo, el jugador se mueve y junta cristales. Cuando sube de nivel elige un comando, por ejemplo **SHOOT FAST**, y para activarlo tiene que completar bien una oración del tema de la isla.

- **Si acierta:** se activa la mejora, con un *PERFECT!* del locutor.
- **Si falla:** ve la pista con la regla y la mejora se pierde. Los virus no esperan.

Así la gramática deja de ser un ejercicio aparte y pasa a ser **la forma de ganar**.

---

## 🎮 Cómo se juega

| Paso | Qué pasa |
| --- | --- |
| 1. Elegí una isla | En el mapa de la placa madre. **BYTE**, el robot guía, explica la regla de esa isla. |
| 2. Sobreviví | Movete, esquivá virus y juntá cristales (dan experiencia y curan un poco). |
| 3. Subí de nivel | Elegí un comando en inglés y completá la oración para activarlo. |
| 4. Usá habilidades | **Bomba** para limpiar un grupo, **Mega Rayo** para atravesar una fila. |
| 5. Cuidado con la zona | El anillo rojo se cierra por fases; afuera perdés vida. |
| 6. Vencé al jefe | El escudo de **FAGO.EXE** solo se rompe respondiendo bien. |

### 🏝️ Las islas

| Isla | Tema | Cómo se pregunta |
| --- | --- | --- |
| 🟢 **CPU** | Pronouns | *"¿Qué pronombre reemplaza a MARIA?"* → **SHE** shoots fast. |
| 🔵 **RAM** | Present Simple | *HE ___ fast* → **SHOOTS** (con he, she e it el verbo lleva -s). |
| 🟣 **GPU** | Demonstratives | Un dibujo muestra virus cerca o lejos, uno o varios → **THIS / THAT / THESE / THOSE**. |

### Capturas

<table>
  <tr>
    <td><img src="./assets/capturas/01-menu.jpg" alt="Menú principal"></td>
    <td><img src="./assets/capturas/02-mapa.jpg" alt="Mapa de islas"></td>
    <td><img src="./assets/capturas/03-reglas.jpg" alt="BYTE explica las reglas"></td>
  </tr>
  <tr>
    <td align="center"><sub>Menú principal</sub></td>
    <td align="center"><sub>Mapa de la placa madre</sub></td>
    <td align="center"><sub>BYTE explica la regla de la isla</sub></td>
  </tr>
  <tr>
    <td><img src="./assets/capturas/05-comandos.jpg" alt="Elegir comando"></td>
    <td><img src="./assets/capturas/06-pregunta.jpg" alt="Pregunta"></td>
    <td><img src="./assets/capturas/07-perfect.jpg" alt="Perfect"></td>
  </tr>
  <tr>
    <td align="center"><sub>Elegí un comando…</sub></td>
    <td align="center"><sub>…completá la oración…</sub></td>
    <td align="center"><sub>…¡PERFECT!</sub></td>
  </tr>
  <tr>
    <td><img src="./assets/capturas/04-rayo.jpg" alt="Mega Rayo"></td>
    <td><img src="./assets/capturas/08-zona.jpg" alt="Zona"></td>
    <td><img src="./assets/capturas/09-jefe.jpg" alt="Jefe final"></td>
  </tr>
  <tr>
    <td align="center"><sub>Habilidad: Mega Rayo</sub></td>
    <td align="center"><sub>La zona se cierra</sub></td>
    <td align="center"><sub>Jefe final FAGO.EXE</sub></td>
  </tr>
</table>

### 🕹️ Controles

| Acción | Teclado | Mando |
| --- | --- | --- |
| Moverse | `WASD` / flechas | Stick izquierdo / cruceta |
| Aceptar / Volver | `Enter` / `Esc` | **A** / **B** |
| Bomba | `Q` | **X** · **L1** · **L2** |
| Mega Rayo | `E` | **Y** · **R1** · **R2** |
| Elegir respuesta | `1` `2` `3` `4` | Cruceta + **A** |
| Pausa / Ranking | `Esc` / `R` | **START** / **SELECT** |

> 💡 Para mandos genéricos hay un asistente en **Opciones → MANDO** que prueba el mando y deja reasignar los botones.

---

## 🏗 Arquitectura

```mermaid
flowchart LR
    subgraph Autoloads
        G[Global<br/>escenas · progreso · ranking · mando]
        B[Banco<br/>lee datos/*.json<br/>arma las preguntas]
        A[Audio<br/>música · efectos · voces]
    end
    D[(datos/*.json<br/>preguntas · comandos · balance)] --> B
    M[Menú] --> MA[Mapa de islas] --> I[Isla]
    I --> R[Robot BYTE<br/>disparo · habilidades]
    I --> S[Spawner<br/>virus por oleadas]
    I --> Z[Zona por fases]
    I --> J[Jefe FAGO.EXE]
    I -- sube de nivel --> P[Pregunta de inglés]
    B --> P
    P -- correcta --> R
    I --> F[Victoria / Game Over] --> RK[(Ranking local)]
```

- **Motor:** Godot 4.7, GDScript, renderer *Compatibility* para que ande en computadoras modestas.
- **Contenido en datos:** las preguntas, los comandos y todo el balance viven en archivos JSON. Se ajusta la dificultad o se suman preguntas **sin tocar código**.
- **Preguntas generadas:** `Banco` combina el comando elegido con el tema de la isla y arma una oración nueva cada vez (ver [`generador_de_preguntas.gd`](code_snippets/generador_de_preguntas.gd)).
- **Mando en todo el juego:** cada pantalla maneja el foco y, si se pierde, `Global` lo recupera solo (ver [`mando_y_foco.gd`](code_snippets/mando_y_foco.gd)).
- **Guardado local:** progreso, ranking (top 10 por isla) y botones del mando quedan en la carpeta del usuario. No necesita internet.

---

## 🎨 Proceso

1. **Prototipo web** en HTML para probar la idea de "mejora = oración en inglés".
2. **Pantallas de referencia** y arte generado con IA, editado y ajustado a la estética de placa madre.
3. **Godot 4:** escenas, sistemas y balance probados con partidas automáticas hasta que el jefe fuera alcanzable.
4. **Prueba con mando** (Netmak Danger) y pantalla de configuración para mandos genéricos.
5. **Audio:** música por isla, efectos y voces de locutor (*LEVEL UP*, *PERFECT*, *WARNING*, *BOSS*).

El documento completo está en **[documents/diseno_del_juego.md](documents/diseno_del_juego.md)**.

---

## 📂 Contenido de este repositorio

Este es un **repositorio de muestra**: el código completo del juego es privado.

```text
words-or-die-showcase/
├── assets/
│   ├── banner.png            # portada del README
│   ├── icono.png
│   └── capturas/             # 10 capturas del juego
├── code_snippets/
│   ├── generador_de_preguntas.gd   # arma las preguntas de cada isla
│   ├── zona_por_fases.gd           # el anillo que se cierra
│   ├── mega_rayo.gd                # habilidad tipo "kamehameha"
│   ├── mando_y_foco.gd             # mando configurable + foco
│   ├── balance.json                # vida, daño, oleadas y zona
│   └── comandos.json               # los 6 comandos en inglés
├── documents/
│   └── diseno_del_juego.md   # documento de diseño (GDD)
├── CHANGELOG.md              # qué trae cada versión
└── LICENSE
```

**Descargas:** cada versión del juego se publica en **[Releases](https://github.com/angeltarcayadev/words-or-die-showcase/releases)** con su ZIP para Windows y la lista de cambios.

---

## 👥 Créditos

- **Idea, diseño, programación y dirección:** Angel Tarcaya.
- **Arte, música, efectos y voces:** generados con herramientas de IA (Creative Claw, Lyria y ElevenLabs) y editados para el juego.
- **Fuente:** [Russo One](https://fonts.google.com/specimen/Russo+One) (SIL Open Font License 1.1).
- **Motor:** [Godot Engine](https://godotengine.org) (MIT).

**Licencia:** los fragmentos de `code_snippets/` son [MIT](LICENSE). El arte, la música, las voces y el juego compilado son © 2026 Angel Tarcaya, todos los derechos reservados.

---

## Autor

<p align="center">
  <img src="https://github.com/angeltarcayadev.png" width="96" alt="Angel Tarcaya"><br>
  <b>Angel Tarcaya</b><br>
  <sub>Desarrollador · Jujuy, Argentina</sub><br><br>
  <a href="https://angeltarcaya.vercel.app"><img src="https://img.shields.io/badge/PORTAFOLIO-E02D2D?style=for-the-badge&logo=vercel&logoColor=white&labelColor=101010" alt="Portafolio"></a>
  <a href="https://github.com/angeltarcayadev"><img src="https://img.shields.io/badge/GITHUB-181717?style=for-the-badge&logo=github&logoColor=white&labelColor=101010" alt="GitHub"></a>
</p>
