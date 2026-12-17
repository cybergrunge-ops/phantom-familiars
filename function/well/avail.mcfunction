# a friend (storage t e) of the wisher: counted in #owned, and added to own if it is not already out and has rides left today
scoreboard players add #owned phantom.scratch 1
execute store result score #fid phantom.scratch run data get storage cg_phantom_familiars:t e.fid
scoreboard players set #ok phantom.scratch 1
execute as @e[type=phantom,tag=phantom.friend,tag=!phantom.gone] if score @s phantom.fid = #fid phantom.scratch run scoreboard players set #ok phantom.scratch 0
execute if score #ok phantom.scratch matches 0 run return 0
execute store result storage cg_phantom_familiars:t c.fid int 1 run scoreboard players get #fid phantom.scratch
scoreboard players set #ok phantom.scratch 0
function cg_phantom_familiars:well/rested with storage cg_phantom_familiars:t c
execute if score #ok phantom.scratch matches 0 run return 0
data modify storage cg_phantom_familiars:t own append from storage cg_phantom_familiars:t e
scoreboard players add #n phantom.scratch 1
