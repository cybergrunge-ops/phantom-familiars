data remove storage cg_phantom_familiars:t ou
data modify storage cg_phantom_familiars:t ou set from storage cg_phantom_familiars:t e.owner
execute store success score #diff phantom.scratch run data modify storage cg_phantom_familiars:t ou set from storage cg_phantom_familiars:t pu
execute if score #diff phantom.scratch matches 0 run scoreboard players set #hit phantom.scratch 1
execute if score #diff phantom.scratch matches 0 run scoreboard players set #freed phantom.scratch 1
