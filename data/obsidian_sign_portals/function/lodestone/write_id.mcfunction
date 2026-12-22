# Macro argument: $(id). Writes the portal ID onto the sign at ~ ~ ~, plus lore that shows it on the item.
$data modify block ~ ~ ~ components."minecraft:custom_data".portal_id set value $(id)
$data modify block ~ ~ ~ components."minecraft:lore" set value [{text:"Portal ID: $(id)",color:"gray",italic:false}]
