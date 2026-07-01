# Stickman Battle

A **2D ragdoll-physics fighting game** written in [MFL](https://github.com/javimosch/machin)
and compiled by machin (raylib 2D through the C FFI). Two stickmen, built from point-masses
wired by bone constraints, stand as *wobbling ragdolls* and — the goal — fight with
momentum: a fast fist that connects deals damage by speed and flings a knockback impulse
into the opponent's flailing body.

![Phase 1](docs/phase1.png)

```bash
./build.sh          # vendors static raylib if needed -> ./stickman-battle
./stickman-battle
```

## The engine
A from-scratch **2D physics engine** in MFL, the hardest thing to throw at machin's gamedev
domain: **Verlet integration** + **iterative distance-constraint relaxation** (position-based
dynamics) + ground/wall collision, with a per-frame **balance muscle** that holds each fighter
upright over planted feet while the limbs stay floppy — unpredictable ragdoll physics.

## Roadmap
- **Phase 1 — ragdoll engine ✅** (Verlet + constraints + balance; two standing fighters)
- Phase 2 — floppy player control (lean/walk/jump/swing)
- Phase 3 — momentum combat (velocity hits, knockback, health, KO)
- Phase 4 — AI opponent + match flow + demo mode
- Phase 5 — juice (screen shake, hit flashes, audio)

Verified byte-identical whether built by the Go reference compiler or the self-hosted one.
