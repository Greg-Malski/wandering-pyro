# Track reroll attempts to avoid unbounded recursion
scoreboard players add #fw_retries fireworks_math 1
tag @s remove fw_duplicate_roll

# Generate the "Wanted" item directly into the trader's mainhand
item replace entity @s weapon.mainhand with air
loot replace entity @s weapon.mainhand loot fireworks:buy_items

# Reject duplicates explicitly and reroll (capped at 16 attempts)
execute if data entity @s equipment.mainhand{id:"minecraft:charcoal"} if score @s fw_buy_char matches 1 run tag @s add fw_duplicate_roll
execute if data entity @s equipment.mainhand{id:"minecraft:redstone"} if score @s fw_buy_red matches 1 run tag @s add fw_duplicate_roll
execute if data entity @s equipment.mainhand{id:"minecraft:string"} if score @s fw_buy_str matches 1 run tag @s add fw_duplicate_roll
execute if data entity @s equipment.mainhand{id:"minecraft:gold_nugget"} if score @s fw_buy_gold matches 1 run tag @s add fw_duplicate_roll
execute if data entity @s equipment.mainhand{id:"minecraft:glowstone_dust"} if score @s fw_buy_glow matches 1 run tag @s add fw_duplicate_roll
execute if entity @s[tag=fw_duplicate_roll] if score #fw_retries fireworks_math matches ..15 run return run function fireworks:add_buy_trade
execute if entity @s[tag=fw_duplicate_roll] run scoreboard players set #fw_retries fireworks_math 0
execute if entity @s[tag=fw_duplicate_roll] run return run item replace entity @s weapon.mainhand with air

# Identify & score to prevent duplicates
execute if data entity @s equipment.mainhand{id:"minecraft:charcoal"} run scoreboard players set @s fw_buy_char 1
execute if data entity @s equipment.mainhand{id:"minecraft:redstone"} run scoreboard players set @s fw_buy_red 1
execute if data entity @s equipment.mainhand{id:"minecraft:string"} run scoreboard players set @s fw_buy_str 1
execute if data entity @s equipment.mainhand{id:"minecraft:gold_nugget"} run scoreboard players set @s fw_buy_gold 1
execute if data entity @s equipment.mainhand{id:"minecraft:glowstone_dust"} run scoreboard players set @s fw_buy_glow 1

# Create the trade and copy item data
execute if data entity @s equipment.mainhand run data modify entity @s Offers.Recipes append value {maxUses:8, xp:5, buy:{id:"minecraft:stone", count:1}, sell:{id:"minecraft:emerald", count:1}}
execute if data entity @s equipment.mainhand run data modify entity @s Offers.Recipes[-1].buy set from entity @s equipment.mainhand

# Clean up
item replace entity @s weapon.mainhand with air
scoreboard players set #fw_retries fireworks_math 0
