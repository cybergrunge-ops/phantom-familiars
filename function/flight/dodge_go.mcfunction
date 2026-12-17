# as the phantom: a fresh left/right press in a dive. 8 ticks of sidestep, then about a second of rest
scoreboard players set @s phantom.dodge 8
scoreboard players operation @s phantom.dodgedir = #in phantom.scratch
scoreboard players set @s phantom.dcool 30
execute at @s run particle minecraft:cloud ~ ~ ~ 0.4 0.2 0.4 0.02 8
execute at @s run playsound minecraft:entity.phantom.flap neutral @a ~ ~ ~ 1.2 1.5
