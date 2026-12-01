extends RigidBody3D

func _ready() -> void:
	if is_in_group("propreset"):
		linear_velocity.y = -7.5

func _physics_process(delta: float) -> void:
	if is_in_group("propreset"):
		linear_velocity.y = clampf(linear_velocity.y, -7.5, INF)
		if global_position.y < -10:
			global_position.y = 10
