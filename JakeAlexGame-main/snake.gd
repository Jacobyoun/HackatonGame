extends CharacterBody2D

@export var speed = 150  # Movement speed in pixels/sec
var can_move = false  # Initially, the player can't move
@onready var start_button = $'../CanvasLayer/StartGame'
@onready var message = $'../CanvasLayer/Label'


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Use `_physics_process()` for physics-based movement.
func _physics_process(delta):
	if not can_move:  # Prevent movement if start button hasn’t been pressed
		velocity = Vector2.ZERO
		return

	var direction = Vector2.ZERO  # Reset movement direction
	
	# Movement input
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_down"):
		direction.y += 1
	if Input.is_action_pressed("move_up"):
		direction.y -= 1
		
	# Normalize diagonal movement and apply speed
	if direction.length() > 0:
		velocity = direction.normalized() * speed
		$AnimatedSprite2D.play()
	else:
		velocity = Vector2.ZERO
		$AnimatedSprite2D.stop()

	# Move and handle tile collisions
	move_and_slide()

	# Animation logic
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "move_right"
		$AnimatedSprite2D.flip_v = false
		$AnimatedSprite2D.flip_h = velocity.x < 0
	elif velocity.y < 0:
		$AnimatedSprite2D.animation = "move_up"
	elif velocity.y > 0:
		$AnimatedSprite2D.animation = "move_down"
	else:
		$AnimatedSprite2D.animation = "idle"

# If on start button function pressed
func _on_start_game_pressed() -> void:
	can_move = true
	message.hide()
	start_button.hide()
		
		
