# walks the queue q: friends that belong to the thrower go to well/avail
data modify storage cg_phantom_familiars:t e set from storage cg_phantom_familiars:t q[0]
data remove storage cg_phantom_familiars:t q[0]
data remove storage cg_phantom_familiars:t ou
data modify storage cg_phantom_familiars:t ou set from storage cg_phantom_familiars:t e.owner
execute store success score #diff phantom.scratch run data modify storage cg_phantom_familiars:t ou set from storage cg_phantom_familiars:t pu
execute if score #diff phantom.scratch matches 0 run function cg_phantom_familiars:well/avail
execute if data storage cg_phantom_familiars:t q[0] run function cg_phantom_familiars:well/own
