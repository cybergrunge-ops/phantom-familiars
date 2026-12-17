kill @e[type=phantom,tag=phantom.gone]
execute as @a on vehicle if entity @s[type=phantom] run function cg_phantom_familiars:flight/ride
execute as @a on vehicle if entity @s[type=phantom] store result score @s phantom.scratch run data get entity @s Pos[1]
execute as @a on vehicle if score @s phantom.scratch matches 200.. at @s run tp @s ~ ~-0.4 ~
execute as @e[type=phantom,tag=phantom.init] run function cg_phantom_familiars:life/idle
execute as @e[type=phantom,tag=!phantom.tameable] at @s run function cg_phantom_familiars:taming/adopt
execute as @e[type=phantom,tag=phantom.tameable,tag=!phantom.calm,tag=!phantom.hurt] run function cg_phantom_familiars:taming/watch
execute as @e[type=phantom,tag=phantom.calm,tag=!phantom.friend] if data entity @s CustomName run function cg_phantom_familiars:taming/befriend
execute as @e[type=interaction,tag=phantom.hit] run function cg_phantom_familiars:door/follow
function cg_phantom_familiars:diary/tick
function cg_phantom_familiars:well/tick
execute as @e[type=phantom,tag=phantom.friend,tag=!phantom.gone] run function cg_phantom_familiars:friends/watch
execute as @e[type=phantom,tag=phantom.friend,tag=!phantom.init,tag=!phantom.gone] run function cg_phantom_familiars:life/waiting
