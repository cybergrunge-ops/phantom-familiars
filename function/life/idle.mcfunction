execute if entity @s[tag=phantom.keep] run return 0
scoreboard players set #has phantom.scratch 0
execute on passengers if entity @s[type=player] run scoreboard players set #has phantom.scratch 1
execute if score #has phantom.scratch matches 1 run return 0
execute if entity @s[tag=phantom.ridden] run function cg_phantom_familiars:life/dismount
execute if entity @s[tag=phantom.calm,tag=!phantom.friend] if score @s phantom.remaining matches 1.. run return run function cg_phantom_familiars:life/neutral
function #cg_phantom_familiars:idle
execute if score @s phantom.remaining matches ..0 run scoreboard players set @s phantom.idle 100
scoreboard players add @s phantom.idle 1
execute if score @s phantom.idle matches 100.. unless score @s phantom.fade matches 1.. store result score @s phantom.fade run random value 260..340
execute if score @s phantom.fade matches 1.. run function cg_phantom_familiars:life/fade
