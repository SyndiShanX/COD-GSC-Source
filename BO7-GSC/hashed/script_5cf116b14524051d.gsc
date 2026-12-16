/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5cf116b14524051d.gsc
**********************************************/

#using script_168d68445d93440c;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\mp\ob\systems\ob_music.gsc;
#using script_3ab6e780a7cbd499;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using script_5fc1b76d5342bc8c;
#using scripts\mp\ob\ob_interactions_util.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using script_78c71390bb3043df;
#using script_96d3ed6f46e10f4;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\objidpoolmanager;

#namespace namespace_21e7498a8ab5c3ff;

function private autoexec __init__system__() {
  system::register(#"hash_59eef5b3511df6f2", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_HEIST", &function_75c6d49759aef11);
}

function function_75c6d49759aef11() {
  activity_common::function_944074f3079c1d4e("REV_OB_HEIST", 0, &function_f2c8d997b412bf3f);
  activity_common::function_944074f3079c1d4e("REV_OB_HEIST", 1, &function_38d5296c5daf4417);
  activity_common::function_944074f3079c1d4e("REV_OB_HEIST", 2, &function_ab484c8d73443cff);
  activity_common::function_944074f3079c1d4e("REV_OB_HEIST", 3, &function_10343a3ea0c9525c);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_2940a6b8c1cc6de, "REV_OB_HEIST");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_72c872e60c393aa9, "REV_OB_HEIST");
  activity_common::function_2dd4f07fa5c3e911("PlayerAbandon", &function_b2dd36041299d0b9, "REV_OB_HEIST");
  scriptable::scriptable_addusedcallbackbypart("heist_computer_station_usable", &function_a5e5a8e5e605833);
}

function function_f2c8d997b412bf3f() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.location = activity_instance_common::function_776ee11e7acc64a5(self);
  self.var_37c8b9effa47207c = level.var_e607236b193eb0c1.var_5992a4946aeeca5a[self.varianttag].region;
  self.difficulty_region = region_difficulty_manager::function_f9fbb630598afdc7(self.location).difficulty;
  namespace_b451b5202140ccde::function_3b7d5e996ba0c975(namespace_4a69edc3725e741::function_e55fda458ce2c4cc(self), self.playerparticipants);
  level namespace_bb51c84aaaa8188f::function_859fd7ab75f367c2(self);
  spatial_zone_container::addspatialzone(self, "crash_site_clean_up_safety_zone");
  waitframe();
  activityjoininteracts = level.activities.var_3a2ba6751c464ab7[self.id] ?? [];

  foreach(var_bbc264f4bd50f301 in activityjoininteracts) {
    var_bbc264f4bd50f301 thread function_b42758c793aaee6(self);
  }

  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_b42758c793aaee6(activity_instance) {
  activity_instance endon(#"ActivityBegin");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_71f9a73a7ad2159a = spawn("noent_volume_trigger_radius", self.origin, 0, 1000, 200);
  var_dbec53c43f819f1f = [];

  while(true) {
    activity_instance.var_71f9a73a7ad2159a waittill(#"trigger", ent);

    if(isPlayer(ent) && player::isreallyalive(ent)) {
      var_984fd6b37ee7aa52 = ent namespace_20068dc888f24d36::function_468428fa3b477b54();
      var_6325f7667bbb354c = arrayremove(var_984fd6b37ee7aa52, var_dbec53c43f819f1f);

      if(var_6325f7667bbb354c.size) {
        var_dbec53c43f819f1f = arraycombineunique(var_dbec53c43f819f1f, var_6325f7667bbb354c);
        activity_instance thread namespace_20068dc888f24d36::function_894ac80e038636c5("wcpveheistbrief", var_6325f7667bbb354c);
      }
    }
  }
}

function function_38d5296c5daf4417() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread namespace_20068dc888f24d36::function_894ac80e038636c5("wcpveheistextract");
  self.var_71f9a73a7ad2159a delete();
  var_464875409387d7d0 = function_2d402f0fc5b7d0ca();
  terminal = var_464875409387d7d0.terminal;

  if(!terminal) {
    assertmsg("<dev string:x24>" + self.varianttag + "<dev string:x76>");
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  terminal setscriptablepartstate(#"heist_computer_station_usable", #"usable");
  terminal interaction::function_316e9b54139e4683(&function_3c3cccff81addd6f);
  terminal function_7653c765b6c7b815();

  foreach(player in self.playerparticipants) {
    terminal enablescriptableplayeruse(player);
  }

  self.terminal = terminal;

  if(!self.terminal.var_82a83a347e616b17) {
    assertmsg("<dev string:x7b>" + self.varianttag + "<dev string:x76>");
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  activity_instance_common::function_c3911b0306ab7c81(self.terminal.var_82a83a347e616b17, "Any", "Cleanup");
  level spatial_zone_container::function_847140d2863dfbf8(self, "music_awareness_zone", terminal.origin, 2500, 1);
  namespace_cf136834c00d8aca::function_4bc378d04ce62e0c(namespace_cf136834c00d8aca::function_4eddd6fc9f54a1cf(), 0);
  self.var_77dc5b8c6d44554d = function_6044ee1af5b60228(self.var_37c8b9effa47207c);

  if(!self.var_77dc5b8c6d44554d) {
    assertmsg("<dev string:xd2>" + self.varianttag + "<dev string:x76>");
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  self.var_8a6344d5141a40a2 = getnoentvolumearray(self.var_186e1a98e3f75769.target, #targetname)[0];
  assert(isDefined(self.var_8a6344d5141a40a2), "<dev string:x124>" + "<dev string:x14c>");
  self.var_cdc0e4d6d9288be8 = self.var_8a6344d5141a40a2.radius;
  level spatial_zone_container::function_847140d2863dfbf8(self, "crash_site_clean_up_safety_zone", self.var_186e1a98e3f75769.origin, 4500, 1);
  namespace_cf136834c00d8aca::function_344620f30a10644d("sat_ob_objectivemarker_heist", 0, 1);
  objidpoolmanager::update_objective_position(namespace_cf136834c00d8aca::function_31b8fcb24e3c7369(), self.terminal.origin + (0, 0, 50));
  objidpoolmanager::function_b525bee82d7796da(namespace_cf136834c00d8aca::function_31b8fcb24e3c7369(), &"sat_ob_activities/objective_terminal_heist");
  thread namespace_cf136834c00d8aca::function_def250a5ceb654c();
  terminal waittill(#"hash_9710056cff4179a");
  level spatial_zone_container::function_a16a7e6ae5875495(self, "music_awareness_zone");
  thread namespace_20068dc888f24d36::function_894ac80e038636c5("wcpveheisthacksuccess");
  namespace_b451b5202140ccde::function_33c02efd4a127b9e(1, self.playerparticipants);
  var_b4ff3dd2c9e34479 = self.var_186e1a98e3f75769.origin ?? self.var_592dc8a2007f64fd.origin;
  level spatial_zone_container::function_847140d2863dfbf8(self, "music_awareness_zone", var_b4ff3dd2c9e34479, 2500, 1);
  objidpoolmanager::update_objective_position(namespace_cf136834c00d8aca::function_31b8fcb24e3c7369(), var_b4ff3dd2c9e34479 + (0, 0, 50));
  objidpoolmanager::function_b525bee82d7796da(namespace_cf136834c00d8aca::function_31b8fcb24e3c7369(), &"sat_ob_activities/objective_crash_site");
  function_43dfaa3b60d4a6();

  if(self.plane) {
    self.plane utility::ent_flag_set("plane_begin_crash");
  }

  self waittill(#"plane_crashed");

  while(!isDefined(self.progress)) {
    wait 0.2;
  }

  thread namespace_20068dc888f24d36::function_894ac80e038636c5("wcpveheistdefend");
  namespace_b451b5202140ccde::function_33c02efd4a127b9e(2, self.playerparticipants);
  self waittill(#"hash_4c4ba1370b04f55f");
  waitframe();
  thread namespace_20068dc888f24d36::function_894ac80e038636c5("wcpveheistsuccess", undefined, undefined, undefined, undefined, &function_7f96e19f991bcc71);
  activity_instance_common::endactivity(self, 1);
}

function function_7f96e19f991bcc71(var_73f4f05f29c6770a) {
  if(var_73f4f05f29c6770a == "wcpveheistsuccess_voss") {
    return ["wcpveheistclapback", "wcpveheistlastword"];
  }
}

function function_43dfaa3b60d4a6() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    self.var_8a6344d5141a40a2 waittill(#"trigger", ent);

    if(!isPlayer(ent) && !ent vehicle::is_vehicle()) {
      continue;
    }

    var_870923de3f1b1804 = arraycontains(self.playerparticipants, ent);

    if(ent vehicle::is_vehicle()) {
      occupants = vehicle_occupancy::function_b6077e40739ebc4b(ent);

      foreach(occupant in occupants) {
        if(isPlayer(occupant) && arraycontains(self.playerparticipants, occupant)) {
          var_870923de3f1b1804 = 1;
          break;
        }
      }
    }

    if(var_870923de3f1b1804) {
      return;
    }
  }
}

function function_3c3cccff81addd6f(usable, player) {
  if(usable.var_1674515c4a4c0655.size) {
    if(arraycontains(usable.var_1674515c4a4c0655, player)) {
      return {
        #string: &"", #type: "HINT_NOICON"};
    } else {
      return {
        #string: &"sat_ob_activities/interaction_hacking_in_progress", #type: "HINT_NOBUTTON"};
    }

    return;
  }

  return {
    #string: &"sat_ob_activities/activity_heist_sky_control", #type: "HINT_NOICON"};
}

function function_2d402f0fc5b7d0ca() {
  activity_class = "Startup";
  activity_type = "REV_OB_QUARANTINE_ZONE";
  region = self.var_37c8b9effa47207c;
  var_cfcf79c2d630c6ca = undefined;
  var_1da035f1ec992705 = 1000;
  var_826c1313b64a03f1 = [];
  activityinstances = level.var_e607236b193eb0c1.activityinstances[activity_class][region.index][activity_type];

  if(activityinstances) {
    foreach(var_9899ba5235e8a178 in activityinstances) {
      var_8d971e69d98dac7f = namespace_f072bc6489450c19::function_b5bdbf846da577f(var_9899ba5235e8a178, []);
      var_4f0209fb4461eb30 = level.activities.instances[var_9899ba5235e8a178.var_3a3565e6799e15ff];

      if(!var_8d971e69d98dac7f && var_4f0209fb4461eb30) {
        var_33e06da9e2967ea3 = var_4f0209fb4461eb30.state;

        if(var_33e06da9e2967ea3 == "Active") {
          if(!isDefined(var_826c1313b64a03f1[0])) {
            var_826c1313b64a03f1[0] = [];
          }

          var_826c1313b64a03f1[0][var_826c1313b64a03f1[0].size] = var_4f0209fb4461eb30;
        } else {
          if(!isDefined(var_826c1313b64a03f1[3])) {
            var_826c1313b64a03f1[3] = [];
          }

          var_826c1313b64a03f1[3][var_826c1313b64a03f1[3].size] = var_4f0209fb4461eb30;
        }

        continue;
      }

      var_b3f693aa93064491 = namespace_f072bc6489450c19::function_714537ed7c463c8c(var_9899ba5235e8a178, []);

      if(var_b3f693aa93064491) {
        if(!isDefined(var_826c1313b64a03f1[1])) {
          var_826c1313b64a03f1[1] = [];
        }

        var_826c1313b64a03f1[1][var_826c1313b64a03f1[1].size] = var_9899ba5235e8a178;
        continue;
      }

      if(!isDefined(var_826c1313b64a03f1[2])) {
        var_826c1313b64a03f1[2] = [];
      }

      var_826c1313b64a03f1[2][var_826c1313b64a03f1[2].size] = var_9899ba5235e8a178;
    }
  }

  for(var_b6d5f7148eff8d8 = 0; var_b6d5f7148eff8d8 <= 3; var_b6d5f7148eff8d8++) {
    candidates = var_826c1313b64a03f1[var_b6d5f7148eff8d8];

    if(!candidates) {
      continue;
    }

    foreach(candidate in candidates) {
      var_df67919bd96d4dcb = candidate.var_441d26d05f86b224 ?? candidate.centerpoint ?? activity_instance_common::function_776ee11e7acc64a5(candidate);
      distance = utility::function_3a444812a9926ec(self.location, var_df67919bd96d4dcb);

      if(distance < var_1da035f1ec992705) {
        var_1da035f1ec992705 = distance;
        var_cfcf79c2d630c6ca = candidate;
      }
    }

    if(var_cfcf79c2d630c6ca) {
      break;
    }
  }

  if(!activity_instance_common::isactivityinstance(var_cfcf79c2d630c6ca)) {
    var_386bb960de9c1578 = {};
    var_386bb960de9c1578.var_d9274cd4b9b9a361 = 1;
    var_386bb960de9c1578.parent = self;
    var_386bb960de9c1578.var_e206e40c465fa7bd = 1;

    if(var_b6d5f7148eff8d8 == 2) {
      var_386bb960de9c1578.var_2fd8956d4905e73 = 1;
    }

    return namespace_f072bc6489450c19::function_d65108bd52726c7c(var_cfcf79c2d630c6ca, var_386bb960de9c1578);
  } else {
    var_bb03486f3c742d9 = var_cfcf79c2d630c6ca.var_622af9ed9146813f.activityresources;
    namespace_10644456bd81b45c::function_2948ca4364d60860(var_bb03486f3c742d9.var_9b8d447f054a4d70, var_bb03486f3c742d9.var_565837295b09914e, var_bb03486f3c742d9.var_70b4e90213acebe3);
  }

  return var_cfcf79c2d630c6ca;
}

function function_a5e5a8e5e605833(instance, part, state, player, bautouse, usestring) {
  instance thread function_25a1fe4c083a9804(player);
}

function private function_25a1fe4c083a9804(player) {
  if(self.var_1674515c4a4c0655.size) {
    return;
  }

  var_fab006cdb4f6e516 = namespace_31d08dfe4cd950ba::function_c7b5806740384a61("earpiece_press_sat_ob", player, 5, self, 1, 1, 1, -1, "ClinkInteractions");

  if(!player || !self) {
    return;
  }

  if(var_fab006cdb4f6e516) {
    self notify(#"hash_9710056cff4179a");
    utility::callsharedfunc(#"gametype", #"hash_6e7ad51030328c8e");
    self setscriptablepartstate(#"heist_computer_station_usable", #"unusable");

    if(self.var_82a83a347e616b17) {
      activity_instance_common::function_32302285cf865c56(self.var_82a83a347e616b17, "Any", "Cleanup");
    }
  }
}

function function_ab484c8d73443cff() {
  level namespace_bb51c84aaaa8188f::function_be4c0727a998b18b(self);

  if(self.terminal && self.terminal getscriptablepartstate(#"heist_computer_station_usable", 0, 1) == #"usable") {
    self.terminal setscriptablepartstate(#"heist_computer_station_usable", #"unusable");

    if(self.terminal.var_82a83a347e616b17) {
      activity_instance_common::function_32302285cf865c56(self.terminal.var_82a83a347e616b17, "Any", "Cleanup");
    }
  }

  if(self.black_box) {
    self.black_box setscriptablepartstate(#"crash_sites_blackbox_hacking_effects", #"off");
    self.black_box function_7653c765b6c7b815();
  }

  namespace_cf136834c00d8aca::function_ba2dcb594e62fac1();
}

function function_10343a3ea0c9525c() {
  level namespace_bb51c84aaaa8188f::function_be4c0727a998b18b(self);

  if(self.terminal && self.terminal getscriptablepartstate(#"heist_computer_station_usable", 0, 1) == #"usable") {
    self.terminal setscriptablepartstate(#"heist_computer_station_usable", #"unusable");

    if(self.terminal.var_82a83a347e616b17) {
      activity_instance_common::function_32302285cf865c56(self.terminal.var_82a83a347e616b17, "Any", "Cleanup");
    }
  }

  namespace_cf136834c00d8aca::function_9e0e140aba771743();
  self.var_8a6344d5141a40a2 = undefined;
}

function function_2940a6b8c1cc6de(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  if(game_utility::function_985c90b550503e0d()) {
    foreach(player in player_list) {
      game_utility::questcircle_showtoplayer(player);

      if(self.terminal) {
        self.terminal enablescriptableplayeruse(player);
      }
    }
  }
}

function function_72c872e60c393aa9(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(game_utility::function_985c90b550503e0d()) {
    foreach(player in player_list) {
      game_utility::questcircle_hidefromplayer(player);

      if(self.terminal) {
        self.terminal disablescriptableplayeruse(player);
      }
    }
  }
}

function function_b2dd36041299d0b9(var_8fb6571535ac1544) {
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcpveheistabandon", var_8fb6571535ac1544.playerlist);
}

function function_6044ee1af5b60228(var_545539b1780cc4a1) {
  var_c2003e3f92950d90 = level.var_e607236b193eb0c1.activityinstances["Activity"][var_545539b1780cc4a1.index]["REV_OB_CRASH_SITES"];
  closestdistancesq = undefined;

  foreach(activityinstance in var_c2003e3f92950d90) {
    var_aa6fef407dc804cc = activityinstance.centerpoint;
    var_f84a31ea6323aac = distancesquared(var_aa6fef407dc804cc, self.var_186e1a98e3f75769.origin);

    if(!closestdistancesq || var_f84a31ea6323aac < closestdistancesq) {
      closestdistancesq = var_f84a31ea6323aac;
      var_27e9a47abc0c3ecf = activityinstance;
    }
  }

  var_35045b55400a7315 = level.var_e607236b193eb0c1.var_559750d3b21f479f["<dev string:x179>"][var_545539b1780cc4a1.index]["<dev string:x182>"][var_27e9a47abc0c3ecf.name];
  var_930c30fb50400a08 = !var_35045b55400a7315 || var_35045b55400a7315.additionalspawndata.var_a460646428aef1f6;
  assert(var_930c30fb50400a08, "<dev string:x195>" + var_27e9a47abc0c3ecf.name + "<dev string:x1ac>");

  return var_27e9a47abc0c3ecf.name;
}

function function_7701932ea75b1d26(message) {
  if(getdvarint(@ "hash_4434b709141d69cc", 0)) {
    assertmsg(message);
  }
}

# /