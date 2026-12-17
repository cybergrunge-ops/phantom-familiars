# as a summoned friend nobody has ridden yet, every tick: it hovers calmly; if nobody comes it gets bored, flickers and leaves
scoreboard players set #has phantom.scratch 0
execute on passengers if entity @s[type=player] run scoreboard players set #has phantom.scratch 1
execute if score #has phantom.scratch matches 1 run return 0
function cg_phantom_familiars:life/hover
scoreboard players add @s phantom.idle 1
execute unless score @s phantom.fade matches 1.. if score @s phantom.idle >= #waitfriend phantom.scratch store result score @s phantom.fade run random value 260..340
execute if score @s phantom.fade matches 1.. run function cg_phantom_familiars:life/fade
