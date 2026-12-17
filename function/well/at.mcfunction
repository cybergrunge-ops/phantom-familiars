# as the pearl, at the centre of the well's water block: a new well is christened, a known one makes a wish
execute unless entity @e[type=marker,tag=phantom.well,distance=..0.6] run return run function cg_phantom_familiars:well/christen
execute if entity @e[type=marker,tag=phantom.well,distance=..0.6,scores={phantom.cool=1..}] run return 0
function cg_phantom_familiars:well/wish
