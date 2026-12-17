# run once after updating from an older version: /function cg_phantom_familiars:friends/upgrade  (gives every saved friend an id)
data modify storage cg_phantom_familiars:t q set from storage cg_phantom_familiars:pool friends
data modify storage cg_phantom_familiars:t nl set value []
execute if data storage cg_phantom_familiars:t q[0] run function cg_phantom_familiars:friends/upgrade_next
data modify storage cg_phantom_familiars:pool friends set from storage cg_phantom_familiars:t nl
