# as a Phantom Pearl item floating in water, at it: is this water a well, and who threw the pearl? then it floats for a while before anything happens
execute unless block ~1 ~ ~ #cg_phantom_familiars:well_rim run return run function cg_phantom_familiars:well/no
execute unless block ~-1 ~ ~ #cg_phantom_familiars:well_rim run return run function cg_phantom_familiars:well/no
execute unless block ~ ~ ~1 #cg_phantom_familiars:well_rim run return run function cg_phantom_familiars:well/no
execute unless block ~ ~ ~-1 #cg_phantom_familiars:well_rim run return run function cg_phantom_familiars:well/no
data remove storage cg_phantom_familiars:t w
data modify storage cg_phantom_familiars:t w set from entity @s Thrower
execute unless data storage cg_phantom_familiars:t w run return run title @a[distance=..8] actionbar {"text":"[debug] this pearl has no Thrower (dropped by something other than a player?)","color":"dark_gray"}
tag @a remove phantom.wisher
execute as @a run function cg_phantom_familiars:well/who
execute unless entity @a[tag=phantom.wisher,limit=1] run return 0
# floating: sparkles the whole time, soul fire in the last 2 seconds; nothing happens until the wait is over
execute unless entity @s[tag=phantom.waiting] run function cg_phantom_familiars:well/begin
scoreboard players remove @s phantom.wait 1
particle minecraft:end_rod ~ ~0.9 ~ 0.15 0.05 0.15 0.01 3
execute if score @s phantom.wait matches ..40 run particle minecraft:soul_fire_flame ~ ~0.9 ~ 0.1 0.05 0.1 0.01 2
execute if score @s phantom.wait matches 1.. run return 0
execute align xyz positioned ~0.5 ~0.5 ~0.5 run function cg_phantom_familiars:well/at
