/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_48fcd7481ff5e6a0.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\weapons;

#namespace skill_last_stand_fighter;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"last_stand_fighter", &init);
}

function init() {
  utility::registersharedfunc(#"last_stand_fighter", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"last_stand_fighter", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_e322fc154989637a, "<dev string:x24>");
  self.var_6548468bdfcab076 = {
    #bundle: var_337abaf6a67108d0
  };
  thread function_70e1b0813e7c8932(var_337abaf6a67108d0);
  return true;
}

function private function_70e1b0813e7c8932(bundle) {
  self endon(#"hash_6c910ddfc6e77f6a");

  while(true) {
    self waittill(#"last_stand_enter");
    thread function_cf46f312587658ee(bundle);
    var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

    if(var_6b3038b8c446034e) {
      common::function_ac4bf3256b2545e3("skill_last_stand_fighter", bundle.var_e322fc154989637a);
    } else {
      weapons::addextramovespeed("skill_last_stand_fighter", bundle.var_e322fc154989637a);
    }

    weapons::updatemovespeedscale();
    utility::waittill_any("last_stand_revived", "last_stand_exit", "last_stand_finished");
    function_ea44c2a369e2db11();
    waitframe();
  }
}

function private function_cf46f312587658ee(bundle) {
  self endon(#"disconnect");
  self waittill(#"weapon_change");
  wait level.var_4815c4eaafd6d12c;
  var_1812013781f09fbf = self getcurrentweapon();
  var_5d0c831b13e279b6 = self getweaponammostock(var_1812013781f09fbf);
  self setweaponammostock(var_1812013781f09fbf, var_5d0c831b13e279b6 + bundle.var_e0b430670a491876);
  var_947bbc94607a0336 = item_weapon::function_92b8514cdacab7f9(var_1812013781f09fbf);
  var_4aa2581a962d6787 = var_947bbc94607a0336.rarity;
  rarity = bundle.var_6b0ab01089cb1b83 ?? 0;

  if(var_4aa2581a962d6787 < rarity) {
    item_weapon::function_40e1cbd0e1f47d1a(var_1812013781f09fbf, rarity);
    utility::waittill_any("last_stand_exit", "last_stand_finished", "last_stand_revived");

    if(!isalive(self)) {
      self waittill(#"end_respawn");
    }

    item_weapon::function_40e1cbd0e1f47d1a(var_1812013781f09fbf, var_4aa2581a962d6787);
  }
}

function private function_ea44c2a369e2db11() {
  var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

  if(var_6b3038b8c446034e) {
    if(common::function_8ff835bf23198a0("skill_last_stand_fighter")) {
      common::function_d85a92c557ea5a52("skill_last_stand_fighter");
    }
  } else if(weapons::function_67041fa03f87323c("skill_last_stand_fighter")) {
    weapons::removeextramovespeed("skill_last_stand_fighter");
  }

  weapons::updatemovespeedscale();
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_6c910ddfc6e77f6a");
  function_ea44c2a369e2db11();
  self.var_6548468bdfcab076 = undefined;
}