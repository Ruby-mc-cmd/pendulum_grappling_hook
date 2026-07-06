### player/item/has


# 右クリックしている
    execute if entity @s[advancements={yrh.313:hookshot=true}] run \
        function yrh.313:sys/player/item/using with entity @s

# 右クリック終了
    execute if entity @s[advancements={yrh.313:hookshot=false},scores={yrh.313.Using=1..}] run \
        function yrh.313:sys/player/item/end