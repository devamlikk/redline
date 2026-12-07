extends Area2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	sprite.play("default")

func _process(_delta: float) -> void:
	sprite.speed_scale = 0.5 + Game.dial * 0.25

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		Game.restart()
