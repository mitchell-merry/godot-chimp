extends Node2D

@export var difficulty_option: OptionButton
@export var width_option: LineEdit
@export var height_option: LineEdit
@export var nums_option: LineEdit

var game_scene = preload("res://game.tscn")

func get_difficulty() -> Game.Difficulty:
	match difficulty_option.text:
		"Easy":
			return Game.Difficulty.EASY
		"Medium":
			return Game.Difficulty.MEDIUM
		"CHIMP":
			return Game.Difficulty.CHIMP
	
	push_error("Selected difficulty option %s could not be matched to a difficulty" % [difficulty_option.text])
	return Game.Difficulty.EASY

func _on_play_button_pressed() -> void:
	var game: Game = game_scene.instantiate()
	
	game.difficulty = get_difficulty()
	game.width = int(width_option.text)
	game.height = int(height_option.text)
	game.nums = int(nums_option.text)
	
	get_tree().change_scene_to_node(game)
	
