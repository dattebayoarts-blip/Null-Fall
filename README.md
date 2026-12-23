Null // Fall

*Also known as "Fall of the Null"*

A 2D platformer set in a retro sci-fi industrial complex. You are trying to escape, find out how you got here, and find out what keeps you from leaving.

I made this game because i love gaming, art and coding and who doesn't free stuff.

Status: in development. Things will change, and some systems are unfinished (see the [Plans](#Plans)).

Features

- Movement: run, jump (variable height), wall jump, and a dash with a cooldown (one air dash per jump)
- Coins: collect them, with a live counter in the HUD
- Portals: move from level to level
- Death screen: fall off the map, see "You Died", and retry the level
- Pause menu: press Esc to pause, then resume, restart the level, or quit to the menu
- Parallax backgrounds and animated objects

Controls

 Movement: `A` / `D` or `←` / `→` 
 Jump: `Space` or `Enter` 
 Wall jump: Jump while touching a wall in the air 
 Dash: `Shift` 
 Open chest: `W` 
 Pause: `Esc` 

Run it
You can play it on itch. io with the following link: https://grinz-911.itch.io/null-fall


Requirements: [Godot 4.7](https://godotengine.org/) (the project uses the Compatibility renderer, so it also runs in the browser).

1. Download or clone this repository.
2. Install Godot.
3. Open Godot and click 'Import' in the top right corner.
4. Select the `project.godot` file, then click 'Import & Edit'.
5. Press 'F5' to play.


Project structure:


Assets/     art, fonts, and other third-party resources
Scenes/     Levels, Player, Objects, UI, Background
Scripts/    Player, Objects, System
Shaders/    shaders
addons/     editor plugins


Plans:

- [x] Player movement (run, jump, wall jump, dash)
- [x] Coins and HUD counter
- [x] Portals between levels
- [x] Death screen with retry
- [x] Pause menu
- [x] Chests with random rewards
- [ ] Locked doors, treadmills and moving platforms
- [ ] Crushers, health and hearts display
- [ ] Options and Continue button on the start screen

Contributing:

Pull requests are open. If you want to change something, please discuss it first by opening an issue.

License

The code is released under the [MIT License](https://choosealicense.com/licenses/mit/). Third-party art and fonts keep their own licenses (see [Credits](#credits)).

Credits

- Environment art: [CraftPix](https://craftpix.net/), used under the [CraftPix license](https://craftpix.net/file-licenses/)
- Font: [Future Millennium](https://www.dafont.com/futuremillennium.font)
- Character sprites: (`Assets/Charecters/protagonist`): *TODO: add the author and link*
- Engine: [Godot](https://godotengine.org/) (MIT)
- Tools: [GDQuest GDScript formatter](https://github.com/GDQuest) (MIT) and Godot Super Wakatime by BudzioT (MIT)
