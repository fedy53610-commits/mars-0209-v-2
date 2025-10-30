# MARS-0209 Project

A dark, melancholic 3D mech combat game built in Godot 4.5. You are Unit 0209, a pilot whose consciousness was forcibly fused with an ancient mech after a catastrophic battle.

## Story Overview

**You are Unit 0209** - formerly Subject-0107, a mech pilot who survived a suicide attack only to be transformed into a living weapon. Your broken body is kept alive inside the chest cavity of MARS-0209, a 2,171-year-old mech built by a Romanian genius named Edy. Your consciousness now controls the entire machine, but you cannot speak, cannot refuse orders, and your memories are fragmented.

Guided by your handler Dorian (who has his own secret agenda), you're deployed to invade a forgotten planet to seize a rare resource called vinisium. But the deeper you go, the more questions arise about who you were, who you've become, and whether you can ever be more than just a weapon.

---

## Quick Start

### Prerequisites
- Godot 4.5 or later
- This project uses Forward+ rendering

### Running the Game
1. Open the project in Godot 4.5
2. Press F5 or click "Run Project"
3. The Forgotten War sequences will begin automatically

### Controls
- **WASD** - Movement
- **Mouse** - Camera (in full game, not in forgotten war scenes)
- **Space** - Melee attack (Scene 2) / Self-destruct (Scene 3)
- **ESC** - Skip scene (testing only)

---

## Current Status

### ✅ Implemented
- **Forgotten War Scene 1** - Radio call, walk forward sequence
- **Forgotten War Scene 2** - Combat arena, 3 enemy mechs
- **Forgotten War Scene 3** - Final charge, self-destruct sequence
- **Basic Enemy AI** - Simple pathfinding and targeting
- **Transition System** - Scene transitions with fade effects
- **MARS-0209 3D Model** - Player mech model with textures

### 🚧 In Progress
- Full mech controller for main game
- Lab observation scene
- Main gameplay missions

### 📋 Planned
- Ranged combat system
- Modular weapon loadouts
- Memory flash trigger system
- Mission 01: First Contact
- Full campaign with 8 missions
- Multiple endings

---

## Project Structure

```
OMPmf/
├── scenes/
│   ├── forgotten_war/
│   │   ├── forgotten_war_scene_1.tscn  # Radio call scene
│   │   ├── forgotten_war_scene_2.tscn  # Last stand combat
│   │   └── forgotten_war_scene_3.tscn  # Final charge
│   └── enemies/
│       └── basic_enemy_mech.tscn       # Enemy mech
├── scripts/
│   ├── forgotten_war_mech.gd           # Player controller (flashback scenes)
│   ├── basic_enemy.gd                  # Enemy AI
│   └── transition_manager.gd           # Scene transitions (autoload)
├── Mars0209.glb                        # Mech 3D model
├── Mars_O2O9_texture.jpg               # Mech texture
├── COMPLETE_STORY_AND_LORE_MASTER_DOCUMENT.md  # Full story bible (50k+ words)
├── FORGOTTEN_WAR_SCENES.md             # Scene implementation guide
└── project.godot                       # Godot project file
```

---

## Documentation

### Core Documents
- **[COMPLETE_STORY_AND_LORE_MASTER_DOCUMENT.md](COMPLETE_STORY_AND_LORE_MASTER_DOCUMENT.md)** - Complete 50,000+ word story bible with all lore, characters, timelines, and implementation notes
- **[FORGOTTEN_WAR_SCENES.md](FORGOTTEN_WAR_SCENES.md)** - Technical guide for the three forgotten war sequences

### Key Story Elements

**MARS-0209 Mech:**
- Built 2,171 years ago (Year 2066) by Edy, a Romanian genius
- Named after his birthday: March 2, 2009 (MARS-02-09)
- Left incomplete due to ethical concerns about pilot safety
- Extreme modularity, advanced movement, high-power capability
- Discovered 2 years ago, completed by desperate scientist

**The Transformation:**
- Two weeks ago: Subject-0107 led suicide attack, barely survived
- Found by scientist hours later, near death
- Consciousness uploaded into MARS-0209 (first successful neural fusion)
- Body kept alive in life support chamber inside mech's chest
- Now called Unit 0209, first combat-ready neural fusion weapon

**The Handler - Dorian:**
- Mysterious handler assigned to Unit 0209
- Secret: Born on the planet they're invading
- Hidden mission: Destroy all vinisium to prevent another war
- Will sacrifice anyone, including Unit 0209, for his goal

---

## Themes

- **Loss of Humanity** - Consciousness without agency
- **Forgotten Histories** - Wars erased, lessons lost, cycles repeat
- **Ethics vs Necessity** - Edy refused to complete his work; the scientist had no such qualms
- **Tools vs People** - Everyone trapped in roles they can't escape
- **Sacrifice** - The suicide attack should have ended the story; instead it began a nightmare

---

## Development Philosophy

- **Emotional impact without massive scope** - Quality over quantity
- **Story-driven mech combat** - Every battle has narrative weight
- **Dark but not grimdark** - Melancholic tone with moments of beauty
- **Body horror without gore** - Loss of autonomy, not graphic violence
- **Action with consequences** - Every enemy was a person

---

## Technical Notes

### Godot Version
- Godot 4.5 with Forward+ renderer
- MSAA 3D x2 for anti-aliasing
- Volumetric fog for atmosphere

### Performance
- Target: 60 FPS on mid-range hardware
- Particle systems used for atmosphere
- Simple mesh enemies for performance (can be upgraded)

### Input Mapping
All input actions defined in `project.godot`:
- `move_forward` (W)
- `move_back` (S)
- `move_left` (A)
- `move_right` (D)
- `self_destruct` (Space)

### Autoload Singletons
- **TransitionManager** - Global scene transition system with fade effects

---

## The Forgotten War Sequences

### Purpose
Three short scenes (~3-5 minutes total) that:
1. Show who Subject-0107 was before transformation
2. Establish emotional weight (squadmates dying)
3. Justify catastrophic injuries
4. Set the dark, melancholic tone
5. Teach basic controls

### Flow
```
Scene 1: Radio Call (30-60s)
    ↓
Scene 2: Last Stand (60-90s)  
    ↓
Scene 3: Final Charge (30s)
    ↓
[Lab Scene - Not yet implemented]
    ↓
[Main Game]
```

---

## Lore Highlights

### Vinisium
- Rare energy crystal, powers advanced weapons
- Original form: Building-sized, low density
- Modern form: Fist-sized, ultra-high density (condensed after ancient war)
- Only found on the forgotten planet
- Enables next-gen energy weapons that only neural fusion can control

### The Organization
- Powerful entity seeking military supremacy
- Ran 297 experiments before Unit 0209 succeeded
- Five generation approaches tested (Gen-1 through Gen-5)
- Will do anything to monopolize vinisium

### The Forgotten Planet
- Old colony, self-governed, isolated
- Suffered devastating vinisium war centuries ago
- History suppressed to prevent repeat conflict
- Unaware of condensed vinisium beneath surface
- About to experience history repeating

---

## Future Missions (Planned)

1. **First Contact** - Orbital drop, hangar assault (tutorial)
2. **Reconnaissance** - Stealth mechanics, intel gathering
3. **Weapon Acquisition** - First ranged weapon, voice systems?
4. **City Assault** - Urban combat, civilian presence
5. **Betrayal** - Dorian's agenda revealed
6. **Vinisium Discovered** - Colony's desperate last stand
7. **Broken Conditioning** - Can Unit 0209 disobey?
8. **Endgame** - Multiple endings based on choices

---

## Contributing

This is a story-driven project with complete lore documentation. Before implementing new features:
1. Read the [story document](COMPLETE_STORY_AND_LORE_MASTER_DOCUMENT.md) relevant sections
2. Ensure consistency with established themes and tone
3. Prioritize emotional impact over technical complexity
4. Keep the dark, melancholic atmosphere

---

## Credits

### Story & Design
- Original concept and 50,000+ word story bible

### Technical
- Godot 4.5 engine
- MARS-0209 3D model
- Custom scripts for scene management

---

## License

[To be determined]

---

## Contact

[To be determined]

---

*"If I can't solve this ethically, I won't solve it at all."* - Edy, 2066

*"You were brilliant, Edy. But you were a fool."* - The Scientist, 4237

