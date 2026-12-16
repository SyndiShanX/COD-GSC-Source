/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_51033466cdeb131c.gsc
**********************************************/

#using scripts\mp\zm\points.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\common\callbacks;
#using scripts\common\system;

#namespace namespace_f1a68b11e87458d9;

function private autoexec __init__system__() {
  system::register("gift_card", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("gift_card", "activated", 1, undefined, undefined, &validation, &activation);
  points::function_e2608820bbea3a5c(#"bgb_gift_card");
}

function activation() {
  scoreparams = spawnStruct();
  scoreparams.scoreevent = #"bgb_gift_card";
  callback::callback("zombie_score_event", scoreparams);
  self playsoundtoplayer(#"hash_ae149abdaf474bfc", self);
}

function validation() {
  return true;
}