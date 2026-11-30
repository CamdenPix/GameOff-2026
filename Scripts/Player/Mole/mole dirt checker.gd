class_name MoleDirt extends Area2D
var dirt_list: Array[Node2D] = []

func _on_body_entered(body: Node2D) -> void:
	if body is Dirt:
		dirt_list.append(body)
	pass # Replace with function body.


func _on_body_exited(body: Node2D) -> void:
	if dirt_list.has(body):
		dirt_list.remove_at(dirt_list.find(body))
	pass # Replace with function body.
