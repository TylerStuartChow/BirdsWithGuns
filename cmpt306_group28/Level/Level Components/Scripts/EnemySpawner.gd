extends Node2D

#TODO: list of things that need to be completed and edited before it will work
"""
- setting the initial values + node to run on
- access to an array of all regular enemies
- a grunt enemy to spawn if the wave is not difficult enough before timing out
- access to player score
- access to an enemy's difficulty value
- a way to spawn enemies
- set up what the base difficulty should look like before difficulty increases

"""


@export var waveDuration: float
@export var MAX_WAVE_CREATION_ITERATIONS: int
@export var MAX_ADDITIONAL_GRUNTS: int # max number of grunts to spawn if wave creation timed out before reaching the right difficulty
@export var MIN_ENEMY_SPAWN_TIME: float # minimum time until the next enemy is allowed to spawn
@export var gruntEnemy: PackedScene #TODO: decide what enemy will be the grunt

var score = 0.0 #TODO: temporary variable until the score system is set up
var waveStartTime = 5.0

 # array of all the types of regular enemies that can spawn
#@export var enemyArray: Array[Enemy] = [] 
@export var enemyArray: Array[PackedScene] = [] 




var enemyWave = []
var prevEnemySpawnTime = 0.0 # the time when the previous enemy was spawned, used to prevent too many enemies from spawning at the same time


# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	CreateEnemyWave()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	var time = Time.get_unix_time_from_system()
	
	# create new wave of enemies
	if (time >= waveStartTime + waveDuration):
		CreateEnemyWave()
		waveStartTime = time
	
	# spawning enemies
	if (!enemyWave.is_empty() and time > enemyWave[0][0] and time >= prevEnemySpawnTime + MIN_ENEMY_SPAWN_TIME):
		var tempEnemy = enemyWave.pop_front()
		prevEnemySpawnTime = time
		#print(tempEnemy[1].name)
		var newEnemy = tempEnemy[1].instantiate()
		
		var screenEdge = get_viewport_rect().size
		newEnemy.position = Vector2(screenEdge.x, randf_range(10, screenEdge.y - 10))
		#newEnemy.position = Vector2(0, 0)
		
		get_parent().add_child(newEnemy)
		

func CreateEnemyWave() -> void:
	enemyWave.clear() #just to be certain
	
	# TODO: set this when score singleton is set up
	#score = GetScore()
	var difficulty = 0.0
	var iterations = 0 # to prevent any potential infinite loops
	
	while (difficulty < score and iterations <= MAX_WAVE_CREATION_ITERATIONS):
		var enemyScene = enemyArray.pick_random()
		var enemy = enemyScene.instantiate()
		
		# check if enemy is too strong before adding it to the wave
		if (enemy.difficulty + difficulty <= score):
		#if (true): # TODO: replace with the above if when ready
			var spawnTime = randf_range(waveStartTime, waveStartTime + waveDuration)
			enemyWave.append([spawnTime, enemyScene])
			

			difficulty += enemy.difficulty
		
		iterations += 1
	
	# to set base difficulty before it begins ramping up
	#TODO: set base difficulty threshold and difficulty
	if (score <= 6): 
		for num in range(3):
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
	
	enemyWave.sort()
		
