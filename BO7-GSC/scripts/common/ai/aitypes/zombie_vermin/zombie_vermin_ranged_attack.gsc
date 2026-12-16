/***********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_vermin\zombie_vermin_ranged_attack.gsc
***********************************************************************************/

#using script_6be5b69fb724fc48;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_4b78c126597f5a81;

function function_3a2616b882541ba7(aitypescriptbundle) {
  var_4b4d72d84afd1ebd = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(var_4b4d72d84afd1ebd)) {
    utility::add_fx("vermin_ranged_attack_impact_fx", var_4b4d72d84afd1ebd.var_12c1e32265d76612);
    utility::add_fx("vermin_ranged_attack_screen_fx", var_4b4d72d84afd1ebd.var_ff4cb74a4737da78);
  }
}

function function_a4cc770b66ca7fa0() {
  thread function_c1583b59d9b9ef64();
  self._blackboard.var_3c7d7ae944556d92 = int(self.var_d6894f01a36b4ff3.var_26c04115883926d8 * 1000);
  self._blackboard.var_3c5a84e9442f3bd8 = int(self.var_d6894f01a36b4ff3.var_26e35715885f9ef2 * 1000);
  self._blackboard.var_d751dec818290f98 = self.var_d6894f01a36b4ff3.var_9d909c03fc59c1b1;
  self.var_7f8ab9bb9f4957fc = &function_2408adb3cab0c16c;

  if(isDefined(self.var_2179456a894d66e)) {
    self function_786bb6aa1b76c7ee("wallCrawlRangedAttackRange", self.var_2179456a894d66e);
  }

  thread namespace_4e91c4ed2c0457c1::function_6f56bb1d7a6d6918();

  function_bb5644748108480b();
}

function function_971b44e0a13a73b8(target_ent) {
  self.var_acf8b972ccf4d256 = target_ent;
  namespace_4e91c4ed2c0457c1::function_8b1372bc3a2d158e();
}

function private function_c1583b59d9b9ef64() {
  self endon(#"death");

  while(true) {
    self waittill(#"ranged_attack_enemy_start");
    assert(!self._blackboard.var_99f794dc99944d15, "<dev string:x24>");
    function_971b44e0a13a73b8(self.enemy);
  }
}

function function_47b45e3466edfdf7() {
  return istrue(self._blackboard.zombieunreachableisattacking);
}

function private function_2408adb3cab0c16c(idamage, eattacker, objweapon, smeansofdeath, vpoint) {
  if(isDefined(eattacker.var_ed7e32b499cce4e0) && isDefined(eattacker.grenadeweapon) && objweapon == eattacker.grenadeweapon) {
    idamage = eattacker.var_ed7e32b499cce4e0;
  }

  return idamage;
}

function function_bb5644748108480b() {
  devgui::function_9082edeb5db93280("<dev string:x5a>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x72>", "<dev string:x87>", &function_a115d4e7397dd8f1, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_a115d4e7397dd8f1() {
  vermin = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x9c>");

  while(true) {
    if(!isalive(vermin)) {
      return;
    }

    if(isDefined(vermin.enemy) && !vermin._blackboard.zombieunreachableisattacking) {
      vermin function_971b44e0a13a73b8(vermin.enemy);
    }

    waitframe();
  }
}

# /