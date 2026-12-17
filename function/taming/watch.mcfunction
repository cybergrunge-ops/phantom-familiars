# a wild tameable that loses any health can no longer be befriended
execute store result score @s phantom.hp run data get entity @s Health 10
execute if score @s phantom.hp < @s phantom.hpmax run tag @s add phantom.hurt
