### player/.root

# 持っていたら
    execute if items entity @s weapon.* *[custom_data~{yrh:{"313":"Hookshot"}}] run \
        function yrh.313:sys/player/item/has

# スコアを加算
    scoreboard players add @a[scores={yrh.313.CoolTime=0..}] yrh.313.CoolTime 1
    scoreboard players reset @s[scores={yrh.313.CoolTime=30..}] yrh.313.CoolTime

# 終了処理
    advancement revoke @s only yrh.313:hookshot