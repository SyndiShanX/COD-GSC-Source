/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7e33fdee38d8b2a4.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;

#namespace skill_health_upgrade;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"health_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"health_upgrade", #"hash_8b7b39470f2518c2", &function_d5a262fce3580c89);
  utility::registersharedfunc(#"health_upgrade", #"hash_4aa03f4559ac50a5", &function_c23d77c54e7eaa6);
}

function function_d5a262fce3580c89(rarity) {
  skillbundle = level.var_5ff959d4abc65644[#"health_upgrade"][rarity];

  if(skillbundle) {
    maxhealth = int(skillbundle.var_5f3bda984e1471bc);
    function_e92c91b235b5b3fd(maxhealth);
    self.var_cb31536c75322929 = #"health_upgrade";
    return true;
  }

  return false;
}

function function_c23d77c54e7eaa6(rarity) {
  maxhealth = int(getmatchrulesdata("commonOption", "maxHealth"));
  function_e92c91b235b5b3fd(maxhealth);
  return true;
}

function private function_e92c91b235b5b3fd(maxhealth) {
  if(self.isjuggernaut) {
    thread function_21340b55df9c9c72(maxhealth);
    return;
  }

  function_9a7033293736801b(maxhealth);
}

function private function_9a7033293736801b(maxhealth) {
  self.maxhealth = maxhealth;
  self.health = maxhealth;
  self.var_b541f8c69a34639d = maxhealth;
  self.laststandrevivehealth = maxhealth;
}

function private function_21340b55df9c9c72(maxhealth) {
  self notify("c8f698e59bd7352c");
  self endon("c8f698e59bd7352c");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self waittill(#"juggernaut_removed");
  function_9a7033293736801b(maxhealth);
}