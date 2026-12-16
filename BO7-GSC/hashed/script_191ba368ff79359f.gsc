/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_191ba368ff79359f.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_3ab6e780a7cbd499;
#using scripts\mp\objective_marker_bundle_helper_mp.gsc;
#using script_5cb6af9395d116c0;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\objidpoolmanager;

#namespace namespace_a92de33d6249d840;

function activity_type_init() {
  setdvarifuninitialized(@ "hash_b19ee4b25ab72a86", 10);
  activity_common::function_944074f3079c1d4e("REV_OB_SCORPIO_UNLOCK", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_SCORPIO_UNLOCK", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_SCORPIO_UNLOCK", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_OB_SCORPIO_UNLOCK", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_SCORPIO_UNLOCK");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_SCORPIO_UNLOCK");
}

function activity_setup() {
  if(isDefined(level.var_5611c21c9d9c23fb)) {
    [[level.var_5611c21c9d9c23fb]]();
  }

  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_9cce94d30c98a2e4 = activity_instance;
  activity_instance.var_d5b96df5e9f41bbc = [];
  var_5deeda051a503a65 = (0, 0, 0);
  var_1ed245980fecc187 = (0, 0, 48);

  if(activity_instance.varianttag == "scorpio_unlock_path_01") {
    level.var_8298d611f5a35dc6 = "path_01";
    var_5deeda051a503a65 = (2, 0, -2.5);
  } else {
    level.var_8298d611f5a35dc6 = "path_02";
    var_1ed245980fecc187 = (0, 0, 38);
    var_5deeda051a503a65 = (-4, 0, -6);
  }

  hud_util::showsplashtoall(#"hash_7cc904385696f218");
  var_ea54c0ab42a167ca = activity_instance activity_instance_common::function_94763020f8207b8b();
  activity_instance.portal = utility::spawn_tag_origin(var_ea54c0ab42a167ca - var_1ed245980fecc187, var_5deeda051a503a65);
  activity_instance.portal forcenetfieldhighlod(1);
  waitframe();
  activity_instance.portal show();
  playFXOnTag(utility::getfx("scorpio_summon_portal"), activity_instance.portal, "tag_origin");
  activity_instance.var_2b49c4c941f17061 = spawn("script_model", var_ea54c0ab42a167ca - (135, 0, 694));
  activity_instance.var_2b49c4c941f17061.angles = (3.8411, 330.489, -165.489);
  activity_instance.var_2b49c4c941f17061 setModel("j_wrist_unlock_geo_high");

  if(activity_instance.varianttag == "scorpio_unlock_path_01") {
    activity_instance.var_6bd599c60e9b36b7 = [utility::spawn_tag_origin(var_ea54c0ab42a167ca + (168, 190, -40)), utility::spawn_tag_origin(var_ea54c0ab42a167ca + (-278, 95, -45)), utility::spawn_tag_origin(var_ea54c0ab42a167ca + (85, -200, -40))];
  } else {
    activity_instance.var_6bd599c60e9b36b7 = [utility::spawn_tag_origin(var_ea54c0ab42a167ca + (168, 190, -40)), utility::spawn_tag_origin(var_ea54c0ab42a167ca + (-278, 95, -55)), utility::spawn_tag_origin(var_ea54c0ab42a167ca + (85, -200, -40))];
  }

  foreach(point in activity_instance.var_6bd599c60e9b36b7) {
    point show();
  }

  activity_instance.portal.var_69f779417e76a2ce = 1;
  activity_instance function_582979b4868e41a9();
  activity_instance.var_2b49c4c941f17061 moveTo(self.var_2b49c4c941f17061.origin + (0, 0, 212), 8, 0.5, 0.5);
  activity_instance thread function_b7ce0244d11308ec(8);
  activity_instance.var_cda3c8ba56eda64a = [createnavobstaclebybounds(var_ea54c0ab42a167ca + (170, 200, 0), (45, 45, 120), (0, 0, 0)), createnavobstaclebybounds(var_ea54c0ab42a167ca + (-255, 90, 0), (70, 50, 120), (0, 0, 0)), createnavobstaclebybounds(var_ea54c0ab42a167ca + (100, -180, 0), (50, 80, 120), (0, 0, 0))];
  activity_instance.var_f533b9e9a7da334c = 0;
  activity_instance.var_72c9af81f93cb508 = 1;
  activity_instance function_f815dfea902de86a();

  if(!isDefined(level.var_4b1635ad61099327)) {
    level callback::add(#"on_ai_killed", &function_a79df92f8487f337, activity_instance);
    level.var_4b1635ad61099327 = 1;
  }

  activity_instance function_971916e2760c9371();

  activity_instance thread function_caa45d1f2340ea3e();

  activity_instance thread function_6991efcaeb78c05b();
}

function function_6991efcaeb78c05b() {
  activity_instance = self;
  activity_instance endon(#"hash_867f4c6864028929");

  if(level.var_a3c598cb6d49cbcd) {
    var_7ba67953c22aec19 = level.var_a3c598cb6d49cbcd.var_a413cd9733d02b97;
  }

  var_1ea021981c85943a = getdvarint(@ "hash_69864e95509992b0", var_7ba67953c22aec19 ?? 0) * 1000;

  while(true) {
    var_9be99611725c332d = int(level.timelimit) * 1000;
    level.var_aa651267740d4cb1 = level.starttime + var_9be99611725c332d - var_1ea021981c85943a;
    remainingtimems = int(max(0, level.var_aa651267740d4cb1 - gettime()));
    time_limit = getdvarint(@ "hash_b19ee4b25ab72a86") * 60 * 1000;

    if(remainingtimems <= time_limit) {
      thread function_6e2b1ae3a162392d(activity_instance);
      activity_instance_common::function_9aeeabe50fc9cc3e(activity_instance);
      return;
    }

    wait 1;
  }
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance notify(#"hash_867f4c6864028929");
  time_limit = getdvarfloat(@ "hash_4f38d2d033840801", 300);
  activity_instance.var_78770bf2c55fe93d = activity_instance activity_instance_common::function_94763020f8207b8b();
  namespace_9085ae059032a84f::updatetimer(time_limit, activity_instance);
  activity_instance namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, 0, 100);
  activity_instance thread function_5f0e1c7e92bea551(time_limit);
  activity_instance thread function_e416295b21688913();
  activity_instance thread function_5fa518f681866f66();
  activity_instance thread function_f489eb7216ae9932();
  activity_instance.var_8acf37bb8e644fd0 = ob_story_mission_utils::function_ab06e28322870f4(activity_instance.var_78770bf2c55fe93d, 1000, level.players);
  activity_instance.var_e2ea023d354f6c8c = [];
  activity_instance.var_e2ea023d354f6c8c[activity_instance.var_e2ea023d354f6c8c.size] = activity_instance.var_8acf37bb8e644fd0;
  requestid = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_ob_scorpio_summon_flood_fill", activity_instance.var_78770bf2c55fe93d, 650, 1, 1, 1, 0);
  ai_spawn_director::function_c99d360d62c49a9c(requestid, &function_c13ecab4cd053555, self);
  ai_spawn_director::function_53289c032f506bb1(requestid, &function_f7a157c435e76b90, self);
  ai_spawn_director::function_71b3c575c1426546(requestid, &function_4cbcfabafb93a321, activity_instance);
  activity_instance.requestid = requestid;
  activity_instance thread function_bd1a9a56942a572();

  activity_instance thread function_e90bb665baff4a2d();

  var_85dd5ca8fd45934c = activity_instance utility::waittill_any_return("scorpio_unlock_complete", "scorpio_unlock_timeout");
  level thread function_6e2b1ae3a162392d(activity_instance);

  if(var_85dd5ca8fd45934c == "scorpio_unlock_timeout") {
    iprintlnbold("<dev string:x24>");

    foreach(player in activity_instance.playerparticipants) {
      player hud_message::showsplash(#"hash_4c8da73c8cf89ab9");
    }

    activity_instance_common::endactivity(activity_instance, 0);
    return;
  }

  iprintlnbold("<dev string:x40>");

  if(level.var_8298d611f5a35dc6 == "path_01") {
    var_9625380be22a94f3 = (13500.6, -1978.49, 23000.2);
  } else if(level.var_8298d611f5a35dc6 == "path_02") {
    var_9625380be22a94f3 = (58993.4, 25661.6, 23770.9);
  }

  var_9e99c8d96f734af8 = function_767584b2d3ddf986(utility::getfx("scorpio_summon_laser"), activity_instance.var_78770bf2c55fe93d - (0, 0, 30), (0, 0, 0), var_9625380be22a94f3);
  playsoundatpos(activity_instance.var_78770bf2c55fe93d, "evt_scorpio_summon_laser_beam");

  if(isDefined(var_9e99c8d96f734af8)) {
    var_9e99c8d96f734af8 forcenetfieldhighlod(1);
  }

  wait 4.5;
  level thread Scorpio::function_2737405cf9fb2a23();
  level thread Scorpio::function_41c0ac831f272407();
  wait 1;
  var_9e99c8d96f734af8 delete();
  hud_util::showsplashtoall(#"hash_464997ab159cab86");
  setomnvar(o "hash_409a00ddf70fe3a3", int(gettime() + 21650));
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_6e2b1ae3a162392d(activity_instance) {
  level callback::remove(#"on_ai_killed", &function_a79df92f8487f337, activity_instance);
  activity_instance function_1b2200b453c1e2a9();
  activity_instance.var_2b49c4c941f17061 moveTo(activity_instance.var_2b49c4c941f17061.origin - (0, 0, 445), 8, 2, 1.2);
  activity_instance thread function_b7ce0244d11308ec(8);

  if(!objidpoolmanager::function_fb05d646a96ed99e(level.var_e54708207546a11a)) {
    level objidpoolmanager::returnobjectiveid(level.var_e54708207546a11a);
  }

  if(activity_instance.var_8acf37bb8e644fd0) {
    activity_instance ob_story_mission_utils::function_352aa3aab98a0618(activity_instance.var_8acf37bb8e644fd0);
  }

  if(isDefined(activity_instance.requestid)) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(activity_instance.requestid, 0, 0);
  }

  activity_instance.var_1a8a17fa2b6570e3 = 1;
  activity_instance namespace_76de21d55cf80789::function_cb88eba0bb17a5e4();
  wait 1;
  activity_instance function_5bca857ec93f34e9();

  foreach(obj in activity_instance.var_cda3c8ba56eda64a) {
    destroynavobstacle(obj);
  }

  foreach(point in activity_instance.var_6bd599c60e9b36b7) {
    point delete();
  }
}

function function_e90bb665baff4a2d() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"scorpio_unlock_complete");

  while(true) {
    if(getdvarint(@ "hash_2c79bf8106ddb5da", 0)) {
      self.var_f533b9e9a7da334c = 100;
      break;
    }

    waitframe();
  }
}

function function_caa45d1f2340ea3e() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"scorpio_unlock_complete");
  var_ea54c0ab42a167ca = activity_instance activity_instance_common::function_94763020f8207b8b();

  while(true) {
    if(getdvarint(@ "hash_c5e11249d8a43d1c", 0)) {
      sphere(var_ea54c0ab42a167ca, 800, (1, 0, 0), 0, 1);
    }

    waitframe();
  }
}

function function_5f0e1c7e92bea551(time_limit) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"scorpio_unlock_complete");
  missiontime = gettime() + time_limit * 1000;

  while(gettime() < missiontime) {
    waitframe();
  }

  activity_instance notify(#"scorpio_unlock_timeout");
}

function function_f815dfea902de86a() {
  activity_instance = self;

  if(!objidpoolmanager::function_fb05d646a96ed99e(level.var_e54708207546a11a)) {
    level objidpoolmanager::returnobjectiveid(level.var_e54708207546a11a);
  }

  bundlexhash = hashcat(%"hash_334a4b8da1c7fd3f", "sat_ob_objectivemarker_scorpio");
  level.var_e54708207546a11a = objective_marker_bundle_helper_mp::mp_createobjectivemarkerfrombundlexhash(bundlexhash);
  objidpoolmanager::update_objective_position(level.var_e54708207546a11a, activity_instance.portal.origin + (0, 0, 500));
  objidpoolmanager::objective_set_play_intro(level.var_e54708207546a11a, 0);
  objidpoolmanager::objective_set_play_outro(level.var_e54708207546a11a, 0);
  function_2b8e3d3ae2a6414a(level.var_e54708207546a11a, 0);
  objective_state(level.var_e54708207546a11a, "active");
  var_69d5f874185e2a53 = function_43b5ed5a14a56573(#"hash_44b3eaaef88d4051", %"hovercard:hovercard_sat_ob_we_scorpio_unlock");
  function_3f1a6a0ae5901866(level.var_e54708207546a11a, var_69d5f874185e2a53);
  function_771fb62e0d43ad8(level.var_e54708207546a11a, &"sat_ob_activities/scorpio_unlock");
  objective_setlabel(level.var_e54708207546a11a, &"sat_ob_activities/scorpio_unlock");
}

function function_971916e2760c9371() {
  activity_instance = self;
  var_cbf2696af3924e4b = activity_instance activity_instance_common::function_94763020f8207b8b();
  var_ccde6f2d6ecb13eb = interaction::register_interact(var_cbf2696af3924e4b, 64, &function_9fd74e7fd03f342f);
  var_ccde6f2d6ecb13eb interaction::function_316e9b54139e4683(&function_6a31d2c15d9a92e1);
  var_ccde6f2d6ecb13eb makeusable();
  var_ccde6f2d6ecb13eb setusableenabled(1);
  var_ccde6f2d6ecb13eb setusepriority(0);
  var_ccde6f2d6ecb13eb sethintdisplayrange(130);
  var_ccde6f2d6ecb13eb setusefov(140);
  var_ccde6f2d6ecb13eb sethintdisplayfov(140);
  var_ccde6f2d6ecb13eb setCursorHint("HINT_BUTTON");
  var_ccde6f2d6ecb13eb setuseholdduration("duration_short");
  var_ccde6f2d6ecb13eb setuserange(128);
}

function function_9fd74e7fd03f342f(player) {
  activity_instance_common::function_46135a69bddfec2c(level.var_9cce94d30c98a2e4);
  self delete();
}

function function_6a31d2c15d9a92e1(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"sat_ob_activities/scorpio_unlock_interact", #type: "HINT_BUTTON"};
}

function private function_582979b4868e41a9() {
  portal = self.portal;

  switch (portal.var_69f779417e76a2ce) {
    case 0:
      portal delete();
      break;
    case 1:
      break;
    case 2:
      foreach(player in self.playerparticipants) {
        earthquake(0.375, 1, player.origin, 100);
        player playRumbleOnEntity("heavy_2s");
      }

      break;
    case 3:
      foreach(player in self.playerparticipants) {
        earthquake(0.375, 1, player.origin, 100);
        player playRumbleOnEntity("heavy_2s");
      }

      break;
    case 4:
      foreach(player in self.playerparticipants) {
        earthquake(0.575, 1.5, player.origin, 100);
        player playRumbleOnEntity("heavy_2s");
      }

      break;
    case 5:
      foreach(player in self.playerparticipants) {
        earthquake(0.775, 2, player.origin, 100);
        player playRumbleOnEntity("heavy_2s");
      }

      break;
    default:
      break;
  }
}

function function_e416295b21688913() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"scorpio_unlock_timeout");

  while(true) {
    if(self.var_f533b9e9a7da334c == 0 && !isDefined(self.var_3e7dc2748a6947da)) {
      self.var_3e7dc2748a6947da = 1;
      self.portal.var_69f779417e76a2ce = 2;
      function_582979b4868e41a9();
      self.var_2b49c4c941f17061 moveTo(self.var_2b49c4c941f17061.origin + (0, 0, 20), 8, 2, 1.2);
      thread function_b7ce0244d11308ec(8);
    } else if(self.var_f533b9e9a7da334c >= 35 && !isDefined(self.var_939d3ccae6cb0669)) {
      self.var_939d3ccae6cb0669 = 1;
      self.portal.var_69f779417e76a2ce = 3;
      function_582979b4868e41a9();
      self.var_2b49c4c941f17061 moveTo(self.var_2b49c4c941f17061.origin + (0, 0, 50), 8, 2, 1.2);
      thread function_b7ce0244d11308ec(8);
    } else if(self.var_f533b9e9a7da334c >= 70 && !isDefined(self.second_threshold_reached)) {
      self.second_threshold_reached = 1;
      self.portal.var_69f779417e76a2ce = 4;
      function_582979b4868e41a9();
      self.var_2b49c4c941f17061 moveTo(self.var_2b49c4c941f17061.origin + (0, 0, 75), 8, 2, 1.2);
      thread function_b7ce0244d11308ec(8);
    } else if(self.var_f533b9e9a7da334c == 100 && !isDefined(self.var_f6ba959ee15b5936)) {
      foreach(agent in self.var_d5b96df5e9f41bbc) {
        agent kill();
      }

      self.var_f6ba959ee15b5936 = 1;
      self.portal.var_69f779417e76a2ce = 5;
      function_582979b4868e41a9();
      self.var_2b49c4c941f17061 moveTo(self.var_2b49c4c941f17061.origin + (0, 0, 100), 8, 2, 1.2);
      thread function_b7ce0244d11308ec(8);
      self.portal utility::delaycall(0.5, &playsound, "evt_scorpio_laser_charge");
      wait 2;
      var_b674133c2da2af8a = ["scorpio_arrival_laser_karm", "scorpio_arrival_laser_mars"];
      overlord::playevent(utility::array_random(var_b674133c2da2af8a), self.playerparticipants);
      wait 4;

      foreach(player in self.playerparticipants) {
        earthquake(0.68, 4, player.origin, 800);
        player playRumbleOnEntity("heavy_2s");
      }

      self notify(#"scorpio_unlock_complete");
      wait 2;
      self.var_2b49c4c941f17061 moveTo(self.var_2b49c4c941f17061.origin - (0, 0, 445), 8, 2, 1.2);
      thread function_b7ce0244d11308ec(8);
      break;
    }

    wait 0.1;
  }
}

function function_5fa518f681866f66() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"scorpio_unlock_timeout");

  while(true) {
    if(activity_instance.var_f533b9e9a7da334c >= 25 && !activity_instance.var_fe372bdcfd986495) {
      activity_instance thread function_84c02e62eb2e78f6(1);
      activity_instance.var_fe372bdcfd986495 = 1;
    } else if(activity_instance.var_f533b9e9a7da334c >= 50 && !activity_instance.var_d4381fa1abcaf44f) {
      activity_instance thread function_84c02e62eb2e78f6(2);
      activity_instance.var_d4381fa1abcaf44f = 1;
    } else if(activity_instance.var_f533b9e9a7da334c >= 75 && !activity_instance.var_c95063e9aefa2728) {
      activity_instance thread function_84c02e62eb2e78f6(3);
      activity_instance.var_c95063e9aefa2728 = 1;
    }

    waitframe();
  }
}

function function_b7ce0244d11308ec(time) {
  activity_instance = self;
  var_ea54c0ab42a167ca = activity_instance activity_instance_common::function_94763020f8207b8b();

  foreach(point in activity_instance.var_6bd599c60e9b36b7) {
    playFXOnTag(utility::getfx("scorpio_summon_dust"), point, "tag_origin");
    playsoundatpos(point.origin, "evt_scorpio_summon_hand_metal");
  }

  wait time;

  foreach(point in activity_instance.var_6bd599c60e9b36b7) {
    stopFXOnTag(utility::getfx("scorpio_summon_dust"), point, "tag_origin");
  }
}

function function_5bca857ec93f34e9() {
  activity_instance = self;

  if(activity_instance.portal) {
    activity_instance.portal.var_69f779417e76a2ce = 0;
    activity_instance function_582979b4868e41a9();
  }

  wait 8;

  if(activity_instance.var_2b49c4c941f17061) {
    activity_instance.var_2b49c4c941f17061 delete();
  }
}

function function_93ca77d755cefe77() {}

function function_84c02e62eb2e78f6(count = 1) {
  activity_instance = self;

  for(i = 0; i < count; i++) {
    requestid = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_ob_scorpio_summon_specials", activity_instance.var_78770bf2c55fe93d, 650, 1, 1, 1, 2);
    ai_spawn_director::function_71b3c575c1426546(requestid, &function_4cbcfabafb93a321, activity_instance);
  }
}

function function_c13ecab4cd053555(requestid, activity_instance) {
  if(activity_instance.var_72c9af81f93cb508) {
    activity_instance.var_72c9af81f93cb508 = 0;
    return 1;
  }
}

function function_f7a157c435e76b90(requestid, activity_instance) {
  if(activity_instance.var_1a8a17fa2b6570e3) {
    return 1;
  }
}

function function_4cbcfabafb93a321(requestid, activity_instance, agent, data) {
  if(isDefined(activity_instance.var_78770bf2c55fe93d)) {
    if(getdvarint(@ "hash_24890fbfc9921ecf", 0)) {
      agent ob_story_mission_utils::function_b29ff7916234a2b5("difficulty5");
    } else {
      agent ob_story_mission_utils::function_b29ff7916234a2b5("difficulty_darkaether");
    }

    agent.var_3467506c99871f30 = 1;
    agent setgoalpos(activity_instance.var_78770bf2c55fe93d, 650);
    activity_instance.var_d5b96df5e9f41bbc[activity_instance.var_d5b96df5e9f41bbc.size] = agent;
    agent function_fa32376aaa88a7a2(agent.origin, 2500);
    agent._blackboard.var_b213ded5043dfa2b = agent.origin;
    agent._blackboard.var_8d11b98561e1eb81 = 100;
    agent._blackboard.var_8d34ab856208146f = 400;
    agent._blackboard.var_6a8c50efac75caa1 = 2500;
    agent.var_6fb8224240879ded = 1;
  }
}

function private function_bd1a9a56942a572() {
  activity_instance = self;
  maxrangesq = 9000000;

  while(true) {
    activity_instance.var_d5b96df5e9f41bbc = utility::array_removedead_or_dying(activity_instance.var_d5b96df5e9f41bbc);

    foreach(agent in activity_instance.var_d5b96df5e9f41bbc) {
      if(isalive(agent) && distancesquared(agent.origin, activity_instance.var_78770bf2c55fe93d) > maxrangesq) {
        agent.var_a13bed1ac47e1b2c = 1;
        agent kill();
      }
    }

    wait 0.25;
  }
}

function private function_a79df92f8487f337(params, activityinstance) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(isDefined(activityinstance) && isDefined(activityinstance.var_653ad5200e4e41a0)) {
    if(arraycontains(activityinstance.var_653ad5200e4e41a0, self)) {
      if(activityinstance.var_f533b9e9a7da334c < 100) {
        increase = 1;

        increase *= getdvarint(@ "hash_9236f1e231afcc7b", 1);

        activityinstance.var_f533b9e9a7da334c = clamp(activityinstance.var_f533b9e9a7da334c + increase, 0, 100);
        var_a6b24ef1d2b8a2ab = self gettagorigin("j_head");
        var_589a7edf76fc7f7e = activityinstance activity_instance_common::function_94763020f8207b8b();
        function_29a54a1adee4df6b(var_a6b24ef1d2b8a2ab, var_589a7edf76fc7f7e + (0, 0, -30));
        waitframe();
        namespace_9085ae059032a84f::updateprogress(activityinstance.var_f533b9e9a7da334c, activityinstance, 100);

        iprintlnbold("<dev string:x5e>" + activityinstance.var_f533b9e9a7da334c + "<dev string:x72>");
      }
    }
  }
}

function function_4bb81c5ff11e8f87() {
  var_d3bf5c32e7a64eb1 = getaispeciesarray("all", "zombie");
  var_41df68291c7d758b = sortbydistancecullbyradius(var_d3bf5c32e7a64eb1, activity_instance_common::function_94763020f8207b8b(), 1000);
  var_653ad5200e4e41a0 = [];

  foreach(zombie in var_41df68291c7d758b) {
    if(zombie.var_3467506c99871f30) {
      var_653ad5200e4e41a0[var_653ad5200e4e41a0.size] = zombie;

      if(!isDefined(zombie.activityinstance)) {
        zombie.activityinstance = self;
      }
    }
  }

  return var_653ad5200e4e41a0;
}

function function_f489eb7216ae9932() {
  self endon(#"scorpio_unlock_complete");
  self endon(#"scorpio_unlock_timeout");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    if(isDefined(self.var_653ad5200e4e41a0)) {
      self.var_8005363b3eea834e = self.var_653ad5200e4e41a0;
    } else {
      self.var_8005363b3eea834e = [];
    }

    self.var_653ad5200e4e41a0 = function_4bb81c5ff11e8f87();
    var_48815cf4b249aec6 = arrayremove(self.var_653ad5200e4e41a0, self.var_8005363b3eea834e);
    var_537c2272f3ebcf9f = arrayremove(self.var_8005363b3eea834e, self.var_653ad5200e4e41a0);

    if(var_48815cf4b249aec6.size > 0) {
      waitframe();

      foreach(zombie in var_48815cf4b249aec6) {
        if(zombie.var_3467506c99871f30) {
          zombie setscriptablepartstate("smoke", "on", 0);
        }
      }
    }

    foreach(zombie in var_537c2272f3ebcf9f) {
      if(isalive(zombie)) {
        if(zombie.var_3467506c99871f30) {
          zombie setscriptablepartstate("smoke", "off", 0);
        }
      }
    }

    wait 0.15;
  }
}

function private function_29a54a1adee4df6b(var_a6b24ef1d2b8a2ab, var_589a7edf76fc7f7e) {
  var_4eb945c7502faebf = utility::spawn_model("tag_origin", var_a6b24ef1d2b8a2ab, (0, 0, 0));
  playFXOnTag(level._effect["vfx_sat_sco_robot_ext_pad_pulse_1"], var_4eb945c7502faebf, "tag_origin");
  distance = distancesquared(var_a6b24ef1d2b8a2ab, var_589a7edf76fc7f7e);
  move_speed = mapfloat(0, 360000, 0.35, 0.65, distance);
  waitframe();
  var_4eb945c7502faebf moveTo(var_589a7edf76fc7f7e, move_speed);
  wait move_speed;
  playsoundatpos(var_4eb945c7502faebf.origin, "evt_scorpio_cradle_trail_impact");
  var_4eb945c7502faebf delete();
}

function function_1b2200b453c1e2a9() {
  foreach(zombie in self.var_653ad5200e4e41a0) {
    if(isalive(zombie) && zombie.var_3467506c99871f30 && zombie getscriptablehaspart("smoke")) {
      zombie setscriptablepartstate("smoke", "off");
    }
  }
}

function function_9002c5d78539d855() {}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  if(!objidpoolmanager::function_fb05d646a96ed99e(level.var_e54708207546a11a)) {
    level objidpoolmanager::returnobjectiveid(level.var_e54708207546a11a);
  }

  if(activity_instance.var_8acf37bb8e644fd0) {
    activity_instance ob_story_mission_utils::function_352aa3aab98a0618(activity_instance.var_8acf37bb8e644fd0);
  }
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
}

function player_left_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}