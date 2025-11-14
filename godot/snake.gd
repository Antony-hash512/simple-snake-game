extends Node2D

signal dead

const TILE_SIZE = 20
const SCREEN_WIDTH = 800
const SCREEN_HEIGHT = 600

var segments = []
var direction = Vector2.RIGHT
var can_change_direction = true

func _ready():
	var head_pos = Vector2(10, 4) * TILE_SIZE
	var head = ColorRect.new()
	head.size = Vector2(TILE_SIZE, TILE_SIZE)
	head.color = Color.GREEN
	head.position = head_pos
	segments.append(head)
	add_child(head)

	# Initial body
	for i in range(1, 3):
		grow()

func _input(event):
	if can_change_direction:
		if event.is_action_pressed("ui_right") and direction != Vector2.LEFT:
			direction = Vector2.RIGHT
			can_change_direction = false
		elif event.is_action_pressed("ui_left") and direction != Vector2.RIGHT:
			direction = Vector2.LEFT
			can_change_direction = false
		elif event.is_action_pressed("ui_up") and direction != Vector2.DOWN:
			direction = Vector2.UP
			can_change_direction = false
		elif event.is_action_pressed("ui_down") and direction != Vector2.UP:
			direction = Vector2.DOWN
			can_change_direction = false

func update():
	can_change_direction = true
	var new_head_pos = segments[0].position + direction * TILE_SIZE

	# Screen Wrap
	if new_head_pos.x < 0:
		new_head_pos.x = SCREEN_WIDTH - TILE_SIZE
	elif new_head_pos.x >= SCREEN_WIDTH:
		new_head_pos.x = 0
	if new_head_pos.y < 0:
		new_head_pos.y = SCREEN_HEIGHT - TILE_SIZE
	elif new_head_pos.y >= SCREEN_HEIGHT:
		new_head_pos.y = 0

	# Check for self-collision
	for i in range(1, segments.size()):
		if segments[i].position == new_head_pos:
			emit_signal("dead")
			return

	# Move body
	for i in range(segments.size() - 1, 0, -1):
		segments[i].position = segments[i-1].position

	# Move head
	segments[0].position = new_head_pos

func get_head_position():
	return segments[0].position

func grow():
	var tail = segments[segments.size() - 1]
	var new_segment = ColorRect.new()
	new_segment.size = Vector2(TILE_SIZE, TILE_SIZE)
	new_segment.color = Color.GREEN
	new_segment.position = tail.position # Will be corrected on next update
	segments.append(new_segment)
	add_child(new_segment)

func get_body_segments():
	return segments
