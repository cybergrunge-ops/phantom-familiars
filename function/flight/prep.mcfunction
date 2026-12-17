# as the ridden phantom, after the speed update, before flight/move: dodge state and soft-arrival speeds, stored in storage t (l w w2 s1 s2)
execute if score @s phantom.dcool matches 1.. run scoreboard players remove @s phantom.dcool 1
execute if score #dv phantom.scratch matches 1 unless score #in phantom.scratch matches 0 unless score @s phantom.lastin matches -1 unless score @s phantom.lastin matches 1 unless score @s phantom.dodge matches 1.. unless score @s phantom.dcool matches 1.. run function cg_phantom_familiars:flight/dodge_go
scoreboard players operation @s phantom.lastin = #in phantom.scratch
scoreboard players set #l phantom.scratch 0
scoreboard players set #w phantom.scratch 0
scoreboard players set #w2 phantom.scratch 0
execute if score @s phantom.dodge matches 1.. run function cg_phantom_familiars:flight/dodge_step
scoreboard players operation #s1 phantom.scratch = @s phantom.speed
scoreboard players operation #s1 phantom.scratch *= #c2 phantom.scratch
scoreboard players operation #s1 phantom.scratch /= #c3 phantom.scratch
scoreboard players operation #s2 phantom.scratch = @s phantom.speed
scoreboard players operation #s2 phantom.scratch /= #c3 phantom.scratch
execute store result storage cg_phantom_familiars:t l double 0.01 run scoreboard players get #l phantom.scratch
execute store result storage cg_phantom_familiars:t w double 0.01 run scoreboard players get #w phantom.scratch
execute store result storage cg_phantom_familiars:t w2 double 0.01 run scoreboard players get #w2 phantom.scratch
execute store result storage cg_phantom_familiars:t s1 double 0.01 run scoreboard players get #s1 phantom.scratch
execute store result storage cg_phantom_familiars:t s2 double 0.01 run scoreboard players get #s2 phantom.scratch
