# gives the friend in storage t e a new unique id
scoreboard players add #nextf phantom.scratch 1
execute store result storage cg_phantom_familiars:t e.fid int 1 run scoreboard players get #nextf phantom.scratch
