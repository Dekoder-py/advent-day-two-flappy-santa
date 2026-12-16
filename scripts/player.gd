extends CharacterBody2D

# signal to tell other nodes we ded lmao rip
signal died

# set up the constants for movement / physics
const SPEED = 250.0
const GRAVITY = -1500.0
const FLAP_STR = 500.0

var started = false
var alive = true

func _physics_process(delta: float) -> void:
	# Do nothing if dead
	if not alive:
		return
	
	# jump
	if Input.is_action_just_pressed("jump"):
		velocity.y = FLAP_STR
		# start the game if it hasn't already
		if not started:
			started = true
	
	# do nothing if the game isn't started
	if not started:
		return
	
	# apply speed and gravity
	velocity.x = -SPEED
	velocity.y += GRAVITY * delta
	
	move_and_slide()
	
	# tilt sprite
	$Sprite.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)
	
	# check if player died (big rip)
	if get_slide_collision_count() > 0:
		die()

# stop game on death
func die() -> void:
	alive = false
	died.emit()
