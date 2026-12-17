# as the phantom, at the phantom: move its front door here
scoreboard players set #found phantom.scratch 1
tp @e[type=interaction,tag=phantom.self,limit=1] ~ ~-0.2 ~
# a ridden phantom must not catch the rider's own clicks, so shrink the door while someone rides
scoreboard players set #has phantom.scratch 0
execute on passengers if entity @s[type=player] run scoreboard players set #has phantom.scratch 1
execute if score #has phantom.scratch matches 1 as @e[type=interaction,tag=phantom.self,limit=1] run data merge entity @s {width:0.01f,height:0.01f}
execute if score #has phantom.scratch matches 0 as @e[type=interaction,tag=phantom.self,limit=1] run data merge entity @s {width:1.6f,height:1.1f}
