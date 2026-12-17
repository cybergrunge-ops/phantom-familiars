data modify storage cg_phantom_familiars:t e set from storage cg_phantom_familiars:t q[0]
data remove storage cg_phantom_familiars:t q[0]
execute unless data storage cg_phantom_familiars:t e.fid run function cg_phantom_familiars:friends/new_id
data modify storage cg_phantom_familiars:t nl append from storage cg_phantom_familiars:t e
execute if data storage cg_phantom_familiars:t q[0] run function cg_phantom_familiars:friends/upgrade_next
