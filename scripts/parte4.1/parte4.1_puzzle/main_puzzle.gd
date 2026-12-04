extends Area2D

const ORIGEN = Vector2(217, 81) # esquina

var tiles = []
var solved = []
var mouse = false

@onready var ganar = $hasGanado
@onready var puzzle = $"."

@onready var blob = get_parent().get_node("BlobFeliz")
@onready var blob2 = get_parent().get_node("BlobNormal")

func _ready():
	blob.visible = false
	puzzle.visible = false
	ganar.visible = false
	
	await get_tree().create_timer(18).timeout
	puzzle.visible = true
	start_game()

func start_game():
	tiles = [$Tile1, $Tile2, $Tile3, $Tile4, $Tile5, $Tile6] 
	solved = tiles.duplicate()
	shuffle_tiles()
	
func shuffle_tiles():
	var previous = 99
	var previous_1 = 98
	for t in range(0,1000):
		var tile = randi() % 5
		if tiles[tile] != $Tile6 and tile != previous and tile != previous_1:
			var rows = int((tiles[tile].position.y - ORIGEN.y) / 250)
			var cols = int((tiles[tile].position.x - ORIGEN.x) / 250)
			check_neighbours(rows,cols)
			previous_1 = previous
			previous = tile
			
func _process(delta):
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and mouse:
		mouse = false
		var local_pos = get_local_mouse_position() - ORIGEN
		var rows = floori(local_pos.y / 250)
		var cols = floori(local_pos.x / 250)
		if rows >= 0 and rows < 2 and cols >= 0 and cols < 3:
			check_neighbours(rows, cols)
			if tiles == solved:
				ganar.visible = true
				await get_tree().create_timer(2).timeout
				puzzle.visible = false
				blob2.desaparecer()
				blob.mover()
				
func check_neighbours(rows, cols):
	if tiles.is_empty():
		return
	var empty = false
	var done = false
	var pos = rows * 3 + cols
	if pos >= 6:
		return
	while !empty and !done:
		var new_pos = tiles[pos].position
		if rows < 1:
			new_pos.y += 250
			empty = find_empty(new_pos, pos)
			new_pos.y -= 250
		if rows > 0 and !empty:
			new_pos.y -= 250
			empty = find_empty(new_pos, pos)
			new_pos.y += 250
		if cols < 2 and !empty:
			new_pos.x += 250
			empty = find_empty(new_pos, pos)
			new_pos.x -= 250
		if cols > 0 and !empty:
			new_pos.x -= 250
			empty = find_empty(new_pos, pos)
			new_pos.x += 250
		done = true
			
func find_empty(position,pos):
	var new_rows = int((position.y - ORIGEN.y) / 250)
	var new_cols = int((position.x - ORIGEN.x) / 250)
	var new_pos = new_rows * 3 + new_cols
	if new_pos >= 0 and new_pos < tiles.size():
		if tiles[new_pos] == $Tile6:
			swap_tiles(pos, new_pos)
			return true
	return false

func swap_tiles(tile_src, tile_dst):
	var temp_pos = tiles[tile_src].position
	tiles[tile_src].position = tiles[tile_dst].position
	tiles[tile_dst].position = temp_pos
	var temp_tile = tiles[tile_src]
	tiles[tile_src] = tiles[tile_dst]
	tiles[tile_dst] = temp_tile
	
func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		mouse = event
		
		
