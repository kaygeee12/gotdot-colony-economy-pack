# Godot 4 Colony Economy Starter Pack

Three small, reusable scripts for resource and colony-management games.

## Included
- Economy.gd: gold tracker with add/spend and a change signal.
- ResourceNode.gd: harvestable resource that regrows over time.
- StateMachine.gd: minimal state tracker for worker behavior.

## Setup
1. Copy the addons/colony_economy folder into your project's addons folder.
2. Project > Project Settings > Autoload: add res://addons/colony_economy/economy.gd as "Economy".
3. Attach ResourceNode.gd to any Node3D, such as a tree or ore node.
4. Call Economy.add_gold(5) from any script.

## Requirements
Godot 4.x

## License

This project is licensed under the MIT License.

See the LICENSE file for details.