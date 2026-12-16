/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_ghoul\zombie_ghoul.gsc
*******************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_3c932a9341d37f4e;
#using script_4c628d19ac1a7128;
#using script_4fc8c3b82dff2cee;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_ghoul\zombie_ghoul_blast_attack.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace zombie_ghoul;

function precache(classname, aitypescriptbundle) {
  namespace_e6ca86cd83989b58::precache(aitypescriptbundle);
  namespace_76f242c9db551a52::precache(aitypescriptbundle);
}

function private function_ae4f5cd736d03eba(params) {
  zombie_melee::function_7919d25c0559f49a();
  namespace_e6ca86cd83989b58::function_bb2be6939cc4c949();
  namespace_76f242c9db551a52::function_7cf79a3bca1e2c3b();
  namespace_b4cb6f496f6c3b0e::function_c4fe4b7bc84836a7();
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_87bf03dfb0c714e7);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_fd7643c56d126ffd);
  callback::get_template(self.animsetname) callback::add("on_brainrot_end", &function_97a1453ff3d9f383);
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
}

function function_cffea90c0041bae7(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  zombie_melee::function_81d434ad7966b6f4();
  namespace_e6ca86cd83989b58::function_cb340a217fe30f35();
  namespace_76f242c9db551a52::function_68f23cdac5f0a183();
  function_4e16ff54a0810cb6();
  callback::add("on_first_ai_init", &function_ae4f5cd736d03eba);
  self.var_6915af1933c2e5df = ["left_head", "right_head"];
  thread initscriptable();

  if(!isDefined(level.var_3f7c286049c0018c)) {
    level.var_3f7c286049c0018c = 0;
  }

  level.var_3f7c286049c0018c++;
  return anim.success;
}

function private initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();
  utility::function_32b24db3127bff40("base", self.var_50b2eb7be2a4c8b0 ? "base_lite" : "base_on");
  utility::function_32b24db3127bff40("left_head", "attached");
  utility::function_32b24db3127bff40("right_head", "attached");
}

function function_87bf03dfb0c714e7(params) {
  level.var_3f7c286049c0018c = int(max(level.var_3f7c286049c0018c - 1, 0));
}

function private function_7967b606bd03ebf0(params) {
  body = zombie_utils::function_4e99fb1239980783(params);

  if(isDefined(body)) {
    body endon(#"hash_11f59b57b3cf7b4f");
    body function_dd258a3da9a2b4a1(5);

    if(self.forceannihilate) {
      body callback::callback("on_annihilated");
      body utility::function_32b24db3127bff40("death_explode", "death_annihilate");
      waitframe();
      body delete();
      return;
    }

    body utility::function_32b24db3127bff40("death_explode", "start_explode");

    if(isDefined(self.var_bd22ba6c600a23a3)) {
      body.var_bd22ba6c600a23a3 = self.var_bd22ba6c600a23a3;
      body.team = self.var_bd22ba6c600a23a3.team;
      body.var_7406c56074db89d1 = self.var_7406c56074db89d1;
    }

    var_af193668c71a6d96 = 1;
    var_b6081b1b6ba5e8b5 = self.var_41445aa8a5b2dd95;
    n_damage = self.var_972c06a5bbb9dbf2;
    wait_time = self.var_1b16c4669615e38b ?? 2.9;

    if(utility::ent_flag("dissolve_purple")) {
      var_af193668c71a6d96 = 0;
      body utility::function_32b24db3127bff40("reveal_death_purple", "reveal_death_purple");
    } else {
      wait 0.1;
    }

    wait wait_time;

    if(var_af193668c71a6d96) {
      body notify(#"explode");
      body namespace_e6ca86cd83989b58::function_6de7b88d25e1e604(var_b6081b1b6ba5e8b5, -1, n_damage);
    }

    body hide();
    wait 0.1;
    body delete();
  }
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

function private function_fd7643c56d126ffd(attacker) {
  zombie_utils::function_a8ce00e0448cb6f0("sprint", "turned", 26);
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");

  if(self.enablespreading) {
    self enableavoidance(0);
  }
}

function private function_97a1453ff3d9f383(params) {
  if(self.enablespreading) {
    self enableavoidance(1);
  }
}

function function_4e16ff54a0810cb6() {
  thread function_c1583b59d9b9ef64();
  self._blackboard.var_3c7d7ae944556d92 = int(self.var_d6894f01a36b4ff3.var_26c04115883926d8 * 1000);
  self._blackboard.var_3c5a84e9442f3bd8 = int(self.var_d6894f01a36b4ff3.var_26e35715885f9ef2 * 1000);
  self._blackboard.var_d751dec818290f98 = self.var_d6894f01a36b4ff3.var_9d909c03fc59c1b1;
  self.var_7f8ab9bb9f4957fc = &function_2408adb3cab0c16c;
}

function private function_c1583b59d9b9ef64() {
  self endon(#"death");

  while(true) {
    self waittill(#"ranged_attack_enemy_start");
    namespace_fc42512b93069ac1::function_8b1372bc3a2d158e(self.enemy);
  }
}

function private function_2408adb3cab0c16c(idamage, eattacker, objweapon, smeansofdeath, vpoint) {
  if(isDefined(eattacker.var_ed7e32b499cce4e0) && isDefined(eattacker.grenadeweapon) && objweapon == eattacker.grenadeweapon) {
    idamage = eattacker.var_ed7e32b499cce4e0;
  }

  return idamage;
}