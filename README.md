# vision-maze

![screenshot showing a wall in the maze, with a Vision placed on it. a green crystal can be seen through the Vision.](https://cdn.hackclub.com/01a21736-e5bd-74db-a436-88f0eac20adf/vision-maze-cover.png)

A 3D maze game with the ability to peek through walls. Find the only colorful object in the maze to complete the level. One day, we might even see cursor locking, but for now, crappy keyboard controls are enforced for the player's camera. It is available at [itch.io](https://strawberryp.itch.io/vision-maze).

Usually, mazes are made to be, well, repetitive. I wanted to partially fix this with **Visions**, frames you can place on a wall to peek through it. This can be used for orientation, avoiding dead ends or solving puzzles (when I add those...).

## Controls

- W,A,S,D - movement
- Q,E - look to the left/right
- Right mouse button - if you are in range, place a Vision on the wall you're looking at.
- T, mouse scroll down - look up
- G, mouse scroll up - look down
- J,K - move the floating Vision in the starting area (for testing)

## Development

Clone this repository and open the project in Godot.

Maze levels are built out of Wall objects, which are on a 4.5 grid in order to overlap their corners. The grid isn't manipulated manually; change the editor_x, editor_z and editor_rotation in the Inspector.
