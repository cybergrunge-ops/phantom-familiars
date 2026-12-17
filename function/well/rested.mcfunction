# macro fid: sets #ok to 1 if this friend still has rides left today (its counter starts over when the day changes)
$execute unless score #f$(fid) phantom.rday = #day phantom.scratch run scoreboard players set #f$(fid) phantom.rides 0
$scoreboard players operation #f$(fid) phantom.rday = #day phantom.scratch
$execute if score #f$(fid) phantom.rides < #maxrides phantom.scratch run scoreboard players set #ok phantom.scratch 1
