# walks q: every entry goes into nl except the one with id #fid
data modify storage cg_phantom_familiars:t e set from storage cg_phantom_familiars:t q[0]
data remove storage cg_phantom_familiars:t q[0]
execute store result score #f2 phantom.scratch run data get storage cg_phantom_familiars:t e.fid
execute unless score #f2 phantom.scratch = #fid phantom.scratch run data modify storage cg_phantom_familiars:t nl append from storage cg_phantom_familiars:t e
execute if data storage cg_phantom_familiars:t q[0] run function cg_phantom_familiars:friends/drop_next
