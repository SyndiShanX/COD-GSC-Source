/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_120071a48c5721b9.gsc
**********************************************/

#using script_636bd827a012af12;
#using script_759295c47621f000;
#using scripts\common\ai\aitypes\aries_boss\aries_boss;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;

#namespace mars;

function function_20c2bde95a9e06fb() {}

function function_9a91c078364e2ed9() {
  self.var_4b5ba7899abdcee6 = ["phase_three": 40, "phase_two": 35, "phase_one": 25];
  self.var_1d42ef2fdb0dbb1a = [];
  self.var_1fca27f31170a90d = [];
  self.health = 0;
  self.var_160765f156182cad = 0;
  self.var_7946223663a6d48a = 0;
  var_13ad97044c3b7f07 = level.is_squad_size_small ? 562 : 1125;
  var_147e7301976db302 = level.is_squad_size_small ? 900 : 1800;
  var_776d9247bf70839 = level.is_squad_size_small ? 0 : 1;
  var_1347633df7a6f9c8 = ["tag_weakpoint_1", "tag_weakpoint_2", "tag_weakpoint_3", "tag_weakpoint_4", "tag_weakpoint_5", "tag_weakpoint_6", "tag_weakpoint_7"];
  var_2ef6cdca83fbf000 = utility::create_deck(var_1347633df7a6f9c8, 1, 1);
  var_f129ad26716e3460 = namespace_43842f1ced49a5cb::function_de2c4d2ad5187aa6("mars_vital_point_phase_1", "closed", var_13ad97044c3b7f07, &function_667409c1c0a3e67c, var_776d9247bf70839);
  self.var_1d42ef2fdb0dbb1a["phase_one"] = var_f129ad26716e3460;
  self.var_160765f156182cad += var_f129ad26716e3460.var_c14920fc47f00eb7.size;
  self.health += var_f129ad26716e3460.var_c14920fc47f00eb7.size * var_13ad97044c3b7f07;
  self.var_1fca27f31170a90d["phase_one"] = var_f129ad26716e3460.var_c14920fc47f00eb7.size * var_13ad97044c3b7f07;

  foreach(weakpoint in var_f129ad26716e3460.var_c14920fc47f00eb7) {
    var_80fb0e3ac46b276b = var_2ef6cdca83fbf000 utility::deck_draw();

    if(var_80fb0e3ac46b276b == "tag_weakpoint_7") {
      function_68468729a607ec6f(weakpoint, var_80fb0e3ac46b276b, (0, 0, 128));
      continue;
    }

    function_68468729a607ec6f(weakpoint, var_80fb0e3ac46b276b);
  }

  var_f129ad26716e3460 = namespace_43842f1ced49a5cb::function_de2c4d2ad5187aa6("mars_vital_point_phase_2", "closed", var_13ad97044c3b7f07, &function_667409c1c0a3e67c, var_776d9247bf70839);
  self.var_1d42ef2fdb0dbb1a["phase_two"] = var_f129ad26716e3460;
  self.var_160765f156182cad += var_f129ad26716e3460.var_c14920fc47f00eb7.size;
  self.health += var_f129ad26716e3460.var_c14920fc47f00eb7.size * var_13ad97044c3b7f07;
  self.var_1fca27f31170a90d["phase_two"] = var_f129ad26716e3460.var_c14920fc47f00eb7.size * var_13ad97044c3b7f07;

  foreach(weakpoint in var_f129ad26716e3460.var_c14920fc47f00eb7) {
    var_80fb0e3ac46b276b = var_2ef6cdca83fbf000 utility::deck_draw();

    if(var_80fb0e3ac46b276b == "tag_weakpoint_7") {
      function_68468729a607ec6f(weakpoint, var_80fb0e3ac46b276b, 1);
      continue;
    }

    function_68468729a607ec6f(weakpoint, var_80fb0e3ac46b276b);
  }

  self.var_7946223663a6d48a = self.var_160765f156182cad;
  self.health += 3 * var_147e7301976db302;
  self.var_1fca27f31170a90d["phase_three"] = 3 * var_147e7301976db302;
  self.maxhealth = self.health;
}

function function_68468729a607ec6f(weakpoint, var_80fb0e3ac46b276b, var_adbe80338ae231ef = 0) {
  offset = (0, 0, 0);

  if(var_adbe80338ae231ef) {
    angles = vectortoangles(level.var_1ca811e79d967712.stalk gettagorigin(var_80fb0e3ac46b276b) - level.var_1ca811e79d967712.stalk gettagorigin("j_spinelower"));
    offset = 16 * anglesToForward(angles);
  }

  weakpoint.origin = level.var_1ca811e79d967712.stalk gettagorigin(var_80fb0e3ac46b276b) + offset;
  weakpoint.angles = level.var_1ca811e79d967712.stalk gettagangles(var_80fb0e3ac46b276b);
  weakpoint enablelinkTo();
  weakpoint linktomoveoffset(level.var_1ca811e79d967712.stalk, var_80fb0e3ac46b276b, offset, (0, 0, 0));
}

function function_8596f7e6758b6253() {
  self.var_56e03db0739a3b35 = self.var_1d42ef2fdb0dbb1a["phase_one"];
  self.var_e861aa6522c6c597 = self.var_1fca27f31170a90d["phase_one"];
  self.var_fc1aa1a5ea6eeff8 = self.var_1fca27f31170a90d["phase_two"] + self.var_1fca27f31170a90d["phase_three"];
  self.var_880bf9492790112 = self.var_4b5ba7899abdcee6["phase_one"];
  self.var_f90c07a64fd1b2a1 = self.var_4b5ba7899abdcee6["phase_two"] + self.var_4b5ba7899abdcee6["phase_three"];
  self notify(#"hash_9b98a766b679620b");
  level utility::flag_wait_or_timeout("flag_mars_first_dragon_breath", 20);
  wait randomfloatrange(2, 4);

  foreach(var_43842f1ced49a5cb in self.var_56e03db0739a3b35.var_c14920fc47f00eb7) {
    thread function_650d8e35b59ed2c8(var_43842f1ced49a5cb);
    var_43842f1ced49a5cb thread namespace_43842f1ced49a5cb::set_state("opening", randomfloat(4));
  }

  self.var_56e03db0739a3b35 thread function_a4f2acd26d6cde7c("aries_boss_phaseone_complete");
  wait 4;
  level.var_1ca811e79d967712.var_ab17dbc9f24203b5 = 0;
}

function function_58511065e929f1f2() {
  self.var_56e03db0739a3b35 = self.var_1d42ef2fdb0dbb1a["phase_two"];
  self.var_e861aa6522c6c597 = self.var_1fca27f31170a90d["phase_two"];
  self.var_fc1aa1a5ea6eeff8 = self.var_1fca27f31170a90d["phase_three"];
  self.var_880bf9492790112 = self.var_4b5ba7899abdcee6["phase_two"];
  self.var_f90c07a64fd1b2a1 = self.var_4b5ba7899abdcee6["phase_three"];
  self notify(#"hash_9b98a766b679620b");
  level utility::flag_wait_or_timeout("flag_mars_first_homing_projectile", 20);
  wait randomfloatrange(2, 4);

  foreach(var_43842f1ced49a5cb in self.var_56e03db0739a3b35.var_c14920fc47f00eb7) {
    thread function_650d8e35b59ed2c8(var_43842f1ced49a5cb);
    var_43842f1ced49a5cb thread namespace_43842f1ced49a5cb::set_state("opening", randomfloat(4));
  }

  self.var_56e03db0739a3b35 thread function_a4f2acd26d6cde7c("aries_boss_phasetwo_complete");
  wait 4;
  level.var_1ca811e79d967712.var_ab17dbc9f24203b5 = 0;
}

function function_650d8e35b59ed2c8(var_43842f1ced49a5cb) {
  var_43842f1ced49a5cb waittill(#"hash_17875999f2e2c3f");
  var_fafc46d9de42a55a = var_43842f1ced49a5cb.health;

  while(var_fafc46d9de42a55a >= 0) {
    var_43842f1ced49a5cb utility::waittill_any("notify_weak_point_damaged", "weak_point_destroyed");
    var_c2ae6f5ef29df4c9 = level.var_1ca811e79d967712;

    if(var_fafc46d9de42a55a <= 0) {
      var_c2ae6f5ef29df4c9 notify(#"weak_point_destroyed");

      if(!utility::flag("flag_mars_weak_point_destroyed")) {
        utility::flag_set("flag_mars_weak_point_destroyed");
      }
    }

    var_c2ae6f5ef29df4c9 function_395ca69e4bd74f7b();
  }
}

function function_8ca4dd474c14bf1e(eattacker) {
  if(self.cluster.var_9f0a469e77d5227c > 0) {
    self.cluster notify(#"all_weak_points_in_cluster_destroyed");
  }
}

function function_667409c1c0a3e67c(damage_amount, weapon_object, var_b3cbd266eebbbb50) {
  switch (weapon_object.classname) {
    case #"hash_8cdaf2e4ecfe5b51":
      return 25;
    case #"hash_900cb96c552c5e8e":
      return 15;
    case #"hash_fa24dff6bd60a12d":
      return 30;
    case #"hash_e224d0b635d0dadd":
      return 90;
    case #"hash_6191aaef9f922f96":
      return 100;
    case #"hash_690c0d6a821b42e":
      return 15;
    case #"hash_719417cb1de832b6":
      if(var_b3cbd266eebbbb50 == "MOD_MELEE") {
        return 500;
      } else {
        return 10;
      }
    case #"hash_61e969dacaaf9881":
      return 500;
    case #"hash_ceb3b5150f04b677":
      return 45;
    default:
      return damage_amount;
  }
}

function function_7da2cbf0e84c6adf() {
  foreach(var_43842f1ced49a5cb in self.var_56e03db0739a3b35.var_c14920fc47f00eb7) {
    if(var_43842f1ced49a5cb namespace_43842f1ced49a5cb::get_state() != "inactive") {
      var_43842f1ced49a5cb namespace_43842f1ced49a5cb::set_state("dead");
    }
  }
}

function function_92832edc3452d519() {}

function function_9bc266c82649deef() {
  level callback::add(#"player_spawned", &function_4a8bc5bb2b3bac58);
  function_436a757980a8361a();
}

function function_436a757980a8361a() {
  foreach(player in level.players) {
    if(!isDefined(player.var_71c37977095602df)) {
      player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_mars", self);
      player ob_story_mission_utils::function_e231206f1628d4c6(1);
    }
  }
}

function function_395ca69e4bd74f7b() {
  function_436a757980a8361a();
  var_13ad97044c3b7f07 = level.is_squad_size_small ? int(562) : int(1125);
  var_43be5ac5a6bb28fe = level.is_squad_size_small ? int(900) : int(1800);

  if(isDefined(self.phase)) {
    switch (self.phase) {
      case 1:
        self.health = var_43be5ac5a6bb28fe * 3 + 4 * var_13ad97044c3b7f07;

        foreach(var_43842f1ced49a5cb in self.var_56e03db0739a3b35.var_c14920fc47f00eb7) {
          self.health += max(0, var_43842f1ced49a5cb.health);
        }

        break;
      case 2:
        self.health = var_43be5ac5a6bb28fe * 3;

        foreach(var_43842f1ced49a5cb in self.var_56e03db0739a3b35.var_c14920fc47f00eb7) {
          self.health += max(0, var_43842f1ced49a5cb.health);
        }

        break;
      default:
        var_eb89d5288c31b9e7 = 0;

        foreach(head in self.var_e03a976980256ff1) {
          var_eb89d5288c31b9e7 += head.var_cce7c67ea2da8902;
        }

        self.health = var_eb89d5288c31b9e7;
        break;
    }
  }

  self.health -= self.var_1e0c729a105495d0;
  function_60864d55b669b2a6();

  if(self.health < 200 && !utility::flag("FLAG_MARS_DYING")) {
    utility::flag_set("FLAG_MARS_DYING");
  }

  if(self.health > 0) {
    foreach(player in level.players) {
      player ob_story_mission_utils::function_e231206f1628d4c6(1);
    }

    return;
  }

  foreach(player in level.players) {
    player ob_story_mission_utils::function_3b2d60bb28baec16();
  }
}

function function_f6098d122e2499e3(var_df00f5fbf4a6d195) {
  if(var_df00f5fbf4a6d195) {
    foreach(player in level.players) {
      player ob_story_mission_utils::function_c3ec2281422ef667();
    }

    return;
  }

  foreach(player in level.players) {
    player ob_story_mission_utils::function_8461cd72518a3a5b();
    player ob_story_mission_utils::function_e231206f1628d4c6(1);
  }
}

function function_60864d55b669b2a6() {
  if(self.health <= self.var_1b427daee5caa57c) {
    self.health = self.var_1b427daee5caa57c;

    if(self.phase == 1 || self.phase == 2) {
      function_7da2cbf0e84c6adf();
      self.var_56e03db0739a3b35 notify(#"all_weak_points_in_cluster_destroyed");
      return;
    }

    foreach(head in level.var_1ca811e79d967712.var_e03a976980256ff1) {
      if(head getscriptablehaspart("phase") && head getscriptablepartstate("phase") != "dead") {
        head notify(#"fake_death");
        head aries_boss::function_9f6815fb4ef00ed6(undefined);
      }
    }

    level.var_1ca811e79d967712 notify(#"death");
    utility::flag_set("aries_boss_phasethree_complete");
  }
}

function function_4a8bc5bb2b3bac58(params) {
  self notify(#"hash_ea1516bf570ba6cc");
  self endon(#"hash_ea1516bf570ba6cc");

  if(!self.var_71c37977095602df) {
    ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_mars", level.var_1ca811e79d967712);
    ob_story_mission_utils::function_e231206f1628d4c6(1);
  }
}

function function_74cd7ef1ea300de() {}

function function_a4f2acd26d6cde7c(var_14edd12998ee8ae6) {
  level endon(var_14edd12998ee8ae6);
  var_728b9384e000d915 = utility::create_deck(self.var_c14920fc47f00eb7);

  while(var_728b9384e000d915.index < var_728b9384e000d915.items.size) {
    wait 60;

    do {
      var_43842f1ced49a5cb = var_728b9384e000d915 utility::deck_draw();
      var_37d87b1875872cc1 = var_43842f1ced49a5cb namespace_43842f1ced49a5cb::get_state();
    }
    while(var_37d87b1875872cc1 == "inactive" && var_728b9384e000d915.cycle < 1);

    if(var_728b9384e000d915.cycle >= 1) {
      break;
    }

    var_43842f1ced49a5cb thread function_224f566d4fe5f6b1(40, "weak_point_destroyed");
    var_43842f1ced49a5cb waittill(#"weak_point_destroyed");

    if(!utility::flag("flag_mars_first_weakpoint_destroyed")) {
      level utility::flag_set("flag_mars_first_weakpoint_destroyed");
    }
  }
}

function function_11c81406e9fe90e4() {
  level.var_1ca811e79d967712 endon(#"death");
  result = level.var_1ca811e79d967712 utility::waittill_notify_or_timeout_return("notify_mars_head_damaged", 60);

  if(result == "timeout") {
    foreach(head in level.var_1ca811e79d967712.var_e03a976980256ff1) {
      head thread function_d8b6e51cc83a398c(100, "fake_death");
    }
  }
}

function function_d8b6e51cc83a398c(z_offset, var_e6aa271ec6dd35c0) {
  position = self gettagorigin("tag_spawn_location");
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(position, z_offset, level.players);
  utility::waittill_any_ents(self, var_e6aa271ec6dd35c0);

  if(!objidpoolmanager::function_fb05d646a96ed99e(obj_id)) {
    ob_story_mission_utils::function_356faab252b1720a(obj_id);
  }
}

function function_224f566d4fe5f6b1(z_offset, var_e6aa271ec6dd35c0, tag_name) {
  forward = anglestoup(self.angles);
  position = isDefined(tag_name) ? self gettagorigin(tag_name) : self.origin;
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(position + forward * 75, z_offset, level.players);
  utility::waittill_any_ents(self, var_e6aa271ec6dd35c0, self.cluster, "all_weak_points_in_cluster_destroyed");
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
}

function function_90dcac6256af38b6() {}

function function_83e549c18a3cd0f9(var_b171067dd5489f35, var_d9938ded2cbe2a69, ignore_list, var_39e71bba4254dc31) {
  if(var_b171067dd5489f35.sessionstate == "spectator") {
    return false;
  }

  var_62ddc858cee09ea = physics_createcontents(["physicscontents_clipshot"]);

  if(isDefined(var_39e71bba4254dc31) && utility::hastag(self.model, var_39e71bba4254dc31)) {
    start_pos = self gettagorigin(var_39e71bba4254dc31);
  } else {
    start_pos = self.origin;
  }

  foreach(tag_name in var_d9938ded2cbe2a69) {
    end_pos = var_b171067dd5489f35 gettagorigin(tag_name);

    hit = physics_raycast(start_pos, end_pos, var_62ddc858cee09ea, ignore_list, 0, "physicsquery_any");

    if(!hit) {

      return true;
    }
  }

  return false;
}

function function_b5f8149395dde12a() {}

function function_bf4982196464ad90() {
  while(true) {
    utility::waittill_any_ents_return(self.var_e03a976980256ff1[0], "fake_death", self.var_e03a976980256ff1[1], "fake_death", self.var_e03a976980256ff1[2], "fake_death");
    level utility::flag_set("flag_mars_one_head_killed");

    if(self.var_17ea8813001dfbb2 <= 1) {
      level utility::flag_set("flag_mars_heads_destroyed");
    }

    if(self.var_17ea8813001dfbb2 <= 0) {
      function_f6098d122e2499e3(1);
      self notify(#"death");
      utility::flag_set("aries_boss_phasethree_complete");
    }
  }
}

function function_129528f06c60c25b(var_20ebfda98cd0b70b, start_notify, end_notify) {
  var_20ebfda98cd0b70b waittill(start_notify);

  foreach(e_player in level.players) {
    e_player playsoundtoplayer("evt_aries_boss_phase_scream_intro", e_player);
    e_player thread function_636392f9697c28b7(2.5);
    e_player playRumbleOnEntity("artillery_rumble_heavy");
  }

  var_20ebfda98cd0b70b waittill(end_notify);

  foreach(e_player in level.players) {
    e_player stoprumble("artillery_rumble_heavy");
  }
}

function function_636392f9697c28b7(duration) {
  self endon(#"death");
  self endon(#"disconnect");
  time = 0;
  var_2ae669675a560a26 = 0.1;
  intensity = 0.35;

  while(time < duration && isalive(self)) {
    self earthquakeforplayer(intensity, duration, self.origin, 500);
    time += var_2ae669675a560a26;
    wait var_2ae669675a560a26;
  }
}