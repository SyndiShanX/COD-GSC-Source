/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_735b08cf01d9642a.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_heavy_melee_reduction;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_heavy_melee_reduction", &function_7ce5ce7c9672bb5c, &function_7eb80a42d6c2e2c1);
  }
}

function private function_7ce5ce7c9672bb5c() {
  assert(!callback::exists(#"hash_652eb614ba902b3d", &reducedamage), "<dev string:x24>");
  callback::add(#"hash_652eb614ba902b3d", &reducedamage);
  thread function_bbae7cc5c7bb5608();
}

function private function_7eb80a42d6c2e2c1() {
  assert(callback::exists(#"hash_652eb614ba902b3d", &reducedamage), "<dev string:x93>");
  callback::remove(#"hash_652eb614ba902b3d", &reducedamage);
}

function private function_bbae7cc5c7bb5608(params) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"weapon_change");

  while(true) {
    self waittill(#"hash_8119b2d67391dd7b");
    self.var_62a07281787ce4eb = 1;
    self waittill(#"melee_fired");
    self.var_62a07281787ce4eb = 0;
    waitframe();
  }
}

function private reducedamage(params) {
  if(self.var_62a07281787ce4eb) {
    damagereduction = level.perkbundles["specialty_heavy_melee_reduction"].var_31d545740413cae8;
    params.idamage *= damagereduction;
  }
}