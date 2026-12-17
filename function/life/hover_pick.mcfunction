# as a hovering friend whose wait is over: 3 to 8 s until the next choice. after a drift it always goes home; otherwise 1 in 3 it drifts a little
execute store result score @s phantom.hold run random value 60..160
execute if entity @s[tag=phantom.away] run return run function cg_phantom_familiars:life/hover_home
execute store result score #r phantom.scratch run random value 0..2
execute unless score #r phantom.scratch matches 0 run return 0
tag @s add phantom.away
execute store result score @s phantom.tx run random value -60..60
execute store result score @s phantom.ty run random value -25..25
execute store result score @s phantom.tz run random value -60..60
