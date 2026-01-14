# Hand Catch Asset

## Required Asset File

**Filename:** `hand_catch.png`

**Location:** Place this file in `/assets/images/hand_catch.png`

## Sprite Sheet Specifications

- **Total Image Size:** 192 x 64 pixels (3 frames x 64 pixels each)
- **Layout:** 1 row, 3 frames
- **Frame Size:** 64 x 64 pixels each
- **Format:** PNG with transparency

## Frame Layout
```
[Frame 1: 0-63px] [Frame 2: 64-127px] [Frame 3: 128-191px]
```

## Animation Sequence
1. **Frame 1:** Hand approaching/opening
2. **Frame 2:** Hand grasping
3. **Frame 3:** Hand closed/caught

## Notes
- The animation will play at ~0.3 seconds total duration
- Each frame displays for ~0.1 seconds
- Animation plays once (non-looping) and then removes itself
- Rendered above ducks with high priority

## Implementation
The asset is loaded in `hand_catch_effect.dart`:
```dart
final spriteSheet = await gameRef.images.load('hand_catch.png');
```

Make sure to create/add your hand_catch.png sprite sheet to this directory before running the game!
