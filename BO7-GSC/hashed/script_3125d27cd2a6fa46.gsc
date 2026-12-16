/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3125d27cd2a6fa46.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;

#namespace namespace_a7ce7b03b05c117d;

function function_4c3bd700506293e0() {
  if(getdvarint(@ "hash_e0a808f0c05b7ec2", 0)) {
    return;
  }

  s_bundle = getscriptbundle("obdifficultymanager:ob_difficulty_manager_base");

  if(!isDefined(s_bundle)) {
    assertmsg("<dev string:x24>");
    return;
  }

  level.var_a7ce7b03b05c117d = spawnStruct();
  level.var_a7ce7b03b05c117d.updatecooldown = s_bundle.updatecooldown ?? 1;
  level.var_a7ce7b03b05c117d.var_63fc9d92535b6c44 = s_bundle.var_63fc9d92535b6c44 ?? 8;
  level.var_a7ce7b03b05c117d.var_73984d317d86e822 = s_bundle.var_73984d317d86e822 ?? 2;
  level.var_a7ce7b03b05c117d.var_cb03e0a6a1cc5a26 = s_bundle.var_cb03e0a6a1cc5a26 ?? 1;
  level.var_a7ce7b03b05c117d.var_45b9bc35935b8f8c = s_bundle.var_45b9bc35935b8f8c ?? 2;
  level.var_a7ce7b03b05c117d.var_14ec711ccd29c5ef = s_bundle.var_14ec711ccd29c5ef ?? 3;
  level.var_a7ce7b03b05c117d.var_30ea75e535bf2fd = s_bundle.var_30ea75e535bf2fd ?? 6;
  level.var_a7ce7b03b05c117d.var_29856c6bbb60d0e1 = s_bundle.var_29856c6bbb60d0e1 ?? 7;
  level.var_a7ce7b03b05c117d.var_703cde2efd2f1788 = s_bundle.var_703cde2efd2f1788 ?? 2;
  level.var_a7ce7b03b05c117d.var_8c0f024cdaeda761 = s_bundle.var_8c0f024cdaeda761 ?? 4;
  level.var_a7ce7b03b05c117d.var_68f2c81e400289c3 = s_bundle.var_68f2c81e400289c3 ?? 4;
  level.var_a7ce7b03b05c117d.var_fc4a4cb62363d558 = s_bundle.var_fc4a4cb62363d558 ?? 6;
  level.var_a7ce7b03b05c117d.var_18ef8d1414769590 = s_bundle.var_18ef8d1414769590 ?? 6;
  level.var_a7ce7b03b05c117d.var_4667142513630ac5 = s_bundle.var_4667142513630ac5 ?? 0.8;
  level.var_a7ce7b03b05c117d.var_703a0f85dec4227a = s_bundle.var_703a0f85dec4227a ?? 2;
  level.var_a7ce7b03b05c117d.var_52829cb7b2eda9f["zombie_hellhound"] = 1;
  level.var_a7ce7b03b05c117d.var_52829cb7b2eda9f["zombie_base"] = 2;
  level.var_a7ce7b03b05c117d.var_52829cb7b2eda9f["zombie_base_armored_heavy"] = 3;
  level.var_a7ce7b03b05c117d.var_52829cb7b2eda9f["zombie_mangler"] = 10;
  level.var_a7ce7b03b05c117d.var_13e8b649020bebdc = [];
  level.var_a7ce7b03b05c117d.var_adf18ea39427107b = [];
  var_13e8b649020bebdc = s_bundle.spawneventlist;
  var_603ef34f57ab1318 = s_bundle.var_b433569b527aa4be;

  if(isDefined(var_13e8b649020bebdc)) {
    foreach(event in var_13e8b649020bebdc) {
      var_17c1eaf0e6c8afb1 = event.var_63268b9c6518a756 ?? "difficulty_easy";
      var_7ba790f80f4b6c43 = event.var_694db219c6fdb726 ?? "easy";

      if(!isDefined(level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[event.var_63268b9c6518a756])) {
        level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1] = spawnStruct();
        level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1].Easy = [];
        level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1].medium = [];
        level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1].hard = [];
      }

      var_e54cf9c07ff5c925 = level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1].Easy.size;
      var_f23937f5d0fe5ad0 = level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1].medium.size;
      var_3ed61c03e2bbfca6 = level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1].hard.size;

      if(var_7ba790f80f4b6c43 == "easy") {
        level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1].Easy[var_e54cf9c07ff5c925] = spawnStruct();
        level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1].Easy[var_e54cf9c07ff5c925].var_3ff9ff3ef6019b = event.var_3ff9ff3ef6019b ?? 0;
        level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1].Easy[var_e54cf9c07ff5c925].var_a1a0c1e4ca788806 = event.var_a1a0c1e4ca788806 ?? "ai_encounter:ai_encounter_spawn_event_easy_green_1";
        continue;
      }

      if(var_7ba790f80f4b6c43 == "medium") {
        level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1].medium[var_f23937f5d0fe5ad0] = spawnStruct();
        level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1].medium[var_f23937f5d0fe5ad0].var_3ff9ff3ef6019b = event.var_3ff9ff3ef6019b ?? 0;
        level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1].medium[var_f23937f5d0fe5ad0].var_a1a0c1e4ca788806 = event.var_a1a0c1e4ca788806 ?? "ai_encounter:ai_encounter_spawn_event_easy_green_1";
        continue;
      }

      if(var_7ba790f80f4b6c43 == "hard") {
        level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1].hard[var_3ed61c03e2bbfca6] = spawnStruct();
        level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1].hard[var_3ed61c03e2bbfca6].var_3ff9ff3ef6019b = event.var_3ff9ff3ef6019b ?? 0;
        level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[var_17c1eaf0e6c8afb1].hard[var_3ed61c03e2bbfca6].var_a1a0c1e4ca788806 = event.var_a1a0c1e4ca788806 ?? "ai_encounter:ai_encounter_spawn_event_easy_green_1";
      }
    }
  }

  level thread function_5443a432bd7cf1aa();
}

function function_3db94790db78ccd() {
  n_players = self.playerparticipants.size;
  var_183e83af30fba9bb = 0;

  switch (self.difficulty) {
    case #"hash_7bb2cd766703d463":
      var_183e83af30fba9bb = n_players - level.var_a7ce7b03b05c117d.var_703cde2efd2f1788;
      break;
    case #"hash_af83e47edfa8900a":
      var_183e83af30fba9bb = n_players - level.var_a7ce7b03b05c117d.var_8c0f024cdaeda761;
      break;
    case #"hash_5343b465e56ec9a4":
      var_183e83af30fba9bb = n_players - level.var_a7ce7b03b05c117d.var_68f2c81e400289c3;
      break;
    case #"hash_651f76c0ad6741ec":
    case #"hash_c0250ffc2e87f2ff":
    case #"hash_c02510fc2e87f492":
      var_183e83af30fba9bb = n_players - level.var_a7ce7b03b05c117d.var_fc4a4cb62363d558;
      break;
  }

  if(var_183e83af30fba9bb >= level.var_a7ce7b03b05c117d.var_cb03e0a6a1cc5a26 && var_183e83af30fba9bb <= level.var_a7ce7b03b05c117d.var_45b9bc35935b8f8c) {
    self.var_9ea004d7ec3cc62d = "easy";
    self.var_183e83af30fba9bb = var_183e83af30fba9bb;
    return;
  }

  if(var_183e83af30fba9bb >= level.var_a7ce7b03b05c117d.var_14ec711ccd29c5ef && var_183e83af30fba9bb <= level.var_a7ce7b03b05c117d.var_30ea75e535bf2fd) {
    self.var_9ea004d7ec3cc62d = "medium";
    self.var_183e83af30fba9bb = var_183e83af30fba9bb;
    return;
  }

  if(var_183e83af30fba9bb >= level.var_a7ce7b03b05c117d.var_29856c6bbb60d0e1) {
    self.var_9ea004d7ec3cc62d = "hard";
    self.var_183e83af30fba9bb = var_183e83af30fba9bb;
    return;
  }

  self.var_9ea004d7ec3cc62d = undefined;
  self.var_183e83af30fba9bb = undefined;
}

function function_1e43f891714fced1(var_8fb6571535ac1544) {
  var_91149671c3ac8b5a = undefined;

  if(var_91149671c3ac8b5a.var_9149d54e22a931cc) {
    self.var_3acd61e6f1debfb0 = 1;

    if(!isDefined(self.difficulty)) {
      point = activity_instance_common::function_776ee11e7acc64a5(self);
      difficulty = region_difficulty_manager::function_e95a73996d4d3229(point);
      self.difficulty = difficulty;
    }

    self.var_d50c53e0b22f9f29 = var_91149671c3ac8b5a.var_2701b606bc061818.var_463edd3181df69bf;
    self.var_15211f2accd16de6 = var_91149671c3ac8b5a.var_2701b606bc061818.var_4a30727fd7100be8;
    self.var_b1aab63f31f2fb4 = var_91149671c3ac8b5a.var_2701b606bc061818.var_596ccbde5fa42b8a;
    self.var_bae1361a6bede532 = var_91149671c3ac8b5a.var_2701b606bc061818.var_32bc0021f67a1494;
    self.var_7ceffb65c95a1edb = var_91149671c3ac8b5a.var_2701b606bc061818.var_6ca8734b4d82c4c4;
    activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_1bf0b0326ca6eaa0, self.type);
    activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_ea487424512f4eef, self.type);
  }
}

function function_1bf0b0326ca6eaa0(var_8fb6571535ac1544) {
  if(self.var_3acd61e6f1debfb0) {
    player_list = var_8fb6571535ac1544.playerlist;

    foreach(player in player_list) {
      if(isPlayer(player)) {
        if(!isDefined(self.difficulty)) {
          difficulty = player.region_difficulty;
          self.difficulty = difficulty;
        }
      }
    }

    function_3db94790db78ccd();
  }
}

function function_ea487424512f4eef(var_8fb6571535ac1544) {
  if(self.var_3acd61e6f1debfb0) {
    function_3db94790db78ccd();
  }
}

function function_5443a432bd7cf1aa() {
  level endon(#"game_ended");

  while(true) {
    foreach(activity in level.activities.instances) {
      if(!isDefined(activity)) {
        continue;
      }

      activitystate = activity_instance_common::getactivitystate(activity);

      if(activity.var_3acd61e6f1debfb0) {
        var_33253100d76951b0 = getdvarint(@ "hash_e7cee129b1a5b6f1", 0);
        var_b990a294c1e74025 = getDvar(@ "hash_469e8ee29337b850", "<dev string:x4c>");

        if(var_33253100d76951b0 > 0) {
          activity.var_183e83af30fba9bb = var_33253100d76951b0;
          activity.var_9ea004d7ec3cc62d = var_b990a294c1e74025;
        }

        if(isDefined(activity.var_9ea004d7ec3cc62d)) {
          activity function_fc149e50d3f3f715();
          activity function_70a051403bc39e6f();
        }
      }
    }

    wait level.var_a7ce7b03b05c117d.updatecooldown;
  }
}

function function_fc149e50d3f3f715() {
  time = gettime();

  if(!isDefined(self.var_c3249016c9b2d44b)) {
    self.var_c3249016c9b2d44b = time;
  }

  if((time - self.var_c3249016c9b2d44b) / 1000 < level.var_a7ce7b03b05c117d.var_73984d317d86e822) {
    return;
  }

  if(!isDefined(self.var_9ea004d7ec3cc62d)) {
    return;
  }

  if(self.var_9ea004d7ec3cc62d == "easy" && self.var_d50c53e0b22f9f29) {
    return;
  } else if(self.var_9ea004d7ec3cc62d == "medium" && self.var_15211f2accd16de6) {
    return;
  } else if(self.var_9ea004d7ec3cc62d == "hard" && self.var_b1aab63f31f2fb4) {
    return;
  } else if(self.var_d50c53e0b22f9f29 && self.var_15211f2accd16de6 && self.var_b1aab63f31f2fb4) {
    return;
  }

  self.var_c3249016c9b2d44b = time;

  if(!isDefined(self.var_79f116698215747f)) {
    self.var_79f116698215747f = [];
  }

  var_f23a552993faa9cc = 0;

  foreach(zombie in self.var_79f116698215747f) {
    if(isalive(zombie)) {
      points = 0;

      if(isDefined(level.var_a7ce7b03b05c117d.var_52829cb7b2eda9f[zombie.subclass])) {
        points = level.var_a7ce7b03b05c117d.var_52829cb7b2eda9f[zombie.subclass];
      }

      var_f23a552993faa9cc += points;
      continue;
    }

    self.var_79f116698215747f = arrayremove(self.var_79f116698215747f, zombie);
  }

  var_183e83af30fba9bb = self.var_183e83af30fba9bb;

  var_33253100d76951b0 = getdvarint(@ "hash_e7cee129b1a5b6f1", 0);

  if(var_33253100d76951b0 > 0) {
    var_183e83af30fba9bb = var_33253100d76951b0;
  }

  var_8c24088d099bba7e = var_183e83af30fba9bb * level.var_a7ce7b03b05c117d.var_63fc9d92535b6c44;

  if(isDefined(level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[self.difficulty])) {
    var_f1f1f7ebd6c44c1a = [];

    if(self.var_9ea004d7ec3cc62d == "easy") {
      var_f1f1f7ebd6c44c1a = level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[self.difficulty].Easy;
    } else if(self.var_9ea004d7ec3cc62d == "medium") {
      var_f1f1f7ebd6c44c1a = level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[self.difficulty].medium;
    } else if(self.var_9ea004d7ec3cc62d == "hard") {
      var_f1f1f7ebd6c44c1a = level.var_a7ce7b03b05c117d.var_13e8b649020bebdc[self.difficulty].hard;
    }
  } else {
    return;
  }

  var_1ce31878e4ed7d16 = var_8c24088d099bba7e - var_f23a552993faa9cc;
  validevents = [];

  foreach(event in var_f1f1f7ebd6c44c1a) {
    if(event.var_3ff9ff3ef6019b <= var_1ce31878e4ed7d16) {
      validevents[validevents.size] = event;
    }
  }

  if(validevents.size > 0) {
    randomindex = randomintrange(0, validevents.size);
    spawnevent = validevents[randomindex];
    spawnpoints = [];

    if(isDefined(self.var_cfaead52cdd5c4ec)) {
      foreach(point in self.var_cfaead52cdd5c4ec) {
        spawnpoints[spawnpoints.size] = point.origin;
      }
    } else {
      spawnpoints[0] = activity_instance_common::function_776ee11e7acc64a5(self);

      foreach(player in self.playerparticipants) {
        spawnpoints[spawnpoints.size] = player.origin;
      }
    }

    var_5620a787856f6f97 = randomintrange(0, spawnpoints.size);
    randompoint = spawnpoints[var_5620a787856f6f97];
    spawn_event("ai_encounter:" + spawnevent.var_a1a0c1e4ca788806, randompoint, 256);
    return;
  }

  return;
}

function spawn_event(var_b146a427a72e6cfa, origin, radius) {
  requestid = namespace_76de21d55cf80789::function_eb8506829193f5eb(var_b146a427a72e6cfa, origin, radius, 1, 0, 1, 1);
  ai_spawn_director::function_71b3c575c1426546(requestid, &function_13806b888a0ef6a0, self);
}

function function_13806b888a0ef6a0(requestid, instance, agent, ai_data) {
  if(isDefined(instance.var_79f116698215747f)) {
    instance.var_79f116698215747f[instance.var_79f116698215747f.size] = agent;
  }
}

function function_70a051403bc39e6f() {
  time = gettime();

  if(!isDefined(self.var_df3ebb562e12c2f3)) {
    self.var_df3ebb562e12c2f3 = time;
  }

  var_183e83af30fba9bb = self.var_183e83af30fba9bb ?? 1;

  var_33253100d76951b0 = getdvarint(@ "hash_e7cee129b1a5b6f1", 0);

  if(var_33253100d76951b0 > 0) {
    var_183e83af30fba9bb = var_33253100d76951b0;
  }

  var_44da36a784f5d411 = level.var_a7ce7b03b05c117d.var_18ef8d1414769590 * var_183e83af30fba9bb * level.var_a7ce7b03b05c117d.var_4667142513630ac5;

  if(var_44da36a784f5d411 < level.var_a7ce7b03b05c117d.var_703a0f85dec4227a) {
    var_44da36a784f5d411 = level.var_a7ce7b03b05c117d.var_703a0f85dec4227a;
  }

  if(!isDefined(self.var_c3249016c9b2d44b)) {
    self.var_c3249016c9b2d44b = time;
  }

  if((time - self.var_df3ebb562e12c2f3) / 1000 < var_44da36a784f5d411) {
    return;
  }

  if(self.var_bae1361a6bede532) {
    return;
  }

  var_26de051f5c2a5eb4 = self.var_7ceffb65c95a1edb;

  iprintlnbold("<dev string:x51>");
}