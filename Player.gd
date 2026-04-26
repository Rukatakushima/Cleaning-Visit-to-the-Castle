extends CharacterBody2D

var SPEED = 300.0
const JUMP_VELOCITY = -400.0
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var leg_anim: AnimationPlayer
var sprite: Sprite2D
var aim_pivot
var arm_f: Sprite2D
var arm_b: Sprite2D
var hand: Marker2D
var direction_buff = 0
var health = 3
var t = 0
var shoot = false
var health_label
@export var water: PackedScene

func _ready():
	leg_anim = $LegsAnimation
	sprite = $FullBody
	aim_pivot = $FullBody/Legs/Torso/AimPivot
	arm_f = $FullBody/Legs/Torso/Arm_F
	arm_b = $FullBody/Legs/Torso/Arm_B
	hand = $FullBody/Legs/Torso/Arm_F/Hand
	health_label = $Label

func _process(delta):
	health_label.text = "Здоровье: " + str(health)
	if not is_on_floor():
		velocity.y += gravity * delta
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		if Input.is_action_pressed("ui_left"):
			direction_buff = -1
			if get_global_mouse_position() < arm_f.global_position:
				sprite.scale.x = -1  # Поворачиваем спрайт влево
		elif Input.is_action_pressed("ui_right"):
			direction_buff = 1
			if get_global_mouse_position() > arm_f.global_position:
				sprite.scale.x = 1  # Поворачиваем спрайт вправо
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		leg_anim.play("Idle")
	t += 1
	if !shoot and t>0:
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			shoot = true
			_shoot()
	elif t > 60:
		shoot = false
		t = 0
	if health == 0:
		queue_free()
		get_tree().change_scene_to_file("res://end.tscn")
		
	aim(get_global_mouse_position())
	move_and_slide()
	#for index in get_slide_collision_count():
		#var collision := get_slide_collision(index)
		#var body := collision.get_collider()
		#print("Collided with: ", body.name)

func _shoot():
	var w = water.instantiate()
	add_child(w)
	w.global_position = $FullBody/Legs/Torso/Arm_F/Hand.global_position

func aim(pos: Vector2):
	var direction = Input.get_axis("ui_left", "ui_right")
	var aim_direction = (pos - arm_f.global_position).angle()
	aim_direction -= deg_to_rad(90)	
	if direction and pos > arm_f.global_position and direction_buff == 1:
		leg_anim.play("Walk_Forward")
		SPEED = 300.0
		arm_f.rotation = lerp_angle(arm_f.rotation, aim_direction, 0.5)
	elif direction and pos < arm_f.global_position and direction_buff == -1:
		leg_anim.play("Walk_Forward")
		SPEED = 300.0
		arm_f.rotation = lerp_angle(arm_f.rotation, -aim_direction, 0.5)
	elif direction and pos > arm_f.global_position and direction_buff == -1:
		leg_anim.play("Walk_Backward")
		SPEED = 200.0
		arm_f.rotation = lerp_angle(arm_f.rotation, aim_direction, 0.5)
	elif direction and pos < arm_f.global_position and direction_buff == 1:
		leg_anim.play("Walk_Backward")
		SPEED = 200.0
		arm_f.rotation = lerp_angle(arm_f.rotation, -aim_direction, 0.5)
	else:
		if pos > arm_f.global_position and direction_buff == 1:
			arm_f.rotation = lerp_angle(arm_f.rotation, aim_direction, 0.5)
		elif pos < arm_f.global_position and direction_buff == -1:
			arm_f.rotation = lerp_angle(arm_f.rotation, -aim_direction, 0.5)
		leg_anim.play("Idle")
