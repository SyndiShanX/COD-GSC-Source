/****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\ob\activities\ob_activity_armored_convoy.gsc
****************************************************************/

#using script_1284b3cfbb3c5dff;
#using script_41b44f1eb238e6ff;
#using script_42f1b4ddcbbf98b4;
#using scripts\common\activity_nexus\activity_scriptables.gsc;
#using script_53c2c322b3861114;
#using scripts\mp\loot\common_cache.gsc;
#using script_5f501fbedf0953f;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\activities\ob_activity_vo_utility;

#namespace ob_activity_armored_convoy;

function private autoexec __init__system__() {
  system::register(#"ob_activity_armored_convoy", #"activity_common", &function_7e507f17a2c1ccc0, undefined);
}

function private function_7e507f17a2c1ccc0() {
  activity_common::registeractivitytype("REV_OB_ARMORED_CONVOY", &function_76a121069ca15361);
}

function function_76a121069ca15361() {
  activity_common::function_944074f3079c1d4e("REV_OB_ARMORED_CONVOY", 0, &namespace_f384a0805440e6ab::function_8d04b6e332b104af);
  activity_common::function_944074f3079c1d4e("REV_OB_ARMORED_CONVOY", 1, &function_21f6ca10114ad007);
  activity_common::function_944074f3079c1d4e("REV_OB_ARMORED_CONVOY", 2, &namespace_f384a0805440e6ab::function_aa78d0adc78609ef);
  activity_common::function_944074f3079c1d4e("REV_OB_ARMORED_CONVOY", 3, &namespace_f384a0805440e6ab::function_65cf1a7814dc05cc);
  activity_common::function_944074f3079c1d4e("REV_OB_ARMORED_CONVOY", 4, &namespace_f384a0805440e6ab::function_a02484466dfd0cdb);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_4dcf44cdf76bb5ed, "REV_OB_ARMORED_CONVOY");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &namespace_f384a0805440e6ab::function_d06081717767fc6d, "REV_OB_ARMORED_CONVOY");
  utility::registersharedfunc(#"hash_3d4481e54c199ae4", #"hash_a9b37ef5c1f86827", &function_c17ae5b79de317c7);
  utility::registersharedfunc(#"hash_3d4481e54c199ae4", #"hash_ca89108500931062", &function_ab4bd54e8d6bdd56);
  utility::registersharedfunc(#"hash_3d4481e54c199ae4", #"hash_21865e91bbe91f42", &function_8ad5ad04a4fb83ec);
  utility::registersharedfunc(#"hash_3d4481e54c199ae4", #"hash_9b8883333137f592", &function_d98c440afd38b20);
  utility::registersharedfunc(#"hash_3d4481e54c199ae4", #"playapproachconvoyvo", &function_c3a1d427fbaa5929);
  utility::registersharedfunc(#"hash_3d4481e54c199ae4", #"playengagevo", &function_fe68b6c682b5f13c);
  utility::registersharedfunc(#"hash_3d4481e54c199ae4", #"playvehdestroyedvo", &function_dee09b211f23a6fd);
  utility::registersharedfunc(#"hash_3d4481e54c199ae4", #"onplayerleftactivity", &function_163e42f49383891a);
  utility::registersharedfunc(#"hash_3d4481e54c199ae4", #"hash_a3a16920ec351b48", &namespace_10644456bd81b45c::function_5ff6eedd0b208f48);

  level thread function_195aaa8ed920fb32();
}

function private function_4dcf44cdf76bb5ed(var_8fb6571535ac1544) {
  namespace_f384a0805440e6ab::function_4dcf44cdf76bb5ed(var_8fb6571535ac1544);
  player_list = var_8fb6571535ac1544.playerlist;
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(player_list, 0, 1);
}

function function_c17ae5b79de317c7(var_9d6023f5007b33a6) {
  self.var_8ac4adf7bae6f45a = region_difficulty_manager::function_e95a73996d4d3229(self.var_24bfbee1af3220e3.origin);
  self.difficulty_region = self.var_8ac4adf7bae6f45a;

  if(self.var_8ac4adf7bae6f45a == "difficulty_undefined") {
    self.var_8ac4adf7bae6f45a = getDvar(@ "hash_600f124219762287", "difficulty_easy");
  }

  namespace_f384a0805440e6ab::function_da8ee699f89950b4(var_9d6023f5007b33a6);
}

function function_ab4bd54e8d6bdd56() {
  return namespace_f384a0805440e6ab::function_9dfc1f6914f4a7d5();
}

function function_8ad5ad04a4fb83ec(var_fbc9b9a942a814f9) {
  return namespace_f384a0805440e6ab::function_deb352f09e1247cf(var_fbc9b9a942a814f9);
}

function function_d98c440afd38b20(var_fbc9b9a942a814f9) {
  return namespace_f384a0805440e6ab::function_7fb97e96ec4d15a3(var_fbc9b9a942a814f9);
}

function function_babd34fe09dc1bdc(vehicle) {
  var_33279017460531a0 = spawnscriptable(self.var_ef091d37dff54373, vehicle.origin);

  switch (vehicle vehicle::get_ref()) {
    case % "hash_26998cb1252f2866":
      var_85c1572ce2d3e84b = (-60, 0, -10);
      break;
    case % "hash_e2d0d366f55399e":
      var_85c1572ce2d3e84b = (-50, 0, -10);
      break;
    case % "hash_6fda5ac100dc84e2":
      var_85c1572ce2d3e84b = (-60, 0, 5);
      break;
    default:
      var_85c1572ce2d3e84b = (-50, 0, -10);
      break;
  }

  var_33279017460531a0 utility::scriptable_setparententity(vehicle, var_85c1572ce2d3e84b, (0, 90, 0));
  var_33279017460531a0 setscriptablepartstate("body", #"hash_5c4ff74d9cab10b");

  if(self.regiondifficulty) {
    if(self.var_8ac4adf7bae6f45a == "difficulty_easy") {
      var_49167480b31d844b = 3;
      var_a36a123d827025e1 = self.var_e90fa0d985dd486d;
    } else {
      var_49167480b31d844b = 4;
      var_a36a123d827025e1 = self.var_45008a5d7d3b0506;
    }
  } else {
    var_49167480b31d844b = 3;
    var_a36a123d827025e1 = self.var_e90fa0d985dd486d;
  }

  common_cache::fillcontentsfromlist(var_33279017460531a0, var_a36a123d827025e1, var_49167480b31d844b);
  thread function_52edd3efbbea6116(vehicle);
  vehicle.var_7efd2ef630bd1000 = var_33279017460531a0;
  self.var_8dddd9255c93bd16[self.var_8dddd9255c93bd16.size] = var_33279017460531a0;
}

function function_c3a1d427fbaa5929(activity_instance, player_list) {
  activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcaconvoybrief", player_list);

  foreach(player in player_list) {
    player callback::callback("on_approach_convoy");
  }
}

function function_fe68b6c682b5f13c(activity_instance, var_7e84a1b2d6501f11, attacker) {
  activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcaconvoyfight", [attacker]);

  foreach(player in activity_instance.playerparticipants) {
    player callback::callback("on_engage_convoy");
  }
}

function function_dee09b211f23a6fd(activity_instance, var_8411d4fa278141f1) {
  foreach(player in activity_instance.playerparticipants) {
    player callback::callback("on_destroy_convoy");
  }
}

function function_163e42f49383891a(activity_instance, var_8fb6571535ac1544) {
  if(isDefined(activity_instance) && activity_instance.state != "Ended") {
    activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcaconvoyfail", var_8fb6571535ac1544.playerlist);
  }
}

function function_421792107922fbb2() {
  self endon(#"death_or_disconnect");
  wait 120;
  player = self;

  if(namespace_e81a4357e5094976::function_ccd6521401b8950c(player, 16095)) {
    player utility::ent_flag_clear("quest_s0a1t2_cnvy_approach");
    player utility::ent_flag_clear("quest_s0a1t2_cnvy_engage");
    player utility::ent_flag_clear("quest_s0a1t2_cnvy_vehicledestroyed");
    player utility::ent_flag_clear("quest_s0a1t2_cnvy_closedestconvoy");
  }
}

function private function_52edd3efbbea6116(vehicle) {
  vehicle waittill(#"death");
  waitframe();

  if(isDefined(vehicle.var_7efd2ef630bd1000)) {
    var_283b6edd23a960d9 = 1;
    vehicle.var_7efd2ef630bd1000 utility::scriptable_clearparententity();
    v_angles = vehicle.angles;
    v_pos = vehicle.origin;
    var_f8837bb47fccdf08 = utility::cointoss() ? -90 : 90;
    var_cc24f9924f24eb22 = (96, 0, 0);
    var_1d71d60919352611 = v_angles + (0, var_f8837bb47fccdf08, 0);
    var_953e1ee90c78cb51 = v_pos + rotatevector(var_cc24f9924f24eb22, var_1d71d60919352611);
    var_879211ee042539a6 = getgroundposition(var_953e1ee90c78cb51, 32);
    vehicle.var_7efd2ef630bd1000.origin = var_879211ee042539a6;
    vehicle.var_7efd2ef630bd1000 setscriptablepartstate("body", #"closed_usable");
  }
}

function private function_21f6ca10114ad007() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  scriptable = activity_scriptables::function_e54570745bff582e(self, "sat_ob_armored_convoy_center_objective_marker", self.var_83e013bcaf310285.origin + (0, 0, 90), "ActivityEnd");
  namespace_1d3efb0653be7db7::function_9c6b2d04234d7b5e(self, scriptable);
  scriptable utility::scriptable_setparententity(self.var_83e013bcaf310285, (0, 0, 180), (0, 0, 0));
  namespace_f384a0805440e6ab::function_21f6ca10114ad007();

  if(getdvarint(@ "hash_3a2d4f17dd9ba711", 1)) {
    wait 5;
    thread function_c540f4f71d6dcc79();
  }
}

function private function_c540f4f71d6dcc79() {
  foreach(vehicle in self.var_4b022c263b60c3d2) {
    if(!vehicle vehicle::is_husk()) {
      vehicle physics_registerforcollisioncallback();
    }

    vehicle thread namespace_fc551ddb42d30e0b::function_4b9cb0a28bb6273f();
    vehicle thread namespace_fc551ddb42d30e0b::function_9ce1eb1748c8b4fa();
  }

  utility::waittill_any("activity_ended", "instance_destroyed");

  if(self.var_4b022c263b60c3d2) {
    foreach(vehicle in self.var_4b022c263b60c3d2) {
      if(!vehicle vehicle::is_husk()) {
        vehicle notify(#"hash_1902fa36c8689f67");
        vehicle physics_unregisterforcollisioncallback();
      }
    }
  }
}

function function_195aaa8ed920fb32() {
  wait 5;
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x61>", "<dev string:x88>", &function_a303bf15893d08f1);
  devgui::function_77df7fe7dd273e10();
}

function private function_a303bf15893d08f1() {
  logstring("<dev string:xbb>");
  params = [];
  params[0] = "<dev string:xda>";
  params[1] = "<dev string:xe3>";
  var_4f59973c28f149d6 = [[level.var_690cc31a674a33ec.var_2ca79148edf22998]](params[0], params[1], level.players[0].origin);

  if(isDefined(var_4f59973c28f149d6)) {
    [[level.var_690cc31a674a33ec.var_6af90d5c7779f340]](var_4f59973c28f149d6);
    var_4f59973c28f149d6 thread function_5663e6c947e2dcee();
  }
}

function private function_5663e6c947e2dcee() {
  level endon(#"game_ended");
  pathstruct = utility::getStruct(self.name, "<dev string:xf9>");
  var_336cee9e631eaae = [];
  var_559dc40761d8f91b = 0;
  currentnode = getvehiclenode(pathstruct.script_linkto, "<dev string:x104>");
  var_833008e1b61489db = undefined;
  var_7fcb11a5cd0459fe = undefined;

  while(isDefined(currentnode)) {
    var_336cee9e631eaae[var_336cee9e631eaae.size] = currentnode;

    if(isDefined(currentnode.target)) {
      cachenode = getvehiclenode(currentnode.target, "<dev string:xf9>");

      foreach(node in var_336cee9e631eaae) {
        if(node == cachenode) {
          var_559dc40761d8f91b = 1;
          break;
        }
      }

      if(!var_559dc40761d8f91b) {
        currentnode = cachenode;
      } else {
        currentnode = undefined;
        var_833008e1b61489db = var_336cee9e631eaae[var_336cee9e631eaae.size - 1];
        var_7fcb11a5cd0459fe = cachenode;
      }

      continue;
    }

    currentnode = undefined;
  }

  while(true) {
    for(i = 0; i < var_336cee9e631eaae.size; i++) {
      sphere(var_336cee9e631eaae[i].origin, 30);

      if(i < var_336cee9e631eaae.size - 1) {
        line(var_336cee9e631eaae[i].origin, var_336cee9e631eaae[i + 1].origin);
      }
    }

    if(isDefined(var_833008e1b61489db) && isDefined(var_7fcb11a5cd0459fe)) {
      line(var_833008e1b61489db.origin, var_7fcb11a5cd0459fe.origin);
    }

    waitframe();
  }
}

# /