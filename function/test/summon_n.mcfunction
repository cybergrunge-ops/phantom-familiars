# as the player, macro n = index in the pool: the friend appears 3 blocks up, waiting to be ridden
data remove storage cg_phantom_familiars:t e
$data modify storage cg_phantom_familiars:t e set from storage cg_phantom_familiars:pool friends[$(n)]
execute unless data storage cg_phantom_familiars:t e run return run tellraw @s {"text":"No friend at that number (counting from 0).","color":"gray"}
summon phantom ~ ~3 ~ {Tags:["phantom.tameable","phantom.summoned"],PersistenceRequired:1b}
execute as @e[type=phantom,tag=phantom.summoned,distance=..5,limit=1] at @s run function cg_phantom_familiars:life/summon
