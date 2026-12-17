# as a friend phantom: its pool entry is removed (by id, no owner check)
scoreboard players operation #fid phantom.scratch = @s phantom.fid
execute unless score #fid phantom.scratch matches 1.. run return 0
data modify storage cg_phantom_familiars:t q set from storage cg_phantom_familiars:pool friends
data modify storage cg_phantom_familiars:t nl set value []
execute if data storage cg_phantom_familiars:t q[0] run function cg_phantom_familiars:friends/drop_next
data modify storage cg_phantom_familiars:pool friends set from storage cg_phantom_familiars:t nl
