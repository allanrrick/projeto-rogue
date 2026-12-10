extends Enemy

func _ready() -> void:
	movement_speed = 60.0
	hp = 250
	enemy_damage = 20
	exp_drop = 1

	super._ready()
