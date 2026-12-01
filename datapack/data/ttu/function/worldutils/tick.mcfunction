# Calculate derived macro variables directly inside the single storage
execute store result storage ttu:worldutils neg_range int -1 run data get storage ttu:worldutils radius
execute store result storage ttu:worldutils range_double int 2 run data get storage ttu:worldutils radius

# Run the logic at the marker for every player using the single storage
execute at @e[type=marker,tag=spawn_marker,limit=1] as @a run function ttu:worldutils/spawn_range with storage ttu:worldutils

# --- /trigger suicide ---
execute as @a[scores={suicide=1..}] run kill @s
scoreboard players reset @a[scores={suicide=1..}] suicide
scoreboard players enable @a suicide

# --- /trigger spawn ---
execute as @a[scores={spawn=1..}] at @e[type=marker,tag=spawn_marker,limit=1] run tp @s ~0.5 ~ ~0.5
scoreboard players reset @a[scores={spawn=1..}] spawn
scoreboard players enable @a spawn
