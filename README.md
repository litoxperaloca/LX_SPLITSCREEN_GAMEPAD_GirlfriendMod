<div align="center">

**English** · [Español](README.es.md) · [Русский](README.ru.md)

`Project Zomboid B42.23+` · `CC0` · [What's new](CHANGELOG.md)

</div>

# LX Girlfriend Mod Split-Screen + Gamepad

[Girlfriend Mod (In the Spirit of Kate)](https://steamcommunity.com/sharedfiles/filedetails/?id=3828333447) in split-screen: every player on the same PC has their own partner, and runs everything with their own controller.

<p align="center"><img src="42/poster.png" alt="Two split-screen halves, each with a player and their partner" width="360"></p>

<table>
  <tr>
    <td width="33%" valign="top">Your own partner, with their name, looks, bag, home and orders.</td>
    <td width="33%" valign="top">The menu, gear, bag and appearance windows fit your part of the screen.</td>
    <td width="33%" valign="top">What you lend comes back the same: loaded guns, patched clothes, sharp tools.</td>
  </tr>
</table>

> [!NOTE]
> **Early version (0.1.0).** So far tested outside the game, with its Lua engine, the real code of Girlfriend Mod and one to four simulated controllers, at 1280x720 and 1920x1080. Not tested on a server.

## What it does

- **One partner each.** In the original there is a single one, and in split-screen she switches owner by herself, even halfway through a chore. Each player can turn theirs off.
- **Your wheel is yours.** Player 2's controller used to open the menu of player 1's partner.
- **Windows that fit.** Gear, bag and appearance open inside the part of whoever opened them, also with four players, and work with a controller. They were mouse only.
- **Names with the controller.** The game's on-screen keyboard, narrowed to fit half a screen.
- **They fight on the same side.** Partners help every player, never attack another partner, and leave car seats for the players.
- **Nothing gets lost when you lend.** Ammo, magazine, attachments, sharpness, repairs, patches, blood and dirt come back as they were.
- **No more missing zombies.** To clean up old copies of the partner, the original could delete an ordinary zombie wearing the same clothes.
- **Crash damage stays on.** The original turned it off for every car in the game while the partner travelled.
- **Same partner after a death.** If your character dies and the partner is alive, the next one keeps them, with bag, gear and home. Can be turned off.
- **Gets along with Bandits 2.** That mod no longer handles the partner as a zombie, and the partner does not attack its friendly people.
- **Lighter.** In our bench, with 300 zombies around, two partners cost less than one in the original.
- **Nothing of Girlfriend Mod is redistributed.** Its files are read from your installed copy, patched in memory and run from there. If an update changes a snippet, that patch is skipped and you are told on screen.

The full list of fixes is in [What's new](CHANGELOG.md).

## With a controller

| Where | What to do |
|---|---|
| Playing | Hold D-pad up, point with the right stick and release. Next to a vehicle, choose the partner's name in that wheel. |
| Gear and bag | D-pad up and down choose, left and right change list. <kbd>A</kbd> gives or takes, <kbd>LB</kbd> and <kbd>RB</kbd> change tab. In the bag, <kbd>X</kbd> gives materials or takes everything. |
| Appearance | D-pad to choose and change, <kbd>LB</kbd> and <kbd>RB</kbd> turn the model, <kbd>Y</kbd> applies, <kbd>X</kbd> restores the default look. <kbd>A</kbd> on the name writes it. |
| Any window | <kbd>B</kbd> closes. |

With a keyboard: press <kbd>K</kbd>, as in the original.

## Install

**Needs:** [Girlfriend Mod (In the Spirit of Kate)](https://steamcommunity.com/sharedfiles/filedetails/?id=3828333447).

1. Subscribe to the original on Steam.
2. [Download this one](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod/archive/refs/heads/main.zip). It is not on Steam yet.
3. In **Mods**, in the main menu, enable both and leave this one below. Existing saves keep their own list: change it there too.

<details>
<summary><b>Install by hand</b></summary>

1. Download [the ZIP](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod/archive/refs/heads/main.zip) and unzip it.
2. Rename the folder `LX_SPLITSCREEN_GAMEPAD_GirlfriendMod-main` to `LX_SPLITSCREEN_GAMEPAD_GirlfriendMod` and copy it to your mods folder:
   - Windows: `C:\Users\<you>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
3. You should end up with `...\Zomboid\mods\LX_SPLITSCREEN_GAMEPAD_GirlfriendMod\42\mod.info`.

</details>

## Options

In **Options > Mods > LX Girlfriend Mod**: a partner for each player, same partner for your next character, and getting along with Bandits. Everything else is still in the sandbox page of Girlfriend Mod.

## Known limits

- Girlfriend Mod comes in English and Turkish. In other languages its own menus stay in English. This mod's texts are in English, Spanish and Russian.
- The partner looks after the floor where the home was set, as in the original.

## Found a bug?

[Tell me here](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod/issues) and attach the end of your `console.txt`.

More LX mods for two players: [github.com/litoxperaloca](https://github.com/litoxperaloca?tab=repositories). If they made your co-op work, you can [buy me a coffee](https://ko-fi.com/T2O829VMQJ).

### License

**CC0 1.0 Universal**, public domain. See [`LICENSE`](LICENSE).

<details>
<summary><b>How it is made</b></summary>

- The original keeps one partner in one global table. `LXGF_Engine.lua` runs a whole patched copy of it per local player, and each copy only knows its own player.
- `42/media/lua/**/WP_*.lua` and `GF_*.lua`: text patches over the original files, written by `_claude_work/scripts/gen_girlfriend_split.py`. Do not edit by hand.
- `LXGF_Her.lua`: what the partner sees, who is an enemy, seats and doors. `LXGF_Home.lua`: one survey of the house, done bit by bit. `LXGF_Items.lua`: what each lent item was like. `LXGF_Pad.lua`: windows and keyboard with a controller. `LXGF_Options.lua`.
- `LXGF_Patch.lua`, `LXGF_Notice.lua` and `Translate/*/UI.json` are generated too (texts come from `textos.json`).

From `_claude_work`:

    python scripts/gen_girlfriend_split.py
    bash scripts/test_girlfriend_split.sh

The second one also runs the original without patches and checks that each bug shows up there.

</details>

<p align="center"><sub>Mods by <a href="https://github.com/litoxperaloca">litoxperaloca</a>, not affiliated with The Indie Stone. Project Zomboid is theirs and each original mod belongs to its author.</sub></p>
