# as the player, with their clicked phantom tagged phantom.target
execute unless entity @e[type=phantom,tag=phantom.target,limit=1] run return 0
execute if score #debug phantom.scratch matches 1 run title @s actionbar {"text":"[debug] clicked a tameable phantom","color":"dark_gray"}
# hooks first: a hook that handles the click sets #handled to 1 (e.g. feeding a spider eye to a friend)
scoreboard players set #handled phantom.scratch 0
function #cg_phantom_familiars:click
execute if score #handled phantom.scratch matches 1 run return 1
# wild: only a necklace does anything
execute if entity @e[type=phantom,tag=phantom.target,tag=!phantom.calm,limit=1] run return run function cg_phantom_familiars:taming/offer
# a friend: shears set it free
execute if data entity @s SelectedItem{id:"minecraft:shears"} if entity @e[type=phantom,tag=phantom.target,tag=phantom.friend,limit=1] run return run function cg_phantom_familiars:taming/free
# calm: a name tag names it, an empty hand rides it
execute if data entity @s SelectedItem{id:"minecraft:name_tag"} if data entity @s SelectedItem.components."minecraft:custom_name" run return run function cg_phantom_familiars:taming/name
function cg_phantom_familiars:taming/mount
