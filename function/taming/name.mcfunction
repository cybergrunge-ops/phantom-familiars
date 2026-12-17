# as the player, holding a named name tag, clicked a calm phantom: name it (our tick check then makes it a friend), if there is room for one more friend
function cg_phantom_familiars:friends/count
execute if score #own phantom.scratch >= #maxfriends phantom.scratch run return run title @s actionbar {"text":"You already have as many phantom friends as you can keep. Set one free with shears first.","color":"gray"}
data modify entity @e[type=phantom,tag=phantom.target,limit=1] CustomName set from entity @s SelectedItem.components."minecraft:custom_name"
execute unless entity @s[gamemode=creative] run clear @s minecraft:name_tag 1
