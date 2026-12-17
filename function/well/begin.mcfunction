# as a pearl that has just started floating in a well: how long until the wish is cast (in ticks: 100 = 5 s, 300 = 15 s)
tag @s add phantom.waiting
execute store result score @s phantom.wait run random value 100..300
