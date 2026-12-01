extends CanvasLayer

@onready var main = get_node("/root/main")

@onready var menu: Control = $".."
@onready var back: Button = $Back

@onready var tutorial1: Button = $Tutorial1
@onready var demo: Button = $demo

func _ready() -> void:
	back.pressed.connect(menu.goback.bind(self))
	tutorial1.pressed.connect(goto_debug)
	demo.pressed.connect(goto_demo)

func goto_debug() -> void:
	main.load_lvl("tutorial1")

func goto_demo() -> void:
	main.load_lvl("demo")
