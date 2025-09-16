extends TileMapLayer


var highlighted_tile_position: Vector2i = Vector2i(-1, -1)
var highlight_tile_id:Vector2i = get_cell_atlas_coords(Vector2i(6, 9))  # Ensure this is a valid and visible tile ID

func highlight_tile(coords: Vector2i):
	set_cell(coords, 0, Vector2i(6,9))
	
func unhighlight_tile(coords: Vector2i):
	set_cell(coords, -1)
