class_name TileMapReloader extends TileMapLayer
const TILEMAP = preload("uid://cnwkcrlbjina3")

	

func load_tileset() -> void:
	tile_set = TILEMAP


func _on_player_player_respawn() -> void:
	load_tileset()
