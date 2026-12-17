# as a phantom, at it: give it a click door (necklace, empty hand, name tag, feeding...). safe to call twice.
execute if score @s phantom.id matches 1.. run return 0
scoreboard players add #next phantom.scratch 1
scoreboard players operation @s phantom.id = #next phantom.scratch
summon interaction ~ ~ ~ {width:1.6f,height:1.1f,response:true,Tags:["phantom.hit","phantom.fresh"]}
execute as @e[type=interaction,tag=phantom.fresh,distance=..2,limit=1] run function cg_phantom_familiars:door/init
