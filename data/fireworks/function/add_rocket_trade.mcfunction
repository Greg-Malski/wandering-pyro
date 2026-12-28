# Generate blank rocket directly into the trader's mainhand
item replace entity @s weapon.mainhand with air
loot replace entity @s weapon.mainhand loot fireworks:random_rocket

# Randomize flight duration and explosions
function fireworks:generate_rocket_properties

# Create the trade and copy item data
data modify entity @s Offers.Recipes append value {maxUses:16, xp:5, buy:{id:"minecraft:emerald", count:3}, sell:{id:"minecraft:stone", count:4}}
data modify entity @s Offers.Recipes[-1].sell set from entity @s equipment.mainhand
data modify entity @s Offers.Recipes[-1].sell.count set value 4

# Clean up
item replace entity @s weapon.mainhand with air
