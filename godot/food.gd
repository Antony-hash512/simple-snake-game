extends ColorRect

const TILE_SIZE = 20
const SCREEN_WIDTH_TILES = floori(800.0 / TILE_SIZE)
const SCREEN_HEIGHT_TILES = floori(600.0 / TILE_SIZE)

func _ready():
	size = Vector2(TILE_SIZE, TILE_SIZE)
	color = Color.RED
	respawn([])

func respawn(snake_body):
	var new_pos = Vector2(randi() % SCREEN_WIDTH_TILES, randi() % SCREEN_HEIGHT_TILES) * TILE_SIZE

	# Make sure we don't spawn on the snake
	var is_on_snake = true
	while is_on_snake:
		is_on_snake = false
		for segment in snake_body:
			if segment.position == new_pos:
				new_pos = Vector2(randi() % SCREEN_WIDTH_TILES, randi() % SCREEN_HEIGHT_TILES) * TILE_SIZE
				is_on_snake = true
				break

	position = new_pos
