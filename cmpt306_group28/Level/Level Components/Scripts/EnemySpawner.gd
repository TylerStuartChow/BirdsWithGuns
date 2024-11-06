extends Node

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


#TODO:set these values
@export var waveDuration: float
@export var MAX_WAVE_CREATION_ITERATIONS: int
@export var MAX_ADDITIONAL_GRUNTS: int # max number of grunts to spawn if wave creation timed out before reaching the right difficulty
@export var MIN_ENEMY_SPAWN_TIME: int # minimum time until the next enemy is allowed to spawn
@export var gruntEnemy: Enemy #TODO: decide what enemy will be the grunt

var score = 0.0 #TODO: temporary variable until the score system is set up
var waveStartTime = 5.0

# TODO: set enemyArray to something
@export var enemyArray: Array[PackedScene] = [] # array of all the types of regular enemies that can spawn 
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
		
		#TODO: create instance of whatever enemy was selected

func CreateEnemyWave() -> void:
	enemyWave.clear() #just to be certain
	
	# TODO: set this when score singleton is set up
	#score = GetScore()
	var difficulty = 0.0
	var iterations = 0 # to prevent any potential infinite loops
	
	while (difficulty < score and iterations <= MAX_WAVE_CREATION_ITERATIONS):
		var enemy = enemyArray.pick_random()
		
		# check if enemy is too strong before adding it to the wave
		#TODO: update when enemies have a difficulty value
		#if (enemy.difficulty + difficulty <= score):
		if (true): # TODO: replace with the above if when ready
			var spawnTime = randf_range(waveStartTime, waveStartTime + waveDuration)
			enemyWave.append([spawnTime, enemy])
			
			#TODO: update when enemies have a difficlty value
			#difficulty += enemy.difficulty
		
		iterations += 1
	
	# to set base difficulty before it begins ramping up
	#TODO: set base difficulty threshold and difficulty
	if (score <= 6): 
		for num in range(3): #TODO: set amount
			var spawnTime = randf_range(waveStartTime, waveStartTime + waveDuration)
			var enemy = gruntEnemy
			enemyWave.append([spawnTime, enemy])
		
		difficulty = 6.0 # to prevent filling the wave with additional grunts
	
	
	# if wave creation timed out, fill remaining difficulty with grunt enemies
	for num in range(MAX_ADDITIONAL_GRUNTS):
		
		if (difficulty >= score):
			break
		
		var spawnTime = randf_range(waveStartTime, waveStartTime + waveDuration)
		var enemy = gruntEnemy
		enemyWave.append([spawnTime, enemy])
		
		#TODO: set when I can access enemy difficulty value
		#difficulty += enemy.difficulty
	
	enemyWave.sort()
		
