# as the phantom, dodge running: this tick's sideways step #l (hundredths of a block, + is left) and two side probes #w #w2
# step = (dexterity + 24) / 2 per tick left, so it starts big and eases out (about 3 to 6 blocks in all)
scoreboard players operation #l phantom.scratch = @s phantom.dexterity
scoreboard players add #l phantom.scratch 24
scoreboard players operation #l phantom.scratch /= #c2 phantom.scratch
scoreboard players operation #l phantom.scratch *= @s phantom.dodge
scoreboard players operation #l phantom.scratch *= @s phantom.dodgedir
scoreboard players operation #l phantom.scratch *= #m1 phantom.scratch
scoreboard players operation #w phantom.scratch = #l phantom.scratch
scoreboard players operation #w2 phantom.scratch = #l phantom.scratch
scoreboard players operation #w2 phantom.scratch /= #c2 phantom.scratch
execute if score #l phantom.scratch matches 1.. run scoreboard players add #w phantom.scratch 70
execute if score #l phantom.scratch matches 1.. run scoreboard players add #w2 phantom.scratch 70
execute if score #l phantom.scratch matches ..-1 run scoreboard players remove #w phantom.scratch 70
execute if score #l phantom.scratch matches ..-1 run scoreboard players remove #w2 phantom.scratch 70
scoreboard players remove @s phantom.dodge 1
