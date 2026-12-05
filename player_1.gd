extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5

@onready var courier: Node3D = $Courier
@onready var animations := courier.find_child("AnimationPlayer", true, false) as AnimationPlayer

func _ready() -> void:
	if animations == null:
		print("Courier AnimationPlayer not found")
	else:
		print(animations.get_animation_list())
		
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
	var movement := get_real_velocity()
	movement.y = 0.0
	var walking := movement.length_squared() > 0.01

	if walking:
		courier.look_at(courier.global_position + movement, Vector3.UP, true)

	var clip := "Walk" if walking else "Idle"
	if animations and animations.has_animation(clip):
		animations.play(clip)
