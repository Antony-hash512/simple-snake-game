extends Node2D

const Snake = preload("res://snake.gd")
const Food = preload("res://food.gd")

@onready var score_label = $ScoreLabel
@onready var game_over_label = $GameOverLabel
@onready var game_timer = $GameTimer

var snake
var food
var score = 0

func _ready():
	new_game()

func new_game():
	score = 0
	score_label.text = "Score: 0"
	game_over_label.hide()

	if snake:
		snake.queue_free()
	if food:
		food.queue_free()

	snake = Snake.new()
	snake.name = "Snake"
	snake.connect("dead", Callable(self, "_on_snake_dead"))
	add_child(snake)

	food = Food.new()
	food.name = "Food"
	add_child(food)
	food.respawn(snake.get_body_segments())

	game_timer.start()

func _on_GameTimer_timeout():
	if game_over_label.visible:
		return

	snake.update()

	# Check for food collision
	if snake.get_head_position() == food.position:
		snake.grow()
		score += 1
		score_label.text = "Score: " + str(score)
		food.respawn(snake.get_body_segments())

func _on_snake_dead():
	game_over_label.show()
	game_timer.stop()

func _input(event):
	if game_over_label.visible and event.is_action_pressed("ui_accept"): # 'ui_accept' is usually Space or Enter
		new_game()
	# In Godot 4, 'R' is not mapped by default. We'll use the standard accept button.
	# For a custom 'R' key, you would need to add it to the Input Map in project settings.
	# The label says 'R', so let's check for that keycode specifically.
	if game_over_label.visible and event is InputEventKey and event.pressed:
		if event.keycode == KEY_R:
			new_game()
