/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5514821b35dd0487.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
#using scripts\common\system;
#using scripts\mp\equipment;

#namespace namespace_dc50677a2e77df6a;

function private autoexec __init__system__() {
  system::register("requipment", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("requipment", "time", 300, &enable, &disable, &validation);
}

function validation() {
  var_daad13b99cb368e9 = equipment_mp::getcurrentequipment("primary");
  var_43aafb095ef2062 = equipment_mp::getcurrentequipment("secondary");
  return var_daad13b99cb368e9 || var_43aafb095ef2062;
}

function enable() {
  thread function_30f3b6a42160357();
}

function function_30f3b6a42160357() {
  self endon(#"disconnect");
  self endon(#"hash_c1fa478e361de922");
  level endon(#"game_ended");

  while(true) {
    function_d0a03de4597b75bf("primary", 1);
    function_d0a03de4597b75bf("secondary", 1);
    wait 20;
    function_d0a03de4597b75bf("primary", 0);
    function_d0a03de4597b75bf("secondary", 0);
    wait 20;
  }
}

function function_d0a03de4597b75bf(slot, var_9bc811f166d05dfa) {
  self endon(#"disconnect", #"hash_c1fa478e361de922");
  level endon(#"game_ended");
  ref = equipment_mp::getcurrentequipment(slot);

  if(!isDefined(ref)) {
    return;
  }

  if(var_9bc811f166d05dfa == 1) {
    if(ref != "equip_monkey_bomb" && ref != "equip_blackhole_bomb") {
      equipment_mp::incrementequipmentslotammo(slot);
    }

    return;
  }

  equipment_mp::incrementequipmentslotammo(slot);
}

function disable() {
  self notify(#"hash_c1fa478e361de922");
}