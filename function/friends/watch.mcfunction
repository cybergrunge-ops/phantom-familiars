# as a summoned friend, every tick: at 1 heart or less the friendship ends for good
execute store result score @s phantom.hp run data get entity @s Health 10
execute if score @s phantom.hp matches ..20 run function cg_phantom_familiars:friends/parting
