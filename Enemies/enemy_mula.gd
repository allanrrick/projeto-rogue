extends Enemy

func _ready() -> void:
	movement_speed = 80.0
	hp = 600
	enemy_damage = 20
	exp_drop = 1

	super._ready()
