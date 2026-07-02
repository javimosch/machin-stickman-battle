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

## The engine — an active ragdoll
A from-scratch **2D physics engine** in MFL (Verlet integration + iterative
distance-constraint relaxation + arena collision), driven as an **active (motorized)
ragdoll** — the Euphoria / GTA-IV approach. Each fighter isn't a limp ragdoll *or* a rigid
animation: a per-frame **muscle** springs every body point toward a target **fighting
stance** (guard up, feet planted, torso upright), so the fighter *holds* a pose that the
physics perturbs. The key behaviours:

- the hip is pulled to stand height **only while the feet are grounded** — knocked
  airborne, it falls (no levitation)
- on a hit the muscles **go slack** (`stun`), so the fighter staggers and flails, then
  stiffens back and **recovers its stance** — the reactive get-up feel
- a punch temporarily retargets the arm to an **extended pose** and adds a snap impulse;
  momentum does the damage

Combat, control, and AI are all just *impulses and pose-target changes into the Verlet
world*, so every exchange plays out differently.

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

## Status — active-ragdoll balance (in progress)
Currently a **training scene** to tune one character: the **enemy is a static dummy** (it
only stands and reacts to physics — get hit, stagger, topple, get up). P1 is you; a demo
auto-fights the dummy until you press a key.

Working:
- **best-effort stance** held by bounded muscles over the feet (stands upright)
- **real balance that can fail** — a hit (or over-leaning) tips the torso past the feet and
  the stickman **falls**, then an **automatic get-up** raises it (physics + your keys still
  perturb it)
- **physical movement** — walking steps the stance and leans a push-off (not teleport-velocity)
- **momentum combat** — a fast fist knocks the dummy's head back / staggers it / topples it
- **soft body collision** so fighters don't walk through each other; **no levitation**

Feel-tuning (hunch amount, walk/lean, fall threshold, get-up speed) is best done by
**playing** it — the dials are named in `fighter.src` / `action.src`. Then Phase 2/3/4
(two live fighters) return with this balance model.

Built by the self-hosted machin; C output byte-identical to the reference compiler.
