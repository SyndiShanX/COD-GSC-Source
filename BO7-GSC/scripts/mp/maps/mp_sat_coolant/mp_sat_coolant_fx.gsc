/****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_coolant\mp_sat_coolant_fx.gsc
****************************************************************/

#using scripts\mp\flags;

#namespace mp_sat_coolant_fx;

function main() {
  level thread function_15c103706a01e62e();
}

function private function_15c103706a01e62e() {
  level endon(#"hash_ae78a05a1f3ffddb");
  level flags::function_2f3408423ccc9b2e("potg_finalized");
  activateworldevent("we_vfx_camera_snow", 1);
}