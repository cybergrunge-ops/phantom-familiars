# works out one friend (storage cg_phantom_familiars:t e) for display: score copies of the stats, plus storage t m = colours and numbers for the macros
# name = one colour (by variant), stat names = a slightly dimmer shade of it, values = green. no good/bad colouring on purpose.
scoreboard players add #shown phantom.scratch 1
execute store result score #pace phantom.scratch run data get storage cg_phantom_familiars:t e.pace
execute store result score #agi phantom.scratch run data get storage cg_phantom_familiars:t e.agility
execute store result score #dex phantom.scratch run data get storage cg_phantom_familiars:t e.dexterity
execute store result score #pat phantom.scratch run data get storage cg_phantom_familiars:t e.patience
execute store result score #hearts phantom.scratch run data get storage cg_phantom_familiars:t e.health 0.5
scoreboard players operation #sec phantom.scratch = #pat phantom.scratch
scoreboard players operation #sec phantom.scratch /= #c20 phantom.scratch
data modify storage cg_phantom_familiars:t m set value {}

# placeholder palette until the real colour variants exist: cn = name colour, cl = dimmer label colour
execute store result score #v phantom.scratch run data get storage cg_phantom_familiars:t e.variant
execute if score #v phantom.scratch matches 0 run data modify storage cg_phantom_familiars:t m set value {cn:"#9db4ff",cl:"#7b8fcc"}
execute if score #v phantom.scratch matches 1 run data modify storage cg_phantom_familiars:t m set value {cn:"#c792ea",cl:"#9f74bb"}
execute if score #v phantom.scratch matches 2 run data modify storage cg_phantom_familiars:t m set value {cn:"#7fdbca",cl:"#62aea1"}
execute if score #v phantom.scratch matches 3 run data modify storage cg_phantom_familiars:t m set value {cn:"#f78c6c",cl:"#c66f56"}
execute if score #v phantom.scratch matches 4 run data modify storage cg_phantom_familiars:t m set value {cn:"#ffcb6b",cl:"#cca256"}
execute if score #v phantom.scratch matches 5.. run data modify storage cg_phantom_familiars:t m set value {cn:"#c3e88d",cl:"#9bba71"}

# book palette: a darker take on the same hues, readable on parchment
execute if score #v phantom.scratch matches 0 run data modify storage cg_phantom_familiars:t m merge value {bn:"#3b4f9a",bl:"#6372b0"}
execute if score #v phantom.scratch matches 1 run data modify storage cg_phantom_familiars:t m merge value {bn:"#6a3d9a",bl:"#8a63b0"}
execute if score #v phantom.scratch matches 2 run data modify storage cg_phantom_familiars:t m merge value {bn:"#1f7a6c",bl:"#4a9486"}
execute if score #v phantom.scratch matches 3 run data modify storage cg_phantom_familiars:t m merge value {bn:"#b5472a",bl:"#c9694d"}
execute if score #v phantom.scratch matches 4 run data modify storage cg_phantom_familiars:t m merge value {bn:"#9a6b00",bl:"#b88a22"}
execute if score #v phantom.scratch matches 5.. run data modify storage cg_phantom_familiars:t m merge value {bn:"#4d7a1f",bl:"#6f9440"}
# numbers for the Diary page macro
execute store result storage cg_phantom_familiars:t m.pace int 1 run scoreboard players get #pace phantom.scratch
execute store result storage cg_phantom_familiars:t m.agility int 1 run scoreboard players get #agi phantom.scratch
execute store result storage cg_phantom_familiars:t m.dex int 1 run scoreboard players get #dex phantom.scratch
execute store result storage cg_phantom_familiars:t m.sec int 1 run scoreboard players get #sec phantom.scratch
execute store result storage cg_phantom_familiars:t m.hearts int 1 run scoreboard players get #hearts phantom.scratch
