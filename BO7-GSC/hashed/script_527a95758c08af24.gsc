/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_527a95758c08af24.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using script_636bd827a012af12;
#using scripts\common\spatial_zone_container.gsc;
#using script_7c5632db7555b4f5;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_fba73d9f6b95e388;

function private autoexec main() {
  level thread init_devgui();
}

function function_e67794b46217642e(name, origin, radius, height) {
  volume = spawn("noent_volume_trigger_radius", origin, 0, radius, height);
  region_difficulty_manager::function_a61740aca4d6e3d4(5, name, volume);
  function_8726f90aa4839eb5(origin[0], origin[1], radius, 5);
  volume game_utility::questcircle_create("Toxin_Bomb_Region_Ob", origin, radius);
  volume game_utility::questcircle_showtoall();
  level function_e73fc853c25ca969(origin, radius);
  var_ff5e5478ff4913a2 = function_92feb781f39c229(origin, radius);

  foreach(zone in var_ff5e5478ff4913a2) {
    function_2a814d41ec6b9609(zone.zoneindex, "difficulty5", 1);
    function_b57e44ce9d93be80(zone.zoneindex);
  }

  params = {
    #radius: radius, #origin: origin
  };
  level callback::callback("activity_nightmare_zone_spawn", params);
}

function function_794686ee5a2eb3b6(origin, radius, var_838c13deb7ace1a1) {
  if(!level.var_cbe23b049f0b0cf3) {
    level.var_cbe23b049f0b0cf3 = throttle::throttle_initialize("ob_activity_explode_ai", 2);
  }

  var_3828802df90e0752 = getaiarrayinradius(origin, radius);

  foreach(agent in var_3828802df90e0752) {
    if(!isDefined(agent)) {
      continue;
    }

    if(agent._blackboard.invehicle && agent._blackboard.currentvehicle && agent._blackboard.currentvehicle vehicle::can_fly() && !agent._blackboard.currentvehicle.var_4327c6b1c1b4c2ae) {
      agent._blackboard.currentvehicle thread function_103ba666933b8aa7(var_838c13deb7ace1a1);
    }

    if(function_e0119152e76c1432(agent)) {
      continue;
    }

    agent.var_a13bed1ac47e1b2c = 1;
    agent.dropweapon = 0;
    agent.nodrop = 1;
    agent kill();
    throttle::throttle_wait_in_queue(level.var_cbe23b049f0b0cf3, self);
  }
}

function private function_103ba666933b8aa7(var_abdeb53ee927dfb4) {
  level endon(#"game_ended");
  self endon(#"entitydeleted");
  self.var_4327c6b1c1b4c2ae = 1;

  if(self hascomponent("c2p")) {
    self removecomponent("c2p");
    waitframe();
  }

  var_545125548edb2a14 = vectorNormalize(self.origin - var_abdeb53ee927dfb4);

  if(!isDefined(self.var_c93e8f2f2f75907f)) {
    self.var_c93e8f2f2f75907f = {};
  }

  self.var_c93e8f2f2f75907f.speed = 300;
  self.var_c93e8f2f2f75907f.acceleration = 60;
  self.var_c93e8f2f2f75907f.deceleration = 120;
  self.var_c93e8f2f2f75907f.angle = var_545125548edb2a14;
  self setmaxpitchroll(180, 180);
  self vehphys_impulse(var_545125548edb2a14, 100, 1);
  self dodamage(self.maxhealth, var_abdeb53ee927dfb4, undefined, undefined, "MOD_EXPLOSIVE");
}

function private function_e0119152e76c1432(agent) {
  if(agent.var_437f238159c83b57) {
    return true;
  }

  if(agent.var_6fb8224240879ded) {
    return true;
  }

  var_fd0b020f1329d81a = agent._blackboard.invehicle && agent._blackboard.currentvehicle vehicle::can_fly();

  if(var_fd0b020f1329d81a) {
    return true;
  }

  return false;
}

function function_33d7c1273681ab9f(center, radius) {
  var_7379076fbd3b40e3 = function_b7791fc29ec2400e(center, radius);
  function_bfdb18324ce2cb8f(var_7379076fbd3b40e3);
  function_973c5321734c3f07(center, radius);
}

function function_b7791fc29ec2400e(center, radius) {
  var_7379076fbd3b40e3 = [];
  var_efb576ab29c8b164 = ["Activity", "Contract", "Startup"];
  var_34630b764e0a025c = region_difficulty_manager::function_f9fbb630598afdc7(center);
  var_97d0de7f57e2ceb1 = var_34630b764e0a025c.index;
  var_e853d7d9e7ac292 = 30;
  var_4d02c5bd1fd97b8b = 0;
  var_e9906c2fbf445b6a = ["REV_OB_STRIKE_BOSS", "REV_OB_RED_FLOOD", "REV_OB_ABOM_HUNT", "REV_OB_LOCKED_IN", "REV_OB_POSSESSED_CONVOY"];

  foreach(activity_class in var_efb576ab29c8b164) {
    foreach(var_97d0de7f57e2ceb1, var_cd69da3f9bcda6d7 in level.var_e607236b193eb0c1.var_559750d3b21f479f[activity_class]) {
      foreach(activity_type, var_1a8e13a5f7fcac80 in var_cd69da3f9bcda6d7) {
        if(arraycontains(var_e9906c2fbf445b6a, activity_type)) {
          continue;
        }

        foreach(activity_instance in var_1a8e13a5f7fcac80) {
          var_4d02c5bd1fd97b8b++;
          var_4d02c5bd1fd97b8b %= var_e853d7d9e7ac292;

          if(var_4d02c5bd1fd97b8b == 0) {
            waitframe();
          }

          var_2d4aa5f55d3c1c84 = spatial_zone_container::function_f7fc3e6c249a8256(activity_instance, "OB_Spacer_Spatial_Zone");

          if(var_2d4aa5f55d3c1c84.size) {
            foreach(var_913f4c7e63bf151f in var_2d4aa5f55d3c1c84) {
              if(distance2d(center, var_913f4c7e63bf151f.origin) <= radius + var_913f4c7e63bf151f.radius) {
                var_7379076fbd3b40e3[var_7379076fbd3b40e3.size] = activity_instance;
                break;
              }
            }
          }

          var_4fe2d491bc9efbff = namespace_f072bc6489450c19::function_ed1dae3a9cce08d2(activity_instance.name);

          foreach(var_99c2b0d0a40bdfae in var_4fe2d491bc9efbff) {
            var_6f9f67561720fbfd = spatial_zone_container::function_f7fc3e6c249a8256(var_99c2b0d0a40bdfae, "OB_Spacer_Spatial_Zone");

            if(var_6f9f67561720fbfd.size) {
              foreach(var_913f4c7e63bf151f in var_6f9f67561720fbfd) {
                if(distance2d(center, var_913f4c7e63bf151f.origin) <= radius + var_913f4c7e63bf151f.radius) {
                  var_7379076fbd3b40e3[var_7379076fbd3b40e3.size] = activity_instance;
                  break;
                }
              }
            }
          }
        }
      }
    }
  }

  var_7ee9a290cba8690 = getentitylessscriptablearray(undefined, undefined, center, radius, "nexus_activity_joiner_phone");

  foreach(starter in var_7ee9a290cba8690) {
    if(starter.activity_instance && starter getscriptablepartstate("nexus_activity_joiner_phone") != "hidden") {
      instance = level.var_e607236b193eb0c1.var_5992a4946aeeca5a[starter.activity_instance.varianttag];

      if(instance) {
        var_7379076fbd3b40e3[var_7379076fbd3b40e3.size] = instance;
      }

      starter setscriptablepartstate(#"nexus_activity_joiner_phone", #"hidden");
    }
  }

  var_7379076fbd3b40e3 = arrayremoveduplicates(var_7379076fbd3b40e3);
  return var_7379076fbd3b40e3;
}

function function_bfdb18324ce2cb8f(activities) {
  var_88f86d1cfc12aa77 = 10;
  var_48ea3e609587fb4a = 0;

  foreach(var_9899ba5235e8a178 in activities) {
    activity_instance = level.activities.instances[var_9899ba5235e8a178.var_3a3565e6799e15ff];
    current_state = activity_instance_common::getactivitystate(activity_instance);

    if(current_state == "Idle") {
      activity_instance.var_e35a77f215b308f0 = 1;
      activity_instance_common::function_9aeeabe50fc9cc3e(activity_instance);
    } else if(current_state == "Active") {
      activity_instance.var_e35a77f215b308f0 = 1;
      activity_instance_common::endactivity(activity_instance, 0);
    } else {
      continue;
    }

    var_9899ba5235e8a178.var_7045a7bcdef0ce48 += 1;
    var_48ea3e609587fb4a++;
    var_48ea3e609587fb4a %= var_88f86d1cfc12aa77;

    if(var_48ea3e609587fb4a == 0) {
      waitframe();
    }
  }
}

function function_973c5321734c3f07(center, radius) {
  if(!utility::issharedfuncdefined(#"hash_ddcc35dd59e0ec14", #"close_doors")) {
    return;
  }

  var_e13ec04d2f71ce73 = [];
  var_455eb3cbb1036b1f = radius * radius;

  foreach(door in level.exfildoors.var_ae6c2f1d694981e5) {
    if(door.activity_instance) {
      var_2d4aa5f55d3c1c84 = spatial_zone_container::function_f7fc3e6c249a8256(door.activity_instance, "OB_Spacer_Spatial_Zone");
    }

    if(var_2d4aa5f55d3c1c84.size) {
      foreach(var_913f4c7e63bf151f in var_2d4aa5f55d3c1c84) {
        if(distance2dsquared(center, var_913f4c7e63bf151f.origin) <= (radius + var_913f4c7e63bf151f.radius) * (radius + var_913f4c7e63bf151f.radius)) {
          var_e13ec04d2f71ce73[var_e13ec04d2f71ce73.size] = door;
          break;
        }
      }

      continue;
    }

    if(distance2dsquared(center, var_913f4c7e63bf151f.origin) <= var_455eb3cbb1036b1f) {
      var_e13ec04d2f71ce73[var_e13ec04d2f71ce73.size] = door;
    }
  }

  level thread utility::callsharedfunc(#"hash_ddcc35dd59e0ec14", #"close_doors", var_e13ec04d2f71ce73);
}

function private function_e73fc853c25ca969(centerpoint = (0, 0, 0), radius = 4000) {
  spatialzonecontainer = spawnStruct();
  spatialzonecontainer.var_8339fb4f2d23dabf = spatial_zone_container::function_bf9b65032b29d653();
  spatial_zone_container::addspatialzone(spatialzonecontainer, "difficultyregion_music_zone");
  spatial_zone_container::function_847140d2863dfbf8(spatialzonecontainer, "difficultyregion_music_zone", centerpoint, radius, 1);
  spatial_zone_container::function_3b687b8681411c9f(spatialzonecontainer, "difficultyregion_music_zone", &function_ad20df9a1e465ec7);
}

function private function_ad20df9a1e465ec7(params) {
  player = params.player;

  if(params.enteredzone) {
    level musicbank_utility::function_5aca66c390aa347d(player, #"hash_ac58d52aba019a59");
    return;
  }

  level musicbank_utility::function_4f253fd35ec68cbc(player, #"hash_ac58d52aba019a59");
}

function function_faeba2b042cc0dd6(activityinstance) {
  if(!isDefined(level.var_4bb5b39b659877ec)) {
    level.var_4bb5b39b659877ec = [];
  }

  level.var_4bb5b39b659877ec[level.var_4bb5b39b659877ec.size] = activityinstance;

  if(level.var_4bb5b39b659877ec.size > 0) {
    foreach(player in level.players) {
      player ob_story_mission_utils::function_6d307def1435e5d5();
    }
  }
}

function function_61aa7b6027b4191e(activityinstance) {
  if(!isDefined(level.var_4bb5b39b659877ec)) {
    level.var_4bb5b39b659877ec = [];
  }

  level.var_4bb5b39b659877ec = arrayremove(level.var_4bb5b39b659877ec, activityinstance);

  if(level.var_4bb5b39b659877ec.size <= 0) {
    foreach(player in level.players) {
      player ob_story_mission_utils::function_2e1c3a1a4f92857d();
    }
  }
}

function private init_devgui() {
  wait 1;
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5d>", "<dev string:x77>", &function_2a30b826a8ddd881);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x96>", "<dev string:xb0>", &function_83e8a0a2b76aa740);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd0>", "<dev string:xe0>", &function_9a9793cc8c575dd4);
  devgui::function_77df7fe7dd273e10();
}

function private function_a5cd5a36ccebe58(name, defaultvalue) {
  return getdvarint(hashcat(@ "hash_f63b29039428a011", name), defaultvalue);
}

function private function_2a30b826a8ddd881() {
  radius = function_a5cd5a36ccebe58("<dev string:xf6>", 5000);
  player = level.players[0];
  origin = utility::drop_to_ground(player.origin);
  var_7379076fbd3b40e3 = function_b7791fc29ec2400e(origin, radius);
  function_bfdb18324ce2cb8f(var_7379076fbd3b40e3);
  function_973c5321734c3f07(origin, radius);
  origin -= (0, 0, 2000);
  function_e67794b46217642e("<dev string:x104>", origin, radius, 10000);
  params = {
    #radius: radius, #origin: origin
  };
  level callback::callback("<dev string:x11c>", params);
}

function private function_83e8a0a2b76aa740() {
  radius = function_a5cd5a36ccebe58("<dev string:x13b>", 5000);
  player = level.players[0];
  origin = utility::drop_to_ground(player.origin);
  cylinder(origin, origin + (0, 0, 10), radius, (0, 1, 0), 0, 1000);
  var_7379076fbd3b40e3 = function_b7791fc29ec2400e(origin, radius);
  function_bfdb18324ce2cb8f(var_7379076fbd3b40e3);
  function_973c5321734c3f07(origin, radius);
}

function private function_9a9793cc8c575dd4() {
  player = level.players[0];
  function_794686ee5a2eb3b6(player.origin, 5000, player.origin);
}

# /