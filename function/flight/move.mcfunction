$execute at @s rotated $(y) $(p) positioned ^ ^ ^2 unless block ~ ~ ~ #minecraft:replaceable run tag @s add phantom.hit
$execute at @s rotated $(y) $(p) positioned ^ ^1.8 ^2 unless block ~ ~ ~ #minecraft:replaceable run tag @s add phantom.hit
$execute at @s rotated $(y) $(p) positioned ^0.6 ^ ^2 unless block ~ ~ ~ #minecraft:replaceable run tag @s add phantom.hit
$execute at @s rotated $(y) $(p) positioned ^-0.6 ^ ^2 unless block ~ ~ ~ #minecraft:replaceable run tag @s add phantom.hit
execute if entity @s[tag=phantom.hit] run function cg_phantom_familiars:flight/hit
$execute unless entity @s[tag=phantom.hit] at @s rotated $(y) $(p) positioned ^ ^ ^4 unless block ~ ~ ~ #minecraft:replaceable run tag @s add phantom.slow1
$execute unless entity @s[tag=phantom.hit] at @s rotated $(y) $(p) positioned ^ ^ ^3 unless block ~ ~ ~ #minecraft:replaceable run tag @s add phantom.slow2
$execute unless score #l phantom.scratch matches 0 at @s rotated $(y) $(p) positioned ^$(w) ^ ^ unless block ~ ~ ~ #minecraft:replaceable run tag @s add phantom.side
$execute unless score #l phantom.scratch matches 0 at @s rotated $(y) $(p) positioned ^$(w2) ^ ^ unless block ~ ~ ~ #minecraft:replaceable run tag @s add phantom.side
execute if entity @s[tag=phantom.side] run scoreboard players set @s phantom.dodge 0
$execute unless entity @s[tag=phantom.hit] unless entity @s[tag=phantom.slow1] unless entity @s[tag=phantom.slow2] at @s rotated $(y) $(p) run tp @s ^ ^ ^$(s)
$execute unless entity @s[tag=phantom.hit] if entity @s[tag=phantom.slow1] unless entity @s[tag=phantom.slow2] at @s rotated $(y) $(p) run tp @s ^ ^ ^$(s1)
$execute unless entity @s[tag=phantom.hit] if entity @s[tag=phantom.slow2] at @s rotated $(y) $(p) run tp @s ^ ^ ^$(s2)
$execute unless score #l phantom.scratch matches 0 unless entity @s[tag=phantom.side] at @s rotated $(y) $(p) run tp @s ^$(l) ^ ^
tag @s remove phantom.hit
tag @s remove phantom.slow1
tag @s remove phantom.slow2
tag @s remove phantom.side
