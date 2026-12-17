# as the pearl item: spend one pearl from the stack
execute store result score #cnt phantom.scratch run data get entity @s Item.count
scoreboard players remove #cnt phantom.scratch 1
execute if score #cnt phantom.scratch matches 1.. store result entity @s Item.count int 1 run scoreboard players get #cnt phantom.scratch
execute if score #cnt phantom.scratch matches ..0 run kill @s
tag @s remove phantom.waiting
