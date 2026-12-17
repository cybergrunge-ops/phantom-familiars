# as a friend nobody is riding, every tick: the calm mood. it stays near where it arrived (or let go), drifts a little now and then, always comes back
# offset ox oy oz = how far it is from its resting spot, target tx ty tz = where it is easing to (hundredths of a block)
execute unless entity @s[tag=phantom.hovering] run function cg_phantom_familiars:life/hover_init
scoreboard players remove @s phantom.hold 1
execute if score @s phantom.hold matches ..0 run function cg_phantom_familiars:life/hover_pick
scoreboard players operation #dx phantom.scratch = @s phantom.tx
scoreboard players operation #dx phantom.scratch -= @s phantom.ox
scoreboard players operation #dx phantom.scratch /= #eight phantom.scratch
scoreboard players operation @s phantom.ox += #dx phantom.scratch
scoreboard players operation #dy phantom.scratch = @s phantom.ty
scoreboard players operation #dy phantom.scratch -= @s phantom.oy
scoreboard players operation #dy phantom.scratch /= #eight phantom.scratch
scoreboard players operation @s phantom.oy += #dy phantom.scratch
scoreboard players operation #dz phantom.scratch = @s phantom.tz
scoreboard players operation #dz phantom.scratch -= @s phantom.oz
scoreboard players operation #dz phantom.scratch /= #eight phantom.scratch
scoreboard players operation @s phantom.oz += #dz phantom.scratch
execute store result storage cg_phantom_familiars:t hx double 0.01 run scoreboard players get #dx phantom.scratch
execute store result storage cg_phantom_familiars:t hy double 0.01 run scoreboard players get #dy phantom.scratch
execute store result storage cg_phantom_familiars:t hz double 0.01 run scoreboard players get #dz phantom.scratch
function cg_phantom_familiars:life/hover_tp with storage cg_phantom_familiars:t
