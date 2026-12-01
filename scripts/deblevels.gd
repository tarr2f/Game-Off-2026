extends CanvasLayer

@onready var main = get_node("/root/main")
# cause player is a global and stuff not working properly otherwise

@onready var menu: Control = $".."

@onready var debug: Button = $Debug
@onready var nodesdeb: Button = $NodesDeb
@onready var back: Button = $Back

func _ready() -> void:
	back.pressed.connect(menu.goback.bind(self))
	debug.pressed.connect(goto_debug)
	nodesdeb.pressed.connect(goto_nodesdeb)

func goto_nodesdeb() -> void:
	main.load_lvl("nodesdeb")

func goto_debug() -> void:
	main.load_lvl("debug")
