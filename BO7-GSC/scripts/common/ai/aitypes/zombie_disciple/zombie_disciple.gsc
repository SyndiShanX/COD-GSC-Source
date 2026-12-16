/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_disciple\zombie_disciple.gsc
*************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_16ea1b94f0f381b3;
#using script_3b849bc26ec78e90;
#using script_3e4f26df9dc4b465;
#using script_4d5690421d14cda9;
#using script_4fa22bc28608e9bd;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_ac32c5a74321662;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\status_effects\status_effects;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_disciple;

function precache(classname, aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("disciple_weakpoint_impact_fx", settings.var_62a5f91fb98db922);
  }

  namespace_5b988172ec655354::function_6a5cc184e886746a(aitypescriptbundle);
  namespace_d4e7a14ee55bd048::function_a13ce4b7ef033fc6(aitypescriptbundle);
}

function function_2e2ba6d7368de45b(params) {
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_194299ff7ad3ffc4);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_4381868971a4c9e6);
  callback::get_template(self.animsetname) callback::add("on_brainrot_end", &function_7ff4e22ba92319a8);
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
  namespace_95013f04ec31db82::function_1608872af183cf53();

  function_835add32a67f5319();
}

function function_93a92cb56526c031(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  callback::add("on_first_ai_init", &function_2e2ba6d7368de45b);
  callback::add("on_zombie_init_restore_metabones", &restore_metabones);
  self function_786bb6aa1b76c7ee("can_bind_zombies", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_8f971c2cfc3d7b4e);
  self function_786bb6aa1b76c7ee("can_life_drain", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.canlifedrain);
  self function_786bb6aa1b76c7ee("can_summon_zombies", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_97af70adf549f5a);
  self function_786bb6aa1b76c7ee("can_passive_spawn", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6389eb9c1c8d6d9c);
  self function_786bb6aa1b76c7ee("can_force_evolution", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9c44dd7991a409dc);
  self function_786bb6aa1b76c7ee("can_scream_attack", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_229834f229a6739d);
  self function_786bb6aa1b76c7ee("can_inject_zombies", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_54b10e3691607ad4);
  self.var_9ede79ad4bac218b = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4865f09cf56e2f99 * 0.01;
  self.var_8c240328cede0bdd = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.healthstatemodels;
  self.var_23d1907a9b2062ca = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.sweepmovespeed;
  self.var_c20695ed7fc0afe7 = squared(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5c5adb3252f5ea19);
  self.var_385a11d661a7ce23 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4ecaa284108dacd1;
  self.var_fce6495d89480d9f = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.sweepcooldown * 1000;
  self.var_fd36ec3807a044ce = 0;
  assert(isDefined(self.var_8c240328cede0bdd) && self.var_8c240328cede0bdd.size, "<dev string:x24>");
  self.var_6fcb51fd383c5fa = 1;
  self.var_b58461ff1ccb968d = 10;
  self.var_cdf48282bb6d1237 = 100;
  self.allowstrafe = 0;
  self.var_33d9fb83f023e633 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.disablebrainrot;
  function_d787cfad2ad1ada7(0, &function_a66c3be32304d36d, &function_812c36941b0c4014, undefined);
  function_d787cfad2ad1ada7(1, &function_ed4b8d3b5d36f6e8, &function_453b74db5b1a10e7, &function_6ac85a4a2f2b1666);
  function_d787cfad2ad1ada7(2, &function_4ab1d129b91eefd0, &function_b6864e9f7d11ffaf, &function_ad7fa00be39a87ee);
  function_d787cfad2ad1ada7(3, &function_158ea20ae17199fe, &function_b9e8a4c86bbdd5f9, &function_fc83329a27415c28);
  function_d787cfad2ad1ada7(4, &function_b74506e55b501d07, &function_e965e34491c9e2b2, &function_f032644700cacde3);
  function_d787cfad2ad1ada7(5, &function_f6e7ca32ebace573, &function_7a6a7c270fab7316, &function_d12facee5ddd8087);
  thread spawn_fade_in();
  thread initscriptable();
  createnavrepulsor("disciple_command_spot_repulsor", -1, self, undefined, 1, undefined);
  return anim.success;
}

function private initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");
  utility::function_32b24db3127bff40("base", "base_on");
  utility::function_32b24db3127bff40("head", "normal");
  function_a31c2bb4406e9121();
  function_f057cead49acde33();
  thread spawn_reveal();
}

function private function_f057cead49acde33() {
  utility::function_32b24db3127bff40("spawn_reveal", "off");
}

function private spawn_reveal(var_55d6198330851d6) {
  self endon(#"death");
  self clearpath();
  self setbtgoalstationary(0);
  self function_786bb6aa1b76c7ee("in_spawn_reveal", 1);

  if(var_55d6198330851d6) {
    waitframe();
  }

  if(!self.var_1c0e0c6ae48aa459) {
    utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal");
  } else {
    utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal_audio_only");
  }

  wait 2;
  self function_f2df0257c63f229("in_spawn_reveal");
  utility::function_32b24db3127bff40("spawn_reveal", "off");
}

function private restore_metabones(params) {
  metabone::restore_metabones(params.saved_metabones);
  function_3a0a310247b377d(self.health);
  function_86f9cf14a6a9cdae();
  function_a31c2bb4406e9121();
}

function private spawn_fade_in() {
  self endon(#"death");
  self function_786bb6aa1b76c7ee("spawning", 1);
  val::set("spawn_fade_in", "damage", 0);
  wait 1.5;
  self function_786bb6aa1b76c7ee("spawning", 0);
  val::reset_all("spawn_fade_in");
  thread function_db656c996b9f37c6(function_f607ec3a99346056());
}

function private function_7967b606bd03ebf0(params) {
  destroynavrepulsor(self);
  body = zombie_utils::function_4e99fb1239980783(params);

  if(isDefined(body)) {
    body endon(#"corpse_deleted");
    body utility::function_32b24db3127bff40("death_reveal", "death_reveal");

    if(isDefined(self) && body != self) {
      body.origin = self.origin;
    }

    wait 2.5;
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

function private function_4381868971a4c9e6(params) {
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");
  function_a31c2bb4406e9121();

  if(utility::function_9f2c41c1dcc8c94("head", "destroyed")) {
    utility::function_7c10ea82c1e305b8("head", "destroyed_turned");
  }

  if(utility::function_9f2c41c1dcc8c94("head", "mask_off")) {
    utility::function_7c10ea82c1e305b8("head", "mask_off_turned");
  }

  self.var_cab75db7e9e5b64c = undefined;
  self.var_86fae3f99538b683 = 1;
}

function function_7ff4e22ba92319a8(params) {
  utility::function_32b24db3127bff40("brainrot", "brainrot_off");
  function_a31c2bb4406e9121();

  if(utility::function_9f2c41c1dcc8c94("head", "destroyed_turned")) {
    utility::function_7c10ea82c1e305b8("head", "destroyed");
  }

  if(utility::function_9f2c41c1dcc8c94("head", "mask_off_turned")) {
    utility::function_7c10ea82c1e305b8("head", "mask_off");
  }
}

function private function_194299ff7ad3ffc4(params) {
  self.var_493dad358ba8e342 = gettime();

  if(params.metabonename == "head") {
    playFXOnTag(utility::getfx("disciple_weakpoint_impact_fx"), self, "tag_fx_head_weakspot");
  }

  if(!self._blackboard.var_ea5eb773cb969ee1 && function_3a0a310247b377d(self.health - params.idamage)) {
    if(!self.var_e3ff6b5a34e23c16) {
      self function_786bb6aa1b76c7ee("in_health_state_pain", 1);
    }
  }
}

function ZombieDiscipleShouldBind(taskid, params) {
  if(self.var_66f3cbed3259b86f) {
    return anim.failure;
  }

  if(!utility::ent_flag("ai_init_complete")) {
    return anim.failure;
  }

  if(self.var_ac57ec603e3c0cec) {
    return anim.failure;
  }

  if(self._blackboard.var_d4512652c6056e7e != 1 && self._blackboard.var_d4512652c6056e7e != 3) {
    return anim.failure;
  }

  if(self.var_e598aad55093504a) {
    return anim.failure;
  }

  return namespace_d4e7a14ee55bd048::can_bind_zombies() ? anim.success : anim.failure;
}

function ZombieDiscipleShouldSummon(taskid, params) {
  if(self.var_ac57ec603e3c0cec) {
    return anim.failure;
  }

  return self._blackboard.var_d4512652c6056e7e == 3 && namespace_6825c954c0756ce0::can_summon_zombies() ? anim.success : anim.failure;
}

function function_a464035fcdb36b36() {
  if(self.var_ac57ec603e3c0cec) {
    return;
  }

  target_ent = self.enemy;

  if(self.var_755291e9e5c5f134) {
    nearby_ai = getaiarrayinradius(self.origin, self.var_d33b790bd599b284, self.team);
    var_12035fd9a81b454e = undefined;

    if(nearby_ai.size > 0) {
      foreach(zombie in nearby_ai) {
        if(isDefined(zombie.aicategory)) {
          if(zombie.aicategory == "special" || zombie.aicategory == "elite" || zombie.aicategory == "hvt" || zombie.aicategory == "boss") {
            continue;
          }
        }

        if(zombie.var_d899cefe6090a8b2 < gettime()) {
          continue;
        }

        var_12035fd9a81b454e = zombie;
        break;
      }
    }

    if(isDefined(var_12035fd9a81b454e)) {
      var_f3c23766c4248ca4 = distancesquared(target_ent.origin, self.origin);
      var_42fe780d8d7d5dea = distancesquared(var_12035fd9a81b454e.origin, self.origin);

      if(var_42fe780d8d7d5dea < var_f3c23766c4248ca4) {
        target_ent = var_12035fd9a81b454e;
      }
    }
  }

  return target_ent;
}

function ZombieDiscipleShouldLifeDrain(taskid, params) {
  if(self.var_66f3cbed3259b86f) {
    return anim.failure;
  }

  if(!utility::ent_flag("ai_init_complete")) {
    return anim.failure;
  }

  if(self.var_ac57ec603e3c0cec) {
    return anim.failure;
  }

  target_ent = function_a464035fcdb36b36();

  if(utility::ent_flag("playing_life_drain_anim")) {
    return anim.failure;
  }

  if(self.var_cb717f4cdfadb860 && self.var_b03794d45a7439ec && self.var_9361df999d755b2a) {
    return anim.failure;
  }

  if(!isalive(target_ent) || target_ent.var_82684d0bd77016cc) {
    return anim.failure;
  }

  if(!trace::ray_trace_passed(self getcentroid(), self.enemy getcentroid(), undefined, trace::create_default_contents(1))) {
    return anim.failure;
  }

  if(target_ent.var_d899cefe6090a8b2 > gettime()) {
    return anim.failure;
  }

  target_ent.var_d899cefe6090a8b2 = gettime() + 3000;
  self.var_febe5ec41bf415e0 = target_ent;
  return anim.success;
}

function function_13b9c2ec5ae3c0ab(entity) {
  return (entity.var_8c240328cede0bdd.size + 1 - entity.var_6fcb51fd383c5fa) / entity.var_8c240328cede0bdd.size;
}

function function_4ad2b7e30a571061(var_f93a08c86c2cd513 = self.health) {
  var_f93a08c86c2cd513 = max(var_f93a08c86c2cd513, 1);
  var_f93a08c86c2cd513 = min(var_f93a08c86c2cd513, self.maxhealth);
  return int(self.var_8c240328cede0bdd.size + 1 - ceil(var_f93a08c86c2cd513 * self.var_8c240328cede0bdd.size / self.maxhealth));
}

function function_3a0a310247b377d(new_health) {
  var_3a0ea8e223a2c1 = function_4ad2b7e30a571061(new_health);

  if(isarray(self.var_8c240328cede0bdd) && self.var_8c240328cede0bdd.size > 0) {
    if(self.var_6fcb51fd383c5fa != var_3a0ea8e223a2c1 && var_3a0ea8e223a2c1 > 0 && var_3a0ea8e223a2c1 <= self.var_8c240328cede0bdd.size) {
      self setModel(self.var_8c240328cede0bdd[var_3a0ea8e223a2c1 - 1].modelname);
      self.var_6fcb51fd383c5fa = var_3a0ea8e223a2c1;
      function_86f9cf14a6a9cdae();
      function_a31c2bb4406e9121();
      return true;
    }
  }

  return false;
}

function function_86f9cf14a6a9cdae() {
  if(metabone::function_81906360882441d4("head") != "destroyed" && self.var_6fcb51fd383c5fa > 1) {
    utility::function_32b24db3127bff40("head", "mask_off" + (status_effects::function_98e705c3c729bbbc("charm") ? "_turned" : ""));
  }
}

function function_a31c2bb4406e9121() {
  utility::function_32b24db3127bff40("torso", "torso_" + self.var_6fcb51fd383c5fa + (status_effects::function_98e705c3c729bbbc("charm") ? "_turned" : ""));

  if(self.var_6fcb51fd383c5fa > 1) {
    self notify(#"hash_929016c302152e7f");
  }
}

function function_7e89c2b6e30b1cf3(pos) {
  if(self._blackboard.var_6a8c50efac75caa1 > 0) {
    var_464855befbe198ec = distance2dsquared(self._blackboard.var_b213ded5043dfa2b, pos);

    if(var_464855befbe198ec > squared(self._blackboard.var_6a8c50efac75caa1)) {
      return true;
    }
  }

  return false;
}

function function_d787cfad2ad1ada7(state_index, var_a6ffc258f919531b, var_4fe69312caae5c9a, var_65cdff0faaf15c6d) {
  if(!isDefined(self.var_d9085f069a8ee6ce)) {
    self.var_d9085f069a8ee6ce = [];
  }

  assert(!isDefined(self.var_d9085f069a8ee6ce[state_index]), "<dev string:x51>" + state_index + "<dev string:x5c>");
  assert(isDefined(var_4fe69312caae5c9a), "<dev string:x72>");
  state = spawnStruct();
  state.state_index = state_index;
  state.var_a6ffc258f919531b = var_a6ffc258f919531b;
  state.var_4fe69312caae5c9a = var_4fe69312caae5c9a;
  state.var_65cdff0faaf15c6d = var_65cdff0faaf15c6d;
  self.var_d9085f069a8ee6ce[state_index] = state;
}

function function_db656c996b9f37c6(init_state) {
  self endon(#"death");
  assert(isarray(self.var_d9085f069a8ee6ce) && self.var_d9085f069a8ee6ce.size > 0, "<dev string:x98>");

  if(!isDefined(init_state)) {
    init_state = utility::array_random(self.var_d9085f069a8ee6ce).state_index;
  }

  assert(isDefined(self.var_d9085f069a8ee6ce[init_state]), "<dev string:x51>" + init_state + "<dev string:xcf>");
  self._blackboard.var_d4512652c6056e7e = init_state;
  current_state = self.var_d9085f069a8ee6ce[init_state];

  if(isDefined(current_state.var_a6ffc258f919531b)) {
    self[[current_state.var_a6ffc258f919531b]]();
  }

  while(true) {
    waitframe();
    var_79f7d8e8159eba95 = self[[current_state.var_4fe69312caae5c9a]]();

    var_53f9be308f52e865 = getdvarint(@ "hash_7bacd197b9d0c4c6", -1);

    if(isDefined(self.var_d9085f069a8ee6ce[var_53f9be308f52e865])) {
      var_79f7d8e8159eba95 = var_53f9be308f52e865;
    }

    function_709eab2489f477ad("<dev string:xe8>" + self._blackboard.var_d4512652c6056e7e);

    if(isDefined(var_79f7d8e8159eba95) && var_79f7d8e8159eba95 != self._blackboard.var_d4512652c6056e7e) {
      if(isDefined(current_state.var_65cdff0faaf15c6d)) {
        self[[current_state.var_65cdff0faaf15c6d]]();
      }

      assert(isDefined(self.var_d9085f069a8ee6ce[var_79f7d8e8159eba95]), "<dev string:xf9>" + self._blackboard.var_d4512652c6056e7e + "<dev string:x10c>" + var_79f7d8e8159eba95 + "<dev string:x125>");
      self._blackboard.var_d4512652c6056e7e = var_79f7d8e8159eba95;
      current_state = self.var_d9085f069a8ee6ce[var_79f7d8e8159eba95];

      if(isDefined(current_state.var_a6ffc258f919531b)) {
        self[[current_state.var_a6ffc258f919531b]]();
      }
    }
  }
}

function function_f607ec3a99346056() {
  if(self.var_66f3cbed3259b86f) {
    return 0;
  }

  if(!utility::ent_flag("ai_init_complete")) {
    return 0;
  }

  if(self.var_845a0792dc9e9059 == "defensive") {
    if(getdvarint(@ "hash_bc392c231114be3e", 0)) {
      return 6;
    }

    if(function_ae8129851e53d2ef()) {
      return 2;
    }

    return 3;
  }

  return 0;
}

function function_a66c3be32304d36d() {}

function function_812c36941b0c4014() {
  namespace_7143065cf1b062e3::function_49e69160997ef8d6();

  if(self.var_845a0792dc9e9059 == "defensive") {
    return function_f607ec3a99346056();
  }

  var_59d2648db909ddd2 = namespace_d4e7a14ee55bd048::function_766769d2750f286f();

  if(isDefined(var_59d2648db909ddd2)) {
    self.var_59d2648db909ddd2 = var_59d2648db909ddd2;
    return 1;
  }

  if(isDefined(self.var_91ad9fe5fbf8a649)) {
    return 7;
  }

  if(function_ae8129851e53d2ef()) {
    return 2;
  }

  if(self.var_845a0792dc9e9059 != "defensive" && function_384296a688cfa34a(self.enemy, self.var_c20695ed7fc0afe7)) {
    return 5;
  }

  if(function_55924d325abaf8c5()) {
    return 4;
  }

  if(function_51cf408567acb12a(self.enemy, self.var_c20695ed7fc0afe7)) {
    return 5;
  }

  if(self.var_845a0792dc9e9059 == "defensive") {
    return function_f607ec3a99346056();
  }
}

function function_e2d47c1375beab25() {}

function function_ed4b8d3b5d36f6e8() {
  self function_f2fdf8ef124744e8(2, self.var_59d2648db909ddd2);
}

function function_453b74db5b1a10e7() {
  namespace_7143065cf1b062e3::function_49e69160997ef8d6();

  if(!isalive(self.var_59d2648db909ddd2) || self.var_59d2648db909ddd2 utility::ent_flag("disciple_bound") || function_7e89c2b6e30b1cf3(self.var_59d2648db909ddd2.origin)) {
    return function_f607ec3a99346056();
  }

  if(function_384296a688cfa34a(self.var_59d2648db909ddd2, self.var_c20695ed7fc0afe7 * 0.25)) {
    return 5;
  }
}

function function_6ac85a4a2f2b1666() {
  self clearbtgoal(2);
  self.var_59d2648db909ddd2 = undefined;
}

function function_4ab1d129b91eefd0() {
  self setbtgoalpos(2, self.var_98b8abf242c21fd8);
  self clearpath();
  self.allowstrafe = 1;
  namespace_7143065cf1b062e3::function_dce35a336383305c(self.var_98b8abf242c21fd8);
}

function function_b6864e9f7d11ffaf() {
  if(!isDefined(self.var_98b8abf242c21fd8)) {
    return 0;
  }

  if(distancesquared(self.origin, self.var_98b8abf242c21fd8) < 225 || !self getaiblackboarddynamic("in_float_move")) {
    return 3;
  } else if(!isalive(self.enemy)) {
    return function_f607ec3a99346056();
  }

  function_709eab2489f477ad("<dev string:x144>", self.var_98b8abf242c21fd8);
}

function function_ad7fa00be39a87ee() {
  self.allowstrafe = 0;
  self clearbtgoal(2);
  namespace_7143065cf1b062e3::function_49e69160997ef8d6();
}

function function_158ea20ae17199fe() {
  if(!isDefined(level.var_2102b1f59a32b7c6)) {
    level.var_2102b1f59a32b7c6 = [];
  }

  level.var_2102b1f59a32b7c6[level.var_2102b1f59a32b7c6.size] = self;
  var_3fe63ede76f5253e = spawnStruct();
  var_3fe63ede76f5253e.var_bcf1fe2485e54b1d = gettime() + 2000;
  var_3fe63ede76f5253e.var_f93193ccd432db68 = gettime() + 5000;
  var_3fe63ede76f5253e.var_3f49f8704c269353 = 0;
  self.var_a93b699a11eb2daf = var_3fe63ede76f5253e;
  round_number = zombie_utils::function_4bf8f8029470b1a();
  max_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0(self.subclass, round_number);
  self.var_bf3d6811fc2ab123 = self.health - max_health * self.var_9ede79ad4bac218b;
}

function function_b9e8a4c86bbdd5f9() {
  if(function_c2a441211d58c3b4()) {
    if(function_ae8129851e53d2ef()) {
      return 2;
    } else if(self.var_845a0792dc9e9059 == "defensive") {
      if(isalive(self.enemy) && isarray(level.var_c91c1b49d1cc4430) && level.var_c91c1b49d1cc4430.size > 0) {
        var_76e311f8ad01c4c = function_47c86977a18df38b(level.var_c91c1b49d1cc4430, self.enemy.origin, 200);

        if(isDefined(var_76e311f8ad01c4c)) {
          var_a6eb2cec013fdbef = var_76e311f8ad01c4c.spots;
        }

        foreach(var_f2d9376971a2eae in level.var_2102b1f59a32b7c6) {
          if(!isalive(var_f2d9376971a2eae)) {
            continue;
          }

          if(!isDefined(var_f2d9376971a2eae.var_98b8abf242c21fd8)) {
            continue;
          }

          var_a6eb2cec013fdbef = utility::get_array_of_closest(var_f2d9376971a2eae.var_98b8abf242c21fd8, var_a6eb2cec013fdbef, undefined, undefined, undefined, 200, 1);
        }

        if(isarray(var_a6eb2cec013fdbef) && var_a6eb2cec013fdbef.size > 0) {
          foreach(spot in var_a6eb2cec013fdbef) {
            if(isDefined(self.var_98b8abf242c21fd8) && distancesquared(spot.origin, self.var_98b8abf242c21fd8) < 300) {
              continue;
            }

            hit_nothing = !navtrace(self.origin, spot.origin, self);

            if(hit_nothing) {
              self.var_98b8abf242c21fd8 = spot.origin;
              return 2;
            }
          }
        }
      }
    }

    return 0;
  }
}

function function_fc83329a27415c28() {
  level.var_2102b1f59a32b7c6 = arrayremove(level.var_2102b1f59a32b7c6, self);
  self.var_a93b699a11eb2daf = undefined;
  self.var_bf3d6811fc2ab123 = undefined;
}

function function_b74506e55b501d07() {
  self.allowstrafe = 1;
}

function function_e965e34491c9e2b2() {
  var_59d2648db909ddd2 = namespace_d4e7a14ee55bd048::function_766769d2750f286f();

  if(isDefined(var_59d2648db909ddd2)) {
    self.var_59d2648db909ddd2 = var_59d2648db909ddd2;
    return 1;
  } else if(isDefined(self.var_91ad9fe5fbf8a649)) {
    return 7;
  } else if(!function_55924d325abaf8c5()) {
    return function_f607ec3a99346056();
  }

  function_eead908427add3fd();
}

function function_f032644700cacde3() {
  self.allowstrafe = 0;
  self.var_17c94bd4556610bb = undefined;
}

function function_f6e7ca32ebace573() {
  self clearpath();
  self clearbtgoal(0);
  namespace_7143065cf1b062e3::function_dce35a336383305c(self.var_f42f9d84927082af, self.var_23d1907a9b2062ca);
  self playSound(#"hash_6cd9eaa6fd901d4a");
}

function function_7a6a7c270fab7316() {
  dist_sq = distancesquared(self.origin, self.var_f42f9d84927082af);

  if(dist_sq < 2025 || dist_sq > 4000000 || !self getaiblackboarddynamic("in_float_move")) {
    return function_f607ec3a99346056();
  }

  if(isDefined(self.var_52a95b5ab94e7af2) && distancesquared(self.var_52a95b5ab94e7af2.origin, self.var_f42f9d84927082af) > squared(384)) {
    var_f42f9d84927082af = function_74ba0a37b7c2e035(self.var_52a95b5ab94e7af2);

    if(isDefined(var_f42f9d84927082af)) {
      self.var_f42f9d84927082af = var_f42f9d84927082af;
      namespace_7143065cf1b062e3::function_66c462b9c6c443c0(self.var_f42f9d84927082af);
    }
  }

  if(isDefined(self.var_449e521c47cbd09f) && utility::time_has_passed(self.var_449e521c47cbd09f, 1)) {
    return function_f607ec3a99346056();
  }

  self animmode("noclip");
  self orientmode("face point", self.var_f42f9d84927082af);

  function_709eab2489f477ad("<dev string:x155>", self.var_f42f9d84927082af);
}

function function_d12facee5ddd8087() {
  self.var_52a95b5ab94e7af2 = undefined;
  self.var_f42f9d84927082af = undefined;
  self.var_fd36ec3807a044ce = gettime() + self.var_fce6495d89480d9f;
  namespace_7143065cf1b062e3::function_49e69160997ef8d6();
}

function function_439dbee0961c459b() {
  self endon(#"death");
  self endon(#"clear_float_move");
  self.var_52a95b5ab94e7af2 waittill(#"death");
  self.var_52a95b5ab94e7af2 = undefined;
}

function function_74ba0a37b7c2e035(target) {
  var_e16c61393734c9d6 = self.origin - target.origin;
  var_5290e343e7cabade = vectorNormalize(var_e16c61393734c9d6) * 128 + target.origin;
  var_f42f9d84927082af = getrandomnavpoint(var_5290e343e7cabade, 128);

  if(isDefined(var_f42f9d84927082af) && abs(var_f42f9d84927082af[2] - self.origin[2]) <= 50) {
    return (var_f42f9d84927082af + (0, 0, 50));
  }
}

function function_384296a688cfa34a(target, var_62d21139e62fbe9c) {
  if(!isDefined(target)) {
    return false;
  }

  if(self.var_fd36ec3807a044ce > gettime()) {
    return false;
  }

  if(distancesquared(target.origin, self.origin) < var_62d21139e62fbe9c) {
    return false;
  }

  if(isent(target)) {
    if(!isalive(target) || namespace_5b988172ec655354::function_67205a7e25fe2273(self) || self getaiblackboarddynamic("in_force_evolution") || self getaiblackboarddynamic("request_force_evolution")) {
      return false;
    }

    if(self._blackboard.var_6a8c50efac75caa1 > 0) {
      var_464855befbe198ec = distance2dsquared(self._blackboard.var_b213ded5043dfa2b, target.origin);

      if(var_464855befbe198ec > squared(self._blackboard.var_6a8c50efac75caa1)) {
        return false;
      }
    }

    if(self.var_385a11d661a7ce23 && !self cansee(target)) {
      return false;
    }
  }

  var_f42f9d84927082af = function_74ba0a37b7c2e035(target);

  if(isDefined(var_f42f9d84927082af)) {
    self.var_f42f9d84927082af = var_f42f9d84927082af;
    self.var_52a95b5ab94e7af2 = target;
    thread function_439dbee0961c459b();
    return true;
  }

  return false;
}

function function_51cf408567acb12a(target, var_62d21139e62fbe9c) {
  if(self._blackboard.var_6a8c50efac75caa1 <= 0) {
    return false;
  }

  if(!isalive(target) || namespace_5b988172ec655354::function_67205a7e25fe2273(self)) {
    return false;
  }

  if(self.var_fd36ec3807a044ce > gettime()) {
    return false;
  }

  if(distancesquared(self.origin, self._blackboard.var_b213ded5043dfa2b) < var_62d21139e62fbe9c) {
    return false;
  }

  var_464855befbe198ec = distance2dsquared(self._blackboard.var_b213ded5043dfa2b, target.origin);

  if(var_464855befbe198ec < squared(self._blackboard.var_6a8c50efac75caa1)) {
    return false;
  }

  var_f42f9d84927082af = self._blackboard.var_b213ded5043dfa2b;

  if(isDefined(var_f42f9d84927082af)) {
    self.var_f42f9d84927082af = var_f42f9d84927082af;
    return true;
  }

  return false;
}

function function_ae8129851e53d2ef() {
  if(getdvarint(@ "hash_a13284356f5c0aaa", 0)) {
    return false;
  }

  if(self.var_66f3cbed3259b86f) {
    return false;
  }

  if(self isintraverse()) {
    return false;
  }

  if(!utility::ent_flag("ai_init_complete")) {
    return false;
  }

  if(!isPlayer(self.enemy)) {
    return false;
  }

  if(namespace_5b988172ec655354::function_67205a7e25fe2273(self)) {
    return false;
  }

  if(self getaiblackboarddynamic("request_force_evolution") || self getaiblackboarddynamic("in_force_evolution")) {
    return false;
  }

  if(status_effects::function_98e705c3c729bbbc("charm")) {
    return false;
  }

  if(self getaiblackboarddynamic("can_bind_zombies") && !namespace_6825c954c0756ce0::can_summon_zombies()) {
    return false;
  }

  n_time = gettime();

  if(self.var_845a0792dc9e9059 != "defensive" && isDefined(self.var_493dad358ba8e342) && self.var_493dad358ba8e342 + 4000 > n_time) {
    return false;
  }

  if(self.var_845a0792dc9e9059 != "defensive" && isDefined(self.var_2490adce807a0d9c) && self.var_2490adce807a0d9c + 3000 > n_time) {
    return false;
  }

  if(isDefined(self.var_5b98f83acb7d92c) && self.var_5b98f83acb7d92c + 500 > n_time) {
    return false;
  }

  self.var_5b98f83acb7d92c = n_time;

  if(!isDefined(level.var_c91c1b49d1cc4430)) {
    level.var_c91c1b49d1cc4430 = [];
  }

  var_76e311f8ad01c4c = function_47c86977a18df38b(level.var_c91c1b49d1cc4430, self.enemy.origin, 200);

  if(isDefined(var_76e311f8ad01c4c)) {
    var_a6eb2cec013fdbef = var_76e311f8ad01c4c.spots;
  } else {
    var_a6eb2cec013fdbef = function_b52a4d4a1a7f47b7(self, self.enemy);
  }

  if(!isarray(var_a6eb2cec013fdbef) || var_a6eb2cec013fdbef.size == 0) {
    self.var_2490adce807a0d9c = gettime();
    return false;
  }

  if(!isPlayer(self.enemy)) {
    return false;
  }

  var_76e311f8ad01c4c = spawnStruct();
  var_76e311f8ad01c4c.origin = self.enemy.origin;
  var_76e311f8ad01c4c.spots = var_a6eb2cec013fdbef;
  level.var_c91c1b49d1cc4430[level.var_c91c1b49d1cc4430.size] = var_76e311f8ad01c4c;

  if(level.var_c91c1b49d1cc4430.size > 15) {
    level.var_c91c1b49d1cc4430 = utility::array_slice(level.var_c91c1b49d1cc4430, 5, 15);
  }

  if(isDefined(level.var_2102b1f59a32b7c6)) {
    foreach(var_f2d9376971a2eae in level.var_2102b1f59a32b7c6) {
      if(var_a6eb2cec013fdbef.size == 0) {
        self.var_2490adce807a0d9c = gettime();
        return false;
      }

      if(!isalive(var_f2d9376971a2eae)) {
        continue;
      }

      if(!isDefined(var_f2d9376971a2eae.var_98b8abf242c21fd8)) {
        continue;
      }

      var_a6eb2cec013fdbef = utility::get_array_of_closest(var_f2d9376971a2eae.var_98b8abf242c21fd8, var_a6eb2cec013fdbef, undefined, undefined, undefined, 200, 1);
    }
  }

  if(self.var_845a0792dc9e9059 == "defensive") {
    var_a6eb2cec013fdbef = function_8c4a4b21fac5f390(var_a6eb2cec013fdbef);
  }

  if(isarray(var_a6eb2cec013fdbef) && var_a6eb2cec013fdbef.size > 0) {
    foreach(spot in var_a6eb2cec013fdbef) {
      if(isDefined(self.var_98b8abf242c21fd8) && distancesquared(spot.origin, self.var_98b8abf242c21fd8) < 300) {
        continue;
      }

      hit_nothing = !navtrace(self.origin, spot.origin, self);

      if(hit_nothing) {
        self.var_98b8abf242c21fd8 = spot.origin;
        return true;
      }
    }
  }

  self.var_2490adce807a0d9c = gettime();
  return false;
}

function function_8c4a4b21fac5f390(var_a6eb2cec013fdbef) {
  var_fea06f42379e6015 = function_f4432a6d8e12d35f();

  foreach(spot in var_a6eb2cec013fdbef) {
    var_f3509da5816b69e3 = 0;

    if(isDefined(self.enemy)) {
      var_f3509da5816b69e3 = clamp(distance(self.enemy.origin, spot.origin) / 500, 0, 1) * self.var_90f1944e4d0eedc;
    }

    var_9910091c915a7507 = clamp(getinfluencedistanceatposition(spot.origin) / 500, 0, 1) * self.var_f088969d069758ac;
    height = clamp(spot.origin[2] / 300, 0, 1) * self.var_f50b5cb59a26a35e;
    var_795f23328db838c5 = utility::get_array_of_closest(spot.origin, var_fea06f42379e6015, undefined, undefined, undefined, 200);
    var_bd13b204b6991299 = 0;

    if(isarray(var_795f23328db838c5) && isDefined(var_795f23328db838c5[0])) {
      var_bd13b204b6991299 = var_795f23328db838c5[0].score;
    }

    spot.score = var_f3509da5816b69e3 + var_bd13b204b6991299 + height - var_9910091c915a7507;
  }

  var_232cce2ca6b64691 = arraysort(var_a6eb2cec013fdbef, undefined, &function_b1dae27a29511682);
  return var_232cce2ca6b64691;
}

function function_b1dae27a29511682(a, b) {
  if(!isDefined(a.score)) {
    return false;
  }

  if(!isDefined(b.score)) {
    return false;
  }

  return a.score > b.score;
}

function function_c2a441211d58c3b4() {
  if(namespace_5b988172ec655354::function_67205a7e25fe2273(self)) {
    return false;
  }

  if(self getaiblackboarddynamic("request_force_evolution") || self getaiblackboarddynamic("in_force_evolution")) {
    return false;
  }

  if(self getaiblackboarddynamic("in_summon")) {
    return false;
  }

  if(self getaiblackboarddynamic("in_scream_attack")) {
    return false;
  }

  info = self.var_a93b699a11eb2daf;

  if(!isDefined(info)) {
    return true;
  }

  if(self.health <= self.var_bf3d6811fc2ab123) {
    return true;
  }

  if(gettime() < info.var_bcf1fe2485e54b1d) {
    return false;
  }

  if(gettime() > info.var_f93193ccd432db68) {
    return true;
  }

  if(isDefined(self.enemy) && distancesquared(self.origin, self.enemy.origin) < 40000) {
    return true;
  }

  if(isDefined(self.enemy) && !self cansee(self.enemy)) {
    info.var_3f49f8704c269353 += 1;
  }

  if(info.var_3f49f8704c269353 >= 3) {
    return true;
  }

  return false;
}

function function_b52a4d4a1a7f47b7(Disciple, disciple_enemy) {
  originalpos = Disciple.origin;
  enemypos = disciple_enemy.origin;
  var_a5859bf5302f4908 = vectortoyaw(Disciple.origin - enemypos);
  positions = ai::function_7bcb54b16c07d1ec(10, enemypos, 100, 500, 300, 1, var_a5859bf5302f4908 - 50, var_a5859bf5302f4908 + 50);
  var_af666205ccc2fd8b = [];

  foreach(pos in positions) {
    var_ed3ff56436a89f55 = distancesquared(originalpos, pos);

    if(var_ed3ff56436a89f55 < squared(200)) {
      continue;
    }

    if(abs(originalpos[2] - pos[2]) > 100) {
      continue;
    }

    if(!sighttracepassed(pos, enemypos, 0, Disciple)) {
      continue;
    }

    spot = spawnStruct();
    spot.origin = pos;
    var_af666205ccc2fd8b[var_af666205ccc2fd8b.size] = spot;
  }

  return var_af666205ccc2fd8b;
}

function function_55924d325abaf8c5() {
  if(self.var_845a0792dc9e9059 == "defensive" || !isDefined(self.enemy) || namespace_5b988172ec655354::function_67205a7e25fe2273(self) || distancesquared(self.origin, self.enemy.origin) > 62500) {
    return false;
  }

  return true;
}

function function_eead908427add3fd() {
  if(!isDefined(self.enemy)) {
    return;
  }

  if(!isDefined(self.var_17c94bd4556610bb) || distance2dsquared(self.origin, self.var_17c94bd4556610bb) < 900) {
    var_35ac0ffe1e64150b = self.origin - self.enemy.origin;
    var_4339c9a7c97f6f03 = vectortoyaw(var_35ac0ffe1e64150b);
    var_6be63f2fb3affaf2 = [30, -30];
    var_ed720ccbffb6cf8e = [];
    var_212777d371f9a7c0 = 100;

    if(self getentitynumber() % 2 == 0) {
      var_212777d371f9a7c0 += 50;
    }

    foreach(angle in var_6be63f2fb3affaf2) {
      target_angle = angleclamp180(var_4339c9a7c97f6f03 + angle);
      var_f69824bbfb33e492 = anglesToForward((0, target_angle, 0));
      target_pos = self.enemy.origin + var_f69824bbfb33e492 * var_212777d371f9a7c0;
      var_11b224fc3abd5dc5 = getclosestpointonnavmesh(target_pos);

      if(isDefined(var_11b224fc3abd5dc5)) {
        var_ed720ccbffb6cf8e[var_ed720ccbffb6cf8e.size] = var_11b224fc3abd5dc5;
      }
    }

    var_1004aaa819b8dafe = undefined;

    if(!isDefined(self.var_17c94bd4556610bb)) {
      if(self.enemy utility::ent_flag("disciple_take_left_turn")) {
        var_1004aaa819b8dafe = var_ed720ccbffb6cf8e[1] ?? var_ed720ccbffb6cf8e[0];
        self.enemy utility::ent_flag_clear("disciple_take_left_turn");
      } else {
        var_1004aaa819b8dafe = var_ed720ccbffb6cf8e[0];
        self.enemy utility::ent_flag_set("disciple_take_left_turn");
      }
    } else {
      forward_vec = self.velocity;

      foreach(pos in var_ed720ccbffb6cf8e) {
        var_77e5364f17e40b45 = pos - self.origin;
        dot = vectordot(var_77e5364f17e40b45, forward_vec);

        if(dot > 0) {
          var_1004aaa819b8dafe = pos;
        }
      }
    }

    if(!isDefined(var_1004aaa819b8dafe) && var_ed720ccbffb6cf8e.size > 0) {
      var_1004aaa819b8dafe = var_ed720ccbffb6cf8e[randomint(var_ed720ccbffb6cf8e.size)];
    }

    if(isDefined(var_1004aaa819b8dafe)) {
      zombie_utils::function_578a4940ca2d03d0(var_1004aaa819b8dafe);
      self.var_17c94bd4556610bb = var_1004aaa819b8dafe;
    }
  }
}

function function_f4432a6d8e12d35f() {
  if(getdvarint(@ "hash_bc392c231114be3e", 0)) {
    if(self.var_ac57ec603e3c0cec) {
      if(!isDefined(self.enemy)) {
        return;
      }

      var_9d65156c1526bf0a = spawnStruct();
      var_9d65156c1526bf0a.var_e6aef4471374c19 = self.enemy;
      var_9d65156c1526bf0a.origin = self.enemy.origin;
      var_9d65156c1526bf0a.radius = self.var_671d348f225c33c;
      var_9d65156c1526bf0a.var_f99653cb971f7164 = 0;
      var_9d65156c1526bf0a.var_9910091c915a7507 = getplayerinfluenceatposition(self.enemy.origin, 1);
      self.var_63b34440b85afcdd = gettime() + self.var_38f3a2d30cddab2a;
      self.var_c106054902055cfd = gettime() + 5000;
      level.var_9ff6d5cbb5b1becd[self getentitynumber()] = var_9d65156c1526bf0a;
      return var_9d65156c1526bf0a;
    }

    if(isDefined(self.var_e463f576fc860b07)) {
      var_9d65156c1526bf0a = spawnStruct();
      var_9d65156c1526bf0a.origin = self.var_e463f576fc860b07;
      var_9d65156c1526bf0a.radius = self.var_671d348f225c33c;
      var_9d65156c1526bf0a.var_f99653cb971f7164 = 0;

      if(isDefined(self.enemy)) {
        var_9d65156c1526bf0a.var_9910091c915a7507 = getplayerinfluenceatposition(self.enemy.origin, 1);
      } else {
        var_9d65156c1526bf0a.var_9910091c915a7507 = 0;
      }

      self.var_63b34440b85afcdd = gettime() + self.var_38f3a2d30cddab2a;
      self.var_c106054902055cfd = gettime() + 5000;
      level.var_9ff6d5cbb5b1becd[self getentitynumber()] = var_9d65156c1526bf0a;
      return var_9d65156c1526bf0a;
    }
  }

  var_9ff6d5cbb5b1becd = [];
  var_a9230a9277528281 = getaiarrayinradius(self.origin, self.var_a96b67a80f895e54, self.team);
  var_a9230a9277528281 = utility::array_removedead_or_dying(var_a9230a9277528281, 1);

  if(!isarray(var_a9230a9277528281) || var_a9230a9277528281.size == 0) {
    return;
  }

  if(getdvarint(@ "hash_bc392c231114be3e", 0)) {
    var_660b70b030064ff7 = level.var_9ff6d5cbb5b1becd[self getentitynumber()];
    level.var_9ff6d5cbb5b1becd[self getentitynumber()] = undefined;
  }

  var_9ff6d5cbb5b1becd = [];

  foreach(target in var_a9230a9277528281) {
    if(target == self) {
      continue;
    }

    if(target.var_66f3cbed3259b86f || target utility::ent_flag("spawn_animating") || target.var_75df36ef28a0d2cc && !target.var_f2bc035a31b7e81b utility::ent_flag("range_wait")) {
      continue;
    }

    var_119c6c17d6db9b8d = function_47c86977a18df38b(level.var_9ff6d5cbb5b1becd, target.origin);

    if(isDefined(var_119c6c17d6db9b8d)) {
      continue;
    }

    var_be3d7ac84b588173 = function_47c86977a18df38b(var_9ff6d5cbb5b1becd, target.origin);

    if(!isDefined(var_be3d7ac84b588173) || distance2dsquared(var_be3d7ac84b588173.origin, target.origin) > squared(self.var_9e9b24abbbbfac76)) {
      var_9d65156c1526bf0a = spawnStruct();
      var_9d65156c1526bf0a.var_e6aef4471374c19 = target;
      var_9d65156c1526bf0a.origin = target.origin;
      var_9d65156c1526bf0a.radius = self.var_671d348f225c33c;
      var_9d65156c1526bf0a.var_f99653cb971f7164 = 1;
      var_9d65156c1526bf0a.var_9910091c915a7507 = getinfluencedistanceatposition(target.origin);
      var_9d65156c1526bf0a.score = var_9d65156c1526bf0a.var_f99653cb971f7164 * self.var_b5264bb792a5caf5 + var_9d65156c1526bf0a.var_9910091c915a7507 + self.var_f088969d069758ac;
      var_9ff6d5cbb5b1becd[var_9ff6d5cbb5b1becd.size] = var_9d65156c1526bf0a;
      continue;
    }

    var_be3d7ac84b588173.var_f99653cb971f7164++;
    var_be3d7ac84b588173.score = var_be3d7ac84b588173.var_f99653cb971f7164 * self.var_b5264bb792a5caf5 + var_be3d7ac84b588173.var_9910091c915a7507 + self.var_f088969d069758ac;
  }

  var_49f88226d75cf123 = arraysort(var_9ff6d5cbb5b1becd, undefined, &function_d3cb0af34787b191);

  if(getdvarint(@ "hash_bc392c231114be3e", 0)) {
    self.var_63b34440b85afcdd = gettime() + self.var_38f3a2d30cddab2a;
    self.var_c106054902055cfd = gettime() + 5000;
  }

  return var_49f88226d75cf123;
}

function function_d3cb0af34787b191(a, b) {
  return a.score > b.score;
}

function function_be19bf0161341b13(var_d89f6942222346b3) {
  if(!isarray(var_d89f6942222346b3) || var_d89f6942222346b3.size == 0) {
    return;
  }

  var_e3b63c59f28bfc06 = undefined;
  var_93bc7fa0685ed086 = -1;

  foreach(area in var_d89f6942222346b3) {
    score = area.var_f99653cb971f7164 * self.var_b5264bb792a5caf5 + area.var_9910091c915a7507 + self.var_f088969d069758ac;

    if(score > var_93bc7fa0685ed086) {
      var_93bc7fa0685ed086 = score;
      var_e3b63c59f28bfc06 = area;
    }

    if(getdvarint(@ "hash_94fe2d66de772f4a", 0)) {
      utility::draw_circle(area.origin, area.radius, (1, 0, 0), 1, 0, 120);
      print3d(area.origin, score, (1, 0, 0), 1, 1, 120, 1);
    }
  }

  return var_e3b63c59f28bfc06;
}

function function_202699de918c3a3b() {
  if(!isDefined(self.var_b4c7fcee0d3f489a)) {
    return true;
  }

  pathdist = self pathdisttogoal();

  if(pathdist < 5 && self.var_63b34440b85afcdd < gettime()) {
    return true;
  }

  if(self.var_c106054902055cfd < gettime()) {
    return true;
  }

  return false;
}

function function_835add32a67f5319() {
  var_6af7b9d4279ba36 = [];
  var_6af7b9d4279ba36[0] = "<dev string:x164>";
  var_6af7b9d4279ba36[1] = "<dev string:x16a>";
  var_6af7b9d4279ba36[2] = "<dev string:x177>";
  var_6af7b9d4279ba36[3] = "<dev string:x18a>";
  var_6af7b9d4279ba36[4] = "<dev string:x197>";
  var_6af7b9d4279ba36[7] = "<dev string:x19e>";
  devgui::function_9082edeb5db93280("<dev string:x1b3>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1cd>", "<dev string:x1dc>", &function_2f1f4082999f0dc9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1f0>", "<dev string:x20a>", &function_6a589a74a25c22b2);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x228>");

  foreach(i, v in var_6af7b9d4279ba36) {
    devgui::function_cd4e263c1f3018ae(v, "<dev string:x257>" + i, &function_2e6e034a0b934a69);
  }

  devgui::function_cd4e263c1f3018ae("<dev string:x26d>", "<dev string:x27f>", &function_2e6e034a0b934a69);
  devgui::function_77df7fe7dd273e10();
}

function private function_2f1f4082999f0dc9() {
  devgui::function_3f8a26ec96988e80("<dev string:x297>", @ "hash_80faa777c33aade8");
}

function private function_2e6e034a0b934a69(params) {
  state_index = int(params[0]);
  setDvar(@ "hash_7bacd197b9d0c4c6", state_index);
}

function private function_709eab2489f477ad(text, pos) {
  if(getdvarint(@ "hash_80faa777c33aade8", 0)) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, text, (1, 0, 0));
  }
}

function private function_6a589a74a25c22b2() {
  devgui::function_3f8a26ec96988e80("<dev string:x2aa>", @ "hash_94fe2d66de772f4a");
}

# /