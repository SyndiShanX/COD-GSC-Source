/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_781f8d0354c45bf5.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_3455b106458253e7;
#using script_3ab6e780a7cbd499;
#using script_49e4a4c208f44b76;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;

#namespace namespace_8efe86ae293305b;

function private autoexec __init__system__() {
  system::register(#"hash_e00b60bda9ae8e0a", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_SEAL_SUMMON", &activity_type_init);
}

function private activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_SEAL_SUMMON", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_SEAL_SUMMON", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_SEAL_SUMMON", 2, &activity_end);
  activity_common::function_944074f3079c1d4e("REV_OB_SEAL_SUMMON", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_16b61f2e2dee08e9, "REV_OB_SEAL_SUMMON");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_11520660dfd8f169, "REV_OB_SEAL_SUMMON");
  namespace_9085ae059032a84f::function_74af1ab4059e3c06("sat_activity_definition_seal_summon", "haunting_seal_summon");
}

function private activity_setup() {
  var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.min_travel_speed = var_91c91f4a631c481d.var_4f4f88f6307fb16d;
  self.med_travel_speed = var_91c91f4a631c481d.var_57f79a2ee468f463;
  self.max_travel_speed = var_91c91f4a631c481d.var_75c9d8f8d5bdc443;
  self.med_travel_speed_soul_count = var_91c91f4a631c481d.var_aa594a5fe8fda0d3;
  self.max_travel_speed_soul_count = var_91c91f4a631c481d.var_6fe1b8cca5df1c33;
  self.souls_per_kill = var_91c91f4a631c481d.var_a7a76998bb890c99;
  self.souls_per_kill_elite = var_91c91f4a631c481d.var_75641f2df02a5a60;
  self.soul_life_time = var_91c91f4a631c481d.var_9d17e2ef8640b63a;
  self.zombie_spawn_threshold = var_91c91f4a631c481d.var_dc058f57d29abb02;
  self.min_travel_speed = function_b1d0019c5f98840c("min_travel_speed", self.min_travel_speed);
  self.med_travel_speed = function_b1d0019c5f98840c("med_travel_speed", self.med_travel_speed);
  self.max_travel_speed = function_b1d0019c5f98840c("max_travel_speed", self.max_travel_speed);
  self.souls_per_kill = function_b1d0019c5f98840c("souls_per_kill", self.souls_per_kill);
  self.souls_per_kill_elite = function_b1d0019c5f98840c("souls_per_kill_elite", self.souls_per_kill_elite);
  self.soul_life_time = function_b1d0019c5f98840c("soul_life_time", self.soul_life_time);
  self.med_travel_speed_soul_count = function_b1d0019c5f98840c("med_travel_speed_soul_count", self.med_travel_speed_soul_count);
  self.max_travel_speed_soul_count = function_b1d0019c5f98840c("max_travel_speed_soul_count", self.max_travel_speed_soul_count);
  self.var_436edcec48151c17 = self.soul_life_time * 1000;
  self.zombie_spawn_threshold = function_b1d0019c5f98840c("zombie_spawn_threshold", self.zombie_spawn_threshold);
  self.var_eab130bb6d17bfdb = 1000;
  self.var_ee75b40b0fbda158 = [];
  spawn_data = activity_instance_common::function_a45920af4495e9f(self);
  self.master = spawn_data.var_11169ae0af2b5d18;
  self.var_6680cb1a768b362a = spawn_data.var_6680cb1a768b362a;
  self.var_b6028660fd5543e7 = spawn_data.var_b6028660fd5543e7;
  self.path_start = self.master namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("path", "script_noteworthy");
  self.var_4d5d47ce23714b90 = self.master namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("start", "script_noteworthy");
  self.var_3716293d8f718af1 = self.master namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("end", "script_noteworthy");
  self.var_6d860fac09fc464a = self.master namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("zone_info", "script_noteworthy");
  self.var_362fa5dc0f34d514 = int(self.var_4d5d47ce23714b90.var_362fa5dc0f34d514);
  self.var_27179f89d0f3a95e = spawnscriptable("sat_ob_seal_pedestal_base_scriptable", self.var_4d5d47ce23714b90.origin, self.var_4d5d47ce23714b90.angles);
  self.var_27179f89d0f3a95e.activity = self;
  self.var_27179f89d0f3a95e setscriptablepartstate(#"interact", #"off");
  self.var_f066e32bee7e325 = spawnscriptable("sat_ob_seal_pedestal_base_scriptable", self.var_3716293d8f718af1.origin, self.var_3716293d8f718af1.angles);
  self.var_f066e32bee7e325 setscriptablepartstate(#"interact", #"off");
  self.Obelisk = spawnscriptable("sat_ob_seal_pedestal_top_scriptable", self.var_3716293d8f718af1.origin + (0, 0, 40), self.var_3716293d8f718af1.angles);
  self.Obelisk setscriptablepartstate(#"fx", #"off");
  self.region_difficulty = "difficulty5";
  activity_participation::function_5e5913e13bf9cb28(self);
  self.spawned_enemies = [];

  if(function_a5cd5a36ccebe58("<dev string:x24>", 0) == 1) {
    thread function_e9669fd2b2579b02();
  }

  if(!spawn_data.var_a3fdbff11b03bb6e) {
    activity_instance_common::function_46135a69bddfec2c(self);
  }
}

function private activity_begin() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_902c328537b865b5 = spawnscriptable("sat_ob_seal_pedestal_orb_scriptable", self.var_27179f89d0f3a95e.origin + (0, 0, 60), self.var_27179f89d0f3a95e.angles);

  if(function_a5cd5a36ccebe58("<dev string:x34>", 0)) {
    self.var_902c328537b865b5.origin = self.var_f066e32bee7e325.origin + (0, 0, 170);
    activity_instance_common::endactivity(self, 1);
    return;
  }

  self.var_27179f89d0f3a95e setscriptablepartstate(#"interact", #"on");
  interaction::function_2558ae94964fd952(self.var_27179f89d0f3a95e, &function_bf91f842c8acde47);
  self.var_902c328537b865b5 setscriptablepartstate(#"icon", #"visible");
  self.var_902c328537b865b5 setscriptablepartstate(hashcat(#"hash_3b52534f1bdca387", self.var_362fa5dc0f34d514), #"state_01");
  self.var_902c328537b865b5 setscriptablepartstate(#"impact", #"idle");
  self waittill(#"hash_20a6cf173dc43a94");
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, 0, 1);
  spatial_zone_container::function_5252f95edcf9e32c(self, "Awareness_Zone", &function_6477207e06825e6b, [self]);
  self.var_3489737e43ed9b97 = spatial_zone_container::function_847140d2863dfbf8(self, "Awareness_Zone", undefined, 2000, 1);
  namespace_3192fb6d0258167::function_cb4750c84882dd07("seal_summon_begin");
  game_utility::questcircle_create("Search_Area_WorldEvent_Ob", self.var_902c328537b865b5.origin, 1000);
  thread function_3677a9563a98634f();
  activity_participation::function_a45fd1c5cc774007(self);
  thread function_e310ee3dcf9048ee();
  self waittill(#"hash_7ac35751849e2d22");
  activity_instance_common::endactivity(self, 1);
}

function private activity_end() {
  var_69d407eedfd5bdca = [2: #"ice", #"electric", 0: #"fire"];
  self.Obelisk setscriptablepartstate(#"fx", hashcat(var_69d407eedfd5bdca[self.var_362fa5dc0f34d514], 1));

  if(self.var_6680cb1a768b362a) {
    params = {
      #var_6d860fac09fc464a: self.var_6d860fac09fc464a, #var_b662fc91ec6aa840: self.var_b662fc91ec6aa840, #var_362fa5dc0f34d514: self.var_362fa5dc0f34d514, #var_902c328537b865b5: self.var_902c328537b865b5, #Obelisk: self.Obelisk, #base: self.var_f066e32bee7e325
    };
    self.var_6680cb1a768b362a thread[[self.var_b6028660fd5543e7]](params);
  }

  if(self.var_902c328537b865b5) {
    self.var_902c328537b865b5 setscriptablepartstate(#"icon", #"invisible");
    self.var_902c328537b865b5 setscriptablepartstate(hashcat(#"hash_3b52534f1bdca387", self.var_362fa5dc0f34d514), #"state_01");
    self.var_902c328537b865b5 calloutmarkerping::function_608710c894185549();
  }
}

function private function_d4acef179eb9f9b2() {
  foreach(enemy in self.spawned_enemies) {
    enemy callback::remove(#"on_ai_killed", &function_8c5e06ee1e60aeb7, self);
  }

  self.spawned_enemies = undefined;

  if(self.var_902c328537b865b5) {
    self.var_902c328537b865b5 utility::function_32b24db3127bff40(#"icon", #"invisible");
  }

  if(self.mover) {
    self.var_902c328537b865b5 utility::scriptable_clearparententity();

    if(self.mover.attractor) {
      zombie_attractor_manager::remove_attractor(self.mover.attractor);
    }

    self.mover delete();
  }
}

function private function_16b61f2e2dee08e9(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(game_utility::function_985c90b550503e0d()) {
    foreach(player in player_list) {
      game_utility::questcircle_showtoplayer(player);
    }
  }
}

function private function_11520660dfd8f169(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(game_utility::function_985c90b550503e0d()) {
    foreach(player in player_list) {
      game_utility::questcircle_hidefromplayer(player);
    }
  }
}

function private function_3677a9563a98634f() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_902c328537b865b5 endon(#"death");
  self.mapcircle endon(#"death");

  while(true) {
    game_utility::questcircle_move(self.var_902c328537b865b5.origin);
    waitframe();
  }
}

function private function_bf91f842c8acde47(player) {
  activity_instance = self.activity;
  self setscriptablepartstate(#"interact", #"off");
  activity_instance notify(#"hash_20a6cf173dc43a94");
}

function private function_6477207e06825e6b(activityinstance) {
  if(activityinstance.var_902c328537b865b5) {
    activityinstance.var_3c654fa2b568b5b3 = activityinstance.var_902c328537b865b5.origin;
  }

  return activityinstance.var_3c654fa2b568b5b3;
}

function private function_e310ee3dcf9048ee() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  mover = utility::spawn_model("tag_origin", self.var_902c328537b865b5.origin, (0, 0, 0));
  self.mover = mover;
  self.var_902c328537b865b5 utility::scriptable_setparententity(self.mover);
  var_d92d396259d040ea = self.min_travel_speed;
  var_4bdf6e1639b7f93e = distance(mover.origin, self.path_start.origin) / var_d92d396259d040ea;
  mover moveTo(self.path_start.origin, var_4bdf6e1639b7f93e);
  mover waittill(#"movedone");
  function_42dcfddeee093c0(self.path_start);
  current_node = self.path_start;
  next_node = utility::getStruct(current_node.target);
  thread function_80551ac2c90f9c3a();
  mover.attractor = zombie_attractor_manager::add_attractor(mover, 1, 2000, 0, undefined, &function_79339d95a8676374);
  mover.attractor.skipteamcheck = 1;

  if(function_a5cd5a36ccebe58("<dev string:x39>", 0)) {
    thread function_12af4499257757e4();
  }

  while(true) {
    while(true) {
      var_ccf9a72ba0ac0132 = self.var_7d8e518f92696b02;
      move_time = distance(mover.origin, next_node.origin) / var_ccf9a72ba0ac0132;
      mover.speed = var_ccf9a72ba0ac0132;

      if(move_time > 0) {
        move_time = level.framedurationseconds * ceil(move_time / level.framedurationseconds);
        mover moveTo(next_node.origin, move_time);
        result = utility::waittill_any_ents_return(mover, "movedone", self, "speed_changed");

        if(result == "movedone") {
          break;
        }

        continue;
      }

      break;
    }

    current_node = next_node;
    function_42dcfddeee093c0(current_node);

    if(current_node.target) {
      next_node = utility::getStruct(current_node.target);
    } else {
      next_node = undefined;
    }

    if(!next_node) {
      break;
    }

    if(!next_node.target) {
      next_node.origin = self.var_f066e32bee7e325.origin + (0, 0, 170);
    }
  }

  zombie_attractor_manager::remove_attractor(mover.attractor);
  mover.attractor = undefined;
  self.var_902c328537b865b5 utility::scriptable_clearparententity();
  mover delete();
  self.mover = undefined;
  self.var_bbdd5b4b8faa8620 = 1;
  self notify(#"hash_7ac35751849e2d22");
}

function private function_79339d95a8676374(attractor, zombie) {
  if(zombie.var_bd22ba6c600a23a3) {
    return false;
  }

  if(zombie.enemy) {
    return false;
  }

  return true;
}

function private on_agent_spawned(requestid, params, agent, data) {
  activityinstance = params[0];
  iselite = params[1];

  if(function_b1d0019c5f98840c("force_difficulty", 1)) {
    if(agent.unittype == "zombie") {
      agent region_difficulty_manager::function_410b4f83b0a5b98("difficulty5");
    }
  }

  agent setscriptablepartstate(#"burned_cradle", #"burned_on", 0);
  agent callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7, activityinstance);
  agent.iselite = iselite;

  if(!iselite) {
    activityinstance.spawned_enemies[activityinstance.spawned_enemies.size] = agent;
  }
}

function private function_93c37c2eaa0b7a15(requestid, activityinstance) {
  if(!arraycontains(activityinstance.var_9b65d1b296ebf31c, requestid)) {
    return false;
  }

  if(activityinstance.spawned_enemies.size >= activityinstance.zombie_spawn_threshold) {
    return false;
  }

  return true;
}

function private function_f7a0f7f8694d0ad2(requestid, activityinstance) {
  return !arraycontains(activityinstance.var_9b65d1b296ebf31c, requestid);
}

function private function_bcd82a531e5eee94(encounter, origin, radius, iselite) {
  request_id = namespace_76de21d55cf80789::function_eb8506829193f5eb(encounter, origin, radius, 1, 0, 1, 0);
  namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &on_agent_spawned, [self, iselite]);
  return request_id;
}

function private function_9e302f05c5e2fe99(origin, radius) {
  request_id = function_bcd82a531e5eee94(%"hash_1e5ed9aca69b56fb", origin, radius, 0);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(request_id, &function_93c37c2eaa0b7a15, self);
  namespace_76de21d55cf80789::function_d33de057e760c97b(request_id, &function_f7a0f7f8694d0ad2, self);
  return request_id;
}

function private function_2a2008f6c8d0baa9(origin, radius) {
  return function_bcd82a531e5eee94(%"hash_390c9c98c9db120f", origin, radius, 1);
}

function private function_42dcfddeee093c0(struct) {
  linked_structs = struct utility::get_linked_structs();
  var_9b65d1b296ebf31c = [];

  foreach(var_fc61cf2c5f42a5b1 in linked_structs) {
    if(var_fc61cf2c5f42a5b1.script_noteworthy == "ambush") {
      request_id = function_9e302f05c5e2fe99(var_fc61cf2c5f42a5b1.origin, var_fc61cf2c5f42a5b1.radius ?? 500);
      function_a748fd0f51127844(request_id, 1 + 0.1 * var_9b65d1b296ebf31c.size);
      var_9b65d1b296ebf31c[var_9b65d1b296ebf31c.size] = request_id;
      continue;
    }

    if(var_fc61cf2c5f42a5b1.script_noteworthy == "ambush_elite") {
      request_id = function_2a2008f6c8d0baa9(var_fc61cf2c5f42a5b1.origin, var_fc61cf2c5f42a5b1.radius ?? 500);
      thread function_e75227fb4b88bfa(request_id);
    }
  }

  if(var_9b65d1b296ebf31c.size) {
    self.var_9b65d1b296ebf31c = var_9b65d1b296ebf31c;
  }
}

function private function_e75227fb4b88bfa(request_id) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  lifetime = function_b1d0019c5f98840c("ambush_lifetime", 30);
  wait lifetime;

  if(namespace_76de21d55cf80789::function_e9bac21ccee7cf24(request_id)) {
    var_aefbdf457b5e7280 = function_9b649316adcccbaa(request_id);

    if(var_aefbdf457b5e7280) {
      foreach(ai in var_aefbdf457b5e7280.ai) {
        ai.var_970cfa87c02e26ea = 1;
        ai kill();
      }
    }
  }
}

function private function_8c5e06ee1e60aeb7(params, activityinstance) {
  if(!self.iselite) {
    activityinstance.spawned_enemies = arrayremove(activityinstance.spawned_enemies, self);
  }

  if(self.var_b6fba264632f0984 == "despawn" || self.var_970cfa87c02e26ea) {
    return;
  }

  if(self.unittype != "zombie") {
    return;
  }

  if(!activityinstance.var_902c328537b865b5 || distance(self.origin, activityinstance.var_902c328537b865b5.origin) > activityinstance.var_eab130bb6d17bfdb) {
    return;
  }

  var_92e02c49c40a1eb1 = self.aicategory == "normal" ? activityinstance.souls_per_kill : activityinstance.souls_per_kill_elite;
  pos = self gettagorigin("j_head");
  activityinstance thread function_e7b0da4a7e69c366(pos, self.angles, var_92e02c49c40a1eb1);
}

function private function_e7b0da4a7e69c366(origin, angles, count) {
  if(!self.mover) {
    return;
  }

  if(!isDefined(self.var_850cf175e3e4a8b7)) {
    self.var_850cf175e3e4a8b7 = 0;
  }

  var_ef1a87d7687de3b3 = 250;

  if(self.var_850cf175e3e4a8b7 <= 5) {
    self.var_850cf175e3e4a8b7++;
    mover = utility::spawn_model("tag_origin", origin, (0, 0, 0));
    scriptable = spawnscriptable(%"sat_ob_haunting_soul_collect_fx", origin);
    scriptable setscriptablepartstate(hashcat(#"hash_3b52534f1bdca387", self.var_362fa5dc0f34d514), #"visible");
    scriptable utility::scriptable_setparententity(mover);
    mover linkTo(self.mover);
    var_12b15e26fd3fd87 = distance(mover.origin, self.mover.origin) / var_ef1a87d7687de3b3;
    mover movetolinked(self.mover.origin - mover.origin, var_12b15e26fd3fd87);
    utility::waittill_any_ents(mover, "movedone", self.mover, "death");
    current_time = gettime();

    if(!self.var_b9979a280e773f8b || current_time - self.var_b9979a280e773f8b >= 1000) {
      scriptable setscriptablepartstate(hashcat(#"hash_3b52534f1bdca387", self.var_362fa5dc0f34d514), #"impact");
      self.var_b9979a280e773f8b = current_time;
    }

    wait 0.2;
    scriptable freescriptable();
    mover delete();
    self.var_850cf175e3e4a8b7--;
  } else {
    wait_time = distance(self.mover.origin, origin) / var_ef1a87d7687de3b3;

    if(wait_time > 0) {
      wait wait_time;
    }
  }

  function_3a2e120a02f3b254(count);
}

function private function_3a2e120a02f3b254(count) {
  if(self.var_bbdd5b4b8faa8620) {
    return;
  }

  current_time = gettime();

  for(i = 0; i < count; i++) {
    self.var_ee75b40b0fbda158[self.var_ee75b40b0fbda158.size] = current_time;
  }
}

function private function_4beacd3b78875c1a(var_6042eb1a5c0824b8 = 0) {
  if(var_6042eb1a5c0824b8 >= self.max_travel_speed_soul_count) {
    return self.max_travel_speed;
  }

  if(var_6042eb1a5c0824b8 >= self.med_travel_speed_soul_count) {
    return self.med_travel_speed;
  }

  return self.min_travel_speed;
}

function private function_80551ac2c90f9c3a() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"hash_7ac35751849e2d22");
  self.var_7d8e518f92696b02 = function_4beacd3b78875c1a();

  while(true) {
    var_efe768c1f5555b2e = arrayremoveduplicates(self.var_ee75b40b0fbda158);

    foreach(value in var_efe768c1f5555b2e) {
      if(gettime() - value >= self.var_436edcec48151c17) {
        if(arraycontains(self.var_ee75b40b0fbda158, value)) {
          self.var_ee75b40b0fbda158 = arrayremove(self.var_ee75b40b0fbda158, value);
        }
      }
    }

    var_7b83460b7ee9ce4d = self.var_ee75b40b0fbda158.size;
    new_speed = function_4beacd3b78875c1a(var_7b83460b7ee9ce4d);

    if(new_speed != self.var_7d8e518f92696b02) {
      self.var_7d8e518f92696b02 = new_speed;
      self notify(#"speed_changed");
      state_index = 1;

      if(self.var_7d8e518f92696b02 == self.max_travel_speed) {
        state_index = 3;
      } else if(self.var_7d8e518f92696b02 == self.med_travel_speed) {
        state_index = 2;
      }

      self.var_902c328537b865b5 setscriptablepartstate(hashcat(#"hash_3b52534f1bdca387", self.var_362fa5dc0f34d514), hashcat(#"hash_c426cbf01c3b7141", state_index));
      self.var_902c328537b865b5 setscriptablepartstate(#"impact", hashcat(#"hash_81f79b330da5f578", self.var_362fa5dc0f34d514));
    }

    waitframe();
  }
}

function private function_b1d0019c5f98840c(name, defaultvalue) {
  return getdvarint(hashcat(@ "hash_3809b95a31591a1", name), defaultvalue);
}

function private function_a5cd5a36ccebe58(name, defaultvalue) {
  return function_b1d0019c5f98840c(name, defaultvalue);
}

function private function_cd8db75ff16c7a7e(node, duration) {
  structs = node utility::get_linked_structs();
  color = (255, 255, 0);

  foreach(struct in structs) {
    origin = struct.origin;
    sphere(origin, 10, color, 0, duration);
    line(node.origin, origin, color, 1, 0, duration);

    if(struct.script_noteworthy) {
      print3d(origin, struct.script_noteworthy, (255, 255, 0), 1, 1, duration, 1);
    }

    if(struct.radius) {
      cylinder(origin, origin + (0, 0, 10), struct.radius, color, 0, duration);
    }
  }
}

function private function_e9669fd2b2579b02() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_f948e10375322ae4 = 10;
  duration_seconds = level.framedurationseconds * var_f948e10375322ae4;

  while(true) {
    current_node = self.path_start;
    function_cd8db75ff16c7a7e(current_node, var_f948e10375322ae4);
    next_node = utility::getStruct(current_node.target);
    sphere(current_node.origin, 10, (0, 255, 0), 0, var_f948e10375322ae4);

    while(next_node) {
      function_cd8db75ff16c7a7e(next_node, var_f948e10375322ae4);
      sphere(next_node.origin, 10, (0, 255, 0), 0, var_f948e10375322ae4);
      line(current_node.origin, next_node.origin, (255, 0, 0), 1, 0, var_f948e10375322ae4);
      current_node = next_node;

      if(current_node.target) {
        next_node = utility::getStruct(current_node.target);
        continue;
      }

      next_node = undefined;
      break;
    }

    wait duration_seconds;
  }
}

function private function_12af4499257757e4() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.mover endon(#"death");
  var_84df3b45093cc8db = [];
  var_84df3b45093cc8db[self.min_travel_speed] = "<dev string:x4a>";
  var_84df3b45093cc8db[self.med_travel_speed] = "<dev string:x4e>";
  var_84df3b45093cc8db[self.max_travel_speed] = "<dev string:x55>";
  var_64076f94bd64fbdc = "<dev string:x5a>" + self.med_travel_speed_soul_count + "<dev string:x6e>" + self.max_travel_speed_soul_count + "<dev string:x75>" + self.soul_life_time + "<dev string:x80>";
  var_c8ad641be184313c = "<dev string:x82>" + self.min_travel_speed + "<dev string:x8d>" + self.med_travel_speed + "<dev string:x93>" + self.max_travel_speed;

  while(true) {
    if(self.mover.speed) {
      print3d(self.mover.origin, "<dev string:x99>" + self.mover.speed + "<dev string:xa0>" + var_84df3b45093cc8db[self.mover.speed], (0, 255, 0), 1, 1, 1, 1);
    }

    print3d(self.mover.origin - (0, 0, 20), "<dev string:xa2>" + self.var_ee75b40b0fbda158.size, (0, 255, 0), 1, 1, 1, 1);
    print3d(self.mover.origin - (0, 0, 40), var_64076f94bd64fbdc, (0, 255, 0), 1, 1, 1, 1);
    print3d(self.mover.origin - (0, 0, 60), var_c8ad641be184313c, (0, 255, 0), 1, 1, 1, 1);
    waitframe();
  }
}

# /