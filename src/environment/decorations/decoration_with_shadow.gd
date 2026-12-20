extends Area2D

@export var flip = false
@onready var sprite = $AnimatedSprite2D
@onready var shadow = $Shadow
@onready var shadow_canvas_group = get_tree().get_first_node_in_group("shadow_canvas_group")

func _ready():
	sprite.flip_h = flip
	shadow.flip_h = flip
	var shadow_pos = shadow.global_position
	Helpers.set_parent(shadow, shadow_canvas_group)
	shadow.global_position = shadow_pos

func rustle():
	sprite.play("rustle")
	shadow.play("rustle")
