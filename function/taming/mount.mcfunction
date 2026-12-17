# as the player, phantom.target = the calm phantom they clicked: empty hand = test ride
execute if data entity @s SelectedItem run return 0
data modify entity @e[type=phantom,tag=phantom.target,limit=1] NoAI set value 1b
ride @s mount @e[type=phantom,tag=phantom.target,limit=1]
function #cg_phantom_familiars:mount
