<p align="center"><a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod"><img src=".github/img/portada.ru.jpg" alt="Girlfriend Mod Split. Каждому своя пара." width="100%"></a></p>

<p align="center">
  <a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod/archive/refs/heads/main.zip"><img src=".github/img/b-zip.ru.svg" alt="Скачать ZIP"></a>
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3828333447"><img src=".github/img/b-orig.ru.svg" alt="Оригинальный мод"></a>
  <a href="#mods"><img src=".github/img/b-todos.ru.svg" alt="Все моды LX"></a>
</p>

<div align="center">

[English](README.md) · [Español](README.es.md) · **Русский**

`Project Zomboid B42.23+` · `CC0` · [Что нового](CHANGELOG.md)

</div>

# LX Girlfriend Mod Split-Screen + Gamepad

[Girlfriend Mod (In the Spirit of Kate)](https://steamcommunity.com/sharedfiles/filedetails/?id=3828333447) на разделённом экране: у каждого игрока за одним ПК своя пара, и всё управляется своим геймпадом.

<table>
  <tr>
    <td width="33%" valign="top">У каждого игрока своя пара: имя, внешность, сумка, дом и приказы.</td>
    <td width="33%" valign="top">Меню, снаряжение, сумка и внешность на вашей части экрана, с геймпада.</td>
    <td width="33%" valign="top">Одолженное возвращается таким же: заряженное оружие, одежда с заплатками.</td>
  </tr>
</table>

> [!NOTE]
> **Ранняя версия (0.1.0).** Проверена пока вне игры: с её движком Lua, настоящим кодом Girlfriend Mod и одним–четырьмя имитированными геймпадами, в 1280x720 и 1920x1080. На сервере не проверялась.

<h3><img src=".github/img/t-hace.ru.svg" alt="Что делает" width="100%"></h3>

### Разделённый экран и геймпад

- **Каждому своя пара.** В оригинале она одна и на разделённом экране сама меняет хозяина, даже посреди дела. Каждый игрок может отключить свою.
- **Ваше колесо только ваше.** Геймпад игрока 2 открывал меню пары игрока 1.
- **Окна помещаются.** Снаряжение, сумка и внешность открываются на части экрана того, кто их открыл, в том числе вчетвером, и управляются геймпадом. Раньше нужна была мышь.
- **Имя с геймпада.** Экранная клавиатура игры, суженная под половину экрана.
- **Та же пара после смерти.** Если персонаж погиб, а пара жива, следующий продолжит с ней: сумка, снаряжение и дом сохранятся. Можно отключить.

### Вместе

- **Сражаются на одной стороне.** Пары помогают всем игрокам, не нападают друг на друга и оставляют места в машине игрокам.
- **Ладит с Bandits 2.** Этот мод больше не управляет парой как зомби, а она не нападает на его дружественных людей.

### Исправления

- **Одолженное не портится.** Патроны, магазин, модули, заточка, ремонт, заплатки, кровь и грязь возвращаются как были.
- **Зомби больше не пропадают.** Убирая старые копии пары, оригинал мог удалить обычного зомби в такой же одежде.
- **Урон от аварий остаётся.** Оригинал отключал его для всех машин, пока пара ехала.

### Внутри

- **Легче.** В нашем замере с 300 зомби рядом две пары обходятся дешевле, чем одна в оригинале.
- **Файлы Girlfriend Mod не распространяются.** Они читаются из вашей копии, меняются в памяти и запускаются оттуда. Если обновление изменит фрагмент, эта правка пропускается, и на экране появится сообщение.

<h3><img src=".github/img/t-mando.ru.svg" alt="С геймпада" width="100%"></h3>

| Где | Что делать |
|---|---|
| В игре | Удерживайте крестовину вверх, выберите правым стиком и отпустите. Рядом с машиной выберите в колесе имя пары. |
| Снаряжение и сумка | Крестовина вверх и вниз: выбор, влево и вправо: другой список. <kbd>A</kbd> отдать или взять, <kbd>LB</kbd> и <kbd>RB</kbd> вкладки. В сумке <kbd>X</kbd> отдаёт материалы или забирает всё. |
| Внешность | Крестовина: выбор и изменение, <kbd>LB</kbd> и <kbd>RB</kbd> поворачивают модель, <kbd>Y</kbd> применить, <kbd>X</kbd> вернуть исходный вид. <kbd>A</kbd> на имени: ввести. |
| Любое окно | <kbd>B</kbd> закрыть. |

С клавиатурой: нажмите <kbd>K</kbd>, как в оригинале.

<h3><img src=".github/img/t-instalar.ru.svg" alt="Установка" width="100%"></h3>

**Требует:** [Girlfriend Mod (In the Spirit of Kate)](https://steamcommunity.com/sharedfiles/filedetails/?id=3828333447).

1. **Скачайте ZIP.** В Steam мода пока нет: [скачайте его здесь](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod/archive/refs/heads/main.zip), распакуйте и скопируйте папку к своим модам, как описано ниже. В Steam подпишитесь на [Girlfriend Mod (In the Spirit of Kate)](https://steamcommunity.com/sharedfiles/filedetails/?id=3828333447).
2. **LX ставьте ниже.** В разделе **Mods** главного меню включите все, этот после Girlfriend Mod (In the Spirit of Kate). В `mod.info` это уже указано. Достаточно включить один раз для всех игроков. У сохранений свой список модов: измените его и там.

<details>
<summary><b>Установка вручную</b></summary>

1. Скачайте [ZIP](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod/archive/refs/heads/main.zip) и распакуйте его.
2. Переименуйте папку `LX_SPLITSCREEN_GAMEPAD_GirlfriendMod-main` в `LX_SPLITSCREEN_GAMEPAD_GirlfriendMod` и скопируйте её в папку модов:
   - Windows: `C:\Users\<вы>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
3. Должно получиться `...\Zomboid\mods\LX_SPLITSCREEN_GAMEPAD_GirlfriendMod\42\mod.info`. Запустите игру, откройте **Mods** и включите мод.

</details>

<h3><img src=".github/img/t-opciones.ru.svg" alt="Настройки" width="100%"></h3>

**Настройки > Моды > LX Girlfriend Mod**: пара для каждого игрока, та же пара для следующего персонажа, отношения с Bandits. Остальное по-прежнему на странице Girlfriend Mod в настройках песочницы.

### Ограничения

- Girlfriend Mod есть на английском и турецком. На других языках его меню остаются на английском. Тексты этого мода есть на русском, английском и испанском.
- Пара следит за тем этажом, где отмечен дом, как и в оригинале.

<a name="mods"></a>

<h3><img src=".github/img/t-suite.ru.svg" alt="Ещё моды для двоих" width="100%"></h3>

**Моды спрашивают, кто «игрок». Всегда отвечает первый.** Разделённый экран — режим с наибольшим числом ошибок в стабильной B42, а лучшие моды рассчитаны на одного игрока или на онлайн. С геймпадом ещё хуже: новое прицеливание не даёт даже выстрелить в лежащего зомби. Моды LX закрывают этот разрыв. Каждый работает отдельно: ставьте только то, что нужно.

<p align="center">
<a href="https://github.com/litoxperaloca/LX_SplitAim"><img src=".github/img/m-split-aim.jpg" alt="Split Aim. Снова попадайте по тому, кто ползёт у ваших ног." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BanditsSplit"><img src=".github/img/m-bandits-split.jpg" alt="Bandits Split. Бандиты наконец знают, что вас двое." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad"><img src=".github/img/m-extraction.jpg" alt="Extraction Mode. Вошли вдвоём. Вышли вдвоём." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TaxiDriver"><img src=".github/img/m-taxi-driver.jpg" alt="Taxi Driver. Такси посреди апокалипсиса." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS"><img src=".github/img/m-juan-de-los-muertos.jpg" alt="Juan de los Muertos. Убиваем ваших близких. Чем могу помочь?" width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_ALifeSplit"><img src=".github/img/m-a-life-split.jpg" alt="A-Life Split. NPC видят вас обоих. И действуют соответственно." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_CoopFixes"><img src=".github/img/m-coop-fixes.jpg" alt="Co-op Fixes. Этот мод ставьте первым." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HeliPackSplit"><img src=".github/img/m-heli-pack.jpg" alt="Heli Pack Split. Второй игрок тоже летает." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE"><img src=".github/img/m-joyride.jpg" alt="Joyride Split. Один ведёт. Другой стреляет с крыши." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand"><img src=".github/img/m-companion-command.jpg" alt="Companion Command. По отряду на каждого." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING"><img src=".github/img/m-quick-build.jpg" alt="Quick Build. Стройте без гигантского окна." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE"><img src=".github/img/m-starter-kit.jpg" alt="Starter Kit. Дробовик, мачете и рюкзак с первой минуты." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE"><img src=".github/img/m-skills-boost.jpg" alt="Skills Boost. Начните с боя, а не с прокачки." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NextGenNPCSplit"><img src=".github/img/m-nextgen-npc.jpg" alt="NextGen NPC Split. Эми готовит на вас обоих." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC"><img src=".github/img/m-living-npc.jpg" alt="Living NPC Split. Две семьи. Один экран." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend"><img src=".github/img/m-revive-friend.jpg" alt="Revive Friend Split. Одна кнопка, чтобы поднять друга." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo"><img src=".github/img/m-yo-te-llevo.jpg" alt="Yo Te Llevo Split. Рана в ноге? Забирайся на плечо." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL"><img src=".github/img/m-last-hospital.jpg" alt="Last Hospital Split. Одна история на двоих." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me"><img src=".github/img/m-stay-with-me.jpg" alt="Stay With Me Split. Она остаётся с вами обоими." width="15%"></a>
<img src=".github/img/m-girlfriend-aca.jpg" alt="Girlfriend Mod Split. Каждому своя пара." width="15%">
<a href="https://github.com/litoxperaloca/LX_TheodoreSplit"><img src=".github/img/m-theodore.jpg" alt="Theodore Split. Ваш сын наконец видит вас обоих." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NPCBasesSplit"><img src=".github/img/m-npc-bases.jpg" alt="NPC Bases Split. Карта заселяется, пока вы путешествуете." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HydeCoSplit"><img src=".github/img/m-underground.jpg" alt="Knox Underground Split. Спускайтесь вдвоём. У каждого своя маска." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER"><img src=".github/img/m-texture-optimizer.jpg" alt="Texture Optimizer. Появилась машина, а экран не замер." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_GunworksSplit"><img src=".github/img/m-gunworks.jpg" alt="Gunworks Split. Граната падает туда, куда вы целитесь." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_LifestyleSplit"><img src=".github/img/m-lifestyle.jpg" alt="Lifestyle Split. Танцуйте вместе. Мир уже кончился." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_RasBodySplit"><img src=".github/img/m-ras-body.jpg" alt="ra’s Body Split. Второй игрок вернётся таким, каким вы его оставили." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp"><img src=".github/img/m-bandits-vehicles.jpg" alt="Bandits Vehicles Split. Они едут на машинах. И теперь за вами обоими." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs"><img src=".github/img/m-low-pc.jpg" alt="Better Performance. Пусть гора трупов не тормозит игру." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE"><img src=".github/img/m-split-performance.jpg" alt="Split-Screen Performance. Игра рисует всё дважды. Мод распределяет эту работу." width="15%"></a>
</p>

<details>
<summary><b>Что делает каждый</b></summary>

- [LX Split Aim](https://github.com/litoxperaloca/LX_SplitAim). Снова попадайте по тому, кто ползёт у ваших ног.
- [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit). Бандиты наконец знают, что вас двое.
- [LX Extraction Mode Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad). Вошли вдвоём. Вышли вдвоём.
- [LX Taxi Driver](https://github.com/litoxperaloca/LX_TaxiDriver). Такси посреди апокалипсиса.
- [LX Juan de los Muertos](https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS). Убиваем ваших близких. Чем могу помочь?
- [LX A-Life Split-Screen Fix](https://github.com/litoxperaloca/LX_ALifeSplit). NPC видят вас обоих. И действуют соответственно.
- [LX Coop Fixes](https://github.com/litoxperaloca/LX_CoopFixes). Этот мод ставьте первым.
- [LX Heli Pack Split-Screen Fix](https://github.com/litoxperaloca/LX_HeliPackSplit). Второй игрок тоже летает.
- [LX Joyride Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE). Один ведёт. Другой стреляет с крыши.
- [LX Companion Command Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand). По отряду на каждого.
- [LX Split-Screen Quick Build](https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING). Стройте без гигантского окна.
- [LX Split-Screen Welcome Package](https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE). Дробовик, мачете и рюкзак с первой минуты.
- [LX Split-Screen Skills Boost](https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE). Начните с боя, а не с прокачки.
- [LX NextGen NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_NextGenNPCSplit). Эми готовит на вас обоих.
- [LX Living NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC). Две семьи. Один экран.
- [LX Revive Friend Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend). Одна кнопка, чтобы поднять друга.
- [LX Yo Te Llevo Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo). Рана в ноге? Забирайся на плечо.
- [LX Last Hospital Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL). Одна история на двоих.
- [LX Stay With Me Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me). Она остаётся с вами обоими.
- [LX Theodore Split-Screen Fix](https://github.com/litoxperaloca/LX_TheodoreSplit). Ваш сын наконец видит вас обоих.
- [LX NPC Bases Split-Screen Fix](https://github.com/litoxperaloca/LX_NPCBasesSplit). Карта заселяется, пока вы путешествуете.
- [LX HydeCo Underground Split-Screen Fix](https://github.com/litoxperaloca/LX_HydeCoSplit). Спускайтесь вдвоём. У каждого своя маска.
- [LX Split-Screen Texture Optimizer](https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER). Появилась машина, а экран не замер.
- [LX Gunworks Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_GunworksSplit). Граната падает туда, куда вы целитесь.
- [LX Lifestyle Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_LifestyleSplit). Танцуйте вместе. Мир уже кончился.
- [LX ra's Body Mod Split-Screen Fix](https://github.com/litoxperaloca/LX_RasBodySplit). Второй игрок вернётся таким, каким вы его оставили.
- [LX Bandits Vehicles Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp). Они едут на машинах. И теперь за вами обоими.
- [LX Better Performance on Low PCs](https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs). Пусть гора трупов не тормозит игру.
- [LX Split-Screen Performance](https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE). Игра рисует всё дважды. Мод распределяет эту работу.

</details>

Нашли ошибку? [Напишите здесь](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod/issues) и приложите конец файла `console.txt`.

Если эти моды починили ваш кооп, можете угостить меня кофе.

<a href="https://ko-fi.com/T2O829VMQJ"><img src=".github/img/b-cafe.ru.svg" alt="Угостить кофе"></a>

### Лицензия

**CC0 1.0 Universal**, общественное достояние. Делайте что угодно: копируйте, меняйте, добавляйте в сборки, публикуйте, продавайте. Разрешение и указание автора не нужны, но всегда приятны. См. [`LICENSE`](LICENSE).

<p align="center"><sub>Моды сделал <a href="https://github.com/litoxperaloca">litoxperaloca</a>, без связи с The Indie Stone. Project Zomboid принадлежит им, а каждый оригинальный мод — его автору.</sub></p>
