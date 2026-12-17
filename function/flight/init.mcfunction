scoreboard players operation @s phantom.scratchaw = #ly phantom.scratch
scoreboard players set @s phantom.pitch 0
execute unless score @s phantom.pace matches 1.. run function cg_phantom_familiars:flight/roll
scoreboard players operation @s phantom.speed = @s phantom.pace
tag @s add phantom.init
scoreboard players operation @s phantom.remaining = @s phantom.patience
execute if entity @s[tag=phantom.friend] run scoreboard players operation @s phantom.remaining += #bonusfriend phantom.scratch
execute unless entity @s[tag=phantom.friend] run scoreboard players operation @s phantom.remaining += #bonustest phantom.scratch
data modify entity @s DeathLootTable set value "minecraft:empty"

function #cg_phantom_familiars:init
