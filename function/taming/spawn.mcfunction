# run at the spot: every tameable phantom is made here (the future spawner calls this too)
summon phantom ~ ~ ~ {Tags:["phantom.tameable","phantom.new"]}
execute as @e[type=phantom,tag=phantom.new,distance=..1,limit=1] run function cg_phantom_familiars:taming/make
