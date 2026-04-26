extends RigidBody2D

var speed = 200
var player
var anim_player
var pathfollow
var flip = false
var sprite
var move
var health = 5
var shape

func _ready():
	player = get_node("/root/Node2D/Player")
	anim_player = $AnimationPlayer
	pathfollow = get_node("/root/Node2D/Path2D2/PathFollow2D")
	sprite = $Sprite2D
	contact_monitor = true
	max_contacts_reported = 2
	move = true
	self.body_entered.connect(_on_body_entered)
	anim_player.connect("animation_finished", _on_animation_finished, 1)
	set_process_input(true)
	shape = $CollisionShape2D

func _process(delta):
	global_position.x = sprite.position.x
	global_position.y = sprite.position.y
	pathfollow.progress += speed * delta
	if pathfollow.progress_ratio > 0.4414:
		sprite.scale.y = -0.2
	else:
		sprite.scale.x = 0.2
		sprite.scale.y = 0.2
	if move: 
		anim_player.play("Fly")
	if health == 0:
		queue_free()

func _on_body_entered(body):
	move = false
	_attack(body)
	
func _on_animation_finished(Attack):
	move = true
	
func _attack(body):
	anim_player.play("Attack")
	body.health -= 1
