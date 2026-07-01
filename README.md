# Stickman Battle

A **2D ragdoll-physics fighting game** written in [MFL](https://github.com/javimosch/machin)
and compiled by machin (raylib 2D through the C FFI). Two stickmen — each a tree of
point-masses wired by bone constraints — stand as *wobbling ragdolls* and fight with
**momentum**: a fast fist that connects deals damage by speed and flings a knockback
impulse into the opponent's flailing body. No hitboxes are authored — the physics *is* the
hitbox.

![Stickman Battle](docs/fight-action.png)

```bash
./build.sh          # vendors static raylib if needed -> ./stickman-battle
./stickman-battle
```

It opens in **attract mode** (AI vs AI). Press any control to take over the blue fighter:

| key | move |
|---|---|
| `A` / `D` | walk left / right |
| `W` | jump |
| `J` / `K` | left / right punch |

Land fast hits to drain the opponent's health; win the round on a K.O.

## The engine
A from-scratch **2D physics engine** in MFL — the hardest thing to throw at machin's
gamedev domain: **Verlet integration** + **iterative distance-constraint relaxation**
(position-based dynamics) + arena collision, with a per-frame **balance muscle** that holds
each fighter upright over planted feet while the limbs flail. Combat, control, and AI are
all just *impulses into the Verlet world*, so every exchange plays out differently.

## Modular layout
| module | responsibility |
|---|---|
| `raylib.src` | the raylib 2D FFI binding + helpers |
| `physics.src` | Verlet engine — points, bones, integrate, relax, collision, impulses |
| `fighter.src` | the articulated fighter model + the balance muscle |
| `action.src` | the moves (walk / jump / punch) as impulses |
| `input.src` | human control (P1) |
| `ai.src` | the opponent brain |
| `combat.src` | momentum hit detection, damage, knockback, K.O. |
| `render.src` | arena, fighters, health bars, banner |
| `game.src` | globals, the round/match state machine, main loop |

## Status
- **Phase 1 — ragdoll engine ✅** (Verlet + constraints + balance)
- **Phase 2 — floppy control ✅** (walk / jump / punch as impulses)
- **Phase 3 — momentum combat ✅** (velocity hits, knockback, health, K.O.)
- **Phase 4 — AI + match flow ✅** (opponent, rounds, win counter, attract mode)
- Phase 5 — juice (screen shake, hit flashes, audio) — next

Built by the self-hosted machin (a machin compiled by machin); C output byte-identical to
the reference compiler.
