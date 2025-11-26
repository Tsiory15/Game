class_name DamageManager
extends Node2D

var max_dmg = 5
var current_dmg = 0

signal damaged

func add_dmg(dmg:int):
	current_dmg = clamp(current_dmg + dmg,0,max_dmg)
	
	if current_dmg == max_dmg:
		damaged.emit()
