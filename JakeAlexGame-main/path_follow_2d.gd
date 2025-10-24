extends PathFollow2D

@export var speed: float = 100.0  # Adjust speed as needed
@onready var sprite = $CharacterBody2D/AnimatedSprite2D  # Adjust path if needed
@onready var raycast = $CharacterBody2D/RayCast2D  # Get RayCast2D
@onready var raycast2 = $CharacterBody2D/RayCast2D2  # Get RayCast2D
@onready var raycast3 = $CharacterBody2D/RayCast2D3  # Get RayCast2D
#test
var previous_position: Vector2

const OFFSET_ANGLE = deg_to_rad(5.0)  # 5-degree offset in radians

func _ready():
	previous_position = global_position  # Initialize previous position
	sprite.play("walk_left")  # Start walking animation
	raycast.enabled = true  # Make sure the raycast is active
	raycast2.enabled = true
	raycast3.enabled = true


func _process(delta):
	# Move along the path
	progress += speed * delta

	# Get movement direction
	var direction = global_position - previous_position
	
	# Only rotate the rays if moving (to avoid NaN errors)
	if direction.length() > 0.1:
		var angle = direction.angle()
		raycast.rotation = angle
		raycast2.rotation = angle - OFFSET_ANGLE  # Rotate second ray by -5 degrees
		raycast3.rotation = angle + OFFSET_ANGLE  # Rotate third ray by +5 degrees

	# Flip the sprite based on movement direction
	if direction.x > 0.10:  # Moving right
		sprite.play("walk_right")  
	elif direction.x < -0.10:  # Moving left
		sprite.play("walk_left")  
	elif direction.y > 0:
		sprite.play("walk_down")
	elif direction.y < 0: 
		sprite.play("walk_up")

	# Save the position for next frame comparison
	previous_position = global_position
