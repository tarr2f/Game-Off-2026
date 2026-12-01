extends CanvasLayer

@onready var main: Node3D = $"../.."
@onready var exit: Button = $Exit

func _ready() -> void:
	exit.pressed.connect(exitgame)

func exitgame() -> void:
	print("wining...")
	get_tree().quit()

func run() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	print("player won!")
	get_tree().paused = true
