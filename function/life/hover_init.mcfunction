# as a friend that has just started hovering (arrived, or let go of its rider): here is its resting spot
scoreboard players set @s phantom.ox 0
scoreboard players set @s phantom.oy 0
scoreboard players set @s phantom.oz 0
scoreboard players set @s phantom.tx 0
scoreboard players set @s phantom.ty 0
scoreboard players set @s phantom.tz 0
execute store result score @s phantom.hold run random value 40..120
tag @s remove phantom.away
tag @s add phantom.hovering
