NoHackMC — Xaero server enforcement (P1-3, 2026-12-18)
======================================================
Jars now in Drive "NoHackMcMods Server Side" (same versions clients already have):
  xaerominimap-fabric-26.3-26.6.3.jar   (environment="*", server entrypoint present)
  xaeroworldmap-fabric-26.3-1.47.3.jar  (environment="*", server entrypoint present)
Put BOTH into server mods/ (AutoModpack syncs them; clients already have the
same version, so no extra download). Do NOT add them to the AutoModpack
exclude list — new players still need Xaero synced to their client.

How enforcement works (verified from jar lang keys + official docs):
- Server-sided config with an in-game UI; changes apply to players in real
  time. The enforced profile is created/edited in that UI (stored server-side
  by the mod) — there is no documented hand-editable config file to pre-seed,
  so do it in game once as op.
- Permission node: xaero.minimap.enforced_server_profile
  (world map: xaero.world_map.enforced_server_profile, found in jar).
  Supports LuckPerms / general permission APIs: you can give different
  enforced profiles per rank later. Default (no LuckPerms yet): one enforced
  profile for everyone; ops editing via the UI are not blocked by it.

Cheng steps (once, in game as op, after server restart with both jars):
1. Options > Controls > Key Binds: find category "Xaero's Minimap" and bind
   "Minimap Server Settings" (unbound by default). Also bind the World Map
   server settings key ("Open Server Settings") if listed under Xaero's
   World Map.
2. Join the server, press the Minimap Server Settings key.
3. In the enforced/default server profile set:
     Cave Mode (Auto Cave Mode / cave maps) = OFF
     Entity Radar = OFF
     Waypoints = ON (leave enabled)
   Save/apply — it takes effect for online players immediately.
4. Press the World Map server settings key; set:
     Full Screen Cave Mode = OFF
     Minimap Radar (on world map) = OFF
   Waypoint rendering leave ON. Save/apply.
5. Test with a normal (non-op) player account:
   - Go underground / into a cave: minimap must NOT switch to cave mode.
   - Stand near mobs/players/items: no radar dots/icons.
   - Open world map underground: no cave layer.
   - Waypoints still create/show normally.
   Enforced options show "(Server-enforced)" in the player's own settings.
6. Optional later with LuckPerms: assign per-rank profiles via node
   xaero.minimap.enforced_server_profile (and xaero.world_map.*) — e.g.
   helpers could get radar back. Keep default group on the strict profile.

Note: this stops the officially distributed client from acting as X-ray/radar.
A player who modifies their own client can still bypass it — AntiXray +
anticheat remain the backstop.
