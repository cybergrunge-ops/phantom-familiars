tag @s add phantom.ridden
# 1. what the rider suggests -> #dv (dive 0/1), #in (turn -1/0/1), #ly #lp (look yaw/pitch x100)
function cg_phantom_familiars:flight/read
# 2. sometimes the phantom's own will wins and overwrites those four numbers
function cg_phantom_familiars:flight/blend
execute unless entity @s[tag=phantom.init] run function cg_phantom_familiars:flight/init
scoreboard players operation #u phantom.scratch = @s phantom.dexterity
scoreboard players add #u phantom.scratch 8
scoreboard players operation #b phantom.scratch = #u phantom.scratch
scoreboard players operation #b phantom.scratch *= #c22 phantom.scratch
scoreboard players add #b phantom.scratch 80
scoreboard players operation #r phantom.scratch = #b phantom.scratch
execute if score @s phantom.speed > @s phantom.pace run scoreboard players operation #r phantom.scratch /= #c2 phantom.scratch
execute if score #dv phantom.scratch matches 1 run scoreboard players operation #r phantom.scratch = @s phantom.agility
execute if score #dv phantom.scratch matches 1 run scoreboard players operation #r phantom.scratch *= #c3 phantom.scratch
execute if score #dv phantom.scratch matches 1 run scoreboard players operation #r phantom.scratch += #b phantom.scratch
scoreboard players operation #nr phantom.scratch = #r phantom.scratch
scoreboard players operation #nr phantom.scratch *= #m1 phantom.scratch
execute if score #dv phantom.scratch matches 0 run scoreboard players operation #t phantom.scratch = #in phantom.scratch
execute if score #dv phantom.scratch matches 0 run scoreboard players operation #t phantom.scratch *= #r phantom.scratch
execute if score #dv phantom.scratch matches 0 run scoreboard players operation @s phantom.scratchaw += #t phantom.scratch
execute if score #dv phantom.scratch matches 1 run function cg_phantom_familiars:flight/dive
execute if score #dv phantom.scratch matches 0 run function cg_phantom_familiars:flight/level
execute if score @s phantom.scratchaw matches 18001.. run scoreboard players remove @s phantom.scratchaw 36000
execute if score @s phantom.scratchaw matches ..-18001 run scoreboard players add @s phantom.scratchaw 36000
scoreboard players operation #sx phantom.scratch = @s phantom.agility
scoreboard players operation #q phantom.scratch = #u phantom.scratch
scoreboard players operation #q phantom.scratch *= #c2 phantom.scratch
scoreboard players operation #q phantom.scratch /= #c3 phantom.scratch
scoreboard players add #q phantom.scratch 1
scoreboard players operation #e phantom.scratch = #u phantom.scratch
scoreboard players operation #e phantom.scratch /= #c3 phantom.scratch
scoreboard players add #e phantom.scratch 1
execute if score #dv phantom.scratch matches 1 if score @s phantom.speed < #sx phantom.scratch run scoreboard players operation @s phantom.speed += #q phantom.scratch
execute if score #dv phantom.scratch matches 0 if score @s phantom.speed > @s phantom.pace run scoreboard players operation @s phantom.speed -= #e phantom.scratch
scoreboard players operation @s phantom.speed < #sx phantom.scratch
scoreboard players operation @s phantom.speed > @s phantom.pace
function cg_phantom_familiars:flight/prep
execute store result storage cg_phantom_familiars:t y double 0.01 run scoreboard players get @s phantom.scratchaw
execute store result storage cg_phantom_familiars:t p double 0.01 run scoreboard players get @s phantom.pitch
execute store result storage cg_phantom_familiars:t s double 0.01 run scoreboard players get @s phantom.speed
function cg_phantom_familiars:flight/move with storage cg_phantom_familiars:t
execute store result entity @s Rotation[0] float 0.01 run scoreboard players get @s phantom.scratchaw
scoreboard players operation #np phantom.scratch = @s phantom.pitch
scoreboard players operation #np phantom.scratch *= #m1 phantom.scratch
execute store result entity @s Rotation[1] float 0.01 run scoreboard players get #np phantom.scratch
function cg_phantom_familiars:flight/time
function #cg_phantom_familiars:ride
