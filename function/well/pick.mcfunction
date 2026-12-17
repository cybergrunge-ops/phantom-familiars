# macro max = highest index in own: picks a random one
$execute store result storage cg_phantom_familiars:t c.idx int 1 run random value 0..$(max)
function cg_phantom_familiars:well/get with storage cg_phantom_familiars:t c
