/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3ee44437c3e0afca.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\utility\perk;
#using scripts\mp\weapons;

#namespace skill_longer_tac_sprint;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"longer_tac_sprint", &init);
}

function private init() {
  utility::registersharedfunc(#"longer_tac_sprint", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"longer_tac_sprint", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_639ed4b838038c2e) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"longer_tac_sprint"][var_639ed4b838038c2e];
  perk::giveperk("specialty_skill_longer_tac_sprint");
  self setclientomnvar("skill_longer_tac_sprint_perk_tier", var_639ed4b838038c2e);

  if(var_337abaf6a67108d0.var_a9a1830d37226982) {
    perk::giveperk("specialty_supersprintreload");
  }

  var_8c11ac947531381d = var_337abaf6a67108d0.var_673b1af5260099b8;

  if(var_8c11ac947531381d) {
    self.var_cb802b0fca5fd7df = 1;
    thread function_12a1d5b3fce5f4b8(var_8c11ac947531381d);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  if(isDefined(self.perks["specialty_skill_longer_tac_sprint"])) {
    perk::removeperk("specialty_skill_longer_tac_sprint");
  }

  self setclientomnvar("skill_longer_tac_sprint_perk_tier", 0);

  if(isDefined(self.perks["specialty_supersprintreload"])) {
    perk::removeperk("specialty_supersprintreload");
  }

  if(self.var_cb802b0fca5fd7df) {
    function_d0f82a7dd2637b82();
    self.var_cb802b0fca5fd7df = undefined;
  }
}

function private function_12a1d5b3fce5f4b8(var_8c11ac947531381d) {
  self endon(#"hash_d3522faf6456d884");

  while(true) {
    self waittill(#"reload_start");

    if(self issupersprinting()) {
      var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

      if(var_6b3038b8c446034e) {
        common::function_983eeeeb432f3d8("skill_longer_tac_sprint", undefined, undefined, undefined, var_8c11ac947531381d);
      } else {
        weapons::addextramovespeed("skill_longer_tac_sprint", var_8c11ac947531381d);
      }

      weapons::updatemovespeedscale();
      utility::waittill_any("reload", "weapon_change");

      if(var_6b3038b8c446034e) {
        common::function_d85a92c557ea5a52("skill_longer_tac_sprint");
      } else {
        weapons::removeextramovespeed("skill_longer_tac_sprint");
      }

      weapons::updatemovespeedscale();
    }

    waitframe();
  }
}

function private function_d0f82a7dd2637b82() {
  self notify(#"hash_d3522faf6456d884");
  var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

  if(var_6b3038b8c446034e) {
    if(common::function_8ff835bf23198a0("skill_longer_tac_sprint")) {
      common::function_d85a92c557ea5a52("skill_longer_tac_sprint");
    }
  } else if(weapons::function_67041fa03f87323c("skill_longer_tac_sprint")) {
    weapons::removeextramovespeed("skill_longer_tac_sprint");
  }

  weapons::updatemovespeedscale();
}