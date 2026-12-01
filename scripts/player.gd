extends CharacterBody3D

@onready var cam_node: Node3D = $CamNode
@onready var ray_cast_3d: RayCast3D = $CamNode/RayCast3D
@onready var level_con: Node3D = $"../level_con"
@onready var crosshair: ColorRect = $CanvasLayer/ColorRect
@onready var interactray: RayCast3D = $CamNode/interactray

var def_speed = 5.0
var speed = 5.0
var jump_vel = 6.5
var mouse_sens: float = 0.005

var held_prop: RigidBody3D

var peak_beefal: float = 0.0
var bouceclamp: float = 50
var repulsion_force: float = 5.0

var spd_multipl = 3

func _spawn() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	crosshair.visible = true
	gungun.guntype = 0
	velocity = Vector3.ZERO
	if level_con.has_node("Node3D/SpawnPos"):
		global_transform = level_con.get_node("Node3D/SpawnPos").global_transform
	else:
		push_warning("level is missing SpawnPos maeker")

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var mouse_motion: Vector2 = event.relative
		rotate_y(-(mouse_motion.x * mouse_sens))
		cam_node.rotate_x(-(mouse_motion.y * mouse_sens))
		cam_node.rotation.x = deg_to_rad(clamp(rad_to_deg(cam_node.rotation.x), -90, 90))
	if Input.is_action_just_pressed("use"):
		if interactray.get_collider() != null:
			print("object interacted")
			if interactray.get_collider().has_method("use"):
				interactray.get_collider().use()
				print("object used")
			elif held_prop == null and interactray.get_collider().has_method("grab") and interactray.get_collider().is_in_group("prop"):
				interactray.get_collider().grab(interactray.get_collider())
				print("object garbed: ", interactray.get_collider())
				held_prop = interactray.get_collider()
		elif held_prop != null and held_prop.has_method("drop"):
				held_prop.drop(held_prop)
				print("object droped", held_prop)
				held_prop = null
		elif interactray.get_collider() != null:
			print("object [not] used")
	
	# HACK: omega debug - remove in fairly playable version
	if Input.is_action_just_pressed("use") and Input.is_action_pressed("alt"):
		spd_multipl = spd_multipl + 1
		print(spd_multipl)

func attenpt_launch(prop_pos) -> void:
	if not is_on_floor():
		var distance = Vector3(prop_pos.x - global_position.x, prop_pos.z - global_position.z, prop_pos.y - global_position.y).length()
		if distance < 2.0:
			velocity.y += 10

func _process(delta: float) -> void:
	gungun.shoot(ray_cast_3d)

func _ready() -> void:
	crosshair.visible = false

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * 1.75 * delta
		if velocity.y < 0.0:
			peak_beefal = velocity.y
	else:
		if velocity.y <= 0.0:
			peak_beefal = 0.0

	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = jump_vel

	var input_dir := Input.get_vector("left", "right", "forwards", "backwards")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()

#	movement manipulation
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		
		if collider:
			if collider.is_in_group("boucy"):
				if collision.get_normal().dot(Vector3.UP) > 0.5:
					if peak_beefal < 0.0:
						velocity.y = clampf(peak_beefal * -1.5, 0, bouceclamp)
					else:
						peak_beefal = 0
			
			if collider.is_in_group("speedy"):
				speed = def_speed * 2
			else:
				speed = def_speed

			# TODO: fix it or implement, idk and idc
			if collider.is_in_group("repulsion"):
				var grav_area = collider.get_node_or_null("GravArea")
				if grav_area:
					var repulsion_dir = global_position - grav_area.global_position
					repulsion_dir.y = 0.0
					var repulsion_vec = repulsion_dir.normalized() * repulsion_force
					velocity = velocity + repulsion_vec
