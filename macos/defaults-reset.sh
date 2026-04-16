#!/usr/bin/env bash
set -euo pipefail

echo "Resetting Dock settings..."

defaults delete com.apple.dock "orientation"
defaults delete com.apple.dock "tilesize"
defaults delete com.apple.dock "autohide"
defaults delete com.apple.dock "autohide-time-modifier"
defaults delete com.apple.dock "autohide-delay"
defaults delete com.apple.dock "show-recents"
defaults delete com.apple.dock "mineffect"
defaults delete com.apple.dock "static-only"
defaults delete com.apple.dock "expose-all-group"
#defaults delete com.apple.dock "scroll-to-open"

killall Dock
echo "Resetting Finder settings..."

defaults delete NSGlobalDomain "AppleShowAllExtensions"
defaults delete com.apple.finder "AppleShowAllFiles"
#defaults delete com.apple.finder "ShowPathbar"
defaults delete com.apple.finder "FXPreferredViewStyle"
defaults delete com.apple.finder "_FXSortFoldersFirst"
defaults delete com.apple.finder "FinderSpawnTab"
defaults delete com.apple.finder "FXDefaultSearchScope"
defaults delete com.apple.finder "FXRemoveOldTrashItems"
defaults delete com.apple.finder "FXEnableExtensionChangeWarning"
defaults delete NSGlobalDomain "NSDocumentSaveNewDocumentsToCloud"
defaults delete NSGlobalDomain "NSToolbarTitleViewRolloverDelay"
defaults delete NSGlobalDomain "NSTableViewDefaultSizeMode"
defaults delete com.apple.finder "_FXEnableColumnAutoSizing"
defaults delete com.apple.screencapture location

killall Finder
echo "Resetting Keyboard settings..."

defaults delete NSGlobalDomain "ApplePressAndHoldEnabled"
defaults delete NSGlobalDomain AppleKeyboardUIMode
defaults delete NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled
defaults delete NSGlobalDomain NSMenuEnableActionImages 
defaults delete NSGlobalDomain NSQuitAlwaysConfirms

echo "Resetting Textedit settings..."

defaults delete com.apple.TextEdit "RichText"
defaults delete com.apple.TextEdit "SmartQuotes"

killall TextEdit
echo "Done."
