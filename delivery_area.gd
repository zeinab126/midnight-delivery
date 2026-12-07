extends Area3D
@export var delivery_number: int = 1
func _ready():
	add_to_group("delivery_houses")
