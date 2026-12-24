# Technical Uncertainties & Reverse Engineering Knowledge Gaps

**Inspection Date:** 2026-11-09  
**Source Directory:** `/home/thanh/Documents/1.Projects/assets-ths`  
**Status:** Open Engineering Log for Architecture & Game Design Phase

---

## 1. Overview of Gaps in Static Extraction

While static analysis of the client APK, extracted JSON tables, and IL2CPP metadata has provided deep clarity on game schemas, class hierarchies, and balance parameters, several authoritative server mechanisms and algorithmic details cannot be determined from client binaries alone.

This document catalogs every known uncertainty, conflicting interpretation, and open question, along with our proposed resolution for the new game.

---

## 2. Catalog of Identified Uncertainties

### 2.1. Exact Defense Damage Mitigation Formula
- **Classification:** `[UNKNOWN]`
- **Evidence:** We confirmed the presence of `itemDefense`, `Stat 4` (Defense), `RpcCriticalDamage`, and `RpcCounterAttack`. However, the exact mathematical function converting raw defense points into damage reduction was executed server-side.
- **Conflicting Interpretations:**
  - *Option A (Flat Subtraction):* $\text{Damage} = \max(1, \text{Attack} - \text{Defense})$. Common in retro tile RPGs, but can lead to zero damage if defense is high.
  - *Option B (Asymptotic Percentage):* $\text{Damage} = \text{Attack} \times \left(\frac{100}{100 + \text{Defense}}\right)$. Prevents invulnerability while scaling smoothly.
- **Proposed Original Game Resolution `[ORIGINAL DESIGN]`:** Implement Option B (percentage-based diminishing returns with a minimum floor of 1 damage), ensuring gear progression remains balanced without hard invulnerability exploits.

---

### 2.2. Crafting Failure Penalty & Material Retention
- **Classification:** `[WEAKLY INFERRED]`
- **Evidence:** `Card.json` specifies `craftable: true`, `craftOutputIds`, and `CraftChance`. The client UI displays success percentage and allows adding `CRAFTCHANCE_INGREDIENT_ID`. However, server handling of a failed craft is not explicit in client JSON.
- **Conflicting Interpretations:**
  - *Option A:* Total loss of all input items (harsh permadeath-style crafting).
  - *Option B:* Base item is preserved; only auxiliary stones and gold are consumed.
  - *Option C:* Item durability drops or downgrade occurs.
- **Proposed Original Game Resolution `[ORIGINAL DESIGN]`:** Option B. When crafting fails, the base item is never destroyed; only the crafting catalyst stones, ingredients, and currency are lost. This provides a fair survival RPG experience without punishing progression resets.

---

### 2.3. Offline Village Production Curve
- **Classification:** `[STRONGLY INFERRED]`
- **Evidence:** Village miner buildings (`Gold Miner`, `Diamond Miner`, `IngredientMiner`) have `Mining Speed` (`Stat 3`) and storage capacity. The client requests snapshots via `CmdGetAutomationSetting` and `RpcAutomationSettingSnapshot`.
- **Open Question:** Does offline production continue linearly indefinitely until storage fills, or does it incorporate an efficiency decay curve (e.g., 100% rate for the first 8 hours, diminishing thereafter)?
- **Proposed Original Game Resolution `[ORIGINAL DESIGN]`:** Linear accumulation based on elapsed timestamps ($\Delta t$), clamped strictly by the current level's `Storage Building` capacity. This is deterministic, easy to test, and transparent to the player.

---

### 2.4. Server Tick Rate & Synchronization Authority
- **Classification:** `[UNKNOWN]`
- **Evidence:** Mirror networking is configured with KCP transport and `MMOSpatialInterestManagement`. Client movement uses `AuthorativePlayerMovement` with interpolation buffers.
- **Open Question:** What was the authoritative server's fixed physics tick rate (20 Hz, 30 Hz, or 60 Hz)?
- **Proposed Original Game Resolution `[ORIGINAL DESIGN]`:** Standardize on **30 Hz network tick rate** (with local client rendering at 60 Hz / unlimited with smooth positional interpolation). This provides optimal responsiveness for local LAN play without overloading network bandwidth.

---

### 2.5. World Chest Spawn Algorithm & Anti-Camping
- **Classification:** `[WEAKLY INFERRED]`
- **Evidence:** Network variables `NetworkdiamondChestPos`, `NetworkdiamondChestTime`, `NetworkundeadChestPos`, and `NetworkundeadChestTime` track active world chest locations.
- **Open Question:** Were chest spawn coordinates picked completely at random from a predefined list of coordinate nodes, or was there an algorithm avoiding player proximity (preventing camp-logging directly on top of spawns)?
- **Proposed Original Game Resolution `[ORIGINAL DESIGN]`:** Predefine 12 candidate spawn alcoves per biome. The server randomly selects an alcove at scheduled intervals, broadcasting a 60-second warning banner across the realm to stimulate contested movement.

---

### 2.6. Anti-Bot & Tamper Detection Heuristics
- **Classification:** `[CONFIRMED EXISTENCE, UNKNOWN HEURISTICS]`
- **Evidence:** `BotDetectManager` and `ACTk Detectors` exist in scene root `level1/BattleManager`.
- **Open Question:** What client behaviors triggered bot suspicion (click speed, straight-line walking cadences, memory scans)?
- **Proposed Original Game Resolution `[ORIGINAL DESIGN]`:** In our clean Godot 4 implementation, proprietary anti-bot code is completely removed. In offline and LAN modes, client memory scanners are unnecessary; game fairness is enforced through server-authoritative validation of all state changes.

---

## 3. Risk Mitigation Summary

| Risk Area | Mitigation Strategy in Milestone 1 & 2 |
| :--- | :--- |
| Combat feeling divergent from reference | Calibrate damage formulas against the exact monster HP and attack values from `Card.json`. |
| Economy balance inflation | Use exact currency IDs, upgrade costs, and 1.5x exponential scaling curves from `Card.json`. |
| Progression pacing misalignment | Retain the verified 5-tier crafting tree and item rarity thresholds. |
| Multiplayer network desynchronization | Adopt a strict host-authoritative architecture from day one. |

