extends State
@onready var animation: AnimationPlayer = $"../../animation"
@onready var player: Player = $"../../../Player"

var speed =80.0
func update(_delta : float) -> void:
	pass


func physics_process(_delta : float) -> void:
	var direction = Input.get_vector("left","right","top",'down')
	var dir = InputKey.move_input()
	if dir == Vector2.RIGHT:
		animation.play("walk_right")
	elif dir == Vector2.LEFT:
		animation.play("walk_left")
	elif dir == Vector2.DOWN:
		animation.play('walk_front')
	elif dir == Vector2.UP:
		animation.play("walk_back")
		
	player.velocity = direction * speed
	player.move_and_slide()
	
	if dir != Vector2.ZERO:
		player.direction = dir
		

func on_transition() -> void:
	if !InputKey.is_move():
		transitioned.emit('idle')
	
func enter() -> void:
	pass


func exit() -> void:
	pass
