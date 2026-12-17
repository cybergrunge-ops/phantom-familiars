# as the player, right after crafting a Diary: every crafted placeholder is swapped for a freshly built one (shift-click can craft several)
advancement revoke @s only cg_phantom_familiars:diary_crafted
execute store result score #dn phantom.scratch run clear @s minecraft:written_book[minecraft:custom_data~{cg_phantom_familiars:{placeholder:1b}}] 0
execute if score #dn phantom.scratch matches 1.. run function cg_phantom_familiars:diary/swap
