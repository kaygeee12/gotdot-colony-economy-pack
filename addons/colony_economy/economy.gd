extends Node
# Economy.gd - simple gold and resource tracker.
# Add as an Autoload in Project Settings so any script can use it.

signal gold_changed(new_amount)

var gold: int = 0

func add_gold(amount: int) -> void:
    gold += amount
    gold_changed.emit(gold)

func spend_gold(amount: int) -> bool:
    if gold < amount:
        return false
    gold -= amount
    gold_changed.emit(gold)
    return true