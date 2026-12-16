/****************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_vermin\zombie_vermin_emergence_spawning.gsc
****************************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm_bb;
#using scripts\common\ai\aitypes\zombie_vermin\zombie_vermin;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_9919cc6f8619e728;

function function_114652f806fd9dff() {
  callback::get_template(self.animsetname) callback::add("spawned_from_emergence", &function_bb3accdb1debf8e4);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_b8dd450d998338d4);
}

function function_1acbd612ba056ec7() {
  thread function_57e88199beeb1e0f();
  thread function_29e05703f3bbd119();
  thread function_3057f145bcb13007();
  thread function_25f1c62b7294999b();
}

function private function_57e88199beeb1e0f() {
  self endon(#"death");
  utility::function_32b24db3127bff40("emergence", "off");
  self waittill(#"spawned_from_emergence_through_death");
  utility::function_32b24db3127bff40("emergence", "disable_torso_and_legs");
  self waittill(#"add_leg_hitboxes");
  utility::function_32b24db3127bff40("emergence", "enable_legs");
  self waittill(#"add_body_hitbox");
  utility::function_32b24db3127bff40("emergence", "enable_torso");
}

function private function_29e05703f3bbd119() {
  self endon(#"death");
  self waittill(#"spawned_from_emergence_through_death");
  level notify(#"spawned_from_emergence_through_death", self);
  utility::waittill_any_timeout(4, "unlink_spawned_ai");
  self unlink();
}

function private function_3057f145bcb13007() {
  self endon(#"death");
  self waittill(#"spawned_from_emergence_through_death");
  zombie_utils::function_dfae6a5bd222c586(&function_568c10ce93809f4);
  val::set("emergence_spawning", "show_healthbar", 0);
  utility::waittill_any_timeout(4, "remove_husk_armor");
  zombie_utils::function_10c0c35c21e3ed9d(&function_568c10ce93809f4);
  val::reset("emergence_spawning", "show_healthbar");
}

function private function_568c10ce93809f4(params) {
  var_4663a86625125dc2 = 0.3;
  var_aca2eeba8716a72b = self.var_876c6234561db187 ?? var_4663a86625125dc2;
  return params.idamage * var_aca2eeba8716a72b;
}

function private function_25f1c62b7294999b() {
  self endon(#"death");
  self waittill(#"spawned_from_emergence_through_death");
  self.forceannihilate = 1;
  val::set_array("emergence_spawning", ["disallow_knockdown", "postpone_stun"], 1);
  val::set("emergence_spawning", "allow_brot", 0);
  self waittill(#"reached_ground_after_emergence_spawning");
  self.forceannihilate = 0;
  val::reset_all("emergence_spawning");
  asm_bb::bb_clearanimScripted();
}

function private function_bb3accdb1debf8e4(params) {
  if(isDefined(params.var_dc455978ffd98d95)) {
    var_36c2599380d5012b = params.var_dc455978ffd98d95["disciple_parent"];

    if(isDefined(var_36c2599380d5012b)) {
      [[var_36c2599380d5012b.var_b3e176999aae46d7]](var_36c2599380d5012b.disciple_parent, var_36c2599380d5012b.var_9ad7cc5d07653ebc);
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
  if(zombie_vermin::function_a3dd2b45bc71cd28(params.eattacker.currentprimaryweapon)) {
    namespace_659599414270bd0a::function_80623a2279a4d888();
  }
}