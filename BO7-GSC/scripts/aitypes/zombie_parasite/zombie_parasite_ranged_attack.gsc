/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_parasite\zombie_parasite_ranged_attack.gsc
*****************************************************************************/

#using script_79289efe13773540;
#using script_7edf952f8921aa6b;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_81c11df4b43e4807;

function function_ef838b48185aceb4(aitypescriptbundle) {
  var_5aa57caf5f1a1879 = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(var_5aa57caf5f1a1879) && isDefined(var_5aa57caf5f1a1879.var_12c1e32265d76612)) {
    utility::add_fx("parasite_spit_attack_impact_fx", var_5aa57caf5f1a1879.var_12c1e32265d76612);
  }

  function_bb5644748108480b();
}

function function_1931621539de89ea() {
  thread function_c1583b59d9b9ef64();
  var_5aa57caf5f1a1879 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  assert(isDefined(var_5aa57caf5f1a1879));

  if(!isDefined(self.var_577dec43cf1caedf)) {
    self.var_577dec43cf1caedf = var_5aa57caf5f1a1879.var_3d123d088165ef00;
  }

  self function_786bb6aa1b76c7ee("spit_max_target_count", self.var_577dec43cf1caedf);

  if(var_5aa57caf5f1a1879.projectilespeedoverride > 0) {
    self.var_ec263f0a689ef1dd = var_5aa57caf5f1a1879.projectilespeedoverride;
  }

  self.var_fe9bb2f0c2468d9a = var_5aa57caf5f1a1879.spitattackmincooldown;
  self.var_95fe29c1ef1d5ac0 = var_5aa57caf5f1a1879.var_1d06b82a61bdb60b;
  self.var_d3a22902cf4978d5 = var_5aa57caf5f1a1879.var_757f9eb87c370364;
  self.var_7f8ab9bb9f4957fc = &function_2408adb3cab0c16c;
}

function function_971b44e0a13a73b8(target_ent) {
  self.var_acf8b972ccf4d256 = target_ent;
  namespace_75a5bbd3a938f9df::function_8b1372bc3a2d158e();
}

function private function_c1583b59d9b9ef64() {
  self endon(#"death");

  while(true) {
    var_a9da764ea9556786 = utility::waittill_any_return("ranged_attack_enemy_start", "ranged_attack_point_start");
    assert(!self._blackboard.var_99f794dc99944d15, "<dev string:x24>");
    function_971b44e0a13a73b8(var_a9da764ea9556786 == "ranged_attack_enemy_start" ? self.enemy : undefined);
  }
}

function private function_2408adb3cab0c16c(idamage, eattacker, objweapon, smeansofdeath, vpoint) {
  if(isDefined(eattacker.var_ed7e32b499cce4e0) && isDefined(eattacker.grenadeweapon) && objweapon == eattacker.grenadeweapon) {
    idamage = eattacker.var_ed7e32b499cce4e0;
  }

  return idamage;
}

function function_bb5644748108480b() {
  devgui::function_9082edeb5db93280("<dev string:x5a>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x74>", "<dev string:x89>", &function_a115d4e7397dd8f1, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_a115d4e7397dd8f1() {
  var_b0acb6c7968532a3 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x9e>");

  while(true) {
    if(!isalive(var_b0acb6c7968532a3)) {
      return;
    }

    if(isDefined(var_b0acb6c7968532a3.enemy) && !var_b0acb6c7968532a3._blackboard.var_65f32caa86b87a2) {
      var_b0acb6c7968532a3 function_971b44e0a13a73b8(var_b0acb6c7968532a3.enemy);
    }

    waitframe();
  }
}

# /