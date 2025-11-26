class_name ApplyDmg
extends Area2D

signal on_hurt

func _on_area_entered(area: Area2D) -> void:
	var hit = area as kill
	on_hurt.emit(hit.dmg)
