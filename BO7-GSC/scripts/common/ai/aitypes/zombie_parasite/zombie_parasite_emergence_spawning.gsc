/********************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_parasite\zombie_parasite_emergence_spawning.gsc
********************************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm_bb;
#using scripts\common\ai\aitypes\zombie_parasite\zombie_parasite;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_f70a0710dd736472;

function function_22e6cae78206d7e9() {
  callback::get_template(self.animsetname) callback::add("spawned_from_emergence", &function_84c1d4b53752635a);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_b8dd450d998338d4);
}

function function_f4aed4aa574fef15() {
  thread function_e66678915b8a0505();
  thread function_29e05703f3bbd119();
  thread function_b67829b84e9545d7();
}

function private function_e66678915b8a0505() {
  self endon(#"death");
  self waittill(#"spawned_from_emergence_through_death");
  var_85abed5b69bba891 = [self.collide_with_ai, self.collide_with_ai_allies_smaller];
  self.collide_with_ai = 0;
  self.collide_with_ai_allies_smaller = 0;
  val::set_array("emergence_spawning", ["disallow_knockdown", "postpone_stun"], 1);
  val::set_array("emergence_spawning", ["allow_brot", "show_healthbar"], 0);
  self waittill(#"reached_air_after_emergence_spawning");
  self.collide_with_ai = var_85abed5b69bba891[0];
  self.collide_with_ai_allies_smaller = var_85abed5b69bba891[1];
  val::reset_all("emergence_spawning");
  asm_bb::bb_clearanimScripted();
}

function private function_29e05703f3bbd119() {
  self endon(#"death");
  self waittill(#"spawned_from_emergence_through_death");
  utility::waittill_any_timeout(4, "unlink_spawned_ai");
  self motionwarpcancel();
  self unlink();
}

function private function_b67829b84e9545d7() {
  self endon(#"death");
  self waittill(#"spawned_from_emergence_through_death");
  zombie_utils::function_dfae6a5bd222c586(&function_568c10ce93809f4);
  utility::waittill_any_timeout(4, "remove_husk_armor");
  zombie_utils::function_10c0c35c21e3ed9d(&function_568c10ce93809f4);
}

function private function_568c10ce93809f4(params) {
  var_f26f94ad67acaf1a = 0.3;
  var_aca2eeba8716a72b = self.var_876c6234561db187 ?? var_f26f94ad67acaf1a;
  return params.idamage * var_aca2eeba8716a72b;
}

function private function_84c1d4b53752635a(params) {
  if(isDefined(params.var_dc455978ffd98d95)) {
    var_36c2599380d5012b = params.var_dc455978ffd98d95["disciple_parent"];

    if(isDefined(var_36c2599380d5012b)) {
      self[[var_36c2599380d5012b.var_b3e176999aae46d7]](var_36c2599380d5012b.disciple_parent, var_36c2599380d5012b.var_9ad7cc5d07653ebc);
    }

    var_5bf1eeee12873499 = params.var_dc455978ffd98d95["force_consecutive_spawn"];

    if(isDefined(var_5bf1eeee12873499)) {
      if(!isDefined(var_5bf1eeee12873499.var_704873fd9437ee43)) {
        var_5bf1eeee12873499.var_704873fd9437ee43 = spawnStruct();
      }

      self[[var_5bf1eeee12873499.var_f1dfa51eaf014533]](var_5bf1eeee12873499.var_704873fd9437ee43);
    }
  }
}

function private function_b8dd450d998338d4(params) {
  if(isDefined(self.evolution.host)) {
    callback::callback("spawned_from_emergence", self.evolution);
  }

  if(zombie_parasite::function_a3dd2b45bc71cd28(params.eattacker.currentprimaryweapon)) {
    namespace_659599414270bd0a::function_80623a2279a4d888();
  }
}