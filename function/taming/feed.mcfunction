# as the player holding a spider eye, clicking a friend (tagged phantom.target): it heals 2 hearts, the eye is eaten
scoreboard players set #fed phantom.scratch 0
execute as @e[type=phantom,tag=phantom.target,limit=1] at @s run function cg_phantom_familiars:taming/fed
execute if score #fed phantom.scratch matches 1 unless entity @s[gamemode=creative] run clear @s minecraft:spider_eye 1
