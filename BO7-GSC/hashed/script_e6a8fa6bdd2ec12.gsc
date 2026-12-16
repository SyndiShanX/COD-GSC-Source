/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_e6a8fa6bdd2ec12.gsc
*********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace specialty_gas_move_speed_mod;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_gas_move_speed_mod", &function_d5cbeb2e85f362ae, &function_e12cb97e2c136149, []);
  }

  utility::registersharedfunc(#"hash_6175cbdaef362646", #"updatemovespeed", &function_a9e2a151b937eac5);
  level callback::add(#"hash_2fd481f23e5e677a", &function_164d80d9d20c637c);
  level callback::add(#"hash_6dd1d7b87f599c7c", &function_9e17c4f4d789faa0);
}

function function_d5cbeb2e85f362ae() {
  bundle = self.var_9842326056fd7207;
  self.var_edf0263f753f611f = 1;
  self.var_2062e7a6411a2067 = bundle.var_95fd65ba806b447a ?? 0.1;
  function_a9e2a151b937eac5();
}

function function_e12cb97e2c136149() {
  self.var_edf0263f753f611f = undefined;
  self.var_2062e7a6411a2067 = undefined;
  function_a9e2a151b937eac5();
}

function function_164d80d9d20c637c(params) {
  function_a9e2a151b937eac5(1);
}

function function_9e17c4f4d789faa0(params) {
  function_a9e2a151b937eac5(0);
}

function private function_a9e2a151b937eac5(ingas = isingas()) {
  if(self.var_edf0263f753f611f && ingas) {
    if(self.gasspeedmod != self.var_2062e7a6411a2067) {
      self.gasspeedmod = self.var_2062e7a6411a2067;

      if(!common::function_8ff835bf23198a0("gasSpeedPerkMod")) {
        common::function_ac4bf3256b2545e3("gasSpeedPerkMod", self.gasspeedmod);
        common::function_11a0a06c67c80f4d("gasSpeedPerkMod", 2);
      }

      weapons::updatemovespeedscale();
      self notify(#"hash_62689185a5d0db8d");
    }

    return;
  }

  if(self.gasspeedmod) {
    self.gasspeedmod = undefined;

    if(common::function_8ff835bf23198a0("gasSpeedMod")) {
      common::function_d85a92c557ea5a52("gasSpeedMod");
    }

    if(common::function_8ff835bf23198a0("gasSpeedPerkMod")) {
      common::function_d85a92c557ea5a52("gasSpeedPerkMod");
    }

    weapons::updatemovespeedscale();
    self notify(#"hash_4e6e3bf44481ea84");
  }
}

function private isingas() {
  return self.isincircle || self.var_a7d90dea0d5e6ba2;
}