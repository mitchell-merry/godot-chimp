extends Node2D

class_name Game

@export var width: int
@export var height: int
@export var nums: int

@export var board_node: VBoxContainer
@export var time_node: Label
@export var timer_node: Timer
@export var results_node: Control

var main_menu_scene = preload("res://menu.tscn")

var row_scene = preload("res://row.tscn")
var button_scene = preload("res://chimp_button.tscn")

var button_hidden = preload("res://button_hidden.tres")
var button_misclicked = preload("res://button_misclicked.tres")
var button_showing = preload("res://button_showing.tres")

var all_buttons: Array[ChimpButton] = []
var next_button = 1

var total_time: float = 0

enum GameState { BEFORE_CLICK, PLAYING, GAME_OVER, GAME_WIN }
var game_state = GameState.BEFORE_CLICK


enum Difficulty { EASY, MEDIUM, CHIMP }
@export var difficulty: Difficulty = Difficulty.EASY

func _ready() -> void:
	init_game()

func _process(delta: float) -> void:
	if game_state == GameState.BEFORE_CLICK || game_state == GameState.PLAYING:
		total_time += delta

func hide_all_buttons():
	for button in all_buttons:
		button.text = ""
		button.theme = button_hidden
	

func button_pressed(pressed_button: ChimpButton, value: int):
	if pressed_button.clicked:
		print("a button that was already pressed was pressed %d" % [value])
		return
	
	print("a button was pressed %d" % [value])
	pressed_button.clicked = true
	
	if game_state == GameState.GAME_OVER || game_state == GameState.GAME_WIN:
		return
	
	if value != next_button:
		pressed_button.theme = button_misclicked
		pressed_button.show_value()
			
		for button in all_buttons:
			if not button.clicked:
				button.show_value()
			
		game_over()
		return
		
	if next_button == 1:
		game_state = GameState.PLAYING
		hide_all_buttons()
	
	pressed_button.add_theme_color_override("color", Color.RED)
	pressed_button.theme = button_showing
	
	if next_button == nums:        
		game_win()
		return
	
	next_button += 1

func back_to_menu() -> void:
	get_tree().change_scene_to_file("res://menu.tscn")

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("restart"):
		restart()
		
	if event.is_action_pressed("back_to_menu"):
		back_to_menu()

func init_game() -> void:
	game_state = GameState.BEFORE_CLICK
	
	var board = []
	for y in height:
		var row = []
		board.push_back(row)
		for x in width:
			row.push_back(0)
	
	var i = 0
	while i < nums:
		var x = randi_range(0, width-1)
		var y = randi_range(0, height-1)
		
		if board[y][x] != 0:
			continue
		
		board[y][x] = i + 1
		i += 1
	
	for y in height:
		var row = row_scene.instantiate()
		board_node.add_child(row)
		for x in width:
			var button: ChimpButton = button_scene.instantiate()
			
			var num = board[y][x]
			button.value = num
			
			if num > 0:
				button.theme = button_showing
				button.show_value()
			else:
				button.theme = button_hidden
			
			row.add_child(button)
			all_buttons.push_back(button)
			button.connect("button_down", func(): button_pressed(button, num))
	
	if difficulty == Difficulty.CHIMP:
		timer_node.start(0.5)
	
	total_time = 0

func restart() -> void:
	for child in board_node.get_children():
		child.queue_free()
	
	results_node.visible = false
	time_node.text = ""
	all_buttons = []
	next_button = 1
	
	init_game()

func game_win() -> void:
	game_state = GameState.GAME_WIN
	results_node.visible = true
	results_node.get_node("GameOverOrWin").text = "You Won"
	time_node.text = "%.2f" % [total_time]

func game_over() -> void:
	game_state = GameState.GAME_OVER
	results_node.visible = true
	results_node.get_node("GameOverOrWin").text = "Game Over"

func _on_chimp_timer_timeout() -> void:
	if game_state == GameState.BEFORE_CLICK:
		hide_all_buttons()
