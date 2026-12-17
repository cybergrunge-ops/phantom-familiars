# as the pearl, at a known well: the thrower's friends that can come are gathered, the odds are rolled (1 friend 1/3, 2 friends 2/3, 3+ always)
data modify storage cg_phantom_familiars:t own set value []
data modify storage cg_phantom_familiars:t q set value []
data modify storage cg_phantom_familiars:t q set from storage cg_phantom_familiars:pool friends
data modify storage cg_phantom_familiars:t pu set from storage cg_phantom_familiars:t w
scoreboard players set #n phantom.scratch 0
scoreboard players set #owned phantom.scratch 0
execute store result score #day phantom.scratch run time query day
execute if data storage cg_phantom_familiars:t q[0] run function cg_phantom_familiars:well/own
execute if score #n phantom.scratch matches 0 run return run function cg_phantom_familiars:well/quiet
# the pearl is spent either way, and the well rests a few seconds
function cg_phantom_familiars:well/use
scoreboard players set @e[type=marker,tag=phantom.well,distance=..0.6] phantom.cool 100
execute store result score #r phantom.scratch run random value 1..3
execute if score #r phantom.scratch > #n phantom.scratch run return run function cg_phantom_familiars:well/fail
function cg_phantom_familiars:well/answer
