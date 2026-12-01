@tool
class_name TileMapReloader extends TileMapLayer
var original_cells = {}
signal turn_my_dirt_off
signal turn_my_dirt_on
func _ready():
	for cell in get_used_cells():
		original_cells[cell] = [
			get_cell_source_id(cell),
			get_cell_atlas_coords(cell),
			get_cell_alternative_tile(cell)
		]

func reset_tiles():
	clear()
	for cell in original_cells:
		var data = original_cells[cell]
		set_cell(cell, data[0], data[1], data[2])


func _on_player_player_respawn() -> void:
	reset_tiles()
	pass # Replace with function body.


func _on_player_turn_dirt_collison_off() -> void:
	turn_my_dirt_off.emit()
	pass
	#for cell in get_used_cells():
		#if cell is Dirt:
			#cell.turn_collison_off()


func _on_player_turn_dirt_collison_on() -> void:
	turn_my_dirt_on.emit()
	pass # Replace with function body.
