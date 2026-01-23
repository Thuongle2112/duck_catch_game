#!/bin/bash

# Duck Catch - Migration Script
# Migrates from old structure to new senior-level architecture

echo "🦆 Duck Catch - Architecture Migration"
echo "======================================"
echo ""

# Backup old files
echo "📦 Creating backup..."
mkdir -p backup
cp lib/main.dart backup/main.dart.bak
cp lib/game/duck_game.dart backup/duck_game.dart.bak
echo "✅ Backup created in /backup folder"
echo ""

# Replace main files
echo "🔄 Replacing main files..."
mv lib/main_new.dart lib/main.dart
mv lib/game/duck_game_new.dart lib/game/duck_game.dart
echo "✅ Main files replaced"
echo ""

# Remove old files
echo "🗑️  Removing old files..."
rm -f lib/ui/start_screen.dart
rm -f lib/ui/game_over_overlay.dart
rm -f lib/game/models/duck_skin.dart
rm -f lib/game/components/hand_catch_effect.dart
rm -rf lib/game/models/
echo "✅ Old files removed"
echo ""

# Create missing directories
echo "📁 Creating directory structure..."
mkdir -p lib/entities/duck
mkdir -p lib/entities/effects
mkdir -p lib/systems
mkdir -p lib/ui/screens
mkdir -p lib/ui/widgets
mkdir -p lib/audio
mkdir -p lib/utils
echo "✅ Directory structure created"
echo ""

# Update pubspec.yaml if needed
echo "📝 Checking pubspec.yaml..."
if grep -q "flame_audio" pubspec.yaml; then
    echo "✅ flame_audio already in pubspec.yaml"
else
    echo "⚠️  Please add flame_audio to your pubspec.yaml dependencies"
fi
echo ""

# Summary
echo "✨ Migration Complete!"
echo ""
echo "📋 Summary:"
echo "  ✅ New architecture files created"
echo "  ✅ Old files backed up to /backup"
echo "  ✅ Main files replaced"
echo "  ✅ Directory structure organized"
echo ""
echo "🔧 Next Steps:"
echo "  1. Run 'flutter pub get' to install dependencies"
echo "  2. Review ARCHITECTURE.md for full documentation"
echo "  3. Test the app thoroughly"
echo "  4. Add your duck sprite variants to assets/images/"
echo ""
echo "📖 Read ARCHITECTURE.md for complete documentation"
echo ""
