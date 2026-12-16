/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5659aad2371b54b.gsc
*********************************************/

#using script_148f412c569f3293;
#using script_14d76aa023628152;
#using scripts\mp\overlord.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1b56c93663a131b8;
#using scripts\mp\interaction.gsc;
#using script_33603468db56cdce;
#using scripts\mp\agents\agent_utils.gsc;
#using script_3edd59d0d3fc3262;
#using script_4c7203d8eb2aefe5;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using script_56e2519a4d33f9a2;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using script_6995a3eb7d571a9f;
#using script_6dcf9f54cbf3594f;
#using script_72c560c01b74f3db;
#using script_78c71390bb3043df;
#using script_7e49e414c2648d6f;
#using script_96d3ed6f46e10f4;
#using scripts\mp\ob\systems\ob_humans.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\chyron;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle_spawn;
#using scripts\mp\armor;
#using scripts\mp\class;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;

#namespace namespace_73293a1101c02e03;

function private autoexec __init__system__() {
  system::register(#"hash_a3fa6f1f84ed5635", undefined, &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();

  if(!var_bee88dc45b24de19.var_49178f6e5c220274) {
    return;
  }

  setDvar(@ "hash_c69456bc853363e0", 1);
  activity_common::registeractivitytype("REV_OB_AQUARIUS_HOUSE_MOVIE", &activity_type_init);
  level callback::add(#"hash_cc06eb1d45f33a0c", &onplayerjoinsquad);
  level callback::add(#"player_disconnect", &function_7d01d9bdc1a809c5);
  level callback::add(#"hash_cef9136f9b434dc1", &function_7d01d9bdc1a809c5);
  level callback::add(#"hash_30551a2bbdd04e2c", &function_31e371108b89570d);
  level thread function_a2c3704ae77acb8e();
  level thread function_b5fa21a1182311c2();
  level thread function_5a69483deb65050e();
  classtableentry = getscriptbundle(hashcat(%"classtableentry:", "classtableentry_sat_ob_aqua_default"));
  level.var_a90977ed16d411e4 = {
    #var_580e4aea7c7b515e: "starting_loadout", #var_2ca80bcc5333a5a4: class::function_79947c7814a64d0e(classtableentry)
  };
}

function function_51dd23c464c98a2a(var_35d74ea27d9a20fb) {
  squad = var_35d74ea27d9a20fb.squad;
  var_b91e72be8e4d31f6 = var_35d74ea27d9a20fb.var_b91e72be8e4d31f6;
  var_52953c60362d0e99 = var_35d74ea27d9a20fb.var_8e5fb11bbcaa20c5;

  if(!level.var_2d3e115d38ca7799) {
    level.var_2d3e115d38ca7799 = [];
  }

  level.var_2d3e115d38ca7799 = function_5713d46873b29625(level.var_2d3e115d38ca7799);

  foreach(player in var_52953c60362d0e99) {
    origin = player.origin;

    if(player.var_27fd0d2a449557bf) {
      origin = player.var_27fd0d2a449557bf;
    }

    ai = getaiarrayinradius(origin, 600);
    level.var_2d3e115d38ca7799 = arraycombineunique(level.var_2d3e115d38ca7799, ai);
  }

  foreach(enemy in level.var_2d3e115d38ca7799) {
    enemy thread function_9298c84d5a948321();
  }
}

function function_31e371108b89570d(var_60f0bcc6870ea9c6) {
  squad = var_60f0bcc6870ea9c6.squad;
  var_92f2efd409eac087 = var_60f0bcc6870ea9c6.var_92f2efd409eac087;

  if(namespace_299913de46d0a77::is_active(squad.players[0], #"aqua_intro")) {
    if(isstruct(var_92f2efd409eac087[0]) && var_92f2efd409eac087[0].targetname == "respawn_points_bar") {
      logstring("[Aqua Respawn]: Activated Bar Checkpoint ");
      level notify(#"hash_f2ba55ac43053a11");
    }
  }
}

function function_738871826351aee3(var_60f0bcc6870ea9c6) {
  squad = var_60f0bcc6870ea9c6.squad;
  var_92f2efd409eac087 = var_60f0bcc6870ea9c6.var_92f2efd409eac087;
  var_80db302647593782 = [];

  foreach(player in squad.players) {
    ai = getaiarrayinradius(player.origin, 600);
    var_80db302647593782 = arraycombineunique(var_80db302647593782, [ai]);
  }

  if(var_92f2efd409eac087[0].targetname == "respawn_points_post_tablet") {
    if(var_80db302647593782) {
      foreach(ai in var_80db302647593782) {
        if(isalive(ai)) {
          ai agent_utils::despawnagent();
        }
      }

      var_80db302647593782 = function_5713d46873b29625(var_80db302647593782);
    }
  } else if(var_92f2efd409eac087[0].targetname == "respawn_points_pre_descend") {
    if(var_80db302647593782) {
      foreach(ai in var_80db302647593782) {
        if(isalive(ai)) {
          ai agent_utils::despawnagent();
        }
      }

      var_80db302647593782 = function_5713d46873b29625(var_80db302647593782);
    }
  } else if(var_92f2efd409eac087[0].targetname == "respawn_points_pre_wave_defend") {} else if(var_92f2efd409eac087[0].targetname == "respawn_points_pre_wave_defend_closer") {}

  utility::flag_set("squad_respawned");
}

function private function_7a04fa0665690332(var_355bd91b2f37f2a3, min_distance, max_distance) {
  if(!isDefined(var_355bd91b2f37f2a3)) {
    return;
  }

  radius = sqrt(randomfloatrange(squared(min_distance / max_distance), 1)) * max_distance;
  theta = randomfloat(360);
  pos = var_355bd91b2f37f2a3 + (cos(theta) * radius, sin(theta) * radius, 0);
  pos = getclosestpointonnavmesh(pos);
  return pos;
}

function function_9298c84d5a948321() {
  self endon(#"death");
  fallback_goal = function_7a04fa0665690332(self.origin, 200, 1000);

  if(!isDefined(fallback_goal)) {
    fallback_goal = self.origin;
  }

  self.og_goalradius = self.goalradius;
  self clearenemy();
  self clearbtgoal(0);
  self clearbtgoal(1);
  self clearbtgoal(3);
  self.ignoreall = 1;
  wait randomfloatrange(0.2, 1);
  self setbtgoalpos(0, fallback_goal);
  self setbtgoalpos(1, fallback_goal);
  self setbtgoalRadius(0, 32);
  self setbtgoalRadius(1, 32);
  self.goalradius = 32;
  goalreached = 0;

  while(true) {
    msg = utility::waittill_any_timeout(1, "goal", "bad_path", "goal_reached", "bt_goal");

    if(msg != "timeout") {
      if(msg == "bad_path") {
        debugstar(self.origin, (1, 0, 0), 10000, "<dev string:x24>", 1);

        line(self.origin, fallback_goal, (0, 1, 0), 1, 0, 20);

        goalreached = 1;
      }
    }

    if(goalreached || distance(self.origin, fallback_goal) <= 128 || utility::flag("squad_respawned")) {
      break;
    }
  }

  utility::flag_wait("squad_respawned");
  self.ignoreall = 0;
  self clearenemy();
  self clearbtgoal(0);
  self clearbtgoal(1);
  self clearbtgoal(3);
  self.goalradius = self.og_goalradius;
}

function function_802650e6461c7eae(vehicle) {
  vehicle.spawndata.og_script_startinghealth = vehicle.maxhealth;
  vehicle.maxhealth = 3500;
  vehicle.health = vehicle.maxhealth;
  vehicle.spawndata.script_startinghealth = vehicle.maxhealth;
}

function function_5a69483deb65050e() {
  level endon(#"game_ended");
  utility::flag_wait("aqua_activity_cs_completed");

  if(level.var_922df4c2e9a7cb99) {
    logstring("[Aqua Respawn] setup_respawn_points(..) in house_movie entered and returned as level.respawn_points_aqua was defined.");
    logstring("[Aqua Respawn] in house_movie level.respawn_points_aqua size = " + level.var_922df4c2e9a7cb99.size);
    return;
  }

  var_b05eb757e15ed0e8 = ["respawn_points_gas_station", "respawn_points_pre_colosseum", "respawn_points_colosseum", "respawn_points_pre_descend", "respawn_points_post_descend", "respawn_points_alt_post_descend", "respawn_points_post_smoke", "respawn_points_bar", "respawn_points_pre_boxing", "respawn_points_post_tablet", "respawn_points_pre_wave_defend", "respawn_points_pre_wave_defend_closer", "respawn_points_outro"];
  level.var_922df4c2e9a7cb99 = [];

  foreach(t in var_b05eb757e15ed0e8) {
    level.var_922df4c2e9a7cb99[t] = utility::getStructArray(t, "targetname");
  }
}

function function_eff49af9973cb6e3(var_8fe65b23a5b0f090, flag, respawn_target, var_44dcfad63b8e71d0, endonstr) {
  level endon(#"game_ended");
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level endon(#"hash_8ea2d5813fbf0735");
  var_8fe65b23a5b0f090 endon(#"completed");
  assert(isfloat(var_44dcfad63b8e71d0), "<dev string:x2d>");

  if(endonstr) {
    if(isarray(endonstr)) {
      foreach(var_dc5b0437ae94870d in endonstr) {
        level endon(var_dc5b0437ae94870d);
      }
    } else {
      level endon(endonstr);
    }
  }

  utility::flag_wait(flag);

  if(!var_8fe65b23a5b0f090) {
    logstring("[AquaIntro] squad data not defined for flag: " + flag + " targetname: " + respawn_target);
    var_8fe65b23a5b0f090 = level.var_8d34ad6648c16701.var_5ac2b33a07d16f6a[0];
    logstring("[AquaIntro] squad data REDEFINED to: " + var_8fe65b23a5b0f090.sessionsquadid);
  }

  var_64bb57aa2d6e8b35 = function_8aa672a8312c4734(var_8fe65b23a5b0f090);

  if(!var_64bb57aa2d6e8b35.players) {
    logstring("[AquaIntro] squad_data.players not defined for flag: " + flag + " targetname: " + respawn_target);
  }

  if(var_64bb57aa2d6e8b35.players.size == 0) {
    logstring("[AquaIntro] squad_data.players size = 0 ");
  }

  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(function_2e4c5c12fbdf9e09(respawn_target));
}

function function_2e4c5c12fbdf9e09(targetname) {
  logstring("[Aqua Respawn] get_respawn_points(... ) called for targetname:" + targetname);
  prefix = "respawn_points_";

  if(utility::flag("colosseum_interior_rear_decent")) {
    var_5f3e8e092b81bed = prefix;
    prefix = "respawn_points_alt_";

    if(!level.var_922df4c2e9a7cb99[prefix + targetname]) {
      return level.var_922df4c2e9a7cb99[var_5f3e8e092b81bed + targetname];
    }
  }

  if(level.var_922df4c2e9a7cb99[prefix + targetname].size == 0) {
    logstring("[Aqua Respawn] NO RESPAWN POINTS FOUND FOR:" + prefix + targetname);
    logstring("[Aqua Respawn] level.respawn_points_aqua array size is" + level.var_922df4c2e9a7cb99.size);
  }

  return level.var_922df4c2e9a7cb99[prefix + targetname];
}

function function_92cb3995a8ba7ae4(player) {
  player endon(#"death");
  player endon(#"disconnect");
  wait 2;
  player utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_58e5601d13fdffef", 6, 1);
}

function function_a2c3704ae77acb8e() {
  level endon(#"game_ended");
  wait 5;
  teststruct = utility::getStruct("test_aqua_struct", "script_noteworthy");

  while(!isDefined(teststruct)) {
    teststruct = utility::getStruct("test_aqua_struct", "script_noteworthy");
    wait 1;
  }

  level utility::flag_set("aqua_activity_cs_completed");
}

function private function_82fd4764867299c8(var_cd7e11dc688992d4, players, loadout) {
  if(loadout) {
    foreach(player in players) {
      if(player.var_72a935dcbc6f5b86) {
        continue;
      }

      function_d626cc76cae468c1(player, loadout);
      player.var_72a935dcbc6f5b86 = 1;
    }
  }
}

function function_b5fa21a1182311c2() {
  level endon(#"game_ended");

  if(getdvarint(@ "hash_5e8e3629c0822549", 0) < 1) {
    return;
  }

  level utility::flag_wait("aqua_activity_cs_completed");
}

function function_5290b8adad6ae607(requestid, instance, agent, ai_data) {}

function function_ba064dabf72e2a85(requestid, userdata, var_ed6db8a39c3296d8) {
  if(isDefined(level.var_1d23d1494aee45d0)) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_1d23d1494aee45d0);
    level utility::flag_set("aqua_test_wave_completed");
  }
}

function function_56e502305a648d66(requestid, activity_instance, agent) {}

function function_c809a5274273f7f9(requestid, activity_instance) {
  if(getdvarint(@ "hash_fa6c20bc1b7a93d6", 0)) {
    activity_instance.var_72c9af81f93cb508 = 0;
    return 1;
  }
}

function function_37d526203647d7f8(requestid, activity_instance) {
  if(getdvarint(@ "hash_fa6c20bc1b7a93d6", 0) <= 0) {
    return 1;
  }
}

function function_164507a0c432b69f(requestid, userdata, agent, data) {
  agent.script_noteworthy = data.script_noteworthy;
  agent.nocorpse = 1;
  agent function_fa32376aaa88a7a2(agent.origin, 2000);
}

function function_4ca59eb5fd22ddd5(streakname, player) {
  player thread hud_message::showkillstreaksplash(streakname, player killstreaks::calcstreakcost(streakname), undefined);
  player killstreaks::awardkillstreak(streakname, "other", undefined, undefined, undefined, undefined, 0);
}

function private function_d626cc76cae468c1(player, loadout) {
  if(loadout && player.var_424d3c02b8e7ec3c != loadout.var_580e4aea7c7b515e) {
    player thread ob_story_mission_utils::function_96a2f57e9afcdff1(player, loadout.var_2ca80bcc5333a5a4, 2, "primary", 1);
    player.var_424d3c02b8e7ec3c = loadout.var_580e4aea7c7b515e;
  }

  player armor::setarmorhealth(player.maxarmorhealth);
  platecount = player armor::function_22290101992e4874();
  platemax = 2;
  var_1fd4f9927be13502 = platemax - platecount;
  player armor::function_164c824617d7e8d7(var_1fd4f9927be13502);
}

function function_da2b479ac443c1cf(arr, flag) {
  utility::array_wait(utility::array_removedead_or_dying(arr), "death");
  utility::flag_set(flag);
}

function trigger_wait_targetname(targetname, endonstr) {
  if(endonstr) {
    self endon(endonstr);
  }

  struct = utility::getStruct(targetname, "targetname");

  while(true) {
    struct waittill(#"trigger", who);

    if(isPlayer(who) || function_18f9ef854639ab6d(who)) {
      break;
    }
  }
}

function function_18f9ef854639ab6d(vehicle) {
  return vehicle && vehicle.classname == "script_vehicle" && isPlayer(vehicle.owner);
}

function function_1a20cc4039eb11a7(targetname, flag) {
  level endon(flag);
  trigger_wait_targetname(targetname);
}

function set_flag_on_targetname_trigger(targetname, var_bcf17e2d3d09bc5a) {
  if(var_bcf17e2d3d09bc5a) {
    if(isarray(var_bcf17e2d3d09bc5a)) {
      foreach(endonstr in var_bcf17e2d3d09bc5a) {
        self endon(endonstr);
      }
    }
  }

  trigger_wait_targetname(targetname);
  utility::flag_set(targetname);
}

function function_2a57585193d4d938() {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level endon(#"hash_8ea2d5813fbf0735");
  utility::flag_wait_all("ai_spawn_director_initialized", "ai_spawn_director_create_script_processed");
  thread function_abda880976f214c8(self);
  requestid = ai_spawn_director::function_80502e55e6a8229a("ai_encounter_aquarius_vehicle_spawnpoint");
  ai_spawn_director::function_71b3c575c1426546(requestid, &function_e524b62b30228781);
  function_ef57f478f96b050c(requestid, 1);

  if(self.playerparticipants.size > 1) {
    var_ffa38ed70b066cef = utility::getStructArray("veh_spawners_4p");
    var_9ae8c978ba057018 = self.playerparticipants.size;

    for(i = 0; i < var_ffa38ed70b066cef.size - var_9ae8c978ba057018; i++) {
      var_ffa38ed70b066cef[i].count = 0;
    }

    ai_spawn_director::array_spawn_function_targetname("veh_spawners_4p", &function_e524b62b30228781);
    ai_spawn_director::array_spawn_targetname("veh_spawners_4p");
    thread function_b030fe904408e40b();
  }

  var_b769c525cdb0deaf = function_a066610de974e920("rpg_spawn_trigger", undefined, 1);
  ai_spawn_director::array_spawn_function_targetname("rpg_spawners_4p", &function_b0ca8768d24d8ad);
  var_f8909dd8bf2a0cc1 = "ai_encounter_aquarius_rpg_interception_solo";

  if(self.playerparticipants.size > 1) {
    var_f8909dd8bf2a0cc1 = "ai_encounter_aquarius_rpg_interception";
  }

  requestid = ai_spawn_director::function_80502e55e6a8229a(var_f8909dd8bf2a0cc1);
  ai_spawn_director::function_71b3c575c1426546(requestid, &function_b0ca8768d24d8ad);
  var_b769c525cdb0deaf = function_a066610de974e920("rpg_spawn_trigger_vehicles", undefined, 1, requestid, undefined, self);
}

function function_b030fe904408e40b() {
  level endon(#"game_ended");
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  wait 5;
  var_ffa38ed70b066cef = utility::getStructArray("veh_spawners_4p");

  foreach(struct in var_ffa38ed70b066cef) {
    struct.count = 1;
  }
}

function function_abda880976f214c8(var_cd7e11dc688992d4) {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
  thread function_8e868d0c75280fdb(var_64bb57aa2d6e8b35, 2);
}

function private function_f23bbb3d24cf477b(var_c061c2d8d6e79312) {
  if(!var_c061c2d8d6e79312) {
    return;
  }

  var_75d3eeb9e68d8545 = level.var_8d34ad6648c16701.var_5ac2b33a07d16f6a;

  foreach(var_cd7e11dc688992d4 in var_75d3eeb9e68d8545) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
    var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(function_2e4c5c12fbdf9e09("pre_colosseum"), 0.2);
  }
}

function function_e6e076e011eea2a4() {
  self setstealthstate("idle");
}

function private function_a6279949fcda8fd6(requestid, userdata) {
  var_75d3eeb9e68d8545 = level.var_8d34ad6648c16701.var_5ac2b33a07d16f6a;

  foreach(var_cd7e11dc688992d4 in var_75d3eeb9e68d8545) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
    var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(function_2e4c5c12fbdf9e09("pre_colosseum"), 0.2);
  }
}

function function_d52eb1e5bb607c4e() {
  level endon(#"hash_e25006d2c6ce08f2");
  self endon(#"death");
  self waittill(#"enemy");
  thread function_edab93d26d4bb2c0(self);
  level notify(#"hash_e25006d2c6ce08f2");
}

function function_e524b62b30228781(requestid, userdata, agent = self, data) {
  agent thread function_a78b309831334955();
  agent.script_noteworthy = data.script_noteworthy;
  agent.script_deathflag = "gas_station_dead";
  agent thread ai::ai_deathflag();
  agent.disabledropfromcombat = 1;
  agent thread function_d52eb1e5bb607c4e();
  agent thread function_705818cf3f61d54();
}

function function_b0ca8768d24d8ad(requestid, userdata, agent = self, data) {
  agent thread function_a78b309831334955();
  utility::flag_set("rpg_interceptors_spawned");
  agent.script_noteworthy = data.script_noteworthy;
  agent.disabledropfromcombat = 1;
  agent setstealthstate("combat");
  agent thread function_edab93d26d4bb2c0(agent, 256, 2000);
  agent forcethreatupdate();
  var_b2d3fdd84b0be01c = getclosestplayer(agent.origin);

  if(var_b2d3fdd84b0be01c) {
    agent getenemyinfo(var_b2d3fdd84b0be01c);
  }
}

function function_705818cf3f61d54() {
  self endon(#"enemy");
  self endon(#"death");
  level waittill(#"hash_e25006d2c6ce08f2");
  self setstealthstate("combat");
  function_edab93d26d4bb2c0(self);
  self forcethreatupdate();
  var_b2d3fdd84b0be01c = getclosestplayer(self.origin);

  if(var_b2d3fdd84b0be01c) {
    self getenemyinfo(var_b2d3fdd84b0be01c);
  }
}

function getclosestplayer(origin) {
  if(level.players.size == 0) {
    return;
  }

  return sortbydistance(level.players, origin)[0];
}

function function_edab93d26d4bb2c0(agent, var_a706805bd25cda71 = 120, var_d1e8c3a846450c1d = 1024) {
  if(!isDefined(agent) || !agent.isactive) {
    return;
  }

  var_4e878d7d0d490a4d = agent.origin;
  var_c586c93e1fc6087a = var_d1e8c3a846450c1d + var_a706805bd25cda71;
  agent function_fa32376aaa88a7a2(var_4e878d7d0d490a4d, var_c586c93e1fc6087a);
}

function function_317931bc0424dba6(owner, origin, angles, delay = 5) {
  owner endon(#"death");
  wait delay;
  streakinfo = killstreak_utility::createstreakinfo("dawg");
  streakinfo.team = owner.team;
  streakinfo.var_8caa143e85b803d9 = 1;
  thread dawg_mp::function_d85e6a2236d6e603(owner, origin, angles, streakinfo);
}

function function_7a068f54de146c4c() {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level.default_goalradius = 2048;
  utility::flag_wait_all("ai_spawn_director_initialized", "ai_spawn_director_create_script_processed");
  thread function_4836d3eb3d77a437();
  thread colosseum_interior();
}

function function_2d19542cc158dc01() {
  if(self.agent_type == "sat_dawg") {
    return;
  }

  self setstealthstate("combat");

  switch (level.players.size) {
    case 2:
      if(utility::cointoss()) {
        thread function_317931bc0424dba6(self, self.origin, self.angles);
      }

      break;
    case 3:
    case 4:
      thread function_317931bc0424dba6(self, self.origin, self.angles);
      break;
  }
}

function function_a066610de974e920(targetname, endonstr, var_c6efb6dc9466cb02 = 0, requestid, func, activity_instance) {
  if(endonstr) {
    self endon(endonstr);
  }

  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level endon(#"hash_8ea2d5813fbf0735");
  structs = utility::getStructArray(targetname, "targetname");

  foreach(struct in structs) {
    struct thread function_7a58a379b4baccd1(var_c6efb6dc9466cb02, requestid, func, activity_instance);
  }
}

function function_7a58a379b4baccd1(var_c6efb6dc9466cb02, requestids, func, activity_instance) {
  self endon(#"death");
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level endon(#"hash_8ea2d5813fbf0735");

  while(true) {
    self waittill(#"trigger", who);

    if(var_c6efb6dc9466cb02) {
      if(who.owner && isPlayer(who.owner)) {
        break;
      }
    }

    if(isPlayer(who)) {
      break;
    }
  }

  if(self.target && activity_instance.playerparticipants.size > 1) {
    ai_spawn_director::array_spawn_targetname(self.target);
  }

  if(requestids) {
    if(isarray(requestids)) {
      foreach(requestid in requestids) {
        function_ef57f478f96b050c(requestid, 1);
      }
    } else {
      function_ef57f478f96b050c(requestids, 1);
    }
  }

  if(func) {
    self thread[[func]](who);
  }
}

function function_cd40363c343ebca5() {
  function_230a0a711ac630ab("colosseum_colosseum_exterior_start");
}

function function_4836d3eb3d77a437() {
  thread function_d6df69f5a3680c4d(self);
  ai_spawn_director::array_spawn_function_targetname("exterior_rpg", &function_bcf16f85d8dffc67);
  ai_spawn_director::array_spawn_function_targetname("exterior_rpg_4p", &function_bcf16f85d8dffc67);
  ai_spawn_director::array_spawn_function_targetname("exterior_sniper", &function_bcf16f85d8dffc67);
  ai_spawn_director::array_spawn_function_targetname("exterior_shields", &function_bcf16f85d8dffc67);
  ai_spawn_director::array_spawn_function_targetname("gym_entrance_patrol", &function_bcf16f85d8dffc67);
  ai_spawn_director::array_spawn_function_targetname("gym_rear_entrance_patrol", &function_bcf16f85d8dffc67);
  requestid = ai_spawn_director::function_80502e55e6a8229a("enc_aqua_colosseum_exterior");
  ai_spawn_director::function_71b3c575c1426546(requestid, &function_18390d0e3f6dc4dc);
  ai_spawn_director::function_5a08798970350207(requestid, &function_117c6e84ac74ee1f);
  function_ef57f478f96b050c(requestid, 1);
  ai_spawn_director::array_spawn_targetname("exterior_shields");
  ai_spawn_director::array_spawn_targetname("gym_entrance_patrol");
  ai_spawn_director::array_spawn_targetname("gym_rear_entrance_patrol");
  ai_spawn_director::array_spawn_targetname("exterior_sniper");
  ai_spawn_director::array_spawn_targetname("exterior_rpg");

  if(self.playerparticipants.size > 1) {
    ai_spawn_director::array_spawn_targetname("exterior_rpg_4p");
  }
}

function private function_117c6e84ac74ee1f(requestid, userdata) {
  level endon(#"game_ended");
  level endon(#"colosseum_descent");
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level endon(#"hash_8ea2d5813fbf0735");
  data = function_9b649316adcccbaa(requestid);
  var_66f828344b89a9be = ai_spawn_director::function_5d069e637e2d0a05(requestid);
  var_90dd60545b8c2245 = [];
  var_216baae8265fb6a = undefined;
  level.var_5e7bd351b940c391[0] = [];
  level.var_5e7bd351b940c391[1] = [];
  var_1eb4dc97bda91405 = var_66f828344b89a9be;

  if(!var_1eb4dc97bda91405.size) {
    return;
  }

  j = int(var_1eb4dc97bda91405.size / 2);

  for(i = 0; i < j; i++) {
    level.var_5e7bd351b940c391[0][level.var_5e7bd351b940c391[0].size] = var_1eb4dc97bda91405[i];
  }

  for(i = j; i < var_1eb4dc97bda91405.size; i++) {
    if(arraycontains(level.var_5e7bd351b940c391[0], var_1eb4dc97bda91405[i])) {
      continue;
    }

    level.var_5e7bd351b940c391[1][level.var_5e7bd351b940c391[1].size] = var_1eb4dc97bda91405[i];
  }

  while(!ai_spawn_director::function_16096fa7d6fa6642(requestid, 0, 1)) {
    waitframe();
  }
}

function function_bcf16f85d8dffc67() {
  self enabletraversals(0);
  self.disabledropfromcombat = 1;
  thread function_a78b309831334955();

  if(self.targetname) {
    switch (self.targetname) {
      case #"hash_61bfa61ec4ea4b3":
      case #"hash_8ae5498228d0dd20":
        self setstealthstate("idle");
        self function_630eac6fd6900a61("sat_ob_combat");
        break;
      case #"hash_96f5a4aee73d9ff2":
        thread function_da1b603458d93fb2();
        break;
      case #"hash_c3b7f9c867196bff":
        self function_630eac6fd6900a61("sat_ob_combat");
        break;
    }
  }
}

function function_a78b309831334955() {
  self endon(#"death");
  level.var_8d34ad6648c16701 utility::waittill_any("activity_ended", "instance_destroyed");
  self.diequietly = 1;
  self.nocorpse = 1;
  self kill();
}

function function_da1b603458d93fb2() {
  self endon(#"death");

  if(level.var_96700fa8603b772b) {
    return;
  }

  level.var_96700fa8603b772b = 1;

  while(!level.var_5e7bd351b940c391) {
    waitframe();
  }

  while(level.var_5e7bd351b940c391[level.var_f8c0732ad7e04f9c].size == 0) {
    waitframe();
  }

  if(!level.var_f8c0732ad7e04f9c) {
    level.var_f8c0732ad7e04f9c = 0;
  } else {
    level.var_f8c0732ad7e04f9c++;
  }

  self.var_d89300bd1ff5b42c = 50;
  self.var_6b9bdc1b2c784c16 = 50;
  self.var_1f427c09ffe756a = 50;
  self.waittimeoverride = 0.1;
  namespace_6280c51a6036a58a::function_6198eaa0deba2b53(self, level.var_5e7bd351b940c391[level.var_f8c0732ad7e04f9c]);
  thread function_a1197bb3c172f9b0();
}

function function_a1197bb3c172f9b0() {
  self endon(#"death");

  while(true) {
    if(self.bisincombat) {
      break;
    }

    waitframe();
  }

  self.fixednode = 0;
  ai::unset_forcegoal();
  self.goalradius = level.default_goalradius;
}

function function_18390d0e3f6dc4dc(requestid, instance, agent, ai_data) {
  utility::flag_set("colosseum_exterior_ai_spawned");
  agent thread function_a78b309831334955();
  agent enabletraversals(0);
  agent.disabledropfromcombat = 1;
}

function colosseum_interior() {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level endon(#"hash_8ea2d5813fbf0735");
  level thread set_flag_on_targetname_trigger("colosseum_interior_rear_decent", ["colosseum_interior_bar_enter", "colosseum_interior_casino_approach", "colosseum_interior_gym_decent"]);
  thread function_5d1a04ca07ff501d();
  thread function_6fab4356af5fbf15();
  thread function_26be695679c71cdb();
  thread function_3912779eabd27d19();
  thread colosseum_interior_ring();
}

function function_5d1a04ca07ff501d() {
  thread function_45063cdd06542b13();
  thread function_251fee2ebf7f0a8d();
  thread function_d35e5fcc8d06c738();
  thread function_6cefacc4fb12680c();
}

function function_45063cdd06542b13() {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level trigger_wait_targetname("colosseum_interior_gym_reached_floor", "colosseum_interior_rear_decent");
  level.var_8d34ad6648c16701 thread function_28506303ef365913();
}

function function_251fee2ebf7f0a8d() {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level trigger_wait_targetname("colosseum_interior_gym_enter", "gym_breadcrumbs_dead");
  level.var_8d34ad6648c16701 thread function_a38ef6e63f7c7610(self, 3);
}

function function_d35e5fcc8d06c738() {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  trigger_wait_targetname("colosseum_interior_bar_enter");
  level.var_8d34ad6648c16701 thread function_2ebd6733307e2d50(self, 3);
}

function function_6cefacc4fb12680c() {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  utility::flag_wait("ring_boss_dead");
  wait 2;
  level.var_8d34ad6648c16701 thread function_26f488e58538a7dd(self, 0);
}

function function_6884ddd02e1721db() {
  function_230a0a711ac630ab("colosseum_gym_enter_start");
}

function function_6fab4356af5fbf15() {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  ai_spawn_director::array_spawn_function_targetname("gym_smoke_wall", &function_5f0f2405c944023b);
  ai_spawn_director::array_spawn_function_targetname("gym_smoke_wall", &function_c9f51da8d7d7764b);
  ai_spawn_director::array_spawn_function_targetname("gym_smoke_wall_1p", &function_5f0f2405c944023b);
  ai_spawn_director::array_spawn_function_targetname("gym_smoke_wall_1p", &function_c9f51da8d7d7764b);
  level trigger_wait_targetname("colosseum_interior_gym_decent", "colosseum_interior_rear_decent");
  utility::flag_set("colosseum_descent");
  ai_spawn_director::array_spawn_targetname("gym_generic");
  level trigger_wait_targetname("colosseum_interior_gym_enter", "gym_breadcrumbs_dead");
  thread function_5cf5f71a165b81e8();
}

function function_5cf5f71a165b81e8() {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");

  if(utility::flag("gym_breadcrumbs_dead")) {
    level thread set_flag_on_targetname_trigger("colosseum_interior_gym_enter", "gym_smoke_screen_moment_start");
    utility::flag_wait_or_timeout("colosseum_interior_gym_enter", 2);
  }

  utility::flag_set("gym_smoke_screen_moment_start");
  thread function_3a40492426e2d402("gym_smoke");
  wait 2;
  var_d0044cfc088dda9b = [];

  if(level.var_8d34ad6648c16701.playerparticipants.size == 1) {
    var_d0044cfc088dda9b = ai_spawn_director::array_spawn_targetname("gym_smoke_wall_1p");
  } else {
    var_d0044cfc088dda9b = ai_spawn_director::array_spawn_targetname("gym_smoke_wall");
  }

  function_da2b479ac443c1cf(var_d0044cfc088dda9b, "smoke_wall_dead");
}

function function_3a40492426e2d402(var_c839cdf3f9a8875d) {
  for(i = 0; i < 2; i++) {
    var_289f98d76a30a637 = utility::getStructArray(var_c839cdf3f9a8875d, "targetname");

    foreach(point in var_289f98d76a30a637) {
      magicgrenademanual("sat_smoke_grenade_ob", point.origin, (0, 0, 0), 0.05);
    }

    wait 3;
  }
}

function function_5f0f2405c944023b() {
  self setstealthstate("combat");
  thread function_a78b309831334955();
}

function function_c9f51da8d7d7764b() {
  self.var_ee914ad666562200 = 1;
  thread function_a78b309831334955();
}

function function_774d74c3483f2189() {
  function_230a0a711ac630ab("colosseum_bar_enter_start");
}

function function_26be695679c71cdb() {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  ai_spawn_director::array_spawn_function_targetname("bar_movers", &function_fd15f67b7b5d5b15);
  ai_spawn_director::array_spawn_function_targetname("bar_movers_1p", &function_fd15f67b7b5d5b15);
  ai_spawn_director::array_spawn_function_targetname("bar_movers_4p", &function_fd15f67b7b5d5b15);
  level trigger_wait_targetname("colosseum_interior_bar_enter", "colosseum_interior_rear_decent");
  level.var_8d34ad6648c16701 namespace_20068dc888f24d36::function_dc1df167aa3886ac(utility::getStruct("bar_turret_spawn", "targetname"), &function_2c08bc6e5eb8ccd6);
  ai_spawn_director::array_spawn_targetname("bar_movers");

  if(level.var_8d34ad6648c16701.playerparticipants.size > 1) {
    ai_spawn_director::array_spawn_targetname("bar_movers_4p");
    return;
  }

  ai_spawn_director::array_spawn_targetname("bar_movers_1p");
}

function function_2c08bc6e5eb8ccd6(var_8f261e776515fd90) {
  thread function_58a91a91d3eaab82();
}

function function_58a91a91d3eaab82() {
  self notify(#"hash_504299eb991b8ac9");
  self endon(#"hash_504299eb991b8ac9");
  self endon(#"death");
  level endon(#"game_ended");
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level waittill(#"hash_f2ba55ac43053a11");
  logstring("[Aqua Turret]: Clear Turret called. ");
  self notify(#"kill_turret");
}

function function_fd15f67b7b5d5b15() {
  self setstealthstate("combat");
  thread function_a78b309831334955();
}

function function_bf9df4fbbc4875df() {
  function_230a0a711ac630ab("colosseum_casino_enter_start");
}

function function_3912779eabd27d19() {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  ai_spawn_director::array_spawn_function_targetname("casino_kickoff", &function_c00d3919aab01f9f);
  ai_spawn_director::array_spawn_function_targetname("casino_kickoff_1p", &function_c00d3919aab01f9f);
  ai_spawn_director::array_spawn_function_targetname("casino_kickoff_4p", &function_c00d3919aab01f9f);
  ai_spawn_director::array_spawn_function_targetname("casino_wave2_4p", &function_c00d3919aab01f9f);
  level trigger_wait_targetname("colosseum_interior_casino_approach", "colosseum_interior_rear_decent");
  ai_spawn_director::array_spawn_targetname("casino_kickoff");

  if(level.var_8d34ad6648c16701.playerparticipants.size > 1) {
    ai_spawn_director::array_spawn_targetname("casino_kickoff_4p");
  } else {
    ai_spawn_director::array_spawn_targetname("casino_kickoff_1p");
  }

  if(utility::flag("colosseum_interior_rear_decent")) {
    trigger_wait_targetname("colosseum_interior_casino_halfway");
  }

  ai_spawn_director::array_spawn_targetname("casino_wave2_4p");
}

function function_a2f62be1a5496f5b() {
  if(self.script_noteworthy) {
    switch (self.script_noteworthy) {
      case #"hash_6af4c2ca440b0956":
        self.fixednode = 1;
        break;
    }
  }
}

function function_c00d3919aab01f9f() {
  self endon(#"death");
  thread function_a78b309831334955();

  if(self.targetname) {
    switch (self.targetname) {
      case #"hash_e8ed7371a58f6cd5":
        utility::set_movement_speed(210);
        break;
      case #"hash_1211692da853d5c2":
      case #"hash_bbb1dae5b0c84ddb":
        utility::set_movement_speed(210);
        self waittill(#"goal");
        self.fixednode = 0;
        self.goalradius = 256;
        break;
    }
  }

  self setstealthstate("combat");
}

function function_ede6c792cd504354() {
  self endon(#"death");
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level endon(#"hash_8ea2d5813fbf0735");
  self.goalradius = 64;

  while(true) {
    closest_player = sortbydistance(level.var_8d34ad6648c16701.playerparticipants, self.origin)[0];
    self setgoalpos(closest_player.origin, 64);
    wait 3;
  }
}

function function_6e57928403d01d7e() {
  function_230a0a711ac630ab("colosseum_ring_enter_start");
}

function colosseum_interior_ring() {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  ai_spawn_director::array_spawn_function_targetname("ring_generic_4p", &function_caae811b54f73082);
  ai_spawn_director::array_spawn_function_targetname("ring_generic", &function_caae811b54f73082);
  ai_spawn_director::array_spawn_function_targetname("ring_robot", &function_caae811b54f73082);
  ai_spawn_director::array_spawn_function_targetname("ring_robot_4p", &function_caae811b54f73082);
  ai_spawn_director::array_spawn_function_targetname("ring_boss", &function_caae811b54f73082);
  trigger_wait_targetname("trigger_colosseum_interior_ring");
  thread function_1cc595688854cf5d();
  thread set_flag_on_targetname_trigger("colosseum_interior_lounge_approach");
  thread function_3a40492426e2d402("ring_smoke");
  utility::flag_wait_or_timeout("colosseum_interior_lounge_approach", 2);
  thread function_d5036856bfb08a41(self, 5);

  if(level.var_8d34ad6648c16701.playerparticipants.size > 1) {
    utility::delaythread(5, &ai_spawn_director::array_spawn_targetname, "ring_robot_4p");
  }

  ai_spawn_director::array_spawn_targetname("ring_boss");
  ai_spawn_director::array_spawn_targetname("ring_robot");
  utility::flag_wait_or_timeout("colosseum_interior_lounge_approach", 10);

  if(level.var_8d34ad6648c16701.playerparticipants.size > 1) {
    ai_spawn_director::array_spawn_targetname("ring_generic_4p");
  }

  ai_spawn_director::array_spawn_targetname("ring_generic");
}

function function_1cc595688854cf5d() {
  var_93b42dd710ecd9a5 = utility::getStructArray("robot_bad_place", "targetname");

  foreach(struct in var_93b42dd710ecd9a5) {
    struct.var_3907c274dc9a6e57 = createnavobstaclebybounds(struct.origin, (50, 50, 50), struct.angles);
  }

  utility::flag_wait("ring_robots_dead");

  foreach(struct in var_93b42dd710ecd9a5) {
    destroynavobstacle(struct.var_3907c274dc9a6e57);
  }
}

function function_caae811b54f73082() {
  self endon(#"death");
  self.disabledropfromcombat = 1;
  self.goalheight = 64;
  thread function_a78b309831334955();
  movement_speed = undefined;

  if(self.targetname) {
    switch (self.targetname) {
      case #"hash_bc7c474d4d9b89c4":
      case #"hash_d62f9e43f08b10cd":
        childthread function_ede6c792cd504354();
        break;
      case #"hash_56739aa9430e7f05":
        self.var_4f8a92ebabf37ee = 0;
        self waittill(#"goal");
        self.fixednode = 0;
        self.goalradius = 128;
        break;
      case #"hash_afcb52e0605d3111":
      case #"hash_c00e586b9b5b8d9e":
        self waittill(#"goal");
        self.fixednode = 0;
        self.goalradius = 256;
        break;
    }

    self.dontdroploot = 1;
  }

  self setstealthstate("combat");
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_AQUARIUS_HOUSE_MOVIE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_AQUARIUS_HOUSE_MOVIE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_AQUARIUS_HOUSE_MOVIE", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_OB_AQUARIUS_HOUSE_MOVIE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_AQUARIUS_HOUSE_MOVIE");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_AQUARIUS_HOUSE_MOVIE");
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_8d34ad6648c16701 = activity_instance;
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
  utility::flag_set("aqua_activity_setup");
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_fc321d5a10a404ba = level.var_e607236b193eb0c1.var_5992a4946aeeca5a[activity_instance.varianttag];
  thread function_1b10585c0a2c7dc6(activity_instance, activity_instance.varianttag);
}

function function_ce106c2e74901799(activity_instance, var_cd7e11dc688992d4) {
  level endon(#"ring_boss_dead");
  level endon(#"hash_8ea2d5813fbf0735");
  thread function_4a4bb65a0dad5d68(activity_instance, var_cd7e11dc688992d4);
  utility::flag_wait("colosseum_exterior_obj_done");

  if(!utility::flag("colosseum_interior_rear_decent")) {
    thread function_ced26ee9852b433a(activity_instance, var_cd7e11dc688992d4);
    utility::flag_wait("colosseum_interior_obj_done");
  }

  thread function_ee1d7610d14cedd9(activity_instance, var_cd7e11dc688992d4);
  utility::flag_wait("colosseum_interior_ring_obj_done");
}

function function_a92db8d0f74f96cd(activity_instance, var_cd7e11dc688992d4) {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level endon(#"hash_8ea2d5813fbf0735");
  logstring("[AquaIntro] Showing Objective Text on thread ran on player:" + self.name + " :SID " + var_cd7e11dc688992d4.sessionsquadid);
  level.var_8d34ad6648c16701 ob_story_mission_utils::function_b3e9457491e7af72(%"hash_788e0cb57ce53966", activity_instance.playerparticipants, undefined, undefined, 1, 2);
  thread function_ce106c2e74901799(activity_instance, var_cd7e11dc688992d4);
  utility::flag_wait("ring_boss_dead");
  interact_struct = utility::getStruct("laptop_spawn", "script_noteworthy");
  interact_struct function_e6f763b54a606b8f(level.var_8d34ad6648c16701, undefined, var_cd7e11dc688992d4);
  assert(level.var_8d34ad6648c16701.var_4ea8cbf56599aeec, "<dev string:x6e>");

  if(!isDefined(level.var_bfcc77ba77980427)) {
    vertical_offset = 16;
    level.var_bfcc77ba77980427 = level ob_story_mission_utils::function_b9cb179f9577f32a(level.var_8d34ad6648c16701.var_4ea8cbf56599aeec.origin, vertical_offset, function_9cdbaea6c78ac37b(var_cd7e11dc688992d4), "sat_ob_objectivemarker_storymissionmain");
    logstring("[AquaIntro] Adding objective marker for squad: " + level.var_bfcc77ba77980427 + " :SID " + var_cd7e11dc688992d4.sessionsquadid);
    activity_instance namespace_d7fa4530141146a5::function_e27cc6376feeb35c(level.var_bfcc77ba77980427, 0, 1);
  } else {
    level ob_story_mission_utils::function_b4f8ffb53f1b8f04(level.var_bfcc77ba77980427, function_9cdbaea6c78ac37b(var_cd7e11dc688992d4));
    logstring("[AquaIntro] Showing objective marker for squad: " + level.var_bfcc77ba77980427 + " :SID" + var_cd7e11dc688992d4.sessionsquadid);
  }

  squadmembers = function_9cdbaea6c78ac37b(var_cd7e11dc688992d4);

  foreach(member in squadmembers) {
    level.var_8d34ad6648c16701.var_4ea8cbf56599aeec enablescriptableplayeruse(member);
  }

  utility::flag_wait("player_used_aqua_laptop");
  utility::flag_set("laptop_interacted");
  var_64bb57aa2d6e8b35 = function_8aa672a8312c4734(var_cd7e11dc688992d4);
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(function_2e4c5c12fbdf9e09("post_tablet"), 0.6);
  thread function_7bbe59a1d193aca3(var_64bb57aa2d6e8b35);

  if(level.var_8d34ad6648c16701.var_4ea8cbf56599aeec) {
    level.var_8d34ad6648c16701.var_4ea8cbf56599aeec freescriptable();
  }

  logstring("[AquaIntro] Hide objective marker for all players in squad: " + level.var_bfcc77ba77980427 + " :SID " + var_cd7e11dc688992d4.sessionsquadid);
  level ob_story_mission_utils::function_bf67716fb8dfd3d4(level.var_bfcc77ba77980427, squadmembers);
  namespace_299913de46d0a77::mark_complete(function_9cdbaea6c78ac37b(var_cd7e11dc688992d4), #"aqua_intro");
}

function function_9c687beafaa9c227(player, skillref, var_ae7ec803e51561ca) {
  var_dca458d5323eaa16 = player.var_dca458d5323eaa16;

  if(!isDefined(var_dca458d5323eaa16)) {
    return false;
  }

  if(var_dca458d5323eaa16[skillref] && var_dca458d5323eaa16[skillref] == var_ae7ec803e51561ca) {
    return true;
  }

  return false;
}

function function_7bbe59a1d193aca3(var_64bb57aa2d6e8b35) {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level endon(#"hash_8ea2d5813fbf0735");
  function_d203ec5720eeebb7(var_64bb57aa2d6e8b35);
  thread function_80bec4787d778a22(var_64bb57aa2d6e8b35);
}

function function_4a4bb65a0dad5d68(activity_instance, var_cd7e11dc688992d4) {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level endon(#"hash_8ea2d5813fbf0735");
  var_3172cc47163b6d34 = "colosseum_exterior_obj_done";
  var_2ec40eb41a3473d8 = "colosseum_exterior_obj_done_for_player";
  var_95744c12a9bd0d73 = "colosseum_enter";
  thread function_dc6ddb8a4427f974();
  logstring("[AquaIntro] Colosseum Exterior Breadcrumbs Setup for Mission Struct - ");
  logstring("[AquaIntro] Colosseum Exterior Breadcrumbs Setup for Mission Struct:Data: squad_leader (" + var_cd7e11dc688992d4.team + ")");
  logstring("[AquaIntro] Colosseum Exterior Breadcrumbs Setup for Mission Struct:Data: team (" + var_cd7e11dc688992d4.team + ")");
  logstring("[AquaIntro] Colosseum Exterior Breadcrumbs Setup for Mission Struct:Data: Session Squad ID (" + var_cd7e11dc688992d4.sessionsquadid + ")");
  players = function_9cdbaea6c78ac37b(var_cd7e11dc688992d4);

  foreach(player in players) {
    logstring("[AquaIntro] Colosseum Exterior Breadcrumbs Logic running for players:player: " + player.name);
  }

  activity_instance thread ob_story_mission_utils::function_56960723e6738b6c(undefined, var_95744c12a9bd0d73, "sat_ob_objectivemarker_location", var_3172cc47163b6d34, var_2ec40eb41a3473d8, function_9cdbaea6c78ac37b(var_cd7e11dc688992d4), 0, 0, undefined, 1);
  level waittill(var_3172cc47163b6d34);
  level notify(#"hash_4b4bb1ff0650b314");
  utility::flag_set(var_3172cc47163b6d34);
}

function function_dc6ddb8a4427f974() {
  level endon(#"hash_4b4bb1ff0650b314");
  utility::flag_wait_any("colosseum_interior_rear_decent", "colosseum_descent", "ring_boss_dead", "colosseum_interior_lounge_approach");
  level.var_8d34ad6648c16701 namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("colosseum_enter");
  level notify(#"colosseum_exterior_obj_done");
}

function function_ced26ee9852b433a(activity_instance, var_cd7e11dc688992d4) {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level endon(#"hash_8ea2d5813fbf0735");
  var_3172cc47163b6d34 = "colosseum_interior_obj_done";
  var_2ec40eb41a3473d8 = "colosseum_interior_obj_done_for_player";
  var_95744c12a9bd0d73 = "colosseum_interior";
  thread function_3bdaef98175988b6();
  logstring("[AquaIntro] Colosseum Interior Breadcrumbs Setup for Mission Struct - ");
  logstring("[AquaIntro] Colosseum Interior Breadcrumbs Setup for Mission Struct:Data: squad_leader (" + var_cd7e11dc688992d4.team + ")");
  logstring("[AquaIntro] Colosseum Interior Breadcrumbs Setup for Mission Struct:Data: team (" + var_cd7e11dc688992d4.team + ")");
  logstring("[AquaIntro] Colosseum Interior Breadcrumbs Setup for Mission Struct:Data: Session Squad ID (" + var_cd7e11dc688992d4.sessionsquadid + ")");

  foreach(player in var_cd7e11dc688992d4.players) {
    logstring("[AquaIntro] Colosseum Interior Breadcrumbs Logic running for players:player: " + player.name);
  }

  activity_instance thread ob_story_mission_utils::function_56960723e6738b6c(undefined, var_95744c12a9bd0d73, "sat_ob_objectivemarker_location", var_3172cc47163b6d34, var_2ec40eb41a3473d8, function_9cdbaea6c78ac37b(var_cd7e11dc688992d4), 0, 0, undefined, 1);
  level waittill(var_3172cc47163b6d34);
  level notify(#"hash_626895fe3f3bb6d6");
  utility::flag_set(var_3172cc47163b6d34);
}

function function_3bdaef98175988b6() {
  level endon(#"hash_626895fe3f3bb6d6");
  utility::flag_wait_any("laptop_interacted", "colosseum_interior_lounge_approach", "ring_boss_dead");
  level.var_8d34ad6648c16701 namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("colosseum_interior");
  level notify(#"colosseum_interior_obj_done");
}

function function_ee1d7610d14cedd9(activity_instance, var_cd7e11dc688992d4) {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level endon(#"hash_8ea2d5813fbf0735");
  var_3172cc47163b6d34 = "colosseum_interior_ring_obj_done";
  var_2ec40eb41a3473d8 = "colosseum_interior_ring_obj_done_for_player";
  var_95744c12a9bd0d73 = "colosseum_interior_ring";
  logstring("[AquaIntro] Colosseum RING Breadcrumbs Setup for Mission Struct - ");
  logstring("[AquaIntro] Colosseum RING Breadcrumbs Setup for Mission Struct:Data: squad_leader (" + var_cd7e11dc688992d4.team + ")");
  logstring("[AquaIntro] Colosseum RING Breadcrumbs Setup for Mission Struct:Data: team (" + var_cd7e11dc688992d4.team + ")");
  logstring("[AquaIntro] Colosseum RING Breadcrumbs Setup for Mission Struct:Data: Session Squad ID (" + var_cd7e11dc688992d4.sessionsquadid + ")");

  foreach(player in var_cd7e11dc688992d4.players) {
    logstring("[AquaIntro] Colosseum RING Breadcrumbs Logic running for players:player: " + player.name);
  }

  activity_instance thread ob_story_mission_utils::function_56960723e6738b6c(undefined, var_95744c12a9bd0d73, "sat_ob_objectivemarker_location", var_3172cc47163b6d34, var_2ec40eb41a3473d8, function_9cdbaea6c78ac37b(var_cd7e11dc688992d4), 0, 0, undefined, 1);
  level waittill(var_3172cc47163b6d34);
  utility::flag_set(var_3172cc47163b6d34);
}

function function_8c603cd5c9c0dff9() {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  utility::flag_wait("scriptables_ready");
  utility::array_call(getscriptablearray("colosseum_scriptable_doors", #targetname), &setscriptablepartstate, "door", "closed");
  utility::array_call(getentitylessscriptablearray("colosseum_scriptable_doors", #targetname), &setscriptablepartstate, "door", "closed");
  utility::array_call(getscriptablearray("colosseum_exit_doors", #script_noteworthy), &setscriptablepartstate, "door", "invisible");
  var_aa51ef46c37c0f49 = getentitylessscriptablearray(undefined, undefined, (44159.8, 22631.3, 290), 32, "door");

  foreach(door in var_aa51ef46c37c0f49) {
    door function_c418bbc62bf5558e();
  }
}

function function_ea365a9a98411b17() {
  devgui::function_9082edeb5db93280("<dev string:x91>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9b>", "<dev string:xb4>", &function_cd40363c343ebca5, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xcd>", "<dev string:xdd>", &function_6884ddd02e1721db, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xed>", "<dev string:xfd>", &function_774d74c3483f2189, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x10d>", "<dev string:x120>", &function_bf9df4fbbc4875df, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x133>", "<dev string:x144>", &function_6e57928403d01d7e, 0);
  devgui::function_77df7fe7dd273e10();
}

function function_230a0a711ac630ab(struct_targetname) {
  start_point = utility::getStruct(struct_targetname, "<dev string:x155>");

  foreach(player in level.var_8d34ad6648c16701.playerparticipants) {
    point = utility::getrandompointincircle(start_point.origin, start_point.radius);
    point = getclosestpointonnavmesh(point);
    player setOrigin(point);
    player setplayerangles(start_point.angles);
  }
}

function function_1f681c397bae7974(activity_instance) {
  logstring("[AquaIntro] Adding AISpawnDirectorAddObjectiveLocations");
  function_1c4c7ef874191be2("colosseum_exclusion_zone", (43770, 25076, 672), 4400, 1);
  function_1c4c7ef874191be2("junction_exclusion_zone", (20842, 20912, 646), 2700, 1);
  function_1c4c7ef874191be2("cliffside_exclusion_zone", (29120, 13806, 646), 2000, 1);
  thread function_cb1874669e655110("colosseum_exclusion_zone", activity_instance);
  thread function_cb1874669e655110("junction_exclusion_zone", activity_instance);
  thread function_cb1874669e655110("cliffside_exclusion_zone", activity_instance);
}

function function_cb1874669e655110(zone_name, activity_instance) {
  level endon(#"game_ended");
  activity_instance utility::waittill_any("activity_ended", "instance_destroyed");
  function_71799ce2c69ce5a9(zone_name);
}

function onplayerjoinsquad(params) {
  self notify(#"hash_b6514a3ed361f011");
  self endon(#"hash_b6514a3ed361f011");
  player = self;
  player endon(#"disconnect");
  namespace_299913de46d0a77::function_6cbd020a22fe877b(player, #"aqua_intro");
  player thread function_3f8c1ad4f6f4c06c();

  if(function_7510f08938a21788()) {
    return;
  }

  var_cd7e11dc688992d4 = level.var_8d34ad6648c16701.var_5ac2b33a07d16f6a[player.sessionsquadid];

  if(!var_cd7e11dc688992d4) {
    logstring("[AquaIntro] Running aqua main for squad id (" + player.sessionsquadid + ")");
    logstring("[AquaIntro] Running aqua main for Player Name (Squad Leader) (" + player.name + ")");
    var_cd7e11dc688992d4 = {
      #sessionsquadid: player.sessionsquadid, #team: player.team, #squad_leader: player
    };
    level.var_8d34ad6648c16701.var_5ac2b33a07d16f6a[player.sessionsquadid] = var_cd7e11dc688992d4;
    thread function_e55b3af4bd44cd0e(var_cd7e11dc688992d4);
    thread function_4d218f5d7a697d97(var_cd7e11dc688992d4, player.sessionsquadid);
  } else {
    logstring("[AquaIntro] Mission Struct was active for player: (" + var_cd7e11dc688992d4.squad_leader.name + ")");
    logstring("[AquaIntro] Mission Struct Data: squad_leader (" + var_cd7e11dc688992d4.team + ")");
    logstring("[AquaIntro] Mission Struct Data: team (" + var_cd7e11dc688992d4.team + ")");
    logstring("[AquaIntro] Mission Struct Data: Session Squad ID (" + var_cd7e11dc688992d4.sessionsquadid + ")");
  }

  function_b15c15ecb47f01be(var_cd7e11dc688992d4, player);
}

function function_3f8c1ad4f6f4c06c() {
  self notify(#"hash_a72de127c052ba7a");
  self endon(#"hash_a72de127c052ba7a");
  level endon(#"game_ended");
  self endon(#"disconnect");
  player = self;
  namespace_299913de46d0a77::function_6cbd020a22fe877b(player, #"aqua_intro");
  utility::flag_wait("aqua_activity_setup");

  if(!isDefined(player)) {
    assertmsg("<dev string:x160>");
    return;
  }

  player utility::ent_flag_wait("squad_play_begin");
  function_d626cc76cae468c1(player, level.var_a90977ed16d411e4);
  utility::flag_wait("sat_aqua_load_cine_done");
}

function private function_b15c15ecb47f01be(var_cd7e11dc688992d4, player) {
  var_cd7e11dc688992d4 ob_story_mission_utils::function_b4f8ffb53f1b8f04(undefined, [player]);
  activity_participation::function_bc67362dace4370c(level.var_8d34ad6648c16701, player, "PlayerJoinedSquad");

  foreach(interact in var_cd7e11dc688992d4.interacts) {
    interact enableplayeruse(player);
  }

  foreach(interact in var_cd7e11dc688992d4.var_c7c318de98659661) {
    interact enablescriptableplayeruse(player);
  }

  foreach(var_f129ebee5ddf9226 in var_cd7e11dc688992d4.var_3ec4323872aed0ef) {
    var_f129ebee5ddf9226 showtoplayer(player);
  }

  if(var_cd7e11dc688992d4.var_261e6593c1f614bf) {}

  if(var_cd7e11dc688992d4.var_4a2d0d0f5eaa64e8) {
    function_d626cc76cae468c1(player, var_cd7e11dc688992d4.var_4a2d0d0f5eaa64e8);
  }

  foreach(var_8a52f1ad442f7d5c in level.var_119fe64f857f4bc7) {
    namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(var_8a52f1ad442f7d5c, [player]);
  }

  foreach(callback in var_cd7e11dc688992d4.var_5f7eb355aa73fe54) {
    profilestart();
    [[callback]](player, var_cd7e11dc688992d4);
    profilestop();
  }

  if(getdvarint(@ "hash_3d946ef6f19eb0c9", 0) > 0) {
    utility::flag_wait("ob_infil_completed");
    wait 2;
    squadmembers = function_9cdbaea6c78ac37b(var_cd7e11dc688992d4);
    namespace_299913de46d0a77::mark_complete(squadmembers, #"aqua_intro");

    foreach(player in level.players) {
      var_d92fdefdf3c0fa9d = (47290, 30437, 866);
      player setOrigin(var_d92fdefdf3c0fa9d);
    }

    return;
  }
}

function private function_7d01d9bdc1a809c5(params) {
  player = self;
  var_cd7e11dc688992d4 = level.var_8d34ad6648c16701.var_5ac2b33a07d16f6a[player.sessionsquadid];
  var_754ac23f63fa61d9 = var_cd7e11dc688992d4.squad_leader == player;
  session_id = player.sessionsquadid;
  player_team = player.team;

  if(var_cd7e11dc688992d4) {
    foreach(callback in var_cd7e11dc688992d4.var_c49c67b9089a7b89) {
      profilestart();
      [[callback]](player, var_cd7e11dc688992d4);
      profilestop();
    }
  }

  waitframe();

  if(var_cd7e11dc688992d4 && var_754ac23f63fa61d9) {
    var_f86d0051dddf69b = squad_utility::getsquadleader(player_team, session_id);

    if(var_f86d0051dddf69b) {
      var_cd7e11dc688992d4.squad_leader = var_f86d0051dddf69b;
      return;
    }

    logstring("[AquaIntro] Resetting for squad ", session_id, " since all players left the match.");
    var_cd7e11dc688992d4 notify(#"squad_left_match");
    function_216f10c03bf30fc9(var_cd7e11dc688992d4, session_id);
  }
}

function private function_4d218f5d7a697d97(var_cd7e11dc688992d4, sessionsquadid) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 waittill(#"completed");
  function_216f10c03bf30fc9(var_cd7e11dc688992d4, sessionsquadid);
}

function private function_216f10c03bf30fc9(var_cd7e11dc688992d4, sessionsquadid) {
  foreach(circle in var_cd7e11dc688992d4.var_3ec4323872aed0ef) {
    circle delete();
  }

  foreach(interact in var_cd7e11dc688992d4.interacts) {
    interact delete();
  }

  foreach(trigger in var_cd7e11dc688992d4.var_7aa9afa172654d67) {
    trigger delete();
  }

  var_cd7e11dc688992d4 ob_story_mission_utils::function_db37c902cddcf209();
  level.var_8d34ad6648c16701.var_5ac2b33a07d16f6a[sessionsquadid] = undefined;
}

function function_e55b3af4bd44cd0e(var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level endon(#"hash_8ea2d5813fbf0735");
  utility::flag_wait("aqua_activity_setup");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
  thread namespace_b19471c739bf2c83::function_c30841c325da9a4c();
  utility::flag_set("cleanup_prop_only_merc_camps");
  function_ea365a9a98411b17();
  function_1f681c397bae7974(level.var_8d34ad6648c16701);
  function_8c603cd5c9c0dff9();
  thread function_a135130088734ca3(var_cd7e11dc688992d4);
  thread function_45a7634ec3442361(level.var_8d34ad6648c16701);
  var_64bb57aa2d6e8b35 utility::ent_flag_wait("squad_play_begin");
  var_64bb57aa2d6e8b35 childthread function_7f4be5677c783cc2(var_cd7e11dc688992d4);
  childthread aqua_intro(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
  utility::flag_wait("aqua_intro_done");
  thread function_a92db8d0f74f96cd(level.var_8d34ad6648c16701, var_cd7e11dc688992d4);
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(function_2e4c5c12fbdf9e09("gas_station"), 0.1);
  childthread function_1b7527368eff75e7(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
  thread function_eff49af9973cb6e3(var_cd7e11dc688992d4, "colosseum_descent", "pre_descend", 0.3, ["gym_breadcrumbs_dead", "smoke_wall_dead", "bar_movers_dead", "bar_movers_1p_dead", "bar_movers_4p_dead", "casino_kickoff_dead"]);
  thread function_eff49af9973cb6e3(var_cd7e11dc688992d4, "gym_breadcrumbs_dead", "post_descend", 0.35, ["smoke_wall_dead", "bar_movers_dead", "bar_movers_1p_dead", "bar_movers_4p_dead", "casino_kickoff_dead"]);
  thread function_eff49af9973cb6e3(var_cd7e11dc688992d4, "smoke_wall_dead", "post_smoke", 0.4, ["bar_movers_dead", "bar_movers_1p_dead", "bar_movers_4p_dead", "casino_kickoff_dead"]);
  thread function_eff49af9973cb6e3(var_cd7e11dc688992d4, "bar_movers_dead", "bar", 0.4, ["casino_kickoff_dead", "casino_kickoff_1p_dead", "casino_kickoff_4p_dead", "casino_wave2_4p_dead"]);
  thread function_eff49af9973cb6e3(var_cd7e11dc688992d4, "bar_movers_1p_dead", "bar", 0.4, ["casino_kickoff_dead", "casino_kickoff_1p_dead", "casino_kickoff_4p_dead", "casino_wave2_4p_dead"]);
  thread function_eff49af9973cb6e3(var_cd7e11dc688992d4, "bar_movers_4p_dead", "bar", 0.4, ["casino_kickoff_dead", "casino_kickoff_1p_dead", "casino_kickoff_4p_dead", "casino_wave2_4p_dead"]);
  thread function_eff49af9973cb6e3(var_cd7e11dc688992d4, "casino_kickoff_dead", "pre_boxing", 0.5, "laptop_interacted");
  thread function_eff49af9973cb6e3(var_cd7e11dc688992d4, "casino_kickoff_1p_dead", "pre_boxing", 0.5, "laptop_interacted");
  thread function_eff49af9973cb6e3(var_cd7e11dc688992d4, "casino_kickoff_4p_dead", "pre_boxing", 0.5, "laptop_interacted");
  thread function_eff49af9973cb6e3(var_cd7e11dc688992d4, "casino_wave2_4p_dead", "pre_boxing", 0.5, "laptop_interacted");
  level.var_8d34ad6648c16701 childthread function_2a57585193d4d938();
  childthread function_7a068f54de146c4c();
}

function function_7510f08938a21788() {
  return utility::flag("laptop_interacted");
}

function aqua_intro(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");
  var_cd7e11dc688992d4 namespace_299913de46d0a77::function_800aae15896dfec6(var_64bb57aa2d6e8b35.players, #"aqua_intro");
  var_64bb57aa2d6e8b35 utility::ent_flag_wait("squad_play_begin");
  level thread function_cddb50034003950e(var_cd7e11dc688992d4);

  foreach(var_8a52f1ad442f7d5c in level.var_119fe64f857f4bc7) {
    namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(var_8a52f1ad442f7d5c, var_64bb57aa2d6e8b35.players);
  }

  var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886("sat_cin_aqua_intro_flythrough", {
    #timeout: 25, #var_f30dcea9829795ca: 1, #countdown: 0, #players: var_64bb57aa2d6e8b35.players
  });
  var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886("sat_aqua_load", {
    #timeout: 43, #var_f30dcea9829795ca: 1, #countdown: 0, #players: var_64bb57aa2d6e8b35.players
  });
  utility::flag_set("sat_aqua_load_cine_done");
  var_cd7e11dc688992d4.squad_leader chyron::function_a6d314bf326b0e52("aqua_intro");
  utility::flag_wait("ob_infil_completed");
  wait 2;
  thread function_ad0cf45bba1fa082(var_64bb57aa2d6e8b35);
  level.var_8d34ad6648c16701 ob_story_mission_utils::function_b3e9457491e7af72(%"hash_788e0cb57ce53966", [self]);
  utility::flag_set("aqua_intro_done");
}

function function_ad0cf45bba1fa082(var_64bb57aa2d6e8b35) {
  level endon(#"game_ended");
  wait 1;
  overlord::playconversation("aqua_infil_colosseum_convo", var_64bb57aa2d6e8b35.players);
  utility::flag_set("convo_play_intro_briefing_done");
}

function function_1b7527368eff75e7(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_12b865cf2274ff25 = utility::getStruct("vehicle_crate", "targetname");
  end_time = gettime() + 30000;
  var_8e8a0ccf37a88121 = 0;
  min_dist_squared = squared(2500);

  while(!var_8e8a0ccf37a88121 && var_64bb57aa2d6e8b35.players.size > 0) {
    if(gettime() > end_time) {
      break;
    }

    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(isDefined(player) && isDefined(var_12b865cf2274ff25)) {
        var_3c033499e8ad713 = distance2dsquared(var_12b865cf2274ff25.origin, player.origin);

        if(var_3c033499e8ad713 < min_dist_squared) {
          var_8e8a0ccf37a88121 = 1;
          break;
        }
      }
    }

    waitframe();
  }

  if(var_64bb57aa2d6e8b35.players.size == 0) {
    return;
  }

  var_cd7e11dc688992d4 childthread function_fde859de4858f491(var_64bb57aa2d6e8b35.players, "hint_drone_launcher", &"sat_ob/hint_drone_launcher_gamepad", &"sat_ob/hint_drone_launcher_kbm");
}

function function_fde859de4858f491(players, var_df5b90e716ef83a7 = "hint_wingsuit_deploy", var_f6265b75eb751fe1 = &"sat_ob/bigmap_avalon", var_d0f27fc78fd36d9a, delay = 0) {
  wait delay;

  foreach(player in players) {
    if(isDefined(player)) {
      if(var_d0f27fc78fd36d9a && !player usinggamepad()) {
        player utility::callsharedfunc(#"hint", #"add_simple", var_df5b90e716ef83a7, var_d0f27fc78fd36d9a, 10);
        continue;
      }

      player utility::callsharedfunc(#"hint", #"add_simple", var_df5b90e716ef83a7, var_f6265b75eb751fe1, 10);
    }
  }
}

function private function_e74dd638017a22f4(state, squad) {
  switch (state) {
    case #"hash_1c39674e5b0de0f3":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_restricted_area_e_lp", 0, 120, 2, 16, 16);
      break;
    case #"hash_9e02cd4a0f3ca981":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_combat_f_lp", 1, 120, 2, 16, 16);
      break;
    case #"hash_3015d6b4c9f55525":
    case #"hash_7b6614415d1b2e48":
    default:
      break;
  }
}

function private function_7f4be5677c783cc2(mission) {
  level endon(#"game_ended");
  self notify(#"hash_6d4d4c5e0de6c74b");
  self endon(#"hash_6d4d4c5e0de6c74b");
  mission endon(#"reset");
  squad = self;
  assert(squad.index == mission.sessionsquadid);
  assert(snd::issquad(squad));
  assert(isPlayer(squad.players[0]));
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(squad.players[0]);

  if(!arraycontains(["aqua_intro", "aqua_virus", "aqua_complete"], var_950c5eed6692bff6.var_95187d00e551cc6)) {
    return;
  }

  utility::flag_wait("aqua_activity_setup");
  waittillframeend();
  assert(isPlayer(squad.players[0]));
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(squad.players[0]);
  assert(isstruct(var_950c5eed6692bff6) && isstring(var_950c5eed6692bff6.var_95187d00e551cc6));

  switch (var_950c5eed6692bff6.var_95187d00e551cc6) {
    case #"hash_e32da8ba4c7bc478":
    default:
      utility::flag_wait("ob_infil_completed");
      namespace_299913de46d0a77::function_800aae15896dfec6(squad.players, #"aqua_intro");
      utility::flag_wait("sat_aqua_load_cine_done");
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "underscore_oneshots_a");
      trigger_radius = spawn("trigger_radius", (44736, 23460, 686), 0, 5536, 960);
      trigger_radius snd::function_6586ce2a43bdd77e(squad);
      trigger_radius delete();
      trigger_radius = undefined;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_restricted_area_e_lp", 5, 138, 1, 28, 42);
      utility::flag_wait("colosseum_descent");
      namespace_6d6019dc2e6fcbab::function_54ea0af205a8525f(squad, &function_e74dd638017a22f4);
      utility::flag_wait("ring_boss_dead");
      namespace_6d6019dc2e6fcbab::function_9decba9f8c0cb18(squad);
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("player_used_aqua_laptop");
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_avalon_contract_accept_e");
      wait 8.69565;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_restricted_area_e_lp", 4, 138, 1, 28, 42);
    case #"hash_28174bf22c4e7503":
      namespace_299913de46d0a77::function_800aae15896dfec6(squad.players, #"aqua_virus");
      utility::flag_wait("interacted_with_samsite_keyboard_aqua_virus");
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_combat_e_lp", 6, 155, 17, 28, 42);
    case #"hash_305c4bd9fa706925":
      namespace_299913de46d0a77::function_800aae15896dfec6(squad.players, #"aqua_complete");
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_avalon_contract_success_e");
      level waittill(#"sam_used");
      break;
  }
}

function private function_a135130088734ca3(var_cd7e11dc688992d4) {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");

  if(!level.var_119fe64f857f4bc7) {
    level.var_119fe64f857f4bc7 = [];
    var_bbf882138f377e20 = utility::getStructArray("aqua_vehicle_section_ability_crate", "targetname");

    foreach(var_da0cdf525631a913 in var_bbf882138f377e20) {
      if(var_da0cdf525631a913) {
        if(var_da0cdf525631a913.script_noteworthy) {
          var_b8200c906b85c972 = strtok(var_da0cdf525631a913.script_noteworthy, " ");

          if(!isDefined(var_b8200c906b85c972[0])) {
            var_b8200c906b85c972[0] = "super_war_machine";
          }

          if(!isDefined(var_b8200c906b85c972[1])) {
            var_b8200c906b85c972[1] = "super_bubble_shield";
          }

          crate = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_da0cdf525631a913.origin, var_b8200c906b85c972[0], var_b8200c906b85c972[1], #"default");
          namespace_1df2b87c9ee61204::function_1dfd8b3bc8e33dd8(crate);
          level.var_119fe64f857f4bc7[level.var_119fe64f857f4bc7.size] = crate;
        }
      }
    }

    var_bbf882138f377e20 = utility::getStructArray("coloseum_interior_ability_case_major", "targetname");

    foreach(struct in var_bbf882138f377e20) {
      abilities = strtok(struct.script_noteworthy, "|");
      crate = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, abilities[0], abilities[1], #"default", struct.angles);
      namespace_1df2b87c9ee61204::function_1dfd8b3bc8e33dd8(crate);
      level.var_119fe64f857f4bc7[level.var_119fe64f857f4bc7.size] = crate;
    }

    var_bbf882138f377e20 = utility::getStructArray("coloseum_interior_ability_case_minor", "targetname");

    foreach(struct in var_bbf882138f377e20) {
      abilities = strtok(struct.script_noteworthy, "|");
      crate = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, abilities[0], abilities[1], #"tactical", struct.angles);
      namespace_1df2b87c9ee61204::function_1dfd8b3bc8e33dd8(crate);
      level.var_119fe64f857f4bc7[level.var_119fe64f857f4bc7.size] = crate;
    }

    var_bbf882138f377e20 = utility::getStructArray("aqua_defense_ability_cache", "targetname");

    foreach(struct in var_bbf882138f377e20) {
      crate = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_survival_life_drain", "super_drone_launcher", #"default");
      namespace_1df2b87c9ee61204::function_1dfd8b3bc8e33dd8(crate);
      level.var_119fe64f857f4bc7[level.var_119fe64f857f4bc7.size] = crate;
    }
  }

  structs = utility::getStructArray("placed_ammo", "targetname");

  foreach(struct in structs) {
    spawnoptions = common_item::function_65c7b093a7001815(struct.origin, struct.angles);
    spawnoptions.var_fd47e835523b473f = 1;
    item = common_item::function_61c2c0251e742ffd(%"itemspawnentry:ob_sat_item_ammo", undefined, spawnoptions);
    item thread function_48e3efb3ea4dbc32(level.var_8d34ad6648c16701);
  }

  ammo_restock_crate = utility::getStruct("ammo_restock_crate", "targetname");
  var_907a9b6ddad6e01f = spawnscriptable("military_ammo_restock_story", ammo_restock_crate.origin, ammo_restock_crate.angles);
  var_907a9b6ddad6e01f thread function_48e3efb3ea4dbc32(level.var_8d34ad6648c16701);
  var_1b9bc834b6937a8f = utility::getStructArray("aqua_equipment", "targetname");

  foreach(struct in var_1b9bc834b6937a8f) {
    level.var_97db93a6b414090d = 1;
    spawnoptions = common_item::function_bc5ff2958b71a708(struct.origin, struct.angles);
    spawnoptions.var_fd47e835523b473f = 1;
    var_a9a03777c7dc2dbb = struct.script_noteworthy;

    if(var_a9a03777c7dc2dbb == "ob_sat_item_mini_sentry_sm") {
      var_a9a03777c7dc2dbb = "ob_sat_item_mini_sentry";
    }

    item = common_item::function_61c2c0251e742ffd(hashcat(%"itemspawnentry:", var_a9a03777c7dc2dbb), 1, spawnoptions);
    item thread function_48e3efb3ea4dbc32(level.var_8d34ad6648c16701);
  }

  if(!utility::flag("aqua_spawned_supply_caches")) {
    utility::flag_set("aqua_spawned_supply_caches");
    ob_story_mission_utils::function_e6799e9a19df2365("defend_crates");
    ob_story_mission_utils::function_e6799e9a19df2365("colosseum_crates", %"hash_63c27913151b1772");
    ob_story_mission_utils::function_e6799e9a19df2365("vehicle_crate", %"hash_63c27913151b1772");
  }
}

function function_e6f763b54a606b8f(activity_instance, origin_offset = (0, 0, 20), var_cd7e11dc688992d4) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  struct = self;
  var_4ea8cbf56599aeec = spawnscriptable("sat_ob_aquarius_laptop_scriptable", self.origin + origin_offset, self.angles);
  waitframe();

  if(isDefined(var_4ea8cbf56599aeec)) {
    activity_instance.var_4ea8cbf56599aeec = var_4ea8cbf56599aeec;
    var_4ea8cbf56599aeec setscriptablepartstate("laptop_model", "visible");
    var_4ea8cbf56599aeec setscriptablepartstate("interact", "usable");
    interaction::function_2558ae94964fd952(var_4ea8cbf56599aeec, &function_f555801788201cd8);
    var_4ea8cbf56599aeec function_7653c765b6c7b815();
    var_4ea8cbf56599aeec.var_cd7e11dc688992d4 = var_cd7e11dc688992d4;

    if(!isDefined(var_cd7e11dc688992d4.var_c7c318de98659661)) {
      var_cd7e11dc688992d4.var_c7c318de98659661 = [];
    }

    var_cd7e11dc688992d4.var_c7c318de98659661[var_cd7e11dc688992d4.var_c7c318de98659661.size] = var_4ea8cbf56599aeec;
  }
}

function function_f555801788201cd8(player) {
  scriptable = self;

  if(!isPlayer(player) || player.inlaststand || !isalive(player) || player isreloading() || player isgestureplaying()) {
    return;
  }

  var_cd7e11dc688992d4 = level.var_8d34ad6648c16701.var_5ac2b33a07d16f6a[player.sessionsquadid];
  assert(isDefined(var_cd7e11dc688992d4), "<dev string:x192>");
  player playsoundtoplayer("fly_aqua_pickup_tablet", player);

  foreach(member in function_9cdbaea6c78ac37b(var_cd7e11dc688992d4)) {
    scriptable disablescriptableplayeruse(member);
    member notify(#"hash_ffe69ea0a1997f22");
  }

  scriptable.var_cd7e11dc688992d4.var_c7c318de98659661 = arrayremove(scriptable.var_cd7e11dc688992d4.var_c7c318de98659661, scriptable);
  utility::flag_set("player_used_aqua_laptop");
  var_cd7e11dc688992d4 notify(#"player_used_aqua_laptop");
}

function function_71da1d2641051c1(player) {
  scriptable = self;

  if(!isPlayer(player)) {
    return;
  }

  if(player.inlaststand || !isalive(player)) {
    return;
  }

  if(player isgestureplaying() && player isswimming()) {
    var_5a1e1f6b26508bfe = 1;
  }

  if(!var_5a1e1f6b26508bfe && (player isreloading() || player isgestureplaying())) {
    return;
  }

  var_8fe65b23a5b0f090 = level.var_8d34ad6648c16701.var_5ac2b33a07d16f6a[player.sessionsquadid];
  assert(isDefined(var_8fe65b23a5b0f090), "<dev string:x192>");

  foreach(member in function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090)) {
    scriptable disablescriptableplayeruse(member);
    member notify(#"hash_ffe69ea0a1997f22");
  }

  var_8fe65b23a5b0f090 notify(#"hash_797769f0068ad09a");
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_5a3a3cf897b379b3() {
  level.var_53153714629116b9 = undefined;
  level.var_96700fa8603b772b = undefined;
  level.var_5e7bd351b940c391 = undefined;
  level.var_f8c0732ad7e04f9c = undefined;
  level.modifyvehicledamage = undefined;
  utility::flag_clear("cleanup_prop_only_merc_camps");
  utility::flag_clear("rpg_interceptors_spawned");
  utility::flag_clear("colosseum_exterior_ai_spawned");
  utility::flag_clear("colosseum_interior_gym_enter");
  utility::flag_clear("colosseum_interior_rear_decent");
  utility::flag_clear("colosseum_interior_lounge_approach");
  utility::flag_clear("aqua_activity_setup");
  utility::flag_clear("colosseum_exterior_obj_done");
  utility::flag_clear("colosseum_interior_obj_done");
  utility::flag_clear("colosseum_interior_ring_obj_done");
  utility::flag_clear("player_used_aqua_laptop");
  utility::flag_clear("laptop_interacted");
  utility::flag_clear("sat_aqua_load_cine_done");
  utility::flag_clear("aqua_intro_done");
  utility::flag_clear("pre_descend");
  utility::flag_clear("post_descend");
  utility::flag_clear("post_smoke");
  utility::flag_clear("bar");
  utility::flag_clear("pre_boxing");
  utility::flag_clear("enter_underground_convo_done");
  utility::flag_clear("post_tablet_conversation_done");
  utility::flag_clear("aqua_virus_started");
  utility::flag_clear("sam_site_breadcrumb_obj_done");
  utility::flag_clear("interacted_with_samsite_keyboard_aqua_virus");
  utility::flag_clear("checkpoint_set_samsite");
  utility::flag_clear("squad_respawned");
  utility::flag_clear("sam_site_breadcrumbs_setup");
  utility::flag_clear("convo_play_intro_briefing_done");
  utility::flag_clear("convo_followup_intro_done");
  utility::flag_clear("colosseum_descent");
  utility::flag_clear("gym_breadcrumbs_dead");
  utility::flag_clear("smoke_wall_dead");
  utility::flag_clear("bar_movers_dead");
  utility::flag_clear("bar_movers_1p_dead");
  utility::flag_clear("bar_movers_4p_dead");
  utility::flag_clear("casino_kickoff_dead");
  utility::flag_clear("casino_kickoff_1p_dead");
  utility::flag_clear("casino_kickoff_4p_dead");
  utility::flag_clear("casino_wave2_4p_dead");
  utility::flag_clear("ring_generics_dead");
  utility::flag_clear("ring_robots_dead");
  utility::flag_clear("ring_boss_dead");
  logstring("[AquaIntro] CLEARED ALL THE FLAGS ");
}

function function_1b10585c0a2c7dc6(activity, variant) {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance waittill(#"instance_destroyed");
  wait 1;

  if(isDefined(level.var_fc321d5a10a404ba)) {
    logstring("[AquaIntro] - restarting Activty from level.aqua_house_info");
    level namespace_f072bc6489450c19::function_d65108bd52726c7c(level.var_fc321d5a10a404ba);
    return;
  }

  logstring("[AquaIntro] - FAILED to find level.aqua_house_info");
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  if(level.var_8d34ad6648c16701.var_4ea8cbf56599aeec) {
    level.var_8d34ad6648c16701.var_4ea8cbf56599aeec freescriptable();
    level.var_8d34ad6648c16701.var_4ea8cbf56599aeec = undefined;
  }

  var_aa51ef46c37c0f49 = getentitylessscriptablearray(undefined, undefined, (44159.8, 22631.3, 290), 32, "door");

  foreach(door in var_aa51ef46c37c0f49) {
    door function_578c8264a51e84e1();
  }

  level callback::remove(#"hash_30551a2bbdd04e2c", &function_31e371108b89570d);
  var_75d3eeb9e68d8545 = activity_instance.var_5ac2b33a07d16f6a;

  foreach(var_cd7e11dc688992d4 in var_75d3eeb9e68d8545) {
    squad = teams::function_72b89edf6b47c40a(var_cd7e11dc688992d4);

    if(isDefined(squad)) {
      squad.var_b91e72be8e4d31f6 = undefined;
    }

    logstring("[AquaIntro] Cleaning up Squad Struct for " + var_cd7e11dc688992d4.squad_leader.name);
    var_cd7e11dc688992d4 notify(#"completed");
  }

  logstring("[AquaIntro] Clearing Active Squads ");
  activity_instance.var_5ac2b33a07d16f6a = [];

  if(level.var_bfcc77ba77980427) {
    level ob_story_mission_utils::function_356faab252b1720a(level.var_bfcc77ba77980427);
    level.var_bfcc77ba77980427 = undefined;
  }

  logstring("[AquaIntro] DESTROYING ACTIVITY ");
  function_5a3a3cf897b379b3();
}

function function_cb3c402b71a62d43() {
  return (0, 0, 0);
}

function function_470b4f0cecef4cf4(relevantinfostruct) {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = (0, 0, 0);
  var_983974fc347bb3cb.angles = (0, 0, 0);
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  logstring("[AquaIntro] PLAYER joined ACTIVITY AQUARIUS intro");
}

function player_left_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  logstring("[AquaIntro] PLAYER left ACTIVITY AQUARIUS intro");
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;

  if(!activity_instance.playerparticipants.size) {
    level notify(#"hash_8ea2d5813fbf0735");
    var_75d3eeb9e68d8545 = level.var_8d34ad6648c16701.var_5ac2b33a07d16f6a;

    foreach(var_cd7e11dc688992d4 in var_75d3eeb9e68d8545) {
      logstring("[AquaIntro] Cleaning up Squad Struct in player_left_activity(..) for " + var_cd7e11dc688992d4.squad_leader.name);
      var_cd7e11dc688992d4 notify(#"completed");
    }

    activity_instance.var_5ac2b33a07d16f6a = [];

    if(activity_instance_common::getactivitystate(activity_instance) == "Active") {
      activity_instance_common::endactivity(activity_instance, 0);
    }
  }
}

function function_fcc89cffa2118e54(var_c9dbc79084727092) {
  overlord::playconversation("aqua_infil_colosseum_convo", var_c9dbc79084727092);
  function_88edf751cd33a109(var_c9dbc79084727092);
}

function function_88edf751cd33a109(var_c9dbc79084727092) {
  overlord::playconversation("aqua_intro_kagan_conversation", var_c9dbc79084727092);
}

function function_95a42b8c497aa56c() {
  self endon(#"death_or_disconnect");
  var_6927d6eef89ec873 = getnoentvolumearray("aquarius_intro_karma_proximity_trigger", #targetname)[0];

  if(var_6927d6eef89ec873) {
    self endon(#"hash_ffe69ea0a1997f22");
    self endon(#"hash_422b2061ab9efca1");

    while(true) {
      var_6927d6eef89ec873 waittill(#"trigger", ent);

      if(ent == self) {
        squad_leader = squad_utility::getsquadleader(self.team, self.sessionsquadid) ?? self;
        squad = squad_leader squad_utility::getsquadmembers(squad_leader.team, 0);
        overlord::playevent("aqua_intro_karma_reached", squad);

        foreach(var_8a958389218cbbb3 in squad) {
          if(var_8a958389218cbbb3 != self) {
            var_8a958389218cbbb3 notify(#"hash_422b2061ab9efca1");
          }
        }

        return;
      }

      waitframe();
    }
  }
}

function function_8aa672a8312c4734(var_8fe65b23a5b0f090) {
  return teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
}

function function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090) {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);

  if(!var_64bb57aa2d6e8b35.players.size) {
    var_8fe65b23a5b0f090 notify(#"hash_70db2fae739a03df");
  }

  return var_64bb57aa2d6e8b35.players;
}

function function_4631d0ed5d05501d(killstreakref, origin) {
  var_88a8281b36a969db = spawnscriptable(killstreakref, origin, (0, 0, 0));
  return var_88a8281b36a969db;
}

function function_927b709d63180a7c(origin, radius, var_2a5fa9b2868542da, color) {
  if(!isDefined(color)) {
    color = (1, 1, 1);
  }

  level endon(#"game_ended");
  level endon(var_2a5fa9b2868542da);

  if(getdvarint(@ "hash_31159fd583f97077", 0) < 1) {
    return;
  }

  while(true) {
    sphere(origin, radius, color, 0, 1);
    waitframe();
  }
}

function function_28890aa04eb7564() {
  return level.var_8d34ad6648c16701;
}

function function_824f1759ae19838a() {
  activity = function_28890aa04eb7564();
  var_75d3eeb9e68d8545 = activity.var_5ac2b33a07d16f6a;
  var_f68d1141ea1c4af2 = [];

  foreach(var_cd7e11dc688992d4 in var_75d3eeb9e68d8545) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
    var_f68d1141ea1c4af2[var_f68d1141ea1c4af2.size] = var_64bb57aa2d6e8b35;
  }

  return var_f68d1141ea1c4af2;
}

function function_1091be44e23ef2ad(var_8fe65b23a5b0f090, delay, flag) {
  level endon(#"game_ended");

  if(flag) {
    utility::flag_wait(flag);
  }

  if(delay) {
    wait delay;
  }

  var_c9dbc79084727092 = function_e16b62019aa8c4f(var_8fe65b23a5b0f090);
  overlord::playconversation("aqua_infil_colosseum_convo", var_c9dbc79084727092);
}

function function_8e868d0c75280fdb(var_64bb57aa2d6e8b35, delay) {
  level endon(#"game_ended");
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  utility::flag_wait("convo_play_intro_briefing_done");
  level function_3d1e86ddfbdca70d(60, "gas_station_dead");

  if(delay) {
    wait delay;
  }

  overlord::playconversation("aqua_stronghold_intro_travel_long", level.var_8d34ad6648c16701.playerparticipants);
  utility::flag_set("convo_followup_intro_done");
}

function function_3d1e86ddfbdca70d(timeout = 2, endonstr = "stop_squad_vehicle_enter_watcher") {
  self endon(#"hash_9898af34d0439e94", endonstr);
  wait timeout;
  self notify(#"hash_9898af34d0439e94");
}

function function_e16b62019aa8c4f(var_8fe65b23a5b0f090) {
  players = [];

  if(!var_8fe65b23a5b0f090) {
    var_9b43c3d8c96cb2f5 = function_824f1759ae19838a();

    foreach(squad in var_9b43c3d8c96cb2f5) {
      if(squad.players.size > 0) {
        players = arraycombineunique(players, squad.players);
      }
    }

    return players;
  }

  if(var_8fe65b23a5b0f090.players && var_8fe65b23a5b0f090.players.size > 0) {
    return var_8fe65b23a5b0f090.players;
  }

  if(players.size == 0) {
    return level.players;
  }
}

function function_d6df69f5a3680c4d(var_8fe65b23a5b0f090) {
  level endon(#"colosseum_descent");
  level endon(#"hash_8de77499682d5308");
  level endon(#"game_ended");
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  var_b29c770654ff526d = utility::getStruct("colosseum_spot_trigger", "targetname");

  while(true) {
    var_b29c770654ff526d waittill(#"trigger", who);

    if(who.owner && isPlayer(who.owner)) {
      break;
    }

    if(isPlayer(who)) {
      break;
    }
  }

  utility::flag_wait_any("rpg_interceptors_spawned", "colosseum_exterior_ai_spawned");
  var_75d3eeb9e68d8545 = level.var_8d34ad6648c16701.var_5ac2b33a07d16f6a;

  foreach(var_cd7e11dc688992d4 in var_75d3eeb9e68d8545) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
    var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(function_2e4c5c12fbdf9e09("pre_colosseum"), 0.2);
    thread function_3cc6b8aa11d7f36b(var_64bb57aa2d6e8b35);
  }
}

function function_3cc6b8aa11d7f36b(var_8fe65b23a5b0f090) {
  var_c9dbc79084727092 = function_e16b62019aa8c4f(var_8fe65b23a5b0f090);
  utility::flag_wait("convo_followup_intro_done");
  overlord::playconversation("aqua_colosseum_reveal", var_c9dbc79084727092);
}

function function_a38ef6e63f7c7610(var_8fe65b23a5b0f090, var_704aa5dd244e4fba = 3) {
  level endon(#"game_ended");
  utility::flag_wait("enter_underground_convo_done");
  wait var_704aa5dd244e4fba;
  var_c9dbc79084727092 = function_e16b62019aa8c4f(var_8fe65b23a5b0f090);
  overlord::playconversation("aqua_underground_early_combat", self.playerparticipants);
}

function function_26f488e58538a7dd(var_8fe65b23a5b0f090, var_704aa5dd244e4fba = 3) {
  level endon(#"game_ended");
  level endon(#"colosseum_interior_lounge_approach");
  wait var_704aa5dd244e4fba;
  overlord::playconversation("aqua_kill_commander", self.playerparticipants);
}

function function_2ebd6733307e2d50(var_8fe65b23a5b0f090, var_704aa5dd244e4fba = 3) {
  level endon(#"game_ended");
  level endon(#"colosseum_interior_lounge_approach");
  wait var_704aa5dd244e4fba;
  var_c9dbc79084727092 = function_e16b62019aa8c4f(var_8fe65b23a5b0f090);
  overlord::playconversation("aqua_underground_combat_encouragement", self.playerparticipants);
}

function function_d5036856bfb08a41(var_8fe65b23a5b0f090, var_704aa5dd244e4fba = 3) {
  level endon(#"game_ended");
  wait var_704aa5dd244e4fba;
  var_75d3eeb9e68d8545 = level.var_8d34ad6648c16701.var_5ac2b33a07d16f6a;

  foreach(var_cd7e11dc688992d4 in var_75d3eeb9e68d8545) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
    var_c9dbc79084727092 = function_e16b62019aa8c4f(var_64bb57aa2d6e8b35);
    overlord::playconversation("aqua_underground_encounter_robots", var_c9dbc79084727092);
  }
}

function function_28506303ef365913(var_8fe65b23a5b0f090) {
  overlord::playconversation("aqua_enter_underground_convo", self.playerparticipants);
  utility::flag_set("enter_underground_convo_done");
}

function function_d203ec5720eeebb7(var_8fe65b23a5b0f090) {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level endon(#"hash_8ea2d5813fbf0735");
  var_c9dbc79084727092 = function_e16b62019aa8c4f(var_8fe65b23a5b0f090);
  overlord::playevent("tacb_wchealthupgrade", var_c9dbc79084727092, 0.25, undefined, 1);
}

function function_80bec4787d778a22(var_8fe65b23a5b0f090) {
  level.var_8d34ad6648c16701 endon(#"instance_destroyed");
  level endon(#"hash_8ea2d5813fbf0735");
  wait 0.5;
  var_c9dbc79084727092 = function_e16b62019aa8c4f(var_8fe65b23a5b0f090);
  overlord::playconversation("aqua_after_grabbing_tablet_convo", var_c9dbc79084727092, 0.5);
  utility::flag_set("post_tablet_conversation_done");
}

function function_45a7634ec3442361(activity_instance) {
  structs = utility::getStructArray("aqua_veh_sat_medium_truck_mg_ob", "targetname");

  foreach(struct in structs) {
    struct.vehicle = function_51b22f2acf0c668(struct, activity_instance);
    struct.vehicle thread function_48e3efb3ea4dbc32(activity_instance);
  }
}

function private function_51b22f2acf0c668(spawn_struct, activity_instance) {
  spawn_data = {
    #triggerrecycle: 1, #var_499a16b493ff31ed: 1, #initai: 0, #team: "neutral", #angles: spawn_struct.angles, #origin: spawn_struct.origin
  };
  spawn_data vehicle_spawn::prevent_respawn();
  var_8f7147b897fe2336 = {};
  vehicle = activity_instance namespace_10644456bd81b45c::function_5ff6eedd0b208f48(%"hash_56311b5cc8c94835", spawn_data, var_8f7147b897fe2336);
  return vehicle;
}

function function_48e3efb3ea4dbc32(activity_instance) {
  level endon(#"game_ended");
  self endon(#"death");
  activity_instance utility::waittill_any("activity_ended", "instance_destroyed");

  if(isent(self)) {
    activity_instance namespace_10644456bd81b45c::function_360d7e0860217cf4(self);
  }

  if(isent(self)) {
    self delete();
    return;
  }

  if(self isscriptableinstance()) {
    self freescriptable();
  }
}

function private function_cddb50034003950e(var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");

  if(getdvarint(@ "hash_ac9c0ae5e77db9d5", 0)) {
    return;
  }

  utility::flag_wait("aqua_activity_setup");

  if(!getdvarint(@ "hash_5991a22fd2856409", 0)) {
    if(!isDefined(level.var_ee90b50283da62f1)) {
      level.var_ee90b50283da62f1 = getnoentvolumearray("aqua_oob_volume", #targetname);
    }
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
  childthread namespace_299913de46d0a77::function_cddb50034003950e(var_64bb57aa2d6e8b35, level.var_ee90b50283da62f1);
}