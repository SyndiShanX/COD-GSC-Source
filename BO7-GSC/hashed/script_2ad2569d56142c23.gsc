/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2ad2569d56142c23.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;
#using scripts\common\values;
#using scripts\mp\utility\perk;

#namespace namespace_3057772af992a5d6;

function private autoexec __init__system__() {
  system::register("arsenal_accelerator", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("arsenal_accelerator", "time", 300, &enable, &disable, &validation);
}

function enable() {
  perk::giveperk("specialty_faster_field_upgrade");

  if(!isDefined(self.perktunables)) {
    self.perktunables = spawnStruct();
  }

  if(!isDefined(self.perktunables.perk_faster_field_upgrade_rate)) {
    self.perktunables.perk_faster_field_upgrade_rate = 1.5;
  }

  val::set("specialty_faster_field_upgrade", "field_upgrade_recharge_mult", 1.5);
}

function disable() {
  if(isDefined(self.perks["specialty_faster_field_upgrade"])) {
    perk::removeperk("specialty_faster_field_upgrade");
  }

  val::reset("specialty_faster_field_upgrade", "field_upgrade_recharge_mult");
}

function validation() {
  return true;
}