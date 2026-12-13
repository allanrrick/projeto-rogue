extends Area2D

@export var damage: int = 2
@export var knockback_strength: float = 30

var angle: Vector2 = Vector2.ZERO

var hit_reset_timer: Timer
signal remove_from_array(object: Object) #Sinal emitido para a hurtbox do tipo HitOnce

func _ready() -> void:
	hit_reset_timer = Timer.new()
	hit_reset_timer.wait_time = 0.3
	hit_reset_timer.one_shot = true
	hit_reset_timer.timeout.connect(_on_hit_reset_timeout)
	add_child(hit_reset_timer)

func enemy_hit(_charge = 1) -> void:
	if hit_reset_timer.is_stopped():
		hit_reset_timer.start()

func _on_hit_reset_timeout() -> void:
	remove_from_array.emit(self)
