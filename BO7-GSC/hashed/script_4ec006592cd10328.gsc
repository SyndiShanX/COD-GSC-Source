/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ec006592cd10328.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;
#using scripts\common\values;

#namespace namespace_72c943209a0510e6;

function private autoexec __init__system__() {
  system::register("aftertaste", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("aftertaste", "event", &event, undefined, &disable);
  bgb::function_c9046bccce2a4ac8("aftertaste", &function_e4c9e826f4da942, 1);
}

function event() {
  self endon(#"disconnect");
  self endon(#"hash_8130af6d19025e1f");
  val::set("bgb_aftertaste", "show_perk_decay", 0);
  self waittill(#"hash_3d465c266fa6ec94");
  bgb::function_b62ba460d1b3dac9("aftertaste");
}

function disable() {
  val::reset("bgb_aftertaste", "show_perk_decay");
  self notify(#"hash_8130af6d19025e1f");
}

function function_e4c9e826f4da942(params) {
  if(bgb::is_enabled("aftertaste") && params.reason != "last_stand_revived_quick_revive_augment") {
    params.reason = "last_stand_bgb";
    self notify(#"hash_3d465c266fa6ec94");
    return true;
  }

  return false;
}