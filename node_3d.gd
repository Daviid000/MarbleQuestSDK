extends Node3D

var scene_path = "res://MarbleDemo/Levels/Level007.tscn"
var scene_resource
var new_scene_instance


#needed objects for the game
var ball = load("res://ObjectScenes/Ball.tscn")
var victory_zone = load("res://ObjectScenes/VictoryZone.tscn")
var countdown = load("res://2DScenes/Countdown.tscn")
var camera_cutscene = load("res://ObjectScenes/CameraCutscene.tscn")
var death_zone = load("res://Scripts/death_zone.gd")
var blue_gem = load("res://ObjectScenes/BlueGem.tscn")
var mastery_gem1 = load("res://ObjectScenes/MasteryGem1.tscn")
var mastery_gem2 = load("res://ObjectScenes/MasteryGem2.tscn")
var mastery_gem3 = load("res://ObjectScenes/MasteryGem3.tscn")
var atsuki = load("res://2DScenes/AtsukiHUD.tscn")
var level_timer = load("res://Scripts/level_timer.gd")
#var directional_light = load()
#var world_envirnment = load()


func _ready() -> void:
	var did_it = ProjectSettings.load_resource_pack("res://LevelEditor/Levels/Level007.pck", false)
	if did_it:
		#get_tree().change_scene_to_file()
		scene_resource = load(scene_path)
		new_scene_instance = scene_resource.instantiate()
		remove_scripts_recursively(new_scene_instance)
		call_deferred("_after_ready")
		
	
func _after_ready():
	var root = get_tree().get_root()
	root.add_child(new_scene_instance)
	get_tree().current_scene.free()
	await get_tree().process_frame
	get_tree().current_scene = new_scene_instance # Set the new scene as the 'current_scene' for tree operations


func _add_nodes():
	var ball_instance = ball.instantiate()
	new_scene_instance.add_child(ball_instance)
	
	var victory_zone_instance = victory_zone.instantiate()
	new_scene_instance.add_child(victory_zone_instance)
	
	var countdown_instance = countdown.instantiate()
	new_scene_instance.add_child(countdown_instance)
	
	var camera_cutscene_instance = camera_cutscene.instantiate()
	new_scene_instance.add_child(camera_cutscene_instance)
	
	var death_zone_instance = death_zone.instantiate()
	new_scene_instance.add_child(death_zone_instance)
	
	#var blue_gem_instance = blue_gem.instantiate()
	#new_scene_instance.add_child(blue_gem_instance)
	#
	#var mastery_gem1_instance = mastery_gem1.instantiate()
	#new_scene_instance.add_child(mastery_gem1_instance)
	#
	#var mastery_gem2_instance = mastery_gem2.instantiate()
	#new_scene_instance.add_child(mastery_gem2_instance)
	#
	#var mastery_gem3_instance = mastery_gem3.instantiate()
	#new_scene_instance.add_child(mastery_gem3_instance)
	
	var atsuki_instance = atsuki.instantiate()
	new_scene_instance.add_child(atsuki_instance)
	
	var level_timer_instance = level_timer.instantiate()
	new_scene_instance.add_child(level_timer_instance)
	
	await get_tree().process_frame
	
	


func clear_all_shaders(node: Node):
	# 1. Check for 2D Shaders (Sprites, UI, etc.)
	if node is CanvasItem:
		if node.material is ShaderMaterial:
			node.material.shader = null
			
	# 2. Check for 3D Shaders (MeshInstances)
	elif node is MeshInstance3D:
		# Check standard surface materials
		for i in range(node.get_surface_override_material_count()):
			var mat = node.get_surface_override_material(i)
			if mat is ShaderMaterial:
				mat.shader = null
		# Check material override
		if node.material_override is ShaderMaterial:
			node.material_override.shader = null
		# Check material overlay
		if node.material_overlay is ShaderMaterial:
			node.material_overlay.shader = null

	# 3. Recurse through all children
	for child in node.get_children():
		clear_all_shaders(child)
		
func remove_scripts_recursively(node):
	if node.get_script() != null:
		node.set_script(null)
		print("Removed script from node: ", node.name)
	
	for child in node.get_children():
		remove_scripts_recursively(child)
