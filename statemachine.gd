extends Node
class_name SimpleStateMachine
# StateMachine.gd - tracks one state name (idle, harvest, rest...).

signal state_changed(old_state, new_state)

var current_state: String = ""

func change_state(new_state: String) -> void:
    if new_state == current_state:
        return
    var old_state := current_state
    current_state = new_state
    state_changed.emit(old_state, new_state)