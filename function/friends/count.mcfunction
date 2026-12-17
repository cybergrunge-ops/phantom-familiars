# as the player: #own = how many friends they have
scoreboard players set #own phantom.scratch 0
data modify storage cg_phantom_familiars:t q set from storage cg_phantom_familiars:pool friends
data modify storage cg_phantom_familiars:t pu set from entity @s UUID
execute if data storage cg_phantom_familiars:t q[0] run function cg_phantom_familiars:friends/count_next
