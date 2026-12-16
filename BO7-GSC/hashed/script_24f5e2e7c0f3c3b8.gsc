/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_24f5e2e7c0f3c3b8.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\playerhealth;

#namespace specialty_regen_on_kill;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_20d94ce7f5983b2d);
}

function function_20d94ce7f5983b2d(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_regen_on_kill", undefined, undefined, []);
  }
}

function function_ebc0f517472c9f87() {
  utility::registersharedfunc(#"specialty_regen_on_kill", #"hash_cb25570acaf94493", &regenonkill);
}

function regenonkill() {
  if(self.health < self.maxhealth && isDefined(self.perks["specialty_compression_plate"])) {
    namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_compression_plate");
  }

  playerhealth::forcehealthregen(self);
}