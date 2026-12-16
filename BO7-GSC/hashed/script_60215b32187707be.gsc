/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_60215b32187707be.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2ac9beb1e2a3768f;
#using script_33603468db56cdce;
#using scripts\mp\agents\agent_utils.gsc;
#using script_50fb9476adfdc82b;
#using script_636bd827a012af12;
#using script_6549c4611bbb9960;
#using script_cea808c219d9690;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_virgo\mp_sat_ob_virgo_audio;

#namespace namespace_71c43420242b7913;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_cb2a85764d5f3a38", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_FREEWAY_PARKOUR";
  activity_common::registeractivitytype("OB_VIRGO_FREEWAY_PARKOUR", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_PARKOUR", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_PARKOUR", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_PARKOUR", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_39eeb8a7e1721de1();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_6ca99a46fdc673c2();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_7b253d2a921e4cbd() {}

function function_39eeb8a7e1721de1() {
  level thread utility::exploder("fx_freeway_inverted");
  level thread utility::exploder("fx_freeway_broken");
  level thread namespace_a445344683b95f2d::function_93593d5e3c494229();
  level thread namespace_61df759ff4848e08::function_4ec71c3da6905745();
  activity_instance = self;
  level.var_7b7cec9f6144798d = "struct_obj_waypoint_freeway_parkour";
}

function function_7801d8ea4e071560() {
  level endon(#"flag_frogger_top");
  level utility::flag_wait("flag_conv_la_freeway_parkour_done");
  wait 15;

  if(!utility::flag("flag_frogger_top")) {
    level utility::flag_set("flag_parkour_vo_climb");
  }
}

function function_6ca99a46fdc673c2() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  thread function_863fd685fef731c5();
  level thread function_bb0cc032561f44f7();
  activity_instance namespace_61df759ff4848e08::function_92a18d0f692a346b("OB_VIRGO_FREEWAY_PARKOUR");
  level.var_7b7cec9f6144798d = "obj_parkour_end";
  thread ob_story_mission_utils::function_56960723e6738b6c("OB_VIRGO_FREEWAY_PARKOUR", level.var_7b7cec9f6144798d, undefined, "obj_waypoint_freeway_canyon_done", undefined, undefined, 0);
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_parkour_start", "flag_parkour_start");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_parkour_vo", "flag_parkour_vo");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_frogger_vo_1", "flag_frogger_la_traffic");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_frogger_vo_2", "flag_frogger_move_quick");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_parkour_cradle_effects", "flag_parkour_cradle_effects");
  level thread function_d5a43c8309204ad0();
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_parkour_top", "flag_parkour_top");
  level utility::flag_wait("flag_parkour_top");
  scene_samuels_overlook = utility::getStruct("scene_samuels_overlook", "targetname");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_frogger_top", "flag_frogger_top");
  level utility::flag_wait("flag_frogger_top");
  assets = [];
  distances = [];
  assets[assets.size] = "sat_wc_cradle_warp_01_alt_vfx";
  distances[distances.size] = 128;
  assets[assets.size] = "sat_wc_cradle_warp_02_alt_vfx";
  distances[distances.size] = 128;
  assets[assets.size] = "sat_wc_cradle_warp_02a_alt_vfx";
  distances[distances.size] = 128;
  assets[assets.size] = "sat_wc_cradle_warp_02b_alt_vfx";
  distances[distances.size] = 128;
  assets[assets.size] = "sat_wc_cradle_warp_02c_alt_vfx";
  distances[distances.size] = 128;
  assets[assets.size] = "sat_wc_cradle_warp_03_alt_vfx";
  distances[distances.size] = 128;

  foreach(player in level.players) {
    player thread utility::player_prestream_assets("virgo_freeway_parkour", "model", assets, distances, -1);
  }

  scene_broken_freeway_drone = utility::getStruct("scene_broken_freeway_drone", "targetname");
  scene_broken_freeway_drone thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  scene_broken_freeway_drone thread scene::play();
  level utility::flag_wait("frogger_move_quick_vo_done");
  scene_samuels_overlook thread scene::play(undefined, "Echo");
  level thread function_47c303dcb5d8568f();
  level thread function_68a648e2bdd820b3();
  waitframe();
  var_bed2aa0a9dabd728 = scene_samuels_overlook scene::get_entity("Samuels");
  var_bed2aa0a9dabd728.team = level.players[0].team;
  level notify(#"hash_323ddea58a826636", var_bed2aa0a9dabd728.team, [var_bed2aa0a9dabd728]);
  level namespace_61df759ff4848e08::function_764ab44db9a7fa96(activity_instance, "OB_VIRGO_FREEWAY_CRASHSITE", "int_memory_jump_02", "flag_virgo_memory_jump_02_done", "flag_frogger_to_crashsite_bink_done", 0, 256);
  level utility::flag_set("flag_frogger_to_crashsite_bink_done");
  level utility::exploder("fx_freeway_crashsite_bc");
  level utility::flag_wait("flag_frogger_to_crashsite_bink_done");
  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("light");
  all_ai = getaiarray();

  foreach(ai in all_ai) {
    if(isalive(ai)) {
      playFX(level._effect["enemy_death_cleanup"], ai.origin);
      ai agent_utils::despawnagent();
    }
  }

  foreach(player in level.players) {
    player utility::function_3097ce0f6896559b("virgo_freeway_parkour");
  }

  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d(level.var_7b7cec9f6144798d);
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_68a648e2bdd820b3() {
  level utility::flag_wait("int_memory_jump_02");

  foreach(player in level.players) {
    player playRumbleOnEntity("heavy_3s");
  }
}

function private function_863fd685fef731c5() {
  level endon(#"game_ended");
  var_41e78632876e7fef = getEntArray("trig_frogger_top", #targetname)[0];

  if(!var_41e78632876e7fef) {
    var_41e78632876e7fef = getnoentvolumearray("trig_frogger_top", #targetname)[0];

    if(!var_41e78632876e7fef) {
      iprintlnbold("<dev string:x24>" + "<dev string:x47>");

      return;
    }
  }

  while(true) {
    var_41e78632876e7fef waittill(#"trigger", data);

    if(isPlayer(data)) {
      level callback::callback(#"hash_364e0967668b1fbf", {
        #player: data
      });
    }

    waitframe();
  }
}

function function_d5a43c8309204ad0() {
  level utility::flag_wait("flag_parkour_cradle_effects");

  foreach(player in level.players) {
    player playRumbleOnEntity("damage_heavy");
  }

  level utility::flag_wait("flag_frogger_la_traffic");

  foreach(player in level.players) {
    player playRumbleOnEntity("damage_heavy");
  }
}

function function_47c303dcb5d8568f() {
  wait 2;
  activateworldevent("lgt_portal_2");
  bm_cradle_portal_clip_02 = getEnt("bm_cradle_portal_clip_02", "targetname");
  level utility::exploder("fx_warp_02");
  bm_cradle_portal_clip_02 namespace_2e934bd8682aa640::function_3c3f27e9fc553deb("flag_frogger_to_crashsite_bink_done");
  wait 1.8;

  foreach(player in level.players) {
    player playRumbleOnEntity("damage_heavy");
  }

  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("light");
}

function function_bb0cc032561f44f7() {
  level thread function_aff93b796c7e3125();
}

function function_5de2d4f73281d8bd() {
  parkour_lightpost_01 = getEnt("parkour_lightpost_01", "targetname");
  parkour_lightpost_02 = getEnt("parkour_lightpost_02", "targetname");
  var_aa51443487c71c68 = getEnt(parkour_lightpost_01.target, "targetname");
  var_aa51443487c71c68 linkTo(parkour_lightpost_01);
  parkour_lightpost_01 thread function_b6a79163c34b7b38();
  wait 2.5;
  var_aa51443487c71c68 = getEnt(parkour_lightpost_02.target, "targetname");
  var_aa51443487c71c68 linkTo(parkour_lightpost_02);
  parkour_lightpost_02 thread function_b6a79163c34b7b38();
}

function function_b6a79163c34b7b38() {
  while(true) {
    self rotateroll(360, 3);
    thread namespace_2e934bd8682aa640::function_7aa4f6f25beab23b();
    self waittill(#"rotatedone");
    wait 3;
  }
}

function function_9e85ed294cde3b82() {
  parkour_floating_signs = getEntArray("parkour_floating_signs", "targetname");

  foreach(sign in parkour_floating_signs) {
    var_38bd75856344a58a = getEnt(sign.target, "targetname");
    var_38bd75856344a58a linkTo(sign);
    var_def68e8d6c25ac6f = randomfloatrange(0.3, 2);
    wait var_def68e8d6c25ac6f;
    sign thread namespace_61df759ff4848e08::function_8099635f87b4d57c();
  }
}

function function_a62a760853d1bd9e() {
  sm_up_and_down_car = getEnt("sm_up_and_down_car", "targetname");
  sm_up_and_down_car thread function_a8ce740371d77e27();
}

function function_a8ce740371d77e27() {
  var_aa51443487c71c68 = getEnt(self.target, "targetname");
  var_aa51443487c71c68 linkTo(self);

  while(true) {
    self movez(-192, 3);
    playFX(level._effect["enemy_vanish"], self.origin);
    wait 3;
    self movez(192, 3);
    playFX(level._effect["enemy_vanish"], self.origin);
    wait 3;
  }
}

function function_fe7871f4841dcce0() {
  sm_right_left_veh = getEnt("sm_right_left_veh", "targetname");
  sm_right_left_veh thread function_bbeeffa3ed9842af();
}

function function_bbeeffa3ed9842af() {
  var_aa51443487c71c68 = getEnt(self.target, "targetname");
  var_aa51443487c71c68 linkTo(self);
  s_right_left_veh_start = utility::getStruct("s_right_left_veh_start", "targetname");
  var_dbb8b196d161395c = utility::getStruct(s_right_left_veh_start.target, "targetname");
  n_move_time = 2;

  while(true) {
    self moveTo(var_dbb8b196d161395c.origin, n_move_time);
    playFX(level._effect["enemy_vanish"], self.origin);
    wait 3;
    self moveTo(s_right_left_veh_start.origin, n_move_time);
    playFX(level._effect["enemy_vanish"], self.origin);
    wait 3;
  }
}

function function_807bd46def2bc358() {
  e_cradle_poof_platform_01 = getEnt("e_cradle_poof_platform_01", "targetname");
  e_cradle_poof_platform_02 = getEnt("e_cradle_poof_platform_02", "targetname");
  e_cradle_poof_platform_03 = getEnt("e_cradle_poof_platform_03", "targetname");
  e_cradle_poof_platform_04 = getEnt("e_cradle_poof_platform_04", "targetname");
  e_cradle_poof_platform_01 thread function_3019c753c5f1b2b0();
  wait 0.5;
  e_cradle_poof_platform_02 thread function_3019c753c5f1b2b0();
  wait 0.5;
  e_cradle_poof_platform_03 thread function_3019c753c5f1b2b0();
  wait 0.5;
  e_cradle_poof_platform_04 thread function_3019c753c5f1b2b0();
}

function function_3019c753c5f1b2b0() {
  if(!isDefined(self)) {
    return;
  }

  self.var_aa51443487c71c68 = getEnt(self.target, "targetname");
  self.var_aa51443487c71c68 linkTo(self);
  self show();
  self solid();
  thread function_99ec5f084bacbc3b();
}

function function_99ec5f084bacbc3b() {
  var_def68e8d6c25ac6f = randomfloatrange(0.3, 2);
  wait var_def68e8d6c25ac6f;
  thread namespace_61df759ff4848e08::function_8099635f87b4d57c();
}

function function_e1d3a064c63da75a(var_6fcf470d42d51f8e, scene_name, delay, start_struct, var_fe41cd39c047e1b9) {
  level endon(#"hash_503414e443f9acca");
  scene_struct = self;

  if(isDefined(delay)) {
    wait delay;
  }

  trig = getEnt(var_6fcf470d42d51f8e, "targetname");

  if(!isDefined(trig)) {
    return;
  }

  trig endon(#"death");
  trig thread function_9fda42f53fa80ebe();

  while(!utility::flag("flag_frogger_to_crashsite_bink_done")) {
    var_d8ecb1495a9e1dd6 = utility::array_random(level.var_a976faa509f1d440);

    if(isDefined(start_struct)) {
      playFX(level._effect["frogger_veh_spawn"], start_struct.origin, anglesToForward(start_struct.angles));
    }

    level thread function_7142d8a8ca809e3b(trig);
    scene_struct scene::play(undefined, var_d8ecb1495a9e1dd6, scene_name);
    trig.var_aee964da3c258a04 = 0;

    if(isDefined(var_fe41cd39c047e1b9)) {
      playFX(level._effect["frogger_veh_spawn"], var_fe41cd39c047e1b9.origin, anglesToForward(var_fe41cd39c047e1b9.angles));
    }

    function_2a8d380fd763c6a9();
  }
}

function function_2a8d380fd763c6a9() {
  if(level.var_d54ad69d2c51a5b0 >= 3) {
    wait_time = level.var_d54ad69d2c51a5b0 * 0.25;
    wait_time = clamp(wait_time, 0, 2);
    wait wait_time;
  }

  waitframe();
}

function function_c672d0e5324b13b3(var_6fcf470d42d51f8e, scene_name, delay, start_struct, var_fe41cd39c047e1b9) {
  level endon(#"hash_503414e443f9acca");
  scene_struct = self;

  if(isDefined(delay)) {
    wait delay;
  }

  trig = getEnt(var_6fcf470d42d51f8e, "targetname");

  if(!isDefined(trig)) {
    return;
  }

  trig thread function_9fda42f53fa80ebe();
  trig endon(#"death");

  while(!utility::flag("flag_frogger_to_crashsite_bink_done")) {
    if(isDefined(start_struct)) {
      playFX(level._effect["frogger_bike_spawn"], start_struct.origin, anglesToForward(start_struct.angles));
    }

    level thread function_7142d8a8ca809e3b(trig);
    scene_struct scene::play(undefined, "motorcycle", scene_name);
    trig.var_aee964da3c258a04 = 0;

    if(isDefined(var_fe41cd39c047e1b9)) {
      playFX(level._effect["frogger_bike_spawn"], var_fe41cd39c047e1b9.origin, anglesToForward(var_fe41cd39c047e1b9.angles));
    }

    function_2a8d380fd763c6a9();
  }
}

function function_7142d8a8ca809e3b(trig) {
  trig endon(#"death");
  wait 0.1;
  trig.var_aee964da3c258a04 = 1;
}

function function_61614eada8760cdc() {
  trig_frogger_lane_01_car_01 = getEnt("trig_frogger_lane_01_car_01", "targetname");
  var_414748e42929aba = "tag_origin";
  trig_frogger_lane_01_car_01.origin = self gettagorigin(var_414748e42929aba);
  trig_frogger_lane_01_car_01.angles = self gettagangles(var_414748e42929aba);
  trig_frogger_lane_01_car_01 enablelinkTo();
  trig_frogger_lane_01_car_01 linkTo(self, var_414748e42929aba, (0, 0, 32), (0, 90, 0));
}

function function_d014ad921c6700c9() {
  trig_frogger_lane_02_car_01 = getEnt("trig_frogger_lane_02_car_01", "targetname");
  var_414748e42929aba = "tag_origin";
  trig_frogger_lane_02_car_01.origin = self gettagorigin(var_414748e42929aba);
  trig_frogger_lane_02_car_01.angles = self gettagangles(var_414748e42929aba);
  trig_frogger_lane_02_car_01 enablelinkTo();
  trig_frogger_lane_02_car_01 linkTo(self, var_414748e42929aba, (0, 0, 32), (0, 90, 0));
}

function function_40efba7a37e2a8ca() {
  trig_frogger_lane_03_car_01 = getEnt("trig_frogger_lane_03_car_01", "targetname");
  var_414748e42929aba = "tag_origin";
  trig_frogger_lane_03_car_01.origin = self gettagorigin(var_414748e42929aba);
  trig_frogger_lane_03_car_01.angles = self gettagangles(var_414748e42929aba);
  trig_frogger_lane_03_car_01 enablelinkTo();
  trig_frogger_lane_03_car_01 linkTo(self, var_414748e42929aba, (0, 0, 32), (0, 90, 0));
}

function function_aca64510e9421707() {
  trig_frogger_lane_04_car_01 = getEnt("trig_frogger_lane_04_car_01", "targetname");
  var_414748e42929aba = "tag_origin";
  trig_frogger_lane_04_car_01.origin = self gettagorigin(var_414748e42929aba);
  trig_frogger_lane_04_car_01.angles = self gettagangles(var_414748e42929aba);
  trig_frogger_lane_04_car_01 enablelinkTo();
  trig_frogger_lane_04_car_01 linkTo(self, var_414748e42929aba, (0, 0, 32), (0, 90, 0));
}

function function_7f0425a8b846569e() {
  trig_frogger_lane_01_moto_01 = getEnt("trig_frogger_lane_01_moto_01", "targetname");
  var_414748e42929aba = "tag_origin";
  trig_frogger_lane_01_moto_01.origin = self gettagorigin(var_414748e42929aba);
  trig_frogger_lane_01_moto_01.angles = self gettagangles(var_414748e42929aba);
  trig_frogger_lane_01_moto_01 enablelinkTo();
  trig_frogger_lane_01_moto_01 linkTo(self, var_414748e42929aba, (0, 0, 32), (0, 90, 0));
}

function function_7f0424a8b846546b() {
  trig_frogger_lane_04_moto_01 = getEnt("trig_frogger_lane_04_moto_01", "targetname");
  var_414748e42929aba = "tag_origin";
  trig_frogger_lane_04_moto_01.origin = self gettagorigin(var_414748e42929aba);
  trig_frogger_lane_04_moto_01.angles = self gettagangles(var_414748e42929aba);
  trig_frogger_lane_04_moto_01 enablelinkTo();
  trig_frogger_lane_04_moto_01 linkTo(self, var_414748e42929aba, (0, 0, 32), (0, 90, 0));
}

function function_aff93b796c7e3125() {
  level.var_a976faa509f1d440 = [];
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "microbus_black";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "microbus_blue";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "microbus_green";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "microbus_grey";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "microbus_red";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "microbus_white";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "microbus_yellow";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "sedan_black";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "sedan_blue";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "sedan_brown";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "sedan_gray";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "sedan_green";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "sedan_red";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "sedan_white";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "hatch_black";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "hatch_blue";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "hatch_brown";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "hatch_red";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "hatch_silver";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "hatch_white";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "hatch_yellow";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "police_lights";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "police_lights";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "police_lights";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "police_lights";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "police_lights";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "police_lights";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "police_lights";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "suv_black";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "suv_blue";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "suv_gray";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "suv_green";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "suv_red";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "suv_white";
  level.var_a976faa509f1d440[level.var_a976faa509f1d440.size] = "suv_yellow";
  level.var_d54ad69d2c51a5b0 = 0;
  var_a66e0b78ae85bac0 = utility::getStruct("struct_lane_01_car_01", "targetname");
  var_a66e0b78ae85bac0 scene::add_spawn_function(&function_61614eada8760cdc);
  var_a66e0e78ae85c159 = utility::getStruct("struct_lane_02_car_01", "targetname");
  var_a66e0e78ae85c159 scene::add_spawn_function(&function_d014ad921c6700c9);
  var_a66e0d78ae85bf26 = utility::getStruct("struct_lane_03_car_01", "targetname");
  var_a66e0d78ae85bf26 scene::add_spawn_function(&function_40efba7a37e2a8ca);
  var_a66e1078ae85c5bf = utility::getStruct("struct_lane_04_car_01", "targetname");
  var_a66e1078ae85c5bf scene::add_spawn_function(&function_aca64510e9421707);
  var_c374b049b88f5f89 = utility::getStruct("struct_lane_01_moto_01", "targetname");
  var_c374b049b88f5f89 scene::add_spawn_function(&function_7f0425a8b846569e);
  var_c374ad49b88f58f0 = utility::getStruct("struct_lane_04_moto_01", "targetname");
  var_c374ad49b88f58f0 scene::add_spawn_function(&function_7f0424a8b846546b);
  start_struct = utility::getStruct("struct_lane_01_fx_start", "targetname");
  var_fe41cd39c047e1b9 = utility::getStruct("struct_lane_01_fx_end", "targetname");
  var_a66e0b78ae85bac0 thread function_e1d3a064c63da75a("trig_frogger_lane_01_car_01", "sat_scene_frogger_lane_01", undefined, start_struct, var_fe41cd39c047e1b9);
  start_struct = utility::getStruct("struct_lane_02_fx_start", "targetname");
  var_fe41cd39c047e1b9 = utility::getStruct("struct_lane_02_fx_end", "targetname");
  var_a66e0e78ae85c159 thread function_e1d3a064c63da75a("trig_frogger_lane_02_car_01", "sat_scene_frogger_lane_02", undefined, start_struct, var_fe41cd39c047e1b9);
  start_struct = utility::getStruct("struct_moto_fx_start", "targetname");
  var_fe41cd39c047e1b9 = utility::getStruct("struct_moto_fx_end", "targetname");
  var_c374b049b88f5f89 thread function_c672d0e5324b13b3("trig_frogger_lane_01_moto_01", "sat_scene_frogger_lane_01", 3, start_struct, var_fe41cd39c047e1b9);
  start_struct = utility::getStruct("struct_lane_03_fx_start", "targetname");
  var_fe41cd39c047e1b9 = utility::getStruct("struct_lane_03_fx_end", "targetname");
  var_a66e0d78ae85bf26 thread function_e1d3a064c63da75a("trig_frogger_lane_03_car_01", "sat_scene_frogger_lane_03", 1.5, start_struct, var_fe41cd39c047e1b9);
  start_struct = utility::getStruct("struct_lane_04_fx_start", "targetname");
  var_fe41cd39c047e1b9 = utility::getStruct("struct_lane_04_fx_end", "targetname");
  var_a66e1078ae85c5bf thread function_e1d3a064c63da75a("trig_frogger_lane_04_car_01", "sat_scene_frogger_lane_04", 0.5, start_struct, var_fe41cd39c047e1b9);
}

function function_9fda42f53fa80ebe() {
  level endon(#"hash_503414e443f9acca");
  self endon(#"death");
  parkour_frogger_start = utility::getStruct("parkour_frogger_start", "targetname");
  parkour_frogger_start_01 = utility::getStruct("parkour_frogger_start_01", "targetname");
  parkour_frogger_start_02 = utility::getStruct("parkour_frogger_start_02", "targetname");
  parkour_frogger_start_03 = utility::getStruct("parkour_frogger_start_03", "targetname");
  parkour_frogger_start_04 = utility::getStruct("parkour_frogger_start_04", "targetname");

  while(true) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent) && self.var_aee964da3c258a04) {
      level.var_d54ad69d2c51a5b0 += 1;
      stun_duration = 1.5;
      playFX(level._effect["enemy_death_cleanup"], ent.origin);
      ent thread shellshock_utility_cpmp::_shellshock(%"sat_ob_virgo_frogger_hit", #"flash", stun_duration, 1, 1500);
      ent playRumbleOnEntity("damage_heavy");
      ent playsoundtoplayer("evt_spawn_frogger_car_hit_2d", ent);
      snd::play("evt_spawn_frogger_car_hit_3d", ent.origin);

      if(!isDefined(ent.var_600507ec1d8676a8)) {
        if(ob::nightmare()) {
          waitframe();
        } else {
          ent.var_600507ec1d8676a8 = 1;
          level thread overlord::playevent("event_la_freeway_rushhour", [ent], 2);
        }
      }

      if(ent == level.players[0]) {
        ent thread function_3b1d7b25990d8f3e(parkour_frogger_start_01, 0.05);
        continue;
      }

      if(ent == level.players[1]) {
        ent thread function_3b1d7b25990d8f3e(parkour_frogger_start_02, 0.05);
        continue;
      }

      if(ent == level.players[2]) {
        ent thread function_3b1d7b25990d8f3e(parkour_frogger_start_03, 0.05);
        continue;
      }

      if(ent == level.players[3]) {
        ent thread function_3b1d7b25990d8f3e(parkour_frogger_start_04, 0.05);
      }
    }
  }
}

function function_3b1d7b25990d8f3e(var_b58eec5c045d9679, wait_time) {
  player = self;
  player endon(#"death");
  player hud_util::fade_out(wait_time, "white");
  player freezecontrols(1);
  coop::teleport_player(player, var_b58eec5c045d9679);
  wait wait_time;
  player hud_util::fade_in(wait_time, "white");
  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("light", 1, player);
  wait 1;
  player freezecontrols(0);
  player playRumbleOnEntity("damage_heavy");
}