/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_karkinos\zombie_karkinos.gsc
*************************************************************************/

#using script_1442463ff6d46b11;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_projectile_attack.gsc;
#using script_2faa30bb9b211e74;
#using script_311d9b04cdffeb58;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_6710c984c2db5429;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_ranged_attack.gsc;
#using script_7c406493b8bff729;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_karkinos;

function precache(classname, aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("karkinos_weakpoint_impact_fx", settings.weakpointvfxpath);
  }

  utility::add_fx("karkinos_trident_dissolve_fx", "vfx_sat_gameplay_zm_ai_karkinos_trident_dst");
  namespace_9de97735f5f4d7e7::precache(aitypescriptbundle);
}

function private function_cfbb84b3d7bc65b8(params) {
  level.scr_anim[self.animname]["spawn"] = "spawn";
  zombie_melee::function_7919d25c0559f49a();
  namespace_1dae79e17ca61fd8::function_74083a13eaa941a1();
  namespace_402d76744547791e::function_f77bfc70f00f34af();
  namespace_51233d160314b3e2::function_dac9152f7581d586();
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
  callback::get_template(self.animsetname) callback::add("pre_killed_body_cloned", &function_680728c211524b7a);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_63020f44f1bf7e2a);
  callback::get_template(self.animsetname) callback::add("spawn_animscripted", &function_d0ea562ef9cbc373);
  callback::get_template(self.animsetname) callback::add("on_ai_stunned", &function_803592cfbf246266);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_spawned", &post_init);
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &on_move_speed_changed);
  callback::get_template(self.animsetname) callback::add("on_ai_acquire_attractor", &function_747b5161631cb7a2);
  callback::get_template(self.animsetname) callback::add("on_ai_lose_attractor", &function_a3233947db2aea4d);
  namespace_d8848f4bfd5eba87::function_837d19342ee3d28a();
  callback::callback("on_zombie_karkinos_first_init");

  function_3c2f17d4f327b956();
}

function function_578ab4484fe483c(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  callback::add("on_first_ai_init", &function_cfbb84b3d7bc65b8);
  callback::add("on_zombie_ai_killed", &function_50909962e5019afa);
  zombie_melee::function_81d434ad7966b6f4();
  namespace_96f746e657c877bf::function_db81cd93849689a8();
  namespace_9de97735f5f4d7e7::init();
  self.var_cdf48282bb6d1237 = 100;
  self.allowstrafe = 0;
  self.var_37803508b6cd5e84 = 0;
  function_181e68d5de32c993();
  self.var_2dc84a9c9c61f38a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_fecabaf53d0436d7;
  self.var_82da5c4869c3eed3 = 1 - self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ef4045729725c115 * 0.01;
  self.var_5c0eda7cf6a5561 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_87e741b110049236;
  self.var_a585a8142251d3d0 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7605e064982f8160;
  self.ranged_attack_dist = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f608fbbbe48e3475;
  self.ranged_attack_cooldown = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_80527e900b54c4ec));
  self.var_ddacc0ca93a16eb6 = self.var_d6894f01a36b4ff3.meleeknockbackstrength;
  self.shield_health = min(self.maxhealth * self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ce36f9f2382708c6 * 0.01, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5e0adde65000849e);
  self.upaimlimit = 0;
  self.downaimlimit = 0;
  self.leftaimlimit = 0;
  self.rightaimlimit = 0;
  self function_68f2f6fd8a4ffcae(0, 4);
  namespace_6c38140be570bdf6::function_792feea379016c8e();
  namespace_51233d160314b3e2::function_cd0bbd217c5cde0a();
  zombie_melee::function_2cc3729a3cdeadbf("walk", 85);
  zombie_melee::function_2cc3729a3cdeadbf("sprint", 175);
  self.var_ba77161cc021d53e = undefined;
  self.var_c369b5b2efffd6a3 = 0;
  thread initscriptable();
  thread function_146bb2802691c6f();

  if(getdvarint(@ "hash_ae1e6f6ce11fd4d0", 1) > 0) {
    thread function_496409cd6892e5f5();
    thread function_c0b426f6fa15ae4c();
  }

  namespace_402d76744547791e::function_a0aefe119b891db7();

  if(getdvarint(@ "hash_ba9ed25b48a30376", 1) == 1) {
    thread function_7ae5a79a289eaf16();
    thread function_72934bf6da079e09();
  }

  self function_786bb6aa1b76c7ee("unreachable_roar_cooldown", 10000);
  self function_786bb6aa1b76c7ee("ranged_attack_dist", self.ranged_attack_dist);
  return anim.success;
}

function function_181e68d5de32c993() {
  self.var_247e508159ea2b98 = [];
  self.var_247e508159ea2b98["ranged_attack"] = 0;
  self.var_247e508159ea2b98["melee_attack"] = 0;
  self.var_247e508159ea2b98["stunned"] = 0;
  self.var_247e508159ea2b98["brainrot"] = 0;
  self.var_247e508159ea2b98["pain"] = 0;
  self.var_247e508159ea2b98["claw_hammer"] = 0;
  self.var_247e508159ea2b98["claw_hammer_leap"] = 0;
}

function post_init(params) {
  metabone::function_169ab69956ed127("claw_shield", 1);
  metabone::function_169ab69956ed127("claw_shield_weakpoint", 1);
  zombie_utils::function_a8ce00e0448cb6f0("run", "default", 1);
  namespace_402d76744547791e::function_6002bb87417d96f4(params);
}

function private initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");

  if(self isscriptable()) {
    utility::function_32b24db3127bff40("base", "base_on");
  }
}

function ZombieKarkinosSetRangedAttackCooldown(params) {
  ai::function_b60d6069848011a2("ranged_attack_cooldown", self.ranged_attack_cooldown);
  return anim.success;
}

function private function_7ae5a79a289eaf16() {
  self endon(#"death");

  while(true) {
    utility::waittill_any_return("ranged_attack_enemy_start", "ranged_attack_point_start");
    function_71f2ed7dd8e85bc8(0, "ranged_attack");
  }
}

function private function_72934bf6da079e09() {
  self endon(#"death");

  while(true) {
    self waittill(#"ranged_attack_end");
    function_5d9dd6b1a00c39bd("ranged_attack");
  }
}

function private function_496409cd6892e5f5() {
  self endon(#"death");

  while(true) {
    self waittill(#"pain_started");
    function_7cf78ac9537cea10("pain");
    function_235e7e775f199e67();
  }
}

function private function_c0b426f6fa15ae4c() {
  self endon(#"death");

  while(true) {
    self waittill(#"pain_ended");
    function_5d9dd6b1a00c39bd("pain");
  }
}

function function_63020f44f1bf7e2a(params) {
  var_b6db4b0a955e37ba = params.einflictor.weapon_name == "sat_sl_sargas_mp";

  if(isDefined(params.metabonename) && !metabone::is_metabone_destroyed(params.metabonename)) {
    playFX(utility::getfx("karkinos_weakpoint_impact_fx"), params.vpoint);
  }

  if(function_924c01fb14bbb9f5(1) && (var_b6db4b0a955e37ba || params.smeansofdeath != "MOD_IMPACT")) {
    function_b21440d4a66490d7();
  }
}

function function_924c01fb14bbb9f5(var_84d67f41ea01f014 = 0) {
  return isDefined(self.enemy) && !self.var_230f67028bfbd124 && (var_84d67f41ea01f014 || self.health < self.maxhealth) && self.shield_health > 0 && metabone::function_81906360882441d4("claw_shield_weakpoint") != "broken" && !zombie_stun::is_stunned() && !self._blackboard.var_ea5eb773cb969ee1;
}

function function_7cf78ac9537cea10(var_2093d3a29dc45362) {
  self.var_247e508159ea2b98[var_2093d3a29dc45362] = 1;
}

function function_5d9dd6b1a00c39bd(var_2093d3a29dc45362) {
  self.var_247e508159ea2b98[var_2093d3a29dc45362] = 0;

  if(isalive(self)) {
    thread function_950a9baa2770ec29();
  }
}

function private function_950a9baa2770ec29() {
  self notify(#"hash_f8707bfa0146fece");
  self endon(#"hash_f8707bfa0146fece");
  self endon(#"death");
  wait 0.5;

  if(!function_87f73945b55aaaa0() && function_924c01fb14bbb9f5()) {
    function_b21440d4a66490d7();
  }
}

function function_87f73945b55aaaa0() {
  if(!self.var_247e508159ea2b98) {
    return false;
  }

  var_1f33479b87ee6c78 = getarraykeys(self.var_247e508159ea2b98);

  foreach(var_f272a6c30d226723 in var_1f33479b87ee6c78) {
    if(self.var_247e508159ea2b98[var_f272a6c30d226723] == 1) {
      return true;
    }
  }

  return false;
}

function function_b21440d4a66490d7() {
  if(!function_87f73945b55aaaa0()) {
    metabone::set_metabone_state("claw_shield_weakpoint", "on");
    utility::function_32b24db3127bff40("claw_shield", "on");
    self.upaimlimit = -90;
    self.downaimlimit = 90;
    self.leftaimlimit = 90;
    self.rightaimlimit = -90;
    self.var_230f67028bfbd124 = 1;
    ai::function_b60d6069848011a2("shield_min_uptime_cooldown", 2000);
    zombie_utils::function_a8ce00e0448cb6f0("walk", "karkinos_claw_shield_on", 31);
    function_264ec315793f2e97();
    val::set("karkinos_claw_shield_disable_pain", "pain", 0);
    val::set("karkinos_claw_shield_disable_pain", "special_pain", 0);
    self.var_fd553a3e336c17f7 = gettime() + 500;
    callback::callback(#"hash_50f7ad9b02c9f421", {});
  }
}

function function_71f2ed7dd8e85bc8(var_eebc65268752bed1 = 0, var_2093d3a29dc45362) {
  if(var_2093d3a29dc45362) {
    function_7cf78ac9537cea10(var_2093d3a29dc45362);
  }

  function_235e7e775f199e67(var_eebc65268752bed1);
}

function private function_235e7e775f199e67(var_eebc65268752bed1 = 0) {
  if(!utility::function_9f2c41c1dcc8c94("claw_shield", "off")) {
    utility::function_32b24db3127bff40("claw_shield", "off_sfx_vfx");
  }

  if(!var_eebc65268752bed1) {
    self.var_230f67028bfbd124 = 0;
  }

  zombie_utils::function_a8ce00e0448cb6f0(undefined, "karkinos_claw_shield_on", 31);
  self.upaimlimit = 0;
  self.downaimlimit = 0;
  self.leftaimlimit = 0;
  self.rightaimlimit = 0;
  self function_68f2f6fd8a4ffcae(0, 4);
  val::set("karkinos_claw_shield_disable_pain", "pain", 1);
  val::set("karkinos_claw_shield_disable_pain", "special_pain", 1);
}

function on_move_speed_changed(params) {
  function_264ec315793f2e97();
}

function function_264ec315793f2e97() {
  if(self.var_230f67028bfbd124) {
    switch (self._blackboard.movetype) {
      case #"hash_bdea5e7441323370":
        self function_68f2f6fd8a4ffcae(0, 2);
        break;
      case #"hash_9710f96c58beeaaa":
        self function_68f2f6fd8a4ffcae(0, 3);
        break;
      default:
        self function_68f2f6fd8a4ffcae(0, 1);
        break;
    }

    return;
  }

  self function_68f2f6fd8a4ffcae(0, 4);
}

function private function_680728c211524b7a(params) {
  self.var_ee4496185273b139 = [];
  utility::function_32b24db3127bff40("base", "base_off");

  if(utility::function_32b24db3127bff40("armored_head", "destroyed")) {
    self.var_ee4496185273b139["armored_head"] = "destroyed";
  }

  if(utility::function_32b24db3127bff40("armored_torso", "destroyed")) {
    self.var_ee4496185273b139["armored_torso"] = "destroyed";
  }

  if(utility::function_32b24db3127bff40("armored_shoulder_left", "destroyed")) {
    self.var_ee4496185273b139["armored_shoulder_left"] = "destroyed";
  }

  if(utility::function_32b24db3127bff40("armored_shoulder_right", "destroyed")) {
    self.var_ee4496185273b139["armored_shoulder_right"] = "destroyed";
  }

  if(utility::function_32b24db3127bff40("armored_leg_right", "destroyed")) {
    self.var_ee4496185273b139["armored_leg_right"] = "destroyed";
  }

  if(utility::function_32b24db3127bff40("armored_leg_left", "destroyed")) {
    self.var_ee4496185273b139["armored_leg_left"] = "destroyed";
  }
}

function private function_7967b606bd03ebf0(params) {
  body = zombie_utils::function_4e99fb1239980783(params);

  if(isDefined(body)) {
    if(!self.var_af3927c5d7ace5c0) {
      foreach(part, state in self.var_ee4496185273b139) {
        body setscriptablepartstate(part, state, 1);
      }

      body thread function_58af8eb4056b25c3();
    }

    if(utility::ent_flag("dark_aether_bubble")) {
      body utility::function_32b24db3127bff40("dark_aether_field_bubble", "dissolve");
      body thread function_e5af2c7270ada1f();
    }

    if(utility::ent_flag("dissolve_purple")) {
      body utility::function_32b24db3127bff40("reveal_death_purple", "reveal_death_purple");
      body thread function_190a8f11ccb740ee();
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
    }

    body utility::function_32b24db3127bff40("base", "base_off");
  }
}

function private function_58af8eb4056b25c3() {
  self endon(#"hash_11f59b57b3cf7b4f");
  wait 3;
  utility::function_7c10ea82c1e305b8("j_weapon_spin", "dead");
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

function private function_e5af2c7270ada1f() {
  self endon(#"hash_11f59b57b3cf7b4f");
  wait 3;
  utility::function_32b24db3127bff40("dark_aether_field_bubble", "dark_aether_field_bubble_off");
}

function private function_190a8f11ccb740ee() {
  self endon(#"hash_11f59b57b3cf7b4f");
  wait 3;
  self delete();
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
  utility::function_32b24db3127bff40("burned" + var_7dddc60e0205506b, "burned_off");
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

function private function_fd7643c56d126ffd(var_75e7c1be4fd022be) {
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");

  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_cebcd1de9386a268) {
    thread namespace_6c38140be570bdf6::karkinos_enrage(0, 1, "end_brainrot_charge");
  }

  function_71f2ed7dd8e85bc8(0, "brainrot");
}

function private function_16751232a9e10970(params) {
  self notify(#"end_brainrot_charge");
  function_5d9dd6b1a00c39bd("brainrot");
}

function private function_803592cfbf246266(params) {
  self notify(#"hash_b60085bb5eb1ee01");
  self endon(#"hash_b60085bb5eb1ee01");
  self endon(#"death");

  if(self.var_230f67028bfbd124) {
    function_71f2ed7dd8e85bc8(0, "stunned");
  }

  wait params.duration + self.var_5c0eda7cf6a5561;
  function_5d9dd6b1a00c39bd("stunned");
}

function private function_d0ea562ef9cbc373(params) {
  self notify(#"hash_b88966e302162f47");
  self endon(#"hash_b88966e302162f47");
  callback::callback("karkinos_spawned");
  self endon(#"death");

  if(isDefined(self.var_ba77161cc021d53e)) {
    self.var_ba77161cc021d53e freescriptable();
    self.var_ba77161cc021d53e = undefined;
  }

  var_64d690f37c925a83 = 0.75;
  var_5b4eb9d63ae97db = 0.5;
  var_7a91a06fb8802f47 = 2;
  self hide();
  asm::freeze_ai();
  waitframe();
  self.var_ba77161cc021d53e = spawnscriptable("scriptable_zombie_karkinos_spawn", self.origin);
  self.var_ba77161cc021d53e setscriptablepartstate("karkinos_spawn_vfx", "spawn_loop");
  wait var_5b4eb9d63ae97db;
  self show();
  asm::unfreeze_ai();
  wait var_64d690f37c925a83;

  if(isDefined(self.var_ba77161cc021d53e)) {
    self.var_ba77161cc021d53e setscriptablepartstate("karkinos_spawn_vfx", "deactivate");
  }

  wait var_7a91a06fb8802f47;

  if(isDefined(self.var_ba77161cc021d53e)) {
    self.var_ba77161cc021d53e freescriptable();
  }
}

function private function_747b5161631cb7a2(params) {
  self.upaimlimit = 0;
  self.downaimlimit = 0;
  self.leftaimlimit = 0;
  self.rightaimlimit = 0;
}

function private function_a3233947db2aea4d(params) {
  self.upaimlimit = -90;
  self.downaimlimit = 90;
  self.leftaimlimit = 90;
  self.rightaimlimit = -90;
}

function private function_6bab134a731c30d8(var_74977c05ee235745) {
  tag = self.var_d6894f01a36b4ff3.projectileattachtag;

  if(!isDefined(tag)) {
    return;
  }

  var_d75eaefe66066143 = "c_sat_zmb_karkinos_trident_body";
  shouldattach = getdvarint(@ "hash_2375ad2d93334e82", 1) == 1;

  if(var_74977c05ee235745 && self.var_c369b5b2efffd6a3) {
    if(shouldattach) {
      self attach(var_d75eaefe66066143, tag);
    } else {
      self showpart(tag);
    }

    self.var_c369b5b2efffd6a3 = 0;
    return;
  }

  if(!var_74977c05ee235745 && !self.var_c369b5b2efffd6a3) {
    if(shouldattach) {
      self detach(var_d75eaefe66066143, tag);
    } else {
      self hidepart(tag);
    }

    self.var_c369b5b2efffd6a3 = 1;
  }
}

function private function_146bb2802691c6f() {
  self endon(#"death");
  self.var_c369b5b2efffd6a3 = 1;
  function_6bab134a731c30d8(1);

  while(true) {
    self waittill(#"launch_projectile");
    function_6bab134a731c30d8(0);
    utility::waittill_any("terminate_ranged_attack", "trident_show");
    function_6bab134a731c30d8(1);
  }
}

function private function_50909962e5019afa(params) {
  if(isDefined(self.var_ba77161cc021d53e)) {
    self.var_ba77161cc021d53e freescriptable();
  }

  function_71f2ed7dd8e85bc8(1);

  if(isDefined(self.var_d6894f01a36b4ff3.projectileattachtag)) {
    tag = self.var_d6894f01a36b4ff3.projectileattachtag;

    if(!self.var_c369b5b2efffd6a3) {
      if(!getdvarint(@ "hash_cc8e90c830764ab8", 0)) {
        TRIDENT = spawn("script_model", self gettagorigin(tag));

        if(isDefined(TRIDENT)) {
          model_name = self.var_d6894f01a36b4ff3.var_4d1ea9cb46a12ea6[0].modelname;
          TRIDENT.angles = self gettagangles(tag);
          TRIDENT setModel(model_name);
          TRIDENT physicslaunchserver(TRIDENT.origin, anglesToForward(self.angles) * 50);
          TRIDENT thread function_582234767f1d2f80(10);
        }
      }

      function_6bab134a731c30d8(0);
    }
  }
}

function private function_582234767f1d2f80(delay) {
  self endon(#"death");
  wait delay;

  if(isDefined(self)) {
    fx_origin = self gettagorigin("tag_fx");
    var_577a467b53726b45 = self gettagangles("tag_fx");
    fx_forward = anglesToForward(var_577a467b53726b45);
    fx_up = anglestoup(var_577a467b53726b45);
    playFX(utility::getfx("karkinos_trident_dissolve_fx"), fx_origin, fx_forward, fx_up);
    self delete();
  }
}

function private function_3c2f17d4f327b956() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e>", "<dev string:x59>", &function_cacb4830907ed9bc);
  devgui::function_77df7fe7dd273e10();
}

function private function_cacb4830907ed9bc() {
  devgui::function_3f8a26ec96988e80("<dev string:x74>", @ "hash_848d7b1aabe8fa00");
}

# /