extends Node2D

#TODO: list of things that need to be completed and edited before it will work
"""
- a grunt enemy to spawn if the wave is not difficult enough before timing out
- set up what the base difficulty should look like before difficulty increases

"""


@export var waveDuration: float
@export var graceTimeBetweenWaves: float
@export var MAX_WAVE_CREATION_ITERATIONS: int
@export var MAX_ADDITIONAL_GRUNTS: int # max number of grunts to spawn if wave creation timed out before reaching the right difficulty
@export var MIN_ENEMY_SPAWN_TIME: float # minimum time until the next enemy is allowed to spawn
@export var gruntEnemy: PackedScene #TODO: decide what enemy will be the grunt

 # array of all the types of regular enemies that can spawn
@export var enemyArray: Array[PackedScene] = [] 

#var score = 0.0 #TODO: temporary variable until the score system is set up
var waveStartTime = 1.0

var enemyWave = []
var prevEnemySpawnTime = 0.0 # the time when the previous enemy was spawned, used to prevent too many enemies from spawning at the same time
var time = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CreateEnemyWave()


func _physics_process(delta: float) -> void:
	time += delta
	
	# create new wave of enemies
	if (time >= waveStartTime + waveDuration):
		waveStartTime = time + graceTimeBetweenWaves
		CreateEnemyWave()
	
	# for visualizing what the state of the wave is
	#if (time < waveStartTime):
		##green background = grace period 
		#$"../UI/CanvasLayer/ColorRect".color = Color(0, 0.7, 0)
	#elif (enemyWave.is_empty()):
		## red background = wave is active and all enemies have already spawned
		#$"../UI/CanvasLayer/ColorRect".color = Color(0.7, 0, 0)
	#else:
		## blue background = wave is spawning
		#$"../UI/CanvasLayer/ColorRect".color = Color(0, 0, 0.7)
		#
	
	# spawning enemies
	if (!enemyWave.is_empty() and time > enemyWave[0][0] and time >= prevEnemySpawnTime + MIN_ENEMY_SPAWN_TIME):
		var tempEnemy = enemyWave.pop_front()
		var newEnemy = tempEnemy[1].instantiate()
		prevEnemySpawnTime = time
		
		newEnemy.position = Vector2(1050, randf_range(10, 700))
		
		get_parent().add_child(newEnemy)
		

func CreateEnemyWave() -> void:
	enemyWave.clear() #just to be certain
	
	var score = Gamemanager.score
	var difficulty = 0.0
	var iterations = 0 # to prevent any potential infinite loops
	
	while (difficulty < score and iterations <= MAX_WAVE_CREATION_ITERATIONS):
		var enemyScene = enemyArray.pick_random()
		var enemy = enemyScene.instantiate()
		
		# check if enemy is too strong before adding it to the wave
		if (enemy.difficulty + difficulty <= score):
			var spawnTime = randf_range(waveStartTime, waveStartTime + waveDuration)
			enemyWave.append([spawnTime, enemyScene])
			
			difficulty += enemy.difficulty
		
		enemy.queue_free()
		iterations += 1
	
	# to set base difficulty before it begins ramping up
	if (score <= 20): #TODO: set base difficulty threshold and difficulty
		for num in range(4):
			var spawnTime = randf_range(waveStartTime, waveStartTime + waveDuration)
			var enemyScene = gruntEnemy
			enemyWave.append([spawnTime, enemyScene])
		
		difficulty = 6.0 # to prevent filling the wave with additional grunts
	
	
	# if wave creation timed out, fill remaining difficulty with grunt enemies
	for num in range(MAX_ADDITIONAL_GRUNTS):
		
		if (difficulty >= score):
			break
		
		var spawnTime = randf_range(waveStartTime, waveStartTime + waveDuration)
		var enemyScene = gruntEnemy
		var enemy = enemyScene.instantiate()
		enemyWave.append([spawnTime, enemyScene])
		
		difficulty += enemy.difficulty
		enemy.queue_free()
	
	enemyWave.sort()
		
