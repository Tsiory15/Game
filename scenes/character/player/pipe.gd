extends State
@onready var animation: AnimationPlayer = $"../../animation"
@onready var player: Player = $"../../../Player"
@onready var hurt: CollisionShape2D = $"../../kill/hurt"

var anim : String = 'pipe_front'
func update(_delta : float) -> void:
	pass


func physics_process(_delta : float) -> void:
	pass

func on_transition() -> void:
	if !animation.is_playing():
		transitioned.emit('idle')

func enter() -> void:
	if player.direction == Vector2.RIGHT:
		animation.play("pipe_attack_right")
		hurt.position = Vector2(22,7)
	elif player.direction == Vector2.LEFT:
		animation.play("pipe_attack_left")
		hurt.position = Vector2(-22,7)
	elif player.direction == Vector2.DOWN:
		animation.play('pipe_attack_front')
		hurt.position = Vector2(0,29)
	elif player.direction == Vector2.UP:
		animation.play("pipe_attack_back")
		hurt.position = Vector2(0,-29)
	else:
		animation.play("pipe_attack_front")
		hurt.position = Vector2(22,0)
	

func exit() -> void:
	animation.stop()
