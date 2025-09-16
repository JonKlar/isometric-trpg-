extends TileMapLayer

@onready var effect_layer = $EffectLayer
var cells_alpha = {}

func _tile_data_runtime_update(coords: Vector2i, tile_data: TileData) -> void:
	tile_data.modulate.a = cells_alpha.get(coords, 1.0)


func _use_tile_data_runtime_update(coords: Vector2i) -> bool:
	return cells_alpha.has(coords)


func make_tile_transparent(coord: Vector2i):
			cells_alpha[coord] = cells_alpha.get(coord, 1.0) - 0.5
			notify_runtime_tile_data_update()

func make_tile_solid(coord: Vector2i):
			cells_alpha[coord] = cells_alpha.get(coord, 1.0) + 0.5
			notify_runtime_tile_data_update()

func highlight_tile(coords: Vector2i):
	effect_layer.highlight_tile(coords)
func unhighlight_tile(coords: Vector2i):
	effect_layer.unhighlight_tile(coords)
