#   
    $execute store result score $distance yrh.313.Global run \
        data get entity @n[tag=pendulum,nbt={data:{yrh:{313:{id:$(UUID)}}}}] data.yrh.313.rope_len 10000
    $execute if score $distance yrh.313.Global matches 30000.. store result entity @n[tag=pendulum,nbt={data:{yrh:{313:{id:$(UUID)}}}}] data.yrh.313.rope_len double 0.0001 run \
        scoreboard players remove $distance yrh.313.Global 8000
    $data merge entity @n[tag=pendulum,nbt={data:{yrh:{313:{id:$(UUID)}}}}] {OnGround:0b}
    playsound entity.fishing_bobber.retrieve player @s ~ ~ ~ 0.5 0.01 0