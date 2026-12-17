# walks q: every friend goes into nl except the one being set free (id #fid, and only if it is the player's)
data modify storage cg_phantom_familiars:t e set from storage cg_phantom_familiars:t q[0]
data remove storage cg_phantom_familiars:t q[0]
scoreboard players set #hit phantom.scratch 0
execute store result score #f2 phantom.scratch run data get storage cg_phantom_familiars:t e.fid
execute if score #f2 phantom.scratch = #fid phantom.scratch run function cg_phantom_familiars:friends/free_check
execute unless score #hit phantom.scratch matches 1 run data modify storage cg_phantom_familiars:t nl append from storage cg_phantom_familiars:t e
execute if data storage cg_phantom_familiars:t q[0] run function cg_phantom_familiars:friends/free_next
