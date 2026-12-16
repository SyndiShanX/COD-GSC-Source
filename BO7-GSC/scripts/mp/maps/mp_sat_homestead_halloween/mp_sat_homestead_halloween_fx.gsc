/****************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_homestead_halloween\mp_sat_homestead_halloween_fx.gsc
****************************************************************************************/

#namespace mp_sat_homestead_halloween_fx;

function main() {
  level._effect["ruby_js_image"] = loadfxasset("vfx_sat_levels_zm_ruby_jump_scare_camera");
  level._effect["jump_scare"] = loadfxasset("vfx_t10_levels_zm_opal_jump_scare_camera");
  level._effect["vfx_sat_levels_mp_homestead_halloween_loot_cyst_trail"] = loadfxasset("vfx_sat_levels_mp_homestead_halloween_loot_cyst_trail");
  level._effect["vfx_t10_gameplay_zm_loot_trail_legendary"] = loadfxasset("vfx_t10_gameplay_zm_loot_trail_legendary");
}