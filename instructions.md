Base structure and IDs
- Player jumps on an empty lodestone with a sign on top
  - If the sign is empty (no existing id)
      - Sign gets gets new NBT data ID
      - Command Storage points that ID at the location, dimension, and direction, of the sign on the lodestone
      - Place a marker on the loadstone, so that it can be watched for breaking
  - If the sign is not empty (has an existing id)
    - if command storage already has coords for that ID
      - Error message that you can't recalibrate a lodestone to an existing ID if the old lodestone still exists
    - else
      - Command storage ID is updated to the new location, dimension, and direction of the sign on the lodestone
      - Place a marker on the loadstone, so that it can be watched for breaking
- Player jumps on a full lodestone with a sign on top
  - If the sign is empty
    - The sign gains the ID of the lodestone
  - If the sign is not empty
    - If the ID of the sign and the lodestone don't match
      - Error message that you can't recalibrate a full lodestone
    - if the ID of the sign and the lodestone match
      - No message
- When the marker notices that the lodestone is broken
  - ID is removed from command storage
  - Marker is destroyed

Sign Duplication
- Place a sign on a lodestone with a marker.  This can be a tick watcher
- To remove the the ID from a sign, just craft it with a new crafting recipe.

Visibility
- Always show the signs ID when you hover over the sign in inventory

Teleportation
- When a player steps on a crying obsidian with a sign with the ID on top of it, the player teleports to the top of the loadstone that has the sign on it, facing the same direction as the sign.
  - If the sign's ID isn't in command storage (its lodestone was broken), show a "Destination no longer exists" message instead



Technical Notes
- Sign IDs will be preserved with dropped loot tables.
- The crying obsidian teleport check runs every tick, but only acts on the first tick a player stands on it. Otherwise a sign with a removed ID would repeat its message 20 times a second.
  - When it fires, tag the player `on_pad`. Skip tagged players, and remove the tag once they step off.
    ```mcfunction
    # tick: act only when a player isn't already marked as on a pad
    execute as @a[tag=!on_pad] at @s if block ~ ~-1 ~ minecraft:crying_obsidian if block ~ ~ ~ #minecraft:standing_signs run function ns:pad/enter
    # clear the mark once they step off
    execute as @a[tag=on_pad] at @s unless block ~ ~-1 ~ minecraft:crying_obsidian run tag @s remove on_pad
    ```

Other Notes
- We're not protecting the block above where the player teleports.  If they spawn in a block and die, then they spawn in a block and die