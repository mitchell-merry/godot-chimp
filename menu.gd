extends Control

@export var main_menu_node: Node2D
@export var play_menu_node: Node2D

enum MenuState { MAIN, PLAY, SETTINGS }
var menu_state = MenuState.MAIN

func go_to_play_menu() -> void:
	menu_state = MenuState.PLAY
	main_menu_node.visible = false
	play_menu_node.visible = true

func go_to_main_menu() -> void:
	menu_state = MenuState.MAIN
	main_menu_node.visible = true
	play_menu_node.visible = false

func _back_to_main():
	go_to_main_menu()

func _on_play_pressed():
	go_to_play_menu()
