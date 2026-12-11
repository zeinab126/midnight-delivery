extends CharacterBody3D


const SPEED = 10.0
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
var carried_packages: Array[Node3D] = []
const MAX_PACKAGES = 3

func pick_up_package():
	if carried_packages.size() >= MAX_PACKAGES:
		return
	for package in get_tree().get_nodes_in_group("packages"):
		if package.is_picked_up:
			continue
		if package.pickup_area.overlaps_body(self):
			package.is_picked_up = true
			carried_packages.append(package)
			package.reparent($CarryPoint)
			package.position = Vector3(0,(carried_packages.size() -1) * 0.4, 0)
			package.rotation = Vector3.ZERO
			package.show()
			print("The packages carried: ", carried_packages.size())
			return
			
func _input(event):
	if event.is_action_pressed("pick_up"):
		pick_up_package()
	if event.is_action_pressed("drop_off"):
		delivery_package()
var delivered_count: int = 0
func delivery_package():
	for house in get_tree().get_nodes_in_group("delivery_houses"):
		if house.overlaps_body(self):
			for package in carried_packages:
				if package.delivery_number == house.delivery_number:
					carried_packages.erase(package)
					package.queue_free()
					
					delivered_count += 1
					print("Delivered:", delivered_count, "/3")
					get_tree().current_scene.get_node("HUD/DeliveryCounter").text = "Deliveries:" + str(delivered_count) + "/3"
					if delivered_count == 3:
						get_tree().current_scene.get_node("HUD/TimerPanel").finish_deliveries()
						print ("You have completed the level!!!")
						get_tree().current_scene.get_node("HUD/LevelComplete").show()
						return
			print("no matching package")
			return
	print ("You are not at the right delivery house!")
