/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_boss_fight.gsc
*************************************************************************/

#using scripts\mp\overlord.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_exfil.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using script_2d59c90cd0791757;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_glocke_drop.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_rej.gsc;
#using script_3aa124d2660239e3;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_wunderbarrage.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_3d250c1a364843aa;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_caltheris_blessing.gsc;
#using script_44c033c00a89e56d;
#using script_4708e9fa04f2c426;
#using script_4714f11e284c32a4;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_4f9ce8d249a99f4a;
#using script_53600bb9c82cbdf2;
#using script_56e2519a4d33f9a2;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\ammomods\shadowvortex.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\content_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_7f22b5c78b8ccf70;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\ai\aitypes\zombie_callisto\zombie_callisto;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\hud_util;
#using scripts\common\math;
#using scripts\common\metabone;
#using scripts\common\powerups;
#using scripts\common\scene;
#using scripts\common\status_effects\status_effects;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\visibility_mode;
#using scripts\mp\armor;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\playerlogic;

#namespace namespace_20a35fb89d031e70;

function autoexec function_454f5a3a89554cd1() {
  function_9bba9f7ef7b9256();

  level.locust_boss = {
    #var_a4ea5107f132f0a4: getdvarfloat(@ "hash_d1afa3c8dea4fbfc", 3.2), #var_f934f9654157c0a5: getdvarfloat(@ "hash_324cc656b756b017", 3.8), #var_ef7c0929439853be: getdvarfloat(@ "hash_6e036d58a01aa78d", 3.2), #var_45dc56c4d94a7067: getdvarfloat(@ "hash_9fbf928f7b9bf7d4", 3.6), #var_53aa6abb2f7a5bcc: getdvarfloat(@ "hash_f78d016b8b86a2a", 5), #var_69984ca0a6c03459: getdvarfloat(@ "hash_f230b2794ce6abb", 8), #var_94b88bf373afeaee: getdvarint(@ "hash_54b8655c7b85f554", 0), #var_b57c83e07016787a: getdvarint(@ "hash_66bd6aa497581a4", 1), #var_73070b2a3482c5bb: 0, #var_97f825d9580915bf: getdvarint(@ "hash_2e558f8d5f1ee25e", 0), #var_c28d8f43aec7987d: getdvarint(@ "hash_25869b30e7984c2a", 2), #var_930f2ef877e8c779: getdvarfloat(@ "hash_2d178c515b652b20", 1.5), #var_972e29ee126bd3a2: getdvarint(@ "hash_b2ab1fad5c5f8647", 20), #var_4721b8a237c452ba: 0, #var_f58d54140851ab7c: [undefined, "zm_sat_locust_boss_fight_normal_armored_item_list_medium", "zm_sat_locust_boss_fight_normal_armored_item_list"], #var_d58a745178e211ff: "zm_sat_locust_boss_fight_high_lethals_item_list", #var_eb653dd8d957a667: "zm_sat_locust_boss_fight_normal_item_list", #var_5c55d7663a23fce9: getdvarint(@ "hash_19f872c58fdbc2d7", 11), #var_fd7b343d1dba2d37: getdvarint(@ "hash_6690f61d297a2183", 3), #var_28b04aa4e0e753a2: getdvarint(@ "hash_a60d47d2046fe938", 36), #var_6e0f5ed87f13dac9: getdvarint(@ "hash_ed4e98ecd9923a0f", 3), #var_4cb2a12b1dcecf65: getdvarint(@ "hash_9a51f2ab5ef6d383", 1), #var_19c1a99789f57362: getdvarint(@ "hash_2d531a9c9235debc", 2), #var_ab2d095839396fe: getdvarint(@ "hash_14ff408fdc1daec", 200), #var_34ef5c3bedb64ec7: getdvarint(@ "hash_95ea0b963ff4c219", 70), #var_a81d69764c10948d: getdvarfloat(@ "hash_1cb6d2633fc35933", 9), #var_272ada3d19c33cbd: getdvarint(@ "hash_2ad591a9ee97f8df", 900), #var_3c83acb7f29c0e2c: getdvarint(@ "hash_7cc932c8648453ba", 1500), #var_be233d540338b55a: getdvarint(@ "hash_f9026dc833b810d0", 1250), #var_883f4315da40d1c9: getdvarint(@ "hash_8a8f98db32445343", 1800), #var_850ff6bfe846e62b: getdvarfloat(@ "hash_20eaa6a8207b95f", 5), #var_e42dc453b8173b89: getdvarfloat(@ "hash_bc00c7281e25937d", 2.5), #var_30c9af1f7295fac8: getdvarfloat(@ "hash_7341f6031c96c35c", 5), #var_93f393438d94fcfb: getdvarfloat(@ "hash_f1ba004a6e67ad28", 1.35), #var_a5f4c354124e7fec: getdvarfloat(@ "hash_7d6584ca34607855", 1), #var_158a2887e5e4c94f: getdvarfloat(@ "hash_b8d4e1fb068eeeaf", 0.3) * 1000, #var_32e8dfeac4d9fdc2: getdvarfloat(@ "hash_d53ed8b25fa6b7e5", 0.3), #var_6867cc2c91785161: getdvarint(@ "hash_309fe1da00175e8c", 60), #var_120adf3ec39843eb: getdvarint(@ "hash_90fbf33423fc096d", 55), #var_b229ffa0bcfb358c: 0, #var_a4ab93ebef0ec473: getdvarfloat(@ "hash_e9ce29c6a2727821", 5.5), #var_1c20af01180087e0: [], #var_3a375732324696b2: [], #var_e5d57517e7d99072: 0, #var_796f5ac8707d9989: 0, #var_3723abf7bbf4524: [2: [2, 3, 3, 3], [2, 3, 3, 3], 0: [2, 3, 3, 3]], #var_352c32b3da81b2e7: [2: [2, 3, 3, 3], [2, 2, 3, 3], 0: [1, 2, 2, 2]], #var_d9dd0e342567c6ca: 0, #var_41a2f002c2dd7d40: [], #var_9194bcfae1efe20c: 0, #var_dd3af4dd260cd224: 0, #var_b00308c2518fb5fd: undefined, #var_4546d335d28e1ce0: [], #var_3a7c5451c5ba016f: [], #var_f0fc324e83e30d1f: getdvarint(@ "hash_b62ab2bf505f359d", 5), #var_4cd56d4f3f6e2c01: getdvarint(@ "hash_e0d8fe4e0d2bb676", 20), #var_ec288d10013c915e: getdvarint(@ "hash_79dfcb12c01bddb0", 25), #var_156becd7b01dc488: getdvarint(@ "hash_53183d99314d370a", 65), #var_7d32689281abf25b: [2, 1, 0], #var_1a3c5082b1353761: 1, #var_abbebdb114e4f57f: 0, #var_a43aedfbf56783d5: getdvarfloat(@ "hash_5967dca22b6d4977", 15), #var_65556bb3ce28bef6: getdvarfloat(@ "hash_b952536af064a35d", 3), #var_17ecde05d577dee1: getdvarint(@ "hash_5e101006c2509345", 1), #var_f667db67e736e53d: getdvarfloat(@ "hash_69b64f7149590feb", 0.5), #var_a3a2f9d475d6bf1f: getdvarfloat(@ "hash_4e7c39f96b7099c9", 1), #var_8b979abb87499b95: getdvarfloat(@ "hash_ffd8b9468b64ac3f", 0.3), #var_5bf494624fb165e8: getdvarfloat(@ "hash_49d627da8e3396ea", 5), #var_f1ca7b2bc4d1abe3: getdvarint(@ "hash_690eba6ca818f6c9", 111), #var_9a37a2dba34b9c29: getdvarfloat(@ "hash_5d7bceb27173a569", 4), #var_74e5084f6f0f1dcc: getdvarfloat(@ "hash_fd810fd80a3f6b02", 300), #var_b29cfab6b5e224b5: getdvarfloat(@ "hash_5e0557dd689aa77b", 4), #var_d63587a4ddf12169: getdvarfloat(@ "hash_6db22d9e1fde51cf", 6), #var_2f1438a3cdb80731: getdvarfloat(@ "hash_ffdc6cb0c724fdb7", 3.5), #var_dffafaab2921d826: getdvarfloat(@ "hash_9cb8697bdcea929c", 6), #var_e9e379528e296063: getdvarfloat(@ "hash_229fc6ba3abcbca9", 10), #var_dbfa32b097fce30e: getdvarfloat(@ "hash_cbd76fa9c19de4d4", 6), #var_77a58a9369ed11da: getdvarfloat(@ "hash_52b8ad500dd81310", 10), #var_430aab74708e791: getdvarfloat(@ "hash_1da830b4932f9a63", 110), #var_d3cb692a83b72d98: getdvarint(@ "hash_481f7abc24352405", 30), #var_d85a011a39aea0f1: getdvarint(@ "hash_5c1c268ac008c5fa", 680625), #var_84332934dc6cd275: getdvarint(@ "hash_44867f7dee6ccce3", 250000), #var_dd8068d8c0933cf7: getdvarfloat(@ "hash_3a4bd2f5a8f3fb35", 0.65), #var_e19d73111b687b47: getdvarint(@ "hash_c606a649dbae95b4", 15), #var_5ae9842b9e893bea: getdvarint(@ "hash_3f885074246dba83", 30), #var_40b00bc48b18b2a8: getdvarint(@ "hash_972ec3342c44e97b", 25), #var_f4e2cc1360f58fce: getdvarfloat(@ "hash_28a4ab4be55d4a49", 0.5), #var_2b310761450f3fa9: [], #var_5b773f68ed81c923: [], #var_642560935ffd233d: [], #var_4ed552a3c1201536: 0, #var_ab99e7b07fbc9244: 1, #is_active: 0
  };
  level.locust_boss.var_40455a2a5d5c5ae0 = level.locust_boss.var_6867cc2c91785161 * 1000;
  level thread function_a688cf2aa460b62e();
  level thread function_ad4018c087a3cecb();
  level thread function_b6a6af073d6125be();

  if(getDvar(@ "hash_69cbca361cfd76bf", 1)) {
    level thread function_23457cee10171ee0();
  }

  utility::add_fx("fire_trap_destroy", "vfx_t10_core_impacts_impact_equip_explo_semtex_snow");
  utility::add_fx("virgil_crystal_land", "vfx_sat_levels_zm_locust_blizzard_ice_explo_lrg");
  level.locust_boss.phase_3_collision = getEnt("phase_3_collision", #targetname);

  if(isent(level.locust_boss.phase_3_collision)) {
    wait 1;
    level.locust_boss.phase_3_collision connectpaths();
    level.locust_boss.phase_3_collision hide();
  }
}

function private function_b6a6af073d6125be() {
  level endon(#"game_ended");

  while(!utility::issharedfuncdefined(#"dev", #"register_dev_console_callback", 0)) {
    waitframe();
  }

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_ebc885aa28ad5396", &function_4332b5e5cd5e9e5f);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_48224eb23e45a55e", &function_6695afd7224b1e8b);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_b54d7b84007bf0df", &namespace_80d8c01bd3951689::function_6478eae486cfa1e7);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_7d1b4b7b23fd890d", &function_e83b11eb8fabc062);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_83f2d5102bd6871f", &function_7075393f6ff798a);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_83f2d4102bd6856c", &function_7075493f6ff7bbd);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_5240c1ec8d92b23b", &function_145645d45ab07036);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_de6cc48b65fe8d98", &namespace_668b9bad66abe04d::function_c95130b888701f01);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_6d2d05f5de63ab6a", &namespace_e495dd30b8e3f508::function_a59b225ef3240980);
}

function private function_145645d45ab07036(params) {
  var_8d2325a3c1b80415 = float(params[0]);
  zombie_boss_virgil::function_be62689fc9735cc8(var_8d2325a3c1b80415);
}

function private function_dfc7572b4d718e3c() {
  if(function_17846b5d2c783c6f()) {
    level.locust_boss.var_798c76b6802b4b16.var_1d1b105d59990439 = level.locust_boss.var_a4ea5107f132f0a4;
    level.locust_boss.var_413400bce8a8580d.var_1d1b105d59990439 = level.locust_boss.var_a4ea5107f132f0a4;
    level.locust_boss.var_b255a818a9203db3.var_1d1b105d59990439 = level.locust_boss.var_a4ea5107f132f0a4;
    level.var_c9376b589ea0723.var_3c87de4ec640d314 = level.locust_boss.var_69984ca0a6c03459;
    level.var_c9376b589ea0723.var_d11d424a9369b797 = level.locust_boss.var_53aa6abb2f7a5bcc;
    level.locust_boss.var_5bf494624fb165e8 = level.locust_boss.var_69984ca0a6c03459;
    namespace_fd7b16d2452999a9::function_f49c3fd08787f8d3(4, "sat_zombie_virgil_runic_volley_attack_fast_no_splash");
    level.locust_boss.var_2587cda957b2249a.speeds = ["sprint"];
    level.locust_boss.var_2587cda957b2249a.var_f4bb488ab9b2b3b3 = [100];
    level.locust_boss.var_2587cda957b2249a.var_17c3760d1b7569b9 = 0.25;
    level.locust_boss.var_2587cda957b2249a.var_beb995718940175b = 0.9;
    level.locust_boss.var_2587cda957b2249a.var_f250c4df13fe7fa1 = [15, 35];
    level.locust_boss.var_d8e6192766a7f281.speeds = ["sprint"];
    level.locust_boss.var_d8e6192766a7f281.var_f4bb488ab9b2b3b3 = [100];
    level.locust_boss.var_e0a617f2185b96cf.speeds = ["sprint"];
    level.locust_boss.var_e0a617f2185b96cf.var_f4bb488ab9b2b3b3 = [100];
    level.locust_boss.var_3b88fc59d8c7825f.speeds = ["run", "sprint"];
    level.locust_boss.var_3b88fc59d8c7825f.var_f4bb488ab9b2b3b3 = [50, 50];
    level.locust_boss.var_3b88fc59d8c7825f.var_f250c4df13fe7fa1 = [15, 30];
    level.locust_boss.var_3b88fc59d8c7825f.var_e7f8b5e9e395eac4 = 1;
    level.locust_boss.var_3b88fc59d8c7825f.var_17c3760d1b7569b9 = 0.25;
    level.locust_boss.var_3b88fc59d8c7825f.var_beb995718940175b = 0.9;
    return;
  }

  var_e347d8a50a9a817e = 0;

  if(function_9a175032e129ea49()) {
    var_4523fcab5f806cef = 0;

    foreach(player in level.players) {
      if(player.var_a1faa64d8c07872e) {
        var_4523fcab5f806cef++;
      }
    }

    if(var_4523fcab5f806cef / level.players.size >= 0.5) {
      var_e347d8a50a9a817e = 1;
    }
  }

  if(function_52bede95605c448d() || function_9a175032e129ea49()) {
    level.locust_boss.var_1a3c5082b1353761 = 0;
    level.locust_boss.var_7d32689281abf25b = [1, 3, 0];
    level.locust_boss.var_34ef5c3bedb64ec7 = level.locust_boss.var_ab2d095839396fe;
    level.locust_boss.var_352c32b3da81b2e7 = level.locust_boss.var_3723abf7bbf4524;
    level.locust_boss.var_796f5ac8707d9989 = level.locust_boss.var_e5d57517e7d99072;
    level.locust_boss.var_b57c83e07016787a = 0;
    level.locust_boss.var_94b88bf373afeaee = 1;
  }

  if(function_52bede95605c448d()) {
    level.locust_boss.var_5ed02bdc19feccb7.speeds = ["sprint"];
    level.locust_boss.var_2587cda957b2249a.speeds = ["sprint"];
    level.locust_boss.var_2587cda957b2249a.var_f4bb488ab9b2b3b3 = [100];
    level.locust_boss.var_19c1a99789f57362 = level.locust_boss.var_4cb2a12b1dcecf65;
    level.locust_boss.var_f58d54140851ab7c = ["zm_sat_locust_boss_fight_normal_armored_item_list_low", "zm_sat_locust_boss_fight_normal_armored_item_list_medium", "zm_sat_locust_boss_fight_normal_armored_item_list"];
  }

  if(function_9a175032e129ea49()) {
    level.var_d97ebc36a705650f.var_1d1b105d59990439 = 1.5;
    level.var_d97ebc36a705650f.var_3d971eb8540066fe = 1;

    if(var_e347d8a50a9a817e) {
      namespace_668b9bad66abe04d::function_ea339e07c62792b7("zm_sat_virgil_totem_drop_list_cursed");
    }

    if(!function_52bede95605c448d()) {
      level.locust_boss.var_2587cda957b2249a.var_f4bb488ab9b2b3b3 = [80, 20];
      level.locust_boss.var_3b88fc59d8c7825f.speeds = ["sprint", "super_sprint"];
      level.locust_boss.var_3b88fc59d8c7825f.var_f4bb488ab9b2b3b3 = [75, 25];
    }

    level.locust_boss.var_19c1a99789f57362 = level.locust_boss.var_6e0f5ed87f13dac9;
    level.locust_boss.var_a5f4c354124e7fec = level.locust_boss.var_93f393438d94fcfb;
    level.locust_boss.var_f58d54140851ab7c = [undefined, "zm_sat_locust_boss_fight_normal_armored_item_list_low", "zm_sat_locust_boss_fight_normal_armored_item_list"];
  }
}

function private function_c7257c02bbf0b1eb() {
  level.locust_boss.var_5ed02bdc19feccb7 = {
    #var_830131121e53231b: 0, #var_9ee456c4a9f3b6b: 1, #var_acdf804d5a6fed94: 0, #var_e7f8b5e9e395eac4: 1, #speeds: ["super_sprint"], #var_92205a04ae82189f: 90, #timeout_sec: 50, #var_cfad8c7db8e390ba: 10, #var_120adf3ec39843eb: {
      #max: 40, #min: 20
    }, #var_50b5fbd5a25b595: [{
      #max: 70, #min: 30
    }], #var_d3f5f0cc01094984: ["zombie_base_luna"], #var_bee4413cf3d9bd65: "virgil_victory"};
  level.locust_boss.var_f787818c2f0cc112 = {
    #var_acdf804d5a6fed94: 0, #speeds: ["run", "sprint"], #var_e7f8b5e9e395eac4: 1, #var_f960b3f8e7bd82ad: [70, 30], #var_d3f5f0cc01094984: ["zombie_base", "zombie_base_armored_heavy"], #var_f250c4df13fe7fa1: [8, 16]
  };
  level.locust_boss.var_2587cda957b2249a = {
    #var_92205a04ae82189f: 100, #var_9ee456c4a9f3b6b: 1, #var_acdf804d5a6fed94: 0, #var_fc3a7cc0ec4c2d1: 0, #var_f4bb488ab9b2b3b3: [90, 10], #speeds: ["sprint", "super_sprint"], #var_e7f8b5e9e395eac4: 1, #var_f960b3f8e7bd82ad: [80, 20], #var_f250c4df13fe7fa1: [20, 50], #var_d3f5f0cc01094984: ["zombie_base", "zombie_base_armored_heavy"], #var_bee4413cf3d9bd65: "undecided_wave"};
  level.locust_boss.var_d8e6192766a7f281 = structcopy(level.locust_boss.var_2587cda957b2249a);

  if(getdvarint(@ "hash_395cb66d7b1c0a73", 1)) {
    level.locust_boss.var_d8e6192766a7f281.var_d3f5f0cc01094984 = ["zombie_base", "zombie_base_armored_heavy"];
    level.locust_boss.var_d8e6192766a7f281.var_f960b3f8e7bd82ad = [80, 20];
  } else {
    level.locust_boss.var_d8e6192766a7f281.var_d3f5f0cc01094984 = ["zombie_base", "zombie_base_armored_heavy", "zombie_karkinos"];
    level.locust_boss.var_d8e6192766a7f281.var_f960b3f8e7bd82ad = [70, 10, 20];
    level.locust_boss.var_d8e6192766a7f281.var_518ecb83937bd505["zombie_karkinos"] = 2;
  }

  level.locust_boss.var_e0a617f2185b96cf = structcopy(level.locust_boss.var_d8e6192766a7f281);
  level.locust_boss.var_3b88fc59d8c7825f = {
    #var_acdf804d5a6fed94: 0, #speeds: ["sprint"], #var_34f6debcf4497d2a: &function_ba7abe17363289ac, #var_e7f8b5e9e395eac4: 1.2, #var_cfad8c7db8e390ba: 8, #var_f960b3f8e7bd82ad: [60, 15, 25], #var_d3f5f0cc01094984: ["zombie_base", "zombie_base_luna", "zombie_base_armored_heavy"], #var_f250c4df13fe7fa1: [25, 44]
  };

  if(getdvarint(@ "hash_395cb66d7b1c0a73", 1)) {
    level.locust_boss.var_3b88fc59d8c7825f.var_f960b3f8e7bd82ad = [50, 25, 25];
  } else {
    level.locust_boss.var_676d9b41331ea36f = {
      #speeds: ["sprint"], #var_92205a04ae82189f: 120, #var_cfad8c7db8e390ba: 25, #var_e7f8b5e9e395eac4: 1, #var_9ee456c4a9f3b6b: 1, #var_50b5fbd5a25b595: [{
        #max: 3, #min: 1
      }], #var_d3f5f0cc01094984: ["zombie_karkinos"]
    };
  }

  level.locust_boss.var_90d8917d73cdb9ac = {
    #var_830131121e53231b: 0, #var_acdf804d5a6fed94: 0, #speeds: ["run"], #var_9ee456c4a9f3b6b: 1, #var_e7f8b5e9e395eac4: 1, #var_f960b3f8e7bd82ad: [80, 20], #var_d3f5f0cc01094984: ["zombie_base", "zombie_base_armored_heavy"], #var_f250c4df13fe7fa1: [15, 30]
  };
  var_533da86a837cce46 = utility::getStruct("front_arena_spawners_loc", "targetname");

  foreach(subclass in level.locust_boss.var_90d8917d73cdb9ac.var_d3f5f0cc01094984) {
    var_783c4a7b18561ebe = [];
    var_395649a1ecde9e39 = zone_spawner::function_20c574a6ba7cc5c6(["zone_boss_arena"], subclass);

    foreach(spawn_loc in var_395649a1ecde9e39) {
      if(distancesquared(spawn_loc.origin, var_533da86a837cce46.origin) <= level.locust_boss.var_84332934dc6cd275) {
        var_783c4a7b18561ebe[var_783c4a7b18561ebe.size] = spawn_loc;
      }
    }

    level.locust_boss.var_90d8917d73cdb9ac.var_783c4a7b18561ebe[subclass] = var_783c4a7b18561ebe;
  }
}

function private function_ad4018c087a3cecb() {
  level.locust_boss.var_798c76b6802b4b16 = {
    #var_5275d938754b334c: 0, #var_1d1b105d59990439: 1.1, #var_549b8b51bd0962a7: 0.0275, #var_35e16c5719638f4c: 1
  };
  level.locust_boss.var_413400bce8a8580d = {
    #var_5275d938754b334c: 0, #var_1d1b105d59990439: 1.1, #var_549b8b51bd0962a7: 0.075, #var_35e16c5719638f4c: 1
  };
  level.locust_boss.var_b255a818a9203db3 = {
    #var_5275d938754b334c: 0, #var_1d1b105d59990439: 1.1, #var_549b8b51bd0962a7: 0.0425, #var_35e16c5719638f4c: 1
  };
  level.locust_boss.var_7856f3fdd6d929cc = structcopy(level.locust_boss.var_b255a818a9203db3, 1);
  level.locust_boss.var_7856f3fdd6d929cc.var_549b8b51bd0962a7 *= 2;
}

function private function_a688cf2aa460b62e() {
  level.locust_boss.var_b00308c2518fb5fd = {
    #var_f3a4685889898e41: &function_d3ac0ce0e25bc197, #var_7725a85501c8adf: 0, #var_763844b3b672e0c: 0, #var_31e5c2b466a0410e: 0, #var_c6318ece6fa18364: 0.2, #var_2a1b17b60632a51d: 3, #var_cc48735c9f8faaca: 3, #var_5e7c18e164f57b3e: 200, #var_6ed34c49f5baf418: 200, #var_44cc186d7e0914d5: []
  };
  level.locust_boss.var_b00308c2518fb5fd.var_f9c3b05777df4fb3 = level.locust_boss.var_b00308c2518fb5fd.var_6ed34c49f5baf418 * (level.locust_boss.var_b00308c2518fb5fd.var_cc48735c9f8faaca - 2);
  level.locust_boss.var_b00308c2518fb5fd namespace_fd6e7881c1ce461f::function_16feb079ca810058((6354.35, 28360.9, 5500.12));
  level.locust_boss.var_b00308c2518fb5fd namespace_fd6e7881c1ce461f::function_16feb079ca810058((5464.35, 28360.9, 5500.12));
  level.locust_boss.var_ff0560ae1fe34ada = structcopy(level.locust_boss.var_b00308c2518fb5fd);
  level.locust_boss.var_ff0560ae1fe34ada.var_cc48735c9f8faaca = 3;
  level.locust_boss.var_ff0560ae1fe34ada.var_2a1b17b60632a51d = 5;
  level.locust_boss.var_ff0560ae1fe34ada.var_31e5c2b466a0410e = 1;
  level.locust_boss.var_ff0560ae1fe34ada.var_7725a85501c8adf = 0;
  level.locust_boss.var_ff0560ae1fe34ada.var_c6318ece6fa18364 = 0.3;
  level.locust_boss.var_ff0560ae1fe34ada.var_6ed34c49f5baf418 = 300;
  level.locust_boss.var_ff0560ae1fe34ada.var_5e7c18e164f57b3e = 400;
  level.locust_boss.var_ff0560ae1fe34ada.var_f9c3b05777df4fb3 = level.locust_boss.var_ff0560ae1fe34ada.var_6ed34c49f5baf418 * (level.locust_boss.var_ff0560ae1fe34ada.var_cc48735c9f8faaca - 2);
  level.locust_boss.var_ff0560ae1fe34ada.var_8e0c26679c09073 = 1300;
  level.locust_boss.var_ff0560ae1fe34ada.var_991e405c8748a065 = 3000;
  level.locust_boss.var_ff0560ae1fe34ada.var_59684fc8ebfb0a2d = 3.5;
  level.locust_boss.var_ff0560ae1fe34ada.var_f6dd48944f5ba833 = 5;
  level.locust_boss.var_b00308c2518fb5fd.var_8e0c26679c09073 = 1300;
  level.locust_boss.var_b00308c2518fb5fd.var_991e405c8748a065 = 2500;
  level.locust_boss.var_b00308c2518fb5fd.var_59684fc8ebfb0a2d = 2.25;
  level.locust_boss.var_b00308c2518fb5fd.var_f6dd48944f5ba833 = 3.25;
}

function private function_d3ac0ce0e25bc197() {
  if(getdvarint(@ "hash_eafb708aa184ea38", 0) && !isDefined(level.locust_boss.var_678841c0a8f0fac8)) {
    return (6354.35, 28360.9, 5500.12);
  }

  return level.locust_boss.var_678841c0a8f0fac8 boss_pops::function_e8b7c32e77fa2ba2();
}

function private function_ea241fe8c3652bc8() {
  level endon(#"game_ended");
  level.var_99042256ee32a16d endon(#"death");
  var_48fead99f3606e42 = utility::getStruct("phase_3_safe_volume_min", "targetname");
  var_10c97988c5400294 = utility::getStruct("phase_3_safe_volume_max", "targetname");
  level.locust_boss.var_ca217143f8bba31f = var_48fead99f3606e42.origin;
  level.locust_boss.var_c9fd7f43f8934731 = var_10c97988c5400294.origin;
  level.locust_boss.var_6285b5dc66cc849c = structcopy(namespace_dba99780c141b678::function_f5d5ec8b4b8a5e33());
  level.locust_boss.var_6285b5dc66cc849c.var_64bf2bd1792ae381 = 875;
  level.locust_boss.var_6285b5dc66cc849c.var_16d6f07392ce7596 = 2147483647;
  level.locust_boss.var_6285b5dc66cc849c.var_6fa394937ac3d679 = 0.5;
  level.locust_boss.var_6285b5dc66cc849c.var_6c0ed12be32db1d2 *= 2;
  level.locust_boss.var_6285b5dc66cc849c.var_46fa04ee5128915c = 1;
  level.locust_boss.var_6285b5dc66cc849c.var_2244b0b58f132d60 = level.locust_boss.var_86ebb89dc94521dd.origin;
  level.locust_boss.var_6285b5dc66cc849c.var_c6243ec0d08c3d06 = 0;
  level.locust_boss.var_6285b5dc66cc849c.var_f13930fcf48fafc4 = 300;
  level.locust_boss.var_6285b5dc66cc849c.var_89a6b9f8f7eb226d = 1;
  level.locust_boss.var_6285b5dc66cc849c.var_e5ea8b10a2ff7c9b *= 0;
  level.locust_boss.var_6285b5dc66cc849c.var_92a40ac5f271567b = 0;
  level.locust_boss.var_6285b5dc66cc849c.var_3857c5270d63c9f3 = undefined;
  level.locust_boss.var_6285b5dc66cc849c.var_70bbf852ea79c4ba = 0.25;
  level.locust_boss.var_6285b5dc66cc849c.var_6fa394937ac3d679 = 0.25;
  level.locust_boss.var_6285b5dc66cc849c.var_39760dce39fe4565 = 0.1;
  level.locust_boss.var_6285b5dc66cc849c.var_d44d63a0f39f895b = 0;
  level.locust_boss.var_6285b5dc66cc849c.var_1607b7a6b428ada = 1.25;
  level.locust_boss.var_6285b5dc66cc849c.var_2c636187351a0692 = 0.25;
  level.locust_boss.var_6285b5dc66cc849c.var_d167fb0a108b9a45 = 1;
  level.locust_boss.var_1494d211b49e450e = structcopy(level.locust_boss.var_6285b5dc66cc849c);
  level.locust_boss.var_1494d211b49e450e.var_fd259abce3ad9187 = 0;
  level.locust_boss.var_1494d211b49e450e.var_f13930fcf48fafc4 = 125;
  level.locust_boss.var_1494d211b49e450e.var_64bf2bd1792ae381 = 550;
  level.locust_boss.var_1494d211b49e450e.var_5af603e95a98d83e = 1;
  level.locust_boss.var_1494d211b49e450e.var_89a6b9f8f7eb226d = 0;
  level.locust_boss.var_1494d211b49e450e.var_786f877946506ca8 = 0.15;
  level.locust_boss.var_1494d211b49e450e.var_94dbca106b44b354 = 0.75;
  level.locust_boss.var_3fbea7eb0be38692 = structcopy(level.locust_boss.var_6285b5dc66cc849c);
  level.locust_boss.var_3fbea7eb0be38692.var_64bf2bd1792ae381 = 0;
  level.locust_boss.var_3fbea7eb0be38692.var_70bbf852ea79c4ba = 0;
  var_f7be40f8876789b7 = utility::getStructArray("ice_wall_start", "targetname");
  level.locust_boss.var_52bbe6cd66b593d9 = [];

  foreach(var_a2a23d56975c4221 in var_f7be40f8876789b7) {
    if(var_a2a23d56975c4221.name == "Ice Wall Block P3") {
      var_5a80a1ad6341fffd = namespace_dba99780c141b678::function_91fd7afce74113fd(var_a2a23d56975c4221);
      var_9ccd0caf40573546 = namespace_dba99780c141b678::function_9e6cbb9351c6ff95(var_5a80a1ad6341fffd);
      var_9ccd0caf40573546.row = int(var_a2a23d56975c4221.row);
      var_9ccd0caf40573546.var_bb49a7b7a65c957d = var_a2a23d56975c4221.var_bb49a7b7a65c957d != "0";
      level.locust_boss.var_52bbe6cd66b593d9[level.locust_boss.var_52bbe6cd66b593d9.size] = var_9ccd0caf40573546;
    }

    waitframe();
  }

  level.locust_boss.var_65d716cde74ff23f = structcopy(namespace_dba99780c141b678::function_f5d5ec8b4b8a5e33());
  level.locust_boss.var_65d716cde74ff23f.var_70bbf852ea79c4ba = 3;
  level.locust_boss.var_65d716cde74ff23f.var_46fa04ee5128915c = 1;
  level.locust_boss.var_65d716cde74ff23f.var_6fa394937ac3d679 = 35;
  level.locust_boss.var_65d716cde74ff23f.var_e5ea8b10a2ff7c9b = 200;
  level.locust_boss.var_65d716cde74ff23f.var_39760dce39fe4565 = 0.1;
  level.locust_boss.var_65d716cde74ff23f.var_786f877946506ca8 = 0.3;
  level.locust_boss.var_65d716cde74ff23f.var_94dbca106b44b354 = 0.75;
  level.locust_boss.var_65d716cde74ff23f.var_3569026c514f16e4 = 0.25;
  level.locust_boss.var_65d716cde74ff23f.var_2c636187351a0692 = 0.25;
  level.locust_boss.var_e84aa86341a44c43 = [];
  level.locust_boss.var_bb8c9f56882bf5cc = namespace_dba99780c141b678::function_7d4b00914399a657(102);
  level.locust_boss.var_bb8c9f56882bf5cc = arraycombine(level.locust_boss.var_bb8c9f56882bf5cc, level.locust_boss.var_e84aa86341a44c43);
  level.locust_boss.var_679f35ffd4968766 = namespace_dba99780c141b678::function_7d4b00914399a657(103);
  level.locust_boss.var_679f35ffd4968766 = arraycombine(level.locust_boss.var_679f35ffd4968766, level.locust_boss.var_bb8c9f56882bf5cc);
  utility::flag_set("flag_locust_boss_ice_wall_data_ready");
}

function start_boss_fight(var_ab99e7b07fbc9244 = 1) {
  self notify(#"hash_308663414083a795");
  self endon(#"hash_308663414083a795");
  level endon(#"game_ended");

  if(level.locust_boss.is_active) {
    return;
  }

  current_round = zm_round_logic::function_c00961f92fc28240();

  if(current_round >= 100 || getdvarint(@ "hash_65ca608c812027ea", 0)) {
    level.locust_boss.var_4ed552a3c1201536 = 1;
  }

  if(game_utility::function_d68874417f3eea5c() || getdvarint(@ "hash_b2c4756a219d2f98", 0)) {
    level.locust_boss.var_9489982d1305112c = 1;
  }

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_cbb4278900e83c52", 0)) {
    level.locust_boss.var_a1f9caee8f9cc7b2 = 1;
  }

  if(function_17846b5d2c783c6f()) {
    utility::flag_clear("mq_bs_show_guidance");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  var_8b0c18ea48b84487 = clampint(current_round, 25, 100);
  var_bb11ab55020ceec4 = math::lerp_fraction(25, 100, var_8b0c18ea48b84487);
  var_6d5f8c1bc34d818b = math::lerp(level.locust_boss.var_c28d8f43aec7987d, level.locust_boss.var_97f825d9580915bf, var_bb11ab55020ceec4);
  level.locust_boss.var_73070b2a3482c5bb = function_b25817cae82671d3(var_6d5f8c1bc34d818b);
  level.locust_boss.is_active = 1;
  level.locust_boss.var_ab99e7b07fbc9244 = var_ab99e7b07fbc9244;
  level.locust_boss.var_86ebb89dc94521dd = utility::getStruct("boss_arena_center_loc", "targetname");
  level.locust_boss.var_7831fc207b06d309 = utility::getStruct("boss_arena_vista_loc", "targetname");
  level.locust_boss.var_c8a2d600252eb3ff = utility::getStruct("pops_dialog_ent", "targetname");
  level.locust_boss.var_c67f4438ea8c963e = utility::getStruct("bossSceneScriptStruct01", "targetname");
  level.locust_boss.var_c67f4338ea8c940b = utility::getStruct("bossSceneScriptStruct02", "targetname");
  level.locust_boss.var_942db576cc571861 = structcopy(level.locust_boss.var_c67f4338ea8c940b, 1);
  level.locust_boss.var_c67f4238ea8c91d8 = utility::getStruct("bossSceneScriptStruct03", "targetname");
  level.locust_boss.var_c67f4938ea8ca13d = utility::getStruct("bossSceneScriptStruct04", "targetname");
  level.locust_boss.var_b77c50fc08ede4e4 = utility::getStruct("bossSceneScriptStructOutro", "targetname");
  level.locust_boss.var_93f1a41633f6bf5f = utility::getStruct("bossSceneScriptStructIdleVirgil", "targetname");
  level.locust_boss.var_8cb04e1b207cb0fc = utility::getStruct("bossSceneScriptStructIdlePops", "targetname");
  level.locust_boss.pops_dialog_ent = utility::spawn_model("tag_origin", level.locust_boss.var_c8a2d600252eb3ff.origin, level.locust_boss.var_c8a2d600252eb3ff.angles);
  level.locust_boss.var_f377231833deddf3 = [];
  var_f08ede20bbf57037 = utility::getStructArray("boss_safe_teleport_loc", "targetname");

  foreach(var_e016fe279e1dfd9e in var_f08ede20bbf57037) {
    level.locust_boss.var_f377231833deddf3[level.locust_boss.var_f377231833deddf3.size] = var_e016fe279e1dfd9e;
  }

  level.locust_boss.var_8d3b74bf300b6819 = [];
  var_f08ede20bbf57037 = utility::getStructArray("phase_3_safe_spawn_loc", "script_noteworthy");

  foreach(var_e016fe279e1dfd9e in var_f08ede20bbf57037) {
    level.locust_boss.var_8d3b74bf300b6819[level.locust_boss.var_8d3b74bf300b6819.size] = var_e016fe279e1dfd9e;
  }

  utility::array_thread(level.players, &val::reset_all, "task_logic_activate");
  level val::set("val_locust_boss_fight", "task_logic_activate", 0);
  level.var_654073823a58b613 = &function_e5bc572edb237317;
  level.var_9075568a1189c7c9 = 1;
  level.var_9c0d12c8f8edeb3d = "sat_cin_zm_vig_plr_dth_virgil_01";
  level.var_528647642745abab = utility::getStruct("sat_cin_zm_vig_plr_dth_virgil_01");
  zone_manager::function_b59ce32b3b1a7b17("zone_boss_arena", 1);
  level.locust_boss.var_500a93937951dac4 = level.cratedropdata.heliheight;
  level.cratedropdata.heliheight = 6600;
  heightent = killstreak_utility::getkillstreakairstrikeheightent();
  level.locust_boss.var_8b1d8f6e6a206628 = heightent.origin;
  heightent.origin = (heightent.origin[0], heightent.origin[1], level.cratedropdata.heliheight);
  var_aca7a5a613c65364 = getnoentvolumearray("boss_arena_lb", #targetname)[0];
  namespace_af5a2e4a7277c1d::function_ff714b8751ab0002(var_aca7a5a613c65364);
  utility::flag_set("boss_fight_start");
  zm_exfil::function_f26901c860968ae9(1);
  zm_round_spawning::function_b1aacaee86092345(1, "locust_boss_pause_round_spawning");

  if(level.var_6781718da4f78d1c.state == 2) {
    var_5fe58ddf24a22283 = zm_round_logic::function_c00961f92fc28240() + 1;

    if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[var_5fe58ddf24a22283])) {
      level.var_a009ab14ee0d3223.specialroundspawns[var_5fe58ddf24a22283] = undefined;
    }
  }

  zm_quest::function_823ee6000b6e1947(zm_round_logic::function_c00961f92fc28240() - 1);
  zm_quest::function_823ee6000b6e1947(zm_round_logic::function_c00961f92fc28240());

  if(level.var_a009ab14ee0d3223.var_3dc3592654238f63 || utility::flag("special_round_is_ongoing")) {
    level thread zm_round_logic::function_895fdc21ab019efe();
  }

  utility::callsharedfunc(#"mutant_injection", #"hash_fb0506fe08879737", 1);
  zm_fasttravel::function_8649f9a98d2d9ce3();
  function_c7257c02bbf0b1eb();
  level thread function_cc1ef5b7f7d2668e();
  level thread function_528dfc7eb7ea8402();
  utility::registersharedfunc(#"hash_e4ced76518fe2970", #"hash_81b4031a7e745d19", &function_bcd0c1d941da37a);
  utility::registersharedfunc(#"hash_e4ced76518fe2970", #"hash_92958a874adb388f", &function_55f2fcd4ebd3047a);
  level callback::add(#"hash_debef5bed7f19ebf", &function_ef95129f5503d36c);
  level callback::add(#"hash_2767e511882e6794", &function_c0dd49e279947594);
  level callback::add(#"hash_472bfd77b4d9614a", &function_23d57e953c8a20f);
  level callback::add(#"hash_4b6e460a881d6da6", &function_17aec1e5ce578ef6);
  level callback::add(#"hash_4b57400860de234e", &function_f12de54f3de6bdc0);
  level callback::add(#"hash_890a266bc5d64b1b", &function_adf8f2ef3d2f23c2);
  level callback::add(#"player_connect", &function_f9ec749f5254db40);
  level callback::add(#"hash_8a9074faaf7b732f", &function_72e0775f8af3e2c8);
  level callback::add(#"player_spawned", &function_4bd65c6d3f3119aa);
  level callback::add("on_zombie_ai_killed", &function_700076fbcf0ce6de);
  level callback::add(#"killstreak_can_trigger", &function_5532a1bf6661e432);
  level callback::add(#"hash_89720860d7fd7978", &function_219ddf701bf5ddb3);
  level callback::add("locust_launch_wunderbarrage", &namespace_fd6e7881c1ce461f::function_380301741164ece8);
  level callback::add(#"hash_874a75f9e033ec57", &namespace_1496f0baddd45fb7::function_e77f3a459c886b1c);
  level callback::add(#"hash_aeec77b89ab49d7c", &function_bd3f2e6f362aa4a9);
  level callback::add(#"hash_90eb4b9e3efce203", &function_fd8c75e1fd3c7254);
  level callback::add(#"hash_70700a7ae0ffa528", &function_b2ea7e1d5a0ca3dd);
  level callback::add(#"hash_7d450bcc4887da1e", &function_b283c0fc518ae8bf);
  level callback::add(#"hash_3e2eb4cb47f0d7b3", &function_97a6903ec3cd5b02);
  utility::registersharedfunc(#"zombie", #"hash_ec597a712c9bb135", &function_2923e4e60f984da);
  level thread function_149fcafa5137f98c();
  level.var_e9bce67d0022b869 = 10000;

  if(getdvarint(@ "hash_4d481e99ba28801f", 0)) {
    function_7837e830d5b13d91();
    level.locust_boss.var_93f1a41633f6bf5f thread scene::play([level.var_99042256ee32a16d], "battle_idle_virgil");
    level.var_99042256ee32a16d zombie_boss_virgil::function_a2b913f96098a098();
    level.var_99042256ee32a16d thread zombie_boss_virgil::function_c825c4732d518a50();
  } else {
    level thread function_69e1a2d8017c4944();
  }

  level thread function_46b0a9670a97a0bf();
  level thread namespace_80d8c01bd3951689::function_22ddd2966fdfbd0();
  function_dfc7572b4d718e3c();
  utility::flag_wait("boss_fight_end");
  level thread function_efbf0a45c4ba7936();
}

function private function_69e1a2d8017c4944() {
  level thread function_7075293f6ff7757();

  var_4ee3c45fad1e39f2 = getdvarint(@ "hash_65c7d199af184d6", 0);
  level.var_99042256ee32a16d zombie_boss_virgil::function_e4412fe713438709();

  if(var_4ee3c45fad1e39f2 == 2) {
    var_db761cd8dc156af4 = 0.25;
    var_dacb6f56a6f1888d = level.var_99042256ee32a16d.maxhealth * var_db761cd8dc156af4;
    level.var_99042256ee32a16d.health = int(level.var_99042256ee32a16d.maxhealth - var_dacb6f56a6f1888d);
  } else if(var_4ee3c45fad1e39f2 == 3) {
    var_db761cd8dc156af4 = (100 - level.locust_boss.var_ec288d10013c915e) / 100;
    var_dacb6f56a6f1888d = level.var_99042256ee32a16d.maxhealth * var_db761cd8dc156af4;
    level.var_99042256ee32a16d.health = int(level.var_99042256ee32a16d.maxhealth - var_dacb6f56a6f1888d);
  }

  level.var_99042256ee32a16d zombie_boss_virgil::function_c825c4732d518a50();
  utility::flag_wait("<dev string:x24>");

  if(var_4ee3c45fad1e39f2 > 1) {
    wait 1;
    level thread function_230c51fe75c30b33();
    level.var_99042256ee32a16d zombie_boss_virgil::function_dab167edcd6162fa();
    level thread function_7075393f6ff798a();
  }

  if(var_4ee3c45fad1e39f2 > 2) {
    wait 1;
    level.var_99042256ee32a16d utility::ent_flag_clear("<dev string:x45>");
    level.var_99042256ee32a16d zombie_boss_virgil::function_5018d8bc61c39553();
    level thread function_7075493f6ff7bbd();
  }

  level thread function_3dbb66c072b2ed73();
  level thread function_55bd1e39bc8ec36a();
}

function function_52bede95605c448d() {
  return level.locust_boss.var_4ed552a3c1201536;
}

function function_9a175032e129ea49() {
  return level.locust_boss.var_9489982d1305112c;
}

function function_17846b5d2c783c6f() {
  return level.locust_boss.var_a1f9caee8f9cc7b2;
}

function function_77bf79da6a2825ec(var_cb0621e35f0777b5 = 1) {
  self endon(#"disconnect");
  revive_player();
  destination = function_ae9b6227df1d3fe3();

  if(!self.var_35541497c394d312) {
    self.var_35541497c394d312 = self.deaths;
  }

  if(var_cb0621e35f0777b5) {
    hud_util::fade_out(level.locust_boss.var_739a41bbd1a52655, "white");
    var_d3823b80b1397854 = {
      #destination: destination, #angles: self.angles, #origin: self.origin
    };
    params = {
      #var_3d43a63b0ace2da6: 1, #player: self, #var_d3823b80b1397854: var_d3823b80b1397854
    };
    level thread namespace_e34b8c1692e43f7d::function_282a6b6d6476db81(params);
    self waittill(#"hash_27f6236b0086be3c");
    level.locust_boss.var_642560935ffd233d = arraycombineunique(level.locust_boss.var_642560935ffd233d, [self]);
    utility::flag_set("flag_locust_boss_players_entered");
    return;
  }

  self setadditionalstreamposuntilcleared(destination.origin);
  thread zm_fasttravel::function_8649f9a98d2d9ce3();
  thread zm_fasttravel::function_4f89a22055949335(1);
  thread zm_fasttravel::function_82590e8b31179537(destination, 1, undefined, 1, 0);
}

function private function_52d52ac5a9df175a() {
  scene_struct = self;

  foreach(var_2a55a6c133e00d8b in scene_struct.scenedata.sceneobjectdata) {
    ent = var_2a55a6c133e00d8b.entity;

    if(ent && ent.classname == "script_model") {
      if(var_2a55a6c133e00d8b.sceneobject.variant_object.xmodelname == "c_sat_zmb_pops") {
        ent.var_2fc3a5fb762afb6e = 0;
        ent.var_521099eccef67894 = 1;
        visibility_mode::function_3afc3bc470c80e61(ent, level.players[0].team);
      }
    }
  }
}

function function_7075293f6ff7757() {
  level endon(#"game_ended");
  level endon(#"hash_c7944c25ad06f095");

  if(level.locust_boss.var_abbebdb114e4f57f == 1) {
    return;
  }

  level.locust_boss.var_abbebdb114e4f57f = 1;
  level notify(#"hash_c7944925ad06eb7c");
  logstring("[LOCUST BOSS] Phase transition: Phase 1 started");

  if(!level.var_99042256ee32a16d) {
    function_7837e830d5b13d91();
  }

  level.var_99042256ee32a16d endon(#"death");
  level.var_99042256ee32a16d thread function_9b507e2b8cbc40a5();
  level.locust_boss.var_c67f4438ea8c963e utility::delaythread(level.locust_boss.var_a4ab93ebef0ec473, &scene::play, [level.var_99042256ee32a16d], ["virgil_intro"]);
  level.locust_boss.var_c67f4438ea8c963e scene::function_b339b51ecae661fc(level.var_99042256ee32a16d, "scene_done");
  utility::flag_wait("flag_locust_boss_players_entered");

  foreach(player in level.players) {
    player setsoundsubmix("sat_zm_locust_boss");
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"boss_intro");
  level.var_99042256ee32a16d zombie_boss_virgil::function_a2b913f96098a098();
  level.var_99042256ee32a16d thread zombie_boss_virgil::function_c825c4732d518a50();
  zombie_boss_virgil::function_a52f4e48df1c61e1(#"hash_e6d831382ad87bc6");
  level thread function_7b3a45c4fdbfc566();

  if(!level.locust_boss.var_678841c0a8f0fac8) {
    function_a5fe6fcf12812552();
  }

  level.var_99042256ee32a16d waittill(#"scene_done");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"boss_main");
  level thread function_dbbe015ee28b1bd3();
  level thread namespace_589ae4efe3ba85ad::function_41f5e51182a17fdc(65);
  level.locust_boss.var_678841c0a8f0fac8 show();
  level.locust_boss.pops_dialog_ent thread dialogue::say_self("dx_zm_lobf_bfp1_typa_lbf1bfstr");
  level thread namespace_5ef144c60f910deb::function_461e3466de15c0a4(level.locust_boss.var_678841c0a8f0fac8, level.var_99042256ee32a16d);
  function_ad915db840c90fb3(1023, 4, 8);
  level.var_99042256ee32a16d utility::ent_flag_wait("flag_virgil_intro_complete");

  if(function_17846b5d2c783c6f()) {
    utility::flag_set("mq_bs_show_guidance");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  var_7fe855abe7a9aba5 = utility::getStruct("robot_glocke_launch_loc", "targetname");
  level.locust_boss.var_678841c0a8f0fac8 boss_pops::function_4c469f7f8939560e(var_7fe855abe7a9aba5.origin);
  level.var_99042256ee32a16d thread zombie_boss_virgil::function_e4412fe713438709();
}

function function_7075393f6ff798a(params) {
  level endon(#"game_ended");
  level endon(#"hash_c7944b25ad06eee2");
  level.var_99042256ee32a16d endon(#"death");

  if(level.locust_boss.var_abbebdb114e4f57f == 2) {
    return;
  }

  level.var_99042256ee32a16d zombie_boss_virgil::function_c825c4732d518a50();

  if(function_17846b5d2c783c6f()) {
    utility::flag_clear("mq_bs_show_guidance");
    utility::flag_set("mq_bs_step_01");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  if(level.var_a0cc52751f52c09.var_8bf8803d4849493 && !level.var_a0cc52751f52c09.var_81ab5339f02114b6) {
    namespace_5ef144c60f910deb::function_a724066d97716575();
  }

  function_ad915db840c90fb3(1023, 1, 8);
  level.var_99042256ee32a16d utility::ent_flag_set("flag_locust_boss_pause_add_spawning");
  level thread function_90b2c3d0047952f3();
  level.var_99042256ee32a16d.var_83dea56ff1287a89 = 0;
  var_b5c2fe7aa3f65b1b = level.var_99042256ee32a16d.health / level.var_99042256ee32a16d.maxhealth * 100;
  var_2e9c65c99b2c6069 = var_b5c2fe7aa3f65b1b - level.locust_boss.var_ec288d10013c915e;
  var_40bb26ebf97c4a58 = (var_2e9c65c99b2c6069 / 2 + 2) / 100;
  level.locust_boss.var_1623eb1928ba7967 = min(var_40bb26ebf97c4a58, level.locust_boss.var_32e8dfeac4d9fdc2) * level.var_99042256ee32a16d.maxhealth;
  level.locust_boss.var_abbebdb114e4f57f = 2;
  level notify(#"hash_c7944c25ad06f095");
  logstring("[LOCUST BOSS] Phase transition: Phase 2 started");
  level.var_99042256ee32a16d utility::ent_flag_set("flag_virgil_intro_complete");
  level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_runic_volley_enabled");

  if(level.locust_boss.var_678841c0a8f0fac8 && isalive(level.locust_boss.var_678841c0a8f0fac8)) {
    level.locust_boss.var_678841c0a8f0fac8 kill();
  }

  level.locust_boss.var_942db576cc571861 thread scene::play(undefined, ["phase1_transition_pops_loop"]);
  level.locust_boss.var_942db576cc571861 function_52d52ac5a9df175a();
  level.var_99042256ee32a16d zombie_boss_virgil::function_760120540374bc8d();
  level callback::add(#"hash_d734f5978951ec2a", &function_413bc867dcfc7a1d);
  level callback::add(#"hash_293bd578dad314b7", &function_c2890d39733d97c0);
  level.locust_boss.var_883f4315da40d1c9 = level.locust_boss.var_3c83acb7f29c0e2c;
  level.locust_boss.var_be233d540338b55a = level.locust_boss.var_272ada3d19c33cbd;
  level namespace_589ae4efe3ba85ad::function_41f5e51182a17fdc(level.locust_boss.var_34ef5c3bedb64ec7);
  level.var_99042256ee32a16d utility::ent_flag_clear("flag_locust_boss_pause_add_spawning");
  level.var_99042256ee32a16d thread function_358d5c2dc3a83ee8();
  level.var_99042256ee32a16d zombie_boss_virgil::function_7962cd4502850b79();
  level.var_99042256ee32a16d metabone::function_169ab69956ed127("weakspot_forearm_right", 0);
  level.var_99042256ee32a16d metabone::function_169ab69956ed127("weakspot_elbow_right", 0);
  level.var_99042256ee32a16d metabone::function_169ab69956ed127("weakspot_chest_right", 0);
  level.var_99042256ee32a16d metabone::function_169ab69956ed127("weakspot_elbow_left", 0);
  level.var_99042256ee32a16d metabone::function_169ab69956ed127("weakspot_forearm_left", 0);

  if(function_17846b5d2c783c6f()) {
    if(level.locust_boss.var_45dc56c4d94a7067) {
      var_3932f2530419d216 = structcopy(zombie_boss_virgil::function_f8a229a16991533c(), 1);
      var_3932f2530419d216.var_1d1b105d59990439 = level.locust_boss.var_45dc56c4d94a7067;
      zombie_boss_virgil::function_3d52547cf27e2d36(var_3932f2530419d216);
    }

    if(level.locust_boss.var_ef7c0929439853be) {
      zombie_boss_virgil::function_b7a39a9bf03c92b7(level.locust_boss.var_ef7c0929439853be);
    }

    if(level.locust_boss.var_f934f9654157c0a5) {
      namespace_668b9bad66abe04d::function_304a04c4fbfbf30a(level.locust_boss.var_f934f9654157c0a5);
    }
  }
}

function function_7075493f6ff7bbd(params) {
  level endon(#"game_ended");
  level.var_99042256ee32a16d endon(#"death");
  level.var_99042256ee32a16d utility::ent_flag_wait("flag_virgil_is_ready");

  if(level.locust_boss.var_abbebdb114e4f57f == 3) {
    return;
  }

  level.locust_boss.var_abbebdb114e4f57f = 3;
  level notify(#"hash_c7944b25ad06eee2");
  logstring("[LOCUST BOSS] Phase transition: Phase 3 started");
  level callback::remove(#"hash_d734f5978951ec2a", &function_413bc867dcfc7a1d);
  level callback::remove(#"hash_293bd578dad314b7", &function_c2890d39733d97c0);
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_5550f26e36226edf");
  level.var_99042256ee32a16d val::set("virgil", "death", 0);
  level.var_99042256ee32a16d zombie_boss_virgil::function_e4412fe713438709();
  level.var_99042256ee32a16d thread function_7889284aec46c15a();
  level.var_99042256ee32a16d thread function_9cf2722dfb4745fa();
  level.var_99042256ee32a16d thread zombie_boss_virgil::function_ed45e41507b1667d();
  level.var_99042256ee32a16d thread zombie_boss_virgil::function_760120540374bc8d();
  level thread namespace_589ae4efe3ba85ad::function_19acc91d6a304892();
  level.var_99042256ee32a16d utility::ent_flag_set("flag_locust_boss_pause_add_spawning");
  level thread function_90b2c3d0047952f3();
  level thread function_c4452a75b0f45366();
  level.var_99042256ee32a16d utility::ent_flag_wait("flag_virgil_force_players_to_center");
  level thread namespace_589ae4efe3ba85ad::function_950d4585ce2b2a46();

  if(level.locust_boss.var_94b88bf373afeaee) {
    level.var_99042256ee32a16d utility::ent_flag_clear("flag_locust_boss_pause_add_spawning");
    level.locust_boss.var_90d8917d73cdb9ac thread function_313accf65ecc31c1();
  }

  zombie_boss_virgil::function_a52f4e48df1c61e1(#"hash_e7564cd0438f9e82");
  function_13ce8f50047401b0();

  if(function_17846b5d2c783c6f()) {
    utility::flag_set("mq_bs_show_guidance");
    utility::flag_set("mq_bs_step_02_a");
    utility::flag_set("mq_bs_step_02_b");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"boss_main");
  level thread function_2d5e343a8e72540e();
  var_14cd6fe555805aaa = namespace_fd7b16d2452999a9::function_5ac5fa188f92dd3b();
  var_6e6491e90f970810 = undefined;
  closest_dist_sq = undefined;

  foreach(var_ace2c73882414b8 in var_14cd6fe555805aaa) {
    dist_sq = distancesquared(var_ace2c73882414b8.end_point, level.locust_boss.var_86ebb89dc94521dd.origin);

    if(!isDefined(var_6e6491e90f970810) || dist_sq < closest_dist_sq) {
      closest_dist_sq = dist_sq;
      var_6e6491e90f970810 = var_ace2c73882414b8;
    }
  }

  level thread namespace_fd7b16d2452999a9::function_8dc03d228121adda(var_6e6491e90f970810);
  level.var_c9376b589ea0723.var_3c87de4ec640d314 = level.locust_boss.var_5bf494624fb165e8;
  level thread namespace_fd7b16d2452999a9::function_9b44b0b758f8469a(level.locust_boss.var_9a37a2dba34b9c29, level.locust_boss.var_74e5084f6f0f1dcc, level.locust_boss.var_f1ca7b2bc4d1abe3);
  level thread namespace_fd7b16d2452999a9::function_11135981b04b76d5();
  level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_stop_attacking");
  level.var_99042256ee32a16d utility::ent_flag_set("flag_virgil_runic_volley_enabled");
  level.var_99042256ee32a16d zombie_boss_virgil::function_e4412fe713438709();
  level thread function_54ada0a2b6c1cfce();
}

function private function_156c4dfcf529f702(var_31854a9e29e8d2d = 0) {
  level endon(#"game_ended");
  level.var_99042256ee32a16d endon(#"death");
  level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_busy_scene");
  level.var_99042256ee32a16d notify(#"hash_7ffd9295d37efbf1");
  level.var_99042256ee32a16d utility::ent_flag_set("flag_virgil_in_pain");
  level thread namespace_589ae4efe3ba85ad::function_950d4585ce2b2a46();
  level.var_99042256ee32a16d zombie_boss_virgil::function_1c3066df3a64ff1b("head");
  level.var_99042256ee32a16d metabone::function_169ab69956ed127("head", 1);
  level.var_99042256ee32a16d metabone::set_metabone_state("head", "exposed_enabled");

  if(var_31854a9e29e8d2d) {
    level.locust_boss.var_c67f4238ea8c91d8 scene::play([level.var_99042256ee32a16d], ["virgil_pain_heavy_volley"]);
  } else {
    level.locust_boss.var_c67f4238ea8c91d8 scene::play([level.var_99042256ee32a16d], ["virgil_pain_heavy"]);
  }

  level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_in_pain");
  level.locust_boss.var_c67f4438ea8c963e thread scene::play([level.var_99042256ee32a16d], "virgil_player_facing_idle");
}

function private function_8e960f8ef4ce0871(params) {
  if(self == level.var_99042256ee32a16d) {
    if(params.shitloc == "head" || level.var_99042256ee32a16d.var_e1e8440f02996bbd) {
      level.var_99042256ee32a16d.var_2b44f8c076fdbd73 = 1;
    }
  }
}

function private function_2d5e343a8e72540e() {
  var_a3ed71111ddc1c45 = namespace_dba99780c141b678::function_77d21320ab4c5981(level.locust_boss.var_f74ff6990a4b3922.origin, 1, 1);

  if(var_a3ed71111ddc1c45) {
    var_1b9a27890d2ec342 = namespace_dba99780c141b678::function_9e6cbb9351c6ff95([var_a3ed71111ddc1c45]);
    level thread namespace_dba99780c141b678::function_bcab9254cb785902(var_1b9a27890d2ec342, level.locust_boss.var_3fbea7eb0be38692);
    wait 0.25;
    function_3f0990d5f68b4b68();
    waitframe();
    function_23457cee10171ee0(1);
    playFX(utility::getfx("fire_trap_destroy"), level.locust_boss.var_f74ff6990a4b3922.origin);
  }

  if(level.locust_boss.var_b57c83e07016787a) {
    powerups::function_7275e99e3c9ca9a2("full_ammo", level.locust_boss.var_f74ff6990a4b3922.origin, "quest");
  }
}

function private function_54ada0a2b6c1cfce() {
  level endon(#"game_ended");
  level.var_99042256ee32a16d endon(#"death");
  level.var_99042256ee32a16d val::set("virgil", "death", 0);
  level.var_99042256ee32a16d callback::callback("agent_fake_defeat_health", {
    #health_percentage: level.locust_boss.var_f0fc324e83e30d1f
  });

  for(health_percentage = level.var_99042256ee32a16d.health / level.var_99042256ee32a16d.maxhealth * 100; health_percentage > level.locust_boss.var_f0fc324e83e30d1f; health_percentage = level.var_99042256ee32a16d.health / level.var_99042256ee32a16d.maxhealth * 100) {
    waitframe();
  }

  level.var_99042256ee32a16d utility::ent_flag_set("flag_virgil_stop_attacking");
  level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_runic_volley_enabled");
  level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_charge_bomb_enabled");
  level.var_99042256ee32a16d utility::ent_flag_wait("flag_virgil_is_ready");
  level thread function_7852a89cc455d84f();
}

function private function_7852a89cc455d84f() {
  level endon(#"game_ended");
  level.var_99042256ee32a16d endon(#"death");
  level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_in_pain");
  level.locust_boss.var_942db576cc571861 scene::cleanup(1);
  level.locust_boss.var_c67f4338ea8c940b scene::cleanup(1);
  function_a5fe6fcf12812552();
  waitframe();
  level.locust_boss.var_678841c0a8f0fac8 show();
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"boss_end");
  level.var_99042256ee32a16d utility::ent_flag_set("flag_locust_boss_pause_add_spawning");
  utility::delaythread(level.locust_boss.var_dffafaab2921d826, &function_53f4b886870e06a7);
  function_ad915db840c90fb3(1023, 4, 8);

  if(level.locust_boss.var_17ecde05d577dee1) {
    function_8fefc14e7445427d(-1);
  }

  level.locust_boss.var_c67f4938ea8ca13d scene::play([level.locust_boss.var_678841c0a8f0fac8, level.var_99042256ee32a16d], ["death_intro"]);
  health_percentage = level.var_99042256ee32a16d.health / level.var_99042256ee32a16d.maxhealth * 100;

  if(health_percentage > 4) {
    level.locust_boss.var_c67f4938ea8ca13d scene::play([level.locust_boss.var_678841c0a8f0fac8, level.var_99042256ee32a16d], ["death_loop"]);
  }

  level thread function_90b2c3d0047952f3();

  foreach(player in level.players) {
    player utility::delaythread(level.locust_boss.var_2f1438a3cdb80731, &namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69);
  }

  level.locust_boss.var_1494d211b49e450e.var_5af603e95a98d83e = 0;
  level utility::delaythread(level.locust_boss.var_2f1438a3cdb80731, &function_9ed8b90a7f7b7e7);
  level.var_99042256ee32a16d setCanDamage(0);
  level.var_99042256ee32a16d val::set("virgil", "damage", 0);
  level.locust_boss.var_c67f4938ea8ca13d thread scene::play([level.locust_boss.var_678841c0a8f0fac8, level.var_99042256ee32a16d], ["death_outro"]);
  utility::flag_wait("begin_end_scene");
  utility::flag_set("boss_fight_end");
}

function private function_9ed8b90a7f7b7e7() {
  level thread function_f244b91f9cb49322();
  level thread zombie_boss_virgil::function_9c386609d0280bef(#"hash_4321c006db0e88ca");
  level thread function_3f0990d5f68b4b68();
  level thread function_23457cee10171ee0(1);
  level thread function_70345f1ddf0c4aa();

  if(function_17846b5d2c783c6f()) {
    utility::flag_set("mq_bs_step_03");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_13ce8f50047401b0() {
  level endon(#"game_ended");
  level.var_99042256ee32a16d endon(#"death");
  utility::flag_wait("flag_locust_boss_ice_wall_data_ready");
  shadowvortex::function_1c7741b37105e2d9(&function_d6839bf51ac5dc76);
  utility::array_thread(utility::get_alive_players(1), &function_74355e9bb1dd020b);
  level thread namespace_80d8c01bd3951689::function_c3caec2115529287(level.locust_boss.var_ca217143f8bba31f, level.locust_boss.var_c9fd7f43f8934731);
  var_ac5f632d63fc563d = arraysort(level.locust_boss.var_52bbe6cd66b593d9, undefined, &namespace_dba99780c141b678::function_3d5e42923a9d0965);
  var_c208d7a14518756c = 1;

  for(i = 0; i < var_ac5f632d63fc563d.size; i++) {
    var_9ccd0caf40573546 = var_ac5f632d63fc563d[i];

    if(var_9ccd0caf40573546.row != var_c208d7a14518756c) {
      wait level.locust_boss.var_8b979abb87499b95;
      var_c208d7a14518756c = var_9ccd0caf40573546.row;
    }

    if(var_9ccd0caf40573546.var_bb49a7b7a65c957d) {
      level thread namespace_dba99780c141b678::function_bcab9254cb785902(var_9ccd0caf40573546, level.locust_boss.var_6285b5dc66cc849c);
      continue;
    }

    level thread namespace_dba99780c141b678::function_bcab9254cb785902(var_9ccd0caf40573546, level.locust_boss.var_1494d211b49e450e);
  }

  wait level.locust_boss.var_f667db67e736e53d;
  level.locust_boss.phase_3_collision disconnectPaths();
  level.locust_boss.phase_3_collision show();
  utility::delaythread(level.locust_boss.var_a3a2f9d475d6bf1f, &function_a6becc0fb4417c7f);
}

function private function_a6becc0fb4417c7f() {
  [phase_3_safe_volume] = getnoentvolumearray("phase_3_safe_volume", #targetname);
  alive_players = utility::get_alive_players(1);

  foreach(player in alive_players) {
    if(!ispointinvolume(player.origin, phase_3_safe_volume)) {
      player thread function_9ed9d5308f72f753(undefined, 0);
    }
  }

  level notify(#"hash_ab316cafd83b7677");
}

function private function_74355e9bb1dd020b() {
  self endon(#"disconnect");
  self.falldamageprotection = 1;
  level waittill(#"hash_ab316cafd83b7677");
  wait 2.5;
  self.falldamageprotection = undefined;
}

function private function_f244b91f9cb49322() {
  foreach(var_9ccd0caf40573546 in level.locust_boss.var_52bbe6cd66b593d9) {
    level thread namespace_dba99780c141b678::function_8042935f90748c9f(var_9ccd0caf40573546, level.locust_boss.var_6285b5dc66cc849c);
  }

  level thread namespace_dba99780c141b678::function_c03123422fb8e97d();
  level.locust_boss.phase_3_collision connectpaths();
  level.locust_boss.phase_3_collision hide();
  shadowvortex::function_df703f0d3c44e68e(&function_d6839bf51ac5dc76);
}

function function_7cdcdb5f43adfef7(target_name, var_73f400584ad22211 = undefined) {
  var_73f400584ad22211 = var_73f400584ad22211 ?? self.subclass;
  structs = utility::getStructArray(target_name, "targetname");

  foreach(struct in structs) {
    if(struct.script_noteworthy == var_73f400584ad22211) {
      return struct;
    }
  }
}

function function_90b2c3d0047952f3() {
  foreach(zombie in level.locust_boss.var_3a7c5451c5ba016f) {
    if(isalive(zombie) && !function_75c9d9e2b2d92794(zombie)) {
      if(zombie val::get("damageshield_allow_quest_kill")) {
        zombie utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
      }

      zombie kill();
    }
  }

  level.locust_boss.var_3a7c5451c5ba016f = [];
}

function function_4266e2c0c79cdd07() {
  return level.locust_boss.var_3a7c5451c5ba016f;
}

function function_53f4b886870e06a7() {
  level endon(#"game_ended");
  level.var_99042256ee32a16d endon(#"death");
  wait 1;
  var_ef58452436339895 = function_4266e2c0c79cdd07();

  foreach(zombie in var_ef58452436339895) {
    if(zombie && !function_75c9d9e2b2d92794(zombie)) {
      zombie.var_a13bed1ac47e1b2c = 1;
      zombie zombie_utils::function_46ea1b3f9d0c30e9(0);
      wait 0.4;
    }
  }
}

function function_b9f98165d48b9a1a() {
  level notify(#"hash_6a34a67110a8a92e");
}

function function_42ff753e6d5bc179() {
  level notify(#"hash_5afa166e1c990771");
}

function function_34a8c89ccb015bd7() {
  level endon(#"game_ended", #"hash_5afa166e1c990771", #"hash_6a34a67110a8a92e");
  level.var_99042256ee32a16d endon(#"death");
  var_ec54e183a6b8c5d5 = self;

  if(isstring(var_ec54e183a6b8c5d5.var_bee4413cf3d9bd65)) {
    level endon(var_ec54e183a6b8c5d5.var_bee4413cf3d9bd65);
  }

  var_ec54e183a6b8c5d5.var_8d3826cba9de74ef = 0;

  if(isDefined(var_ec54e183a6b8c5d5.var_239b65f9b1709ecc)) {
    wait var_ec54e183a6b8c5d5.var_239b65f9b1709ecc;
  }

  for(i = 0; i < var_ec54e183a6b8c5d5.var_d3f5f0cc01094984.size; i++) {
    var_c60105d2445aa45f = var_ec54e183a6b8c5d5.var_d3f5f0cc01094984[i];
    var_6f4b604e236495d5 = var_ec54e183a6b8c5d5.var_50b5fbd5a25b595[i];
    thread function_e2118341caccde40(var_c60105d2445aa45f, var_6f4b604e236495d5);
  }
}

function function_e2118341caccde40(var_c60105d2445aa45f, var_6f4b604e236495d5) {
  level endon(#"game_ended", #"hash_5afa166e1c990771", #"hash_6a34a67110a8a92e");
  level.var_99042256ee32a16d endon(#"death");
  var_ec54e183a6b8c5d5 = self;

  if(isstring(var_ec54e183a6b8c5d5.var_bee4413cf3d9bd65)) {
    level endon(var_ec54e183a6b8c5d5.var_bee4413cf3d9bd65);
  }

  num_to_spawn = var_6f4b604e236495d5.min;

  if(!var_ec54e183a6b8c5d5.var_13168de3d758bfa5) {
    if(!isDefined(var_ec54e183a6b8c5d5.var_cd510aa21ac99288[var_c60105d2445aa45f])) {
      var_ec54e183a6b8c5d5.var_cd510aa21ac99288[var_c60105d2445aa45f] = 0;
    }

    player_count = level.players.size;
    var_578c44e2bcc038d5 = math::lerp_fraction(1, 4, player_count);
    num_to_spawn = function_b25817cae82671d3(math::lerp(var_6f4b604e236495d5.min, var_6f4b604e236495d5.max, var_578c44e2bcc038d5));
  }

  var_617153ec0ad51a08 = var_ec54e183a6b8c5d5.var_2637d564b270bd8e ?? 0;

  if(isDefined(var_ec54e183a6b8c5d5.var_cfad8c7db8e390ba) && num_to_spawn > 0) {
    var_617153ec0ad51a08 = var_ec54e183a6b8c5d5.var_cfad8c7db8e390ba / num_to_spawn;
  }

  spawned_count = 0;
  timeout_sec = var_ec54e183a6b8c5d5.timeout_sec ?? 45;
  var_57fccf306846c7f3 = gettime() + timeout_sec * 1000;
  var_9cfe63fd0fe48257 = level.locust_boss.var_120adf3ec39843eb;

  if(isDefined(var_ec54e183a6b8c5d5.var_120adf3ec39843eb)) {
    var_9cfe63fd0fe48257 = int(math::lerp(var_ec54e183a6b8c5d5.var_120adf3ec39843eb.min, var_ec54e183a6b8c5d5.var_120adf3ec39843eb.max, var_578c44e2bcc038d5));
  }

  while(spawned_count < num_to_spawn && gettime() < var_57fccf306846c7f3) {
    if(level.var_99042256ee32a16d utility::ent_flag("flag_locust_boss_pause_add_spawning") || getdvarint(@ "hash_944c6817d0d4d21a", 0)) {
      return;
    }

    if(level.locust_boss.var_3a7c5451c5ba016f.size < var_9cfe63fd0fe48257) {
      zombie = function_fcc576ce75ae207c(var_ec54e183a6b8c5d5, var_c60105d2445aa45f);

      if(isDefined(zombie)) {
        spawned_count++;
      }
    }

    if(!isDefined(var_617153ec0ad51a08) || var_617153ec0ad51a08 == 0) {
      waitframe();
      continue;
    }

    wait var_617153ec0ad51a08;
  }
}

function function_313accf65ecc31c1() {
  self notify(#"hash_e4f2d958d46478cb");
  self endon(#"hash_e4f2d958d46478cb");
  level notify(#"hash_5afa166e1c990771");
  level endon(#"game_ended", #"hash_5afa166e1c990771");
  level.var_99042256ee32a16d endon(#"death");
  var_f067bc712bd84043 = self;
  level.locust_boss.var_4721b8a237c452ba = 0;

  if(isstring(var_f067bc712bd84043.var_bee4413cf3d9bd65)) {
    level endon(var_f067bc712bd84043.var_bee4413cf3d9bd65);
  }

  var_874a374f6314c47b = 0;
  var_a2fa061209b9e70c = [];
  var_f067bc712bd84043.var_8d3826cba9de74ef = 0;

  foreach(subclass in var_f067bc712bd84043.var_d3f5f0cc01094984) {
    var_a2fa061209b9e70c[subclass] = 0;
  }

  var_b51b283e85c6f7b0 = 1;

  if(isarray(var_f067bc712bd84043.var_f250c4df13fe7fa1)) {
    player_count = level.players.size;
    var_578c44e2bcc038d5 = math::lerp_fraction(1, 4, player_count);
    var_120adf3ec39843eb = int(math::lerp(var_f067bc712bd84043.var_f250c4df13fe7fa1[0], var_f067bc712bd84043.var_f250c4df13fe7fa1[1], var_578c44e2bcc038d5));
    var_f89a20da47c7fe06 = maxint(player_count - 1, 1);
    var_43ca57fbf18f6e5e = math::lerp_fraction(1, 4, var_f89a20da47c7fe06);
    var_24771fed9da001d2 = int(math::lerp(var_f067bc712bd84043.var_f250c4df13fe7fa1[0], var_f067bc712bd84043.var_f250c4df13fe7fa1[1], var_43ca57fbf18f6e5e));
    var_b51b283e85c6f7b0 = var_24771fed9da001d2 / var_f067bc712bd84043.var_f250c4df13fe7fa1[0];
  } else {
    var_120adf3ec39843eb = var_f067bc712bd84043.var_120adf3ec39843eb;
  }

  var_5e0c20018999fcc6 = undefined;

  if(var_f067bc712bd84043.var_cfad8c7db8e390ba) {
    var_5e0c20018999fcc6 = var_f067bc712bd84043.var_cfad8c7db8e390ba / var_120adf3ec39843eb;
  }

  while(true) {
    var_32c4e1b52e9ec477 = utility::random_weighted(var_f067bc712bd84043.var_d3f5f0cc01094984, var_f067bc712bd84043.var_f960b3f8e7bd82ad);

    if(function_aa50926973c6d069(var_f067bc712bd84043, var_a2fa061209b9e70c, var_32c4e1b52e9ec477)) {
      waitframe();
      continue;
    }

    var_1e193eb0ea750f13 = zm_utility::function_cf67225ad7a03071();
    var_93aa0d163f5afaea = var_120adf3ec39843eb - var_1e193eb0ea750f13;

    if(var_93aa0d163f5afaea > 0) {
      zombie = function_fcc576ce75ae207c(var_f067bc712bd84043, var_32c4e1b52e9ec477);

      if(zombie) {
        var_874a374f6314c47b++;
        var_a2fa061209b9e70c[var_32c4e1b52e9ec477]++;
      }

      var_17c3760d1b7569b9 = var_f067bc712bd84043.var_17c3760d1b7569b9 ?? getdvarfloat(@ "hash_c633bd0b588d9979", 0.25);
      var_beb995718940175b = var_f067bc712bd84043.var_beb995718940175b ?? getdvarfloat(@ "hash_ef186178bff30dab", 1.5);
      var_a7e9ce1d565fc9f8 = clamp(math::lerp_fraction(0, var_120adf3ec39843eb, var_1e193eb0ea750f13), 0, 1);
      var_5ce0039d37090994 = math::lerp(var_17c3760d1b7569b9, var_beb995718940175b, var_a7e9ce1d565fc9f8);
      var_5ce0039d37090994 *= var_b51b283e85c6f7b0;
      var_2637d564b270bd8e = 1 / var_5ce0039d37090994;
      var_2637d564b270bd8e = min(var_2637d564b270bd8e, level.locust_boss.var_930f2ef877e8c779);

      if(level.locust_boss.var_4721b8a237c452ba > 0) {
        var_2637d564b270bd8e = 0;
        level.locust_boss.var_4721b8a237c452ba = max(level.locust_boss.var_4721b8a237c452ba - 1, 0);
      }

      if(var_2637d564b270bd8e <= 0) {
        waitframe();
      } else if(var_874a374f6314c47b < var_120adf3ec39843eb && isDefined(var_5e0c20018999fcc6) && var_5e0c20018999fcc6 > 0) {
        wait var_5e0c20018999fcc6;
      } else {
        wait var_2637d564b270bd8e;
      }

      continue;
    }

    waitframe();
  }
}

function function_75c9d9e2b2d92794(zombie) {
  return zombie && (zombie.basearchetype == "zombie_boss_virgil" || zombie.basearchetype == "boss_pops");
}

function private function_aa50926973c6d069(var_f067bc712bd84043, var_a2fa061209b9e70c, var_32c4e1b52e9ec477) {
  var_5730940ed13e182 = 0;

  if(level.var_99042256ee32a16d utility::ent_flag("flag_locust_boss_pause_add_spawning") || level.var_99042256ee32a16d utility::ent_flag("flag_locust_boss_pause_ambient_add_spawning")) {
    var_5730940ed13e182 = 1;
  } else if(getdvarint(@ "hash_944c6817d0d4d21a", 0)) {
    var_5730940ed13e182 = 1;
  } else if(level.locust_boss.var_3a7c5451c5ba016f.size >= level.locust_boss.var_120adf3ec39843eb) {
    var_5730940ed13e182 = 1;
  } else if(level.var_99042256ee32a16d utility::ent_flag("flag_locust_boss_pause_add_spawning") || level.var_99042256ee32a16d utility::ent_flag("flag_locust_boss_pause_ambient_add_spawning")) {
    var_5730940ed13e182 = 1;
  }

  if(var_a2fa061209b9e70c[var_32c4e1b52e9ec477] >= var_f067bc712bd84043.var_518ecb83937bd505[var_32c4e1b52e9ec477]) {
    var_5730940ed13e182 = 1;
  }

  return var_5730940ed13e182;
}

function private function_fcc576ce75ae207c(var_f067bc712bd84043, subclass) {
  zombie = undefined;
  var_395649a1ecde9e39 = var_f067bc712bd84043.var_783c4a7b18561ebe[subclass] ?? level.locust_boss.var_1c20af01180087e0[subclass];
  var_c0b50f6020ef7a86 = var_f067bc712bd84043.var_acdf804d5a6fed94 && randomint(100) < level.locust_boss.var_d3cb692a83b72d98 || var_f067bc712bd84043.var_fc3a7cc0ec4c2d1;

  if(var_c0b50f6020ef7a86 || !isarray(var_395649a1ecde9e39) || var_395649a1ecde9e39.size == 0) {
    var_395649a1ecde9e39 = zone_spawner::function_20c574a6ba7cc5c6(["zone_boss_arena"], subclass);
  }

  spawn_loc = utility::array_random(var_395649a1ecde9e39);
  var_342976f572f635d7 = function_b3988325430ce242(subclass);

  if(!isDefined(var_f067bc712bd84043.var_cd510aa21ac99288[subclass])) {
    var_f067bc712bd84043.var_cd510aa21ac99288[subclass] = 0;
  }

  if(isvector(spawn_loc.origin)) {
    zombie = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(var_342976f572f635d7, spawn_loc.origin, spawn_loc.angles, zm_utility::function_bd2c15d9f0354e97());
  }

  if(isDefined(zombie)) {
    if(var_f067bc712bd84043.var_9ee456c4a9f3b6b) {
      zombie.var_772c1d46c61305f8 = 1;
      zombie.var_825b17c932865df = 1;
      zombie val::set("boss_zombie", "ignore_cleanup", 1);
      zombie.var_15598d8e493afe88 = 1;
    }

    var_f067bc712bd84043.var_cd510aa21ac99288[subclass]++;
    level.locust_boss.var_3a7c5451c5ba016f[level.locust_boss.var_3a7c5451c5ba016f.size] = zombie;
    zombie.var_f067bc712bd84043 = var_f067bc712bd84043;
    zombie.spawn_loc = spawn_loc;
    zombie.var_830131121e53231b = var_f067bc712bd84043.var_830131121e53231b;
    zombie.var_33d9fb83f023e633 = var_f067bc712bd84043.var_33d9fb83f023e633;
    zombie.var_f895c28d17024434 = 1;
    zombie.var_334b92d8a51f2d1c = gettime();

    if(isDefined(var_f067bc712bd84043.var_92205a04ae82189f)) {
      zombie.var_8c780611bf9fe4ae = var_f067bc712bd84043.var_92205a04ae82189f * 1000;
    }

    zombie thread agent_spawner::function_ce10e453e7f7bb8e(spawn_loc);

    if(isDefined(var_f067bc712bd84043.var_e7f8b5e9e395eac4)) {
      var_410521ef65c6c757 = level.var_99042256ee32a16d zombie_utils::function_4bf8f8029470b1a();
      var_1e9b5c4ba7d895f0 = min(var_410521ef65c6c757 + level.locust_boss.var_73070b2a3482c5bb, int(var_410521ef65c6c757 * var_f067bc712bd84043.var_e7f8b5e9e395eac4));
      zombie zombie_utils::function_b9f07a39b299f9d6(var_1e9b5c4ba7d895f0, 1, 1);
    } else {
      zombie zombie_utils::function_b9f07a39b299f9d6(level.var_99042256ee32a16d zombie_utils::function_4bf8f8029470b1a(), 1, 1);
    }

    zombie function_7f8988ce63c1623d(0);
    zombie utility::delaycallendon(5, "death", &function_7f8988ce63c1623d, 1);
    var_8faf9e9cc1aa18ca = var_f067bc712bd84043.var_34f6debcf4497d2a ?? &function_acf02770d0dc43ac;
    zombie.var_50c96a5c56dab386 = var_8faf9e9cc1aa18ca;
    zombie.no_powerups = 1;
    var_5c005c1cbe763ef0 = zombie function_64e64f7de078405f(var_f067bc712bd84043.speeds);
    zombie zombie_utils::function_a8ce00e0448cb6f0(var_5c005c1cbe763ef0, "locust_boss", 5);

    if(isfunction(var_f067bc712bd84043.var_8fbc4a4ae0b05e7e)) {
      zombie thread[[var_f067bc712bd84043.var_8fbc4a4ae0b05e7e]]();
    }
  }

  return zombie;
}

function private function_acf02770d0dc43ac() {
  var_6e30eb840c024a84 = level.locust_boss.var_eb653dd8d957a667;
  attacker = isDefined(self.last_dmg_struct) ? self.last_dmg_struct.eattacker : undefined;

  if(self.aicategory == "normal" && isstartstr(self.subclass, "zombie_base_armored") && isPlayer(attacker)) {
    var_168b2a9f64cb7619 = function_8159419607fd6f64(attacker);

    if(var_168b2a9f64cb7619) {
      var_6e30eb840c024a84 = var_168b2a9f64cb7619;
    }
  }

  var_245f1c4b1d5b3e81 = 1;
  zombie_droppos = self.origin;
  var_16bbbc8e16421337 = {
    #droppos: zombie_droppos ?? self.origin, #dropquantity: var_245f1c4b1d5b3e81, #droplist: var_6e30eb840c024a84
  };
  return var_16bbbc8e16421337;
}

function private function_ba7abe17363289ac() {
  var_6e30eb840c024a84 = level.locust_boss.var_d58a745178e211ff;
  attacker = isDefined(self.last_dmg_struct) ? self.last_dmg_struct.eattacker : undefined;

  if(self.aicategory == "normal" && isstartstr(self.subclass, "zombie_base_armored") && isPlayer(attacker)) {
    var_168b2a9f64cb7619 = function_8159419607fd6f64(attacker);

    if(var_168b2a9f64cb7619) {
      var_6e30eb840c024a84 = var_168b2a9f64cb7619;
    }
  }

  var_245f1c4b1d5b3e81 = 1;
  zombie_droppos = self.origin;
  var_16bbbc8e16421337 = {
    #droppos: zombie_droppos ?? self.origin, #dropquantity: var_245f1c4b1d5b3e81, #droplist: var_6e30eb840c024a84
  };
  return var_16bbbc8e16421337;
}

function private function_8159419607fd6f64(attacker) {
  if(attacker.maxarmorhealth == 0) {
    return;
  }

  var_7369442765bcdccc = math::lerp(0, 3, attacker.armorhealth / attacker.maxarmorhealth);
  var_8caf6d1fde4eec61 = attacker armor::function_22290101992e4874();
  var_fcc7dfa3b4e743ce = clamp(math::lerp_fraction(0, 6, var_7369442765bcdccc + var_8caf6d1fde4eec61), 0, 1);
  var_2b2fb7f60ba3a04a = var_fcc7dfa3b4e743ce * 100;

  if(attacker.var_a1faa64d8c07872e) {
    return;
  }

  if(var_2b2fb7f60ba3a04a <= 33) {
    return level.locust_boss.var_f58d54140851ab7c[2];
  }

  if(var_2b2fb7f60ba3a04a > 33 && var_2b2fb7f60ba3a04a <= 66) {
    return level.locust_boss.var_f58d54140851ab7c[1];
  }

  if(var_2b2fb7f60ba3a04a > 85 && var_2b2fb7f60ba3a04a < 100) {
    return level.locust_boss.var_f58d54140851ab7c[0];
  }
}

function private function_ae9b6227df1d3fe3() {
  var_bfbd5040a053a006 = utility::getStruct("boss_player_entry_loc", "targetname");
  var_bfbd5040a053a006.locations = utility::getStructArray(var_bfbd5040a053a006.target, "targetname");
  assert(var_bfbd5040a053a006.locations.size == 4);
  return var_bfbd5040a053a006.locations[self getentitynumber() % 4];
}

function function_d5a7054c4568605c() {
  if(!level.var_99042256ee32a16d) {
    return [];
  }

  return level.var_99042256ee32a16d.var_887c7621f818de31;
}

function private function_807d65800f628da1() {
  level.var_654073823a58b613 = undefined;
  level.var_9c0d12c8f8edeb3d = undefined;
  level.var_528647642745abab = undefined;
  level.var_328791597304e46b = undefined;
  level.var_9075568a1189c7c9 = undefined;
}

function private function_c1657a2bd936a248() {
  if(level.locust_boss.var_ab99e7b07fbc9244) {
    params = spawnStruct();
    params.timestamp = gettime();
    params.questname = #"zm_sat_locust_mq";
    params.var_b109f2cfa7459e97 = 1;

    if(isDefined(level.locust_boss.var_642560935ffd233d)) {
      params.var_642560935ffd233d = level.locust_boss.var_642560935ffd233d;
      level callback::callback(#"zm_mq_quest_complete", params);
      params.event = #"zm_mq_quest_complete";
      level callback::callback(#"hash_6c71d319dc089c27", params);
    }

    return;
  }

  zm_vo::function_c0b0828d1107c141(undefined, 1);
}

function private function_efbf0a45c4ba7936() {
  level endon(#"game_ended");
  level.var_9c0d12c8f8edeb3d = undefined;
  level.var_528647642745abab = undefined;
  utility::clearsharedfunc(#"zombie", #"hash_ec597a712c9bb135");

  foreach(player in level.players) {
    player clearsoundsubmix("sat_zm_locust_boss");
  }

  level.cratedropdata.heliheight = level.locust_boss.var_500a93937951dac4;
  heightent = killstreak_utility::getkillstreakairstrikeheightent();
  heightent.origin = level.locust_boss.var_8b1d8f6e6a206628;
  function_807d65800f628da1();
  zm_round_spawning::function_b1aacaee86092345(0, "locust_boss_pause_round_spawning");
  zm_round_spawning::function_b1aacaee86092345(1, "final_scene");
  zm_utility::function_d65026d5f7ec85db();
  level thread function_3f0990d5f68b4b68();
  utility::clearsharedfunc(#"hash_e4ced76518fe2970", #"hash_81b4031a7e745d19");
  utility::clearsharedfunc(#"hash_e4ced76518fe2970", #"hash_92958a874adb388f");
  level callback::remove(#"hash_debef5bed7f19ebf", &function_ef95129f5503d36c);
  level callback::remove(#"hash_2767e511882e6794", &function_c0dd49e279947594);
  level callback::remove(#"hash_472bfd77b4d9614a", &function_23d57e953c8a20f);
  level callback::remove(#"hash_4b6e460a881d6da6", &function_17aec1e5ce578ef6);
  level callback::remove(#"hash_4b57400860de234e", &function_f12de54f3de6bdc0);
  level callback::remove(#"hash_890a266bc5d64b1b", &function_adf8f2ef3d2f23c2);
  level callback::remove(#"killstreak_can_trigger", &function_5532a1bf6661e432);
  level callback::remove(#"player_connect", &function_f9ec749f5254db40);
  level callback::remove(#"hash_8a9074faaf7b732f", &function_72e0775f8af3e2c8);
  level callback::remove(#"player_spawned", &function_4bd65c6d3f3119aa);
  level callback::remove("locust_launch_wunderbarrage", &namespace_fd6e7881c1ce461f::function_380301741164ece8);
  level callback::remove(#"hash_874a75f9e033ec57", &namespace_1496f0baddd45fb7::function_e77f3a459c886b1c);
  level callback::remove(#"hash_aeec77b89ab49d7c", &function_bd3f2e6f362aa4a9);
  level callback::remove(#"hash_90eb4b9e3efce203", &function_fd8c75e1fd3c7254);
  level callback::remove(#"hash_70700a7ae0ffa528", &function_b2ea7e1d5a0ca3dd);
  level callback::remove(#"hash_7d450bcc4887da1e", &function_b283c0fc518ae8bf);
  level callback::remove(#"hash_3e2eb4cb47f0d7b3", &function_97a6903ec3cd5b02);
  level thread namespace_dba99780c141b678::cleanup();
  level thread namespace_80d8c01bd3951689::function_cfa92a3ff6d70632();
  level thread namespace_fd7b16d2452999a9::function_fb1b5d4ec6ce76bd();
  level thread function_c1657a2bd936a248();
  level utility::flag_set("mq_step_02");

  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
    player thread revive_player();
  }

  utility::flag_clear("boss_fight_start");
  level.locust_boss.is_active = 0;
  function_c32ea4de009cc0d4();
}

function private function_c32ea4de009cc0d4() {
  level endon(#"game_ended");

  if(level.locust_boss.var_17ecde05d577dee1) {
    function_785dee38bd826ae2();
  }

  if(level.locust_boss.pops_dialog_ent) {
    level.locust_boss.pops_dialog_ent delete();
  }

  level.locust_boss.var_c67f4438ea8c963e scene::cleanup(1);
  level.locust_boss.var_c67f4338ea8c940b scene::cleanup(1);
  level.locust_boss.var_c67f4238ea8c91d8 scene::cleanup(1);
  level.locust_boss.var_c67f4938ea8ca13d scene::cleanup(1);
  level.locust_boss.var_942db576cc571861 scene::cleanup(1);
  level.locust_boss.var_93f1a41633f6bf5f scene::cleanup(1);
  level.locust_boss.var_8cb04e1b207cb0fc scene::cleanup(1);
  teleport_pos = utility::getStruct("boss_exfil_loc", "targetname");
  var_f8a710a43590c8b1 = 0;

  foreach(player in level.players) {
    player val::set("boss_exfil_transition", "ignore_afk", 1);
  }

  if(level.locust_boss.var_ab99e7b07fbc9244) {
    utility::array_thread(level.players, &val::set, "final_vote", "ignoreme", 1);
    var_f8a710a43590c8b1 = zm_quest::function_3477750f338de598(teleport_pos, &"zm_sat_locust/mission_complete_exfil", undefined, 0);
    utility::array_thread(level.players, &val::reset, "final_vote", "ignoreme");
  } else {
    foreach(player in level.players) {
      level thread zm_fasttravel::function_cbb08198e7c84adf(teleport_pos, player, undefined, undefined, 0);
    }
  }

  level.var_e9bce67d0022b869 = undefined;
  function_ad915db840c90fb3(1023, 1, 6);

  if(!var_f8a710a43590c8b1) {
    level thread function_78f9d6116fa25d95(teleport_pos);
  }

  level notify(#"hash_1a56ce6d49d1a451");
  level.locust_boss.var_642560935ffd233d = [];
  level val::reset("val_locust_boss_fight", "task_logic_activate");
  utility::delaythread(level.locust_boss.var_e9e379528e296063, &zone_manager::function_b59ce32b3b1a7b17, "zone_boss_arena", 0);
}

function private function_7837e830d5b13d91() {
  spawn_loc = function_7cdcdb5f43adfef7("titan_spawn_loc", "zombie_boss_virgil");
  level.var_99042256ee32a16d = agent_manager::spawn_agent("zombie_boss_virgil", spawn_loc.origin, spawn_loc.angles, "team_hundred_ninety_nine");
  level.var_99042256ee32a16d zombie_boss_virgil::function_c0e77c8f500f805c();
  logstring("[LOCUST BOSS] Spawned Virgil at location: " + level.var_99042256ee32a16d.origin);
  level.var_99042256ee32a16d.var_2fc3a5fb762afb6e = 0;
  level.var_99042256ee32a16d.var_521099eccef67894 = 1;
  visibility_mode::function_3afc3bc470c80e61(level.var_99042256ee32a16d, level.var_99042256ee32a16d.team);
  level thread function_6952717caa7a6608();
  var_31a9d5a896e0741 = utility::getStructArray("boss_projectile_spawn_loc", "targetname");
  var_cd1ebc270ee0cf32 = utility::getStruct("boss_charge_bomb_loc", "targetname");
  var_66f59ae9c3642a1c = utility::getStruct("boss_charge_bomb_end_loc", "targetname");
  var_4abad88f286a8f32 = utility::getStruct("boss_charge_bomb_explosion_loc", "targetname");
  var_26827aa210cb773e = utility::getStruct("boss_charge_debris_loc", "targetname");
  var_76b7be372201674e = utility::getStruct("boss_totem_spawn_loc", "targetname");
  var_e2c82367fdd744c3 = utility::getStructArray("ice_wall_start", "targetname");
  var_c05f9ba3874cf792 = utility::getStructArray("ice_clump_start", "targetname");
  var_4794612351bf0a27 = vectorNormalize(level.locust_boss.var_7831fc207b06d309.origin - level.locust_boss.var_86ebb89dc94521dd.origin);
  level.var_99042256ee32a16d thread namespace_fd7b16d2452999a9::function_a0cc966f5ca655d9(var_31a9d5a896e0741);
  level.var_99042256ee32a16d thread namespace_589ae4efe3ba85ad::function_a0cc966f5ca655d9(var_cd1ebc270ee0cf32, var_66f59ae9c3642a1c, var_4abad88f286a8f32, var_26827aa210cb773e);
  level.var_99042256ee32a16d thread namespace_dba99780c141b678::function_a0cc966f5ca655d9(var_e2c82367fdd744c3, var_c05f9ba3874cf792, var_4794612351bf0a27);
  level.var_99042256ee32a16d thread namespace_668b9bad66abe04d::function_a0cc966f5ca655d9(var_76b7be372201674e);
  level thread function_ea241fe8c3652bc8();
  var_edf196138adf1c4 = max(zm_utility::get_round_number(), function_b80976b7930587b4());

  if(level.var_99042256ee32a16d zombie_utils::function_4bf8f8029470b1a() < var_edf196138adf1c4) {
    level.var_99042256ee32a16d zombie_utils::function_b9f07a39b299f9d6(var_edf196138adf1c4, 0, 1);
  }

  if(getdvarint(@ "hash_8b110b65590c8a61", 0)) {
    level.var_99042256ee32a16d val::set("<dev string:x5c>", "<dev string:x63>", 0);
  }

  level.var_99042256ee32a16d.var_c7cc8d9838136fcd = {
    #var_a2b544087983e9ad: &function_49c5fc3fd6543e7c, #var_f98e8fb2c3470ba1: ["secondary"]
  };
  level.var_99042256ee32a16d zombie_boss_virgil::function_333e5267a078290c("head");
  level.var_99042256ee32a16d thread zombie_boss_virgil::function_c825c4732d518a50();
  level.var_99042256ee32a16d val::set("virgil", "death", 0);

  if(function_17846b5d2c783c6f()) {
    var_71bc9b057f169597 = ["weakspot_forearm_right", "weakspot_elbow_right", "weakspot_chest_right", "weakspot_stomach_left", "weakspot_armpit_left", "weakspot_elbow_left", "weakspot_forearm_left"];

    for(i = 0; i < var_71bc9b057f169597.size; i++) {
      location = var_71bc9b057f169597[i];
      namespace_e495dd30b8e3f508::function_295a36ef38f5acae(getxhash(location), level.var_99042256ee32a16d.var_efaac172cb50caf4[location]);
    }
  }
}

function private function_a5fe6fcf12812552() {
  level.locust_boss.var_678841c0a8f0fac8 = agent_manager::spawn_agent("boss_pops", (0, 0, 0), (0, 0, 0), level.players[0].team);
  logstring("[LOCUST BOSS] Spawned Pops at location: " + level.locust_boss.var_678841c0a8f0fac8.origin);
  level.locust_boss.var_678841c0a8f0fac8.var_2fc3a5fb762afb6e = 0;
  level.locust_boss.var_678841c0a8f0fac8.var_521099eccef67894 = 1;
  visibility_mode::function_3afc3bc470c80e61(level.locust_boss.var_678841c0a8f0fac8, level.locust_boss.var_678841c0a8f0fac8.team);
  var_9f19b3714f69a042 = utility::getStruct("robot_glocke_intro_launch_loc", "targetname");
  structs = utility::getStructArray("robot_barrage_launch_loc", "targetname");
  var_8b9457e4f27546f0 = [];

  foreach(struct in structs) {
    var_8b9457e4f27546f0[var_8b9457e4f27546f0.size] = struct.origin;
  }

  level.locust_boss.var_678841c0a8f0fac8 boss_pops::function_1d553e9d7f5f1f2e(var_8b9457e4f27546f0);
  level.locust_boss.var_678841c0a8f0fac8 boss_pops::function_4c469f7f8939560e(var_9f19b3714f69a042.origin);
}

function private function_6952717caa7a6608() {
  level endon(#"game_ended");
  level.var_99042256ee32a16d waittill(#"death");

  if(!utility::flag("boss_fight_end") && !utility::flag("flag_locust_boss_players_lost")) {
    utility::flag_set("boss_fight_end");
  }
}

function private function_785dee38bd826ae2() {
  overlord::function_f2fedd3be0be82ef();

  foreach(player in level.players) {
    player thread revive_player();
    player function_75bb03a2ad3b4b09();
    player setclienttriggeraudiozone("zm_sat_locust_outro_igc");
    level thread game_utility::fadetoblackforplayer(player, 1, level.locust_boss.var_f4e2cc1360f58fce);
  }

  wait level.locust_boss.var_f4e2cc1360f58fce;
  level.locust_boss.var_c67f4938ea8ca13d scene::cleanup(1);
  level.locust_boss.var_c67f4338ea8c940b scene::cleanup(1);

  if(level.locust_boss.var_678841c0a8f0fac8) {
    level.locust_boss.var_678841c0a8f0fac8 val::reset("pops", "death");
    level.locust_boss.var_678841c0a8f0fac8 kill();
  }

  if(level.var_99042256ee32a16d) {
    level.var_99042256ee32a16d val::reset("virgil", "death");
    level.var_99042256ee32a16d kill();
  }

  removeallcorpses();
  startnoninteractivesequence();
  setomnvar("scriptable_loot_hide", 1);
  function_23457cee10171ee0();
  function_70345f1ddf0c4aa(1);
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"endigc");

  foreach(player in level.players) {
    utility::delaythread(1, &game_utility::fadetoblackforplayer, player, 0, level.locust_boss.var_f4e2cc1360f58fce);
  }

  level.locust_boss.var_b77c50fc08ede4e4 scene::play(undefined, undefined, "sat_cin_zm_locust_outro");

  foreach(player in level.players) {
    player val::reset_all("igc_val_locust_boss_fight");
    player clearclienttriggeraudiozone();
  }

  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"endigc");
  stopcinematicforall(1, 1);
  function_4d2cf7ef166227();
  level.locust_boss.var_b77c50fc08ede4e4 utility::delaythread(1, &scene::cleanup, 1);
  setomnvar("scriptable_loot_hide", 0);
}

function private function_8fefc14e7445427d(var_8c1bb51515a07831) {
  level.locust_boss.var_b77c50fc08ede4e4 scene::pre_stream(undefined, undefined, var_8c1bb51515a07831, "sat_cin_zm_locust_outro");
}

function private function_75bb03a2ad3b4b09() {
  val::set("igc_val_locust_boss_fight", "killstreaks", 0);
  val::set("igc_val_locust_boss_fight", "damage", 0);
  val::set("igc_val_locust_boss_fight", "freezecontrols", 1);
  val::set("igc_val_locust_boss_fight", "allow_movement", 0);
  val::set("igc_val_locust_boss_fight", "ignoreme", 1);
  val::set("igc_val_locust_boss_fight", "ignore_afk", 1);
  val::set("igc_val_locust_boss_fight", "show_hud", 0);
  battlechatter_mp::disablebattlechatter(self);
}

function private function_78f9d6116fa25d95(teleport_pos) {
  foreach(player in level.players) {
    player val::reset("boss_exfil_transition", "ignore_afk");
    player playerlogic::playerhasmoved();
  }

  wait level.locust_boss.var_65556bb3ce28bef6;
  level thread zm_quest::function_2e003fa13e881f92(teleport_pos);
  wait level.locust_boss.var_a43aedfbf56783d5;
  zm_exfil::function_f26901c860968ae9(0);
  zm_round_spawning::function_b1aacaee86092345(0, "final_scene");
  level utility::flag_set("rbz_allow_exfil");
}

function private function_e5bc572edb237317(var_be866219ba036c6, var_77fc4ed806f5cac9, var_51c533560222849c, var_9e41dd30435985b7) {
  return function_ae9b6227df1d3fe3();
}

function private revive_player() {
  if(!isalive(self) || self.sessionstate == "spectator") {
    thread playerlogic::spawnclient();

    if(!isalive(self) || self.sessionstate == "spectator") {
      utility::waittill_any_timeout(5, "spawned_player");
    }
  }

  if(player::isinlaststand(self)) {
    laststand::exit("last_stand_revived", self);
  }
}

function private function_3dbb66c072b2ed73() {
  self notify(#"hash_6ef1ed13e5e5b97d");
  self endon(#"hash_6ef1ed13e5e5b97d");
  level endon(#"game_ended");
  level.var_99042256ee32a16d endon(#"death");

  while(true) {
    health_percentage = level.var_99042256ee32a16d.health / level.var_99042256ee32a16d.maxhealth * 100;
    var_db8ec1c042628ac6 = health_percentage <= level.locust_boss.var_156becd7b01dc488 || !level.var_99042256ee32a16d zombie_boss_virgil::function_70ce2c6d958a5c6b();

    if(var_db8ec1c042628ac6 && level.locust_boss.var_abbebdb114e4f57f == 1) {
      function_7075393f6ff798a();
    } else if(health_percentage <= level.locust_boss.var_ec288d10013c915e && level.locust_boss.var_abbebdb114e4f57f < 3) {
      level.locust_boss.var_b229ffa0bcfb358c = 1;
      level.var_99042256ee32a16d thread zombie_boss_virgil::function_ed45e41507b1667d();
      level.var_99042256ee32a16d thread zombie_boss_virgil::function_760120540374bc8d();
      level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_charge_bomb_enabled");
      level.var_99042256ee32a16d utility::ent_flag_set("flag_virgil_stop_attacking");
      level thread function_7075493f6ff7bbd();
      return;
    }

    waitframe();
  }
}

function private function_7b3a45c4fdbfc566() {
  self notify(#"hash_8cb0609a96d75613");
  self endon(#"hash_8cb0609a96d75613");
  level endon(#"game_ended");
  level endon(#"hash_c7944b25ad06eee2");
  level.var_99042256ee32a16d endon(#"death");
  var_a61fde1f3261ba1e = 10;
  var_781d5a2b2ddd795e = 0;

  while(true) {
    var_783c4a7b18561ebe = [];

    foreach(subclass in ["zombie_base", "zombie_base_armored_heavy", "zombie_base_luna", "zombie_karkinos", "zombie_callisto", "zombie_callisto_hvt"]) {
      var_783c4a7b18561ebe[subclass] = [];
      var_45d95d0792074cbd = zone_spawner::function_20c574a6ba7cc5c6(["zone_boss_arena"], subclass);

      foreach(spawn_loc in var_45d95d0792074cbd) {
        var_d3f030749f6993cf = level.players;
        var_d3f030749f6993cf = arraycombine(var_d3f030749f6993cf, level.locust_boss.var_2b310761450f3fa9);

        foreach(ent in var_d3f030749f6993cf) {
          if(isPlayer(ent) && !namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(ent, 0, 0)) {
            continue;
          }

          if(!(isDefined(ent) && isDefined(ent.origin))) {
            continue;
          }

          if(distancesquared(spawn_loc.origin, ent.origin) <= level.locust_boss.var_d85a011a39aea0f1) {
            var_783c4a7b18561ebe[subclass][var_783c4a7b18561ebe[subclass].size] = spawn_loc;
          }
        }

        var_781d5a2b2ddd795e++;

        if(var_781d5a2b2ddd795e >= var_a61fde1f3261ba1e) {
          waitframe();
          var_781d5a2b2ddd795e = 0;
        }
      }
    }

    level.locust_boss.var_1c20af01180087e0 = var_783c4a7b18561ebe;
    waitframe();
  }
}

function private function_55bd1e39bc8ec36a() {
  self notify(#"hash_581c1edbe3ec4ffd");
  self endon(#"hash_581c1edbe3ec4ffd");
  level endon(#"game_ended", #"hash_c7944b25ad06eee2");
  level.var_99042256ee32a16d endon(#"death");
  var_ea04334f8d5daa73 = 15;
  var_e67a76f26c837b44 = 50;
  var_f12e8e1f7ede8335 = cos(var_e67a76f26c837b44);

  while(true) {
    var_a2c6bd3b4b9f6d96 = 0;

    for(i = 0; i < level.locust_boss.var_3a7c5451c5ba016f.size; i++) {
      zombie = level.locust_boss.var_3a7c5451c5ba016f[i];

      if(isalive(zombie)) {
        var_a240e240781e7c30 = 0;
        var_40a7fb6e7921ba39 = zombie.var_8c780611bf9fe4ae ?? level.locust_boss.var_40455a2a5d5c5ae0;
        var_51196a8f57bf8a2a = gettime() - zombie.var_334b92d8a51f2d1c;

        if(zombie status_effects::function_98e705c3c729bbbc("charm") || zombie status_effects::function_98e705c3c729bbbc("stun") || zombie status_effects::function_98e705c3c729bbbc("slow") || zombie status_effects::function_98e705c3c729bbbc("frost_blast") || isDefined(zombie.target_attractor)) {
          var_a240e240781e7c30 = 0;
        } else if(var_51196a8f57bf8a2a >= var_40a7fb6e7921ba39) {
          var_a240e240781e7c30 = 1;
        } else if(zombie.var_830131121e53231b != 0 && !level.var_99042256ee32a16d utility::ent_flag("flag_locust_boss_pause_add_spawning") && isDefined(function_f02c63b99c9614c9(["zombie_base", "zombie_base_armored_heavy", "zombie_base_luna"], zombie.subclass))) {
          distance = getinfluencedistanceatposition(zombie.origin);

          if(distance >= level.locust_boss.var_883f4315da40d1c9) {
            var_a240e240781e7c30 = 1;
          } else if(var_51196a8f57bf8a2a * 0.001 >= level.locust_boss.var_a81d69764c10948d && distance < level.locust_boss.var_883f4315da40d1c9 && distance >= level.locust_boss.var_be233d540338b55a) {
            var_a240e240781e7c30 = 1;
            alive_players = utility::get_alive_players(0);

            foreach(player in alive_players) {
              forward = anglesToForward(player.angles);
              var_43d7b7dba2dc18f5 = zombie.origin - player.origin;
              dot = vectordot(forward, var_43d7b7dba2dc18f5);
              var_75ee9db65906d810 = var_f12e8e1f7ede8335 * distance;

              if(dot < 0) {
                continue;
              }

              if(dot >= var_75ee9db65906d810) {
                var_a240e240781e7c30 = 0;
                break;
              }
            }
          }
        }

        if(var_a240e240781e7c30 && !function_75c9d9e2b2d92794(zombie)) {
          if(zombie val::get("damageshield_allow_quest_kill")) {
            zombie utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
          }

          zombie.var_a13bed1ac47e1b2c = 1;
          zombie kill();
          level.locust_boss.var_4721b8a237c452ba++;
        }

        var_a2c6bd3b4b9f6d96++;

        if(var_a2c6bd3b4b9f6d96 >= var_ea04334f8d5daa73) {
          waitframe();
          var_a2c6bd3b4b9f6d96 = 0;
        }
      }
    }

    waitframe();
  }
}

function private function_b80976b7930587b4() {
  if(isDefined(level.var_1e1564f4cf6aa674)) {
    return level.locust_boss.var_e19d73111b687b47;
  }

  player_count = level.players.size;
  var_578c44e2bcc038d5 = math::lerp_fraction(1, 4, player_count);
  return function_b25817cae82671d3(math::lerp(level.locust_boss.var_40b00bc48b18b2a8, level.locust_boss.var_5ae9842b9e893bea, var_578c44e2bcc038d5));
}

function private function_64e64f7de078405f(var_3d92eee1fec7dd4b = undefined, var_f4bb488ab9b2b3b3 = undefined) {
  speeds = var_3d92eee1fec7dd4b ?? ["walk", "run", "sprint", "super_sprint"];

  if(isDefined(var_f4bb488ab9b2b3b3) && var_f4bb488ab9b2b3b3.size == speeds.size) {
    return (level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && (utility::random_weighted(speeds, var_f4bb488ab9b2b3b3) == "super_sprint" || utility::random_weighted(speeds, var_f4bb488ab9b2b3b3) == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && utility::random_weighted(speeds, var_f4bb488ab9b2b3b3) == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && utility::random_weighted(speeds, var_f4bb488ab9b2b3b3) == "sprint" ? "run" : utility::random_weighted(speeds, var_f4bb488ab9b2b3b3));
  }

  return level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && (utility::array_random(speeds) == "super_sprint" || utility::array_random(speeds) == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && utility::array_random(speeds) == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && utility::array_random(speeds) == "sprint" ? "run" : utility::array_random(speeds);
}

function private function_bcd0c1d941da37a() {
  return level.locust_boss.var_b00308c2518fb5fd;
}

function private function_700076fbcf0ce6de(params) {
  if(self.var_f067bc712bd84043.var_cd510aa21ac99288) {
    if(!isDefined(self.var_f067bc712bd84043.var_cd510aa21ac99288[self.subclass])) {
      self.var_f067bc712bd84043.var_cd510aa21ac99288[self.subclass] = 0;
    }

    self.var_f067bc712bd84043.var_cd510aa21ac99288[self.subclass] = maxint(self.var_f067bc712bd84043.var_cd510aa21ac99288[self.subclass] - 1, 0);
  }

  if(self.var_f067bc712bd84043) {
    self.var_f067bc712bd84043.var_8d3826cba9de74ef = self.var_f067bc712bd84043.var_8d3826cba9de74ef ?? 0;

    if(isPlayer(params.eattacker) && params.objweapon.basenamehash != % "none") {
      self.var_f067bc712bd84043.var_8d3826cba9de74ef++;
    }
  }

  if(isarray(self.var_f067bc712bd84043.var_a467152630105268) && self.var_f067bc712bd84043.var_a467152630105268.size > 0) {
    for(i = 0; i < self.var_f067bc712bd84043.var_ee81fee599f28743; i++) {
      drop_point = getrandomnavpoint(self.origin, 75);
      var_b3c059af43539a74 = self.var_f067bc712bd84043.var_a467152630105268[randomint(self.var_f067bc712bd84043.var_a467152630105268.size)];
      itembundle = getscriptbundle(hashcat(%"itemspawnentry:", var_b3c059af43539a74));
      common_item::function_47324f290423b2d1(itembundle, self.origin, drop_point);
    }
  }

  level.locust_boss.var_3a7c5451c5ba016f = arrayremove(level.locust_boss.var_3a7c5451c5ba016f, self);
}

function private function_c0dd49e279947594(params) {
  if(params.streakinfo.var_c7cc8d9838136fcd.var_dece6c63b9eeef3f) {
    params.type = params.streakinfo.var_c7cc8d9838136fcd.var_dece6c63b9eeef3f.type;
  }

  params.var_d2f9a1ebb64bacf8 = level.locust_boss.var_678841c0a8f0fac8 boss_pops::function_5841cefc95b45c06();
  params.var_8c1ff0ba71ec909e = 22000;
  params.var_387e97c891ed71d4 = 6000;
}

function private function_23d57e953c8a20f(params) {
  assert(params.var_e575d6f3c5157b63);

  if(params.type == "delivery_quest_no_float" && isDefined(params.var_e575d6f3c5157b63.var_e0a60e7709ccfdc9)) {
    function_7459add78741d372(params.var_e575d6f3c5157b63.var_e0a60e7709ccfdc9);
    spawn_options = common_item::function_c5093ef57497e721(params.var_e575d6f3c5157b63);
    spawn_options.var_8d4f327170228364 = 0;
    spawn_options.dropradiusscale = 2;

    for(i = 0; i < params.var_e575d6f3c5157b63.var_5975ea4af4bcfe6c; i++) {
      common_item::function_325e28c0fb65c36a("zm_bernard_secondary", 1, spawn_options);
    }
  }
}

function private function_ef95129f5503d36c(params) {
  params.spawn_list = getxhashasset("itemspawnlist:zm_sat_locust_glocke_drop_boss_fight_tier_3");
  player_count = level.players.size;
  var_578c44e2bcc038d5 = math::lerp_fraction(1, 4, player_count);
  var_15190186ad7ea77 = function_b25817cae82671d3(math::lerp(7, 12, var_578c44e2bcc038d5));
  params.spawn_count = var_15190186ad7ea77;
}

function private function_5532a1bf6661e432(params) {
  var_7146e7ac9568191 = getdvarint(@ "hash_eafb708aa184ea38", 0);
  can_use = namespace_5ef144c60f910deb::function_1255a83f7bf87761(params.bundle.killstreakref) || var_7146e7ac9568191;

  if(!can_use) {
    params.var_1b38ed24a6c4e157 = undefined;
    params.var_d7e928147d9afb66 = function_34282a2368eedb96();
    return;
  }

  params.var_1b38ed24a6c4e157 = 1;
}

function private function_55f2fcd4ebd3047a(streakinfo) {
  var_7146e7ac9568191 = getdvarint(@ "hash_eafb708aa184ea38", 0);
  can_use = namespace_5ef144c60f910deb::function_1255a83f7bf87761(streakinfo.bundle.killstreakref) || var_7146e7ac9568191;

  if(!can_use) {
    return function_34282a2368eedb96();
  }
}

function private function_34282a2368eedb96() {
  if(level.locust_boss.var_abbebdb114e4f57f == 1) {
    return % "zm_sat_locust/killstreak_bernard_unavailable";
  }

  return % "zm_sat_locust/killstreak_bernard_offline";
}

function private function_49c5fc3fd6543e7c(trace) {
  player = self;
  var_5fdbe30accd88987 = trace["position"];
  direction = vectorNormalize(var_5fdbe30accd88987 - player.origin);
  var_d2a5054f32a9bf8f = ["arm_right", "torso_lower", "torso_upper"];
  var_69c261cc7f2ed196 = undefined;
  var_7a92c5deb27644fb = undefined;

  foreach(var_92f8b0756d475d04 in var_d2a5054f32a9bf8f) {
    var_b263dd64ad2759e3 = level.var_99042256ee32a16d.origin;
    var_d4c218658214d152 = vectorNormalize(var_b263dd64ad2759e3 - player.origin);
    dot = vectordot(direction, var_d4c218658214d152);

    if(!isDefined(var_7a92c5deb27644fb) || dot > var_69c261cc7f2ed196) {
      var_7a92c5deb27644fb = var_b263dd64ad2759e3;
      var_69c261cc7f2ed196 = dot;
    }
  }

  return var_7a92c5deb27644fb ?? trace["position"];
}

function private function_413bc867dcfc7a1d(params) {
  var_b4266deed6dabccd = params.var_b4266deed6dabccd;

  if(isent(var_b4266deed6dabccd)) {
    level.locust_boss.var_2b310761450f3fa9 = arrayremove(level.locust_boss.var_2b310761450f3fa9, var_b4266deed6dabccd);
  }

  level.locust_boss.var_d9dd0e342567c6ca = maxint(0, level.locust_boss.var_d9dd0e342567c6ca - 1);
  logstring("[LOCUST BOSS] on_totem_destroyed: remaining=" + level.locust_boss.var_d9dd0e342567c6ca + " phase=" + level.locust_boss.var_abbebdb114e4f57f + " FLAG TOTEMS_STATE_ACTIVE : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_totems_state_active") + " FLAG HIDDEN : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_hidden"));

  if(level.locust_boss.var_d9dd0e342567c6ca == 0 && level.locust_boss.var_abbebdb114e4f57f == 2 && level.var_99042256ee32a16d utility::ent_flag("flag_virgil_totems_state_active")) {
    if(level.locust_boss.var_3a375732324696b2.size > 0) {
      var_c0a8b613db8aaf5c = var_b4266deed6dabccd.var_e3396bac71904702.var_b8dd4a6b8e3704c8 + (0, 0, -80);
      powerups::function_7275e99e3c9ca9a2(utility::array_random(level.locust_boss.var_3a375732324696b2), var_c0a8b613db8aaf5c, "quest");
    }

    logstring("[LOCUST BOSS] on_totem_destroyed: All totems destroyed, starting transition_to_dps_state");
    level thread function_5097ade4bb23f067();
  }
}

function private function_5097ade4bb23f067() {
  level endon(#"hash_c7944b25ad06eee2", #"game_ended");
  level.var_99042256ee32a16d endon(#"death");
  logstring("[LOCUST BOSS] transition_to_dps_state: Waiting for FLAG_VIRGIL_HIDDEN. FLAG HIDDEN : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_hidden") + " FLAG BUSY_SCENE : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_busy_scene"));
  level.var_99042256ee32a16d utility::ent_flag_wait("flag_virgil_hidden");

  if(function_17846b5d2c783c6f()) {
    utility::flag_clear("mq_bs_show_guidance");
    utility::flag_set("mq_bs_step_02_a");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  logstring("[LOCUST BOSS] transition_to_dps_state: FLAG_VIRGIL_HIDDEN confirmed. Proceeding to disable totem state");
  level.var_99042256ee32a16d function_7889284aec46c15a();
  level.var_99042256ee32a16d thread function_53a24f40dc5ddd60();
}

function private function_c2890d39733d97c0(params) {
  var_b4266deed6dabccd = params.var_b4266deed6dabccd;

  if(isent(var_b4266deed6dabccd)) {
    level.locust_boss.var_2b310761450f3fa9[level.locust_boss.var_2b310761450f3fa9.size] = var_b4266deed6dabccd;
  }
}

function function_3e87b4905eee6015(position, spawn_radius, var_42c4423547e91409) {
  var_783c4a7b18561ebe = [];
  var_7a50bed8f0fa9675 = spawn_radius * spawn_radius;

  if(!isDefined(var_42c4423547e91409)) {
    var_42c4423547e91409 = ["zombie_base", "zombie_base_armored_heavy", "zombie_base_luna", "zombie_karkinos", "zombie_callisto", "zombie_callisto_hvt"];
  }

  foreach(subclass in var_42c4423547e91409) {
    var_783c4a7b18561ebe[subclass] = [];
    var_45d95d0792074cbd = zone_spawner::function_20c574a6ba7cc5c6(["zone_boss_arena"], subclass);

    foreach(spawn_loc in var_45d95d0792074cbd) {
      if(distancesquared(spawn_loc.origin, position) <= var_7a50bed8f0fa9675) {
        var_783c4a7b18561ebe[subclass][var_783c4a7b18561ebe[subclass].size] = spawn_loc;
      }
    }
  }

  return var_783c4a7b18561ebe;
}

function function_53a24f40dc5ddd60() {
  level endon(#"hash_c7944b25ad06eee2", #"game_ended");
  level.var_99042256ee32a16d endon(#"death");
  logstring("[LOCUST BOSS] enter_dps_state: Starting. dps_state_count=" + level.locust_boss.var_9194bcfae1efe20c + " FLAG HIDDEN : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_hidden") + " FLAG BUSY_SCENE : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_busy_scene") + " FLAG IS_READY : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_is_ready") + " FLAG ATTACK_RUNIC_VOLLEY : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_attack_runic_volley") + " FLAG ATTACK_CHARGE_BOMB : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_attack_charge_bomb") + " FLAG IN_PAIN : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_in_pain"));
  level.locust_boss.var_9194bcfae1efe20c++;
  level.locust_boss.var_41a2f002c2dd7d40[level.locust_boss.var_9194bcfae1efe20c] = 0;
  zombie_boss_virgil::function_760120540374bc8d();
  utility::ent_flag_set("flag_locust_boss_pause_add_spawning");
  logstring("[LOCUST BOSS] enter_dps_state: Calling phase_2_shadowsmith_show (blocking)");
  function_de7ce8f81316c914();
  thread zombie_boss_virgil::function_b99db0dccbb3054e();
  level thread function_ede268a1a8fd1042();
  level thread namespace_fd7b16d2452999a9::function_11135981b04b76d5();
  level thread function_8d6b0a38d3edc0a7();
}

function private function_ede268a1a8fd1042() {
  level endon(#"hash_c7944b25ad06eee2", #"game_ended");
  level.var_99042256ee32a16d endon(#"death");
  level.var_99042256ee32a16d zombie_boss_virgil::function_682e7757f916b296("taunt_plyr_facing_05", level.locust_boss.var_c67f4338ea8c940b);
  level.var_99042256ee32a16d thread zombie_boss_virgil::function_3719639b6a7c555c(["weakspot_chest_right", "weakspot_stomach_left", "weakspot_armpit_left"]);

  if(function_17846b5d2c783c6f()) {
    utility::flag_set("mq_bs_show_guidance");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_9cf2722dfb4745fa() {
  utility::ent_flag_clear("flag_virgil_runic_volley_enabled");
  utility::ent_flag_clear("flag_virgil_charge_bomb_enabled");
  level thread namespace_fd7b16d2452999a9::function_fb1b5d4ec6ce76bd();
  level.var_99042256ee32a16d thread zombie_boss_virgil::function_ed45e41507b1667d();
  level.var_99042256ee32a16d thread zombie_boss_virgil::function_760120540374bc8d();
}

function private function_7889284aec46c15a() {
  self notify(#"hash_3965fd2efa4f7fea");
  self endon(#"hash_3965fd2efa4f7fea");
  level endon(#"hash_c7944b25ad06eee2", #"game_ended");
  level.var_99042256ee32a16d endon(#"death");
  level thread namespace_668b9bad66abe04d::function_c95130b888701f01();
  function_b9f98165d48b9a1a();
  function_42ff753e6d5bc179();
  utility::ent_flag_clear("flag_virgil_totems_state_active");
}

function private function_358d5c2dc3a83ee8() {
  level endon(#"hash_c7944b25ad06eee2", #"game_ended");
  level.var_99042256ee32a16d endon(#"death");
  utility::ent_flag_set("flag_virgil_totems_state_active");
  thread function_9cf2722dfb4745fa();
  zombie_boss_virgil::function_a52f4e48df1c61e1(#"hash_39688815465c9d6f");
  thread function_c09e3c93cc1af9a5();

  if(function_17846b5d2c783c6f()) {
    utility::flag_set("mq_bs_show_guidance");
    utility::flag_clear("mq_bs_step_02_a");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  level thread namespace_589ae4efe3ba85ad::function_950d4585ce2b2a46();
  level.var_99042256ee32a16d utility::ent_flag_clear("flag_locust_boss_pause_add_spawning");
  level.locust_boss.var_3b88fc59d8c7825f thread function_313accf65ecc31c1();

  if(level.locust_boss.var_dd3af4dd260cd224 >= level.locust_boss.var_796f5ac8707d9989) {
    if(!getdvarint(@ "hash_395cb66d7b1c0a73", 1)) {
      level.locust_boss.var_676d9b41331ea36f thread function_34a8c89ccb015bd7();
    }
  }

  var_697aa302dc6d982 = clampint(level.locust_boss.var_dd3af4dd260cd224, 0, level.locust_boss.var_352c32b3da81b2e7.size - 1);
  var_e51e0d27dacb2b75 = level.locust_boss.var_352c32b3da81b2e7[var_697aa302dc6d982];
  var_d9ba6d8803809637 = var_e51e0d27dacb2b75[level.players.size - 1];
  level.locust_boss.var_d9dd0e342567c6ca = var_d9ba6d8803809637;
  var_acbfdd783fdb6007 = level.locust_boss.var_dd3af4dd260cd224 >= 1;

  for(i = 0; i < var_d9ba6d8803809637; i++) {
    wait 9;
    level thread namespace_668b9bad66abe04d::function_8f03a8ff03d4f680(var_acbfdd783fdb6007);
  }

  thread zombie_boss_virgil::function_b99db0dccbb3054e();
  level.locust_boss.var_dd3af4dd260cd224++;
}

function private function_c09e3c93cc1af9a5() {
  level endon(#"game_ended");
  level endon(#"hash_c7944b25ad06eee2");
  self endon(#"death", #"hash_4e721058c69d87d0");
  logstring("[LOCUST BOSS] phase_2_shadowsmith_hide: Starting. FLAG IS_READY : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_is_ready") + " FLAG HIDDEN : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_hidden") + " FLAG BUSY_SCENE : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_busy_scene") + " FLAG ATTACK_RUNIC_VOLLEY : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_attack_runic_volley") + " FLAG ATTACK_CHARGE_BOMB : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_attack_charge_bomb") + " FLAG IN_PAIN : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_in_pain"));
  self notify(#"hash_9038a238bdb76d59");
  zombie_boss_virgil::function_c825c4732d518a50();
  level.var_99042256ee32a16d utility::ent_flag_wait("flag_virgil_is_ready");
  utility::ent_flag_set("flag_virgil_busy_scene");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"boss_invul");
  logstring("[LOCUST BOSS] phase_2_shadowsmith_hide: Playing virgil_hide_out scene");
  level.locust_boss.var_c67f4238ea8c91d8 scene::play(self, "virgil_hide_out", undefined, 0);
  level.locust_boss.var_c67f4238ea8c91d8 thread scene::play(self, "virgil_hide_out_idle", undefined, 0);
  utility::ent_flag_clear("flag_virgil_busy_scene");
  self setscriptablepartstate(#"visibility", #"hidden");
  utility::ent_flag_set("flag_virgil_hidden");
  zombie_boss_virgil::function_6df5a7a51085918e();
  logstring("[LOCUST BOSS] phase_2_shadowsmith_hide: Complete. Virgil is now hidden");
}

function private function_de7ce8f81316c914() {
  level endon(#"game_ended");
  self endon(#"death", #"hash_9038a238bdb76d59");
  logstring("[LOCUST BOSS] phase_2_shadowsmith_show: Starting. FLAG HIDDEN : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_hidden") + " FLAG BUSY_SCENE : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_busy_scene") + " FLAG IS_READY : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_is_ready") + " FLAG ATTACK_RUNIC_VOLLEY : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_attack_runic_volley") + " FLAG ATTACK_CHARGE_BOMB : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_attack_charge_bomb") + " FLAG IN_PAIN : " + level.var_99042256ee32a16d utility::ent_flag("flag_virgil_in_pain"));
  self notify(#"hash_4e721058c69d87d0");
  utility::ent_flag_clear("flag_virgil_hidden");
  level.var_99042256ee32a16d utility::ent_flag_wait("flag_virgil_is_ready");
  zombie_boss_virgil::function_5018d8bc61c39553();
  self setscriptablepartstate(#"visibility", #"visible");
  utility::ent_flag_set("flag_virgil_busy_scene");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"boss_main");
  logstring("[LOCUST BOSS] phase_2_shadowsmith_show: Playing virgil_hide_in scene");
  level.locust_boss.var_c67f4238ea8c91d8 scene::play(self, "virgil_hide_in");
  utility::ent_flag_clear("flag_virgil_busy_scene");
  zombie_boss_virgil::function_e4412fe713438709();
  logstring("[LOCUST BOSS] phase_2_shadowsmith_show: Complete. Virgil is now visible");
  level.locust_boss.var_c67f4438ea8c963e thread scene::play(self, "virgil_player_facing_idle");
}

function private function_8d6b0a38d3edc0a7() {
  level endon(#"hash_c7944b25ad06eee2", #"game_ended");
  level.var_99042256ee32a16d endon(#"death");
  level.var_99042256ee32a16d utility::ent_flag_wait("flag_virgil_is_ready");
  var_91223ed6ed74b713 = level.var_99042256ee32a16d.health;
  var_82e431576f1a9aa9 = gettime() + level.locust_boss.var_430aab74708e791 * 1000;
  var_bafa5965a960e259 = var_82e431576f1a9aa9 - level.locust_boss.var_77a58a9369ed11da * 1000;
  var_c2f1f4865e8d1bfc = level.locust_boss.var_9194bcfae1efe20c >= level.locust_boss.var_19c1a99789f57362 ? 2 : 1;

  if(level.locust_boss.var_9194bcfae1efe20c >= level.locust_boss.var_19c1a99789f57362) {
    level thread namespace_fd7b16d2452999a9::function_9b44b0b758f8469a(level.locust_boss.var_fd7b343d1dba2d37, level.locust_boss.var_28b04aa4e0e753a2, level.locust_boss.var_5c55d7663a23fce9);
    level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_attack_charge_bomb_require_cooldown");
  }

  level.var_99042256ee32a16d utility::ent_flag_set("flag_virgil_charge_bomb_enabled");
  level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_attack_charge_bomb_require_players");
  level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_attack_charge_bomb_interrupt_requested");

  while(!level.var_99042256ee32a16d utility::ent_flag("flag_virgil_totems_state_active") && gettime() <= var_82e431576f1a9aa9) {
    if(var_91223ed6ed74b713 - level.var_99042256ee32a16d.health >= level.locust_boss.var_1623eb1928ba7967) {
      break;
    }

    if(level.locust_boss.var_41a2f002c2dd7d40[level.locust_boss.var_9194bcfae1efe20c] >= var_c2f1f4865e8d1bfc && !level.var_99042256ee32a16d utility::ent_flag("flag_virgil_runic_volley_enabled")) {
      level.var_99042256ee32a16d utility::ent_flag_set("flag_virgil_runic_volley_enabled");
      level.var_99042256ee32a16d utility::ent_flag_set("flag_virgil_attack_charge_bomb_require_players");
      level.var_99042256ee32a16d utility::ent_flag_set("flag_virgil_attack_charge_bomb_require_cooldown");
    }

    if(gettime() >= var_bafa5965a960e259 && level.var_99042256ee32a16d utility::ent_flag("flag_virgil_charge_bomb_enabled")) {
      level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_charge_bomb_enabled");
    }

    waitframe();
  }

  level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_charge_bomb_enabled");
  level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_runic_volley_enabled");
  level.var_99042256ee32a16d utility::ent_flag_set("flag_virgil_attack_charge_bomb_require_players");
  level.var_99042256ee32a16d utility::ent_flag_set("flag_virgil_attack_charge_bomb_require_cooldown");
  level.var_99042256ee32a16d thread zombie_boss_virgil::function_760120540374bc8d();

  while(!level.var_99042256ee32a16d utility::ent_flag("flag_virgil_is_ready") || level.locust_boss.var_b229ffa0bcfb358c) {
    waitframe();
  }

  if(!level.var_99042256ee32a16d utility::ent_flag("flag_virgil_totems_state_active")) {
    level.var_99042256ee32a16d thread function_358d5c2dc3a83ee8();
  }
}

function private function_c4452a75b0f45366() {
  level endon(#"hash_c7944b25ad06eee2", #"game_ended");
  level.var_99042256ee32a16d endon(#"death");
  level callback::add("on_zombie_ai_damaged", &function_8e960f8ef4ce0871);
  level.var_99042256ee32a16d setscriptablepartstate(#"eyes", #"hash_b83b0fe38b84833d");
  level thread namespace_fd7b16d2452999a9::function_11135981b04b76d5();
  level thread namespace_fd7b16d2452999a9::function_9b44b0b758f8469a(level.locust_boss.var_fd7b343d1dba2d37, level.locust_boss.var_28b04aa4e0e753a2, level.locust_boss.var_5c55d7663a23fce9);
  level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_stop_attacking");
  level.var_99042256ee32a16d utility::ent_flag_set("flag_virgil_runic_volley_enabled");
  var_bdf10f264612a41c = 15;
  var_9c0e820f85ab7785 = gettime();
  var_b5c2fe7aa3f65b1b = level.var_99042256ee32a16d.health / level.var_99042256ee32a16d.maxhealth * 100;

  while(!level.var_99042256ee32a16d.var_2b44f8c076fdbd73) {
    var_c910bf3474005992 = gettime();
    var_b5c2fe7aa3f65b1b = level.var_99042256ee32a16d.health / level.var_99042256ee32a16d.maxhealth * 100;

    if(var_b5c2fe7aa3f65b1b <= level.locust_boss.var_4cd56d4f3f6e2c01) {
      level.var_99042256ee32a16d.var_e1e8440f02996bbd = 1;
    }

    if(var_c910bf3474005992 >= var_9c0e820f85ab7785 && namespace_fd7b16d2452999a9::is_on_cooldown() && zombie_boss_virgil::function_8fc422943bc5c65a() && !level.var_99042256ee32a16d utility::ent_flag("flag_virgil_attack_runic_volley")) {
      level.var_99042256ee32a16d thread zombie_boss_virgil::function_682e7757f916b296("phase3_transition_fail", level.locust_boss.var_c67f4238ea8c91d8);
      var_9c0e820f85ab7785 = var_c910bf3474005992 + var_bdf10f264612a41c * 1000;
    }

    waitframe();
  }

  level callback::remove("on_zombie_ai_damaged", &function_8e960f8ef4ce0871);
  var_31854a9e29e8d2d = level.var_99042256ee32a16d utility::ent_flag("flag_virgil_attack_runic_volley");
  level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_runic_volley_enabled");
  level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_attack_runic_volley");
  level function_156c4dfcf529f702(var_31854a9e29e8d2d);
}

function private function_219ddf701bf5ddb3(params) {
  if(params.was_killed && level.locust_boss.var_abbebdb114e4f57f == 1 && function_17846b5d2c783c6f()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function function_dbbe015ee28b1bd3() {
  if(getDvar(@ "hash_69cbca361cfd76bf", 1)) {
    wait 1;

    foreach(var_7695a58d282055fa in level.locust_boss.var_4546d335d28e1ce0) {
      var_d2f9a1ebb64bacf8 = level.locust_boss.var_678841c0a8f0fac8 boss_pops::function_5841cefc95b45c06();
      var_dba287b36eb86edc = namespace_1496f0baddd45fb7::function_986dcb146487204b(var_7695a58d282055fa.origin, var_d2f9a1ebb64bacf8, "delivery_quest_no_float");
      var_dba287b36eb86edc.var_e575d6f3c5157b63.var_e0a60e7709ccfdc9 = var_7695a58d282055fa;
      var_dba287b36eb86edc.var_e575d6f3c5157b63.var_5975ea4af4bcfe6c = 0;
      var_3b27e164067ea890 = 500;
      var_a1a30cf0aec35001 = var_3b27e164067ea890 * var_3b27e164067ea890;

      if(distancesquared(level.locust_boss.var_86ebb89dc94521dd.origin, var_7695a58d282055fa.origin) <= var_a1a30cf0aec35001) {
        var_dba287b36eb86edc.var_e575d6f3c5157b63.var_5975ea4af4bcfe6c = 0;
      }

      waitframe();
    }
  }
}

function private function_23457cee10171ee0(var_5d66b617ed606f77 = 0) {
  level utility::flag_wait("fire_trap_switch_trap_init_finished");

  foreach(trap in level.var_f301c0b95ea728e2) {
    if(issubstr(trap.name, "boss")) {
      var_263d4c628acd59ca = strtok(trap.groupid, "_");

      if(var_263d4c628acd59ca.size > 0) {
        var_d48cfb3094c6bc1e = var_263d4c628acd59ca[var_263d4c628acd59ca.size - 1];

        if(var_5d66b617ed606f77 && var_d48cfb3094c6bc1e != "2") {
          continue;
        }

        trap.var_7aec9808165fa725.var_fa80ffd30d85cba2 = int(var_d48cfb3094c6bc1e);
        trap.var_7aec9808165fa725 setscriptablepartstate(#"model", #"hidden");
        trap.var_7aec9808165fa725 setscriptablepartstate(#"interactable", #"disabled");
        var_b06df1b7f8acbd5e = "boss_grant_col_" + var_d48cfb3094c6bc1e;
        var_92b6757f98a24916 = getEnt(var_b06df1b7f8acbd5e, #targetname);

        if(isDefined(var_92b6757f98a24916)) {
          var_92b6757f98a24916 connectpaths();
          var_92b6757f98a24916 hide();
        }

        trap.var_7aec9808165fa725.collision = var_92b6757f98a24916;
      }

      level.locust_boss.var_4546d335d28e1ce0[level.locust_boss.var_4546d335d28e1ce0.size] = trap.var_7aec9808165fa725;
    }
  }
}

function private function_3f0990d5f68b4b68() {
  level utility::flag_wait("fire_trap_switch_trap_init_finished");

  foreach(trap in level.var_f301c0b95ea728e2) {
    if(issubstr(trap.name, "boss")) {
      if(trap.var_7aec9808165fa725.var_32f1e7774266024b.var_9b77c26f2d3b39f7) {
        trap.var_7aec9808165fa725 notify(#"hash_ba7009b1af73b2ef");
      }

      trap.var_7aec9808165fa725.var_4f015c6b3b66d58c = 1;
      trap.var_7aec9808165fa725 setscriptablepartstate(#"interactable", #"disabled");
      level.locust_boss.var_4546d335d28e1ce0[level.locust_boss.var_4546d335d28e1ce0.size] = trap.var_7aec9808165fa725;
    }
  }
}

function private function_230c51fe75c30b33() {
  level utility::flag_wait("fire_trap_switch_trap_init_finished");

  foreach(trap in level.var_f301c0b95ea728e2) {
    if(issubstr(trap.name, "boss")) {
      function_7459add78741d372(trap.var_7aec9808165fa725);
    }
  }
}

function private function_7459add78741d372(var_7695a58d282055fa) {
  var_7695a58d282055fa setscriptablepartstate(#"model", #"default");
  var_7695a58d282055fa setscriptablepartstate(#"interactable", #"usable");

  if(var_7695a58d282055fa.var_fa80ffd30d85cba2 == 2) {
    level.locust_boss.var_f74ff6990a4b3922 = var_7695a58d282055fa;
    var_d3583e0aeb9c761a = level.contentmanager.spawnedinstances["ammo_cache"][0].var_1d6cddfc47031bff["ammo_cache_spawn"];
    var_f90b0557c7201b0d = function_47c86977a18df38b(var_d3583e0aeb9c761a, level.locust_boss.var_f74ff6990a4b3922.origin);
    level.locust_boss.ammo_cache = var_f90b0557c7201b0d;
  }

  if(isDefined(var_7695a58d282055fa.collision)) {
    var_7695a58d282055fa.collision disconnectPaths();
    var_7695a58d282055fa.collision show();
  }
}

function private function_70345f1ddf0c4aa(hide = 0) {
  if(level.locust_boss.ammo_cache.block) {
    utility::callsharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_b6522670fc51bbbc", level.locust_boss.ammo_cache, "ammo_cache");
  }

  if(hide && level.locust_boss.ammo_cache) {
    content_manager::function_cd2c8989a7d5086f(level.locust_boss.ammo_cache, "ammo_cache");
    level.locust_boss.ammo_cache.var_38ab0335efaa5fa5 setscriptablepartstate(#"base", #"hidden");
  }
}

function private function_17aec1e5ce578ef6(params) {
  zombie_boss_virgil::function_a09504af23da06b0(params.player);
  level.locust_boss.var_5b773f68ed81c923 = arraycombineunique(level.locust_boss.var_5b773f68ed81c923, [params.player]);
}

function private function_f12de54f3de6bdc0(params) {
  if(level.var_99042256ee32a16d utility::ent_flag("flag_virgil_freeze_effects_active")) {
    zombie_boss_virgil::function_8c7b9b9da0fc6edf(params.player);
  }

  level.locust_boss.var_5b773f68ed81c923 = arrayremove(level.locust_boss.var_5b773f68ed81c923, params.player);
}

function private function_f9ec749f5254db40(params) {
  if(level.var_99042256ee32a16d utility::ent_flag("flag_virgil_freeze_effects_active")) {
    zombie_boss_virgil::function_8c7b9b9da0fc6edf(self);
  }
}

function private function_72e0775f8af3e2c8(params) {
  thread function_f9ec749f5254db40(params);
}

function private function_4bd65c6d3f3119aa(params) {
  if(self.var_2d6ce24b1278055a) {
    return;
  }

  var_cd9f5bb0bf3c453a = zone_manager::get_current_zone();

  if(var_cd9f5bb0bf3c453a.script_zone_name != "zone_boss_arena") {
    function_77bf79da6a2825ec(0);
  }

  thread function_f9ec749f5254db40(params);
}

function private function_bd3f2e6f362aa4a9(params) {
  if(level.var_99042256ee32a16d utility::ent_flag("flag_virgil_totems_state_active")) {
    level thread namespace_dba99780c141b678::function_a049cf755cfbf450(self.origin, 2000, namespace_dba99780c141b678::function_f5d5ec8b4b8a5e33());
  }
}

function private function_fd8c75e1fd3c7254(params) {
  if(!params.var_f5ff424098b1d5f9) {
    params.var_d2f9a1ebb64bacf8 = level.locust_boss.var_678841c0a8f0fac8 boss_pops::function_5841cefc95b45c06();
    params.control_point = (params.var_eafce739aeb3f4cb[0], params.var_eafce739aeb3f4cb[1], 22000);
    params.var_f5ff424098b1d5f9 = 1;
  }
}

function private function_adf8f2ef3d2f23c2(params) {
  player = params.player;
  Protected = zombie_boss_virgil::function_23321ff001c537b(player);
  return arraycontains(level.locust_boss.var_5b773f68ed81c923, player) || Protected;
}

function private function_b283c0fc518ae8bf(params) {
  if(level utility::flag("flag_locust_boss_players_lost")) {
    return;
  }

  level utility::flag_set("flag_locust_boss_players_lost");

  if(level.locust_boss.var_abbebdb114e4f57f == 3) {
    level thread function_f244b91f9cb49322();
  }

  if(level.var_99042256ee32a16d && isalive(level.var_99042256ee32a16d)) {
    level.var_99042256ee32a16d thread function_7889284aec46c15a();
    level.var_99042256ee32a16d thread function_9cf2722dfb4745fa();
    level thread namespace_589ae4efe3ba85ad::function_19acc91d6a304892();
    level thread namespace_dba99780c141b678::function_c03123422fb8e97d();
    level.var_99042256ee32a16d utility::ent_flag_set("flag_virgil_stop_attacking");
    level.var_99042256ee32a16d utility::ent_flag_set("flag_locust_boss_pause_add_spawning");
    level thread function_90b2c3d0047952f3();
    level.var_99042256ee32a16d val::set("virgil", "death", 1);
    level.var_99042256ee32a16d zombie_boss_virgil::function_6df5a7a51085918e();
  }

  if(level.locust_boss.var_678841c0a8f0fac8 && isalive(level.locust_boss.var_678841c0a8f0fac8)) {
    level.locust_boss.var_678841c0a8f0fac8 val::set("pops", "death", 1);
    level.locust_boss.var_678841c0a8f0fac8 kill();
  }
}

function private function_97a6903ec3cd5b02(params) {
  return false;
}

function private function_b2ea7e1d5a0ca3dd(params) {
  if(params.var_89f0d9134d705559 == "center") {
    if(level.locust_boss.ammo_cache && !level.locust_boss.ammo_cache.block) {
      utility::callsharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_7ea365545d40085b", level.locust_boss.ammo_cache, "ammo_cache");
    }
  }

  var_9c39bfc2688c4ae5 = getaiarrayinradius(params.position, params.radius, "team_two_hundred");

  foreach(zombie in var_9c39bfc2688c4ae5) {
    if(isalive(zombie) && !function_75c9d9e2b2d92794(zombie)) {
      if(zombie val::get("damageshield_allow_quest_kill")) {
        zombie utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
      }

      zombie kill();
    }
  }

  if(level.locust_boss.var_abbebdb114e4f57f == 2) {
    if(!isDefined(level.locust_boss.var_41a2f002c2dd7d40[level.locust_boss.var_9194bcfae1efe20c])) {
      level.locust_boss.var_41a2f002c2dd7d40[level.locust_boss.var_9194bcfae1efe20c] = 0;
    }

    level.locust_boss.var_41a2f002c2dd7d40[level.locust_boss.var_9194bcfae1efe20c]++;
  }
}

function private function_4332b5e5cd5e9e5f(params) {
  zm_utility::open_sesame();
  function_6695afd7224b1e8b();
  wait 2;
  zm_round_spawning::function_b1aacaee86092345(1, "locust_boss_pause_round_spawning");
  zm_utility::function_d65026d5f7ec85db();

  foreach(player in level.players) {
    player thread function_77bf79da6a2825ec();
  }

  level thread start_boss_fight(0);
}

function private function_e83b11eb8fabc062(params = []) {
  zm_utility::open_sesame();
  function_6695afd7224b1e8b();
  Natural = 0;
  round = function_b80976b7930587b4();

  foreach(param in params) {
    if(issubstr(param, "round")) {
      round = int(removesubstr(param, "round"));
      continue;
    }

    if(issubstr(param, "natural")) {
      Natural = 1;
    }
  }

  wait 5;
  level notify(#"restart_round");
  round = function_b80976b7930587b4();

  foreach(param in params) {
    if(issubstr(param, "round")) {
      round = int(removesubstr(param, "round"));
    }
  }

  var_c3e519b70242b21b = zm_utility::get_round_number();

  if(var_c3e519b70242b21b < round) {
    var_a01e28b7bdaa1f6d = maxint(function_b80976b7930587b4(), round);

    if(zm_utility::get_round_number() < var_a01e28b7bdaa1f6d) {
      zm_round_logic::function_68bdb49c82c0f892(var_a01e28b7bdaa1f6d);
      zm_round_logic::function_895fdc21ab019efe();
    }

    zm_utility::function_1bd2eda42461fad1(level.var_6781718da4f78d1c.roundnumber);

    while(zm_utility::get_round_number() < var_a01e28b7bdaa1f6d) {
      waitframe();
    }
  }

  if(arraycontains(params, "weapons")) {
    foreach(player in level.players) {
      player thread namespace_e495dd30b8e3f508::function_a59b225ef3240980();
    }
  }

  zm_round_spawning::function_b1aacaee86092345(1, "locust_boss_pause_round_spawning");
  zm_utility::function_d65026d5f7ec85db();

  foreach(player in level.players) {
    player thread function_77bf79da6a2825ec();
  }

  level thread start_boss_fight(Natural);
}

function private function_6695afd7224b1e8b(params) {
  var_7192378ce0f51e6b = [#"hash_b92f39da6a91c324", #"hash_709d77ab2b2005c5", #"hash_d1612ed5d50da819", #"hash_7b26a8bb39d7312", #"hash_9a9f22ecb2a5ad11"];

  foreach(quest in var_7192378ce0f51e6b) {
    if(!zm_quest::function_99235977fdf12feb(quest)) {
      zm_quest = zm_quest::get_quest(quest);

      foreach(step in zm_quest.steps) {
        zm_quest::function_e65609834444650c(step);
      }
    }
  }

  zm_quest = zm_quest::get_quest(#"locust_mq");
  zm_quest::function_e65609834444650c(zm_quest.steps[0]);
}

function private function_cc1ef5b7f7d2668e() {
  self notify(#"hash_1ea652449695fab4");
  self endon(#"hash_1ea652449695fab4");
  level endon(#"game_ended");
  level endon(#"hash_1a56ce6d49d1a451");
  var_336488886a96dd95 = getEnt("boss_arena_falling_col", #targetname);
  var_336488886a96dd95 show();

  for(;;) {
    foreach(player in level.players) {
      if(!isalive(player)) {
        continue;
      }

      if(player.var_7274aa95f3d0a24e) {
        continue;
      }

      if(player function_265bf714eef2b2a5(var_336488886a96dd95, (0, 0, 0), player getboundshalfsize())) {
        player thread function_9ed9d5308f72f753();
      }
    }

    waitframe();
  }
}

function private function_9ed9d5308f72f753(position = undefined, deal_damage = 1) {
  level endon(#"game_ended");
  level endon(#"hash_1a56ce6d49d1a451");
  self endon(#"disconnect");

  if(self isnoclip() || self isufo()) {
    return;
  }

  if(self.sessionstate == "spectator") {
    return;
  }

  namespace_8a6b6b859e6fcad::function_530dd8c997a5c843();

  if(level.locust_boss.var_abbebdb114e4f57f == 3) {
    teleport_struct = function_b21056d585c710d(level.locust_boss.var_8d3b74bf300b6819, self.origin);
  } else {
    teleport_struct = function_b21056d585c710d(level.locust_boss.var_f377231833deddf3, self.origin);
  }

  assert(teleport_struct, "<dev string:x69>");
  position = teleport_struct.origin;
  angles = teleport_struct.angles;
  self.var_7274aa95f3d0a24e = 1;
  zm_utility::teleport_player(position, angles, "teleport_out_of_map", 0, 0.5);
  self.var_7274aa95f3d0a24e = 0;

  if(!player::isreallyalive(self)) {
    level thread game_utility::fadetoblackforplayer(self, 0, 0.5);
    zm_utility::function_bc948fc39bbbb4bc(0, "teleport_out_of_map");
    return;
  }

  namespace_8a6b6b859e6fcad::function_c8b5c790334752c6(deal_damage);
  self.var_a3cdd26776d9bf4a = gettime();
}

function private function_528dfc7eb7ea8402() {
  level endon(#"game_ended");
  level endon(#"boss_fight_end");
  trigger = getnoentvolumearray("boss_ai_fling", #targetname)[0];

  if(!isDefined(trigger)) {
    assertmsg("<dev string:xa2>");
    return;
  }

  for(;;) {
    trigger waittill(#"trigger", entity);

    if(!isscriptedai(entity)) {
      continue;
    }

    if(entity.aicategory == "boss") {
      continue;
    }

    entity.do_immediate_ragdoll = 1;
    entity.forceragdollimmediate = 1;
    entity kill(entity.origin, entity, entity, "MOD_UNKNOWN");
  }
}

function private function_1f9a5cd63af1745a() {
  zombie_callisto::function_4b705a0e1a9137e8(0);
}

function private function_149fcafa5137f98c() {
  level endon(#"boss_fight_end");
  level waittill(#"game_ended");
}

function private function_d6839bf51ac5dc76() {
  return false;
}

function private function_46b0a9670a97a0bf() {
  level endon(#"start_game_ended");
  level endon(#"game_ended");
  level endon(#"hash_c7944c25ad06f095");
  level.var_99042256ee32a16d endon(#"death");

  for(;;) {
    if(level.var_99042256ee32a16d utility::ent_flag("flag_virgil_freeze_effects_active")) {
      foreach(player in utility::get_alive_players(0)) {
        frozen = player.var_e5557a1483620915;
        Protected = player utility::callsharedfunc(#"hash_4ec2f0575cdb9a26", #"hash_5f2e6769ea79096e");

        if(frozen && Protected) {
          zombie_boss_virgil::function_a09504af23da06b0(player);
          continue;
        }

        if(!frozen && !Protected) {
          zombie_boss_virgil::function_8c7b9b9da0fc6edf(player);
        }
      }
    }

    wait 0.1;
  }
}

function private function_2923e4e60f984da(params) {
  damage = params.idamage;
  var_f692863cee8c999 = ["sat_zombie_virgil_runic_volley_attack", "sat_zombie_virgil_runic_volley_attack_fast", "sat_zombie_virgil_runic_volley_attack_fast_no_splash", "sat_zombie_virgil_runic_volley_attack_faster_no_splash", "sat_zombie_virgil_runic_volley_attack_faster", "sat_zombie_virgil_runic_volley_attack_fastest", "sat_zombie_virgil_runic_volley_attack_slow", "sat_zombie_virgil_runic_volley_attack_slowest"];

  if(!arraycontains(var_f692863cee8c999, params.objweapon.basename)) {
    return damage;
  }

  var_c910bf3474005992 = gettime();

  if(self.var_101cbfec68e4b7e9 && var_c910bf3474005992 < self.var_101cbfec68e4b7e9) {
    return 0;
  }

  damage *= level.locust_boss.var_a5f4c354124e7fec;
  self.var_101cbfec68e4b7e9 = var_c910bf3474005992 + level.locust_boss.var_158a2887e5e4c94f;
  return damage;
}

function function_898c03a2778d5536(size, duration, source, radius) {
  intensity = 0.3;

  switch (size) {
    case #"hash_5971965ed985a26c":
      intensity = 0.3;
      break;
    case #"hash_c71b112fe04823d6":
      intensity = 0.5;
      break;
    case #"hash_4bf33d595d8f4894":
      intensity = 0.75;
      break;
  }

  earthquake(intensity, duration, source, radius);
}

function private function_d17f8f05c7a7d96c() {
  self notify(#"hash_1ce367a0cacc90e9");
  self endon(#"hash_1ce367a0cacc90e9");
  level endon(#"game_ended");

  while(true) {
    level waittill(#"hash_eacad3ff4d921cbc", type, var_7c801ea48f8ea5d6, var_7c801da48f8ea3a3);

    if(type == "crystal_land") {
      var_c9af18156aaa96ed = level.locust_boss.var_f74ff6990a4b3922.origin ?? level.locust_boss.var_86ebb89dc94521dd.origin;
      playFX(utility::getfx("virgil_crystal_land"), var_c9af18156aaa96ed);
      level thread function_898c03a2778d5536("small", 0.5, var_c9af18156aaa96ed, 10000);
      var_4ec03c59fe015016 = getplayersinradius(var_c9af18156aaa96ed, 150);

      foreach(player in var_4ec03c59fe015016) {
        var_f33f8b9259fbb7e9 = vectornormalize2(player.origin - var_c9af18156aaa96ed);
        player knockback(var_f33f8b9259fbb7e9, 250, 1);
      }
    }
  }
}

function private function_9b507e2b8cbc40a5() {
  self notify(#"hash_97cb823078791cc3");
  self endon(#"hash_97cb823078791cc3");
  level endon(#"game_ended");
  self endon(#"death");
  level thread function_d17f8f05c7a7d96c();

  while(true) {
    self waittill(#"hash_eacad3ff4d921cbc", type, var_7c801ea48f8ea5d6, var_7c801da48f8ea3a3);

    if(type == "virgil_armor_break") {
      var_53168c85a94431a = var_7c801ea48f8ea5d6;

      if(var_53168c85a94431a) {
        if(var_53168c85a94431a == "all") {
          level.var_99042256ee32a16d zombie_boss_virgil::function_dab167edcd6162fa();
        } else {
          level.var_99042256ee32a16d thread zombie_boss_virgil::function_1c3066df3a64ff1b(var_53168c85a94431a);

          if(level.var_99042256ee32a16d.var_60c99a09945a608e && !level.var_a0cc52751f52c09.var_81ab5339f02114b6) {
            level.var_99042256ee32a16d thread zombie_boss_virgil::function_e4412fe713438709();
            waitframe();
          }
        }
      }

      continue;
    }

    if(type == "donut_punch") {
      level.var_99042256ee32a16d setscriptablepartstate(#"hash_5e73872e5070d1d0", #"exposed");
      level.var_99042256ee32a16d setscriptablepartstate(#"eyes", #"hash_ac585dd9611b4461");
      continue;
    }

    if(type == "begin_end_scene") {
      utility::flag_set("begin_end_scene");
      continue;
    }

    if(type == "earthquake") {
      size = var_7c801ea48f8ea5d6;
      duration = float(var_7c801da48f8ea3a3 ?? 3);

      if(size == "small" || size == "medium" || size == "large") {
        level thread function_898c03a2778d5536(size, duration, level.var_99042256ee32a16d.origin, 10000);
      } else {
        intensity = float(size);

        if(isnumber(intensity)) {
          earthquake(intensity, duration, level.var_99042256ee32a16d.origin, 10000);
        }
      }

      continue;
    }

    if(type == "spawn_weak_point") {
      if(level.locust_boss.var_abbebdb114e4f57f == 1) {
        var_1cf895e78817818c = [var_7c801ea48f8ea5d6, var_7c801da48f8ea3a3];

        foreach(var_34694cfdaed96437 in var_1cf895e78817818c) {
          if(var_34694cfdaed96437) {
            if(zombie_boss_virgil::function_e98db53ef14e7235(var_34694cfdaed96437)) {
              zombie_boss_virgil::function_c4ae98a0008f75(zombie_boss_virgil::function_47ace89835155156(var_34694cfdaed96437));
            } else {
              var_9d3c75f640e110e9 = 0;

              if(isDefined(level.var_a0cc52751f52c09)) {
                var_392506c7e7c9de99 = namespace_5ef144c60f910deb::function_d7a8b518a92e6441();
                var_966e8ba852fa24f3 = namespace_5ef144c60f910deb::function_f5bdb00e35d67dc5(var_392506c7e7c9de99.difficulty);
                var_9d3c75f640e110e9 = var_392506c7e7c9de99.var_9d3c75f640e110e9;
                level.var_99042256ee32a16d zombie_boss_virgil::function_3d52547cf27e2d36(var_966e8ba852fa24f3.var_d0e40a9ffd3f59c1);
              }

              if(!var_9d3c75f640e110e9) {
                level.var_99042256ee32a16d zombie_boss_virgil::function_a932949ce780a22d(var_34694cfdaed96437);
              }

              if(zombie_boss_virgil::function_e98db53ef14e7235(var_34694cfdaed96437)) {
                var_f211aa29a6951dcd = zombie_boss_virgil::function_47ace89835155156(var_34694cfdaed96437);
                zombie_boss_virgil::function_c4ae98a0008f75(var_f211aa29a6951dcd);
              }
            }

            if(function_17846b5d2c783c6f()) {
              level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
            }
          }
        }
      }

      continue;
    }

    if(type == "stop_adds") {
      level thread function_b9f98165d48b9a1a();
      level thread function_42ff753e6d5bc179();
      continue;
    }

    if(type == "flag") {
      flag_name = var_7c801ea48f8ea5d6;

      if(isstring(flag_name)) {
        level.var_99042256ee32a16d utility::ent_flag_set(flag_name);
      }

      continue;
    }

    if(type == "play_dialogue") {
      if(var_7c801ea48f8ea5d6 == "roar" && var_7c801da48f8ea3a3) {
        continue;
      }

      if(var_7c801ea48f8ea5d6 == "virgil_knockdown") {
        zombie_boss_virgil::function_9c386609d0280bef(#"hash_b0fa710794e3e284");
        continue;
      }

      if(var_7c801ea48f8ea5d6 == "pops_knockdown") {
        zombie_boss_virgil::function_9c386609d0280bef(#"hash_ba6f0bee080b6d87");
        continue;
      }

      if(var_7c801ea48f8ea5d6 == "virgil_return") {
        zombie_boss_virgil::function_a52f4e48df1c61e1(#"virgil_return");
        continue;
      }

      if(var_7c801ea48f8ea5d6 == "pops_return") {
        if(!isDefined(level.locust_boss.var_c9ad85824026f771)) {
          level.locust_boss.pops_dialog_ent thread dialogue::say_self("dx_zm_lobf_bfp1_typa_lbf1rbtrt1t");
          level.locust_boss.var_c9ad85824026f771 = 1;
        }

        continue;
      }

      if(var_7c801ea48f8ea5d6 == "pops_saves_the_day") {
        level.locust_boss.pops_dialog_ent thread dialogue::say_self("dx_zm_lobf_bflo_typa_lbfrbret");
        continue;
      }

      if(var_7c801ea48f8ea5d6 == "virgil_defeats_pops") {
        level.var_99042256ee32a16d thread zombie_boss_virgil::function_d6cf55dbb78f41c8(#"virgil_defeats_pops", #"hash_4a42d13c47b19218");
        continue;
      }

      if(var_7c801ea48f8ea5d6 == "pops_recovers") {
        zombie_boss_virgil::function_9c386609d0280bef(#"pops_recovers");
      }
    }
  }
}

function private function_e3b6907971f2e140() {
  zm_utility::open_sesame();
  zone_manager::function_b59ce32b3b1a7b17("<dev string:xde>", 1);

  foreach(player in level.players) {
    player thread function_77bf79da6a2825ec();
  }
}

function private function_f562897b468ea151() {
  level thread function_4332b5e5cd5e9e5f();
}

function private function_f9ce0254c4a0a73f() {
  function_6695afd7224b1e8b();

  if(level.locust_boss.is_active) {
    level thread function_69e1a2d8017c4944();
    return;
  }

  level thread start_boss_fight(0);
}

function private function_e70355a8cbf7622e() {
  devgui::function_9082edeb5db93280("<dev string:xee>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x106>", "<dev string:x110>", &function_5982d79d8898313e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x11a>", "<dev string:x126>", &function_6c9628d4825578c3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x132>", "<dev string:x13c>", &function_8fee2cacf03c201b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x146>", "<dev string:x150>", &function_f00be56781036a8b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x15a>", "<dev string:x166>", &zombie_boss_virgil::function_6df5a7a51085918e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x172>", "<dev string:x18b>", &function_f239507a4e425c74);
  devgui::function_cd4e263c1f3018ae("<dev string:x1a4>", "<dev string:x1b2>" + "<dev string:x1ba>", &function_48c5ce0da375ec9d);
  devgui::function_cd4e263c1f3018ae("<dev string:x1c1>", "<dev string:x1b2>" + "<dev string:x1cf>", &function_48c5ce0da375ec9d);
  devgui::function_cd4e263c1f3018ae("<dev string:x1d6>", "<dev string:x1f0>" + "<dev string:x201>" + "<dev string:x20f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x21b>", "<dev string:x1f0>" + "<dev string:x233>" + "<dev string:x20f>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x245>", "<dev string:x25f>", &function_10c5dca7fd606dfa);
  devgui::function_cd4e263c1f3018ae("<dev string:x274>", "<dev string:x1f0>" + "<dev string:x28c>" + "<dev string:x299>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x29d>", "<dev string:x1f0>" + "<dev string:x2b5>" + "<dev string:x299>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x2c1>", "<dev string:x1f0>" + "<dev string:x2da>" + "<dev string:x299>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x2e7>", "<dev string:x1f0>" + "<dev string:x308>" + "<dev string:x20f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x323>", "<dev string:x1f0>" + "<dev string:x342>" + "<dev string:x299>" + "<dev string:x23f>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x359>", "<dev string:x1f0>" + "<dev string:x37a>" + "<dev string:x38e>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x39a>", "<dev string:x1f0>" + "<dev string:x3b9>" + "<dev string:x3cb>" + "<dev string:x23f>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x3d5>", "<dev string:x1f0>" + "<dev string:x3f4>" + "<dev string:x299>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x408>", "<dev string:x1f0>" + "<dev string:x425>" + "<dev string:x299>" + "<dev string:x23f>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x437>", "<dev string:x1f0>" + "<dev string:x459>" + "<dev string:x46b>" + "<dev string:x23f>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x46f>", "<dev string:x1f0>" + "<dev string:x49a>" + "<dev string:x46b>" + "<dev string:x23f>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x4b8>", "<dev string:x1f0>" + "<dev string:x4e2>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x501>", "<dev string:x1f0>" + "<dev string:x52a>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x544>", "<dev string:x1f0>" + "<dev string:x56e>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x589>", "<dev string:x1f0>" + "<dev string:x5aa>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x5bb>", "<dev string:x1f0>" + "<dev string:x5de>" + "<dev string:x46b>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x5f3>", "<dev string:x1f0>" + "<dev string:x616>" + "<dev string:x46b>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x62b>", "<dev string:x1f0>" + "<dev string:x656>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x66d>", "<dev string:x1f0>" + "<dev string:x698>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x6b2>", "<dev string:x1f0>" + "<dev string:x6e1>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x6f9>", "<dev string:x1f0>" + "<dev string:x729>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x741>", "<dev string:x1f0>" + "<dev string:x773>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x78e>", "<dev string:x1f0>" + "<dev string:x7c0>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x7db>", "<dev string:x1f0>" + "<dev string:x80d>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x828>", "<dev string:x1f0>" + "<dev string:x85a>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x875>", "<dev string:x1f0>" + "<dev string:x8a1>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x8b4>", "<dev string:x1f0>" + "<dev string:x8e0>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x901>", "<dev string:x1f0>" + "<dev string:x931>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x950>", "<dev string:x1f0>" + "<dev string:x981>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x9a0>", "<dev string:x1f0>" + "<dev string:x9d3>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x9f5>", "<dev string:x1f0>" + "<dev string:xa28>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xa4a>", "<dev string:x1f0>" + "<dev string:xa7d>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xa9f>", "<dev string:x1f0>" + "<dev string:xad2>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xaf4>", "<dev string:x1f0>" + "<dev string:xb12>" + "<dev string:x46b>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xb21>", "<dev string:x1f0>" + "<dev string:xb3f>" + "<dev string:x46b>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xb4e>", "<dev string:x1f0>" + "<dev string:xb6c>" + "<dev string:x46b>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xb7b>", "<dev string:x1f0>" + "<dev string:xb99>" + "<dev string:x46b>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xba8>", "<dev string:x1f0>" + "<dev string:xbc6>" + "<dev string:x46b>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xbd5>", "<dev string:x1f0>" + "<dev string:xbf4>" + "<dev string:x46b>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xc0a>", "<dev string:x1f0>" + "<dev string:xc29>" + "<dev string:x46b>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xc3f>", "<dev string:x1f0>" + "<dev string:xc5e>" + "<dev string:x46b>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xc74>", "<dev string:x1f0>" + "<dev string:xc93>" + "<dev string:x46b>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xca9>", "<dev string:x1f0>" + "<dev string:xcc8>" + "<dev string:x46b>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xcde>", "<dev string:x1f0>" + "<dev string:xd08>" + "<dev string:x46b>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xd1b>", "<dev string:x1f0>" + "<dev string:xd4a>" + "<dev string:x46b>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xd67>", "<dev string:x1f0>" + "<dev string:xd8e>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xd9f>", "<dev string:x1f0>" + "<dev string:xdc8>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xdd8>", "<dev string:x1f0>" + "<dev string:x8a1>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xe06>", "<dev string:x1f0>" + "<dev string:xe39>" + "<dev string:x4fd>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xe54>", "<dev string:x1f0>" + "<dev string:xe71>" + "<dev string:x20f>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xe88>", "<dev string:x1f0>" + "<dev string:xea5>" + "<dev string:x20f>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xebc>", "<dev string:x1f0>" + "<dev string:xedd>" + "<dev string:x20f>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xeea>", "<dev string:x1f0>" + "<dev string:xf0a>" + "<dev string:x20f>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xf1c>", "<dev string:x1f0>" + "<dev string:xf45>" + "<dev string:x20f>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xf60>", "<dev string:x1f0>" + "<dev string:xf87>" + "<dev string:x20f>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xfa0>", "<dev string:x1f0>" + "<dev string:xfc1>" + "<dev string:x20f>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:xfce>", "<dev string:x1f0>" + "<dev string:xfee>" + "<dev string:x20f>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x1000>", "<dev string:x1f0>" + "<dev string:x1029>" + "<dev string:x20f>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x1044>", "<dev string:x1f0>" + "<dev string:x106b>" + "<dev string:x20f>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x1084>", "<dev string:x1f0>" + "<dev string:x10a5>" + "<dev string:x20f>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x10b2>", "<dev string:x1f0>" + "<dev string:x10d2>" + "<dev string:x20f>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x10e4>", "<dev string:x1f0>" + "<dev string:x110d>" + "<dev string:x20f>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x1128>", "<dev string:x1f0>" + "<dev string:x114f>" + "<dev string:x20f>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x1168>", "<dev string:x1f0>" + "<dev string:x1186>" + "<dev string:x46b>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x11a0>", "<dev string:x1f0>" + "<dev string:x11be>" + "<dev string:x46b>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x11da>", "<dev string:x1f0>" + "<dev string:x11f8>" + "<dev string:x46b>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_cd4e263c1f3018ae("<dev string:x1212>", "<dev string:x1f0>" + "<dev string:x1230>" + "<dev string:x46b>" + "<dev string:x23f>" + "<dev string:x213>", &function_c273f50f8a15f007);
  devgui::function_77df7fe7dd273e10();
}

function private function_f239507a4e425c74() {
  level.var_99042256ee32a16d thread function_9b507e2b8cbc40a5();
}

function private function_48c5ce0da375ec9d(params) {
  if(params[0] == "<dev string:x124c>") {
    function_ad915db840c90fb3(1023, 4, 3);
    return;
  }

  function_ad915db840c90fb3(1023, 1, 3);
}

function private function_10c5dca7fd606dfa() {
  function_8fefc14e7445427d(3);
  wait 3;
  function_785dee38bd826ae2();
}

function private function_5982d79d8898313e() {
  if(!isDefined(level.locust_boss.var_678841c0a8f0fac8)) {
    function_a5fe6fcf12812552();
  }

  level.locust_boss.var_678841c0a8f0fac8 show();
}

function private function_8fee2cacf03c201b() {
  level.locust_boss.var_678841c0a8f0fac8 hide();
}

function private function_f00be56781036a8b() {
  level.locust_boss.var_678841c0a8f0fac8 val::set("<dev string:x1252>", "<dev string:x63>", 1);
  level.locust_boss.var_678841c0a8f0fac8 kill();
}

function private function_6c9628d4825578c3() {
  if(!isDefined(level.var_99042256ee32a16d)) {
    function_7837e830d5b13d91();
  }

  zombie_boss_virgil::function_5018d8bc61c39553();
}

function private function_c273f50f8a15f007(params) {
  scene_name = params[0];
  var_e5880fee759ad8c9 = params[1];
  var_d4b11ee229cae57a = [];
  bundle = undefined;

  switch (var_e5880fee759ad8c9) {
    case #"hash_f98495f6bce2af9a":
      bundle = level.locust_boss.var_c67f4438ea8c963e;
      break;
    case #"hash_f98494f6bce2ae07":
      bundle = level.locust_boss.var_c67f4338ea8c940b;
      break;
    case #"hash_f98493f6bce2ac74":
      bundle = level.locust_boss.var_c67f4238ea8c91d8;
      break;
    case #"hash_f98492f6bce2aae1":
      bundle = level.locust_boss.var_c67f4938ea8ca13d;
      break;
    case #"hash_cea8747d1bf0b5e8":
      bundle = level.locust_boss.var_b77c50fc08ede4e4;
      break;
    case #"hash_8721eba9648f5a08":
      bundle = level.locust_boss.var_93f1a41633f6bf5f;
      break;
    case #"hash_310c0e96f66db3f":
      bundle = level.locust_boss.var_8cb04e1b207cb0fc;
      break;
    default:
      bundle = undefined;
      break;
  }

  for(i = 2; i < params.size; i++) {
    if(isDefined(params[i])) {
      ent = params[i] == "<dev string:x5c>" ? level.var_99042256ee32a16d : level.locust_boss.var_678841c0a8f0fac8;
      var_d4b11ee229cae57a[var_d4b11ee229cae57a.size] = ent;
    }
  }

  bundle thread scene::play(var_d4b11ee229cae57a, scene_name);
}

function private function_9bba9f7ef7b9256() {
  level thread function_e70355a8cbf7622e();
  devgui::function_9082edeb5db93280("<dev string:x127d>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x128e>", "<dev string:x12a9>", &function_a5fe6fcf12812552);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12b4>", "<dev string:x12d9>", &function_7837e830d5b13d91);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12e6>", "<dev string:x12f7>", &function_f9ce0254c4a0a73f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x130e>", "<dev string:x1321>", &function_e3b6907971f2e140);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x133a>", "<dev string:x1357>", &function_f562897b468ea151);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x137a>", "<dev string:x1390>", &function_7075393f6ff798a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x13a6>", "<dev string:x13bc>", &function_7075493f6ff7bbd);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x13d2>", "<dev string:x13ff>", &function_89002f351e696678);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1417>", "<dev string:x143d>", &function_f244b91f9cb49322);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x144f>", "<dev string:x145e>", &function_78f732977c8e6004);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x146d>", "<dev string:x148b>", &function_7e21c5fcd8bbabbf);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x149d>", "<dev string:x14c0>", &function_5e546dac05e3b4d2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x14d7>", "<dev string:x14fa>", &function_a49daed8287a44af);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1511>", "<dev string:x1534>", &function_1e8e6a42de4a442a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x154b>", "<dev string:x155e>", &function_5f0a50b61f3da74c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1583>", "<dev string:x159d>", &function_46773b1267aed263);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x15af>", "<dev string:x15bf>", &function_230c51fe75c30b33);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x15cf>", "<dev string:x15df>", &function_23457cee10171ee0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x15ef>", "<dev string:x1610>", &function_6478eae486cfa1e7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1629>", "<dev string:x164f>", &function_2cadeb30a751b0db);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1676>", "<dev string:x169e>", &function_2be022d554d2a1e5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x16ba>", "<dev string:x16ee>", &function_c3ecef7c45e9a96);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1710>", "<dev string:x1747>", &function_54863714555eae99);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x176e>", "<dev string:x177d>", &function_15957ac4d94dbb48);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1795>", "<dev string:x17a6>", &function_7ac67956c26697c0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x17bc>", "<dev string:x17df>", &function_a47268fea8233c40);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1808>", "<dev string:x1828>", &function_b5cdd6b9dcc349ff);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x184e>", "<dev string:x1876>", &function_f4250612876c168b);
  devgui::function_cd4e263c1f3018ae("<dev string:x189d>", "<dev string:x18ce>" + "<dev string:x18f4>", &function_3ecc9137be4cc1d2);
  devgui::function_cd4e263c1f3018ae("<dev string:x18fa>", "<dev string:x18ce>" + "<dev string:x192d>", &function_3ecc9137be4cc1d2);
  devgui::function_cd4e263c1f3018ae("<dev string:x1935>", "<dev string:x18ce>" + "<dev string:x1966>", &function_3ecc9137be4cc1d2);
  devgui::function_cd4e263c1f3018ae("<dev string:x196c>", "<dev string:x1991>" + "<dev string:x18f4>", &function_3187dd773779b40c);
  devgui::function_cd4e263c1f3018ae("<dev string:x19ac>", "<dev string:x1991>" + "<dev string:x192d>", &function_3187dd773779b40c);
  devgui::function_cd4e263c1f3018ae("<dev string:x19d3>", "<dev string:x1991>" + "<dev string:x1966>", &function_3187dd773779b40c);
  devgui::function_cd4e263c1f3018ae("<dev string:x19f8>", "<dev string:x1a2b>" + "<dev string:x1a4c>", &function_94af48ff135c3f36);
  devgui::function_cd4e263c1f3018ae("<dev string:x1a59>", "<dev string:x1a2b>" + "<dev string:x1a83>", &function_94af48ff135c3f36);
  devgui::function_77df7fe7dd273e10();
  level thread function_704426edfb2ca8d1();

  if(getdvarint(@ "hash_c84beccf3d4a5bac", 0)) {
    level thread function_8d8babcb9844eb35();
  }

  level thread function_7767a28b34c55fd1();
}

function private function_94af48ff135c3f36(params) {
  var_2cbc44e2f1ecbfb = params[0];

  switch (var_2cbc44e2f1ecbfb) {
    case #"hash_681e20c508bbff98":
      level thread namespace_fd7b16d2452999a9::function_9b44b0b758f8469a(level.locust_boss.var_fd7b343d1dba2d37, level.locust_boss.var_28b04aa4e0e753a2, level.locust_boss.var_5c55d7663a23fce9);
      break;
    case #"hash_fa4e13f6bd8146b4":
      level thread namespace_fd7b16d2452999a9::function_9b44b0b758f8469a(level.locust_boss.var_9a37a2dba34b9c29, level.locust_boss.var_74e5084f6f0f1dcc, 1);
      break;
  }
}

function private function_5e546dac05e3b4d2() {
  function_b9f98165d48b9a1a();
  function_42ff753e6d5bc179();
}

function private function_89002f351e696678() {
  level.locust_boss.var_abbebdb114e4f57f = 3;
  level thread function_13ce8f50047401b0();
}

function private function_a47268fea8233c40() {
  level.var_99042256ee32a16d thread zombie_boss_virgil::function_3719639b6a7c555c(["<dev string:x1a96>", "<dev string:x1aab>", "<dev string:x1ac1>"]);
}

function private function_6ebe6245a417d3ae() {
  level.var_99042256ee32a16d thread zombie_boss_virgil::function_ed45e41507b1667d();
}

function private function_2cadeb30a751b0db() {
  level thread function_7b3a45c4fdbfc566();
}

function private function_c3ecef7c45e9a96() {
  level.locust_boss.var_6a679e02bf279658 thread function_34a8c89ccb015bd7();
  level.locust_boss.var_5548ed08f027ff84 thread function_34a8c89ccb015bd7();
}

function private function_54863714555eae99() {
  level.locust_boss.var_5ed02bdc19feccb7 thread function_34a8c89ccb015bd7();
}

function private function_3187dd773779b40c(params) {
  var_7c34d107aea6e07d = params[0];
  var_93874a4bdaff8e91 = undefined;

  switch (var_7c34d107aea6e07d) {
    case #"hash_22ce4003c1e5227b":
      var_93874a4bdaff8e91 = level.locust_boss.var_2587cda957b2249a;
      break;
    case #"hash_c71b112fe04823d6":
      var_93874a4bdaff8e91 = level.locust_boss.var_d8e6192766a7f281;
      break;
    case #"hash_cc9157548a55043c":
      var_93874a4bdaff8e91 = level.locust_boss.var_e0a617f2185b96cf;
      break;
  }

  level thread function_7b3a45c4fdbfc566();
  level thread function_55bd1e39bc8ec36a();
  var_93874a4bdaff8e91 thread function_313accf65ecc31c1();
}

function private function_3ecc9137be4cc1d2(params) {
  var_7c34d107aea6e07d = params[0];
  var_d0e40a9ffd3f59c1 = undefined;

  switch (var_7c34d107aea6e07d) {
    case #"hash_22ce4003c1e5227b":
      var_d0e40a9ffd3f59c1 = level.locust_boss.var_798c76b6802b4b16;
      break;
    case #"hash_c71b112fe04823d6":
      var_d0e40a9ffd3f59c1 = level.locust_boss.var_413400bce8a8580d;
      break;
    case #"hash_cc9157548a55043c":
      var_d0e40a9ffd3f59c1 = level.locust_boss.var_b255a818a9203db3;
      break;
  }

  zombie_boss_virgil::function_3d52547cf27e2d36(var_d0e40a9ffd3f59c1);
}

function private function_f4250612876c168b() {
  var_98b86e04db7c2515 = {
    #var_1d1b105d59990439: 1, #var_549b8b51bd0962a7: 1, #var_35e16c5719638f4c: 5
  };
  zombie_boss_virgil::function_3d52547cf27e2d36(var_98b86e04db7c2515);
}

function private function_b5cdd6b9dcc349ff() {
  zombie_boss_virgil::function_7962cd4502850b79();
}

function private function_7ac67956c26697c0() {
  level thread namespace_668b9bad66abe04d::function_c95130b888701f01();
  level.var_99042256ee32a16d utility::ent_flag_clear("<dev string:x1ae7>");
  level.var_99042256ee32a16d utility::ent_flag_clear("<dev string:x45>");
  level.var_99042256ee32a16d utility::ent_flag_clear("<dev string:x1b07>");
  level.var_99042256ee32a16d thread function_53a24f40dc5ddd60();
}

function private function_15957ac4d94dbb48() {
  level.var_99042256ee32a16d utility::ent_flag_clear("<dev string:x45>");
  level.var_99042256ee32a16d utility::ent_flag_clear("<dev string:x1b07>");
  level.var_99042256ee32a16d thread function_358d5c2dc3a83ee8();
}

function private function_2be022d554d2a1e5() {
  level callback::add(#"hash_293bd578dad314b7", &function_c2890d39733d97c0);
  level callback::add(#"hash_d734f5978951ec2a", &function_413bc867dcfc7a1d);
  level thread function_55bd1e39bc8ec36a();
  level.locust_boss.var_3b88fc59d8c7825f thread function_313accf65ecc31c1();
  level.locust_boss.var_676d9b41331ea36f thread function_34a8c89ccb015bd7();
}

function private function_6478eae486cfa1e7() {
  level thread namespace_80d8c01bd3951689::function_6478eae486cfa1e7(level.players[0], 1);
}

function private function_7e21c5fcd8bbabbf() {
  if(level.var_99042256ee32a16d utility::ent_flag("<dev string:x1b1a>")) {
    level.var_99042256ee32a16d utility::ent_flag_clear("<dev string:x1b1a>");
  } else {
    level.var_99042256ee32a16d utility::ent_flag_set("<dev string:x1b1a>");
  }

  level thread function_90b2c3d0047952f3();
}

function private function_a49daed8287a44af() {
  self notify(#"hash_35d0f66252aa1b4e");
  self endon(#"hash_35d0f66252aa1b4e");
  level endon(#"hash_5f66e48be749bed5");

  while(true) {
    foreach(subclass in ["<dev string:x1b3e>", "<dev string:x1b4a>", "<dev string:x1b64>", "<dev string:x1b75>", "<dev string:x1b85>", "<dev string:x1b95>"]) {
      var_395649a1ecde9e39 = level.locust_boss.var_1c20af01180087e0[subclass] ?? zone_spawner::function_20c574a6ba7cc5c6(["<dev string:xde>"], subclass);

      foreach(spawn_loc in var_395649a1ecde9e39) {
        sphere(spawn_loc.origin, 25, (0, 0, 1));
      }
    }

    waitframe();
  }
}

function private function_1e8e6a42de4a442a() {
  level notify(#"hash_5f66e48be749bed5");
}

function private function_78f732977c8e6004() {
  if(level.var_99042256ee32a16d && isalive(level.var_99042256ee32a16d)) {
    level.var_99042256ee32a16d kill();
  }

  if(level.locust_boss.var_678841c0a8f0fac8 && isalive(level.locust_boss.var_678841c0a8f0fac8)) {
    level.locust_boss.var_678841c0a8f0fac8 kill();
  }
}

function private function_8d8babcb9844eb35() {
  while(level.players.size == 0 || !isalive(level.players[0])) {
    waitframe();
  }

  utility::flag_wait("<dev string:x1ba9>");
  zm_utility::open_sesame();
  var_7192378ce0f51e6b = [#"hash_b92f39da6a91c324", #"hash_709d77ab2b2005c5", #"hash_d1612ed5d50da819", #"hash_7b26a8bb39d7312", #"hash_9a9f22ecb2a5ad11"];

  foreach(quest in var_7192378ce0f51e6b) {
    if(!zm_quest::function_99235977fdf12feb(quest)) {
      zm_quest = zm_quest::get_quest(quest);

      foreach(step in zm_quest.steps) {
        zm_quest::function_e65609834444650c(step);
      }
    }
  }

  zm_quest = zm_quest::get_quest(#"locust_mq");
  zm_quest::function_e65609834444650c(zm_quest.steps[0]);
  wait 15;
  level notify(#"restart_round");
  var_c0b9c14692cbf343 = getdvarint(@ "hash_2b30bbfc17e3f922", 0);

  if(var_c0b9c14692cbf343 > 0) {
    var_a01e28b7bdaa1f6d = maxint(function_b80976b7930587b4(), var_c0b9c14692cbf343);

    if(zm_utility::get_round_number() < var_a01e28b7bdaa1f6d) {
      zm_round_logic::function_68bdb49c82c0f892(var_a01e28b7bdaa1f6d);
      zm_round_logic::function_895fdc21ab019efe();
    }

    zm_utility::function_1bd2eda42461fad1(level.var_6781718da4f78d1c.roundnumber);

    while(zm_utility::get_round_number() != var_a01e28b7bdaa1f6d) {
      waitframe();
    }
  }

  level thread function_f562897b468ea151();
  level.players[0] waittill(#"hash_27f6236b0086be3c");

  if(getdvarint(@ "hash_655bd436d955c823", 0)) {
    function_5f0a50b61f3da74c();
  }
}

function private function_46773b1267aed263() {
  devgui::function_3f8a26ec96988e80("<dev string:x1bc7>", @ "hash_ec565fb5cfd84b8c");
}

function private function_5f0a50b61f3da74c() {
  foreach(player in level.players) {
    player thread namespace_e495dd30b8e3f508::function_a59b225ef3240980();
  }
}

function private function_7767a28b34c55fd1() {
  self notify(#"hash_92725b28a6c300b3");
  self endon(#"hash_92725b28a6c300b3");
  level endon(#"game_ended");

  while(true) {
    wait 0.5;
  }
}

function private function_704426edfb2ca8d1() {
  dialogues = ["<dev string:x1bec>", "<dev string:x1c0b>", "<dev string:x1c2c>"];
  devgui::function_9082edeb5db93280("<dev string:x1c4a>");

  foreach(dialogue in dialogues) {
    devgui::function_cd4e263c1f3018ae(dialogue, "<dev string:x1c6c>" + dialogue, &function_9d237cd2f8b869dc);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_9d237cd2f8b869dc(params) {
  level.locust_boss.var_678841c0a8f0fac8 thread dialogue::say_self(params[0]);
}

# /