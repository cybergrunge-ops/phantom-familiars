# as the player, phantom.target = the wild tameable they clicked. returns 1 if it was a necklace offer
execute unless data entity @s SelectedItem.components."minecraft:custom_data".cg_phantom_familiars.necklace run return run title @s actionbar {"text":"[debug] no necklace detected in hand","color":"dark_gray"}
execute if entity @e[type=phantom,tag=phantom.target,tag=phantom.hurt,limit=1] run title @s actionbar {"text":"It remembers being hurt.","color":"gray"}
execute if entity @e[type=phantom,tag=phantom.target,tag=phantom.hurt,limit=1] run return 1
# spend one of the necklace's three offers: take it away, hand back one with more wear (the third offer breaks it)
scoreboard players set #d phantom.scratch 0
execute store result score #d phantom.scratch run data get entity @s SelectedItem.components."minecraft:damage"
execute if score #d phantom.scratch matches ..0 run scoreboard players set #d phantom.scratch 0
scoreboard players set #c phantom.scratch 0
execute if score #d phantom.scratch matches 0 store result score #c phantom.scratch run clear @s minecraft:echo_shard[minecraft:custom_data~{cg_phantom_familiars:{necklace:1b}},minecraft:damage=0] 1
execute if score #d phantom.scratch matches 0 if score #c phantom.scratch matches 0 store result score #c phantom.scratch run clear @s minecraft:echo_shard[minecraft:custom_data~{cg_phantom_familiars:{necklace:1b}}] 1
execute if score #d phantom.scratch matches 1 store result score #c phantom.scratch run clear @s minecraft:echo_shard[minecraft:custom_data~{cg_phantom_familiars:{necklace:1b}},minecraft:damage=1] 1
execute if score #d phantom.scratch matches 2.. store result score #c phantom.scratch run clear @s minecraft:echo_shard[minecraft:custom_data~{cg_phantom_familiars:{necklace:1b}},minecraft:damage=2] 1
execute if score #c phantom.scratch matches 1.. if score #d phantom.scratch matches 0 run function cg_phantom_familiars:items/necklace_1
execute if score #c phantom.scratch matches 1.. if score #d phantom.scratch matches 1 run function cg_phantom_familiars:items/necklace_2
execute if score #c phantom.scratch matches 1.. if score #d phantom.scratch matches 2.. run playsound minecraft:entity.item.break player @s
# roll
execute store result score #r phantom.scratch run random value 1..100
execute if score #debug phantom.scratch matches 1 run title @s actionbar [{"text":"[debug] offer rolled ","color":"dark_gray"},{"score":{"name":"#r","objective":"phantom.scratch"}},{"text":" vs ","color":"dark_gray"},{"score":{"name":"#tame","objective":"phantom.scratch"}}]
execute if score #r phantom.scratch <= #tame phantom.scratch as @e[type=phantom,tag=phantom.target,limit=1] run function cg_phantom_familiars:taming/tame
execute if score #r phantom.scratch > #tame phantom.scratch as @e[type=phantom,tag=phantom.target,limit=1] at @s run particle minecraft:smoke ~ ~0.5 ~ 0.5 0.4 0.5 0.02 12
return 1
