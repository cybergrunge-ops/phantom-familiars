# one placeholder out, one real Diary in; repeats until none are left
clear @s minecraft:written_book[minecraft:custom_data~{cg_phantom_familiars:{placeholder:1b}}] 1
function cg_phantom_familiars:diary/make
scoreboard players remove #dn phantom.scratch 1
execute if score #dn phantom.scratch matches 1.. run function cg_phantom_familiars:diary/swap
