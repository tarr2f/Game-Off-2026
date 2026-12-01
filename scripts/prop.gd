extends RigidBody3D

@onready var player = get_node("/root/main/PLayer")

var is_held: bool = false
var prop_where: Node

func grab(prop: RigidBody3D) -> void:
	print("hamburger ")
	prop_where = prop.get_parent()
	prop.get_parent().remove_child(prop)

func drop(prop: RigidBody3D) -> void:
	prop_where.add_child(prop)
	var forward = -player.global_basis.z
	prop.global_position = player.global_position + forward * 2.0
	print("hamburger-nomore ")
	player.attenpt_launch(global_position)
