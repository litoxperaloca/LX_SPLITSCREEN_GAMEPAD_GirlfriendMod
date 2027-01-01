<div align="center">

[English](README.md) · **Español** · [Русский](README.ru.md)

`Project Zomboid B42.23+` · `CC0` · [Novedades](CHANGELOG.md)

</div>

# LX Girlfriend Mod Split-Screen + Gamepad

[Girlfriend Mod (In the Spirit of Kate)](https://steamcommunity.com/sharedfiles/filedetails/?id=3828333447) en pantalla dividida: cada jugador de la misma PC tiene su propia pareja y maneja todo con su mando.

<p align="center"><img src="42/poster.png" alt="Dos mitades de pantalla, cada una con un jugador y su pareja" width="360"></p>

<table>
  <tr>
    <td width="33%" valign="top">Tu propia pareja, con su nombre, su aspecto, su bolso, su casa y sus órdenes.</td>
    <td width="33%" valign="top">El menú y las ventanas de equipo, bolso y apariencia entran en tu parte de la pantalla.</td>
    <td width="33%" valign="top">Lo que prestás vuelve igual: armas cargadas, ropa con parches, herramientas afiladas.</td>
  </tr>
</table>

> [!NOTE]
> **Versión temprana (0.1.0).** Por ahora probada fuera del juego, con su motor de Lua, el código real de Girlfriend Mod y de uno a cuatro mandos simulados, a 1280x720 y 1920x1080. No se probó en un servidor.

## Qué hace

- **Una pareja cada uno.** En el original hay una sola y, en pantalla dividida, cambia de dueño sola, incluso a mitad de una tarea. Cada jugador puede apagar la suya.
- **Tu rueda es tuya.** El mando del jugador 2 abría el menú de la pareja del jugador 1.
- **Ventanas que entran.** Equipo, bolso y apariencia se abren en la parte de quien las abrió, también con cuatro jugadores, y se manejan con el mando. Eran solo para mouse.
- **Nombres con el mando.** El teclado en pantalla del juego, angostado para entrar en media pantalla.
- **Pelean del mismo lado.** Las parejas ayudan a todos los jugadores, nunca atacan a otra pareja y dejan asientos del auto para los jugadores.
- **Prestar no rompe nada.** Balas, cargador, accesorios, filo, reparaciones, parches, sangre y suciedad vuelven como estaban.
- **No desaparecen más zombis.** Para limpiar copias viejas de la pareja, el original podía borrar un zombi común con la misma ropa.
- **Los choques siguen haciendo daño.** El original lo apagaba para todos los autos de la partida mientras la pareja viajaba.
- **La misma pareja después de una muerte.** Si tu personaje muere y la pareja sigue viva, el siguiente sigue con ella, con bolso, equipo y casa. Se puede apagar.
- **Se lleva bien con Bandits 2.** Ese mod ya no la maneja como a un zombi, y ella no ataca a su gente amiga.
- **Más liviano.** En nuestra medición, con 300 zombis cerca, dos parejas cuestan menos que una en el original.
- **No se redistribuye nada de Girlfriend Mod.** Sus archivos se leen de tu copia instalada, se parchean en memoria y se ejecutan desde ahí. Si una actualización cambia un fragmento, ese parche se omite y se avisa en pantalla.

La lista completa de arreglos está en [Novedades](CHANGELOG.md).

## Con el mando

| Dónde | Qué hacer |
|---|---|
| Jugando | Mantener la cruceta arriba, apuntar con el stick derecho y soltar. Al lado de un vehículo, elegí el nombre de la pareja en esa rueda. |
| Equipo y bolso | Cruceta arriba y abajo para elegir, izquierda y derecha para cambiar de lista. <kbd>A</kbd> da o saca, <kbd>LB</kbd> y <kbd>RB</kbd> cambian de solapa. En el bolso, <kbd>X</kbd> da materiales o saca todo. |
| Apariencia | Cruceta para elegir y cambiar, <kbd>LB</kbd> y <kbd>RB</kbd> giran el modelo, <kbd>Y</kbd> aplica, <kbd>X</kbd> vuelve al aspecto original. <kbd>A</kbd> en el nombre lo escribe. |
| Cualquier ventana | <kbd>B</kbd> cierra. |

Con teclado: apretá <kbd>K</kbd>, como en el original.

## Instalación

**Necesita:** [Girlfriend Mod (In the Spirit of Kate)](https://steamcommunity.com/sharedfiles/filedetails/?id=3828333447).

1. Suscribite al original en Steam.
2. [Descargá este](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod/archive/refs/heads/main.zip). Todavía no está en Steam.
3. En **Mods**, en el menú principal, activá los dos y dejá este debajo. Las partidas guardadas tienen su propia lista: cambiala también ahí.

<details>
<summary><b>Instalar a mano</b></summary>

1. Descargá [el ZIP](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod/archive/refs/heads/main.zip) y descomprimilo.
2. Cambiale el nombre a la carpeta `LX_SPLITSCREEN_GAMEPAD_GirlfriendMod-main` por `LX_SPLITSCREEN_GAMEPAD_GirlfriendMod` y copiala a tu carpeta de mods:
   - Windows: `C:\Users\<vos>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
3. Tiene que quedar `...\Zomboid\mods\LX_SPLITSCREEN_GAMEPAD_GirlfriendMod\42\mod.info`.

</details>

## Opciones

En **Opciones > Mods > LX Girlfriend Mod**: una pareja para cada jugador, la misma pareja para tu próximo personaje, y llevarse bien con Bandits. Lo demás sigue en la página de Girlfriend Mod de las opciones de la partida.

## Límites conocidos

- Girlfriend Mod viene en inglés y en turco. En otros idiomas, sus menús quedan en inglés. Los textos de este mod están en español, inglés y ruso.
- La pareja se ocupa del piso donde marcaste la casa, igual que en el original.

## ¿Encontraste un error?

[Contalo acá](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod/issues) y sumá el final de tu archivo `console.txt`.

Más mods LX para dos: [github.com/litoxperaloca](https://github.com/litoxperaloca?tab=repositories). Si te arreglaron el coop, podés [invitarme un café](https://ko-fi.com/T2O829VMQJ).

### Licencia

**CC0 1.0 Universal**, dominio público. Ver [`LICENSE`](LICENSE).

<details>
<summary><b>Cómo está hecho</b></summary>

- El original guarda una sola pareja en una tabla global. `LXGF_Engine.lua` corre una copia entera y parcheada por cada jugador local, y cada copia conoce solo a su jugador.
- `42/media/lua/**/WP_*.lua` y `GF_*.lua`: parches de texto sobre los archivos del original. Los genera `_claude_work/scripts/gen_girlfriend_split.py`; no se editan a mano.
- `LXGF_Her.lua`: qué ve la pareja, quién es enemigo, asientos y puertas. `LXGF_Home.lua`: una sola mirada a la casa, hecha de a poco. `LXGF_Items.lua`: cómo era cada cosa prestada. `LXGF_Pad.lua`: ventanas y teclado con el mando. `LXGF_Options.lua`.
- `LXGF_Patch.lua`, `LXGF_Notice.lua` y `Translate/*/UI.json` también son generados (los textos salen de `textos.json`).

Desde `_claude_work`:

    python scripts/gen_girlfriend_split.py
    bash scripts/test_girlfriend_split.sh

La segunda corre también el original sin parches y verifica que cada error se reproduzca.

</details>

<p align="center"><sub>Mods hechos por <a href="https://github.com/litoxperaloca">litoxperaloca</a>, sin relación con The Indie Stone. Project Zomboid es de ellos y cada mod original es de su autor.</sub></p>
