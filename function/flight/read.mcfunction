# as the phantom: read the rider's suggestion into the four pilot numbers
scoreboard players set #dv phantom.scratch 0
scoreboard players set #in phantom.scratch 0
execute on passengers if entity @s[type=player] store result score #ly phantom.scratch run data get entity @s Rotation[0] 100
execute on passengers if entity @s[type=player] store result score #lp phantom.scratch run data get entity @s Rotation[1] 100
execute on passengers if predicate cg_phantom_familiars:jump run scoreboard players set #dv phantom.scratch 1
execute on passengers if predicate cg_phantom_familiars:left run scoreboard players set #in phantom.scratch -1
execute on passengers if predicate cg_phantom_familiars:right run scoreboard players set #in phantom.scratch 1
