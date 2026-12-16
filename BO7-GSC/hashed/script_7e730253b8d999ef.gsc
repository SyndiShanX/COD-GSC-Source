/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7e730253b8d999ef.gsc
**********************************************/

#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_93166d4522738a42;

function private autoexec __init__system__() {
  system::register("soda_fountain", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("soda_fountain", "event", &event, undefined, &disable, &validation, undefined);
}

function event() {
  self endon(#"disconnect");
  self endon(#"hash_6f002d5ccbc4dc18");
  callback::add("zm_perk_purchased", &function_7f5716af327d3cf6);
  self waittill(#"hash_9f7a590e52486eb3");
}

function disable() {
  self notify(#"hash_6f002d5ccbc4dc18");
}

function validation() {
  if(zombie_perks::function_cda78d45986a51a0()) {
    return false;
  }

  return true;
}

function function_7f5716af327d3cf6(sparams) {
  if(bgb::is_enabled("soda_fountain")) {
    bgb::function_b62ba460d1b3dac9("soda_fountain");
    utility::waittill_notify_or_timeout("perk_acquired", 0.1);
    zombie_perks::function_ab9b4123275d6153();
    callback::remove("zm_perk_purchased", &function_7f5716af327d3cf6);
    self notify(#"hash_9f7a590e52486eb3");
  }
}