# as a fresh phantom, at it; storage cg_phantom_familiars:t e = a pool entry: the phantom becomes that friend again
tag @s remove phantom.summoned
tag @s add phantom.calm
tag @s add phantom.friend
attribute @s minecraft:scale base set 1.4
attribute @s minecraft:max_health base set 30
attribute @s minecraft:attack_damage base set 0
data modify entity @s Health set from storage cg_phantom_familiars:t e.health
data modify entity @s CustomName set from storage cg_phantom_familiars:t e.name
data modify entity @s equipment.head set value {id:"minecraft:leather_helmet",count:1,components:{"minecraft:unbreakable":{}}}
data modify entity @s drop_chances.head set value 0f
execute store result score @s phantom.pace run data get storage cg_phantom_familiars:t e.pace
execute store result score @s phantom.agility run data get storage cg_phantom_familiars:t e.agility
execute store result score @s phantom.dexterity run data get storage cg_phantom_familiars:t e.dexterity
execute store result score @s phantom.patience run data get storage cg_phantom_familiars:t e.patience
execute store result score @s phantom.variant run data get storage cg_phantom_familiars:t e.variant
execute store result score @s phantom.fid run data get storage cg_phantom_familiars:t e.fid
scoreboard players set @s phantom.hpmax 300
execute store result score @s phantom.hp run data get entity @s Health 10
# hovers in place, waiting for its rider (a real "will" for this comes later)
data modify entity @s NoAI set value 1b
function cg_phantom_familiars:door/add
execute at @s run particle minecraft:happy_villager ~ ~0.6 ~ 0.6 0.5 0.6 0.05 14
function #cg_phantom_familiars:summon
