/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_227e30d9789ca7ef.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\playerhealth;

#namespace namespace_c94b4617f71b263f;

function autoexec main() {
  level callback::add(#"register_perk", &perk_register);
}

function perk_register(params) {
  bundle = level.perkbundles["specialty_m_mod"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_m_mod", &perk_set, &perk_unset, ["specialty_fastermelee", "specialty_melee_without_swap"]);
  }
}

function perk_set() {
  thread function_585b5d86632f183b();
}

function perk_unset() {
  self notify(#"hash_57b69f44fdb975cf");
}

function private function_585b5d86632f183b() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_57b69f44fdb975cf");

  while(true) {
    self waittill(#"melee_fired");
    playerhealth::forcehealthregen(self, 1);
  }
}