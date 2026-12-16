/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7fb36ba07573578a.gsc
**********************************************/

#using script_14d76aa023628152;
#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\overlord.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_208a12cbcccbfa63;
#using scripts\mp\interaction.gsc;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\mp\ob\systems\ob_music.gsc;
#using script_3ab6e780a7cbd499;
#using script_499d04fa6ff12c91;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using scripts\mp\ob\systems\ob_exfil.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using scripts\mp\content_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\scripted_widgets;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_code;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_spawn;
#using scripts\common\vehicle_tracking;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\ob;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\mp_agent;
#using scripts\mp\ob\systems\countdown_timer;
#using scripts\mp\objidpoolmanager;

#namespace namespace_ed94c354d65a3f09;

function autoexec main() {
  var_56af95c2bb8c7c4e = ob::function_8e85a31e9afefe86();

  if(getdvarint(@ "hash_6b6051fa50d48de6", var_56af95c2bb8c7c4e.var_5b209255dcf84140 ?? 0) == 0) {
    return;
  }

  if(getdvarint(@ "hash_6b6051fa50d48de6", 0) == 0) {
    return;
  }

  level.var_316fff387ea8d0c2 = &function_13d5a1fc5e710554;
  level.var_1e0643fea933c8d2 = &function_4be018a03b3a456a;
  level.exfildoors = {};
  level.var_6ccf11392270179e = [];
}

function function_fbf793c284a15f01() {
  if(level.exfildoors.var_ae6c2f1d694981e5.size <= 0) {
    return level.var_917d61e410605e76[0];
  }

  return level.exfildoors.var_ae6c2f1d694981e5[0];
}

function private function_13d5a1fc5e710554() {
  exfildoors = level.exfildoors;
  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();
  function_f4150a6e4e65a9c7();
  function_7e6ae93c0b9c2837();
  function_841be9aed0a8f421();
  utility::registersharedfunc(#"instanceinventory", #"hash_ccc5f2dafff95dea", &namespace_3a2a361a08f89b78::function_391b310b880fab80);
  utility::registersharedfunc(#"hash_ddcc35dd59e0ec14", #"escape", &function_e1f2c5f68a941ba9);
  utility::registersharedfunc(#"hash_ddcc35dd59e0ec14", #"close_doors", &close_doors);
  utility::registersharedfunc(#"activity", #"hash_6cef4604e39b1588", &function_af03327c7a85cd73);
  utility::registersharedfunc(#"player", #"hash_d4410b0e9a24e367", &function_eb7ea4f9c3e600bc);
  function_f3027df969163df0();
  level utility::waittill_any("prematch_started", "prematch_done", "start_mode_setup", "infil_started");
  exfildoors.var_ae6c2f1d694981e5 = [];
  exfildoors.var_a42f7557ecd5bf2d = getdvarint(@ "hash_d2f85fbdb464c5d2", level.gametypebundle.exfildoors.var_a42f7557ecd5bf2d ?? 4);
  assert(exfildoors.var_a42f7557ecd5bf2d > 0, "<dev string:x24>");
  exfildoors.var_d523e6d657eec702 = clamp(ceil(level.players.size * level.gametypebundle.exfildoors.percenttarget), level.gametypebundle.exfildoors.minescapes, level.gametypebundle.exfildoors.maxescapes);
  exfildoors.var_a4008fd14c9f4b99 = level.var_917d61e410605e76.size;

  if(getdvarint(@ "hash_98a4f1ec62f2a86", var_bee88dc45b24de19.var_61d9ab50e6c0bfbf ?? 0)) {
    exfildoors.var_315868abc72ccc5 = exfildoors.var_a4008fd14c9f4b99;
  } else {
    exfildoors.var_315868abc72ccc5 = minint(maxint(level.gametypebundle.exfildoors.var_315868abc72ccc5 ?? 0, 4), exfildoors.var_a4008fd14c9f4b99);
  }

  exfildoors.var_331d2015f72be573 = 0;
  exfildoors.var_c36cdf715f663ae3 = level.gametypebundle.exfildoors.interactionmovie ?? "chi_wc_exfil";
  exfildoors.var_73c3b32a2275c1b2 = level.gametypebundle.exfildoors.var_73c3b32a2275c1b2 ?? % "sat_ava_decor_wc_cradle_portal_01_rigged";
  exfildoors.spawnlogic = level.gametypebundle.exfildoors.spawnlogic ?? #"spawnfilter";
  exfildoors.unlimitedescapes = getdvarint(@ "hash_1fefb04076357b5", level.gametypebundle.exfildoors.unlimitedescapes ?? 0);
  exfildoors.var_6593c4731fbef776 = getdvarint(@ "hash_174a50a925c72fbe", 0);
  exfildoors.var_2c026573a4378ad5 = getDvar(@ "hash_d1ac300a8c0e343", "default");
  exfildoors.var_4ef8b1fc3b33bbc1 = % "hash_52350d83d32895a";
  exfildoors.var_716dbf32d16e4150 = getdvarint(@ "hash_165117c9504a451a", 1);
  exfildoors.var_73c3b32a2275c1b2 = exfildoors.var_716dbf32d16e4150 ? "sat_ob_exfil_site" : exfildoors.var_73c3b32a2275c1b2;

  if(exfildoors.var_716dbf32d16e4150) {
    exfildoors.var_50dc848530b474de = getdvarint(@ "hash_f24da4ef3e5e4dfd", 1);
    exfildoors.var_60734f62429a2944 = getdvarint(@ "hash_87b1a2e77a2f403b", 1);
    exfildoors.var_484e9a9b86c64967 = getdvarint(@ "hash_793e8ed2bab2a59d", 700);
  }

  exfildoors.activationdelay = getdvarint(@ "hash_97306f18571ee4e3", level.gametypebundle.exfildoors.activationdelay ?? 90);
  exfildoors.interactionhint = level.gametypebundle.exfildoors.interactionhint;
  exfildoors.closedicon = level.gametypebundle.exfildoors.closedicon;
  exfildoors.var_3915101deef0430b = level.gametypebundle.exfildoors.usableicon;
  exfildoors.escapeicon = level.gametypebundle.exfildoors.escapeicon;
  exfildoors.var_545afc9b3f57f251 = level.gametypebundle.exfildoors.unusableicon;
  exfildoors.var_edb309392c45f0a3 = "ui_icon_zm_objective_white_ping";
  exfildoors.iconsize = level.gametypebundle.exfildoors.iconsize;
  exfildoors.var_bd6e3ac0406a5dd5 = "sat_ui_wc_storystep_icon";
  exfildoors.var_41ae6024a36f5a38 = getdvarint(@ "hash_a52c9c5a137cf363", 1);
  exfildoors.var_7e2c9c0dede7b426 = getdvarint(@ "hash_6075a5e4efb63507", 0);
  exfildoors.var_b51931f4d46574a3 = getdvarint(@ "hash_e099fa46dfb82ff0", 0);
  exfildoors.var_514046136b01e204 = getdvarint(@ "hash_6eac69a48bea63f5", 0);
  exfildoors.var_575b008daf162253 = level.gametypebundle.exfildoors.var_575b008daf162253;
  exfildoors.var_4b1af9788adee531 = level.gametypebundle.exfildoors.var_4b1af9788adee531;
  exfildoors.var_81b8ca816c480c03 = level.gametypebundle.exfildoors.var_81b8ca816c480c03;
  exfildoors.var_9e82b5beb9861f29 = level.gametypebundle.exfildoors.var_81b8ca816c480c03;
  exfildoors.var_74f695a15bd00fe8 = level.gametypebundle.exfildoors.var_74f695a15bd00fe8;
  exfildoors.var_643af3b0c17c7ff4 = level.gametypebundle.exfildoors.var_643af3b0c17c7ff4;
  exfildoors.var_17b5864fdda8cfc4 = level.gametypebundle.exfildoors.var_17b5864fdda8cfc4;
  exfildoors.var_9bb0578b1505b90e = level.gametypebundle.exfildoors.var_9bb0578b1505b90e;
  exfildoors.var_a08917991a2f537b = level.gametypebundle.exfildoors.var_a08917991a2f537b;
  exfildoors.var_a3539af042faf0cf = level.gametypebundle.exfildoors.var_a3539af042faf0cf;
  exfildoors.var_afe8a5d9bb1ff1f0 = level.gametypebundle.exfildoors.var_afe8a5d9bb1ff1f0;
  level.var_debdb619ad8d39d = throttle::throttle_initialize("ob_exfil_player", 1, level.framedurationseconds * 3);
  exfildoors.captureradius = getdvarint(@ "hash_c431abc3280b2c4a", level.gametypebundle.exfildoors.captureradius ?? 500);
  exfildoors.capturetime = getdvarint(@ "hash_418ae87b324eef95", level.gametypebundle.exfildoors.capturetime ?? 30);
  exfildoors.capturegraceperiod = getdvarint(@ "hash_622e1e8f316b88e8", level.gametypebundle.exfildoors.capturegraceperiod ?? 5);
  exfildoors.exitradius = getdvarint(@ "hash_902b57f515d9f31f", level.gametypebundle.exfildoors.exitradius ?? 120);
  exfildoors.spawndelay = getdvarint(@ "hash_104928fb3f290aa2", level.gametypebundle.exfildoors.spawndelay ?? 300);
  exfildoors.var_9bb96be513470a1 = getdvarint(@ "hash_1887bf948771208e", 3);
  exfildoors.var_16b631fc903a87aa = getdvarint(@ "hash_361097b4555034f5", 20);
  exfildoors.var_3e72cf064a564d5e = getdvarint(@ "hash_1602e52eea7654ec", 240);
  exfildoors.var_502dc9f24b5cdf4a = getdvarint(@ "hash_c36040bb3a14a390", 180);
  exfildoors.cooldowntime = getdvarint(@ "hash_5b41c576a85b614a", level.gametypebundle.exfildoors.cooldowntime ?? 180);
  exfildoors.var_d4f7a382f8d02a28 = getdvarfloat(@ "hash_b64915afea8140a6", level.gametypebundle.exfildoors.var_d4f7a382f8d02a28 ?? 0.3);
  exfildoors.var_83658b178c5e3d96 = [];
  exfildoors.var_83658b178c5e3d96["difficulty_easy"] = 5;
  exfildoors.var_83658b178c5e3d96["difficulty_normal"] = 20;
  exfildoors.var_83658b178c5e3d96["difficulty_hard"] = 50;
  exfildoors.var_83658b178c5e3d96["difficulty_darkaether"] = 80;
  exfildoors.var_83658b178c5e3d96["difficulty5"] = 80;
  exfildoors.var_83658b178c5e3d96["difficulty_last"] = 80;
  exfildoors.var_c31708f0ea9d2b90 = [];
  exfildoors.var_c31708f0ea9d2b90["squad_solo"] = 4;
  exfildoors.var_c31708f0ea9d2b90["squad_small"] = 6;
  exfildoors.var_c31708f0ea9d2b90["squad_large"] = 8;
  exfildoors.var_c3a64c52632fa7d9 = [];
  exfildoors.var_c3a64c52632fa7d9["squad_solo"] = 4;
  exfildoors.var_c3a64c52632fa7d9["squad_small"] = 6;
  exfildoors.var_c3a64c52632fa7d9["squad_large"] = 8;
  exfildoors.var_fa0d12e1f93b8a3 = [];
  exfildoors.var_fa0d12e1f93b8a3["difficulty_easy"] = 15;
  exfildoors.var_fa0d12e1f93b8a3["difficulty_normal"] = 45;
  exfildoors.var_fa0d12e1f93b8a3["difficulty_hard"] = 60;
  exfildoors.var_fa0d12e1f93b8a3["difficulty_darkaether"] = 120;
  exfildoors.var_fa0d12e1f93b8a3["difficulty5"] = 180;
  exfildoors.var_fa0d12e1f93b8a3["difficulty_last"] = exfildoors.var_3e72cf064a564d5e;
  level.var_5b1aa9671f69f4e9["difficulty_easy"] = 0;
  level.var_5b1aa9671f69f4e9["difficulty_normal"] = 0;
  level.var_5b1aa9671f69f4e9["difficulty_hard"] = 0;
  level.var_5b1aa9671f69f4e9["difficulty_darkaether"] = 0;
  level.var_5b1aa9671f69f4e9["difficulty5"] = 0;
  level.var_c9beb633f5fe093f["difficulty_easy"] = 2;
  level.var_c9beb633f5fe093f["difficulty_normal"] = 6;
  level.var_c9beb633f5fe093f["difficulty_hard"] = 3;
  level.var_c9beb633f5fe093f["difficulty_darkaether"] = 1;
  level.var_c9beb633f5fe093f["difficulty5"] = -1;
  level._effect["zombie_exfil_soul_trail"] = loadfxasset("vfx_jup_ob_gameplay_zm_weapons_dark_aether_blade_trail");
  level._effect["zombie_exfil_soul_ambient"] = loadfxasset("vfx_jup_ob_gameplay_zm_weapons_dark_aether_blade_ambient");
  level._effect["zombie_exfil_soul_impact"] = loadfxasset("vfx_jup_ob_gameplay_zm_weapons_dark_aether_blade_impact");
  level._effect["ob_portal_exfil"] = loadfxasset("vfx_jup_ob_gameplay_zm_outbreak_tear_destabilizing");
  callback::add("on_zombie_ai_killed", &on_ai_killed);
  callback::add("300_seconds_to_end", &function_faf5430998076cbf);
  callback::add("900_seconds_to_end", &function_fb0f4690e7404478);

  if(exfildoors.var_50dc848530b474de) {
    vehicle_tracking::reserve_vehicle(exfildoors.var_315868abc72ccc5);
  }

  if(level.var_917d61e410605e76.size) {
    function_3191d4d791f1823f();
    setdvarifuninitialized(@ "hash_deb4f16568b92c30", 0);
    setdvarifuninitialized(@ "hash_a92084919397a6d5", 0);
    thread function_15f5ac6f0d1177e0();
    thread function_cc460da53f6000ae();

    thread function_b9fb5260cb1ab094();
    return;
  }

  iprintlnbold("<dev string:x44>");
}

function private function_841be9aed0a8f421() {
  exfildoors = level.exfildoors;

  if(!isDefined(exfildoors.var_b27569ebe1090157)) {
    exfildoors.var_b27569ebe1090157 = [];
  }

  if(!isDefined(exfildoors.var_b27569ebe1090157["set_to_active"])) {
    exfildoors.var_b27569ebe1090157["set_to_active"] = [];
  }

  if(!isDefined(exfildoors.var_b27569ebe1090157["set_to_open"])) {
    exfildoors.var_b27569ebe1090157["set_to_open"] = [];
  }

  if(!isDefined(exfildoors.var_b27569ebe1090157["set_to_escape"])) {
    exfildoors.var_b27569ebe1090157["set_to_escape"] = [];
  }

  set_to_active = exfildoors.var_b27569ebe1090157["set_to_active"];
  set_to_open = exfildoors.var_b27569ebe1090157["set_to_open"];
  set_to_escape = exfildoors.var_b27569ebe1090157["set_to_escape"];
  set_to_active["active_default"] = &function_a22a4c3083518d5e;
  set_to_active["active_timer"] = &function_d71a0fde2f56a8bd;
  set_to_active["active_interact"] = &function_848887cae58d9202;
  set_to_active["active_approach"] = &function_ac55c04a8966c870;
  set_to_active["active_near"] = &function_a22a4c3083518d5e;
  set_to_open["open_default"] = &function_e4767367ae5a55d3;
  set_to_open["open_flood"] = &function_61fefc5bb2b0b6a3;
  set_to_open["open_capture"] = &function_bbe86e4f38b6108c;
  set_to_open["open_defend"] = &function_19756800070aaf6a;
  set_to_escape["escape_default"] = &function_3626b35950c85463;
  set_to_escape["escape_boarding"] = &function_2e71ebd68abe0c31;
  set_to_escape["escape_interact"] = &function_54c430d3d4a958b3;
  set_to_escape["escape_near"] = &function_3626b35950c85463;
}

function private function_6ebb3f12c8f1ea04(transition, type) {
  var_b27569ebe1090157 = level.exfildoors.var_b27569ebe1090157;

  if(!isDefined(var_b27569ebe1090157) || !isDefined(var_b27569ebe1090157[transition])) {
    return;
  }

  var_9420d1abd7ee483e = var_b27569ebe1090157[transition];

  if(!isDefined(var_9420d1abd7ee483e[type])) {
    return;
  }

  self[[var_9420d1abd7ee483e[type]]]();
}

function private function_f4150a6e4e65a9c7() {
  exfildoors = level.exfildoors;

  if(!isDefined(exfildoors.var_588360aef4ac3288)) {
    exfildoors.var_588360aef4ac3288 = [];
  }

  var_bee88dc45b24de19 = exfildoors.var_588360aef4ac3288;

  if(!isDefined(var_bee88dc45b24de19["default"])) {
    var_bee88dc45b24de19["default"] = {};
  }

  if(!isDefined(var_bee88dc45b24de19["mwz"])) {
    var_bee88dc45b24de19["mwz"] = {};
  }

  if(!isDefined(var_bee88dc45b24de19["final"])) {
    var_bee88dc45b24de19["final"] = {};
  }

  if(!isDefined(var_bee88dc45b24de19["simple"])) {
    var_bee88dc45b24de19["simple"] = {};
  }

  default_ob = var_bee88dc45b24de19["default"];
  var_806325468dad3ee0 = var_bee88dc45b24de19["mwz"];
  var_a2a87e1ce89ba0e2 = var_bee88dc45b24de19["final"];
  var_81184e695ed82688 = var_bee88dc45b24de19["simple"];
  default_ob.var_953978ef0f995f86 = #"hash_c401715f6e7df32f";
  default_ob.var_5e579d882f0586a1 = "active_interact";
  default_ob.var_5e3ad7ed6e588ddb = "open_defend";
  default_ob.var_6cd96b20b8930dae = "escape_boarding";
  default_ob.var_4eea5dd195b08709 = 1;
  default_ob.var_e2b81afb1f04c568 = 1;
  default_ob.var_81eb8427a16f22c = 1;
  default_ob.var_6593c4731fbef776 = exfildoors.var_6593c4731fbef776;
  default_ob.var_b51931f4d46574a3 = exfildoors.var_b51931f4d46574a3;
  var_806325468dad3ee0.var_953978ef0f995f86 = #"hash_c401715f6e7df32f";
  var_806325468dad3ee0.var_5e579d882f0586a1 = "active_interact";
  var_806325468dad3ee0.var_5e3ad7ed6e588ddb = "open_flood";
  var_806325468dad3ee0.var_6cd96b20b8930dae = "escape_boarding";
  var_806325468dad3ee0.var_4eea5dd195b08709 = 0;
  var_806325468dad3ee0.var_e2b81afb1f04c568 = 1;
  var_806325468dad3ee0.var_81eb8427a16f22c = 1;
  var_806325468dad3ee0.var_4178883a9f9e2a23 = 1;
  var_806325468dad3ee0.var_26a4f0bfbd871eb4 = 0;
  var_806325468dad3ee0.var_5c988f7574cf183b = 10;
  var_806325468dad3ee0.activityvariant = "OB_EXFIL_MWZ";
  var_806325468dad3ee0.var_c990964cb2f53594 = 1;
  var_806325468dad3ee0.var_6593c4731fbef776 = exfildoors.var_6593c4731fbef776;
  var_806325468dad3ee0.var_b51931f4d46574a3 = exfildoors.var_b51931f4d46574a3;
  var_a2a87e1ce89ba0e2.var_953978ef0f995f86 = #"hash_c401715f6e7df32f";
  var_a2a87e1ce89ba0e2.var_5e579d882f0586a1 = "active_timer";
  var_a2a87e1ce89ba0e2.var_5e3ad7ed6e588ddb = "open_defend";
  var_a2a87e1ce89ba0e2.var_6cd96b20b8930dae = "escape_boarding";
  var_a2a87e1ce89ba0e2.var_44fb208ffe048e9a = 300;
  var_a2a87e1ce89ba0e2.var_e2b81afb1f04c568 = 1;
  var_a2a87e1ce89ba0e2.var_91250b5093a4be6 = 1;
  var_a2a87e1ce89ba0e2.var_81eb8427a16f22c = 1;
  var_a2a87e1ce89ba0e2.var_8c5c97225929b36b = "difficulty_last";
  var_a2a87e1ce89ba0e2.var_50d7fb2d3a5fad4 = 5;
  var_81184e695ed82688.var_953978ef0f995f86 = #"hash_c401715f6e7df32f";
  var_81184e695ed82688.var_5e579d882f0586a1 = "active_timer";
  var_81184e695ed82688.var_5e3ad7ed6e588ddb = "open_default";
  var_81184e695ed82688.var_6cd96b20b8930dae = "escape_interact";
  var_81184e695ed82688.var_4eea5dd195b08709 = 1;
  var_81184e695ed82688.var_6593c4731fbef776 = exfildoors.var_6593c4731fbef776;
  var_81184e695ed82688.var_b51931f4d46574a3 = exfildoors.var_b51931f4d46574a3;
  var_81184e695ed82688.var_4e6a7b032853bbbd = 1;
  default_ob.var_d6960a7ffeb57bb = {
    #var_449846521333c31b: 1, #var_ad801995e84e31ae: &function_d87b8abe983d8b3c, #var_e976814839225a7c: ["walkable_vtol_open_doors_navmesh"], #var_d77476e4230097f7: 0, #var_6c2c71716cbaeb4: 0
  };
  var_806325468dad3ee0.var_d6960a7ffeb57bb = {
    #var_449846521333c31b: 1, #var_ad801995e84e31ae: &function_d87b8abe983d8b3c, #var_e976814839225a7c: ["walkable_vtol_open_doors_navmesh"], #var_d77476e4230097f7: 0, #var_6c2c71716cbaeb4: 1
  };
  var_a2a87e1ce89ba0e2.var_d6960a7ffeb57bb = default_ob.var_d6960a7ffeb57bb;
  var_81184e695ed82688.var_d6960a7ffeb57bb = default_ob.var_d6960a7ffeb57bb;
}

function private function_7e6ae93c0b9c2837() {
  activity_type = "REV_OB_EXFIL";
  var_dd4c1f922ebaeeea = "sat_ob_activitydefinition_exfil_clear";
  var_6a7e5f650fb4f59d = "sat_ob_activitydefinition_exfil_mwz";
  var_c8e230c00ccda98b = "OB_EXFIL_CLEAR";
  var_39521b6f129ef46c = "OB_EXFIL_MWZ";
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(var_dd4c1f922ebaeeea, var_c8e230c00ccda98b);
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(var_6a7e5f650fb4f59d, var_39521b6f129ef46c);
  activity_common::registeractivitytype(activity_type, &function_eb49a83b94508d10);
  content_manager::function_3209da123476142f("sat_ob_exfil", &function_3867121d66a72fb8);
}

function private function_eb49a83b94508d10() {
  activity_type = "REV_OB_EXFIL";
  activity_common::function_944074f3079c1d4e(activity_type, 0, &function_1533c7ebfeac4408);
  activity_common::function_944074f3079c1d4e(activity_type, 1, &function_3391d24a1603c47d);
  activity_common::function_944074f3079c1d4e(activity_type, 2, &function_15fc7fba715d9f51);
  activity_common::function_944074f3079c1d4e(activity_type, 3, &function_1aaa71dd7e7e1b97);
  activity_common::function_944074f3079c1d4e(activity_type, 4, &function_6c6e855b2bd7df12);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_62d39e9810aad66a, "REV_OB_EXFIL");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_20ab9a9f35c4aaf2, "REV_OB_EXFIL");
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_fc7766f3b79998df, "REV_OB_EXFIL");
  activity_common::function_2dd4f07fa5c3e911("PlayerExitedAwarenessZone", &function_d3834cca095affb3, "REV_OB_EXFIL");
}

function private function_1533c7ebfeac4408() {
  self.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_837a0c8626c9b419();
  self.var_8a5f3e13cb58e019 = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  var_4fe2d491bc9efbff = namespace_f072bc6489450c19::function_ed1dae3a9cce08d2(self.varianttag);

  if(isarray(var_4fe2d491bc9efbff) && var_4fe2d491bc9efbff.size > 0) {
    self notify(#"hash_f543a5d2df692eb9");
    level thread namespace_f072bc6489450c19::function_8c2371421d37415a(var_4fe2d491bc9efbff[0], 100);
  }
}

function private function_3391d24a1603c47d() {
  exfil = self.exfil;

  if(exfil && isarray(exfil.nearbyplayers)) {
    activity_participation::function_fb0ec90aaf6d4c61(self, exfil.nearbyplayers);
  }
}

function private function_15fc7fba715d9f51() {}

function private function_1aaa71dd7e7e1b97() {}

function private function_62d39e9810aad66a(var_8fb6571535ac1544) {
  door = self.exfil;
  open = door.open;
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  var_ad179bc5856f6448 = open.var_4a8c042684991969 ?? 0;
  var_294f7254924f69f0 = self.var_7b65d36071243476 ?? open.var_c4fdb8ce063deb97 ?? 0;
  stepindex = self.stepindex;

  foreach(player in player_list) {
    level musicbank_utility::function_5aca66c390aa347d(player, #"activity_loop");
    player namespace_bb51c84aaaa8188f::function_a21b9cecb6565243();
  }

  rewardamount = namespace_4a69edc3725e741::function_e55fda458ce2c4cc(self);

  if(isDefined(rewardamount)) {
    namespace_9085ae059032a84f::function_37c078e2f8ea7dc(rewardamount, self);
  }

  if(door.var_495a14578a9bb8f3["abandon"] && door.var_e0e1735fb24f7e85) {
    var_43c55aadacc3b027 = door.var_495a14578a9bb8f3["abandon"].var_43c55aadacc3b027;
    timeremaining = (var_43c55aadacc3b027 - gettime()) / 1000;
    namespace_9085ae059032a84f::updatetimer(timeremaining, self);
  }
}

function private function_20ab9a9f35c4aaf2(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    level musicbank_utility::function_4f253fd35ec68cbc(player, #"activity_loop");
    player thread namespace_bb51c84aaaa8188f::function_f38728afc2151f12();
  }
}

function private function_af03327c7a85cd73(player) {
  return !player.var_5cd415442d3a3551;
}

function private function_eb7ea4f9c3e600bc(player) {
  return player.var_5cd415442d3a3551;
}

function private function_fc7766f3b79998df(var_8fb6571535ac1544) {}

function private function_d3834cca095affb3(var_8fb6571535ac1544) {}

function private function_6c6e855b2bd7df12() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  centerpoint = (0, 0, 0);

  if(self.exfil && self.exfil.origin) {
    centerpoint = self.exfil.origin;
  }

  return centerpoint;
}

function private function_3867121d66a72fb8(instance) {}

function private function_f3027df969163df0() {
  if(!isDefined(level.var_917d61e410605e76)) {
    level.var_917d61e410605e76 = [];
  }

  if(!isDefined(level.var_5d369d187ab9ad18)) {
    level.var_5d369d187ab9ad18 = [];
  }

  level.var_8b3626fbdd7f4fd6["difficulty_easy"] = [];
  level.var_8b3626fbdd7f4fd6["difficulty_normal"] = [];
  level.var_8b3626fbdd7f4fd6["difficulty_hard"] = [];
  level.var_8b3626fbdd7f4fd6["difficulty_darkaether"] = [];
  var_f5776f2067167127 = getDvar(@ "hash_81ca96992c7e2ee8", "");
  spawnpoints = utility::getStructArray("ob_exfil_spawnpoint", "targetname");

  foreach(spawnpoint in spawnpoints) {
    if(var_f5776f2067167127 != "" && spawnpoint.script_noteworthy != var_f5776f2067167127) {
      continue;
    }

    if(spawnpoint.script_parameters == "scripted") {
      level.var_5d369d187ab9ad18 = arraycombineunique(level.var_5d369d187ab9ad18, [spawnpoint]);
      continue;
    }

    if(spawnpoint.script_parameters != "disabled" && !arraycontains(level.var_917d61e410605e76, spawnpoint)) {
      var_56af1fc2cd2ca5df = region_difficulty_manager::function_e95a73996d4d3229(spawnpoint.origin);
      spawnpoint.regiondifficulty = var_56af1fc2cd2ca5df;
      spawnpoint.var_cd7af441bddb395e = 0;
      level.var_917d61e410605e76[level.var_917d61e410605e76.size] = spawnpoint;
      level.var_8b3626fbdd7f4fd6[var_56af1fc2cd2ca5df][level.var_8b3626fbdd7f4fd6[var_56af1fc2cd2ca5df].size] = spawnpoint;
    }
  }

  var_ad666df5e18b33ea = ["walkable_vtol_open_doors_navmesh"];

  if(isarray(var_ad666df5e18b33ea)) {
    exfil::function_2880df3073531a72(var_ad666df5e18b33ea);
  }

  level callback::callback(#"hash_5848300c673f351a");
}

function private function_b9fb5260cb1ab094() {
  level endon(#"game_ended");
  level utility::function_61754ffd8e0a4959(level.exfildoors.spawndelay, "ob_exfil_door_force_spawn");
  thread function_363a08bec775bb9b();

  while(level.exfildoors.var_ae6c2f1d694981e5.size + level.var_917d61e410605e76.size > 0) {
    level waittill(#"hash_1f5ae793c9951b6d");
  }

  foreach(player in level.players) {
    if(isalive(player)) {
      player thread function_52e96fadcc0be567(0);
    }
  }
}

function private function_363a08bec775bb9b() {
  level endon(#"game_ended");
  level endon(#"hash_e4d4577c72081791");
  callback::callback(#"hash_9fdadb77c6e149b4");

  foreach(spawnpoint in level.var_917d61e410605e76) {
    level.var_5b1aa9671f69f4e9[spawnpoint.regiondifficulty]++;
    level thread function_548d846a92c6c16f(spawnpoint);
  }

  level thread function_6f4d346bdb858b2f();
  wait 5;

  while(true) {
    foreach(regiondifficulty in ["difficulty_easy", "difficulty_normal", "difficulty_hard", "difficulty_darkaether"]) {
      if(level.var_5b1aa9671f69f4e9[regiondifficulty] > 0) {
        continue;
      }

      bestspawnpoint = undefined;
      var_68fac1da0a78364d = 2147483647;

      foreach(spawnpoint in level.var_8b3626fbdd7f4fd6[regiondifficulty]) {
        var_792e23a4c84ecd0c = spawnpoint.cooldowntime - gettime();

        if(!spawnpoint.var_cd7af441bddb395e && var_792e23a4c84ecd0c < var_68fac1da0a78364d) {
          var_68fac1da0a78364d = var_792e23a4c84ecd0c;
          bestspawnpoint = spawnpoint;
        }
      }

      if(!bestspawnpoint) {
        continue;
      }

      level notify("cancel_cooldown_" + bestspawnpoint.name);
      wait 1;
      level.var_5b1aa9671f69f4e9[bestspawnpoint.regiondifficulty]++;
      level thread function_548d846a92c6c16f(bestspawnpoint);
    }

    wait level.exfildoors.var_16b631fc903a87aa;
  }
}

function private function_6f4d346bdb858b2f() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"hash_1f5ae793c9951b6d", respawnlocation);
    level thread function_e8c3f1b4722f2e80(respawnlocation);
  }
}

function private function_f4456a325992bb4a() {
  foreach(var_f79e356c67a435ea in level.exfildoors.var_ae6c2f1d694981e5) {
    if(var_f79e356c67a435ea.var_76b8c083275af62d == self.var_76b8c083275af62d) {
      return false;
    }
  }

  return true;
}

function private function_f16810cd3305a90a() {
  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();

  if(getdvarint(@ "hash_98a4f1ec62f2a86", var_bee88dc45b24de19.var_61d9ab50e6c0bfbf ?? 0)) {
    return function_db1bae95882b9509();
  }

  switch (level.exfildoors.spawnlogic) {
    case #"spawnfilter":
      location = function_f5ad4cfd4f9e1ab3();
      break;
    case #"random":
      location = function_db1bae95882b9509();
      break;
    case #"hash_b2dae834967c4612":
      location = function_a1d1fa998d75b529();
      break;
    case #"nearest":
      location = function_f20a3e246a0dc3a4();
      break;
    case #"hash_82787427bc1800c3":
      location = function_d56ad752a55da575();
      break;
    case #"hash_7a60554a0419cfc4":
      location = function_c77af03178f373f9();
      break;
    default:
      location = function_f5ad4cfd4f9e1ab3();
      break;
  }

  return location;
}

function private function_b6f6211a0eb4a07f(player) {
  if(!isDefined(self.doorent)) {
    return;
  }

  if(!self.doorent function_6d244195f4353fab(player)) {
    return 0;
  }

  door = self.doorent;
  door.var_138039945185d341 = [];
  door setscriptablepartstate(#"interact", #"unusable");
  self notify(#"hash_fda985d5cd0080a7");
  squad = teams::function_72b89edf6b47c40a(player);

  if(squad.players) {
    foreach(squadmember in squad.players) {
      if(!isPlayer(squadmember)) {
        continue;
      }

      door.var_138039945185d341[squadmember.guid] = squadmember.guid;
      squadmember thread function_dcc05ab887f29834("exfil_no_weapon_fire");
    }
  }
}

function private function_dcc05ab887f29834(flag) {
  self notify(#"hash_963d69c30e263cfe");
  self endon(#"hash_963d69c30e263cfe");
  self endon(#"disconnect");
  utility::ent_flag_set(flag);

  while(true) {
    self waittill(#"weapon_fired", weapon);

    if(weapon.type && (weapon.type == "locationselect" || weapon.type == "equipdeploy")) {
      continue;
    }

    break;
  }

  utility::ent_flag_clear(flag, 1);
}

function private function_d5e6eecf06944c30(player) {
  if(!isDefined(self.doorent)) {
    return;
  }

  door = self.doorent;

  if(door.state == "escape") {
    door function_e1f2c5f68a941ba9(player);
  }

  self notify(#"hash_9c5a1e31eba92118");
}

function function_be76c213a346fa5f(state) {
  level endon(#"game_ended");
  door = self;
  door.nextstate = state;
  door notify(#"state_changed");
}

function private function_ad9ab626849ddb8c(state) {
  level endon(#"game_ended");
  door = self;
  door.previousstate = door.state;
  door.state = state;
  door notify(#"state_changed");

  if(isarray(door.var_2b04f42f93823c0c)) {
    for(i = door.var_2b04f42f93823c0c.size - 1; i >= 0; i--) {
      door[[door.var_2b04f42f93823c0c[i]]]();
    }

    door.var_2b04f42f93823c0c = [];
  }

  door notify(door.state);

  switch (state) {
    case #"hash_3a820ea654c6bde4":
      break;
    case #"hash_8cdeb1780071702":
      door function_b2c1daa259240f7b();
      break;
    case #"hash_33ced97798fe3cc5":
      door function_ca62712349336731();
      break;
    case #"hash_ffbe1bfa2e9bc347":
      door function_dd101fa52c5d09b3();
      break;
    case #"hash_21c69ec47c409a66":
      door function_93dec806a61df830();
      break;
    case #"hash_f0e5a0c514491f25":
      door function_ae42eb835f799e63();
      break;
    default:
      door.nextstate = "closed";
      return;
  }
}

function function_548d846a92c6c16f(location, var_43ad9fbc68124926, spawndata) {
  level endon(#"game_ended");
  exfildoors = level.exfildoors;

  if(!isDefined(spawndata)) {
    spawndata = {};
  }

  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();
  var_37c607c662309ecd = var_bee88dc45b24de19.var_faaeed3d4a7670a5 ?? {};
  var_953978ef0f995f86 = var_43ad9fbc68124926 ?? location.type ?? exfildoors.var_2c026573a4378ad5 ?? "default";
  var_c5cfad0e8ab54a7 = exfildoors.var_588360aef4ac3288[var_953978ef0f995f86];
  var_ead2956c8e9c5329 = var_c5cfad0e8ab54a7.activityvariant ?? "OB_EXFIL_CLEAR";
  activity_instance = activity_instance_common::createactivityinstance("REV_OB_EXFIL", var_ead2956c8e9c5329, location.origin);
  activity_instance.stepindex = 0;

  if(!activity_instance) {
    level.var_5b1aa9671f69f4e9[location.regiondifficulty]--;
    return;
  }

  level spatial_zone_container::function_847140d2863dfbf8(activity_instance, "OB_Spacer_Spatial_Zone", location.origin, 100, 1);
  var_ac3df33fdf29bc45 = namespace_f072bc6489450c19::function_8500471444e81d43(activity_instance, []);

  if(!var_ac3df33fdf29bc45) {
    activity_instance function_2e9b2ee3d0fa6ab3();
    level.var_5b1aa9671f69f4e9[location.regiondifficulty]--;
    return;
  }

  exfildoors.var_331d2015f72be573++;
  location.var_cd7af441bddb395e = 1;
  spawnlocation = location.origin;
  var_26364526ada33046 = var_c5cfad0e8ab54a7.var_953978ef0f995f86 == #"hash_c401715f6e7df32f";

  if(getdvarint(@ "hash_d5225a741be1e348", 1)) {
    var_42592891171d932e = getdvarint(@ "hash_db604cc1c55621d2", var_26364526ada33046 ? 0 : 50);
    spawnlocation = getgroundposition(spawnlocation, 5) + (0, 0, var_42592891171d932e);
  }

  function_1c4c7ef874191be2("exfil_portal" + location.origin, spawnlocation, 3000, 1);
  var_c5d6500f9b63bb43 = level.exfildoors.var_73c3b32a2275c1b2;
  door = spawnscriptable(var_c5d6500f9b63bb43, spawnlocation, location.angles);
  activity_instance.exfil = door;
  door.active = spawnStruct();
  door.open = spawnStruct();
  door.Escape = spawnStruct();
  active = door.active;
  open = door.open;
  Escape = door.Escape;
  door.var_953978ef0f995f86 = var_c5cfad0e8ab54a7.var_953978ef0f995f86 ?? #"hash_c401715f6e7df32f";
  active.type = var_c5cfad0e8ab54a7.var_5e579d882f0586a1 ?? "active_default";
  open.type = var_c5cfad0e8ab54a7.var_5e3ad7ed6e588ddb ?? "open_default";
  Escape.type = var_c5cfad0e8ab54a7.var_6cd96b20b8930dae ?? "escape_default";
  door.var_bbea3f1552a77f9 = level.exfildoors.var_a42f7557ecd5bf2d;
  door.var_c2581f8e7f0a1df2 = -1;
  door.state = "dormant_state";
  door.var_81eb8427a16f22c = var_c5cfad0e8ab54a7.var_81eb8427a16f22c;
  door.difficulty = var_c5cfad0e8ab54a7.var_8c5c97225929b36b ?? region_difficulty_manager::function_e95a73996d4d3229(door.origin);
  door.var_76b8c083275af62d = var_c5cfad0e8ab54a7.var_50d7fb2d3a5fad4 ?? region_difficulty_manager::function_47a7775777a42d1b(door.origin);
  door.location = location;
  door.var_4e6a7b032853bbbd = var_c5cfad0e8ab54a7.var_4e6a7b032853bbbd;
  door.selectedplayers = spawndata.selectedplayers;
  door.activity_instance = activity_instance;

  if(var_26364526ada33046) {
    door.var_5c988f7574cf183b = var_c5cfad0e8ab54a7.var_5c988f7574cf183b ?? 45;
  }

  if(door.difficulty != location.regiondifficulty) {
    level.var_5b1aa9671f69f4e9[location.regiondifficulty]--;
    level.var_5b1aa9671f69f4e9[door.difficulty]++;
  }

  door.nearbyradius = var_37c607c662309ecd.nearbyradius ?? 2500;
  door.notifyradius = var_37c607c662309ecd.notifyradius ?? 3000;
  door.var_a716abfaa090cb99 = var_37c607c662309ecd.var_a716abfaa090cb99 ?? 1500;
  door.var_b4b3f1f4bbab5553 = var_37c607c662309ecd.var_b4b3f1f4bbab5553 ?? 850;
  door.var_e25843312071cca9 = var_37c607c662309ecd.var_e25843312071cca9 ?? 1000;
  door.var_9396af4d3bf7b824 = var_37c607c662309ecd.var_9396af4d3bf7b824 ?? 200;
  door.abandonradius = getdvarint(@ "hash_f691d8b3dad6961b", var_37c607c662309ecd.abandonradius ?? 1200);
  door.var_6e7f37dd673e6693 = getdvarint(@ "hash_d7da9bfd259ba994", var_37c607c662309ecd.var_6e7f37dd673e6693);
  door.var_e0e1735fb24f7e85 = getdvarint(@ "hash_bf305abb8be9f09f", var_37c607c662309ecd.var_e0e1735fb24f7e85 ?? 300);
  door.var_26a4f0bfbd871eb4 = getdvarint(@ "hash_5176530c889624b9", var_c5cfad0e8ab54a7.var_26a4f0bfbd871eb4 ?? var_37c607c662309ecd.var_26a4f0bfbd871eb4 ?? 1);
  door.var_c990964cb2f53594 = getdvarint(@ "hash_aeb42feded0919bd", var_c5cfad0e8ab54a7.var_c990964cb2f53594 ?? 0);
  open.var_db02a5be0ddeb74a = var_c5cfad0e8ab54a7.var_6593c4731fbef776;
  open.var_91250b5093a4be6 = var_c5cfad0e8ab54a7.var_91250b5093a4be6;
  open.var_516d2a9a33959f9f = var_c5cfad0e8ab54a7.var_516d2a9a33959f9f;
  Escape.timetowait = getdvarint(@ "hash_4e9e6b7098406cb7", var_37c607c662309ecd.timetowait ?? (var_26364526ada33046 ? 45 : 20));
  Escape.var_735c179f1fa90996 = getdvarint(@ "hash_5dae6d00533ffda6", var_26364526ada33046 ? 10 : 10);
  Escape.var_2687aca5dc3c5f0e = getdvarint(@ "hash_d25d8861bebdf7db", var_26364526ada33046 ? 5 : 10);
  Escape.timetoland = 15;
  Escape.var_44fb208ffe048e9a = var_c5cfad0e8ab54a7.var_44fb208ffe048e9a;
  Escape.var_e2b81afb1f04c568 = var_c5cfad0e8ab54a7.var_e2b81afb1f04c568;
  Escape.var_4eea5dd195b08709 = var_c5cfad0e8ab54a7.var_4eea5dd195b08709;
  door.var_d6960a7ffeb57bb = var_c5cfad0e8ab54a7.var_d6960a7ffeb57bb;
  door.var_633b95f115bcc581 = {};

  if(var_26364526ada33046) {
    var_633b95f115bcc581 = door.var_633b95f115bcc581;
    var_633b95f115bcc581.abandoned = var_37c607c662309ecd.var_acb43f15ce63d016;
    var_633b95f115bcc581.var_f2d6f99968e35c7d = var_37c607c662309ecd.var_b3a6a42510d738f;
    var_633b95f115bcc581.cancelled = var_37c607c662309ecd.var_8f4f03b1efc3fa5b;
    var_633b95f115bcc581.var_b7225304fa803da3 = var_37c607c662309ecd.var_b54f263c0bc71e39;
    var_633b95f115bcc581.var_6797207082231d31 = var_37c607c662309ecd.var_ae7cb49e820c2723;
    var_633b95f115bcc581.var_3a9ae7a2fb4ec01f = var_37c607c662309ecd.var_be3095bc4444b815;
    var_633b95f115bcc581.leaving = var_37c607c662309ecd.var_5b5a685171525d22;
    var_633b95f115bcc581.success = var_37c607c662309ecd.var_3f2950c814fd814b;
    var_633b95f115bcc581.var_a60f5f195ec135cb = var_37c607c662309ecd.var_1d45c34b07490cd1;
  }

  door.var_2b04f42f93823c0c = [];
  door.var_9c1964c340deb16 = [];
  door.var_99be1c0cdb453bf6 = [];
  door thread function_e47e1d3e2c878d5();

  if(exfildoors.var_484e9a9b86c64967) {
    door.var_2eb52ea1bb4ab171 = spawn("trigger_radius", door.origin + (0, 0, -5000), 0, exfildoors.var_484e9a9b86c64967, 10000);
    thread trigger::makeenterexittrigger(door.var_2eb52ea1bb4ab171, &function_2937e4590f303c3f, &function_15074e0577870941, undefined, undefined, &function_3558142dc320f639);
  }

  if(!var_26364526ada33046) {
    door.objid = location objidpoolmanager::createobjective(self.var_545afc9b3f57f251 ?? level.exfildoors.var_545afc9b3f57f251, undefined, 0, 0, 0, level.exfildoors.iconsize);
    objidpoolmanager::update_objective_position(door.objid, spawnlocation + (0, 0, 150));
    objidpoolmanager::objective_showdistance(door.objid, 1);
    objidpoolmanager::objective_show_progress(door.objid, 0);
    objidpoolmanager::objective_playermask_showtoall(door.objid);
    objidpoolmanager::function_de3fb937d4f45f38(door.objid, 1000, 2000);
    function_24edb8a97f6832f0(door.objid, 1);
    function_d1fb910ef06fd658(door.objid, 1000, 2000);
  }

  level.exfildoors.var_ae6c2f1d694981e5[level.exfildoors.var_ae6c2f1d694981e5.size] = door;
  door.nextstate = "ready_state";

  while(door.state != "closed") {
    door function_ad9ab626849ddb8c(door.nextstate);
  }
}

function private plotcircle(center_origin, radius, step_size) {
  centerx = center_origin[0];
  centery = center_origin[1];
  var_d8eed65f30793a64 = [];
  points = ceil(6.28318 * radius / step_size);
  step_size = 6.28318 / points;
  theta = 0;

  while(theta < 6.28318) {
    radians = theta * 57.2958;
    x = round(centerx + radius * cos(radians));
    y = round(centery + radius * sin(radians));
    z = center_origin[2];
    origin = (x, y, z);
    start_pos = origin + (0, 0, 1024);
    end_pos = origin - (0, 0, 1024);
    contents = trace::create_world_contents();
    var_a160585152930589 = trace::sphere_trace(start_pos, end_pos, 5, undefined, contents);

    if(var_a160585152930589 && var_a160585152930589["hittype"] != "hittype_none") {
      end_pos = var_a160585152930589["position"];
    }

    var_d8eed65f30793a64[var_d8eed65f30793a64.size] = end_pos;
    theta += step_size;
  }

  return var_d8eed65f30793a64;
}

function function_a017d1ec37595fa(chevron_type, circle_origin, radius, step_size, var_ef43d1064d479fdd = 0) {
  var_d8eed65f30793a64 = plotcircle(circle_origin, radius, step_size);
  player = level.players[0];
  clientid = player getentitynumber();
  payload = [#"teamselect", clientid];
  chevrons = [];

  for(i = 0; i < var_d8eed65f30793a64.size; i++) {
    direction = undefined;

    if(var_ef43d1064d479fdd) {
      direction = circle_origin - var_d8eed65f30793a64[i];
    } else {
      direction = var_d8eed65f30793a64[i] - circle_origin;
    }

    angles = vectortoangles(direction);

    if(!var_d8eed65f30793a64[i]) {
      continue;
    }

    chevron = spawnscriptable(chevron_type, var_d8eed65f30793a64[i], angles, undefined, payload);
    chevron setscriptablepartstate("chevron", "idle");
    chevrons[chevrons.size] = chevron;
  }

  return chevrons;
}

function private function_5c032763e371ab3d(chevron_array) {
  foreach(chevron in chevron_array) {
    chevron freescriptable();
  }

  chevron_array = [];
  return chevron_array;
}

function private function_c2ce1e3a80374257() {
  door = self;

  if(isDefined(door.active.trigger)) {
    return;
  }

  groundposition = getgroundposition(door.origin, 5);
  door.active.trigger = spawn("trigger_radius", groundposition, 0, door.active.var_b11d66e729d69851, 512);
}

function private function_9314d6b5929c8613(var_b1fe63a7137808c8, transitiontime = level.exfildoors.activationdelay / 6, var_825fcb57b531e923 = 1) {
  var_9bb96be513470a1 = level.exfildoors.var_9bb96be513470a1;
  var_5f96ba8023b274e5 = !var_825fcb57b531e923 || transitiontime <= var_9bb96be513470a1;

  if(!var_5f96ba8023b274e5) {
    self setscriptablepartstate(#"portal_pending", getxhash("portal_stage_0" + var_b1fe63a7137808c8));
    wait var_9bb96be513470a1;
    transitiontime -= var_9bb96be513470a1;
  }

  self setscriptablepartstate(#"portal", getxhash("portal_stage_0" + var_b1fe63a7137808c8));
  wait transitiontime;
}

function private function_d0176888ed4b9106(targetstate, var_f5598f23e8e55125, var_4c3803c59c1cb3d0) {
  for(nextstate = self.var_c2581f8e7f0a1df2 + 1; nextstate < targetstate; nextstate++) {
    self.var_c2581f8e7f0a1df2 = nextstate;
    var_5bf4181502fba917 = self.var_c2581f8e7f0a1df2 == 5;
    var_643d022103a506dc = !var_5bf4181502fba917 && var_f5598f23e8e55125 || var_5bf4181502fba917 && var_4c3803c59c1cb3d0;
    transitiontime = var_643d022103a506dc ? 3.5 : 1;
    function_9314d6b5929c8613(self.var_c2581f8e7f0a1df2 + 1, transitiontime);
  }
}

function private function_9ae78bd779e6c9a() {
  if(level.exfildoors.unlimitedescapes) {
    objidpoolmanager::objective_set_show_progress(self.objid, 0);
    return;
  }

  objidpoolmanager::function_8d977e4ba8dd01dc(self.objid, self.var_bbea3f1552a77f9, level.exfildoors.var_a42f7557ecd5bf2d);

  if(self.var_bbea3f1552a77f9 > 1) {
    return;
  }

  if(self.var_bbea3f1552a77f9 == 1) {
    hud_util::showsplashtoall("ob_door_final_escape", self.var_bbea3f1552a77f9);
    return;
  }
}

function private function_b2c1daa259240f7b() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"state_changed");
  function_ebbbac3451f81652();
  self.nextstate = "active_state";
}

function private function_ebbbac3451f81652() {
  if(function_26364526ada33046()) {
    self setscriptablepartstate(#"ob_exfil_icon", #"ready");
    return;
  }

  self setscriptablepartstate(#"portal", #"portal_stage_01");
  self setscriptablepartstate(#"beam", #"unusable");
  self setscriptablepartstate(#"pulse", #"off");
  objidpoolmanager::update_objective_icon(self.objid, self.var_545afc9b3f57f251 ?? level.exfildoors.var_545afc9b3f57f251);
  objidpoolmanager::update_objective_setbackground(self.objid, 14);
  objidpoolmanager::update_objective_setneutrallabel(self.objid, self.var_575b008daf162253 ?? level.exfildoors.var_575b008daf162253);
  objidpoolmanager::function_b525bee82d7796da(self.objid, self.var_575b008daf162253 ?? level.exfildoors.var_575b008daf162253);
  objidpoolmanager::update_objective_state(self.objid, "current");
  wait level.exfildoors.var_9bb96be513470a1;
}

function private function_26364526ada33046() {
  return self.var_953978ef0f995f86 == #"hash_c401715f6e7df32f";
}

function private function_7b5528a9bc0462ea(type) {
  self.doortype = type;
}

function private function_ca62712349336731() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"state_changed");
  door = self;
  active = door.active;

  if(door.var_4e6a7b032853bbbd) {
    var_9aa62c506b7ba974 = door function_c29ab91f732e0767();

    foreach(player in level.players) {
      var_9aa62c506b7ba974 disablescriptablepartplayeruse(#"interact", player);
    }

    foreach(player in door.selectedplayers) {
      var_9aa62c506b7ba974 enablescriptablepartplayeruse(#"interact", player);
    }
  }

  door function_2723f82176647bac();
  door function_6ebb3f12c8f1ea04("set_to_active", active.type);
  door.nextstate = "open_state";
}

function private function_2723f82176647bac() {
  door = self;

  if(door function_26364526ada33046()) {
    door setscriptablepartstate(#"ob_exfil_icon", #"active");
    return;
  }

  objidpoolmanager::update_objective_icon(door.objid, level.exfildoors.closedicon);
}

function private function_dd101fa52c5d09b3() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"state_changed");
  door = self;
  open = door.open;
  callback::callback(#"hash_ae22f63253ed7cfd");
  open.starttime = gettime();

  if(!open.var_516d2a9a33959f9f) {
    door function_db71d891711643fa();
  }

  var_1cc7d16b07c9c2b9 = door.var_6e7f37dd673e6693 || door.var_e0e1735fb24f7e85;

  if(var_1cc7d16b07c9c2b9) {
    door childthread function_30a4c76dc77cd458();
  }

  if(open.var_db02a5be0ddeb74a) {
    door.difficulty = region_difficulty_manager::function_e95a73996d4d3229(door.origin);
  }

  door function_6ebb3f12c8f1ea04("set_to_open", open.type);
  door.nextstate = "escape";
}

function private function_db71d891711643fa() {
  door = self;

  if(door.var_26a4f0bfbd871eb4) {
    door game_utility::questcircle_create("ExfilDoor_Ob", door.origin, door.var_e25843312071cca9);
    door game_utility::questcircle_showtoall();
  }

  if(door function_26364526ada33046()) {
    vspeed = 35;
    var_cbbd9c332d27c1d3 = door.var_5c988f7574cf183b;
    var_aa8e512f7d86e59c = utility::mph_to_ips(vspeed);
    spawndistance = var_cbbd9c332d27c1d3 * var_aa8e512f7d86e59c;
    var_4a1e4cdbe9485a48 = level.mapcenter - door.origin;
    var_4a1e4cdbe9485a48 = vectorNormalize((var_4a1e4cdbe9485a48[0], var_4a1e4cdbe9485a48[1], 0));
    spawnlocation = door.origin + var_4a1e4cdbe9485a48 * spawndistance;
    spawnlocation = function_be4318402c9c1594(spawnlocation) + (0, 0, 8000);
    spawnangle = (0, 0, 0);
    door.var_ac36fadb480eab6f = function_17fa59bd27909396(spawnlocation, spawnangle);
    door setscriptablepartstate(#"ob_exfil_icon", #"open");
    door setscriptablepartstate(#"ob_exfil_smoke", #"active");
    door thread function_75928ee6f4d0de21();

    if(door.var_81eb8427a16f22c) {
      function_ef385881e5580ce9(door.origin, door.notifyradius, "karm_wcshutdown_vtol_inbound");
    }

    wait 1;
    return;
  }

  objidpoolmanager::update_objective_icon(door.objid, level.exfildoors.var_3915101deef0430b);
}

function private function_30a4c76dc77cd458() {
  door = self;
  open = door.open;
  var_9f49f6fb927229e4 = level.var_aa651267740d4cb1;
  var_1f2881c9921e7e7e = {};
  var_1f2881c9921e7e7e.radiussq = squared(door.abandonradius);
  var_1f2881c9921e7e7e.var_43c55aadacc3b027 = var_9f49f6fb927229e4 ?? 2147483647;

  if(door.var_6e7f37dd673e6693) {
    var_1f2881c9921e7e7e.var_b4a9569d606f8c3c = "players_left_abandon";
    var_1f2881c9921e7e7e.var_b40172fa53d106e6 = "left_abandon";
    var_1f2881c9921e7e7e.var_cdf43733428b75cc = "players_abandoning_exfil";
    door callback::add(var_1f2881c9921e7e7e.var_b4a9569d606f8c3c, &function_9bca046cc983f606);
  }

  if(door.var_e0e1735fb24f7e85) {
    var_43c55aadacc3b027 = door.var_e0e1735fb24f7e85 * 1000 + (open.starttime ?? 2147483647);
    var_1f2881c9921e7e7e.var_43c55aadacc3b027 = minint(var_1f2881c9921e7e7e.var_43c55aadacc3b027, var_43c55aadacc3b027);
  }

  door.var_495a14578a9bb8f3["abandon"] = var_1f2881c9921e7e7e;
  door.var_2b04f42f93823c0c[door.var_2b04f42f93823c0c.size] = &function_4eddb61c624dc5a4;

  while(true) {
    var_43c55aadacc3b027 = var_1f2881c9921e7e7e.var_43c55aadacc3b027;

    if(var_1f2881c9921e7e7e.var_ebb19653de245a7f && door.var_6e7f37dd673e6693) {
      var_baa430a78832f055 = door.var_6e7f37dd673e6693 * 1000 + var_1f2881c9921e7e7e.var_ebb19653de245a7f;
      var_43c55aadacc3b027 = minint(var_43c55aadacc3b027, var_baa430a78832f055);
    }

    var_9d7460efa597f69a = var_43c55aadacc3b027 - gettime();

    if(var_9d7460efa597f69a < 0) {
      break;
    }

    if(var_1f2881c9921e7e7e.var_cdf43733428b75cc) {
      door utility::waittill_notify_or_timeout(var_1f2881c9921e7e7e.var_cdf43733428b75cc, var_9d7460efa597f69a / 1000);
    } else {
      wait var_9d7460efa597f69a / 1000;
    }

    waitframe();
  }

  switch (level.gametypebundle.exfildoors.abandonedlogic) {
    case #"reset":
      foreach(func in door.var_99be1c0cdb453bf6) {
        door[[func]]();
      }

      door.var_99be1c0cdb453bf6 = [];
      door.var_c2581f8e7f0a1df2 = -1;
      door function_be76c213a346fa5f("ready_state");
      break;
    default:
      assertmsg("<dev string:x7b>");
    case #"close":
      door.abandoned = 1;
      door function_be76c213a346fa5f("closed");
      break;
  }

  callback::callback(#"hash_4b8b8158c6a2a94b");
}

function private function_9bca046cc983f606(params) {
  if(!params.isempty) {
    if(self.var_633b95f115bcc581.leaving) {
      foreach(player in params.playersleft) {
        player thread hud_message::showsplash(self.var_633b95f115bcc581.leaving);
      }
    }

    return;
  }

  function_7786b5b197d1bda2(self.notifyradius, self.var_633b95f115bcc581.var_f2d6f99968e35c7d);
}

function private function_4eddb61c624dc5a4() {
  door = self;
  var_1f2881c9921e7e7e = door.var_495a14578a9bb8f3["abandon"];

  if(!var_1f2881c9921e7e7e) {
    return;
  }

  if(var_1f2881c9921e7e7e.var_b4a9569d606f8c3c) {
    door callback::remove(var_1f2881c9921e7e7e.var_b4a9569d606f8c3c, &function_9bca046cc983f606);
  }

  door.var_495a14578a9bb8f3["abandon"] = undefined;
}

function private function_93dec806a61df830() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"state_changed");
  door = self;
  Escape = door.Escape;
  self.var_2b04f42f93823c0c[self.var_2b04f42f93823c0c.size] = &function_e1b6bbb1dd92a3a4;

  if(Escape.var_44fb208ffe048e9a) {
    remainingtime = function_cc2d2ca482a35362();
    timetowait = remainingtime - Escape.var_44fb208ffe048e9a;
    wait timetowait;
  }

  door function_7af7db5d73e7b4ed();

  if(door.activity_instance) {
    door.activity_instance.stepindex = 1;
    namespace_9085ae059032a84f::function_a0a94881bc380bbf(door.activity_instance.stepindex, door.activity_instance);
  }

  remainingtime = function_cc2d2ca482a35362();
  var_1a4b30dd5baeb485 = max(remainingtime - Escape.var_735c179f1fa90996, 0);

  if(!Escape.var_44fb208ffe048e9a && Escape.timetowait) {
    var_1a4b30dd5baeb485 = min(Escape.timetowait, var_1a4b30dd5baeb485);
  }

  Escape.var_126cb2c6ab482f4e = var_1a4b30dd5baeb485 * 1000 + gettime();

  if(Escape.var_e2b81afb1f04c568) {
    door function_731131c319a5b0ac();
  }

  door function_6ebb3f12c8f1ea04("set_to_escape", Escape.type);
  door.nextstate = "closed";
}

function private function_7af7db5d73e7b4ed() {
  door = self;

  if(door.var_26a4f0bfbd871eb4) {
    game_utility::questcircle_delete();
  }

  if(door function_26364526ada33046()) {
    if(isDefined(door.var_ac36fadb480eab6f) && !door.var_ac36fadb480eab6f.arrived) {
      door.var_ac36fadb480eab6f waittill(#"hash_ffe5f1f7b574f79");
    }

    if(door.var_81eb8427a16f22c) {
      function_ef385881e5580ce9(door.origin, door.notifyradius, "karm_wcshutdown_vtol_touchdown");
    }

    door setscriptablepartstate(#"ob_exfil_icon", #"escape");
    door setscriptablepartstate(#"ob_exfil_smoke", #"escape");
    door function_931ccc9722ea96fa();
    return;
  }

  door setscriptablepartstate(#"pulse", #"escape");
  door childthread function_d0176888ed4b9106(6, 1, 1);
  objidpoolmanager::update_objective_icon(door.objid, level.exfildoors.escapeicon);

  if(!level.exfildoors.unlimitedescapes) {
    objidpoolmanager::function_8d977e4ba8dd01dc(door.objid, door.var_bbea3f1552a77f9, level.exfildoors.var_a42f7557ecd5bf2d);
    function_7786b5b197d1bda2(door.notifyradius, "ob_escape_portal_ready", door.var_bbea3f1552a77f9);
  } else {
    objidpoolmanager::objective_set_show_progress(door.objid, 0);
    function_7786b5b197d1bda2(door.notifyradius, "ob_splash_escape_portal_unlimited_ready");
  }

  objidpoolmanager::update_objective_setneutrallabel(door.objid, level.exfildoors.var_9bb0578b1505b90e);
  objidpoolmanager::function_b525bee82d7796da(door.objid, level.exfildoors.var_9bb0578b1505b90e);
}

function private function_731131c319a5b0ac() {
  door = self;

  if(getdvarint(@ "hash_2074fef149e02df3", 1) == 0) {
    return;
  }

  door callback::add("players_joined_escape", &function_bdd996dcad11441d);
  door function_bdd996dcad11441d({
    #var_969db1212237ded0: 0, #var_f6ce47423f26157d: door.nearbyplayers
  });
}

function private function_e1b6bbb1dd92a3a4() {
  callback::remove("players_joined_escape", &function_bdd996dcad11441d);
}

function private function_d5dbafdf7f9a1c42() {
  door = self;
  Escape = door.Escape;
  waitframe();
  var_1a4b30dd5baeb485 = (Escape.var_126cb2c6ab482f4e - gettime()) / 1000;

  if(var_1a4b30dd5baeb485 > 0) {
    wait var_1a4b30dd5baeb485;
  }

  door notify(#"hash_e218144a2958d0f9");
}

function function_ae42eb835f799e63() {
  level endon(#"game_ended");
  door = self;
  assert(arraycontains(level.exfildoors.var_ae6c2f1d694981e5, door));
  level.exfildoors.var_331d2015f72be573--;
  level.exfildoors.var_ae6c2f1d694981e5 = arrayremove(level.exfildoors.var_ae6c2f1d694981e5, door);
  door.location.var_cd7af441bddb395e = 0;
  door function_ee3b7b5a2951daca();
  wait 1;

  if(door.active && door.active.zone && door.active.zone.objidnum) {
    objidpoolmanager::returnobjectiveid(door.active.zone.objidnum);
  }

  objidpoolmanager::returnobjectiveid(door.objid);
  function_71799ce2c69ce5a9("exfil_portal" + door.location.origin);
  door function_ce5a413e9be3c312();

  if(isarray(door.var_9c1964c340deb16)) {
    for(i = door.var_9c1964c340deb16.size - 1; i >= 0; i--) {
      door[[door.var_9c1964c340deb16[i]]]();
    }

    door.var_9c1964c340deb16 = [];
  }

  if(door.var_ac36fadb480eab6f) {
    door.var_ac36fadb480eab6f waittill(#"death");

    while(isDefined(door.var_ac36fadb480eab6f)) {
      waitframe();
    }
  }

  door notify(#"death");
  waitframe();
  level.var_5b1aa9671f69f4e9[door.difficulty]--;

  if(door.var_2eb52ea1bb4ab171) {
    trigger::function_29686027a52afd93(door.var_2eb52ea1bb4ab171, 1);
    door.var_2eb52ea1bb4ab171 delete();
  }

  respawnlocation = door.location;

  if(door isscriptableinstance()) {
    door freescriptable();
  } else {
    door delete();
  }

  level notify(#"hash_1f5ae793c9951b6d", respawnlocation);
}

function private function_e8c3f1b4722f2e80(respawnlocation) {
  level endon(#"game_ended");
  level endon("cancel_cooldown_" + respawnlocation.name);
  respawnlocation.cooldowntime = gettime() + level.exfildoors.cooldowntime * 1000;
  wait level.exfildoors.cooldowntime;
  level.var_5b1aa9671f69f4e9[respawnlocation.regiondifficulty]++;
  level thread function_548d846a92c6c16f(respawnlocation);
}

function private function_fb0f4690e7404478(params) {
  level.exfildoors.cooldowntime = int(level.exfildoors.cooldowntime * level.exfildoors.var_d4f7a382f8d02a28);
}

function private function_ee3b7b5a2951daca() {
  door = self;
  var_26364526ada33046 = door function_26364526ada33046();

  if(door.var_26a4f0bfbd871eb4) {
    game_utility::questcircle_delete();
  }

  if(var_26364526ada33046 && door.var_ac36fadb480eab6f) {
    door.abandoned = !door.var_ac36fadb480eab6f.var_483bccf32e1bde08;
  }

  if(door.abandoned) {
    function_7786b5b197d1bda2(door.notifyradius, door.var_633b95f115bcc581.abandoned);

    if(var_26364526ada33046 && door.var_81eb8427a16f22c) {
      function_ef385881e5580ce9(door.origin, door.notifyradius, "karm_wcshutdown_vtol_cancel");
    }
  } else {
    function_7786b5b197d1bda2(door.notifyradius, door.var_633b95f115bcc581.closed);
  }

  if(var_26364526ada33046) {
    vtol = door.var_ac36fadb480eab6f;
    door setscriptablepartstate(#"ob_exfil_smoke", #"off");

    if(vtol) {
      if(vtol.var_4be12b2a01c4eefe) {
        door function_3e2eda1dc6c29681();
      }

      if(!door.abandoned && !vtol.var_841ac822880e1d5a) {
        vtol function_a6f1528fa9ee3b98("karm_wcshutdown_vtol_success");
      }

      if(door.abandoned || !vtol.var_841ac822880e1d5a) {
        door setscriptablepartstate(#"ob_exfil_icon", #"close");
        door thread function_cbfcc1fd7d9ea20a();
      }
    }

    return;
  }

  objidpoolmanager::update_objective_icon(door.objid, self.var_545afc9b3f57f251 ?? level.exfildoors.var_545afc9b3f57f251);
  door setscriptablepartstate(#"beam", #"off");
  door setscriptablepartstate(#"pulse", #"off");
  door function_9314d6b5929c8613(1, 3.5);
  door setscriptablepartstate(#"portal", #"off");
  door setscriptablepartstate(#"portal_pending", #"off");
}

function private function_cc2d2ca482a35362() {
  remainingtime = (level.var_aa651267740d4cb1 - gettime()) / 1000;
  return remainingtime;
}

function private function_52f557d15f30d392() {
  if(isDefined(self.open.trigger)) {
    return;
  }

  var_2227bc443b11ead7 = getEntArray("exfil_door_trigger", #targetname);

  foreach(trigger in var_2227bc443b11ead7) {
    if(self.location.origin == trigger.origin) {
      self.open.trigger = trigger;
      return;
    }
  }

  groundposition = getgroundposition(self.location.origin, 5);
  self.open.trigger = spawn("trigger_radius", groundposition, 0, 512, 512);
}

function private function_df976ae1237ce2a8(minrange, maxrange) {
  angle = randomfloat(360);
  dist = randomfloatrange(minrange, maxrange);
  x = cos(angle) * dist;
  y = sin(angle) * dist;
  return (x, y, 0);
}

function private function_69ba9ba4b41ca8ee(available, maxburst) {
  if(available < 2) {
    return maxint(0, available);
  }

  return randomint(minint(available, maxburst) - 1) + 1;
}

function private function_ce5a413e9be3c312() {
  foreach(ai in self.open.var_dc08df232038fad2) {
    if(isalive(ai)) {
      ai.var_a13bed1ac47e1b2c = 1;
      ai.var_8b7eef0172518298 = undefined;
      ai.forceannihilate = 1;
      ai kill();
    }
  }
}

function private function_442305994dfe883d(innerradius, outerradius, maxcount, var_dc4f96013b8fc2b5, var_2a5fa9b2868542da) {
  level endon(#"game_ended");
  self endon(#"death");

  if(isDefined(var_2a5fa9b2868542da)) {
    self endon(var_2a5fa9b2868542da);
  }

  door = self;
  open = door.open;

  if(!isDefined(open.var_dc08df232038fad2)) {
    open.var_dc08df232038fad2 = [];
  }

  spawncount = 0;
  player = level.players[0];
  team = "team_hundred_ninety";

  if(!isDefined(innerradius)) {
    innerradius = 1;
  }

  if(!isDefined(outerradius)) {
    outerradius = 1000;
  }

  if(!isDefined(maxcount)) {
    maxcount = 10;
  }

  aitype = var_dc4f96013b8fc2b5 ?? "sat_spawner_zombie_base_ob";

  while(true) {
    if(isDefined(open.var_dc08df232038fad2)) {
      spawncount = open.var_dc08df232038fad2.size;
    }

    burstcount = function_69ba9ba4b41ca8ee(maxcount - spawncount, 3);

    if(burstcount < 1) {
      wait 0.5;
      continue;
    }

    for(j = 0; j < burstcount; j++) {
      spawnposition = door.origin + function_df976ae1237ce2a8(innerradius, outerradius);
      spawnposition = getgroundposition(spawnposition, 8);

      if(!isDefined(spawnposition)) {
        continue;
      }

      spawnrotation = (0, 0, randomfloat(360));
      agent = mp_agent::spawnnewagentaitype(aitype, spawnposition, spawnrotation, team);

      if(isDefined(agent)) {
        open.var_dc08df232038fad2[open.var_dc08df232038fad2.size] = agent;
        agent aieventlistenerevent("combat", player, player.origin);
      }

      waitframe();
    }

    wait randomintrange(1, 4);
  }
}

function private function_e47d672ee8fb1054() {
  door = self;
  open = door.open;
  open.var_c4fdb8ce063deb97 = 0;
  open.var_4a8c042684991969 = 0;

  if(!isDefined(open.var_1b0a4d89cb879b7c)) {
    open.var_1b0a4d89cb879b7c = [];
  }

  if(!isDefined(open.var_dc08df232038fad2)) {
    open.var_dc08df232038fad2 = [];
  }

  if(!isDefined(open.var_1ab16aaea31f9a21)) {
    open.var_1ab16aaea31f9a21 = 0;
  }

  function_7786b5b197d1bda2(door.notifyradius, door.var_633b95f115bcc581.var_6797207082231d31);
  wait 1;

  if(!door function_b5fa3b25110305b()) {
    return;
  }

  activity_instance_common::function_46135a69bddfec2c(door.activity_instance);

  if(door.var_81eb8427a16f22c) {
    function_ef385881e5580ce9(door.origin, door.notifyradius, "karm_wcshutdown_vtol_clear");
  }

  if(!door function_26364526ada33046()) {
    objidpoolmanager::update_objective_setneutrallabel(door.objid, level.exfildoors.var_74f695a15bd00fe8);
    objidpoolmanager::function_b525bee82d7796da(door.objid, level.exfildoors.var_74f695a15bd00fe8);
  }

  if(getdvarint(@ "hash_bc4c7b90d9dffa2c", 1)) {
    door childthread function_b832cc7fe3efca00("all_souls_collected");
  }

  door utility::ent_flag_wait("wave_spawn_finished");
  waitframe();
  door utility::ent_flag_clear("wave_spawn_finished");
  door childthread function_2349cc03d3fe0138(2);
  door waittill(#"all_souls_collected");
  wait 2;
}

function private function_b5fa3b25110305b() {
  door = self;
  open = door.open;
  playersinrange = door.nearbyplayers ?? getplayersinradius(door.origin, 2000);
  var_f5d3fc5780012606 = spawnStruct();
  var_f5d3fc5780012606.door = door;
  var_f5d3fc5780012606.var_290c422240b3dff1 = 1;
  var_f5d3fc5780012606.var_b9bad1456ea0f2ac = level.exfildoors.var_c31708f0ea9d2b90[function_95a3c39601a6b2ac()];
  var_f5d3fc5780012606.var_a939b2cca9eb639e = 0;
  var_f5d3fc5780012606.var_2d8041df79adb2db = gettime();
  var_f5d3fc5780012606.var_ff1216aee67109b0 = 10;
  var_f5d3fc5780012606.var_b618ce0a703f219c = 3;

  if(door.activity_instance) {
    var_1675647f579e9b1e = 5;
    door.activity_instance.var_7b65d36071243476 = var_f5d3fc5780012606.var_b9bad1456ea0f2ac * var_1675647f579e9b1e;
    namespace_9085ae059032a84f::updateprogress(open.var_4a8c042684991969, door.activity_instance, door.activity_instance.var_7b65d36071243476);
    namespace_9085ae059032a84f::function_a0a94881bc380bbf(door.activity_instance.stepindex, door.activity_instance);
  }

  var_7ed6adc700d3918d = door function_8061ff1e2045ae0e(var_f5d3fc5780012606);
  return var_7ed6adc700d3918d;
}

function private function_b8fdb1f1f698ae50() {
  door = self;

  if(!door function_4a699260dd6079a2()) {
    return;
  }

  activity_instance = door.activity_instance;
  activity_instance.var_7b65d36071243476 = 1;
  activity_instance.stepindex = 1;
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(activity_instance.stepindex, activity_instance);

  if(door.var_81eb8427a16f22c) {
    function_ef385881e5580ce9(door.origin, door.notifyradius, "karm_wcshutdown_vtol_boss");
  }

  door utility::ent_flag_wait("boss_killed");
  door utility::ent_flag_clear("boss_killed");
  namespace_9085ae059032a84f::updateprogress(1, activity_instance, 1);
  function_7786b5b197d1bda2(door.notifyradius, door.var_633b95f115bcc581.var_b7225304fa803da3);
  wait 2;
  activity_instance_common::endactivity(activity_instance, 1);
  door.activity_instance = undefined;
}

function private function_4a699260dd6079a2() {
  door = self;
  open = door.open;
  open.var_c4fdb8ce063deb97 = 0;
  open.var_4a8c042684991969 = 0;
  var_f5d3fc5780012606 = spawnStruct();
  var_f5d3fc5780012606.door = door;
  var_f5d3fc5780012606.var_b9bad1456ea0f2ac = level.exfildoors.var_c3a64c52632fa7d9[function_95a3c39601a6b2ac()];
  var_f5d3fc5780012606.var_a939b2cca9eb639e = 0;
  var_f5d3fc5780012606.var_2d8041df79adb2db = gettime();
  var_f5d3fc5780012606.var_ff1216aee67109b0 = 5;
  var_f5d3fc5780012606.var_b618ce0a703f219c = 3;
  var_f5d3fc5780012606.var_2e7dc80e31a8516 = 1;
  door function_8061ff1e2045ae0e(var_f5d3fc5780012606);
  var_16075a287c2ca557 = spawnStruct();
  var_16075a287c2ca557.door = door;
  var_16075a287c2ca557.var_2e7dc80e31a8516 = 1;
  var_16075a287c2ca557.var_290c422240b3dff1 = 1;
  var_16075a287c2ca557.var_e8a5e0670e022b87 = 1;
  spawnedboss = door function_c2b63c3b42d8a79(var_16075a287c2ca557);
  return spawnedboss;
}

function private function_c2b63c3b42d8a79(var_f5d3fc5780012606) {
  encounter = level.gametypebundle.exfildoors.bossencounter;

  if(!encounter) {
    return false;
  }

  door = self;
  request_id = ai_spawn_director::spawn_request(encounter, door.origin, door.var_9396af4d3bf7b824, 1, 1, 0);
  ai_spawn_director::function_71b3c575c1426546(request_id, &function_4b82e3d82cd7157a, var_f5d3fc5780012606);
  ai_spawn_director::function_c4cace40604d2bf9(request_id, &function_2fb16ead341c4844, door);
  ai_spawn_director::function_5a08798970350207(request_id, &function_a21e54a316e9e43a, var_f5d3fc5780012606);
  function_64ac8c4e752f4dca(request_id, 0);
  function_1a9d724a960fa19d(request_id, door.difficulty + "_defend", 1);
  door.open.var_1b0a4d89cb879b7c[door.open.var_1b0a4d89cb879b7c.size] = request_id;
  return true;
}

function private function_8061ff1e2045ae0e(var_f5d3fc5780012606) {
  if(var_f5d3fc5780012606.var_2e7dc80e31a8516) {
    encounter = level.gametypebundle.exfildoors.var_b3f6ebe98c03ba9e;
  } else {
    encounter = level.gametypebundle.exfildoors.floodencounter;
  }

  if(!encounter) {
    return false;
  }

  door = self;
  var_e7c153bb29bb6444 = ai_spawn_director::spawn_request(encounter, door.origin, door.var_e25843312071cca9, 1, 1, 0);
  ai_spawn_director::function_71b3c575c1426546(var_e7c153bb29bb6444, &function_4b82e3d82cd7157a, var_f5d3fc5780012606);
  ai_spawn_director::function_c99d360d62c49a9c(var_e7c153bb29bb6444, &function_f85b4111dd27fb66, var_f5d3fc5780012606);
  ai_spawn_director::function_53289c032f506bb1(var_e7c153bb29bb6444, &function_75a56ce4e556fb39, var_f5d3fc5780012606);
  ai_spawn_director::function_c4cace40604d2bf9(var_e7c153bb29bb6444, &function_2fb16ead341c4844, door);
  ai_spawn_director::function_5a08798970350207(var_e7c153bb29bb6444, &function_a21e54a316e9e43a, var_f5d3fc5780012606);
  function_64ac8c4e752f4dca(var_e7c153bb29bb6444, 0);
  function_1a9d724a960fa19d(var_e7c153bb29bb6444, door.difficulty + "_defend", 1);
  door.open.var_1b0a4d89cb879b7c[door.open.var_1b0a4d89cb879b7c.size] = var_e7c153bb29bb6444;
  return true;
}

function private function_1cc8e3490a040a7e(location) {
  level endon(#"game_ended");
  door = self;
  targetlocation = door.origin + (0, 0, randomfloatrange(25, 50));
  fxtag = "j_head";
  var_a27ea2a8f19c4877 = "tag_origin";
  var_76ff015046c9aa1 = utility::spawn_model(var_a27ea2a8f19c4877, location);
  waitframe();
  playFXOnTag(utility::getfx("zombie_exfil_soul_trail"), var_76ff015046c9aa1, var_a27ea2a8f19c4877);
  var_76ff015046c9aa1 moveTo(var_76ff015046c9aa1.origin + (0, 0, 50), 1, 0, 1);
  var_76ff015046c9aa1 waittill(#"movedone");
  playFX(utility::getfx("zombie_exfil_soul_impact"), var_76ff015046c9aa1.origin);
  door function_97374e0c83cfcbbc();
  var_76ff015046c9aa1 delete();
}

function private function_19b719ecef2d4269(location) {
  level endon(#"game_ended");
  door = self;
  targetlocation = door.origin + (0, 0, randomfloatrange(25, 50));
  fxtag = "j_head";
  var_a27ea2a8f19c4877 = "tag_origin";
  var_76ff015046c9aa1 = utility::spawn_model(var_a27ea2a8f19c4877, location);
  waitframe();
  playFXOnTag(utility::getfx("zombie_exfil_soul_trail"), var_76ff015046c9aa1, var_a27ea2a8f19c4877);
  var_76ff015046c9aa1 moveTo(var_76ff015046c9aa1.origin + (0, 0, 50), 1, 0, 1);
  var_76ff015046c9aa1 waittill(#"movedone");
  wait randomfloatrange(0.15, 0.5);
  var_76ff015046c9aa1 moveTo(targetlocation, 2, 2);
  var_76ff015046c9aa1 waittill(#"movedone");
  playFX(utility::getfx("zombie_exfil_soul_impact"), var_76ff015046c9aa1.origin);
  door function_97374e0c83cfcbbc();
  var_76ff015046c9aa1 delete();
}

function private function_7c1d8b19f6a38e08() {
  fxtag = "j_head";
  self.var_34ba98c2e9e39f07 = utility::spawn_model("tag_origin", self gettagorigin(fxtag));
  self.var_34ba98c2e9e39f07 linkTo(self, fxtag);
  waitframe();

  if(self.var_34ba98c2e9e39f07) {
    playFXOnTag(utility::getfx("zombie_exfil_soul_trail"), self.var_34ba98c2e9e39f07, "tag_origin");
  }
}

function private function_438f8370a3c75c82() {
  self endon(#"death_or_disconnect");
  player = self;
  fxtag = "j_head";
  player.var_507eb2ee48cd4dd8 = utility::spawn_model("tag_origin", player gettagorigin(fxtag));
  player.var_507eb2ee48cd4dd8 linkTo(player, fxtag);
  waitframe();
  playFXOnTag(utility::getfx("ob_portal_exfil"), player.var_507eb2ee48cd4dd8, "tag_origin");
}

function private function_7c595f7713b04ce8(door) {
  level endon(#"game_ended");
  self.var_60d77cc4db0bdd2e = gettime();

  if(!isDefined(self.var_c8f4c7867e426486)) {
    self.var_c8f4c7867e426486 = 0;
  }

  var_1a4b30dd5baeb485 = 3;
  var_cfae6d50ea0b2e33 = hud_util::createbar((1, 0, 0), 100, 20);
  var_cfae6d50ea0b2e33 hud_util::setpoint("CENTER", "TOP", 0, 80);
  var_cfae6d50ea0b2e33.alpha = 0.65;
  var_cfae6d50ea0b2e33.bar.alpha = 0.65;
  var_cfae6d50ea0b2e33 hud_util::updatebar(0);
  waitframe();
  timefrac = 0;

  while(self.var_aa5f04ee6271ceef && timefrac <= 1) {
    timefrac = (gettime() - self.var_60d77cc4db0bdd2e) / var_1a4b30dd5baeb485 * 1000;
    var_cfae6d50ea0b2e33 hud_util::updatebar(clamp(timefrac, 0, 1));
    waitframe();
  }

  var_cfae6d50ea0b2e33 hud_util::destroyelem();
}

function private function_e47e1d3e2c878d5() {
  level endon(#"game_ended");
  door = self;
  door.var_495a14578a9bb8f3 = [];
  var_156e06f4a6f5190f = {};
  var_156e06f4a6f5190f.nearbyplayers = [];
  var_156e06f4a6f5190f.radiussq = squared(door.nearbyradius);
  var_156e06f4a6f5190f.var_ae6dd011b8f6a81c = "players_joined_escape";
  var_156e06f4a6f5190f.var_abd78bd6adfb0a4e = "joined_escape";
  var_156e06f4a6f5190f.var_b4a9569d606f8c3c = "players_left_escape";
  var_156e06f4a6f5190f.var_b40172fa53d106e6 = "left_escape";
  var_156e06f4a6f5190f.var_cdf43733428b75cc = "players_left_exfil";
  door.var_495a14578a9bb8f3[door.var_495a14578a9bb8f3.size] = var_156e06f4a6f5190f;
  var_1534ef88f6128c48 = [];
  door.var_ebb19653de245a7f = undefined;

  while(isDefined(door) && door.state != "closed") {
    door.nearbyplayers = getplayersinradius(door.origin, door.nearbyradius);

    foreach(var_dc3ba4fab2f22e32 in door.var_495a14578a9bb8f3) {
      door function_2a2e94fc0a96f73d(var_dc3ba4fab2f22e32);
    }

    wait 0.25;
  }

  params = spawnStruct();
  params.playersleft = var_1534ef88f6128c48;
  door callback::callback("players_left_escape", params);

  foreach(player in var_1534ef88f6128c48) {
    player notify(#"left_escape");
  }
}

function private function_2a2e94fc0a96f73d(var_dc3ba4fab2f22e32) {
  door = self;

  if(!isDefined(var_dc3ba4fab2f22e32.nearbyplayers)) {
    var_dc3ba4fab2f22e32.nearbyplayers = [];
  }

  nearbyplayers = [];

  foreach(player in door.nearbyplayers) {
    distancesq = distancesquared(door.origin, player.origin);

    if(distancesq <= var_dc3ba4fab2f22e32.radiussq) {
      nearbyplayers[nearbyplayers.size] = player;
    }
  }

  var_cc4ab5994cb50831 = arrayremove(nearbyplayers, var_dc3ba4fab2f22e32.nearbyplayers);
  var_c7a3b6fce3d82b30 = arrayremove(var_dc3ba4fab2f22e32.nearbyplayers, nearbyplayers);
  var_dc3ba4fab2f22e32.nearbyplayers = nearbyplayers;

  if(var_cc4ab5994cb50831.size) {
    if(var_dc3ba4fab2f22e32.var_ae6dd011b8f6a81c) {
      params = spawnStruct();
      params.var_f6ce47423f26157d = var_cc4ab5994cb50831;
      door callback::callback(var_dc3ba4fab2f22e32.var_ae6dd011b8f6a81c, params);
    }

    if(var_dc3ba4fab2f22e32.var_abd78bd6adfb0a4e) {
      foreach(player in var_cc4ab5994cb50831) {
        player notify(var_dc3ba4fab2f22e32.var_abd78bd6adfb0a4e);
      }
    }

    var_dc3ba4fab2f22e32.var_ebb19653de245a7f = undefined;
  }

  if(var_c7a3b6fce3d82b30.size) {
    if(var_dc3ba4fab2f22e32.var_b4a9569d606f8c3c) {
      params = spawnStruct();
      params.playersleft = var_c7a3b6fce3d82b30;
      params.isempty = !var_dc3ba4fab2f22e32.nearbyplayers.size;
      door callback::callback(var_dc3ba4fab2f22e32.var_b4a9569d606f8c3c, params);
    }

    if(var_dc3ba4fab2f22e32.var_b40172fa53d106e6) {
      foreach(player in var_c7a3b6fce3d82b30) {
        player notify(var_dc3ba4fab2f22e32.var_b40172fa53d106e6);
      }
    }

    if(var_dc3ba4fab2f22e32.var_cdf43733428b75cc && !var_dc3ba4fab2f22e32.nearbyplayers.size) {
      var_dc3ba4fab2f22e32.var_ebb19653de245a7f = gettime();
      self notify(var_dc3ba4fab2f22e32.var_cdf43733428b75cc);
    }
  }
}

function private function_854afbb31a126f13() {
  level endon(#"game_ended");
  self endon(#"death");
  self waittill(#"hash_17f1e5b12c4f59f1");
  function_be76c213a346fa5f("closed");
}

function private function_132940809d0c095d(players) {
  if(getdvarint(@ "hash_42e8a3ce627d77ae", 1) && isarray(players)) {
    foreach(player in players) {
      player thread countdown_timer::close("vtol_escape_timer");
    }
  }
}

function private function_bdd996dcad11441d(params) {
  if(getdvarint(@ "hash_42e8a3ce627d77ae", 1) && isarray(params.var_f6ce47423f26157d)) {
    foreach(player in params.var_f6ce47423f26157d) {
      player thread function_51af47185a15b5ef(self, params.var_969db1212237ded0);
    }
  }
}

function private function_c45c2817766481bb(door, targettime) {
  level endon(#"game_ended");
  timerhud = hud_util::createtimer("default", 1.5);
  timerhud hud_util::setpoint("CENTER", "CENTER", 0, -180);
  timerhud settimer(targettime);
  utility::waittill_any_ents(self, "left_escape", self, "death_or_disconnect", door, "death", door, "state_changed");
  timerhud destroy();
}

function private function_51af47185a15b5ef(door, var_969db1212237ded0) {
  level endon(#"game_ended");
  Escape = door.Escape;

  if(!Escape.var_126cb2c6ab482f4e || Escape.var_ae23e04b6abf15eb) {
    return;
  }

  timeleft = (Escape.var_126cb2c6ab482f4e - gettime()) / 1000;

  if(!var_969db1212237ded0) {
    thread countdown_timer::create("vtol_escape_timer", "scripted_widget_vtol_escape_timer", timeleft, undefined, &"sat_ob/escape_vtol_board");
  } else if(!scripted_widgets::is_active("vtol_escape_timer")) {
    thread countdown_timer::create("vtol_escape_timer", "scripted_widget_vtol_escape_timer", timeleft, undefined, &"sat_ob/escape_vtol_departure");
  } else {
    thread countdown_timer::update_message("vtol_escape_timer", &"sat_ob/escape_vtol_departure");
    thread countdown_timer::update_countdown("vtol_escape_timer", timeleft);
  }

  utility::waittill_any_ents(self, "left_escape", self, "death_or_disconnect", door, "death");
}

function private function_134723ec2be115ea(door) {
  self.var_18e14cf07f90ac4d = door;

  if(getdvarint(@ "hash_42e8a3ce627d77ae", 1)) {
    thread function_51af47185a15b5ef(door);
  }
}

function private function_6434c6e5dd766b2() {
  self.var_18e14cf07f90ac4d = undefined;
  self notify(#"left_escape");

  if(isDefined(self.var_507eb2ee48cd4dd8)) {
    stopFXOnTag(utility::getfx("ob_portal_exfil"), self.var_507eb2ee48cd4dd8, "tag_origin");
  }
}

function private function_f85b4111dd27fb66(requestid, userdata) {
  door = userdata.door;
  var_1f43a04dafd85065 = door.open.var_dc08df232038fad2.size < userdata.var_ff1216aee67109b0;
  var_e6db7c9aaeaf4510 = door.open.var_1ab16aaea31f9a21 < userdata.var_b618ce0a703f219c;
  var_fa8274a264c5d871 = !userdata.var_b9bad1456ea0f2ac;
  var_2671eb15e7d1bdf0 = isDefined(userdata.var_a939b2cca9eb639e) && !var_fa8274a264c5d871;
  var_27b28b905a1f25e2 = var_fa8274a264c5d871 || var_2671eb15e7d1bdf0 && userdata.var_a939b2cca9eb639e < userdata.var_b9bad1456ea0f2ac;

  if(userdata.wavedelay) {
    var_faf3afa401a6a0a6 = var_27b28b905a1f25e2 && var_1f43a04dafd85065 && !userdata.var_2d8041df79adb2db;
    var_1f43a04dafd85065 &= userdata.var_2d8041df79adb2db && userdata.var_2d8041df79adb2db <= gettime();

    if(var_faf3afa401a6a0a6) {
      userdata.var_2d8041df79adb2db = userdata.wavedelay * 1000 + gettime();
      return false;
    }
  }

  if(var_27b28b905a1f25e2 && var_1f43a04dafd85065) {
    if(var_2671eb15e7d1bdf0) {
      userdata.var_a939b2cca9eb639e++;

      if(userdata.var_a939b2cca9eb639e == userdata.var_b9bad1456ea0f2ac) {
        userdata.var_e8a5e0670e022b87 = 1;
      }
    }

    function_1a9d724a960fa19d(requestid, "spawn_special_defend", var_e6db7c9aaeaf4510);
    return true;
  }

  return false;
}

function private function_75a56ce4e556fb39(requestid, userdata) {
  return userdata.var_91db0c6d7d18a737;
}

function private function_d843ebe201829d9a(params) {
  on_ai_killed(undefined);
}

function private function_4b82e3d82cd7157a(requestid, userdata, agent, data) {
  level endon(#"game_ended");

  if(!isalive(agent) || !isDefined(userdata.door)) {
    return;
  }

  door = userdata.door;
  open = door.open;
  agent.door = door;
  open.var_dc08df232038fad2[open.var_dc08df232038fad2.size] = agent;
  agent callback::add("on_turned", &function_d843ebe201829d9a);

  if(getdvarint(@ "hash_677bc7514f11d37c", 1)) {
    agent namespace_659599414270bd0a::function_80623a2279a4d888();
    agent val::set("defend_spawn", "dont_evolve");
    agent utility::ent_flag_set("ghoul_evolve_disabled");
  }

  if(data.var_b0e4ce106e051380 == #"hard_special" || data.var_b0e4ce106e051380 == #"aether_special") {
    agent.isspecial = 1;
    open.var_1ab16aaea31f9a21++;
  }

  if(agent.basearchetype == "zombie_base") {
    agent utility::ent_flag_set("defend");
    agent zombie_utils::function_a8ce00e0448cb6f0(door function_65fc7fc3a8b8953a(), "defend", 1000);
  }

  agent function_fa32376aaa88a7a2(door.origin, 1250);

  if(userdata.var_290c422240b3dff1) {
    agent val::set("defend", "toggle_eye_glow", 1);
    agent thread function_7c1d8b19f6a38e08();
    agent.var_8b7eef0172518298 = 1;
    open.var_c4fdb8ce063deb97++;
  }

  if(userdata.var_2e7dc80e31a8516 && agent.var_8b7eef0172518298) {
    door.var_336008feba6b5556 = agent;

    if(level.exfildoors.var_41ae6024a36f5a38) {
      agent.objid = agent objidpoolmanager::createobjective(level.exfildoors.var_bd6e3ac0406a5dd5, undefined, 0, 1, 0, "icon_small");
      objidpoolmanager::update_objective_state(agent.objid, "invisible");
      objidpoolmanager::objective_showdistance(agent.objid, 0);
      objidpoolmanager::update_objective_setzoffset(agent.objid, 100);
      objidpoolmanager::function_de3fb937d4f45f38(agent.objid, 1000, 2000);
      function_24edb8a97f6832f0(agent.objid, 1);
      function_d1fb910ef06fd658(agent.objid, 1000, 2000);
      objective_disableping(agent.objid, 1);
    }

    while(!isDefined(agent.difficulty)) {
      waitframe();
    }

    agent.healthbarsettingsid = function_43b5ed5a14a56573(#"scriptbundle_healthbarsettings", %"hash_512075e957ca0e3b");

    if(isalive(agent)) {
      agent waittill(#"death");
    }

    door.var_336008feba6b5556 = undefined;

    if(agent.objid) {
      objidpoolmanager::returnobjectiveid(agent.objid);
      agent.objid = undefined;
    }

    wait 1.5;
    door notify(#"stop_spawn");
    door utility::ent_flag_set("boss_killed");
    door function_ce5a413e9be3c312();
    door.var_11c0e29c43070160 = agent.lastattacker;
  }
}

function private function_a21e54a316e9e43a(requestid, userdata, var_b06d38cf76935416) {
  userdata.var_2d8041df79adb2db = undefined;

  if(userdata.var_e8a5e0670e022b87) {
    door = userdata.door;
    open = door.open;
    userdata.var_91db0c6d7d18a737 = 1;

    if(userdata.var_290c422240b3dff1) {
      if(!isDefined(open.var_c4fdb8ce063deb97)) {
        open.var_c4fdb8ce063deb97 = 0;
      }
    }

    open.var_1b0a4d89cb879b7c = arrayremove(open.var_1b0a4d89cb879b7c, requestid);

    if(door.activity_instance) {
      door.activity_instance.var_7b65d36071243476 = open.var_c4fdb8ce063deb97;
      namespace_9085ae059032a84f::updateprogress(open.var_4a8c042684991969, door.activity_instance, door.activity_instance.var_7b65d36071243476);
    }

    door utility::ent_flag_set("wave_spawn_finished");
  }
}

function private function_6527867c90960b8d(params) {
  agent = self;
  door = agent.door;
  open = door.open;
  open.var_dc08df232038fad2 = arrayremove(open.var_dc08df232038fad2, agent);

  if(agent.isspecial) {
    open.var_1ab16aaea31f9a21--;
  }

  if(agent.var_34ba98c2e9e39f07) {
    agent.var_34ba98c2e9e39f07 unlink();
    agent.var_34ba98c2e9e39f07 delete();
    agent.var_34ba98c2e9e39f07 = undefined;
  }

  if(agent.objid) {
    objidpoolmanager::returnobjectiveid(agent.objid);
    agent.objid = undefined;
  }

  if(agent.var_8b7eef0172518298) {
    fxtag = "j_head";

    if(door function_26364526ada33046()) {
      door function_97374e0c83cfcbbc();
      return;
    }

    door thread function_19b719ecef2d4269(agent gettagorigin(fxtag));
  }
}

function private on_ai_killed(params) {
  agent = self;

  if(!agent.door || !arraycontains(agent.door.open.var_dc08df232038fad2, agent)) {
    return;
  }

  agent function_6527867c90960b8d(params);
}

function private function_2fb16ead341c4844(requestid, door) {
  self.var_a13bed1ac47e1b2c = 1;
  self.var_8b7eef0172518298 = undefined;
}

function private function_97374e0c83cfcbbc() {
  door = self;
  open = door.open;

  if(open && isDefined(open.var_4a8c042684991969)) {
    open.var_4a8c042684991969++;

    if(door.activity_instance) {
      namespace_9085ae059032a84f::updateprogress(open.var_4a8c042684991969, door.activity_instance);
    }
  }
}

function private function_65fc7fc3a8b8953a() {
  var_64eb783c8d4205a1 = utility::percent_chance(level.exfildoors.var_83658b178c5e3d96[self.difficulty]);
  return var_64eb783c8d4205a1 ? "sprint" : "run";
}

function private function_95a3c39601a6b2ac() {
  if(!isarray(self.nearbyplayers) || self.nearbyplayers.size < 2) {
    return "squad_solo";
  } else if(self.nearbyplayers.size < 5) {
    return "squad_small";
  }

  return "squad_large";
}

function private function_2349cc03d3fe0138(var_497156318fa7d02b, var_f5598f23e8e55125, var_4c3803c59c1cb3d0) {
  door = self;
  open = door.open;

  if(!isDefined(open.var_4a8c042684991969)) {
    open.var_4a8c042684991969 = 0;
  }

  if(!isDefined(var_f5598f23e8e55125)) {
    var_f5598f23e8e55125 = 1;
  }

  if(!isDefined(var_4c3803c59c1cb3d0)) {
    var_4c3803c59c1cb3d0 = 1;
  }

  var_b6256cfc50b616e8 = self.var_c2581f8e7f0a1df2;
  var_896052c4b19e220b = var_b6256cfc50b616e8;

  while(!open.var_c4fdb8ce063deb97) {
    wait 0.25;
  }

  while(self.var_c2581f8e7f0a1df2 < var_497156318fa7d02b) {
    if(!open.var_dc08df232038fad2.size && open.var_4a8c042684991969 != open.var_c4fdb8ce063deb97) {
      wait 3;
      open.var_4a8c042684991969 = open.var_c4fdb8ce063deb97;
    }

    var_896052c4b19e220b = maxint(var_896052c4b19e220b, int(math::lerp(var_b6256cfc50b616e8, var_497156318fa7d02b, open.var_4a8c042684991969 / open.var_c4fdb8ce063deb97)));

    if(var_896052c4b19e220b > self.var_c2581f8e7f0a1df2) {
      self.var_c2581f8e7f0a1df2++;

      if(!door function_26364526ada33046()) {
        var_5bf4181502fba917 = self.var_c2581f8e7f0a1df2 == var_497156318fa7d02b;
        var_643d022103a506dc = !var_5bf4181502fba917 && var_f5598f23e8e55125 || var_5bf4181502fba917 && var_4c3803c59c1cb3d0;
        transitiontime = var_643d022103a506dc ? 3.5 : 1;
        function_9314d6b5929c8613(self.var_c2581f8e7f0a1df2 + 1, transitiontime);
      }
    }

    wait 0.25;
  }

  self notify(#"all_souls_collected");
}

function private function_c058362e7fc2f04a() {
  maxrangesq = self.var_a716abfaa090cb99 * self.var_a716abfaa090cb99;

  while(true) {
    foreach(agent in self.open.var_dc08df232038fad2) {
      if(isalive(agent) && !agent.var_e740e6be4a35ebda && distancesquared(agent.origin, self.origin) > maxrangesq) {
        agent thread function_b41aaf914cbeb183(self);
      }
    }

    wait 0.25;
  }
}

function private function_b832cc7fe3efca00(finishnotify) {
  if(isDefined(finishnotify)) {
    self endon(finishnotify);
  }

  var_621c3ff321d4b7ea = 30;
  var_b0925a02ed763499 = 3;
  utility::ent_flag_wait("wave_spawn_finished");

  while(self.open.var_dc08df232038fad2.size > var_b0925a02ed763499) {
    wait 1;
  }

  wait var_621c3ff321d4b7ea;

  foreach(ai in self.open.var_dc08df232038fad2) {
    if(isalive(ai)) {
      ai.objid = ai objidpoolmanager::createobjective(level.exfildoors.var_edb309392c45f0a3, undefined, 0, 1, 0, "icon_small");
      objidpoolmanager::update_objective_state(ai.objid, "active");
      objidpoolmanager::function_eb808b97701a4793(ai.objid);

      foreach(player in self.nearbyplayers) {
        objidpoolmanager::objective_playermask_addshowplayer(ai.objid, player);
      }
    }
  }
}

function private function_b41aaf914cbeb183(door) {
  level endon(#"game_ended");
  self endon(#"death");
  door endon(#"death");
  minrangesq = 810000;
  var_4b5a665c5f6bba21 = self.var_361a087ab08adc1c;
  var_e0e1735fb24f7e85 = 5;
  var_30eeee0b7bfb1718 = gettime() + var_e0e1735fb24f7e85 * 1000;
  doorstruct = spawnStruct();
  doorstruct.origin = door.origin;
  thread zombie_attractor_manager::function_7eb1aaa8bc7cc15(doorstruct);
  self.var_e740e6be4a35ebda = 1;
  self.var_361a087ab08adc1c = "sprint";

  while(var_30eeee0b7bfb1718 > gettime() && distancesquared(self.origin, door.origin) > minrangesq) {
    wait 0.1;
  }

  zombie_attractor_manager::function_dcfb4c31f1d97cd2(doorstruct);
  self.var_e740e6be4a35ebda = 0;
  self.var_361a087ab08adc1c = var_4b5a665c5f6bba21;
}

function private function_c29ab91f732e0767() {
  assert(isDefined(self));
  var_9aa62c506b7ba974 = self;

  if(!var_9aa62c506b7ba974 isscriptableinstance()) {
    var_9aa62c506b7ba974 = self getlinkedscriptableinstance();
  }

  return var_9aa62c506b7ba974;
}

function private function_848887cae58d9202() {
  self.var_2b04f42f93823c0c[self.var_2b04f42f93823c0c.size] = &function_680a0574e16306a9;
  function_7b5528a9bc0462ea(1);
  function_1b6d4a8e8323bf83();
  var_9aa62c506b7ba974 = function_c29ab91f732e0767();
  var_9aa62c506b7ba974.doorent = self;
  interaction::function_2558ae94964fd952(var_9aa62c506b7ba974, &function_b6f6211a0eb4a07f);
  var_9aa62c506b7ba974 waittill(#"hash_fda985d5cd0080a7");
}

function private function_1b6d4a8e8323bf83() {
  self setscriptablepartstate(#"interact", #"usable");

  if(!function_26364526ada33046()) {
    objidpoolmanager::update_objective_setneutrallabel(self.objid, self.var_4b1af9788adee531 ?? level.exfildoors.var_4b1af9788adee531);
    objidpoolmanager::function_b525bee82d7796da(self.objid, self.var_4b1af9788adee531 ?? level.exfildoors.var_4b1af9788adee531);
  }
}

function private function_680a0574e16306a9() {
  var_9aa62c506b7ba974 = function_c29ab91f732e0767();
  self setscriptablepartstate(#"interact", #"unusable");
  level.interacts = arrayremove(level.interacts, var_9aa62c506b7ba974);
}

function private function_6d244195f4353fab(params) {
  if(utility::issharedfuncdefined(#"hash_ddcc35dd59e0ec14", #"hash_b4a1e6cb7d4ab15c")) {
    return utility::callsharedfunc(#"hash_ddcc35dd59e0ec14", #"hash_b4a1e6cb7d4ab15c", params);
  }

  return 1;
}

function private function_d71a0fde2f56a8bd() {
  function_7b5528a9bc0462ea(0);
  wait 5;
}

function private function_ac55c04a8966c870() {
  function_7b5528a9bc0462ea(2);
  var_1527221f0f92cc16 = getdvarint(@ "hash_ba0e9ca95287d797", 0);
  var_4f73446409e48512 = var_1527221f0f92cc16 - self.var_c2581f8e7f0a1df2;

  if(var_4f73446409e48512 <= 0 || var_1527221f0f92cc16 >= 6) {
    return;
  }

  if(!function_26364526ada33046()) {
    objidpoolmanager::update_objective_setneutrallabel(self.objid, self.var_81b8ca816c480c03 ?? level.exfildoors.var_81b8ca816c480c03);
    objidpoolmanager::function_b525bee82d7796da(self.objid, self.var_81b8ca816c480c03 ?? level.exfildoors.var_81b8ca816c480c03);
  }

  var_1e7316db44fdff52 = getdvarint(@ "hash_2ac59c5282bd4c23", 1000);
  var_67e73b4b91497471 = getdvarint(@ "hash_241600b50e603d1a", 300);
  stepsize = (var_1e7316db44fdff52 - var_67e73b4b91497471) / var_4f73446409e48512;
  var_ca6d5bc90a0082ed = var_1e7316db44fdff52;

  while(self.var_c2581f8e7f0a1df2 < var_1527221f0f92cc16) {
    function_6d244195f4353fab(var_ca6d5bc90a0082ed);
    inrange = getplayersinradius(self.origin, var_ca6d5bc90a0082ed);

    if(inrange.size) {
      self.var_c2581f8e7f0a1df2++;

      if(!function_26364526ada33046()) {
        var_ca6d5bc90a0082ed = var_1e7316db44fdff52 - stepsize * self.var_c2581f8e7f0a1df2;
        transitiontime = self.var_c2581f8e7f0a1df2 == var_1527221f0f92cc16 ? 3.5 : 1;
        function_9314d6b5929c8613(self.var_c2581f8e7f0a1df2 + 1, transitiontime);
      }

      continue;
    }

    wait 0.5;
  }
}

function private function_a22a4c3083518d5e() {
  door = self;
  active = door.active;
  door function_7b5528a9bc0462ea(3);
  self.var_2b04f42f93823c0c[self.var_2b04f42f93823c0c.size] = &function_ad7806127cf58f89;

  if(!door function_26364526ada33046()) {
    objidpoolmanager::update_objective_setneutrallabel(self.objid, self.var_9e82b5beb9861f29 ?? level.exfildoors.var_9e82b5beb9861f29);
    objidpoolmanager::function_b525bee82d7796da(self.objid, self.var_9e82b5beb9861f29 ?? level.exfildoors.var_9e82b5beb9861f29);
  }

  active.captured = 0;
  active.capturetime = 3;
  active.var_b11d66e729d69851 = 512;
  door function_c2ce1e3a80374257();

  if(level.exfildoors.var_7e2c9c0dede7b426) {
    active.chevrons = function_a017d1ec37595fa("sat_wc_drone_skyfall_chevron", active.trigger.origin, active.trigger.radius, 200, 0);
  }

  if(!active.var_a531a2ac78733fbb) {
    active.var_a531a2ac78733fbb = 1;
    seticonnames();

    if(isDefined(active.trigger)) {
      zone = gameobjects::createuseobject("neutral", active.trigger, [], (0, 0, 60), undefined, 0, 1);
    }

    zone gameobjects::setobjectivestatusicons(level.iconneutral);
    zone gameobjects::cancontestclaim(0);
    zone gameobjects::pinobjiconontriggertouch();
    zone gameobjects::setusetime(active.capturetime);
    objidpoolmanager::update_objective_state(zone.objidnum, "empty");
    objidpoolmanager::update_objective_onentity(zone.objidnum, self);
    objidpoolmanager::update_objective_setzoffset(zone.objidnum, 60);
    objidpoolmanager::update_objective_setneutrallabel(zone.objidnum, level.exfildoors.var_9e82b5beb9861f29);
    objidpoolmanager::function_9d4895ed38151e46(zone.objidnum, 1);
    objidpoolmanager::function_de3fb937d4f45f38(zone.objidnum, 1000, 2000);
    function_24edb8a97f6832f0(zone.objidnum, 1);
    function_d1fb910ef06fd658(zone.objidnum, 1000, 2000);
    zone gameobjects::setvisibleteam("none");
    zone gameobjects::allowuse("any");
    zone.decaygraceperiod = 0;
    zone.decayrate = 1000;

    if(isDefined(active.trigger)) {
      function_ca1cc2938b2b4271(zone.objidnum, active.trigger);
    }

    zone.id = "hardpoint";
    zone.checkuseconditioninthink = 1;
    zone.onbeginuse = &function_4a5e20d3eebc0688;
    zone.onenduse = &function_d1707a99387563c4;
    zone.onuseupdate = &function_56c850be83d14246;
    zone.onunoccupied = &function_950a632745ffacaf;
    zone.doorent = door;
    active.zone = zone;
  }

  if(isDefined(active.zone)) {
    active.zone.var_f7d2329054571cf7 = 0;
    objidpoolmanager::objective_show_progress(active.zone.objidnum, 0);
  }

  self waittill(#"exfil_captured");
}

function private function_ad7806127cf58f89() {
  if(self.active.zone) {
    self.active.zone gameobjects::deleteuseobject();
    self.active.zone = undefined;
  }

  if(self.active.chevrons) {
    function_5c032763e371ab3d(self.active.chevrons);
    self.active.chevrons = undefined;
  }
}

function private function_4a5e20d3eebc0688(player) {
  player thread function_b4e317a65157efd4(self);
}

function private function_d1707a99387563c4(player) {
  player notify(#"temp_player_left");
}

function private function_56c850be83d14246(team, progress, change, capplayer) {
  door = self.doorent;

  if(door && door.active.captured) {
    return;
  }

  door.active.progress = progress;

  if(progress >= 0 && progress < 1) {
    objidpoolmanager::objective_show_progress(self.objidnum, 1);
    return;
  }

  if(progress >= 1) {
    capplayer notify(#"left_escape");
    door.active.captured = 1;
    objidpoolmanager::objective_show_progress(self.objidnum, 0);
    self.var_f7d2329054571cf7 = 0;
    door.var_c2581f8e7f0a1df2++;
    door function_9314d6b5929c8613(door.var_c2581f8e7f0a1df2 + 1, 3.5);
    door notify(#"exfil_captured");
  }
}

function private function_950a632745ffacaf() {
  objidpoolmanager::objective_set_progress(self.objidnum, 0);
  self.var_f7d2329054571cf7 = 1;
}

function private function_b4e317a65157efd4(door) {
  level endon(#"game_ended");
  var_cfae6d50ea0b2e33 = hud_util::createbar((1, 0.5, 0.5), 100, 25);
  var_cfae6d50ea0b2e33 hud_util::setpoint("CENTER", "CENTER", 0, -150);
  var_cfae6d50ea0b2e33 hud_util::updatebar(door.active.progress);
  utility::waittill_any_ents(self, "temp_player_left", self, "death_or_disconnect", door, "death");
  var_cfae6d50ea0b2e33 destroy();
}

function private function_61fefc5bb2b0b6a3() {
  door = self;
  open = door.open;

  if(!isDefined(open.var_1b0a4d89cb879b7c)) {
    open.var_1b0a4d89cb879b7c = [];
  }

  if(!isDefined(open.var_dc08df232038fad2)) {
    open.var_dc08df232038fad2 = [];
  }

  if(!isDefined(open.var_1ab16aaea31f9a21)) {
    open.var_1ab16aaea31f9a21 = 0;
  }

  door.var_2b04f42f93823c0c[door.var_2b04f42f93823c0c.size] = &function_8f3ed61ec57a8d92;
  door.var_9c1964c340deb16[door.var_9c1964c340deb16.size] = &function_caf85330de3359e6;
  door.var_99be1c0cdb453bf6[door.var_99be1c0cdb453bf6.size] = &function_caf85330de3359e6;
  door.var_99be1c0cdb453bf6[door.var_99be1c0cdb453bf6.size] = &function_ce5a413e9be3c312;
  remainingtime = function_cc2d2ca482a35362();
  var_2b6cc868708d4ca1 = remainingtime - door.Escape.timetowait - door.Escape.var_735c179f1fa90996;
  open.var_2ac3ca6dacfeb97a = getdvarint(@ "hash_a82d80d794d2fc8", level.exfildoors.var_fa0d12e1f93b8a3[door.difficulty]);
  open.var_2ac3ca6dacfeb97a = max(min(open.var_2ac3ca6dacfeb97a, var_2b6cc868708d4ca1), 0);
  timetowait = door.Escape.timetowait ?? 0;
  timetoland = door.Escape.timetoland ?? 0;
  var_1faa2518adb82728 = open.var_2ac3ca6dacfeb97a + timetowait + timetoland;

  if(door.activity_instance) {
    activity_instance_common::function_46135a69bddfec2c(door.activity_instance);
    namespace_9085ae059032a84f::updatetimer(var_1faa2518adb82728, door.activity_instance);
  }

  if(!door function_26364526ada33046()) {
    objidpoolmanager::update_objective_setneutrallabel(door.objid, level.exfildoors.var_575b008daf162253);
    objidpoolmanager::function_b525bee82d7796da(door.objid, level.exfildoors.var_575b008daf162253);
  }

  if(open.var_906b257ce2380747) {
    open.chevrons = function_a017d1ec37595fa("sat_wc_drone_skyfall_chevron", door.origin, door.abandonradius, 200, 0);
  }

  door function_fa46062812b7122e();
  door childthread function_c058362e7fc2f04a();
  var_f5d3fc5780012606 = spawnStruct();
  var_f5d3fc5780012606.door = door;
  var_f5d3fc5780012606.var_2d8041df79adb2db = gettime();
  var_f5d3fc5780012606.var_ff1216aee67109b0 = 15;
  var_f5d3fc5780012606.var_b618ce0a703f219c = 3;
  door function_8061ff1e2045ae0e(var_f5d3fc5780012606);

  if(open.var_516d2a9a33959f9f) {
    var_16075a287c2ca557 = spawnStruct();
    var_16075a287c2ca557.door = door;
    var_16075a287c2ca557.var_e8a5e0670e022b87 = 1;
    var_16075a287c2ca557.radius = 300;
    remainingtime = function_cc2d2ca482a35362();
    timetowait = remainingtime - 480;
    wait timetowait;
    door function_c2b63c3b42d8a79(var_16075a287c2ca557);
    remainingtime = function_cc2d2ca482a35362();
    timetowait = remainingtime - 420;
    wait timetowait;
    door function_db71d891711643fa();
    return;
  }

  wait open.var_2ac3ca6dacfeb97a;
}

function private function_fa46062812b7122e() {
  door = self;
  open = door.open;

  if(getdvarint(@ "hash_d8ae29df3dc20265", 0) == 0) {
    return;
  }

  if(open.var_91250b5093a4be6) {
    foreach(player in level.players) {
      player thread function_c45c2817766481bb(door, open.var_2ac3ca6dacfeb97a);
    }

    return;
  }

  open.var_d61d6866f66dc8bf = gettime();
  door callback::add("players_joined_escape", &function_abb2ee94e8f158b5);
  function_abb2ee94e8f158b5({
    #var_f6ce47423f26157d: door.nearbyplayers
  });
}

function private function_abb2ee94e8f158b5(params) {
  if(isarray(params.var_f6ce47423f26157d)) {
    timepassed = (gettime() - self.open.var_d61d6866f66dc8bf) / 1000;
    var_849d50d65f464227 = self.open.var_2ac3ca6dacfeb97a - timepassed;

    foreach(player in params.var_f6ce47423f26157d) {
      player thread function_c45c2817766481bb(self, var_849d50d65f464227);
    }
  }
}

function private function_8f3ed61ec57a8d92() {
  if(self.open.chevrons) {
    function_5c032763e371ab3d(self.open.chevrons);
    self.open.chevrons = undefined;
  }

  if(!self.open.var_91250b5093a4be6) {
    callback::remove("players_joined_escape", &function_abb2ee94e8f158b5);
  }
}

function private function_caf85330de3359e6() {
  if(isarray(self.open.var_1b0a4d89cb879b7c)) {
    foreach(requestid in self.open.var_1b0a4d89cb879b7c) {
      ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 0, 1);
    }

    self.open.var_1b0a4d89cb879b7c = undefined;
  }
}

function private function_bbe86e4f38b6108c() {
  door = self;
  open = door.open;
  open.captured = 0;
  open.var_c0602359c8cb06d1 = getdvarint(@ "hash_e23cfef13d5d3964", 15);
  door.var_2b04f42f93823c0c[door.var_2b04f42f93823c0c.size] = &function_14b4624e3bf55d79;
  door function_e776c6ea1a40e349();
  door function_52f557d15f30d392();

  if(level.exfildoors.var_b51931f4d46574a3) {
    open.chevrons = function_a017d1ec37595fa("sat_wc_drone_skyfall_chevron", open.trigger.origin, open.trigger.radius, 200, 0);
  }

  if(!door.var_a531a2ac78733fbb) {
    door.var_a531a2ac78733fbb = 1;
    seticonnames();

    if(isDefined(door.trigger)) {
      zone = gameobjects::createuseobject("neutral", door.trigger, [], (0, 0, 60), undefined, 0, 1);
    }

    zone gameobjects::setobjectivestatusicons(level.iconneutral);
    zone gameobjects::cancontestclaim(0);
    zone gameobjects::pinobjiconontriggertouch();
    zone gameobjects::setusetime(level.exfildoors.capturetime);
    objidpoolmanager::update_objective_onentity(zone.objidnum, door);
    objidpoolmanager::update_objective_setzoffset(zone.objidnum, 60);
    objidpoolmanager::update_objective_setneutrallabel(zone.objidnum, level.exfildoors.var_643af3b0c17c7ff4);
    zone gameobjects::setvisibleteam("any");
    zone gameobjects::allowuse("any");
    zone.decaygraceperiod = level.exfildoors.capturegraceperiod;
    zone.decayrate = 50;

    if(isDefined(door.trigger)) {
      function_ca1cc2938b2b4271(zone.objidnum, door.trigger);
    }

    zone.id = "hardpoint";
    zone.checkuseconditioninthink = 1;
    zone.onbeginuse = &function_57b675deec519e21;
    zone.onuseupdate = &function_9d203a9a89eb4c9d;
    zone.onunoccupied = &zoneonunoccupied;
    zone.doorent = door;
    open.zone = zone;
  }

  if(isDefined(open.zone)) {
    open.zone.var_f7d2329054571cf7 = 0;
    objidpoolmanager::objective_show_progress(open.zone.objidnum, 0);
  }

  door function_442305994dfe883d(300, 1000, door.var_c0602359c8cb06d1, "sat_spawner_zombie_base_ob", "exfil_captured");
}

function private function_e776c6ea1a40e349() {
  door = self;

  if(!door function_26364526ada33046()) {
    objidpoolmanager::update_objective_setneutrallabel(door.objid, level.exfildoors.var_643af3b0c17c7ff4);
    objidpoolmanager::function_b525bee82d7796da(door.objid, level.exfildoors.var_643af3b0c17c7ff4);
    door setscriptablepartstate(#"portal", #"portal_stage_01");
    door setscriptablepartstate(#"beam", #"usable");
    door setscriptablepartstate(#"pulse", #"off");
  }
}

function private function_14b4624e3bf55d79() {
  if(self.open.zone) {
    self.open.zone gameobjects::deleteuseobject();
    self.open.zone = undefined;
  }

  if(self.open.chevrons) {
    function_5c032763e371ab3d(self.open.chevrons);
    self.open.chevrons = undefined;
  }
}

function private function_57b675deec519e21(player) {
  door = self.doorent;

  if(door.state == "escape" || door.open.captured) {
    return;
  }

  objidpoolmanager::objective_show_progress(self.objidnum, 1);
  door function_d1964064b2de9c30();
  thread gameobjects::useobjectdecay(player.team);
}

function private function_9d203a9a89eb4c9d(team, progress, change, capplayer) {
  door = self.doorent;

  if(door.state == "escape" || door.open.captured) {
    return;
  }

  objidpoolmanager::objective_show_progress(self.objidnum, 1);

  if(progress >= 1) {
    door.open.captured = 1;
    objidpoolmanager::objective_show_progress(self.objidnum, 0);
    self.var_f7d2329054571cf7 = 0;
    door.var_c2581f8e7f0a1df2 = 5;
    door function_9314d6b5929c8613(6, 4);
    door notify(#"exfil_captured");
  }
}

function private zoneonunoccupied() {
  door = self.doorent;

  if(door.state == "escape" || door.open.captured) {
    return;
  }

  door setscriptablepartstate(#"pulse", #"off");
  self.var_f7d2329054571cf7 = 1;
}

function private function_e4767367ae5a55d3() {
  if(function_26364526ada33046()) {
    return;
  }

  var_2e317f5fc0ad17c7 = level.exfildoors.activationdelay / 6;

  if(var_2e317f5fc0ad17c7 - level.exfildoors.var_9bb96be513470a1 <= 0) {
    var_5f96ba8023b274e5 = 1;
    level.exfildoors.var_9bb96be513470a1 = var_2e317f5fc0ad17c7;
  }

  for(i = self.var_c2581f8e7f0a1df2 ?? 1; i < 6; i++) {
    if(!var_5f96ba8023b274e5) {
      wait var_2e317f5fc0ad17c7 - level.exfildoors.var_9bb96be513470a1;
      self setscriptablepartstate(#"portal_pending", getxhash("portal_stage_0" + i + 1));
    }

    wait level.exfildoors.var_9bb96be513470a1;
    self setscriptablepartstate(#"portal", getxhash("portal_stage_0" + i + 1));
    self.var_c2581f8e7f0a1df2 = i;
  }
}

function private function_19756800070aaf6a(var_e0b4210cdd34e360) {
  door = self;
  open = door.open;
  open.var_c4fdb8ce063deb97 = 0;
  open.var_4a8c042684991969 = 0;

  if(!isDefined(open.var_1b0a4d89cb879b7c)) {
    open.var_1b0a4d89cb879b7c = [];
  }

  if(!isDefined(open.var_dc08df232038fad2)) {
    open.var_dc08df232038fad2 = [];
  }

  if(!isDefined(open.var_1ab16aaea31f9a21)) {
    open.var_1ab16aaea31f9a21 = 0;
  }

  door.var_2b04f42f93823c0c[door.var_2b04f42f93823c0c.size] = &function_7471a0ad91ba6dc5;
  wait 5;

  if(level.exfildoors.var_b51931f4d46574a3) {
    open.chevrons = function_a017d1ec37595fa("sat_wc_drone_skyfall_chevron", door.origin, door.var_b4b3f1f4bbab5553, 200, 0);
  }

  door childthread function_c058362e7fc2f04a();
  door function_e47d672ee8fb1054();
  wait 2;
  door function_b8fdb1f1f698ae50();
}

function private function_7471a0ad91ba6dc5() {
  door = self;
  open = door.open;

  if(open.chevrons) {
    function_5c032763e371ab3d(open.chevrons);
    open.chevrons = undefined;
  }

  if(isarray(open.var_1b0a4d89cb879b7c)) {
    foreach(requestid in open.var_1b0a4d89cb879b7c) {
      ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 0, 1);
    }

    open.var_1b0a4d89cb879b7c = undefined;
  }

  door notify(#"defend_complete");
  door notify(#"stop_spawn");
  door function_ce5a413e9be3c312();

  if(door.activity_instance) {
    door.activity_instance function_2e9b2ee3d0fa6ab3();
    door.activity_instance = undefined;
  }
}

function private function_2e9b2ee3d0fa6ab3() {
  if(self.currentactivitystate == "Active") {
    activity_instance_common::endactivity(self, 0);
    return;
  }

  activity_instance_common::function_9aeeabe50fc9cc3e(self);
}

function private function_54c430d3d4a958b3() {
  door = self;
  Escape = door.Escape;
  door.var_2b04f42f93823c0c[door.var_2b04f42f93823c0c.size] = &function_db16f39443c44da6;

  if(door function_26364526ada33046()) {
    door setscriptablepartstate(#"interact", #"usable_escape");
  } else {
    objidpoolmanager::update_objective_setneutrallabel(door.objid, level.exfildoors.var_a3539af042faf0cf);
    objidpoolmanager::function_b525bee82d7796da(door.objid, level.exfildoors.var_a3539af042faf0cf);
    door setscriptablepartstate(#"beam", #"usable");
    door setscriptablepartstate(#"interact", #"usable");
  }

  var_9aa62c506b7ba974 = door function_c29ab91f732e0767();
  var_9aa62c506b7ba974.doorent = door;
  interaction::function_2558ae94964fd952(var_9aa62c506b7ba974, &function_d5e6eecf06944c30);

  if(Escape.var_e2b81afb1f04c568 && Escape.var_126cb2c6ab482f4e) {
    door childthread function_d5dbafdf7f9a1c42();
  }

  door waittill(#"hash_e218144a2958d0f9");
}

function private function_db16f39443c44da6() {
  var_9aa62c506b7ba974 = function_c29ab91f732e0767();

  if(!function_26364526ada33046()) {
    self setscriptablepartstate(#"beam", #"unusable");
  }

  self setscriptablepartstate(#"interact", #"unusable");
  level.interacts = arrayremove(level.interacts, var_9aa62c506b7ba974);
}

function private function_2e71ebd68abe0c31() {
  door = self;
  Escape = door.Escape;
  waittime = max((Escape.var_126cb2c6ab482f4e - gettime()) / 1000 - Escape.var_2687aca5dc3c5f0e, 0);

  if(Escape.var_4eea5dd195b08709) {
    door childthread function_1b9b2f094d8e1348();
  }

  door utility::waittill_notify_or_timeout("vehicle_squad_boarded", waittime);
  door function_3e2eda1dc6c29681();

  if(door.activity_instance) {
    door.activity_instance function_2e9b2ee3d0fa6ab3();
    door.activity_instance = undefined;
  }

  door setscriptablepartstate(#"ob_exfil_icon", #"close");
  door.var_ac36fadb480eab6f function_a6f1528fa9ee3b98("karm_wcshutdown_vtol_success");
  door function_cbfcc1fd7d9ea20a();
}

function private function_1b9b2f094d8e1348() {
  door = self;
  Escape = door.Escape;
  vtol = door.var_ac36fadb480eab6f;
  vtol endon(#"hash_915a90e39b3f6b5a");
  waitframe();
  var_2870ae57fdf631db = [];

  while(true) {
    foreach(player in level.players) {
      var_a0768b85b7d3965d = vtol function_2f2b9ae9cc19460a(player);

      if(var_a0768b85b7d3965d) {
        if(!arraycontains(var_2870ae57fdf631db, player)) {
          var_2870ae57fdf631db[var_2870ae57fdf631db.size] = player;
        }

        continue;
      }

      if(arraycontains(var_2870ae57fdf631db, player)) {
        var_2870ae57fdf631db = arrayremove(var_2870ae57fdf631db, player);
      }
    }

    foreach(player in var_2870ae57fdf631db) {
      squadmembers = player squad_utility::getsquadmembers(undefined, 1);
      var_eb2b1d5ca73154b9 = arrayremove(squadmembers, var_2870ae57fdf631db);

      if(!var_eb2b1d5ca73154b9.size) {
        Escape.var_126cb2c6ab482f4e = Escape.var_2687aca5dc3c5f0e * 1000 + gettime();

        if(door.activity_instance) {
          namespace_9085ae059032a84f::updatetimer(Escape.var_2687aca5dc3c5f0e, door.activity_instance);
        }

        params = spawnStruct();
        params.var_f6ce47423f26157d = door.nearbyplayers;
        params.var_969db1212237ded0 = 1;
        door function_bdd996dcad11441d(params);
        door notify(#"vehicle_squad_boarded");
        return;
      }
    }

    wait 0.2;
  }
}

function private function_3626b35950c85463() {
  door = self;
  Escape = door.Escape;
  Escape.var_56b295eb5735351b = [];
  door.var_2b04f42f93823c0c[door.var_2b04f42f93823c0c.size] = &function_7c1edfdc0e19c91a;
  var_735c179f1fa90996 = 3;
  var_f322d49bb961fef0 = level.exfildoors.exitradius * level.exfildoors.exitradius;
  var_cc2a7b3c090b156c = getgroundposition(door.origin, 5);
  objidpoolmanager::update_objective_setneutrallabel(door.objid, level.exfildoors.var_a08917991a2f537b);
  objidpoolmanager::function_b525bee82d7796da(door.objid, level.exfildoors.var_a08917991a2f537b);

  if(level.exfildoors.var_514046136b01e204) {
    Escape.chevrons = function_a017d1ec37595fa("sat_wc_drone_skyfall_chevron", var_cc2a7b3c090b156c, level.exfildoors.exitradius, 200, 0);
  }

  while(true) {
    var_8a0a46a36bdcefa7 = door.nearbyplayers ?? getplayersinradius(var_cc2a7b3c090b156c, 2000);
    var_13cd73f9af7ce853 = arrayremove(var_8a0a46a36bdcefa7, Escape.var_56b295eb5735351b);
    var_418b3dcdfe4acf33 = arrayremove(Escape.var_56b295eb5735351b, var_8a0a46a36bdcefa7);
    Escape.var_56b295eb5735351b = var_8a0a46a36bdcefa7;
    var_b81ac8fbb391202d = 0;

    foreach(player in var_418b3dcdfe4acf33) {
      player function_6434c6e5dd766b2();
    }

    foreach(player in var_8a0a46a36bdcefa7) {
      var_2f1652851ed9ad32 = player::isaliveandnotinlaststand(player);

      if(var_2f1652851ed9ad32 && distancesquared(player.origin, var_cc2a7b3c090b156c) <= var_f322d49bb961fef0) {
        if(!player.var_aa5f04ee6271ceef) {
          player.var_aa5f04ee6271ceef = gettime() + var_735c179f1fa90996 * 1000;
          player thread function_7c595f7713b04ce8(door);
          player thread function_438f8370a3c75c82();
        } else if(gettime() >= player.var_aa5f04ee6271ceef) {
          door function_e1f2c5f68a941ba9(player);
        }

        var_b81ac8fbb391202d = 1;
        continue;
      }

      if(player.var_aa5f04ee6271ceef) {
        player.var_aa5f04ee6271ceef = undefined;
      }
    }

    if(!var_b81ac8fbb391202d && gettime() > Escape.var_126cb2c6ab482f4e) {
      break;
    }

    wait 0.03;
  }
}

function private function_7c1edfdc0e19c91a() {
  foreach(player in self.Escape.var_56b295eb5735351b) {
    player notify(#"left_escape");
  }

  if(self.Escape.chevrons) {
    function_5c032763e371ab3d(self.Escape.chevrons);
    self.Escape.chevrons = undefined;
  }

  self notify(#"hash_e218144a2958d0f9");
}

function private seticonnames() {
  level.iconneutral = "waypoint_captureneutral";
  level.waypointcolors[level.iconneutral] = "neutral";
  level.waypointbgtype[level.iconneutral] = 0;
  level.waypointstring[level.iconneutral] = level.exfildoors.var_5b4212a9aa91aa5;
  level.waypointshader[level.iconneutral] = "icon_waypoint_dom_a";
  level.waypointpulses[level.iconneutral] = 0;
}

function private function_d1964064b2de9c30() {
  if(self.state != "capturing") {
    objidpoolmanager::update_objective_setneutrallabel(self.objid, level.exfildoors.var_17b5864fdda8cfc4);
    objidpoolmanager::function_b525bee82d7796da(self.objid, level.exfildoors.var_17b5864fdda8cfc4);
    self setscriptablepartstate(#"pulse", #"capturing");
    self.state = "capturing";
  }

  if(isDefined(self.zone)) {
    self.zone.var_f7d2329054571cf7 = 0;
    objidpoolmanager::objective_show_progress(self.zone.objidnum, 1);
  }

  self notify(self.state);
}

function private function_4be018a03b3a456a() {
  if(self.var_38711c96f60b694b) {
    return self getEye();
  }
}

function private function_b8d60681a17dfb9(player) {
  player endon(#"death_or_disconnect");
  player.var_38711c96f60b694b = 1;
  player.var_5cd415442d3a3551 = 1;
  player.var_22bd8935826c4bc5 = 1;
  player.var_bdeeca1e699ddbdb = 1;
  function_96f03754015567f0(player);

  if(!isDefined(player.s_exfil)) {
    player.s_exfil = {};
  }

  player.s_exfil.origin = self.origin;
  player val::set("exfil", "ignoreme", 1);
  player val::set("exfil", "freezecontrols", 1);
  player val::set("exfil", "damage", 0);
  player val::set("exfil", "weapon", 0);
  player val::set("exfil", "breath_system", 0);
  player val::set("exfil", "cg_drawcrosshair", 0);
  player val::set("exfil", "show_weapon_hud", 0);
  player cleardamageindicators();
  wait 0.35;
  player playerhide();

  if(self.var_633b95f115bcc581 && self.var_633b95f115bcc581.success) {
    player thread hud_message::showsplash(self.var_633b95f115bcc581.success);
  }

  wait 1.5;
  thread namespace_3a2a361a08f89b78::function_7945ba0143ab037d(player, self.var_953978ef0f995f86);
}

function private function_96f03754015567f0(var_aebd8f963fee2ac2) {
  if(!(isDefined(var_aebd8f963fee2ac2) && isDefined(self.var_633b95f115bcc581) && isDefined(self.var_633b95f115bcc581.var_a60f5f195ec135cb))) {
    return;
  }

  var_9dc00de0bc176b3c = var_aebd8f963fee2ac2 squad_utility::getsquadmembers();

  foreach(var_8a958389218cbbb3 in var_9dc00de0bc176b3c) {
    if(!isDefined(var_8a958389218cbbb3) || var_8a958389218cbbb3 == var_aebd8f963fee2ac2) {
      continue;
    }

    var_8a958389218cbbb3 thread hud_message::showsplash(self.var_633b95f115bcc581.var_a60f5f195ec135cb, undefined, var_aebd8f963fee2ac2);
  }
}

function private function_7786b5b197d1bda2(radius, splashname, optionalnumber, playerforplayercard) {
  if(!splashname) {
    return;
  }

  nearbyplayers = radius > 0 ? getplayersinradius(self.origin, radius) : self.nearbyplayers;

  foreach(player in nearbyplayers) {
    player thread hud_message::showsplash(splashname, optionalnumber, playerforplayercard);
  }
}

function private function_ef385881e5580ce9(origin, radius, dialogalias) {
  nearbyplayers = radius > 0 ? getplayersinradius(origin, radius) : self.nearbyplayers;
  level thread overlord::playevent(dialogalias, nearbyplayers);
}

function private function_a6f1528fa9ee3b98(dialogalias) {
  nearbyplayers = [];

  foreach(player in level.players) {
    var_a0768b85b7d3965d = function_a8ed7f4bb436e7a0(player);

    if(var_a0768b85b7d3965d) {
      nearbyplayers[nearbyplayers.size] = player;
    }
  }

  level thread overlord::playevent(dialogalias, nearbyplayers);
}

function private function_a85e95d446802804() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    nearby_ai = getaiarrayinradius(self.origin, 1000);

    foreach(ai in nearby_ai) {
      if(!isalive(ai)) {
        continue;
      }

      ground_ent = ai getgroundentity();

      if(!ground_ent || self != ground_ent && self.Ramp != ground_ent) {
        continue;
      }

      ai.var_a13bed1ac47e1b2c = 1;
      ai.forceannihilate = 1;
      ai kill();
    }

    wait 0.5;
  }
}

function private function_9e5a9b06c4753bf1(var_d15c475b9bab39c7) {
  var_8dd6fc446d76bd33 = teams::getsquadmates(var_d15c475b9bab39c7.team, var_d15c475b9bab39c7.sessionsquadid);

  foreach(squadmate in var_8dd6fc446d76bd33) {
    function_e1f2c5f68a941ba9(squadmate);
  }
}

function private function_e1f2c5f68a941ba9(var_d15c475b9bab39c7, bforce) {
  level endon(#"game_ended");
  self endon(#"death");

  if(function_26364526ada33046() && self.var_ac36fadb480eab6f) {
    var_f5bf2caa110f2670 = self.var_ac36fadb480eab6f.var_483bccf32e1bde08;
  }

  if(!bforce) {
    if(self.state != "escape" && !var_f5bf2caa110f2670) {
      return;
    }

    if(var_d15c475b9bab39c7.var_5cd415442d3a3551) {
      return;
    }
  }

  if(var_d15c475b9bab39c7) {
    var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();
    thread function_b8d60681a17dfb9(var_d15c475b9bab39c7);
    var_d15c475b9bab39c7 notifyonplayercommandremove("cancel_door_use", "-usereload");
    var_d15c475b9bab39c7 notifyonplayercommandremove("cancel_door_use", "-activate");

    if(getdvarint(@ "hash_38b0507d605cedaa", var_bee88dc45b24de19.var_479717f90758fb9b ?? 0)) {
      function_9e5a9b06c4753bf1(var_d15c475b9bab39c7);
    }
  }

  foreach(player in level.players) {
    self enablescriptablepartplayeruse(#"interact", player);
  }

  self.var_ff3959095054d01b = 0;
  self.var_bbea3f1552a77f9--;

  if(!function_26364526ada33046()) {
    function_9ae78bd779e6c9a();
  }

  if(self.var_bbea3f1552a77f9 >= 1 || level.exfildoors.unlimitedescapes) {
    return;
  }

  self notify(#"hash_e218144a2958d0f9");
}

function function_cf2ec10942d5bbfb() {
  assert(arraycontains(level.exfildoors.var_ae6c2f1d694981e5, self));
  level.exfildoors.var_331d2015f72be573--;
  level.exfildoors.locations[level.exfildoors.locations.size] = self.location;
  level.exfildoors.var_ae6c2f1d694981e5 = arrayremove(level.exfildoors.var_ae6c2f1d694981e5, self);
  objidpoolmanager::returnobjectiveid(self.objid);
  self delete();
}

function private close_doors(doors) {
  foreach(door in doors) {
    door function_be76c213a346fa5f("closed");
  }
}

function private function_9a298dcd436e686(user) {
  user endon(#"interaction_complete");

  if(self.state != "escape") {
    return;
  }

  self.var_ff3959095054d01b = 1;

  foreach(player in level.players) {
    if(player != user) {
      self disablescriptablepartplayeruse(#"interact", player);
    }
  }

  user notifyonplayercommand("cancel_door_use", "-usereload");
  user notifyonplayercommand("cancel_door_use", "-activate");

  if(user useButtonPressed(1)) {
    user utility::waittill_any("cancel_door_use", "death_or_disconnect");
  }

  self.var_ff3959095054d01b = 0;
  user notifyonplayercommandremove("cancel_door_use", "-usereload");
  user notifyonplayercommandremove("cancel_door_use", "-activate");

  foreach(player in level.players) {
    if(player != user) {
      self enablescriptablepartplayeruse(#"interact", player);
      continue;
    }

    if(isDefined(user)) {
      thread function_77c8cc36db9960f2(user);
    }
  }
}

function private function_77c8cc36db9960f2(player) {
  player endon(#"death_or_disconnect");
  self endon(#"deleted");
  self disablescriptablepartplayeruse(#"interact", player);
  wait 0.5;

  if(!self.var_ff3959095054d01b) {
    self enablescriptablepartplayeruse(#"interact", player);
  }
}

function private function_cea3e3ddf925aba1() {
  self endon(#"death_or_disconnect");
  var_8ceb03bcd308e92e = 0;
  var_a0559c761d5a74bb = 10;
  var_33f5b5f4851b6009 = 6;
  var_6dd96f4faff41856 = 0;
  self setclientomnvar("ui_br_bink_overlay_state", var_a0559c761d5a74bb);
  utility::hidehudenable();
  self playsoundtoplayer("bik_jup_ob_teleport", self);
  self setsoundsubmix("jup_ob_endgame", 0.1);

  if(getdvarint(@ "hash_8666e0ca4158983a", 1)) {
    level thread game_utility::fadetoblackforplayerkeepui(self, 1, 1);
    game_utility::function_d4ba0aa63f12e375(1);
    wait 1;
  } else {
    self playcinematicforplayer(level.exfildoors.var_c36cdf715f663ae3, 1, var_6dd96f4faff41856);
    wait var_33f5b5f4851b6009 - 0.1;
    level thread game_utility::fadetoblackforplayer(self, 1, 0.1);
    wait 0.1;
    self stopcinematicforplayer();
  }

  utility::hidehuddisable();
  self setclientomnvar("ui_br_bink_overlay_state", var_8ceb03bcd308e92e);
}

function private function_52e96fadcc0be567(reason) {
  switch (reason) {
    case 0:

      iprintlnbold(self.name + "<dev string:x9e>");

      break;
    case 1:

      iprintlnbold(self.name + "<dev string:xc2>");

      break;
    case 2:

      iprintlnbold(self.name + "<dev string:xe2>");

      break;
  }
}

function private function_3191d4d791f1823f() {
  devgui::function_9082edeb5db93280("<dev string:x106>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x116>", "<dev string:x139>", &function_3aa9d52d5370662b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x14d>", "<dev string:x165>", &function_89b6eef19befd94a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x17b>", "<dev string:x184>", &function_ccb39f6d6020d25, 1);

  foreach(var_504dc8ee4896eefd in level.var_917d61e410605e76) {
    var_504dc8ee4896eefd function_830e072dba77380e();
    devgui::function_cd4e263c1f3018ae("<dev string:x193>" + var_504dc8ee4896eefd.name, "<dev string:x1a0>" + var_504dc8ee4896eefd.name, &function_9e5873c0f4ce074);
  }

  devgui::function_77df7fe7dd273e10();
}

function function_830e072dba77380e() {
  if(!isDefined(self.name)) {
    if(!isDefined(level.var_17493d1b4d4a2a83)) {
      level.var_17493d1b4d4a2a83 = 0;
    }

    self.name = "<dev string:x1a7>" + level.var_17493d1b4d4a2a83;
    level.var_17493d1b4d4a2a83++;
  }
}

function private function_89b6eef19befd94a() {
  level.exfildoors.unlimitedescapes = !level.exfildoors.unlimitedescapes;
}

function private function_3aa9d52d5370662b() {
  var_f79e356c67a435ea = function_fbf793c284a15f01();

  foreach(player in level.players) {
    player setOrigin(var_f79e356c67a435ea.origin + (50, 50, 100));
  }
}

function private function_ccb39f6d6020d25() {
  while(true) {
    foreach(spawnpoint in level.var_917d61e410605e76) {
      debug::sphere(spawnpoint.origin, 500, "<dev string:x1ae>");
    }

    foreach(door in level.exfildoors.var_ae6c2f1d694981e5) {
      debug::sphere(spawnpoint.origin, 500, "<dev string:x1b3>");
    }

    wait 5;
  }
}

function private function_15f5ac6f0d1177e0() {
  while(true) {
    if(getdvarint(@ "hash_f9895c9faea5e623")) {
      if(level.var_917d61e410605e76.size == 0) {
        level.var_917d61e410605e76[0] = {
          #type: "<dev string:x1b9>", #angles: level.players[0].angles, #origin: level.players[0].origin
        };
      }

      location = undefined;

      switch (getdvarint(@ "hash_f9895c9faea5e623")) {
        case 2:
          location = function_f20a3e246a0dc3a4(0);
          break;
        case 3:
          location = function_a1d1fa998d75b529(0);
          break;
        case 4:
          location = function_d56ad752a55da575(0);
          break;
        case 5:
          location = function_db1bae95882b9509(0);
          break;
        case 6:
          location = function_f5ad4cfd4f9e1ab3(0);
          break;
        case 7:
          location = function_36e6cf100643b1da();
          var_a315d0ec3efaa312 = 1;
          break;
      }

      if(isDefined(location) && !location.var_cd7af441bddb395e) {
        level.var_5b1aa9671f69f4e9[location.regiondifficulty]++;
        level notify("<dev string:x1c1>" + location.name);
        level thread function_548d846a92c6c16f(location, var_a315d0ec3efaa312 ? "<dev string:x1d2>" : undefined, {
          #selectedplayers: level.players
        });
      }

      setDvar(@ "hash_f9895c9faea5e623", 0);
    }

    waitframe();
  }
}

function private function_cc460da53f6000ae() {
  while(true) {
    if(getdvarint(@ "hash_a92084919397a6d5")) {
      door = undefined;

      switch (getdvarint(@ "hash_a92084919397a6d5")) {
        case 1:
          dist = 2147483647;

          foreach(player in level.players) {
            foreach(var_1e01190bab8f3ff5 in level.exfildoors.var_ae6c2f1d694981e5) {
              var_5b23ce381dc8a1df = distancesquared(var_1e01190bab8f3ff5.origin, player.origin);

              if(var_5b23ce381dc8a1df < dist) {
                dist = var_5b23ce381dc8a1df;
                door = var_1e01190bab8f3ff5;
              }
            }
          }

          break;
        case 2:
          dist = 0;

          foreach(player in level.players) {
            foreach(var_1e01190bab8f3ff5 in level.exfildoors.var_ae6c2f1d694981e5) {
              var_5b23ce381dc8a1df = distancesquared(var_1e01190bab8f3ff5.origin, player.origin);

              if(var_5b23ce381dc8a1df > dist) {
                dist = var_5b23ce381dc8a1df;
                door = var_1e01190bab8f3ff5;
              }
            }
          }

          break;
      }

      if(door) {
        foreach(player in level.players) {
          door thread function_e1f2c5f68a941ba9(player, 1);
        }
      }

      setDvar(@ "hash_a92084919397a6d5", 0);
    }

    waitframe();
  }
}

function private function_f20a3e246a0dc3a4(var_af7892f4eaf4beb6 = 1) {
  var_c3a1b6e3b764a4e5 = 2147483647;
  var_17011eaaeed2dd22 = 0;

  foreach(player in level.players) {
    if(!isalive(player) || player.sessionstate != "playing") {
      continue;
    }

    foreach(index, location in level.var_917d61e410605e76) {
      dist = distancesquared(player.origin, location.origin);

      if(dist < var_c3a1b6e3b764a4e5) {
        var_c3a1b6e3b764a4e5 = dist;
        var_17011eaaeed2dd22 = index;
      }
    }
  }

  location = level.var_917d61e410605e76[var_17011eaaeed2dd22];

  if(var_af7892f4eaf4beb6) {
    level.var_917d61e410605e76[var_17011eaaeed2dd22] = undefined;

    if(isint(var_17011eaaeed2dd22)) {
      function_cdc669dbc8ea2101(level.var_917d61e410605e76);
    }
  }

  return location;
}

function private function_a1d1fa998d75b529(var_af7892f4eaf4beb6 = 1) {
  var_a762560fad02f5ea = 0;
  var_17011eaaeed2dd22 = 0;

  foreach(index, location in level.var_917d61e410605e76) {
    var_c3a1b6e3b764a4e5 = 2147483647;

    foreach(player in level.players) {
      if(!isalive(player) || player.sessionstate != "playing") {
        continue;
      }

      dist = distancesquared(player.origin, location.origin);

      if(dist < var_c3a1b6e3b764a4e5) {
        var_c3a1b6e3b764a4e5 = dist;
      }
    }

    if(var_c3a1b6e3b764a4e5 > var_a762560fad02f5ea) {
      var_17011eaaeed2dd22 = index;
      var_a762560fad02f5ea = var_c3a1b6e3b764a4e5;
    }
  }

  location = level.var_917d61e410605e76[var_17011eaaeed2dd22];

  if(var_af7892f4eaf4beb6) {
    level.var_917d61e410605e76[var_17011eaaeed2dd22] = undefined;

    if(isint(var_17011eaaeed2dd22)) {
      function_cdc669dbc8ea2101(level.var_917d61e410605e76);
    }
  }

  return location;
}

function private function_d56ad752a55da575(var_af7892f4eaf4beb6 = 1) {
  var_da5572bd395e3a48 = (0, 0, 0);

  foreach(player in level.players) {
    if(!isalive(player) || player.sessionstate != "playing") {
      continue;
    }

    var_da5572bd395e3a48 += player.origin;
  }

  var_1059d3f07dd005a8 = var_da5572bd395e3a48 / level.players.size;
  var_c3a1b6e3b764a4e5 = 2147483647;

  foreach(index, location in level.var_917d61e410605e76) {
    dist = distancesquared(var_1059d3f07dd005a8, location.origin);

    if(dist < var_c3a1b6e3b764a4e5) {
      var_c3a1b6e3b764a4e5 = dist;
      var_17011eaaeed2dd22 = index;
    }
  }

  location = level.var_917d61e410605e76[var_17011eaaeed2dd22];

  if(var_af7892f4eaf4beb6) {
    level.var_917d61e410605e76[var_17011eaaeed2dd22] = undefined;

    if(isint(var_17011eaaeed2dd22)) {
      function_cdc669dbc8ea2101(level.var_917d61e410605e76);
    }
  }

  return location;
}

function function_db1bae95882b9509(var_af7892f4eaf4beb6 = 1) {
  locationindex = randomint(level.var_917d61e410605e76.size);
  location = level.var_917d61e410605e76[locationindex];

  if(var_af7892f4eaf4beb6) {
    level.var_917d61e410605e76[locationindex] = undefined;

    if(isint(locationindex)) {
      function_cdc669dbc8ea2101(level.var_917d61e410605e76);
    }
  }

  return location;
}

function function_411eb495addeeaf(tier) {
  foreach(spawnpoint in level.var_917d61e410605e76) {
    if(isDefined(tier)) {
      var_72b4ca1d3d3eaa28 = region_difficulty_manager::function_47a7775777a42d1b(spawnpoint.origin);

      if(tier != var_72b4ca1d3d3eaa28) {
        continue;
      }
    }

    location = spawnpoint;
    break;
  }

  return location;
}

function private function_f5ad4cfd4f9e1ab3(var_af7892f4eaf4beb6 = 1) {
  locationindex = randomint(level.var_917d61e410605e76.size);
  location = level.var_917d61e410605e76[locationindex];
  var_f5776f2067167127 = getDvar(@ "hash_81ca96992c7e2ee8", "");

  foreach(index, spawnpoint in level.var_917d61e410605e76) {
    if(var_f5776f2067167127 != "" && spawnpoint.script_label != var_f5776f2067167127) {
      continue;
    }

    location = spawnpoint;
    locationindex = index;
    break;
  }

  if(var_af7892f4eaf4beb6) {
    level.var_917d61e410605e76[locationindex] = undefined;

    if(isint(locationindex)) {
      function_cdc669dbc8ea2101(level.var_917d61e410605e76);
    }
  }

  return location;
}

function private function_c77af03178f373f9(var_af7892f4eaf4beb6 = 1) {
  mincount = 2147483647;
  var_219c2274fc1112f7 = undefined;

  foreach(region, count in level.var_5b1aa9671f69f4e9) {
    if(count == level.var_c9beb633f5fe093f[region]) {
      continue;
    }

    if(count < mincount) {
      mincount = count;
      var_219c2274fc1112f7 = region;
    }
  }

  if(!isDefined(var_219c2274fc1112f7)) {
    return;
  }

  foreach(locationindex, spawnpoint in level.var_917d61e410605e76) {
    region = region_difficulty_manager::function_e95a73996d4d3229(spawnpoint.origin);

    if(region == var_219c2274fc1112f7) {
      if(var_af7892f4eaf4beb6) {
        level.var_917d61e410605e76[locationindex] = undefined;

        if(isint(locationindex)) {
          function_cdc669dbc8ea2101(level.var_917d61e410605e76);
        }
      }

      return spawnpoint;
    }
  }
}

function private function_36e6cf100643b1da() {
  if(isDefined(level.var_96002a70c283f1c9)) {
    return level.var_96002a70c283f1c9.var_dedc7dcd0dafaf3d;
  }
}

function private function_ca13d10a517de0f1() {
  wait 10;
}

function private function_faf5430998076cbf(params) {
  foreach(player in level.players) {
    player function_ee8d38a1cf99b120();
  }
}

function private function_ee8d38a1cf99b120() {
  var_f84752badbf8bf5d = 1;
  var_c3a1b6e3b764a4e5 = undefined;
  var_6e39d2e37964ad1d = undefined;

  if(var_f84752badbf8bf5d) {
    var_9ee13a62600efc47 = region_difficulty_manager::function_47a7775777a42d1b(self.origin);
  }

  foreach(door in level.exfildoors.var_ae6c2f1d694981e5) {
    if(var_f84752badbf8bf5d) {
      var_bcb149c3b4205e6a = region_difficulty_manager::function_47a7775777a42d1b(door.origin);

      if(var_9ee13a62600efc47 != var_bcb149c3b4205e6a) {
        continue;
      }
    }

    dist = distancesquared(self.origin, door.origin);

    if(!isDefined(var_6e39d2e37964ad1d) || dist < var_c3a1b6e3b764a4e5) {
      var_c3a1b6e3b764a4e5 = dist;
      var_6e39d2e37964ad1d = door;
    }
  }

  if(var_6e39d2e37964ad1d) {
    scriptableindex = var_6e39d2e37964ad1d getscriptableindex();
    calloutmarkerping::function_920a63c06abdefe8(scriptableindex);
  }
}

function private function_17fa59bd27909396(spawnlocation, spawnangle) {
  door = self;
  exfildoors = level.exfildoors;
  spawndata = spawnStruct();
  spawndata.origin = spawnlocation;
  spawndata.angles = spawnangle;
  spawndata.spawntype = "GAME_MODE";
  spawndata.script_vehiclebundle = door.var_4ef8b1fc3b33bbc1 ?? exfildoors.var_4ef8b1fc3b33bbc1;
  spawndata.var_8e91d3ada982e3ef = (1, 0.25, 0.5);
  spawndata vehicle_spawn::prevent_respawn();
  vtol = undefined;
  var_ace202d0c6b9306a = 0;
  var_bb60aeee8f840bbb = exfildoors.var_50dc848530b474de;

  while(!isDefined(vtol)) {
    if(var_bb60aeee8f840bbb) {
      vehicle_tracking::function_4f76f5b4541acef1();
    }

    vtol = spawndata vehicle::function_dcbcdc00863e94d6();

    if(isDefined(vtol)) {
      break;
    }

    if(var_bb60aeee8f840bbb) {
      vehicle_tracking::reserve_vehicle();
    }

    var_ace202d0c6b9306a++;
    logstring("==OB Exfil: Vehicle failed to spawn at " + spawndata.origin + ". Attempts: " + var_ace202d0c6b9306a);
    wait 1;
  }

  vtol.var_d543261e69382d13 = 0;
  vtol.var_b1e7f946abc78a83 = 10000;
  vtol.dontspawnhusk = 1;
  vtol.Ramp = vtol function_77dc155be868034b();
  vtol.handleeventcallback = &function_a8ae0b816e361bb8;
  vtol.script_disconnectpaths = 1;
  vtol.exfilhelicopter = 1;
  vtol.var_d34e98a0d20117db = 1;
  vtol.var_4efa4e2adc37ef3[#"hash_414fb3731e9bfb98"] = 1;
  vtol.var_fa5c4117855bfaf7 = spawn("trigger_box", vtol.origin, 0, (267, 65, 50), (267, 65, 50));
  vtol.var_fa5c4117855bfaf7 enablelinkTo();
  vtol.var_fa5c4117855bfaf7 linkTo(vtol, "tag_origin", (-97, 0, -75), (0, 0, 0));
  thread trigger::makeenterexittrigger(vtol.var_fa5c4117855bfaf7, &function_ecc108b632e98979, &function_c5320e45c1c09fcf, undefined, undefined, &function_3558142dc320f639);
  vtol.var_2164fe73eb509331 = spawn("trigger_box", vtol.origin, 0, (190, 50, 50), (190, 50, 50));
  vtol.var_2164fe73eb509331 enablelinkTo();
  vtol.var_2164fe73eb509331 linkTo(vtol, "tag_origin", (-50, 0, -75), (0, 0, 0));
  thread trigger::makeenterexittrigger(vtol.var_2164fe73eb509331, &function_816050cea2f08017, &function_ffbc472eb944c28b, undefined, undefined, &function_3558142dc320f639);

  if(getdvarint(@ "hash_2c8adcb66604a5f2", 0) == 0) {
    vtol.var_8726d0249a96d9d9 = [];
    vtol.var_8726d0249a96d9d9[0] = {
      #height: 150, #radius: 150, #offset: (0, 0, -135)
    };
    vtol.var_8726d0249a96d9d9[1] = {
      #height: 150, #radius: 150, #offset: (240, 0, -125)
    };
    vtol.var_8726d0249a96d9d9[2] = {
      #height: 150, #radius: 150, #offset: (-240, 0, -135)
    };
    vtol.var_8726d0249a96d9d9[3] = {
      #height: 100, #radius: 195, #offset: (-580, 0, -20)
    };
    vtol.var_8726d0249a96d9d9[4] = {
      #height: 100, #radius: 75, #offset: (140, -390, -30)
    };
    vtol.var_8726d0249a96d9d9[5] = {
      #height: 100, #radius: 75, #offset: (140, 390, -30)
    };
  }

  vtol function_d2b8ee2e1275daaf(1);
  vtol forcenetfieldhighlod(1);
  vtol vehicle_damage::set_can_damage(0);
  vehicle_interact::allow_use(vtol, 0);

  if(isDefined(vtol getscriptablepartstate(#"vehicle_active_camo_fx", 0))) {
    vtol setscriptablepartstate(#"vehicle_active_camo_fx", #"camo_fx_on", 0);
  }

  if(vtol.Ramp) {
    vtol.Ramp hide();
  }

  vtol thread function_c851f13a9a4f6a4d();
  vtol.var_d6960a7ffeb57bb = door.var_d6960a7ffeb57bb;
  return vtol;
}

function private function_8a09ef6f4b91eb5d() {
  var_2cd58d9e37ad3788 = getdvarint(@ "hash_ab8956c864b4d3a4", self.var_d6960a7ffeb57bb.var_6c2c71716cbaeb4) ?? 0;
  return var_2cd58d9e37ad3788;
}

function private function_3d45358b15a889e4() {
  var_3c74fb0073081612 = getdvarint(@ "hash_c64dbbac911fb138", self.var_d6960a7ffeb57bb.var_449846521333c31b) ?? 0;
  return var_3c74fb0073081612;
}

function private function_fdc2f0d287a9abc4() {
  if(isDefined(self.var_8a41b6dfbb17096c)) {
    return;
  }

  vehicle_code::vehicle_remove_navobstacle();
  var_8d6fa17fc906e338 = (315, 70, 42.5);
  var_5969dfe38149ffda = (85, 0, -197);
  var_5969dfe38149ffda = rotatevector(var_5969dfe38149ffda, self.angles);
  self.var_8a41b6dfbb17096c = createnavobstaclebybounds(self.origin + var_5969dfe38149ffda, var_8d6fa17fc906e338, self.angles);
}

function private function_f40905d3563194d2() {
  if(!isDefined(self.var_8a41b6dfbb17096c)) {
    return;
  }

  destroynavobstacle(self.var_8a41b6dfbb17096c);
  self.var_8a41b6dfbb17096c = undefined;
}

function function_d87b8abe983d8b3c() {
  vtol = self;
  var_d6960a7ffeb57bb = vtol.var_d6960a7ffeb57bb;
  var_ace665dbb1517dbc = (132, 60, -120);
  var_8552c6b64e1033c7 = (132, 90, -120);
  var_fbacd16f6d8cded = (132, -60, -120);
  var_4f61c55b917fc544 = (132, -90, -120);
  var_eb3485451060e57a = (-330, 30, -160);
  var_dbb738a1f06ab361 = (-370, 30, -140);
  var_fe417252bee72e2b = (-330, -30, -160);
  var_3b0f81c6157d0a7e = (-370, -30, -140);
  var_c61524571115d9a = (-330, 0, -160);
  var_90a8f6032fe2b301 = (-370, 0, -140);
  var_97a796626baef1fa = [];
  var_97a796626baef1fa[0] = {
    #var_ee619f7676464495: 1, #var_718f23a0cfe40159: var_ace665dbb1517dbc, #var_f9caa0c7d20e7548: var_8552c6b64e1033c7, #var_25bd03382414a6be: "traverse_vtol_front_left"};
  var_97a796626baef1fa[1] = {
    #var_ee619f7676464495: 1, #var_718f23a0cfe40159: var_fbacd16f6d8cded, #var_f9caa0c7d20e7548: var_4f61c55b917fc544, #var_25bd03382414a6be: "traverse_vtol_front_right"};
  var_97a796626baef1fa[2] = {
    #var_ee619f7676464495: 1, #var_718f23a0cfe40159: var_eb3485451060e57a, #var_f9caa0c7d20e7548: var_dbb738a1f06ab361, #var_25bd03382414a6be: "traverse_vtol_rear_left_ramp"};
  var_97a796626baef1fa[3] = {
    #var_ee619f7676464495: 1, #var_718f23a0cfe40159: var_fe417252bee72e2b, #var_f9caa0c7d20e7548: var_3b0f81c6157d0a7e, #var_25bd03382414a6be: "traverse_vtol_rear_right_ramp"};
  var_97a796626baef1fa[4] = {
    #var_ee619f7676464495: 1, #var_718f23a0cfe40159: var_c61524571115d9a, #var_f9caa0c7d20e7548: var_90a8f6032fe2b301, #var_25bd03382414a6be: "traverse_vtol_rear_middle_ramp"};

  foreach(var_141cda84753ffccf in var_97a796626baef1fa) {
    var_141cda84753ffccf.var_718f23a0cfe40159 = coordtransform(var_141cda84753ffccf.var_718f23a0cfe40159, vtol.origin, vtol.angles);
    var_141cda84753ffccf.var_f9caa0c7d20e7548 = coordtransform(var_141cda84753ffccf.var_f9caa0c7d20e7548, vtol.origin, vtol.angles);
    var_141cda84753ffccf.var_f9caa0c7d20e7548 = getgroundposition(var_141cda84753ffccf.var_f9caa0c7d20e7548, 8);
  }

  return {
    #var_97a796626baef1fa: var_97a796626baef1fa, #var_94d8b3084a534b9a: (0, 0, 0), #var_5576c1583c24ff1: (0, 0, -6), #var_731d5d106a9fdcbd: "tag_origin", #var_e976814839225a7c: var_d6960a7ffeb57bb.var_e976814839225a7c ?? ["walkable_vtol_open_doors_navmesh"]
  };
}

function private function_c851f13a9a4f6a4d() {
  level endon(#"game_ended");
  self endon(#"vehicle_deleted");
  self waittill(#"death");
  level function_1fa2bbb515a1f68d(self);
}

function private function_77dc155be868034b() {
  var_c2e1e07fa4abfd = self gettagorigin("tag_ramp_lower_animate");
  var_188150528118979a = self gettagangles("tag_ramp_lower_animate");
  Ramp = spawn("script_model", var_c2e1e07fa4abfd);
  Ramp.angles = var_188150528118979a;
  Ramp setModel(%"veh_sat_mil_air_vtol_buzzard_ramp_lower");
  Ramp linkTo(self, "tag_ramp_lower_animate");
  Ramp.parent = self;
  return Ramp;
}

function private function_a8ae0b816e361bb8(vehicle) {
  if(!isalive(vehicle) || vehicle.var_bad412d3e38a976c) {
    return;
  }

  var_5f016f347a324626 = self vehicle_getspeed();
  var_5f016f347a324626 = max(var_5f016f347a324626, self.veh_speed);

  if(var_5f016f347a324626 == 0) {
    return;
  }

  vehicle_occupancy::eject_all_occupants(vehicle);
  vehicle.var_bad412d3e38a976c = 1;
  vehicle.dontspawnhusk = 1;

  if(vehicle vehicle::is_killstreak()) {
    vehicle dodamage(vehicle.health + 20000, self.origin, vehicle, vehicle, "MOD_CRUSH");
    return;
  }

  vehicle thread vehicle::explode();
}

function private function_3558142dc320f639(var_11bf9622e9646279, trigger, payload) {
  return !isPlayer(var_11bf9622e9646279);
}

function private function_2937e4590f303c3f(player, trigger) {
  exfildoors = level.exfildoors;

  if(exfildoors.var_60734f62429a2944) {
    player val::set("exfil_site", "remote_killstreaks", 0);
  }
}

function private function_15074e0577870941(player, trigger) {
  exfildoors = level.exfildoors;

  if(exfildoors.var_60734f62429a2944) {
    player val::reset_all("exfil_site");
  }
}

function private function_ecc108b632e98979(player, trigger, payload) {
  exfildoors = level.exfildoors;

  if(player.isjuggernaut) {
    player notify(#"hash_a0fa485c49c43c68");
  }

  if(player.var_e39ecdb6e8092826 || player.var_946d3fe38a85ecfb) {
    player notify(#"hash_9e92eb1b45c48f84");
  }

  if(exfildoors.var_60734f62429a2944) {
    player val::set("exfil_vehicle_interior", "remote_killstreaks", 0);
  }
}

function private function_c5320e45c1c09fcf(player, trigger, payload) {
  exfildoors = level.exfildoors;

  if(exfildoors.var_60734f62429a2944) {
    player val::reset_all("exfil_vehicle_interior");
  }
}

function private function_816050cea2f08017(player, trigger) {
  player notify(#"hash_d8725ad85fbf3e0a");
  player.var_800c49fd6b078495 = trigger;

  if(!isai(player)) {
    function_89182a274183f293("exfil_vtol", "exfil_vtol", player);
  }
}

function private function_ffbc472eb944c28b(player, trigger) {
  regiondifficulty = region_difficulty_manager::function_e95a73996d4d3229(player.origin);

  switch (regiondifficulty) {
    case #"hash_5343b465e56ec9a4":
    case #"hash_651f76c0ad6741ec":
    case #"hash_c0250ffc2e87f2ff":
    case #"hash_c02510fc2e87f492":
      state = "cradle";
      break;
    case #"hash_7bb2cd766703d463":
    case #"hash_af83e47edfa8900a":
    default:
      state = "";
      break;
  }

  player.var_800c49fd6b078495 = undefined;

  if(!isai(player)) {
    function_89182a274183f293("exfil_vtol", state, player);
  }
}

function private function_75928ee6f4d0de21() {
  level endon(#"game_ended");
  self endon(#"death");
  door = self;
  vtol = door.var_ac36fadb480eab6f;
  vspeed = 35;
  var_e4f9a53ece7ae94c = 15;
  var_abb785baec72fb75 = 15;
  targetlocation = door.origin + (0, 0, 2000);
  function_7786b5b197d1bda2(door.notifyradius, door.var_633b95f115bcc581.var_3a9ae7a2fb4ec01f);
  targetangle = targetlocation - vtol.origin;
  targetangle = vectortoyaw(targetangle);
  vtol vehicle_helisetai(targetlocation, vspeed, var_e4f9a53ece7ae94c, var_abb785baec72fb75, 1, 1, targetangle, 0, 0, 1, 0, 0, 1);
  vtol sethoverparams(50, 25, 25);
  vtol setrotorsactive(1);
  vtol vehicle_turnengineon();
  vtol setscriptablepartstate(#"engine", #"on_all");
  vtol setscriptablepartstate(#"thrusters", #"Horizontal");
  vtol setscriptablepartstate(#"flaps", #"off", 0);
  wait 2;
  vtol setscriptablepartstate(#"blinking_lights", #"on");
  vtol setscriptablepartstate(#"interior_light", #"on");
  vtol setscriptablepartstate(#"vehicle_active_camo_fx", #"camo_fx_deactivate", 0);

  if(vtol.Ramp) {
    vtol.Ramp show();
  }

  vtol setneargoalnotifydist(300);
  vtol waittill(#"near_goal");
  vtol setscriptablepartstate(#"engine", #"on_main");
  vtol setscriptablepartstate(#"thrusters", #"dynamic");
  vtol setscriptablepartstate(#"flaps", #"on", 0);
  wait 1;
  vtol.arrived = 1;
  vtol notify(#"hash_ffe5f1f7b574f79");
}

function private function_931ccc9722ea96fa() {
  door = self;
  vtol = door.var_ac36fadb480eab6f;
  vtol notify(#"hash_780f82c83670a780");
  var_42592891171d932e = 170;
  vspeed = 20;
  var_e4f9a53ece7ae94c = 5;
  targetlocation = door.origin;
  vhalfsize = vtol getboundshalfsize();
  var_1b92ca70b0f342e2 = max(vhalfsize[0], vhalfsize[1]);
  var_32e93593037511ed = function_d7b4b95f667bee27(targetlocation, var_1b92ca70b0f342e2 / 2, 8);
  targetlocation = (targetlocation[0], targetlocation[1], var_32e93593037511ed[2] + var_42592891171d932e);
  targetangle = targetlocation - var_32e93593037511ed;
  targetyaw = vectortoyaw(targetangle);

  if(getdvarint(@ "hash_d45cefb383219de5", 0)) {
    debug::sphere(targetlocation, 40, (0, 0, 1), 5);
    debug::sphere(var_32e93593037511ed, 40, (0, 1, 0), 5);
  }

  vtol vehicle_setspeed(vspeed, var_e4f9a53ece7ae94c);
  vtol setyawspeed(45, 45, 45, 0.1);
  vtol setgoalyaw(targetyaw);
  vtol settargetyaw(targetyaw);
  vtol function_d2b8ee2e1275daaf(0);
  wait 2;
  vtol setvehgoalpos(targetlocation, 1);
  vtol sethoverparams(0, 0, 0);

  if(self.var_c990964cb2f53594) {
    vtol setscriptablepartstate(#"doors", #"open");
  }

  vtol setscriptablepartstate(#"landing_gear", #"down");
  vtol setneargoalnotifydist(100);
  vtol thread function_58d4ddb498e494ae({
    #angles: targetangle, #origin: targetlocation
  });
  vtol thread function_ded1f3fe1967bccb();
  vtol waittill(#"near_goal");

  if(self.var_3a0e43b5edb33018) {
    self.var_3a0e43b5edb33018.origin = self.origin;
    self.var_3a0e43b5edb33018.angles = self.angles;
  }

  vtol setscriptablepartstate(#"Ramp", #"open");
  playsoundatpos(vtol.origin + (0, 0, 15), #"hash_96022d8ebda73f5a");
  wait 3;
  vtol.var_483bccf32e1bde08 = 1;
  vtol setscriptablepartstate(#"engine", #"on_main");

  if(door function_8a09ef6f4b91eb5d()) {
    var_64c171931e723d1f = vtol.var_d6960a7ffeb57bb.var_ad801995e84e31ae ?? &function_d87b8abe983d8b3c;
    var_8d423848a1600df0 = vtol[[var_64c171931e723d1f]]();
    vtol exfil::function_8ae9818165e25a9c(var_8d423848a1600df0);
  }

  if(door function_3d45358b15a889e4()) {
    vtol function_fdc2f0d287a9abc4();
  }

  vtol notify(#"hash_19f697232ebf42c9");
  vtol.var_4be12b2a01c4eefe = 1;
}

function private function_5834d41ef8114db8() {
  vtol = self;
  a_players = getplayersinradius(vtol.origin + (0, 0, -125), 300);

  foreach(player in a_players) {
    v_dir = vectornormalize2(player.origin - vtol.origin);
    player knockback(v_dir, 2000, 0);
  }
}

function private function_65faa6ea05f0c11e(target_location) {
  vtol = self;

  foreach(var_6e28fb483cbd8d4d in vtol.var_8726d0249a96d9d9) {
    var_6e28fb483cbd8d4d.origin = coordtransform(var_6e28fb483cbd8d4d.offset, vtol.origin, vtol.angles);
  }

  a_players = getplayersinradius(vtol.origin + (0, 0, -125), 1000);

  if(getdvarint(@ "hash_d45cefb383219de5", 0)) {
    debug::sphere(vtol.origin + (0, 0, -125), 600, (1, 0, 0), 0.1);

    foreach(var_6e28fb483cbd8d4d in vtol.var_8726d0249a96d9d9) {
      debug::cylinder(var_6e28fb483cbd8d4d.origin, var_6e28fb483cbd8d4d.origin - (0, 0, var_6e28fb483cbd8d4d.height), var_6e28fb483cbd8d4d.radius, (0, 1, 0), 0.1);
    }
  }

  foreach(player in a_players) {
    if(!isalive(player) || player.sessionstate != "playing") {
      continue;
    }

    foreach(var_6e28fb483cbd8d4d in vtol.var_8726d0249a96d9d9) {
      dist_sqr = distance2dsquared(player.origin, var_6e28fb483cbd8d4d.origin);
      var_7629c4a11b0d7252 = player.origin[2] <= var_6e28fb483cbd8d4d.origin[2];
      var_599e4e171ce96052 = player.origin[2] >= var_6e28fb483cbd8d4d.origin[2] - var_6e28fb483cbd8d4d.height;

      if(var_7629c4a11b0d7252 && var_599e4e171ce96052 && dist_sqr <= var_6e28fb483cbd8d4d.radius * var_6e28fb483cbd8d4d.radius) {
        v_dir = vectornormalize2(player.origin - vtol.origin);
        player knockback(v_dir, 1500, 0);
        break;
      }
    }
  }
}

function private function_58d4ddb498e494ae(target_location) {
  level endon(#"game_ended");
  self endon(#"death");
  vtol = self;
  var_9c6889d14bb2c961 = !isDefined(vtol.var_8726d0249a96d9d9);

  while(!vtol.var_483bccf32e1bde08) {
    if(var_9c6889d14bb2c961) {
      vtol function_5834d41ef8114db8();
    } else {
      vtol function_65faa6ea05f0c11e(target_location);
    }

    wait 0.1;
  }
}

function private function_ded1f3fe1967bccb() {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_3a0e43b5edb33018 = utility::spawn_model(%"sat_gameplay_collision_for_vehicle", self.origin, self.angles);
  self.var_3a0e43b5edb33018 linkTo(self);
}

function private function_3e2eda1dc6c29681() {
  door = self;
  vtol = door.var_ac36fadb480eab6f;
  vtol notify(#"hash_915a90e39b3f6b5a");
  vtol playsoundonmovingent(#"hash_4d597aa8b038251a");
  targetlocation = door.origin + (0, 0, 1000);

  if(door function_8a09ef6f4b91eb5d()) {
    vtol thread exfil::function_2cb1277f20ee1f9f(undefined);
    var_3c7662a4fdf3db36 = vtol.var_d6960a7ffeb57bb.var_d77476e4230097f7 ?? 0;
    vtol exfil::function_e375225728c23ec9(var_3c7662a4fdf3db36);
  }

  vtol function_f40905d3563194d2();
  vtol setscriptablepartstate(#"engine", #"on_main");
  vtol function_d2b8ee2e1275daaf(1);
  wait 5;

  if(self.var_c990964cb2f53594) {
    vtol setscriptablepartstate(#"doors", #"closed");
  }

  vtol notify(#"vehicle_liftoff");
  door function_132940809d0c095d(door.nearbyplayers);
  vtol thread function_a85e95d446802804();
  vtol thread function_e50aaea4d7c56fe9();
  vtol thread exfil::function_25ebbe6e8a21f6b8();
  vtol setvehgoalpos(targetlocation);
  vtol sethoverparams(50, 25, 25);
  vtol setneargoalnotifydist(150);
  vtol waittill(#"near_goal");
  vtol cleargoalyaw();
  vtol cleartargetyaw();
  vtol setscriptablepartstate(#"landing_gear", #"up");
  vtol.var_4be12b2a01c4eefe = 0;
  wait 0.5;
}

function private function_e50aaea4d7c56fe9() {
  foreach(player in level.players) {
    var_a0768b85b7d3965d = function_a8ed7f4bb436e7a0(player);

    if(var_a0768b85b7d3965d) {
      level.var_6ccf11392270179e[level.var_6ccf11392270179e.size] = player;
    }
  }
}

function private function_cbfcc1fd7d9ea20a() {
  level endon(#"game_ended");
  self endon(#"death");
  door = self;
  vtol = door.var_ac36fadb480eab6f;
  vtol.var_841ac822880e1d5a = 1;
  vspeed = 35;
  var_e4f9a53ece7ae94c = 15;
  var_fe822100135ccb40 = door.abandoned ? vtol.origin + (3000, 0, 2000) : door.origin + (3000, 0, 4000);
  var_14fa052a95136bb6 = var_fe822100135ccb40 + (3000, 0, 6000);
  vtol vehicle_helisetai(var_fe822100135ccb40, vspeed, var_e4f9a53ece7ae94c, var_e4f9a53ece7ae94c, 1, 1, 0, 0, 0, 0, 0, 0, 0);
  vtol setscriptablepartstate(#"engine", #"on_all", 0);
  vtol setscriptablepartstate(#"flaps", #"off", 0);
  vtol setneargoalnotifydist(100);
  vtol waittill(#"near_goal");
  vtol vehicle_helisetai(var_14fa052a95136bb6, vspeed * 1.5, var_e4f9a53ece7ae94c * 1.5, var_e4f9a53ece7ae94c * 1.5, 1, 1, 0, 0, 0, 1, 0, 0, 1);
  door thread function_695da650459bccc0();
  vtol setscriptablepartstate(#"engine", #"booster", 0);
  vtol setscriptablepartstate(#"Ramp", #"closed");
  vtol setneargoalnotifydist(1000);
  vtol waittill(#"near_goal");
  vtol setscriptablepartstate(#"vehicle_active_camo_fx", #"camo_fx_activate", 0);
  vtol setscriptablepartstate(#"engine", #"off", 0);
  vtol setscriptablepartstate(#"blinking_lights", #"off", 0);

  if(vtol.Ramp) {
    vtol.Ramp hide();
  }

  vtol setneargoalnotifydist(400);
  vtol waittill(#"near_goal");
  door notify(#"hash_e218144a2958d0f9");
  level thread function_1fa2bbb515a1f68d(vtol);
}

function private function_1fa2bbb515a1f68d(vehicle) {
  level endon(#"game_ended");

  if(!isDefined(vehicle) || vehicle.var_570c58acb568686b) {
    return;
  }

  vehicle.var_570c58acb568686b = 1;
  vehicle exfil::function_25ebbe6e8a21f6b8();
  vehicle function_f40905d3563194d2();

  if(vehicle.var_fa5c4117855bfaf7) {
    trigger::function_29686027a52afd93(vehicle.var_fa5c4117855bfaf7, 1);
    vehicle.var_fa5c4117855bfaf7 delete();
  }

  if(vehicle.var_2164fe73eb509331) {
    trigger::function_29686027a52afd93(vehicle.var_2164fe73eb509331, 1);
    vehicle.var_2164fe73eb509331 delete();
  }

  vehicle.dontspawnhusk = 1;
  vehicle.Ramp delete();
  vehicle::death(vehicle);

  if(level.exfildoors.var_50dc848530b474de) {
    vehicle_tracking::reserve_vehicle();
  }
}

function private function_2f2b9ae9cc19460a(player) {
  vtol = self;
  var_a0768b85b7d3965d = vehicle_occupancy::function_dbf7952d671b64c(player, vtol);

  if(!var_a0768b85b7d3965d) {
    playerplatformparent = player getmovingplatformparent();
    var_a0768b85b7d3965d = playerplatformparent.parent == vtol;
  }

  if(var_a0768b85b7d3965d && vtol.var_d34e98a0d20117db) {
    var_a0768b85b7d3965d = vtol function_a8ed7f4bb436e7a0(player);
  }

  return var_a0768b85b7d3965d;
}

function function_a8ed7f4bb436e7a0(player) {
  vtol = self;

  if(vtol.var_d34e98a0d20117db && isDefined(vtol.var_fa5c4117855bfaf7) && isDefined(vtol.var_fa5c4117855bfaf7.triggerenterents)) {
    playerid = player getentitynumber();
    return isDefined(vtol.var_fa5c4117855bfaf7.triggerenterents[playerid]);
  }
}

function private function_5464d0847045dc73(origin) {
  transform = coordtransformtranspose(origin, self.origin, self.angles);
  var_623dcede971438fd = math::function_47d0ed373b25c699(transform, (-390, -65, -170), (170, 65, -45));

  if(getdvarint(@ "hash_91fe5f6c46bb1571", 0) == 1) {
    aabb_min = (-390, -65, -170);
    aabb_max = (170, 65, -45);
    var_2e1786237b31e1fc = (aabb_max - aabb_min) * 0.5;
    var_a1994de293521d96 = (aabb_min + aabb_max) * 0.5;
    var_a1994de293521d96 = coordtransform(var_a1994de293521d96, self.origin, self.angles);
    debug::function_76204bee46fa39fd(var_a1994de293521d96, var_2e1786237b31e1fc, self.angles, 0.2, (1, 0, 0));
  }

  return var_623dcede971438fd;
}

function private function_695da650459bccc0() {
  level endon(#"game_ended");
  self.var_ac36fadb480eab6f endon(#"death");
  door = self;
  vtol = door.var_ac36fadb480eab6f;
  var_4415c5b14030bb81 = [];

  while(true) {
    foreach(player in level.players) {
      var_a0768b85b7d3965d = vtol function_a8ed7f4bb436e7a0(player);
      var_ed8b0e6d3d98aca8 = arraycontains(var_4415c5b14030bb81, player);

      if(!var_ed8b0e6d3d98aca8 && var_a0768b85b7d3965d) {
        var_483bccf32e1bde08 = vtol.var_483bccf32e1bde08 && !player.isjuggernaut;

        if(var_483bccf32e1bde08) {
          var_4415c5b14030bb81[var_4415c5b14030bb81.size] = player;
          door function_e1f2c5f68a941ba9(player);
          continue;
        }

        player setOrigin(vtol.origin + (0, 0, -200));
      }
    }

    wait 0.2;
  }
}

function private function_d7b4b95f667bee27(location, radius, count) {
  if(count < 2) {
    return location;
  }

  stepsize = 6.28318 * radius / count;
  var_30fa81e0a811cbf5 = plotcircle(location, radius, stepsize);
  var_a066602569cb2158 = (0, 0, -10000);

  foreach(var_4dd8b27fc7ea236d in var_30fa81e0a811cbf5) {
    if(var_4dd8b27fc7ea236d[2] > var_a066602569cb2158[2]) {
      var_a066602569cb2158 = var_4dd8b27fc7ea236d;
    }
  }

  return var_a066602569cb2158;
}

function private function_9d597b8ae4e8c1a7() {
  door = self;
  var_4a1e4cdbe9485a48 = vectorNormalize((0, 0, door.origin[2]) - door.origin);
  spawnlocation = door.origin + var_4a1e4cdbe9485a48 * 10000 + (0, 0, 8000);
  spawnangle = (0, 0, 0);
  door.var_ac36fadb480eab6f = function_17fa59bd27909396(spawnlocation, spawnangle);
  waitframe();
  door function_75928ee6f4d0de21();
  door function_931ccc9722ea96fa();
  door function_3e2eda1dc6c29681();
  wait 2;
  door function_cbfcc1fd7d9ea20a();
}

function function_4c8ac0dbd10c57(str_name) {
  exfils = 0;

  foreach(s_exfil in level.var_917d61e410605e76) {
    if(s_exfil.name == str_name) {
      return s_exfil;
    } else if("Exfil_" + exfils == str_name) {
      return s_exfil;
    }

    exfils++;
  }
}

function private function_9e5873c0f4ce074(params) {
  door = function_4c8ac0dbd10c57(params[0]);
  var_4a1e4cdbe9485a48 = vectorNormalize((0, 0, door.origin[2]) - door.origin);
  spawnlocation = door.origin + var_4a1e4cdbe9485a48 * 10000 + (0, 0, 8000);
  spawnangle = (0, 0, 0);

  foreach(player in level.players) {
    player setOrigin(door.origin + (50, 50, 100));
  }

  door.var_ac36fadb480eab6f = function_17fa59bd27909396(spawnlocation, spawnangle);
  waitframe();
  door function_75928ee6f4d0de21();
  door function_931ccc9722ea96fa();
  door function_3e2eda1dc6c29681();
  wait 2;
  door function_cbfcc1fd7d9ea20a();
}