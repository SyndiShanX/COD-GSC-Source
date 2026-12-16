/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4046370003980477.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using scripts\common\ai\aitypes\zombie_loom_minion\zombie_loom_minion_web.gsc;
#using script_60cc31ea91d0ad55;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;

#namespace namespace_456e43ba4bdef145;

function function_7c1f29ee2fca907e() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &function_dd14cc754c869f3e);
}

function function_31eb7bc29d95f488() {
  namespace_56081b33e0a40eac::function_d9c6262c2bdb331c();
  self.var_dc5ece9232230a99 = squared(self.var_d6894f01a36b4ff3.var_8f2dbb63d0d0a2bd);
  self.var_4fc72c7bdd280673 = squared(self.var_d6894f01a36b4ff3.var_8f2dbb63d0d0a2bd + 100);
  thread namespace_a50d654301397324::wander_listener();
  thread function_28b232ff2e6b6094();
  thread function_2287feeea88325e5();
}

function private function_dd14cc754c869f3e(params) {
  var_4dd9c210b998e030 = function_565827781d82d7c1();

  record3dtext("<dev string:x24>" + var_4dd9c210b998e030, self.origin + (0, 0, 48), (1, 0, 0), "<dev string:x39>", self);
}

function private function_565827781d82d7c1() {
  animset = self.animsetname;

  if(!(isDefined(level.var_f03703868f9e8a4d[self.animsetname]) && isDefined(level.var_f03703868f9e8a4d[self.animsetname]))) {
    animset = self findoverridearchetype("default");
  }

  featurearray = [];
  alias = self function_805ca5e408d630c0(animset, "move_loop", featurearray, 1);
  self function_695b8e1b655c2796("move", alias);

  if(asm::asm_currentstatehasflag(self.asmname, "move")) {
    asm::asm_fireevent_internal(self.asmname, "loop_reroll_anim");
  }

  return alias;
}

function private function_28b232ff2e6b6094() {
  self notify(#"hash_a62bbde065538157");
  self endon(#"hash_a62bbde065538157");
  self endon(#"death");

  while(true) {
    if(isalive(self.enemy) && namespace_be61b1d1bea6369e::function_54a243df0782aab4(self.enemy, self.var_e66475cc61690441)) {
      if(!zombie_utils::function_5585d9e5cf0a0fa0("sprint_override")) {
        zombie_utils::function_a8ce00e0448cb6f0("sprint", "sprint_override", 40);
      }
    } else if(function_1a1a7a8d33b02d52(self.enemy)) {
      if(!zombie_utils::function_5585d9e5cf0a0fa0("sprint_override")) {
        zombie_utils::function_a8ce00e0448cb6f0("sprint", "sprint_override", 40);
      }
    } else if(zombie_utils::function_5585d9e5cf0a0fa0("sprint_override")) {
      zombie_utils::function_a8ce00e0448cb6f0(undefined, "sprint_override", 40);
    }

    wait 0.25;
  }
}

function private function_1a1a7a8d33b02d52(target) {
  if(isalive(self.enemy)) {
    dist_sqr = distancesquared(self.enemy.origin, self.origin);

    if(dist_sqr > self.var_4fc72c7bdd280673) {
      return true;
    } else if(dist_sqr > self.var_dc5ece9232230a99 && zombie_utils::function_5585d9e5cf0a0fa0("sprint_override")) {
      return true;
    }
  }

  return false;
}

function private function_2287feeea88325e5() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_ccc5484a293f1e28");
    zombie_utils::function_a8ce00e0448cb6f0("walk", "reposition_override", 21);
    self waittill(#"hash_1f9dfa4fe85ace39");
    zombie_utils::function_a8ce00e0448cb6f0(undefined, "reposition_override", 21);
  }
}