# 🐛 Hand Animation Debug Guide

## Overview
This document explains how to interpret the debug logs for the HandCatchEffect animation issue.

All debug logs are prefixed with `[HAND_DEBUG]` for easy filtering.

---

## 📊 Debug Log Checklist

Run the app, tap a duck, and check for these logs in sequence:

### ✅ Phase 1: Duck Tap Event
```
[HAND_DEBUG] ======================================
[HAND_DEBUG] 🦆 DUCK TAPPED!
[HAND_DEBUG] 📍 Duck Info: Position, Size, Anchor, Priority
[HAND_DEBUG] 🎮 Game Info: Game size, Children count
```

**What to check:**
- ✓ Duck position is within game bounds (0 to game size)
- ✓ Duck is mounted and loaded
- ✓ Game children count is reasonable (< 100)

**If this is missing:** Tap handler is not being triggered

---

### ✅ Phase 2: HandCatchEffect Creation
```
[HAND_DEBUG] 👋 Creating HandCatchEffect...
[HAND_DEBUG] 🏗️ Constructor called
[HAND_DEBUG]    Position: [x, y]
[HAND_DEBUG]    Size: [64.0, 64.0]
[HAND_DEBUG]    Priority: 100
```

**What to check:**
- ✓ Position values are valid numbers (not NaN or Infinite)
- ✓ Position is within game bounds
- ✓ Priority is 100 (higher than ducks)

**If constructor logs are missing:** HandCatchEffect object creation failed

---

### ✅ Phase 3: Game Integration
```
[HAND_DEBUG] 🔗 Adding HandCatchEffect to game...
[HAND_DEBUG] ✅ HandCatchEffect added successfully
[HAND_DEBUG]    Game children count AFTER: [increased by 1]
```

**What to check:**
- ✓ No errors during add()
- ✓ Children count increased
- ✓ No "already added" errors

**If add fails:** Check error message and stack trace

---

### ✅ Phase 4: Component Lifecycle
```
[HAND_DEBUG] 📋 onLoad() START
[HAND_DEBUG]    Has parent: true
[HAND_DEBUG]    Parent type: DuckGame
[HAND_DEBUG] 🔄 Loading animation...
[HAND_DEBUG] 📥 _loadHandCatchAnimation() START
```

**What to check:**
- ✓ onLoad() is called
- ✓ Has parent = true
- ✓ Parent type is DuckGame (or FlameGame)

**If onLoad never fires:** Component was not properly added to game tree

---

### ✅ Phase 5: Asset Loading
```
[HAND_DEBUG] 📏 Sprite sheet loaded! Size: WxH
[HAND_DEBUG] 🖼️ Extracting 3 frames...
[HAND_DEBUG]    Frame 0: srcPos=(0.0, 0.0), srcSize=(64.0, 64.0)
[HAND_DEBUG]    Frame 1: srcPos=(64.0, 0.0), srcSize=(64.0, 64.0)
[HAND_DEBUG]    Frame 2: srcPos=(128.0, 0.0), srcSize=(64.0, 64.0)
[HAND_DEBUG]    Total sprites created: 3
```

**What to check:**
- ✓ Sprite sheet size matches expected: 192x64
- ✓ All 3 frames extracted successfully
- ✓ No size mismatch warnings

**Common issues:**
- ⚠️ Size mismatch → Sprite sheet is wrong dimensions
- ⚠️ Frame count ≠ 3 → Frame extraction failed

---

### ✅ Phase 6: Animation Setup
```
[HAND_DEBUG] ⏱️ Creating animation
[HAND_DEBUG]    Total duration: 0.5s
[HAND_DEBUG]    Step time per frame: 0.1666s
[HAND_DEBUG]    Loop: false
[HAND_DEBUG] ✅ Animation loaded successfully
[HAND_DEBUG]    Frame count: 3
```

**What to check:**
- ✓ Animation created successfully
- ✓ Frame count = 3
- ✓ Step time > 0
- ✓ Loop = false

**If animation is null:** Asset loading failed silently

---

### ✅ Phase 7: Mounting
```
[HAND_DEBUG] 🔗 onMount() called
[HAND_DEBUG]    isMounted: true
[HAND_DEBUG]    Game size: [width, height]
[HAND_DEBUG]    Position relative to game: [x, y]
[HAND_DEBUG]    Is position in bounds: true
```

**What to check:**
- ✓ Component is mounted
- ✓ Position is within game bounds
- ✓ Game size is reasonable (> 0)

**If position out of bounds:** Component is off-screen (invisible)

---

### ✅ Phase 8: Rendering (THE KEY INDICATOR)
```
[HAND_DEBUG] 🎨 render() FIRST CALL
[HAND_DEBUG]    Position: [x, y]
[HAND_DEBUG]    Size: [64, 64]
[HAND_DEBUG]    Scale: [1.0, 1.0]
[HAND_DEBUG]    Priority: 100
[HAND_DEBUG]    Has animation: true
[HAND_DEBUG]    Current frame index: 0
```

**What to check:**
- ✓ render() is being called
- ✓ Has animation = true
- ✓ Scale is not [0, 0]
- ✓ Frame index progresses (0 → 1 → 2)

**CRITICAL:**
- If render() is NEVER called → Component is not in render tree
- If render() is called but no green rectangle → Canvas rendering issue
- If green rectangle visible → Sprite is not rendering (asset problem)

---

### ✅ Phase 9: Update Loop
```
[HAND_DEBUG] 🔄 update() FIRST CALL
[HAND_DEBUG]    dt: 0.016
[HAND_DEBUG]    isMounted: true
[HAND_DEBUG]    isLoaded: true
```

**What to check:**
- ✓ update() is being called repeatedly
- ✓ dt (delta time) is reasonable (0.01 - 0.05)
- ✓ Component stays mounted

**Every ~30 frames:**
```
[HAND_DEBUG] 🔄 update() call #30
[HAND_DEBUG]    Elapsed time: 0.5s
[HAND_DEBUG]    Time until removal: 0.1s
```

---

### ✅ Phase 10: Removal
```
[HAND_DEBUG] 🎬 Animation complete! Removing component...
[HAND_DEBUG]    Total elapsed: 0.6s
[HAND_DEBUG]    Total updates: 36
[HAND_DEBUG]    Total renders: 36
[HAND_DEBUG] 🗑️ onRemove() called
```

**What to check:**
- ✓ Component lives for ~0.6 seconds
- ✓ Updates and renders happened (~36 times at 60fps)

---

## 🔍 Common Issues & Solutions

### Issue 1: No render() calls
**Symptom:** onLoad() completes but render() never fires

**Possible causes:**
1. Component removed immediately after creation
2. Component added to wrong parent (not in render tree)
3. Priority conflict causing it to be culled

**Check for:**
- Early removal logs
- onRemove() called right after onMount()

---

### Issue 2: render() called but no sprite visible
**Symptom:** Green debug rectangle is visible, but no hand sprite

**Possible causes:**
1. Sprite sheet format incorrect (not 192x64)
2. Frames extracted from wrong positions
3. Image file corrupted
4. Animation not playing (stuck at frame 0)

**Check for:**
- Size mismatch warning
- Frame index stuck at 0 in render logs

---

### Issue 3: Component off-screen
**Symptom:** All logs complete, but nothing visible

**Check:**
- onMount() log: "Is position in bounds: false"
- Duck position vs game size

---

### Issue 4: Removed too quickly
**Symptom:** Component renders for 1-2 frames only

**Check:**
- update() logs show very short elapsed time
- Total renders < 10

---

## 🛠️ Debugging Commands

### Filter only hand animation logs:
```bash
# iOS Simulator / Device
xcrun simctl spawn booted log stream --predicate 'eventMessage CONTAINS "HAND_DEBUG"'

# Android
adb logcat | grep HAND_DEBUG
```

### Check asset exists:
```bash
ls -la assets/images/hand_catch.png
file assets/images/hand_catch.png  # Check if valid PNG
```

### Verify sprite sheet dimensions:
```bash
identify assets/images/hand_catch.png  # Requires ImageMagick
# Or open in image editor and check size
```

---

## 📈 Expected Full Log Sequence

```
[HAND_DEBUG] ======================================
[HAND_DEBUG] 🦆 DUCK TAPPED!
[HAND_DEBUG] 📍 Duck Info: Position: [253.23, 689.10]
[HAND_DEBUG] 🎮 Game Info: Game children count BEFORE: 15
[HAND_DEBUG] 📢 Calling onCaught()...
[HAND_DEBUG] ✅ onCaught() completed
[HAND_DEBUG] 👋 Creating HandCatchEffect...
[HAND_DEBUG] 🏗️ Constructor called
[HAND_DEBUG]    Position: [253.23, 689.10]
[HAND_DEBUG] ✅ HandCatchEffect object created
[HAND_DEBUG] 🔗 Adding HandCatchEffect to game...
[HAND_DEBUG] ✅ HandCatchEffect added successfully
[HAND_DEBUG]    Game children count AFTER: 16
[HAND_DEBUG] 🗑️ Removing duck from game...
[HAND_DEBUG] ✅ Duck removed
[HAND_DEBUG] ======================================
[HAND_DEBUG] 📋 onLoad() START
[HAND_DEBUG]    Has parent: true
[HAND_DEBUG]    Parent type: DuckGame
[HAND_DEBUG] 🔄 Loading animation...
[HAND_DEBUG] 📥 _loadHandCatchAnimation() START
[HAND_DEBUG] 📏 Sprite sheet loaded! Size: 192x64
[HAND_DEBUG] 🖼️ Extracting 3 frames...
[HAND_DEBUG]    Frame 0: srcPos=(0.0, 0.0)
[HAND_DEBUG]    Frame 1: srcPos=(64.0, 0.0)
[HAND_DEBUG]    Frame 2: srcPos=(128.0, 0.0)
[HAND_DEBUG]    Total sprites created: 3
[HAND_DEBUG] ⏱️ Creating animation
[HAND_DEBUG]    Total duration: 0.5s
[HAND_DEBUG]    Step time per frame: 0.1666s
[HAND_DEBUG] 📥 _loadHandCatchAnimation() COMPLETE
[HAND_DEBUG] ✅ Animation loaded successfully
[HAND_DEBUG]    Frame count: 3
[HAND_DEBUG] 📋 onLoad() COMPLETE
[HAND_DEBUG] 🔗 onMount() called
[HAND_DEBUG]    isMounted: true
[HAND_DEBUG]    Is position in bounds: true
[HAND_DEBUG] 🎨 render() FIRST CALL
[HAND_DEBUG]    Has animation: true
[HAND_DEBUG]    Current frame index: 0
[HAND_DEBUG] 🔄 update() FIRST CALL
[HAND_DEBUG]    isMounted: true
[HAND_DEBUG]    isLoaded: true
... (multiple render/update cycles) ...
[HAND_DEBUG] 🎬 Animation complete! Removing component...
[HAND_DEBUG]    Total renders: 36
[HAND_DEBUG] 🗑️ onRemove() called
```

---

## 🎯 Quick Diagnosis Flow

1. **Run game and tap duck**
2. **Check console for `[HAND_DEBUG]` logs**

### Decision Tree:

**Q: Do you see "🦆 DUCK TAPPED!"?**
- NO → Tap detection broken
- YES → Continue

**Q: Do you see "✅ HandCatchEffect added successfully"?**
- NO → Check error in add() call
- YES → Continue

**Q: Do you see "📋 onLoad() START"?**
- NO → Component not properly added to game tree
- YES → Continue

**Q: Do you see "📏 Sprite sheet loaded!"?**
- NO → Asset loading failed (check file path)
- YES → Check size

**Q: Is sprite sheet size 192x64?**
- NO → **ROOT CAUSE: Wrong sprite sheet dimensions**
- YES → Continue

**Q: Do you see "🎨 render() FIRST CALL"?**
- NO → **ROOT CAUSE: Component not in render tree**
- YES → Continue

**Q: Do you see green rectangle on screen?**
- NO → Canvas rendering broken
- YES → **ROOT CAUSE: Sprite not rendering (format issue)**

---

## 🚀 Next Steps After Debugging

Once you identify the issue from logs:

1. **If sprite sheet size wrong:** Recreate sprite sheet as 192x64 PNG
2. **If render never called:** Check component parent and game tree
3. **If green rectangle visible:** Verify sprite sheet format (horizontal frames)
4. **If removed too quickly:** Check timing logic in update()

Remove all debug logs after fixing by searching for `[HAND_DEBUG]`.
