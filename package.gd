extends Node3D
@export var delivery_number: int = 1
var is_picked_up: bool = false
@onready var pickup_area: Area3D = $PickUpArea
func _ready():
	add_to_group("packages")
