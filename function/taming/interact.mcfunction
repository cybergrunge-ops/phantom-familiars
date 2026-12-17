# as the player, fired by advancement interact (right-clicked an entity, including our interaction doors)
advancement revoke @s only cg_phantom_familiars:interact
execute if score #debug phantom.scratch matches 1 run title @s actionbar {"text":"[debug] interact fired","color":"dark_gray"}
data modify storage cg_phantom_familiars:t pu set from entity @s UUID
tag @s add phantom.me
execute as @e[type=interaction,tag=phantom.hit] run function cg_phantom_familiars:door/click
tag @s remove phantom.me
