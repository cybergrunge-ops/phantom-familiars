# wells: cooldowns tick down, a pearl fished out of the water forgets its wait, and any Phantom Pearl floating in water gets a look
scoreboard players remove @e[type=marker,tag=phantom.well,scores={phantom.cool=1..}] phantom.cool 1
execute as @e[type=item,tag=phantom.waiting] at @s unless block ~ ~ ~ minecraft:water run tag @s remove phantom.waiting
execute as @e[type=item] at @s if block ~ ~ ~ minecraft:water if data entity @s Item.components."minecraft:custom_data".cg_phantom_familiars.pearl run function cg_phantom_familiars:well/try
