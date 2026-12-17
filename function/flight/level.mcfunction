scoreboard players operation #r phantom.scratch > #c150 phantom.scratch
scoreboard players operation #nr phantom.scratch = #r phantom.scratch
scoreboard players operation #nr phantom.scratch *= #m1 phantom.scratch

scoreboard players operation #d phantom.scratch = @s phantom.pitch
scoreboard players operation #d phantom.scratch *= #m1 phantom.scratch
scoreboard players operation #d phantom.scratch < #r phantom.scratch
scoreboard players operation #d phantom.scratch > #nr phantom.scratch
scoreboard players operation @s phantom.pitch += #d phantom.scratch
