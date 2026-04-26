extends CanvasLayer

func _on_start_game_pressed():
	get_tree().change_scene_to_file("res://node_2d.tscn")

func _on_exit_pressed():
	get_tree().quit()
