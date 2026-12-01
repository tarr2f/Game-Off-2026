extends CSGSphere3D

# NOTE: 1: freeze  2: propulsion  3: repulsion

func _physics_process(delta: float) -> void:
	rotation_degrees = Vector3(randi_range(-180, 180), randi_range(-180, 180), randi_range(-180, 180))

@onready var main: Node3D = $"../../.."

func use() -> void:
	match material.albedo_color.to_html(false):
		"22ff75":
			gungun.guntype = 1
		"ff7522":
			gungun.guntype = 2
		"2275ff":
			gungun.guntype = 3
		"aaaaaa":
			print(main)
			main.end_game()
		_:
			gungun.guntype = 0
