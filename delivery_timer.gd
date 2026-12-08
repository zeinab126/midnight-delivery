extends VBoxContainer

@export var round_seconds: float = 120.0

@onready var timer: Timer = $"../DeliveryTimer"
@onready var time_label: Label = $TimeLabel
@onready var play_again: Button = $PlayAgain

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	play_again.hide()
	play_again.pressed.connect(_restart)
	timer.one_shot = true
	timer.timeout.connect(_on_timeout)
	timer.start(round_seconds)
	_update_clock()

func _process(_delta: float) -> void:
	if not timer.is_stopped():
		_update_clock()

func _update_clock() -> void:
	var seconds_left := ceili(timer.time_left)
	var minutes := floori(seconds_left / 60.0)
	time_label.text = "%d:%02d" % [minutes, seconds_left % 60]

func finish_deliveries() -> void:
	_update_clock()
	timer.stop()

func _on_timeout() -> void:
	time_label.text = "0:00\nTime out! Delivery failed."
	play_again.show()
	play_again.grab_focus()
	get_tree().paused = true

func _restart() -> void:
	var tree := get_tree()
	if tree.reload_current_scene() == OK:
		tree.paused = false
