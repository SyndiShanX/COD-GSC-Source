/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_795364cb2dadee22.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;

#namespace specialty_supersprintreload;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_supersprintreload", undefined, undefined, []);
  }
}

function function_8c90221c6542cfae() {
  thread function_d5d2681ccc0dee46();
}

function function_d5d2681ccc0dee46() {
  self notify(#"hash_2e76f1a2e9ec4a7d");
  self endon(#"hash_2e76f1a2e9ec4a7d");
  self endon(#"death_or_disconnect");

  while(self issupersprinting() && self isreloading()) {
    if(isDefined(self.perks["specialty_gungho"])) {
      namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_gungho");
    }

    wait 0.5;
  }
}