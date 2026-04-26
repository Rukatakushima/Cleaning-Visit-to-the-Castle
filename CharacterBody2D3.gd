extends CharacterBody2D

func _process(delta):
	move_and_slide()
	for index in get_slide_collision_count():
		var collision := get_slide_collision(index)
		var body := collision.get_collider()
		print("The End")
		get_tree().change_scene_to_file("res://end.tscn")
