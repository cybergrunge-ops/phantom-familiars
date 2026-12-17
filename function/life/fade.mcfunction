scoreboard players remove @s phantom.fade 1
scoreboard players operation #phase phantom.scratch = @s phantom.fade
scoreboard players operation #phase phantom.scratch %= #eight phantom.scratch
execute if score #phase phantom.scratch matches ..3 run effect give @s minecraft:invisibility 1 0 true
execute if score #phase phantom.scratch matches 4.. run effect clear @s minecraft:invisibility
execute if score @s phantom.fade matches 0 run function cg_phantom_familiars:life/leave
