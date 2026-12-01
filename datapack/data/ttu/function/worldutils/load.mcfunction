# Setup Scoreboards
scoreboard objectives remove spawn_state
scoreboard objectives add spawn_state dummy
scoreboard players set @a spawn_state 2

# Setup Trigger Scoreboards
scoreboard objectives add suicide trigger
scoreboard objectives add spawn trigger

# Enable triggers for all players so they can use them
scoreboard players enable @a suicide
scoreboard players enable @a spawn

# Initialize data storage defaults only if they don't exist
execute unless data storage ttu:worldutils radius run data modify storage ttu:worldutils radius set value 10
execute unless data storage ttu:worldutils shape run data modify storage ttu:worldutils shape set value "square"

# Initialize world height constants only if they don't exist
execute unless data storage ttu:worldutils min_y run data modify storage ttu:worldutils min_y set value -64
execute unless data storage ttu:worldutils max_y run data modify storage ttu:worldutils max_y set value 320
execute unless data storage ttu:worldutils total_height run data modify storage ttu:worldutils total_height set value 384

# Marker Management
execute unless entity @e[type=marker,tag=spawn_marker] run function ttu:worldutils/set_spawn

tellraw @a {"text":"WorldUtils Loaded!","color":"red","bold":true}
