extends Node2D

var level := 1
var speed := 2;
var rotation_speed := 5;
var damage := 2;
var attack_size := 1.0;
var area_radio := 60;
var knockback_strength := 30
var duration := 5;
var bones_amount := 1;

@onready var durationTimer = $Duration
@onready var player = get_tree().get_first_node_in_group("player");

var boneScene = preload("res://Scenes/Player/Weapons/bone.tscn")
var bones = [];

var angle: float = 0.0

signal cursed_bones_stopped() #Sinal emitido para o player quando o ataque acaba

func _ready():
	match level:
		1:
			duration = 5;
			speed = 2;
			damage = 2;
			attack_size = 1.0 * (1 + player.weapon_size);
			bones_amount = 1 + player.additional_attacks
			knockback_strength = 30;
		2:
			duration = 10;
			speed = 2;
			damage = 4;
			attack_size = 1.0 * (1 + player.weapon_size);
			bones_amount = 1 + player.additional_attacks
			knockback_strength = 30;	
		3:
			duration = 10;
			speed = 4;
			damage = 4;
			attack_size = 1.0 * (1 + player.weapon_size);
			bones_amount = 2 + player.additional_attacks
			knockback_strength = 30;
		4:
			duration = 15;
			speed = 6;
			damage = 4;
			attack_size = 1.0 * (1 + player.weapon_size);
			bones_amount = 2 + player.additional_attacks
			knockback_strength = 30;
			
	_spawn_bones()
	_play_spawn_tween()
	durationTimer.one_shot = true
	durationTimer.wait_time = duration
	durationTimer.start()

func _process(delta: float) -> void:
	angle += speed * delta
	var bones_size := bones.size();
	if bones_size <= 0:
		return

	var step := TAU / bones_size
	for i in range(bones_amount):
		var bone_angle := angle + i * step
		bones[i].position = Vector2.from_angle(bone_angle) * area_radio
		bones[i].rotation -= rotation_speed * delta
		bones[i].angle = Vector2.from_angle(bone_angle)
		

func _spawn_bones():
	var step := TAU / bones_amount
	for n in range(bones_amount):
		var bone = boneScene.instantiate()
		var bone_angle := angle + n * step
		bone.position = Vector2.from_angle(bone_angle) * area_radio
		bone.damage = damage;
		bone.knockback_strength = knockback_strength
		bones.append(bone)
		add_child(bone)
	
func _play_spawn_tween() -> void:
	scale = Vector2.ZERO
	modulate.a = 0.0
	var tween = create_tween().set_parallel(true)
	tween.tween_property(self, "scale", Vector2.ONE * attack_size, 0.4).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "modulate:a", 1.0, 0.25)

func _on_duration_timeout() -> void:
	for bone in bones:
		bone.set_deferred("monitorable", false)
		bone.set_deferred("monitoring", false)
		bone.remove_from_array.emit(bone)

	var tween = create_tween().set_parallel(true)
	tween.tween_property(self, "scale", Vector2.ZERO, 0.35).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	tween.tween_property(self, "modulate:a", 0.0, 0.35)
	await tween.finished

	cursed_bones_stopped.emit()
	queue_free()
	
