# as the ridden phantom. the four pilot numbers (#dv #in #ly #lp) hold the rider's suggestion.
# a drift is a short streak (5..20 ticks) where the phantom's own will overwrites them.
# phantom.driftchance = per-tick chance in 1/1000 to start a drift (0 or missing = never). phantom.drift = ticks left.
execute if score @s phantom.drift matches 1.. run scoreboard players remove @s phantom.drift 1
execute unless score @s phantom.drift matches 1.. if score @s phantom.driftchance matches 1.. store result score #dr phantom.scratch run random value 1..1000
execute unless score @s phantom.drift matches 1.. if score @s phantom.driftchance matches 1.. if score #dr phantom.scratch <= @s phantom.driftchance store result score @s phantom.drift run random value 5..20
execute if score @s phantom.drift matches 1.. run function #cg_phantom_familiars:will
