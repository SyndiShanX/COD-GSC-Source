/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_73df76c4cac28cf7.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using script_3455b106458253e7;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_5fc1b76d5342bc8c;
#using script_60cd1c57e94be8d7;
#using script_78c71390bb3043df;
#using script_7c5632db7555b4f5;
#using script_96d3ed6f46e10f4;
#using scripts\mp\ob\systems\ob_humans.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\scriptable;
#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_spawn;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\mp_agent;
#using scripts\mp\ob\systems\countdown_timer;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\vehicles\damage;

#namespace namespace_64cecdffede848e7;

function private autoexec __init__system__() {
  system::register(#"hash_56713aeb57079a71", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_HEAVY_METAL_HEROES", &activity_type_init);
}

function private activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_HEAVY_METAL_HEROES", 0, &function_a28ae045c0c397d1);
  activity_common::function_944074f3079c1d4e("REV_OB_HEAVY_METAL_HEROES", 1, &function_2e16dc2b421c18b9);
  activity_common::function_944074f3079c1d4e("REV_OB_HEAVY_METAL_HEROES", 2, &function_2412ca6b042f8219);
  activity_common::function_944074f3079c1d4e("REV_OB_HEAVY_METAL_HEROES", 3, &function_cfe6a3cd001f9536);
  activity_common::function_944074f3079c1d4e("REV_OB_HEAVY_METAL_HEROES", 4, &function_c18b8da93eaf0a55);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_HEAVY_METAL_HEROES");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_HEAVY_METAL_HEROES");
  level.var_9d8e0c9c02c4989 = [];
  level callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
  level callback::add(#"hash_8267c353428d4773", &function_a99e7b21fd5b0436);
  level callback::add(#"hash_652eb614ba902b3d", &on_player_damaged);
  level callback::add(#"player_vehicle_enter", &on_enter_vehicle);
  level callback::add(#"player_vehicle_seat_switch", &function_43005fe1b193eff4);
  level callback::add(#"player_vehicle_exit", &function_ae5443addadebb98);
  scriptable::scriptable_adddamagedcallback(&function_a2da7bcece038aa1);
  level.var_f4fbc46e88020267 = throttle::throttle_initialize("hmh_roadblock", 2);
  level.var_2ffc35c0415132de = ["sat_cover_toggleable_decor_barrels_gameplay_red", "sat_cover_toggleable_decor_barrels_kaboom_explosive"];
}

function private function_a28ae045c0c397d1() {
  self.var_c4ba58fd936d79f1 = utility::getStruct(self.varianttag, "targetname");
  var_3f6c82343ef387a4 = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_12aa6de031706445 = 1;
  self.var_4f92c012bae0b7c4 = var_3f6c82343ef387a4.var_95586341dbb46fa4;
  self.var_8145195a546f53ab = var_3f6c82343ef387a4.var_c91e009231ca99ad;
  self.var_cf4fadcab95e9938 = self.var_8145195a546f53ab * 1000;
  self.var_819ac6c47b97e64e = var_3f6c82343ef387a4.var_45b17c8d0e4d491;
  self.var_59e5d4c2cb3eb38f = self.var_819ac6c47b97e64e * 1000;
  self.var_a23534a97e1b8f04 = var_3f6c82343ef387a4.var_ca9e106c1f919d96;
  self.var_f0750406fc5af6bc = var_3f6c82343ef387a4.var_bb6b1bc50574479;
  self.var_d72980167bf0f2c3 = var_3f6c82343ef387a4.var_80ca7fc8a4153a71;
  self.var_a638c66629c8997d = var_3f6c82343ef387a4.var_e598d55ba97f634;
  self.var_9ac5266c981c854b = var_3f6c82343ef387a4.var_81c1400bd01d7f3b;
  self.var_65a2e244df8de586 = var_3f6c82343ef387a4.var_1b94dd92faa770e;
  self.var_202c1f9e662ad308 = var_3f6c82343ef387a4.var_1e2b352bf920ca5f ?? 0.3;
  self.var_dbe9dce9a9150034 = var_3f6c82343ef387a4.var_df604e64e32a980f;
  self.var_a56eb9b345a223ba = var_3f6c82343ef387a4.var_9fea65c33d926ba;
  self.var_c556cae8af7abc1f = var_3f6c82343ef387a4.var_ddd5d36afcd9eded;
  self.var_f4b9f639b94dd3ad = var_3f6c82343ef387a4.var_5e698ecba17ffc7a;
  self.var_3217fef5724ca9e1 = self.var_a23534a97e1b8f04;
  var_7b04d39f32340279 = [];

  foreach(item in var_3f6c82343ef387a4.var_aef281554a89a096) {
    var_7b04d39f32340279[var_7b04d39f32340279.size] = item.scale;
  }

  self.var_7b04d39f32340279 = var_7b04d39f32340279;
  self.var_f648567308f6f6f1 = var_3f6c82343ef387a4.var_40959b72abd17859;
  waitframe();

  if(!function_4114b46f828433c6()) {
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  function_c8ac84756495957b();
  function_44937e6ff656bf80();
  self.var_9765da99aebed4fc = var_3f6c82343ef387a4.var_d9aba775a907834a;
  self.var_687be6fe68eb271f = var_3f6c82343ef387a4.var_20a5d58b9162ec7e;
  self.var_d7db203c5e7660aa = var_3f6c82343ef387a4.var_f0f0395f1d40f725;
  self.var_f7f7f372047a46c = 0;
  self.var_79970d7bc1f331d9 = self.var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_cf08deb3645464d3("reward", "script_noteworthy")[0];
  function_ce5efb1ca4370e9a();
  activity_instance_common::function_46135a69bddfec2c(self);
}

function private function_ce5efb1ca4370e9a() {
  self.var_4f92c012bae0b7c4 = getdvarfloat(@ "hash_c4e01d0b18659d", self.var_4f92c012bae0b7c4);
  self.var_8145195a546f53ab = getdvarint(@ "hash_918213c540012ca", self.var_8145195a546f53ab);
  self.var_cf4fadcab95e9938 = self.var_8145195a546f53ab * 1000;
  self.var_819ac6c47b97e64e = getdvarint(@ "hash_b725a74d2b8ac203", self.var_819ac6c47b97e64e);
  self.var_59e5d4c2cb3eb38f = self.var_819ac6c47b97e64e * 1000;
  self.var_a23534a97e1b8f04 = getdvarint(@ "hash_38776f207650d5dd", self.var_a23534a97e1b8f04);
  self.var_f0750406fc5af6bc = getdvarint(@ "hash_cee0ba27f7e74a05", self.var_f0750406fc5af6bc);
  self.var_d72980167bf0f2c3 = getdvarint(@ "hash_627128632d7765aa", self.var_d72980167bf0f2c3);
  self.var_a638c66629c8997d = getdvarint(@ "hash_f97119e9ab265c00", self.var_a638c66629c8997d);
  self.var_9ac5266c981c854b = getdvarint(@ "hash_361ae7093dd09eb0", self.var_9ac5266c981c854b);
  self.var_65a2e244df8de586 = getdvarint(@ "hash_33a384b23f092915", self.var_65a2e244df8de586);
  self.var_9765da99aebed4fc = getdvarfloat(@ "hash_4ed12a33cdbf41ed", self.var_9765da99aebed4fc);
  self.var_687be6fe68eb271f = getdvarfloat(@ "hash_374c4423a18ecfdc", self.var_687be6fe68eb271f);
  self.var_d7db203c5e7660aa = getdvarfloat(@ "hash_61d050067043a205", self.var_d7db203c5e7660aa);
  self.var_202c1f9e662ad308 = getdvarfloat(@ "hash_1adf623402b1b497", self.var_202c1f9e662ad308);
  self.var_dbe9dce9a9150034 = getdvarint(@ "hash_9e66d5ab916d89db", self.var_dbe9dce9a9150034);
  self.var_a56eb9b345a223ba = getdvarint(@ "hash_8de87ace65585dcf", self.var_a56eb9b345a223ba);
  self.var_c556cae8af7abc1f = getdvarint(@ "hash_99c283a4d762f096", self.var_c556cae8af7abc1f);
  self.var_f648567308f6f6f1 = getdvarfloat(@ "hash_aea8d4cee12d13b6", self.var_f648567308f6f6f1);
  self.var_f4b9f639b94dd3ad = getdvarint(@ "hash_38faa75a6731eed2", self.var_f4b9f639b94dd3ad);
}

function private function_2e16dc2b421c18b9() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  leveldatafordamagestate = vehicle_damage::function_9a9c7f377e631a4d(%"hash_bcbce1d4939f5a", "heavy");
  leveldatafordamagestate.onentercallback = &function_62f7eab2b05c8f8d;
  leveldatafordamagestate.onexitcallback = &function_4be5bdeb29bd3501;
  thread function_6013281b07ba492a();
  var_1026d5cbd70be233 = vehicle_occupancy::function_8a8e1601e7e6610(self.player_vehicle);

  foreach(seat_id in var_1026d5cbd70be233) {
    vehicle_damage::function_1668b048ae097d01(self.player_vehicle vehicle::get_ref(), seat_id, self.var_f648567308f6f6f1);
  }

  driver = self.playerparticipants[0];
  self.player_vehicle vehphys_setdefaultmotion();

  if(isalive(driver)) {
    vehicle_occupancy::enter(self.player_vehicle, "driver", driver, undefined, 1);
  }

  self.var_189945edf6e63711 = namespace_d7fa4530141146a5::function_de87bf7072515cd3("heavy_metal_heroes_vehicle_marker", 0, 1);
  objidpoolmanager::update_objective_onentity(self.var_189945edf6e63711, self.player_vehicle);
  vehicle_interact::allow_use(self.player_vehicle, 1);
  vehicle_occupancy::allow_movement(self.player_vehicle, 0, 0);
  function_16023117256fc000(self.playerparticipants, 0);
  function_6321f29e58ef154e();
  function_16023117256fc000(self.playerparticipants, 1);
  thread function_59da50a9bbfa1f49();
  vehicle_occupancy::allow_movement(self.player_vehicle, 1);
  self.player_vehicle setCanDamage(1);
  function_3fe81445c1c78f72();
  thread function_fc7da81de6dbb375();
  thread function_617f7de8182feb4b();
  thread function_5eff36af7b28c68d();
  thread function_f81a0e3e5a719b44();
  thread function_f6b03a24397ea9de();
  thread function_e4860ec6b0d723d6(self.player_vehicle);

  thread function_237b684c6ea1037c();
  thread function_9876ddc0b58cf048();
  thread function_cbc9bc14f933f7d9();
  thread function_b7696ee98977ca20();
  thread function_7a13d90705d2fbf7();
  thread function_9c73fc3c18d70587();
  thread function_8ecdac488a1def86();
}

function private function_2412ca6b042f8219() {
  level musicbank_utility::function_4f253fd35ec68cbc(self.playerparticipants, #"hash_ce91aeb0ea00cc17");
  activity_succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);

  if(activity_succeeded) {
    thread function_256a9fa66e0ba95a(5);
  } else {
    function_5b73fe0352eea40d();
  }

  self.player_vehicle = undefined;
  thread function_c0928ea17d2e8936(5);
}

function private function_cfe6a3cd001f9536() {
  level musicbank_utility::function_4f253fd35ec68cbc(self.playerparticipants, #"hash_ce91aeb0ea00cc17");

  if(self.player_vehicle) {
    function_5b73fe0352eea40d();
    self.player_vehicle = undefined;
  }

  thread function_c0928ea17d2e8936();
}

function private function_c0928ea17d2e8936(delay_seconds) {
  self notify(#"hash_eb9e612c47559b4c");
  self endon(#"hash_eb9e612c47559b4c");

  if(delay_seconds) {
    wait delay_seconds;
  }

  foreach(var_8a8e5a6ce0f908a6 in self.var_90a5bcff1ae08bd0) {
    var_8a8e5a6ce0f908a6 freescriptable();
  }

  self.var_90a5bcff1ae08bd0 = undefined;

  if(self.var_5aae2ccabea14a1b) {
    self.var_5aae2ccabea14a1b delete();
    self.var_5aae2ccabea14a1b = undefined;
  }

  foreach(item in self.item_array) {
    function_c7f8e8205f2e9b74(item);
  }

  self.item_array = undefined;

  foreach(var_31b3aaa1dbc230dd in self.var_68410a36676b022f) {
    function_6b0cfc2b4aa361e(var_31b3aaa1dbc230dd);
  }

  self.var_68410a36676b022f = undefined;

  if(self.var_3134fd383e28052b) {
    self.var_3134fd383e28052b freescriptable();
    self.var_3134fd383e28052b = undefined;
  }

  foreach(scriptable in self.var_df6dcbdfa7a826c6) {
    throttle::throttle_wait_in_queue(level.var_f4fbc46e88020267, self);
    scriptable setscriptablepartstate(#"state", #"hidden");
    scriptable.var_22ba12bbd764ebed = undefined;
  }

  self.var_df6dcbdfa7a826c6 = undefined;
}

function private function_d8467e758ce7e501(paramstruct, var_28f126819639413f) {
  activity_instance = paramstruct.activityinstance;

  if(activity_instance.type != "REV_OB_HEAVY_METAL_HEROES") {
    if(var_28f126819639413f.player_vehicle && function_9bdeefb2e4311e78(self, var_28f126819639413f.player_vehicle)) {
      return false;
    }
  }

  return true;
}

function private player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    guid = player player::getuniqueid();
    level.var_9d8e0c9c02c4989[guid] = self;
    level musicbank_utility::function_5aca66c390aa347d(player, #"hash_ce91aeb0ea00cc17");
    player thread function_ccde296b9b7df9e9(self);
    player setclientomnvar("ui_ob_enable_hmh_boost_prompt", 1);
    player setclientomnvar("ui_ob_hmh_show_slow_warning_level", self.var_82083df3b393929 ?? 0);
    player.var_753b31fc1dd0e162 = 1;
    player callback::add(#"hash_caf9b33006ac87e0", &function_d8467e758ce7e501, self);
  }

  if(self.var_91caabbb915d5a7d) {
    function_16023117256fc000(player_list, 1);
  }
}

function private player_left_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    guid = player player::getuniqueid();
    level.var_9d8e0c9c02c4989[guid] = undefined;
    player notify(#"hash_2860f566072a9669");
    player setclientomnvar("ui_ob_enable_hmh_boost_prompt", 0);
    player setclientomnvar("ui_ob_hmh_show_slow_warning_level", 0);
    player setclientomnvar("ui_ob_hmh_show_pre_race_text", 0);
    player setclientomnvar("ui_cranked_meter_is_shown", 0);
    player setclientomnvar("ui_match_start_countdown", 0);
    player setclientomnvar("ui_ob_hmh_time_gain_roadblock", 0);
    player setclientomnvar("ui_ob_hmh_time_gain_enemy", 0);
    player thread countdown_timer::close("ob_hmh_timer");
    player.var_753b31fc1dd0e162 = undefined;
    level musicbank_utility::function_4f253fd35ec68cbc(player, #"hash_ce91aeb0ea00cc17");
    player callback::remove(#"hash_caf9b33006ac87e0", &function_d8467e758ce7e501, self);
  }

  function_16023117256fc000(player_list, 0);
}

function private function_4114b46f828433c6() {
  var_d8b98e445a72f35b = level.activities.var_3a2ba6751c464ab7[self.id] ?? [];
  assert(var_d8b98e445a72f35b.size == 1);
  self.var_1aac04eb84ce70f1 = var_d8b98e445a72f35b[0];
  var_465b20e0d8be9bfd = self.var_1aac04eb84ce70f1.origin;
  var_79858549043f6653 = self.var_1aac04eb84ce70f1.angles;
  vehicle_ref = % "hash_bcbce1d4939f5a";
  spawn_data = {
    #triggerrecycle: 1, #var_499a16b493ff31ed: 1, #initai: 0, #team: "neutral", #angles: var_79858549043f6653, #origin: var_465b20e0d8be9bfd
  };
  spawn_data vehicle_spawn::prevent_respawn();
  var_8f7147b897fe2336 = {};
  self.player_vehicle = namespace_10644456bd81b45c::function_5ff6eedd0b208f48(vehicle_ref, spawn_data, var_8f7147b897fe2336);

  if(!self.player_vehicle) {
    logstring("Failed to spawn player vehicle for Heavy Metal Heroes activity.");
    return false;
  }

  self.player_vehicle vehphys_forcekeyframedmotion();
  self.player_vehicle.dontspawnhusk = 1;
  damage::set_post_mod_damage_callback(%"hash_bcbce1d4939f5a", &modify_vehicle_damage);
  self.player_vehicle setCanDamage(0);
  self.player_vehicle.var_62e4bd208b6ff33c = self;
  self.player_vehicle.var_8104535d1b0b4e4 = 1;
  vehicle_interact::allow_use(self.player_vehicle, 0);
  self.var_1aac04eb84ce70f1 utility::scriptable_setparententity(self.player_vehicle, (0, 0, 0), (0, 0, 0));
  self.var_52e85481ff75e41e = self.player_vehicle getlinkedscriptableinstance();
  self.var_52e85481ff75e41e interaction::function_316e9b54139e4683(&function_ea9e27f5ec5eab06);
  return true;
}

function private function_c8ac84756495957b() {
  start_points = self.var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_cf08deb3645464d3("start_point", "script_noteworthy");
  assert(start_points.size == 1);
  self.start_point = start_points[0];
  var_abfb5370fd69f73f = self.start_point;
  self.var_cc9928f61497edbc = [];

  while(var_abfb5370fd69f73f.target) {
    self.var_cc9928f61497edbc[self.var_cc9928f61497edbc.size] = var_abfb5370fd69f73f;
    var_abfb5370fd69f73f = utility::getStruct(var_abfb5370fd69f73f.target, "targetname");
  }

  self.var_cc9928f61497edbc[self.var_cc9928f61497edbc.size] = var_abfb5370fd69f73f;
  self.end_point = var_abfb5370fd69f73f;
}

function private function_44937e6ff656bf80() {
  var_8694ea0dcc041470 = self.var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_cf08deb3645464d3("goal_ramp_point", "script_noteworthy");

  if(var_8694ea0dcc041470.size >= 1) {
    goal_ramp_point = var_8694ea0dcc041470[0];
    self.var_3134fd383e28052b = spawnscriptable("heavy_metal_heroes_goal_ramp", goal_ramp_point.origin, goal_ramp_point.angles);
    return;
  }

  self.var_3134fd383e28052b = spawnscriptable("heavy_metal_heroes_goal_ramp", self.end_point.origin, self.end_point.angles);
}

function private function_c18b8da93eaf0a55() {
  return self.player_vehicle.origin;
}

function private function_6321f29e58ef154e() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_91caabbb915d5a7d = 0;
  wait 2.2;
  var_a979c5baab5ea957 = 30;
  var_67548756b46dc539 = 3;

  while(var_a979c5baab5ea957) {
    var_61befe477d2de25a = [];

    foreach(player in self.playerparticipants) {
      if(function_9bdeefb2e4311e78(player, self.player_vehicle)) {
        var_61befe477d2de25a[var_61befe477d2de25a.size] = player;
      }
    }

    if(var_61befe477d2de25a.size == self.playerparticipants.size) {
      break;
    }

    foreach(player in self.playerparticipants) {
      if(!player scripted_widgets::is_active("ob_hmh_timer")) {
        player thread countdown_timer::create("ob_hmh_timer", "scripted_widget_countdown_banner_sat_ob_hmh", var_a979c5baab5ea957, undefined, &"SAT_OB_ACTIVITIES/CONTRACT_HEAVY_METAL_HEROES_CALLING_COUNTDOWN_HINT");
      }
    }

    wait 1;
    var_a979c5baab5ea957 -= 1;
  }

  foreach(player in self.playerparticipants) {
    player thread countdown_timer::close("ob_hmh_timer");
  }

  self notify(#"hash_d924268aebc6524e");

  while(var_67548756b46dc539) {
    foreach(player in self.playerparticipants) {
      player setclientomnvar("ui_match_start_countdown", var_67548756b46dc539);
    }

    wait 1;
    var_67548756b46dc539 -= 1;
  }

  foreach(player in self.playerparticipants) {
    player setclientomnvar("ui_ob_hmh_show_pre_race_text", 1);
    player setclientomnvar("ui_match_start_countdown", 0);
    player utility::delaycallendon(1, "death_or_disconnect", &setclientomnvar, "ui_ob_hmh_show_pre_race_text", 0);
  }

  self notify(#"hash_e20ad79d53e5b105");
  self.var_91caabbb915d5a7d = 1;
}

function private function_617f7de8182feb4b() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"hash_27aecde850607f6b");
  assert(self.var_3217fef5724ca9e1 > 0);

  while(self.var_3217fef5724ca9e1 > 0 && self.player_vehicle vehicle::isvehiclealive()) {
    self.var_3217fef5724ca9e1 = min(self.var_3217fef5724ca9e1, self.var_a23534a97e1b8f04);

    if(self.var_d363a0f4f509cbec && gettime() > self.var_d363a0f4f509cbec) {
      self.var_3217fef5724ca9e1 -= 0.1 * self.var_4f92c012bae0b7c4;
    } else {
      self.var_3217fef5724ca9e1 -= 0.1;
    }

    if(getdvarint(@ "hash_421a1822c8acc062", 0)) {
      if(self.var_3217fef5724ca9e1 / self.var_a23534a97e1b8f04 < 0.05) {
        self.var_3217fef5724ca9e1 = 0.05 * self.var_a23534a97e1b8f04;
      }
    }

    if(self.var_3217fef5724ca9e1 <= 0) {
      break;
    }

    foreach(player in self.playerparticipants) {
      if(player.var_5eaabe0343c8ea0 != self.var_a23534a97e1b8f04) {
        player setclientomnvar("ui_cranked_timer_time_max", int(self.var_a23534a97e1b8f04 * 1000));
        player.var_5eaabe0343c8ea0 = self.var_a23534a97e1b8f04;
      }

      player setclientomnvar("ui_cranked_timer_time", int(self.var_3217fef5724ca9e1 * 1000));
    }

    wait 0.1;
  }

  activity_instance_common::endactivity(self, 0);
}

function private function_256a9fa66e0ba95a(var_3a4eaec149433bee) {
  player_vehicle = self.player_vehicle;
  player_vehicle setCanDamage(0);
  player_vehicle notify(#"hmh_boost_fx_cleanup");
  var_eafa215e6162c759 = player_vehicle gettagorigin("tag_hood_d0")[2];
  var_8c0bf6bcdd67b2af = var_3a4eaec149433bee * 1000;
  start_time = gettime();

  while(gettime() - start_time <= var_8c0bf6bcdd67b2af) {
    var_4e28588570f9de8d = player_vehicle gettagorigin("tag_hood_d0")[2];

    if(var_4e28588570f9de8d < var_eafa215e6162c759) {
      break;
    }

    var_eafa215e6162c759 = var_4e28588570f9de8d;
    wait 0.5;
  }

  var_95cedd0ef96afa11 = vehicle_occupancy::get_all_occupants(player_vehicle);

  foreach(occupant in var_95cedd0ef96afa11) {
    vehicle_occupancy::exit(player_vehicle, occupant.seatid, occupant, undefined, 1);
  }

  wait 0.5;

  if(!player_vehicle vehicle_isonground()) {
    var_95cedd0ef96afa11 = utility::function_8391781ea0784541(var_95cedd0ef96afa11);
    var_2578ea658b18b2e2 = anglesToForward(player_vehicle.angles);
    player_vehicle notify(#"hmh_boost_fx_on");
    var_59bd58a87993e0e5 = (var_2578ea658b18b2e2[0], var_2578ea658b18b2e2[1], 0);
    player_vehicle vehicle_setvelocity((0, 0, 400) + var_59bd58a87993e0e5 * 2000);

    foreach(occupant in var_95cedd0ef96afa11) {
      if(occupant iswingsuitdeployed()) {
        continue;
      }

      content_filter = trace::create_contents(0, 1, 0, 1, 0, 0, 1);
      trace_result = trace::ray_trace(occupant.origin, occupant.origin + (0, 0, -200), player_vehicle, content_filter);

      if(trace_result["hittype"] && trace_result["hittype"] != "hittype_none") {
        continue;
      }

      occupant skydive_beginfreefall();
      occupant skydive_deployparachute();
      occupant setvelocity((0, 0, 200) + var_59bd58a87993e0e5 * 150);
    }
  }

  player_vehicle setCanDamage(1);
  player_vehicle utility::delaythreadendon(2, "death", &vehicle::explode);
}

function private function_5b73fe0352eea40d() {
  if(!self.player_vehicle) {
    return;
  }

  vehicle_occupancy::eject_all_occupants(self.player_vehicle);
  self.player_vehicle vehicle::explode();
}

function private function_3fe81445c1c78f72() {
  thread function_ec4da7a8e1314077(self.var_c4ba58fd936d79f1);
}

function private function_6013281b07ba492a() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_5e210af233a9b423 = self.start_point;
  self.var_90a5bcff1ae08bd0 = [];
  self.var_90a5bcff1ae08bd0[0] = spawnscriptable("heavy_metal_heroes_checkpoint", self.var_5e210af233a9b423.origin, self.var_5e210af233a9b423.angles);
  self.var_90a5bcff1ae08bd0[1] = spawnscriptable("heavy_metal_heroes_checkpoint", self.var_5e210af233a9b423.origin, self.var_5e210af233a9b423.angles);
  self.var_7645a87924d5a459 = 0;
  self.var_90a5bcff1ae08bd0[self.var_7645a87924d5a459] setscriptablepartstate(#"checkpoint_vfx", #"on");
  self.var_5aae2ccabea14a1b = spawn("noent_volume_trigger_box", self.var_5e210af233a9b423.origin, 0, (30, 150, 230), (30, 150, 230));
  self.var_5aae2ccabea14a1b.angles = self.var_5e210af233a9b423.angles;
  self.var_fc0b658c2a61c74f = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_heavy_metal_heroes_checkpoint", 0, 1);
  objidpoolmanager::update_objective_position(self.var_fc0b658c2a61c74f, self.player_vehicle.origin);
  namespace_b451b5202140ccde::function_572260f3b30f1e52(1, self.var_f7f7f372047a46c, self.var_cc9928f61497edbc.size, self.playerparticipants);
  self waittill(#"hash_d924268aebc6524e");
  objidpoolmanager::update_objective_position(self.var_fc0b658c2a61c74f, self.var_5e210af233a9b423.origin);
  objidpoolmanager::update_objective_setzoffset(self.var_fc0b658c2a61c74f, 300);
  self.start_time = gettime();

  while(true) {
    self.var_5aae2ccabea14a1b waittill(#"trigger", ent);

    if(ent == self.player_vehicle) {
      thread function_ec4da7a8e1314077(self.var_5e210af233a9b423);
      ent vehicle_damage::add_health(self.var_65a2e244df8de586);
      self.var_90a5bcff1ae08bd0[self.var_7645a87924d5a459] setscriptablepartstate(#"checkpoint_vfx", #"triggered");
      self.var_f7f7f372047a46c++;
      namespace_b451b5202140ccde::function_572260f3b30f1e52(1, self.var_f7f7f372047a46c, self.var_cc9928f61497edbc.size, self.playerparticipants);
      self.var_7645a87924d5a459 = abs(self.var_7645a87924d5a459 - 1);

      if(self.var_f7f7f372047a46c >= self.var_cc9928f61497edbc.size) {
        function_9ba7fbd7cd2c3806();
        break;
      }

      foreach(player in self.playerparticipants) {
        if(function_9bdeefb2e4311e78(player, self.player_vehicle)) {
          player playlocalsound("evt_sat_wc_s5_race_checkpoint");
        }
      }

      if(self.var_f7f7f372047a46c >= 5) {
        function_2831379a6c240c2(self.var_cc9928f61497edbc[self.var_f7f7f372047a46c - 5]);
      }

      if(self.var_f7f7f372047a46c >= 3) {
        function_c736829d010a8c38(self.var_cc9928f61497edbc[self.var_f7f7f372047a46c - 3]);
      }

      self.var_5e210af233a9b423 = self.var_cc9928f61497edbc[self.var_f7f7f372047a46c];
      var_41a650f0b3530715 = getgroundposition(self.var_5e210af233a9b423.origin + (0, 0, 100), 1);
      self.var_90a5bcff1ae08bd0[self.var_7645a87924d5a459].origin = var_41a650f0b3530715;
      self.var_90a5bcff1ae08bd0[self.var_7645a87924d5a459].angles = self.var_5e210af233a9b423.angles;
      self.var_90a5bcff1ae08bd0[self.var_7645a87924d5a459] setscriptablepartstate(#"checkpoint_vfx", #"on");
      self.var_5aae2ccabea14a1b.origin = var_41a650f0b3530715;
      self.var_5aae2ccabea14a1b.angles = self.var_5e210af233a9b423.angles;
      objidpoolmanager::update_objective_position(self.var_fc0b658c2a61c74f, self.var_5e210af233a9b423.origin);
      wait 1;
    }
  }

  self notify(#"hash_27aecde850607f6b");
  var_dd1fce694add64d0 = math::round_float((gettime() - self.start_time) / 1000, 2, 1);
  spawn_reward();
  namespace_e55955ff7520be97::function_674cca638cafcae3(self.playerparticipants, self, "ui_mission_completion_time", var_dd1fce694add64d0, 0);
  waitframe();
  activity_instance_common::endactivity(self, 1);
}

function private function_351a854e4774db82(struct) {
  assert(struct.target);
  struct.var_fbc3d2efd888e892 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(struct.target, 1, 0, 1, 0);
  namespace_76de21d55cf80789::function_52d1342183200a8f(struct.var_fbc3d2efd888e892, &on_agent_spawned, [self]);
}

function private function_c82b873ae586eb93(struct) {
  if(struct.var_fbc3d2efd888e892) {
    namespace_76de21d55cf80789::function_1010ba035d94f9f1(struct.var_fbc3d2efd888e892);
    struct.var_fbc3d2efd888e892 = undefined;
  }
}

function private function_ec4da7a8e1314077(checkpoint) {
  var_3304173bb7c345ab = checkpoint utility::get_linked_structs();

  foreach(struct in var_3304173bb7c345ab) {
    if(!isDefined(struct.script_label)) {
      continue;
    }

    switch (struct.script_label) {
      case #"hash_49b0921043e8a5ca":
        function_656d14ad31a24113(struct);
        break;
      case #"hash_88aa41e64aa08b4":
        function_3463876293d62824(struct);
        break;
      case #"hash_690f9f8babbfa6c":
        function_351a854e4774db82(struct);
        break;
      case #"hash_90c460bd0ca7c985":
        function_62151717ef844ab5(struct);
        break;
      case #"hash_decf194a020a3bba":
        function_579afc461dbf0469(struct);
        break;
      case #"hash_d130218a04155204":
        function_b77e7ab188cc5cc3(struct);
        break;
    }
  }
}

function private function_2831379a6c240c2(checkpoint) {
  var_3304173bb7c345ab = checkpoint utility::get_linked_structs();

  foreach(struct in var_3304173bb7c345ab) {
    switch (struct.script_label) {
      case #"hash_90c460bd0ca7c985":
        function_c7f8e8205f2e9b74(struct);
        break;
      case #"hash_d130218a04155204":
        function_6b0cfc2b4aa361e(struct);
        break;
    }
  }
}

function private function_9ba7fbd7cd2c3806() {
  foreach(scriptable in self.var_8a63a97938896645) {
    scriptable setscriptablepartstate(#"state", #"end");
  }

  foreach(player in self.playerparticipants) {
    if(function_9bdeefb2e4311e78(player, self.player_vehicle)) {
      player playlocalsound("evt_sat_wc_s5_race_finish");
    }
  }
}

function private function_c736829d010a8c38(checkpoint) {
  var_3304173bb7c345ab = checkpoint utility::get_linked_structs();

  foreach(struct in var_3304173bb7c345ab) {
    switch (struct.script_label) {
      case #"hash_690f9f8babbfa6c":
        function_c82b873ae586eb93(struct);
        break;
    }
  }
}

function private function_3463876293d62824(struct) {
  scriptable_array = getentitylessscriptablearray(struct.target, #targetname);

  if(!isDefined(self.var_df6dcbdfa7a826c6)) {
    self.var_df6dcbdfa7a826c6 = [];
  }

  foreach(scriptable in scriptable_array) {
    if(scriptable getscriptableparthasstate(#"state", #"end")) {
      if(!isDefined(self.var_8a63a97938896645)) {
        self.var_8a63a97938896645 = [];
      }

      self.var_8a63a97938896645[self.var_8a63a97938896645.size] = scriptable;
    }

    thread function_e922ec6c109967d1(scriptable);
  }
}

function private function_e922ec6c109967d1(scriptable) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  throttle::throttle_wait_in_queue(level.var_f4fbc46e88020267, self);
  var_aac28f61d56b4421 = getplayersinradius(scriptable.origin, 100);

  if(var_aac28f61d56b4421.size) {
    return;
  }

  self.var_df6dcbdfa7a826c6[self.var_df6dcbdfa7a826c6.size] = scriptable;
  scriptable.var_22ba12bbd764ebed = 1;
  scriptable setscriptablepartstate(#"state", #"visible");
}

function private function_656d14ad31a24113(struct) {
  var_5d77587cedddea42 = getEntArray(struct.target, #targetname);

  foreach(var_4a486ddfe23006e in var_5d77587cedddea42) {
    if(var_4a486ddfe23006e.var_91464b621ee2db74 == #"down") {
      var_4a486ddfe23006e notify(#"activate");
    }
  }
}

function private function_62151717ef844ab5(struct) {
  var_34cdd5cda21b2ad1 = spawnscriptable(struct.script_parameters, struct.origin, struct.angles);
  var_886df8cadb112dfa = spawn("noent_volume_trigger_radius", struct.origin, 0, 50, 50);

  if(!isDefined(self.item_array)) {
    self.item_array = [];
  }

  struct.var_34cdd5cda21b2ad1 = var_34cdd5cda21b2ad1;
  struct.var_886df8cadb112dfa = var_886df8cadb112dfa;
  self.item_array[self.item_array.size] = struct;
  thread function_f58789eb44f43ce1(struct);
}

function private function_f58789eb44f43ce1(struct) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    struct.var_886df8cadb112dfa waittill(#"trigger", ent);

    if(ent == self.player_vehicle) {
      foreach(player in self.playerparticipants) {
        if(function_9bdeefb2e4311e78(player, self.player_vehicle)) {
          player playlocalsound("evt_sat_wc_s5_race_item");
        }
      }

      switch (struct.script_parameters) {
        case #"hash_88aba63627164ffa":
          self.player_vehicle function_bb449a59e0a2405b(100);
          break;
        case #"hash_1a8fd6bfa6f7486f":
          function_de19aadb99b1a9dd(struct);
          break;
        case #"hash_51ef7167ca31fa6":
          self.player_vehicle vehicle_damage::restore_max_health();

          foreach(player in self.playerparticipants) {
            if(function_9bdeefb2e4311e78(player, self.player_vehicle) && player utility::callsharedfunc(#"hash_290842cd1c5943df", #"hash_b6532a3f8b371b6d")) {
              player utility::callsharedfunc(#"hash_290842cd1c5943df", #"refill_ammo");
            }
          }

          break;
      }

      struct.var_886df8cadb112dfa triggerdisable();

      if(struct.var_34cdd5cda21b2ad1 getscriptableparthasstate(#"body", #"loot")) {
        struct.var_34cdd5cda21b2ad1 setscriptablepartstate(#"body", #"loot");
        wait 0.5;
      } else {
        wait 5;
      }

      function_c7f8e8205f2e9b74(struct);
      break;
    }
  }
}

function private function_c7f8e8205f2e9b74(struct) {
  if(struct.var_34cdd5cda21b2ad1) {
    struct.var_34cdd5cda21b2ad1 freescriptable();
    struct.var_34cdd5cda21b2ad1 = undefined;
  }

  if(struct.var_886df8cadb112dfa) {
    struct.var_886df8cadb112dfa delete();
    struct.var_886df8cadb112dfa = undefined;
  }
}

function private function_de19aadb99b1a9dd(var_971419554aa6e36c) {
  vehicle = self.player_vehicle;

  if(!vehicle function_6b4da52d63f1a32b(var_971419554aa6e36c)) {
    return;
  }

  thread function_860e5ad7bfecd4e(vehicle);
}

function private function_860e5ad7bfecd4e(vehicle) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  vehicle endon(#"death");
  var_bd770cf600f1cf15 = vehicle vehicle_gettopspeedforward();
  vehicle notify(#"hmh_boost_fx_on");
  vehicle vehicle_settopspeedforward(self.var_687be6fe68eb271f);
  wait self.var_d7db203c5e7660aa;
  vehicle vehicle_settopspeedforward(var_bd770cf600f1cf15);
  vehicle notify(#"hmh_boost_fx_off");
}

function private function_e4860ec6b0d723d6(vehicle) {
  vehicle endon(#"death");
  var_57fe9325895fbb62 = 0;

  while(true) {
    msg = vehicle utility::waittill_any_return("hmh_boost_fx_on", "hmh_boost_fx_off", "hmh_boost_fx_cleanup");

    if(msg == "hmh_boost_fx_on") {
      var_57fe9325895fbb62++;

      if(var_57fe9325895fbb62 == 1) {
        vehicle setscriptablepartstate(#"boost", #"on");
      }

      continue;
    }

    if(msg == "hmh_boost_fx_off") {
      var_57fe9325895fbb62 = max(var_57fe9325895fbb62 - 1, 0);

      if(var_57fe9325895fbb62 == 0) {
        vehicle setscriptablepartstate(#"boost", #"off");
      }

      continue;
    }

    if(msg == "hmh_boost_fx_cleanup") {
      var_57fe9325895fbb62 = 0;
      vehicle setscriptablepartstate(#"boost", #"off");
    }
  }
}

function private function_6b4da52d63f1a32b(var_971419554aa6e36c) {
  var_2ed6b07c38bb54f7 = anglesToForward((0, self.angles[1], 0));
  var_6681dff7c27906aa = anglesToForward((0, var_971419554aa6e36c.var_34cdd5cda21b2ad1.angles[1], 0));
  vector_dot = vectordot(var_2ed6b07c38bb54f7, var_6681dff7c27906aa);
  return vector_dot > 0.5;
}

function private function_fc7da81de6dbb375() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.player_vehicle endon(#"death");

  while(true) {
    speed = self.player_vehicle vehicle_getspeed();

    if(speed < self.var_9765da99aebed4fc) {
      if(!self.var_d363a0f4f509cbec) {
        self.var_d363a0f4f509cbec = gettime() + self.var_cf4fadcab95e9938;
      }
    } else {
      self.var_d363a0f4f509cbec = undefined;
    }

    wait 0.1;
  }
}

function private function_5eff36af7b28c68d() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_82083df3b393929 = 0;

  while(true) {
    if(self.var_d363a0f4f509cbec) {
      if(gettime() > self.var_d363a0f4f509cbec) {
        if(self.var_82083df3b393929 != 2) {
          self.var_82083df3b393929 = 2;

          foreach(player in self.playerparticipants) {
            player setclientomnvar("ui_ob_hmh_show_slow_warning_level", 2);
          }
        }
      } else if(self.var_82083df3b393929 != 1) {
        self.var_82083df3b393929 = 1;

        foreach(player in self.playerparticipants) {
          player setclientomnvar("ui_ob_hmh_show_slow_warning_level", 1);
        }
      }
    } else if(self.var_82083df3b393929 != 0) {
      foreach(player in self.playerparticipants) {
        player setclientomnvar("ui_ob_hmh_show_slow_warning_level", 0);
      }

      self.var_82083df3b393929 = 0;
    }

    wait 0.1;
  }
}

function on_agent_spawned(requestid, userdata, agent, data) {
  agent callback::add("spawn_animscripted", &function_d0ea562ef9cbc373);

  if(agent.unittype == "zombie") {
    agent region_difficulty_manager::function_410b4f83b0a5b98("difficulty5");
  } else {
    agent namespace_6280c51a6036a58a::function_5bc0e59d126a6295("difficulty5");
  }

  agent.var_59a27b0f466e79da = 1;
}

function function_d0ea562ef9cbc373(params) {
  utility::delaycallendon(0.02, "death", &animmode, "zonly_physics");
}

function function_8c5e06ee1e60aeb7(params) {
  attacker = params.eattacker ?? params.attacker;
  var_6927b27a68eccd9e = attacker;

  if(!isPlayer(attacker)) {
    if(isPlayer(attacker.owner)) {
      var_6927b27a68eccd9e = attacker.owner;
    } else if(isPlayer(params.einflictor.owner)) {
      var_6927b27a68eccd9e = params.einflictor.owner;
    } else {
      return;
    }
  }

  guid = var_6927b27a68eccd9e player::getuniqueid();
  activity_instance = level.var_9d8e0c9c02c4989[guid];

  if(activity_instance) {
    if(distance(activity_instance.player_vehicle.origin, var_6927b27a68eccd9e.origin) > 5000) {
      return;
    }

    current_time = gettime();
    var_de7aac078591e45d = current_time;

    if(activity_instance.var_d363a0f4f509cbec) {
      activity_instance.var_d363a0f4f509cbec = var_de7aac078591e45d + activity_instance.var_59e5d4c2cb3eb38f;
    }

    var_d8ee62d6b9efa1bf = 0;

    if(params.einflictor vehicle::is_vehicle()) {
      var_d8ee62d6b9efa1bf = activity_instance function_ca06b2dd9367e041(activity_instance.var_d72980167bf0f2c3);
    } else {
      var_d8ee62d6b9efa1bf = activity_instance function_ca06b2dd9367e041(activity_instance.var_f0750406fc5af6bc);
    }

    activity_instance function_8b3f16909bbe793c(var_d8ee62d6b9efa1bf, var_6927b27a68eccd9e, 0);
    activity_instance.player_vehicle function_bb449a59e0a2405b(activity_instance.var_9ac5266c981c854b);
  }
}

function function_8b3f16909bbe793c(var_5e45f8b700a3b27d, var_6927b27a68eccd9e, var_66c88a94558383dc) {
  if(var_5e45f8b700a3b27d <= 0) {
    return;
  }

  self.var_3217fef5724ca9e1 += var_5e45f8b700a3b27d;
  function_5dac77c1035f4ff(var_5e45f8b700a3b27d, var_6927b27a68eccd9e, var_66c88a94558383dc);
}

function on_player_damaged(params) {
  attacker = params.eattacker ?? params.attacker;

  if(attacker.var_59a27b0f466e79da || params.einflictor.var_59a27b0f466e79da) {
    params.idamage = min(params.idamage, 1);
    return;
  }

  return;
}

function function_a99e7b21fd5b0436(params) {
  vehicle = params.vehicle;

  if(!vehicle.var_62e4bd208b6ff33c) {
    return true;
  }

  player = params.player;
  guid = player player::getuniqueid();
  activity_instance = level.var_9d8e0c9c02c4989[guid];
  return activity_instance == vehicle.var_62e4bd208b6ff33c;
}

function function_ca06b2dd9367e041(var_a08301ff6d817e41) {
  activity_instance = self;
  var_699a5af99f56363d = clamp(activity_instance.playerparticipants.size, 0, 4);

  foreach(player in activity_instance.playerparticipants) {
    if(!function_9bdeefb2e4311e78(player, activity_instance.player_vehicle)) {
      var_699a5af99f56363d--;
    }
  }

  var_b7046932af023c84 = self.var_7b04d39f32340279[var_699a5af99f56363d] * var_a08301ff6d817e41;
  var_8a20006695b9536f = utility::function_6f5d2e1f1ff70482(gettime());

  if(activity_instance.var_3867c05f53414b51) {
    if(var_8a20006695b9536f == activity_instance.var_3867c05f53414b51) {
      if(activity_instance.var_9300799317bce80b + var_b7046932af023c84 > activity_instance.var_a638c66629c8997d) {
        var_9fd6c66bf2dae1f4 = activity_instance.var_a638c66629c8997d - activity_instance.var_9300799317bce80b;
        activity_instance.var_9300799317bce80b = activity_instance.var_a638c66629c8997d;
        return var_9fd6c66bf2dae1f4;
      }

      activity_instance.var_9300799317bce80b += var_b7046932af023c84;
      return var_b7046932af023c84;
    }
  }

  activity_instance.var_3867c05f53414b51 = var_8a20006695b9536f;
  activity_instance.var_9300799317bce80b = var_b7046932af023c84;
  return var_b7046932af023c84;
}

function function_5dac77c1035f4ff(var_5e45f8b700a3b27d, var_6927b27a68eccd9e, var_66c88a94558383dc) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(var_5e45f8b700a3b27d > 0) {
    foreach(player in self.playerparticipants) {
      if(player != vehicle_occupancy::get_driver(self.player_vehicle) && var_6927b27a68eccd9e != player) {
        continue;
      }

      if(!player.var_abadc456f7d145b3) {
        player.var_369ea76f6116914f = 0;
        player.var_2373b697ba455360 = 0;
      }

      if(var_66c88a94558383dc) {
        player.var_369ea76f6116914f += var_5e45f8b700a3b27d;
        player setclientomnvar("ui_ob_hmh_time_gain_roadblock", math::round_float(player.var_369ea76f6116914f, 2, 0));
        player thread function_5e31e6fce5d145b(self, "ui_ob_hmh_time_gain_roadblock", 3);
        continue;
      }

      player.var_2373b697ba455360 += var_5e45f8b700a3b27d;
      player setclientomnvar("ui_ob_hmh_time_gain_enemy", math::round_float(player.var_2373b697ba455360, 2, 0));
      player thread function_5e31e6fce5d145b(self, "ui_ob_hmh_time_gain_enemy", 3);
    }
  }
}

function private function_5e31e6fce5d145b(activity_instance, omnvar_name, delay_seconds) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self endon(#"disconnect");
  self notify(omnvar_name + "_cleanup");
  self endon(omnvar_name + "_cleanup");
  self.var_abadc456f7d145b3 = 1;
  wait delay_seconds;
  self.var_abadc456f7d145b3 = 0;
  self setclientomnvar(omnvar_name, 0);
}

function private function_16023117256fc000(player_list, var_963a179a6ea1a89d) {
  foreach(player in player_list) {
    player setclientomnvar("ui_cranked_meter_is_shown", var_963a179a6ea1a89d);
  }
}

function private function_ccde296b9b7df9e9(activity_instance) {
  self notify(#"hash_a265bce9897d278b");
  self endon(#"hash_a265bce9897d278b");
  player = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  player endon(#"disconnect");
  player endon(#"hash_2860f566072a9669");
  activity_instance.player_vehicle endon(#"death");
  state = -1;

  while(true) {
    if(activity_instance.player_vehicle vehicle_occupancy::function_3080323254ba6900(player)) {
      if(state != 0) {
        activity_instance namespace_b451b5202140ccde::function_d3aa02fc5d62637d("REV_OB_HEAVY_METAL_HEROES", [player]);
        state = 0;
      }
    } else if(function_9bdeefb2e4311e78(player, activity_instance.player_vehicle)) {
      if(state != 1) {
        activity_instance namespace_b451b5202140ccde::function_d3aa02fc5d62637d("REV_OB_HEAVY_METAL_HEROES_KILL_FOR_TIME_BONUS", [player]);
        state = 1;
      }
    } else if(state != 2) {
      activity_instance namespace_b451b5202140ccde::function_d3aa02fc5d62637d("REV_OB_HEAVY_METAL_HEROES_ENTER_VEHICLE", [player]);
      state = 2;
    }

    wait 1;
  }
}

function on_enter_vehicle(params) {
  if(!params.vehicle.var_62e4bd208b6ff33c) {
    return;
  }

  activity_instance = params.vehicle.var_62e4bd208b6ff33c;

  if(params.seatid == "driver") {
    params.player setclientomnvar("ui_veh_show_boost", 1);
  }

  activity_instance thread function_6b9833468baa6de6(params.vehicle, activity_instance.var_fc0b658c2a61c74f);
}

function function_43005fe1b193eff4(params) {
  if(!params.vehicle.var_62e4bd208b6ff33c) {
    return;
  }

  activity_instance = params.vehicle.var_62e4bd208b6ff33c;

  if(params.seatid == "driver") {
    params.player setclientomnvar("ui_veh_show_boost", 1);
  } else if(params.oldseatid == "driver") {
    params.player setclientomnvar("ui_veh_show_boost", 0);
  }

  activity_instance thread function_6b9833468baa6de6(params.vehicle, activity_instance.var_fc0b658c2a61c74f);
  activity_instance thread function_9377bb852ca91ea(params.vehicle);
}

function function_ae5443addadebb98(params) {
  if(!params.vehicle.var_62e4bd208b6ff33c) {
    return;
  }

  activity_instance = params.vehicle.var_62e4bd208b6ff33c;
  params.vehicle vehicle_spawn::stop_watching_abandoned();
  params.player setclientomnvar("ui_veh_show_boost", 0);
  activity_instance thread function_6b9833468baa6de6(params.vehicle, activity_instance.var_fc0b658c2a61c74f);
  activity_instance thread function_9377bb852ca91ea(params.vehicle);
}

function function_6b9833468baa6de6(vehicle, marker) {
  self notify(#"hash_7133b709b45fbbae");
  self endon(#"hash_7133b709b45fbbae");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(!self.var_91caabbb915d5a7d) {
    self waittill(#"hash_d924268aebc6524e");
  }

  driver = vehicle_occupancy::get_driver(vehicle);
  objidpoolmanager::objective_playermask_hidefromall(marker);

  if(driver) {
    objidpoolmanager::objective_playermask_addshowplayer(marker, driver);
    return;
  }

  foreach(player in self.playerparticipants) {
    objidpoolmanager::objective_playermask_addshowplayer(marker, player);
  }
}

function private function_59da50a9bbfa1f49() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.player_vehicle endon(#"death");
  self.player_vehicle.var_23e3d3102967ca10 = 100;
  var_51d26796a1575908 = -1;
  var_ab0fed69b3d9d8ca = undefined;
  var_4813e1c30557c846 = self.var_f4b9f639b94dd3ad * 1000;
  var_3bd9144406452bd8 = 0;

  while(true) {
    driver = vehicle_occupancy::get_driver(self.player_vehicle);

    if(!self.player_vehicle function_cb9640aa0dbf3a74() && self.player_vehicle.var_23e3d3102967ca10 >= 100) {
      self.player_vehicle function_ccacc3fd2c146e8(1);
    }

    if(self.player_vehicle function_78fd833e3178e9b6()) {
      if(!var_3bd9144406452bd8) {
        self.player_vehicle notify(#"hmh_boost_fx_on");
        var_3bd9144406452bd8 = 1;
      }

      if(!self.player_vehicle.var_acad9ead18db81e || self.player_vehicle.var_23e3d3102967ca10 == 100) {
        self.player_vehicle.var_acad9ead18db81e = gettime();
        self.player_vehicle.var_23e3d3102967ca10 = 0;
      } else {
        var_e49be17437058e4a = gettime() - self.player_vehicle.var_acad9ead18db81e;

        if(var_e49be17437058e4a >= var_4813e1c30557c846) {
          self.player_vehicle function_66b412c0366630c5();
          self.player_vehicle function_ccacc3fd2c146e8(0);
          self.player_vehicle.var_acad9ead18db81e = undefined;

          if(driver) {
            driver setclientomnvar("ui_killstreak_boost_recharge_percentage", 0);
          }
        } else if(driver) {
          driver setclientomnvar("ui_killstreak_boost_recharge_percentage", (var_4813e1c30557c846 - var_e49be17437058e4a) / var_4813e1c30557c846);
        }
      }
    } else {
      if(var_3bd9144406452bd8) {
        self.player_vehicle notify(#"hmh_boost_fx_off");
        var_3bd9144406452bd8 = 0;
      }

      if(var_51d26796a1575908 != self.player_vehicle.var_23e3d3102967ca10 || var_ab0fed69b3d9d8ca != driver) {
        if(driver) {
          driver setclientomnvar("ui_killstreak_boost_recharge_percentage", self.player_vehicle.var_23e3d3102967ca10 / 100);
        }
      }
    }

    var_51d26796a1575908 = self.player_vehicle.var_23e3d3102967ca10;
    var_ab0fed69b3d9d8ca = driver;
    waitframe();
  }
}

function private function_bb449a59e0a2405b(value) {
  if(value <= 0) {
    return;
  }

  self.var_23e3d3102967ca10 = min(self.var_23e3d3102967ca10 + value, 100);
}

function private function_f6b03a24397ea9de() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.player_vehicle endon(#"death");
  self.var_7eeeaa639a45ebbd = namespace_d7fa4530141146a5::function_de87bf7072515cd3("heavy_metal_heroes_uturn_sign_marker", 1, 1);
  objidpoolmanager::function_47538e88c008b84b(self.var_7eeeaa639a45ebbd);
  objidpoolmanager::update_objective_onentity(self.var_7eeeaa639a45ebbd, self.player_vehicle);
  var_7b3f5b54ad414798 = 1;
  var_ab0fed69b3d9d8ca = undefined;

  while(true) {
    driver = vehicle_occupancy::get_driver(self.player_vehicle);

    if(!driver) {
      objidpoolmanager::function_47538e88c008b84b(self.var_7eeeaa639a45ebbd);
      var_7b3f5b54ad414798 = 1;
    } else {
      var_3b4163ea6d58bd4 = vectorNormalize(self.var_5e210af233a9b423.origin - self.player_vehicle.origin);
      var_2578ea658b18b2e2 = anglesToForward(self.player_vehicle.angles);

      if(vectordot(var_3b4163ea6d58bd4, var_2578ea658b18b2e2) < -0.707) {
        if(var_7b3f5b54ad414798 || var_ab0fed69b3d9d8ca != driver) {
          objidpoolmanager::objective_playermask_addshowplayer(self.var_7eeeaa639a45ebbd, driver);
          objidpoolmanager::objective_pin_player(self.var_7eeeaa639a45ebbd, driver);
        }

        var_7b3f5b54ad414798 = 0;
      } else {
        if(!var_7b3f5b54ad414798) {
          objidpoolmanager::function_47538e88c008b84b(self.var_7eeeaa639a45ebbd);
        }

        var_7b3f5b54ad414798 = 1;
      }
    }

    var_ab0fed69b3d9d8ca = driver;
    wait 1;
  }
}

function private function_579afc461dbf0469(struct) {
  enabled = struct.script_parameters == "1";

  if(enabled) {
    self.player_vehicle vehicle_interact::lights_on("headlights");
    return;
  }

  self.player_vehicle vehicle_interact::lights_off("headlights");
}

function private function_f81a0e3e5a719b44() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.player_vehicle endon(#"death");
  self.player_vehicle waittill(#"veh_submerged");
  activity_instance_common::endactivity(self, 0);
}

function private function_9377bb852ca91ea(vehicle) {
  self notify(#"hash_2e17fec7bfe3c0db");
  self endon(#"hash_2e17fec7bfe3c0db");

  if(!vehicle vehicle::isvehiclealive()) {
    return;
  }

  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  vehicle endon(#"death");

  while(true) {
    if(activity_instance_common::getactivitystate(self) != "Active") {
      break;
    }

    if(!vehicle_occupancy::get_driver(vehicle)) {
      foreach(player in self.playerparticipants) {
        player hud_message::showerrormessage(%"SAT_OB_ACTIVITIES/CONTRACT_HEAVY_METAL_HEROES_NO_DRIVER_WARNING", undefined, 3);
      }
    } else {
      break;
    }

    wait 5;
  }
}

function private modify_vehicle_damage(data) {
  if(self.var_62e4bd208b6ff33c && (weapon_utility::function_c1972d0d01397a22(data.objweapon) || weapon_utility::function_186e07887b6bbeb1(data.objweapon))) {
    data.damage *= self.var_62e4bd208b6ff33c.var_202c1f9e662ad308;
  }

  return true;
}

function function_a2da7bcece038aa1(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!instance.var_22ba12bbd764ebed) {
    return;
  }

  if(arraycontains(level.var_2ffc35c0415132de, instance.type)) {
    agent_array = getaiarrayinradius(instance.origin, 150);

    foreach(agent in agent_array) {
      if(agent.var_59a27b0f466e79da) {
        agent dodamage(agent.health * 10, instance.origin, eattacker);
        continue;
      }

      agent dodamage(10, instance.origin, eattacker);
    }

    scriptable_array = getentitylessscriptablearray(undefined, undefined, instance.origin, 150);

    foreach(var_9c7edebb5526d5d9 in scriptable_array) {
      if(arraycontains(level.var_2ffc35c0415132de, var_9c7edebb5526d5d9.type)) {
        var_9c7edebb5526d5d9 scriptabledodamage(500, einflictor, eattacker);
      }
    }
  }

  activity_instance = eattacker.var_62e4bd208b6ff33c;

  if(!activity_instance) {
    var_6927b27a68eccd9e = eattacker;

    if(!isPlayer(eattacker)) {
      if(isPlayer(eattacker.owner)) {
        var_6927b27a68eccd9e = eattacker.owner;
      } else if(isPlayer(einflictor.owner)) {
        var_6927b27a68eccd9e = einflictor.owner;
      } else {
        return;
      }
    }

    guid = var_6927b27a68eccd9e player::getuniqueid();
    activity_instance = level.var_9d8e0c9c02c4989[guid];

    if(!activity_instance) {
      return;
    }
  }

  if(eattacker == activity_instance.player_vehicle || einflictor == activity_instance.player_vehicle) {
    activity_instance.player_vehicle dodamage(activity_instance.var_dbe9dce9a9150034, instance.origin);
  }

  activity_instance.player_vehicle function_bb449a59e0a2405b(activity_instance.var_a56eb9b345a223ba);
  var_d8ee62d6b9efa1bf = activity_instance function_ca06b2dd9367e041(activity_instance.var_c556cae8af7abc1f);
  activity_instance function_8b3f16909bbe793c(var_d8ee62d6b9efa1bf, var_6927b27a68eccd9e, 1);
  instance.var_22ba12bbd764ebed = 0;
}

function private function_9bdeefb2e4311e78(player, vehicle) {
  return vehicle_occupancy::function_338f50d73ebf6fe4(vehicle, player) || player getgroundentity() == vehicle;
}

function private function_b77e7ab188cc5cc3(struct) {
  if(!isDefined(self.var_68410a36676b022f)) {
    self.var_68410a36676b022f = [];
  }

  var_a889b6fad80ad138 = strtok(struct.script_parameters, ",");
  var_95d44e2e2e731c13 = spawnscriptable(var_a889b6fad80ad138[0], struct.origin, struct.angles);
  var_95d44e2e2e731c13 setscriptablepartstate(#"sign", var_a889b6fad80ad138[1]);
  struct.var_95d44e2e2e731c13 = var_95d44e2e2e731c13;
  self.var_68410a36676b022f[self.var_68410a36676b022f.size] = struct;
}

function private function_6b0cfc2b4aa361e(struct) {
  if(struct.var_95d44e2e2e731c13) {
    struct.var_95d44e2e2e731c13 freescriptable();
    struct.var_95d44e2e2e731c13 = undefined;
  }
}

function private spawn_reward() {
  var_73f8bbc149a25495 = common_item::function_f852430ffb889f14(self.start_point.origin, [#"hash_32a95aa45b53f917"]);
  var_b8940482a4a47246 = namespace_20068dc888f24d36::function_aaf7ae640bd564ff(#"hash_7b2057e7891b2184", self.var_79970d7bc1f331d9.origin, self.var_79970d7bc1f331d9.angles, var_73f8bbc149a25495);

  foreach(player in self.playerparticipants) {
    if(player) {
      foreach(loot_item in var_b8940482a4a47246) {
        var_4ad71f4b8d1454b6 = player calloutmarkerping::function_920a63c06abdefe8(loot_item getscriptableindex());
        player calloutmarkerping_hide(var_4ad71f4b8d1454b6);
        player calloutmarkerping_show(var_4ad71f4b8d1454b6, player);
      }
    }
  }
}

function private function_62f7eab2b05c8f8d(oldstateref, data) {
  if(vehicle::is_husk()) {
    vehicle_damage::function_56353dccab157e56(data);
    return;
  }

  vehicle_damage::function_d7e4fea731d24020(data, 1);
  vehicle_damage::function_721a99ea5b048315(data, 1);
}

function private function_4be5bdeb29bd3501(newstateref, data) {
  if(vehicle::is_husk()) {
    vehicle_damage::function_32e3d0ee599bd470(data);
    return;
  }

  vehicle_damage::function_f60f559ead41cb86(data, 1);
  vehicle_damage::function_d034de5e6901e7f7(data, 1);
}

function private function_ea9e27f5ec5eab06(usable, player) {
  guid = player player::getuniqueid();
  activity_instance = level.var_9d8e0c9c02c4989[guid];

  if(!activity_instance || usable != activity_instance.var_52e85481ff75e41e) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #string: &"SAT_OB_ACTIVITIES/CONTRACT_HEAVY_METAL_HEROES_VEHICLE_INTERACTION_HINT", #type: "HINT_NOICON"};
}

function private function_7a13d90705d2fbf7() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.player_vehicle endon(#"death");
  attacker = self.player_vehicle;

  while(true) {
    waitframe();

    if(!getdvarint(@ "hash_8014a8608684bc42", 0)) {
      continue;
    }

    setDvar(@ "hash_8014a8608684bc42", 0);
    var_259867324abb4454 = ["<dev string:x24>", "<dev string:x44>"];
    var_58a31def5c6857cf = var_259867324abb4454[randomint(var_259867324abb4454.size)];
    var_7e6ec07125a10545 = anglesToForward(attacker.angles + (0, randomfloatrange(-15, 15), 0));
    var_5d911459431eafb7 = attacker.origin + var_7e6ec07125a10545 * randomfloatrange(500, 1000);
    contents = trace::create_contents(0, 1, 0, 0, 0, 0, 0, 0, 0, 1);
    trace_result = trace::ray_trace(var_5d911459431eafb7 + (0, 0, 200), var_5d911459431eafb7 - (0, 0, 200), [attacker], contents);

    if(trace_result["<dev string:x63>"] != "<dev string:x6b>" && trace_result["<dev string:x78>"]) {
      spawn_position = trace_result["<dev string:x78>"];
      struct = spawnStruct();
      struct.script_parameters = var_58a31def5c6857cf;
      struct.origin = spawn_position;
      struct.angles = (0, 0, 0);
      function_62151717ef844ab5(struct);
    }
  }
}

function private function_237b684c6ea1037c() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    if(getdvarint(@ "hash_c1e417c9e963b511", 0) && self.var_3217fef5724ca9e1 <= 20) {
      var_342976f572f635d7 = function_b3988325430ce242("<dev string:x81>");
      team = "<dev string:x8d>";
      origin = self.player_vehicle.origin + anglesToForward(self.player_vehicle.angles) * 900;
      agent = mp_agent::spawnnewagentaitype(var_342976f572f635d7, origin, (0, 0, 0), team);
    }

    wait 1;
  }
}

function private function_9c73fc3c18d70587() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.player_vehicle endon(#"death");

  while(true) {
    waitframe();

    if(!getdvarint(@ "hash_f0a7e071763953f0", 0)) {
      continue;
    }

    setDvar(@ "hash_f0a7e071763953f0", 0);
    struct = spawnStruct();
    struct.script_parameters = "<dev string:x9e>";
    struct.origin = self.player_vehicle.origin;
    struct.angles = (0, 0, 0);
    function_b77e7ab188cc5cc3(struct);
  }
}

function private function_9876ddc0b58cf048() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    drawtrigger(self.var_5aae2ccabea14a1b, (1, 0, 0), 0);
    waitframe();
  }
}

function private function_cbc9bc14f933f7d9() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    foreach(item in self.item_array) {
      if(item.var_886df8cadb112dfa) {
        drawtrigger(item.var_886df8cadb112dfa, (0, 0.8, 0), 0);
      }
    }

    waitframe();
  }
}

function private function_b7696ee98977ca20() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    if(getdvarint(@ "hash_3f933d0c7a322083", 0)) {
      setDvar(@ "hash_3f933d0c7a322083", 0);

      while(self.var_f7f7f372047a46c < self.var_cc9928f61497edbc.size - 2) {
        self.var_5aae2ccabea14a1b notify(#"trigger", self.player_vehicle);
        waitframe();
      }

      self.player_vehicle.origin = self.var_cc9928f61497edbc[self.var_f7f7f372047a46c].origin;
      break;
    }

    wait 1;
  }
}

function private function_8ecdac488a1def86() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    if(getdvarint(@ "hash_767139ab1895c59", 0)) {
      function_860e5ad7bfecd4e(self.player_vehicle);
      setDvar(@ "hash_767139ab1895c59", 0);
    }

    wait 1;
  }
}

# /