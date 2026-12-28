# Track reroll attempts to avoid unbounded recursion
scoreboard players add #fw_retries fireworks_math 1
tag @s remove fw_duplicate_roll

# Generate a supply item directly into the trader's mainhand
item replace entity @s weapon.mainhand with air
loot replace entity @s weapon.mainhand loot fireworks:supplies

# Reject duplicates explicitly and reroll (capped at 16 attempts)
execute if data entity @s equipment.mainhand{id:"minecraft:paper"} if score @s fw_sup_paper matches 1 run tag @s add fw_duplicate_roll
execute if data entity @s equipment.mainhand{id:"minecraft:gunpowder"} if score @s fw_sup_gunpow matches 1 run tag @s add fw_duplicate_roll
execute if data entity @s equipment.mainhand{id:"minecraft:fire_charge"} if score @s fw_sup_charge matches 1 run tag @s add fw_duplicate_roll
execute if data entity @s equipment.mainhand{id:"minecraft:feather"} if score @s fw_sup_feather matches 1 run tag @s add fw_duplicate_roll
execute if data entity @s equipment.mainhand{id:"minecraft:firework_star"} if score @s fw_sup_star matches 3.. run tag @s add fw_duplicate_roll
execute if predicate fireworks:is_dye if score @s fw_sup_dyes matches 2.. run tag @s add fw_duplicate_roll
execute if entity @s[tag=fw_duplicate_roll] if score #fw_retries fireworks_math matches ..15 run return run function fireworks:add_supply_trade
execute if entity @s[tag=fw_duplicate_roll] run scoreboard players set #fw_retries fireworks_math 0
execute if entity @s[tag=fw_duplicate_roll] run return run item replace entity @s weapon.mainhand with air

# Identify & score to prevent duplicates
execute if data entity @s equipment.mainhand{id:"minecraft:paper"} run scoreboard players set @s fw_sup_paper 1
execute if data entity @s equipment.mainhand{id:"minecraft:gunpowder"} run scoreboard players set @s fw_sup_gunpow 1
execute if data entity @s equipment.mainhand{id:"minecraft:fire_charge"} run scoreboard players set @s fw_sup_charge 1
execute if data entity @s equipment.mainhand{id:"minecraft:feather"} run scoreboard players set @s fw_sup_feather 1
execute if data entity @s equipment.mainhand{id:"minecraft:firework_star"} run scoreboard players add @s fw_sup_star 1

# Count dyes separately because the supply pool permits two dye trades.
execute if predicate fireworks:is_dye run scoreboard players add @s fw_sup_dyes 1

# Randomize star (only when this roll produced a star)
execute if data entity @s equipment.mainhand{id:"minecraft:firework_star"} run function fireworks:generate_star_properties

# Create the trade and copy item data
execute if data entity @s equipment.mainhand run data modify entity @s Offers.Recipes append value {maxUses:10, xp:5, buy:{id:"minecraft:emerald", count:1}, sell:{id:"minecraft:stone", count:1}}
execute if data entity @s equipment.mainhand run data modify entity @s Offers.Recipes[-1].sell set from entity @s equipment.mainhand

# Clean up
item replace entity @s weapon.mainhand with air
scoreboard players set #fw_retries fireworks_math 0
