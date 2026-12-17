# as a player: is this the one who threw the pearl (storage t w = Thrower)? tags them phantom.wisher
data modify storage cg_phantom_familiars:t pu set from entity @s UUID
execute store success score #diff phantom.scratch run data modify storage cg_phantom_familiars:t pu set from storage cg_phantom_familiars:t w
execute if score #diff phantom.scratch matches 0 run tag @s add phantom.wisher
