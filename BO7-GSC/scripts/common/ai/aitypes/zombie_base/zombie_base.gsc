/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_base\zombie_base.gsc
*****************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_1e201f103b99a7a8;
#using scripts\common\ai\aitypes\shared\zombie\zombie_liveragdoll.gsc;
#using script_4d74c7d12528d777;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_ranged_attack.gsc;
#using script_791efa6e26314cd5;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace zombie_base;

function precache(classname, aitypescriptbundle) {
  namespace_b76ff2659823e89d::function_9f251652627db524(aitypescriptbundle);
}

function private function_cfbb84b3d7bc65b8(params) {
  profilestart();
  zombie_base_audio::function_505df9a98fba7e16();
  namespace_59d162d3a6f6ebb::function_985eec90f99a687b();
  zombie_melee::function_7919d25c0559f49a();
  namespace_389e826a90ff578a::function_5424383cc2c5d969();
  namespace_b76ff2659823e89d::function_265b64fdb9da664e();
  callback::get_template(self.animsetname) callback::add("on_turned", &function_fd7643c56d126ffd);
  callback::get_template(self.animsetname) callback::add("on_brainrot_end", &function_4825acc21bc395f5);
  callback::get_template(self.animsetname) callback::add("shocked", &function_ce4fe5b7b95b73f6);
  callback::get_template(self.animsetname) callback::add("shocked_end", &function_f8cbef2738adcd18);
  callback::get_template(self.animsetname) callback::add("poisoned", &function_91e753b101229a2);
  callback::get_template(self.animsetname) callback::add("poisoned_end", &function_8c2a60ae74d8ce34);
  callback::get_template(self.animsetname) callback::add("wraith_burned", &function_9a92f215ba32b261);
  callback::get_template(self.animsetname) callback::add("wraith_burned_end", &function_c9afe0de75edf987);
  callback::get_template(self.animsetname) callback::add("burned", &function_2080c9a8a657bc17);
  callback::get_template(self.animsetname) callback::add("burned_end", &function_ef6cb4c9a207699d);
  callback::get_template(self.animsetname) callback::add("napalm_burned", &function_2b8879e19ccaeef3);
  callback::get_template(self.animsetname) callback::add("napalm_burned_thermite", &function_aa4be0297708a8fa);
  callback::get_template(self.animsetname) callback::add("napalm_burned_end", &function_8b959aabb4069e99);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_is_crawling_changed", &function_7ec194cbceaf9c99);

  namespace_b76ff2659823e89d::function_492d2dc824a8cf41();

  profilestop();
}

function function_5e925bf657d963a(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  callback::add("on_first_ai_init", &function_cfbb84b3d7bc65b8);
  zombie_melee::function_2cc3729a3cdeadbf("walk", 100);
  zombie_melee::function_2cc3729a3cdeadbf("run", 120);
  self.notetrackposecrawlfunc = &function_7186be5cf87ef975;
  self.notetrackposestandfunc = &function_cc06873f393aa09e;
  self.var_21c11d8e9e1fb544 = &function_4459aff437da9adc;
  self.var_8ec107c571aa0b8d = &function_3ce47ab9321777a3;
  self enabletraversals(1, "zombie", "zombie_base", "climb");
  zombie_melee::function_81d434ad7966b6f4();
  zombie_base_audio::function_7d3f19c8327a48d0();
  namespace_96f746e657c877bf::function_db81cd93849689a8();
  namespace_b76ff2659823e89d::function_575a0f644a9c7498();
  namespace_59d162d3a6f6ebb::function_578cd83f268c0cc3();

  if(self._blackboard.var_a7ac06c0829177ee) {
    namespace_389e826a90ff578a::function_de7926672c25ab95();
  }

  thread initscriptable();
  return anim.success;
}

function initscriptable() {
  self endon(#"death");
  self.fn_toggle_eye_glow = &function_a9ece37f18a4a257;
  utility::flag_wait("scriptables_ready");
  waitframe();

  if(self isscriptable()) {
    if(!utility::ent_flag_exist("toggle_eye_glow") || utility::ent_flag("toggle_eye_glow")) {
      if(utility::function_9f2c41c1dcc8c94("base", "base_off")) {
        utility::function_32b24db3127bff40("base", "base_on");
      }
    }
  }
}

function private function_7967b606bd03ebf0(params) {
  body = zombie_utils::function_4e99fb1239980783(params);

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("base", "base_off");
  }

  if(isDefined(body)) {
    body utility::function_32b24db3127bff40("base", "base_off");

    if(utility::ent_flag("dark_aether_bubble")) {
      body utility::function_32b24db3127bff40("dark_aether_field_bubble", "dissolve");
      body thread function_e5af2c7270ada1f();
    }

    if(utility::ent_flag("burned")) {
      body utility::function_32b24db3127bff40("burned", "burned_on");
      body thread function_fc12a24729ef4e67();
    } else if(utility::ent_flag("napalm_burned")) {
      body utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
      body thread function_a67c6606a684a2dd();
    } else if(utility::ent_flag("locust_ww_burned")) {
      body utility::function_32b24db3127bff40("burned_locust_ww", "burned_dead");
    } else if(utility::ent_flag("locust_ww_burned_pap")) {
      body utility::function_32b24db3127bff40("burned_locust_ww_pap", "burned_dead");
    } else if(utility::ent_flag("frost_killed")) {
      body utility::function_32b24db3127bff40("cryofreeze", "cryofreeze_dead");
      body thread function_5b40e89eaf051664();
    } else if(utility::ent_flag("dissolve")) {
      body utility::function_32b24db3127bff40("reveal_death_blue_glow", "reveal_death_blue_glow");
    } else if(utility::ent_flag("plasma_death_pap")) {
      body utility::function_32b24db3127bff40("reveal_death_red", "reveal_death_red");
    } else if(utility::ent_flag("dissolve_purple")) {
      body utility::function_32b24db3127bff40("reveal_death_purple", "reveal_death_purple");
    } else if(utility::ent_flag("weap_mangler_killed")) {
      body utility::function_32b24db3127bff40("weap_mangler_killed", "vfx_on");
    } else if(utility::ent_flag("keep_trap_effect")) {
      body utility::function_32b24db3127bff40("keep_trap_effect", "burned_on");
    } else if(utility::ent_flag("glow_fade_away")) {
      body utility::function_32b24db3127bff40("glow_fade_away", "on");
      body utility::function_32b24db3127bff40("reveal_death_blue_glow", "reveal_death_blue_glow");
    } else if(utility::ent_flag("glow_fade_away_pap")) {
      body utility::function_32b24db3127bff40("glow_fade_away_pap", "on");
      body utility::function_32b24db3127bff40("reveal_death_red_glow", "reveal_death_red_glow");
    } else if(utility::ent_flag("dissolve_blue_burn")) {
      body utility::function_32b24db3127bff40("reveal_death_blue_burn", "reveal_on");
    }

    body thread function_2fc1cf17b407060();
  }
}

function private function_fc12a24729ef4e67() {
  self endon(#"hash_11f59b57b3cf7b4f");
  wait 3;
  utility::function_7c10ea82c1e305b8("burned", "burned_off");
  var_80f3576404b5eba0 = 0;
  var_80f3576404b5eba0 = utility::function_7c10ea82c1e305b8("burned", "burned_dead");

  if(var_80f3576404b5eba0) {
    return;
  }

  utility::function_7c10ea82c1e305b8("burned", "burned_dead");
  wait 3;
  utility::function_7c10ea82c1e305b8("burned", "burned_off");
}

function private function_a67c6606a684a2dd() {
  self endon(#"hash_11f59b57b3cf7b4f");
  wait 3.7;
  var_80f3576404b5eba0 = utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_dead");

  if(var_80f3576404b5eba0) {
    return;
  }

  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_end");
  wait 3;
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}

function private function_5b40e89eaf051664() {
  self endon(#"hash_11f59b57b3cf7b4f");
  wait 5;
  utility::function_7c10ea82c1e305b8("cryofreeze", "cryofreeze_off");
}

function private function_e5af2c7270ada1f() {
  self endon(#"hash_11f59b57b3cf7b4f");
  wait 3;
  utility::function_32b24db3127bff40("dark_aether_field_bubble", "dark_aether_field_bubble_off");
}

function private function_ce4fe5b7b95b73f6(var_e413418973ad5ea2) {
  utility::function_32b24db3127bff40("shocked", "shocked_on");
}

function private function_f8cbef2738adcd18(var_e413418973ad5ea2) {
  utility::function_7c10ea82c1e305b8("shocked", "shocked_off");
}

function private function_91e753b101229a2(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("poisoned", "poisoned_on");
}

function private function_8c2a60ae74d8ce34(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("poisoned");
  utility::function_7c10ea82c1e305b8("poisoned", "poisoned_off");
}

function private function_9a92f215ba32b261(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("wraith_burned", "wraith_burned_on");
}

function private function_c9afe0de75edf987(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("wraith_burned");
  utility::function_7c10ea82c1e305b8("wraith_burned", "wraith_burned_off");
}

function private function_2080c9a8a657bc17(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_32b24db3127bff40("burned" + var_7dddc60e0205506b, "burned_on");
}

function private function_ef6cb4c9a207699d(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_7c10ea82c1e305b8("burned" + var_7dddc60e0205506b, "burned_off");
}

function private function_2b8879e19ccaeef3(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
}

function private function_aa4be0297708a8fa(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on_thermite");
}

function private function_8b959aabb4069e99(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("napalm_burned");
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}

function private function_fd7643c56d126ffd(var_75e7c1be4fd022be) {
  zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "turned", 26);

  if(self getscriptablehaspart("base")) {
    if(!isDefined(self.var_ea9548b6bb86b49)) {
      self.var_ea9548b6bb86b49 = self getscriptablepartstate("base");
    }
  }

  utility::function_32b24db3127bff40("base", "base_off");
  part = var_75e7c1be4fd022be.var_ddaa08dd17f1cf5c.part ?? "brainrot";
  state = var_75e7c1be4fd022be.var_ddaa08dd17f1cf5c.state ?? "brainrot_on";
  utility::function_32b24db3127bff40(part, state);
}

function private function_4825acc21bc395f5(params) {
  if(isDefined(self.var_ea9548b6bb86b49)) {
    utility::function_32b24db3127bff40("base", self.var_ea9548b6bb86b49);
    self.var_ea9548b6bb86b49 = undefined;
  }
}

function function_3ce47ab9321777a3() {
  if(namespace_b76ff2659823e89d::is_crawling()) {
    return false;
  }

  if(namespace_b76ff2659823e89d::function_b8493889d87295a1()) {
    return false;
  }

  return true;
}

function private function_2fc1cf17b407060() {
  level endon(#"game_ended");
  self waittill(#"hash_11f59b57b3cf7b4f", position);

  if(isDefined(position)) {}
}

function private function_7ec194cbceaf9c99(params) {
  self._blackboard.var_cedd501bdb70cc3f = 65;
  self.var_f417c9b84e331083 = undefined;
}

function function_7186be5cf87ef975() {
  self._blackboard.var_6391b373c0f57a6d = 1;
}

function function_cc06873f393aa09e() {
  self._blackboard.var_6391b373c0f57a6d = 0;
}

function function_4459aff437da9adc() {
  namespace_2b061fdb82f4aba::function_6273f9e3a020d096(self.origin);
}

function function_a9ece37f18a4a257() {
  state = utility::ent_flag("toggle_eye_glow") && !namespace_b76ff2659823e89d::function_b8493889d87295a1() ? "base_on" : "base_off";
  utility::function_32b24db3127bff40("base", state);
}