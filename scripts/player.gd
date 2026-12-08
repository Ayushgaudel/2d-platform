extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump: AudioStreamPlayer2D = $jump


const SPEED = 200
const DOUBLE_TAP_TIME = 350
var last_right_press = 0
var last_left_press = 0
var speed_multiplier = 1.0

const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	
	
	
	if velocity.x > 1 or velocity.x < -1:
		animated_sprite_2d.animation = "run"
	else:
		animated_sprite_2d.animation = "idle"
			
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		animated_sprite_2d.animation = "jump"
		animated_sprite_2d.flip_v = true
	else:
		animated_sprite_2d.flip_v = false
			

	
			
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump.play()
	var current_time = Time.get_ticks_msec()
	if Input.is_action_just_pressed("right"):
		if current_time - last_right_press <= DOUBLE_TAP_TIME:
			
			
				
				speed_multiplier = 2.0
		else:
				speed_multiplier = 1.0
		last_right_press = current_time		 
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED * speed_multiplier
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


	if direction == 1.0:
		animated_sprite_2d.flip_h = false
	elif direction == -1.0:
		animated_sprite_2d.flip_h = true 
		


func _on_killzone_body_entered(body: Node2D) -> void:
	get_tree().reload_current_scene()
	
	
	
	

	
	
	
	
