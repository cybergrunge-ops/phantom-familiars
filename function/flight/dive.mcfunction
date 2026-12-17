scoreboard players operation #d phantom.scratch = #ly phantom.scratch
scoreboard players operation #d phantom.scratch -= @s phantom.scratchaw
execute if score #d phantom.scratch matches 18001.. run scoreboard players remove #d phantom.scratch 36000
execute if score #d phantom.scratch matches ..-18001 run scoreboard players add #d phantom.scratch 36000
scoreboard players operation #d phantom.scratch < #r phantom.scratch
scoreboard players operation #d phantom.scratch > #nr phantom.scratch
scoreboard players operation @s phantom.scratchaw += #d phantom.scratch
scoreboard players operation #d phantom.scratch = #lp phantom.scratch
scoreboard players operation #d phantom.scratch -= @s phantom.pitch
scoreboard players operation #d phantom.scratch < #r phantom.scratch
scoreboard players operation #d phantom.scratch > #nr phantom.scratch
scoreboard players operation @s phantom.pitch += #d phantom.scratch
