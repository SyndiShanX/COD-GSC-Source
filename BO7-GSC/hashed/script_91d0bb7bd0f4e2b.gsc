/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_91d0bb7bd0f4e2b.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using script_3c8ea7f78632414c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_70fa7df687b2e3bf;
#using scripts\asm\shared\mp\utility;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\agents\agent_utility;
#using scripts\mp\flags;
#using scripts\mp\spawnlogic;

#namespace namespace_54f5d5bcc5f775d7;

function autoexec init() {
  if(level.gametypebundle.var_c61665741f9bb97c) {
    thread function_64cba68afbfea8e4();
  }
}

function function_64cba68afbfea8e4() {
  level callback::add(#"game_ended", &ongameended);
  level callback::add(#"player_spawned", &on_player_spawned);
  level callback::add("on_zombie_ai_killed", &function_daa83d8f74dfdd0);
  level callback::add("on_agent_spawned", &function_c8085c6263ef36bf);
  level callback::add("zone_captured", &function_e88fe3267473f098);
  level callback::add("zone_unoccupied", &function_e88fe3267473f098);
  namespace_3047dff6a502386b::function_6c0fdc0c23f23397();
  createthreatbiasgroup("team_two_hundred");
  utility::registersharedfunc(#"combat_hologram", #"hash_b849ff3525b658f1", &function_d0d8958d017bc54c);
  level thread function_9464570ccdf080fd();
}

function private function_d0d8958d017bc54c(attractor, ai) {
  return ai.var_3d4b66b7212ffee0;
}

function on_player_spawned(params) {
  var_ee678aeccfe58667 = level.gametypebundle.var_cef67bd8fad2571f;
  namespace_3047dff6a502386b::function_281fbcb10cdce0df(self, var_ee678aeccfe58667);
}

function ongameended(winner) {
  level thread function_b58379410a8707a7();
}

function function_daa83d8f74dfdd0(params) {
  if(!isPlayer(params.eattacker)) {
    return;
  }

  params.eattacker thread points::doscoreevent(#"hash_d27ffe8c22fcbf6c", undefined, 5);
  spawnlogic::removespawninfluencer(params.agent.spawninfluencer);
}

function function_b58379410a8707a7() {
  var_e53e741dc5192d7f = agent_utility::getactiveagentsoftype("zombie_base");

  foreach(zombie in var_e53e741dc5192d7f) {
    if(isalive(zombie)) {
      zombie kill();
      waitframe();
    }
  }
}

function function_e88fe3267473f098(params) {
  allyteam = params.team;
  function_43a88847b0f07f90(allyteam);
}

function private function_43a88847b0f07f90(allyteam) {
  level.gametypebundle.var_cef67bd8fad2571f = allyteam;
  namespace_3047dff6a502386b::function_c48ec991a151d7ca(allyteam, "team_two_hundred");
  level thread function_892be6d1db85dc41(allyteam);
}

function private function_892be6d1db85dc41(allyteam = "team_two_hundred") {
  activeagents = agent_utility::getactiveagentsoftype("zombie_base");

  foreach(agent in activeagents) {
    agent namespace_3047dff6a502386b::function_d459dbb12782be2d(allyteam);
    agent clearenemy();
    namespace_3047dff6a502386b::function_44808593c36bbd6a(agent, allyteam);
  }
}

function function_c8085c6263ef36bf(params) {
  waitframe();
  allyteam = level.gametypebundle.var_cef67bd8fad2571f;

  if(!isDefined(allyteam)) {
    allyteam = "team_two_hundred";
  }

  params.agent namespace_3047dff6a502386b::function_d459dbb12782be2d(allyteam);
  namespace_3047dff6a502386b::function_44808593c36bbd6a(params.agent, allyteam);
  params.agent.spawninfluencer = spawnlogic::addspawninfluencer(#"zombie_ai", params.agent.origin, undefined, undefined, params.agent);
  params.agent namespace_9d8e359c3b1041e5::function_b739495605e4ba8a(1);
}

function function_9464570ccdf080fd() {
  level endon(#"game_ended");
  level flags::function_2f3408423ccc9b2e("prematch_done");
  function_5fbc064da9b8ad4e();
  type = function_b3988325430ce242("zombie_base");

  level thread function_6130890f377fffc(type, level.gametypebundle.var_5fcbbe02c5506511 ?? 12);

  while(true) {
    var_5b110820daa2b673 = function_9767e7cfbc8e6e48("zombie_base");

    if(var_5b110820daa2b673 < (level.gametypebundle.var_5fcbbe02c5506511 ?? 12)) {
      spawnorigin = function_f9611ee0a0d07187();

      if(isDefined(spawnorigin)) {
        ai = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(type, spawnorigin, (0, randomint(360), 0), "team_two_hundred");

        if(isagent(ai)) {
          ai thread utility::animscriptedagent("spawn", "spawn_end", undefined, (0, 0, 0), "spawn_animating");
          ai.var_3d4b66b7212ffee0 = 1;
          ai.stealth_enabled = 0;
          movespeed = utility::random_weighted(["walk", "run", "sprint"], [level.gametypebundle.var_e7d7c6e2de538561 ?? 0, level.gametypebundle.var_95233e8916f383ad ?? 0, level.gametypebundle.var_932229a6f9966a10 ?? 100]);
          ai zombie_utils::function_a8ce00e0448cb6f0(movespeed, "hp_zombie_spawn", 1);
          ai function_fa32376aaa88a7a2(ai.origin, 5000);
          ai setthreatbiasgroup("team_two_hundred");
        }
      }
    }

    wait 1.5;
  }
}

function private function_5fbc064da9b8ad4e() {
  while(!level.var_f334a2aa4deb0aeb) {
    waitframe();
  }
}

function function_9767e7cfbc8e6e48(type) {
  agents = agent_utility::getactiveagentsoftype(type);
  count = 0;

  foreach(agent in agents) {
    if(agent.var_3d4b66b7212ffee0) {
      count++;
    }
  }

  return count;
}

function function_f9611ee0a0d07187() {
  if(!level.players.size) {
    return;
  }

  var_4e757dc0e03cfe99 = isDefined(level.zone) ? level.zone.curorigin : undefined;

  for(attempt = 0; attempt < 20; attempt++) {
    player = utility::array_random(level.players);

    if(!isDefined(player)) {
      continue;
    }

    x = (randomint(2048) + 512) * pow(-1, randomint(2));
    y = (randomint(2048) + 512) * pow(-1, randomint(2));
    candidate = getrandomnavpoint(player.origin + (x, y, 0), 512);

    if(!candidate) {
      continue;
    }

    if(var_4e757dc0e03cfe99 && distance2dsquared(candidate, var_4e757dc0e03cfe99) < 1048576) {
      continue;
    }

    tooclose = 0;

    foreach(player in level.players) {
      if(distance2dsquared(candidate, player.origin) < 262144) {
        tooclose = 1;
        break;
      }
    }

    if(tooclose) {
      continue;
    }

    visible = 0;

    foreach(player in level.players) {
      if(sighttracepassed(player getEye(), candidate + (0, 0, 50), 0, player)) {
        visible = 1;
        break;
      }

      waitframe();
    }

    if(visible) {
      continue;
    }

    return candidate;
  }
}

function function_6130890f377fffc(type, var_daab050691cbe4d7) {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_6ec4514bbc528e06")) {
      count = agent_utility::getnumactiveagents("<dev string:x24>");
      printtoscreen2d(100, 100, "<dev string:x30>" + count + "<dev string:x3d>" + var_daab050691cbe4d7, (1, 1, 0), 2);
    }

    waitframe();
  }
}

# /