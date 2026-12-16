/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_166461b10fae200b.gsc
**********************************************/

#using script_148f412c569f3293;
#using script_14d76aa023628152;
#using script_16ea1b94f0f381b3;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_271fba8ee976dfce;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_3455b106458253e7;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using script_572da4be40f40273;
#using script_60cd1c57e94be8d7;
#using script_61b40095fd0502f0;
#using script_66878054d141dbc0;
#using script_6899ae2fb6097674;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using script_96d3ed6f46e10f4;
#using scripts\mp\ob\systems\ob_humans.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\hud_util;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\bots\bots;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_59599158459ed392;

function private autoexec __init__system__() {
  system::register(#"hash_191fc34350eebf23", #"activity_common", &function_2e8a5c986bf29933, undefined);
}

function private function_2e8a5c986bf29933() {
  function_feaaad08e52a968();
  activity_common::registeractivitytype("REV_OB_LOCKED_IN", &function_384091684b6960ba);
}

function private function_384091684b6960ba() {
  activity_common::function_944074f3079c1d4e("REV_OB_LOCKED_IN", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_LOCKED_IN", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_LOCKED_IN", 2, &function_e41c4c348649ca8d);
  activity_common::function_944074f3079c1d4e("REV_OB_LOCKED_IN", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_4b55ce0113456ec6, "REV_OB_LOCKED_IN");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_11520660dfd8f169, "REV_OB_LOCKED_IN");
  activity_common::function_2dd4f07fa5c3e911("InstanceBegin", &function_48e49a495be3abc7);
  level namespace_5de3ad267e3fd237::function_8b56cedb720d230c();
  level._effect["locked_in_defend_guild_bots_area_circle_vfx"] = loadfxasset("vfx_sat_levels_wc_terminal_defence_circle");
  level._effect["locked_in_onslaught_cradle_influence_vfx"] = loadfxasset("vfx_iw8_level_lab_halon_gas_screen");
  namespace_a350a26c6d662a6a::function_910fedc165e15ba("locked_in_onslaught", "heavy", %"sat_mp_sat_lm_avalon_ob_cradle_md_03", "locked_in_onslaught_cradle_influence_vfx");
  utility::registersharedfunc(#"hash_191fc34350eebf23", #"hash_cb2779e19a817757", &function_8f129499fd06b5f5);
  utility::registersharedfunc(#"hash_191fc34350eebf23", #"hash_3ca2423be7fff6d1", &function_49249e31d3699bb2);
  utility::registersharedfunc(#"hash_191fc34350eebf23", #"hash_14be8027375a5e11", &function_517a6cf81ebb13a7);
  level callback::add(#"player_death", &on_player_killed);
  level callback::add(#"player_spawned", &on_player_spawned);
  level callback::add(#"hash_a728d363c7a6891c", &function_b9a6d375f1b6bcce);
  level callback::add(#"hash_57e9466dae6341a5", &function_c08725d38632a74f);

  level thread init_devgui();
}

function private function_48e49a495be3abc7(var_8fb6571535ac1544) {
  var_5bebd1ea2ed9e308 = self;

  if(var_5bebd1ea2ed9e308.type != "REV_OB_POI_BOSS") {
    return;
  }

  foreach(instance in level.activities.instances) {
    if(instance.type == "REV_OB_LOCKED_IN") {
      if(function_1b4e6100adebc502(instance.varianttag, self)) {
        if(getdvarint(@ "hash_8582636667fe715d", 0)) {
          logstring("[LIKM] " + instance.varianttag + " is close since POI boss area overlapped (poi boss picked)");
        }

        activity_instance_common::function_9aeeabe50fc9cc3e(instance);
      }
    }
  }
}

function private function_109126e93479d900(var_380798684b2af534, callback, ...) {
  if(!var_380798684b2af534) {
    return;
  }

  zones = var_380798684b2af534.var_8339fb4f2d23dabf.zones;

  if(!zones) {
    return;
  }

  zone = zones["OB_Spacer_Spatial_Zone"];

  if(!zone) {
    return;
  }

  spheres = zone.spheres;

  if(!spheres.size) {
    return;
  }

  foreach(var_913f4c7e63bf151f in spheres) {
    result = [[callback]](var_913f4c7e63bf151f, flat_args(vararg, varargcount));

    if(result) {
      return result;
    }
  }
}

function private function_b96b353f4af8458f(var_d235846313ec5774, var_bada048924c74c1c) {
  var_37a28c5af2c19d55 = var_d235846313ec5774.origin;
  var_b876b95a04914b49 = var_d235846313ec5774.radius;
  var_b5db41ebe91ff48d = var_bada048924c74c1c.origin;
  var_f2784c9827b08831 = var_bada048924c74c1c.radius;
  var_afe6053c5ca68cf3 = distance2dsquared(var_37a28c5af2c19d55, var_b5db41ebe91ff48d) <= squared(var_b876b95a04914b49 + var_f2784c9827b08831);
  return var_afe6053c5ca68cf3;
}

function private function_4c7b7d3884c85bc1(var_bada048924c74c1c, var_77e078fd25fe4acf) {
  var_39ef4021e7774e13 = level.var_e607236b193eb0c1.var_5992a4946aeeca5a[var_77e078fd25fe4acf];
  var_afe6053c5ca68cf3 = function_109126e93479d900(var_39ef4021e7774e13, &function_b96b353f4af8458f, var_bada048924c74c1c);
  return var_afe6053c5ca68cf3;
}

function private function_1b4e6100adebc502(var_77e078fd25fe4acf, var_5bebd1ea2ed9e308) {
  var_e3a87042e28d7e8d = var_5bebd1ea2ed9e308.varianttag;
  var_bed4bbbcbeb1f36b = level.var_e607236b193eb0c1.var_5992a4946aeeca5a[var_e3a87042e28d7e8d];
  var_afe6053c5ca68cf3 = function_109126e93479d900(var_bed4bbbcbeb1f36b, &function_4c7b7d3884c85bc1, var_77e078fd25fe4acf);

  if(var_afe6053c5ca68cf3) {
    return true;
  }

  return false;
}

function private activity_setup() {
  self endon(#"instance_destroyed");
  wait 2;

  if(level.var_a80ded1786689dd2.var_49b84de435120dab && level.var_a80ded1786689dd2.var_7f2933490dcf54f1) {
    if(function_1b4e6100adebc502(self.varianttag, level.var_a80ded1786689dd2.var_7f2933490dcf54f1)) {
      if(getdvarint(@ "hash_8582636667fe715d", 0)) {
        logstring("[LIKM] " + self.varianttag + " is closed since POI boss area overlapped (locked in setup)");
      }

      activity_instance_common::function_9aeeabe50fc9cc3e(self);
      return;
    }
  }

  namespace_6677ae6d9a73bda::init();
  var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.participate_countdown_duration = var_91c91f4a631c481d.var_5e82df6821a816dd;
  self.firewall_health = var_91c91f4a631c481d.var_d60f1b00eafd1534;
  self.firewall_time_limit = var_91c91f4a631c481d.var_f7e4448595e9d60a;
  self.firewall_remain_percent_to_show_outline = var_91c91f4a631c481d.var_7696b3ca62afddef;
  self.firewall_activate_charging_bots_delay = var_91c91f4a631c481d.var_dcdaa1ea5f95827d;
  self.defend_duration = var_91c91f4a631c481d.defendduration;
  self.defend_time_limit = var_91c91f4a631c481d.var_affc87c6083b73d6;
  self.defend_activate_charging_bots_delay = var_91c91f4a631c481d.var_66599376a1505f29;
  self.defend_max_waves = var_91c91f4a631c481d.var_b745997856125732;
  self.defend_wave_interval = var_91c91f4a631c481d.var_8c2b977722a2da22;
  self.var_36410471a6704ff5 = function_d78d28cb4273392c(var_91c91f4a631c481d.defend_encounter_thresholds, "defend_encounter_thresholds");
  self.onslaught_duration = var_91c91f4a631c481d.var_2ddb31d7e19ab3a7;
  self.var_3d8d833baaca8b7c = function_d78d28cb4273392c(var_91c91f4a631c481d.onslaught_encounter_thresholds, "onslaught_encounter_thresholds");

  if(self.defend_time_limit < self.defend_duration) {
    assertmsg("<dev string:x24>");
    self.defend_time_limit = self.defend_duration;
  }

  self.defend_max_waves = maxint(self.defend_max_waves, 0);

  if(self.defend_max_waves > 0) {
    if(self.defend_wave_interval <= 0) {
      assertmsg("<dev string:x94>" + 10 + "<dev string:x10c>");
      self.defend_wave_interval = 10;
    }

    var_57e599fa0df021f2 = self.defend_wave_interval * (self.defend_max_waves - 1);

    if(var_57e599fa0df021f2 >= self.defend_duration) {
      assertmsg("<dev string:x13a>");
      activity_instance_common::function_9aeeabe50fc9cc3e(self);
      return;
    }
  }

  self.var_c4ba58fd936d79f1 = utility::getStruct(self.varianttag, "targetname");
  self.difficulty_region = "difficulty5";

  if(!function_e5e7bc16e51e1f49()) {
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  function_5e6da280ece64a7f(self.var_c4ba58fd936d79f1);
  function_31817d5db8c52c2b(self.var_c4ba58fd936d79f1);
  utility::flag_wait("ai_spawn_director_create_script_processed");

  if(!function_af596592dd4ce7cd(self.var_c4ba58fd936d79f1)) {
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  if(!function_6554c926480d981a(self.var_c4ba58fd936d79f1)) {
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  if(!function_b36f6e8670856539(self.var_c4ba58fd936d79f1)) {
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  if(!function_91f08a0f88e59e31(self.var_c4ba58fd936d79f1)) {
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  if(!function_bf6873601570336b(self.var_c4ba58fd936d79f1)) {
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  activity_instance_common::function_46135a69bddfec2c(self);
}

function private activity_begin() {
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");
  success = function_15b15a2f230344be(self.var_c4ba58fd936d79f1, self.var_bdb3c2835ac165b0);

  if(!success) {
    activity_instance_common::endactivity(self, 0);
    return;
  }

  self.var_475cbe2f555a96d8 = "locked_in_objective_location_" + self.varianttag;
  function_1c4c7ef874191be2(self.var_475cbe2f555a96d8, self.var_c4ba58fd936d79f1.origin, self.var_c4ba58fd936d79f1.radius);
  function_ce2ae0b5ea999e5c(self.var_ee52362b2cde8e69, self.var_36410471a6704ff5);
  function_ce2ae0b5ea999e5c(self.var_d037e5bfe8d0720f, self.var_3d8d833baaca8b7c);
  function_cddd40a03a3ae8d7();
  success = function_b3aee78e2d37f912(self.var_c4ba58fd936d79f1);

  if(!success) {
    activity_instance_common::endactivity(self, 0);
    return;
  }

  success = function_c7fefba328838dec();

  if(!success) {
    activity_instance_common::endactivity(self, 0);
    return;
  }

  success = function_4cf9060b1a4be99c();
  function_2af2a87c5b8ac924();

  if(success) {
    function_8280d9d39cb6f724();
  }

  activity_instance_common::endactivity(self, success);
}

function private function_e41c4c348649ca8d() {
  if(getdvarint(@ "hash_8582636667fe715d", 0)) {
    logstring("[LIKM] " + self.varianttag + " end ");
  }

  function_7092dcd78054e094();
}

function private function_d4acef179eb9f9b2() {
  if(getdvarint(@ "hash_8582636667fe715d", 0)) {
    logstring("[LIKM] " + self.varianttag + " destroy ");
  }

  function_7092dcd78054e094();
  function_1f2f96ccdec24c91();
  function_1606349019f9a7a9();
  function_39267c540074dea6();
}

function private function_7092dcd78054e094() {
  if(self.var_475cbe2f555a96d8) {
    function_71799ce2c69ce5a9(self.var_475cbe2f555a96d8);
    self.var_475cbe2f555a96d8 = undefined;
  }

  function_2af2a87c5b8ac924();
  function_a5662d1ed7ef47de();
  function_73bb9adc0323aea1();
  function_eb1941453fd6a371();
  function_fa2ad8af010fa4cf();
  function_8542d4d2b8ba7707();
}

function private function_af596592dd4ce7cd(var_c4ba58fd936d79f1) {
  var_bdb3c2835ac165b0 = var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("command_node_terminal", "script_noteworthy");

  if(!var_bdb3c2835ac165b0) {
    assertmsg("<dev string:x1b2>" + self.varianttag + "<dev string:x1db>" + "<dev string:x205>" + "<dev string:x21b>");
    return false;
  }

  self.var_bdb3c2835ac165b0 = var_bdb3c2835ac165b0;
  var_75226fefdfa54502 = getentitylessscriptablearray(undefined, undefined, var_bdb3c2835ac165b0.origin, 100, #"terminal");

  if(var_75226fefdfa54502.size) {
    var_635f7fb0818ff77c = var_75226fefdfa54502[0];
  } else {
    var_635f7fb0818ff77c = function_ffb1b8b5420190fb(var_bdb3c2835ac165b0.origin, var_bdb3c2835ac165b0.angles);
  }

  var_635f7fb0818ff77c setscriptablepartstate(#"terminal", #"usable");
  var_635f7fb0818ff77c.var_c7896a0e87e22039 = self;
  var_bdb3c2835ac165b0.var_635f7fb0818ff77c = var_635f7fb0818ff77c;
  var_bdb3c2835ac165b0.var_5461ea430344e215 = function_648e919594e5e14d(var_bdb3c2835ac165b0);

  if(!function_80483fd89a7425c9(var_c4ba58fd936d79f1)) {
    return false;
  }

  if(!function_2848807d3bf71c1(var_c4ba58fd936d79f1)) {
    return false;
  }

  if(!function_ae3487f50671ae5d(var_bdb3c2835ac165b0)) {
    return false;
  }

  function_60d46d33607c2957(0);
  return true;
}

function private function_8542d4d2b8ba7707() {
  self.var_76cb6f8f45327ae1 = undefined;
  self.var_944574382a25d302 = undefined;
  function_d8cd8164557381e4(0);
  self.var_2bf434cae30601c5 = undefined;
  self.var_c748a1e3ae60be0 = undefined;
  self.var_4ba1aa8d204d345c = undefined;

  if(isDefined(self.var_bdb3c2835ac165b0.var_5461ea430344e215)) {
    calloutmarkerping::function_73084f64fa34a5a8(self.var_bdb3c2835ac165b0.var_5461ea430344e215);
    namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_bdb3c2835ac165b0.var_5461ea430344e215);
    self.var_bdb3c2835ac165b0.var_5461ea430344e215 = undefined;
  }

  function_cf8a053342eb515c(self.var_bdb3c2835ac165b0);

  if(self.var_bdb3c2835ac165b0.var_635f7fb0818ff77c) {
    self.var_bdb3c2835ac165b0.var_635f7fb0818ff77c setscriptablepartstate(#"terminal", #"relique");
    self.var_bdb3c2835ac165b0.var_635f7fb0818ff77c notify(#"hash_2340fd93c4bb2c7c");
    self.var_bdb3c2835ac165b0.var_635f7fb0818ff77c.var_c7896a0e87e22039 = undefined;
    self.var_bdb3c2835ac165b0.var_635f7fb0818ff77c = undefined;
  }
}

function private function_1606349019f9a7a9() {
  if(self.var_1a5e6a66bf21db) {
    self.var_1a5e6a66bf21db freescriptable();
    self.var_1a5e6a66bf21db = undefined;
  }

  if(self.var_b72cdffd7be2bc1d) {
    self.var_b72cdffd7be2bc1d freescriptable();
    self.var_b72cdffd7be2bc1d = undefined;
  }
}

function private function_80483fd89a7425c9(var_c4ba58fd936d79f1) {
  var_4ba1aa8d204d345c = var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_cf08deb3645464d3("ability_case_drop_point", "script_noteworthy");
  self.var_4ba1aa8d204d345c = var_4ba1aa8d204d345c;

  if(!var_4ba1aa8d204d345c.size || var_4ba1aa8d204d345c.size < 2) {
    assertmsg("<dev string:x21d>" + self.varianttag + "<dev string:x25e>" + var_4ba1aa8d204d345c.size + "<dev string:x267>" + "<dev string:x2aa>" + "<dev string:x21b>");
    return false;
  }

  return true;
}

function private function_2848807d3bf71c1(var_c4ba58fd936d79f1) {
  var_101bc5e990568fd3 = self.varianttag + "_PARTICIPATE_AREA";
  var_3f69f2d77adccbbf = getnoentvolumearray(var_101bc5e990568fd3, #targetname);

  if(!var_3f69f2d77adccbbf.size) {
    assertmsg("<dev string:x2c2>" + var_101bc5e990568fd3);
    return false;
  }

  self.var_c748a1e3ae60be0 = var_3f69f2d77adccbbf[0];
  return true;
}

function private function_ae3487f50671ae5d(var_bdb3c2835ac165b0) {
  if(getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "<dev string:x308>"), 0)) {
    return true;
  }

  var_985ebf5d547ca878 = self.varianttag + "_PARTICIPATE_ENCOUNTER";
  self.var_944574382a25d302 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_985ebf5d547ca878, 0, 0, 1, 2);

  if(isDefined(self.var_944574382a25d302)) {
    ai_spawn_director::function_5c8b22954b3bfa37(self.var_944574382a25d302, &function_5b775fa6fe67ac6e, self);
    var_4d3474cfba63be59 = var_bdb3c2835ac165b0.origin;
    var_d3250f371a9f18d5 = var_bdb3c2835ac165b0.var_bd0bcf1748163778 ? int(var_bdb3c2835ac165b0.var_bd0bcf1748163778) : 500;
    var_b77be3de97ed3658 = var_bdb3c2835ac165b0.var_4d433da9852c2079 ? int(var_bdb3c2835ac165b0.var_4d433da9852c2079) : 80;
    ai_spawn_director::function_71b3c575c1426546(self.var_944574382a25d302, &function_5617506f4880534b, [self, var_4d3474cfba63be59, var_d3250f371a9f18d5, var_b77be3de97ed3658]);
    ai_spawn_director::function_baa5d26d8804d5da(self.var_944574382a25d302, &function_34d5017e87d4a33d, [self, var_4d3474cfba63be59, var_d3250f371a9f18d5, var_b77be3de97ed3658]);
  } else {
    assertmsg("<dev string:x326>" + var_985ebf5d547ca878);
    return false;
  }

  return true;
}

function private function_15b15a2f230344be(var_c4ba58fd936d79f1, var_bdb3c2835ac165b0) {
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");

  thread function_737243439429b4fc(var_bdb3c2835ac165b0.var_635f7fb0818ff77c, "<dev string:x377>", self);
  thread function_177713a5d32d9225();

  function_ce719b4901ae3d07(var_bdb3c2835ac165b0);
  self waittill(#"hash_843a7be69894608c");
  function_cf8a053342eb515c(var_bdb3c2835ac165b0);

  if(getdvarint(@ "hash_8582636667fe715d", 0)) {
    logstring("[LIKM] " + self.varianttag + " participate phase started");
  }

  if(!var_bdb3c2835ac165b0) {
    assertmsg("<dev string:x380>" + self.varianttag);
    return false;
  }

  function_60d46d33607c2957(1);
  calloutmarkerping::function_73084f64fa34a5a8(var_bdb3c2835ac165b0.var_5461ea430344e215);
  function_4c008fe5282ea363(1);
  function_6bfab4bb3adf3ff0();
  countdown = function_fc3fbe2dbbe19d9a();

  var_bdb3c2835ac165b0.var_635f7fb0818ff77c thread function_c03a43dfbbef7678(countdown, "<dev string:x3b1>");

  var_4f676ac1aa69c28c = function_90a74999dbb7d91d(countdown);
  childthread function_912341bf1b6fa07(self.var_c748a1e3ae60be0);

  if(getdvarint(@ "hash_c2105dfb5c840eff", 0)) {
    utility::waittill_any_timeout(countdown, "<dev string:x3c6>");
  } else {
    wait countdown;
  }

  self notify(#"hash_fb6df4dc89de4dc5");
  function_32c82117e50e9a33(self.var_c748a1e3ae60be0, 1, 0);
  var_498bc94516b0c26a = self.playerparticipants;
  function_4c008fe5282ea363(0);

  if(var_498bc94516b0c26a.size == 0) {
    function_c5d97378c723b5d9(var_4f676ac1aa69c28c);
    return false;
  }

  function_60d46d33607c2957(2);
  thread function_f1d0ece16271145e();
  function_d8cd8164557381e4(1);

  foreach(player in var_498bc94516b0c26a) {
    player val::set("ob_locked_in", "ascender_use", 0);
    player val::set("ob_locked_in", "vehicle_use", 0);
    player.var_91afdcee12ba0c8b = 1;
  }

  return true;
}

function private function_6bfab4bb3adf3ff0() {
  if(!isDefined(self.var_944574382a25d302)) {
    return;
  }

  namespace_76de21d55cf80789::function_48582991402cac50(self.var_944574382a25d302, 1);
  self.var_76cb6f8f45327ae1 = 1;
}

function private function_5b775fa6fe67ac6e(request_id, user_data, var_62a6b384c0358219) {
  activity_instance = user_data;

  if(!activity_instance) {
    return 0;
  }

  return activity_instance.var_76cb6f8f45327ae1;
}

function private function_5617506f4880534b(var_671b55344bb0546d, user_data, agent, var_23727b9f7278a780) {
  level endon(#"game_ended");
  agent endon(#"death");
  agent namespace_6280c51a6036a58a::function_5bc0e59d126a6295("difficulty5");
  activity_instance = user_data[0];

  if(!activity_instance) {
    return;
  }

  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"activity_ended");
  agent.qsetgoalpos = 1;
  agent.disabledropfromcombat = 1;
  var_4d3474cfba63be59 = user_data[1];
  var_d3250f371a9f18d5 = user_data[2];
  var_b77be3de97ed3658 = user_data[3];
  agent utility::ent_flag_wait("stealth_enabled");
  agent setstealthstate("combat");
  agent function_5c62b4d416b852ec(var_4d3474cfba63be59, var_d3250f371a9f18d5, var_b77be3de97ed3658);
  agent function_b8244c540aa8e664(var_4d3474cfba63be59, var_d3250f371a9f18d5 + 120);
  agent namespace_6677ae6d9a73bda::function_20336f89f16f7bb8();
  agent.var_437f238159c83b57 = 1;
}

function private function_34d5017e87d4a33d(var_671b55344bb0546d, user_data, agent) {
  level endon(#"game_ended");
  agent endon(#"death");
  activity_instance = user_data[0];

  if(!activity_instance) {
    return;
  }

  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"activity_ended");
  var_4d3474cfba63be59 = user_data[1];
  var_d3250f371a9f18d5 = user_data[2];
  var_b77be3de97ed3658 = user_data[3];
  agent namespace_20068dc888f24d36::function_311417deee5b4c1c();
  waitframe();
  agent function_5c62b4d416b852ec(var_4d3474cfba63be59, var_d3250f371a9f18d5, var_b77be3de97ed3658);

  while(true) {
    utility::waittill_notify_or_timeout("goal", 45);

    if(self iswithinscriptgoalRadius()) {
      break;
    }
  }

  agent.var_a2591b7b6a16fd5d = 0;
  agent function_b8244c540aa8e664(var_4d3474cfba63be59, var_d3250f371a9f18d5 + 120);
}

function private function_5c62b4d416b852ec(var_4d3474cfba63be59, var_d3250f371a9f18d5, var_b77be3de97ed3658) {
  agent = self;

  if(!(isDefined(agent.script_stealthgroup) && isDefined(level.stealth.combat_volumes[agent.script_stealthgroup]))) {
    goal_pos = getclosestpointonnavmesh(var_4d3474cfba63be59);
    agent.goalheight = var_b77be3de97ed3658;
    agent setgoalpos(goal_pos, var_d3250f371a9f18d5);
  }
}

function private function_b8244c540aa8e664(origin, radius) {
  agent = self;

  if(!agent.isactive) {
    return;
  }

  agent function_fa32376aaa88a7a2(origin, radius);
}

function private function_912341bf1b6fa07(trigger) {
  trigger endon(#"death");
  self endon(#"hash_fb6df4dc89de4dc5");

  while(true) {
    function_32c82117e50e9a33(trigger, 0, 1);
    wait 1;
  }
}

function private function_32c82117e50e9a33(trigger, var_1f6d980d47cb1d5c, var_e7660497d639c797) {
  trigger endon(#"death");
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");

  foreach(player in level.players) {
    if(!player) {
      continue;
    }

    if(!trigger) {
      return;
    }

    var_f35f8fd3e12149e0 = player istouching(trigger);

    if(var_f35f8fd3e12149e0 && player::isreallyalive(player)) {
      if(!activity_participation::function_e7fc1202ac164928(self, player)) {
        activity_participation::function_bc67362dace4370c(self, player);
      }
    } else if(activity_participation::function_e7fc1202ac164928(self, player)) {
      activity_participation::function_61aa2b2879f2c0a2(self, player);

      if(var_1f6d980d47cb1d5c) {}
    }

    if(var_e7660497d639c797) {
      waitframe();
    }
  }
}

function private function_d8cd8164557381e4(should_lock) {
  if(!self.var_2bf434cae30601c5) {
    return;
  }

  if(should_lock) {
    function_d6fb3bf3ae3a6f0e(self.var_2bf434cae30601c5);
    return;
  }

  function_78bff68ce1d873fb(self.var_2bf434cae30601c5);
}

function private function_90a74999dbb7d91d(countdown) {
  players = getplayersinradius(self.var_c4ba58fd936d79f1.origin, getdvarint(@ "hash_fa725cb73c179b41", 50000), getdvarint(@ "hash_3404e0016a3d3b8b", 60000));

  if(getdvarint(@ "hash_8582636667fe715d", 0)) {
    foreach(p in level.players) {
      if(arraycontains(players, p)) {
        logstring("[LIKM] announce player [" + p.name + "] " + self.varianttag + " will begin in " + countdown + " seconds");
        continue;
      }

      distance = distance2d(p.origin, self.var_c4ba58fd936d79f1.origin);
      z_offset = abs(p.origin[2] - self.var_c4ba58fd936d79f1.origin[2]);
      var_35c4531c9cf234c = distance <= getdvarint(@ "hash_fa725cb73c179b41", 50000) ? "true" : "false";
      var_b47560dfa6de1216 = z_offset <= getdvarint(@ "hash_3404e0016a3d3b8b", 60000) ? "true" : "false";
      logstring("[LIKM] not announce " + p.name + " in_radius:" + var_35c4531c9cf234c + " in_z_offset:" + var_b47560dfa6de1216);
    }
  }

  namespace_3192fb6d0258167::function_cb4750c84882dd07("locked_in_will_lock_down", players);
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(0, self);
  namespace_9085ae059032a84f::updatetimer(countdown, self);
  return players;
}

function private function_c5d97378c723b5d9(var_4f676ac1aa69c28c) {
  foreach(player in var_4f676ac1aa69c28c) {
    player thread namespace_9d8e359c3b1041e5::showsplashsharedfunc(#"sat_ob_activity_locked_in_failure");
  }
}

function private function_ffb1b8b5420190fb(origin, angles, var_2bffe6b64e444906, var_af5a1f64ce1b5058) {
  scriptable = spawnscriptable(%"sat_ob_locked_in_terminal", origin, angles);
  var_b8fc854b3b774560 = &function_f8d266d4ddd71ec8;
  var_46d5b8bbdcaf6d2e = &function_c953c183ac258190;

  if(var_2bffe6b64e444906) {
    var_b8fc854b3b774560 = var_2bffe6b64e444906;
  }

  if(var_af5a1f64ce1b5058) {
    var_46d5b8bbdcaf6d2e = var_af5a1f64ce1b5058;
  }

  interaction::function_2558ae94964fd952(scriptable, var_b8fc854b3b774560, undefined, undefined, var_46d5b8bbdcaf6d2e);
  return scriptable;
}

function private function_f8d266d4ddd71ec8(player) {
  if(!self.var_c7896a0e87e22039) {
    return;
  }

  if(!namespace_6677ae6d9a73bda::function_c55a70928f89278e(player)) {
    return;
  }

  namespace_6677ae6d9a73bda::function_e8a6a9c183f04a40(player);

  if(getdvarint(@ "hash_8582636667fe715d", 0)) {
    logstring("[LIKM] one key used");
  }

  self setscriptablepartstate(#"terminal", #"unusable_planted");
  activity_instance = self.var_c7896a0e87e22039;
  activity_instance notify(#"hash_843a7be69894608c", player);
}

function private function_c953c183ac258190(scriptable, player) {
  if(!player) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  if(!namespace_6677ae6d9a73bda::function_c55a70928f89278e(player)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"SAT_OB_ACTIVITIES/ACTIVITY_LOCKED_IN_TERMINAL_KEY_REQUIRED_HINT", #type: "HINT_NOBUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"SAT_OB_ACTIVITIES/ACTIVITY_LOCKED_IN_TERMINAL_INTERACTION_HINT", #type: "HINT_BUTTON"};
}

function private function_60d46d33607c2957(new_state) {
  if(new_state != 0 && new_state != 1 && new_state != 2) {
    assertmsg("<dev string:x3ed>" + new_state);
    return;
  }

  if(self.var_7dc199ddda6b1e41 == new_state) {
    return;
  }

  objidnum = self.var_bdb3c2835ac165b0.var_5461ea430344e215;
  self.var_7dc199ddda6b1e41 = new_state;

  if(self.var_7dc199ddda6b1e41 == 0) {
    players = [];

    foreach(player in level.players) {
      if(namespace_6677ae6d9a73bda::function_c55a70928f89278e(player)) {
        players[players.size] = player;
      }
    }

    if(players.size) {
      function_84a63ab9da0808da(objidnum, 0, players);
    }

    return;
  }

  if(self.var_7dc199ddda6b1e41 == 1) {
    function_84a63ab9da0808da(objidnum, 1);
    return;
  }

  if(self.var_7dc199ddda6b1e41 == 2) {
    var_498bc94516b0c26a = self.playerparticipants;
    function_84a63ab9da0808da(objidnum, 0, var_498bc94516b0c26a);
  }
}

function private function_648e919594e5e14d(var_bdb3c2835ac165b0) {
  var_5461ea430344e215 = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_locked_in_terminal", 0, 0);
  objidpoolmanager::update_objective_position(var_5461ea430344e215, var_bdb3c2835ac165b0.origin + (0, 0, 80));
  objective_removeallfrommask(var_5461ea430344e215);
  objective_showtoplayersinmask(var_5461ea430344e215);
  var_df9c2650ac154fee = function_43b5ed5a14a56573(#"hash_44b3eaaef88d4051", %"hovercard:hovercard_sat_ob_locked_in");
  function_3f1a6a0ae5901866(var_5461ea430344e215, var_df9c2650ac154fee);
  return var_5461ea430344e215;
}

function private function_84a63ab9da0808da(var_5461ea430344e215, var_8e53a3d2ed7595b, var_6e07acb54f362252) {
  objective_removeallfrommask(var_5461ea430344e215);

  if(var_8e53a3d2ed7595b) {
    objective_hidefromplayersinmask(var_5461ea430344e215);
    return;
  }

  if(!var_6e07acb54f362252) {
    return;
  }

  namespace_d7fa4530141146a5::function_7c5730b9151d91(var_6e07acb54f362252, var_5461ea430344e215);
}

function private function_f1d0ece16271145e() {
  if(!self.var_4ba1aa8d204d345c.size || self.var_4ba1aa8d204d345c.size < 2) {
    assertmsg("<dev string:x414>" + self.var_4ba1aa8d204d345c.size + "<dev string:x462>");
    return;
  }

  points = arrayrandomize(self.var_4ba1aa8d204d345c);
  var_21c3b67f1a74cd8e = points[0].origin;
  var_40bba9cb229b04e4 = points[0].angles;
  self.var_1a5e6a66bf21db = utility::callsharedfunc(#"hash_64a9edd36b275b6", #"spawn", var_21c3b67f1a74cd8e, "super_black_hat", undefined, #"tactical", var_40bba9cb229b04e4);
  var_21c3b67f1a74cd8e = points[1].origin;
  var_40bba9cb229b04e4 = points[1].angles;
  self.var_b72cdffd7be2bc1d = utility::callsharedfunc(#"hash_64a9edd36b275b6", #"spawn", var_21c3b67f1a74cd8e, "super_vision_pulse", undefined, #"default", var_40bba9cb229b04e4);
}

function private function_6554c926480d981a(var_c4ba58fd936d79f1) {
  self.var_5924a5853fd4245b = 0;
  return function_56419ead2ca7d9f5(var_c4ba58fd936d79f1);
}

function private function_fa2ad8af010fa4cf() {
  self.var_e0c7b561c9a2bd58 = undefined;
  self.var_5924a5853fd4245b = 0;
  namespace_5de3ad267e3fd237::function_dae173aeb1a50001(&function_b266d61b865ee2bc, self);
}

function private function_1f2f96ccdec24c91() {
  foreach(var_e39f05514bc5a668 in self.var_5c5eccc9a3ac4d61) {
    if(var_e39f05514bc5a668.var_3aa6f02606391e5a) {
      var_e39f05514bc5a668.var_3aa6f02606391e5a namespace_5de3ad267e3fd237::function_6670c8de4d0bed14();
      var_e39f05514bc5a668.var_3aa6f02606391e5a = undefined;
    }
  }
}

function private function_56419ead2ca7d9f5(var_c4ba58fd936d79f1) {
  if(!var_c4ba58fd936d79f1) {
    assertmsg("<dev string:x479>");
    return false;
  }

  var_6469c1e4d3ac4060 = var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("firewall_spawn_root", "script_noteworthy");

  if(!var_6469c1e4d3ac4060) {
    assertmsg("<dev string:x4bb>" + var_c4ba58fd936d79f1.targetname + "<dev string:x1db>" + "<dev string:x4fd>");
    return false;
  }

  var_5c5eccc9a3ac4d61 = var_6469c1e4d3ac4060 namespace_be3150865da9d2f1::function_cf08deb3645464d3("firewall_spawn", "script_noteworthy");

  if(!var_5c5eccc9a3ac4d61.size) {
    assertmsg("<dev string:x511>" + var_6469c1e4d3ac4060.targetname + "<dev string:x54f>" + "<dev string:x578>");
    return false;
  }

  var_a511e8b1685b11e0 = float(var_6469c1e4d3ac4060.var_235de1e35f60da4f ?? "1.0");
  var_b7683ae503cabf6e = float(var_6469c1e4d3ac4060.var_5accfd2db39d41b7 ?? "1.0");

  var_a511e8b1685b11e0 = getdvarfloat(@ "hash_29d431a2bbcb5b79", var_a511e8b1685b11e0);
  var_b7683ae503cabf6e = getdvarfloat(@ "hash_ea80a77068d9eb41", var_b7683ae503cabf6e);

  var_c8a31dd39b2c1fd2 = int(ceil(var_a511e8b1685b11e0 * var_5c5eccc9a3ac4d61.size));

  if(!var_c8a31dd39b2c1fd2) {
    assertmsg("<dev string:x587>" + self.varianttag + "<dev string:x5bc>" + var_5c5eccc9a3ac4d61.size + "<dev string:x5c6>" + var_a511e8b1685b11e0 + "<dev string:x5d2>" + var_c8a31dd39b2c1fd2);
    return false;
  }

  var_3c8741fb2d93bbd8 = int(ceil(var_b7683ae503cabf6e * var_c8a31dd39b2c1fd2));

  if(!var_3c8741fb2d93bbd8) {
    assertmsg("<dev string:x5e7>" + self.varianttag + "<dev string:x5bc>" + var_c8a31dd39b2c1fd2 + "<dev string:x5c6>" + var_b7683ae503cabf6e + "<dev string:x5d2>" + var_3c8741fb2d93bbd8);
    return false;
  }

  self.var_d622c8954bda1fee = var_3c8741fb2d93bbd8;
  self.var_5c5eccc9a3ac4d61 = function_e956b562488e79cc(var_5c5eccc9a3ac4d61, var_c8a31dd39b2c1fd2);

  foreach(var_e39f05514bc5a668 in self.var_5c5eccc9a3ac4d61) {
    var_e39f05514bc5a668.health = function_5e0f13e377b551e6();
    var_e39f05514bc5a668.var_ff41aba15eadee14 = var_e39f05514bc5a668 namespace_be3150865da9d2f1::function_cf08deb3645464d3("drone_spawn", "script_noteworthy");

    if(!var_e39f05514bc5a668.var_ff41aba15eadee14.size) {
      iprintln("WARNING! Locked In: [Step3] no drone spawn points found linked to " + var_e39f05514bc5a668.targetname + ". Link structs with script_noteworthy = " + "drone_spawn" + " and will use attacker or firewall entity as default spawn point");
    }

    var_3aa6f02606391e5a = namespace_5de3ad267e3fd237::function_37c842ffd11cc4a0(var_e39f05514bc5a668, self);
    var_e39f05514bc5a668.var_3aa6f02606391e5a = var_3aa6f02606391e5a;
  }

  namespace_5de3ad267e3fd237::function_3369c062236b8a16(&function_b266d61b865ee2bc, self);

  if(!function_e876d50ce76be509()) {
    return false;
  }

  return true;
}

function private function_e876d50ce76be509() {
  if(getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "<dev string:x61d>"), 0)) {
    return true;
  }

  var_9ce72ff40fef8071 = self.varianttag + "_FIREWALL_GUILD_BOTS_ENCOUNTER";
  self.var_e0c7b561c9a2bd58 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_9ce72ff40fef8071, 1, 0, 1, 2);

  if(!isDefined(self.var_e0c7b561c9a2bd58)) {
    assertmsg("<dev string:x638>" + var_9ce72ff40fef8071);
    return false;
  }

  namespace_76de21d55cf80789::function_52d1342183200a8f(self.var_e0c7b561c9a2bd58, &function_19290580a65bd12d, self);
  return true;
}

function private function_b3aee78e2d37f912(var_c4ba58fd936d79f1) {
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");

  if(getdvarint(@ "hash_8582636667fe715d", 0)) {
    var_a9d2a9c6a6bb374 = "";
    participants = self.playerparticipants;

    foreach(player in participants) {
      var_a9d2a9c6a6bb374 += player.name + ", ";
    }

    logstring("[LIKM] " + self.varianttag + " firewall phase started, participants = " + var_a9d2a9c6a6bb374);
  }

  var_f160198685285947 = self.var_5c5eccc9a3ac4d61;
  var_4fcb179eef5469cb = self.var_d622c8954bda1fee;

  if(var_4fcb179eef5469cb > var_f160198685285947.size) {
    assertmsg("<dev string:x683>" + var_c4ba58fd936d79f1.var_e794fff52a9443b0 + "<dev string:x6cb>" + var_c4ba58fd936d79f1.name + "<dev string:x25e>" + var_f160198685285947.size + "<dev string:x6ce>" + var_4fcb179eef5469cb);
    return 0;
  }

  foreach(var_e39f05514bc5a668 in var_f160198685285947) {
    var_e39f05514bc5a668.var_3aa6f02606391e5a namespace_5de3ad267e3fd237::function_1b3295e0d1284b54();
  }

  var_c4687fb9be55848d = function_6ccc1a96daaa88d1();
  function_f2740f124420874d(var_4fcb179eef5469cb, var_c4687fb9be55848d);
  var_59ef283463cdee6b = function_9c07d5d09d48bec();
  childthread utility::delay_notify(var_59ef283463cdee6b, "locked_in_active_bots_in_destroy_firewall_phase");
  childthread function_f977542ee64ec7b6();

  function_57f42d516be9a74c(self.playerparticipants, "<dev string:x6da>" + var_4fcb179eef5469cb + "<dev string:x6e3>");

  msg = utility::waittill_any_timeout(var_c4687fb9be55848d, "all_firewalls_destroyed");
  self notify(#"hash_76b265873640b19");
  namespace_9085ae059032a84f::updatetimer(0, self);

  foreach(var_e39f05514bc5a668 in var_f160198685285947) {
    if(var_e39f05514bc5a668.var_3aa6f02606391e5a namespace_5de3ad267e3fd237::function_7c7ddc535d76d0ab()) {
      var_e39f05514bc5a668.var_3aa6f02606391e5a namespace_5de3ad267e3fd237::function_8babea4f625910ad();
    }
  }

  if(msg == "all_firewalls_destroyed") {
    wait 1;
    return 1;
  }

  return 0;
}

function private function_f977542ee64ec7b6() {
  self notify(#"hash_e80e0bf6a2f117fc");
  self endon(#"hash_e80e0bf6a2f117fc");
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");
  self endon(#"hash_76b265873640b19");
  percent = function_98a840e7130611e7();
  var_4fcb179eef5469cb = int(ceil(percent * self.var_d622c8954bda1fee / 100));

  while(true) {
    self waittill(#"hash_7fa1ed80cd7f522a");
    remain = self.var_d622c8954bda1fee - self.var_5924a5853fd4245b;

    if(remain <= 0) {
      break;
    }

    if(remain > var_4fcb179eef5469cb) {
      continue;
    }

    foreach(var_e39f05514bc5a668 in self.var_5c5eccc9a3ac4d61) {
      if(var_e39f05514bc5a668.var_3aa6f02606391e5a namespace_5de3ad267e3fd237::function_7c7ddc535d76d0ab()) {
        var_e39f05514bc5a668.var_3aa6f02606391e5a namespace_5de3ad267e3fd237::function_9a9e820bb3bf9112(1);
      }
    }

    break;
  }
}

function private function_b266d61b865ee2bc(activity_instance, var_46159e2772b2df4) {
  if(var_46159e2772b2df4) {
    return;
  }

  var_4fcb179eef5469cb = activity_instance.var_d622c8954bda1fee;
  activity_instance.var_5924a5853fd4245b++;
  activity_instance notify(#"hash_7fa1ed80cd7f522a");

  function_57f42d516be9a74c(activity_instance.playerparticipants, "<dev string:x6f6>" + activity_instance.var_5924a5853fd4245b + "<dev string:x702>" + var_4fcb179eef5469cb);

  var_cd5b89e2f1810ec2 = clampint(activity_instance.var_5924a5853fd4245b, 0, var_4fcb179eef5469cb);
  namespace_9085ae059032a84f::updateprogress(var_cd5b89e2f1810ec2, activity_instance, var_4fcb179eef5469cb);

  if(activity_instance.var_5924a5853fd4245b == var_4fcb179eef5469cb) {
    activity_instance notify(#"all_firewalls_destroyed");
  }
}

function private function_f2740f124420874d(var_3c8741fb2d93bbd8, var_c4687fb9be55848d) {
  namespace_3192fb6d0258167::function_cb4750c84882dd07("locked_in_lock_down_begin");
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(1, self);
  namespace_9085ae059032a84f::updatetimer(var_c4687fb9be55848d, self);
  namespace_9085ae059032a84f::updateprogress(0, self, var_3c8741fb2d93bbd8);
}

function private function_19290580a65bd12d(requestid, activity_instance, agent, data) {
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"activity_ended");
  agent endon(#"death");
  agent function_49f15c18129ee886(activity_instance);

  if(agent.subclass == #"dawg") {
    namespace_20068dc888f24d36::function_e71ebb740229bec2(agent);
  }

  if(data.waveindex == 0) {
    if(function_a8cd47747c30ec54(data.spawnfilter)) {
      agent childthread namespace_9befa67ded0b02fe::function_8e231efbddecc102();
      agent childthread function_b5c35a59377ebbcb(activity_instance);
    }
  }
}

function private function_a8cd47747c30ec54(spawn_filter) {
  if(!spawn_filter) {
    return false;
  }

  return spawn_filter == #"hash_2016a124975d9565" || spawn_filter == #"hash_121b7e36fa1c7ff6" || spawn_filter == #"hash_459001fbc7e6b395";
}

function private function_b5c35a59377ebbcb(activity_instance) {
  agent = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"activity_ended");
  agent endon(#"death");
  activity_instance waittill(#"locked_in_active_bots_in_destroy_firewall_phase");
  agent thread namespace_9befa67ded0b02fe::function_a454b3e78fa369f4();
}

function private function_ecab317ff40c6631() {
  var_f160198685285947 = self.var_5c5eccc9a3ac4d61;

  foreach(var_e39f05514bc5a668 in var_f160198685285947) {
    if(var_e39f05514bc5a668.var_3aa6f02606391e5a) {
      var_e39f05514bc5a668.var_3aa6f02606391e5a namespace_5de3ad267e3fd237::function_a08f109bc062fffe();
    }
  }
}

function private function_b36f6e8670856539(var_c4ba58fd936d79f1) {
  var_d3ae95471112404e = var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("defend_area", "script_noteworthy");

  if(!var_d3ae95471112404e) {
    assertmsg("<dev string:x706>" + self.varianttag + "<dev string:x1db>" + "<dev string:x754>");
    return false;
  }

  defend_radius = 300;
  self.defend_origin = var_d3ae95471112404e.origin;
  self.defend_radius = defend_radius;
  self.var_d02c5baaa35eb2ba = function_23ff11e6fbb03763(var_d3ae95471112404e);

  if(!function_4949f9b454124db2()) {
    return false;
  }

  var_4927c4176c13e56e = var_d3ae95471112404e namespace_be3150865da9d2f1::function_cf08deb3645464d3("defend_dawg_spawn_info", "script_noteworthy");

  if(var_4927c4176c13e56e.size) {
    self.var_c1f21b313ef4d92e = function_bcf118f3944029bc(var_4927c4176c13e56e);
  }

  return true;
}

function private function_23ff11e6fbb03763(var_d3ae95471112404e) {
  var_f5db82daf16e64b6 = var_d3ae95471112404e.var_297c4a455dbf7232;

  if(!var_f5db82daf16e64b6) {
    assertmsg("<dev string:x760>" + self.varianttag + "<dev string:x7a4>" + "<dev string:x754>" + "<dev string:x7d5>");
    return;
  }

  var_811fb4db7b27ba42 = strtok(var_f5db82daf16e64b6, ",");

  if(!var_811fb4db7b27ba42) {
    assertmsg("<dev string:x7ff>" + self.varianttag + "<dev string:x845>");
    return;
  }

  var_f32671aea7c3cbad = [];
  count = 0;

  var_488f8cdea82dd750 = undefined;

  for(i = 0; i < var_811fb4db7b27ba42.size; i++) {
    wave_index = int(var_811fb4db7b27ba42[i]);
    var_f32671aea7c3cbad[wave_index] = count;
    count++;

    if(isDefined(var_488f8cdea82dd750)) {
      assert(var_488f8cdea82dd750 < wave_index, "<dev string:x88e>" + self.varianttag + "<dev string:x8e2>");
    }

    var_488f8cdea82dd750 = wave_index;
  }

  return var_f32671aea7c3cbad;
}

function private function_4949f9b454124db2() {
  if(getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "<dev string:x912>"), 0)) {
    return true;
  }

  var_9ce72ff40fef8071 = self.varianttag + "_DEFEND_GUILD_BOTS_ENCOUNTER";
  self.var_ee52362b2cde8e69 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_9ce72ff40fef8071, 1, 0, 1, 2);

  if(!isDefined(self.var_ee52362b2cde8e69)) {
    assertmsg("<dev string:x92b>" + var_9ce72ff40fef8071);
    return false;
  }

  ai_spawn_director::function_5c8b22954b3bfa37(self.var_ee52362b2cde8e69, &function_342e07a393a6caad, self);
  var_5dc298dfb5cfa8c5 = function_6778960c19e9b29f();
  self.var_24e6b84b230d5fff = function_5e846601bd279333(var_5dc298dfb5cfa8c5);
  namespace_76de21d55cf80789::function_52d1342183200a8f(self.var_ee52362b2cde8e69, &function_612280a537022e31, self);
  return true;
}

function private function_5e846601bd279333(var_221f8a198c178951) {
  var_181baa8e4bba4017 = [];

  for(wave_index = 0; wave_index < var_221f8a198c178951; wave_index++) {
    foreach(prefix in [#"hash_783e4dd8d133ee9e", #"hash_16a6dd1ed0b8d89b", #"hash_f3c4931fba54e4ee"]) {
      var_181baa8e4bba4017[hashcat(prefix, wave_index)] = wave_index;
    }
  }

  return var_181baa8e4bba4017;
}

function private function_bcf118f3944029bc(var_4927c4176c13e56e) {
  var_7552482be5f95dde = [];

  foreach(var_c60831fe9b32324 in var_4927c4176c13e56e) {
    origin = var_c60831fe9b32324.origin;
    angles = var_c60831fe9b32324.angles;
    wave_index = var_c60831fe9b32324.var_79b7c655ce049d61;

    if(wave_index) {
      var_55df3d503754c580 = int(wave_index);

      if(!isDefined(var_7552482be5f95dde[var_55df3d503754c580])) {
        var_7552482be5f95dde[var_55df3d503754c580] = [];
      }

      spawn_info = {
        #angles: angles, #origin: origin
      };
      var_7552482be5f95dde[var_55df3d503754c580][var_7552482be5f95dde[var_55df3d503754c580].size] = spawn_info;
      continue;
    }

    assertmsg("<dev string:x974>" + var_c60831fe9b32324.targetname + "<dev string:x9dc>" + "<dev string:xa0e>" + "<dev string:xa25>");
  }

  return var_7552482be5f95dde;
}

function private function_eb1941453fd6a371() {
  self.var_ee52362b2cde8e69 = undefined;
  function_67a8aaa271a1c481(self.var_73287bf7e8430e6);
  self.var_73287bf7e8430e6 = undefined;
  function_bbad547a7d6c9fbd(self.var_ccccfcce7fb2be71);
  self.var_ccccfcce7fb2be71 = undefined;
  self.defend_origin = undefined;
  self.defend_radius = undefined;
  self.var_24e6b84b230d5fff = undefined;
  self.var_e4d43105b27fe7a7 = undefined;
  self.var_d02c5baaa35eb2ba = undefined;
  self.var_c1f21b313ef4d92e = undefined;

  if(self.var_e3f985ebf17c9623) {
    foreach(var_f6bdecabc02013f3 in self.var_e3f985ebf17c9623) {
      var_f6bdecabc02013f3 delete();
    }

    self.var_e3f985ebf17c9623 = undefined;
  }
}

function private function_c7fefba328838dec() {
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");

  if(getdvarint(@ "hash_8582636667fe715d", 0)) {
    var_a9d2a9c6a6bb374 = "";
    participants = self.playerparticipants;

    foreach(player in participants) {
      var_a9d2a9c6a6bb374 += player.name + ", ";
    }

    logstring("[LIKM] " + self.varianttag + " defend phase started, participants = " + var_a9d2a9c6a6bb374);
  }

  defend_radius = self.defend_radius;

  if(!defend_radius) {
    assertmsg("<dev string:xa55>" + self.varianttag);
    return false;
  }

  defend_origin = self.defend_origin;

  if(!defend_origin) {
    assertmsg("<dev string:xa89>" + self.varianttag);
    return false;
  }

  var_c4687fb9be55848d = function_d213f86ac0f7ae65();
  function_dcb4d9306bb49a94(var_c4687fb9be55848d);
  function_ecab317ff40c6631();
  function_5ee902f9f80e756d();
  self.var_ccccfcce7fb2be71 = function_d66c6e5d3ecbe9fe(defend_origin);
  self.var_73287bf7e8430e6 = function_355de64f37359657(defend_origin, defend_radius, 0, "neutral", self.playerparticipants);
  childthread function_9d7f7420110d9ec();
  thread function_9f07166f173b67a4(defend_origin, defend_radius);
  msg = utility::waittill_any_timeout(var_c4687fb9be55848d, "locked_in_defend_success");
  self notify(#"hash_af054e194ea298ba");
  function_67a8aaa271a1c481(self.var_73287bf7e8430e6);
  self.var_73287bf7e8430e6 = undefined;
  function_bbad547a7d6c9fbd(self.var_ccccfcce7fb2be71);
  self.var_ccccfcce7fb2be71 = undefined;
  namespace_9085ae059032a84f::updatetimer(0, self);

  if(msg != "locked_in_defend_success") {
    return false;
  }

  if(self.playerparticipants.size == 0) {
    return false;
  }

  wait 1;
  return true;
}

function private function_dcb4d9306bb49a94(var_c4687fb9be55848d) {
  namespace_3192fb6d0258167::function_cb4750c84882dd07("locked_in_defend_begin");
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(2, self);
  namespace_9085ae059032a84f::updatetimer(var_c4687fb9be55848d, self);
  namespace_9085ae059032a84f::updateprogress(0, self, 1);
}

function private function_9f07166f173b67a4(defend_origin, defend_radius) {
  self notify(#"hash_4970106344c4d369");
  self endon(#"hash_4970106344c4d369");
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");
  self endon(#"hash_af054e194ea298ba");

  thread function_522a0df9525dbdfd(defend_origin, defend_radius, (1, 0.5, 0), ["<dev string:xabd>"]);

  var_97b59ccdf938113c = function_39af61bdfc48234();
  defend_duration = 0;
  self.var_e4d43105b27fe7a7 = 0;
  function_232f96045fc89279(self.var_e4d43105b27fe7a7);

  while(defend_duration < var_97b59ccdf938113c) {
    wait 1;

    if(!function_8da693c7cdade740(defend_origin, defend_radius)) {
      continue;
    }

    defend_duration++;

    if(self.var_e4d43105b27fe7a7 + 1 < function_6778960c19e9b29f()) {
      threshold = (self.var_e4d43105b27fe7a7 + 1) * function_83e30f8a24e1e37b();

      if(defend_duration >= threshold) {
        self.var_e4d43105b27fe7a7++;
        function_232f96045fc89279(self.var_e4d43105b27fe7a7);
      }
    }

    var_f262e1407e048b77 = clampint(defend_duration, 0, var_97b59ccdf938113c);
    i_percent = int(var_f262e1407e048b77 / var_97b59ccdf938113c * 100);
    namespace_9085ae059032a84f::updateprogress(i_percent, self, 100);

    remain = var_97b59ccdf938113c - var_f262e1407e048b77;
    function_57f42d516be9a74c(self.playerparticipants, "<dev string:xacc>" + remain + "<dev string:xad3>");
  }

  self notify(#"locked_in_defend_success");
}

function private function_8da693c7cdade740(center_origin, radius) {
  var_4ec328e85d3f730d = getplayersinradius(center_origin, radius, 180, 1);

  foreach(player in var_4ec328e85d3f730d) {
    if(!player::isreallyalive(player)) {
      continue;
    }

    if(!activity_participation::function_e7fc1202ac164928(self, player)) {
      continue;
    }

    return true;
  }

  return false;
}

function private function_ffbbcdd2f2eafadd(player_list) {
  if(!self.var_73287bf7e8430e6) {
    return;
  }

  foreach(player in player_list) {
    self.var_73287bf7e8430e6 game_utility::questcircle_hidefromplayer(player);
  }
}

function private function_342e07a393a6caad(request_id, user_data, var_62a6b384c0358219) {
  activity_instance = user_data;

  if(!activity_instance) {
    return false;
  }

  var_8f9d25c8f9db322f = activity_instance function_8d20309c2c9ecce9(var_62a6b384c0358219);

  if(var_8f9d25c8f9db322f) {
    return true;
  }

  return false;
}

function private function_232f96045fc89279(wave_index) {
  self notify("locked_in_defend_wave_begin_" + wave_index);
  self notify(#"hash_7177a3671e4c9047", wave_index);
}

function private function_8d20309c2c9ecce9(wave_index) {
  if(!isDefined(self.var_e4d43105b27fe7a7)) {
    return false;
  }

  if(self.var_d02c5baaa35eb2ba) {
    var_4eae9f4b78c4317b = self.var_d02c5baaa35eb2ba[self.var_e4d43105b27fe7a7];
    return (wave_index == var_4eae9f4b78c4317b);
  }

  return self.var_e4d43105b27fe7a7 == wave_index;
}

function private function_612280a537022e31(requestid, activity_instance, agent, data) {
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"activity_ended");
  agent endon(#"death");
  agent function_49f15c18129ee886(activity_instance);

  if(agent.subclass == "dawg") {
    namespace_20068dc888f24d36::function_e71ebb740229bec2(agent);
  }

  if(data.waveindex == 0) {
    wave_index = activity_instance function_cac85509d0bc8f40(data.spawnfilter);

    if(isDefined(wave_index)) {
      agent childthread namespace_9befa67ded0b02fe::function_8e231efbddecc102();
      agent childthread function_fb069316a231df9b(activity_instance, wave_index);
    }
  }
}

function private function_cac85509d0bc8f40(spawn_filter) {
  if(!spawn_filter) {
    return;
  }

  return self.var_24e6b84b230d5fff[spawn_filter];
}

function private function_fb069316a231df9b(activity_instance, wave_index) {
  agent = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"activity_ended");
  agent endon(#"death");
  activity_instance waittill("locked_in_defend_wave_begin_" + wave_index);
  var_59ef283463cdee6b = activity_instance function_3e0216b2942462a0();
  wait var_59ef283463cdee6b;
  agent thread namespace_9befa67ded0b02fe::function_a454b3e78fa369f4();
}

function private function_9d7f7420110d9ec() {
  self notify(#"hash_bd2406f14edfbed3");
  self endon(#"hash_bd2406f14edfbed3");
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");
  self endon(#"hash_af054e194ea298ba");
  level endon(#"game_ended");

  if(!self.var_c1f21b313ef4d92e) {
    return;
  }

  while(true) {
    self waittill(#"hash_7177a3671e4c9047", wave_index);

    if(!self.var_c1f21b313ef4d92e[wave_index]) {
      continue;
    }

    var_b976649e91a59b2f = self.var_c1f21b313ef4d92e[wave_index];

    foreach(spawn_info in var_b976649e91a59b2f) {
      origin = spawn_info.origin;
      angles = spawn_info.angles;
      thread function_e3f2f06ad33c284(origin, angles);
    }
  }
}

function private function_e3f2f06ad33c284(spawn_point, spawn_angles) {
  self endon(#"hash_af054e194ea298ba");

  if(!isDefined(self.var_e3f985ebf17c9623)) {
    self.var_e3f985ebf17c9623 = [];
  }

  var_f6bdecabc02013f3 = namespace_20068dc888f24d36::function_8c530571ebdae35a(spawn_point);
  var_f6bdecabc02013f3.var_6b368a0a50a424c5 = 1;
  var_f6bdecabc02013f3 endon(#"death");
  self.var_e3f985ebf17c9623[self.var_e3f985ebf17c9623.size] = var_f6bdecabc02013f3;
  namespace_20068dc888f24d36::function_ded5fcf7673a2ae6(var_f6bdecabc02013f3, spawn_point, spawn_angles);
}

function private function_d66c6e5d3ecbe9fe(var_43dedeac8034f339) {
  if(!self.playerparticipants.size) {
    return;
  }

  var_fcdb838fe60a71d9 = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_locked_in_defend_area", 0, 1);
  objidpoolmanager::update_objective_position(var_fcdb838fe60a71d9, var_43dedeac8034f339 + (0, 0, 80));
  return var_fcdb838fe60a71d9;
}

function private function_bbad547a7d6c9fbd(var_fcdb838fe60a71d9) {
  if(!isDefined(var_fcdb838fe60a71d9)) {
    return;
  }

  namespace_d7fa4530141146a5::function_501e44ea1cb9219d(var_fcdb838fe60a71d9);
}

function private function_91f08a0f88e59e31(var_c4ba58fd936d79f1) {
  if(getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "<dev string:xad5>"), 0)) {
    return true;
  }

  self.var_26d9f196913c7273 = undefined;
  var_bd3dc139b2001bb2 = self.varianttag + "_ONSLAUGHT_ENCOUNTER";
  self.var_d037e5bfe8d0720f = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 0, 0, 1, 2);

  if(!isDefined(self.var_d037e5bfe8d0720f)) {
    assertmsg("<dev string:xaf1>" + var_bd3dc139b2001bb2);
    return false;
  }

  namespace_76de21d55cf80789::function_d33de057e760c97b(self.var_d037e5bfe8d0720f, &function_c94915425d7baaca, [self]);
  namespace_76de21d55cf80789::function_52d1342183200a8f(self.var_d037e5bfe8d0720f, &function_91ee5c7f5c92ba24, self);
  return true;
}

function private function_73bb9adc0323aea1() {
  self.var_d037e5bfe8d0720f = undefined;
  self.var_26d9f196913c7273 = undefined;
  function_c32dd0c5eab60008();
}

function private function_4cf9060b1a4be99c() {
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");

  if(getdvarint(@ "hash_8582636667fe715d", 0)) {
    var_a9d2a9c6a6bb374 = "";
    participants = self.playerparticipants;

    foreach(player in participants) {
      var_a9d2a9c6a6bb374 += player.name + ", ";
    }

    logstring("[LIKM] " + self.varianttag + " onslaught phase started, participants = " + var_a9d2a9c6a6bb374);
  }

  function_5fdb746c41a5fa79();

  if(isDefined(self.var_d037e5bfe8d0720f)) {
    namespace_76de21d55cf80789::function_48582991402cac50(self.var_d037e5bfe8d0720f, 1);
  }

  var_ddf696ead2fec018 = function_a7dbbaa40046135();

  function_57f42d516be9a74c(self.playerparticipants, "<dev string:xb32>" + var_ddf696ead2fec018 + "<dev string:xb4d>");

  namespace_9085ae059032a84f::updatetimer(var_ddf696ead2fec018, self);

  if(getdvarint(@ "hash_c2105dfb5c840eff", 0)) {
    utility::waittill_any_timeout(var_ddf696ead2fec018, "<dev string:xb50>");
  } else {
    wait var_ddf696ead2fec018;
  }

  self notify(#"hash_44d114854efcd9ab");
  self.var_26d9f196913c7273 = 1;

  if(self.var_bdb3c2835ac165b0.var_635f7fb0818ff77c) {
    self.var_bdb3c2835ac165b0.var_635f7fb0818ff77c setscriptablepartstate(#"terminal", #"unusable_destroyed");
  }

  childthread function_b0fcfc5c810260ba(1);
  childthread function_f36b1d8b1ef9fcac();
  function_8ed9429f96ca0822(self.playerparticipants);
  return true;
}

function private function_c94915425d7baaca(requestid, user_data) {
  activity_instance = user_data[0];

  if(activity_instance.var_26d9f196913c7273) {
    return true;
  }

  return false;
}

function private function_91ee5c7f5c92ba24(requestid, activity_instance, agent, data) {
  agent function_49f15c18129ee886(activity_instance);
}

function private function_b0fcfc5c810260ba(delay = 0) {
  self notify(#"hash_7d4499ab49b7078e");
  self endon(#"hash_7d4499ab49b7078e");
  level endon(#"game_ended");

  if(delay) {
    wait delay;
  }

  function_39267c540074dea6();
  function_b9ba7e08f677f663(self.var_944574382a25d302);
  function_b9ba7e08f677f663(self.var_e0c7b561c9a2bd58);
  function_b9ba7e08f677f663(self.var_ee52362b2cde8e69);

  if(self.var_e3f985ebf17c9623) {
    foreach(var_f6bdecabc02013f3 in self.var_e3f985ebf17c9623) {
      if(!var_f6bdecabc02013f3.var_faacef7936eeb313) {
        continue;
      }

      foreach(dawg in var_f6bdecabc02013f3.var_faacef7936eeb313) {
        dawg dawg::function_f98e1e6151761c09();
      }

      var_f6bdecabc02013f3 delete();
    }

    self.var_e3f985ebf17c9623 = undefined;
  }
}

function private function_f36b1d8b1ef9fcac() {
  self notify(#"hash_767529b210551bea");
  self endon(#"hash_767529b210551bea");
  level endon(#"game_ended");

  if(!isDefined(self.var_d037e5bfe8d0720f)) {
    return;
  }

  if(!namespace_76de21d55cf80789::function_e9bac21ccee7cf24(self.var_d037e5bfe8d0720f)) {
    return;
  }

  data = function_9b649316adcccbaa(self.var_d037e5bfe8d0720f);

  foreach(agent in data.ai) {
    if(!isalive(agent)) {
      continue;
    }

    agent val::set("locked_in_agent", "ignoreall", 1);
  }

  self waittill(#"locked_in_onslaught_kill_bots");
  function_b9ba7e08f677f663(self.var_d037e5bfe8d0720f);
}

function private function_b9ba7e08f677f663(var_3d5d0bd9f9622192) {
  if(!isDefined(var_3d5d0bd9f9622192)) {
    return;
  }

  if(!namespace_76de21d55cf80789::function_e9bac21ccee7cf24(var_3d5d0bd9f9622192)) {
    return;
  }

  data = function_9b649316adcccbaa(var_3d5d0bd9f9622192);

  foreach(agent in data.ai) {
    if(!isalive(agent)) {
      continue;
    }

    agent thread function_a041a54f40b7dc8a();
  }

  namespace_76de21d55cf80789::function_1010ba035d94f9f1(var_3d5d0bd9f9622192);
}

function private function_a041a54f40b7dc8a() {
  self endon(#"death");
  self.var_a13bed1ac47e1b2c = 1;
  self.dropweapon = 0;
  self.nodrop = 1;
  val::set("locked_in_agent", "ignoreall", 1);
  var_68d856e9730bd509 = randomfloat(2);
  wait var_68d856e9730bd509;
  self kill();
}

function private function_5fdb746c41a5fa79() {
  namespace_3192fb6d0258167::function_cb4750c84882dd07("locked_in_survive_onslaught");
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(3, self);
  namespace_9085ae059032a84f::updateprogress(0, self, 1);
}

function private function_8ed9429f96ca0822(players) {
  self notify(#"hash_218eabc8aa8b07b8");
  self endon(#"hash_218eabc8aa8b07b8");

  if(!players.size) {
    return;
  }

  var_6429434aad1f7c68 = 2;
  var_ffc25cdd69f94e5d = 1;
  var_d893cea672831a85 = 2;
  var_1ddbdf0604d6812e = 3;
  var_5add1da6fc6fea9a = 0;
  var_bd7169cffd005e79 = var_6429434aad1f7c68 + var_ffc25cdd69f94e5d + var_d893cea672831a85 + var_1ddbdf0604d6812e * 0.5 - 2;
  childthread utility::delay_notify(var_bd7169cffd005e79, "locked_in_onslaught_kill_bots");
  function_7c65635f46b20436(players, 0, var_6429434aad1f7c68, var_ffc25cdd69f94e5d, var_d893cea672831a85, var_1ddbdf0604d6812e, var_5add1da6fc6fea9a);

  if(players.size) {
    foreach(player in players) {
      player.var_dffd7a708f1095d9 = 0;
      player hud_util::function_e71c430005379a39("locked_in_onslaught_custom_overlay");
    }
  }
}

function private function_c32dd0c5eab60008() {
  self notify(#"hash_892ba6fee6dbd1b");

  foreach(player in level.players) {
    if(player.var_dffd7a708f1095d9) {
      namespace_a350a26c6d662a6a::function_df8118cc37c9e245(player, "locked_in_onslaught");
      player hud_util::function_e71c430005379a39("locked_in_onslaught_custom_overlay");
      player.var_dffd7a708f1095d9 = 0;
    }
  }
}

function private function_7c65635f46b20436(players, var_f35f8fd3e12149e0, var_6429434aad1f7c68 = 0, var_ffc25cdd69f94e5d = 3, var_d893cea672831a85 = 0, var_1ddbdf0604d6812e = 2, var_5add1da6fc6fea9a = 0) {
  self notify(#"hash_869888ffba9a35d0");
  self endon(#"hash_869888ffba9a35d0");
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");
  self endon(#"hash_892ba6fee6dbd1b");
  var_dc01dab25df1076 = var_6429434aad1f7c68 + var_ffc25cdd69f94e5d + var_d893cea672831a85 + var_1ddbdf0604d6812e + var_5add1da6fc6fea9a;
  thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("locked_in_onslaught", var_dc01dab25df1076, undefined, players);

  if(var_6429434aad1f7c68) {
    wait var_6429434aad1f7c68;
  }

  if(players.size) {
    foreach(player in players) {
      player giveandfireoffhand("sat_ob_activity_crash_site_blast_start");
      player hud_util::function_a7b5c7ac6074b623("locked_in_onslaught_custom_overlay", "white", (0.9, 0.95, 1));
      player thread hud_util::fade_out(var_ffc25cdd69f94e5d, "locked_in_onslaught_custom_overlay");
    }

    if(var_ffc25cdd69f94e5d) {
      wait var_ffc25cdd69f94e5d;
    }
  } else {
    return;
  }

  if(var_d893cea672831a85) {
    wait var_d893cea672831a85;
  }

  if(players.size) {
    foreach(player in players) {
      player thread hud_util::fade_in(var_1ddbdf0604d6812e, "locked_in_onslaught_custom_overlay");
    }

    if(var_1ddbdf0604d6812e) {
      wait var_1ddbdf0604d6812e;
    }
  } else {
    return;
  }

  if(var_5add1da6fc6fea9a) {
    wait var_5add1da6fc6fea9a;
  }
}

function private function_4b55ce0113456ec6(params) {
  if(getdvarint(@ "hash_8582636667fe715d", 0)) {
    player_list = params.playerlist;

    foreach(player in player_list) {
      logstring("[LIKM] " + player.name + " joined " + self.varianttag);
    }
  }
}

function private function_11520660dfd8f169(params) {
  player_list = params.playerlist;

  if(getdvarint(@ "hash_8582636667fe715d", 0)) {
    foreach(player in player_list) {
      logstring("[LIKM] " + player.name + " left " + self.varianttag);
    }
  }

  function_ffbbcdd2f2eafadd(player_list);

  foreach(player in player_list) {
    if(player.var_91afdcee12ba0c8b) {
      player val::reset_all("ob_locked_in");
      player.var_91afdcee12ba0c8b = undefined;
    }
  }

  if(self.playerparticipants.size == 0) {
    if(self.var_f59e42cdd69d83f3) {
      if(self.var_a06dd70584727039) {
        return;
      }

      activity_instance_common::endactivity(self, 0);
    }
  }
}

function private function_cddd40a03a3ae8d7() {
  self.var_f59e42cdd69d83f3 = 1;
}

function private function_2af2a87c5b8ac924() {
  self.var_f59e42cdd69d83f3 = 0;
}

function private function_8f129499fd06b5f5(player) {
  if(!player.var_c7c8628ac02fd8ab) {
    return;
  }

  location = player.origin;
  angles = player.angles;
  return {
    #angles: angles, #location: location
  };
}

function private function_49249e31d3699bb2(player) {
  return player.var_c7c8628ac02fd8ab && !isalive(player);
}

function private function_517a6cf81ebb13a7(player) {
  return player.var_c7c8628ac02fd8ab;
}

function private on_player_killed(params) {
  player = self;

  if(getdvarint(@ "hash_8582636667fe715d", 0)) {
    logstring("[LIKM] " + player.name + " is killed ");
  }

  var_785507a7c4b22579 = activity_participation::function_e8eabd79cc49540e(player, ["REV_OB_LOCKED_IN"]);

  if(!var_785507a7c4b22579.size) {
    return;
  }

  assert(var_785507a7c4b22579.size <= 1, "<dev string:xb6b>" + player.name + "<dev string:xb7e>");
  var_b2c69d2982228013 = level.activities.instances[getfirstarraykey(var_785507a7c4b22579)];

  if(getdvarint(@ "hash_8582636667fe715d", 0)) {
    logstring("[LIKM] " + player.name + " is killed, " + "participating " + var_b2c69d2982228013.varianttag);
  }

  if(var_b2c69d2982228013.var_f59e42cdd69d83f3) {
    player.var_c7c8628ac02fd8ab = 1;
  }

  var_b2c69d2982228013 function_2e6b4e304e83dae1(player);
}

function private on_player_spawned(params) {
  player = self;
  player.var_c7c8628ac02fd8ab = undefined;
}

function private function_2e6b4e304e83dae1(player) {
  if(!player) {
    assertmsg("<dev string:xbcf>");
    return;
  }

  activity_participation::function_61aa2b2879f2c0a2(self, player);

  if(self.playerparticipants.size == 0) {
    if(self.var_f59e42cdd69d83f3) {
      activity_instance_common::endactivity(self, 0);
    }
  }
}

function private function_feaaad08e52a968() {
  var_b032047ff538cca5 = getEntArray("LOCKED_IN_BLOCK_WALLS", #targetname);

  if(!var_b032047ff538cca5) {
    return;
  }

  foreach(var_7070cd607705a84e in var_b032047ff538cca5) {
    var_7070cd607705a84e.moverdoesnotkill = 1;
  }
}

function private function_e5e7bc16e51e1f49() {
  var_2bf434cae30601c5 = undefined;
  var_291149f04747e067 = self.varianttag + "_BLOCK_WALLS";
  var_2bf434cae30601c5 = getEnt(var_291149f04747e067, #script_noteworthy);

  if(!var_2bf434cae30601c5) {
    assertmsg("<dev string:xc22>" + var_291149f04747e067);
    return false;
  }

  self.var_2bf434cae30601c5 = var_2bf434cae30601c5;
  function_d8cd8164557381e4(0);
  return true;
}

function private function_d6fb3bf3ae3a6f0e(blocker) {
  blocker show();
  blocker solid();
}

function private function_78bff68ce1d873fb(blocker) {
  blocker hide();
  blocker notsolid();
}

function private function_31817d5db8c52c2b(var_c4ba58fd936d79f1) {
  var_6469c1e4d3ac4060 = var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("warning_blocks_root", "script_noteworthy");

  if(!var_6469c1e4d3ac4060) {
    println("<dev string:xc66>" + self.varianttag + "<dev string:xca8>" + "<dev string:xcbb>");
    return;
  }

  self.var_8ff2366e2fc4c39b = var_6469c1e4d3ac4060 namespace_be3150865da9d2f1::function_cf08deb3645464d3("block_d", "script_noteworthy");
  self.var_e6ea17080f26eca7 = var_6469c1e4d3ac4060 namespace_be3150865da9d2f1::function_cf08deb3645464d3("block_w", "script_noteworthy");
}

function private function_a5662d1ed7ef47de() {
  if(self.var_8ff2366e2fc4c39b) {
    foreach(var_1e8dcea37965c118 in self.var_8ff2366e2fc4c39b) {
      if(var_1e8dcea37965c118.scriptable) {
        var_1e8dcea37965c118.scriptable freescriptable();
        var_1e8dcea37965c118.scriptable = undefined;
      }
    }
  }

  self.var_8ff2366e2fc4c39b = undefined;

  if(self.var_e6ea17080f26eca7) {
    foreach(var_a3fbd9d0f367b5d4 in self.var_e6ea17080f26eca7) {
      if(var_a3fbd9d0f367b5d4.scriptable) {
        var_a3fbd9d0f367b5d4.scriptable freescriptable();
        var_a3fbd9d0f367b5d4.scriptable = undefined;
      }
    }
  }

  self.var_e6ea17080f26eca7 = undefined;
}

function private function_4c008fe5282ea363(b_show) {
  state = b_show ? #"active" : #"hidden";

  if(self.var_8ff2366e2fc4c39b) {
    foreach(var_1e8dcea37965c118 in self.var_8ff2366e2fc4c39b) {
      if(!var_1e8dcea37965c118.scriptable) {
        var_1e8dcea37965c118.scriptable = spawnscriptable(%"sat_ob_locked_in_door_block", var_1e8dcea37965c118.origin, var_1e8dcea37965c118.angles);
      }

      var_1e8dcea37965c118.scriptable setscriptablepartstate(#"body", state);
    }
  }

  if(self.var_e6ea17080f26eca7) {
    foreach(var_a3fbd9d0f367b5d4 in self.var_e6ea17080f26eca7) {
      if(!var_a3fbd9d0f367b5d4.scriptable) {
        var_a3fbd9d0f367b5d4.scriptable = spawnscriptable(%"sat_ob_locked_in_window_block", var_a3fbd9d0f367b5d4.origin, var_a3fbd9d0f367b5d4.angles);
      }

      var_a3fbd9d0f367b5d4.scriptable setscriptablepartstate(#"body", state);
    }
  }
}

function private function_bf6873601570336b(var_c4ba58fd936d79f1) {
  var_c56b6ee6272e1ddf = var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("reward", "script_noteworthy");

  if(!var_c56b6ee6272e1ddf) {
    assertmsg("<dev string:xccf>" + self.varianttag + "<dev string:xca8>" + "<dev string:xd08>");
    return false;
  }

  self.var_c56b6ee6272e1ddf = var_c56b6ee6272e1ddf;
  return true;
}

function private function_8280d9d39cb6f724() {
  if(!self.var_c56b6ee6272e1ddf) {
    return;
  }

  if(!self.playerparticipants.size) {
    return;
  }

  spawn_pos = self.var_c56b6ee6272e1ddf.origin;
  spawn_angles = self.var_c56b6ee6272e1ddf.angles;
  spawn_options = common_item::function_65c7b093a7001815(spawn_pos, spawn_angles);
  var_33eb9653c605b125 = common_item::function_61c2c0251e742ffd(%"hash_6746660b468e32bb", undefined, spawn_options);
  var_33eb9653c605b125.var_a9f68714997a078a = var_33eb9653c605b125 getscriptableindex();
  namespace_1df2b87c9ee61204::function_1dfd8b3bc8e33dd8(var_33eb9653c605b125);
  namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(var_33eb9653c605b125, self.playerparticipants);

  foreach(player in self.playerparticipants) {
    var_4ad71f4b8d1454b6 = player calloutmarkerping::function_920a63c06abdefe8(var_33eb9653c605b125.var_a9f68714997a078a);
    player calloutmarkerping_hide(var_4ad71f4b8d1454b6);
    player calloutmarkerping_show(var_4ad71f4b8d1454b6, player);
  }
}

function private function_5e6da280ece64a7f(var_c4ba58fd936d79f1) {
  var_9adacde8cbaf7869 = var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_cf08deb3645464d3("sentry_turret", "script_noteworthy");

  if(!var_9adacde8cbaf7869) {
    println("<dev string:xd0f>" + "<dev string:xd46>" + "<dev string:xd54>" + self.varianttag);
    return;
  }

  self.var_d199e114f41a2fa1 = var_9adacde8cbaf7869;
}

function private function_5ee902f9f80e756d() {
  if(!self.var_d199e114f41a2fa1) {
    return;
  }

  foreach(var_e3317567061a2182 in self.var_d199e114f41a2fa1) {
    if(var_e3317567061a2182.var_6b520d79503404f5) {
      continue;
    }

    var_e3317567061a2182.var_39d44780b528c773 = 1;
    var_e3317567061a2182.var_b9ac62a4e325b4be = #"killstreak";
    var_640d708a2e518fd8 = namespace_b5d6686c7416637::function_9cd8cc32adbf26c6(var_e3317567061a2182);

    if(isDefined(var_640d708a2e518fd8.colmodel)) {
      var_640d708a2e518fd8.colmodel show();
    }

    var_640d708a2e518fd8.var_437f238159c83b57 = 1;
    var_e3317567061a2182.var_6b520d79503404f5 = var_640d708a2e518fd8;
  }
}

function private function_39267c540074dea6() {
  if(!self.var_d199e114f41a2fa1) {
    return;
  }

  foreach(var_6c2eec3b6f0835c3 in self.var_d199e114f41a2fa1) {
    var_640d708a2e518fd8 = var_6c2eec3b6f0835c3.var_6b520d79503404f5;

    if(var_640d708a2e518fd8) {
      skipshutdown = 0;
      wasdestroyed = 1;
      var_640d708a2e518fd8 notify(#"kill_turret", skipshutdown, wasdestroyed);
      var_6c2eec3b6f0835c3.var_6b520d79503404f5 = undefined;
    }
  }

  self.var_d199e114f41a2fa1 = undefined;
}

function private function_d78d28cb4273392c(var_d46200a8083d1cf1, debug_text) {
  if(!var_d46200a8083d1cf1.size) {
    return;
  }

  var_c78685fa8c535be1 = [];
  sorted_array = [];

  for(i = 0; i < var_d46200a8083d1cf1.size; i++) {
    data = var_d46200a8083d1cf1[i];

    if(!data.var_fe6b57d52fb6a1e) {
      assertmsg("<dev string:xd67>" + debug_text);
      continue;
    }

    if(!data.var_65ee7be9d254bd14) {
      assertmsg("<dev string:xd97>" + debug_text);
      continue;
    }

    if(var_c78685fa8c535be1[data.var_fe6b57d52fb6a1e]) {
      assertmsg("<dev string:xdbc>" + data.var_fe6b57d52fb6a1e + "<dev string:xde7>" + debug_text);
      continue;
    }

    var_c78685fa8c535be1[data.var_fe6b57d52fb6a1e] = data.var_65ee7be9d254bd14;
    var_8c8869bfb0ef8c3f = {
      #var_65ee7be9d254bd14: data.var_65ee7be9d254bd14, #var_fe6b57d52fb6a1e: data.var_fe6b57d52fb6a1e
    };
    sorted_array[sorted_array.size] = var_8c8869bfb0ef8c3f;
  }

  arraysort(sorted_array, undefined, &function_9bc857c4332915bc);
  return sorted_array;
}

function private function_9bc857c4332915bc(a, b) {
  return a.var_fe6b57d52fb6a1e < b.var_fe6b57d52fb6a1e;
}

function private function_ce2ae0b5ea999e5c(var_671b55344bb0546d, var_838ce174f71b49aa) {
  if(!isDefined(var_671b55344bb0546d)) {
    return;
  }

  count = self.playerparticipants.size;

  if(!count) {
    return;
  }

  count = getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "<dev string:xded>"), count);

  var_335fbfd29103783e = undefined;

  for(i = var_838ce174f71b49aa.size - 1; i >= 0; i--) {
    data = var_838ce174f71b49aa[i];

    if(count >= data.var_fe6b57d52fb6a1e) {
      var_335fbfd29103783e = data.var_65ee7be9d254bd14;
      break;
    }
  }

  if(!var_335fbfd29103783e) {
    assertmsg("<dev string:xe09>" + count);
    return;
  }

  function_1a9d724a960fa19d(var_671b55344bb0546d, var_335fbfd29103783e, 1);
}

function private function_49f15c18129ee886(activity_instance) {
  agent = self;
  agent namespace_6280c51a6036a58a::function_5bc0e59d126a6295("difficulty5");
  agent namespace_6677ae6d9a73bda::function_20336f89f16f7bb8();
  agent.var_437f238159c83b57 = 1;

  if(activity_instance.var_c748a1e3ae60be0) {
    agent function_23741795e43fc95c(activity_instance.var_c748a1e3ae60be0);
    agent setgoalvolumeauto(activity_instance.var_c748a1e3ae60be0);
  }
}

function private function_355de64f37359657(origin, radius, z_offset = 0, team, players) {
  if(!players) {
    return;
  }

  var_bef0463484ec75bd = spawnStruct();
  var_bef0463484ec75bd game_utility::questcircle_create("Search_Area_Contract_Ob", origin, radius);
  var_bef0463484ec75bd game_utility::questcircle_hidefromall();

  foreach(player in players) {
    var_bef0463484ec75bd game_utility::questcircle_showtoplayer(player);
  }

  var_bef0463484ec75bd.var_69a5c07987659cdf = spawnfx(utility::getfx("locked_in_defend_guild_bots_area_circle_vfx"), origin + (0, 0, z_offset));
  triggerfx(var_bef0463484ec75bd.var_69a5c07987659cdf, -2);
  return var_bef0463484ec75bd;
}

function private function_67a8aaa271a1c481(var_bef0463484ec75bd) {
  if(!var_bef0463484ec75bd) {
    return;
  }

  var_bef0463484ec75bd game_utility::questcircle_delete();

  if(var_bef0463484ec75bd.var_69a5c07987659cdf) {
    var_bef0463484ec75bd.var_69a5c07987659cdf delete();
    var_bef0463484ec75bd.var_69a5c07987659cdf = undefined;
  }
}

function private function_fc3fbe2dbbe19d9a() {
  self.participate_countdown_duration = getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "participate_countdown_duration"), self.participate_countdown_duration);
  return self.participate_countdown_duration;
}

function private function_39af61bdfc48234() {
  self.defend_duration = getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "defend_duration"), self.defend_duration);
  return self.defend_duration;
}

function private function_a7dbbaa40046135() {
  self.onslaught_duration = getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "onslaught_duration"), self.onslaught_duration);
  return self.onslaught_duration;
}

function private function_5e0f13e377b551e6() {
  self.firewall_health = getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "firewall_health"), self.firewall_health);
  return self.firewall_health;
}

function private function_6ccc1a96daaa88d1() {
  self.firewall_time_limit = getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "firewall_time_limit"), self.firewall_time_limit);
  return self.firewall_time_limit;
}

function private function_98a840e7130611e7() {
  self.firewall_remain_percent_to_show_outline = getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "firewall_remain_percent_to_show_outline"), self.firewall_remain_percent_to_show_outline);
  return self.firewall_remain_percent_to_show_outline;
}

function private function_9c07d5d09d48bec() {
  self.firewall_activate_charging_bots_delay = getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "firewall_activate_charging_bots_delay"), self.firewall_activate_charging_bots_delay);
  return self.firewall_activate_charging_bots_delay;
}

function private function_d213f86ac0f7ae65() {
  self.defend_time_limit = getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "defend_time_limit"), self.defend_time_limit);
  return self.defend_time_limit;
}

function private function_3e0216b2942462a0() {
  self.defend_activate_charging_bots_delay = getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "defend_activate_charging_bots_delay"), self.defend_activate_charging_bots_delay);
  return self.defend_activate_charging_bots_delay;
}

function private function_6778960c19e9b29f() {
  self.defend_max_waves = getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "defend_max_waves"), self.defend_max_waves);
  return self.defend_max_waves;
}

function private function_83e30f8a24e1e37b() {
  self.defend_wave_interval = getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "defend_wave_interval"), self.defend_wave_interval);
  return self.defend_wave_interval;
}

function private function_e956b562488e79cc(array, var_258a428759ee4908, var_6c8b486daa2b7320) {
  if(array.size <= var_258a428759ee4908) {
    if(var_6c8b486daa2b7320) {
      return arrayrandomize(array);
    } else {
      return arraycopy(array);
    }

    return;
  }

  return utility::array_random_slice(array, var_258a428759ee4908);
}

function private function_ce719b4901ae3d07(terminal) {
  if(!isDefined(level.var_e190b3ff905cf275)) {
    level.var_e190b3ff905cf275 = [];
  }

  level.var_e190b3ff905cf275[level.var_e190b3ff905cf275.size] = terminal;

  if(level.var_4a0ff078c559e907.size) {
    foreach(player in level.var_4a0ff078c559e907) {
      function_6cf3c9124c2f530d(player, terminal);
    }

    level.var_4a0ff078c559e907 = undefined;
  }
}

function private function_cf8a053342eb515c(terminal) {
  if(level.var_e190b3ff905cf275) {
    level.var_e190b3ff905cf275 = arrayremove(level.var_e190b3ff905cf275, terminal);
  }
}

function private function_17dd4eb97668a339(origin) {
  if(!level.var_e190b3ff905cf275) {
    return;
  }

  var_91fb289e6d1ac2d6 = undefined;
  closest_distance = undefined;

  foreach(terminal in level.var_e190b3ff905cf275) {
    distance = distance(origin, terminal.origin);

    if(!var_91fb289e6d1ac2d6) {
      var_91fb289e6d1ac2d6 = terminal;
      closest_distance = distance;
      continue;
    }

    if(distance < closest_distance) {
      var_91fb289e6d1ac2d6 = terminal;
      closest_distance = distance;
    }
  }

  return var_91fb289e6d1ac2d6;
}

function private function_b9a6d375f1b6bcce(params) {
  player = params.player;

  foreach(terminal in level.var_e190b3ff905cf275) {
    objective_addclienttomask(terminal.var_5461ea430344e215, player);
  }

  var_91fb289e6d1ac2d6 = function_17dd4eb97668a339(player.origin);

  if(!var_91fb289e6d1ac2d6) {
    if(!isDefined(level.var_4a0ff078c559e907)) {
      level.var_4a0ff078c559e907 = [];
    }

    level.var_4a0ff078c559e907[level.var_4a0ff078c559e907.size] = player;
    return;
  }

  function_6cf3c9124c2f530d(player, var_91fb289e6d1ac2d6);
}

function private function_c08725d38632a74f(params) {
  player = params.player;

  foreach(terminal in level.var_e190b3ff905cf275) {
    objective_removeclientfrommask(terminal.var_5461ea430344e215, player);
  }
}

function private function_6cf3c9124c2f530d(player, terminal) {
  var_aa493b4d7ee50b68 = terminal.var_5461ea430344e215;
  var_4ad71f4b8d1454b6 = player calloutmarkerping::function_5d7b7302e94b97c2(var_aa493b4d7ee50b68);
  player calloutmarkerping_hide(var_4ad71f4b8d1454b6);
  player calloutmarkerping_show(var_4ad71f4b8d1454b6, player);
  player thread namespace_9d8e359c3b1041e5::showsplashsharedfunc(#"hash_603598d55641c8bf");
}

function private function_737243439429b4fc(target, endon_string, activity_instance) {
  if(!getdvarint(@ "hash_c2105dfb5c840eff", 0)) {
    return;
  }

  while(!level.players[0]) {
    waitframe();
  }

  p = level.players[0];
  p endon(#"death_or_disconnect");
  p endon(endon_string);
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"activity_ended");
  p childthread function_f529faba980bd1ec(target, "<dev string:x377>", (1, 0, 0), 100);
}

function private function_f529faba980bd1ec(target, text, color, radius) {
  if(!isDefined(radius)) {
    radius = 20;
  }

  if(!getdvarint(@ "hash_c2105dfb5c840eff", 0)) {
    return;
  }

  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  target endon(#"death");

  while(true) {
    waitframe();

    if(!self || !target) {
      break;
    }

    line(self.origin, target.origin, color);
    sphere(target.origin, radius, color);
    print3d(target.origin, text, color);
  }
}

function private function_c03a43dfbbef7678(countdown, var_3a0dfbe32d7bb1ca, z_offset, color, scale) {
  if(!isDefined(z_offset)) {
    z_offset = 100;
  }

  if(!isDefined(color)) {
    color = (1, 0, 0);
  }

  if(!isDefined(scale)) {
    scale = 1;
  }

  if(!getdvarint(@ "hash_c2105dfb5c840eff", 0)) {
    return;
  }

  self endon(#"death");
  end_time = gettime() + countdown * 1000;

  while(gettime() <= end_time) {
    waitframe();

    if(!self) {
      break;
    }

    var_c33fd5dcbe115e18 = (end_time - gettime()) * 0.001;
    text = var_3a0dfbe32d7bb1ca ? var_3a0dfbe32d7bb1ca + var_c33fd5dcbe115e18 : var_c33fd5dcbe115e18;
    print3d(self.origin + (0, 0, z_offset), text, color, 1, scale, 1, 1);
  }
}

function private function_522a0df9525dbdfd(center_origin, radius, color, var_7a938801ca72ac07) {
  if(!getdvarint(@ "hash_c2105dfb5c840eff", 0)) {
    return;
  }

  self endon(#"instance_destroyed");
  self endon(#"activity_ended");

  if(var_7a938801ca72ac07 && var_7a938801ca72ac07.size > 0) {
    foreach(var_5d3c579fc6e6899d in var_7a938801ca72ac07) {
      self endon(var_5d3c579fc6e6899d);
    }
  }

  while(true) {
    waitframe();
    utility::draw_circle(center_origin, radius, color);
  }
}

function private function_57f42d516be9a74c(players, text) {
  if(!getdvarint(@ "hash_c2105dfb5c840eff", 0)) {
    return;
  }

  if(!players) {
    return;
  }

  foreach(player in players) {
    player iprintlnbold(text);
  }
}

function private function_177713a5d32d9225() {
  self notify(#"hash_f94406e4704e1703");
  self endon(#"hash_f94406e4704e1703");

  if(!getdvarint(@ "hash_c2105dfb5c840eff", 0)) {
    return;
  }

  self endon(#"hash_fb6df4dc89de4dc5");
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");
  p = level.players[0];
  p endon(#"death_or_disconnect");
  center = self.var_c4ba58fd936d79f1.origin;
  var_799675bb93252eae = getdvarint(@ "hash_fa725cb73c179b41", 50000);
  var_c7fd1825fb7c7b12 = getdvarint(@ "hash_3404e0016a3d3b8b", 60000);

  while(true) {
    distance = distance2d(p.origin, center);
    var_fc04cc3e07cd55fa = abs(p.origin[2] - center[2]);

    if(distance <= var_799675bb93252eae && var_fc04cc3e07cd55fa <= var_c7fd1825fb7c7b12) {
      line(p.origin, center, (0, 1, 0));
      sphere(center, 10, (0, 1, 0));
    } else {
      if(distance > var_799675bb93252eae) {
        var_9a94a8fc01eeac08 = (center[0], center[1], p.origin[2]);
        line(p.origin, var_9a94a8fc01eeac08, (1, 0, 0));
        point = (var_9a94a8fc01eeac08 - p.origin) * (distance - var_799675bb93252eae) / distance + p.origin;
        sphere(point, 10, (1, 0, 0));
        print3d(point, "<dev string:xe49>" + distance - var_799675bb93252eae, (1, 0, 0));
      }

      if(var_fc04cc3e07cd55fa > var_c7fd1825fb7c7b12) {
        var_d4c14b169971f098 = (p.origin[0], p.origin[1], center[2]);
        line(p.origin, var_d4c14b169971f098, (1, 0, 0));
        point = (var_d4c14b169971f098 - p.origin) * (var_fc04cc3e07cd55fa - var_c7fd1825fb7c7b12) / var_fc04cc3e07cd55fa + p.origin;
        sphere(point, 10, (1, 0, 0));
        print3d(point, "<dev string:xe53>" + var_fc04cc3e07cd55fa - var_c7fd1825fb7c7b12, (1, 0, 0));
      }
    }

    bottom = center - (0, 0, 1) * var_c7fd1825fb7c7b12;
    top = center + (0, 0, 1) * var_c7fd1825fb7c7b12;
    cylinder(bottom, top, var_799675bb93252eae, (1, 1, 0), 0, 1);
    waitframe();
  }
}

function private init_devgui() {
  self notify(#"hash_eae0c7ccbd84d6a");
  self endon(#"hash_eae0c7ccbd84d6a");
  wait 1;
  root = "<dev string:xe5d>" + "<dev string:xe83>" + "<dev string:xe94>";
  namespace_6677ae6d9a73bda::devgui_init(root + "<dev string:xe96>");
  devgui::function_9082edeb5db93280(root + "<dev string:xea2>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xeb3>", "<dev string:xeca>", &function_99e0ba08fb70b5c8);
  devgui::function_cd4e263c1f3018ae("<dev string:xee9>", "<dev string:xef6>", &function_13cc34afd6877a77);
  devgui::function_cd4e263c1f3018ae("<dev string:xf10>", "<dev string:xf21>", &function_13cc34afd6877a77);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf3b>", "<dev string:xf4f>", &function_c8710278aea6091);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf69>", "<dev string:xf7c>", &function_645ffa432ae0df85);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf99>", "<dev string:xfa6>", &function_e78cc33d86b54fca);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(root + "<dev string:xfc9>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf99>", "<dev string:xfda>", &function_c42844ab47dabc26);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xffa>", "<dev string:x1018>", &function_5f776af28d192292);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x103c>", "<dev string:x1050>", &function_c845bfe61012576b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x106e>", "<dev string:x1085>", &function_997d7318a1db5ee3);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(root + "<dev string:x10a6>");
  devgui::function_cd4e263c1f3018ae("<dev string:x10c0>", "<dev string:x10da>", &function_7e021a166947cbc1);
  devgui::function_cd4e263c1f3018ae("<dev string:x10fa>", "<dev string:x1117>", &function_7e021a166947cbc1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf99>", "<dev string:x1137>", &function_af83b9dd3de92ab9);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(root + "<dev string:x1160>");
  devgui::function_cd4e263c1f3018ae("<dev string:x1172>", "<dev string:x1183>", &function_ff9c7c206fb7583d);
  devgui::function_cd4e263c1f3018ae("<dev string:x11a7>", "<dev string:x11b6>", &function_ff9c7c206fb7583d);
  devgui::function_cd4e263c1f3018ae("<dev string:x11d8>", "<dev string:x11ec>", &function_ff9c7c206fb7583d);
  devgui::function_cd4e263c1f3018ae("<dev string:x1213>", "<dev string:x1225>", &function_ff9c7c206fb7583d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x124a>", "<dev string:x1255>", &function_d2a66ca4eba66712);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1274>", "<dev string:x1289>", &function_1d3411b95da36709);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12ae>", "<dev string:x12c4>", &function_9c2f967621ce7400);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf99>", "<dev string:x12ea>", &function_5d0d3d45a4eed2b7);
  devgui::function_cd4e263c1f3018ae("<dev string:x130b>", "<dev string:x1325>", &function_129ff266c632bc71);
  devgui::function_cd4e263c1f3018ae("<dev string:x1345>", "<dev string:x1362>", &function_129ff266c632bc71);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(root + "<dev string:x1385>");
  devgui::function_cd4e263c1f3018ae("<dev string:x138d>", "<dev string:x13af>", &function_a7c0994b44f96ca2);
  devgui::function_cd4e263c1f3018ae("<dev string:x13d7>", "<dev string:x13fa>", &function_a7c0994b44f96ca2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1422>", "<dev string:x143a>", &function_3818b074a0680b06);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x145c>", "<dev string:x146f>", &function_8a6ce542db41a098);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(root + "<dev string:x148c>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1497>", "<dev string:x14ba>", &function_b94d09a2c7b03cc2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x14e7>", "<dev string:x1500>", &function_9c2a8d0e44efe3c2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x152d>", "<dev string:x1554>", &function_7a6ca6aed82e6eda);
  devgui::function_cd4e263c1f3018ae("<dev string:x1580>", "<dev string:x158e>", &function_37a74113ffc32ed5);
  devgui::function_cd4e263c1f3018ae("<dev string:x15a9>", "<dev string:x15b7>", &function_37a74113ffc32ed5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x15d2>", "<dev string:x15f5>", &function_6d9982b43ee22b3c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1627>", "<dev string:x1642>", &function_3c077d91f369c76b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x166c>", "<dev string:x1683>", &function_2c0a6a109b3d1c4d);
  devgui::function_77df7fe7dd273e10();
}

function private function_13cc34afd6877a77(params) {
  level endon(#"game_ended");
  var_a40b53313d5417ec = int(params[0]) == 1;
  me = level.players[0];
  var_1454f529f7d1ee4d = anglesToForward(me.angles);
  spawn_pos = me.origin + var_1454f529f7d1ee4d * 100;
  var_75dfc1e0635d644a = me;

  if(var_a40b53313d5417ec) {
    var_75dfc1e0635d644a = undefined;
    var_60bac7b575aa4cff = 0;

    while(!var_75dfc1e0635d644a) {
      waitframe();

      if(level.players.size > 1) {
        var_75dfc1e0635d644a = level.players[1];
      }

      if(!var_75dfc1e0635d644a && !var_60bac7b575aa4cff) {
        var_60bac7b575aa4cff = 1;
        bots::spawn_bots(1, me.team);
      }
    }
  }

  namespace_6677ae6d9a73bda::function_1840dacbac83750d(var_75dfc1e0635d644a);
  var_635f7fb0818ff77c = function_ffb1b8b5420190fb(spawn_pos, me.angles, &function_e47b8a0bfd950f60);
  var_635f7fb0818ff77c setscriptablepartstate(#"terminal", #"usable");
  var_635f7fb0818ff77c.var_b07344e898c3b7e0 = var_75dfc1e0635d644a.name;
  var_ea8f160333513528 = 256;
  useradius = 128;
  me childthread function_d70dbdce52001dd3(var_635f7fb0818ff77c, var_ea8f160333513528, "<dev string:x16a9>", 30);
  me childthread function_d70dbdce52001dd3(var_635f7fb0818ff77c, useradius, "<dev string:x16bb>", 60);
  me childthread function_d7c5536f51797cb3(var_635f7fb0818ff77c);

  if(!isDefined(level.var_55ccb277e8de3817)) {
    level.var_55ccb277e8de3817 = [];
  }

  record = {
    #var_635f7fb0818ff77c: var_635f7fb0818ff77c
  };
  level.var_55ccb277e8de3817[level.var_55ccb277e8de3817.size] = record;
}

function private function_d70dbdce52001dd3(scriptable, radius, text, z_offset) {
  player = self;
  player endon(#"death_or_disconnect");
  scriptable endon(#"death");

  while(true) {
    waitframe();
    var_35c4531c9cf234c = distancesquared(scriptable.origin, player.origin) <= squared(radius);
    color = var_35c4531c9cf234c ? (0, 1, 0) : (1, 0, 0);
    sphere(scriptable.origin, radius, color);
    print3d(scriptable.origin + (0, 0, z_offset), text, color, 1, 0.5);
  }
}

function private function_d7c5536f51797cb3(scriptable, var_7fe98f31947fd67c) {
  if(!isDefined(var_7fe98f31947fd67c)) {
    var_7fe98f31947fd67c = 50;
  }

  level endon(#"game_ended");
  scriptable endon(#"death");

  while(true) {
    waitframe();

    if(!scriptable) {
      break;
    }

    org = scriptable.origin;
    fwd = anglesToForward(scriptable.angles);
    right = anglestoright(scriptable.angles);
    up = anglestoup(scriptable.angles);
    var_9ef6068312b6bf25 = org + fwd * var_7fe98f31947fd67c;
    var_39d15854483e653a = org + right * var_7fe98f31947fd67c;
    var_40da6d6b1e0c5075 = org + up * var_7fe98f31947fd67c;
    line(org, var_9ef6068312b6bf25, (1, 0, 0));
    line(org, var_39d15854483e653a, (0, 1, 0));
    line(org, var_40da6d6b1e0c5075, (0, 0, 1));
    print3d(var_9ef6068312b6bf25, #"forward", (1, 0, 0), 0.8, 0.5);
    print3d(var_39d15854483e653a, #"right", (0, 1, 0), 0.8, 0.5);
    print3d(var_40da6d6b1e0c5075, #"up", (0, 0, 1), 0.8, 0.5);
    distance = distance(scriptable.origin, self.origin);
    print3d(org, scriptable.var_b07344e898c3b7e0 + org + "<dev string:x16c5>" + distance + "<dev string:x16c5>", (1, 1, 1), 1, 0.5, 1, 1);
  }
}

function private function_e47b8a0bfd950f60(player) {
  var_1056b101d8460b51 = self.var_b07344e898c3b7e0 ?? "<dev string:x16c7>";
  msg = player.name + "<dev string:x16cf>" + var_1056b101d8460b51 + "<dev string:x16f2>";

  if(!self.var_987b997a8663695b || !arraycontains(self.var_987b997a8663695b, player)) {
    foreach(p in level.players) {
      p iprintlnbold("<dev string:x16f4>" + msg);
    }

    return;
  }

  self.var_987b997a8663695b = undefined;

  foreach(p in level.players) {
    p iprintlnbold("<dev string:x1702>" + msg);
  }

  if(isDefined(self.var_5461ea430344e215)) {
    if(!objidpoolmanager::function_fb05d646a96ed99e(self.var_5461ea430344e215)) {
      objidpoolmanager::returnobjectiveid(self.var_5461ea430344e215);
    }

    self.var_5461ea430344e215 = undefined;
  }
}

function private function_c8710278aea6091() {
  if(!level.var_55ccb277e8de3817) {
    return;
  }

  foreach(var_5667c3a2c026ecf2 in level.var_55ccb277e8de3817) {
    var_5667c3a2c026ecf2.var_635f7fb0818ff77c freescriptable();
    obj_id = var_5667c3a2c026ecf2.var_635f7fb0818ff77c.var_5461ea430344e215;

    if(isDefined(obj_id)) {
      if(!objidpoolmanager::function_fb05d646a96ed99e(obj_id)) {
        objidpoolmanager::returnobjectiveid(obj_id);
      }

      var_5667c3a2c026ecf2.var_635f7fb0818ff77c.var_5461ea430344e215 = undefined;
    }
  }

  level.var_55ccb277e8de3817 = undefined;
}

function private function_99e0ba08fb70b5c8() {
  me = level.players[0];
  terminals = [];

  foreach(instance in level.activities.instances) {
    if(instance.type != "<dev string:xe83>") {
      continue;
    }

    if(instance.var_bdb3c2835ac165b0 && instance.var_bdb3c2835ac165b0.origin) {
      terminals[terminals.size] = instance.var_bdb3c2835ac165b0;
    }
  }

  if(!terminals.size) {
    me iprintlnbold("<dev string:x170c>");
    return;
  }

  if(!isDefined(level.var_438f3cb5da04e78c)) {
    level.var_438f3cb5da04e78c = 0;
  }

  index = level.var_438f3cb5da04e78c % terminals.size;
  level.var_438f3cb5da04e78c = (index + 1) % terminals.size;
  var_bdb3c2835ac165b0 = terminals[index];
  fwd = anglesToForward(var_bdb3c2835ac165b0.angles);
  var_e76c84f69aee6d5f = var_bdb3c2835ac165b0.origin + fwd * 80;
  facing_yaw = var_bdb3c2835ac165b0.angles[1] + 180;
  me setOrigin(var_e76c84f69aee6d5f);
  me setplayerangles((0, facing_yaw, 0));
  me iprintlnbold("<dev string:x1731>" + index + 1 + "<dev string:x702>" + terminals.size);
}

function private function_645ffa432ae0df85() {
  me = level.players[0];
  fwd = anglesToForward(me.angles);
  var_a5f0bdcf12718957 = me.origin + fwd * 100;
  right = anglestoright(me.angles);
  var_a5f0becf12718b8a = var_a5f0bdcf12718957 + right * 80;
  spawn_angles = me.angles;
  utility::callsharedfunc(#"hash_64a9edd36b275b6", #"spawn", var_a5f0bdcf12718957, "<dev string:x1749>", undefined, #"tactical", spawn_angles);
  utility::callsharedfunc(#"hash_64a9edd36b275b6", #"spawn", var_a5f0becf12718b8a, "<dev string:x1759>", undefined, #"default", spawn_angles);
}

function private function_e78cc33d86b54fca() {
  activity_instance = function_260a3678ae9a7a93();

  if(!activity_instance) {
    return;
  }

  activity_instance notify(#"hash_24e14dac7ee32c58");
}

function private function_25170d7511c1fa9c(ai_type, subclass) {
  self notify(#"hash_160fcce964468e77");
  self endon(#"hash_160fcce964468e77");
  self endon(#"death");

  while(true) {
    waitframe();

    if(!self) {
      break;
    }

    origin = self.origin;
    print3d(origin, ai_type + "<dev string:x176c>" + subclass + "<dev string:x176c>" + self.unittype, (1, 1, 1), 1, 0.3, 1, 1);
  }
}

function private function_c42844ab47dabc26() {
  activity_instance = function_8b58d0669fba51d9();

  if(!activity_instance) {
    return;
  }

  me = level.players[0];

  if(!me) {
    return;
  }

  var_8a0eb0589015695b = activity_instance.var_5c5eccc9a3ac4d61;

  foreach(var_e39f05514bc5a668 in var_8a0eb0589015695b) {
    if(var_e39f05514bc5a668.var_3aa6f02606391e5a && var_e39f05514bc5a668.var_3aa6f02606391e5a namespace_5de3ad267e3fd237::function_7c7ddc535d76d0ab()) {
      var_e39f05514bc5a668.var_3aa6f02606391e5a dodamage(var_e39f05514bc5a668.var_3aa6f02606391e5a.maxhealth, me.origin, me, me);
      wait 1;
    }
  }
}

function private function_5f776af28d192292() {
  activity_instance = function_8b58d0669fba51d9();

  if(!activity_instance) {
    return;
  }

  level.var_2b46b2c8d3252e3 = !level.var_2b46b2c8d3252e3;

  foreach(var_e39f05514bc5a668 in activity_instance.var_5c5eccc9a3ac4d61) {
    if(var_e39f05514bc5a668.var_3aa6f02606391e5a namespace_5de3ad267e3fd237::function_7c7ddc535d76d0ab()) {
      var_e39f05514bc5a668.var_3aa6f02606391e5a namespace_5de3ad267e3fd237::function_9a9e820bb3bf9112(level.var_2b46b2c8d3252e3);
    }
  }
}

function private function_c845bfe61012576b() {
  me = level.players[0];
  fwd = anglesToForward(me.angles);
  spawn_pos = me.origin + fwd * 300;
  health = getdvarint(hashcat(@ "hash_6caf05e0a6fa6d7e", "<dev string:x176e>"), 100);
  var_e39f05514bc5a668 = {
    #origin: spawn_pos
  };
  var_e39f05514bc5a668.health = health;

  if(!isDefined(me.var_ce2057a33d51007b)) {
    me.var_ce2057a33d51007b = {};
  }

  if(!isDefined(me.var_ce2057a33d51007b.playerparticipants)) {
    me.var_ce2057a33d51007b.playerparticipants = [me];
  }

  namespace_5de3ad267e3fd237::function_3369c062236b8a16(&function_d20b42da3e0ac619, me.var_ce2057a33d51007b);
  var_3aa6f02606391e5a = namespace_5de3ad267e3fd237::function_37c842ffd11cc4a0(var_e39f05514bc5a668, me.var_ce2057a33d51007b);
  var_3aa6f02606391e5a namespace_5de3ad267e3fd237::function_1b3295e0d1284b54();

  if(!isDefined(level.var_99b3a26243bbb7a0)) {
    level.var_99b3a26243bbb7a0 = [];
  }

  level.var_99b3a26243bbb7a0[level.var_99b3a26243bbb7a0.size] = var_3aa6f02606391e5a;
  function_645ffa432ae0df85();
  me iprintlnbold("<dev string:x177e>" + spawn_pos + "<dev string:x1798>" + health + "<dev string:x16f2>");
}

function private function_d20b42da3e0ac619(activity_instance, var_46159e2772b2df4) {
  origin = self.origin;

  foreach(p in level.players) {
    p iprintlnbold("<dev string:x17a3>" + origin);
  }
}

function private function_997d7318a1db5ee3() {
  me = level.players[0];

  if(!level.var_99b3a26243bbb7a0) {
    me iprintlnbold("<dev string:x17bf>");
    return;
  }

  count = 0;

  foreach(var_3aa6f02606391e5a in level.var_99b3a26243bbb7a0) {
    if(isDefined(var_3aa6f02606391e5a)) {
      var_3aa6f02606391e5a namespace_5de3ad267e3fd237::function_6670c8de4d0bed14();
      count++;
    }
  }

  level.var_99b3a26243bbb7a0 = undefined;
  me iprintlnbold("<dev string:x17dd>" + count + "<dev string:x17e8>");
}

function private function_7e021a166947cbc1(params) {}

function private function_5231a235f49b5724(request_id, user_data) {
  return level.var_f6945318c582548a;
}

function private function_129ff266c632bc71(params) {
  var_d3e4ea28e58e8716 = int(params[0]);

  if(!var_d3e4ea28e58e8716) {
    level.var_10aeaf6e6e20c6da = 1;
    return;
  }

  me = level.players[0];
  spawn_origin = me.origin;
  spawn_radius = 500;
  level.var_10aeaf6e6e20c6da = 0;
  request_id = level namespace_76de21d55cf80789::function_eb8506829193f5eb("<dev string:x17fb>", spawn_origin, spawn_radius, 1, 0, 1, 2);
  namespace_76de21d55cf80789::function_d33de057e760c97b(request_id, &function_e4eae8a2a1cb5168, []);
  me iprintlnbold("<dev string:x1827>" + request_id + "<dev string:x16f2>");
}

function private function_af83b9dd3de92ab9() {
  activity_instance = function_8b58d0669fba51d9();

  if(!activity_instance) {
    return;
  }

  activity_instance notify(#"locked_in_defend_success");
}

function private function_e4eae8a2a1cb5168(request_id, user_data) {
  return level.var_10aeaf6e6e20c6da;
}

function private function_ff9c7c206fb7583d(params) {
  self notify(#"hash_65b2c985d8ea91f6");
  self endon(#"hash_65b2c985d8ea91f6");
  level endon(#"game_ended");
  var_4824be8bcc61c041 = params[0] == "<dev string:x1851>";
  var_5b940d14fa5cfe22 = params[1] == "<dev string:x1857>";
  me = level.players[0];
  players = [me];

  if(var_4824be8bcc61c041) {
    var_f0e9e2b5d9f34638 = 6;
    iprintln("<dev string:x185a>" + var_f0e9e2b5d9f34638 + "<dev string:x186d>");
    level childthread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("<dev string:x1876>", var_f0e9e2b5d9f34638, undefined, players);
    wait 2;
    var_748d21f0ae3805f1 = 3;
    iprintln("<dev string:x188a>" + var_748d21f0ae3805f1 + "<dev string:x186d>");

    foreach(player in players) {
      player hud_util::function_a7b5c7ac6074b623("<dev string:x189f>", "<dev string:x18c2>", (0.9, 0.95, 1));
      player thread hud_util::fade_out(var_748d21f0ae3805f1, "<dev string:x189f>");
    }

    wait var_748d21f0ae3805f1;

    if(var_5b940d14fa5cfe22) {
      var_7dabe80fddd54abf = 2;
      iprintln("<dev string:x18c8>" + var_7dabe80fddd54abf + "<dev string:x18e3>");
      wait var_7dabe80fddd54abf;

      foreach(player in players) {
        player function_a565dafac620d68e("<dev string:x18ef>");
      }
    } else {
      iprintln("<dev string:x1912>");
    }

    wait 2;
    var_20fb6b1c9ea44b65 = 5;
    iprintln("<dev string:x1938>" + var_20fb6b1c9ea44b65 + "<dev string:x186d>");
    thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("<dev string:x1876>", var_20fb6b1c9ea44b65, undefined, players);
    var_542d3ab52291af53 = 3;

    foreach(player in players) {
      player thread hud_util::fade_in(var_542d3ab52291af53, "<dev string:x189f>");
    }

    iprintln("<dev string:x1957>");
    return;
  }

  var_f0e9e2b5d9f34638 = 3;
  iprintln("<dev string:x185a>" + var_f0e9e2b5d9f34638 + "<dev string:x186d>");
  level childthread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("<dev string:x1876>", var_f0e9e2b5d9f34638, undefined, players);
  wait var_f0e9e2b5d9f34638;
  var_7435ff9da24d9524 = 3;
  iprintln("<dev string:x188a>" + var_7435ff9da24d9524 + "<dev string:x186d>");

  foreach(player in players) {
    player hud_util::function_a7b5c7ac6074b623("<dev string:x189f>", "<dev string:x18c2>", (0.9, 0.95, 1));
    player thread hud_util::fade_out(var_7435ff9da24d9524, "<dev string:x189f>");
  }

  wait var_7435ff9da24d9524;
  delay = 3;
  iprintln("<dev string:x197a>" + delay + "<dev string:x18e3>");
  wait delay;
  var_542d3ab52291af53 = 1.2;
  iprintln("<dev string:x199d>" + var_542d3ab52291af53 + "<dev string:x18e3>");

  foreach(player in players) {
    if(var_5b940d14fa5cfe22) {
      player function_72cf2eee8e035013("<dev string:x18ef>");
    }

    player hud_util::function_a7b5c7ac6074b623("<dev string:x189f>", "<dev string:x18c2>", (0.9, 0.95, 1));
    player thread hud_util::fade_in(var_542d3ab52291af53, "<dev string:x189f>");
  }

  iprintln("<dev string:x19bb>");
}

function private function_d2a66ca4eba66712() {
  function_8ed9429f96ca0822(level.players);
}

function private function_1d3411b95da36709() {
  me = level.players[0];
  var_c7c3a8897a181989 = me.origin;
  radius = 1000;
  var_15d9b761e21a1dcc = spawnbrcircle(var_c7c3a8897a181989[0], var_c7c3a8897a181989[1], radius);
  level.var_bd91a783ff691084 = var_15d9b761e21a1dcc;
  var_15d9b761e21a1dcc hide();
  var_15d9b761e21a1dcc showtoplayer(me);
  var_15d9b761e21a1dcc game_utility::questcircle_create("<dev string:x19dc>", var_c7c3a8897a181989, radius);
  var_15d9b761e21a1dcc game_utility::questcircle_showtoplayer(me);
  function_3cd2087fed4e663a(6, 6, 0, 0.8);
}

function private function_9c2f967621ce7400() {
  if(!level.var_bd91a783ff691084) {
    return;
  }

  level.var_bd91a783ff691084 game_utility::questcircle_delete();
  level.var_bd91a783ff691084 delete();
  level.var_bd91a783ff691084 = undefined;
}

function private function_5d0d3d45a4eed2b7() {
  activity_instance = function_8b58d0669fba51d9();

  if(!activity_instance) {
    return;
  }

  activity_instance notify(#"hash_c21a2ccbb6eb43e4");
}

function private function_a7c0994b44f96ca2(params) {
  activity_instance = function_8b58d0669fba51d9();

  if(!activity_instance) {
    return;
  }

  var_6518b5a7d9b6f11c = params[0] == "<dev string:x19ee>";
  activity_instance.var_a06dd70584727039 = var_6518b5a7d9b6f11c;
}

function private function_3818b074a0680b06() {
  me = level.players[0];
  activity_instance = function_8b58d0669fba51d9();

  if(!activity_instance) {
    me iprintlnbold("<dev string:x19f0>");
    return;
  }

  activity_participation::function_61aa2b2879f2c0a2(activity_instance, me);
  me iprintlnbold("<dev string:x1a27>");
}

function private function_8a6ce542db41a098() {
  me = level.players[0];
  activity_instance = function_260a3678ae9a7a93();

  if(!activity_instance) {
    me iprintlnbold("<dev string:x1a50>");
    return;
  }

  if(activity_participation::function_e7fc1202ac164928(activity_instance, me)) {
    me iprintlnbold("<dev string:x1a74>");
    return;
  }

  activity_participation::function_bc67362dace4370c(activity_instance, me);
  me iprintlnbold("<dev string:x1aad>");
}

function private function_b94d09a2c7b03cc2() {
  me = level.players[0];
  me hud_util::function_a7b5c7ac6074b623("<dev string:x189f>", "<dev string:x18c2>", (0.9, 0.95, 1));
  me thread hud_util::fade_out(3, "<dev string:x189f>");
  wait 1;
  me hud_util::function_e71c430005379a39("<dev string:x189f>");
}

function private function_9c2a8d0e44efe3c2() {
  hud_util::showsplashtoall(#"sat_ob_activity_locked_in_will_lock_down");
  setomnvar(o "hash_409a00ddf70fe3a3", gettime() + 10000);
  wait 5;
  hud_util::showsplashtoall(#"sat_ob_activity_locked_in_area_lock_down");
}

function private function_7a6ca6aed82e6eda() {
  me = level.players[0];
  activity_instance = function_260a3678ae9a7a93();

  if(!activity_instance) {
    me iprintlnbold("<dev string:x1ad2>");
    return;
  }

  defend_origin = activity_instance.defend_origin;
  bot = undefined;

  if(level.players.size < 2) {
    bots::spawn_bots(1, me.team);

    while(level.players.size < 2) {
      wait 1;
    }
  }

  bot = level.players[1];

  if(!bot) {
    me iprintlnbold("<dev string:x1b03>");
    return;
  }

  bot setOrigin(defend_origin);
  bot botsetflag("<dev string:x1b14>", 1);

  if(!activity_participation::function_e7fc1202ac164928(activity_instance, bot)) {
    activity_participation::function_bc67362dace4370c(activity_instance, bot);
  }

  wait 3;

  if(activity_participation::function_e7fc1202ac164928(activity_instance, me)) {
    activity_participation::function_61aa2b2879f2c0a2(activity_instance, me);
  }

  me iprintlnbold("<dev string:x1b25>");
}

function private function_260a3678ae9a7a93() {
  me = level.players[0];
  var_4d79e07f953cb000 = me.origin;
  d = -1;
  var_952c6dc458aa8031 = undefined;

  foreach(instance in level.activities.instances) {
    if(instance.type == "<dev string:xe83>") {
      TD = distance2dsquared(var_4d79e07f953cb000, instance.var_c4ba58fd936d79f1.origin);

      if(d < 0) {
        d = TD;
        var_952c6dc458aa8031 = instance;
      }

      if(TD < d) {
        d = TD;
        var_952c6dc458aa8031 = instance;
      }
    }
  }

  return var_952c6dc458aa8031;
}

function private function_8b58d0669fba51d9() {
  me = level.players[0];

  if(!me) {
    return;
  }

  var_785507a7c4b22579 = activity_participation::function_e8eabd79cc49540e(me, ["<dev string:xe83>"]);

  if(!var_785507a7c4b22579.size) {
    return;
  }

  var_b2c69d2982228013 = level.activities.instances[getfirstarraykey(var_785507a7c4b22579)];
  return var_b2c69d2982228013;
}

function private function_37a74113ffc32ed5(params) {
  should_show = params[0] == "<dev string:x19ee>";
  var_b032047ff538cca5 = getEntArray("<dev string:x1b6f>", #targetname);

  if(!var_b032047ff538cca5) {
    return;
  }

  foreach(var_7070cd607705a84e in var_b032047ff538cca5) {
    if(should_show) {
      function_d6fb3bf3ae3a6f0e(var_7070cd607705a84e);
      continue;
    }

    function_78bff68ce1d873fb(var_7070cd607705a84e);
  }
}

function private function_6d9982b43ee22b3c() {
  var_88f86d1cfc12aa77 = 3;
  var_48ea3e609587fb4a = 0;

  foreach(activity_instance in level.activities.instances) {
    if(activity_instance.type != "<dev string:xe83>") {
      continue;
    }

    current_state = activity_instance_common::getactivitystate(activity_instance);

    if(current_state == "<dev string:x1b85>") {
      activity_instance.var_e35a77f215b308f0 = 1;
      activity_instance_common::function_9aeeabe50fc9cc3e(activity_instance);
    } else if(current_state == "<dev string:x1b8a>") {
      activity_instance.var_e35a77f215b308f0 = 1;
      activity_instance_common::endactivity(activity_instance, 0);
    } else {
      continue;
    }

    var_48ea3e609587fb4a++;
    var_48ea3e609587fb4a %= var_88f86d1cfc12aa77;

    if(var_48ea3e609587fb4a == 0) {
      waitframe();
    }
  }
}

function private function_3c077d91f369c76b() {
  me = level.players[0];
  spawn_pos = me.origin;
  spawn_angles = me.angles;
  var_e3317567061a2182 = spawnStruct();
  var_e3317567061a2182.origin = spawn_pos;
  var_e3317567061a2182.angles = spawn_angles;
  var_e3317567061a2182.var_39d44780b528c773 = 1;
  var_e3317567061a2182.var_b9ac62a4e325b4be = #"killstreak";
  var_640d708a2e518fd8 = namespace_b5d6686c7416637::function_9cd8cc32adbf26c6(var_e3317567061a2182);

  if(isDefined(var_640d708a2e518fd8.colmodel)) {
    var_640d708a2e518fd8.colmodel show();
  }
}

function private function_2c0a6a109b3d1c4d() {
  me = level.players[0];

  while(level.players.size < 5) {
    bots::spawn_bots(1, me.team);
    wait 2;
  }

  var_d51f562c8385ee38 = function_8b58d0669fba51d9();

  if(!var_d51f562c8385ee38) {
    return;
  }

  foreach(p in level.players) {
    if(isbot(p)) {
      p val::reset("<dev string:x1b91>", "<dev string:x1ba2>");
    }

    if(!activity_participation::function_e7fc1202ac164928(var_d51f562c8385ee38, p)) {
      activity_participation::function_bc67362dace4370c(var_d51f562c8385ee38, p);
    }
  }

  wait 1;

  foreach(p in level.players) {
    var_ed5d5815d7821731 = squad_utility::function_6a77a8d0f8eb25b5(me, p);

    if(var_ed5d5815d7821731) {
      continue;
    }

    if(player::isreallyalive(p)) {
      MF = anglesToForward(me.angles);
      p setOrigin(me.origin + MF * 100);
      p botsetflag("<dev string:x1b14>", 1);
      wait 2;
      p dodamage(200, p.origin, undefined, undefined, "<dev string:x1bb7>");
      break;
    }
  }
}

# /