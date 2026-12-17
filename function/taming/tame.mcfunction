# as the phantom: it accepts. same flying AI, but harmless and sunproof
tag @s add phantom.calm
tag @s remove phantom.target
attribute @s minecraft:attack_damage base set 0
data modify entity @s equipment.head set value {id:"minecraft:leather_helmet",count:1,components:{"minecraft:unbreakable":{}}}
data modify entity @s drop_chances.head set value 0f
execute at @s run particle minecraft:heart ~ ~0.6 ~ 0.7 0.5 0.7 0.05 16
execute at @s run playsound minecraft:entity.allay.item_given neutral @a ~ ~ ~ 1 1
function #cg_phantom_familiars:tame
