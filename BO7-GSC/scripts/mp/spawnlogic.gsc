/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\spawnlogic.gsc
**************************************/

#using script_208a12cbcccbfa63;
#using script_26f5997b01261edd;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_96c87e3da36868b;
#using script_fdd8ac7015d0006;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\dev;
#using scripts\mp\flags;
#using scripts\mp\matchrecording;
#using scripts\mp\spawnfactor;
#using scripts\mp\spawnscoring;

#namespace spawnlogic;

function init() {
  level.spawnglobals = spawnStruct();

  if(game_utility_mp::isanymlgmatch()) {
    level.var_44d02731194e3f49 = 0;
  } else {
    level.var_44d02731194e3f49 = level.gamemodebundle.var_44d02731194e3f49 ?? 4;
  }

  level.forcebuddyspawn = 0;
  function_6dbabb72223a4bca();
  level.mapcenter = findboxcenter(level.spawnmins, level.spawnmaxs);
  level.numplayerswaitingtospawn = 0;
  level.numplayerswaitingtoenterkillcam = 0;
  level.players = [];
  level.playersbyentitynumber = [];
  level.participants = [];
  level.characters = [];
  level.var_c28a44c6d6f41080 = [];
  level.grenades = [];
  level.missiles = [];
  level.carepackages = [];
  level.helis = [];
  level.turrets = [];
  level.tanks = [];
  level.scramblers = [];
  level.ugvs = [];
  level.playerkillstreaks = [];
  level.spawnglobals.lowerlimitfullsights = getdvarfloat(@ "scr_lowerlimitfullsights");
  level.spawnglobals.lowerlimitcornersights = getdvarfloat(@ "scr_lowerlimitcornersights");
  level.spawnglobals.lastteamspawnpoints = [];
  level.spawnglobals.lastbadspawntime = [];
  level.spawnglobals.influencenodealloccounts = [];
  level.spawnglobals.spawnsets = [];
  level.spawnglobals.spawnpointscriptdata = [];
  level.spawnglobals.var_d8bc3bc1a5ce89b3 = [];
  level.spawnglobals.var_fc8c7e0ad5314c8f = [];
  level.var_b4eaeaccc87e9719 = dvars::function_13909a5327c395b9("use_safe_fallback_spawns") == 1;
  level.spawnglobals.var_38c36eed84b18b8c = function_a3e71060b354fb9a();
  level.spawnglobals.var_3803e1c188a1da2c = function_4f02acec507ea1a2();

  if(isDefined(level.spawnglobals.var_38c36eed84b18b8c.var_5be365d5caafbeb)) {
    level.spawnglobals.var_5be365d5caafbeb = getspawnbucketfromstring(level.spawnglobals.var_38c36eed84b18b8c.var_5be365d5caafbeb);
  }

  level thread spawnpointupdate();
  level thread game_utility::trackprojectiles();
  level thread trackhostmigrationend();
  level thread trackcarepackages();
  thread printstartupdebugmessages();
  level thread logextraspawninfothink();

  level thread updatedebughud();

  spawnfactor::init_spawn_factors();
  spawnfactor::function_945477a9da2304d7();
  level.disablebuddyspawn = !getmatchrulesdata("commonOption", "buddySpawnEnabled");
  loadspawnlogicweights();
  function_e3cd523550a2cccf();
  function_3bd9c48b38d3ce4a();
  function_1c46bb1cf817b81c(#"hash_81f6b1f5b2292272", &function_490144d954026e9f);
  lanetriggers = getEntArray("trigger_multiple_mp_spawn_lane", #classname);
  level.spawnglobals.lanetriggers = lanetriggers;

  foreach(index, lanetrigger in level.spawnglobals.lanetriggers) {
    lanetrigger.index = index;
    lanetrigger.indexflag = 1 << index;
  }

  ignoretriggers = getEntArray("trigger_multiple_mp_spawn_ignore", #classname);

  foreach(ignoretrigger in ignoretriggers) {
    trigger::makeenterexittrigger(ignoretrigger, &ignoretriggerenter, &ignoretriggerexit);
  }

  callback::add(#"round_ended", &function_b5454e3ef8cf41d3);
  callback::add(#"player_spawned", &on_player_spawned);
  callback::add(#"player_death", &on_player_death);
  callback::add(#"grenade_fire", &function_dbdf7eb1e1d5535d);
  callback::add(#"helicopter_spawn", &function_4dae306200d8b818);
  callback::add(#"vehicle_spawn", &function_4dae306200d8b818);
  callback::add(#"vehicle_create_late", &function_a260dcc77fe3b69a);
  callback::callback(#"hash_cd794c5c744a7eeb", {});

  if(level.gamemodebundle.var_4081bd04863905a3) {
    level.var_4efecab6801e8045 = [];
    level.var_8c94250bd1cbae6c = [];
    level.var_35cef18e33b9edf4 = [];

    foreach(team in level.teamnamelist) {
      level.var_4efecab6801e8045[team] = [];
      level.var_8c94250bd1cbae6c[team] = 0;
      level.var_35cef18e33b9edf4[team] = [];
    }
  }
}

function function_2a82d6b89c4ed459() {
  return utility::function_edc4cc03e9e60b3e(@ "hash_33163e3586e5ecc2", 1, level.spawnglobals.var_38c36eed84b18b8c.var_d596e3345f247844);
}

function on_player_spawned(spawndata) {
  if(!isDefined(self.spawninfluencers)) {
    self.spawninfluencers = [];
  }

  self.spawninfluencers[#"player_enemy"] = addspawninfluencer(#"player_enemy", self.origin, self.team, self, self);
  self.spawninfluencers[#"player_friendly"] = addspawninfluencer(#"player_friendly", self.origin, self.team, self, self);
  addspawninfluencer(#"player_enemy_spawn", self.origin, self.team, self);
}

function on_player_death(data) {
  function_d08ff021d7aa45a5();
  addspawninfluencer(#"player_death", self.origin, self.team, self);
  var_af0072aee2f2b867 = level.spawnglobals.var_38c36eed84b18b8c.var_c250e09118e82d8c ?? 0;

  if(var_af0072aee2f2b867 > 0) {
    time = gettime();

    if(time - self.lastspawntime < var_af0072aee2f2b867 * 1000) {
      addspawninfluencer(#"hash_b277aeadb7dc0010", self.spawnpos, self.team, self);
    }
  }
}

function function_dbdf7eb1e1d5535d(data) {
  grenade = data.grenade;

  if(isDefined(grenade.bundle.spawninfluencerkey)) {
    grenade.spawninfluencer = addspawninfluencer(grenade.bundle.spawninfluencerkey, grenade.origin, self.owner.team, self.owner, grenade);
  }

  if(isDefined(grenade.bundle.var_61d1d1c32a35f1b3)) {
    grenade callback::add(#"explode", &function_a716a7d8d694a7fc);
  }
}

function function_a716a7d8d694a7fc(params) {
  team = self.owner.team;
  owner = self.owner;
  key = self.bundle.var_61d1d1c32a35f1b3;
  addspawninfluencer(key, params.position, team, owner);
}

function function_b5454e3ef8cf41d3(data) {
  foreach(player in level.players) {
    player function_d08ff021d7aa45a5();
  }
}

function function_35cf95613cd225d0(vehicle, owner, bundle) {
  if(isDefined(vehicle.spawninfluencer)) {
    return;
  }

  if(isDefined(bundle.spawninfluencerkey)) {
    vehicle.spawninfluencer = addspawninfluencer(bundle.spawninfluencerkey, vehicle.origin, owner.team, owner, vehicle);
  }
}

function function_4dae306200d8b818(data) {
  vehicle = data.vehicle;
  spawndata = data.spawndata;
  ref = vehicle vehicle::get_ref();

  if(vehicle::has_data(ref)) {
    function_35cf95613cd225d0(vehicle, spawndata.owner, vehicle::get_data(ref));
  }
}

function function_a260dcc77fe3b69a(data) {
  vehicle = data.vehicle;
  spawndata = data.spawndata;
  ref = vehicle vehicle::get_ref();

  if(vehicle::has_data(ref)) {
    function_35cf95613cd225d0(vehicle, spawndata.owner, vehicle::get_data(ref));
  }
}

function function_d08ff021d7aa45a5() {
  if(isDefined(self.spawninfluencers)) {
    if(isDefined(self.spawninfluencers[#"player_enemy"])) {
      removespawninfluencer(self.spawninfluencers[#"player_enemy"]);
      self.spawninfluencers[#"player_enemy"] = undefined;
    }

    if(isDefined(self.spawninfluencers[#"player_friendly"])) {
      removespawninfluencer(self.spawninfluencers[#"player_friendly"]);
      self.spawninfluencers[#"player_friendly"] = undefined;
    }
  }

  var_6db051eaa8f9049a = level.spawnglobals.influencerdefs[#"player_death"];

  if(isDefined(var_6db051eaa8f9049a)) {
    function_92eb4fb2a18e2969(var_6db051eaa8f9049a, self);
  }
}

function function_d5c160a4110b573e() {
  if(isDefined(level.spawnglobals.var_38c36eed84b18b8c.spawnpointkey)) {
    return level.spawnglobals.var_38c36eed84b18b8c.spawnpointkey;
  }

  return "";
}

function function_e9b594d3d6d08748(origin, radius = 1.5) {
  level.spawnglobals.var_fc8c7e0ad5314c8f[level.spawnglobals.var_fc8c7e0ad5314c8f.size] = {
    #radius: radius, #origin: origin
  };
}

function function_f43539f32ebf3ea7(spawnpoint) {
  foreach(area in level.spawnglobals.var_fc8c7e0ad5314c8f) {
    radiussq = area.radius * area.radius;

    if(distance2dsquared(area.origin, spawnpoint.origin) < radiussq) {
      return true;
    }
  }

  return false;
}

function codecallbackhandler_spawnpointprecalc(team) {}

function codecallbackhandler_spawnpointscore(spawnpoint, team) {
  spawncontext = level.spawnglobals.activespawncontext;
  assert(isDefined(spawncontext), "<dev string:x24>");
  globals = level.spawnglobals;
  var_e15313771fc1715f = 0;
  spawnpoint.scriptdata = level.spawnglobals.spawnpointscriptdata[spawnpoint.index];
  assert(isDefined(spawnpoint.scriptdata), "<dev string:x8a>");

  foreach(factorref, factorstruct in globals.activescriptfactors) {
    factorscore = 0;

    if(isDefined(factorstruct.paramreflist)) {
      function_c48f93a6aae32755(factorref, factorstruct, spawncontext);
    }

    factorscore = [[factorstruct.func]](spawnpoint);
    assert(factorscore >= 0 && factorscore <= 100);
    var_e15313771fc1715f += factorscore * factorstruct.weight;
  }

  return var_e15313771fc1715f;
}

function codecallbackhandler_spawnpointcritscore(spawnpoint, team) {
  if(getdvarint(@ "hash_88da8d1aa9e42678") > 0) {
    return "<dev string:xe5>";
  }

  bucket = spawnscoring::criticalfactors_callback(spawnpoint);
  return bucket;
}

function getspawnpointlegacy(spawningplayer, spawnteam, spawnpointset, fallbackspawnset, var_ed0d6f49dd46c38, spawnparams) {
  if(!isDefined(var_ed0d6f49dd46c38)) {
    if(isDefined(level.spawnglobals.var_5be365d5caafbeb)) {
      var_ed0d6f49dd46c38 = level.spawnglobals.var_5be365d5caafbeb;
    } else {
      var_ed0d6f49dd46c38 = 3;
    }
  }

  if(getdvarint(@ "hash_f3b498670cb45729", 0) != 0) {
    if(!isDefined(level.var_30e0feb50e1b0588)) {
      level.var_30e0feb50e1b0588 = [];
    }
  }

  level.var_2410e501b00361cf = spawnpointset;
  level.var_7c9560dd3a04acc5 = fallbackspawnset;

  spawncontext = createspawnquerycontext(spawningplayer, spawnteam, spawnparams);
  setactivespawnquerycontext(spawncontext);

  if(isDefined(spawnpointset)) {
    assert(getspawnsetsize(spawnpointset) > 0, "<dev string:xe9>");
    activatespawnset(spawnpointset, 1);
  }

  if(game_utility::getgametype() != "<dev string:x14e>" && game_utility::getgametype() != "<dev string:x151>" && game_utility::getgametype() != "<dev string:x156>" && game_utility::getgametype() != "<dev string:x15b>") {
    dev_mp::function_2a6e7065cb530979(spawnpointset, fallbackspawnset);
  }

  bestspawnpoint = function_a3a991d1b74830a3();
  bestspawnpoint.usingfallback = 0;
  usingfallback = bestspawnpoint.usingfallback;
  var_6fc14c7ec504a5fa = bestspawnpoint.threatsight;
  var_c1016ce60f09ff8f = bestspawnpoint.damagemod;

  if(getdvarint(@ "hash_6a75d12a6ac65fb3", 0) == 1 || level.var_8665192e2fd82da7) {
    fallbackspawnset = undefined;
  }

  if(isDefined(fallbackspawnset) && getspawnsetsize(fallbackspawnset) > 0 && bestspawnpoint.bucket >= 2) {
    activatespawnset(fallbackspawnset, 1);

    if(game_utility::getgametype() != "<dev string:x14e>" && game_utility::getgametype() != "<dev string:x151>" && game_utility::getgametype() != "<dev string:x156>") {
      dev_mp::function_2a6e7065cb530979(spawnpointset, fallbackspawnset, 1);
    }

    var_c057676983e19009 = function_a3a991d1b74830a3();

    if(isDefined(var_c057676983e19009) && (var_c057676983e19009.bucket < bestspawnpoint.bucket || var_c057676983e19009.totalscore > bestspawnpoint.totalscore)) {
      bestspawnpoint = var_c057676983e19009;
      bestspawnpoint.usingfallback = 1;
      usingfallback = bestspawnpoint.usingfallback;
      var_6fc14c7ec504a5fa = bestspawnpoint.threatsight;
      var_c1016ce60f09ff8f = bestspawnpoint.damagemod;
    }
  }

  if(level.forcebuddyspawn) {
    buddyspawnpoint = spawnscoring::findbuddyspawn();

    if(isDefined(buddyspawnpoint)) {
      if(getdvarint(@ "hash_f3b498670cb45729", 0) != 0) {
        if(!isDefined(level.var_30e0feb50e1b0588["<dev string:x15e>"])) {
          level.var_30e0feb50e1b0588["<dev string:x15e>"] = [];
        }

        level.var_30e0feb50e1b0588["<dev string:x15e>"][level.var_30e0feb50e1b0588["<dev string:x15e>"].size] = buddyspawnpoint;
      }

      buddyspawnpoint.bucket = 3;
      buddyspawnpoint.usingfallback = usingfallback;
      buddyspawnpoint.threatsight = var_6fc14c7ec504a5fa;
      buddyspawnpoint.damagemod = var_c1016ce60f09ff8f;
      return buddyspawnpoint;
    }
  }

  if(bestspawnpoint.bucket >= 2) {
    if(level.var_b4eaeaccc87e9719 && !spawningplayer.var_6005d04f01e534f) {
      spawningplayer.var_6005d04f01e534f = 1;
      previouslogic = level.spawnglobals.activespawnlogic;
      previouscrit = level.spawnglobals.var_6ab1187dade090be;
      safelogic = getDvar(@ "hash_c2e2232e83d7f64f", "AwayFromEnemies");
      safecrit = getDvar(@ "hash_f8b577d6d5572673", "Crit_Default");
      setactivespawnlogic(safelogic, safecrit);
      bestspawnpoint = getspawnpointlegacy(spawningplayer, spawnteam, spawnpointset, fallbackspawnset, var_ed0d6f49dd46c38, spawnparams);
      setactivespawnlogic(previouslogic, previouscrit);
      spawningplayer.var_6005d04f01e534f = undefined;
    }

    var_bf7772d0470cd1e1 = getdvarint(@ "hash_32e4dc28cdff8ad3", 0) != 1;

    if(var_ed0d6f49dd46c38 >= 3 && !var_bf7772d0470cd1e1) {
      buddyspawnpoint = spawnscoring::findbuddyspawn();

      if(isDefined(buddyspawnpoint)) {
        spawnscoring::logbadspawn("Using buddy spawn", spawningplayer);

        if(getdvarint(@ "hash_f3b498670cb45729", 0) != 0) {
          if(!isDefined(level.var_30e0feb50e1b0588["<dev string:x16f>"])) {
            level.var_30e0feb50e1b0588["<dev string:x16f>"] = [];
          }

          level.var_30e0feb50e1b0588["<dev string:x16f>"][level.var_30e0feb50e1b0588["<dev string:x16f>"].size] = buddyspawnpoint;
        }

        buddyspawnpoint.bucket = 3;
        buddyspawnpoint.usingfallback = usingfallback;
        buddyspawnpoint.threatsight = var_6fc14c7ec504a5fa;
        buddyspawnpoint.damagemod = var_c1016ce60f09ff8f;
        return buddyspawnpoint;
      }

      spawnscoring::logbadspawn("CANNOT BUDDY SPAWN! Using bad code spawn", spawningplayer);
    }
  }

  if(bestspawnpoint.bucket > 2 && var_ed0d6f49dd46c38 >= 4) {
    if(bestspawnpoint.bucket == 5) {
      bestspawnpoint = undefined;
    }

    if(!isDefined(bestspawnpoint)) {
      spawnpointlist = getteamspawnpoints(spawningplayer.team);
      bestspawnpoint = getspawnpoint_random(spawnpointlist);
    }

    if(!isDefined(bestspawnpoint)) {
      bestspawnpoint = getrandomspawnpointfromactivesets();
    }

    if(isDefined(bestspawnpoint)) {
      bestspawnpoint.bucket = 4;
    }
  }

  if(bestspawnpoint.bucket > var_ed0d6f49dd46c38) {
    if(getdvarint(@ "hash_f3b498670cb45729", 0) != 0) {
      if(!isDefined(level.var_30e0feb50e1b0588["<dev string:x182>"])) {
        level.var_30e0feb50e1b0588["<dev string:x182>"] = 0;
      }

      level.var_30e0feb50e1b0588["<dev string:x182>"]++;
    }
  }

  if(getdvarint(@ "hash_f3b498670cb45729", 0) != 0) {
    if(!isDefined(level.var_30e0feb50e1b0588[bestspawnpoint.bucket])) {
      level.var_30e0feb50e1b0588[bestspawnpoint.bucket] = [];
    }

    level.var_30e0feb50e1b0588[bestspawnpoint.bucket][level.var_30e0feb50e1b0588[bestspawnpoint.bucket].size] = bestspawnpoint;
  }

  if(!level.disablespawncamera && !spawningplayer.skipspawncamera && bestspawnpoint.bucket >= 2 && bestspawnpoint.threatsight < 300) {
    spawningplayer.shouldgetnewspawnpoint = 1;
  }

  return bestspawnpoint;
}

function function_594ec8d66cb573fe(fallbackgroup, var_cd93d73b0412225, team) {
  if(getdvarint(@ "hash_6a75d12a6ac65fb3", 0) == 1) {
    return false;
  }

  if(level.var_8665192e2fd82da7) {
    return false;
  }

  if(getdvarint(@ "hash_d2ee2a3c22b44c85", 0) == 1) {
    var_88273e7ec0a89ec0 = 0;
  }

  if(!isDefined(var_88273e7ec0a89ec0)) {
    var_88273e7ec0a89ec0 = var_cd93d73b0412225 < 2;
  }

  if(var_88273e7ec0a89ec0) {
    return false;
  }

  if(!isDefined(fallbackgroup)) {
    return false;
  }

  if(!isDefined(level.spawnglobals.var_d8bc3bc1a5ce89b3[fallbackgroup]) || level.spawnglobals.var_d8bc3bc1a5ce89b3[fallbackgroup].size == 0) {
    return false;
  }

  sets = function_819c83127ab6e0f7(fallbackgroup, team);

  if(sets.size == 0) {
    return false;
  }

  return true;
}

function function_4c2cc472e45fba28(spawnpoint) {
  return {
    #damagemod: spawnpoint.damagemod, #threatsight: spawnpoint.threatsight, #usingfallback: spawnpoint.usingfallback
  };
}

function function_3cf76fbe03858a59(spawnpoint, data) {
  spawnpoint.usingfallback = data.usingfallback;
  spawnpoint.threatsight = data.threatsight;
  spawnpoint.damagemod = data.damagemod;
}

function function_11b5562082e3b940(spawningplayer) {
  if(!isbot(spawningplayer)) {
    return;
  }

  while(function_df8a82467f5c73da()) {
    wait 0.05;
  }
}

function getspawnpoint(spawningplayer, spawnteam, var_70894489aa5adaf2 = #"primary", var_d7c13a9b07f7ca30 = #"fallback", var_ed0d6f49dd46c38 = 3, spawnparams, var_6ecc302919d41fe2) {
  if(getdvarint(@ "hash_f3b498670cb45729", 0) != 0) {
    if(!isDefined(level.var_30e0feb50e1b0588)) {
      level.var_30e0feb50e1b0588 = [];
    }
  }

  spawncontext = createspawnquerycontext(spawningplayer, spawnteam, spawnparams);
  setactivespawnquerycontext(spawncontext);

  if(getdvarint(@ "hash_32e4dc28cdff8ad3", 0) == 1) {
    if(var_ed0d6f49dd46c38 == 3) {
      var_ed0d6f49dd46c38 = 2;
    }
  }

  bestspawnpoint = getspawnpointfromcode(var_70894489aa5adaf2, spawnteam, var_6ecc302919d41fe2);
  bestspawnpoint.usingfallback = 0;
  logstring("getSpawnpointFromCode: " + self.name + " [" + spawnteam + "] - " + var_70894489aa5adaf2 + " - " + bestspawnpoint.origin);
  saveddata = function_4c2cc472e45fba28(bestspawnpoint);

  if(function_594ec8d66cb573fe(var_d7c13a9b07f7ca30, bestspawnpoint.bucket, spawnteam)) {
    var_c057676983e19009 = getspawnpointfromcode(var_d7c13a9b07f7ca30, spawnteam, var_6ecc302919d41fe2);

    if(isDefined(var_c057676983e19009) && (var_c057676983e19009.bucket < bestspawnpoint.bucket || var_c057676983e19009.totalscore > bestspawnpoint.totalscore)) {
      bestspawnpoint = var_c057676983e19009;
      bestspawnpoint.usingfallback = 1;
      saveddata = function_4c2cc472e45fba28(bestspawnpoint);
    }
  }

  if(level.forcebuddyspawn) {
    buddyspawnpoint = spawnscoring::findbuddyspawn();

    if(isDefined(buddyspawnpoint)) {
      if(isDefined(level.var_30e0feb50e1b0588)) {
        if(!isDefined(level.var_30e0feb50e1b0588["<dev string:x15e>"])) {
          level.var_30e0feb50e1b0588["<dev string:x15e>"] = [];
        }

        level.var_30e0feb50e1b0588["<dev string:x15e>"][level.var_30e0feb50e1b0588["<dev string:x15e>"].size] = buddyspawnpoint;
      }

      buddyspawnpoint.bucket = 3;
      function_3cf76fbe03858a59(buddyspawnpoint, saveddata);
      return buddyspawnpoint;
    }
  }

  if(bestspawnpoint.bucket > var_ed0d6f49dd46c38) {
    if(isDefined(level.var_30e0feb50e1b0588)) {
      if(!isDefined(level.var_30e0feb50e1b0588["<dev string:x182>"])) {
        level.var_30e0feb50e1b0588["<dev string:x182>"] = 0;
      }

      level.var_30e0feb50e1b0588["<dev string:x182>"]++;
    }

    return;
  }

  if(isDefined(level.var_30e0feb50e1b0588)) {
    if(!isDefined(level.var_30e0feb50e1b0588[bestspawnpoint.bucket])) {
      level.var_30e0feb50e1b0588[bestspawnpoint.bucket] = [];
    }

    level.var_30e0feb50e1b0588[bestspawnpoint.bucket][level.var_30e0feb50e1b0588[bestspawnpoint.bucket].size] = bestspawnpoint;
  }

  if(!level.disablespawncamera && !spawningplayer.skipspawncamera && bestspawnpoint.bucket >= 2 && bestspawnpoint.threatsight < 300) {
    spawningplayer.shouldgetnewspawnpoint = 1;
  }

  function_62383ba20d04cbd4(bestspawnpoint.set);
  return bestspawnpoint;
}

function createspawnquerycontext(spawningplayer, team, factorparams) {
  spawncontext = spawnStruct();
  spawncontext.player = spawningplayer;
  spawncontext.team = team;
  spawncontext.time = gettime();
  spawncontext.factorparams = factorparams;

  if(level.teambased) {
    spawncontext.enemyteam = team_utility::getotherteam(team);
  } else {
    spawncontext.enemyteam = "none";
  }

  return spawncontext;
}

function setactivespawnquerycontext(spawncontext) {
  level.spawnglobals.activespawncontext = spawncontext;
}

function getactivespawnquerycontext() {
  return level.spawnglobals.activespawncontext;
}

function clearactivespawnquerycontext() {
  level.spawnglobals.activespawncontext = undefined;
}

function trackhostmigrationend() {
  while(true) {
    self waittill(#"host_migration_end");
    deactivateallspawnsets();
  }
}

function registercodefactors(factorweights) {
  scriptfactors = 0;
  assert(level.spawnglobals.var_38c36eed84b18b8c.factorslist.size > 0);

  foreach(struct in factorweights) {
    scriptfactors |= !registerspawnfactor(struct.factor, struct.weight);
  }

  if(scriptfactors) {
    registerspawnfactor("script", 1);
  }
}

function function_f2d3cfcf6c9b4d32(enabledfactors) {
  scriptfactors = 0;

  foreach(factor in enabledfactors) {
    scriptfactors |= !function_e35439474cf2da8c(factor.factor);
  }

  if(scriptfactors) {
    function_e35439474cf2da8c("scriptCriticalFactor", 1);
  }
}

function isactivespawnlogic(logictype) {
  if(!isDefined(level.spawnglobals.activespawnlogic)) {
    return false;
  }

  return level.spawnglobals.activespawnlogic == logictype;
}

function setactivespawnlogic(logictype, criticalfactortype, var_6930483fae7e4ddc) {
  if(!var_6930483fae7e4ddc) {
    logicoverride = dvars::function_a0cb357a2cd424f8("spawnlogic_override");

    if(logicoverride) {
      logictype = logicoverride;
    }
  }

  level.var_928c2190737b7981 = "<dev string:x19a>";

  foreach(set in level.spawnglobals.var_2b0b64c366ce7617) {
    level.var_928c2190737b7981 += "<dev string:x19b>" + getxhashsourcename(set.alias) + "<dev string:x19e>" + getxhashsourcename(set.factorbundle ?? "<dev string:x1ae>") + "<dev string:x1b8>" + getxhashsourcename(set.criticalbundle ?? "<dev string:x1ae>") + "<dev string:x1cd>";
  }

  level.var_928c2190737b7981 += "<dev string:x1d0>" + getxhashsourcename(logictype) + "<dev string:x1e5>" + (var_6930483fae7e4ddc ?? "<dev string:x1ae>") + "<dev string:x1cd>";
  level.var_928c2190737b7981 += "<dev string:x1f7>" + istrue(level.teambased) + "<dev string:x204>";
  function_eb72a925277d70fc(level.var_928c2190737b7981);

  globals = level.spawnglobals;
  globals.logicvariantid = 0;
  globals.activespawnlogic = logictype;
  globals.activescriptfactors = [];
  assert(isDefined(globals.var_36ca9474e23f6ef[logictype]), "<dev string:x206>");
  assert(isDefined(globals.var_36ca9474e23f6ef[logictype].criticalfactors), "<dev string:x26c>");
  assert(isDefined(globals.var_36ca9474e23f6ef[logictype].criticalfactors.factors), "<dev string:x2c2>");

  foreach(factor in globals.var_36ca9474e23f6ef[logictype].spawnfactors.factors) {
    factorref = factor.factor;

    if(spawnfactor::isfactorregistered(factorref) && spawnfactor::isfactorscriptonly(factorref)) {
      factorstruct = spawnStruct();
      factorstruct.func = spawnfactor::getfactorfunction(factorref);
      factorstruct.paramreflist = spawnfactor::getfactorparamreflist(factorref);
      factorstruct.weight = factor.weight;
      globals.activescriptfactors[factorref] = factorstruct;
    }
  }

  function_81b07c1b6f550d9a();
  registercodefactors(globals.var_36ca9474e23f6ef[logictype].spawnfactors.factors);
  function_f2d3cfcf6c9b4d32(globals.var_36ca9474e23f6ef[logictype].criticalfactors.factors);

  if(function_3f1996e36fc3c35a("respectFrontline")) {
    frontlineinfo = spawnfactor::getglobalfrontlineinfo();

    if(isDefined(frontlineinfo) && isDefined(frontlineinfo.anchordir) && isDefined(frontlineinfo.primaryanchorpos)) {
      enablefrontlinecriticalfactor(frontlineinfo.primaryanchorpos, frontlineinfo.anchordir);
    } else {
      enablefrontlinecriticalfactor();
    }
  }

  if(level.teambased) {
    registerspawnteamsmode(1);
    return;
  }

  registerspawnteamsmode(0);
}

function function_216f3ed38759cb95(spawnkey, overridekey) {
  if(!isDefined(overridekey)) {
    return false;
  }

  if(overridekey == "") {
    return false;
  }

  if(spawnkey == overridekey) {
    return false;
  }

  return true;
}

function loadspawnlogicweights() {
  assert(!isDefined(level.spawnglobals.spawnfactorweights), "<dev string:x318>");
  level.spawnglobals.spawnfactorweights = [];
  level.spawnglobals.var_36ca9474e23f6ef = [];

  level.spawnglobals.var_2b0b64c366ce7617 = [];

  if(isDefined(level.spawnglobals.var_38c36eed84b18b8c.factorslist)) {
    foreach(index, set in level.spawnglobals.var_38c36eed84b18b8c.factorslist) {
      validset = 1;

      if(isDefined(set.alias)) {
        alias = getxhash(set.alias);
      } else {
        assertmsg("<dev string:x349>" + index);
        validset &= 0;
      }

      setstruct = spawnStruct();

      if(isDefined(set.factorbundle) && set.factorbundle != % "") {
        setstruct.spawnfactors = getscriptbundle(set.factorbundle);
      } else {
        assertmsg("<dev string:x383>" + index);
        validset &= 0;
      }

      if(isDefined(set.criticalbundle) && set.criticalbundle != % "") {
        setstruct.criticalfactors = getscriptbundle(set.criticalbundle);

        if(!isDefined(setstruct.criticalfactors.factors)) {
          setstruct.criticalfactors.factors = [];
        }
      } else {
        assertmsg("<dev string:x3bd>" + index);
        validset &= 0;
      }

      if(validset) {
        level.spawnglobals.var_36ca9474e23f6ef[alias] = setstruct;

        level.spawnglobals.var_2b0b64c366ce7617[alias] = set;
      }
    }
  }

  if(level.spawnglobals.var_3803e1c188a1da2c.var_db61b2d867472ad7.size > 0) {
    foreach(override in level.spawnglobals.var_3803e1c188a1da2c.var_db61b2d867472ad7) {
      if(function_216f3ed38759cb95(level.spawnglobals.var_38c36eed84b18b8c.factorkey, override.gametypefactorkey)) {
        continue;
      }

      assert(isDefined(override.alias), "<dev string:x3f8>");
      assert(isDefined(override.factorbundle), "<dev string:x438>");
      assert(isDefined(override.criticalbundle), "<dev string:x494>");
      alias = getxhash(override.alias);

      if(isDefined(level.spawnglobals.var_36ca9474e23f6ef[alias])) {
        if(isDefined(override.factorbundle) && override.factorbundle != % "") {
          level.spawnglobals.var_36ca9474e23f6ef[alias].spawnfactors = getscriptbundle("playerspawnfactorset:" + override.factorbundle);
        } else {
          assertmsg("<dev string:x4f8>" + override.alias);
        }

        if(isDefined(override.criticalbundle) && override.criticalbundle != % "") {
          level.spawnglobals.var_36ca9474e23f6ef[alias].criticalfactors = getscriptbundle("playerspawncriticalfactorset:" + override.criticalbundle);
        } else {
          assertmsg("<dev string:x52c>" + override.alias);
        }

        level.spawnglobals.var_2b0b64c366ce7617[alias] = override;

        break;
      }
    }
  }
}

function scorespawnpoint(spawnpoint) {
  assert(isDefined(level.spawnglobals.activespawnlogic), "<dev string:x563>");

  foreach(factor, weight in level.spawnglobals.var_36ca9474e23f6ef[level.spawnglobals.activespawnlogic].spawnfactors.factors) {
    spawnfactor::calculatefactorscore(spawnpoint, factor, weight);
  }

  debugdvar = getdvarint(@ "hash_6e7192ebd1ebfe8", -1);

  if(debugdvar == spawnpoint.index || debugdvar == -2) {
    function_cd893c2c3b3ff12c(spawnpoint);
  }
}

function isfactorinuse(factorname) {
  return isDefined(level.spawnglobals.var_36ca9474e23f6ef[level.spawnglobals.activespawnlogic].spawnfactors.factors[factorname]);
}

function function_3f1996e36fc3c35a(factorname) {
  foreach(factor in level.spawnglobals.var_36ca9474e23f6ef[level.spawnglobals.activespawnlogic].criticalfactors.factors) {
    if(factor.factor == factorname) {
      return true;
    }
  }

  return false;
}

function getstartspawnpoints() {
  return level.startspawnpoints;
}

function registerstartspawnpoints(spawnpoints) {
  if(!isDefined(level.startspawnpoints)) {
    level.startspawnpoints = [];
  }

  foreach(spawnpoint in spawnpoints) {
    spawnpoint spawnpointinit();
    spawnpoint.selected = 0;
    spawnpoint.infront = 0;
    level.startspawnpoints[level.startspawnpoints.size] = spawnpoint;
  }

  if(level.teambased) {
    foreach(spawnpoint in spawnpoints) {
      spawnpoint.infront = 1;
      forwarddir = anglesToForward(spawnpoint.angles);

      foreach(adjacentspawn in spawnpoints) {
        if(spawnpoint == adjacentspawn) {
          continue;
        }

        var_d766cd076dde2432 = vectorNormalize(adjacentspawn.origin - spawnpoint.origin);
        var_eca495379e1611ae = vectordot(forwarddir, var_d766cd076dde2432);

        if(var_eca495379e1611ae > 0.86) {
          spawnpoint.infront = 0;
          break;
        }
      }
    }
  }
}

function function_12c285adb92d1805(spawnpoints, spawnpointname, allowempty) {
  if(!spawnpoints.size) {
    if(!allowempty) {
      assertmsg("<dev string:x5b3>" + spawnpointname + "<dev string:x5c0>");
    }

    return;
  }

  registerstartspawnpoints(spawnpoints);
}

function addstartspawnpoints(spawnpointname, allowempty, team) {
  spawnpointents = getspawnpointarray(spawnpointname);
  spawnpointents = function_d545a48ddcd8f2a7(spawnpointents);
  function_12c285adb92d1805(spawnpointents, spawnpointname, allowempty);
}

function addspawnpointslegacy(team, spawnpointname, issetoptional = 0, isfallback = 0) {
  newspawnpoints = getspawnpointarray(spawnpointname);

  if(!newspawnpoints.size) {
    assert(issetoptional, "<dev string:x5b3>" + spawnpointname + "<dev string:x5c0>");
    return;
  }

  function_256bea3c722e022(team, newspawnpoints, isfallback);
}

function addspawnpoints(var_70894489aa5adaf2, spawnset, var_e5b27e2b525cc92c, spawnpoints, var_5ee04e8fb4f68b18) {
  spawnpoints = function_d545a48ddcd8f2a7(spawnpoints);

  if(var_70894489aa5adaf2 == #"start") {
    registerstartspawnpoints(spawnpoints);
  } else {
    registerspawnpoints(spawnpoints);
  }

  registerspawnset(spawnset, spawnpoints, var_e5b27e2b525cc92c, var_5ee04e8fb4f68b18);
  activatespawnset(spawnset, 0);
  function_2e4fbfaa2e5bf603(var_70894489aa5adaf2, spawnset);
}

function function_9bd2654564d3372d(var_70894489aa5adaf2, spawnset, spawnpointname, var_e5b27e2b525cc92c, issetoptional = 0) {
  newspawnpoints = getspawnpointarray(spawnpointname);

  if(!newspawnpoints.size) {
    if(!isDefined(level.spawnglobals.var_d8bc3bc1a5ce89b3[var_70894489aa5adaf2])) {
      level.spawnglobals.var_d8bc3bc1a5ce89b3[var_70894489aa5adaf2] = [];
    }

    assert(issetoptional, "<dev string:x5b3>" + spawnpointname + "<dev string:x5c0>");
    return;
  }

  addspawnpoints(var_70894489aa5adaf2, spawnset, var_e5b27e2b525cc92c, newspawnpoints, spawnpointname);
}

function function_17e08e497a9b4136(var_70894489aa5adaf2, spawnset, spawnpointname, issetoptional = 0) {
  newspawnpoints = getspawnpointarray(spawnpointname);

  if(!newspawnpoints.size) {
    if(!isDefined(level.spawnglobals.var_d8bc3bc1a5ce89b3[var_70894489aa5adaf2])) {
      level.spawnglobals.var_d8bc3bc1a5ce89b3[var_70894489aa5adaf2] = [];
    }

    assert(issetoptional, "<dev string:x5b3>" + spawnpointname + "<dev string:x5c0>");
    return;
  }

  teams = [];
  teams[teams.size] = game["attackers"];
  teams[teams.size] = game["defenders"];
  addspawnpoints(var_70894489aa5adaf2, spawnset, teams, newspawnpoints, spawnpointname);
}

function function_3a25709674572ad6(var_70894489aa5adaf2, spawnset, spawnkey, spawnvalue, var_e5b27e2b525cc92c, issetoptional = 0, instanceid) {
  newspawnpoints = getspawnpointarray("mp_spawn_point", spawnkey, spawnvalue, instanceid);

  if(!newspawnpoints.size) {
    if(!isDefined(level.spawnglobals.var_d8bc3bc1a5ce89b3[var_70894489aa5adaf2])) {
      level.spawnglobals.var_d8bc3bc1a5ce89b3[var_70894489aa5adaf2] = [];
    }

    assert(issetoptional, "<dev string:x5b3>" + getspawnpointarraykey("<dev string:x5dd>", spawnkey, spawnvalue) + "<dev string:x5c0>");
    return;
  }

  addspawnpoints(var_70894489aa5adaf2, spawnset, var_e5b27e2b525cc92c, newspawnpoints, getspawnpointarraykey("mp_spawn_point", spawnkey, spawnvalue));
}

function function_67ed482196f59838(var_70894489aa5adaf2, spawnset, spawnkey, spawnvalue, issetoptional = 0, instanceid) {
  newspawnpoints = getspawnpointarray("mp_spawn_point", spawnkey, spawnvalue, instanceid);

  if(!newspawnpoints.size) {
    if(!isDefined(level.spawnglobals.var_d8bc3bc1a5ce89b3[var_70894489aa5adaf2])) {
      level.spawnglobals.var_d8bc3bc1a5ce89b3[var_70894489aa5adaf2] = [];
    }

    assert(issetoptional, "<dev string:x5b3>" + getspawnpointarraykey("<dev string:x5dd>", spawnkey, spawnvalue) + "<dev string:x5c0>");
    return;
  }

  teams = [];

  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    teams = namespace_21da256f336c698f::function_d0272ccf0c914931(instanceid);
  } else {
    teams[teams.size] = game["attackers"];
    teams[teams.size] = game["defenders"];
  }

  addspawnpoints(var_70894489aa5adaf2, spawnset, teams, newspawnpoints, getspawnpointarraykey("mp_spawn_point", spawnkey, spawnvalue));
}

function function_1a2e309f5ceed01c(var_70894489aa5adaf2, spawnset, subsetarray, spawnkey, spawnvalue, var_5634c94dd4fa6836, var_e5b27e2b525cc92c, var_3e73768bba962271 = 0, instanceid) {
  spawnpointsets = spawnutils::function_2e4d707ad64f0c63(spawnkey, spawnvalue, var_5634c94dd4fa6836, spawnset, subsetarray, instanceid);
  mainset = spawnpointsets[spawnset];
  assert(mainset.points.size > 0 || var_3e73768bba962271, "<dev string:x5b3>" + getspawnpointarraykey("<dev string:x5dd>", spawnkey, spawnvalue, mainset.value) + "<dev string:x5c0>");

  foreach(set in spawnpointsets) {
    addspawnpoints(var_70894489aa5adaf2, set.name, var_e5b27e2b525cc92c, set.points, getspawnpointarraykey("mp_spawn_point", spawnkey, spawnvalue, set.value));
  }
}

function function_7249b22d6697ea46(var_70894489aa5adaf2, spawnset, subsetarray, spawnkey, spawnvalue, var_5634c94dd4fa6836, var_3e73768bba962271 = 0) {
  teams = [];
  teams[teams.size] = game["attackers"];
  teams[teams.size] = game["defenders"];
  function_1a2e309f5ceed01c(var_70894489aa5adaf2, spawnset, subsetarray, spawnkey, spawnvalue, var_5634c94dd4fa6836, teams, var_3e73768bba962271);
}

function registerspawnpoints(newspawnpoints) {
  if(!isDefined(level.spawnpoints)) {
    level.spawnpoints = [];
  }

  foreach(spawnpoint in newspawnpoints) {
    if(checkmodifiedspawnpoint(spawnpoint)) {
      continue;
    }

    if(!isDefined(spawnpoint.inited)) {
      spawnpoint spawnpointinit();
      level.spawnpoints[level.spawnpoints.size] = spawnpoint;
    }
  }
}

function function_256bea3c722e022(team, newspawnpoints, isfallback) {
  registerspawnpoints(newspawnpoints);
}

function spawnpointinit() {
  if(!function_2a82d6b89c4ed459()) {
    return;
  }

  spawnpoint = self;
  spawnpoint.scriptdata = spawnStruct();
  level.spawnglobals.spawnpointscriptdata[spawnpoint.index] = spawnpoint.scriptdata;
  level.spawnmins = expandmins(level.spawnmins, spawnpoint.origin);
  level.spawnmaxs = expandmaxs(level.spawnmaxs, spawnpoint.origin);
  spawnpoint.forward = anglesToForward(spawnpoint.angles);
  spawnpoint.sighttracepoint = spawnpoint.origin + (0, 0, 50);
  spawnpoint.lastspawntime = gettime();
  spawnpoint.outside = 1;
  spawnpoint.inited = 1;
  spawnpoint.alternates = [];
  spawnpoint.lastscore = [];
  tracecontents = physics_createcontents(["physicscontents_missileclip", "physicscontents_clipshot"]);
  hits = physics_raycast(spawnpoint.sighttracepoint, spawnpoint.sighttracepoint + (0, 0, 1024), tracecontents, [], 0, "physicsquery_any");

  if(hits > 0) {
    startpoint = spawnpoint.sighttracepoint + spawnpoint.forward * 100;
    hits = physics_raycast(startpoint, spawnpoint.sighttracepoint + (0, 0, 1024), tracecontents, [], 0, "physicsquery_any");

    if(hits > 0) {
      spawnpoint.outside = 0;
    }
  }

  if(shoulduseprecomputedlos() || generatinglosdata()) {
    spawnpoint.radiuspathnodes = getradiuspathsighttestnodes(spawnpoint.origin);

    if(spawnpoint.radiuspathnodes.size <= 0) {
      println("<dev string:x5ec>" + spawnpoint.index + "<dev string:x5fd>");
    }
  }

  spawnpoint.lanemask = 0;
  spawnpoint.lanes = [];

  foreach(lanetrigger in level.spawnglobals.lanetriggers) {
    if(ispointinvolume(spawnpoint.origin, lanetrigger)) {
      spawnpoint.lanemask |= lanetrigger.indexflag;
      spawnpoint.lanes[spawnpoint.lanes.size] = lanetrigger.index;
    }
  }

  initspawnpointvalues(spawnpoint);
  loginitialspawnposition(spawnpoint);
}

function getspawnpointarraykey(classname, key, value, subvalue) {
  arraykey = classname;

  if(isDefined(key) && isDefined(value)) {
    keyname = getxhashhexname(key);

    keyname = getxhashsourcename(key);

    arraykey = arraykey + "." + keyname + "." + value;

    if(isDefined(subvalue) && value != subvalue) {
      arraykey = arraykey + "." + subvalue;
    }
  }

  return arraykey;
}

function function_1c46bb1cf817b81c(key, function) {
  assert(!isDefined(level.var_4ffa69c3c30b83d6[key]));
  level.var_4ffa69c3c30b83d6[key] = function;
}

function function_3dc341ab10909147(key) {
  assert(isDefined(level.var_4ffa69c3c30b83d6[key]));
  level.var_4ffa69c3c30b83d6[key] = undefined;
}

function function_490144d954026e9f(params) {
  returnarray = [];

  if(isDefined(game_utility::getlocaleid())) {
    targetnoteworthy = level.localeid;

    foreach(spawnpoint in params.spawnpointlist) {
      if(checkmodifiedspawnpoint(spawnpoint)) {
        continue;
      }

      if(spawnpoint.script_noteworthy == targetnoteworthy) {
        returnarray[returnarray.size] = spawnpoint;
      }
    }

    if(returnarray.size == 0) {
      returnarray = params.spawnpointlist;
    }
  } else {
    foreach(spawnpoint in params.spawnpointlist) {
      if(checkmodifiedspawnpoint(spawnpoint)) {
        continue;
      }

      if(isDefined(spawnpoint.script_noteworthy)) {
        if(issubstr(spawnpoint.script_noteworthy, "locale")) {
          continue;
        }
      }

      returnarray[returnarray.size] = spawnpoint;
    }
  }

  return returnarray;
}

function getspawnpointarray(classname, key, value, instanceid) {
  if(!isDefined(level.var_c28a44c6d6f41080)) {
    level.var_c28a44c6d6f41080 = [];
  }

  subvalue = undefined;

  if(isDefined(instanceid)) {
    subvalue = "" + instanceid;
  }

  arraykey = getspawnpointarraykey(classname, key, value, subvalue);

  if(!isDefined(level.var_c28a44c6d6f41080[arraykey])) {
    var_7e33736b64343313 = [];

    if(isDefined(key) && isDefined(value)) {
      var_7e33736b64343313 = getspawnarray(classname, key, value);
    } else {
      var_7e33736b64343313 = getspawnarray(classname);
    }

    foreach(filterfunc in level.var_4ffa69c3c30b83d6) {
      params = spawnStruct();
      params.spawnpointlist = var_7e33736b64343313;
      params.instanceid = instanceid;
      var_7e33736b64343313 = [[filterfunc]](params);
    }

    level.var_c28a44c6d6f41080[arraykey] = var_7e33736b64343313;
  }

  return level.var_c28a44c6d6f41080[arraykey];
}

function function_491fcfcdc1232e11(key, value) {
  return getspawnpointarray("mp_spawn_point", key, value);
}

function function_a3a991d1b74830a3() {
  spawnpoint = self getspawnpointforplayer();
  dlog_recordevent("mp_spawn_event", ["score", spawnpoint.score, "threatsight", spawnpoint.threatsight, "totalscore", spawnpoint.totalscore, "spawnx", spawnpoint.origin[0], "spawny", spawnpoint.origin[1], "spawnz", spawnpoint.origin[2]]);
  spawnpoint.bucket = getspawnbucketfromstring(spawnpoint.score);
  spawnpoint.isbadspawn = spawnpoint.score == "bad";
  logcodefrontlineupdate(spawnpoint);
  return spawnpoint;
}

function getspawnpointfromcode(var_70894489aa5adaf2, team, var_6ecc302919d41fe2) {
  assert(isDefined(var_70894489aa5adaf2), "<dev string:x643>");
  assert(isDefined(level.spawnglobals.var_d8bc3bc1a5ce89b3[var_70894489aa5adaf2]), "<dev string:x65e>" + getxhashsourcename(var_70894489aa5adaf2) + "<dev string:x680>");
  assert(isDefined(level.spawnglobals.var_d8bc3bc1a5ce89b3[var_70894489aa5adaf2]), "<dev string:x65e>" + getxhashsourcename(var_70894489aa5adaf2) + "<dev string:x699>");
  sets = function_819c83127ab6e0f7(var_70894489aa5adaf2, team);
  assert(sets.size, "<dev string:x6be>");
  var_b449d56d0c78346d = 0;

  if(level.gamemodebundle.var_4081bd04863905a3) {
    var_b449d56d0c78346d = function_ca32b72fcc4a4c71(team);
  }

  spawnpoint = self getspawnpointforplayer(sets, var_6ecc302919d41fe2, 1, var_b449d56d0c78346d);

  if(isDefined(spawnpoint)) {
    spawnpoint.bucket = getspawnbucketfromstring(spawnpoint.score);
    spawnpoint.isbadspawn = spawnpoint.score == "bad";
  } else {
    spawnpoint = spawnStruct();
    spawnpoint.bucket = 5;
    spawnpoint.isbadspawn = 1;
    assertmsg("<dev string:x6e1>");
  }

  spawnpoint.group = var_70894489aa5adaf2;

  if(level.gamemodebundle.var_4081bd04863905a3) {
    function_14228e8bd5ae3445(team, spawnpoint, var_b449d56d0c78346d);
  }

  dlog_recordevent("mp_spawn_event", ["score", spawnpoint.score, "threatsight", spawnpoint.threatsight, "totalscore", spawnpoint.totalscore, "spawnx", spawnpoint.origin[0], "spawny", spawnpoint.origin[1], "spawnz", spawnpoint.origin[2]]);
  logcodefrontlineupdate(spawnpoint);
  return spawnpoint;
}

function function_ca32b72fcc4a4c71(team) {
  currenttime = gettime();

  if(level.var_8c94250bd1cbae6c[team] != 0) {
    var_bf4297a4891bd2 = 0;
    var_bef628a89788338a = 0;

    if(level.var_8c94250bd1cbae6c[team] + level.gamemodebundle.var_9af5c6bf22e966c5 * 1000 < currenttime) {
      var_bf4297a4891bd2 = 1;
    }

    if(level.gamemodebundle.var_bc6c4dc78f01a40f > 0) {
      foreach(data in level.var_35cef18e33b9edf4[team]) {
        if(data.time + level.gamemodebundle.var_9af5c6bf22e966c5 < currenttime) {
          level.var_35cef18e33b9edf4[team] = arrayremove(level.var_35cef18e33b9edf4[team], data);
        }
      }

      if(level.gamemodebundle.var_bc6c4dc78f01a40f < level.var_35cef18e33b9edf4[team].size) {
        var_bef628a89788338a = 1;
      }
    } else {
      var_bef628a89788338a = 1;
    }

    if(var_bf4297a4891bd2 || var_bef628a89788338a) {
      level.var_8c94250bd1cbae6c[team] = 0;
      level.var_35cef18e33b9edf4[team] = [];
      return 0;
    } else {
      return 1;
    }
  }

  foreach(data in level.var_4efecab6801e8045[team]) {
    if(data.time + level.gamemodebundle.var_6a7aa10b70bdb653 * 1000 < currenttime) {
      level.var_4efecab6801e8045[team] = arrayremove(level.var_4efecab6801e8045[team], data);
    }
  }

  if(level.var_4efecab6801e8045[team].size < level.gamemodebundle.var_ce34bc5b30eb6769) {
    return 0;
  }

  level.var_8c94250bd1cbae6c[team] = currenttime;
  return 1;
}

function function_14228e8bd5ae3445(team, spawnpoint, var_b449d56d0c78346d) {
  data = spawnStruct();
  data.time = gettime();
  data.spawnpoint = spawnpoint;

  if(var_b449d56d0c78346d) {
    level.var_35cef18e33b9edf4[team][level.var_35cef18e33b9edf4[team].size] = data;
    return;
  }

  if(spawnpoint.bucket > 0) {
    level.var_4efecab6801e8045[team][level.var_4efecab6801e8045[team].size] = data;
  }
}

function logcodefrontlineupdate(spawnpoint) {
  if(matchrecording::matchrecording_isenabled()) {
    if(spawnpoint.frontlineenabled) {
      var_75973a7e1305a6d0 = self.team == "allies" ? spawnpoint.frontlineused : 1;
      var_5afe2af1336c39cb = self.team == "axis" ? spawnpoint.frontlineused : 1;
      frontlinedir = rotatevector(spawnpoint.frontlinedir, (0, 90, 0));
      spawnfactor::logfrontlinetomatchrecording(spawnpoint.frontlinepos, frontlinedir, var_75973a7e1305a6d0, var_5afe2af1336c39cb);
    }
  }
}

function getspawnpoint_random(spawnpoints) {
  if(!isDefined(spawnpoints)) {
    return;
  }

  randomspawnpoint = undefined;
  spawnpoints = spawnscoring::checkdynamicspawns(spawnpoints);
  spawnpoints = arrayrandomize(spawnpoints);

  foreach(spawnpoint in spawnpoints) {
    randomspawnpoint = spawnpoint;

    if(canspawn(randomspawnpoint.origin) && !positionwouldtelefrag(randomspawnpoint.origin)) {
      break;
    }
  }

  return randomspawnpoint;
}

function getspawnpoint_startspawn(spawnpoints, onlyunselected) {
  if(!isDefined(spawnpoints)) {
    return;
  }

  bestspawn = undefined;
  spawnpoints = spawnscoring::checkdynamicspawns(spawnpoints);

  foreach(spawnpoint in spawnpoints) {
    if(!isDefined(spawnpoint.selected)) {
      continue;
    }

    if(spawnpoint.selected) {
      continue;
    }

    if(spawnpoint.infront) {
      bestspawn = spawnpoint;
      break;
    }

    bestspawn = spawnpoint;
  }

  if(!isDefined(bestspawn)) {
    if(onlyunselected) {
      return;
    }

    bestspawn = getspawnpoint_random(spawnpoints);
  }

  if(isDefined(bestspawn)) {
    bestspawn.selected = 1;
  }

  return bestspawn;
}

function trackcarepackages() {
  while(true) {
    level.carepackages = getEntArray("care_package", #targetname);
    wait 0.05;
  }
}

function getteamspawnpoints(team) {
  return level.teamspawnpoints[team];
}

function ispathdataavailable() {
  if(!isDefined(level.pathdataavailable)) {
    level.pathdataavailable = getnodecount() > 150;
  }

  return level.pathdataavailable;
}

function spawnpointupdate() {
  while(!isDefined(level.spawnpoints) || level.spawnpoints.size == 0) {
    waitframe();
  }

  setdevdvarifuninitialized(@ "scr_forcebuddyspawn", "<dev string:x703>");

  var_19b430ab5de8f6a0 = generatinglosdata();

  if(shoulduseprecomputedlos() || var_19b430ab5de8f6a0) {
    if(var_19b430ab5de8f6a0) {
      wait 1;
      allentities = getEntArray();

      foreach(entity in allentities) {
        if(entity.classname == "script_brushmodel" && entity.spawnflags & 1) {
          entity connectpaths();
        }

        if(entity.targetname == "dynamic_door") {
          entity delete();
        }
      }

      waitframe();
    }

    spawnpointnodes = [];

    if(level.spawnpoints.size == 0) {
      utility::error("Spawn System Failure. No Spawnpoints found.");
    }

    for(index = 0; index < level.spawnpoints.size; index++) {
      for(innerindex = 0; innerindex < level.spawnpoints[index].radiuspathnodes.size; innerindex++) {
        spawnpointnodes[spawnpointnodes.size] = level.spawnpoints[index].radiuspathnodes[innerindex];
      }
    }

    cachespawnpathnodesincode(spawnpointnodes);
  }

  while(true) {
    level.forcebuddyspawn = getdvarint(@ "scr_forcebuddyspawn") > 0;
    wait 0.25;
  }
}

function getactiveplayerlist() {
  activeplayerlist = [];

  foreach(character in level.characters) {
    if(!player::isreallyalive(character)) {
      continue;
    }

    if(isPlayer(character)) {
      if(character.sessionstate != "playing") {
        continue;
      }

      if(!character val::get("player_for_spawn_logic")) {
        continue;
      }
    }

    character.spawnlogicteam = getspawnteam(character);

    if(character.spawnlogicteam == "spectator") {
      continue;
    }

    if(isagent(character) && character.agent_type == "seeker") {
      continue;
    }

    spawnlogictraceheight = getplayertraceheight(character);
    spawntracelocation = character getEye();
    spawntracelocation = (spawntracelocation[0], spawntracelocation[1], character.origin[2] + spawnlogictraceheight);
    character.spawnlogictraceheight = spawnlogictraceheight;
    character.spawntracelocation = spawntracelocation;
    activeplayerlist[activeplayerlist.size] = character;
  }

  return activeplayerlist;
}

function addspawnviewer(entity) {
  entity registerentityspawnviewer();
}

function removespawnviewer(entity) {
  entity clearentityspawnviewer();
}

function addspawninfluencer(influencerkey, pos, friendlyteam, playerowner, linkedent) {
  return influencer_add(influencerkey, pos, friendlyteam, playerowner, linkedent);
}

function removespawninfluencer(handle) {
  influencepoint_remove(handle);
}

function isspawninfluenceractive(handle) {
  return influencepoint_isscripthandlevalid(handle);
}

function influencersetspawnpointlist(handle, list) {
  assert(influencepoint_isscripthandlevalid(handle), "<dev string:x705>");
  list_index = function_d60214213fe813d(list);
  function_e9bd662010f07db5(handle.codehandle, list_index);
}

function function_a3e71060b354fb9a() {
  if(!isDefined(level.gametypebundle)) {
    return;
  }

  overridekey = getdvarxhash(@ "hash_2f882adea032ff0a");

  if(overridekey != "") {
    foreach(override in level.gametypebundle.var_265f89e5332d34a6) {
      if(override.overridekey == overridekey) {
        assert(isDefined(override.playerspawn.spawnpointkey));
        return override.playerspawn;
      }
    }
  }

  return level.gametypebundle.var_13262a698a5f782f;
}

function function_4f02acec507ea1a2() {
  if(!isDefined(level.mapinfobundle)) {
    return;
  }

  overridekey = getdvarxhash(@ "hash_2f882adea032ff0a");

  if(overridekey != "") {
    foreach(override in level.mapinfobundle.var_d2f73c6fffbd769b) {
      if(override.overridekey == overridekey) {
        return override.playerspawn;
      }
    }
  }

  return level.mapinfobundle.playerspawn;
}

function function_3bd9c48b38d3ce4a() {
  var_67a40b794e9ff156 = getnodesfromvalues(["traversal_ttlosPortal"], #script_noteworthy);

  foreach(node in var_67a40b794e9ff156) {
    end_node = getnode(node.target, #targetname);

    if(isDefined(end_node)) {
      function_d33b223e7e865a7c(node.origin, end_node.origin);
    }
  }
}

function function_e3cd523550a2cccf() {
  if(!isDefined(level.spawnglobals.influencerdefs)) {
    level.spawnglobals.influencerdefs = [];
  }

  if(isDefined(level.spawnglobals.var_38c36eed84b18b8c.influencermaps)) {
    foreach(map in level.spawnglobals.var_38c36eed84b18b8c.influencermaps) {
      bundle = getscriptbundle(map.influencermap);
      assert(isDefined(bundle), "<dev string:x741>" + getxhashsourcename(map.influencermap));

      if(!isDefined(bundle.influencers) || bundle.influencers.size == 0) {
        continue;
      }

      foreach(influencer in bundle.influencers) {
        assert(!isDefined(level.spawnglobals.influencerdefs[influencer.key]), "<dev string:x75e>" + getxhashsourcename(influencer.key) + "<dev string:x770>" + getxhashsourcename(map.influencermap));
        level.spawnglobals.influencerdefs[influencer.key] = influencer.influencer;
      }
    }
  }

  if(level.spawnglobals.var_3803e1c188a1da2c.spawninfluenceroverrides.size > 0) {
    overrides = arrayreverse(level.spawnglobals.var_3803e1c188a1da2c.spawninfluenceroverrides);

    foreach(override in overrides) {
      if(function_216f3ed38759cb95(level.spawnglobals.var_38c36eed84b18b8c.influencerkey, override.var_87434da9c8cd1062)) {
        continue;
      }

      assert(isDefined(override.influencermap), "<dev string:x78a>");
      bundle = getscriptbundle("playerspawninfluencermap:" + override.influencermap);
      assert(isDefined(bundle), "<dev string:x741>" + getxhashsourcename(override.influencermap));

      foreach(influencer in bundle.influencers) {
        level.spawnglobals.influencerdefs[influencer.key] = influencer.influencer;
      }
    }
  }
}

function function_2afb75ddc98a1485(key) {
  return isDefined(level.spawnglobals.influencerdefs[key]);
}

function influencer_add(key, pos, friendlyteam, playerowner, linkedent) {
  influencerdef = level.spawnglobals.influencerdefs[key];

  if(!isDefined(influencerdef)) {
    return;
  }

  codehandle = createspawninfluencer(influencerdef, pos, friendlyteam, playerowner);

  if(!isDefined(codehandle)) {
    return;
  }

  if(isDefined(linkedent)) {
    spawninfluencerlinkTo(codehandle, linkedent);
  }

  scripthandle = influencepoint_getnewscripthandle(codehandle);
  assert(influencepoint_isscripthandlevalid(scripthandle));
  return scripthandle;
}

function influencepoint_remove(scripthandle) {
  if(!isDefined(scripthandle)) {
    return;
  }

  assert(influencepoint_isscripthandlevalid(scripthandle), "<dev string:x7ea>");
  codehandle = influencepoint_getcodehandlefromscripthandle(scripthandle);
  destroyspawninfluencer(scripthandle.codehandle);
  influencepoint_invalidatescripthandlesforcodehandle(scripthandle.codehandle);
}

function influencepoint_getnewscripthandle(codehandle) {
  spawnglobals = level.spawnglobals;
  assert(codehandle < 65535);

  if(!isDefined(spawnglobals.influencenodealloccounts[codehandle])) {
    spawnglobals.influencenodealloccounts[codehandle] = 0;
  }

  influencepoint_invalidatescripthandlesforcodehandle(codehandle);
  alloccount = spawnglobals.influencenodealloccounts[codehandle];
  timeout = function_4b479f4d38096e95(codehandle);

  if(timeout) {
    timeout += gettime();
  }

  scripthandle = {
    #timeout: timeout, #codehandle: codehandle, #alloccount: alloccount
  };
  return scripthandle;
}

function influencepoint_invalidatescripthandlesforcodehandle(codehandle) {
  spawnglobals = level.spawnglobals;
  spawnglobals.influencenodealloccounts[codehandle]++;
  alloccount = spawnglobals.influencenodealloccounts[codehandle];

  if(alloccount >= 2147483647) {
    alloccount = 0;
    spawnglobals.influencenodealloccounts[codehandle] = 0;
  }
}

function influencepoint_getcodehandlefromscripthandle(scripthandle) {
  return scripthandle.codehandle;
}

function function_52ecc9ee237e12d0(scripthandle) {
  if(scripthandle.timeout) {
    if(scripthandle.timeout < gettime()) {
      return true;
    }
  }

  return false;
}

function influencepoint_isscripthandlevalid(scripthandle) {
  if(function_52ecc9ee237e12d0(scripthandle)) {
    return false;
  }

  alloccount = level.spawnglobals.influencenodealloccounts[scripthandle.codehandle];
  return scripthandle.alloccount == alloccount;
}

function logspawnpointsightupdate(spawnpoint, team) {
  if(spawnpoint.buddyspawn || spawnpoint.isdynamicspawn) {
    return;
  }

  if(isDefined(level.matchrecording_logevent)) {
    if(isDefined(level.matchrecording_generateid) && !isDefined(spawnpoint.logid)) {
      spawnpoint.logid = [[level.matchrecording_generateid]]();
    }

    if(isDefined(spawnpoint.logid)) {
      statevalue = 3;

      if(level.teambased) {
        allieson = 1;
        axison = 1;

        if(team == "allies") {
          assert(spawnpoint.hassightdata["<dev string:x835>"]);
          allieson = spawnpoint.logspawndisabled["allies"] == 0;
          var_ca557158a4d48397 = spawnpoint.loggedstate == 0 || spawnpoint.loggedstate == 2;
          axison = isDefined(spawnpoint.loggedstate) ? var_ca557158a4d48397 : 0;
        } else {
          assert(spawnpoint.hassightdata["<dev string:x83c>"]);
          axison = spawnpoint.logspawndisabled["axis"] == 0;
          var_5d92317d9cffdec8 = spawnpoint.loggedstate == 0 || spawnpoint.loggedstate == 1;
          allieson = isDefined(spawnpoint.loggedstate) ? var_5d92317d9cffdec8 : 0;
        }

        if(allieson && axison) {
          statevalue = 0;
        } else if(allieson) {
          statevalue = 1;
        } else if(axison) {
          statevalue = 2;
        }
      } else {
        assert(spawnpoint.hassightdata["<dev string:x841>"]);
        statevalue = spawnpoint.fullsights["all"] == 0 ? 0 : 3;
      }

      if(spawnpoint.loggedstate != statevalue) {
        [[level.matchrecording_logevent]](spawnpoint.logid, "allies", "SPAWN_ENTITY", spawnpoint.origin[0], spawnpoint.origin[1], gettime(), statevalue);
        spawnpoint.loggedstate = statevalue;
      }
    }
  }
}

function loginitialspawnposition(spawnpoint) {
  if(spawnpoint.buddyspawn || spawnpoint.isdynamicspawn) {
    return;
  }

  if(isDefined(level.matchrecording_logevent)) {
    if(isDefined(level.matchrecording_generateid) && !isDefined(spawnpoint.logid)) {
      spawnpoint.logid = [[level.matchrecording_generateid]]();
    }

    if(isDefined(spawnpoint.logid) && !isDefined(spawnpoint.didinitiallog)) {
      [[level.matchrecording_logevent]](spawnpoint.logid, "allies", "SPAWN_ENTITY", spawnpoint.origin[0], spawnpoint.origin[1], gettime(), 0);
      spawnpoint.didinitiallog = 1;
    }
  }
}

function getspawnteam(ent) {
  team = "all";

  if(level.teambased) {
    team = ent.team;
  }

  return team;
}

function initspawnpointvalues(spawnpoint) {
  if(!function_2a82d6b89c4ed459()) {
    return;
  }

  clearspawnpointsightdata(spawnpoint);
  clearspawnpointdistancedata(spawnpoint);
  spawnfactor::function_31211560fea609e4(spawnpoint);
}

function clearspawnpointsightdata(spawnpoint) {
  if(level.teambased) {
    foreach(teamname in level.teamnamelist) {
      clearteamspawnpointsightdata(spawnpoint, teamname);
    }

    return;
  }

  clearteamspawnpointsightdata(spawnpoint, "all");
}

function setupplayerspawnsightdata(player) {}

function clearspawnpointdistancedata(spawnpoint) {
  if(level.teambased) {
    foreach(teamname in level.teamnamelist) {
      clearteamspawnpointdistancedata(spawnpoint, teamname);
    }

    return;
  }

  clearteamspawnpointdistancedata(spawnpoint, "all");
}

function clearteamspawnpointsightdata(spawnpoint, team) {
  spawnpoint.hassightdata[team] = 0;
  spawnpoint.fullsights[team] = 0;
  spawnpoint.cornersights[team] = 0;
  spawnpoint.logspawndisabled[team] = 0;
  spawnpoint.maxsightvalue[team] = 0;
  spawnpoint.maxjumpsightvalue[team] = 0;
}

function clearteamspawnpointdistancedata(spawnpoint, team) {
  spawnpoint.hasdistdata = 0;
  spawnpoint.distsumsquared[team] = 0;
  spawnpoint.distsumsquaredcapped[team] = 0;
  spawnpoint.mindistsquared[team] = 9999999;
  spawnpoint.totalplayers[team] = 0;
}

function getplayertraceheight(player, var_32add9d3e252cedb) {
  if(var_32add9d3e252cedb) {
    return 64;
  }

  stance = player getstance();

  if(stance == "stand") {
    return 64;
  }

  if(stance == "crouch") {
    return 44;
  }

  return 32;
}

function finalizespawnpointchoice(spawnpoint) {
  if(!isPlayer(self)) {
    return;
  }

  time = gettime();
  self.lastspawnpoint = spawnpoint;
  self.lastspawntime = time;
  spawnpoint.lastspawntime = time;
  spawnpoint.lastspawnteam = self.team;
  var_1100f0431ba99bb4 = game["startTimeFromMatchStart"];

  if(isDefined(var_1100f0431ba99bb4)) {
    var_b9b9e65758beb657 = time - var_1100f0431ba99bb4;
  } else {
    var_b9b9e65758beb657 = 0;
  }

  if(!isDefined(spawnpoint.bucket)) {
    spawnpoint.bucket = -1;
  }

  if(!isDefined(spawnpoint.usingfallback)) {
    spawnpoint.usingfallback = 0;
  }

  if(!isDefined(spawnpoint.threatsight)) {
    spawnpoint.threatsight = -1;
  }

  if(!isDefined(spawnpoint.damagemod)) {
    spawnpoint.damagemod = -1;
  }

  self finalizespawnpointchoiceforplayer(spawnpoint.index, 0, var_b9b9e65758beb657, spawnpoint.bucket, spawnpoint.usingfallback, spawnpoint.threatsight, spawnpoint.damagemod, spawnpoint.group, spawnpoint.set, spawnpoint.evaluationid ?? 0);
  scriptdata = level.spawnglobals.spawnpointscriptdata[spawnpoint.index];

  if(isDefined(scriptdata)) {
    scriptdata.used = 1;
  }

  level.spawnglobals.lastteamspawnpoints[self.team] = spawnpoint;
}

function expandspawnpointbounds(classname) {
  spawnpoints = getspawnpointarray(classname);

  for(index = 0; index < spawnpoints.size; index++) {
    level.spawnmins = expandmins(level.spawnmins, spawnpoints[index].origin);
    level.spawnmaxs = expandmaxs(level.spawnmaxs, spawnpoints[index].origin);
  }
}

function expandmins(mins, point) {
  if(mins == (0, 0, 0) && isDefined(point)) {
    mins = point;
  } else {
    if(mins[0] > point[0]) {
      mins = (point[0], mins[1], mins[2]);
    }

    if(mins[1] > point[1]) {
      mins = (mins[0], point[1], mins[2]);
    }

    if(mins[2] > point[2]) {
      mins = (mins[0], mins[1], point[2]);
    }
  }

  return mins;
}

function expandmaxs(maxs, point) {
  if(maxs[0] < point[0]) {
    maxs = (point[0], maxs[1], maxs[2]);
  }

  if(maxs[1] < point[1]) {
    maxs = (maxs[0], point[1], maxs[2]);
  }

  if(maxs[2] < point[2]) {
    maxs = (maxs[0], maxs[1], point[2]);
  }

  return maxs;
}

function findboxcenter(mins, maxs) {
  center = (0, 0, 0);
  centeroverride = utility::getStruct("map_center_override", "targetname");

  if(isDefined(centeroverride)) {
    center = centeroverride.origin;
  } else {
    center = maxs - mins;
    center = (center[0] / 2, center[1] / 2, center[2] / 2) + mins;
  }

  return center;
}

function setmapcenterfordev() {
  function_6dbabb72223a4bca();
  expandspawnpointbounds("mp_tdm_spawn_allies_start");
  expandspawnpointbounds("mp_tdm_spawn_axis_start");
  finalizemap();
}

function function_6dbabb72223a4bca() {
  level.spawnmins = (2.14748e+09, 2.14748e+09, 2.14748e+09);
  level.spawnmaxs = (-2.14748e+09, -2.14748e+09, -2.14748e+09);
}

function finalizemap() {
  level.mapcenter = findboxcenter(level.spawnmins, level.spawnmaxs);
  setmapcenter(level.mapcenter);
  function_2a18190e127f9b95(#"start");
}

function function_2a18190e127f9b95(group) {
  if(!function_f9212ee73f4226b(group)) {
    return;
  }

  var_465c9ea6ee4daa4b = function_819c83127ab6e0f7(group, game["attackers"]);
  var_f0fd655ede4f02f7 = function_819c83127ab6e0f7(group, game["defenders"]);

  if(var_465c9ea6ee4daa4b.size > 0 && var_f0fd655ede4f02f7.size > 0) {
    function_517bf08505295f5d(var_465c9ea6ee4daa4b, var_f0fd655ede4f02f7);
  }
}

function function_ab34a59250625e07(group, team) {
  assert(isDefined(level.spawnglobals.var_d8bc3bc1a5ce89b3[group]));

  foreach(setid in level.spawnglobals.var_d8bc3bc1a5ce89b3[group]) {
    if(arraycontains(level.spawnglobals.spawnsets[setid].teams, team)) {
      if(level.spawnglobals.spawnsets[setid].spawnpoints.size > level.spawnglobals.spawnsets[setid].var_58a85ba5563f9ecc) {
        return true;
      }
    }
  }

  return false;
}

function shoulduseteamstartspawn() {
  if(getdvarint(@ "hash_8ba7b3d0520775da", 0) == 1) {
    return true;
  }

  if(getdvarint(@ "hash_8ba7b3d0520775da", 0) == 2) {
    return false;
  }

  if(!flags::gameflag("prematch_done") && isDefined(game["infil"]) && !flags::gameflag("infil_started")) {
    return true;
  }

  if(level.disableteamstartspawns) {
    return false;
  }

  return level.ingraceperiod && (!isDefined(level.numkills) || level.numkills == 0);
}

function getpathsighttestnodes(pos, bclose) {
  if(bclose) {
    mindist = 0;
    maxdist = getclosenoderadiusdist();
  } else {
    mindist = getclosenoderadiusdist();
    maxdist = 250;
  }

  return getnodesinradius(pos, maxdist, mindist, 512, "path");
}

function getradiuspathsighttestnodes(pos) {
  nodelist = [];
  singlenode = getclosestnodeinsight(pos);

  if(isDefined(singlenode)) {
    nodelist[0] = singlenode;
  }

  if(!isDefined(singlenode)) {
    nodelist = getnodesinradius(pos, getclosenoderadiusdist(), 0, 256, "path");

    if(nodelist.size == 0) {
      nodelist = getnodesinradius(pos, 250, 0, 256, "path");
    }
  }

  return nodelist;
}

function evaluateprecomputedlos(spawnpoint, team) {
  if(!function_2a82d6b89c4ed459()) {
    throw ("evaluatePrecomputedLOS() called, but script spawn scoring is not supported.");
    return;
  }

  checkttlosloaded();
  enemyteam = "all";

  if(level.teambased) {
    enemyteam = team_utility::getotherteam(team);
  }

  if(!shoulduseprecomputedlos()) {
    spawnpoint.hassightdata[enemyteam] = 1;
    return;
  }

  assert(isttlosdataavailable());
  spawnpoint.hassightdata[enemyteam] = 1;
  logspawnpointsightupdate(spawnpoint, enemyteam);
}

function _precomputedlosdatatest(viewer, spawnpoint) {
  sightvalues = checkttlosoverrides(viewer, spawnpoint);

  if(!isDefined(sightvalues)) {
    if(checkttlosdeverrors(viewer, spawnpoint)) {
      return [1, 1];
    }

    sightvalues = precomputedlosdatatest(viewer.spawnviewpathnodes, spawnpoint.radiuspathnodes);
  }

  return sightvalues;
}

function checkttlosdeverrors(viewer, spawnpoint) {
  errormessage = undefined;

  if(!isDefined(viewer.spawnviewpathnodes) || viewer.spawnviewpathnodes.size == 0) {
    var_9d66a300982cef8b = isPlayer(viewer) ? viewer.name : "<dev string:x845>";
    errormessage = "<dev string:x857>" + var_9d66a300982cef8b + "<dev string:x865>";
  } else if(!isDefined(spawnpoint.radiuspathnodes) || spawnpoint.radiuspathnodes.size == 0) {
    errormessage = "<dev string:x87e>" + spawnpoint.origin;
  }

  if(isDefined(errormessage)) {
    if(!isDefined(level.var_2f0514ca4f51b434) || gettime() - level.var_2f0514ca4f51b434 > 1000) {
      level.var_2f0514ca4f51b434 = gettime();
      iprintlnbold(errormessage);
    }

    return true;
  }

  return false;
}

function checkttlosoverrides(viewer, spawnpoint) {
  if(!isDefined(level.spawnglobals.ttlosoverrides)) {
    return;
  }

  foreach(var_2e835d01028e9314 in viewer.spawnviewpathnodes) {
    var_d3843186e6134119 = var_2e835d01028e9314 getnodenumber();

    if(isDefined(level.spawnglobals.ttlosoverrides[var_d3843186e6134119])) {
      foreach(spawnnode in spawnpoint.radiuspathnodes) {
        var_c28c6a18fd156770 = spawnnode getnodenumber();

        if(isDefined(level.spawnglobals.ttlosoverrides[var_d3843186e6134119][var_c28c6a18fd156770])) {
          return level.spawnglobals.ttlosoverrides[var_d3843186e6134119][var_c28c6a18fd156770];
        }
      }
    }
  }
}

function addttlosoverride(nodea, nodeb, var_dbf815b408d03f31, var_7b81f898eb80ee24) {
  level endon(#"game_ended");

  while(true) {
    if(isDefined(level.spawnglobals)) {
      break;
    }

    waitframe();
  }

  if(!isDefined(level.spawnglobals.ttlosoverrides)) {
    level.spawnglobals.ttlosoverrides = [];
  }

  if(!isDefined(level.spawnglobals.ttlosoverrides[nodea])) {
    level.spawnglobals.ttlosoverrides[nodea] = [];
  }

  level.spawnglobals.ttlosoverrides[nodea][nodeb] = [var_dbf815b408d03f31, var_7b81f898eb80ee24];

  if(!isDefined(level.spawnglobals.ttlosoverrides[nodeb])) {
    level.spawnglobals.ttlosoverrides[nodeb] = [];
  }

  level.spawnglobals.ttlosoverrides[nodeb][nodea] = [var_dbf815b408d03f31, var_7b81f898eb80ee24];
}

function getclosenoderadiusdist() {
  return 130;
}

function getfarnoderadiusdist() {
  return 250;
}

function directlineofsighttest(spawnpoint, viewer, tracepos) {
  raystart = spawnpoint.sighttracepoint;
  rayend = tracepos;
  contents = physics_createcontents(["physicscontents_ainosight"]);
  castresult = physics_raycast(raystart, rayend, contents, viewer, 0, "physicsquery_any");

  if(getdvarint(@ "hash_c23e48bc29b0a83", 0) != 0) {
    line(raystart, rayend - (0, 0, 16), castresult ? (1, 0, 0) : (0, 1, 0), 1, 0, 15);
  }

  return castresult ? 0 : 1;
}

function getmaxdistancetolos() {
  return 2550;
}

function checkttlosloaded() {
  if(shoulduseprecomputedlos() && !isttlosdataavailable()) {
    if(isDefined(level.matchrecording_logeventmsg)) {
      [[level.matchrecording_logeventmsg]]("LOG_GENERIC_MESSAGE", gettime(), "ERROR: TTLOS System disabled! Could not access visDistData");
    }

    if(!isDefined(level.hasshownvisdistdataerror)) {
      assert(isDefined(level.ttlos_suppressasserts), "<dev string:x8b4>");
      level.hasshownvisdistdataerror = 1;
    }

    level.disableprecomputedlos = 1;
  }
}

function shoulduseprecomputedlos() {
  return getdvarint(@ "sv_useprecomputedlosdata", 0) == 1 && !isDefined(level.disableprecomputedlos) && !generatinglosdata();
}

function generatinglosdata() {
  return getdvarint(@ "hash_74cacae425805743", 0) > 0;
}

function isttlosdataavailable() {
  return getislosdatafileloaded();
}

function printstartupdebugmessages() {
  level waittill(#"prematch_done");

  if(getdvarint(@ "scr_playtest", 0) == 1 && isDefined(level.players)) {
    foreach(player in level.players) {
      if(player ishost()) {
        if(!shoulduseprecomputedlos()) {
          player iprintlnbold("TTLOS FAILED TO LOAD!");
        }

        break;
      }
    }
  }

  if(isDefined(level.matchrecording_logeventmsg)) {
    [[level.matchrecording_logeventmsg]]("LOG_GENERIC_MESSAGE", gettime(), "Spawn Script Version #" + 6);

    if(shoulduseprecomputedlos()) {
      [[level.matchrecording_logeventmsg]]("LOG_GENERIC_MESSAGE", gettime(), "Attempting to use TTLOS Spawning Data...");
    } else {
      [[level.matchrecording_logeventmsg]]("LOG_GENERIC_MESSAGE", gettime(), "No TTLOS Data! Not using TTLOS");
    }

    [[level.matchrecording_logeventmsg]]("LOG_GENERIC_MESSAGE", gettime(), "CODE spawn logic enabled");

    if(isDefined(level.spawnglobals.activespawnlogic)) {
      [[level.matchrecording_logeventmsg]]("LOG_GENERIC_MESSAGE", gettime(), "Spawn Logic: " + getxhashhexname(level.spawnglobals.activespawnlogic));
      return;
    }

    [[level.matchrecording_logeventmsg]]("LOG_GENERIC_MESSAGE", gettime(), "Spawn Logic: None");
  }
}

function logextraspawninfothink() {
  if(getdvarint(@ "hash_aa3f054d34fa39b9", 0) != 1) {
    return;
  }

  level waittill(#"prematch_done");
  var_29c489e2e18b0c3 = undefined;
  var_9a5a78237c956ec2 = undefined;

  if(isDefined(level.matchrecording_generateid)) {
    var_29c489e2e18b0c3 = [[level.matchrecording_generateid]]();
    var_9a5a78237c956ec2 = [[level.matchrecording_generateid]]();
  }

  while(true) {
    if(!shoulduseprecomputedlos()) {
      break;
    }

    logextraspawn("allies", var_29c489e2e18b0c3);
    wait 0.5;
    logextraspawn("axis", var_9a5a78237c956ec2);
    wait 0.5;
  }
}

function logextraspawn(team, logid) {
  var_b3f57d35aa0589d8 = spawnStruct();
  var_b3f57d35aa0589d8.team = team;
  var_b3f57d35aa0589d8.pers = [];
  var_b3f57d35aa0589d8.pers["team"] = team;
  var_b3f57d35aa0589d8.disablespawnwarnings = 1;
  var_b3f57d35aa0589d8.isdynamicspawn = 1;
  bestspawn = var_b3f57d35aa0589d8[[level.getspawnpoint]]();

  if(isDefined(level.matchrecording_logevent) && isDefined(bestspawn) && isDefined(logid)) {
    eventname = team == "allies" ? "BEST_SPAWN_ALLIES" : "BEST_SPAWN_AXIS";
    [[level.matchrecording_logevent]](logid, team, eventname, bestspawn.origin[0], bestspawn.origin[1], gettime());
  }
}

function clearlastteamspawns() {
  level.spawnglobals.lastteamspawnpoints = [];
}

function getoriginidentifierstring(spawnpoint) {
  return int(spawnpoint.origin[0]) + " " + int(spawnpoint.origin[1]) + " " + int(spawnpoint.origin[2]);
}

function getoriginidentifierstringnoz(spawnpoint) {
  return int(spawnpoint.origin[0]) + " " + int(spawnpoint.origin[1]);
}

function function_d545a48ddcd8f2a7(spawnpoints) {
  if(isDefined(level.modifiedspawnpoints) || level.spawnglobals.var_fc8c7e0ad5314c8f.size) {
    cleanedspawnpoints = [];

    foreach(spawnpoint in spawnpoints) {
      if(checkmodifiedspawnpoint(spawnpoint)) {
        continue;
      }

      cleanedspawnpoints[cleanedspawnpoints.size] = spawnpoint;
    }

    return cleanedspawnpoints;
  }

  return spawnpoints;
}

function checkmodifiedspawnpoint(spawnpoint) {
  if(function_f43539f32ebf3ea7(spawnpoint)) {
    return true;
  }

  if(!isDefined(level.modifiedspawnpoints)) {
    return false;
  }

  modifications = undefined;
  originstring = getoriginidentifierstring(spawnpoint);

  if(isDefined(level.modifiedspawnpoints[originstring])) {
    modifications = level.modifiedspawnpoints[originstring][spawnpoint.classname];
  }

  if(!isDefined(modifications)) {
    originstring = getoriginidentifierstringnoz(spawnpoint);

    if(isDefined(level.modifiedspawnpoints[originstring])) {
      modifications = level.modifiedspawnpoints[originstring][spawnpoint.classname];
    }
  }

  foreach(location, classnamedata in level.modifiedspawnpoints) {
    foreach(classname, removaldata in classnamedata) {
      if(spawnpoint.classname != classname) {
        continue;
      }

      foreach(modifystring, radius in removaldata) {
        if(modifystring == "removeradius") {
          locstring = strtok(location, " ");
          x = int(locstring[0]);
          y = int(locstring[1]);
          z = 0;

          if(isDefined(locstring[2])) {
            z = int(locstring[2]) ?? 0;
          }

          origin = (x, y, z);

          if(isDefined(locstring[2])) {
            if(distance(spawnpoint.origin, origin) < radius) {
              return true;
            }

            continue;
          }

          if(distance2d(spawnpoint.origin, origin) < radius) {
            return true;
          }
        }
      }
    }
  }

  if(!isDefined(modifications)) {
    return false;
  }

  if(modifications["remove"]) {
    return true;
  }

  if(isDefined(modifications["origin"])) {
    spawnpoint.origin = modifications["origin"];
  }

  if(isDefined(modifications["angles"])) {
    spawnpoint.angles = modifications["angles"];
  }

  if(modifications["no_alternates"]) {
    spawnpoint.noalternates = 1;
  }

  return false;
}

function calculateteamclusters(team) {
  container = spawnStruct();
  container.clusterlist = [];

  foreach(player in level.players) {
    if(!player::isreallyalive(player) || player.team != team || !player val::get("player_for_spawn_logic")) {
      continue;
    }

    newcluster = createcluster(player);
    container.clusterlist[container.clusterlist.size] = newcluster;
  }

  mergeclusterlist(container);
  return container;
}

function createcluster(player) {
  cluster = spawnStruct();
  cluster.center = player.origin;
  cluster.players = [player];
  return cluster;
}

function mergeclusterlist(container) {
  var_82c84d2831b1a7d = undefined;
  var_82c81d2831b13e4 = undefined;
  var_ed1fb8abeae53a80 = undefined;
  nearestdistsq = -1;

  for(var_eba18047826ca97f = 0; var_eba18047826ca97f < container.clusterlist.size; var_eba18047826ca97f++) {
    clustera = container.clusterlist[var_eba18047826ca97f];

    for(var_eba18147826cabb2 = var_eba18047826ca97f + 1; var_eba18147826cabb2 < container.clusterlist.size; var_eba18147826cabb2++) {
      clusterb = container.clusterlist[var_eba18147826cabb2];
      distsq = distance2dsquared(clustera.center, clusterb.center);

      if(distsq > 640000) {
        continue;
      }

      if(nearestdistsq < 0 || distsq < nearestdistsq) {
        nearestdistsq = distsq;
        var_82c84d2831b1a7d = clustera;
        var_82c81d2831b13e4 = clusterb;
        var_ed1fb8abeae53a80 = var_eba18147826cabb2;
      }
    }
  }

  if(isDefined(var_82c84d2831b1a7d) && isDefined(var_82c81d2831b13e4)) {
    foreach(player in var_82c81d2831b13e4.players) {
      var_82c84d2831b1a7d.players[var_82c84d2831b1a7d.players.size] = player;
    }

    var_ad5695b7e76f4e6b = (0, 0, 0);

    foreach(player in var_82c84d2831b1a7d.players) {
      var_ad5695b7e76f4e6b += player.origin;
    }

    var_ad5695b7e76f4e6b /= var_82c84d2831b1a7d.players.size;
    var_82c84d2831b1a7d.center = var_ad5695b7e76f4e6b;
    lastindex = container.clusterlist.size - 1;
    container.clusterlist[var_ed1fb8abeae53a80] = container.clusterlist[lastindex];
    container.clusterlist[lastindex] = undefined;
    mergeclusterlist(container);
  }
}

function ignoretriggerenter(player, trigger) {
  if(!isPlayer(player)) {
    return;
  }

  player val::set("spawnIgnoreTrigger", "player_for_spawn_logic", 0);
}

function ignoretriggerexit(player, trigger) {
  if(!isPlayer(player)) {
    return;
  }

  player val::reset_all("spawnIgnoreTrigger");
}

function getspawnbucketfromstring(var_faf34123806b0f97) {
  switch (var_faf34123806b0f97) {
    case #"hash_8d30f90f19b8f838":
      return 0;
    case #"hash_fa2adbf6bd65180f":
      return 1;
    case #"hash_21256f6c1b235f58":
      return 2;
    case #"hash_68377d7877ae1c3":
      return 3;
    case #"hash_82dd7c3e206217c2":
      return 4;
    case #"hash_b612ae5499914631":
      return 5;
  }

  assertmsg("<dev string:x906>");
  return 2;
}

function enablespawnpointlist(spawnpoints) {
  foreach(spawnpoint in spawnpoints) {
    enablespawnpointbyindex(spawnpoint.index);
  }
}

function disablespawnpointlist(spawnpoints) {
  foreach(spawnpoint in spawnpoints) {
    disablespawnpointbyindex(spawnpoint.index);
  }
}

function function_4e587770b0227eb7(id) {
  if(!isDefined(level.spawnglobals.spawnsets[id])) {
    return [];
  }

  return level.spawnglobals.spawnsets[id].spawnpoints;
}

function function_d60214213fe813d(id) {
  if(!isDefined(level.spawnglobals.spawnsets[id])) {
    return -1;
  }

  return level.spawnglobals.spawnsets[id].listindex;
}

function registerspawnset(id, spawnpoints, var_e5b27e2b525cc92c, var_5ee04e8fb4f68b18 = "unnamed") {
  globals = level.spawnglobals;
  assert(isDefined(globals), "<dev string:x920>");
  assert(!isDefined(globals.spawnsets[id]), "<dev string:x972>");
  globals.spawnsets[id] = {
    #devname: var_5ee04e8fb4f68b18, #teams: [], #spawnpoints: [], #active: 0
  };

  if(isarray(spawnpoints)) {
    globals.spawnsets[id].spawnpoints = spawnpoints;
  } else {
    globals.spawnsets[id].type = spawnpoints;
    globals.spawnsets[id].spawnpoints = getspawnpointarray(spawnpoints);
  }

  if(!isDefined(var_e5b27e2b525cc92c)) {
    globals.spawnsets[id].teams = [];
  } else if(isarray(var_e5b27e2b525cc92c)) {
    globals.spawnsets[id].teams = var_e5b27e2b525cc92c;
  } else {
    globals.spawnsets[id].teams[0] = var_e5b27e2b525cc92c;
  }

  if(globals.spawnsets[id].spawnpoints.size != 0) {
    globals.spawnsets[id].listindex = function_b608bce03527cc49(id, globals.spawnsets[id].spawnpoints);
  }

  globals.spawnsets[id].var_58a85ba5563f9ecc = 0;
  var_94cf11b2875f7996 = [];

  foreach(spawnpoint in globals.spawnsets[id].spawnpoints) {
    var_94cf11b2875f7996[var_94cf11b2875f7996.size] = spawnpoint.index;
  }

  dlog_recordevent("dlog_mp_add_spawn_set", ["name", id, "spawn_point_indices", var_94cf11b2875f7996]);
  return id;
}

function activatespawnset(id, exclusive = 0) {
  globals = level.spawnglobals;
  assert(isDefined(globals), "<dev string:x9b2>");
  assert(isDefined(globals.spawnsets[id]), "<dev string:xa04>" + getxhashsourcename(id) + "<dev string:xa3b>");

  if(exclusive) {
    deactivateallspawnsets(id);
  }

  spawnset = globals.spawnsets[id];

  if(spawnset.active == 1) {
    return;
  }

  spawnset.active = 1;

  if(isDefined(spawnset.type)) {
    assert(isstring(spawnset));
    enablespawnpointsbyclassname(spawnset);
    return;
  }

  enablespawnpointlist(spawnset.spawnpoints);
}

function deactivatespawnset(id) {
  globals = level.spawnglobals;
  assert(isDefined(globals), "<dev string:xa3d>");
  spawnset = globals.spawnsets[id];
  assert(isDefined(spawnset), "<dev string:xa91>" + getxhashsourcename(id) + "<dev string:xa3b>");
  spawnset = globals.spawnsets[id];

  if(spawnset.active == 0) {
    return;
  }

  spawnset.active = 0;

  if(isDefined(spawnset.type)) {
    assert(isstring(spawnset.type));
    disablespawnpointsbyclassname(spawnset);
    return;
  }

  disablespawnpointlist(spawnset.spawnpoints);
}

function deactivateallspawnsets(except) {
  foreach(id, spawnset in level.spawnglobals.spawnsets) {
    if(except == id) {
      continue;
    }

    deactivatespawnset(id);
  }
}

function function_f9212ee73f4226b(id) {
  if(!isDefined(level.spawnglobals.var_d8bc3bc1a5ce89b3[id])) {
    return false;
  }

  foreach(spawnset in level.spawnglobals.var_d8bc3bc1a5ce89b3[id]) {
    if(function_a61d7f2f7cf23a88(spawnset)) {
      return true;
    }
  }

  return false;
}

function function_a61d7f2f7cf23a88(id) {
  if(!isDefined(level.spawnglobals.spawnsets[id])) {
    return false;
  }

  if(getspawnsetsize(id) == 0) {
    return false;
  }

  return true;
}

function getspawnsetsize(id) {
  assert(isDefined(level.spawnglobals.spawnsets[id]), "<dev string:xac8>" + getxhashsourcename(id) + "<dev string:xa3b>");
  return level.spawnglobals.spawnsets[id].spawnpoints.size;
}

function getrandomspawnpointfromactivesets() {
  var_1ec1618e00a3ffab = getarraykeys(level.spawnglobals.activespawnsets);

  for(var_8af9ea17bdc5030 = undefined; !isDefined(var_8af9ea17bdc5030) && var_1ec1618e00a3ffab.size > 0; var_8af9ea17bdc5030 = undefined) {
    var_8af9ea17bdc5030 = utility::array_random(var_1ec1618e00a3ffab);

    if(getspawnsetsize(var_8af9ea17bdc5030) <= 0) {
      var_1ec1618e00a3ffab = arrayremove(var_1ec1618e00a3ffab, var_8af9ea17bdc5030);
    }
  }

  return level.spawnglobals.spawnsetlists[var_8af9ea17bdc5030][randomint(level.spawnglobals.spawnsetlists[var_8af9ea17bdc5030].size)];
}

function function_1f5152a92aada360(var_70894489aa5adaf2) {
  return isDefined(level.spawnglobals.var_d8bc3bc1a5ce89b3[var_70894489aa5adaf2]) && level.spawnglobals.var_d8bc3bc1a5ce89b3[var_70894489aa5adaf2].size;
}

function function_268d7b5b15217942(group, var_804739f5f5f17fa9) {
  newset = level.spawnglobals.spawnsets[var_804739f5f5f17fa9];

  foreach(setid in level.spawnglobals.var_d8bc3bc1a5ce89b3[group]) {
    currentset = level.spawnglobals.spawnsets[setid];
    assert(setid != var_804739f5f5f17fa9, "<dev string:xafe>" + currentset.devname + "<dev string:xb0a>" + getxhashsourcename(group) + "<dev string:xb15>");
    intersection = arrayintersection(currentset.spawnpoints, newset.spawnpoints);

    if(intersection.size) {
      foreach(spawnpoint in intersection) {
        println("<dev string:xb1c>" + spawnpoint.origin);
        logstring("<dev string:xb1c>" + spawnpoint.origin);
      }

      assert(0, "<dev string:xafe>" + newset.devname + "<dev string:xb0a>" + getxhashsourcename(group) + "<dev string:xb32>" + currentset.devname);
    }
  }
}

function function_2e4fbfaa2e5bf603(group, setid) {
  if(!isDefined(level.spawnglobals.var_d8bc3bc1a5ce89b3[group])) {
    level.spawnglobals.var_d8bc3bc1a5ce89b3[group] = [];
  }

  function_268d7b5b15217942(group, setid);

  level.spawnglobals.var_d8bc3bc1a5ce89b3[group][level.spawnglobals.var_d8bc3bc1a5ce89b3[group].size] = setid;
}

function function_951bd6c370c0c80d(group) {
  level.spawnglobals.var_d8bc3bc1a5ce89b3[group] = [];
}

function function_75a5a3a1041468f6(group, spawnset) {
  if(isDefined(level.spawnglobals.var_d8bc3bc1a5ce89b3[group])) {
    return arraycontains(level.spawnglobals.var_d8bc3bc1a5ce89b3[group], spawnset);
  }

  return 0;
}

function function_62383ba20d04cbd4(spawnset) {
  assert(isDefined(level.spawnglobals.spawnsets[spawnset]));
  level.spawnglobals.spawnsets[spawnset].var_58a85ba5563f9ecc++;
}

function function_819c83127ab6e0f7(group, team) {
  assert(isDefined(level.spawnglobals.var_d8bc3bc1a5ce89b3[group]));
  teamsets = [];

  foreach(set in level.spawnglobals.var_d8bc3bc1a5ce89b3[group]) {
    assert(isDefined(level.spawnglobals.spawnsets[set]));
    assert(isDefined(level.spawnglobals.spawnsets[set].spawnpoints));

    if(level.spawnglobals.spawnsets[set].spawnpoints.size == 0) {
      continue;
    }

    if(level.spawnglobals.spawnsets[set].teams.size == 0) {
      teamsets[teamsets.size] = set;
      continue;
    }

    if(arraycontains(level.spawnglobals.spawnsets[set].teams, team)) {
      teamsets[teamsets.size] = set;
    }
  }

  return teamsets;
}

function function_f89ebff0bfb8555(group, team) {
  teamsets = function_819c83127ab6e0f7(group, team);
  spawnpoints = [];

  foreach(set in teamsets) {
    spawnpoints = arraycombine(spawnpoints, level.spawnglobals.spawnsets[set].spawnpoints);
  }

  return spawnpoints;
}

function updatedebughud() {
  if(getdvarint(@ "nodebug", 0) >= 1) {
    return;
  }

  while(true) {
    if(getdvarint(@ "hash_2889bd5801e0ce5a", 0) != 0) {
      printtoscreen2d(1425, 875, "<dev string:xb65>", (0, 1, 0), 2);

      if(shoulduseprecomputedlos()) {
        printtoscreen2d(1425, 900, "<dev string:xb7a>", (0, 1, 0), 2);
      } else {
        printtoscreen2d(1425, 900, "<dev string:xb87>", (1, 0, 0), 2);
      }
    }

    foreach(player in level.players) {
      var_1e616e6f414551a0 = istrue(player.var_b891f1ff2f9419cc);
      var_9c59d0dd3d5f595d = istrue(player.var_f182cb8f7fe19429);

      if(var_1e616e6f414551a0 != var_9c59d0dd3d5f595d) {
        player.var_f182cb8f7fe19429 = var_1e616e6f414551a0;

        if(var_1e616e6f414551a0) {
          iprintlnbold("<dev string:xb97>" + player.origin);
        }
      }

      if(var_1e616e6f414551a0) {
        printtoscreen2d(1425, 925, "<dev string:xbbe>", (1, 0, 0), 2);
      }
    }

    waitframe();
  }
}

function function_cd893c2c3b3ff12c(spawnpoint) {
  println("<dev string:xbd4>" + spawnpoint.index + "<dev string:xbfb>");
  println("<dev string:xc15>" + spawnpoint.totalscore);
  println("<dev string:xc1f>" + spawnpoint.totalpossiblescore);

  foreach(factorname, score in spawnpoint.debugscoredata) {
    println("<dev string:xc29>" + factorname + "<dev string:xc2b>" + score + "<dev string:xc2f>" + spawnpoint.var_5e99fe457d74f39d[factorname] + "<dev string:xc32>");
  }
}

function function_3ecd05e33756ef13() {
  foreach(spawnpoint in level.spawnpoints) {
    initspawnpointvalues(spawnpoint);
  }

  spawnscoring::resetperupdatespawnglobals();
}

function function_c48f93a6aae32755(factorref, factorstruct, spawncontext) {
  if(!isDefined(spawncontext.factorparams)) {
    assertmsg("<dev string:xc34>" + getxhashsourcename(factorref) + "<dev string:xc43>");
  }

  outputparams = [];

  foreach(paramref in factorstruct.paramreflist) {
    foreach(var_a121ee91cf88efb0, var_1c0f804a6a7799f4 in spawncontext.factorparams) {
      if(var_a121ee91cf88efb0 == paramref) {
        outputparams[paramref] = var_1c0f804a6a7799f4;
        break;
      }
    }

    assert(isDefined(outputparams[paramref]), "<dev string:xc34>" + factorref + "<dev string:xc8a>" + getxhashsourcename(paramref) + "<dev string:xca8>");
  }
}

function createscriptedspawnpoint(classname, origin, angles, target, script_noteworthy) {
  spawnpoint = spawnStruct();
  spawnpoint.classname = classname;
  spawnpoint.origin = origin;
  spawnpoint.angles = angles;
  spawnpoint.target = target;
  spawnpoint.script_noteworthy = script_noteworthy;
  return spawnpoint;
}

function addscriptedspawnpoints(var_3dcf9a7a7b476d) {
  if(!isDefined(level.scriptedspawnpointarray)) {
    level.scriptedspawnpointarray = [];
  }

  foreach(scriptedspawnpoint in var_3dcf9a7a7b476d) {
    classname = scriptedspawnpoint.classname;
    origin = scriptedspawnpoint.origin;
    angles = scriptedspawnpoint.angles;

    if(isDefined(scriptedspawnpoint.target)) {
      target = scriptedspawnpoint.target;
    } else {
      target = "";
    }

    if(isDefined(scriptedspawnpoint.script_noteworthy)) {
      script_noteworthy = scriptedspawnpoint.script_noteworthy;
    } else {
      script_noteworthy = "";
    }

    if(!isDefined(level.scriptedspawnpointarray[classname])) {
      level.scriptedspawnpointarray[classname] = [];
    }

    var_cdf53c0a3a07c2ea = spawnStruct();
    var_cdf53c0a3a07c2ea.classname = classname;
    var_cdf53c0a3a07c2ea.origin = origin;
    var_cdf53c0a3a07c2ea.angles = angles;
    index = registerscriptedspawnpoints(classname, origin, angles, target, script_noteworthy);

    if(!isDefined(index) || index < 0) {
      continue;
    }

    var_cdf53c0a3a07c2ea.index = index;

    if(target != "") {
      var_cdf53c0a3a07c2ea.target = target;
    }

    if(script_noteworthy != "") {
      var_cdf53c0a3a07c2ea.script_noteworthy = script_noteworthy;
    }

    level.scriptedspawnpointarray[classname][level.scriptedspawnpointarray[classname].size] = var_cdf53c0a3a07c2ea;
  }

  level thread scriptedspawnpointsonmigration();
}

function scriptedspawnpointsonmigration() {
  level notify(#"hash_60675c37a65ff148");
  level endon(#"hash_60675c37a65ff148");
  assert(isDefined(level.scriptedspawnpointarray));

  while(true) {
    level waittill(#"host_migration_begin");

    foreach(var_1649ab81f5cca05f in level.scriptedspawnpointarray) {
      foreach(scriptedspawnpoint in var_1649ab81f5cca05f) {
        if(isDefined(scriptedspawnpoint.target)) {
          target = scriptedspawnpoint.target;
        } else {
          target = "";
        }

        if(isDefined(scriptedspawnpoint.script_noteworthy)) {
          script_noteworthy = scriptedspawnpoint.script_noteworthy;
        } else {
          script_noteworthy = "";
        }

        index = registerscriptedspawnpoints(scriptedspawnpoint.classname, scriptedspawnpoint.origin, scriptedspawnpoint.angles, target, script_noteworthy);
      }
    }
  }
}

function function_bb0d3062fb56702e(var_7f9ce09d97867a1d, var_d04ea618106982b9) {
  var_fd70041db5bc1117 = "";
  var_e6a79d954a7b10d3 = "";

  switch (game_utility::getgametype()) {
    case #"hash_ec086b911c1011ec":
      var_fd70041db5bc1117 = "mp_rescue_spawn_attacker";
      var_e6a79d954a7b10d3 = "mp_rescue_spawn_defender";
      break;
    case #"hash_fa50b0f6bd82e972":
      var_fd70041db5bc1117 = "mp_sd_spawn_attacker";
      var_e6a79d954a7b10d3 = "mp_sd_spawn_defender";
      break;
    case #"hash_eb5e5f470e0c1dc2":
      var_fd70041db5bc1117 = "mp_cyber_spawn_allies";
      var_e6a79d954a7b10d3 = "mp_cyber_spawn_axis";
      break;
  }

  spawns = [];
  attackerspawns = utility::function_e153375527829ec3(utility::getStructArray(var_7f9ce09d97867a1d, "script_noteworthy"), undefined, "Attacker Spawn was unable to find " + var_7f9ce09d97867a1d + " in the Battle Maps create script data");

  if(isDefined(attackerspawns)) {
    foreach(attacker in attackerspawns) {
      spawns[spawns.size] = createscriptedspawnpoint(var_fd70041db5bc1117, attacker.origin, attacker.angles);
    }
  }

  defenderspawns = utility::function_e153375527829ec3(utility::getStructArray(var_d04ea618106982b9, "script_noteworthy"), undefined, "Defender Spawn was unable to find " + var_d04ea618106982b9 + " in the Battle Maps create script data");

  if(isDefined(defenderspawns)) {
    foreach(defender in defenderspawns) {
      spawns[spawns.size] = createscriptedspawnpoint(var_e6a79d954a7b10d3, defender.origin, defender.angles);
    }
  }

  if(spawns.size > 0) {
    addscriptedspawnpoints(spawns);
  }
}

function function_8b65069b295a408b(var_22878bb97687e200) {
  var_7f9ce09d97867a1d = "";
  var_d04ea618106982b9 = "";
  level.var_39c50be9fa888ea8 = var_22878bb97687e200;

  switch (game_utility::getgametype()) {
    case #"hash_ec086b911c1011ec":
      if(isDefined(level.var_3b3162c1b490db9e)) {
        var_7f9ce09d97867a1d = level.var_3b3162c1b490db9e.var_76d43ae3bf7b185a;
        var_d04ea618106982b9 = level.var_3b3162c1b490db9e.var_964fb777822350e8;
      } else {
        var_7f9ce09d97867a1d = "hr_allied_spawn";
        var_d04ea618106982b9 = "hr_axis_spawn";
      }

      break;
    case #"hash_fa50b0f6bd82e972":
      if(isDefined(level.var_3b3162c1b490db9e)) {
        var_7f9ce09d97867a1d = level.var_3b3162c1b490db9e.var_8815a9dc28ce729d;
        var_d04ea618106982b9 = level.var_3b3162c1b490db9e.var_e551e482474abc43;
      } else {
        var_7f9ce09d97867a1d = "sd_allied_spawn";
        var_d04ea618106982b9 = "sd_axis_spawn";
      }

      break;
    case #"hash_eb5e5f470e0c1dc2":
      if(isDefined(level.var_3b3162c1b490db9e)) {
        var_7f9ce09d97867a1d = level.var_3b3162c1b490db9e.var_76d987979d0d8493;
        var_d04ea618106982b9 = level.var_3b3162c1b490db9e.var_ea141901633f5005;
      } else {
        var_7f9ce09d97867a1d = "cyber_allied_spawn";
        var_d04ea618106982b9 = "cyber_axis_spawn";
      }

      break;
  }

  function_bb0d3062fb56702e(var_7f9ce09d97867a1d, var_d04ea618106982b9);
}

function function_3f7602b3618b6846() {
  if(level.spawnglobals.var_38c36eed84b18b8c.var_c5e0e2e9e97e7b5e) {
    return "cdl_start";
  }

  return "start";
}

function function_61ba521db28762a7() {
  if(level.spawnglobals.var_38c36eed84b18b8c.var_c5e0e2e9e97e7b5e) {
    return "cdl_start_attacker";
  }

  return "start_attacker";
}

function function_3a5e3efa19e5df47() {
  if(level.spawnglobals.var_38c36eed84b18b8c.var_c5e0e2e9e97e7b5e) {
    return "cdl_start_defender";
  }

  return "start_defender";
}

function function_c87bd865d7b44cd0(spawnkey) {
  function_3a25709674572ad6(#"start", #"start_attackers", spawnkey, function_61ba521db28762a7(), game["attackers"], 1);
  function_3a25709674572ad6(#"start", #"start_defenders", spawnkey, function_3a5e3efa19e5df47(), game["defenders"], 1);
  function_3a25709674572ad6(#"primary", #"primary_attackers", spawnkey, "attacker", game["attackers"]);
  function_3a25709674572ad6(#"primary", #"primary_defenders", spawnkey, "defender", game["defenders"]);
  function_3a25709674572ad6(#"fallback", #"fallback_attackers", spawnkey, "fallback_attacker", game["attackers"], 1);
  function_3a25709674572ad6(#"fallback", #"fallback_defenders", spawnkey, "fallback_defender", game["defenders"], 1);
}

function function_3cdbb94b81729d5f(spawnkey, var_6683a16af91e88c = 0) {
  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    foreach(team in namespace_21da256f336c698f::function_e934bda31466d491()) {
      instanceid = namespace_21da256f336c698f::function_48809435535d9dec(team);
      function_3a25709674572ad6(#"start", hashcat(#"start_attackers", instanceid), spawnkey, function_61ba521db28762a7(), team, 1, instanceid);
    }

    foreach(team in namespace_21da256f336c698f::function_46849ab004145bad()) {
      instanceid = namespace_21da256f336c698f::function_48809435535d9dec(team);
      function_3a25709674572ad6(#"start", hashcat(#"start_defenders", instanceid), spawnkey, function_3a5e3efa19e5df47(), team, 1, instanceid);
    }

    foreach(instance in namespace_21da256f336c698f::function_1d3a8144ddb36029()) {
      function_67ed482196f59838(#"primary", hashcat(#"primary", instance.id), spawnkey, "spawn", var_6683a16af91e88c, instance.id);
      function_67ed482196f59838(#"fallback", hashcat(#"fallback", instance.id), spawnkey, "spawn", 1, instance.id);
    }

    return;
  }

  function_3a25709674572ad6(#"start", #"start_attackers", spawnkey, function_61ba521db28762a7(), game["attackers"], 1);
  function_3a25709674572ad6(#"start", #"start_defenders", spawnkey, function_3a5e3efa19e5df47(), game["defenders"], 1);
  function_67ed482196f59838(#"primary", #"primary", spawnkey, "spawn", var_6683a16af91e88c);
  function_67ed482196f59838(#"fallback", #"fallback", spawnkey, "fallback", 1);
}

function function_e2bf4a9ddf11bc78(spawnkey) {
  function_67ed482196f59838(#"start", #"start", spawnkey, function_3f7602b3618b6846());
  function_67ed482196f59838(#"primary", #"primary", spawnkey, "spawn");
  function_67ed482196f59838(#"fallback", #"fallback", spawnkey, "fallback", 1);
}

function function_3f9d5fcfb93d4190(player, params, spawngroup = #"primary", spawngroupfallback = #"fallback", factor_set = #"default", var_ed0d6f49dd46c38 = 3) {
  if(shoulduseteamstartspawn() && function_1f5152a92aada360(#"start") && function_ab34a59250625e07(#"start", player.pers["team"])) {
    spawngroup = #"start";
    spawngroupfallback = undefined;
    factor_set = #"start";
  }

  if(!isactivespawnlogic(factor_set)) {
    setactivespawnlogic(factor_set);
  }

  return getspawnpoint(player, player.pers["team"], spawngroup, spawngroupfallback, var_ed0d6f49dd46c38, params);
}

function function_ae052a703385152c(player, spawngroup = #"primary") {
  spawnpoints = player function_f89ebff0bfb8555(spawngroup, player.pers["team"]);
  return getspawnpoint_random(spawnpoints);
}

function function_5cf82e30c52a895d(spawnkey) {
  if(getdvarint(@ "hash_4dc85278508b1ec3", 0) != 0) {
    return 0;
  }

  if(!isDefined(spawnkey)) {
    return 0;
  }

  return spawnexists("mp_spawn_point", spawnkey);
}