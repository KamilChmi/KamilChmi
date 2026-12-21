# BLACK FORGE: from armor meshes to items the player can inspect

[FORSAKEN case study](../../case-studies/forsaken.md) · [RPG item systems](rpg-item-systems.md) · [Technical art](technical-art.md)

I wanted armor and jewelry designed for the character and the game, rather than shaping the character around an ill-fitting imported model. I use Blender and procedural tools, then review the in-engine fit, materials, and readability.

| Inventory measure | Reported scope |
| --- | --- |
| 3 equipment families | Ironbound (PZ34), Ashen Vanguard (PZ36), Obsidian Sovereign (PZ38). The PvP tier name is not evidence that PvP works. |
| 24 armor elements and 15 jewelry elements | Item elements, not the number of unique mesh files. |
| 39 icons | UI assets, not extra equippable pieces or proof all previews match every variant. |
| 60 mesh identities | Logical identities in the equipment library. Alternate fit/material/export variants can belong to one identity. This isn't a claim of 60 manually authored unique meshes. |
| 26-bone skeleton | Character rig used for fitting and motion integration, not the number of animations. |
| 15 equipment slots | Runtime equipment destinations. These are separate from item counts and the size of the bag inventory. |

## What I changed

- **Originals:** define the families, item-to-icon mapping, reusable geometry, UVs and steel/leather/fabric PBR materials.
- **Ascendancy and Perfection:** refine shoulders and cloak geometry, tune skin weights and attachment offsets, project higher-detail surfaces into game-ready assets and check the result against the same rig. Foot locking, clip transitions and equipment clipping still need broader coverage.
- **The Final Forge:** combine merchant browsing with actual 3D item inspection, orbit and zoom, stat comparison, try-on against a copy of the player profile, and physical display models. Trying on is not purchasing. The item-resource cache reduces repeated loading by design; there is no controlled saving claimed here.

[Approved Equipment V4 clip](https://www.youtube.com/shorts/wIWVmmwS5jA) and the [weapon merchant recording](https://youtu.be/6Cz6QfX5p_A) show gameplay UI and equipment interactions in earlier local captures. They do not prove every later armor identity, full stat correctness, ownership transfer, or persistence. I keep model acceptance and transaction acceptance separate.

### Join the conversation

Follow FORSAKEN’s combat, equipment and world updates, or share feedback on the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
