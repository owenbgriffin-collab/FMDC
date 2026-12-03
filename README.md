# Final Project : Iteration 2

- An implementation of the Final Project by Owen Griffin, Holden Hankins, Benjamin Lurton, and Charlie Rosales
- This project follows steps provides, the user stories as well as our own creative freedoms.

# Full Metal Dungeon Crawler

- Welcome to "Full Metal Dungeon Crawler" where your goal is to defeat the enemies and make it through each room!
- Attack the skeletons with you elemental weapons.
- Each enemy varient fights differently, so note their attack styles and stay aware!

# Controls

- WASD to move.
- Mouse to aim.
- Left mouse button - long ranged fire attack
- Middle mouse button - stun taser
- Right mouse button - shotgun

# Assets

- Shader assets were made by "pend00" and published under the CC0 license, "https://godotshaders.com/shader/vhs-and-crt-monitor-effect/"

- All other assets were created by us!

# Exporting

1. Create a folder at the root of the repository named "build", and inside it, create a folder called "linux" and a folder called "windows".
    - **You will need to create these folders manually because Godot will error and refuse to export if they don't exist.**
2. Open the project file in the Godot Editor (the project file can be found under project/) and go to Project -> Export.
3. Click Export All, then Release. Godot will then build the game for all supported systems.
    - You may need to install export templates. Godot can do this for you, under Editor -> Manage Export Templates.
4. Navigate to the folder build/ using your file manager. The resulting executables can be found under the folder that matches your operating system.
5. Run the executable and play!
