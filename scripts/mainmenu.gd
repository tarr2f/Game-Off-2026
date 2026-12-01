extends Control

@onready var main: Node3D = $"../.."

@onready var levels: Button = $_main/Levels
@onready var settings: Button = $_main/Settings
@onready var exit: Button = $_main/Exit

@onready var sett_back: Button = $"../_settings/Back"

@onready var splash: RichTextLabel = $_main/Splash
const splashes_file = "res://assets/splashes.json"

@onready var _main: CanvasLayer = $_main
@onready var _levels: CanvasLayer = $_levels
@onready var _deblevels: CanvasLayer = $_deblevels
@onready var _pausemenu: CanvasLayer = $"../_pausemenu"
@onready var _settings: CanvasLayer = $"../_settings"
@onready var _ded: CanvasLayer = $"../ded"
@onready var end: CanvasLayer = $"../end"

func _ready() -> void:
	exit.pressed.connect(on_exit)
	settings.pressed.connect(goto_settings)
	sett_back.pressed.connect(goback_settings)
	levels.pressed.connect(jump_demo)
	
	_pausemenu.hide()
	_deblevels.hide()
	_levels.hide()
	_main.show()
	_settings.hide()
	_ded.hide()
	end.hide()
	
	handle_splash()
#	spin_splash()

func on_exit() -> void:
	print("exiting...")
	get_tree().quit()
# NOTE: keep print in cause it apperently makes the func work

func jump_levels() -> void:
	if Input.is_action_pressed("alt"):
		_deblevels.show()
	else: _levels.show()
	_main.hide()

func jump_demo() -> void:
	if Input.is_action_pressed("alt"):
		_deblevels.show()
	else: 
		main.load_lvl("demo")
	_main.hide()

func goto_settings() -> void:
	_main.hide()
	_settings.show()

func goback(current) -> void:
	current.hide()
	_main.show()

func goback_settings() -> void:
	_settings.hide()
	_main.show()

func handle_splash() -> void:
	var splashes = JSON.parse_string(FileAccess.get_file_as_string(splashes_file))
	splash.text = splashes.pick_random()

# NOTE: fine tune pls :3
func spin_splash():
	var tween = create_tween().set_loops()
	tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(splash, "rotation_degrees", 10, 1.5)
	tween.tween_property(splash, "rotation_degrees", -30, 1.5)
