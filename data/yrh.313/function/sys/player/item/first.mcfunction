### player/item/first


function #ruby.raycast:128m
execute if score @s yrh.313.CoolTime matches 0.. run \
    return fail
execute store result score $distance yrh.313.Global run \
    data get storage ruby:raycast distance 100000
execute if score $distance yrh.313.Global matches 10000000.. run \
    return fail
scoreboard players set @s yrh.313.CoolTime 0
function yrh.313:sys/pendulum/marker/position with storage ruby:raycast
#scoreboard players set $strength hb.Motion 15000
#function p_motion:main/looking
scoreboard players set $strength hb.Motion 2000
execute rotated ~ -90 run \
    function p_motion:main/looking

function yrh.313:sys/player/item/hook with entity @s
playsound block.chain.step player @s ~ ~ ~ 1.0 0.2 0