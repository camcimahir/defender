# Defender

![Defender gameplay preview](previewGif.gif)

Defender is a small top-down survival defense game built in Godot by a team of four. Players move around the map, place defenses, and survive waves of zombies while protecting the restaurant.

Play the game here: [Defender on itch.io](https://camcimahir.itch.io/defender)

## My Contributions

- Implemented player movement using Godot input vectors and `CharacterBody2D` physics.
- Worked on zombie movement logic that switches targets between the player and the main objective based on proximity.
- Built zombie spawning behavior with an asynchronous spawn loop, randomized edge spawning, and spawn intervals that decay over time.
- Added collision feedback with direction-based knockback when zombies collide with the player.
- Collaborated with a four-person team using Git to manage merges and project assets.

## Tech

- Godot 4
- GDScript
- HTML5 export

## Controls

- `WASD` to move
- `E` / `Q` or left click to change hotbar selection
- Mouse wheel to rotate buildings
- `Space` to build
- `F` to interact
