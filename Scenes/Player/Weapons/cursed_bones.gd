extends Node2D

var level = 1
var speed = 2;
var rotation_speed = 5;
var damage = 2;
var attack_size = 1.0;
var area_radio = 60;
var knockback_strength = 50
var duration = 5;
var bones_amount = 1;

@onready var durationTimer = $Duration
@onready var player = get_tree().get_first_node_in_group("player");

var boneScene = preload("res://Scenes/Player/Weapons/bone.tscn")
var bones = [];

var angle: float = 0.0

signal remove_from_array(object: Object) #Sinal emitido para a hurtbox do tipo HitOnce
signal cursed_bones_stopped() #Sinal emitido para o player quando o ataque acaba

func _ready():
	match level:
		1:
			duration = 5;
			speed = 2;
			damage = 2;
			attack_size = 1.0 * (1 + player.weapon_size);
			bones_amount = 1 + player.additional_attacks
			knockback_strength = 50;
		2:
			duration = 10;
			speed = 2;
			damage = 4;
			attack_size = 1.0 * (1 + player.weapon_size);
			bones_amount = 1 + player.additional_attacks
			knockback_strength = 50;	
		3:
			duration = 10;
			speed = 4;
			damage = 4;
			attack_size = 1.0 * (1 + player.weapon_size);
			bones_amount = 2 + player.additional_attacks
			knockback_strength = 50;
		4:
			duration = 15;
			speed = 6;
			damage = 4;
			attack_size = 1.0 * (1 + player.weapon_size);
			bones_amount = 2 + player.additional_attacks
			knockback_strength = 50;
			
	var tween = create_tween()
	tween.tween_property(self,"scale",Vector2(1,1)*attack_size,1).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.play()
	_spawn_bones()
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
		

func _spawn_bones():
	for n in range(bones_amount):
		var bone = boneScene.instantiate()
		bone.damage = damage;
		bone.knockback_strength = knockback_strength
		bones.append(bone)
		add_child(bone)

func _on_duration_timeout() -> void:
	remove_from_array.emit(self)
	cursed_bones_stopped.emit()
	queue_free()
	
