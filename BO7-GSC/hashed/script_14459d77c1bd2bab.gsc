/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14459d77c1bd2bab.gsc
**********************************************/

#using script_2ed4478111b4ea41;
#using script_76a5a0fecaa92dae;
#using scripts\common\system;
#using scripts\common\values;

#namespace namespace_c9500f8952a0749e;

function private autoexec __init__system__() {
  system::register("perkaholic", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("perkaholic", "activated", 1, undefined, undefined, &validation, &function_817d950dda3d14a);
}

function function_817d950dda3d14a() {
  self endon(#"disconnect");
  zombie_perks::function_a0329bb1c47eda09();
  bgb::function_b62ba460d1b3dac9("perkaholic");
  waitframe();
}

function validation() {
  if(zombie_perks::function_cda78d45986a51a0() || !val::get("allow_zm_perks")) {
    return false;
  }

  return true;
}