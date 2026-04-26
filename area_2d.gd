extends Area2D

var s = 5
var pos
var start
var t = 0

func _ready():
	start=global_position
	pos=get_global_mouse_position()
	
func  _physics_process(delta):
	t += 1
	if pos<start:
		position -= transform.x*s
		$Sprite2D.scale.x = -0.5
	else:
		position += transform.x*s
		$Sprite2D.scale.x = 0.5
	if t > 30:
		queue_free()
		t = 0
		
func _process(delta):
	var overlapping_bodies = get_overlapping_bodies()
	for body in overlapping_bodies:
		queue_free()
		if body != get_node("/root/Node2D/Player") and body != get_node("/root/Node2D/TileMap/StaticBody2D"):
			body.health -= 1
