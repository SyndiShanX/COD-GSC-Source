/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_569acf25a680724b.gsc
**********************************************/

#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\common\system;
#using scripts\common\values;

#namespace namespace_c9500f8952a0749e;

function private autoexec __init__system__() {
  system::register("perkaholic", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("perkaholic", "activated", 1, undefined, undefined, &validation, &activation);
}

function activation() {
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