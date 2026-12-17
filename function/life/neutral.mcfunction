# as a calm, unnamed phantom that has been ridden: nobody on it means vanilla AI again (swoops, can despawn when far)
scoreboard players set #has phantom.scratch 0
execute on passengers if entity @s[type=player] run scoreboard players set #has phantom.scratch 1
execute if score #has phantom.scratch matches 1 run return 0
data modify entity @s NoAI set value 0b
scoreboard players set @s phantom.idle 0
scoreboard players set @s phantom.fade 0
effect clear @s minecraft:invisibility
