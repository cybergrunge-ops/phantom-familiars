# test: /function cg_phantom_familiars:test/tame  (gives a necklace and a nametag, spawns a tameable above you)
function cg_phantom_familiars:give/necklace
give @s minecraft:name_tag[minecraft:custom_name="Test"]
execute at @s positioned ~ ~6 ~ run function cg_phantom_familiars:taming/spawn
