# as a pearl in water that is not in a valid well: it forgets any wait it had started
tag @s remove phantom.waiting
execute if score #debug phantom.scratch matches 1 run title @a[distance=..8] actionbar {"text":"[debug] pearl in water, but it is not a well (rim block needed on all 4 sides at water level)","color":"dark_gray"}
