extends Sprite2D
@onready var dmg_manager: DamageManager = $DmgManager
@onready var apply_dmg: ApplyDmg = $ApplyDmg


func _ready() -> void:
	apply_dmg.on_hurt.connect(hurt)
	dmg_manager.damaged.connect(health_drained)
	

func hurt(hit_dmg:int) -> void:
	dmg_manager.add_dmg(hit_dmg)

func health_drained():
	queue_free()
