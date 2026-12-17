scoreboard players set @s phantom.idle 0
scoreboard players remove @s phantom.remaining 1
execute if score @s phantom.remaining matches ..0 unless score @s phantom.fade matches 1.. store result score @s phantom.fade run random value 260..340
execute if score @s phantom.remaining matches 1.. if score @s phantom.fade matches 1.. run function cg_phantom_familiars:life/calm
execute if score @s phantom.fade matches 1.. run function cg_phantom_familiars:life/fade
