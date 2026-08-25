##设置creeper的单次生成个数
#示例:初始值为10,每次生成10只creeper
$scoreboard players set set_count creeper_rain $(number)
$tellraw @a {"text": "\u00A7a已将Creeper的生成数量设置为$(number)"}

##设置creeper的生成半径
#示例 初始值为20 x的随机值区间为-20..20 z的随机值区间为-20..20
#实际运算中数值会*10后*0.1,因此不会改变随机区间
$data modify storage creeper_rain radius set value $(radius)
$tellraw @a {"text": "\u00A7a已将Creeper的生成半径设置为$(radius)"}

##设置creeper的生成间隔
#示例:初始值为10,每10tick(0.5s)生成一次creeper
$scoreboard players set set_interval creeper_rain $(interval)
$tellraw @a {"text": "\u00A7a已将Creeper的生成间隔设置为$(interval)"}

##设置creeper的下落速度
#示例 "1.2"为默认下落速度
$data modify storage creeper_rain speed set value $(speed)
$tellraw @a {"text": "\u00A7a已将Creeper的下落速度设置为$(speed)"}

##设置creeper的生成高度
#示例 初始值为~20 ~20为相对玩家所在y轴坐标+20生成,64为在固定在y=64位置生成
$data modify storage creeper_rain y set value $(hight)
$tellraw @a {"text": "\u00A7a已将Creeper的生成高度设置为$(hight)"}

## 设置Creeper的引爆时间
$data modify storage creeper_rain time set value $(time)
$tellraw @a {"text": "\u00A7a已将Creeper的引爆时间设置为$(time)"}

## 设置Creeper是否为闪电状态
$scoreboard players set powered creeper_rain $(status)
$data modify storage creeper_rain powered set value $(status)
execute if score powered creeper_rain matches 1 run tellraw @a {"text": "\u00A7aCreeper状态已开启"}
execute at @e[type=creeper,tag=creeper_rain] as @s run data modify entity @s powered set from storage creeper_rain
execute if score powered creeper_rain matches 0 run tellraw @a [{"text": "\u00A7aCreeper状态"},{text:"未开启",color:"red"}]

#叮叮～
execute as @a at @s run playsound entity.arrow.hit_player voice @s ~ ~ ~ 1 1 1
