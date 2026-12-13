extends Node3D
class_name ResourceNode
# ResourceNode.gd - a harvestable resource that slowly regrows.
# Attach to any Node3D (tree, crop, ore). Workers call harvest().

@export var resource_name: String = "wood"
@export var max_amount: float = 100.0
@export var regen_per_second: float = 1.0
@export var gold_value: int = 2

var amount: float = 100.0

func _ready() -> void:
    amount = max_amount
    add_to_group("resources")

func _process(delta: float) -> void:
    amount = min(amount + regen_per_second * delta, max_amount)

func harvest(requested: int) -> int:
    var taken: int = int(min(requested, floor(amount)))
    amount -= taken
    return taken