# as the pearl: nobody can answer. the pearl is kept and starts a new wait
tag @s remove phantom.waiting
execute if score #owned phantom.scratch matches 0 run return run title @a[tag=phantom.wisher,limit=1] actionbar {"text":"No phantom friend is listening yet.","color":"gray"}
title @a[tag=phantom.wisher,limit=1] actionbar {"text":"None of your friends can come right now.","color":"gray"}
