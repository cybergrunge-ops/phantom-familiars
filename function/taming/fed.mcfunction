# as the friend, at it: +2 hearts (40 tenths of a point) up to its maximum; nothing happens at full health
execute store result score #h phantom.scratch run data get entity @s Health 10
execute if score #h phantom.scratch >= @s phantom.hpmax run return 0
scoreboard players add #h phantom.scratch 40
scoreboard players operation #h phantom.scratch < @s phantom.hpmax
execute store result entity @s Health float 0.1 run scoreboard players get #h phantom.scratch
scoreboard players set #fed phantom.scratch 1
particle minecraft:heart ~ ~0.6 ~ 0.5 0.4 0.5 0.05 6
playsound minecraft:entity.generic.eat neutral @a ~ ~ ~ 1 1
