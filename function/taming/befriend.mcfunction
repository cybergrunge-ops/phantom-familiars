# as a calm phantom that just got a name: it becomes a friend and goes into the pool
# a player who already has all the friends they may keep cannot take another
scoreboard players set #own phantom.scratch 0
execute at @s as @p[distance=..12] run function cg_phantom_familiars:friends/count
execute if score #own phantom.scratch >= #maxfriends phantom.scratch run return run function cg_phantom_familiars:taming/full
tag @s add phantom.friend
execute unless score @s phantom.pace matches 1.. run function cg_phantom_familiars:flight/roll
data modify storage cg_phantom_familiars:t e set value {}
function cg_phantom_familiars:friends/new_id
# extra: a bag for anything later features want to remember about this friend
data modify storage cg_phantom_familiars:t e.extra set value {}
data modify storage cg_phantom_familiars:t e.name set from entity @s CustomName
execute store result storage cg_phantom_familiars:t e.pace int 1 run scoreboard players get @s phantom.pace
execute store result storage cg_phantom_familiars:t e.agility int 1 run scoreboard players get @s phantom.agility
execute store result storage cg_phantom_familiars:t e.dexterity int 1 run scoreboard players get @s phantom.dexterity
execute store result storage cg_phantom_familiars:t e.patience int 1 run scoreboard players get @s phantom.patience
execute store result storage cg_phantom_familiars:t e.variant int 1 run scoreboard players get @s phantom.variant
execute store result storage cg_phantom_familiars:t e.health float 1 run data get entity @s Health 1
execute at @s run data modify storage cg_phantom_familiars:t e.owner set from entity @p[distance=..12] UUID
# hooks may add things to storage cg_phantom_familiars:t e (e.g. e.extra.*) before it is saved
function #cg_phantom_familiars:befriend
data modify storage cg_phantom_familiars:pool friends append from storage cg_phantom_familiars:t e
execute at @s run title @a[distance=..16] actionbar [{"selector":"@s"},{"text":" is now your friend.","color":"green"}]
execute at @s run particle minecraft:heart ~ ~0.6 ~ 0.7 0.5 0.7 0.05 18
function cg_phantom_familiars:life/leave
