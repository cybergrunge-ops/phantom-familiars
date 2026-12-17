# as a friend about to leave: its current health goes back into its pool entry (matched by id)
scoreboard players operation #fid phantom.scratch = @s phantom.fid
execute unless score #fid phantom.scratch matches 1.. run return 0
data modify storage cg_phantom_familiars:t hp set from entity @s Health
data modify storage cg_phantom_familiars:t q set from storage cg_phantom_familiars:pool friends
data modify storage cg_phantom_familiars:t nl set value []
execute if data storage cg_phantom_familiars:t q[0] run function cg_phantom_familiars:friends/store_next
# only replace the pool if the walk produced something, so a failed walk can never wipe it
execute if data storage cg_phantom_familiars:t nl[0] run data modify storage cg_phantom_familiars:pool friends set from storage cg_phantom_familiars:t nl
