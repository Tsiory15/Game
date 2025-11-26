class_name InputKey

static var dir : Vector2

static func move_input() -> Vector2:
	if Input.is_action_pressed('right'):
		dir = Vector2.RIGHT
	elif Input.is_action_pressed('left'):
		dir = Vector2.LEFT
	elif Input.is_action_pressed('down'):
		dir = Vector2.DOWN
	elif Input.is_action_pressed('top'):
		dir = Vector2.UP
	else:
		dir = Vector2.ZERO
	return dir
	
static func is_move() -> bool:
	if dir == Vector2.ZERO:
		return false
	else :
		return true

static func attack() -> bool:
	var atk : bool = Input.is_action_just_pressed('attack')
	return atk
