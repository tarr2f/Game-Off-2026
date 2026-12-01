extends Node3D

var loaded_lvl: String = "null"

@onready var player: CharacterBody3D = $PLayer
@onready var level_con: Node3D = $level_con
@onready var gui: Control = $gui
@onready var mainmenu: Control = $gui/mainmenu
@onready var _main: CanvasLayer = $gui/mainmenu/_main
@onready var crosshair: ColorRect = $PLayer/CanvasLayer/ColorRect
@onready var ded: CanvasLayer = $gui/ded
@onready var end: CanvasLayer = $gui/end

func load_lvl(scene: String) -> void:
	var scene_pth = "res://scenes/" + scene + ".tscn"
	for child in level_con.get_children():
		child.queue_free()
	for child in mainmenu.get_children():
		child.hide()
	level_con.add_child(load(scene_pth).instantiate())
	print_rich("[color=green]Scene:[/color] loaded ", scene_pth)
	loaded_lvl = scene_pth
	player._spawn()
#	make except like behavior in the future: print_rich("[color=green]Scene:[/color] failed ot load", scene_pth)

func unload_lvl() -> void:
	for child in level_con.get_children():
		child.queue_free()
	print_rich("[color=green]Scene:[/color] current unloaded")
	loaded_lvl = "null"
	_main.show()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	crosshair.visible = false

func reload_lvl() -> void:
	print("reload called")
	print(loaded_lvl)
	for child in level_con.get_children():
		child.queue_free()
	for child in mainmenu.get_children():
		child.hide()
	level_con.add_child(load(loaded_lvl).instantiate())
	print_rich("[color=green]Scene:[/color] reloaded level ", loaded_lvl)
	player._spawn()

func reset() -> void:
	player.velocity = Vector3.ZERO
	player.global_position = Vector3(0, 1.1, 0)

func end_game() -> void:
	end.show()
	end.run()

func _process(delta: float) -> void:
	for node in level_con.find_children("*", "", true, false):
		if node.is_in_group("propreset"):
			if node is Node3D and level_con.has_node("Node3D/LevelBottom"):
				var BMarker = level_con.get_node_or_null("Node3D/LevelBottom")
				if node.global_position.y < BMarker.global_position.y:
					node.global_position.y = BMarker.global_position.y * -1
			if node is RigidBody3D and level_con.has_node("Node3D/LevelBottom"):
				var BMarker = level_con.get_node_or_null("Node3D/LevelBottom")
				if node.global_position.y < BMarker.global_position.y:
					node.queue_free()
			elif node is Node3D and node.global_position.y < -500:
				push_warning("level is missing LevelBottom maeker")
				node.global_position.y = 100
	var BoMarker = level_con.get_node_or_null("Node3D/LevelBottom")
	if BoMarker and player.global_position.y < BoMarker.global_position.y * 2:
		ded.show()
		ded.run()
	elif player.global_position.y < -100:
#		player.you_must_die()
		ded.show()
		ded.run()
