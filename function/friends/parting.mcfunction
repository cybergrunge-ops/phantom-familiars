# as a friend that is down to 1 heart: gone from the pool, and gone from the world
function cg_phantom_familiars:friends/drop
execute at @s run title @a[distance=..16] actionbar [{"selector":"@s"},{"text":" has left for good.","color":"gray"}]
execute at @s run particle minecraft:smoke ~ ~0.6 ~ 0.5 0.4 0.5 0.02 12
execute at @s run playsound minecraft:entity.allay.death neutral @a ~ ~ ~ 1 0.8
function cg_phantom_familiars:life/leave
