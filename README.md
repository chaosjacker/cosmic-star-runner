# Cosmic Star Runner

A 2D endless runner made with Godot 4.
Jump over meteors, collect star fragments.

## Controls
- Space / W / Up : Jump

## Project structure

```
cosmic-star-runner/
├── project.godot        ← Godot project file (1280×720)
├── scripts/
│   ├── player.gd        ← player controller
│   ├── obstacle.gd      ← meteor obstacle (ends the run on hit)
│   └── collectible.gd   ← star fragment pickup (+10 score)
├── player_blonde.png    ← player sprites
├── player_purple.png
└── player_white.png
```

## Status

Work in progress / learning project. Note: `project.godot` points the main
scene at `res://scenes/game.tscn`, which is not in the repository yet, so the
project does not run as-is until that scene is added.

## Note
Original placeholder assets for learning. Not affiliated with any official IP.
