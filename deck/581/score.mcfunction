scoreboard objectives add s42 dummy "Syntax42"

scoreboard players set #six s42 6
scoreboard players set #seven s42 7
scoreboard players set #score s42 6
scoreboard players operation #score s42 *= #seven s42

scoreboard players set #two s42 2
scoreboard players set #parity s42 42
scoreboard players operation #parity s42 %= #two s42
execute if score #parity s42 matches 0 run tellraw @a {"text":"42 is even"}
execute unless score #parity s42 matches 0 run tellraw @a {"text":"42 is odd"}

scoreboard players set #secret s42 42
scoreboard players set #guess s42 30
execute if score #guess s42 < #secret s42 run tellraw @a {"text":"higher"}
execute if score #guess s42 > #secret s42 run tellraw @a {"text":"lower"}
execute if score #guess s42 = #secret s42 run tellraw @a {"text":"correct"}

scoreboard players set #c s42 100
scoreboard players set #nine s42 9
scoreboard players set #five s42 5
scoreboard players set #f s42 100
scoreboard players operation #f s42 *= #nine s42
scoreboard players operation #f s42 /= #five s42
scoreboard players add #f s42 32

scoreboard players set #min s42 9
scoreboard players set #n1 s42 2
scoreboard players set #n2 s42 7
scoreboard players operation #min s42 < #n1 s42
scoreboard players operation #min s42 < #n2 s42
scoreboard players set #max s42 9
scoreboard players operation #max s42 > #n1 s42
scoreboard players operation #max s42 > #n2 s42
