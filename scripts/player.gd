extends CharacterBody2D

const BASE_SPEED := 40.0
const JUMP_BASE := 70.0
const GRAVITY := 900.0
const FALL_LIMIT := 900.0

@onready var edge_ray: RayCast2D = $EdgeRay

func _physics_process(delta: float) -> void:
	velocity.x = BASE_SPEED * Game.dial

	edge_ray.force_raycast_update()

	if is_on_floor():
		if not edge_ray.is_colliding():
			velocity.y = -JUMP_BASE * Game.dial
	else:
		velocity.y += GRAVITY * delta

	move_and_slide()

	if global_position.y > FALL_LIMIT:
		Game.restart()
