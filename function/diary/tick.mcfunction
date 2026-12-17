# opening any book bumps phantom.read. if you were holding a Diary it is used up (the open screen stays, the item goes), then the counter resets
execute if score #debug phantom.scratch matches 1 as @a[scores={phantom.read=1..}] run title @s actionbar {"text":"[debug] you opened a book","color":"dark_gray"}
execute as @a[scores={phantom.read=1..}] if data entity @s SelectedItem.components."minecraft:custom_data".cg_phantom_familiars.diary run clear @s minecraft:written_book[minecraft:custom_data~{cg_phantom_familiars:{diary:1b}}] 1
scoreboard players set @a[scores={phantom.read=1..}] phantom.read 0
