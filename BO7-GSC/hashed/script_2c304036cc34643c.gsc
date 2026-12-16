/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2c304036cc34643c.gsc
**********************************************/

#using script_616f413c6c20f99;
#using script_76a5a0fecaa92dae;
#using scripts\common\callbacks;
#using scripts\common\system;

#namespace namespace_f1a68b11e87458d9;

function private autoexec __init__system__() {
  system::register("gift_card", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("gift_card", "activated", 1, undefined, undefined, &validation, &function_817d950dda3d14a);
  points::function_e2608820bbea3a5c(#"bgb_gift_card");
}

function function_817d950dda3d14a() {
  scoreparams = spawnStruct();
  scoreparams.scoreevent = #"bgb_gift_card";
  callback::callback("zombie_score_event", scoreparams);
  self playsoundtoplayer(#"hash_ae149abdaf474bfc", self);
}

function validation() {
  return true;
}