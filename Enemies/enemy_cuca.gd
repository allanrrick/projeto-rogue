extends Enemy

func _ready() -> void:
	movement_speed = 15.0
	hp = 40
	enemy_damage = 10
	exp_drop = 1

	super._ready()
