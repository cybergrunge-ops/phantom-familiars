# a friend answers: one of the thrower's friends, chosen at random, appears above the well
scoreboard players remove #n phantom.scratch 1
execute store result storage cg_phantom_familiars:t c.max int 1 run scoreboard players get #n phantom.scratch
function cg_phantom_familiars:well/pick with storage cg_phantom_familiars:t c
execute store result storage cg_phantom_familiars:t c.fid int 1 run data get storage cg_phantom_familiars:t e.fid
function cg_phantom_familiars:well/ride with storage cg_phantom_familiars:t c
function cg_phantom_familiars:life/summon_at
particle minecraft:soul_fire_flame ~ ~1 ~ 0.3 0.8 0.3 0.02 25
playsound minecraft:block.beacon.activate block @a ~ ~ ~ 0.6 1.6
