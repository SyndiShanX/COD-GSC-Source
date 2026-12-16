/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\spawners\procedural_spawner.gsc
*********************************************************/

#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_1677fa52d81058a6;

function function_45f93f3ece6fbebd() {
  agent_spawner::function_531211d6229eb8c8("procedural", &spawn_agent);

  function_2527aae404cb1e5f();
}

function spawn_agent(aitype, params) {
  var_95b86e61b2c6a7 = utility::array_random(utility::get_alive_players());

  if(isDefined(var_95b86e61b2c6a7)) {
    var_29c712a3c9b9188c = getclosestpointonnavmesh(var_95b86e61b2c6a7.origin);
    spawn_positions = getrandomnavpoints(var_29c712a3c9b9188c, 500, 32);

    if(isDefined(spawn_positions)) {
      var_d825c8a9da1fd067 = [];

      foreach(pos in spawn_positions) {
        if(distance2dsquared(var_29c712a3c9b9188c, pos) < 62500) {
          continue;
        }

        var_d825c8a9da1fd067[var_d825c8a9da1fd067.size] = pos;
      }

      spawn_pos = utility::array_random(var_d825c8a9da1fd067);

      if(!isDefined(spawn_pos)) {
        return;
      }

      agent = agent_manager::spawn_agent(aitype, spawn_pos);

      if(isDefined(agent)) {
        agent.spawn_loc = spawnStruct();
        agent.origin = spawn_pos;
        agent.var_104b92bfbd83cbbb = "dev_spawned";
      }

      return agent;
    }
  }
}

function function_2527aae404cb1e5f() {
  devgui::function_9082edeb5db93280("<dev string:x24>" + "<dev string:x30>" + "<dev string:x3b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3d>", "<dev string:x54>", &function_b998ae43db9ea7a4, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_b998ae43db9ea7a4() {
  while(true) {
    if(isDefined(level.players)) {
      foreach(player in level.players) {
        var_29c712a3c9b9188c = getclosestpointonnavmesh(player.origin);
        sphere(var_29c712a3c9b9188c, 2, (0, 0, 1), 1, 1);
        utility::draw_circle(var_29c712a3c9b9188c, 250, (0, 0, 1), 1, 1, 1);
        utility::draw_circle(var_29c712a3c9b9188c, 500, (0, 0, 1), 1, 1, 1);
      }
    }

    waitframe();
  }
}

# /