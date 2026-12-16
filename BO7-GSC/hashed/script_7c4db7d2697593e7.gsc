/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7c4db7d2697593e7.gsc
**********************************************/

#using script_596b87215f1ff115;
#using script_70fa7df687b2e3bf;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\agents\agent_utility;
#using scripts\mp\gamelogic;

#namespace namespace_af3606d8beaf91b8;

function init() {
  level.var_c715d0a12b9a0958 = {
    #var_ac264e391bade911: "team_two_hundred", #var_e56710341ebfef22: undefined, #var_115b188ae1107e75: undefined, #var_980a78f6f7d89939: undefined, #var_93183510b1ab8a1c: 0, #var_a804208c732c21bf: 0, #targetteam: undefined, #pool: [], #var_5c0554b2c4a040e7: []
  };
  level.var_c715d0a12b9a0958.var_5c0554b2c4a040e7[#"zombies"] = &function_23b39bd2ae826cb6;
  level.var_c715d0a12b9a0958.var_5c0554b2c4a040e7[#"hash_c60372d2a2ea4c2c"] = &function_c9109555c3511021;
  callback::add("on_agent_spawned", &function_c8085c6263ef36bf);
  namespace_3047dff6a502386b::function_6c0fdc0c23f23397();
  function_f6a0a643baecebd4();
  level thread function_dd5af5b3e3367f39();
  function_a89e816c88836e8b();
  level thread function_629ca01c9ef6213f();

  level thread initdebug();
}

function private function_629ca01c9ef6213f() {
  level endon(#"game_ended");

  while(!level.var_1304fc1c8fb51e7b.active) {
    waitframe();
  }

  namespace_3047dff6a502386b::function_c48ec991a151d7ca(undefined, level.var_c715d0a12b9a0958.var_ac264e391bade911);
  function_73c631f002ae8eb8();
}

function private function_a89e816c88836e8b() {
  createthreatbiasgroup("clash_ops_zombie");
  createthreatbiasgroup("clash_ops_player_allies");
  createthreatbiasgroup("clash_ops_player_axis");
  function_c1752b58b03aec46(500, 500);

  foreach(player in level.players) {
    function_419ebef1469e43a6(player);
  }
}

function private function_419ebef1469e43a6(player) {
  if(player.team == "allies") {
    player setthreatbiasgroup("clash_ops_player_allies");
    return;
  }

  if(player.team == "axis") {
    player setthreatbiasgroup("clash_ops_player_axis");
  }
}

function function_e6818e80bb145acc(agent) {
  if(isagent(agent)) {
    agent setthreatbiasgroup("clash_ops_zombie");
  }
}

function private function_f6a0a643baecebd4() {
  if(level.var_4e147a96a4a5740d.var_2af88a9ad379449d) {
    foreach(entry in level.var_4e147a96a4a5740d.var_2af88a9ad379449d) {
      var_46f4522a2c058f8d = {
        #continuous: entry.continuous ?? 0, #quantity: entry.quantity ?? 1, #weight: entry.weight ?? 1, #var_866cb4b3d4f2e5b: entry.var_866cb4b3d4f2e5b, #zombietype: entry.zombietype, #type: entry.type
      };
      level.var_c715d0a12b9a0958.pool[level.var_c715d0a12b9a0958.pool.size] = var_46f4522a2c058f8d;
    }

    return;
  }

  foreach(type, handler in level.var_c715d0a12b9a0958.var_5c0554b2c4a040e7) {
    var_46f4522a2c058f8d = {
      #continuous: 0, #quantity: 1, #weight: 1, #var_866cb4b3d4f2e5b: undefined, #zombietype: undefined, #type: type
    };
    level.var_c715d0a12b9a0958.pool[level.var_c715d0a12b9a0958.pool.size] = var_46f4522a2c058f8d;
  }
}

function function_c44cb6c83f836405(loserteam) {
  if(!loserteam) {
    return;
  }

  function_c1752b58b03aec46(500, 500);
  namespace_3047dff6a502386b::function_c48ec991a151d7ca(undefined, level.var_c715d0a12b9a0958.var_ac264e391bade911);

  if(function_73c631f002ae8eb8()) {
    return;
  }

  function_bef116f62c20e2d6(loserteam);
}

function private function_bef116f62c20e2d6(loserteam) {
  Punishment = function_4cb0189ec192a14a();

  if(!Punishment) {
    return;
  }

  Punishment.targetteam = loserteam;
  handler = level.var_c715d0a12b9a0958.var_5c0554b2c4a040e7[Punishment.type];

  if(!handler) {
    assertmsg("<dev string:x24>");
    return;
  }

  level thread[[handler]](Punishment);
}

function private function_4cb0189ec192a14a() {
  pool = level.var_c715d0a12b9a0958.pool;

  if(pool.size == 0) {
    return;
  }

  weights = [];

  foreach(entry in pool) {
    weights[weights.size] = entry.weight;
  }

  return utility::random_weighted(pool, weights);
}

function private function_dd5af5b3e3367f39() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"hash_974fecacc94e1b75");
    function_f30572ec28a61ee6();
  }
}

function private function_f30572ec28a61ee6() {
  var_9adb6a37040489e9 = level.var_c715d0a12b9a0958.var_e56710341ebfef22;

  if(!isDefined(var_9adb6a37040489e9)) {
    return;
  }

  foreach(zombietype in var_9adb6a37040489e9) {
    level notify("stop_zombie_spawns_" + zombietype);
  }

  level.var_c715d0a12b9a0958.var_e56710341ebfef22 = undefined;
}

function private function_73c631f002ae8eb8() {
  zombietype = function_b53a496d6d241505();

  if(!zombietype || level.var_c715d0a12b9a0958.var_93183510b1ab8a1c) {
    return false;
  }

  level.var_c715d0a12b9a0958.var_93183510b1ab8a1c = 1;
  level.var_c715d0a12b9a0958.var_115b188ae1107e75 = zombietype;
  level thread function_3932176607b7d81d();
  logstring("clash_ops: base zombies active at first trial start");
  return true;
}

function function_b53a496d6d241505() {
  if(!level.var_4e147a96a4a5740d.var_115b188ae1107e75) {
    return;
  }

  return getscriptbundle(level.var_4e147a96a4a5740d.var_115b188ae1107e75).name;
}

function private function_7fb97f013ba6308c() {
  if(!level.var_4e147a96a4a5740d) {
    return 6;
  }

  return level.var_4e147a96a4a5740d.var_15953b33113044bc ?? 6;
}

function private function_3932176607b7d81d() {
  level endon(#"game_ended");
  zombietype = level.var_c715d0a12b9a0958.var_115b188ae1107e75;
  targetcount = function_7fb97f013ba6308c();
  var_be481f0ba2377730 = function_500f112b2e08c12a();

  while(true) {
    var_3a586976ec4f7e10 = targetcount - agent_utility::getnumactiveagents(zombietype);

    if(var_3a586976ec4f7e10 > 0) {
      level thread namespace_3047dff6a502386b::function_352e5eb80d317f9e(var_3a586976ec4f7e10, zombietype, "team_two_hundred", var_be481f0ba2377730);
    }

    wait 10;
  }
}

function private function_ae4f84d8d08313cc(targetteam, zombietype, count, continuous, var_6f9a65a0246db547 = 0) {
  assert(count > 0, "<dev string:x59>");
  var_ac264e391bade911 = level.var_c715d0a12b9a0958.var_ac264e391bade911;
  var_be481f0ba2377730 = function_500f112b2e08c12a(var_6f9a65a0246db547, targetteam);

  if(continuous) {
    level thread namespace_3047dff6a502386b::function_6d5b2d2dd94015f6(zombietype, count, var_ac264e391bade911, var_be481f0ba2377730);

    if(!isDefined(level.var_c715d0a12b9a0958.var_e56710341ebfef22)) {
      level.var_c715d0a12b9a0958.var_e56710341ebfef22 = [];
    }

    level.var_c715d0a12b9a0958.var_e56710341ebfef22[level.var_c715d0a12b9a0958.var_e56710341ebfef22.size] = zombietype;
    return;
  }

  level thread namespace_3047dff6a502386b::function_352e5eb80d317f9e(count, zombietype, var_ac264e391bade911, var_be481f0ba2377730);
}

function function_c8085c6263ef36bf(params) {
  agent = params.agent;
  function_e6818e80bb145acc(agent);
  waitframe();
  namespace_3047dff6a502386b::function_44808593c36bbd6a(agent, undefined);
}

function function_db8e8ff846f8004b(player) {
  namespace_3047dff6a502386b::function_281fbcb10cdce0df(player, undefined);
  function_419ebef1469e43a6(player);
}

function private function_c1752b58b03aec46(var_b26b176dd4ab9abd, var_8038ab5ecd52eb26) {
  setthreatbias("clash_ops_player_allies", "clash_ops_zombie", var_b26b176dd4ab9abd);
  setthreatbias("clash_ops_player_axis", "clash_ops_zombie", var_8038ab5ecd52eb26);
}

function private function_500f112b2e08c12a(var_6f9a65a0246db547 = 0, var_1e5fb935f44474a3) {
  return {
    #var_cf9882e99c9bc0e4: {
      #var_7957a5f65931aaea: var_6f9a65a0246db547
    }, #var_583144a97cdaecf6: 1, #awarenessradius: 5000, #movespeed: "sprint", #var_2031d87f28676f26: 0
  };
}

function private function_23b39bd2ae826cb6(Punishment) {
  if(!Punishment.zombietype) {
    assertmsg("<dev string:x92>");
    return;
  }

  if(Punishment.quantity <= 0) {
    return;
  }

  zombietype = getscriptbundle(Punishment.zombietype).name;

  if(!zombietype) {
    assertmsg("<dev string:xd0>");
    return;
  }

  level.var_c715d0a12b9a0958.targetteam = Punishment.targetteam;
  function_ae4f84d8d08313cc(Punishment.targetteam, zombietype, Punishment.quantity, Punishment.continuous, 0);
  logstring("clash_ops: punish zombies targeting " + Punishment.targetteam);
}

function private function_c9109555c3511021(Punishment) {
  if(!Punishment.zombietype) {
    assertmsg("<dev string:x11a>");
    return;
  }

  if(Punishment.quantity <= 0) {
    return;
  }

  var_911bcd902824e9f = getscriptbundle(Punishment.zombietype).name;

  if(!var_911bcd902824e9f) {
    assertmsg("<dev string:x160>");
    return;
  }

  level.var_c715d0a12b9a0958.targetteam = Punishment.targetteam;
  function_ae4f84d8d08313cc(Punishment.targetteam, var_911bcd902824e9f, Punishment.quantity, Punishment.continuous, 1);
  logstring("clash_ops: punish special zombies targeting " + Punishment.targetteam);
}

function private initdebug() {
  wait 5;
  devgui::function_9082edeb5db93280("<dev string:x1b2>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1d0>", "<dev string:x1e2>", &function_5f25285a26a2af0e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1f1>", "<dev string:x204>", &function_73b7cb37acd6a88a);
  devgui::function_77df7fe7dd273e10();
}

function private function_5f25285a26a2af0e(params) {
  host = gamelogic_mp::gethostplayer();
  allyteam = host.team;
  function_c44cb6c83f836405(allyteam);
}

function private function_73b7cb37acd6a88a(params) {
  host = gamelogic_mp::gethostplayer();
  enemyteam = team_utility::getotherteam(host.team);
  function_c44cb6c83f836405(enemyteam);
}

# /