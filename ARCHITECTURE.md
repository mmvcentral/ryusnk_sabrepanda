# System Architecture Analysis

## File Structure Overview

| File | Purpose |
|------|---------|
| `ryusnk_sabrepanda.def` | Character definition, palette references, state file includes |
| `ryusnk.cns` | Core constants (life, power, size, velocity, movement) |
| `ryusnk.cmd` | Command definitions and state entry (State -1) |
| `ryusnkbasics.cns` | Basic states: win/lose, intro, taunt, emergency roll, super jump |
| `ryusnknormals.cns` | Normal attacks (stand, crouch, jump, throws) |
| `ryusnkoverride.cns` | Movement overrides: run, dash, jump start |
| `ryusnkspecials.cns` | Special moves (Hadou Ken, Shouryuu Ken, etc.) |
| `ryusnkhypers.cns` | Desperation moves (DM) and Leader DM (LDM) |
| `config.txt` | Configuration (run vs dash toggle) |
| `ryusnk.air` | Animation definitions (MCM 2.0b format) |
| `ryusnktrans.air` | Alternate animation with transparent effects |

---

## Fight Mode Architecture

### State File Loading (st1–st5)

- **st** = `ryusnkbasics.cns` — Base states
- **st1** = `ryusnknormals.cns` — Normal move states
- **st2** = `ryusnkoverride.cns` — Override common states (run, dash, jump)
- **st3** = `ryusnkspecials.cns` — Special move states
- **st4** = `ryusnkhypers.cns` — Hyper/Desperation move states
- **st5** = `config.txt` — Configuration options

### Global States (Statedef -3, -2, -1)

- **Statedef -3**: Per-tick when in character state file (config, landing sound, weak hit sounds)
- **Statedef -2**: Always executed (random spark, no air guard)
- **Statedef -1**: Command detection and state entry (ryusnk.cmd)

---

## Special Moves (States 1000–1065)

| State | Move | Input | Cancel Chain | Notes |
|-------|------|-------|--------------|-------|
| 1000 | Weak Hadou Ken | QCF + x | SC → DM | Projectile, velocity 4.05 |
| 1005 | Strong Hadou Ken | QCF + y | SC → DM | Projectile, velocity 6 |
| 1010 | Weak Shakunetsu Hadou Ken | HCB + x | SC → DM | Red fireball, PalFX |
| 1015 | Strong Shakunetsu Hadou Ken | HCB + y | SC → DM | Red fireball, PalFX |
| 1020 | Kage Hadou Ken (Fake) | QCF + start | — | No projectile |
| 1025 | Weak Shouryuu Ken | DP + x | SC → DM | Anti-air, juggle |
| 1030 | Strong Shouryuu Ken | DP + y | SC → DM | Anti-air, juggle |
| 1035 | Weak Tatsumaki Senpuu Kyaku | HCB + a | SC → DM | Ground hurricane kick |
| 1040 | Strong Tatsumaki Senpuu Kyaku | HCB + b | SC → DM | Ground hurricane kick |
| 1045 | Weak Kuuchuu Tatsumaki | HCB + a (air) | — | Air hurricane kick |
| 1050 | Strong Kuuchuu Tatsumaki | HCB + b (air) | — | Air hurricane kick |
| 1055 | Hadou no Kamae | QCF + start | — | Stance, no attack |
| 1060 | Joudan Sokutou Geri (Blowback) | HCF + z (ground) | — | Guard cancel option |
| 1065 | Aerial Blowback | z (air) | — | Air blowback |

### Super Cancel (SC) Chain

Moves marked SC can cancel into DM when they hit. Valid cancel sources: 1000, 1005, 1025, 1030, 205, 220, 235, 400, 405, 410, 415, 420, 200, 225.

### Dream Cancel (DC) Chain

Shinkuu Hadou Ken DM (2000, 2001) can cancel into LDM (Shin Hadou Ken 2020) at Time 22–32, costing +3 power levels.

---

## Desperation Moves (States 2000–2020)

| State | Move | Input | Cost | Notes |
|-------|------|-------|------|-------|
| 2000 | Shinkuu Hadou Ken (DM) | 2xQCF + x | 1000 power | SC from Hadou/Shouryuu; projectile |
| 2001 | Shinkuu Hadou Ken DM (Far) | 2xQCF + y | 1000 power | Faster projectile (velocity 6) |
| 2005 | Shinkuu Tatsumaki Senpuu Kyaku | 2xHCB + a/b | 1000 power | Full-screen hurricane |
| 2010 | S.T.S.K. Helper | — | — | Helper for 2005 (invisible, multi-hit) |
| 2015 | Shin Shouryuu Ken (LDM) | 2xQCF + z | 2000 power | Close = anim 2010, Far = anim 2011 |
| 2020 | Shin Hadou Ken (LDM) | HCB,QCF + z | 2000/3000 | DC from 2000/2001 |

### LDM Variants (State 2015)

- **Close** (p2bodydist x ≤ 22): Shin Shouryuu Ken (anim 2010)
- **Far** (p2bodydist x > 22): Kage Shouryuu Ken (anim 2011)

---

## Normal Moves

### Standing (States 200–250)

| State | Move | Notes |
|-------|------|-------|
| 200 | Stand Light Punch | Far, cancelable |
| 205 | Stand Near Light Punch | Close, SC cancel |
| 210 | Stand Forward Punch | Low, cancelable |
| 215 | Stand Strong Punch | Far |
| 220 | Stand Near Strong Punch | Close, SC cancel |
| 225 | Stand Back Punch | SC cancel |
| 230 | Stand Light Kick | Far |
| 235 | Stand Near Light Kick | Close, SC cancel |
| 240 | Stand Forward Kick | Low |
| 245 | Stand Strong Kick | Far |
| 250 | Stand Near Strong Kick | Close, throw |

### Crouching (States 400–420)

| State | Move |
|-------|------|
| 400 | Crouching Light Punch |
| 405 | Crouching Strong Punch |
| 410 | Crouching Light Kick |
| 415 | Crouching Strong Kick |
| 420 | Crouching Strong Diagonal Kick |

### Jump (States 600–630)

| State | Move |
|-------|------|
| 600 | Jump Light Punch |
| 610 | Jump Strong Punch |
| 620 | Jump Light Kick |
| 630 | Jump Strong Kick |

### Throws (States 800–808)

| State | Move |
|-------|------|
| 800 | Punch Throw (forward + y) |
| 805 | Kick Throw (forward + b) |

---

## Basic / System States

| State | Purpose |
|-------|---------|
| 40 | Jump Start |
| 100 | Run Forward |
| 104 | Dash (config-dependent) |
| 105 | Run Back (hop) |
| 106 | Run Back landing |
| 170 | Lose by Time Over |
| 180 | Win state decider |
| 190 | Introduction (generic) |
| 191 | Introduction animation |
| 192 | Introduction vs Mr. Karate |
| 195 | Taunt |
| 6000 | Emergency Roll |
| 6005 | Guard Cancel Emergency Roll (costs 1000 power) |
| 6006 | Guard Cancel Blowback Attack (costs 1000 power) |
| 710 | Super Jump |
| 181, 182 | Win poses |

---

## Animation Mapping

Key animations (from ryusnk.air):

- **0–9**: Idle
- **40**: Jump start
- **100–106**: Run/Dash
- **150–151**: Guard
- **170–182**: Win/Lose
- **190–195**: Intro, Taunt
- **200–250**: Standing normals
- **400–420**: Crouching normals
- **600–630**: Jump normals
- **1000–1006**: Hadou Ken, Shakunetsu
- **1010**: Shouryuu Ken
- **2000–2002**: Shinkuu Hadou Ken projectile
- **2005**: Shinkuu Tatsumaki
- **2010–2011**: Shin/Kage Shouryuu Ken
- **6000**: Emergency Roll
- **7000–7022**: KOF XI effects (Super Cancel, Dream Cancel)

---

## Counter-Party / Hit Interaction

- **HitDef** `p2stateno != [5020,5040]` and `!= [154,155]`: Avoid hitting during certain opponent states
- **HitOverride** (1025, 1030, 2015): Force air hit when `Pos Y < 0`
- **NotHitBy** SCA: Invulnerability during startup of Shouryuu Ken, Shin Shouryuu Ken
- **Projectile IDs**: 1000, 1005, 1006 (Shakunetsu), 2000 (Shinkuu Hadou)
