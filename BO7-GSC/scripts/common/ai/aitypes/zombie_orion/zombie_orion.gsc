/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_orion\zombie_orion.gsc
*******************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_projectile_attack.gsc;
#using script_16ea1b94f0f381b3;
#using script_19a8f6f5754115cf;
#using script_2cd07641bf71242a;
#using script_560d962e39114107;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\common\ai\aitypes\zombie_orion\zombie_orion_metabones;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_orion;

function precache(classname, aitypescriptbundle) {
  namespace_9de97735f5f4d7e7::precache(aitypescriptbundle);
  namespace_a3f060681cdc8803::precache(aitypescriptbundle);
  utility::add_fx("orion_weapon_dissolve_fx", "vfx_sat_gameplay_zm_ai_karkinos_trident_dst");
}

function private function_caae7d151750f60e(params) {
  zombie_melee::function_7919d25c0559f49a();
  namespace_9de97735f5f4d7e7::function_dac9152f7581d586();
  namespace_a3f060681cdc8803::function_dac9152f7581d586();
  namespace_ee23fb5df1b9993::function_2c3f6be64e59326();
  callback::get_template(self.animsetname) callback::add("pre_killed_body_cloned", &function_680728c211524b7a);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_fd7643c56d126ffd);
  callback::get_template(self.animsetname) callback::add("on_brainrot_end", &function_16751232a9e10970);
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
  callback::get_template(self.animsetname) callback::add(#"long_teleport", &function_aa62e405eca3c0f5);
  callback::get_template(self.animsetname) callback::add(#"hash_87f46f8c460bcb41", &function_fc3061f284ef097a);
  callback::get_template(self.animsetname) callback::add(#"traverse_teleport_anim_start", &function_a9fcd058fbc2fe5b);
  callback::get_template(self.animsetname) callback::add(#"hash_8c60cf7ff3361ec3", &function_c5607a00bfd97ebe);
  callback::get_template(self.animsetname) callback::add(#"hash_36e302e7fb41a8ea", &function_43cf23ab021b25b1);
  callback::get_template(self.animsetname) callback::add(#"hash_b267275f0fdee1e9", &function_7f7a815d3e454aea);
}

function function_4692ae2e620caedb(taskid) {
  assert(isDefined(self.zombieaisetting));
  val::set("spawn_reveal", "show_healthbar", 0);
  val::set("spawn_reveal", "damage", 0);
  val::set("spawn_reveal", "death", 0);
  val::set("spawn_reveal", "disallow_knockdown", 1);
  val::set("spawn_reveal", "disallow_stun", 1);
  val::set("spawn_reveal", "stunned", 0);
  val::set("spawn_reveal", "pain", 0);
  val::set("spawn_reveal", "special_pain", 0);
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  callback::add("on_first_ai_init", &function_caae7d151750f60e);
  thread function_a071100741971776();
  thread spawn_anim();
  zombie_melee::function_81d434ad7966b6f4();
  namespace_9de97735f5f4d7e7::init();
  namespace_a3f060681cdc8803::init();
  namespace_ee23fb5df1b9993::function_98281eb29cfdcda0();
  self.var_8f42fb436afef718 = &namespace_1a55dd543f5bbf43::function_f91a43bc37888ed3;
  self.var_b8a25dd1082321c8 = 70;
  return anim.success;
}

function private function_a071100741971776() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");
  zombie_orion_metabones::init();
  thread spawn_reveal();
  namespace_ee23fb5df1b9993::function_cddf28584bd7f1ed();
}

function private spawn_anim() {
  self endon(#"death");
  waitframe();

  if(!self.spawn_fast && utility::callsharedfunc(#"ai", #"hash_eeabeb442ca0054", "spawn")) {
    thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("spawn", "spawn", undefined, undefined, "spawn_animating");
  }
}

function private spawn_reveal() {
  self notify(#"hash_9cdf3270a0c017d1");
  self endon(#"hash_9cdf3270a0c017d1");
  self endon(#"death");
  self clearpath();
  self setbtgoalstationary(0);
  self function_786bb6aa1b76c7ee("in_spawn_reveal", 1);

  if(!self.var_1c0e0c6ae48aa459) {
    if(self.spawn_fast) {
      utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal_fast");
    } else {
      utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal");
    }
  } else {
    utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal_audio_only");
  }

  if(utility::ent_flag("stealth_enabled")) {
    self.stealth_enabled = 0;
  }

  println("<dev string:x24>" + self.subclass + "<dev string:x45>" + self getentitynumber() + "<dev string:x51>" + self.origin + "<dev string:x67>");
  wait self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_22bba71bf2a15d46;
  self attach(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.weaponmodel, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e61c743d6f896e1d);
  self function_70576dbab4f88e19("orion_weapon_type", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_696a31606b221a2e);
  var_ccff365714afac79 = self.spawn_fast ? 0.6 : 2;
  wait var_ccff365714afac79 - self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_22bba71bf2a15d46;
  self function_f2df0257c63f229("in_spawn_reveal");
  utility::function_32b24db3127bff40("spawn_reveal", "off");

  if(utility::ent_flag("stealth_enabled")) {
    self.stealth_enabled = 1;
  }

  println("<dev string:x69>" + self.subclass + "<dev string:x45>" + self getentitynumber() + "<dev string:x51>" + self.origin + "<dev string:x67>");
  val::reset_all("spawn_reveal");
}

function private function_aa62e405eca3c0f5(params) {
  self setscriptablepartstate("spawn_reveal", "spawn_reveal_traverse_teleport", 1);
}

function private function_680728c211524b7a(params) {
  zombie_orion_metabones::function_191928f14890135c(1);
}

function private function_df2050ee6102e780(delay) {
  self endon(#"death");
  wait delay;

  if(isDefined(self)) {
    fx_origin = self gettagorigin("tag_origin");
    var_577a467b53726b45 = self gettagangles("tag_origin");
    fx_forward = anglesToForward(var_577a467b53726b45);
    fx_up = anglestoup(var_577a467b53726b45);
    playFX(utility::getfx("orion_weapon_dissolve_fx"), fx_origin, fx_forward, fx_up);
    self delete();
  }
}

function private function_7967b606bd03ebf0(params) {
  if(params.objweapon.ismelee && isPlayer(params.eattacker) && self && self getaiblackboarddynamic("is_lightning_charged") == 1) {
    params.eattacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_9ad349ba2b1cd705");
  }

  body = zombie_utils::function_4e99fb1239980783(params);

  if(body) {
    foreach(part, state in self.var_ee4496185273b139) {
      body setscriptablepartstate(part, state);
    }

    body utility::function_7c10ea82c1e305b8("base", "base_off");
    body utility::function_7c10ea82c1e305b8("death", "dead");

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
    }

    wait 5;

    if(body) {
      body delete();
    }
  }
}

function private function_e5af2c7270ada1f() {
  self endon(#"hash_11f59b57b3cf7b4f");
  wait 3;
  utility::function_32b24db3127bff40("dark_aether_field_bubble", "dark_aether_field_bubble_off");
}

function private function_5b40e89eaf051664() {
  self endon(#"hash_11f59b57b3cf7b4f");
  wait 4;
  utility::function_32b24db3127bff40("cryofreeze", "cryofreeze_off");
}

function private function_fc12a24729ef4e67() {
  self endon(#"hash_11f59b57b3cf7b4f");
  wait 3;
  utility::function_7c10ea82c1e305b8("burned", "burned_off");
}

function private function_a67c6606a684a2dd() {
  self endon(#"hash_11f59b57b3cf7b4f");
  wait 3;
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}

function private function_fc3061f284ef097a(params) {
  mover = params.mover;

  if(isDefined(self.var_41a3841fc2dd4012)) {
    self.var_41a3841fc2dd4012 utility::scriptable_setparententity(mover);
  }
}

function private function_a9fcd058fbc2fe5b(params) {
  val::set("traverse_teleport", "damage", 0);
  val::set("traverse_teleport", "disallow_knockdown", 1);
  val::set("traverse_teleport", "disallow_stun", 1);
  val::set("traverse_teleport", "stunned", 0);
  val::set("traverse_teleport", "pain", 0);
  val::set("traverse_teleport", "special_pain", 0);
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  if(settings.var_742f0fd8db8d6cc9 && settings.var_2f6f606546b00d83) {
    if(!isDefined(self.var_41a3841fc2dd4012)) {
      self.var_41a3841fc2dd4012 = spawnscriptable(settings.var_742f0fd8db8d6cc9, self.origin + (0, 0, 0));
    }

    if(self.var_41a3841fc2dd4012 getscriptablehaspart("traversal_intro")) {
      self.var_41a3841fc2dd4012 setscriptablepartstate("traversal_intro", "on");
    }
  }
}

function private function_c5607a00bfd97ebe(params) {
  val::reset_all("traverse_teleport");

  if(!self.var_411ca9374104cc6e) {
    self show();
    utility::function_7c10ea82c1e305b8("spawn_reveal", "spawn_reveal_traverse_teleport");
  }

  self.var_411ca9374104cc6e = undefined;

  if(self.var_41a3841fc2dd4012) {
    thread function_72d2ae9e39c7ccd();
  }
}

function private function_43cf23ab021b25b1(params) {
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  if(settings.var_742f0fd8db8d6cc9 && settings.var_2f6f606546b00d83) {
    if(!isDefined(self.var_41a3841fc2dd4012)) {
      self.var_41a3841fc2dd4012 = spawnscriptable(settings.var_742f0fd8db8d6cc9, self.origin + (0, 0, 0));
    }

    if(self.var_41a3841fc2dd4012 getscriptablehaspart(settings.var_2f6f606546b00d83)) {
      self.var_41a3841fc2dd4012 setscriptablepartstate(settings.var_2f6f606546b00d83, "on");
    }
  }
}

function private function_7f7a815d3e454aea(params) {
  utility::function_7c10ea82c1e305b8("spawn_reveal", "spawn_reveal_traverse_teleport");
  self.var_411ca9374104cc6e = 1;

  if(self.var_41a3841fc2dd4012) {
    thread function_72d2ae9e39c7ccd();
  }
}

function private function_72d2ae9e39c7ccd() {
  level endon(#"game_ended");
  var_41a3841fc2dd4012 = self.var_41a3841fc2dd4012;
  part_name = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_2f6f606546b00d83;
  var_41a3841fc2dd4012 utility::scriptable_clearparententity();
  self.var_41a3841fc2dd4012 = undefined;
  wait 0.2;

  if(var_41a3841fc2dd4012) {
    var_41a3841fc2dd4012 setscriptablepartstate(part_name, "off");
    var_41a3841fc2dd4012 freescriptable();
  }
}

function private function_fd7643c56d126ffd(var_75e7c1be4fd022be) {
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");
}

function private function_16751232a9e10970(params) {
  utility::function_7c10ea82c1e305b8("brainrot", "brainrot_off");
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
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}

function function_ad90a8bbeb019e59() {
  devgui::function_9082edeb5db93280("<dev string:x88>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9d>", "<dev string:xb2>", &function_35af4469c58b656f);
  devgui::function_77df7fe7dd273e10();
}

function private function_bf2a4eb30c919078() {
  return getdvarint(@ "hash_76fd16a62b33b82", 0) > 0;
}

function private function_35af4469c58b656f() {
  devgui::function_3f8a26ec96988e80("<dev string:xc7>", @ "hash_76fd16a62b33b82");
}

# /