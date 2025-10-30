extends CharacterBody3D
class_name BasicEnemyMech

## Basic enemy mech for forgotten war scenes
## Simplified AI for atmospheric combat

@export var max_health: float = 100.0
@export var move_speed: float = 3.0
@export var detection_range: float = 50.0
@export var attack_range: float = 30.0

var current_health: float
var target: Node3D = null
var is_dead: bool = false
var scene_mode: String = "last_stand"  # Can be "last_stand" or "final_charge"


func _ready() -> void:
	current_health = max_health
	add_to_group("enemies")
	_find_player()


func _find_player() -> void:
	# Find player node
	var player_node = get_tree().get_first_node_in_group("player")
	if player_node:
		target = player_node


func _physics_process(delta: float) -> void:
	if is_dead:
		return
	
	if not target:
		_find_player()
		return
	
	var distance_to_target := global_position.distance_to(target.global_position)
	
	# Simple AI behavior
	if distance_to_target > attack_range:
		# Move toward player
		_move_toward_target(delta)
	else:
		# Stop and face player (attack behavior would go here)
		_face_target(delta)
	
	# Apply gravity
	if not is_on_floor():
		velocity.y -= 20.0 * delta
	else:
		velocity.y = 0.0
	
	move_and_slide()


func _move_toward_target(delta: float) -> void:
	if not target:
		return
	
	var direction := (target.global_position - global_position).normalized()
	direction.y = 0.0  # Stay on ground plane
	
	velocity.x = direction.x * move_speed
	velocity.z = direction.z * move_speed
	
	# Rotate to face movement direction
	if direction.length() > 0.01:
		var target_rotation := atan2(direction.x, direction.z)
		rotation.y = lerp_angle(rotation.y, target_rotation, 5.0 * delta)


func _face_target(delta: float) -> void:
	if not target:
		return
	
	var direction := (target.global_position - global_position).normalized()
	direction.y = 0.0
	
	velocity.x = lerp(velocity.x, 0.0, 10.0 * delta)
	velocity.z = lerp(velocity.z, 0.0, 10.0 * delta)
	
	if direction.length() > 0.01:
		var target_rotation := atan2(direction.x, direction.z)
		rotation.y = lerp_angle(rotation.y, target_rotation, 8.0 * delta)


func take_damage(amount: float) -> void:
	if is_dead:
		return
	
	current_health -= amount
	
	if current_health <= 0:
		_die()


func _die() -> void:
	is_dead = true
	
	# Simple death - just hide for now
	# TODO: Add explosion effect, debris, etc.
	visible = false
	collision_layer = 0
	collision_mask = 0
	
	# Notify scene that enemy is dead
	var scene_root = get_tree().current_scene
	if scene_root.has_method("_on_enemy_killed"):
		scene_root._on_enemy_killed()
	
	# Remove after delay
	await get_tree().create_timer(2.0).timeout
	queue_free()


func get_health_percentage() -> float:
	return current_health / max_health

