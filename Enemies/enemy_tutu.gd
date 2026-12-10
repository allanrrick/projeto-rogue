extends Enemy

func _ready() -> void:
	movement_speed = 40.0
	hp = 20
	enemy_damage = 8
	exp_drop = 1

	super._ready()
