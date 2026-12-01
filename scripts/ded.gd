extends CanvasLayer

@onready var main: Node3D = $"../.."
@onready var retry: Button = $Retry

func _ready() -> void:
	retry.pressed.connect(retry_lvl)

func retry_lvl() -> void:
	get_tree().paused = false
	self.hide()
	main.reload_lvl()

func run() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	print("player died")
	get_tree().paused = true
