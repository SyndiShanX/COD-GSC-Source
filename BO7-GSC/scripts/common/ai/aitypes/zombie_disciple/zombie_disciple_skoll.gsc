/*******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_disciple\zombie_disciple_skoll.gsc
*******************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_4fa22bc28608e9bd;
#using scripts\common\ai\aitypes\zombie_disciple\zombie_disciple_passive_spawn.gsc;
#using script_63647a1499c0ba49;
#using script_667342288b9d34f2;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using script_7729cb692e91498a;
#using script_7ea6a500235b9e44;
#using script_ac32c5a74321662;
#using scripts\asm\asm_bb;
#using scripts\common\ai\aitypes\zombie_disciple\zombie_disciple;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace zombie_disciple_skoll;

function precache(classname, aitypescriptbundle) {
  zombie_disciple::precache(classname, aitypescriptbundle);
  namespace_81011b553af20788::function_8beffe11995644ce(aitypescriptbundle);
  namespace_f2cf5f122ca519c4::function_d4599956e62b3c9a(aitypescriptbundle);
  namespace_a081b0c1b6e9c2c7::function_d57a6a86c7458019(aitypescriptbundle);
  namespace_3b954f441c8b967c::function_a4223c013b08ac4a(aitypescriptbundle);
}

function private function_344167e2ca0b83f7(params) {
  namespace_3b954f441c8b967c::function_3a8c36860e641e85();
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_a5e8e706e38309c9);
  namespace_4505b2cf75d7d256::function_17a7f10d4c86dd8f();

  function_835add32a67f5319();
}

function function_a33de56159496f44(taskid) {
  callback::add("on_first_ai_init", &function_344167e2ca0b83f7);
  level.var_9ff6d5cbb5b1becd = [];

  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_88d0d97a1ef0b8d7) {
    self.var_845a0792dc9e9059 = "defensive";
  }

  self.var_a96b67a80f895e54 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5802874d310669c3;
  self.var_38f3a2d30cddab2a = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_94259c3c1d6121b8));
  self.var_9e9b24abbbbfac76 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a185808e9f04d7e2;
  self.var_671d348f225c33c = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_2449ca1c5c7d9393;
  self.var_b5264bb792a5caf5 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_428f63e6a985000f;
  self.var_f088969d069758ac = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e3318d8c530a3346;
  self.var_90f1944e4d0eedc = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_38e262458e926366;
  self.var_f50b5cb59a26a35e = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_bb446834b4950845;
  self.var_5e78828c227eff0d = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.ondeathradius;
  self.var_d9e5a69986ecfae2 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_48e8d6834a772847;
  self.var_32c0abcf360818e8 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6d882b80226f8fb5;
  self.var_3a993d9a6fae6fd0 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_c8f5a550dae755ab;
  self.var_6fb6199a91f720a2 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_8fc37b22b001e50b;
  self.var_62d9295943459390 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e99dff9f1fdbc4c7;
  self.var_a45189ff1e34f63c = 0;
  namespace_81011b553af20788::function_5012296bfc157445();
  namespace_3b954f441c8b967c::function_5873bb5a72900d81();
  zombie_disciple::function_d787cfad2ad1ada7(6, &function_dfb71d2a74f557eb, &function_af13c97774b88b6e, &function_cb60b2ce0c1e03bf);
  zombie_disciple::function_d787cfad2ad1ada7(7, &function_7d7da2fe949ae7da, &function_40b8483993d307d, &function_5eee5324fe5365ec);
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

function ZombieDiscipleShouldPassivespawn(taskid, params) {
  if(self.var_66f3cbed3259b86f) {
    return anim.failure;
  }

  if(!utility::ent_flag("ai_init_complete")) {
    return anim.failure;
  }

  if(self.var_ac57ec603e3c0cec) {
    return anim.failure;
  }

  if(isDefined(self getaiblackboarddynamic("passive_spawn_cooldown")) && self getaiblackboarddynamic("passive_spawn_cooldown") > gettime()) {
    return anim.failure;
  }

  callback::callback("disciple_check_round_spawn_limits_requested");
  var_7ed4f55e9c7dad6 = getdvarint(@ "hash_4b493d00882d3469", -1);

  if(var_7ed4f55e9c7dad6 > -1 && self.var_7b40098f6851862a.size >= var_7ed4f55e9c7dad6) {
    return anim.failure;
  }

  if(self.var_7b40098f6851862a.size >= self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7cf1769bc152b02) {
    return anim.failure;
  }

  if(namespace_9d8e359c3b1041e5::getfreeaicount_sharedfunc() < 1) {
    return anim.failure;
  }

  if(isDefined(self.var_a45189ff1e34f63c) && !self.var_a45189ff1e34f63c) {
    return anim.failure;
  }

  self.var_7b40098f6851862a = function_46f9072493651dc9(self.var_7b40098f6851862a);

  if(self.var_7b40098f6851862a.size >= self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5c33d1ac4b18a9f2) {
    return anim.failure;
  }

  thread namespace_81011b553af20788::function_e5b935ab2d04526c();
  return anim.success;
}

function ZombieDiscipleShouldForceEvolution(taskid, params) {
  if(self.var_66f3cbed3259b86f) {
    return anim.failure;
  }

  if(!utility::ent_flag("ai_init_complete")) {
    return anim.failure;
  }

  if(self.var_ac57ec603e3c0cec) {
    return anim.failure;
  }

  if(self._blackboard.var_d4512652c6056e7e != 7 && self._blackboard.var_d4512652c6056e7e != 3) {
    return anim.failure;
  }

  if(gettime() < self.var_782ca4f832080896) {
    return anim.failure;
  }

  self.var_91ad9fe5fbf8a649 = namespace_f2cf5f122ca519c4::function_b8c0ff578e3412();
  callback::callback("disciple_check_round_spawn_limits_requested");

  if(!namespace_f2cf5f122ca519c4::can_force_evolution()) {
    self.var_91ad9fe5fbf8a649 = undefined;
    return anim.failure;
  }

  thread function_52c4a7fa8f71e5cc();
  self.var_91ad9fe5fbf8a649.var_a983686954b241f5 = 1;
  namespace_f2cf5f122ca519c4::function_1f91b659661972d5();
  self.var_91ad9fe5fbf8a649.var_287ea4c2debf2264 = gettime() + self.force_evolution_cooldown;
  return anim.success;
}

function function_52c4a7fa8f71e5cc() {
  self notify(#"hash_f609ee7c56f342ac");
  self endon(#"hash_f609ee7c56f342ac");
  self endon(#"death");
  self endon(#"hash_bc5cf67a08651478");
  self.var_91ad9fe5fbf8a649 waittill(#"death");
  self.var_91ad9fe5fbf8a649 = undefined;
}

function ZombieDiscipleShouldScreamAttack(taskid, params) {
  return namespace_a081b0c1b6e9c2c7::can_scream_attack() ? anim.success : anim.failure;
}

function function_a5e8e706e38309c9(params) {
  level.var_9ff6d5cbb5b1becd[self getentitynumber()] = undefined;

  if(!isDefined(level.var_120899944db347b7)) {
    level.var_120899944db347b7 = throttle::throttle_initialize("disciple_on_death_effect");
  }

  round_number = zombie_utils::function_4bf8f8029470b1a();
  var_bf311a89c929edce = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_number);
  var_b5bb57e1e2f6bbb1 = arraycombine(self.var_1629dcb960803248, self.var_7b40098f6851862a, self.var_94491c9cc3c8f006, self.var_e5e12423824e90f2);
  var_b5bb57e1e2f6bbb1 = function_5713d46873b29625(var_b5bb57e1e2f6bbb1);
  var_b5bb57e1e2f6bbb1 = utility::array_removedead_or_dying(var_b5bb57e1e2f6bbb1);
  self.allowfriendlyfire = 1;

  foreach(ai in var_b5bb57e1e2f6bbb1) {
    if(!isalive(ai)) {
      if(ai.disciple_parent == self) {
        ai.disciple_parent = undefined;
      }

      continue;
    }

    if(ai.aicategory == "special") {
      ai thread function_ac39de82062966b0(self.origin, self.var_3a993d9a6fae6fd0, var_bf311a89c929edce, self.var_d9e5a69986ecfae2);
      continue;
    }

    if(ai.aicategory == "elite" || ai.aicategory == "hvt") {
      ai thread function_848b4e91298402c(self.origin, self.var_62d9295943459390, var_bf311a89c929edce, self.var_6fb6199a91f720a2);
      continue;
    }

    ai thread function_1f6bf08130e28192(self.origin, self.var_32c0abcf360818e8, var_bf311a89c929edce, self.var_4151d052dea500db);
  }

  self notify(#"hash_225e213844501190");
}

function function_848b4e91298402c(var_c770061daa16ca81, var_772501ce9a0c24da, var_bf311a89c929edce, var_8bd444d2097f426c) {
  self endon(#"death");
  wait 2.5;
  throttle::throttle_wait_in_queue(level.var_120899944db347b7, self);
  zombie_stun::stun_ai(var_772501ce9a0c24da);
  damage = var_bf311a89c929edce * var_8bd444d2097f426c;
  self dodamage(damage, var_c770061daa16ca81, undefined, undefined, "MOD_PROJECTILE_SPLASH", undefined);
  utility::function_32b24db3127bff40("injected", "injected_off");
  self.disciple_parent = undefined;
  self.var_813122b42467de81 = undefined;
}

function function_ac39de82062966b0(var_c770061daa16ca81, var_772501ce9a0c24da, var_bf311a89c929edce, var_8bd444d2097f426c) {
  self endon(#"death");
  wait 2.5;
  throttle::throttle_wait_in_queue(level.var_120899944db347b7, self);
  zombie_stun::stun_ai(var_772501ce9a0c24da);
  damage = var_bf311a89c929edce * var_8bd444d2097f426c;
  self dodamage(damage, var_c770061daa16ca81, undefined, undefined, "MOD_PROJECTILE_SPLASH", undefined);
  utility::function_32b24db3127bff40("injected", "injected_off");
  self.disciple_parent = undefined;
  self.var_813122b42467de81 = undefined;
}

function function_1f6bf08130e28192(var_c770061daa16ca81, var_772501ce9a0c24da, var_bf311a89c929edce, var_8bd444d2097f426c) {
  self endon(#"death");
  wait 2.5;
  throttle::throttle_wait_in_queue(level.var_120899944db347b7, self);
  zombie_stun::stun_ai(var_772501ce9a0c24da);
  damage = self.maxhealth * var_8bd444d2097f426c;

  if(issubstr(self.subclass, "zombie_base") && self.health <= damage) {
    namespace_b76ff2659823e89d::dismember_head(1);
  }

  self dodamage(damage, var_c770061daa16ca81, undefined, undefined, "MOD_PROJECTILE_SPLASH", undefined);
  namespace_659599414270bd0a::function_80623a2279a4d888();

  if(utility::ent_flag("disciple_injected")) {
    namespace_3b954f441c8b967c::function_f36332de3f55dc5f();
  }

  utility::function_32b24db3127bff40("injected", "injected_off");
  self.disciple_parent = undefined;
  self.var_813122b42467de81 = undefined;
}

function function_dfb71d2a74f557eb() {
  function_b1a8e724ee4662e0();

  groups = zombie_disciple::function_f4432a6d8e12d35f();
  self.var_b4c7fcee0d3f489a = zombie_disciple::function_be19bf0161341b13(groups);
  level.var_9ff6d5cbb5b1becd[self getentitynumber()] = self.var_b4c7fcee0d3f489a;

  if(isDefined(self.var_b4c7fcee0d3f489a.var_e6aef4471374c19)) {
    asm_bb::bb_requestmovetype("run");
    self function_f2fdf8ef124744e8(2, self.var_b4c7fcee0d3f489a.var_e6aef4471374c19);
  }
}

function function_af13c97774b88b6e() {
  if(isDefined(self.var_b4c7fcee0d3f489a)) {
    namespace_7143065cf1b062e3::function_49e69160997ef8d6();

    if(zombie_disciple::function_202699de918c3a3b()) {
      groups = zombie_disciple::function_f4432a6d8e12d35f();
      self.var_b4c7fcee0d3f489a = zombie_disciple::function_be19bf0161341b13(groups);
      level.var_9ff6d5cbb5b1becd[self getentitynumber()] = self.var_b4c7fcee0d3f489a;

      if(isDefined(self.var_b4c7fcee0d3f489a.var_e6aef4471374c19)) {
        self function_f2fdf8ef124744e8(2, self.var_b4c7fcee0d3f489a.var_e6aef4471374c19);
      }
    }
  }

  if(getdvarint(@ "hash_ea7ea00e56dec3b9", 0)) {
    utility::draw_circle(self.origin, self.var_a96b67a80f895e54, (0, 0, 1), 1);
    utility::draw_circle(self.var_b4c7fcee0d3f489a.origin, self.var_b4c7fcee0d3f489a.radius, (0, 1, 0), 1);

    if(isDefined(self.var_e463f576fc860b07)) {
      utility::draw_circle(self.var_e463f576fc860b07, self.var_6b5c9b282f7ef791, (1, 0, 1), 1);
      print3d(self.var_e463f576fc860b07, "<dev string:x24>", (1, 0, 0), 1, 1, 120, 1);
    }
  }

  var_59d2648db909ddd2 = namespace_d4e7a14ee55bd048::function_766769d2750f286f();

  if(isDefined(var_59d2648db909ddd2)) {
    self.var_59d2648db909ddd2 = var_59d2648db909ddd2;
    return 1;
  }

  if(isDefined(self.var_91ad9fe5fbf8a649)) {
    return 7;
  }

  if(zombie_disciple::function_ae8129851e53d2ef()) {
    return 2;
  }

  if(zombie_disciple::function_384296a688cfa34a(self.var_b4c7fcee0d3f489a, self.var_c20695ed7fc0afe7 * 0.25)) {
    return 5;
  }

  if(zombie_disciple::function_55924d325abaf8c5()) {
    return 4;
  }

  return 0;
}

function function_cb60b2ce0c1e03bf() {
  self clearbtgoal(2);
  self.var_b4c7fcee0d3f489a = undefined;
}

function function_7d7da2fe949ae7da() {
  self function_f2fdf8ef124744e8(2, self.var_91ad9fe5fbf8a649);
}

function function_40b8483993d307d() {
  namespace_7143065cf1b062e3::function_49e69160997ef8d6();

  if(!isalive(self.var_91ad9fe5fbf8a649) || zombie_disciple::function_7e89c2b6e30b1cf3(self.var_91ad9fe5fbf8a649.origin)) {
    return zombie_disciple::function_f607ec3a99346056();
  }

  var_69f7b0d9c6a5fd94 = spawnStruct();
  var_69f7b0d9c6a5fd94.origin = vectorNormalize(self.var_91ad9fe5fbf8a649.origin - self.origin) * 400;

  if(zombie_disciple::function_384296a688cfa34a(var_69f7b0d9c6a5fd94, self.var_c20695ed7fc0afe7 * 0.25)) {
    return 5;
  }
}

function function_5eee5324fe5365ec() {
  self clearbtgoal(2);
  self.var_245cab163736d1b8 = undefined;
}

function function_835add32a67f5319() {
  devgui::function_9082edeb5db93280("<dev string:x32>");
  devgui::function_eaac4ba4b3caf621("<dev string:x4c>", @ "hash_91845ec9bcb2582d");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x60>", "<dev string:x76>", &function_ea90a13538922afa);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7e>", "<dev string:x95>", &function_2e8bd1df33064119);
  devgui::function_eaac4ba4b3caf621("<dev string:x9e>", @ "hash_69344bf02dda50a4");
  devgui::function_eaac4ba4b3caf621("<dev string:xbe>", @ "hash_bc392c231114be3e");
  devgui::function_77df7fe7dd273e10();
}

function private function_b1a8e724ee4662e0() {
  dvar_val = getdvarint(@ "hash_91845ec9bcb2582d", -1);

  if(dvar_val > 0) {
    namespace_a081b0c1b6e9c2c7::function_ac57ec603e3c0cec(dvar_val);
    return;
  }

  namespace_a081b0c1b6e9c2c7::function_8eae05addfac334a();
}

function private function_ea90a13538922afa() {
  player = level.player;
  eye_pos = player getEye();
  end_pos = player getEye() + anglesToForward(player.angles) * 1000;
  trace_contents = trace::create_character_contents();
  trace = trace::ray_trace(eye_pos, end_pos, player, trace_contents);

  if(!isDefined(trace["<dev string:xdf>"])) {
    iprintlnbold("<dev string:xe6>");
    return;
  }

  hitent = trace["<dev string:xdf>"];

  if(!issubstr(hitent.subclass, "<dev string:xff>")) {
    iprintlnbold("<dev string:x10f>");
    return;
  }

  hitent namespace_3b954f441c8b967c::function_ea90a13538922afa();
}

function private function_2e8bd1df33064119() {
  player = level.player;
  eye_pos = player getEye();
  end_pos = player getEye() + anglesToForward(player.angles) * 1000;
  trace_contents = trace::create_character_contents();
  trace = trace::ray_trace(eye_pos, end_pos, player, trace_contents);

  if(!isDefined(trace["<dev string:xdf>"])) {
    iprintlnbold("<dev string:xe6>");
    return;
  }

  hitent = trace["<dev string:xdf>"];

  if(!issubstr(hitent.subclass, "<dev string:xff>")) {
    iprintlnbold("<dev string:x10f>");
    return;
  }

  hitent namespace_3b954f441c8b967c::function_2e8bd1df33064119();
}

# /