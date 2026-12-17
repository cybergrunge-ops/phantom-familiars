# as the player: /function cg_phantom_familiars:friends/list  (prints your phantom friends, colour-coded)
data modify storage cg_phantom_familiars:t q set from storage cg_phantom_familiars:pool friends
data modify storage cg_phantom_familiars:t pu set from entity @s UUID
scoreboard players set #shown phantom.scratch 0
tellraw @s {"text":"Your phantom friends","color":"gold","bold":true}
execute if data storage cg_phantom_familiars:t q[0] run function cg_phantom_familiars:friends/list_next
execute if score #shown phantom.scratch matches 0 run tellraw @s {"text":"None yet. Tame one and give it a name.","color":"gray"}
