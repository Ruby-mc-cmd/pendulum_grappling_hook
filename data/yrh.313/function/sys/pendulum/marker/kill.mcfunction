$execute store result score $x hb.Motion run \
    data get entity @n[tag=pendulum,nbt={data:{yrh:{313:{id:$(UUID)}}}}] Motion[0] 20000
$execute store result score $y hb.Motion run \
    data get entity @n[tag=pendulum,nbt={data:{yrh:{313:{id:$(UUID)}}}}] Motion[1] 20000
$execute store result score $z hb.Motion run \
    data get entity @n[tag=pendulum,nbt={data:{yrh:{313:{id:$(UUID)}}}}] Motion[2] 20000

$kill @e[tag=pendulum,nbt={data:{yrh:{313:{id:$(UUID)}}}}]
$kill @e[tag=pendulum_marker,nbt={data:{yrh:{313:{id:$(UUID)}}}}]