# as an interaction door: did the player who just clicked (tag phantom.me) click THIS one?
execute unless data entity @s interaction.player run return 0
data modify storage cg_phantom_familiars:t iu set from entity @s interaction.player
execute store success score #diff phantom.scratch run data modify storage cg_phantom_familiars:t iu set from storage cg_phantom_familiars:t pu
execute if score #diff phantom.scratch matches 1 run return 0
data remove entity @s interaction
# find its phantom and hand over to the player
scoreboard players operation #id phantom.scratch = @s phantom.id
execute as @e[type=phantom,tag=phantom.tameable] if score @s phantom.id = #id phantom.scratch run tag @s add phantom.target
execute as @a[tag=phantom.me,limit=1] run function cg_phantom_familiars:taming/click
tag @e[type=phantom,tag=phantom.target] remove phantom.target
