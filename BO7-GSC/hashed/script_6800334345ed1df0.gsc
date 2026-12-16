/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6800334345ed1df0.gsc
**********************************************/

#using script_353e34c229ca1589;
#using script_382bf8d77c4fd348;
#using script_5b21ba28a2525703;
#using script_96c87e3da36868b;
#using scripts\common\callback_sequence;
#using scripts\common\telemetry_utils;
#using scripts\common\utility;
#using scripts\mp\analyticslog;
#using scripts\mp\bots\bots;
#using scripts\mp\challenges;
#using scripts\mp\codcaster_utils;
#using scripts\mp\matchdata;
#using scripts\mp\spawnlogic;

#namespace captureflag;

function function_dfdb63cdb68b35ec(gameobject) {
  assert(isDefined(gameobject));

  if(!istrue(gameobject.type_hash == #"hash_3df288ea01f0cacf")) {
    assertmsg("<dev string:x24>" + "<dev string:x33>" + #"hash_3df288ea01f0cacf" + "<dev string:x57>" + "<dev string:x59>" + gameobject.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Expects game object to by of type '" + #"hash_3df288ea01f0cacf" + "'" + " { name_hash: " + gameobject.name_hash + " }");
  }

  initialize();
  gameobject.firstcapture = 1;

  if(!isDefined(gameobject.visuals)) {
    var_856718039c3b158d = gameobjects_common::get_origin(gameobject);
    gameobject.visuals = spawn("script_model", var_856718039c3b158d);
    gameobject.visuals.origin = utility::drop_to_ground(var_856718039c3b158d, 64, -1024);
    gameobject.visuals.angles = gameobjects_common::function_63e25df7cfbb206f(gameobject);
  }

  var_543da7845de195ab = namespace_277c922f0d0dc523::function_9b71aa2788e21706(gameobject);
  function_2f5a0683907d1765(gameobject, var_543da7845de195ab);
  gameobject callback::function_dc654a4d4126a928(#"hash_3c955b1e6fcd76eb", #"hash_6947ec89a1af6d69", &function_57c7b8c8361be591);
  gameobject callback::function_dc654a4d4126a928(#"hash_45277be78cb54c51", #"hash_6947ec89a1af6d69", &function_935dfc4d76554a89);
  gameobject callback::function_dc654a4d4126a928(#"hash_a1e02ee2cc2ad28e", #"hash_6947ec89a1af6d69", &onusecomplete);
  gameobject callback::function_dc654a4d4126a928(#"hash_33ab895f04e4eec9", #"hash_6947ec89a1af6d69", &function_af63782fed65579c);
  gameobject callback::function_dc654a4d4126a928(#"hash_a836ce9ab43d9e2", #"hash_6947ec89a1af6d69", &oncaptured);
  initializematchrecording(gameobject);
}

function function_ae0c1c2a2553b7d(team, var_52f8cab5b8464b55) {
  assert(isDefined(team) && isDefined(var_52f8cab5b8464b55));
  initialize();
  instanceid = namespace_21da256f336c698f::function_48809435535d9dec(team);
  flagcount = 0;

  foreach(gameobject in game_utility_mp::function_7c1efb9a061ed89e(instanceid)) {
    if(var_52f8cab5b8464b55 && namespace_277c922f0d0dc523::is_contested(gameobject)) {
      continue;
    }

    if(namespace_277c922f0d0dc523::function_9b71aa2788e21706(gameobject) == (team == "all" || team == "tie" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(team) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(team) ? #"hash_ce911e3bbe99421f" : team == "none" || team == "neutral" ? #"hash_bb332da19f9944df" : undefined)) {
      flagcount++;
    }
  }

  return flagcount;
}

function private initialize() {
  if(function_adb5f5e20d3238a7()) {
    return;
  }

  level.var_b8108e132d830f23 = game_utility_mp::function_4b7180ed8c2e9742(#"hash_5bccb32d8d8ad086");
  assert(isDefined(level.var_b8108e132d830f23), "<dev string:x6b>");

  level.var_b8108e132d830f23.development = {
    #setcaptured: &function_f7c599d2f7e68efd, #setneutral: &function_903e6b0d29ae9e12
  };

  level.lastcaptime = gettime();
}

function private function_adb5f5e20d3238a7() {
  return isDefined(level.var_b8108e132d830f23);
}

function private initializematchrecording(gameobject) {
  assert(isDefined(gameobject));

  if(isDefined(level.matchrecording_logevent)) {
    assert(isDefined(level.matchrecording_generateid), "<dev string:xaa>");
    gameobject.logid = [[level.matchrecording_generateid]]();
    flagletter = "A";

    switch (gameobject) {
      case #"hash_fac2c5f6bddd49bd":
        flagletter = "A";
        break;
      case #"hash_fac2c2f6bddd4504":
        flagletter = "B";
        break;
      case #"hash_fac2c3f6bddd4697":
        flagletter = "C";
        break;
      case #"hash_fac2c0f6bddd41de":
        flagletter = "D";
        break;
      case #"hash_fac2c1f6bddd4371":
        flagletter = "E";
        break;
      case #"hash_311010bc01bd3a0f":
        flagletter = "0";
        break;
      case #"hash_31100fbc01bd387c":
        flagletter = "1";
        break;
      case #"hash_311012bc01bd3d35":
        flagletter = "2";
        break;
      case #"hash_311011bc01bd3ba2":
        flagletter = "3";
        break;
      case #"hash_31100cbc01bd33c3":
        flagletter = "4";
        break;
      default:
        assertmsg("<dev string:xdb>" + gameobject.objective_key + "<dev string:x57>");
        break;
    }

    gameobject.logeventflag = "FLAG_" + flagletter;
  }

  if(level.var_dc61a9eb0da4d624 ?? analyticslog::function_f432eaae9387e0e4()) {
    gameobject.analyticslogid = analyticslog::getuniqueobjectid();
    gameobject.analyticslogtype = "dom_flag" + gameobject.objective_key;
  }
}

function private function_57c7b8c8361be591(params) {
  assert(isDefined(params));
  player = params.player;
  player.isonobjective = 1;
}

function private function_935dfc4d76554a89(params) {
  assert(isDefined(params));
  player = params.player;
  player.isonobjective = undefined;
}

function private onusecomplete(params) {
  assert(isDefined(params));
  level.lastcaptime = gettime();
}

function private function_af63782fed65579c(params) {
  assert(isDefined(params));
  gameobject = params.game_object;
  function_ef5f1ea5fe5a2a14(gameobject);
  flagorigin = gameobjects_common::get_origin(gameobject);
  utility::trycall(level.matchrecording_logevent, gameobject.logid, undefined, gameobject.logeventflag, flagorigin[0], flagorigin[1], gettime(), 0);
  analyticslog::logevent_gameobject(gameobject.analyticslogtype, gameobject.analyticslogid, flagorigin, -1, "neutral");
  gameobject notify(#"neutralized");
  level notify(#"hash_fba57728337fe3ff", gameobject.objective_key);
  dlog_recordevent("dlog_event_mp_objective_ownership_changed", ["key", gameobject.objective_key, "team", "neutral", "match_time_ms", matchdata::function_47550968a937b67e(gettime())]);
}

function private oncaptured(params) {
  assert(isDefined(params));
  gameobject = params.game_object;
  team = params.team_name;
  var_3d152e00ebf9f46d = params.var_dbd0d4c325a7ae15;
  var_380e1341c05f576b = params.var_2b03add3a518dea6;
  gameobject.firstcapture = 0;
  function_9c9b39bea5844c01(gameobject, team);
  teamhash = team == "all" || team == "tie" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(team) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(team) ? #"hash_ce911e3bbe99421f" : team == "none" || team == "neutral" ? #"hash_bb332da19f9944df" : undefined;
  function_2f5a0683907d1765(gameobject, teamhash);

  if(!isagent(var_3d152e00ebf9f46d) || bots::function_e8c1a1cd1aaa5f82(var_3d152e00ebf9f46d)) {
    var_8dabaf01bbca880 = spawnStruct();
    var_8dabaf01bbca880.player = var_3d152e00ebf9f46d;
    var_8dabaf01bbca880.eventname = "capture";
    var_8dabaf01bbca880.position = var_3d152e00ebf9f46d.origin;
    telemetry_utils::function_af2d366f9522f76f("callback_on_game_event", var_8dabaf01bbca880);
  }

  foreach(var_30fcb423957c4d9a in var_380e1341c05f576b) {
    challenges::function_a3678ff124a05f01(var_30fcb423957c4d9a);
  }

  switch (gameobject.objective_key) {
    case #"hash_fac2c5f6bddd49bd":
      codcaster_utils::function_3038b6eafc46c037(21, team, var_3d152e00ebf9f46d getentitynumber(), 1);
      break;
    case #"hash_fac2c2f6bddd4504":
      codcaster_utils::function_3038b6eafc46c037(21, team, var_3d152e00ebf9f46d getentitynumber(), 2);
      break;
    case #"hash_fac2c3f6bddd4697":
      codcaster_utils::function_3038b6eafc46c037(21, team, var_3d152e00ebf9f46d getentitynumber(), 3);
      break;
    case #"hash_fac2c0f6bddd41de":
      codcaster_utils::function_3038b6eafc46c037(21, team, var_3d152e00ebf9f46d getentitynumber(), 4);
      break;
    case #"hash_fac2c1f6bddd4371":
      codcaster_utils::function_3038b6eafc46c037(21, team, var_3d152e00ebf9f46d getentitynumber(), 5);
      break;
  }

  flagorigin = gameobjects_common::get_origin(gameobject);
  utility::trycall(level.matchrecording_logevent, gameobject.logid, team, gameobject.logeventflag, flagorigin[0], flagorigin[1], gettime(), team == "allies" ? 1 : 2);
  analyticslog::logevent_gameobject(gameobject.analyticslogtype, gameobject.analyticslogid, flagorigin, -1, "captured_" + team);
  dlog_recordevent("dlog_event_mp_objective_ownership_changed", ["key", gameobject.objective_key, "team", team, "match_time_ms", matchdata::function_47550968a937b67e(gettime())]);
  gameobject notify(#"captured");
  level notify(#"hash_9163c8759dc57628", gameobject.objective_key);
}

function private function_a4fd7d664e5d91ba(gameobject) {
  assert(isDefined(gameobject));

  switch (gameobject.objective_key) {
    case #"hash_fac2c5f6bddd49bd":
      return 6;
    case #"hash_fac2c2f6bddd4504":
      return 7;
    case #"hash_fac2c3f6bddd4697":
      return 8;
    default:
      break;
  }

  return 9;
}

function private function_ef5f1ea5fe5a2a14(gameobject) {
  assert(isDefined(gameobject));
  createspawninfluencers(gameobject, ["neutral"], "none");
}

function private function_9c9b39bea5844c01(gameobject, team) {
  assert(isDefined(gameobject) && isDefined(team));
  createspawninfluencers(gameobject, ["other", "owner"], team);
}

function private createspawninfluencers(gameobject, keys, team) {
  assert(isDefined(gameobject) && isDefined(keys) && isDefined(team));
  removespawninfluencers(gameobject);

  if(!isDefined(gameobject.spawnset)) {
    return;
  }

  flagorigin = gameobjects_common::get_origin(gameobject);

  foreach(key in keys) {
    if(!isDefined(gameobject.influencerkeys[key])) {
      continue;
    }

    if(!isDefined(gameobject.spawninfluencers)) {
      gameobject.spawninfluencers = [];
    }

    gameobject.spawninfluencers[gameobject.spawninfluencers.size] = spawnlogic::addspawninfluencer(gameobject.influencerkeys[key], flagorigin, team);
  }

  foreach(spawninfluencer in gameobject.spawninfluencers) {
    spawnlogic::influencersetspawnpointlist(spawninfluencer, gameobject.spawnset);
  }
}

function private removespawninfluencers(gameobject) {
  assert(isDefined(gameobject));

  if(!isDefined(gameobject.spawninfluencers)) {
    return;
  }

  foreach(spawninfluencer in gameobject.spawninfluencers) {
    spawnlogic::removespawninfluencer(spawninfluencer);
  }

  gameobject.spawninfluencers = undefined;
}

function private function_2f5a0683907d1765(gameobject, teamhash) {
  if(!istrue(isDefined(teamhash == #"hash_a1360b18943e920" ? "all" : teamhash == #"hash_7118f9343873352b" ? game_utility_mp::function_6b1e94809b3989c8(gameobject.instance_id) : teamhash == #"hash_ce911e3bbe99421f" ? game_utility_mp::function_d403f266405b49dc(gameobject.instance_id) : teamhash == #"hash_bb332da19f9944df" ? "none" : undefined))) {
    assertmsg("<dev string:x24>" + "<dev string:xfc>" + teamhash + "<dev string:x57>" + "<dev string:x59>" + gameobject.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Invalid game object use team hash '" + teamhash + "'" + " { name_hash: " + gameobject.name_hash + " }");
  }

  var_9e00a4079b9afb0 = game["attackers"] == "all" || game["attackers"] == "tie" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(game["attackers"]) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(game["attackers"]) ? #"hash_ce911e3bbe99421f" : game["attackers"] == "none" || game["attackers"] == "neutral" ? #"hash_bb332da19f9944df" : undefined;

  if(teamhash == var_9e00a4079b9afb0) {
    if(isDefined(level.var_b8108e132d830f23.var_bf1a4751387ea118)) {
      gameobject.visuals setModel(level.var_b8108e132d830f23.var_bf1a4751387ea118);
    }

    return;
  }

  var_2606aaa798dd97f4 = game["defenders"] == "all" || game["defenders"] == "tie" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(game["defenders"]) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(game["defenders"]) ? #"hash_ce911e3bbe99421f" : game["defenders"] == "none" || game["defenders"] == "neutral" ? #"hash_bb332da19f9944df" : undefined;

  if(teamhash == var_2606aaa798dd97f4) {
    if(isDefined(level.var_b8108e132d830f23.var_5f80fe43084efb5c)) {
      gameobject.visuals setModel(level.var_b8108e132d830f23.var_5f80fe43084efb5c);
    }

    return;
  }

  if(isDefined(level.var_b8108e132d830f23.var_834f51977cd32b4c)) {
    gameobject.visuals setModel(level.var_b8108e132d830f23.var_834f51977cd32b4c);
  }
}

function private function_903e6b0d29ae9e12(gameobject) {
  assert(isDefined(gameobject));
  namespace_277c922f0d0dc523::function_5e0c23aa66d30871(gameobject, "<dev string:x120>");
}

function private function_f7c599d2f7e68efd(gameobject, teamname) {
  assert(isDefined(gameobject) && isDefined(teamname));
  namespace_277c922f0d0dc523::function_5e0c23aa66d30871(gameobject, teamname);
}

# /