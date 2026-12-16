/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_201a5a70dae7aa81.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using script_734dce84c468439b;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_2accb5c9bda4567;

function private autoexec __init__system__() {
  system::register(#"hash_fa6a57f59199f804", undefined, &function_4efeee4ba5ce644, undefined);
}

function function_4efeee4ba5ce644() {
  level thread function_abaedc05033fa50b();
}

function function_abaedc05033fa50b() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"reduced_weapon_damage", &function_254a5313eddb69e7, &function_ede919290c9fbf22);
}

function function_254a5313eddb69e7() {
  level utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_ed5070f64e2e51b6);
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_ede919290c9fbf22() {
  level utility::clearsharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2");
  wait 1;

  iprintlnbold("<dev string:x59>");
}

function private function_ed5070f64e2e51b6(dmg_struct) {
  idamage = dmg_struct.idamage;

  if(weapon::isprimaryweapon(dmg_struct.sweapon)) {
    idamage = int(idamage * 0.5);
  }

  return idamage;
}