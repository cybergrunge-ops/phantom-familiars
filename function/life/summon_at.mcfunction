# at a spot: the friend in storage cg_phantom_familiars:t e appears 3 blocks up, waiting to be ridden (same as test/summon_n)
summon phantom ~ ~3 ~ {Tags:["phantom.tameable","phantom.summoned"],PersistenceRequired:1b}
execute as @e[type=phantom,tag=phantom.summoned,distance=..5,limit=1] at @s run function cg_phantom_familiars:life/summon
