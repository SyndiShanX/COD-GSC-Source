/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_galileo\zombie_galileo.gsc
***********************************************************************/

#using scripts\common\ai\aitypes\zombie_galileo\zombie_galileo_move.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\zombie_galileo\zombie_galileo_holographic_attraction.gsc;
#using scripts\common\ai\aitypes\zombie_galileo\zombie_galileo_audio.gsc;
#using scripts\common\ai\aitypes\zombie_galileo\zombie_galileo_medal.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_ranged_attack.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\anim\dialogue;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\common\ai;
#using scripts\common\ai\aitypes\zombie_galileo\zombie_galileo_metabones;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_galileo;

function precache(classname, aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("galileo_drone_shield_beam_vfx", settings.var_b53878c49664f53d);
    utility::add_fx(#"hash_2060f860ec415399", settings.var_180fb55357b73dbc);
  }

  var_b7153e6bdabcdf7d = getscriptbundle("zombieaisettings:" + aitypescriptbundle.zombieaisetting);

  if(var_b7153e6bdabcdf7d.var_797c1121c94f9afb) {
    utility::add_fx(#"hash_92e8087893f2f8b9", var_b7153e6bdabcdf7d.var_797c1121c94f9afb);
  }
}

function private function_7314ef48440ac6ba(params) {
  if(self.immune) {
    if(isDefined(params.vpoint)) {
      var_ea67cfe20592bd6d = utility::getfx(#"hash_92e8087893f2f8b9");

      if(var_ea67cfe20592bd6d) {
        playFX(var_ea67cfe20592bd6d, params.vpoint, params.vdir ? params.vdir * -1 : undefined);
      }
    }

    return 0;
  }

  return params.idamage;
}

function private function_cfbb84b3d7bc65b8(params) {
  namespace_e47379e1ff874e96::function_d0eff41dd77b3b53();
  namespace_f887d3c5130e5803::function_3cbb35fca89f7320();
  namespace_dc7a7cf054decf5b::function_96a6cb0c0b5c98de();
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_39b3ddc702148a9d);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add(#"long_teleport", &function_cc8515417e09227e);
  level callback::add(#"hash_8a9074faaf7b732f", &function_b0f8cce4da821455);
  level callback::add(#"player_spawned", &on_player_spawn);
  namespace_5096037c056be12a::function_6a00ce83890d953b();

  function_effd78cc53889141();
}

function private function_8cf08144ab96b713(params) {}

function function_beddf72430c0f9c3(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  callback::add("on_first_ai_init", &function_cfbb84b3d7bc65b8);
  callback::add("on_zombie_ai_killed", &function_8cf08144ab96b713);
  self.var_33d9fb83f023e633 = 1;
  self.potential_enemies = [];
  self.drones = [];
  self function_10006c8216ad87fd("focus_behaviors", "fsm", "no_focus");
  var_1b652d02be372d9a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.floatheight;
  self function_786bb6aa1b76c7ee("default_float_height", var_1b652d02be372d9a);
  self.var_cdf48282bb6d1237 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_cdf48282bb6d1237;
  self.var_26f8ce7f8dabf777 = 1;
  function_32c9b428901d65da(1);
  function_830973e223894959();
  zombie_melee::function_81d434ad7966b6f4();
  namespace_e47379e1ff874e96::function_829b97c27861c06b();
  namespace_96f746e657c877bf::function_db81cd93849689a8();
  namespace_f887d3c5130e5803::function_cf7225d4aeed3506();
  namespace_dc7a7cf054decf5b::function_a7e7cf26c29cc4a8();
  zombie_utils::function_dfae6a5bd222c586(&function_7314ef48440ac6ba);
  thread initscriptable();

  if(!level.var_37401c80961cea2b) {
    zombie_galileo_metabones::function_a65462969ca9f506();
  }

  utility::registersharedfunc(#"zombie_galileo", #"hash_76210cd74bf2bcec", &function_edc21fcd9fbe00bf);
  utility::registersharedfunc(#"zombie_galileo", #"deploy", &DEPLOY);

  level.var_afcc446bfb264ca7 = self;
  level.var_afcc446bfb264ca7 function_4ee79f43308228d3();

  return anim.success;
}

function initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();

  if(self isscriptable()) {
    zombie_galileo_metabones::function_db82cd1d362b32bd();
    utility::function_32b24db3127bff40(#"base", "base_on");
    utility::function_32b24db3127bff40(#"drone_shield", "off");
    utility::function_32b24db3127bff40(#"teleport", "off");
    utility::function_32b24db3127bff40(#"power", "off");
  }
}

function function_1b18ce7f09f20116() {
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  new_health = int(namespace_9d8e359c3b1041e5::function_870440d8340968c0(self.subclass, round_difficulty));

  if(new_health > self.maxhealth) {
    var_3f2e530d6e2c76c0 = self.health / self.maxhealth;
    ai::function_38dbe69f03da5207(new_health);
    self.health = int(self.maxhealth * var_3f2e530d6e2c76c0);
  }

  if(self.drones && self.drones.size > 0) {
    var_fac4837a299ede06 = function_7ac7b2334c47a190();
    var_5a8c3499a4cad9b6 = int(var_fac4837a299ede06 / self.drones.size);

    foreach(drone in self.drones) {
      var_3f2e530d6e2c76c0 = drone.health / drone.maxhealth;
      drone ai::function_38dbe69f03da5207(var_5a8c3499a4cad9b6);
      drone.health = int(drone.maxhealth * var_3f2e530d6e2c76c0);
    }
  }
}

function function_edc21fcd9fbe00bf(fraction) {
  if(isnumber(fraction)) {
    self.var_ce703f62d02cf998 = fraction;
    namespace_e47379e1ff874e96::function_47e5471e1c7bfde5();
  }
}

function private function_7ac7b2334c47a190() {
  var_1f591579594c9ac8 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f44e0d2d36694c5f;
  var_89d3d6e199eec675 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_2b65e917bd2bcf8c;
  var_8d6fffbd5f8f5e2e = min(int(self.maxhealth * var_1f591579594c9ac8), var_89d3d6e199eec675);
  return var_8d6fffbd5f8f5e2e;
}

function private function_b0f8cce4da821455(params) {
  params.victim thread function_d31069f7d1600946();
}

function private on_player_spawn(params) {
  thread function_d31069f7d1600946();
}

function private function_d31069f7d1600946() {
  self notify(#"hash_1ebc514f1a53cb7e");
  self endon(#"hash_1ebc514f1a53cb7e");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.var_c966b63c8a2e3877 = 1;
  wait 5;

  if(self) {
    self.var_c966b63c8a2e3877 = undefined;
  }
}

function function_39b3ddc702148a9d(params) {
  if(!self getaiblackboarddynamic("is_galileo_in_combat")) {
    thread function_6106eb0cb427b9d8(params);
  }
}

function function_d317ff95fb386140(player, var_8918ae8c5fd5bdbe) {
  self notify(#"hash_b288b31ddbba7e83");
  self endon(#"hash_b288b31ddbba7e83");
  level endon(#"game_ended");
  self endon(#"death");

  if(isPlayer(player) && isalive(player)) {
    self function_786bb6aa1b76c7ee("is_galileo_under_attack", 1);
    zombie_utils::function_943c4490a2b966c8(player, "galileo_force_attack_player", 100);
    wait var_8918ae8c5fd5bdbe;
    self function_786bb6aa1b76c7ee("is_galileo_under_attack", 0);
    zombie_utils::function_943c4490a2b966c8(undefined, "galileo_force_attack_player", 100);
  }
}

function private function_6106eb0cb427b9d8(params) {
  self notify(#"hash_3bdf7c49bf0b41f1");
  self endon(#"hash_3bdf7c49bf0b41f1");
  level endon(#"game_ended");
  self endon(#"death");

  if(!self getaiblackboarddynamic("is_galileo_under_attack")) {
    if(isDefined(params.eattacker)) {
      params.eattacker.var_c966b63c8a2e3877 = undefined;
    }

    if(params.smeansofdeath == "MOD_ELEMENTAL_TOXIC") {
      return;
    }

    if(isDefined(self.enemy)) {
      self function_786bb6aa1b76c7ee("is_galileo_under_attack", 1);
      wait 2;
      self function_786bb6aa1b76c7ee("is_galileo_under_attack", 0);
    }
  }
}

function function_c67721396274e837(taskid) {
  ai::function_b60d6069848011a2("galileo_has_no_enemy_in_sight", 15000);
  thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("combat_engaged", "combat_engaged_end", undefined, undefined, "combat_intro_animating");
  namespace_dc7a7cf054decf5b::function_a1facf180db60d06("dx_zm_agal_aiga_gali_agid");
  utility::function_7c10ea82c1e305b8("scan_vfx", "combat");
  thread function_4ee9c93d83aeb47c();
  thread function_a468095ac7189032();
  thread function_47ed6734593951d5();
  thread function_6f0a017fd1622a48();
  self.rightaimlimit = -90;
  self.leftaimlimit = 90;
  self.upaimlimit = -89;
  self.downaimlimit = 45;
  self.combatstarttime = gettime();
  return anim.success;
}

function function_b59177f6541aa210(taskid, params) {
  ai::function_b60d6069848011a2("galileo_has_no_enemy_in_sight", 15000);
  return anim.success;
}

function function_d0acc6d20a387c0f(taskid, params) {
  potential_enemies = self function_f017e352a29a57a1(self.origin, 1500, 1);
  self.potential_enemies = [];

  foreach(target in potential_enemies) {
    if(!target.var_c966b63c8a2e3877 && !target.inlaststand) {
      self.potential_enemies[self.potential_enemies.size] = target;
    }
  }

  if(self.potential_enemies.size > 0 && self.enemy) {
    self.var_ba30e962f11c0779 = undefined;
    return anim.failure;
  }

  if(!self.var_ba30e962f11c0779) {
    self.var_ba30e962f11c0779 = gettime();
  }

  if(utility::time_has_passed(self.var_ba30e962f11c0779, 2)) {
    self.var_ba30e962f11c0779 = undefined;
    return anim.success;
  }

  return anim.failure;
}

function private function_7967b606bd03ebf0(params) {
  body = zombie_utils::function_4e99fb1239980783(params);

  if(isDefined(body)) {
    body endon(#"corpse_deleted");
    death_time = 2;

    if(self.asmname) {
      var_6acc7b81b5df3dd9 = asm::asm_getanim(self.asmname, "death");
      death_anim = asm::asm_getxanim("death", var_6acc7b81b5df3dd9);
      death_time = getanimlength(death_anim);
    }

    var_3f73b9e72695d35e = death_time;
    params.body setcorpseforceremovetimer(var_3f73b9e72695d35e);
    body utility::function_7c10ea82c1e305b8("death", "death");
    body utility::delaythread(2.5, &utility::function_7c10ea82c1e305b8, "death_portal", "death_portal");
    wait var_3f73b9e72695d35e;
    waitframe();

    if(body) {
      body delete();
    }
  }
}

function is_in_combat() {
  return self.var_da70eaab8c150c82;
}

function function_84919f8f8db67077(location) {
  if(self.teleporting) {
    return;
  }

  if(self.var_3ef614a18ebfc60c) {
    thread function_d8ace1e6ddf7c585(location);
    return;
  }

  thread function_7c1de1ba280ee381(location);
}

function private function_d8ace1e6ddf7c585(location) {
  level endon(#"game_ended");
  self endon(#"death");
  function_10181ebc5b311b1b();

  if(!utility::flag("mq_vo_galileo_lockdown")) {
    namespace_dc7a7cf054decf5b::function_a1facf180db60d06("dx_zm_agal_aiga_gali_agtlp");
  } else {
    level thread function_c29ad2715a12097b();
  }

  utility::function_7c10ea82c1e305b8(#"teleport", "out");
  playsoundatpos(self.origin, #"hash_a5f27e5550893064");
  waitframe();
  thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("teleport", "teleport_end", undefined, undefined, "teleport_animating");
  wait 0.5;
  self forceteleport(location);
  waitframe();

  if(!self.var_da70eaab8c150c82) {
    thread function_6106eb0cb427b9d8();
  }

  waitframe();
  playsoundatpos(self.origin, #"hash_a75623c2671ba7bf");
  utility::function_7c10ea82c1e305b8(#"teleport", "in");
  function_83bcc4c8af82800b();
}

function private function_c29ad2715a12097b() {
  wait 1.75;

  if(isDefined(level.var_2f39dab6de1e397d.galileo)) {
    level.var_2f39dab6de1e397d.galileo thread dialogue::say("dx_zm_rumn_3opm_gali_rm3ldst", undefined, undefined, undefined, 1);
  }
}

function private function_7c1de1ba280ee381(location) {
  level endon(#"game_ended");
  function_10181ebc5b311b1b();
  utility::function_7c10ea82c1e305b8("death_portal", "death_portal");
  wait 0.5;
  self forceteleport(location);
  function_83bcc4c8af82800b();
}

function private function_10181ebc5b311b1b() {
  self notify(#"teleporting");
  self.teleporting = 1;
  self.var_4b401c741a6e65de = 0;
}

function private function_83bcc4c8af82800b() {
  self.teleporting = 0;
  self notify(#"teleported");
}

function private function_cc8515417e09227e(params) {
  function_10181ebc5b311b1b();
  function_83bcc4c8af82800b();
}

function DEPLOY(start_point) {
  if(start_point) {
    self.var_14dd45c5700cf4b3 = start_point;
  }

  self.var_98cd6c142e4680f9 = 1;
  thread function_59fce2d761088455();
}

function function_59fce2d761088455() {
  level endon(#"game_ended");
  self endon(#"death");
  on_galileo_immune();
  thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("spawn", "spawn_end", undefined, undefined, "spawn_animating");
  self waittill(#"spawn_end");
  on_galileo_non_immune();
}

function power_on() {
  level endon(#"game_ended");
  self endon(#"death");
  function_32c9b428901d65da(1);
  self function_f2df0257c63f229("death_disc_thrown");
  val::reset_all("galileo_power_state");
  utility::function_7c10ea82c1e305b8(#"base", "base_on");
  utility::function_32b24db3127bff40("death", "off");
  utility::function_7c10ea82c1e305b8(#"power", "off");
  self enableaimassist();
  thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("power_up", "power_up_end", undefined, undefined, "power_up_animating");
  asm_bb::bb_clearanimScripted();
  callback::callback("on_galileo_power_on");
}

function private function_32c9b428901d65da(power_on) {
  self.var_3ef614a18ebfc60c = power_on;
  self function_786bb6aa1b76c7ee("is_galileo_power_on", power_on);
}

function power_off(params) {
  self notify(#"clear_combat");
  function_32c9b428901d65da(0);
  self function_786bb6aa1b76c7ee("death_disc_thrown", 1);
  val::set("galileo_power_state", "ignoreall", 1);
  val::set("galileo_power_state", "damage", 0);
  val::set("galileo_power_state", "allow_movement", 0);
  val::set("galileo_power_state", "show_healthbar", 0);
  val::set("galileo_power_state", "death", 0);
  val::set("galileo_power_state", "ignoreme", 1);
  val::set("galileo_power_state", "ignore_ufogun", 1);
  asm::asm_setstate("death_generic");
  self disableaimassist();
  utility::function_32b24db3127bff40("death", "death");
  utility::function_32b24db3127bff40("death_portal", "off");
  utility::function_7c10ea82c1e305b8("scan_vfx", "off");
  utility::function_7c10ea82c1e305b8("head_beam", "off");
  utility::function_7c10ea82c1e305b8("drone_shield", "off");
  utility::function_7c10ea82c1e305b8("holographic_drone", "off");
  utility::function_7c10ea82c1e305b8("scan_sfx", "off");
  utility::function_7c10ea82c1e305b8("sfx_overheat", "off");
  utility::function_7c10ea82c1e305b8("ww_ruby_encircling", "off");
  utility::function_7c10ea82c1e305b8(#"base", "base_off");
  utility::function_7c10ea82c1e305b8(#"power", "power_off");
  self.health = self.maxhealth;
  callback::callback("on_galileo_power_off", params);
}

function function_7521809d2a4f433d() {
  return self.var_324dc5d0eb3f7f40;
}

function function_3ef614a18ebfc60c() {
  return self.var_3ef614a18ebfc60c;
}

function toggle_enraged(enraged) {
  self.var_324dc5d0eb3f7f40 = enraged;
  self function_786bb6aa1b76c7ee("is_galileo_in_enrage", enraged);
  self notify(#"toggle_enraged");

  if(enraged) {
    zombie_utils::function_a8ce00e0448cb6f0("run", #"hash_d5ec249de62e3386", 32);
    return;
  }

  zombie_utils::function_a8ce00e0448cb6f0(undefined, #"hash_d5ec249de62e3386", 32);
}

function function_bb2b5a94137c6792(count) {
  drones = [];

  for(i = 0; i < count; i++) {
    ground_pos = function_4a45ee21806bb856() + (0, 0, 10);
    height = max(self.origin[2] + randomfloatrange(70, 110), ground_pos[2]);
    spawn_pos = (ground_pos[0], ground_pos[1], height);
    traceresult = trace::ray_trace(ground_pos, spawn_pos, self);
    hit = traceresult["fraction"] < 0.95;

    if(hit && isDefined(traceresult["position"])) {
      hit_pos = traceresult["position"];
      spawn_pos = hit_pos - (0, 0, 10);
    }

    drones[i] = spawn("script_model", spawn_pos);
    drones[i] setModel("c_sat_zmb_galileo_drone_mq_prototype");
    drones[i].angles = self.angles;
  }

  return drones;
}

function private function_a468095ac7189032() {
  self notify(#"hash_d304da77b5b4e766");
  self endon(#"hash_d304da77b5b4e766");
  level endon(#"game_ended");
  self endon(#"death");

  while(self.var_da70eaab8c150c82) {
    if(isDefined(self.var_3b1538350890a758) && !self.var_324dc5d0eb3f7f40) {
      self notify(#"clear_combat");
      break;
    }

    wait 1;
  }
}

function private function_4ee9c93d83aeb47c() {
  self notify(#"hash_bdb928b3e72faac5");
  self endon(#"hash_bdb928b3e72faac5");
  level endon(#"game_ended");
  self endon(#"death");
  self.var_da70eaab8c150c82 = 1;
  self waittill(#"clear_combat");

  if(self) {
    self.rightaimlimit = 0;
    self.leftaimlimit = 0;
    self.upaimlimit = 0;
    self.downaimlimit = 0;

    if(self.var_3ef614a18ebfc60c) {
      thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("combat_exit", "combat_exit_end", undefined, undefined, "combat_exit_animating");
    }

    self.var_da70eaab8c150c82 = undefined;
    self function_786bb6aa1b76c7ee("is_galileo_in_combat", 0);
    function_8c1428f57ccfdfc0();
    utility::function_7c10ea82c1e305b8(#"electric_field", "off");
    namespace_dc7a7cf054decf5b::function_a1facf180db60d06("dx_zm_agal_aiga_gali_agecm");
  }
}

function private function_830973e223894959() {
  var_ce25f121c5218135 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  assert(var_ce25f121c5218135);
  self.tesla_field = {
    #cooldown: int(utility::function_4b74c15943231980(var_ce25f121c5218135.var_c48cdf8307e290aa)), #damage: var_ce25f121c5218135.var_373aa0192051714e, #var_8ead293c49373a84: var_ce25f121c5218135.var_a5a529f59da7f9ce
  };
  self.tesla_field.var_b8f174094d5f5b76 = squared(self.tesla_field.var_8ead293c49373a84 + 16);
}

function function_7f273f7bb57db2bc(taskid, params) {
  current_time = gettime();

  if(current_time < self.tesla_field.var_60590f552ffed0d5) {
    return anim.failure;
  }

  if(getdvarint(@ "hash_bc62b0d3f1789fab", 0)) {
    utility::draw_circle(self.origin, self.tesla_field.var_8ead293c49373a84, (1, 1, 0));
  }

  enemies = self function_f017e352a29a57a1(self.origin, self.tesla_field.var_8ead293c49373a84, 1);

  if(enemies.size > 0) {
    thread function_2109067b3ace9d32(enemies);
    self.tesla_field.var_60590f552ffed0d5 = current_time + self.tesla_field.cooldown;
  }

  return anim.success;
}

function private function_2109067b3ace9d32(enemies) {
  self endon(#"death");
  utility::function_7c10ea82c1e305b8(#"tesla_field", "charge");
  wait 0.2;
  var_452a6d9a3c91aa84 = self.tesla_field.damage * (self.var_fe048a2106d8ef00[#"tesla_field_damage"] ?? 1);

  foreach(enemy in enemies) {
    if(!isPlayer(enemy) || !isalive(enemy)) {
      continue;
    }

    if(distancesquared(self.origin, enemy.origin) <= self.tesla_field.var_b8f174094d5f5b76 && sighttracepassed(self gettagorigin("j_spine4"), enemy gettagorigin("j_spine4"), 0, undefined)) {
      var_78509a74462cef3c = playfxontagsbetweenclients(utility::getfx(#"hash_2060f860ec415399"), self, "j_spine4", enemy, "j_spine4");
      enemy playsoundevent(%"hash_61e74f5e4b798493");
      var_78509a74462cef3c utility::delaycall(0.5, &delete);
      enemy dodamage(var_452a6d9a3c91aa84, self.origin, self, undefined, "MOD_PROJECTILE_SPLASH");
      enemy utility::function_7c10ea82c1e305b8(#"galileo_tesla_field_taser_beam_imp", "hit");
    }
  }

  wait 0.6;
  utility::function_7c10ea82c1e305b8(#"tesla_field", "off");
}

function private function_47ed6734593951d5() {
  self notify(#"hash_17cf71b525892768");
  self endon(#"hash_17cf71b525892768");
  level endon(#"game_ended");
  self endon(#"death");
  thread function_a67d2c48cbfd2869();
  function_6ffd45ecb6e8fc7c();
}

function private function_6f0a017fd1622a48() {
  self notify(#"hash_c817dbc4aeab43e2");
  self endon(#"hash_c817dbc4aeab43e2");
  self endon(#"death", #"clear_combat");
  var_792b9abc9212a443 = trace::create_solid_ai_contents(1);
  half_size = self getboundshalfsize();
  var_fd15319d4621523a = max(half_size[0], half_size[1]);
  var_4bf6f250a314460d = undefined;

  while(true) {
    var_b647018b2d624684 = self.origin;
    var_de1ccfa13154a3fd = var_b647018b2d624684 - (0, 0, self.var_69623111d7e6b9a4);
    var_8460b35a1ee40a71 = trace::sphere_trace_passed(var_b647018b2d624684, var_de1ccfa13154a3fd, var_fd15319d4621523a, self, var_792b9abc9212a443);

    if(var_8460b35a1ee40a71 != var_4bf6f250a314460d) {
      utility::function_7c10ea82c1e305b8(#"electric_field", var_8460b35a1ee40a71 ? "off" : "on");
      var_4bf6f250a314460d = var_8460b35a1ee40a71;
    }

    if(getdvarint(@ "hash_f4fc2da4c2fbb4cd", 0)) {
      capsule(var_b647018b2d624684, var_de1ccfa13154a3fd, var_fd15319d4621523a, var_8460b35a1ee40a71 ? (1, 0, 0) : (0, 1, 0), 1, int(0.5 / level.framedurationseconds));
    }

    wait 0.5;
  }
}

function private function_6ffd45ecb6e8fc7c() {
  notify_string = self.var_324dc5d0eb3f7f40 ? "spawn_to_max_shield_drones" : "spawn_shield_drones";
  self notify(notify_string);
}

function private function_ea92a77ef63e86e6(event, var_84bc51c878059b30) {
  new_amount = var_84bc51c878059b30;
  var_71cf3f71eed42476 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3e82a1eaa449320b;
  var_a159d147b71debfd = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d467464934e901c6;

  if(event == "spawn_shield_drones") {
    new_amount = min(var_84bc51c878059b30 + var_71cf3f71eed42476, var_a159d147b71debfd);
  } else if(event == "spawn_to_max_shield_drones" || event == "toggle_enraged" && self.var_324dc5d0eb3f7f40) {
    new_amount = var_a159d147b71debfd - (self.drones.size ?? 0);
  } else if(event == "teleported") {
    new_amount = 1;
  } else if(event == "toggle_enraged" && !self.var_324dc5d0eb3f7f40) {
    new_amount = 0;
  }

  return new_amount;
}

function private function_39a1af9c1f10cb0a(event, var_9457e9e31482056a) {
  if(var_9457e9e31482056a <= 0) {
    return false;
  } else if(self.var_4b401c741a6e65de || !self.var_98cd6c142e4680f9 || !self.var_3ef614a18ebfc60c) {
    return false;
  } else if(!self.enemy && self.potential_enemies.size <= 0) {
    return false;
  } else if(event == "toggle_enraged" && !self.var_324dc5d0eb3f7f40) {
    return false;
  }

  return true;
}

function private function_a67d2c48cbfd2869(event, var_9457e9e31482056a) {
  level endon(#"game_ended");
  self endon(#"death");
  self function_68f2f6fd8a4ffcae(0, 1);
  var_9457e9e31482056a = 0;

  while(self.var_da70eaab8c150c82) {
    msg = utility::waittill_any_return("teleported", "spawn_shield_drones", "spawn_to_max_shield_drones", "toggle_enraged");
    var_9457e9e31482056a = function_ea92a77ef63e86e6(msg, var_9457e9e31482056a);

    if(!function_39a1af9c1f10cb0a(msg, var_9457e9e31482056a)) {
      continue;
    }

    on_galileo_immune();
    self setscriptablepartstate(#"drone_shield", #"full");
    thread function_a55aee1536c2fe59(var_9457e9e31482056a);

    if(!utility::ent_flag("combat_intro_animating") && !utility::ent_flag("teleport_animating")) {
      thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("deploy_drones", "deploy_drones_end", undefined, undefined, "deploy_drones_animating");
    }

    waitframe();
  }
}

function private on_galileo_drone_killed(params, galileo) {
  level callback::callback("on_galileo_drone_killed", params);

  if(isDefined(self.var_b7069cd14dcaf2f3)) {
    self.var_b7069cd14dcaf2f3 delete();
    self.var_b7069cd14dcaf2f3 = undefined;
  }

  if(isDefined(galileo.drones)) {
    galileo.drones = arrayremove(galileo.drones, self);

    if(galileo.drones.size == 0) {
      if(galileo.var_324dc5d0eb3f7f40 && !galileo.var_d8be4c909dc9fbb9) {
        if(!galileo.var_4b401c741a6e65de) {
          galileo function_6ffd45ecb6e8fc7c();
        }

        return;
      }

      galileo function_17fd4dedb0f7558a();

      if(isPlayer(params.eattacker)) {
        galileo namespace_dc7a7cf054decf5b::function_a1facf180db60d06("dx_zm_agal_aiga_gali_agdd");
      }

      galileo thread function_5a39620a855586c4();
    }
  }
}

function private function_17fd4dedb0f7558a() {
  on_galileo_non_immune();
  self setscriptablepartstate(#"drone_shield", #"destroyed");

  if(!ai::function_4dfef669cb588e3f(self) && self.var_3ef614a18ebfc60c) {
    thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("shield_broken", "shield_broken_end", undefined, undefined, "shield_broken_animating");
  }
}

function private function_5a39620a855586c4() {
  self notify(#"hash_fc9a01a7657771ac");
  self endon(#"hash_fc9a01a7657771ac");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"clear_combat");
  self endon(#"teleporting");

  if(self.teleporting || !self.var_da70eaab8c150c82) {
    return;
  }

  wait self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_59c479af00ad40cc;

  if(self.var_da70eaab8c150c82) {
    function_6ffd45ecb6e8fc7c();
  }
}

function private on_galileo_non_immune() {
  self.immune = 0;
  callback::callback("on_galileo_non_immune");
  val::reset_all(#"hash_c05588473d4d9ae8");
}

function private on_galileo_immune() {
  self.immune = 1;
  callback::callback("on_galileo_immune");
  val::set(#"hash_c05588473d4d9ae8", "ignoreme", 1);
}

function private function_8c1428f57ccfdfc0() {
  on_galileo_non_immune();
  self setscriptablepartstate(#"drone_shield", #"off");
}

function private function_6509235725e8fec7() {
  self endon(#"death");
  self function_68f2f6fd8a4ffcae(0, 2);
  utility::waittill_any("clear_combat", "teleporting", "shield_drones_spawned");
  self function_68f2f6fd8a4ffcae(0, 1);
}

function private function_a55aee1536c2fe59(var_9457e9e31482056a) {
  self notify(#"hash_1c0ad0702101cb04");
  self endon(#"hash_1c0ad0702101cb04");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"clear_combat");
  self endon(#"teleporting");

  if(var_9457e9e31482056a <= 0) {
    return;
  }

  thread function_6509235725e8fec7();
  var_941c3321d9383abe = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_253343dde7835070;
  var_7c6e51bd520614c9 = int(min(var_9457e9e31482056a, var_941c3321d9383abe.size) - 1);
  var_c825e87078a0e310 = var_941c3321d9383abe[var_7c6e51bd520614c9];
  self.var_4b401c741a6e65de = 1;
  var_fac4837a299ede06 = function_7ac7b2334c47a190();
  var_5a8c3499a4cad9b6 = int(var_fac4837a299ede06 / var_9457e9e31482056a);
  aitype = function_b3988325430ce242("zombie_galileo_drone");
  spawned_count = 0;

  while(spawned_count < var_9457e9e31482056a) {
    if(self.drones.size >= self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d467464934e901c6) {
      break;
    }

    spawn_pos = function_4a45ee21806bb856();
    assert(isDefined(spawn_pos));
    height = max(self.origin[2] + 80, spawn_pos[2]);
    spawn_pos = (spawn_pos[0], spawn_pos[1], height);
    traceresult = trace::ray_trace(self.origin, spawn_pos, self);
    hit = traceresult["fraction"] < 0.95;

    if(hit && isDefined(traceresult["position"])) {
      hit_pos = traceresult["position"];
      spawn_pos = (hit_pos[0], hit_pos[1], hit_pos[2] - 50);
    }

    var_fbb747812126312f = self gettagorigin("tag_fx_drone");
    var_4e0a4006a655b9d1 = self gettagangles("tag_fx_drone");
    drone = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitype, var_fbb747812126312f, var_4e0a4006a655b9d1, self.team);

    if(isDefined(drone)) {
      spawned_count++;
      self.drones[self.drones.size] = drone;
      drone ai::function_38dbe69f03da5207(var_5a8c3499a4cad9b6);
      drone.health = drone.maxhealth;
      drone callback::add("on_zombie_ai_killed", &on_galileo_drone_killed, self);
      drone.owner = self;
      drone.var_c825e87078a0e310 = var_c825e87078a0e310;
      drone.var_ab7cd903b6b054b5 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d5412d2e1b505efa;
      var_2167c82ed3e45d27 = function_e255d130c7b83a5(var_7c6e51bd520614c9);
      drone zombie_utils::function_a8ce00e0448cb6f0(var_2167c82ed3e45d27, #"hash_829e6b4d876c33e5", 6);
      drone.var_b7069cd14dcaf2f3 = playfxontagsbetweenclients(utility::getfx("galileo_drone_shield_beam_vfx"), drone, "tag_origin", self, "j_spine4");
      drone thread function_d402fc168fa367df(self);
      drone thread function_42597ef4182f4898();
      drone thread function_b3d0548cd59dc09b(var_fbb747812126312f, var_4e0a4006a655b9d1, spawn_pos);
    } else {
      waitframe();
    }

    if(spawned_count == var_9457e9e31482056a) {
      self.var_4b401c741a6e65de = 0;
      self notify(#"shield_drones_spawned");
      continue;
    }

    wait 0.3;
  }
}

function private function_3ca8a677743752b5(spawn_origin, spawn_angles, end_location, var_37a6603f5230c243) {
  self endon(#"death");
  var_37a6603f5230c243 endon(#"death");
  forward_vector = anglesToForward(spawn_angles);
  var_30bc2e0bdc02577 = spawn_origin + 50 * forward_vector;
  var_37a6603f5230c243 moveTo(var_30bc2e0bdc02577, 0.2);
  wait 0.2;

  if(isDefined(self) && isDefined(var_37a6603f5230c243)) {
    var_37a6603f5230c243 rotateTo((0, spawn_angles[1], 0), 0.2);
    control_point = var_30bc2e0bdc02577 + 50 * forward_vector;
    var_37a6603f5230c243 utility::function_8001268940441423(var_30bc2e0bdc02577, end_location, control_point, 0.8, getdvarint(@ "hash_f3a8a3e2d104335f", 0));
  }
}

function private function_b3d0548cd59dc09b(spawn_origin, spawn_angles, end_location) {
  var_37a6603f5230c243 = spawn("script_model", self.origin);

  if(var_37a6603f5230c243) {
    var_37a6603f5230c243.angles = self.angles;
    self linkTo(var_37a6603f5230c243);
    function_3ca8a677743752b5(spawn_origin, spawn_angles, end_location, var_37a6603f5230c243);
  }

  if(self) {
    self unlink();
    self.angles = (0, spawn_angles[1], 0);
  }

  if(var_37a6603f5230c243) {
    var_37a6603f5230c243 delete();
  }
}

function private function_e255d130c7b83a5(index) {
  switch (index) {
    case 1:
      return "run";
    case 2:
      return "sprint";
  }

  return "walk";
}

function private function_4a45ee21806bb856() {
  var_c37adb027afbf2a6 = 3;
  spawn_pos = undefined;

  while(!isDefined(spawn_pos) && var_c37adb027afbf2a6 > 0) {
    spawn_pos = getrandomnavpoint(self.origin, 100);

    if(spawn_pos && level callback::exists_any(#"hash_ac63d793dc9a7754")) {
      if(callback::response(1, #"hash_ac63d793dc9a7754", spawn_pos)) {
        spawn_pos = undefined;
      }
    }

    var_c37adb027afbf2a6--;
  }

  return spawn_pos ?? self.origin;
}

function private function_42597ef4182f4898() {
  level endon(#"game_ended");
  self endon(#"death");
  var_c056e02ac6157d70 = 1000000;

  while(self.owner) {
    if(distancesquared(self.origin, self.owner.origin) >= var_c056e02ac6157d70) {
      break;
    }

    wait 1;
  }

  if(self) {
    utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
    self kill();
  }
}

function private function_d402fc168fa367df(galileo) {
  level endon(#"game_ended");
  self endon(#"death");
  galileo utility::waittill_any("teleporting", "clear_combat", "death");

  if(self) {
    utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
    self kill();
  }
}

function private function_effd78cc53889141() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x3d>", "<dev string:x48>", &function_4367817a736444ad);
  devgui::function_cd4e263c1f3018ae("<dev string:x6b>", "<dev string:x77>", &function_4367817a736444ad);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9a>", "<dev string:xb9>", &function_f080e38d4e6f584d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd8>", "<dev string:xf7>", &function_d619bb18e76a8da7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x116>", "<dev string:x135>", &function_648ec82c8f0dfb6f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x154>", "<dev string:x176>", &function_aaf6cdb68cbf710f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x197>", "<dev string:x1bd>", &function_5d8a3a742e34b245);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1dc>", "<dev string:x1fd>", &function_1516b70eb3f5f8e8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x21e>", "<dev string:x249>", &function_b6b51623490b79f1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x26e>", "<dev string:x285>", &function_24bd56736ad7a770);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2aa>", "<dev string:x2ba>", &function_52142c59d4974817);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2d1>", "<dev string:x2e3>", &function_19820a8e888bf8fb);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2fb>", "<dev string:x30f>", &function_47f739cb4ee841f0);
  devgui::function_77df7fe7dd273e10();
}

function private function_f080e38d4e6f584d() {
  devgui::function_3f8a26ec96988e80("<dev string:x331>", @ "hash_ae68d581d272ead5");
}

function private function_d619bb18e76a8da7() {
  devgui::function_3f8a26ec96988e80("<dev string:x354>", @ "hash_adfbed3031259b7f");
}

function private function_648ec82c8f0dfb6f() {
  devgui::function_3f8a26ec96988e80("<dev string:x377>", @ "hash_657282ea0654ce7");
}

function private function_5d8a3a742e34b245() {
  if(level.var_afcc446bfb264ca7) {
    level.var_afcc446bfb264ca7 namespace_e47379e1ff874e96::function_66d52ce9089bde17();
  }
}

function private function_aaf6cdb68cbf710f() {
  devgui::function_3f8a26ec96988e80("<dev string:x39a>", @ "hash_27841d705c98a7ae");

  if(level.var_afcc446bfb264ca7) {
    level.var_afcc446bfb264ca7 toggle_enraged(getdvarint(@ "hash_27841d705c98a7ae", 0));
  }
}

function private function_4ee79f43308228d3() {
  setdevdvarifuninitialized(@ "hash_877bd07face365be", (0, 0, 0));
  thread function_c1596d8895cc025();
}

function private function_c1596d8895cc025() {
  level endon(#"game_ended");

  while(true) {
    teleport_pos = getdvarvector(@ "hash_877bd07face365be");

    if(teleport_pos != (0, 0, 0)) {
      thread function_84919f8f8db67077(teleport_pos);
      setDvar(@ "hash_877bd07face365be", (0, 0, 0));
    }

    waitframe();
  }
}

function private function_1516b70eb3f5f8e8() {
  if(level.var_afcc446bfb264ca7) {
    var_53caaf502eaed401 = level.var_afcc446bfb264ca7 function_bb2b5a94137c6792(1);

    foreach(var_563c8b0181aca488 in var_53caaf502eaed401) {
      var_563c8b0181aca488 thread function_4a7272830b23ef9f();
    }
  }
}

function private function_b6b51623490b79f1() {
  devgui::function_3f8a26ec96988e80("<dev string:x3bf>", @ "hash_2b9536025215b58d");
}

function private function_4a7272830b23ef9f() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_2b9536025215b58d", 0)) {
      sphere(self.origin, 10, (1, 0, 0));
    }

    waitframe();
  }
}

function private function_4367817a736444ad(params) {
  galileo = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x3e8>");
  chest_state = int(params[0]);
  galileo function_68f2f6fd8a4ffcae(0, chest_state);
}

function private function_24bd56736ad7a770() {
  if(isDefined(level.var_afcc446bfb264ca7) && isDefined(level.var_afcc446bfb264ca7.drones)) {
    foreach(drone in level.var_afcc446bfb264ca7.drones) {
      drone dodamage(drone.maxhealth, drone.origin);
    }
  }
}

function private function_52142c59d4974817() {
  if(level.var_afcc446bfb264ca7) {
    level.var_afcc446bfb264ca7 thread power_on();
  }
}

function private function_19820a8e888bf8fb() {
  if(level.var_afcc446bfb264ca7) {
    level.var_afcc446bfb264ca7 thread power_off();
  }
}

function private function_47f739cb4ee841f0() {
  if(level.var_afcc446bfb264ca7 && level.players[0]) {
    level.var_afcc446bfb264ca7 function_d317ff95fb386140(level.players[0], 5);
  }
}

# /