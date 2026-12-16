/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_12c13822ade2c7b7.gsc
**********************************************/

#using script_540431b2a1470e90;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_542b7811a2d11014;

function function_866c3345b46d0129() {
  function_dc4f24a8939a634f();
}

function function_832c001e69ef9a55() {
  thread function_5a7a1311c29dde07();
  self._blackboard.var_3c7d7ae944556d92 = int(self.var_d6894f01a36b4ff3.var_26c04115883926d8 * 1000);
  self._blackboard.var_3c5a84e9442f3bd8 = int(self.var_d6894f01a36b4ff3.var_26e35715885f9ef2 * 1000);
  self._blackboard.var_d751dec818290f98 = self.var_d6894f01a36b4ff3.var_9d909c03fc59c1b1;
  self function_786bb6aa1b76c7ee("lavaTossRange", 500);
}

function function_331d785131b9a5d7(range) {
  self function_786bb6aa1b76c7ee("lavaTossRange", range);
}

function function_723c852530f4779b(cooldown) {
  self.var_7660525b821efd53 = cooldown;
}

function function_87492d9a03efc3e4(value, var_93d04200d1847d90) {
  self.var_e89cd6a4375bc9a8 = value;
  self function_786bb6aa1b76c7ee("lava_Toss_chain_happening", value);
  self.var_efdfeba89675c6e4 = var_93d04200d1847d90 ?? 3;
}

function function_c27e62fd83d783a0(var_aff6dbd249be7f2d) {
  assert(var_aff6dbd249be7f2d % 2 == 1, "<dev string:x24>");
  self.var_75140e18c00d9bea = var_aff6dbd249be7f2d;
}

function private function_5a7a1311c29dde07() {
  self endon(#"death");
  self.var_7660525b821efd53 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7660525b821efd53;
  self.var_725d32aa8bd06bf5 = gettime() + utility::function_4b74c15943231980(self.var_7660525b821efd53);
  self.var_e89cd6a4375bc9a8 = 0;
  self.var_a3f64e01ad31b283 = 0;
  function_c27e62fd83d783a0(1);
  function_87492d9a03efc3e4(0, 0);

  while(true) {
    msg = utility::waittill_any_return("ranged_attack_enemy_start", "armor_break_lava_toss");
    assert(!self._blackboard.var_99f794dc99944d15, "<dev string:x5e>");
    self.var_fa7eeb66d3adba54 = self.enemy;
    var_7e46bfe69c8b823d = msg == "armor_break_lava_toss";
    namespace_7a57a365d91f07dc::function_d517660e6fe7222a(var_7e46bfe69c8b823d);
  }
}

function function_9c80254bc36365b0(taskid, params) {
  if(self.var_e89cd6a4375bc9a8 && gettime() > self.var_725d32aa8bd06bf5) {
    if(!self getaiblackboarddynamic("lava_Toss_chain_happening")) {
      self function_786bb6aa1b76c7ee("lava_Toss_chain_happening", 1);
    }

    if(self.var_a3f64e01ad31b283 <= self.var_efdfeba89675c6e4) {
      self.var_a3f64e01ad31b283++;
      self._blackboard.var_8f2dbb63d0d0a2bd = -1;
      return anim.success;
    } else {
      self function_786bb6aa1b76c7ee("lava_Toss_chain_happening", 0);
      self.var_a3f64e01ad31b283 = 0;
      self.var_725d32aa8bd06bf5 = gettime() + utility::function_4b74c15943231980(self.var_7660525b821efd53);
    }
  } else {
    if(gettime() < self.var_725d32aa8bd06bf5) {
      return anim.failure;
    }

    if(isDefined(self.var_7660525b821efd53)) {
      self.var_725d32aa8bd06bf5 = gettime() + utility::function_4b74c15943231980(self.var_7660525b821efd53);
      self._blackboard.var_8f2dbb63d0d0a2bd = -1;
    }

    return anim.success;
  }

  return anim.failure;
}

function function_dc4f24a8939a634f() {
  devgui::function_9082edeb5db93280("<dev string:x94>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xac>", "<dev string:xbd>", &function_a8b7d8c9c0d03991, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xce>", "<dev string:xf2>", &function_93dcdb343a030b4b, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_a8b7d8c9c0d03991() {
  Triton = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x120>");

  while(true) {
    if(!isalive(Triton)) {
      return;
    }

    if(isDefined(Triton.enemy) && !Triton._blackboard.zombieunreachableisattacking) {
      self.var_fa7eeb66d3adba54 = Triton.enemy;
      Triton namespace_7a57a365d91f07dc::function_d517660e6fe7222a();
    }

    waitframe();
  }
}

function private function_93dcdb343a030b4b() {
  devgui::function_3f8a26ec96988e80("<dev string:x12e>", @ "hash_685e011fd4073669");
}

# /