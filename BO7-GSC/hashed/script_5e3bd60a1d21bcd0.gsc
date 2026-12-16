/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5e3bd60a1d21bcd0.gsc
**********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21a04df18edbd7c9;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_2bcdd4c5a6662216;
#using scripts\mp\br\gametypes\br_vehicles.gsc;
#using scripts\mp\loot\common_kiosk.gsc;
#using script_3c8ea7f78632414c;
#using scripts\mp\music_br.gsc;
#using script_43bc3fb715f8509e;
#using script_483700f5ed917102;
#using script_491107018eb4c46;
#using scripts\mp\br\gametypes\br_utility.gsc;
#using scripts\mp\br\gametypes\br_c130.gsc;
#using scripts\mp\uav_tower.gsc;
#using script_4d353564709b2ccd;
#using script_50689c1d9e3ef00a;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using script_596b87215f1ff115;
#using scripts\mp\br\gametypes\br_spectate.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using script_728c42c3a24edb82;
#using script_7c5632db7555b4f5;
#using scripts\mp\br\gametypes\br_spawnrespawn.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\omnvar_utility;
#using scripts\common\scriptable;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_spawn;
#using scripts\common\vehicle_tracking;
#using scripts\mp\armor;
#using scripts\mp\class;
#using scripts\mp\damage;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\playerlogic;

#namespace namespace_25f23469c165a457;

function main() {
  level.var_dd10333ade220938 = &init;
  level.var_24950bfd23e063a1 = &circle_override;
  level.var_190a8d6a5539850d = &kiosk_spawn_override;
  level.onteamscore = &function_807257b4805fb2b2;
  level.var_32cd3f9427fdc5d9 = 1;
  level.var_5ab0498cf1ac995e = 1;
  level callback::add(#"player_connect", &function_5f971d031206e7d8);
  level callback::add(#"hash_5da51e054f563a20", &function_ee46471e29d957cc);
  level callback::add(#"hash_de2a1126daab1985", &function_fae4833b37d90a19);
  level callback::add(#"hash_2c631dc23e0ee99b", &function_4d14a2b737d1bb4);
  level callback::add(#"hash_9d92d48a58900ff6", &function_fead8a1daf2d7b53);
  init_variables();
  namespace_1b22622750fbaba3::init();
  level thread function_636a2faa5d64097b();
  setDvar(@ "hash_6aa5db768e3011d3", 0);
  setDvar(@ "scr_ssc_use_uav_tower", 0);
  level.dontendonscore = 1;
  level.var_5195f9fa56bdff5 = 1;
  level.var_a27e6eedf72c9dd1 = 1;
  level.var_90854497526d85e2 = 1;
  level.var_4b1d806e34262a54 = 1;
  level.disablelaststand = 1;
  level.var_26fe3b6e1c4fde1 = 1;
  level.objectivescaler = 1;
  level.var_dbdd35c475d50ae3 = 1;
  level.brenableagents = 1;
  level.supportsai = 1;
  namespace_10e27bfa72548c68::chopper_init();
  br::main();
}

function init() {
  br_gametypes::enablefeature(#"allowlatejoiners");
  br_gametypes::disablefeature(#"plundersites");
  br_gametypes::disablefeature(#"gulag");
  br_gametypes::disablefeature(#"onelife");
  br_gametypes::disablefeature(#"hash_243353d77f99f198");
  br_gametypes::disablefeature(#"movingcircle");
  br_gametypes::disablefeature(#"randomizecirclecenter");
  br_gametypes::disablefeature(#"planesnaptooob");
  br_gametypes::disablefeature(#"hash_56a2d01019099833");
  br_gametypes::disablefeature(#"match_start_vo");
  br_gametypes::disablefeature(#"hash_de234998671449be");
  br_gametypes::disablefeature(#"hash_a1e2467effef085c");
  br_gametypes::disablefeature(#"waitloadoutdone");
  utility::registersharedfunc(#"gametype", #"hash_e1a48c13a7e1e696", &gametype_onstartgametype);
  utility::registersharedfunc(#"gametype", #"droponplayerdeath", &gametype_droponplayerdeath);
  utility::registersharedfunc(#"gametype", #"playershouldrespawn", &gametype_shouldrespawn);
  utility::registersharedfunc(#"gametype", #"markplayeraseliminatedonkilled", &gametype_markplayeraseliminatedonkilled);
  utility::registersharedfunc(#"gametype", #"mapcenterfinalcircle", &function_e62b9ea8139de01c);
  utility::registersharedfunc(#"gametype", #"spawnhandled", &gametype_spawnhandled);
  utility::registersharedfunc(#"gametype", #"playerkilledspawn", &gametype_playerrespawn);
  utility::registersharedfunc(#"gametype", #"infilsequence", &function_d1dccf97c5ee9b77);
  utility::registersharedfunc(#"gametype", #"isteameliminated", &function_9a5954e9b78fdff8);
  utility::registersharedfunc(#"gametype", #"hash_9274b776f2a290a6", &function_9e9294e1796d9412);
  utility::registersharedfunc(#"gametype", #"hash_1c48ad8e4dae6be5", &function_2d550da4c966c7e1);
  utility::registersharedfunc(#"gametype", #"hash_c9f08d54474fc48b", &function_347e7011fde30d0f);
  level.br_skipending = 1;
  setomnvar("ui_br_circle_num", 1);

  debug_init();

  level._effect["clash_infil_name"] = loadfxasset("vfx_t10_gameplay_br_clash_infil_name_test");

  if(br_public::function_9dc52a7da56f6544()) {
    level thread function_e4905fde167b5bd6();
  }

  level.clash.var_433b307658172cd8 = [40: #"hash_85c9676cbfd5e5b5", 20: #"hash_85c25b6cbfcfb2a3", 15: #"hash_85b86e6cbfc77e67", 10: #"hash_85b8696cbfc775e8", 5: #"hash_82222bfc2165b514", 2: #"hash_82222afc2165b361", 1: #"hash_822227fc2165ae48"];
  thread function_16e21b9e4987388d();
}

function init_variables() {
  level.clash = {};
  level.forcedisablelaststand = 1;
  level.clash.location_override = getDvar(@ "hash_d0257569e3ef5bb6", "random");
  level.clash.spawn_height = getdvarint(@ "hash_ba734aa322b528a5", 2500);
  level.clash.var_5f00e57303385896 = getdvarint(@ "hash_2306d36be2a1b46a", 5);
  level.clash.var_58e4948a422dd5c8 = getdvarint(@ "hash_cf456f8a0dd61f2c", 1);
  level.clash.var_6cfc14172e1d3143 = getdvarint(@ "hash_f18b48ffd21b201b", 1);
  level.clash.var_ea1ea9f1d66fc877 = getdvarint(@ "hash_d686bd4f30791c43", 1000);
  level.clash.var_51990d5c173e80a3 = getdvarint(@ "hash_24abbbc70738b219", 3000);
  level.clash.var_4129e35c0a7db18b = getdvarint(@ "hash_1731b5c6fdb91da1", 7000);
  level.clash.var_474d3a24fbcc1b5f = getdvarint(@ "hash_4dd86a17097c6d35", 10000);
  level.clash.var_80377b5a65cdc89d = getdvarint(@ "hash_f931c06d8f93b7b5", 4);
  level.clash.var_24a3e9612ee536b3 = getdvarint(@ "hash_431808e63ef86a7b", 10);
  level.clash.var_51d71284f14cce3c = getdvarint(@ "hash_8078a78f7e101964", 0);
  level.clash.var_895ba95168337de7 = getdvarint(@ "hash_2deb09df6eff5bf3", 1);
  level.clash.var_17e5640cfebf2b4e = getDvar(@ "hash_4f68801bfb0b4282", "saw_clash_name_fx_sierra");
  objidpoolmanager::function_d15ca529817626c("low", level.clash.var_51990d5c173e80a3, level.clash.var_51990d5c173e80a3 + level.clash.var_ea1ea9f1d66fc877);
  objidpoolmanager::function_d15ca529817626c("med", level.clash.var_4129e35c0a7db18b, level.clash.var_4129e35c0a7db18b + level.clash.var_ea1ea9f1d66fc877);
  objidpoolmanager::function_d15ca529817626c("high", level.clash.var_474d3a24fbcc1b5f, level.clash.var_474d3a24fbcc1b5f + level.clash.var_ea1ea9f1d66fc877);
  level.clash.score_limit = getmatchrulesdata("commonOption", "scoreLimit");
  level.clash.time_limit = getmatchrulesdata("commonOption", "timeLimit");
  level.clash.highest_score = 0;
  level.clash.var_883e8bf915e4da30 = "allies";
  level.var_8a80723669278851 = getdvarint(@ "hash_aebbfcbfeec5caa1", 1);
  level.clash.var_a8076168a4212e9f = getDvar(@ "hash_b8459928750ce87");
  level.clash.var_9544f686edfe58b4 = getDvar(@ "hash_ccb0d6fa0bf1d1b6");
  var_2a97c6b5789154f2 = getDvar(@ "hash_2b3d42c83f8de19a", "");
  level.clash.var_2a97c6b5789154f2 = [];

  if(var_2a97c6b5789154f2 != "") {
    level.clash.var_2a97c6b5789154f2 = strtok(var_2a97c6b5789154f2, ",");
  }

  var_53490d757d2e5fdd = getDvar(@ "hash_e561818fee969495", "");
  level.clash.var_53490d757d2e5fdd = [];

  if(var_53490d757d2e5fdd != "") {
    level.clash.var_53490d757d2e5fdd = strtok(var_53490d757d2e5fdd, ",");
  }

  scriptable::scriptable_addusedcallbackbypart("body", &function_6fc91b28972c065f);
}

function init_dialog() {
  level.clash.dialog_prefix = "dx_br_srs4_";
  level.clash.var_c20f077ae0b3e0e6 = "dx_br_brcl_";
  game["dialog"]["gametype"] = "lmcl_wzan_gmty";
  game["dialog"]["gametype_desc"] = "brcc_wzan_gamd";
  game["dialog"]["score_friendly_50_percent"] = "lmcl_wzan_sf50";
  game["dialog"]["score_friendly_90_percent"] = "lmcl_wzan_sf90";
  game["dialog"]["score_friendly_ahead_50"] = "lmcl_wzan_fa50";
  game["dialog"]["score_enemy_50_percent"] = "lmcl_wzan_se50";
  game["dialog"]["score_enemy_90_percent"] = "lmcl_wzan_se90";
  game["dialog"]["score_enemy_ahead_50"] = "lmcl_wzan_ea50";
  game["dialog"]["timer_50"] = "lmcl_wzan_cl50";
  game["dialog"]["timer_25"] = "lmcl_wzan_cl25";
  game["dialog"]["timer_final_min"] = "lmcl_wzan_cfmn";
  game["dialog"]["timer_50_losing"] = "lmcl_wzan_c50l";
  game["dialog"]["timer_25_losing"] = "lmcl_wzan_c25l";
  game["dialog"]["timer_final_min_losing"] = "lmcl_wzan_cfml";
  game["dialog"]["timer_50_winning"] = "lmcl_wzan_c50w";
  game["dialog"]["timer_25_winning"] = "lmcl_wzan_c25w";
  game["dialog"]["timer_final_min_winning"] = "lmcl_wzan_cfmw";
  game["dialog"]["match_overtime"] = "lmcl_wzan_crov";
  game["dialog"]["matrch_draw"] = "lmcl_wzan_crdr";
  game["dialog"]["match_victory"] = "brcc_wzan_mawi";
  game["dialog"]["match_loss"] = "brcc_wzan_malo";
  game["dialog"]["vtol_friendly"] = "brcc_wzan_clvf";
  game["dialog"]["vtol_enemy"] = "brcc_wzan_clve";
}

function function_16e21b9e4987388d() {
  waitframe();
  level.numendgame = undefined;
  level flags::gameflaginit("clash_ending", 0);
  init_activities();
  init_dialog();
  level.var_897bde4d916801b4 = &function_a63b7867ce2c0519;
  level.var_efc4feb809940221 = &function_3787d0512e4acc1a;

  if(!getdvarint(@ "hash_c64ec68784a0520a", 0)) {}

  utility::registersharedfunc(#"hash_2bfa6f4a81c60cde", #"hash_d41d48f0dcffe3ff", &function_42c75465f9cc0884);
  level thread function_4c3e5fff43eebe0f();
}

function function_4c3e5fff43eebe0f() {
  flags::gameflaginit("infil_complete", 0);
  flags::gameflagwait("prematch_fade_done");
  setomnvarforallclients("ui_open_menu_from_script", -1);
  wait 1;
  level init_hud();
  level init_kiosks();
  level function_42623e2bddac0a52();
  level function_778701a8be025bcb();
  level thread init_vehicles();
  level thread init_callbacks();
  level function_a0838d5080d8cca0();
  level.var_be56c651557bc33c = 1;
}

function init_callbacks() {
  level callback::add(#"player_death", &function_770dc06db7576982);
  rejoin_utility::function_70467cdf042579e5(&function_9ec71463f32ce2a7);
}

function init_hud() {
  setomnvar("ui_match_timer_hidden", 0);
  _ = {};
  _.ally_id = function_2ad15fd7dbc00f8a("allies");
  _.axis_id = function_2ad15fd7dbc00f8a("axis");
  level.clash.hud = _;
}

function init_activities() {
  _ = {};
  _.eventsettings = level.gametypebundle.var_ae100eea97c7fcc7[#"hash_6457144717a86f43"];
  assert(isDefined(_.eventsettings), "<dev string:x24>" + "<dev string:x3f>" + "<dev string:x62>" + "<dev string:x76>");

  foreach(variant in _.eventsettings.var_b7da2d4e0b4ea057) {
    namespace_9085ae059032a84f::function_74af1ab4059e3c06(variant.activityvariantdefinition, variant.activityvariantname);
  }

  _.activities = [];

  foreach(type, type_data in level.activities.types) {
    if(arraycontains(level.clash.var_2a97c6b5789154f2, type)) {
      continue;
    }

    defs = namespace_9085ae059032a84f::function_326a5e04c9b438f5(type);
    variants = [];

    foreach(variant, variant_data in defs) {
      variants[variant] = {
        #times_spawned: 0, #varianttag: variant
      };
    }

    if(variants.size > 0) {
      _.activities[type] = {
        #instances: [], #times_selected: 0, #variants: variants, #type: type
      };
    }
  }

  _.instances = [];
  level.clash.activity_manager = _;
  activity_common::function_2dd4f07fa5c3e911("InstanceBegin", &function_dd85aaa7ce05c803);
  activity_common::function_2dd4f07fa5c3e911("InstanceEnd", &function_f79a9201f760e21b);

  function_d6d3e74f700c52d8();
}

function function_42788f79aa663f48() {
  if(!level.clash.var_6cfc14172e1d3143) {
    return;
  }

  level.clash.var_f644579a9f916c28 = {};
  var_d2333c193f6671d = (level.clash.location.origin[0], level.clash.location.origin[1], -10000);
  var_6ec42860bafcb843 = function_54a828312dd17e19(var_d2333c193f6671d, 20000, level.clash.location.radius * 0.8, #"hash_2f83453ffdf69f", #"ground", #"empty");
  var_302764073a65135e = function_54a828312dd17e19(var_d2333c193f6671d, 20000, level.clash.location.radius * 0.8, #"hash_47f4cc4c4f394457", #"ground", #"empty");
  var_ffcb76f4828d87a7 = function_54a828312dd17e19(var_d2333c193f6671d, 20000, level.clash.location.radius * 0.8, #"hash_f6d64a35d007c6b7", #"ground", #"empty");
  nodes = [];
  nodes["allies"] = [];
  nodes["axis"] = [];

  foreach(node_index in var_6ec42860bafcb843) {
    var_3d0a09abbe352e47 = function_7f6d88f06b34e603(node_index);

    if(getdvarint(@ "hash_987fb9ef04c48841", 0)) {
      sphere(var_3d0a09abbe352e47.origin, 10, (1, 1, 0), 0, 10000);
    }

    nodes[function_2488974474e84883(var_3d0a09abbe352e47.origin)][nodes[function_2488974474e84883(var_3d0a09abbe352e47.origin)].size] = node_index;
  }

  foreach(node_index in var_302764073a65135e) {
    var_3d0a09abbe352e47 = function_7f6d88f06b34e603(node_index);

    if(getdvarint(@ "hash_987fb9ef04c48841", 0)) {
      sphere(var_3d0a09abbe352e47.origin, 15, (0, 1, 0), 0, 10000);
    }

    nodes[function_2488974474e84883(var_3d0a09abbe352e47.origin)][nodes[function_2488974474e84883(var_3d0a09abbe352e47.origin)].size] = node_index;
  }

  foreach(node_index in var_ffcb76f4828d87a7) {
    var_3d0a09abbe352e47 = function_7f6d88f06b34e603(node_index);

    if(getdvarint(@ "hash_987fb9ef04c48841", 0)) {
      sphere(var_3d0a09abbe352e47.origin, 20, (1, 0, 0), 0, 10000);
    }

    nodes[function_2488974474e84883(var_3d0a09abbe352e47.origin)][nodes[function_2488974474e84883(var_3d0a09abbe352e47.origin)].size] = node_index;
  }

  level.clash.var_f644579a9f916c28.nodes = nodes;
  level.clash.var_f644579a9f916c28 thread function_5a209a47eb0fde17("axis");
  level.clash.var_f644579a9f916c28 thread function_5a209a47eb0fde17("allies");
}

function init_vehicles() {
  level endon(#"game_ended");

  if(!getdvarint(@ "hash_43d77ec578ec65d", 1)) {
    return;
  }

  wait 5;

  foreach(vehicle_spawn in level.clash.location.var_19d6c645f3884bd["clash_vehicle_spawn"]) {
    if(!vehicle::is_loaded(vehicle_spawn.script_noteworthy)) {
      println("<dev string:xe2>" + "<dev string:xf6>" + vehicle_spawn.origin + "<dev string:x109>" + vehicle_spawn.script_noteworthy + "<dev string:x11e>");
      continue;
    }

    var_e564cf2a93f8081b = isDefined(vehicle_spawn.var_e564cf2a93f8081b) ? int(vehicle_spawn.var_e564cf2a93f8081b) : 0;

    if(var_e564cf2a93f8081b) {
      vehicle_spawn vehicle_spawn::set_flag(8);
    }

    spawn_data = br_vehicles::vehiclespawn_getspawndata(vehicle_spawn);
    spawn_data.spawnflags = vehicle_spawn.spawnflags;
    vehicle = vehicle::spawn(vehicle_spawn.script_noteworthy, spawn_data);

    if(!isDefined(vehicle)) {
      println("<dev string:xe2>" + "<dev string:x158>" + vehicle_spawn.script_noteworthy + "<dev string:x16a>" + vehicle_spawn.origin + "<dev string:x171>");
    }
  }
}

function init_kiosks() {
  callback::add(#"hash_440e335c78393d75", &function_ee346b1e16a0270a);

  foreach(kiosk_spawn in level.clash.location.var_19d6c645f3884bd["clash_kiosk_spawn"]) {
    kiosk_spawn.instance = common_kiosk::function_27da31038bf50233(kiosk_spawn);
    level.var_4ace53e164079136.instances = arraycombineunique(level.var_4ace53e164079136.instances, [kiosk_spawn.instance]);
    kiosk_spawn.instance setscriptablepartstate("br_plunder_box", "open");
  }

  level.clash.var_ee0674778b6cc4ca = ["saw_clash_special_vtol": &function_e5b418336cc7ff, "saw_clash_special_uav_takeover": &function_3a46ce9c5ba0c8ee, "saw_clash_special_bombardment": &function_9b50496b73e247ab, "saw_clash_special_mg_trucks": &function_a5be8eebbfc2eee3];
}

function function_42623e2bddac0a52() {
  if(!level.clash.var_895ba95168337de7 || !uav_tower::function_d54bbc8100ac0b16()) {
    return;
  }

  foreach(var_efaa02245b9722f8 in level.clash.location.var_19d6c645f3884bd["clash_uav_tower"]) {
    tower = uav_tower::function_e9d70c7951442090(var_efaa02245b9722f8, "scriptable_uav_tower_clash");

    if(tower.capturezone.objidnum) {
      objidpoolmanager::function_91c357c4f0f071a7(tower.capturezone.objidnum, "low");
      objidpoolmanager::function_586b631e7bbb592a(tower.capturezone.objidnum, 1);
      function_24edb8a97f6832f0(tower.capturezone.objidnum, 1);
      function_8eab38514b79538d(tower.capturezone.objidnum, 2000);
    }
  }
}

function function_778701a8be025bcb() {
  if(!level.clash.var_51d71284f14cce3c) {
    return;
  }

  var_16fef05b030f508c = {
    #var_2a9c48e7b5fcf6a4: 1, #deactivate: 1
  };

  foreach(var_77cb70386469240d in level.clash.location.var_19d6c645f3884bd["clash_sam_site"]) {
    br_sam_turret::init_location(var_77cb70386469240d.origin, var_77cb70386469240d.angles, var_16fef05b030f508c);
  }
}

function function_e4905fde167b5bd6() {
  if(!br_public::function_9dc52a7da56f6544()) {
    return;
  }

  if(!isDefined(level.wztrain_info)) {
    level.wztrain_info = {};
  }

  level.wztrain_info.var_1eb347206360ba24 = &function_6820382bac4b8763;
  level.wztrain_info.forceidle = 1;
  level utility::flag_wait("wztrain_anim_playing");

  if(level.clash.location.var_3fd53a04d2f4730c < 0) {
    br_movingtrain::train_stop();
    br_movingtrain::train_elements_disable();
    return;
  }

  br_movingtrain::function_e2ce3bada3bdf46f("cargo_train", 0);
  br_movingtrain::function_fac91c4df3c88eaf("cargo_train", level.clash.location.var_3fd53a04d2f4730c);
  wait 1;
  br_movingtrain::train_stop();
  br_movingtrain::function_a7fe262888da18b5("cargo_train");
  wait 5;
  train_array = level.wztrain_info.trains["cargo_train"];

  foreach(train in train_array) {
    if(train.ammo_restock) {
      train.ammo_restock setscriptablepartstate("military_ammo_restock", "disabled");
    }
  }
}

function function_6a380f72fd2e49b5() {
  level.clash.var_29976675096eb238 = {
    #locations: [], #instances: []
  };

  foreach(loc in level.clash.location.var_19d6c645f3884bd["clash_vtol_zone"]) {
    if(loc.script_noteworthy) {
      if(!isDefined(level.clash.var_29976675096eb238.locations[loc.script_noteworthy])) {
        level.clash.var_29976675096eb238.locations[loc.script_noteworthy] = [];
      }

      level.clash.var_29976675096eb238.locations[loc.script_noteworthy][level.clash.var_29976675096eb238.locations[loc.script_noteworthy].size] = loc;
    }
  }
}

function private function_636a2faa5d64097b() {
  level endon(#"game_ended");

  if(level.clash.var_a8076168a4212e9f == "") {
    flag_name = "create_script_initialized";
  } else {
    flag_name = level.clash.var_a8076168a4212e9f + "_completed";
  }

  utility::flag_wait(flag_name);
  level.clash.locations = [];
  var_28b60d56b6a43ceb = level.gametypebundle.var_ae100eea97c7fcc7[#"hash_409cdca329ebf734"];
  assert(isDefined(var_28b60d56b6a43ceb), "<dev string:x24>" + "<dev string:x184>" + "<dev string:x62>" + "<dev string:x1aa>");

  foreach(loc in var_28b60d56b6a43ceb.locationlist) {
    if(arraycontains(level.clash.var_53490d757d2e5fdd, loc)) {
      continue;
    }

    var_399a0f97e8cb8e0b = {
      #var_3fd53a04d2f4730c: loc.trainenabled ? loc.trainpct : -1, #weight: loc.selectionweight, #name: loc.locationref
    };
    level.clash.locations[var_399a0f97e8cb8e0b.name] = var_399a0f97e8cb8e0b;
  }

  var_795ec314f7aa51e8 = utility::getStructArray("clash_location", "targetname");

  foreach(data in var_795ec314f7aa51e8) {
    loc = level.clash.locations[data.script_noteworthy];

    if(!isDefined(loc)) {
      continue;
    }

    loc.initialized = 1;
    loc.origin = data.origin;
    loc.angles = data.angles;
    loc.radius = data.radius;
    loc.script_linkto = data.script_linkto;
    loc.spawn_angle_min = 0;
    loc.spawn_angle_max = 30;
    loc.spawn_dist_min = getdvarfloat(@ "hash_dc38f12ae83b76ab", 0.9);
    loc.spawn_dist_max = getdvarfloat(@ "hash_dc16072ae8155f55", 0.99);
    loc.spawn_face_enemy = 1;
    loc.team_data = [];
    spawn_angle = loc.angles[1];
    spawn_vector = anglesToForward((0, spawn_angle, 0));
    spawn_origin = loc.origin + spawn_vector * loc.radius * loc.spawn_dist_min;
    loc.team_data["allies"] = {
      #spawn_height: level.clash.spawn_height, #spawn_vector: spawn_vector, #spawn_origin: spawn_origin, #spawn_angle: spawn_angle
    };
    spawn_angle = (loc.angles[1] + 180) % 360;
    spawn_vector = anglesToForward((0, spawn_angle, 0));
    spawn_origin = loc.origin + spawn_vector * loc.radius * loc.spawn_dist_min;
    loc.team_data["axis"] = {
      #spawn_height: level.clash.spawn_height, #spawn_vector: spawn_vector, #spawn_origin: spawn_origin, #spawn_angle: spawn_angle
    };
  }

  level.clash.var_62a7d416e2dc06e4 = [];
  keys = getarraykeys(level.clash.locations);

  foreach(key in keys) {
    if(!level.clash.locations[key].initialized) {
      println("<dev string:xe2>" + "<dev string:x219>" + key + "<dev string:x224>");
      level.clash.locations[key] = undefined;
      continue;
    }

    level.clash.locations[key].initialized = undefined;

    if(level.clash.locations[key].weight > 0) {
      level.clash.var_62a7d416e2dc06e4[key] = level.clash.locations[key].weight;
    }
  }

  function_1ed163a8baee37af();

  foreach(loc in level.clash.locations) {
    var_19d6c645f3884bd = loc utility::get_linked_structs();

    foreach(struct in var_19d6c645f3884bd) {
      if(!isDefined(loc.var_19d6c645f3884bd[struct.targetname])) {
        loc.var_19d6c645f3884bd[struct.targetname] = [];
      }

      loc.var_19d6c645f3884bd[struct.targetname][loc.var_19d6c645f3884bd[struct.targetname].size] = struct;
    }
  }
}

function circle_override() {
  level.br_level.staticcircle = 1;
  level.br_multi_circle_enabled = 0;
}

function function_a63b7867ce2c0519(var_e4b308e319a579e1) {
  level thread function_d3972e0bdce7f926();
}

function function_d3972e0bdce7f926() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_fade_done");
  wait 3;
  var_359885d46b8a613f = (level.clash.location.origin[0], level.clash.location.origin[1], level.clash.location.radius);
  safecircleent = spawn("script_model", var_359885d46b8a613f);
  safecircleui = spawn("script_model", safecircleent.origin);
  dangercircleent = spawnbrcircle(level.clash.location.origin[0], level.clash.location.origin[1], level.clash.location.radius);
  dangercircleui = spawn("script_model", dangercircleent.origin);
  circleents = spawnStruct();
  circleents.safeent = safecircleent;
  circleents.safeui = safecircleui;
  circleents.dangerent = dangercircleent;
  circleents.dangerui = dangercircleui;
  level.clash.var_288561c9958c0be1 = circleents;
  dangercircleent setbrcircleents(safecircleent, dangercircleui, dangercircleui);
  level.br_circle.dangercircleent = dangercircleent;
  level.br_circle.circleindex = 0;

  if(getdvarint(@ "hash_8c6493d110974c0", 0)) {
    diameter = level.clash.location.radius * 2;
    level.clash.var_288561c9958c0be1.var_88a5ab1af13aca6 = function_e47908fae7dc9b80(level.clash.location.origin, (diameter, diameter, diameter), (0, 0, 0), 2, 0);
  }

  flags::gameflagwait("infil_complete");
  level thread br_circle::circledamagetick();
}

function private function_9da329e9b9d28d26() {
  assert(level.clash.locations.size > 0, "<dev string:x24>" + "<dev string:x241>" + "<dev string:x62>" + "<dev string:x264>");
  override = getDvar(@ "hash_d0257569e3ef5bb6");

  if(isDefined(level.clash.locations[override])) {
    level.clash.location = level.clash.locations[override];
  } else if(level.clash.var_62a7d416e2dc06e4.size) {
    total_weight = 0;

    foreach(loc, weight in level.clash.var_62a7d416e2dc06e4) {
      total_weight += weight;
    }

    rand = randomintrange(0, total_weight) + 1;

    foreach(loc, weight in level.clash.var_62a7d416e2dc06e4) {
      selection = loc;
      rand -= weight;

      if(rand <= 0) {
        break;
      }
    }

    level.clash.location = level.clash.locations[selection];
  }

  level.clash.var_62a7d416e2dc06e4 = undefined;

  if(!isDefined(level.clash.location)) {
    level.clash.location = utility::array_random(level.clash.locations);
  }

  level thread function_b4066f25c45d15b2();
}

function private function_b4066f25c45d15b2() {
  level.clash.location.redeploy_spawns = [];
  level.clash.location.redeploy_spawns["allies"] = [];
  level.clash.location.redeploy_spawns["axis"] = [];
  spawn_count = getmatchrulesdata("commonOption", "teamSize");
  trace_count = getdvarint(@ "hash_7a3134c4b1dcc976", 5);

  while(!isDefined(level.teamnamelist)) {
    waitframe();
  }

  tracesthisframe = 0;
  valid_teams = ["allies", "axis"];

  foreach(team in valid_teams) {
    level.clash.location.team_data[team].forward_dir = vectorNormalize(level.clash.location.origin - level.clash.location.team_data[team].spawn_origin);

    for(i = 0; i < spawn_count; i++) {
      spawn_point = spawnStruct();
      spawn_angles = vectortoangles(level.clash.location.team_data[team].spawn_vector);
      random_yaw = randomfloatrange(level.clash.location.spawn_angle_min, level.clash.location.spawn_angle_max);
      spawn_vector = anglesToForward((0, spawn_angles[1] + (utility::cointoss() ? random_yaw : random_yaw * -1), 0));
      random_dist = randomfloatrange(level.clash.location.spawn_dist_min, level.clash.location.spawn_dist_max);
      spawn_origin = level.clash.location.origin + spawn_vector * level.clash.location.radius * random_dist;

      if(level.clash.location.spawn_face_enemy) {
        var_542cf802d7652f4a = level.clash.location.team_data[team_utility::getotherteam(team)].spawn_origin - spawn_origin;
        spawn_angles = vectortoangles(var_542cf802d7652f4a);
      } else {
        spawn_angles = vectortoangles(spawn_vector * -1);
      }

      tracecontents = trace::create_default_contents(1);
      highestz = 0;
      highesttraceindex = 0;
      results = [];

      for(j = 0; j < trace_count; j++) {
        result = trace::ray_trace(spawn_origin + (0, 0, 10000), spawn_origin - (0, 0, 20000) + anglesToForward(spawn_angles) * j * 2000, undefined, tracecontents)["position"];
        results[results.size] = result;

        if(result[2] > highestz) {
          highestz = result[2];
          highesttraceindex = j;
        }

        tracesthisframe++;

        if(tracesthisframe == 5) {
          waitframe();
          tracesthisframe = 0;
        }
      }

      spawn_origin = (spawn_origin[0], spawn_origin[1], highestz + level.clash.location.team_data[team].spawn_height);
      spawn_point.origin = spawn_origin;
      spawn_point.traceresults = results;
      spawn_point.highesttraceindex = highesttraceindex;
      spawn_point.angles = spawn_angles;
      spawn_point.time = gettime();
      spawn_point.team = team;
      spawn_point.index = -1;
      level.clash.location.redeploy_spawns[team][level.clash.location.redeploy_spawns[team].size] = spawn_point;
    }
  }

  level.clash.location.var_7e77ad77ccd67541 = 1;
  utility::flag_set("clash_location_spawn_points_complete");
}

function function_ea83ec4242766ab5(var_b0f167124347a981 = 0) {
  if(var_b0f167124347a981 && isDefined(self.var_43d3232faf65532a)) {
    origin = self.var_43d3232faf65532a function_50687901b42c5033(100, 5);
    origin = br_public::droptogroundmultitrace(origin);
    angles = self.var_43d3232faf65532a.angles;
    self.var_43d3232faf65532a.slot++;
    self.var_43d3232faf65532a = undefined;
    return {
      #angles: angles, #origin: origin
    };
  }

  return utility::array_random(level.clash.location.redeploy_spawns[self.team]);
}

function player_infil(var_e9caf7f9aceb3a3e) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(var_e9caf7f9aceb3a3e == 1) {
    function_1ad3bd1d233d2aa5();
  } else {
    function_96ee44bcedd7257();
  }

  self clearsoundsubmix("mp_br_lobby_fade", 0);
  level thread br_public::brleaderdialogplayer("gametype_desc", self, 0, 1, undefined, undefined, level.clash.var_c20f077ae0b3e0e6);
  self.pers["distTrackingPassed"] = 0;
  br::resetafkchecks(self, 0);
  self setclientomnvar("ui_br_infiled", 1);
}

function private function_96ee44bcedd7257() {
  self endon(#"death_or_disconnect");
  function_3bbceaed3ff185a9(0, level.clash.var_58e4948a422dd5c8);
  br_spawnrespawn::function_24b79e9319c6f02f();
  level notify(#"clash_player_infilled");
}

function private function_1ad3bd1d233d2aa5() {
  self endon(#"death_or_disconnect");
  function_3bbceaed3ff185a9(1, level.clash.var_58e4948a422dd5c8);
  val::set("clash_infil", "show_hud", 0);
  val::set("clash_infil", "freezecontrols", 1);
  self cameralinkTo(self.var_33c541a399a78ccc, "tag_origin", 1, 1);
  br_spawnrespawn::function_24b79e9319c6f02f();
  self playerhide();
  var_ba5386ba9faef8aa = level.clash.location.var_ac69c66fa30f645b[team_utility::getotherteam(self.team)];
  var_3e6805b2d39e36bf = level.clash.location.var_ac69c66fa30f645b[self.team];
  var_b681a2ec144d3d35 = vectorNormalize(var_ba5386ba9faef8aa.origin - var_3e6805b2d39e36bf.origin);
  var_bcbee7dfeecac022 = generateaxisanglesfromforwardvector(var_b681a2ec144d3d35, (0, 0, 1));
  self.var_33c541a399a78ccc.origin = var_ba5386ba9faef8aa.origin + (0, 0, 500);
  self.var_33c541a399a78ccc.angles = var_bcbee7dfeecac022 + (20, 0, 0);
  self.var_33c541a399a78ccc moveTo(var_3e6805b2d39e36bf.origin, 8, 0, 2);
  wait 8;
  level thread br_public::brleaderdialogplayer("gametype", self, 0, 1, undefined, undefined, level.clash.dialog_prefix);
  eye_origin = self gettagorigin("tag_eye");
  eye_angles = self.angles;
  self.var_33c541a399a78ccc moveTo(eye_origin, 4, 2, 2);
  self.var_33c541a399a78ccc rotateTo(eye_angles, 4, 2, 2);
  thread gameobjects::forceunsetdemeanor(1);
  music_br::function_68293509b7c0bc7(self);
  wait 4;
  self cameraunlink();
  self playershow();
  self.var_33c541a399a78ccc delete();
  thread gameobjects::forceunsetdemeanor(0);
  wait 0.5;
  self.brneverlanded = 0;
  val::reset("clash_infil", "show_hud");
  val::reset("clash_infil", "freezecontrols");
  level notify(#"clash_player_infilled");
}

function function_be6143c2102a4ae9(endon_string) {
  level endon(endon_string);

  while(true) {
    streakinfo = spawnStruct();
    point = br_circle::getrandompointincircle(level.clash.location.origin, level.clash.location.radius * 0.3);
    missile = spawn("script_model", point);
    missile thread toma_strike::function_5a8f351cdf789664(missile.origin, missile.angles, undefined, level.players[0], 0, streakinfo);
    wait randomfloatrange(0.25, 1);
  }
}

function function_1f714ec0b3abde6a() {
  for(i = 0; i < 2; i++) {
    player = level.players[0];
    point = br_circle::getrandompointincircle(level.clash.location.origin, 5000);
    player airstrike::callprecisionairstrikeonlocation(point);
    wait randomfloatrange(0.5, 2);
  }

  level notify(#"hash_7aa34cbd6fa3c48b");
}

function player_respawn(death_data, var_3345f5da085d985d) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(level.gameended) {
    return;
  }

  while(self.killcam) {
    waitframe();
  }

  thread function_c2494de3f74d3ef1();
  thread function_b0950d0ea14382da();
  function_3bbceaed3ff185a9(0, level.clash.var_5f00e57303385896);
}

function private function_3bbceaed3ff185a9(var_b0f167124347a981, wait_time) {
  level endon(#"hash_edfcaecd14a734a");
  spawn_point = function_ea83ec4242766ab5(var_b0f167124347a981);
  var_9a6acf77c9fbb06d = br_spawnrespawn::playerprestreamrespawnorigin(spawn_point);
  omnvar_utility::setcachedclientomnvar("ui_compass_tacopsmap_cursor_pos_override_x", level.clash.location.origin[0]);
  omnvar_utility::setcachedclientomnvar("ui_compass_tacopsmap_cursor_pos_override_y", level.clash.location.origin[1]);
  omnvar_utility::setcachedclientomnvar("ui_compass_tacopsmap_size_override", level.clash.location.radius + 500);
  wait wait_time;

  if(!isalive(self)) {
    playerlogic::spawnplayer(undefined, 0);
  }

  if(!arraycontains(level.teamdata[self.team]["alivePlayers"], self)) {
    playerlogic::addtoalivecount("clash");
  }

  omnvar_utility::setcachedclientomnvar("ui_br_transition_type", 0);
  damage::resetplayervariables();
  var_60f0bcc6870ea9c6 = {};

  if(var_b0f167124347a981) {
    var_60f0bcc6870ea9c6.var_a0a01a52bcfcfd1c = 1;
    var_60f0bcc6870ea9c6.var_2c83bdee0e9be99c = 1;
  }

  br_spawnrespawn::br_respawn(spawn_point, var_9a6acf77c9fbb06d, var_60f0bcc6870ea9c6);

  if(getdvarint(@ "hash_80cba43c91c7392a", 0)) {
    class::giveloadout(self.team, self.class);
  }

  armor::function_164c824617d7e8d7(3);
  br_utility::unmarkplayeraseliminated(self);
  self setplayerangles((0, spawn_point.angles[1], 0));
}

function function_c2494de3f74d3ef1(var_bf37b26195bc152a) {
  self notify(#"hash_73f9f38d02f88669");
  self endon(#"hash_73f9f38d02f88669");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"spawned_player");
  wait 1;
  omnvar_utility::setcachedclientomnvar("ui_br_transition_type", 2);
}

function function_5f971d031206e7d8(params) {
  musicbank_utility::function_4f253fd35ec68cbc(self);

  if(level flags::gameflag("infil_complete")) {
    self waittill(#"loadout_class_selected");
    player_infil(0);
    return;
  }

  if(level flags::gameflag("prematch_fade_done")) {
    utility::flag_wait("clash_location_spawn_points_complete");
    var_20f2fc20cc3ebc60 = level.clash.location.var_7349b18fafbae1fd[self.team];
    index = self.sessionsquadid % var_20f2fc20cc3ebc60.size;
    self.var_43d3232faf65532a = var_20f2fc20cc3ebc60[index];
    player_infil(1);
  }
}

function function_9ec71463f32ce2a7(player) {
  musicbank_utility::function_4f253fd35ec68cbc(self);
}

function start_match() {
  flags::gameflagwait("prematch_done");
  function_9da329e9b9d28d26();
  function_42788f79aa663f48();
  function_6a380f72fd2e49b5();
  level.br_level.br_circlecenters = [level.clash.location.origin, level.clash.location.origin];
  level.br_level.br_circleradii = [level.clash.location.radius, level.clash.location.radius];
  level.br_level.br_circleminimapradii = [level.clash.location.radius, level.clash.location.radius];
  var_55added516b9fb3 = (0, mod(level.clash.location.angles[1] - 90, 360), 0);
  var_91924ab1040d73db = br_c130::spawnc130pathstructnewinternal(level.clash.location.origin, var_55added516b9fb3, 8500, level.clash.location.radius * 2);
  setomnvar("ui_br_c130_path_start_x", int(var_91924ab1040d73db.startptui[0]));
  setomnvar("ui_br_c130_path_start_y", int(var_91924ab1040d73db.startptui[1]));
  setomnvar("ui_br_c130_path_end_x", int(var_91924ab1040d73db.endptui[0]));
  setomnvar("ui_br_c130_path_end_y", int(var_91924ab1040d73db.endptui[1]));
  level.br_level.br_circledelaytimes = [10000, 10000];
  level.br_level.br_circleclosetimes = [10000, 10000];
  level.br_level.br_circleshowdelaydanger = [0, 0];
  level.br_level.br_circleshowdelaysafe = [0, 0];
}

function start_infil() {
  level.var_cba346acb8396ef5 = 1;
  flags::gameflagset("prematch_fade_done");
  gamelogic_mp::pausetimer();
  var_e9caf7f9aceb3a3e = getdvarint(@ "hash_90c01d51ed95af4a", 1);

  foreach(player in level.players) {
    player br_spawnrespawn::function_1d2f70d591e967bc();
  }

  if(var_e9caf7f9aceb3a3e == 1) {
    success = function_c631622450b8ec82();

    if(!success) {
      var_e9caf7f9aceb3a3e = 0;
    } else {
      music_br::function_af7220102b36ae29(level.players);
    }
  } else {
    while(!level.clash.location.var_7e77ad77ccd67541) {
      waitframe();
    }
  }

  level notify(#"hash_edfcaecd14a734a");

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(player ismeatshieldvictim()) {
      player stopmeatshield(14);
    }

    player setclientomnvar("ui_br_infil_started", 1);
    player setclientomnvar("ui_br_infiled", 0);
    player br_public::function_85f6a1f0ca78ff67();
    player.plotarmor = 1;
    player.brneverlanded = 1;
    player.respawningbr = 1;
    player thread player_infil(var_e9caf7f9aceb3a3e);
    player gameobjects::init_player_gameobjects();
  }

  level thread function_be6143c2102a4ae9("clash_player_infilled");
  level waittill(#"clash_player_infilled");
  flags::gameflagset("infil_complete");
  gamelogic_mp::resumetimer();
  level thread function_b04d974eaf8775f9();
  level thread function_4f0a502122ac29bb();
  level.clash.activity_manager thread function_5ef18511d0f60f49();
  waitframe();
  level.var_cba346acb8396ef5 = 0;

  foreach(player in level.players) {
    player.plotarmor = undefined;
  }

  if(isDefined(level.clash.var_6ac409807f296b0e)) {
    wait 10;
    level.clash.var_6ac409807f296b0e delete();
  }
}

function private function_c631622450b8ec82() {
  level.clash.location.var_ac69c66fa30f645b = [];

  foreach(struct in level.clash.location.var_19d6c645f3884bd["clash_infil"]) {
    if(struct.script_noteworthy == "namefx") {
      level.clash.location.var_ae4f5ffbbd8f9e64 = struct;
      continue;
    }

    level.clash.location.var_ac69c66fa30f645b[struct.script_noteworthy] = struct;
  }

  if(level.clash.location.var_ac69c66fa30f645b.size < 2) {
    println("<dev string:x280>" + "<dev string:x292>");
    return false;
  }

  level.clash.var_6ac409807f296b0e = spawn("script_model", level.clash.location.var_ae4f5ffbbd8f9e64.origin);
  level.clash.var_6ac409807f296b0e.angles = level.clash.location.angles + (0, 90, 0);
  level.clash.var_6ac409807f296b0e setModel(level.clash.var_17e5640cfebf2b4e);
  level.clash.var_6ac409807f296b0e forcenetfieldhighlod(1);
  level.clash.var_6ac409807f296b0e setscriptablepartstate("name_fx", level.clash.location.name, 0);

  if(!level.clash.var_6ac409807f296b0e getscriptableparthasstate("<dev string:x2da>", level.clash.location.name)) {
    level.clash.var_6ac409807f296b0e setscriptablepartstate("<dev string:x2da>", "<dev string:x2e2>");
  }

  var_2f4d700a80258cfe = 5;
  i = 0;

  foreach(player in level.players) {
    player.var_33c541a399a78ccc = spawn("script_model", player.origin);
    player.var_33c541a399a78ccc setModel("tag_origin");
    player.var_33c541a399a78ccc thread function_8c5b91bb31a23f71(player);
    i++;

    if(i >= var_2f4d700a80258cfe) {
      waitframe();
      i = 0;
    }
  }

  function_8f272ce0f51621a1();
  return true;
}

function private function_8f272ce0f51621a1() {
  if(level.clash.location.var_7349b18fafbae1fd) {
    return;
  }

  offset = 200;

  foreach(var_a4034c53b96db253 in level.clash.location.var_19d6c645f3884bd["clash_infil_spawn"]) {
    var_a4034c53b96db253.slot = 0;
    var_a4034c53b96db253.right = anglestoright(var_a4034c53b96db253.angles);
    var_a4034c53b96db253.back = -1 * anglesToForward(var_a4034c53b96db253.angles);
    var_a4034c53b96db253.var_f22b670ed7adaff9 = var_a4034c53b96db253.origin - (var_a4034c53b96db253.right + var_a4034c53b96db253.back) * offset;

    if(!isDefined(level.clash.location.var_7349b18fafbae1fd[var_a4034c53b96db253.script_noteworthy])) {
      level.clash.location.var_7349b18fafbae1fd[var_a4034c53b96db253.script_noteworthy] = [];
    }

    level.clash.location.var_7349b18fafbae1fd[var_a4034c53b96db253.script_noteworthy][level.clash.location.var_7349b18fafbae1fd[var_a4034c53b96db253.script_noteworthy].size] = var_a4034c53b96db253;
  }

  foreach(player in level.players) {
    var_20f2fc20cc3ebc60 = level.clash.location.var_7349b18fafbae1fd[player.team];
    index = player.sessionsquadid % var_20f2fc20cc3ebc60.size;
    player.var_43d3232faf65532a = var_20f2fc20cc3ebc60[index];
  }
}

function private function_8c5b91bb31a23f71(player) {
  self endon(#"death");
  player waittill(#"death_or_disconnect");
  self delete();
}

function function_770dc06db7576982(params) {
  if(!isDefined(params.attacker) || params.attacker == params.victim) {
    return;
  }

  killer = params.attacker;
  points = killer.var_89a26af1807c8ef5 ? 2 : 1;
  level gamescore::giveteamscoreforobjective(killer.team, points);
  function_42c75465f9cc0884(killer, points);
}

function function_b04d974eaf8775f9() {
  level endon(#"clash_ending");
  level thread function_5597a9e3b1925cfc();
  level thread function_6379b8bbcf654fcb();
  wait level.clash.time_limit;

  if(getdvarint(@ "hash_4609e5d1ea9e3f04", 0)) {
    return;
  }

  level thread match_end("time_limit_reached");
}

function function_807257b4805fb2b2(team, score, score_event) {
  if(score > level.clash.highest_score) {
    level.clash.highest_score = score;
    level.clash.var_883e8bf915e4da30 = team;
  }

  if(score >= level.clash.score_limit) {
    level thread match_end("score_limit_reached", team);
  }
}

function function_4f0a502122ac29bb() {
  level endon(#"clash_ending");
  var_ce2ca607401a817d = [level.clash.score_limit * 0.5, level.clash.score_limit * 0.9];
  var_38f9e03637c6ab1e = ["50_percent", "90_percent"];
  var_1b41bc8ba0a48ddb = [];

  for(var_2b12af7970ad425e = gettime();; var_2b12af7970ad425e = gettime()) {
    level waittill(#"update_team_score", team, score);

    if(gettime() - var_2b12af7970ad425e < 10000) {
      continue;
    }

    if(!isDefined(var_1b41bc8ba0a48ddb[team])) {
      var_1b41bc8ba0a48ddb[team] = {
        #var_b23ed1ece665bf8a: 0, #threshold: 0
      };
    }

    threshold = var_ce2ca607401a817d[var_1b41bc8ba0a48ddb[team].threshold];

    if(threshold && score > threshold) {
      suffix = var_38f9e03637c6ab1e[var_1b41bc8ba0a48ddb[team].threshold];
      var_1b41bc8ba0a48ddb[team].threshold++;
      var_d3aafe8cf4f3bb04 = teams::getfriendlyplayers(team, 0);
      var_2f0e7e6815a92743 = teams::getenemyplayers(team, 0);
      level thread br_public::brleaderdialog("score_friendly_" + suffix, 0, var_d3aafe8cf4f3bb04, 1, 1, undefined, level.clash.dialog_prefix);

      if(suffix == "50_percent" && score > gamescore::getteamscore(team_utility::getotherteam(team)) || suffix == "90_percent") {
        level thread br_public::brleaderdialog("score_enemy_" + suffix, 0, var_2f0e7e6815a92743, 1, 1, undefined, level.clash.dialog_prefix);
      }

      var_2b12af7970ad425e = gettime();
      continue;
    }

    if(!var_1b41bc8ba0a48ddb[team].var_b23ed1ece665bf8a) {
      enemy_team = team_utility::getotherteam(team);

      if(score - gamescore::getteamscore(enemy_team) > 50) {
        var_1b41bc8ba0a48ddb[team].var_b23ed1ece665bf8a = 1;
        var_2f0e7e6815a92743 = teams::getfriendlyplayers(enemy_team, 0);
        level thread br_public::brleaderdialog("score_enemy_ahead_50", 0, var_2f0e7e6815a92743, 1, 1, undefined, level.clash.dialog_prefix);
      }
    }
  }
}

function match_end(reason, winner = gamescore::calculatewinningteam()) {
  if(winner == "none") {
    winner = level.clash.var_883e8bf915e4da30;
    gamescore::setteamscore(winner, gamescore::getteamscore(winner) + 1, 0);
  }

  println("<dev string:x2ea>" + "<dev string:x2f3>" + reason + "<dev string:x308>" + winner);
  level callback::remove(#"player_connect", &function_5f971d031206e7d8);
  flags::gameflagset("clash_ending");
  level.clash.winning_team = winner;
  level.clash.activity_manager thread function_e57123a31f9d197c();

  foreach(vtol in level.clash.var_29976675096eb238.instances) {
    vtol thread namespace_d8aa62974d31a92f::function_5a585a17c61e0e4d();
  }

  if(winner != "none") {
    var_41c06f7771b6d563 = teams::getfriendlyplayers(winner, 0);
    var_1b4360c1127d7b11 = teams::getenemyplayers(winner, 0);
    level thread br_public::brleaderdialog("match_victory", 0, var_41c06f7771b6d563, 1, 1, undefined, level.clash.var_c20f077ae0b3e0e6);
    level thread br_public::brleaderdialog("match_loss", 0, var_1b4360c1127d7b11, 1, 1, undefined, level.clash.var_c20f077ae0b3e0e6);
  } else {
    level thread br_public::brleaderdialog("match_draw", 0, undefined, 1, 1, undefined, level.clash.dialog_prefix);
  }

  foreach(player in level.players) {
    player.br_spectatorinitialized = 1;
  }

  level.modespawnendofgame = &function_4c2a5d2bbe85866d;
  gamelogic_mp::endgame(winner, game["end_reason"][reason], game["end_reason"][reason]);
}

function function_4c2a5d2bbe85866d() {
  thread function_55352fd1ff14e9df();
  return true;
}

function function_55352fd1ff14e9df() {
  self endon(#"disconnect");
  var_c7242270e0bb041e = {
    #angles: (0, 0, 0), #origin: level.clash.location.origin + (0, 0, 1000)
  };
  wait 5;
  thread playerlogic::spawnintermission(level.clash.location.var_19d6c645f3884bd["clash_spectator_cam"][0] ?? var_c7242270e0bb041e);
}

function function_fead8a1daf2d7b53(params) {
  if(level.br_circle.dangercircleent) {
    level.br_circle.dangercircleent delete();
  }
}

function function_5597a9e3b1925cfc() {
  level endon(#"clash_ending");
  times = [level.clash.time_limit * 0.5, level.clash.time_limit * 0.25, 1];
  var_ac95f30cc4b95651 = ["timer_50", "timer_25", "timer_final_min"];
  var_678d235a8a9c7fcb = gettime() / 1000;
  var_2f8012fd13af7ff3 = var_678d235a8a9c7fcb + level.clash.time_limit;

  for(i = 0; i < times.size; i++) {
    wait var_2f8012fd13af7ff3 - var_678d235a8a9c7fcb - times[i];
    var_678d235a8a9c7fcb = gettime() / 1000;
    current_winner = gamescore::calculatewinningteam();

    if(current_winner == "none") {
      level thread br_public::brleaderdialog(var_ac95f30cc4b95651[i], 0, undefined, 1, 3, undefined, level.clash.dialog_prefix);
      continue;
    }

    var_41c06f7771b6d563 = teams::getfriendlyplayers(current_winner, 0);
    var_1b4360c1127d7b11 = teams::getenemyplayers(current_winner, 0);
    level thread br_public::brleaderdialog(var_ac95f30cc4b95651[i] + "_losing", 0, var_1b4360c1127d7b11, 1, 3, undefined, level.clash.dialog_prefix);
    level thread br_public::brleaderdialog(var_ac95f30cc4b95651[i] + "_winning", 0, var_41c06f7771b6d563, 1, 3, undefined, level.clash.dialog_prefix);
  }
}

function function_6379b8bbcf654fcb() {
  level endon(#"clash_ending");
  music_delay = 30;
  var_678d235a8a9c7fcb = gettime() / 1000;
  var_2f8012fd13af7ff3 = var_678d235a8a9c7fcb + level.clash.time_limit;
  wait var_2f8012fd13af7ff3 - var_678d235a8a9c7fcb - music_delay;
  musicbank_utility::function_4f253fd35ec68cbc(level.players);
  musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_88e7d146b5895d38");
}

function gametype_onstartgametype() {
  level thread start_match();
}

function function_d1dccf97c5ee9b77() {
  start_infil();
}

function gametype_droponplayerdeath() {
  spawnoptions = common_item::function_b5f9898fe07a29f9(self);
  spawnoptions.isdeathevent = 1;
  filter = {
    #var_2febcf0495c800f8: 1, #var_ad5aae7ffa4f7ccd: 1, #var_7f9eb6528fe7631e: 1, #droparmor: 1, #var_63a972c1c7fbe528: 1, #var_d062e9e8bd8100b1: 1
  };

  if(!item_weapon::function_d5633f7b51532440({
      #spawnoptions: spawnoptions, #weapon: self.lastnormalweaponobj
    })) {
    weapon = item_weapon::function_e7484276ad85f220(#"hash_95573b006ee1ee86");
    item_weapon::function_d5633f7b51532440({
      #spawnoptions: spawnoptions, #weapon: weapon
    });
  }

  common_inventory::function_71114c5adfb01f7b(spawnoptions, filter);
  return true;
}

function gametype_markplayeraseliminatedonkilled() {
  return flags::gameflag("clash_ending");
}

function function_9a5954e9b78fdff8(teamname) {
  return false;
}

function function_9e9294e1796d9412(winnerplayers) {}

function gametype_shouldrespawn() {
  return !flags::gameflag("clash_ending");
}

function gametype_spawnhandled(player) {
  return flags::gameflag("prematch_done");
}

function gametype_playerrespawn(death_data, final_death) {
  if(!flags::gameflag("prematch_done")) {
    return false;
  }

  if(flags::gameflag("clash_ending")) {
    death_data.victim thread br_spectate::spawnspectator(death_data, 1, 0);
    return false;
  }

  thread player_respawn(death_data);
  return true;
}

function function_e62b9ea8139de01c() {
  return level.clash.location.origin;
}

function function_2d550da4c966c7e1() {}

function function_347e7011fde30d0f(var_f335c7605b3a6a48, botdifficulty) {
  return level.br_level.var_90935020921adca4[0][botdifficulty];
}

function private function_2ad15fd7dbc00f8a(team) {
  id = objidpoolmanager::requestobjectiveid(99);
  assert(id > -1, "<dev string:x24>" + "<dev string:x314>" + "<dev string:x62>" + "<dev string:x33f>");
  objidpoolmanager::update_objective_ownerteam(id, team);
  objidpoolmanager::update_objective_state(id, "active");
  objidpoolmanager::update_objective_icon(id, "jup_ui_map_icon_stronghold");
  objidpoolmanager::update_objective_position(id, level.clash.location.team_data[team].spawn_origin);
  objidpoolmanager::update_objective_setbackground(id, 1);
  objidpoolmanager::objective_showdistance(id, 0);
  objective_setpings(id, 0);
  objective_disableping(id, 1);
  objective_sethideelevation(id, 1);
  objidpoolmanager::update_objective_setfriendlylabel(id, &"BR_GAMETYPE_CLASH/FRIENDLY_SPAWN");
  objidpoolmanager::update_objective_setenemylabel(id, &"BR_GAMETYPE_CLASH/ENEMY_SPAWN");
}

function function_42c75465f9cc0884(players, score) {
  if(!isarray(players)) {
    players = [players];
  }

  foreach(player in players) {
    if(!isPlayer(player)) {
      continue;
    }

    if(score > 0) {
      player thread function_3681643daa77dbe4(score);
    }

    if(level.clash.var_433b307658172cd8[score]) {
      player points::doscoreevent(level.clash.var_433b307658172cd8[score]);
    }
  }
}

function private function_3681643daa77dbe4(score) {
  self notify(#"hash_ed1bf653e7eb7aa6");
  self endon(#"hash_ed1bf653e7eb7aa6");
  level endon(#"clash_ending");
  self endon(#"death_or_disconnect");
  self setclientomnvar("ui_notify_team_score", score);
  wait 2;
  self setclientomnvar("ui_notify_team_score", 0);
}

function function_5ef18511d0f60f49() {
  level endon(#"game_ended");
  level endon(#"clash_ending");

  self.debug = {
    #var_4d0eb3507bdac609: []
  };

  self.start_timestamp = gettime();

  for(i = 0; i < self.eventsettings.var_311d5d4c2b63bc2.size; i++) {
    var_798eb39eadbc47d3 = self.eventsettings.var_311d5d4c2b63bc2[i];
    var_c642b1666ec6e202 = self.start_timestamp + var_798eb39eadbc47d3.time * 60000;
    delay = max(var_c642b1666ec6e202 - gettime(), 0);
    wait delay / 1000;
    var_fb47545eb542c4ba = self.eventsettings.var_41bb25ef107192ed[var_798eb39eadbc47d3.groupindex];
    valid_types = [];

    foreach(event in var_fb47545eb542c4ba.events) {
      if(!isDefined(self.activities[event.activitytype])) {
        continue;
      }

      if(event.var_667f1f247d4dfd6e > 0 && self.activities[event.activitytype].times_selected >= event.var_667f1f247d4dfd6e) {
        continue;
      }

      if(event.maxactive > 0 && self.activities[event.activitytype].instances.size >= event.maxactive) {
        continue;
      }

      valid_types[valid_types.size] = event.activitytype;
    }

    if(valid_types.size <= 0) {
      debug_data = {
        #error: "<dev string:x364>", #timestamp: gettime() - self.start_timestamp
      };
      self.debug.var_4d0eb3507bdac609[self.debug.var_4d0eb3507bdac609.size] = debug_data;

      continue;
    }

    activity_type = utility::array_random(valid_types);
    activity = self.activities[activity_type];
    activity.times_selected++;
    variant = activity_select_variant(activity);

    if(!isDefined(variant)) {
      continue;
    }

    debug_data = {
      #variant: variant.varianttag, #activity: activity.type, #timestamp: gettime() - self.start_timestamp
    };
    self.debug.var_4d0eb3507bdac609[self.debug.var_4d0eb3507bdac609.size] = debug_data;

    if(self.var_22ebe87476413e48) {
      function_5dfb4807d0c211b9();
    }

    activity_instance_common::createactivityinstance(activity.type, variant.varianttag);
  }
}

function function_e57123a31f9d197c() {
  foreach(type in level.clash.activity_manager.activities) {
    foreach(instance in type.instances) {
      activity_instance_common::function_9aeeabe50fc9cc3e(instance);
    }
  }
}

function activity_select_variant(activity) {
  valid = [];

  foreach(variant in activity.variants) {
    if(!isDefined(activity.instances[variant.varianttag])) {
      valid[valid.size] = variant;
    }
  }

  select = utility::array_random(valid);
  return select;
}

function function_dd85aaa7ce05c803(params) {
  if(level.clash.activity_manager.activities[self.type]) {
    level.clash.activity_manager.activities[self.type].instances[self.varianttag] = self;
  }
}

function function_f79a9201f760e21b(params) {
  if(level.clash.activity_manager.activities[self.type]) {
    level.clash.activity_manager.activities[self.type].instances[self.varianttag] = undefined;
  }
}

function function_5a209a47eb0fde17(team) {
  level endon(#"game_ended");
  level endon(#"clash_ending");
  self.var_6c3b056960c1dfa6[team] = [];
  wait 5;

  for(;;) {
    while(self.var_6c3b056960c1dfa6[team].size < level.clash.var_80377b5a65cdc89d) {
      node = function_a8237a4c426f1b77(team);

      if(!node) {
        continue;
      }

      spawn_options = common_item::function_bc5ff2958b71a708(node.origin, node.angles);
      spawn_options.var_fd47e835523b473f = 1;
      spawn_options.var_8bb8a5f40b911466 = 1;
      spawn_options.critical = 1;
      scriptables = getarraykeys(level.var_24ce2fa3f4e798ce.var_3f09331d04a683ad);
      selection = scriptables[randomint(scriptables.size)];
      tablet = common_item::items_spawnitemfromscriptable(selection, 1, spawn_options);
      waitframe();

      if(!isDefined(tablet)) {
        println("<dev string:x280>" + "<dev string:x380>" + selection);
        continue;
      }

      tablet setscriptablepartstate(selection, "visible");
      self.var_6c3b056960c1dfa6[team][self.var_6c3b056960c1dfa6[team].size] = tablet;
      level.var_dc9f6f8625d974c5 = tablet;
      waitframe();
    }

    wait 30;
  }
}

function function_a8237a4c426f1b77(team) {
  for(attempts = 0; attempts < 3; attempts++) {
    i = randomint(self.nodes[team].size);
    var_3d0a09abbe352e47 = function_7f6d88f06b34e603(self.nodes[team][i]);

    foreach(tablet in self.var_6c3b056960c1dfa6[team]) {
      if(distance2dsquared(tablet.origin, var_3d0a09abbe352e47.origin) < 250000) {}
    }

    break;
  }

  return var_3d0a09abbe352e47;
}

function function_ee46471e29d957cc(params) {
  foreach(team, var_23841f5d65b0fd32 in level.clash.var_f644579a9f916c28.var_6c3b056960c1dfa6) {
    if(arraycontains(var_23841f5d65b0fd32, params.task.tablet)) {
      level.clash.var_f644579a9f916c28.var_6c3b056960c1dfa6[team] = arrayremove(var_23841f5d65b0fd32, params.task.tablet);
      break;
    }
  }
}

function function_fae4833b37d90a19(params) {
  level gamescore::giveteamscoreforobjective(params.players[0].team, level.clash.var_24a3e9612ee536b3);

  foreach(player in params.players) {
    function_42c75465f9cc0884(player, level.clash.var_24a3e9612ee536b3);
  }
}

function kiosk_spawn_override(instances) {
  return false;
}

function function_4d14a2b737d1bb4(params) {
  assert(level.clash.var_ee0674778b6cc4ca[params.itemdata.ref], "<dev string:x24>" + "<dev string:x3a2>" + "<dev string:x62>" + "<dev string:x3cf>" + params.itemdata.ref);
  [[level.clash.var_ee0674778b6cc4ca[params.itemdata.ref]]](params);
}

function function_ee346b1e16a0270a(params) {
  if(params.itemdata.ref != % "saw_clash_special_vtol") {
    return true;
  }

  if(level.clash.var_29976675096eb238.instances.size > 0) {
    params.player hud_message::showerrormessage(&"hash_19c3be4c2722587d");
    params.player common_kiosk::_closepurchasemenuwithresponse(2);
    return false;
  }

  return true;
}

function function_a5be8eebbfc2eee3(params) {
  function_65cd7158541674e9("veh_sat_medium_truck_wz", "veh_sat_medium_truck_mg_wz");
}

function function_9b50496b73e247ab(params) {
  var_fbeda1e6e237f015 = level.clash.location.team_data[team_utility::getotherteam(params.player.team)].spawn_origin;
  origin = level.clash.location.team_data[params.player.team].spawn_origin;
  offset = (var_fbeda1e6e237f015 - origin) * 0.75;
  target = {
    #origin: origin + offset
  };
  params.player thread toma_strike::function_bc1265319f0001e1(target, level.clash.location.radius, 1.5, 100, 0.25, 1);
}

function function_3a46ce9c5ba0c8ee(params) {
  foreach(tower in level.uavtowers) {
    var_ab010e5e3c8aa1f4 = tower.uav_station.var_cba25aeb0b0992a9;
    tower.uav_station.var_cba25aeb0b0992a9 = 1;
    level thread uav_tower::function_ad35065b87cb760c(tower.uav_station, undefined, undefined, params.player);
    tower.uav_station.var_cba25aeb0b0992a9 = var_ab010e5e3c8aa1f4;
  }
}

function function_e5b418336cc7ff(params) {
  var_e2f6c095ea9d8c9d = params.player.team;
  var_b7d6703100045847 = level.clash.var_29976675096eb238.locations[var_e2f6c095ea9d8c9d];
  loc = var_b7d6703100045847[0];
  dist = distance2dsquared(loc.origin, params.player.origin);

  for(i = 1; i < var_b7d6703100045847.size; i++) {
    new_dist = distance2dsquared(loc.origin, params.player.origin);

    if(new_dist < dist) {
      loc = var_b7d6703100045847[i];
      dist = new_dist;
    }
  }

  assert(isDefined(loc), "<dev string:x24>" + "<dev string:x403>" + "<dev string:x62>" + "<dev string:x42c>");
  var_2177de3f5197378f = level.clash.location.radius + 1000;
  var_3bb00317c7be0a93 = loc.origin - level.clash.location.team_data[var_e2f6c095ea9d8c9d].forward_dir * var_2177de3f5197378f;
  var_3bb00317c7be0a93 += (0, 0, 1000);
  level thread br_public::brleaderdialogteam("vtol_friendly", params.player.team, 0, 1, undefined, level.clash.var_c20f077ae0b3e0e6);
  level thread br_public::brleaderdialogteam("vtol_enemy", team_utility::getotherteam(params.player.team), 0, 1, undefined, level.clash.var_c20f077ae0b3e0e6);
  var_16fef05b030f508c = {
    #lifetime: 120, #var_3bb00317c7be0a93: var_3bb00317c7be0a93, #location: loc, #accel: 50, #speed: 45, #health: 12000, #team: var_e2f6c095ea9d8c9d
  };
  vtol = namespace_10e27bfa72548c68::chopper_spawn(loc, var_16fef05b030f508c);
  vtol.owner = params.player;
  level.clash.var_29976675096eb238.instances[level.clash.var_29976675096eb238.instances.size] = vtol;
  vtol thread function_7eb34722491856f(var_e2f6c095ea9d8c9d);
}

function private function_7eb34722491856f(team) {
  level endon(#"game_ended");
  utility::waittill_any("death", "flyaway");
  level.clash.var_29976675096eb238.instances = arrayremove(level.clash.var_29976675096eb238.instances, self);
}

function function_65cd7158541674e9(var_f96db7895afbba9a, var_2f5249d5227a4f77) {
  vehicles = vehicle_tracking::function_5820a38c9873992e();

  foreach(vehicle in vehicles) {
    if(vehicle.vehiclename == var_f96db7895afbba9a) {
      var_84cf3a7f4a4373cc = vehicle.spawndata;
      spawn_data = br_vehicles::vehiclespawn_getspawndata({
        #angles: var_84cf3a7f4a4373cc.angles, #origin: var_84cf3a7f4a4373cc.origin
      });
      spawn_data.spawnflags = var_84cf3a7f4a4373cc.spawnflags;
      var_84cf3a7f4a4373cc vehicle_spawn::set_flag(8);

      if(!vehicle.watchingabandoned && vehicle.occupants.size <= 0) {
        vehicle delete();
      }

      vehicle = vehicle::spawn(var_2f5249d5227a4f77, spawn_data);
    }
  }
}

function function_6820382bac4b8763() {
  return true;
}

function function_b0950d0ea14382da() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  br_spawnrespawn::function_1d2f70d591e967bc();
  val::set("clash_respawn", "freezecontrols_allowlook", 1);
  self waittill(#"spawned_player");
  wait 2;
  val::reset("clash_respawn", "freezecontrols_allowlook");
  br_spawnrespawn::function_24b79e9319c6f02f();
}

function function_b8b4fe25bd08b89f(origin) {
  closest_dist = -1;
  var_14f79d588f2677f = undefined;

  foreach(team_name, team_data in level.clash.location.team_data) {
    var_7a78bbea38aa6a88 = distance2dsquared(origin, team_data.spawn_origin);

    if(closest_dist < 0 || var_7a78bbea38aa6a88 < closest_dist) {
      closest_dist = var_7a78bbea38aa6a88;
      var_14f79d588f2677f = team_name;
    }
  }

  return var_14f79d588f2677f;
}

function function_2488974474e84883(origin) {
  var_612737d0618c0b44 = vectordot(level.clash.location.team_data["allies"].spawn_vector, origin - level.clash.location.origin) > 0;
  return var_612737d0618c0b44 ? "allies" : "axis";
}

function function_50687901b42c5033(cell_size, var_3a4d61cc8dfb571c, slot = self.slot) {
  col = slot % var_3a4d61cc8dfb571c;
  row = int(floor(slot / var_3a4d61cc8dfb571c));
  return self.var_f22b670ed7adaff9 + self.right * cell_size * col + self.back * cell_size * row;
}

function function_6fc91b28972c065f(scriptable, part, state, player, bautouse, usestring) {
  if(part == "body") {
    scriptable.var_3358657956bb3eaa = player;
  }

  if(scriptable.type == "br_reusable_loot_cache") {
    var_9621e1a28d672bda = 150;
    scriptable thread function_8bd21f0ca6c88b07(scriptable.origin, var_9621e1a28d672bda);
  }
}

function function_8bd21f0ca6c88b07(position, radius) {
  level endon(#"game_ended");
  self notify(#"hash_ec851c9bc7e37ed5");
  self endon(#"hash_ec851c9bc7e37ed5");
  wait getdvarint(@ "hash_fd0c403fee9dc217", 90);

  while(true) {
    var_a973697b8fe90e80 = getplayersinradius(self.origin, 768);

    if(var_a973697b8fe90e80.size == 0) {
      break;
    }

    wait 5;
  }

  var_b3dc0ad3bf74500f = getlootscriptablearrayinradius(undefined, undefined, position, radius);

  foreach(scriptable in var_b3dc0ad3bf74500f) {
    if(scriptable == self) {
      continue;
    }

    if(scriptable getscriptableisreserved()) {
      scriptable freescriptable();
      continue;
    }

    part_name = scriptable function_7c320131bd49bb18()[0];
    scriptable setscriptablepartstate(part_name, "hidden", 1);
  }
}

function function_a0838d5080d8cca0() {
  a = getentitylessscriptablearray("scriptable_military_ammo_restock_noent", "classname");

  foreach(var_b3053b25c717315a in a) {
    var_b3053b25c717315a setscriptablepartstate("military_ammo_restock", "hidden");
  }
}

function function_57a9611d81ed2f0d(origin, radius) {
  return true;
}

function function_3787d0512e4acc1a() {
  if(flags::gameflag("clash_ending")) {
    return true;
  }

  return false;
}

function debug_init() {
  level.clash.debug = {};
  setdvarifuninitialized(@ "hash_61cea5926d176b0", 500, 1, 1000);
  setdvarifuninitialized(@ "hash_4b62c60511ee58a3", 900, 60, 7200);
  setdvarifuninitialized(@ "hash_4c1f28f1086aab21", 1, 1, 100);
  setdvarifuninitialized(@ "hash_53ab672ea3d1c17e", 12000, 2000, 24000);
  setdvarifuninitialized(@ "hash_cc15a42fb42e9f7f", 0, 0, 10000);
  devgui::function_9082edeb5db93280("<dev string:x450>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x45f>", "<dev string:x465>", &debug_draw_clear, 0, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x47d>", "<dev string:x48b>", &function_a25b32e923ba45b7, 0, 1);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x4ab>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4be>", "<dev string:x4ce>", &function_a4f1f8c0bb6a9221);
  devgui::function_581b7f2e243b8ae4("<dev string:x4f1>", "<dev string:x4fc>");
  devgui::function_581b7f2e243b8ae4("<dev string:x514>", "<dev string:x520>");
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x539>");
  devgui::function_581b7f2e243b8ae4("<dev string:x549>", "<dev string:x55c>", 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x57c>", "<dev string:x590>", &function_b2982071983d6c44, 0, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x5af>", "<dev string:x5c0>", &function_b2982071983d6c44, 0, 2);
  devgui::function_cd4e263c1f3018ae("<dev string:x5df>", "<dev string:x5f2>" + level.clash.score_limit, &function_b2982071983d6c44, 0, 3);
  devgui::function_cd4e263c1f3018ae("<dev string:x612>", "<dev string:x622>" + level.clash.score_limit, &function_b2982071983d6c44, 0, 4);
  devgui::function_cd4e263c1f3018ae("<dev string:x642>", "<dev string:x654>", &function_89403e5b646d3fd0, 0, 5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x673>", "<dev string:x686>", &function_a46ec2f575a0511b, 0, 6);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x6a2>");
  devgui::function_581b7f2e243b8ae4("<dev string:x6b8>", "<dev string:x6c4>", 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6ea>", "<dev string:x6fb>", &function_12a017fafaebf047);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x71a>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x72a>", "<dev string:x73e>", &function_1113a0f97faa8fac);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x765>", "<dev string:x775>", &function_fac194f552f6c2db);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x798>", "<dev string:x7ac>", &function_1cc054fd129accf2);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x7cd>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7dd>", "<dev string:x7e9>", &function_4d05d617c5331408);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x80d>", "<dev string:x81d>", &function_c057f29b224637f0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x840>", "<dev string:x84d>", &function_1a9b5cd7dca2d8fb);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x872>", "<dev string:x880>", &function_2acff8856e66fd00);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8a6>", "<dev string:x8b1>", &function_f278bbe9916cfd51);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x8d4>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8e4>", "<dev string:x8f9>", &function_2883653ca6300d6f);
  devgui::function_581b7f2e243b8ae4("<dev string:x917>", "<dev string:x925>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x947>", "<dev string:x963>", &function_a3c5271a061f2714);
  devgui::function_77df7fe7dd273e10();
}

function function_1ed163a8baee37af() {
  devgui::function_9082edeb5db93280("<dev string:x98a>");

  foreach(loc in level.clash.locations) {
    devgui::function_cd4e263c1f3018ae(loc.name, "<dev string:x9ab>" + loc.name, &function_ca24356d6e6365bd);
  }

  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x9cd>");

  foreach(loc in level.clash.locations) {
    devgui::function_cd4e263c1f3018ae(loc.name, "<dev string:x9e5>" + loc.name, &function_9ddd0f72e62cc408);
  }

  devgui::function_77df7fe7dd273e10();
}

function function_d6d3e74f700c52d8() {
  devgui::function_9082edeb5db93280("<dev string:xa07>");

  foreach(name, activity in level.clash.activity_manager.activities) {
    devgui::function_cd4e263c1f3018ae(name, "<dev string:xa1e>" + name, &function_8bbf4588d01d582d);
  }

  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:xa3e>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa4f>", "<dev string:xa58>", &function_e57123a31f9d197c, 2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa74>", "<dev string:xa7e>", &function_5dfb4807d0c211b9, 3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xaa1>", "<dev string:xaab>", &function_923da4dd98e2d52d, 4);
  devgui::function_77df7fe7dd273e10();
}

function function_a4f1f8c0bb6a9221() {
  if(utility::flag("<dev string:xacf>")) {
    iprintlnbold("<dev string:xae2>");
  }

  level.clash.score_limit = getdvarint(@ "hash_61cea5926d176b0", 500);
  level.clash.time_limit = getdvarint(@ "hash_4b62c60511ee58a3", 900);
}

function debug_draw_clear() {
  level notify(#"hash_6a893c3a70b5580");
}

function function_a25b32e923ba45b7() {
  if(level.clash.locations.size <= 0) {
    return;
  }

  level notify(#"hash_6a893c3a70b5580");

  foreach(loc in level.clash.locations) {
    debug_draw_location(loc);
  }
}

function function_ca24356d6e6365bd(args) {
  if(!isDefined(level.clash.locations[args[0]])) {
    return;
  }

  level notify(#"hash_6a893c3a70b5580");
  debug_draw_location(level.clash.locations[args[0]]);
}

function debug_draw_location(loc) {
  if(!isDefined(loc)) {
    return;
  }

  loc thread function_b96d2f79afebaa47();
}

function function_b96d2f79afebaa47() {
  self notify(#"hash_acc955a5201f392b");
  self endon(#"hash_acc955a5201f392b");
  level endon(#"game_ended", #"hash_6a893c3a70b5580");
  colors = ["<dev string:xb1e>": (1, 0, 0), "<dev string:xb17>": (0, 0, 1)];
  height = 10000;
  segments = 5;
  segment_height = height / segments;
  org_bot = self.origin - (0, 0, height * 0.5);

  for(;;) {
    for(i = 0; i < segments; i++) {
      bot = org_bot + (0, 0, segment_height * i);
      top = bot + (0, 0, segment_height);
      cylinder(bot, top, self.radius, (1, 1, 1), 1);
    }

    print3d(top, "<dev string:xb23>" + self.name, (1, 1, 1), 1, 10, 1, 1);

    foreach(team, data in self.team_data) {
      sphere(data.spawn_origin, 200, colors[team], 1);
      print3d(data.spawn_origin, team + "<dev string:xb2e>", (1, 1, 1), 1, 10, 1, 1);

      if(self === level.clash.location) {
        foreach(i, point in level.redeploy_spawns[team]) {
          sphere(point.origin, 100, colors[team], 1);
          print3d(point.origin, team + "<dev string:xb36>" + i + 1, (1, 1, 1), 1, 2, 1, 1);
          line(point.origin, point.origin - (0, 0, 10000), colors[team], 1, 1);
        }
      }
    }

    waitframe();
  }
}

function function_b2982071983d6c44(args) {
  if(!isDefined(args[0])) {
    args[0] = 0;
  }

  if(!isDefined(args[1])) {
    args[1] = getdvarint(@ "hash_4c1f28f1086aab21", 1);
  }

  team = int(args[0]) == 0 ? level.players[0].team : team_utility::getotherteam(level.players[0].team);
  level gamescore::giveteamscoreforobjective(team, int(args[1]));
}

function function_89403e5b646d3fd0(args) {
  if(!isDefined(args[0])) {
    args[0] = getdvarint(@ "hash_4c1f28f1086aab21", 0);
  }

  level gamescore::giveteamscoreforobjective(level.players[0].team, int(args[0]));
}

function function_12a017fafaebf047() {
  level thread function_6c0d60f60d9918f0();
}

function function_6c0d60f60d9918f0() {
  self notify(#"hash_995417c6f1c591d");
  self endon(#"hash_995417c6f1c591d");
  level endon(#"game_ended");
  height = 10000;
  segments = 5;
  segment_height = height / segments;
  org_bot = level.players[0].origin - (0, 0, height * 0.5);
  text_origin = level.players[0].origin + (0, 0, 200);

  for(;;) {
    radius = getdvarint(@ "hash_53ab672ea3d1c17e", 12000);

    for(i = 0; i < segments; i++) {
      bot = org_bot + (0, 0, segment_height * i);
      top = bot + (0, 0, segment_height);
      cylinder(bot, top, radius, (1, 1, 1), 1);
    }

    print3d(text_origin, radius, (1, 1, 1), 1, 10, 1, 1);
    waitframe();
  }
}

function function_9ddd0f72e62cc408(args) {
  location = args[0];

  if(!level.clash.locations[location]) {
    iprintlnbold("<dev string:xb3f>" + location);
    return;
  }

  setDvar(@ "hash_d0257569e3ef5bb6", location);

  if(level flags::gameflag("<dev string:xb58>")) {
    adddebugcommand("<dev string:xb67>");
  }
}

function function_1113a0f97faa8fac() {
  level.players[0] thread function_1ad3bd1d233d2aa5();
}

function function_fac194f552f6c2db() {
  player = level.players[0];

  if(isDefined(level.var_4cee0ff5f37240ec)) {
    level.var_4cee0ff5f37240ec delete();
  }

  level.var_4cee0ff5f37240ec = spawn("<dev string:xb74>", player.origin);
  level.var_4cee0ff5f37240ec.angles = level.clash.location.angles + (0, 90, 0);
  level.var_4cee0ff5f37240ec setModel("<dev string:xb81>");
  level.var_4cee0ff5f37240ec forcenetfieldhighlod(1);
  level.var_4cee0ff5f37240ec setscriptablepartstate("<dev string:x2da>", level.clash.location.name);
  sphere(player.origin, 100, (1, 0, 0), 0, 2000);
}

function function_4d05d617c5331408() {
  level thread function_9b50496b73e247ab({
    #player: level.players[0]
  });
}

function function_c057f29b224637f0() {
  level thread function_a5be8eebbfc2eee3({
    #player: level.players[0]
  });
}

function function_1a9b5cd7dca2d8fb() {
  level thread function_3a46ce9c5ba0c8ee({
    #player: level.players[0]
  });
}

function function_2acff8856e66fd00() {
  level thread function_e5b418336cc7ff({
    #player: level.players[0]
  });
}

function function_f278bbe9916cfd51() {
  enemy_team = team_utility::getotherteam(level.players[0].team);
  var_cda59cc8b5ebd6c2 = undefined;

  foreach(player in level.players) {
    if(player.team == enemy_team) {
      var_cda59cc8b5ebd6c2 = player;
      break;
    }
  }

  if(!var_cda59cc8b5ebd6c2) {
    return;
  }

  level thread function_e5b418336cc7ff({
    #player: var_cda59cc8b5ebd6c2
  });
}

function function_2883653ca6300d6f() {
  player = level.players[0];
  setDvar(@ "hash_cc15a42fb42e9f7f", level.clash.location.var_3fd53a04d2f4730c * 10000);
  player omnvar_utility::setcachedclientomnvar("<dev string:xb99>", 0);
  player omnvar_utility::setcachedclientomnvar("<dev string:xbc4>", 0);
  player omnvar_utility::setcachedclientomnvar("<dev string:xbef>", 0);
  level thread function_a51cdfac1f6239a0();
}

function function_a51cdfac1f6239a0() {
  self notify(#"hash_697b1017bb52c2a8");
  self endon(#"hash_697b1017bb52c2a8");
  level endon(#"game_ended");
  var_952e33b03213fd72 = 0;

  for(;;) {
    pct = getdvarfloat(@ "hash_cc15a42fb42e9f7f", 0) / 10000;

    if(pct != var_952e33b03213fd72) {
      br_movingtrain::function_fac91c4df3c88eaf("<dev string:xc12>", pct);
      level.wztrain_info.animstruct["<dev string:xc12>"].initialtime = pct;
      var_952e33b03213fd72 = pct;
    }

    waitframe();
  }
}

function private function_a3c5271a061f2714() {
  pct = getdvarfloat(@ "hash_cc15a42fb42e9f7f", 0) / 10000;
  function_3bc604f9c0efa918(pct);
}

function function_1cc054fd129accf2() {
  if(!isDefined(level.clash.location.var_7349b18fafbae1fd)) {
    function_8f272ce0f51621a1();
  }

  print_duration = 60;
  print_duration_frames = int(print_duration / level.framedurationseconds);
  var_5d74c721fce17e73 = 52;
  var_ab900dccc3f31470 = 50;

  foreach(var_ac784126bfe9ff2c in level.clash.location.var_7349b18fafbae1fd) {
    var_6824c52d45658d98 = int(var_5d74c721fce17e73 / var_ac784126bfe9ff2c.size);

    foreach(spawn in var_ac784126bfe9ff2c) {
      cylinder(spawn.origin - (0, 0, 100), spawn.origin + (0, 0, 100), 400, (1, 0, 0), 1, print_duration_frames);

      for(i = 0; i < var_6824c52d45658d98; i++) {
        origin = spawn function_50687901b42c5033(100, 5, i);
        sphere(origin, var_ab900dccc3f31470, (1, 0, 0), 1, print_duration_frames);
      }
    }
  }
}

function function_8bbf4588d01d582d(args) {
  activity = level.clash.activity_manager.activities[args[0]];
  variant = level.clash.activity_manager activity_select_variant(activity);

  if(activity && variant) {
    activity_instance_common::createactivityinstance(activity.type, variant.varianttag);
  }
}

function function_5dfb4807d0c211b9() {
  function_923da4dd98e2d52d();
  manager = level.clash.activity_manager;
  start_x = 100;
  start_y = 50;
  line_height = 15;
  manager.var_22ebe87476413e48 = [];

  for(i = 0; i < manager.eventsettings.var_311d5d4c2b63bc2.size; i++) {
    hud = newhudelem();
    hud.archived = 0;
    hud.alignx = "<dev string:xc1e>";
    hud.aligny = "<dev string:xc23>";
    hud.horzalign = "<dev string:xc27>";
    hud.vertalign = "<dev string:xc27>";
    hud.foreground = 1;
    hud.fontscale = 1.2;
    hud.alpha = 1;
    hud.x = start_x;
    hud.y = start_y + i * line_height;
    selection = manager.debug.var_4d0eb3507bdac609[i];

    if(selection) {
      if(selection.error) {
        hud.color = (1, 0, 0);
        hud setdevtext("<dev string:xc32>" + i + "<dev string:xc34>" + selection.timestamp / 1000 + "<dev string:xc38>" + selection.error);
      } else {
        hud.color = (0.7, 1, 0.7);
        hud setdevtext("<dev string:xc32>" + i + "<dev string:xc34>" + selection.timestamp / 1000 + "<dev string:xc38>" + selection.activity + "<dev string:xc34>" + selection.variant);
      }
    } else {
      hud setdevtext("<dev string:xc32>" + i + "<dev string:xc34>" + manager.eventsettings.var_311d5d4c2b63bc2[i].time * 60 + "<dev string:xc3b>" + manager.eventsettings.var_311d5d4c2b63bc2[i].groupindex);
    }

    manager.var_22ebe87476413e48[manager.var_22ebe87476413e48.size] = hud;
  }
}

function function_923da4dd98e2d52d() {
  manager = level.clash.activity_manager;

  if(!isDefined(manager.var_22ebe87476413e48)) {
    return;
  }

  foreach(elem in manager.var_22ebe87476413e48) {
    elem destroy();
  }

  manager.var_22ebe87476413e48 = undefined;
}

function function_a46ec2f575a0511b() {
  level thread match_end("<dev string:xc46>");
}

# /