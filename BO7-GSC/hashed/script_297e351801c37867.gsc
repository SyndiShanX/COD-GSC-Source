/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_297e351801c37867.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;
#using scripts\mp\equipment;

#namespace namespace_dc50677a2e77df6a;

function private autoexec __init__system__() {
  system::register("requipment", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("requipment", "time", 300, &enable, &disable, undefined);
}

function enable() {
  thread function_30f3b6a42160357();
}

function function_30f3b6a42160357() {
  self endon(#"disconnect");
  self endon(#"hash_c1fa478e361de922");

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
  self endon(#"disconnect");
  self notify(#"hash_c1fa478e361de922");
}