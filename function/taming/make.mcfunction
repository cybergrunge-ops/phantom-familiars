tag @s remove phantom.new
# bigger and sturdier than a normal phantom
attribute @s minecraft:scale base set 1.4
attribute @s minecraft:max_health base set 30
data modify entity @s Health set value 30f
# color variant id (0..5); the resource pack reads this later
execute store result score @s phantom.variant run random value 0..5
execute store result score @s phantom.hpmax run data get entity @s Health 10
scoreboard players operation @s phantom.hp = @s phantom.hpmax
function cg_phantom_familiars:door/add
