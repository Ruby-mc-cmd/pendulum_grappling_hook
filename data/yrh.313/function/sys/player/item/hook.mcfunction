### player/item/hook

#
    $execute as @n[tag=pendulum_marker,nbt={data:{yrh:{313:{id:$(UUID)}}}}] positioned ~ ~ ~ run \
            function km_distance:as_to_at
    $summon armor_stand ~ ~ ~ {Tags:["pendulum"],attributes:[{id:"air_drag_modifier",base:0},{id:"scale",base:1.5}],Invulnerable:1b,Invisible:1b,Silent:1b,data:{yrh:{313:{id:$(UUID)}}}}
    $data modify entity @n[tag=pendulum,nbt={data:{yrh:{313:{id:$(UUID)}}}}] data.yrh.313.rope_len set from storage km_distance: out