# 糸の長さ
data modify storage yrh.313:pendulum rope_len set from entity @s data.yrh.313.rope_len

# 支点座標
$data modify storage yrh.313:pendulum pivot.x set from entity @n[tag=pendulum_marker,nbt={data:{yrh:{313:{id:$(id)}}}}] Pos[0]
$data modify storage yrh.313:pendulum pivot.y set from entity @n[tag=pendulum_marker,nbt={data:{yrh:{313:{id:$(id)}}}}] Pos[1]
$data modify storage yrh.313:pendulum pivot.z set from entity @n[tag=pendulum_marker,nbt={data:{yrh:{313:{id:$(id)}}}}] Pos[2]

# 重り座標
data modify storage yrh.313:pendulum bob.x set from entity @s Pos[0]
data modify storage yrh.313:pendulum bob.y set from entity @s Pos[1]
data modify storage yrh.313:pendulum bob.z set from entity @s Pos[2]

# 重力取得
execute store result storage yrh.313:pendulum g double 0.0001 run \
    attribute @s gravity get 10000

# Motion取得
data modify storage yrh.313:pendulum v.x set from entity @s Motion[0]
data modify storage yrh.313:pendulum v.y set from entity @s Motion[1]
data modify storage yrh.313:pendulum v.z set from entity @s Motion[2]

# プレイヤーMotionを加算
data modify storage flop:api operand.a set from storage yrh.313:pendulum v.x
data modify storage flop:api operand.b set from storage yrh.313:pendulum PlayerMotion.x
function flop:api/storage/add
data modify storage yrh.313:pendulum v.x set from storage flop:api output

data modify storage flop:api operand.a set from storage yrh.313:pendulum v.z
data modify storage flop:api operand.b set from storage yrh.313:pendulum PlayerMotion.z
function flop:api/storage/add
data modify storage yrh.313:pendulum v.z set from storage flop:api output

# 糸方向ベクトル d = bob - pivot
data modify storage flop:api operand.a set from storage yrh.313:pendulum bob.x
data modify storage flop:api operand.b set from storage yrh.313:pendulum pivot.x
function flop:api/storage/subtract
data modify storage yrh.313:pendulum delta.x set from storage flop:api output

data modify storage flop:api operand.a set from storage yrh.313:pendulum bob.y
data modify storage flop:api operand.b set from storage yrh.313:pendulum pivot.y
function flop:api/storage/subtract
data modify storage yrh.313:pendulum delta.y set from storage flop:api output

data modify storage flop:api operand.a set from storage yrh.313:pendulum bob.z
data modify storage flop:api operand.b set from storage yrh.313:pendulum pivot.z
function flop:api/storage/subtract
data modify storage yrh.313:pendulum delta.z set from storage flop:api output

# norm2 = delta.x^2 + delta.y^2 + delta.z^2
data modify storage flop:api input set from storage yrh.313:pendulum delta.x
function flop:api/storage/square
data modify storage yrh.313:pendulum norm2 set from storage flop:api output

data modify storage flop:api input set from storage yrh.313:pendulum delta.y
function flop:api/storage/square
data modify storage flop:api operand.a set from storage yrh.313:pendulum norm2
data modify storage flop:api operand.b set from storage flop:api output
function flop:api/storage/add
data modify storage yrh.313:pendulum norm2 set from storage flop:api output

data modify storage flop:api input set from storage yrh.313:pendulum delta.z
function flop:api/storage/square
data modify storage flop:api operand.a set from storage yrh.313:pendulum norm2
data modify storage flop:api operand.b set from storage flop:api output
function flop:api/storage/add
data modify storage yrh.313:pendulum norm2 set from storage flop:api output

# k_g = (-g * delta.y) / norm2
data modify storage flop:api operand.a set from storage yrh.313:pendulum g
data modify storage flop:api operand.b set from storage yrh.313:pendulum delta.y
function flop:api/storage/multiply
data modify storage flop:api operand.a set value 0.0d
data modify storage flop:api operand.b set from storage flop:api output
function flop:api/storage/subtract
data modify storage yrh.313:pendulum g_dot_d set from storage flop:api output
data modify storage flop:api operand.a set from storage yrh.313:pendulum g_dot_d
data modify storage flop:api operand.b set from storage yrh.313:pendulum norm2
function flop:api/storage/divide
data modify storage yrh.313:pendulum k_g set from storage flop:api output

# a.x = 0 - k_g * delta.x
data modify storage flop:api operand.a set from storage yrh.313:pendulum k_g
data modify storage flop:api operand.b set from storage yrh.313:pendulum delta.x
function flop:api/storage/multiply
data modify storage flop:api operand.a set value 0.0d
data modify storage flop:api operand.b set from storage flop:api output
function flop:api/storage/subtract
data modify storage yrh.313:pendulum a.x set from storage flop:api output

# a.y = 0 - k_g * delta.y
data modify storage flop:api operand.a set from storage yrh.313:pendulum k_g
data modify storage flop:api operand.b set from storage yrh.313:pendulum delta.y
function flop:api/storage/multiply
data modify storage flop:api operand.a set value 0.0d
data modify storage flop:api operand.b set from storage flop:api output
function flop:api/storage/subtract
data modify storage yrh.313:pendulum a.y set from storage flop:api output

# a.z = 0 - k_g * delta.z
data modify storage flop:api operand.a set from storage yrh.313:pendulum k_g
data modify storage flop:api operand.b set from storage yrh.313:pendulum delta.z
function flop:api/storage/multiply
data modify storage flop:api operand.a set value 0.0d
data modify storage flop:api operand.b set from storage flop:api output
function flop:api/storage/subtract
data modify storage yrh.313:pendulum a.z set from storage flop:api output

# v += a
data modify storage flop:api operand.a set from storage yrh.313:pendulum v.x
data modify storage flop:api operand.b set from storage yrh.313:pendulum a.x
function flop:api/storage/add
data modify storage yrh.313:pendulum v.x set from storage flop:api output

data modify storage flop:api operand.a set from storage yrh.313:pendulum v.y
data modify storage flop:api operand.b set from storage yrh.313:pendulum a.y
function flop:api/storage/add
data modify storage yrh.313:pendulum v.y set from storage flop:api output

data modify storage flop:api operand.a set from storage yrh.313:pendulum v.z
data modify storage flop:api operand.b set from storage yrh.313:pendulum a.z
function flop:api/storage/add
data modify storage yrh.313:pendulum v.z set from storage flop:api output

# k_v = (v・d) / norm2
data modify storage flop:api operand.a set from storage yrh.313:pendulum v.x
data modify storage flop:api operand.b set from storage yrh.313:pendulum delta.x
function flop:api/storage/multiply
data modify storage yrh.313:pendulum k_v set from storage flop:api output

data modify storage flop:api operand.a set from storage yrh.313:pendulum v.y
data modify storage flop:api operand.b set from storage yrh.313:pendulum delta.y
function flop:api/storage/multiply
data modify storage flop:api operand.a set from storage yrh.313:pendulum k_v
data modify storage flop:api operand.b set from storage flop:api output
function flop:api/storage/add
data modify storage yrh.313:pendulum k_v set from storage flop:api output

data modify storage flop:api operand.a set from storage yrh.313:pendulum v.z
data modify storage flop:api operand.b set from storage yrh.313:pendulum delta.z
function flop:api/storage/multiply
data modify storage flop:api operand.a set from storage yrh.313:pendulum k_v
data modify storage flop:api operand.b set from storage flop:api output
function flop:api/storage/add
data modify storage yrh.313:pendulum k_v set from storage flop:api output

data modify storage flop:api operand.a set from storage yrh.313:pendulum k_v
data modify storage flop:api operand.b set from storage yrh.313:pendulum norm2
function flop:api/storage/divide
data modify storage yrh.313:pendulum k_v set from storage flop:api output

# v -= k_v * d
data modify storage flop:api operand.a set from storage yrh.313:pendulum k_v
data modify storage flop:api operand.b set from storage yrh.313:pendulum delta.x
function flop:api/storage/multiply
data modify storage flop:api operand.a set from storage yrh.313:pendulum v.x
data modify storage flop:api operand.b set from storage flop:api output
function flop:api/storage/subtract
data modify storage yrh.313:pendulum v.x set from storage flop:api output

data modify storage flop:api operand.a set from storage yrh.313:pendulum k_v
data modify storage flop:api operand.b set from storage yrh.313:pendulum delta.y
function flop:api/storage/multiply
data modify storage flop:api operand.a set from storage yrh.313:pendulum v.y
data modify storage flop:api operand.b set from storage flop:api output
function flop:api/storage/subtract
data modify storage yrh.313:pendulum v.y set from storage flop:api output

data modify storage flop:api operand.a set from storage yrh.313:pendulum k_v
data modify storage flop:api operand.b set from storage yrh.313:pendulum delta.z
function flop:api/storage/multiply
data modify storage flop:api operand.a set from storage yrh.313:pendulum v.z
data modify storage flop:api operand.b set from storage flop:api output
function flop:api/storage/subtract
data modify storage yrh.313:pendulum v.z set from storage flop:api output

# 位置を糸の長さに補正
data modify storage flop:api input set from storage yrh.313:pendulum norm2
function flop:api/storage/sqrt
data modify storage yrh.313:pendulum delta_len set from storage flop:api output

data modify storage flop:api operand.a set from storage yrh.313:pendulum rope_len
data modify storage flop:api operand.b set from storage yrh.313:pendulum delta_len
function flop:api/storage/divide
data modify storage yrh.313:pendulum scale set from storage flop:api output

data modify storage flop:api operand.a set from storage yrh.313:pendulum delta.x
data modify storage flop:api operand.b set from storage yrh.313:pendulum scale
function flop:api/storage/multiply
data modify storage flop:api operand.a set from storage yrh.313:pendulum pivot.x
data modify storage flop:api operand.b set from storage flop:api output
function flop:api/storage/add
data modify storage yrh.313:pendulum bob.x set from storage flop:api output

data modify storage flop:api operand.a set from storage yrh.313:pendulum delta.y
data modify storage flop:api operand.b set from storage yrh.313:pendulum scale
function flop:api/storage/multiply
data modify storage flop:api operand.a set from storage yrh.313:pendulum pivot.y
data modify storage flop:api operand.b set from storage flop:api output
function flop:api/storage/add
data modify storage yrh.313:pendulum bob.y set from storage flop:api output

data modify storage flop:api operand.a set from storage yrh.313:pendulum delta.z
data modify storage flop:api operand.b set from storage yrh.313:pendulum scale
function flop:api/storage/multiply
data modify storage flop:api operand.a set from storage yrh.313:pendulum pivot.z
data modify storage flop:api operand.b set from storage flop:api output
function flop:api/storage/add
data modify storage yrh.313:pendulum bob.z set from storage flop:api output


# 位置に書き戻す
data modify entity @s Pos[0] set from storage yrh.313:pendulum bob.x
data modify entity @s Pos[1] set from storage yrh.313:pendulum bob.y
data modify entity @s Pos[2] set from storage yrh.313:pendulum bob.z

# Motionに書き戻す
data modify entity @s Motion[0] set from storage yrh.313:pendulum v.x
data modify entity @s Motion[1] set from storage yrh.313:pendulum v.y
data modify entity @s Motion[2] set from storage yrh.313:pendulum v.z