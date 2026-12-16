/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_252fa7d2b1b1b50b.gsc
**********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\utility;
#using scripts\mp\ai_behavior;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\ai_reinforcements;
#using scripts\mp\poi;

#namespace namespace_e58e4c360b3e8f16;

function function_ba773d55f126a182() {
  function_23bc222cf83218e2();
}

function function_fe2e21eec76f957d(circle_origin, circle_radius, threshold_radius) {
  function_23bc222cf83218e2();
}

function function_23bc222cf83218e2() {
  foreach(category in level.var_107eb2dda76e0ce3) {
    agents = function_8e8b213809f3c0ef(category);

    foreach(agent in agents) {
      if(isint(agent)) {
        var_6643e26b1887ce37 = function_c62e58693ace9312(agent);

        if(!br_circle_util::ispointindangercircle(var_6643e26b1887ce37.origin)) {
          agent_utils::function_585134f4744c6f80(agent, category);
        }

        continue;
      }

      if(isDefined(agent.chute) || isDefined(agent.ridingvehicle)) {
        continue;
      }

      if(isDefined(agent.birthtime) && gettime() < agent.birthtime + 10000) {
        continue;
      }

      if(!br_circle_util::ispointindangercircle(agent.origin)) {
        agent.killedbygas = 1;
        agent kill();
      }
    }
  }
}

function function_b9a0e8dab46ee1bb(category) {
  if(!isDefined(level.var_107eb2dda76e0ce3)) {
    level.var_107eb2dda76e0ce3 = [];
    br_circle::registercirclecallbacks(11, &function_fe2e21eec76f957d, &function_ba773d55f126a182);
  }

  level.var_107eb2dda76e0ce3 = arraycombineunique(level.var_107eb2dda76e0ce3, [category]);
}

function function_1f82d51efd480948(category) {
  if(!isDefined(level.var_107eb2dda76e0ce3)) {
    return;
  }

  level.var_107eb2dda76e0ce3 = arrayremove(level.var_107eb2dda76e0ce3, category);
}

function spawn_reinforcements(location, requests, var_f6e2871019c2559e, params) {
  assert(var_f6e2871019c2559e.size > 0, "<dev string:x24>");
  assert(requests.size > 0, "<dev string:x80>");
  ai_category = "everyone";
  ai_subcategory = undefined;
  ai_priority = "high";
  force_closest = 0;
  var_2cdf230fb88ae8de = 10000;

  if(isDefined(params)) {
    if(isDefined(params.ai_category)) {
      ai_category = params.ai_category;
    }

    if(isDefined(params.ai_subcategory)) {
      ai_subcategory = params.ai_subcategory;
    }

    if(isDefined(params.ai_priority)) {
      ai_priority = params.ai_priority;
    }

    if(isDefined(params.force_closest)) {
      force_closest = params.force_closest;
    }

    if(isDefined(params.var_2cdf230fb88ae8de)) {
      var_2cdf230fb88ae8de = params.var_2cdf230fb88ae8de;
    }
  }

  agents = [];
  var_6291bb531295b2fe = getclosestpointonnavmesh(location);
  group_name = ai_mp_controller::function_391d43ea550a7a49();
  poi_name = poi::poi_findpoioriginisin(var_6291bb531295b2fe);

  foreach(type in var_f6e2871019c2559e) {
    if(issubstr(type, "heli") && level.var_5261767313e4e145) {
      var_193b1ec434529a82 = ai_reinforcements::function_7292254f1248df0(requests);
      heli_agents = [[utility::getsharedfunc(#"heli", #"requestReinforcements")]]("heli", "requestReinforcements", requests.size, var_6291bb531295b2fe, ai_priority, ai_category, ai_subcategory, group_name, "team_hundred_ninety_four", force_closest, poi_name, 256, 512, var_193b1ec434529a82, 1, 0);

      if(isDefined(heli_agents)) {
        agents = heli_agents;
      }
    } else if(issubstr(type, "para") && isDefined(level.parareinforcestruct)) {
      var_193b1ec434529a82 = ai_reinforcements::function_7292254f1248df0(requests);
      para_agents = [[utility::getsharedfunc(#"para", #"requestReinforcements")]](requests.size, var_6291bb531295b2fe, var_2cdf230fb88ae8de, var_193b1ec434529a82, ai_priority, ai_category, ai_subcategory, "team_hundred_ninety_four", force_closest, poi_name, undefined, undefined, 1, 1, 1, 256);

      if(isDefined(para_agents)) {
        agents = para_agents;
      }
    } else if(issubstr(type, "closet")) {
      var_193b1ec434529a82 = ai_reinforcements::function_7292254f1248df0(requests);
      closet_agents = ai_reinforcements::closet_requestreinforcements(requests.size, var_6291bb531295b2fe, ai_priority, ai_category, ai_subcategory, group_name, "team_hundred_ninety_four", force_closest, poi_name, undefined, undefined, 256);

      if(isDefined(closet_agents)) {
        agents = closet_agents;
      }
    } else if(issubstr(type, "safe")) {
      agents = function_c33e5e5bd353446c(var_6291bb531295b2fe, requests, poi_name, group_name, params);
    } else {
      println("<dev string:xd8>" + type);
    }

    if(agents.size > 0) {
      break;
    }
  }

  if(agents.size <= 0) {
    println("<dev string:x10d>");
  }

  return agents;
}

function function_c33e5e5bd353446c(location, requests, poi_name, group_name, params) {
  safe_points = [];
  agents = [];
  safe_points = function_cf31c07943f7065c(location, requests.size, params.safe_spawn_distance, params.safe_spawn_radius, params.var_5229169fbfe3f982);

  if(safe_points.size < requests.size) {
    println("<dev string:x144>");
    return agents;
  }

  foreach(index, request in requests) {
    ai_type = ai_mp_controller::function_f7aef6871cda828(request.type, request.tier, request.nationality);
    agent = ai_mp_controller::ai_mp_requestspawnagent(ai_type, safe_points[index], (0, 0, 0), params.ai_priority, params.ai_category, undefined, group_name, "team_hundred_ninety_four", undefined, poi_name, 1, 0, 0, undefined, 0);

    if(isDefined(agent)) {
      agents[agents.size] = agent;
      agent thread ai_behavior::function_70299931cee0ecf(agent, 256, 256, location);
    }

    waitframe();
  }

  return agents;
}

function function_cf31c07943f7065c(location, spawn_count, spawn_distance, spawn_radius, squad_size) {
  safe_points = [];
  var_1238d3e75e3ea56 = squared(spawn_distance - spawn_radius);

  if(!isDefined(spawn_distance)) {
    spawn_distance = 1500;
  }

  if(!isDefined(spawn_radius)) {
    spawn_radius = 500;
  }

  for(i = 0; i < 15; i++) {
    searchpoint = location + vectorNormalize(utility::function_9e0df7b136ab833c()) * spawn_distance;
    spawnpoints = getrandomnavpoints(getclosestpointonnavmesh(searchpoint), spawn_radius, squad_size);

    foreach(point in spawnpoints) {
      if(abs(point[2] - location[2]) > 60) {
        continue;
      }

      distsq = distance2dsquared(point, location);

      if(distsq >= var_1238d3e75e3ea56 && ai_behavior::function_628be322cfae6d24(point, 64, 1000, 128)) {
        safe_points[safe_points.size] = point;
      }

      if(safe_points.size >= spawn_count) {
        return safe_points;
      }
    }

    waitframe();
  }

  return safe_points;
}