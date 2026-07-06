### player/item/using


# スコアを加算
    scoreboard players add @s yrh.313.Using 1

# 最初
    execute if score @s yrh.313.Using matches 1 run \
        function yrh.313:sys/player/item/first


# 加算するプレイヤーのMotionを保存
    execute store result storage yrh.313:pendulum PlayerMotion.x double 0.0001 run \
        data get entity @s Motion[0] 20000
    execute store result storage yrh.313:pendulum PlayerMotion.z double 0.0001 run \
        data get entity @s Motion[2] 20000

    execute if score @s yrh.313.Using matches 1 store result storage yrh.313:pendulum PlayerMotion.x double 0.0001 run \
        data get entity @s Motion[0] 8000
    execute if score @s yrh.313.Using matches 1 store result storage yrh.313:pendulum PlayerMotion.z double 0.0001 run \
        data get entity @s Motion[2] 8000

# 巻き上げ
    execute if predicate {condition:"entity_properties",entity:"this",predicate:{flags:{is_sneaking:true}}} run \
        function yrh.313:sys/player/item/winding with entity @s

# フック演算
    $execute as @n[tag=pendulum,nbt={data:{yrh:{313:{id:$(UUID)}}},OnGround:0b}] at @s if entity @n[tag=pendulum_marker,nbt={data:{yrh:{313:{id:$(UUID)}}}}] run \
        function yrh.313:sys/pendulum/pendulum with entity @s data.yrh.313
    
    $attribute @n[tag=pendulum,nbt={data:{yrh:{313:{id:$(UUID)}}}}] scale modifier add yrh.313.pendulum -1 add_multiplied_total
    $ride @s mount @n[tag=pendulum,nbt={data:{yrh:{313:{id:$(UUID)}}},OnGround:0b}]
    ride @s dismount
    $attribute @n[tag=pendulum,nbt={data:{yrh:{313:{id:$(UUID)}}}}] scale modifier remove yrh.313.pendulum

    title @s actionbar {text:""}
# 鎖
    $execute at @s positioned ~ ~0.3 ~ facing entity @n[tag=pendulum_marker,nbt={data:{yrh:{313:{id:$(UUID)}}}}] feet positioned ^ ^ ^1 run \
        function yrh.313:sys/player/item/chain with entity @s