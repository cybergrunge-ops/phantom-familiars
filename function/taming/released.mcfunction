# as a friend that was just set free, at it
title @a[distance=..16] actionbar [{"selector":"@s"},{"text":" is free now.","color":"light_purple"}]
particle minecraft:end_rod ~ ~0.6 ~ 0.6 0.5 0.6 0.05 20
playsound minecraft:entity.allay.death neutral @a ~ ~ ~ 1 1.2
function cg_phantom_familiars:life/leave
