Lodestones
- Empty Lodestone Clicked by Compas
  - If Compas empty
    - Marker entity gets created inside the lodestone with a new ID as NBT data
    - Compas gets the ID of the new marker
    - ID gets put into command storage with the coords of the lodestone
  - If Compas Not Empty
    - Marker entity gets created inside the lodestone with the ID of the Compas
    - Compas stays unchanged (other than native MC behavior
    - ID gets put into command storage with the coords of the lodestone
- Non-Empty Lodestone Clicked with a Compas
  - Compas gets the ID of the lodestone
- Breaking the lodestone
  - marker entity sees that its lodestone is gone and destroys itself
  - ID gets cleared in command storage

Teleportation
- When a player steps on a crying obsidian with an item frame with a compass on top of it, the player teleports to on top of the lodestone that the compass's id points to

Extra
- A lodestone with a sign on it spawns the player facing the direction of the sign.
  - Placing a sign on the lodestone just updates its global NBT with the direction.  Removing the sign leaves it so it doesn't have to stay.
- When teleporting to an ID that isn't set, get that message.  When teleporting to an ID that is set but has been removed, get that message.