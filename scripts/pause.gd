extends CanvasLayer

@onready var main: Node3D = $"../.."
@onready var level_con: Node3D = $"../../level_con"

@onready var resume: Button = $Resume
@onready var retry: Button = $Retry
@onready var settings: Button = $Settings
@onready var menu: Button = $Menu
@onready var _main: CanvasLayer = $"../mainmenu/_main"

func _ready() -> void:
	resume.pressed.connect(goto_resume)
	menu.pressed.connect(goto_menu)
	retry.pressed.connect(retry_lvl)

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("esc") and not level_con.get_child_count() == 0:
		run()

func goto_resume() -> void:
	run()

func goto_menu() -> void:
	main.unload_lvl()
	get_tree().paused = false
	self.hide()
	_main.show()
	main.reset()

func run() -> void:
	if get_tree().paused == false:
		# show menu and pause game
		get_tree().paused = true
		self.show()
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	elif get_tree().paused == true:
		# hide menu and resume game
		self.hide()
		get_tree().paused = false
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func retry_lvl() -> void:
	get_tree().paused = false
	self.hide()
	main.reload_lvl()
