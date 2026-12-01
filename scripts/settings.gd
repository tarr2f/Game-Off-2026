extends CanvasLayer

@onready var fullscreen: CheckBox = $TabContainer/General/Fullscreen



func _ready() -> void:
	fullscreen.pressed.connect(fullscreen_chk)

func fullscreen_chk() -> void:
	if fullscreen.toggled:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
