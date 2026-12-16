/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_62e7adba38537fff.gsc
**********************************************/

#using script_30a9571ffe15fb54;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_72eb1633df16ba18;

function function_ad0f6ba5cb0ba286(aitypescriptbundle) {
  var_4b4d72d84afd1ebd = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(var_4b4d72d84afd1ebd)) {
    utility::add_fx("loom_minion_ranged_attack_impact_fx", var_4b4d72d84afd1ebd.var_12c1e32265d76612);
    utility::add_fx("loom_minion_ranged_attack_screen_fx", var_4b4d72d84afd1ebd.var_ff4cb74a4737da78);
  }
}

function function_881c914a4f3b43ab() {
  callback::get_template(self.animsetname) callback::add("out_playable_space", &function_7bc0da1e96600b73);
  callback::get_template(self.animsetname) callback::add("in_playable_space", &function_5145724237dbaba0);
}

function function_54d7c8a5221fbb73() {
  thread function_c1583b59d9b9ef64();
  self._blackboard.var_3c7d7ae944556d92 = int(self.var_d6894f01a36b4ff3.var_26c04115883926d8 * 1000);
  self._blackboard.var_3c5a84e9442f3bd8 = int(self.var_d6894f01a36b4ff3.var_26e35715885f9ef2 * 1000);
  self._blackboard.var_d751dec818290f98 = self.var_d6894f01a36b4ff3.var_9d909c03fc59c1b1;
  self.var_7f8ab9bb9f4957fc = &function_2408adb3cab0c16c;
  self.var_697845a75531a531 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_697845a75531a531;
  self.var_77b43222d017d38a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_77b43222d017d38a;
  self.var_a4ce25555468ce2f = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a4ce25555468ce2f;
  self.var_554143a73ca3a67d = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_554143a73ca3a67d;
  self.var_4f5bcdc39e31d440 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4f5bcdc39e31d440;
  self.var_440882cde5a176f6 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_440882cde5a176f6;

  if(!isDefined(self.var_577dec43cf1caedf)) {
    self.var_577dec43cf1caedf = 1;
  }

  self function_786bb6aa1b76c7ee("web_projectile_max_target_count", self.var_577dec43cf1caedf);
  self function_786bb6aa1b76c7ee("preferred_ranged_attack_dist", self.var_d6894f01a36b4ff3.var_8f2dbb63d0d0a2bd);
  thread namespace_67309db3d9145ae0::function_6f56bb1d7a6d6918();

  function_bb5644748108480b();
}

function function_971b44e0a13a73b8(target_ent) {
  self.var_acf8b972ccf4d256 = target_ent;
  namespace_67309db3d9145ae0::function_8b1372bc3a2d158e();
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

function private function_7bc0da1e96600b73(params) {
  function_1013ad161dba67f5(0);
  val::set("out_playable_space", "script_pushable_by_ai", 0);
}

function private function_5145724237dbaba0(params) {
  function_1013ad161dba67f5(1);
  val::reset("out_playable_space", "script_pushable_by_ai");
}

function private function_1013ad161dba67f5(var_f1fbc291f2430b1e) {
  if(var_f1fbc291f2430b1e && !self.var_66f3cbed3259b86f) {
    self function_f2df0257c63f229("disable_ranged_attack");
    return;
  }

  self function_786bb6aa1b76c7ee("disable_ranged_attack", 1);
}

function private function_2408adb3cab0c16c(idamage, eattacker, objweapon, smeansofdeath, vpoint) {
  if(isDefined(eattacker.var_ed7e32b499cce4e0) && isDefined(eattacker.grenadeweapon) && objweapon == eattacker.grenadeweapon) {
    idamage = eattacker.var_ed7e32b499cce4e0;
  }

  return idamage;
}

function function_bb5644748108480b() {
  devgui::function_9082edeb5db93280("<dev string:x5a>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x77>", "<dev string:x8c>", &function_a115d4e7397dd8f1, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_a115d4e7397dd8f1() {
  var_a3ed80b9e18ed9ae = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xa1>");

  while(true) {
    if(!isalive(var_a3ed80b9e18ed9ae)) {
      return;
    }

    if(isDefined(var_a3ed80b9e18ed9ae.enemy) && !var_a3ed80b9e18ed9ae._blackboard.zombieunreachableisattacking) {
      var_a3ed80b9e18ed9ae function_971b44e0a13a73b8(var_a3ed80b9e18ed9ae.enemy);
    }

    waitframe();
  }
}

# /