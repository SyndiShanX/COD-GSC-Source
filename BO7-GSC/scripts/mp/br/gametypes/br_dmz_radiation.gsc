/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_dmz_radiation.gsc
********************************************************/

#using script_1069786fefca321e;
#using scripts\mp\common\equipment\iodine_pills.gsc;
#using script_3974b3af2266f240;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\br\gametypes\br_gametype_dmz.gsc;
#using script_47921c3b43f0ab85;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using script_5fcd2d34484df23e;
#using script_6276e85e5a96fa38;
#using script_629fd7d4479d556d;
#using script_76125e8a73a1539c;
#using script_df8c162c8d4de02;
#using scripts\common\callbacks;
#using scripts\common\gasmask;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\mp\agents\agent_utility;
#using scripts\mp\ai_behavior;
#using scripts\mp\armor;
#using scripts\mp\flags;
#using scripts\mp\juggernaut;

#namespace br_dmz_radiation;

function private autoexec radiation_init() {
  callback::add(#"hash_98b734f452d7891e", &function_b333d0a695e2b937);

  if(!getmatchrulesdata("commonOption", "radiationEnabled")) {
    return;
  }

  utility::flag_init("radiation_spawned");
  utility::flag_wait("radiation_supported");
  level.radiation = {
    #var_1814288e4e15f79f: [], #damageindex: 0, #var_dd87f4e36eca43e4: [40, 75], #expansionseconds: getmatchrulesdata("commonOption", "radiationExpansionSeconds"), #finalradius: getmatchrulesdata("commonOption", "radiationFinalRadius"), #startradius: getmatchrulesdata("commonOption", "radiationStartRadius"), #spreadingticktime: getmatchrulesdata("commonOption", "radiationSpreadingTickTime"), #startticktime: getmatchrulesdata("commonOption", "radiationStartTickTime"), #spreadingdamage: getmatchrulesdata("commonOption", "radiationSpreadingDamage"), #startdamage: getmatchrulesdata("commonOption", "radiationStartDamage"), #var_790bc1c5f1032ecf: getmatchrulesdata("commonOption", "radiationDamagesArmor"), #forceorigin: getmatchrulesdata("commonOption", "radiationForceOrigin"), #blockedbyiodine: getmatchrulesdata("commonOption", "radiationBlockedByIodine"), #spawnsatstart: getmatchrulesdata("commonOption", "radiationSpawnsAtStart"), #var_897dae3075ed501f: getmatchrulesdata("commonOption", "radiationQuestCircleTemplateID")
  };

  if(bots_util::function_deef484b5b3a3977()) {
    function_6875a600074dfc7b();
  }

  if(level.radiation.forceorigin) {
    level.radiation.forceoriginx = getmatchrulesdata("commonOption", "radiationForceOriginX");
    level.radiation.forceoriginy = getmatchrulesdata("commonOption", "radiationForceOriginY");
  } else {
    level.radiation.startingoriginradius = getmatchrulesdata("commonOption", "radiationStartingOriginRadius");
    level.radiation.startingoriginmaxoffset = getmatchrulesdata("commonOption", "radiationStartingOriginMaxOffset");
    level.radiation.mindistancefrommaporigin = getmatchrulesdata("commonOption", "radiationMinDistanceFromMapOrigin");
    level.radiation.mindistancefrompoi = getmatchrulesdata("commonOption", "radiationMinDistanceFromPOI");
    level.radiation.mindistancefromspawn = getmatchrulesdata("commonOption", "radiationMinDistanceFromSpawn");
    level.radiation.var_f3829e786977653c = getmatchrulesdata("commonOption", "radiationMinDistanceFromFallout");
  }

  utility::registersharedfunc(#"radiation", #"radiation_isinit", &radiation_isinit);
  utility::registersharedfunc(#"radiation", #"hash_8300a31c9383dd01", &radiation_signeddistancefromradiationcircle);
  utility::registersharedfunc(#"radiation", #"hash_a4b2942d7da730e5", &radiation_isinradiation);
  utility::registersharedfunc(#"radiation", #"hash_4a15807eba7b42d9", &function_bc37e528e1300e88);

  if(level.radiation.spawnsatstart) {
    radiation_spawn();
  }

  level.radiation thread function_c812c08e89d5b1af();
}

function function_8be2ee7db18bcf4d() {
  utility::flag_set("radiation_supported");
}

function function_b333d0a695e2b937(params) {
  agent = self;

  if(function_ab7a4adeb9f8baa3()) {
    return;
  }

  var_89d90dc302b215d = function_5a5a89bee8ebb158(agent);

  if(var_89d90dc302b215d) {
    return;
  }

  if(agent.var_7c3d2067c04172bc == "Gas Mask") {
    function_8976f4d93db5c4a9(agent);
    return;
  }

  if(agent.var_7c3d2067c04172bc == "Hazmat Suit") {
    function_40c2c20ef0875d32(agent);
  }
}

function function_5a5a89bee8ebb158(agent, destination) {
  if(!radiation_isinit()) {
    return false;
  }

  if(agent dmz_ai::function_fb0f68f6b97f7f6c()) {
    return false;
  }

  if(agent dmz_ai::isfriendly()) {
    return false;
  }

  for(var_b3b2833ed023f830 = distancesquared(agent.origin, level.var_cbe4d28d28ae892a ?? (0, 0, -50000)); var_b3b2833ed023f830 < 1024; var_b3b2833ed023f830 = distancesquared(agent.origin, level.var_cbe4d28d28ae892a)) {
    waitframe();
  }

  var_b8605031f568fe03 = function_d86e95e1a0959d75(agent.origin);

  if(destination) {
    var_ea17af6826cc69a = function_d86e95e1a0959d75(destination);
  }

  var_a37b3b832903bf3f = tolower(agent.category) == "bosses" && !isDefined(agent.tier);
  var_51aa9ce23ff99a2f = utility::callsharedfunc(#"hash_8175987fa0009495", #"hash_42bc84b0a83afdab", agent);
  var_4212e83ddb8a179e = utility::callsharedfunc(#"hash_8175987fa0009495", #"hash_1a3f261a82100726", destination);
  var_7d6b68aed34843b = var_51aa9ce23ff99a2f && var_51aa9ce23ff99a2f != "fallout_radiation_warn";
  var_ffa55c75c93e80d2 = var_4212e83ddb8a179e && var_4212e83ddb8a179e != "fallout_radiation_warn";

  if(var_7d6b68aed34843b || var_ffa55c75c93e80d2) {
    if(var_a37b3b832903bf3f) {
      function_8976f4d93db5c4a9(agent);
    } else if(var_51aa9ce23ff99a2f == "fallout_radiation_med" || var_4212e83ddb8a179e == "fallout_radiation_med") {
      function_40c2c20ef0875d32(agent);
    } else {
      function_8976f4d93db5c4a9(agent);
    }
  } else if(var_b8605031f568fe03 < level.radiation.radius + 2200) {
    if(var_a37b3b832903bf3f) {
      function_8976f4d93db5c4a9(agent);
    } else {
      function_40c2c20ef0875d32(agent);
    }

    return true;
  } else if(var_b8605031f568fe03 < level.radiation.radius + 3500) {
    function_8976f4d93db5c4a9(agent);
    return true;
  } else if(var_ea17af6826cc69a) {
    if(var_ea17af6826cc69a < level.radiation.radius + 2200) {
      if(var_a37b3b832903bf3f) {
        function_8976f4d93db5c4a9(agent);
      } else {
        function_40c2c20ef0875d32(agent);
      }

      return true;
    } else if(var_ea17af6826cc69a < level.radiation.radius + 3500) {
      function_8976f4d93db5c4a9(agent);
      return true;
    }
  }

  return false;
}

function function_8976f4d93db5c4a9(agent, var_c457239785adf45c = 1) {
  if(agent.var_1e2afba6dedb6c52) {
    return;
  }

  agent.radimmune = 1;
  agent.var_1e2afba6dedb6c52 = 1;

  if(agent.tier != 3 && var_c457239785adf45c) {
    agent.var_1b1e8e95a7a7d01b = 1;
    agent attach("hat_child_hadir_gas_mask_wm_br", "j_head");
  }

  namespace_c42c14c8b3506c17::function_452f7cba22550779(agent, %"hash_711f627a1b1ff5d7", 108, 1, &function_e494fe865ae6a339);
  agent.var_6252beaf62201a30 = &function_fb24d8e1ce402dfd;
}

function function_e494fe865ae6a339(lootitem) {
  if(self.attackerdata && self.attackerdata.size > 0) {
    foreach(attacker in self.attackerdata) {
      if(attacker.shitloc == "head" || attacker.shitloc == "helmet") {
        lootitem.count *= 0.15;
      }
    }
  }

  return true;
}

function function_fb24d8e1ce402dfd(agent, attacker) {
  if(agent.var_1b1e8e95a7a7d01b) {
    agent detach("hat_child_hadir_gas_mask_wm_br", "j_head");
    agent.var_1b1e8e95a7a7d01b = undefined;
    agent.radimmune = 0;
    agent.var_1e2afba6dedb6c52 = 0;
  }

  namespace_3d78262d89dbe647::function_3384dd53b83c8bf(agent, attacker);
}

function function_23a851159c5fcbb2(path) {
  if(!radiation_isinit()) {
    return false;
  }

  foreach(loc in path) {
    if(function_d86e95e1a0959d75(loc.origin) < level.radiation.radius + 256) {
      return true;
    }
  }

  return false;
}

function function_40c2c20ef0875d32(agent) {
  if(!agent.tier) {
    agent.radimmune = 1;
    return;
  }

  if(agent.hatmodel && !agent.var_ce2f8b4ca895561) {
    agent detach(agent.hatmodel, "");
  }

  switch (agent.tier) {
    case 1:
      body = "rex_body_ai_enemy_dmz_hazmat_1_1_conversion";
      break;
    case 2:
      body = "rex_body_ai_enemy_dmz_hazmat_2_1_conversion";
      break;
    case 3:
      body = "rex_body_ai_enemy_dmz_hazmat_3_1_conversion";
      break;
  }

  agent agent_utils::function_9275172816b38166(body, "rex_head_sc_m_zimo_lod1");
  agent.var_ce2f8b4ca895561 = 1;
  agent.radimmune = 1;
  agent setclothtype(#"poncho");
  agent setgeartype(#"scubagr");
  agent.var_6252beaf62201a30 = &function_382cd4e3d5bedf11;
  roll = randomintrange(0, 100);

  if(roll < 14) {
    if(agent.subclass == "tier1") {
      namespace_c42c14c8b3506c17::function_452f7cba22550779(agent, %"hash_711f627a1b1ff5d7", 108, 1, &function_e494fe865ae6a339);
    } else if(agent.subclass == "tier2") {
      namespace_c42c14c8b3506c17::function_452f7cba22550779(agent, %"hash_399b757e4deba84f", 216, 1, &function_e494fe865ae6a339);
    }

    return;
  }

  if(roll < 34) {
    namespace_c42c14c8b3506c17::function_452f7cba22550779(agent, %"hash_470d89d8f6b9ab0b", 1, 1);
    return;
  }

  if(roll < 38) {
    if(agent.subclass == "tier3") {
      namespace_c42c14c8b3506c17::function_452f7cba22550779(agent, %"hash_35bf5d5dcf88a2bb", 332, 1, &function_e494fe865ae6a339);
    }
  }
}

function function_382cd4e3d5bedf11(agent, attacker) {
  agent.radimmune = 0;
  namespace_3d78262d89dbe647::function_3384dd53b83c8bf(agent, attacker);
}

function radiation_spawn() {
  level.radiation function_ab85a7f54f32afd7();
  level.radiation thread function_3c6014fd6277185b();
  level.radiation thread function_cde3b285746148d8();
  level.radiation thread function_3be2e50aa17afad2();
  level.radiation thread function_465ed25e4ed4d376();
  level.radiation thread function_11967c9b76e71765();
  level.radiation thread function_a641d94acbb354ee();
  flags::gameflaginit("radiation_initialized", 1);
}

function private function_ab85a7f54f32afd7() {
  origin = function_8e0aef1441a5d5d8();

  if(!isDefined(level.radiation.brcircle)) {
    level.radiation.brcircle = spawnbrcircle(origin[0], origin[1], level.radiation.startradius);
    level.radiation game_utility::questcircle_create(level.radiation.var_897dae3075ed501f, origin, level.radiation.startradius);
    level.radiation game_utility::questcircle_showtoall();
  } else {
    level.radiation game_utility::questcircle_move(origin);
  }

  radiation_setOrigin(origin);
  function_88aab68fa980d9f0(level.radiation.startradius);
  utility::flag_set("radiation_spawned");
}

function private function_8e0aef1441a5d5d8() {
  if(level.radiation.forceorigin) {
    return (level.radiation.forceoriginx, level.radiation.forceoriginy, 0);
  }

  utility::flag_wait("dmz_infil_init");

  while(!isnavmeshloaded() || !isDefined(level.poi_origins) || level.poi_origins.size <= 0) {
    waitframe();
  }

  waitframe();

  if(level.var_3e5bdf0de9b07d56.pools) {
    points = [];

    foreach(pool in level.var_3e5bdf0de9b07d56.pools) {
      points = arraycombine(points, pool.structs);
    }

    averagestart = function_1d522599bbf4333f(points);
  } else {
    points = [(0, 0, 0)];
    averagestart = (0, 0, 0);
  }

  var_f8fbbd73e4d4ebe2 = [];
  furthestorigin = undefined;

  if(!isDefined(level.var_aea4b40b54249bc5)) {
    level.var_aea4b40b54249bc5 = utility::getStructArray("radiation_spawn");
  }

  if(isDefined(level.var_25ac25c810adce64)) {
    foreach(loc in level.var_25ac25c810adce64) {
      valid = 1;

      foreach(start in points) {
        if(distance2d(start.origin, loc) < level.radiation.mindistancefromspawn) {
          valid = 0;
          break;
        }
      }

      if(valid) {
        var_f8fbbd73e4d4ebe2[var_f8fbbd73e4d4ebe2.size] = loc;
      }
    }
  } else if(level.var_aea4b40b54249bc5.size) {
    var_315b87b35930fd4d = utility::getsharedfunc(#"mission_manager", #"hash_3548616af55c1d4a");
    var_631cb6a2754b986 = [];

    if(var_315b87b35930fd4d) {
      flags::function_2f3408423ccc9b2e("prematch_started");
      var_f40f0ceee4cd5508 = [];

      foreach(player in level.players) {
        var_f40f0ceee4cd5508 = arraycombineunique(var_f40f0ceee4cd5508, [[[var_315b87b35930fd4d]](player.team)]);
      }

      var_631cb6a2754b986 = [];

      foreach(var_863394c87ed09eab in var_f40f0ceee4cd5508) {
        poiorigin = level.poi_origins[getscriptbundlefieldvalue(var_863394c87ed09eab.ref, #"hash_fe1fc108118ec4d0")];

        if(poiorigin) {
          var_631cb6a2754b986[var_631cb6a2754b986.size] = poiorigin;
        }
      }
    }

    level.var_aea4b40b54249bc5 = arrayrandomize(level.var_aea4b40b54249bc5);

    for(i = 0; i < 40; i++) {
      var_6bf600402240a254 = level.var_aea4b40b54249bc5[i % level.var_aea4b40b54249bc5.size];

      if(!var_6bf600402240a254.origin || !var_6bf600402240a254.radius) {
        assertmsg("<dev string:x24>" + (var_6bf600402240a254.origin ?? "<dev string:x57>"));
        continue;
      }

      if(var_6bf600402240a254.radius < level.radiation.startradius) {
        assertmsg("<dev string:x61>" + var_6bf600402240a254.radius + "<dev string:x92>" + var_6bf600402240a254.origin);
        continue;
      }

      angle = randomfloatrange(0, 360);
      radius = (var_6bf600402240a254.radius - level.radiation.startradius) * squared(randomfloat(1));
      raworigin = var_6bf600402240a254.origin + (cos(angle) * radius, sin(angle) * radius, 0);
      raworigin = getclosestpointonnavmesh(raworigin);
      var_bc204f463eeab1c7 = function_2dbc6a29da40df6b(raworigin, points);
      var_3982c4c391ff06ab = function_2dbc6a29da40df6b(raworigin, var_631cb6a2754b986);

      if(var_bc204f463eeab1c7 > level.radiation.mindistancefromspawn && (!var_3982c4c391ff06ab || var_3982c4c391ff06ab > level.radiation.mindistancefrompoi + radius)) {
        var_f8fbbd73e4d4ebe2[var_f8fbbd73e4d4ebe2.size] = raworigin;
      }
    }
  } else {
    poiorigins = [];

    foreach(poi, origin in level.poi_origins) {
      if(!issubstr(poi, "suburb")) {
        poiorigins[poiorigins.size] = origin;
      }
    }

    var_6cce41bf07175629 = undefined;

    for(i = 0; i < 40; i++) {
      angle = randomfloatrange(0, 360);
      raworigin = (cos(angle) * level.radiation.startingoriginradius, sin(angle) * level.radiation.startingoriginradius, 0) + averagestart;
      raworigin += (randomfloat(level.radiation.startingoriginmaxoffset), randomfloat(level.radiation.startingoriginmaxoffset), 0);
      raworigin = getclosestpointonnavmesh(raworigin);
      var_1ea871b1c9e3c3a3 = function_2dbc6a29da40df6b(raworigin, poiorigins);
      var_bc204f463eeab1c7 = function_2dbc6a29da40df6b(raworigin, points);
      var_c29e1550fd1d715d = function_2dbc6a29da40df6b(raworigin, level.var_aa29c08593a0f0b1 ?? []);
      var_f0474c4bbfeda9e0 = distance2d((0, 0, 0), raworigin);

      if(var_f0474c4bbfeda9e0 > level.radiation.mindistancefrommaporigin && var_bc204f463eeab1c7 > level.radiation.mindistancefromspawn && var_1ea871b1c9e3c3a3 > level.radiation.mindistancefrompoi && var_c29e1550fd1d715d > level.radiation.var_f3829e786977653c) {
        var_f8fbbd73e4d4ebe2[var_f8fbbd73e4d4ebe2.size] = raworigin;
      }

      if(isDefined(var_bc204f463eeab1c7) && (!isDefined(var_6cce41bf07175629) || var_bc204f463eeab1c7 > var_6cce41bf07175629)) {
        var_6cce41bf07175629 = var_1ea871b1c9e3c3a3;
        furthestorigin = raworigin;
      }
    }
  }

  origin = undefined;

  if(var_f8fbbd73e4d4ebe2.size > 0) {
    origin = utility::array_random(var_f8fbbd73e4d4ebe2);
  } else if(isDefined(furthestorigin)) {
    origin = furthestorigin;
  } else {
    angle = randomfloatrange(0, 360);
    origin = (cos(angle) * 5000, sin(angle) * 5000, 0);
  }

  return origin;
}

function function_335346e7f7b6fbbb() {
  if(!radiation_isinit()) {
    return;
  }

  level.radiation.var_3355cf8817ee0e2b = 1;
}

function radiation_startspread() {
  if(!radiation_isinit()) {
    return;
  }

  level notify(#"dmz_radiation_started");
  br_gametype_dmz::showdmzsplash("dmz_radiation_spreading", level.players);
  setomnvar("ui_dmz_radiation_spreading", 1);
  level function_dbc797328684c90a(level.radiation.origin, level.radiation.finalradius, level.radiation.expansionseconds);
  function_ef8f7b438c7461cf();
  level.radiation.spreading = 1;
  timer = 600;

  if(isDefined(level.var_465909675164e0aa)) {
    radspeed = radiation_getspeed();
    var_276282b8b26372d7 = distance2d(level.var_465909675164e0aa.origin, level.radiation.origin) - level.radiation.startradius;
    timer = var_276282b8b26372d7 / radspeed;
  }

  wait 2;
  level.var_9e5d1779e30d44c1 = gettime() + int((timer - 2) * 1000);
  setomnvar("ui_hardpoint_timer", level.var_9e5d1779e30d44c1);
  utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_8f68e191e75c409f", level.players);
  level thread function_24c46b568fe7d265();
  wait timer;
  level notify(#"hash_4f7f7eca38bdee5a");
}

function private function_24c46b568fe7d265() {
  level endon(#"game_ended");

  if(game_utility::getgametype() == "ob") {
    return;
  }

  wait 1.5;
  distthreshold = 23622;

  foreach(player in level.players) {
    if(!isPlayer(player)) {
      continue;
    }

    playerdist = radiation_signeddistancefromradiationcircle(player.origin);

    if(playerdist > distthreshold) {
      continue;
    }

    player thread function_8b9c07c05a440f59();
  }
}

function function_8b9c07c05a440f59() {
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");
  player endon(#"successful_exfil");

  if(player.musicpack == 1) {
    radiationmusicstate = audio_utility::function_d4d265f3dcd0a13c("br_ring_final_classic");
    player setplayermusicstate(radiationmusicstate);
  } else {
    radiationmusicstate = audio_utility::function_d4d265f3dcd0a13c("br_ring_final");
    player setplayermusicstate(radiationmusicstate);
  }

  wait 90;

  if(!player.var_646195396fad84ff && !player.extracted) {
    player setplayermusicstate("");
  }
}

function function_ab7a4adeb9f8baa3() {
  return isDefined(level.radiation) && level.radiation.spreading;
}

function private function_cde3b285746148d8() {
  level endon(#"game_ended");

  while(true) {
    function_f0d736907f5e44b8();
    waitframe();
  }
}

function private function_3c6014fd6277185b() {
  level endon(#"game_ended");

  while(true) {
    function_36f8099d609ce1d3();
    function_f9cb4b99c68f31c5();
    function_6bebc8bf0ec57c19();
    wait 1;
  }
}

function private function_a641d94acbb354ee() {
  wait max(180, level.timelimit - 180);
  utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_d142807a3839b18c", level.players);
}

function private function_6bebc8bf0ec57c19() {
  if(level.radiation.spreading) {
    return;
  }

  foreach(player in level.radiation.var_1814288e4e15f79f) {
    if(isDefined(player) && isDefined(player.origin) && function_a66a5ec0f619cbba(player.origin)) {
      level.radiation.var_1814288e4e15f79f = arrayremove(level.radiation.var_1814288e4e15f79f, player);

      if(gasmask::hasgasmask(player)) {
        utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_c130826ef1b86785", [player]);
      } else {
        utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_b8ff7c66f3333e89", [player]);
      }

      continue;
    }

    if(!isDefined(player)) {
      level.radiation.var_1814288e4e15f79f = arrayremove(level.radiation.var_1814288e4e15f79f, player);
    }
  }
}

function private function_465ed25e4ed4d376() {
  level endon(#"game_ended");

  while(true) {
    if(level.supportsai) {
      if(isDefined(level.agentarray)) {
        var_35bc9a2825cbdca1 = arrayrandomize(level.agentarray);

        for(i = 0; i < var_35bc9a2825cbdca1.size; i++) {
          if(i % 3 == 0) {
            waitframe();
          }

          agent = var_35bc9a2825cbdca1[i];

          if(isalive(agent) && radiation_isinradiation(agent.origin)) {
            function_98febf950b8582b8(agent);
          }
        }
      }
    }

    wait 1;
  }
}

function function_98febf950b8582b8(agent) {
  if(agent.radimmune) {
    return;
  }

  damage = function_3ee8db822cb18aa();
  damagemultiplier = isDefined(agent.maxhealth) ? agent.maxhealth * 0.01 : 1;
  agent dodamage(int(damage * damagemultiplier), agent.origin, undefined, undefined, "MOD_TRIGGER_HURT", "rex_radiation_dmz", "torso_upper");

  if(!isalive(agent)) {
    return;
  }

  function_ee572babb6cb354e(agent);
}

function private function_11967c9b76e71765() {
  thread function_ef2a2b0145db4d3c();

  while(true) {
    damage = function_bdbdb2f64b8803ab();

    if(!isDefined(damage)) {
      return;
    }

    foreach(player in level.players) {
      if(isDefined(player)) {
        if(isDefined(player.origin) && !player.plotarmor && radiation_isinradiation(player.origin)) {
          function_a851f40f8d82fe9a(player, damage);
        }
      }
    }

    wait function_8b7c9b4f3b580f42();
  }
}

function function_a851f40f8d82fe9a(player, damage, var_7dc7d96d817b40a) {
  if(iodine_pills::function_4ac5fefa68717ddd(player)) {
    if(level.radiation.blockedbyiodine) {
      damage = 0;
    } else {
      damage = player iodine_pills::function_46beb04b73f111a7(damage);
    }
  }

  damage = player namespace_c936d2b26616ec38::function_14d05d73e63e1f9e(4, damage);

  if(!var_7dc7d96d817b40a && damage > 0) {
    if(!gasmask::hasgasmask(player) && level.gamemodebundle.var_afaa166e46be5868) {
      player item_gasmask::function_219547e563ff9527();
    } else {
      player gasmask::processdamage(damage);
      return;
    }
  }

  if(!gasmask::hasgasmask(player) && damage > 0) {
    if(player killstreak::isjuggernaut()) {
      damage = juggernaut::function_9d3c45be0af60321(damage);
    }

    player dodamage(damage, player.origin, player, undefined, "MOD_TRIGGER_HURT", "rex_radiation_dmz", undefined, undefined, 4194304);

    if(level.radiation.var_790bc1c5f1032ecf) {
      player armor::damagearmor(damage);
    }

    if(utility::cointoss() && !player isswimming()) {
      player thread br_circle::tryplaycoughaudio();
    }
  }
}

function function_bdbdb2f64b8803ab() {
  damage = 0;

  if(level.radiation.damageindex == 0) {
    damage = level.radiation.startdamage;
  } else {
    damage = level.radiation.spreadingdamage;
  }

  return damage + (level.radiation.bonusdamage ?? 0);
}

function function_e034ee44652b7424(damage) {
  if(!radiation_isinit()) {
    return;
  }

  if(!isDefined(level.radiation.bonusdamage)) {
    level.radiation.bonusdamage = 0;
  }

  level.radiation.bonusdamage += int(damage);
}

function function_3ee8db822cb18aa() {
  return level.radiation.var_dd87f4e36eca43e4[level.radiation.damageindex];
}

function function_8b7c9b4f3b580f42() {
  if(level.radiation.damageindex == 0) {
    return level.radiation.startticktime;
  }

  return level.radiation.spreadingticktime;
}

function private function_ef8f7b438c7461cf() {
  level.radiation.damageindex = int(min(level.radiation.damageindex + 1, 1));
}

function function_dbc797328684c90a(goalorigin, goalradius, var_10ee0d9c7ea1bf71) {
  level.radiation.goalorigin = goalorigin;
  level.radiation.goalradius = goalradius;
  level.radiation.var_10ee0d9c7ea1bf71 = var_10ee0d9c7ea1bf71;
  level.radiation.startorigin = level.radiation.origin;
  level.radiation.startradius = level.radiation.radius;
  level.radiation.var_db54a59dbb2fd9c6 = 0;
  level.radiation.brcircle brcirclemoveTo(goalorigin[0], goalorigin[1], goalradius, var_10ee0d9c7ea1bf71);
}

function function_65d76fea2064eed3(pos) {
  topos = distance2d(pos, level.radiation.startorigin);
  circlespeed = (level.radiation.finalradius - level.radiation.origin) / level.radiation.expansionseconds;
  return topos / circlespeed;
}

function radiation_getspeed() {
  return (level.radiation.finalradius - level.radiation.startradius) / level.radiation.expansionseconds;
}

function private function_f0d736907f5e44b8() {
  if(!(isDefined(level.radiation.var_10ee0d9c7ea1bf71) && isDefined(level.radiation.var_db54a59dbb2fd9c6)) || level.radiation.var_db54a59dbb2fd9c6 > level.radiation.var_10ee0d9c7ea1bf71) {
    return;
  }

  var_2a3e3cd9e468e753 = level.radiation.var_db54a59dbb2fd9c6 / level.radiation.var_10ee0d9c7ea1bf71;

  if(isDefined(level.radiation.goalorigin) && isDefined(level.radiation.startorigin)) {
    radiation_setOrigin(vectorlerp(level.radiation.startorigin, level.radiation.goalorigin, var_2a3e3cd9e468e753));
  }

  if(isDefined(level.radiation.goalradius) && isDefined(level.radiation.startradius)) {
    function_88aab68fa980d9f0(math::lerp(level.radiation.startradius, level.radiation.goalradius, var_2a3e3cd9e468e753));
  }

  level.radiation.var_db54a59dbb2fd9c6 += level.framedurationseconds;
}

function private function_3be2e50aa17afad2() {
  level endon(#"game_ended");

  while(true) {
    if(level.supportsai && (level.radiation.spreading || level.radiation.var_3355cf8817ee0e2b)) {
      var_58ce7a3b7ad735ff = arrayrandomize(level.agentarray);

      for(i = 0; i < var_58ce7a3b7ad735ff.size; i++) {
        if(i % 3 == 0) {
          waitframe();
        }

        agent = var_58ce7a3b7ad735ff[i];

        if(isDefined(agent.origin) && isalive(agent) && function_683a362ee7b1f144(agent.origin)) {
          function_ee572babb6cb354e(agent);
        }
      }

      wait 5;
      continue;
    }

    wait 5;
  }
}

function private function_ee572babb6cb354e(agent) {
  var_7f2f00fe8d082f79 = function_3827aacd82c97450(agent.origin) * 2000;
  var_76bb922912d9c7c0 = agent.origin - (var_7f2f00fe8d082f79[0], var_7f2f00fe8d082f79[1], 0);
  var_ac64b3fac8362235 = getclosestpointonnavmesh(var_76bb922912d9c7c0);

  if(length(var_76bb922912d9c7c0 - var_ac64b3fac8362235) > 1000) {
    if(agent_utility::iscivilian(agent)) {
      agent function_2bb28ccf461c72ce("systemic", 0);
    }

    return;
  }

  if(agent_utility::iscivilian(agent)) {
    agent function_2bb28ccf461c72ce("script", 1);
  }

  thread ai_behavior::behavior_combatRushOrigin(agent, var_ac64b3fac8362235, undefined, undefined, undefined, undefined, undefined, undefined, &utility::empty_init_func);
}

function private function_36f8099d609ce1d3() {
  foreach(player in level.players) {
    if(!player || !player.origin) {
      continue;
    }

    var_dbfe2491a02c8fe3 = player.var_cca8507a7e7d424c;
    player.var_cca8507a7e7d424c = radiation_isinradiation(player.origin);

    if(player.var_cca8507a7e7d424c && !var_dbfe2491a02c8fe3) {
      pbgpostfxbundlestart(player, "rex_dmz_tumen_fallout", 1);
      playfxontagforclients(utility::getfx("radiation_player"), player, "tag_eye", player);
      continue;
    }

    if(!player.var_cca8507a7e7d424c && var_dbfe2491a02c8fe3) {
      pbgpostfxbundleend(player, "rex_dmz_tumen_fallout", 1);
      stopFXOnTag(utility::getfx("radiation_player"), player, "tag_eye");
    }
  }
}

function private function_f9cb4b99c68f31c5() {
  foreach(player in level.players) {
    if(isDefined(player) && isDefined(player.origin) && gasmask::hasgasmask(player) && !player.gasmaskswapinprogress) {
      if(player.var_cca8507a7e7d424c) {
        player item_gasmask::function_e85faee5881233be("radiation");
        continue;
      }

      player item_gasmask::function_1c7e4aca3fe152c0("radiation");
    }
  }
}

function radiation_onplayerspawn(player) {
  if(radiation_isinit()) {
    level.radiation.var_1814288e4e15f79f[level.radiation.var_1814288e4e15f79f.size] = player;
    player thread function_edc05123ca39b2be();
  }
}

function private function_edc05123ca39b2be() {
  self endon(#"disconnect");

  while(true) {
    if(self.extracted) {
      return;
    }

    if(radiation_isinit() && player::isreallyalive(self)) {
      var_d115d616d41feef5 = function_518cd2f925cd2215(self.origin);

      if(isDefined(var_d115d616d41feef5)) {
        self playlocalsound("dmz_geiger_counter_tick");
        wait var_d115d616d41feef5;
      } else {
        wait 1;
      }

      continue;
    }

    wait 1;
  }
}

function private function_518cd2f925cd2215(testorigin) {
  var_dbc1c8b8cc0d9fad = function_d86e95e1a0959d75(testorigin);

  if(var_dbc1c8b8cc0d9fad < level.radiation.var_ce359c80cfe647dd) {
    return randomfloatrange(0.05, 0.2);
  }

  if(var_dbc1c8b8cc0d9fad < level.radiation.var_5cc3a61b59ba287e) {
    return randomfloatrange(0.1, 0.25);
  }

  if(var_dbc1c8b8cc0d9fad < level.radiation.var_1a274f0c46c2a72e) {
    return randomfloatrange(0.15, 0.45);
  }

  if(var_dbc1c8b8cc0d9fad < level.radiation.var_eeb1c776c812ff51) {
    return randomfloatrange(0.3, 1.2);
  }
}

function function_ef2a2b0145db4d3c() {
  foreach(player in level.players) {
    if(isDefined(player)) {
      player thread function_edc05123ca39b2be();
    }
  }
}

function private function_2dbc6a29da40df6b(origin, nodes) {
  if(!isDefined(origin)) {
    return;
  }

  mindist = undefined;

  foreach(node in nodes) {
    dist = undefined;

    if(isvector(node)) {
      dist = distance2d(node, origin);
    } else if(isDefined(node.origin)) {
      dist = distance2d(node.origin, origin);
    }

    if(isDefined(dist) && (!isDefined(mindist) || dist < mindist)) {
      mindist = dist;
    }
  }

  return mindist;
}

function radiation_getorigin() {
  if(radiation_isinit()) {
    return level.radiation.origin;
  }
}

function radiation_getradius() {
  if(radiation_isinit()) {
    return level.radiation.radius;
  }
}

function private radiation_setOrigin(origin) {
  level.radiation game_utility::questcircle_move(origin);
  level.radiation.origin = origin;

  if(bots_util::function_deef484b5b3a3977()) {
    function_43b6dfcc9da279b5(origin);
  }
}

function private function_88aab68fa980d9f0(radius) {
  level.radiation game_utility::function_d46d8731ed9d281(radius);
  level.radiation.radius = radius;
  level.radiation.var_730f7c98d9d8639c = level.radiation.radius * 0.9;
  level.radiation.var_26ae2b38064f957f = level.radiation.radius * 0.75;
  level.radiation.var_8387e7e2027b1414 = level.radiation.radius * 0.9;
  level.radiation.var_6a7f799b4609193f = level.radiation.radius * 1.25;
  level.radiation.var_eeb1c776c812ff51 = level.radiation.radius * 1.4;
  level.radiation.var_1a274f0c46c2a72e = level.radiation.radius * 1.15;
  level.radiation.var_5cc3a61b59ba287e = level.radiation.radius * 1;
  level.radiation.var_ce359c80cfe647dd = level.radiation.radius * 0.3;
  level.radiation.var_67b539d1853b7804 = level.radiation.radius * 1.3;

  if(bots_util::function_deef484b5b3a3977()) {
    function_c8f10ccbb44850a9(radius);
  }
}

function private function_683a362ee7b1f144(testorigin) {
  var_8e5bfcdfcdd99c48 = function_d86e95e1a0959d75(testorigin);
  return var_8e5bfcdfcdd99c48 < level.radiation.var_6a7f799b4609193f && var_8e5bfcdfcdd99c48 > level.radiation.var_8387e7e2027b1414;
}

function radiation_isinradiation(testorigin) {
  return radiation_isinit() && function_d86e95e1a0959d75(testorigin) < level.radiation.radius;
}

function private function_f5ac3b7fc04ec78b(testorigin) {
  return function_d86e95e1a0959d75(testorigin) < level.radiation.var_730f7c98d9d8639c;
}

function private function_88d11da785d1901c(testorigin) {
  return function_d86e95e1a0959d75(testorigin) < level.radiation.var_26ae2b38064f957f;
}

function private function_a66a5ec0f619cbba(testorigin) {
  return function_d86e95e1a0959d75(testorigin) < level.radiation.var_67b539d1853b7804;
}

function function_704454416dce7454(testorigin) {
  if(radiation_isinit()) {
    return (function_d86e95e1a0959d75(testorigin) < level.radiation.radius + 1500);
  }

  return 0;
}

function function_d86e95e1a0959d75(testorigin) {
  return distance2d(testorigin, level.radiation.origin);
}

function radiation_signeddistancefromradiationcircle(origin) {
  return distance2d(origin, level.radiation.origin) - level.radiation.radius;
}

function private function_3827aacd82c97450(origin) {
  return vectorNormalize(level.radiation.origin - origin);
}

function private function_1d522599bbf4333f(points) {
  minx = undefined;
  maxx = undefined;
  miny = undefined;
  maxy = undefined;

  foreach(point in points) {
    if(!isDefined(minx) || point.origin[0] < minx) {
      minx = point.origin[0];
    }

    if(!isDefined(maxx) || point.origin[0] > maxx) {
      maxx = point.origin[0];
    }

    if(!isDefined(miny) || point.origin[1] < miny) {
      miny = point.origin[1];
    }

    if(!isDefined(maxy) || point.origin[1] > maxy) {
      maxy = point.origin[1];
    }
  }

  return ((minx + maxx) / 2, (miny + maxy) / 2, 0);
}

function function_bc37e528e1300e88(origin) {
  if(radiation_isinit()) {
    return radiation_isinradiation(origin);
  } else if(isDefined(level.br_circle)) {
    return br_circle::function_6bf5d4e680297398(origin);
  }

  return 0;
}

function radiation_isinit() {
  return isDefined(level.radiation.origin);
}

function private function_c812c08e89d5b1af() {
  level endon(#"game_ended");
  setdevdvarifuninitialized(@ "hash_f16cecac3eb08047", 0);

  while(true) {
    waitframe();

    if(getdvarint(@ "hash_bf14650f22fd02ae", 0) != 0) {
      setDvar(@ "hash_bf14650f22fd02ae", 0);
      function_ab85a7f54f32afd7();
    }

    if(getdvarint(@ "hash_f16cecac3eb08047", 0) != 0) {
      break;
    }
  }

  if(!radiation_isinit()) {
    radiation_spawn();
  }

  level thread radiation_startspread();
}

# /