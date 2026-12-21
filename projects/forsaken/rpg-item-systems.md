# FORSAKEN: item ownership, equipment and transactions

**C.1.1 status: delivered source implementation; runtime acceptance pending.** This is local single-player architecture described by the project audit. No successful installation, build, end-to-end item run or multiplayer persistence is established for this candidate.

[Project index](README.md) · [Gameplay](gameplay-systems.md) · [Delivery and rollback](development-infrastructure.md)

## Stable item identity

Immutable definitions describe a class of item. A unique instance carries its identity through an inventory, an equipped slot or physical world representation. A merchant offer identifies stock and price without representing a second player-owned item. The central ownership ledger validates location and revision so stale requests cannot legitimately create a second owner. That is an intended invariant with source-level checks, not proof that all duplication cases are resolved.

A successful validated purchase is designed to move one item into inventory while updating stock, currency and revisions. The purchase path checks available stock and inventory capacity, validates the price and balance, then applies the ownership transfer. Drop and pickup preserve the instance identity. Physical drops are scoped to Ashenhold. The starting profile specifies 32 inventory slots, one equipped sword and 240 Gold. General-catalog inspection is separate from the new weapon purchase. Selling, buyback, replenishment and dynamic prices are outside the current implementation.

## Equipment and combat

Seven definitions cover the migrated starting sword and six additional weapons. The six new swords and sheaths total 17,472 reported triangles and include geometry, textures, materials, icons, attachment and grip configuration. Enhancement remains at +0; there is no implemented enhancement progression.

The equip path is designed to finish an active action and require the current weapon to be sheathed before exchange. The equipped item provides its scene and sheath, attachment transforms, blade range and sampling width, basic damage and basic stamina costs. Special abilities retain separate configuration.

## Local persistence

The JSON profile is designed to keep identifiers, equipped instance, currency, migration state, merchant stock, world items and transaction revision together. The documented implementation uses access locking, validation on load, a temporary write and file replacement, a backup and recovery of previous valid state. Test profiles are isolated from the normal save. No general atomicity, crash-resistance guarantee or production database behaviour is claimed.

## Equipment slots, bags, and merchant inspection

I separated the **15 equipment slots** from bags, ownership, stat presentation, and the 3D preview. The reported bag architecture supports **8, 16, 24, and 32-slot** sizes; drag-and-drop, sorting, item comparisons and configurable bag limits belong to the inventory layer. A merchant can show the actual model, rotate it, and try it on an isolated profile copy without changing the saved player loadout. Cached inspection resources and physical stall displays are separate from transaction validation. [Asset pipeline and merchant integration](black-forge.md).

The recorded shop and equipment clips show parts of this flow. Purchase, exchange, save migration and persistence after a restart still need end-to-end testing on the relevant build.

### Join the conversation

I share FORSAKEN gameplay and development notes in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK); you’re welcome to ask questions or give feedback.
