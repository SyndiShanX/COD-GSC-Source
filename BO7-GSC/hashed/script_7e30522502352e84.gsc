/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7e30522502352e84.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\utility;

#namespace skill_health_upgrade;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"health_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"health_upgrade", #"hash_8b7b39470f2518c2", &function_d5a262fce3580c89);
  utility::registersharedfunc(#"health_upgrade", #"hash_4aa03f4559ac50a5", &function_c23d77c54e7eaa6);
}

function function_d5a262fce3580c89(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0) {
    maxhealth = int(var_337abaf6a67108d0.var_5f3bda984e1471bc);
    function_e92c91b235b5b3fd(maxhealth);
    return true;
  }

  return false;
}

function function_c23d77c54e7eaa6(var_337abaf6a67108d0) {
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
  self notify(#"hash_68dbe1016bd9b805");
  self endon(#"hash_68dbe1016bd9b805");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self waittill(#"juggernaut_removed");
  function_9a7033293736801b(maxhealth);
}