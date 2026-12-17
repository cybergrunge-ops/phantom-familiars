# as the player (shears in hand) clicking a friend (tagged phantom.target): if it is theirs, the friendship ends for good
execute store result score #fid phantom.scratch run scoreboard players get @e[type=phantom,tag=phantom.target,limit=1] phantom.fid
execute unless score #fid phantom.scratch matches 1.. run return run title @s actionbar {"text":"[debug] this friend has no id yet: run friends/upgrade","color":"dark_gray"}
data modify storage cg_phantom_familiars:t pu set from entity @s UUID
data modify storage cg_phantom_familiars:t q set from storage cg_phantom_familiars:pool friends
data modify storage cg_phantom_familiars:t nl set value []
scoreboard players set #freed phantom.scratch 0
execute if data storage cg_phantom_familiars:t q[0] run function cg_phantom_familiars:friends/free_next
execute if score #freed phantom.scratch matches 0 run return run title @s actionbar {"text":"That friend is not yours to set free.","color":"gray"}
data modify storage cg_phantom_familiars:pool friends set from storage cg_phantom_familiars:t nl
execute as @e[type=phantom,tag=phantom.target,limit=1] at @s run function cg_phantom_familiars:taming/released
