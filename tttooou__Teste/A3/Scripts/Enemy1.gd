extends KinematicBody2D

var direction = Vector2.RIGHT
var velocity = Vector2.ZERO

onready var edgeCheck = $EdgeCheck
onready var edgeCheck2 = $EdgeCheck2
onready var sprite = $AnimatedSprite

func _physics_process(delta):
	
	var found_wall = is_on_wall()
	var found_legde = not edgeCheck.is_colliding() or not edgeCheck2.is_colliding() 
	
	if found_wall or found_legde:
		direction *= -1
	
	sprite.flip_h = direction.x > 0
	
	velocity = direction * 25
	move_and_slide(velocity, Vector2.UP)
