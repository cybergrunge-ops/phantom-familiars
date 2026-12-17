# the first pearl in a new well: it becomes a place with an owner (the pearl is the christening, no wish this time)
summon marker ~ ~ ~ {Tags:["phantom.well","phantom.newwell"]}
data modify entity @e[type=marker,tag=phantom.newwell,distance=..0.6,limit=1] data.owner set from storage cg_phantom_familiars:t w
scoreboard players set @e[type=marker,tag=phantom.newwell,distance=..0.6] phantom.cool 60
tag @e[type=marker,tag=phantom.newwell,distance=..0.6] remove phantom.newwell
function cg_phantom_familiars:well/use
particle minecraft:soul_fire_flame ~ ~1 ~ 0.25 0.3 0.25 0.03 30
playsound minecraft:block.amethyst_block.chime block @a ~ ~ ~ 1 0.8
title @a[tag=phantom.wisher,limit=1] actionbar {"text":"The well is yours now. It will remember you.","color":"light_purple"}
