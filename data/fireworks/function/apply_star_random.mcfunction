# Apply the random Color, Shape, Trail, and Twinkle to the firework star in the trader's mainhand
$data modify entity @s equipment.mainhand.components."minecraft:firework_explosion" set value {shape:"$(shape)", colors:[$(color)], has_trail:$(trail), has_twinkle:$(twinkle)}
