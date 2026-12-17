# as an interaction entity, every tick: stick to its phantom; vanish when the phantom is gone
scoreboard players operation #id phantom.scratch = @s phantom.id
scoreboard players set #found phantom.scratch 0
tag @s add phantom.self
execute as @e[type=phantom,tag=phantom.tameable] if score @s phantom.id = #id phantom.scratch at @s run function cg_phantom_familiars:door/follow_to
tag @s remove phantom.self
execute if score #found phantom.scratch matches 0 run kill @s
