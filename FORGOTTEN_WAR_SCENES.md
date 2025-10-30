# Forgotten War Battle Scenes

## Overview
Three short, emotional sequences showing Subject-0107's final moments as a human pilot before becoming Unit 0209. Total duration: ~3-5 minutes.

---

## Scene 1: The Radio Call (30-60 seconds)
**Location:** `scenes/forgotten_war/forgotten_war_scene_1.tscn`

### Description
Player stands in a damaged mech on a burning battlefield. Radio chatter from dying squadmates plays while the player is prompted to walk forward into the chaos.

### Gameplay
- **Controls:** W key only (move forward)
- **Objective:** Walk 10 meters forward
- **Atmosphere:** Orange burning sky, smoke, debris particles
- **Audio:** Radio static, dying squadmate voices, distant explosions

### Dialogue Sequence
1. *"Fall back to the ridge!"* (desperate command)
2. *"I'm hit! I'm--"* [static] (Kira dying)
3. *"Sir, if we cluster together, maybe we can--"* (Chen's last words)
4. *[EXPLOSION]* (Chen cut off)
5. *"...eleven mechs now... no, ten..."* (fading hope)

### Transition
Fades to black → Loads Scene 2

---

## Scene 2: The Last Stand (60-90 seconds)
**Location:** `scenes/forgotten_war/forgotten_war_scene_2.tscn`

### Description
Small combat arena with 3 enemy mechs. Simple combat tutorial. Player must defeat all enemies to proceed.

### Gameplay
- **Controls:** WASD movement, Space to melee attack
- **Objective:** Eliminate 3 enemy mechs
- **Enemies:** Basic enemy mechs (100 HP each, 50 damage per hit)
- **Melee Range:** 8 meters
- **Arena:** 60x60 meter battlefield with cover objects and trenches

### Environment
- Darker orange sky (battle intensifying)
- Fire particles from destroyed structures
- Cover objects for tactical movement
- Explosion effects in background

### Combat Tips
- Get close to enemies (within 8 meters)
- Press Space to attack
- Use cover to avoid being surrounded
- 2 hits to kill each enemy

### Transition
All enemies defeated → 2 second pause → Fade to black → Loads Scene 3

---

## Scene 3: The Final Charge (30 seconds)
**Location:** `scenes/forgotten_war/forgotten_war_scene_3.tscn`

### Description
Desperate charge into enemy base. Mech auto-moves forward while surrounded by enemies. Player must activate self-destruct.

### Gameplay
- **Controls:** 
  - A/D for slight directional adjustments
  - Space to self-destruct (after 5 seconds)
- **Objective:** Press Space to initiate self-destruct sequence
- **Mech State:** Heavily damaged, auto-moving forward
- **Enemies:** 5 enemy mechs rushing from all sides (unwinnable)

### Environment
- Deep red/orange sky (apocalyptic)
- Enemy base wall ahead
- Buildings inside base
- Intense fire and explosion particles
- Heavy fog

### Sequence
1. Scene starts with fade in
2. 2 seconds → Warning flashes: *"[!] CRITICAL DAMAGE [!]"*
3. 3 seconds → Prompt appears: *"PRESS SPACE TO SELF-DESTRUCT"*
4. Player presses Space
5. **Massive white flash** (0.1 seconds)
6. **Explosion light** (brightness peak)
7. White fades to black over 1.5 seconds
8. Black screen holds for 1 second
9. End of sequence (transitions to Lab Scene - not yet implemented)

### The Explosion Effect
- Instant white screen flash
- OmniLight energy shoots to 20.0
- White overlay modulates to full alpha
- Then gradually fades to black
- 500 particle explosion effect
- Represents the nuclear self-destruct

---

## Technical Details

### File Structure
```
scenes/
  forgotten_war/
    forgotten_war_scene_1.tscn   # Radio call scene
    forgotten_war_scene_2.tscn   # Last stand combat
    forgotten_war_scene_3.tscn   # Final charge + self-destruct
  enemies/
    basic_enemy_mech.tscn        # Simple enemy mech

scripts/
  forgotten_war_mech.gd          # Player controller for all 3 scenes
  basic_enemy.gd                 # Enemy AI behavior
  transition_manager.gd          # Scene transition handler (autoload)
```

### Input Actions (in project.godot)
- `move_forward` - W key
- `move_back` - S key
- `move_left` - A key
- `move_right` - D key
- `self_destruct` - Space key (also used for melee in Scene 2)

### Enemy System
- Enemies auto-target player
- Basic pathfinding (move toward player)
- Simple health system (100 HP)
- Join "enemies" group for tracking
- Die when health reaches 0
- Notify scene on death for progression

### Transition Manager (Autoload Singleton)
- Handles all scene transitions
- Provides fade-to-black effects
- Provides fade-from-black effects
- White flash for explosion effect
- Accessible globally as `TransitionManager`

---

## Narrative Purpose

These scenes serve multiple purposes:

1. **Establish Identity Loss** - Show player WHO they were before transformation
2. **Create Emotional Weight** - Squadmates dying creates loss and trauma
3. **Justify Injuries** - Self-destruct explains the catastrophic body damage
4. **Set Tone** - Dark, melancholic, desperate atmosphere
5. **Tutorial Elements** - Teach basic movement and combat
6. **Memory Fragments** - These moments will echo through gameplay as flashbacks

### Squad Members (mentioned in radio)
- **Jensen** - Reactor explosion (mentioned in prologue)
- **Kira** - Went silent mid-scream
- **Chen** - Cut off while suggesting tactics
- **Squad Leader** - Commands to fall back
- **Player (Subject-0107)** - Nameless, forgotten, becomes Unit 0209

---

## Future Improvements (Optional)

### Audio
- [ ] Add radio static sound effects
- [ ] Record voice lines for squadmates
- [ ] Explosion sound effects
- [ ] Battle ambience
- [ ] Mech movement sounds

### Visual Polish
- [ ] Better mech models for enemies
- [ ] Particle effects for melee impacts
- [ ] Muzzle flashes and projectiles
- [ ] Damaged mech states
- [ ] Crater from self-destruct
- [ ] Screen shake on impacts

### Gameplay Enhancement
- [ ] Hit feedback effects
- [ ] Damage numbers
- [ ] Health bar for player
- [ ] Enemy health bars
- [ ] Camera shake
- [ ] Slow-mo on self-destruct

---

## Testing Notes

### Scene 1
- Should complete in 30-60 seconds
- Skip with ESC key after 3 seconds (for testing)
- Dialogue should fade in/out smoothly
- Movement prompt appears after 2 seconds

### Scene 2
- Enemies should track and move toward player
- Melee attack should work within 8 meters
- Scene transitions after all 3 enemies killed
- Fade in from black at start

### Scene 3
- Warning should flash 5 times
- Self-destruct prompt appears after warnings
- Space bar activates explosion after 5 seconds
- White flash should be immediate and intense
- Final fade to black should be gradual

---

## Emotional Beats

The three scenes create an emotional arc:

1. **Confusion & Fear** (Scene 1) - Overwhelming odds, dying friends
2. **Desperate Fighting** (Scene 2) - Taking down enemies, temporary hope
3. **Sacrifice** (Scene 3) - No escape, only one option left

This mirrors the transformation:
- **Was:** A hero making the ultimate sacrifice
- **Becomes:** A weapon with no choice
- **Lost:** Everything that made them human

The irony: The suicide attack *should* have ended their story. Instead, it began a nightmare.

---

## Next Steps

After Scene 3 completes:
1. Create Lab Scene (child observer perspective)
2. Show neural transfer process
3. Connect to main gameplay
4. Implement memory flash system (callbacks to these scenes)

The Forgotten War scenes are the emotional foundation for the entire game.

