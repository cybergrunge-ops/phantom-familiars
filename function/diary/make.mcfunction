# as the player: builds a Phantom Diary from the friends you own, as a snapshot, and drops it at your feet (picked up straight away)
data remove storage cg_phantom_familiars:t q
data modify storage cg_phantom_familiars:t q set from storage cg_phantom_familiars:pool friends
data modify storage cg_phantom_familiars:t pu set from entity @s UUID
data modify storage cg_phantom_familiars:t book set value {id:"minecraft:written_book",count:1,components:{"minecraft:custom_data":{cg_phantom_familiars:{diary:1b}},"minecraft:item_model":"cg_phantom_familiars:phantom_diary","minecraft:written_book_content":{title:"Phantom Diary",author:"Phantom Familiars",pages:[]}}}
scoreboard players set #shown phantom.scratch 0
execute if data storage cg_phantom_familiars:t q[0] run function cg_phantom_familiars:diary/next
execute store result storage cg_phantom_familiars:t c.n int 1 run scoreboard players get #shown phantom.scratch
function cg_phantom_familiars:diary/cover with storage cg_phantom_familiars:t c
summon item ~ ~ ~ {Item:{id:"minecraft:stone",count:1},PickupDelay:0,Tags:["phantom.book"]}
data modify entity @e[type=item,tag=phantom.book,distance=..1,limit=1] Item set from storage cg_phantom_familiars:t book
tag @e[type=item,tag=phantom.book,distance=..1] remove phantom.book
