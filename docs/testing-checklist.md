# Testing checklist

All checks below are pending. For each ability, verify every applicable item against the original specification in both single-player and a dedicated multiplayer session.

- Independent binding, unlock and weapon-category restrictions
- Server-side activation, follow-up window, stamina, cooldown and cancellation
- Target acquisition, movement, damage, protection and edge cases
- Animation playback and event timing, camera, effects and visibility to other players

| Ability | Feature-specific check | Status |
| --- | --- | --- |
| Flash Step | See the same named ability in the specification | Pending |
| Momentum | See the same named ability in the specification | Pending |
| Crescent Slash | See the same named ability in the specification | Pending |
| Perfect Counter | See the same named ability in the specification | Pending |
| Blade Dance | See the same named ability in the specification | Pending |
| Colossus | See the same named ability in the specification | Pending |
| Gravity Amplificater | See the same named ability in the specification | Pending |
| Titan's Earthshatter | See the same named ability in the specification | Pending |
| Phantom Dodge | See the same named ability in the specification | Pending |
| Phantom Flash | See the same named ability in the specification | Pending |
| Death Blossom | See the same named ability in the specification | Pending |
| Mirage | See the same named ability in the specification | Pending |
| Moonlight Slash | See the same named ability in the specification | Pending |
| Soaring Draw | See the same named ability in the specification | Pending |
| Shadow Samurai | See the same named ability in the specification | Pending |
| Mirage Thrust | See the same named ability in the specification | Pending |
| Riposte | See the same named ability in the specification | Pending |
| Starlight Waltz | See the same named ability in the specification | Pending |
| Quick Shot | See the same named ability in the specification | Pending |
| Phantom Arrow | See the same named ability in the specification | Pending |
| Dragon's Blood Bulls Eye | See the same named ability in the specification | Pending |

## Integration

- [ ] Verify compatibility with each listed weapon mod and reject mismatched weapon categories.
- [ ] Verify skill-tree registration, AP costs and unlock persistence after reconnecting.
- [ ] Verify cooldown persistence, weapon switching, dimension changes and disconnect cleanup.
- [ ] Verify ultimate charge eligibility, separate charge pools and global lockout.
- [ ] Verify boss damage reduction, PvP restrictions and cinematic protection.
- [ ] Verify reduced visuals and camera settings without changes to server-side outcomes.
- [ ] Install the built JAR and required mods on a Java 21 client and dedicated server.
