# polymolly_clips.gd — Poly Molly character pack: on load, every clip of the model's AnimationPlayer loops except the
# ones listed in `once` (the static poses and the clips that play once: jump start, sit down, death …). Godot imports
# glTF animations without a loop mode; this sets it, so play("walk") keeps walking.
extends Node3D

@export var once: PackedStringArray = []

func _ready() -> void:
	for player in find_children("*", "AnimationPlayer", true, false):
		for clip_name in player.get_animation_list():
			var anim: Animation = player.get_animation(clip_name)
			anim.loop_mode = Animation.LOOP_NONE if once.has(clip_name) else Animation.LOOP_LINEAR
