extends CharacterBody3D
class_name ForgottenWarMech

## Simplified mech controller for forgotten war flashback scenes
## Limited functionality - only basic movement

@export_enum("radio_call", "last_stand", "final_charge") var scene_mode: String = "radio_call"
@export var camera: Camera3D
@export var walk_speed: float = 5.0
@export var rotation_speed: float = 2.0

# Scene progression
var scene_time: float = 0.0
var has_moved: bool = false
var distance_moved: float = 0.0
var fade_out_started: bool = false

# UI references
var dialogue_box: PanelContainer
var dialogue_label: RichTextLabel
var prompt_label: Label
var fade_overlay: ColorRect
var audio_player: AudioStreamPlayer

# Dialogue sequences for Scene 1
var dialogue_sequence: Array[Dictionary] = [
	{"time": 0.5, "text": "[wave][color=#ff6666]\"Fall back to the ridge!\"[/color][/wave]", "audio": "radio_static"},
	{"time": 3.0, "text": "[shake][color=#ff4444]\"I'm hit! I'm--\"[/color] [color=#666666][static][/color][/shake]", "audio": "radio_distress"},
	{"time": 5.5, "text": "[color=#ffaa66]\"Sir, if we cluster together, maybe we can--\"[/color]", "audio": "radio_hopeful"},
	{"time": 8.0, "text": "[shake rate=20 level=10][color=#ff0000]*EXPLOSION*[/color][/shake]", "audio": "explosion_distant"},
	{"time": 10.0, "text": "[fade][color=#888888]\"...eleven mechs now... no, ten...\"[/color][/fade]", "audio": "radio_static"},
]

var current_dialogue_index: int = 0


func _ready() -> void:
	# Get UI references
	dialogue_box = get_node("../UILayer/DialogueBox")
	dialogue_label = dialogue_box.get_node("MarginContainer/DialogueLabel")
	prompt_label = get_node("../UILayer/PromptLabel")
	fade_overlay = get_node("../UILayer/FadeOverlay")
	audio_player = get_node("../AudioStreamPlayer")
	
	# Setup based on scene mode
	match scene_mode:
		"radio_call":
			_setup_radio_call_scene()
		"last_stand":
			_setup_last_stand_scene()
		"final_charge":
			_setup_final_charge_scene()


func _setup_radio_call_scene() -> void:
	# Start with dialogue box visible
	var tween := create_tween()
	tween.tween_property(dialogue_box, "modulate:a", 1.0, 0.5)
	
	# Show first dialogue
	if dialogue_sequence.size() > 0:
		dialogue_label.text = dialogue_sequence[0].text
	
	# Show movement prompt after a delay
	await get_tree().create_timer(2.0).timeout
	var prompt_tween := create_tween()
	prompt_tween.tween_property(prompt_label, "modulate:a", 1.0, 0.5)


func _setup_last_stand_scene() -> void:
	# TODO: Setup for combat scene
	pass


func _setup_final_charge_scene() -> void:
	# TODO: Setup for self-destruct scene
	pass


func _physics_process(delta: float) -> void:
	scene_time += delta
	
	match scene_mode:
		"radio_call":
			_process_radio_call_scene(delta)
		"last_stand":
			_process_last_stand_scene(delta)
		"final_charge":
			_process_final_charge_scene(delta)
	
	move_and_slide()


func _process_radio_call_scene(delta: float) -> void:
	# Update dialogue sequence
	_update_dialogue_sequence()
	
	# Simple movement controls - only forward
	var input_dir := Vector2.ZERO
	if Input.is_action_pressed("move_forward"):
		input_dir.y = 1.0
		has_moved = true
		
		# Hide prompt once player moves
		if prompt_label.modulate.a > 0:
			var tween := create_tween()
			tween.tween_property(prompt_label, "modulate:a", 0.0, 0.3)
	
	# Apply movement
	if input_dir != Vector2.ZERO:
		var move_dir := transform.basis * Vector3(input_dir.x, 0, -input_dir.y)
		velocity.x = move_dir.x * walk_speed
		velocity.z = move_dir.z * walk_speed
		
		distance_moved += velocity.length() * delta
	else:
		velocity.x = lerp(velocity.x, 0.0, 10.0 * delta)
		velocity.z = lerp(velocity.z, 0.0, 10.0 * delta)
	
	# Gravity
	if not is_on_floor():
		velocity.y -= 20.0 * delta
	else:
		velocity.y = 0.0
	
	# Camera follow
	if camera:
		var target_pos := camera.global_position
		target_pos.y = global_position.y + 5.0
		camera.global_position = camera.global_position.lerp(target_pos, 5.0 * delta)
	
	# Fade out after moving enough distance
	if has_moved and distance_moved > 10.0 and not fade_out_started:
		_trigger_fade_out()


func _process_last_stand_scene(delta: float) -> void:
	# TODO: Implement basic combat movement
	pass


func _process_final_charge_scene(delta: float) -> void:
	# TODO: Implement final charge movement
	pass


func _update_dialogue_sequence() -> void:
	if current_dialogue_index >= dialogue_sequence.size():
		return
	
	var current := dialogue_sequence[current_dialogue_index]
	
	if scene_time >= current.time:
		# Update dialogue text
		dialogue_label.text = current.text
		
		# Fade in dialogue box if it's hidden
		if dialogue_box.modulate.a < 1.0:
			var tween := create_tween()
			tween.tween_property(dialogue_box, "modulate:a", 1.0, 0.3)
		
		# Play audio if specified
		if current.has("audio"):
			# TODO: Load and play audio clips
			pass
		
		current_dialogue_index += 1


func _trigger_fade_out() -> void:
	fade_out_started = true
	
	# Fade out UI
	var ui_tween := create_tween()
	ui_tween.set_parallel(true)
	ui_tween.tween_property(dialogue_box, "modulate:a", 0.0, 1.0)
	ui_tween.tween_property(prompt_label, "modulate:a", 0.0, 1.0)
	
	# Fade to black
	var fade_tween := create_tween()
	fade_tween.tween_property(fade_overlay, "modulate:a", 1.0, 2.0)
	
	# Load next scene
	await fade_tween.finished
	await get_tree().create_timer(0.5).timeout
	
	# Transition to next scene
	TransitionManager.load_scene("res://scenes/forgotten_war/forgotten_war_scene_2.tscn")


func _input(event: InputEvent) -> void:
	# Skip scene with ESC or Space (for testing)
	if event.is_action_pressed("ui_cancel") or event.is_action_pressed("ui_accept"):
		if scene_time > 3.0:  # Prevent immediate skip
			_trigger_fade_out()

