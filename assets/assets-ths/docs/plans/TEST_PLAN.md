# Quality Assurance & Test Plan: Treasure Hunter Survival

**Document Version:** 1.0.0  
**Target Engine:** Godot Engine 4.x (GDScript)  
**QA Standards:** Automated Headless Unit Tests, Integration Harnesses & Manual Gameplay Checklists  
**Status:** Approved for Implementation  

---

## 1. Testing Philosophy & Quality Standard

According to Part 10 of the Master Requirements:
1. **No False Verification:** A feature is never marked `VERIFIED` until its code is written, connected to UI/scenes, integrated with data models, persisted, and confirmed working via executed tests.
2. **Feature Tracking States:**
   - `NOT STARTED`: Task documented in plan.
   - `IN PROGRESS`: Active code development.
   - `IMPLEMENTED`: Script written and scene assembled.
   - `TESTED`: Automated or manual test executed with positive output.
   - `VERIFIED`: Confirmed bug-free and accepted.
   - `BLOCKED`: Dependency unresolved or engine error.
3. **No Mocked Gameplay:** We do not write non-functional UI or demonstration-only placeholder buttons.

---

## 2. Test Architecture & Automated Test Runner

Automated testing is executed via a lightweight headless test runner (`res://tests/test_runner.gd`) invoked from bash:

```bash
godot --headless --script res://tests/test_runner.gd
```

The test runner iterates through test suites located under `res://tests/unit/` and `res://tests/integration/`, asserting outcomes, tracking execution times, and returning exit code 0 on complete pass or exit code 1 on failure.

---

## 3. Test Suites & Test Specifications

### Suite 1: Mathematical & Combat Calculations (`test_combat_math.gd`)
- [ ] **TC-01: Damage Calculation with Defense Mitigation**
  - Verify that $\text{Damage} = \text{Attack} \times \left(\frac{100}{100 + \text{Defense}}\right)$ with a minimum floor of $1.0\text{ damage}$.
  - Test cases:
    - Attack $100$, Defense $0 \implies 100.0\text{ damage}$.
    - Attack $100$, Defense $100 \implies 50.0\text{ damage}$.
    - Attack $10$, Defense $500 \implies 1.67\text{ damage}$ (rounded $\ge 1.0$).
    - Attack $10$, Defense $9999 \implies 1.0\text{ damage}$ (floor enforced).
- [ ] **TC-02: Critical Strike Multiplier Evaluation**
  - Verify that critical strikes deal $(1.5 + \text{CriticalBonusRate}) \times \text{Damage}$.
- [ ] **TC-03: Exponential Upgrade Cost Scaling**
  - Verify that $\text{Cost}(\text{level}) = \text{BaseCost} \times (1.5)^{\text{level} - 1}$.
  - Test case: Base cost $10\text{ Gold}$:
    - Lv 1: $10\text{ Gold}$
    - Lv 2: $15\text{ Gold}$
    - Lv 3: $22\text{ Gold}$ (integer rounded)
    - Lv 10: $384\text{ Gold}$

---

### Suite 2: Inventory & Wallet Transactions (`test_inventory.gd`)
- [ ] **TC-04: Item Stacking Limits**
  - Verify stackable items combine up to max stack ($99$).
  - Verify non-stackable items (equipment) refuse stacking and occupy separate slots.
- [ ] **TC-05: Protected Wallet Exclusion on Death**
  - Simulate player death: items in protected wallet must retain $100\%$ integrity while unlocked backpack items spawn as gravestone drop.
- [ ] **TC-06: Auto-Sell Filter Execution**
  - When auto-sell filter is set to Common, picking up a Common Rusty Sword immediately converts it to $5\text{ Gold}$ without adding it to backpack slots.

---

### Suite 3: Crafting & Upgrades (`test_crafting.gd`)
- [ ] **TC-07: Recipe Ingredient Deduction**
  - Verify crafting Bronze Sword strictly deducts $4$ Copper Ingots and $2$ Timber.
  - Verify crafting fails if player has $3$ Copper Ingots.
- [ ] **TC-08: Crafting Failure Base Item Preservation**
  - Simulate failed craft roll: verify base item is preserved in inventory; only secondary catalysts and gold are deducted.

---

### Suite 4: Village Settlement & Offline Mining (`test_village.gd`)
- [ ] **TC-09: Offline Production Timestamp Calculation**
  - Simulate $\Delta t = 7,200\text{ seconds}$ ($2\text{ hours}$).
  - Verify Gold Miner at level 1 produces $\frac{7200}{600} \times 10 = 120\text{ Gold}$.
  - Verify output clamps at storage maximum capacity.
- [ ] **TC-10: Building Placement Collision Rules**
  - Verify building placement succeeds on empty grass tiles and fails on occupied/water tiles.

---

### Suite 5: Persistence & Save Integrity (`test_save_system.gd`)
- [ ] **TC-11: Atomic File Write & Temporary File Swap**
  - Verify save writes to `.tmp` first, then atomically replaces `.json`.
- [ ] **TC-12: Backup Rotation & Corrupted File Recovery**
  - Corrupt `save_slot_1.json` with random bytes; verify SaveManager falls back cleanly to `save_slot_1.bak1` and logs warning.

---

### Suite 6: Host-Authoritative Multiplayer (`test_networking.gd`)
- [ ] **TC-13: Authority Rejection of Client Cheats**
  - Send direct RPC from peer claiming $9999\text{ Gold}$; verify host ignores and does not mutate wallet state.
- [ ] **TC-14: Chest Opening Channel Interruption**
  - Simulate damage received during 3-second chest channel; verify channel aborts and chest remains locked.

---

## 4. Manual Gameplay Verification Checklist

| Pillar | Verification Step | Expected Outcome | Pass/Fail |
| :--- | :--- | :--- | :---: |
| **Locomotion** | Move WASD in 8 directions; release keys | Smooth movement; no slipping; stops immediately | [ ] |
| **Paperdoll Rig**| Equip sword, helmet, cuirass, boots, cape | Character visual appearance updates immediately | [ ] |
| **Destruction** | Hit tree 3 times with axe | Tree plays cracking FX, breaks, drops logs, leaves stump | [ ] |
| **Digging** | Stand still and hold [E] on dirt for 2.5s | Digging animation plays; dirt particle emits; yields clay | [ ] |
| **Combat AI** | Walk near Spiked Boar | Boar aggros, winds up charge, charges forward, deals damage | [ ] |
| **Damage Floaters**| Land normal hit and critical strike | White text on normal hit; large yellow-gold on crit | [ ] |
| **Village Build**| Place Gold Miner from village menu | Green ghost shows valid grid; clicks to construct | [ ] |
| **Treasure Hunt**| Trigger World Diamond Chest event | Sky beacon shines; channel 3s with Diamond Key; loot explodes | [ ] |
| **Save / Reload**| Save game, quit application, relaunch | Player position, equipment, inventory, and village restore 100% | [ ] |
| **LAN Play** | Connect 2 instances on localhost | Both players see each other move, attack, and contest chest | [ ] |

