extends CharacterBody3D

const JUMP_VELOCITY = 3

const LANE_WIDTH = 0.4
const SIDE_SPEED = 3.0

var current_lane := 0
var target_z := 0.0

# Score tracking
var start_x = 0.0
@onready var ray_cast_3d: RayCast3D = $RayCast3D

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

@onready var animation_player: AnimationPlayer = $Adventurer/AnimationPlayer
@onready var ray_cast_3d_2: RayCast3D = $RayCast3D2


func _ready():
	target_z = global_position.z
	start_x = global_position.x

enum State { RUNNING, SLIDING }
var current_state = State.RUNNING

func _physics_process(delta):
	if ray_cast_3d.is_colliding():
		get_tree().reload_current_scene()
	if ray_cast_3d_2.is_colliding():
		get_tree().reload_current_scene()
	match current_state:
		State.RUNNING:
			if animation_player.current_animation != "Run":
				ray_cast_3d_2.process_mode = Node.PROCESS_MODE_ALWAYS
				animation_player.play("Run")

			if Input.is_action_just_pressed("slide"):
				ray_cast_3d_2.process_mode = Node.PROCESS_MODE_DISABLED
				current_state = State.SLIDING
				animation_player.play("Roll")

		State.SLIDING:
			if not animation_player.is_playing():
				current_state = State.RUNNING

	if not is_on_floor():
		velocity.y -= gravity * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	if Input.is_action_just_pressed("move_right") and current_lane < 1:
		current_lane += 1

	if Input.is_action_just_pressed("move_left") and current_lane > -1:
		current_lane -= 1

	target_z = current_lane * LANE_WIDTH
	var new_z = move_toward(global_position.z, target_z, SIDE_SPEED * delta)

	global_position.z = new_z

	# Update Score
	GameManager.score = int(global_position.x - start_x)
	
	move_and_slide()
