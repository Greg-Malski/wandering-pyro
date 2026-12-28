# Append the new explosion to the 'explosions' list
$data modify entity @s equipment.mainhand.components."minecraft:fireworks".explosions append value {shape:"$(shape)", colors:[$(color)], has_trail:$(trail), has_twinkle:$(twinkle)}
