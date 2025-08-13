// Minimal Effects Definitions - Longship Project
// This is a very simple, working version

// Effect types
VAR effect_type_buff = 1
VAR effect_type_debuff = 2

// Effect durations
VAR effect_duration_short = 3
VAR effect_duration_medium = 10

// Effect variables
VAR effect_name = ""
VAR effect_type = 0
VAR effect_duration = 0
VAR effect_strength = 0

// Status effects (empty lists)
VAR player_status_effects = ()

// Player stats (declared in characters_simple.ink)

// Simple effect application
=== apply_strength_boost ===
    ~ effect_name = "Strength Boost"
    ~ effect_type = effect_type_buff
    ~ effect_duration = effect_duration_medium
    ~ effect_strength = 2
    ~ player_strength += 2
    The {effect_name} effect has been applied to you.

=== apply_strength_penalty ===
    ~ effect_name = "Strength Penalty"
    ~ effect_type = effect_type_debuff
    ~ effect_duration = effect_duration_short
    ~ effect_strength = -2
    ~ player_strength -= 2
    The {effect_name} effect has been applied to you.

// Simple effect removal
=== remove_strength_boost ===
    ~ player_strength -= 2
    The Strength Boost has worn off.

=== remove_strength_penalty ===
    ~ player_strength += 2
    The Strength Penalty has worn off.

// Effect selection
=== get_effect_options ===
    * [Apply Strength Boost]
        -> apply_strength_boost
    * [Apply Strength Penalty]
        -> apply_strength_penalty
    * [Remove Strength Boost]
        -> remove_strength_boost
    * [Remove Strength Penalty]
        -> remove_strength_penalty
