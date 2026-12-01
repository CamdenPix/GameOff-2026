class_name Unlocks extends Node
@export var dashing: bool = false
@export var penguin: bool = true
@export var sugar_glider: bool = false
@export var mole: bool = false


func _process(delta: float) -> void:
	if Input.is_key_pressed(KEY_J):
		dashing = true
