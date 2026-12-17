function #cg_phantom_familiars:leave
# leave without a death animation or particles: step the rider off and send it far below the world; fly kills it a tick later, once clients have stopped tracking it
execute on passengers run ride @s dismount
data modify entity @s DeathLootTable set value "minecraft:empty"
tag @s add phantom.gone
execute at @s run tp @s ~ -1000 ~
