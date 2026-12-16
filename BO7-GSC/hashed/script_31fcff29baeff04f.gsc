/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31fcff29baeff04f.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;

#namespace zombielegs;

function autoexec main() {
  level callback::add(#"register_perk", &perk_register);
}

function perk_register(params) {
  bundle = level.perkbundles["specialty_zombie_legs"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_zombie_legs", &perk_set, &perk_unset, ["specialty_sprintmelee"]);
  }
}

function perk_set() {
  thread function_ec6145842ee39cff();
}

function perk_unset() {
  self lerpfovbypreset("default_2seconds");
  self notify(#"hash_6aee729a5b6435a3");
  self.falldamageprotection = 0;
  function_95338b0d45bd7965();
}

function function_ec6145842ee39cff() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_6aee729a5b6435a3");
  self refreshsprinttime();
  self.falldamageprotection = 1;
  function_3a6756e887f529ee();

  while(true) {
    if(self issupersprinting()) {
      self refreshsprinttime();
    }

    wait 0.1;
  }
}

function function_3a6756e887f529ee() {
  bundle = level.perkbundles["specialty_zombie_legs"];
  speedmod = bundle.var_c400370a20b6d924 ?? 0.1;
  self.perkzombielegsspeedmod = speedmod;
  common::function_ac4bf3256b2545e3("perkZombieLegsSpeedMod", speedmod);

  if(utility::issharedfuncdefined(#"player", #"updatemovespeed")) {
    utility::callsharedfunc(#"player", #"updatemovespeed");
  }
}

function function_95338b0d45bd7965() {
  self.perkzombielegsspeedmod = undefined;
  common::function_d85a92c557ea5a52("perkZombieLegsSpeedMod");

  if(utility::issharedfuncdefined(#"player", #"updatemovespeed")) {
    utility::callsharedfunc(#"player", #"updatemovespeed");
  }
}