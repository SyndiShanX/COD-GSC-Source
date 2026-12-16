/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_72c560c01b74f3db.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_260830c4068c44eb;
#using script_7540b06028fffa17;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\ai\spawn;
#using scripts\common\utility;

#namespace ai_spawn_director;

function function_a7044e927fb98ef7() {}

function function_4178d7b30b57255e(var_557bc1830d7ef7dd) {
  request_id = function_80502e55e6a8229a(var_557bc1830d7ef7dd);
  function_ef57f478f96b050c(request_id, 1);
  return request_id;
}

function function_5916e5e063ec9645(var_7157a9997af97948, var_fc668e169befe9d4, var_9b09fc41cf5af0cf) {
  request_id = var_7157a9997af97948;

  if(isstring(var_7157a9997af97948)) {
    request_id = function_80502e55e6a8229a(var_7157a9997af97948);
  }

  if(var_fc668e169befe9d4) {
    function_c99d360d62c49a9c(request_id, &function_e2fda14796be834b, var_fc668e169befe9d4);
  }

  if(var_9b09fc41cf5af0cf) {
    function_53289c032f506bb1(request_id, &function_e2fda14796be834b, var_9b09fc41cf5af0cf);
  }

  function_ef57f478f96b050c(request_id, 1);
}

function private function_e2fda14796be834b(request_id, userdata) {
  return level utility::flag(userdata);
}

function array_spawn_function_targetname(targetname, func, ...) {
  assert(isDefined(func), "<dev string:x24>");
  array = [[level.var_801f708fff2ed632]](targetname, "targetname");
  array_spawn_function(array, func, flat_args(vararg, varargcount));
}

function array_spawn_function_noteworthy(noteworthy, func, ...) {
  assert(isDefined(func), "<dev string:x58>");
  array = [[level.var_801f708fff2ed632]](noteworthy, "script_noteworthy");
  array_spawn_function(array, func, flat_args(vararg, varargcount));
}

function array_spawn_function(array, func, ...) {
  assert(isDefined(func), "<dev string:x8c>");
  assert(isDefined(array), "<dev string:xb5>");
  assert(isarray(array), "<dev string:xb5>");
  assert(array.size, "<dev string:xca>");

  foreach(spawner in array) {
    spawner thread add_spawn_function(func, flat_args(vararg, varargcount));
  }
}

function add_spawn_function(function, ...) {
  if(!isDefined(self.spawn_functions)) {
    self.spawn_functions = [];
  }

  foreach(func_array in self.spawn_functions) {
    if(func_array["function"] == function) {
      return;
    }
  }

  func = [];
  func["function"] = function;
  func["vararg"] = vararg;
  func["varargcount"] = varargcount;
  self.spawn_functions[self.spawn_functions.size] = func;
}

function array_spawn_targetname(targetname) {
  spawners = [[level.var_801f708fff2ed632]](targetname, "targetname");
  assert(isDefined(spawners), "<dev string:xdf>" + targetname);
  assert(isarray(spawners), "<dev string:xdf>" + targetname);
  assert(spawners.size, "<dev string:xdf>" + targetname);
  groupid = function_e19f6a00c4bb7490(targetname, 0, 1, 1, 1, 2);
  assert(isDefined(groupid), "<dev string:x10d>");
  userdata = spawnStruct();
  userdata.ai_array = [];
  userdata.spawner_array = [];
  function_35aa3b1d92cd8207("OnSpawned", groupid, &function_22bf8a44780c9038, userdata);
  function_35aa3b1d92cd8207("FinishedSpawningGroup", groupid, &function_982baa735109012c, userdata);
  function_35aa3b1d92cd8207("Shutdown", groupid, &function_43eed35c324d33bc, userdata);

  foreach(spawner in spawners) {
    count = spawner.count ?? 1;
    aitypename = spawner.script_aitype ?? spawner.classname;
    aitypename = removesubstr(aitypename, "actor_");

    for(index = 0; index < count; index++) {
      var_6d63bc1fea0a37c2 = function_9893a28f1d682a28(groupid, aitypename, spawner.origin, spawner.angles, 3);
      userdata.spawner_array[var_6d63bc1fea0a37c2] = spawner;
    }
  }

  userdata waittill(#"hash_461f67e297ef64b5");
  function_c9330a7e3d1eaef2("OnSpawned", groupid);
  function_c9330a7e3d1eaef2("FinishedSpawningGroup", groupid);
  function_c9330a7e3d1eaef2("Shutdown", groupid);
  userdata.ai_array = utility::array_removedead_or_dying(userdata.ai_array);
  return userdata.ai_array;
}

function spawn_targetname(targetname, bforcespawn) {
  ai_array = array_spawn_targetname(targetname);

  if(ai_array.size == 1) {
    return ai_array[0];
  }

  return ai_array;
}

function private set_goal_height_from_settings() {
  if(isDefined(self.script_goalheight)) {
    self.goalheight = self.script_goalheight;
    return;
  }

  if(isDefined(level.default_goalheight)) {
    self.goalheight = level.default_goalheight;
  }
}

function private function_ef858eb3faaa3f30(node) {
  if(isDefined(self.script_radius)) {
    self.goalradius = self.script_radius;
    return;
  }

  if(isDefined(self.script_forcegoal)) {
    if(isDefined(node) && isDefined(node.radius)) {
      self.goalradius = node.radius;
      return;
    }
  }

  if(!isDefined(self getgoalvolume())) {
    if(self.unittype == "juggernaut") {
      return;
    }

    if(self.type == "civilian") {
      self.goalradius = 128;
      return;
    }

    if(isDefined(level.default_goalradius)) {
      self.goalradius = level.default_goalradius;
    }
  }
}

function get_ai_group_ai(aigroup) {
  level._ai_group[aigroup].ai = utility::array_removedead_or_dying(level._ai_group[aigroup].ai);
  level._ai_group[aigroup].ai = function_5713d46873b29625(level._ai_group[aigroup].ai);
  return level._ai_group[aigroup].ai;
}

function private aigroup_create(aigroup) {
  assert(!isDefined(level._ai_group[aigroup]));
  level._ai_group[aigroup] = spawnStruct();
  level._ai_group[aigroup].ai = [];
  level._ai_group[aigroup].aideaths = 0;
}

function private aigroup_spawnerthink() {
  if(!isDefined(self.script_aigroup)) {
    return;
  }

  if(!isDefined(level._ai_group[self.script_aigroup])) {
    aigroup_create(self.script_aigroup);
  }

  aigroup = level._ai_group[self.script_aigroup];
  aigroup.ai[aigroup.ai.size] = self;

  if(isDefined(self.script_deathflag_longdeath)) {
    ai::function_68ee59bed92c0434();
  } else {
    self waittill(#"death");
  }

  aigroup.aideaths++;
  aigroup.ai = arrayremove(aigroup.ai, self);
}

function private function_22bf8a44780c9038(groupid, userdata, agent, var_6d63bc1fea0a37c2) {
  userdata.ai_array[userdata.ai_array.size] = agent;
  spawner = userdata.spawner_array[var_6d63bc1fea0a37c2];

  if(spawner.targetname) {
    agent.targetname = spawner.targetname;
  }

  agent ai::spawner_fields(spawner, 1);
  agent.script_aigroup = spawner.script_aigroup;
  agent thread aigroup_spawnerthink();
  agent set_goal_height_from_settings();
  agent function_ef858eb3faaa3f30();

  if(spawner.script_sightconfigtemplate) {
    agent setsightconfigtemplateoverride(spawner.script_sightconfigtemplate);
  }

  if(isDefined(agent.script_stealthgroup)) {
    agent callbacks::stealth_call_thread("do_stealth");
  } else if(isDefined(agent.target)) {
    agent thread namespace_56c17948148b183f::go_to_node();
  }

  for(i = 0; i < spawner.spawn_functions.size; i++) {
    func = spawner.spawn_functions[i];
    agent thread[[func["function"]]](flat_args(func["vararg"], func["varargcount"]));
  }

  if(isDefined(spawner.var_703a9d2bea5984c3) && isDefined(level.var_88cc975aac78e7df)) {
    var_712e82c09a1690 = getscriptbundle("ai_director_custom_infil:" + spawner.var_703a9d2bea5984c3);
    assert(isDefined(var_712e82c09a1690), "<dev string:x127>" + spawner.var_703a9d2bea5984c3);
    infilstruct = var_712e82c09a1690.infilstruct;
    var_aa94c83a13cb3d8d = spawnStruct();
    var_aa94c83a13cb3d8d.origin = agent.origin;
    var_aa94c83a13cb3d8d.angles = agent.angles;
    var_aa94c83a13cb3d8d.var_bb14ca646f014c6f = (infilstruct.forwardoffset ?? 0, infilstruct.rightoffset ?? 0, infilstruct.upoffset ?? 0);
    var_aa94c83a13cb3d8d.var_26f814b25a85020d = (infilstruct.pitchoffset ?? 0, infilstruct.yawoffset ?? 0, infilstruct.rolloffset ?? 0);
    var_aa94c83a13cb3d8d.var_586750f761586b3 = infilstruct.var_586750f761586b3;
    var_aa94c83a13cb3d8d.var_94654d69cf1fe557 = infilstruct.var_22760ad87a675864;
    var_aa94c83a13cb3d8d.var_bcb5c9e91d2117a7 = infilstruct.var_ea1ceb62e7aeeff0;
    var_aa94c83a13cb3d8d.var_c56260e2f2f1e4e9 = infilstruct.var_effc0837109ed1a;
    var_aa94c83a13cb3d8d.var_24ada7b3f042e1a8 = randomfloatrange(infilstruct.var_d03ca5df622dc978 ?? 1, infilstruct.var_48026cd82be090e ?? 10);
    agent hide();
    agent utility::delaycall(0.5, &show);
    agent thread[[level.var_88cc975aac78e7df]](var_aa94c83a13cb3d8d);

    if(isDefined(level.var_16f375d1b0d1c224) && isDefined(infilstruct.var_47054278f598c3e4)) {
      spawndata = spawnStruct();
      spawndata.origin = agent.origin;
      spawndata.angles = agent.angles;
      spawndata.animscripted_origin = agent.origin;
      spawndata.var_f40d13031ef5df3 = 1;
      thread[[level.var_16f375d1b0d1c224]](agent, spawndata, infilstruct.var_47054278f598c3e4);
    }
  }
}

function private function_982baa735109012c(groupid, userdata, var_b06d38cf76935416) {
  userdata notify(#"hash_461f67e297ef64b5");
}

function private function_43eed35c324d33bc(groupid, userdata) {
  userdata notify(#"hash_461f67e297ef64b5");
}

function function_6cb04a60a1a58e8a() {}

function function_181ce8ebdc7945c1(var_7157a9997af97948) {
  request_id = var_7157a9997af97948;

  if(isstring(var_7157a9997af97948)) {
    request_id = function_80502e55e6a8229a(var_7157a9997af97948);
  }

  return function_9b649316adcccbaa(request_id);
}

function function_287dedbe99ad813(var_7157a9997af97948, var_7366c32e75220e9b) {
  request_id = var_7157a9997af97948;

  if(isstring(var_7157a9997af97948)) {
    request_id = function_80502e55e6a8229a(var_7157a9997af97948);
  }

  var_8201a0fe6bdfb03 = function_9b649316adcccbaa(request_id);
  return var_8201a0fe6bdfb03.ai && utility::function_fd44d9723f2344f9(var_8201a0fe6bdfb03.ai, var_7366c32e75220e9b);
}

function function_5d069e637e2d0a05(var_7157a9997af97948) {
  var_8201a0fe6bdfb03 = function_181ce8ebdc7945c1(var_7157a9997af97948);
  return var_8201a0fe6bdfb03.ai;
}

function function_16096fa7d6fa6642(var_7157a9997af97948, ai_count, var_83c4abfa99a7b99 = 0) {
  current_ai = function_5d069e637e2d0a05(var_7157a9997af97948);

  if(var_83c4abfa99a7b99) {
    return (!current_ai || current_ai.size <= ai_count);
  }

  return current_ai.size >= ai_count;
}

function function_580d43812763f207(var_7157a9997af97948, ai_count) {
  var_8201a0fe6bdfb03 = function_181ce8ebdc7945c1(var_7157a9997af97948);
  return var_8201a0fe6bdfb03.var_b7cabcb75223b342 > ai_count;
}

function function_7d541347ef601f75(var_7157a9997af97948, var_8331362949497b67, var_23a92824c712607f) {
  request_id = var_7157a9997af97948;

  if(isstring(var_7157a9997af97948)) {
    request_id = function_80502e55e6a8229a(var_7157a9997af97948);
  }

  level.var_400b44c398b1e1d7[request_id] = spawnStruct();
  level.var_400b44c398b1e1d7[request_id].fncallback = &function_8286b324cff036ed;
  level.var_400b44c398b1e1d7[request_id].data = var_23a92824c712607f;
  level thread function_69c6c76fc92cdf8a(request_id, var_8331362949497b67, var_23a92824c712607f);
}

function private function_69c6c76fc92cdf8a(request_id, var_8331362949497b67, var_23a92824c712607f) {
  level endon("ai_encounter_shutdown_" + request_id);
  level endon("ai_encounter_despawning_" + request_id);
  function_f3a452b8eb085112(request_id, var_8331362949497b67);
  var_8201a0fe6bdfb03 = function_181ce8ebdc7945c1(request_id);

  foreach(guy in var_8201a0fe6bdfb03.ai) {
    guy function_8286b324cff036ed(var_23a92824c712607f);
  }
}

function function_e7e2017ed3ad21b6(var_7157a9997af97948, var_8331362949497b67, fallback_goal, check_sight, var_adc97ec15b3ff2e8, var_bceab7b31cc35dd0) {
  request_id = var_7157a9997af97948;

  if(isstring(var_7157a9997af97948)) {
    request_id = function_80502e55e6a8229a(var_7157a9997af97948);
  }

  level.var_400b44c398b1e1d7[request_id] = spawnStruct();
  level.var_400b44c398b1e1d7[request_id].fncallback = &function_18e4fc11e5330ae9;
  level.var_400b44c398b1e1d7[request_id].fallback_goal = fallback_goal;
  level.var_400b44c398b1e1d7[request_id].check_sight = check_sight;
  level.var_400b44c398b1e1d7[request_id].var_adc97ec15b3ff2e8 = var_adc97ec15b3ff2e8;
  level.var_400b44c398b1e1d7[request_id].var_bceab7b31cc35dd0 = var_bceab7b31cc35dd0;
  level thread function_f977c1a0b362cb03(request_id, var_8331362949497b67, fallback_goal, check_sight, var_adc97ec15b3ff2e8, var_bceab7b31cc35dd0);
}

function private function_f977c1a0b362cb03(request_id, var_8331362949497b67, fallback_goal, check_sight, var_adc97ec15b3ff2e8, var_bceab7b31cc35dd0) {
  level endon("ai_encounter_shutdown_" + request_id);
  level endon("ai_encounter_despawning_" + request_id);
  function_f3a452b8eb085112(request_id, var_8331362949497b67);
  var_8201a0fe6bdfb03 = function_181ce8ebdc7945c1(request_id);

  foreach(guy in var_8201a0fe6bdfb03.ai) {
    guy thread function_18e4fc11e5330ae9(fallback_goal, check_sight, var_adc97ec15b3ff2e8, var_bceab7b31cc35dd0);
  }
}

function private function_18e4fc11e5330ae9(fallback_goal, check_sight, var_adc97ec15b3ff2e8, var_bceab7b31cc35dd0) {
  if(isstruct(fallback_goal)) {
    assert(isDefined(fallback_goal.origin));
    self setgoalpos(fallback_goal.origin);
  } else {
    self setgoalvolumeauto(fallback_goal);
  }

  self.goalradius = 32;

  if(!var_bceab7b31cc35dd0) {
    self waittill(#"goal");
  }

  if(check_sight || var_bceab7b31cc35dd0) {
    while(true) {
      if(!isPlayer(self.enemy)) {
        break;
      }

      var_dc6e9a378cdaf910 = getinfluencedistanceatposition(self.origin);

      if(!isDefined(var_adc97ec15b3ff2e8)) {
        var_adc97ec15b3ff2e8 = 300;
      }

      if(!self seerecently(self.enemy, 3) && var_dc6e9a378cdaf910 >= var_adc97ec15b3ff2e8) {
        break;
      }

      waitframe();
    }
  }

  if(self.unittype == "zombie") {
    function_79b337fe2944db3d();
    return;
  }

  function_93e0e37fcbd3aec3(1);
}

function private function_f3a452b8eb085112(var_7157a9997af97948, var_8331362949497b67) {
  if(!isDefined(var_8331362949497b67)) {
    return;
  }

  var_cac07dac7540b2ab = var_8331362949497b67;

  if(isstring(var_cac07dac7540b2ab)) {
    level utility::flag_wait(var_cac07dac7540b2ab);
    return;
  }

  spawn_end = 0;

  while(true) {
    var_8201a0fe6bdfb03 = function_181ce8ebdc7945c1(var_7157a9997af97948);

    if(var_8201a0fe6bdfb03.ai.size >= var_8201a0fe6bdfb03.var_f05db2e05804484d) {
      spawn_end = 1;
    }

    if(spawn_end && var_8201a0fe6bdfb03.ai.size <= var_cac07dac7540b2ab) {
      break;
    }

    waitframe();
  }
}

function private function_8286b324cff036ed(var_23a92824c712607f) {
  thread function_9f6f951d2357bc92(var_23a92824c712607f);
}

function private function_9f6f951d2357bc92(var_23a92824c712607f) {
  self endon(#"death");
  target_player = undefined;

  if(!isDefined(var_23a92824c712607f)) {
    var_23a92824c712607f = 518;
  }

  while(true) {
    if(!isalive(target_player)) {
      if(isPlayer(self.enemy)) {
        target_player = self.enemy;
      } else {
        near_players = sortbydistancecullbyradius(level.players, self.origin, var_23a92824c712607f);

        if(near_players.size != 0) {
          target_player = near_players[0];
        }
      }

      if(isalive(target_player)) {
        self setgoalentity(target_player);
      }
    }

    waitframe();
  }
}

function function_d59dab99e82f4264(fallback_goal, check_sight, var_adc97ec15b3ff2e8, var_bceab7b31cc35dd0) {
  self endon(#"death");
  thread function_18e4fc11e5330ae9(fallback_goal, check_sight, var_adc97ec15b3ff2e8, var_bceab7b31cc35dd0);
}

function function_a226fca54b2fc06() {}

# /