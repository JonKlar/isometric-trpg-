extends Node2D

var mapSize: Vector3i = Vector3i(9,9,3)
var mapLayers: Array = []
var highlightedTile: Vector3i = Vector3i(-1,-1,-1)
var showHighlight: bool = false
var targetTile: Vector3i = Vector3i(-1,-1,-1)

const NULL3: Vector3i = Vector3i(-1,-1,-1)
const NULL2: Vector2i = Vector2i(-1,-1)
const NULLCELLSOURCE = -1

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	for child in self.get_children():
		if child is TileMapLayer:
			mapLayers.append(child)
			
#func _input(event):
	#if(Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)):
		#var mousePos = get_local_mouse_position()
		#var tileMapPos = mapLayers[0].local_to_map(mousePos)
		#var topLayer = getTopCellAtCoord(tileMapPos)
		#set_highlighted_tile(Vector3i(tileMapPos.x, tileMapPos.y, topLayer))

func _process(_float):
	var mousePos = get_local_mouse_position()
	var tileMapPos = mapLayers[0].local_to_map(mousePos)
	var topLayer = getTopCellAtCoord(tileMapPos)
	set_highlighted_tile(Vector3i(tileMapPos.x, tileMapPos.y, topLayer))
		
func getTopCellAtCoord(coords: Vector2i):
	var topLayer: int = -1 
	for layer in mapLayers.size():
		if coords in mapLayers[layer].get_used_cells():
			topLayer = layer
	return(topLayer)
	
func set_highlighted_tile(coord: Vector3i):
	if (coord != highlightedTile) and (coord.z >= 0):
		mapLayers[coord.z].highlight_tile(Vector2i(coord.x, coord.y))
		mapLayers[highlightedTile.z].unhighlight_tile(Vector2i(highlightedTile.x, highlightedTile.y))
		highlightedTile = coord
		
func set_overlapping_tiles_transparent(top_layer: int, mouse_pos:Vector2):
	for layer in range((top_layer + 1), mapLayers.size()):
		var tile_map_pos = mapLayers[layer].local_to_map(mouse_pos)
		mapLayers[layer].make_tile_transparent(tile_map_pos)
		
func set_overlapping_tiles_solid(top_layer: int, mouse_pos:Vector2):
	for layer in range((top_layer + 1), mapLayers.size()):
		var tile_map_pos = mapLayers[layer].local_to_map(mouse_pos)
		mapLayers[layer].make_tile_solid(tile_map_pos)
