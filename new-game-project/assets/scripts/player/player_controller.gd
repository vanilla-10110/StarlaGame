class_name PlayerController extends CharacterBody3D

var _input_direction : Vector2 = Vector2.ZERO
var _movement_velocity : Vector3 = Vector3.ZERO
@export var speed : float = 10


const SPEED = 5.0
const JUMP_VELOCITY = 4.5


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if !is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	_input_direction = Input.get_vector("Left", "Right", "Forward", "Back")
	var current_velocity = Vector2(_movement_velocity.x, _movement_velocity.z)
	var direction = (transform.basis * Vector3(_input_direction.x, 0, _input_direction.y)).normalized()
	if direction:
		current_velocity = lerp(current_velocity, Vector2(direction.x, direction.z) * speed, 1) # 1 needs to be an acceleration variable
	else:
		current_velocity = current_velocity.move_toward(Vector2.ZERO, 1) # 1 needs to be a decceleration value
	
	_movement_velocity = Vector3(current_velocity.x, velocity.y, current_velocity.y)
	
	velocity = _movement_velocity
	
	move_and_slide()
	
func update_rotation(_rotation: Vector3) :
	global_transform.basis = Basis.from_euler(_rotation)
	pass
