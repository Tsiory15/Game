extends State
@onready var animation: AnimationPlayer = $"../../animation"
@export var weapon : Player.weapon = Player.weapon.None
@onready var hurt: CollisionShape2D = $"../../kill/hurt"
@onready var player: Player = $"../../../Player"
var anim : String = 'idle_front'
func update(_delta : float) -> void:
	pass

func physics_process(_delta : float) -> void:
	hurt.disabled = true
	if player.direction == Vector2.RIGHT:
		animation.play('idle_right')
	elif player.direction == Vector2.LEFT:
		animation.play('idle_left')
	elif player.direction == Vector2.DOWN:
		animation.play('idle_front')
	elif player.direction == Vector2.UP:
		animation.play('idle_back')
	else :
		animation.play('idle_front')
		
func on_transition() -> void:
	InputKey.move_input()
	if InputKey.is_move():
		transitioned.emit('walk')
	if weapon == Player.weapon.Pipe && InputKey.attack():
		transitioned.emit('pipe')

func enter() -> void:
	pass

func exit() -> void:
	pass
