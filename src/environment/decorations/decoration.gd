extends Area2D

@export var flip = false
@onready var sprite = $AnimatedSprite2D

func _ready():
	sprite.flip_h = flip

func rustle():
	sprite.play("rustle")
