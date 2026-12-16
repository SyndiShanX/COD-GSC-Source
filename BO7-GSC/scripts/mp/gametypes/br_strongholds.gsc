/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_strongholds.gsc
***************************************************/

#using script_1069786fefca321e;
#using script_16ea1b94f0f381b3;
#using script_2d9d24f7c63ac143;
#using scripts\mp\killstreaks\airdrop.gsc;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\utility\audio_utility.gsc;
#using script_47921c3b43f0ab85;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\ai_fortress;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\ai_reinforcements;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\challenges;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gametypes\activity_manager;
#using scripts\mp\gametypes\br;
#using scripts\mp\gametypes\br_activewarzone;
#using scripts\mp\gametypes\br_analytics;
#using scripts\mp\gametypes\br_bosses;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\gametypes\br_circle_util;
#using scripts\mp\gametypes\br_contract_manager;
#using scripts\mp\gametypes\br_pickups;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_publicevents;
#using scripts\mp\gametypes\dmz_logging;
#using scripts\mp\hud_message;
#using scripts\mp\locksandkeys;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\poi;
#using scripts\mp\team_assimilation;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\loot;
#using scripts\mp\utility\player;
#using scripts\mp\utility\teams;

#namespace br_strongholds;

function init() {
  function_da0e40c18681effc();
  var_ec46a644b9364c42 = game_utility::function_bf2984e0278cf917(level.gametypebundle.var_909d0ebe09908760);
  var_ec46a644b9364c42 = var_ec46a644b9364c42 ?? spawnStruct();
  level.var_8ceb24f15d6b1fbc = getdvarint(@ "hash_a548f73a693dc467", 1);
  level.var_eb651c12337dfa66 = getdvarint(@ "hash_9a75b66731024fc5", 0);
  level.var_8c0b4fc81a140c5f = getdvarint(@ "hash_c38245340783c038", 0);
  level.var_c0e677eb6211256b = getdvarint(@ "hash_f1490edf7243e578", 1);
  level.var_5fffda97c82504c6 = getdvarint(@ "hash_9b83f219dbcdd103", 3);
  level.var_5c590d03a8075004 = getdvarint(@ "hash_772660b4939094ed", 0);
  level.var_ccfce1136eeb2988 = getdvarint(@ "hash_ebe66eedd5a40e2d", 125);
  level.var_ff1acb894c45b156 = getdvarint(@ "hash_89b383cbd3e0b74f", 0);
  level.var_b10fd3201e9c8bef = getdvarint(@ "hash_c9b74ec39ec8ea00", 1);
  level.var_94b609c560a7150f = getdvarint(@ "hash_f63f442574298198", 1);
  level.var_bc8e20ab6553f489 = utility::function_edc4cc03e9e60b3e(@ "hash_4e23a23e5741d450", 5000, var_ec46a644b9364c42.uavpingradius);
  level.var_6288dd5fd95775d4 = getdvarint(@ "hash_6f77a6f42b116ea5", 1);
  level.var_406a3be6ca4247fe = getdvarint(@ "hash_ab03e9221c1e794d", 1);
  level.var_eaaa1841476cce9c = getdvarint(@ "hash_f9d5124be749fbdd", 0);
  level.var_b5279439caa34819 = getdvarint(@ "hash_f2f0c39275318f92", 0);
  level.var_334b5114c577d93a = getdvarint(@ "hash_1d510c110e24122d", 1);
  level.var_dae6f5205e9624f7 = getdvarint(@ "hash_2609ca4ecfdbf87a", 0);
  level.var_fdfb55e1da90e6b7 = getdvarint(@ "hash_e13a9a03b22ad23a", 0);
  level.var_b0a8e372a58999a0 = getdvarint(@ "hash_6329defa0aceadc9", 1);
  level.var_b2fa73a98d40e877 = getdvarint(@ "hash_922ffe5a5e9d97a0", 1);
  level.var_b4886bd43ebfaafd = getdvarint(@ "hash_a18d4377d94eae9c", 0);
  level.var_d8e5613a2c11dcfa = getdvarint(@ "hash_3960b3967d47fc25", 1);
  level.var_a65fa3d1aea8bb87 = getdvarint(@ "hash_36fa70534f7c71be", 1);
  level.var_c9132871c2e149e6 = getdvarint(@ "hash_ef904bc4f9b7199e", 1);
  level.var_803658f274d2b704 = getdvarint(@ "hash_dbd7f1c05e9d1ac3", 0);
  level.var_30730c2055da4de2 = getdvarint(@ "hash_f7c2fb38c808f6d1", 1);
  level.var_c124edcdf6869cf1 = getdvarfloat(@ "hash_d678f89c56394436", 1);
  level.var_bd4bf3163e536461 = getdvarint(@ "hash_fea3783342891633", 0);
  level.var_31f0310ed28810ed = getdvarint(@ "hash_90075aa97a84d864", 1);
  level.var_4fbcc88249b9ef = getdvarint(@ "hash_57b2dfb79db9e538", 1);
  level.var_d89ac5f9da62e4d3 = getdvarint(@ "hash_b1d94b8465ec5dcc", 1);
  level.var_4a5de2a2eae8e2b0 = getdvarint(@ "hash_17e125a3d0d93c4f", 1);
  level.var_fb0bf51d93bd969c = getdvarint(@ "hash_8d5822a6fa00079f", 1);
  level.var_34a63a1622060e4c = getdvarint(@ "hash_ec24e29b82825225", 1);
  level.var_51fe969f1686ed47 = getdvarint(@ "hash_daae63568e0de834", 1969);
  level.var_bc651f1d71ebf42 = getdvarint(@ "hash_f3184910235e876d", 2952);
  level.var_ab7f3fc074c4fa35 = utility::function_edc4cc03e9e60b3e(@ "hash_2d4baa06ee8ca9fa", 0, level.gametypebundle.var_4f618ba425b2d841);
  level.var_dc1822b9f253703a = utility::function_edc4cc03e9e60b3e(@ "hash_5933328d445119e3", 4, var_ec46a644b9364c42.strongholdscount);
  level.var_3333b48fc74218b1 = getdvarint(@ "hash_8b41cf6a1579ea8", 1);
  level.var_4b457165bcd7401b = utility::function_edc4cc03e9e60b3e(@ "hash_f499fce58dc0cafe", 0, level.gametypebundle.var_e96f81ddd0138dea);
  level.var_557e63636ff21c5d = utility::function_edc4cc03e9e60b3e(@ "hash_e7aa3e625a6850d6", 0, level.gametypebundle.var_f5646eb66bb7924d);
  level.var_1b9f79a8f3f18e76 = utility::function_edc4cc03e9e60b3e(@ "hash_b8e93bd4183a1e27", 7500, var_ec46a644b9364c42.var_e5fc9a2055021288);
  level.var_d401ee6620dc17e3 = getdvarint(@ "hash_60010b42c3a74948", 0);
  level.var_2d1b263dfec926be = getdvarint(@ "hash_53dc64d271853c47", 3);
  level.var_ab67e205128a44e3 = getdvarint(@ "hash_594dd9af844f40f4", 0);
  level.var_59ee0e50e002334f = getdvarint(@ "hash_f669e5988839677a", 1);
  level.var_f1b30633850f63b5 = getdvarint(@ "hash_ce03b41bc950b246", 1);
  level.var_894d55edd05ef043 = getdvarint(@ "hash_8f2d97abb6413856", 1);
  level.var_a4df06915cd4fafc = getdvarfloat(@ "hash_aeda1ef39b3022cf", 0);
  level.var_1787461f8b1c2f0f = getdvarint(@ "hash_1e00631d1cf758ee", 0);
  level.var_b2613d846d7edd32 = getdvarint(@ "hash_1a0e3a39d254e599", 1);
  level.var_38f3d6c9dca9ace = getdvarint(@ "hash_561a5ad6c44a2fe1", 1);
  level.var_1148e08e2afb2c82 = getdvarint(@ "hash_cd3c6597c91fb18b", 1);
  level.var_82b487c6eeaa99b9 = getdvarint(@ "hash_1f19a9018aa681ac", 500);
  level.var_9eae17470d33fc2d = getdvarint(@ "hash_adee62adf53adaa4", 4700);
  level.var_63383f67bf1f6c49 = getdvarint(@ "hash_1f1ef634cce458c2", 3380);
  level.var_20e1127c1da8832b = getdvarint(@ "hash_f42d99267f21a948", 1);
  level.var_c14935de5eb9632a = getdvarint(@ "hash_5c7d3a0d96cdcddd", 0);
  level.var_372917288315121c = utility::function_edc4cc03e9e60b3e(@ "hash_7f93e7a0c51e45d3", 1, level.gametypebundle.var_1b26035bde739ac1);
  level.var_f7d80f2a7703e701 = utility::function_edc4cc03e9e60b3e(@ "hash_cc4306417464f5ea", 1, level.gametypebundle.var_c6449786a1d83deb);
  level.var_c4c93eb6e6cb65d8 = getdvarint(@ "hash_e313a0c044380b83", 0);
  level.var_2ddd4f34a029fb86 = getdvarint(@ "hash_b4f229cf01daff3d", 1);
  level.var_81d461e4adce8641 = getdvarint(@ "hash_773f65c9738bbd46", 0);
  level.var_95ef8aca9092c9ee = getdvarint(@ "hash_3b30dfc93362b5e7", 0);
  level.var_f09c09edd65b39cb = getdvarint(@ "hash_601d9436fd9cbd67", 0);
  level.var_840fa6c6bd307481 = getdvarint(@ "hash_79981e39b4ab53a2", 0);
  level.var_b124e8063690ab0d = getdvarint(@ "hash_dba490fd2fc2dbf6", 0);
  level.var_fc865cc3ae280efc = getdvarint(@ "hash_3872377777565d5d", 1);

  if(level.var_840fa6c6bd307481 && level.var_fc865cc3ae280efc) {
    level.var_282f5cc95a99cc60 = getdvarint(@ "hash_2e6e5c7e5795edd7", 1);
    level.var_9acae728d91ae4fa = getdvarint(@ "hash_40eb0bbe08ebac21", 1);
    level.var_416c4689567e4578 = getdvarint(@ "hash_5db5111d9c19dfff", 2);
    level.var_7a54a4a010519c25 = getdvarint(@ "hash_dbddd7abcb0013c6", 1);
    level.var_9bc89fe66ac04d76 = getdvarint(@ "hash_b52aabf1eb3553d7", 1);
    level.var_555122d85610c219 = getdvarint(@ "hash_e08951362dcea2ba", 1);
    level.var_a3866efbc885d52 = getdvarint(@ "hash_37b3893d7c81aa93", 2);
    level.var_bc39be980e0bcff5 = getdvarint(@ "hash_40fc928ac44a028c", 1);
    level.var_70899f78a2e75346 = getdvarint(@ "hash_21c2f52d8f791439", 2);
    level.var_e922a115855e578b = getdvarint(@ "hash_6dd965af7059d908", 1);
    level.var_5b37a1a45b3e2c10 = getdvarint(@ "hash_a914e51d9f83180d", 2);
    level.var_4c7105fd3b201936 = getdvarint(@ "hash_fc5f26eba90002cf", 1);
    level.var_9d3b74f7cc5e5398 = getdvarint(@ "hash_29910585f576de7", 120);
    level.var_ebea5595de93aa2f = getdvarint(@ "hash_9cfad7502cfe3dfa", 5);
    level.var_96458f2173506e0 = getdvarint(@ "hash_dab1b2ce871be59f", 7);
    level.var_5991131fbbb4f443 = getdvarint(@ "hash_eafaa01b1d2aea88", 1);
  }

  level.var_aeee3cfc037a5a1d = getdvarint(@ "hash_9b00cb399771cd0e", 1);
  level.var_d3a332406b780208 = utility::function_edc4cc03e9e60b3e(@ "hash_4af62e57f66d060b", 1, level.gametypebundle.var_fb20fd493bd52e59);
  level.var_b37bb69a03c64f10 = utility::function_edc4cc03e9e60b3e(@ "hash_8749c165c9b43a93", 5, level.gametypebundle.var_ef58f7af779e79c7);

  level.var_d26079230a58b284 = getdvarint(@ "hash_db36f5e1c5dbda4b", 0);
  level.var_19d6d7c7f86572de = getdvarint(@ "hash_90652373649d1199", 0);

  level.var_99f06eba7ee865c3 = getdvarfloat(@ "hash_61c9225a3e410ede", 1);
  level.var_7476c027a98c2f1f = getdvarint(@ "hash_e2eeaeee36606ddc", 650);
  level.var_ab0b674f0af233f6 = getdvarint(@ "hash_c280c69506f5857d", 5);
  squadsize = game_utility::function_f24780eadd3fb772();
  level.var_af1a7ffabdbe42a9 = utility::function_48f723fdc612ec65(@ "hash_675cda2ce24e3c49", 1.75, var_ec46a644b9364c42.var_73b498f1d584dfed);

  if(isDefined(squadsize)) {
    if(squadsize >= 4) {
      level.var_af1a7ffabdbe42a9 = utility::function_48f723fdc612ec65(@ "hash_657353b7b97e54fc", 2, var_ec46a644b9364c42.var_7514cb36d0f1a2c0);
    } else if(squadsize == 3) {
      level.var_af1a7ffabdbe42a9 = utility::function_48f723fdc612ec65(@ "hash_675cda2ce24e3c49", 1.75, var_ec46a644b9364c42.var_73b498f1d584dfed);
    } else if(squadsize == 2) {
      level.var_af1a7ffabdbe42a9 = utility::function_48f723fdc612ec65(@ "hash_52304b9243159d05", 1.75, var_ec46a644b9364c42.var_d865895faf6ecde9);
    } else if(squadsize == 1) {
      level.var_af1a7ffabdbe42a9 = utility::function_48f723fdc612ec65(@ "hash_34b15491aa693b3c", 1.5, var_ec46a644b9364c42.var_730cac0f6c6d3458);
    }
  }

  ai_mp_controller::function_71bf1a00b0b8d267();
  level.var_6721bad5ee3a000e = &function_6721bad5ee3a000e;
  utility::registersharedfunc(#"fortress", #"hash_e1d811da25ba0773", &function_ca42a820a7c20c41);
  utility::registersharedfunc(#"fortress", #"spawn", &brstronghold_spawnfunction);
  utility::registersharedfunc(#"br_loot_cache", #"hash_b5ff0a9b78b51e72", &function_db2e36dbd2ed01f);
  utility::registersharedfunc(#"br_loot_cache_lege", #"hash_b5ff0a9b78b51e72", &function_db2e36dbd2ed01f);
  utility::registersharedfunc(#"br_reusable_loot_cache", #"hash_b5ff0a9b78b51e72", &function_db2e36dbd2ed01f);

  if(!isDefined(level.supportsai)) {
    thread ai_mp_controller::init();
  }

  game_utility::function_c4ff84a7288ed707();

  level thread function_aab322d532079043();

  utility::flag_wait("br_prematchEnded");
  level thread ai_fortress::fortress_init();
  level thread locksandkeys::init();

  if(getdvarint(@ "activewarzone_enabled", 0)) {
    level thread br_activewarzone::activewarzoneinit();
  } else {
    logstring("Active Warzone Disabled - Not Init");
  }

  function_2eed95dd669cd3b8();

  if(level.var_d8e5613a2c11dcfa) {
    level thread br_bosses::initbosses();
  }

  if(team_assimilation::function_8fe74e094005f15d()) {
    callback::add(#"player_assimilated", &function_f41e53384697f799);
  }

  game["dialog"]["strongholds_active"] = "pblc_wzan_strr";
  game["dialog"]["br_mission_bomb_assigned"] = "strn_wzan_dvdf";
  game["dialog"]["blacksite_reveal"] = "blck_wzan_rval";
  game["dialog"]["blacksite_clear"] = "blck_wzan_cler";
  game["dialog"]["blacksite_jugg_engage"] = "bsbo_jugg_enga";
  game["dialog"]["blacksite_jugg_defend"] = "bsbo_jugg_defe";
  game["dialog"]["blacksite_jugg_warn"] = "bsbo_jugg_warn";
  game["dialog"]["blacksite_jugg_single_kill"] = "bsbo_jugg_siki";
  game["dialog"]["blacksite_jugg_team_kill"] = "bsbo_jugg_teki";

  if(getdvarint(@ "hash_ec7375cc2a0ca633", 1)) {
    thread br_analytics::function_6286c7f79415f1c8();
  }

  level thread function_808624bd20afd944();

  if(getdvarint(@ "hash_8dc6aa0c1cad2eb2", 0)) {
    level thread function_da1bee517955b90e();
  }
}

function function_2eed95dd669cd3b8() {
  if(getdvarint(@ "hash_738b7382a23ac132", 0)) {
    return;
  }

  utility::registersharedfunc(#"ai", #"droplootonagentdeath", &namespace_c42c14c8b3506c17::droplootonagentdeath);
  namespace_c42c14c8b3506c17::function_69b4db6b064345dc();
}

function function_6721bad5ee3a000e() {
  ai_mp_controller::function_73f5a63cb36c4c7(["mission", "perfTesting", "fortressGuards", "fortressPatrols", "reinforcements", "elites", "spawnPackage", "civilian", "vehiclePatrol"]);
}

function function_ca42a820a7c20c41() {
  level.var_df22daa69acc2d5.chosenfortresses = [];
  level.var_df22daa69acc2d5.unusedfortresses = level.var_df22daa69acc2d5.var_1f188729b140132e;
  level.var_46f30051a3b6b270 = function_e2a061fcb85d84b5();

  if(!isDefined(level.var_46f30051a3b6b270)) {
    return;
  }

  foreach(zoneindex in level.var_46f30051a3b6b270) {
    zoneinfo = function_4e52a812b6d1d965(zoneindex);
    println("<dev string:x24>" + zoneindex + "<dev string:x2e>" + zoneinfo.name + "<dev string:x32>" + zoneinfo.midpoint);
    fortress = undefined;
    poiname = undefined;

    if(isDefined(zoneinfo.name)) {
      poiname = poi::poi_findpoioriginisin(zoneinfo.midpoint, 1);

      if(isDefined(level.var_e38f0af66eb58ff2) && arraycontains(level.var_e38f0af66eb58ff2, poiname)) {
        continue;
      }

      var_3606d6813863f930 = zoneinfo.var_ad229101f9cc0793 && zoneinfo.var_e679db92145453ab == #"fortress";

      if(!var_3606d6813863f930) {
        continue;
      }

      fortress = ai_fortress::function_997810f29cc3f923(zoneinfo.midpoint);
    }

    if(isDefined(fortress)) {
      fortress.name = zoneindex;
      fortress.var_1b1265fd87bc3e4c = "mainFortress";
      level.var_df22daa69acc2d5.chosenfortresses[level.var_df22daa69acc2d5.chosenfortresses.size] = fortress;
      level.var_df22daa69acc2d5.unusedfortresses = arrayremove(level.var_df22daa69acc2d5.unusedfortresses, fortress);

      namespace_7d364f5c25c0e483::function_da3c97d1c3fcb277("<dev string:x35>", fortress.var_1b1265fd87bc3e4c, undefined, undefined, undefined, undefined, poiname, fortress.origin);
    }
  }
}

function function_da0e40c18681effc() {
  level.var_c8e15d9ca76c4a06 = ["fort_hotzone_04", "airport_hotzone_03", "fishtwn_hotzone_05", "lone_hotzone_03", "marshland_hotzone_01", "marshland_hotzone_02", "moderncity_hotzone_01", "oldtwn_hotzone_01", "sira_hotzone_04", "sunken_hotzone_01", "caves_hotzone_01", "mp_stronghold_test_area_03", "mp_stronghold_test_area_01", "me_mc_postoffice_01", "saba_embassy", "mp_fort_gw_sewers_01", "sira_mall_01_art", "me_resort_consite_01", "me_mc_police_academy_01", "lone_cargoship", "exhume_warehouse", "me_controltower_01", "sunken_hotzone_06", "cruce_compound", "oilfield_hotzone_05", "jup_industrial_powerplant_02", "rural_hotzone_07", "manor_hotzone_01", "resort_hotzone_01", "base_hotzone_04", "industrial_hotzone_01", "base_hotzone_05", "marina_hotzone_01", "gal_hotzone_blacksite_1", "gal_hotzone_blacksite_2", "resort_hotzone_13", "industrial_hotzone_04", "industrial_hotzone_07", "cargo_hotzone_01", "city_hotzone_02", "rural_hotzone_07"];
  level.var_87f2d4a04938c055 = ["oilfield_hotzone_01", "oilfield_hotzone_02", "oilfield_hotzone_03", "oilfield_hotzone_04", "airport_hotzone_01", "airport_hotzone_02", "wartorn_hotzone_01", "wartorn_hotzone_02", "wartorn_hotzone_03", "wartorn_hotzone_04", "lone_hotzone_01", "lone_hotzone_02", "observatory_hotzone_01", "observatory_hotzone_02", "observatory_hotzone_03", "oldtwn_hotzone_02", "oldtwn_hotzone_03", "oldtwn_hotzone_04", "mtntwn_hotzone_01", "mtntwn_hotzone_02", "mtntwn_hotzone_03", "mtntwn_hotzone_04", "marshland_hotzone_03", "marshland_hotzone_04", "marshland_hotzone_05", "marshland_hotzone_06", "sira_hotzone_01", "sira_hotzone_02", "sira_hotzone_03", "sira_hotzone_05", "hydro_hotzone_01", "hydro_hotzone_02", "hydro_hotzone_03", "hydro_hotzone_04", "hydro_hotzone_05", "hydro_hotzone_06", "hydro_hotzone_07", "hydro_hotzone_08", "hydro_hotzone_09", "hydro_hotzone_10", "fort_hotzone_01", "fort_hotzone_02", "fort_hotzone_03", "moderncity_hotzone_02", "moderncity_hotzone_03", "moderncity_hotzone_04", "moderncity_hotzone_05", "moderncity_hotzone_06", "moderncity_hotzone_07", "moderncity_hotzone_08", "moderncity_hotzone_09", "moderncity_hotzone_10", "moderncity_hotzone_11", "moderncity_hotzone_12", "moderncity_hotzone_13", "moderncity_hotzone_14", "moderncity_hotzone_15", "moderncity_hotzone_16", "moderncity_hotzone_17", "moderncity_hotzone_18", "moderncity_hotzone_19", "moderncity_hotzone_20", "moderncity_hotzone_21", "moderncity_hotzone_22", "moderncity_hotzone_23", "moderncity_hotzone_24", "moderncity_hotzone_25", "sunken_hotzone_02", "sunken_hotzone_03", "sunken_hotzone_04", "sunken_hotzone_05", "sunken_hotzone_06", "me_village_house_02", "me_mc_civiccenter_bldg_06", "me_resort_consite_01", "fishtwn_hotzone_01", "fishtwn_hotzone_02", "fishtwn_hotzone_03", "fishtwn_hotzone_04", "fishtwn_hotzone_05", "fishtwn_hotzone_06", "caves_hotzone_02", "caves_hotzone_03", "caves_hotzone_04", "caves_hotzone_05", "exhume_hotzone_01", "exhume_hotzone_03", "exhume_hotzone_04", "mp_stronghold_test_area_02", "mp_stronghold_test_area_04", "cruce_compound", "jup_Residential_Lowtown_18", "jup_residential_apartment_17", "jup_residential_apartment_18", "jup_residential_apartment_21", "resort_hotzone_02", "resort_hotzone_03", "resort_hotzone_04", "industrial_hotzone_02", "industrial_hotzone_03", "lowtown_hotzone_01", "lowtown_hotzone_02", "lowtown_hotzone_03", "marina_hotzone_02", "marina_hotzone_03", "rural_hotzone_01", "rural_hotzone_02", "rural_hotzone_03", "cargo_hotzone_01", "cargo_hotzone_02", "cargo_hotzone_03", "base_hotzone_01", "base_hotzone_02", "base_hotzone_03"];
  level.var_f159000520545f3 = [];
  level.var_c0b8b33a72a879a7 = [];
  level.var_f33c0d854806b9fd = [];
}

function function_400de6666be1bcb() {
  fortress = self;
  fortress.missioncount = undefined;
  fortress.var_ffa54a916b99f3d3 = undefined;
  tier = fortress function_999adf66330f4aa8();
  zoneinfo = function_4e52a812b6d1d965(fortress.name);
  assert(isDefined(tier), "<dev string:x3e>" + zoneinfo.name + "<dev string:x4d>");

  switch (tier) {
    case #"hash_a4324aac758f0a84":
      fortress.missioncount = 0;
      fortress.tieroverride = 1;
      fortress.var_cdddf79dec017a2e = "ui_map_icon_blacksite_default";
      fortress.var_700aac3a76dcef08 = "ui_map_icon_blacksite_inprogress";
      fortress.var_5e3abf6f08b50be3 = "ui_map_icon_blacksite_inactive";
      fortress.var_174c0b26e92d1d58 = "ui_map_icon_blacksite_captured_blue";
      fortress.var_bfe798e040aa00e3 = "ui_map_icon_blacksite_contest_default";
      fortress.var_a899109e8e92a421 = "stronghold_black";
      fortress.tierkeys = 1;
      fortress.loadoutchance = 1;

      if(level.var_f7d80f2a7703e701) {
        fortress.activities = ["poi", "poi", "poi"];
      } else {
        fortress.activities = [];
      }

      fortress.var_32ef3f20015bb872 = [360];
      fortress.shouldspawnboss = 1;
      fortress.isblacksite = 1;
      break;
    case #"hash_7e89154a96f625d":
      fortress.missioncount = 3;
      fortress.tieroverride = 1;
      fortress.var_cdddf79dec017a2e = "ui_map_icon_stronghold";
      fortress.var_700aac3a76dcef08 = "ui_map_icon_stronghold_inprogress";
      fortress.var_5e3abf6f08b50be3 = "ui_map_icon_stronghold_inactive";
      fortress.var_174c0b26e92d1d58 = "ui_map_icon_stronghold_captured";
      fortress.var_bfe798e040aa00e3 = "ui_map_icon_obj_stronghold_contest_ping";
      fortress.var_a899109e8e92a421 = "stronghold_mid";
      fortress.loadoutchance = 1;

      if(level.var_4fbcc88249b9ef) {
        if(level.var_d89ac5f9da62e4d3) {
          fortress.activities = ["hold", "hold", "hold", "hold"];
        } else {
          fortress.activities = ["hold", "hold", "hold", "bomb"];
        }
      } else {
        fortress.activities = ["bomb", "bomb", "bomb", "bomb"];
      }

      fortress.var_32ef3f20015bb872 = [160];
      fortress.shouldspawnboss = 0;
      break;
    case #"hash_2881ce6c1efb40c5":
      fortress.missioncount = 2;
      fortress.tieroverride = 1;
      fortress.var_cdddf79dec017a2e = "ui_map_icon_stronghold";
      fortress.var_700aac3a76dcef08 = "ui_map_icon_stronghold_inprogress";
      fortress.var_5e3abf6f08b50be3 = "ui_map_icon_stronghold";
      fortress.var_174c0b26e92d1d58 = "ui_map_icon_stronghold_captured";
      fortress.var_a899109e8e92a421 = "stronghold_mid";
      fortress.loadoutchance = 0.5;
      fortress.activities = ["hold", "hold", "hold", "bomb"];
      fortress.var_32ef3f20015bb872 = [160];
      fortress.shouldspawnboss = 0;
      break;
    case #"hash_2f27546c22430661":
      fortress.missioncount = 1;
      fortress.tieroverride = 1;
      fortress.var_cdddf79dec017a2e = "ui_map_icon_stronghold";
      fortress.var_700aac3a76dcef08 = "ui_map_icon_stronghold_inprogress";
      fortress.var_5e3abf6f08b50be3 = "ui_map_icon_stronghold";
      fortress.var_174c0b26e92d1d58 = "ui_map_icon_stronghold_captured";
      fortress.var_a899109e8e92a421 = "stronghold_low";
      fortress.loadoutchance = 0.1;
      fortress.activities = ["hold", "hold", "hold", "bomb"];
      fortress.var_32ef3f20015bb872 = [160];
      fortress.shouldspawnboss = 0;
      break;
  }

  if(tier != "black") {
    fortress.tieroverride = getdvarint(@ "hash_fab22f8e089aa79f", fortress.tieroverride);
  }
}

function function_999adf66330f4aa8() {
  fortress = self;
  zoneinfo = function_4e52a812b6d1d965(fortress.name);
  zonename = zoneinfo.name;

  if(level.var_2ad41f7168c2942f) {
    if(!level.var_67271722b4929311) {
      level.var_67271722b4929311 = 1;
      return "<dev string:x92>";
    } else {
      level.var_67271722b4929311 = 0;
      return "<dev string:x97>";
    }
  }

  tier = getDvar(@ "hash_783c94fc1fa40619", "<dev string:x92>");

  if(arraycontains(level.var_c8e15d9ca76c4a06, zonename)) {
    return "black";
  }

  if(arraycontains(level.var_87f2d4a04938c055, zonename)) {
    return "high";
  }

  if(arraycontains(level.var_f159000520545f3, zonename)) {
    return "mid";
  }

  if(arraycontains(level.var_c0b8b33a72a879a7, zonename)) {
    return "low";
  }

  if(arraycontains(level.var_f33c0d854806b9fd, zonename)) {
    tier = getDvar(@ "hash_783c94fc1fa40619", "black");
    return tier;
  }

  return "high";
}

function function_7d3778200a9a7f9e(owner, team) {
  fortress = self;

  if(isDefined(fortress.crate)) {
    return;
  }

  if(fortress.var_dc130884eab4ddf4) {
    return;
  }

  if(!isDefined(level.var_cf625460d2e608a6)) {
    level.var_cf625460d2e608a6 = 0;
  }

  assert(isDefined(fortress.loadout[0]), "<dev string:x9d>" + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress) + "<dev string:xac>");
  assert(isDefined(fortress.locker[0]), "<dev string:x9d>" + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress) + "<dev string:xcf>");
  assert(!isDefined(fortress.crate), "<dev string:x9d>" + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress) + "<dev string:xee>");
  kiosk = spawnscriptable("br_plunder_box_stronghold", fortress.locker[0].origin, fortress.locker[0].angles);
  kiosk.var_43355c6fab4683be = [];
  kiosk function_8770c405ef97a9ad(0);
  kiosk.strongholdcrate = 1;
  fortress.crate = kiosk;
  kiosk.fortress = fortress;
  level.var_cf625460d2e608a6++;
  kiosk setscriptablepartstate("br_plunder_box_stronghold", "visible_locked");
  logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress) + ": Initializing Fortress Kiosk for a new map total of " + level.var_cf625460d2e608a6 + ".");
  br_analytics::function_c4f1bc2567d5da00(kiosk.origin, level.var_cf625460d2e608a6);
}

function function_2a7a2d468acd67d1() {
  level endon(#"game_ended");
  crate = self;

  while(!isDefined(crate) && !isDefined(crate.fortress) && !isDefined(crate.fortress.proximitytrigger)) {
    wait 0.75;
  }

  offsetorigin = crate.origin + (0, 0, 45);
  var_e0c869300077c153 = objidpoolmanager::requestobjectiveid(99);
  var_62986e9b17bbce5f = objidpoolmanager::requestobjectiveid(99);
  var_15263822ed81485c = objidpoolmanager::requestobjectiveid(99);

  if(var_e0c869300077c153 != -1) {
    objidpoolmanager::objective_add_objective(var_e0c869300077c153, "current", offsetorigin, "ui_map_icon_drop_loadout_unavailable");
    objidpoolmanager::update_objective_setbackground(var_e0c869300077c153, 1);
    objidpoolmanager::objective_playermask_hidefromall(var_e0c869300077c153);
    objidpoolmanager::objective_set_play_intro(var_e0c869300077c153, 1);
    objidpoolmanager::function_de3fb937d4f45f38(var_e0c869300077c153, level.var_51fe969f1686ed47, level.var_bc651f1d71ebf42);
  }

  if(var_62986e9b17bbce5f != -1) {
    objidpoolmanager::objective_add_objective(var_62986e9b17bbce5f, "current", offsetorigin, "ui_map_icon_drop_loadout_locked");
    objidpoolmanager::update_objective_setbackground(var_62986e9b17bbce5f, 1);
    objidpoolmanager::objective_playermask_hidefromall(var_62986e9b17bbce5f);
    objidpoolmanager::objective_set_play_intro(var_62986e9b17bbce5f, 1);
    objidpoolmanager::function_de3fb937d4f45f38(var_62986e9b17bbce5f, level.var_51fe969f1686ed47, level.var_bc651f1d71ebf42);
  }

  if(var_15263822ed81485c != -1) {
    objidpoolmanager::objective_add_objective(var_15263822ed81485c, "current", offsetorigin, "ui_map_icon_drop_loadout_blue");
    objidpoolmanager::update_objective_setbackground(var_15263822ed81485c, 1);
    objidpoolmanager::objective_playermask_hidefromall(var_15263822ed81485c);
    objidpoolmanager::objective_set_play_intro(var_15263822ed81485c, 1);
    objidpoolmanager::function_de3fb937d4f45f38(var_15263822ed81485c, level.var_51fe969f1686ed47, level.var_bc651f1d71ebf42);
    function_771fb62e0d43ad8(var_15263822ed81485c, &"mp/loadout");
    objective_setlabel(var_15263822ed81485c, &"mp/loadout");
    objidpoolmanager::update_objective_setneutrallabel(var_15263822ed81485c, &"mp/loadout");
    objidpoolmanager::update_objective_setfriendlylabel(var_15263822ed81485c, &"mp/loadout");
    objidpoolmanager::update_objective_setenemylabel(var_15263822ed81485c, &"mp/loadout");
  }

  crate.var_e0c869300077c153 = var_e0c869300077c153;
  crate.var_62986e9b17bbce5f = var_62986e9b17bbce5f;
  crate.var_15263822ed81485c = var_15263822ed81485c;
  crate thread function_d9e8428431ede109();
}

function function_d9e8428431ede109() {
  level endon(#"game_ended");
  crate = self;
  crate.var_dfa79c3848dc781c = [];

  if(!isDefined(crate)) {
    return;
  }

  var_f1c1508934159abe = [crate.var_e0c869300077c153, crate.var_62986e9b17bbce5f, crate.var_15263822ed81485c];

  while(isDefined(crate)) {
    if(!isDefined(crate.fortress) && !isDefined(crate.fortress) && !isDefined(crate.fortress.proximitytrigger) && !isDefined(crate.fortress.proximitytrigger.touchents)) {
      crate function_9338f42720ff3842();
      break;
    }

    foreach(player in crate.fortress.proximitytrigger.touchents) {
      if(!isPlayer(player)) {
        continue;
      }

      dist = distance2d(player.origin, crate.origin);

      if(!isDefined(player.var_ac2b0bef8c659b9f)) {
        player.var_ac2b0bef8c659b9f = 0;
      }

      if(dist <= 7875) {
        if(!player.var_ac2b0bef8c659b9f) {
          if(isDefined(player.var_6ff6e99be330dbe8) && player.var_6ff6e99be330dbe8 == "ui_map_icon_drop_loadout_unavailable" || !isDefined(player.var_6ff6e99be330dbe8)) {
            player.var_6ff6e99be330dbe8 = "ui_map_icon_drop_loadout_unavailable";
            objidpoolmanager::objective_playermask_addshowplayer(crate.var_e0c869300077c153, player);
            objidpoolmanager::objective_playermask_hidefrom(crate.var_62986e9b17bbce5f, player);
            objidpoolmanager::objective_playermask_hidefrom(crate.var_15263822ed81485c, player);
            player setclientomnvar("ui_br_stronghold_mission_loadout_crate", 2);
          } else if(player.var_6ff6e99be330dbe8 == "ui_map_icon_drop_loadout_locked") {
            objidpoolmanager::objective_playermask_addshowplayer(crate.var_62986e9b17bbce5f, player);
            objidpoolmanager::objective_playermask_hidefrom(crate.var_e0c869300077c153, player);
            objidpoolmanager::objective_playermask_hidefrom(crate.var_15263822ed81485c, player);
            player setclientomnvar("ui_br_stronghold_mission_loadout_crate", 1);
          } else if(player.var_6ff6e99be330dbe8 == "ui_map_icon_drop_loadout_blue") {
            objidpoolmanager::objective_playermask_addshowplayer(crate.var_15263822ed81485c, player);
            objidpoolmanager::objective_playermask_hidefrom(crate.var_e0c869300077c153, player);
            objidpoolmanager::objective_playermask_hidefrom(crate.var_62986e9b17bbce5f, player);
            player setclientomnvar("ui_br_stronghold_mission_loadout_crate", 3);
          }
        }

        if(!arraycontains(crate.var_dfa79c3848dc781c, player)) {
          crate.var_dfa79c3848dc781c[crate.var_dfa79c3848dc781c.size] = player;
        }

        player.var_ac2b0bef8c659b9f = 1;
      }
    }

    crate function_9338f42720ff3842();
    wait 0.75;
  }

  foreach(objid in var_f1c1508934159abe) {
    objidpoolmanager::returnobjectiveid(objid);
  }
}

function function_9338f42720ff3842(player) {
  level endon(#"game_ended");
  crate = self;
  crate.var_dfa79c3848dc781c = function_5713d46873b29625(crate.var_dfa79c3848dc781c);
  temparr = [];
  temparr = crate.var_dfa79c3848dc781c;

  foreach(player in crate.var_dfa79c3848dc781c) {
    if(!player::isreallyalive(player) || player br_public::isplayeringulag()) {
      objidpoolmanager::objective_playermask_hidefrom(crate.var_e0c869300077c153, player);
      objidpoolmanager::objective_playermask_hidefrom(crate.var_62986e9b17bbce5f, player);
      objidpoolmanager::objective_playermask_hidefrom(crate.var_15263822ed81485c, player);
      player.var_ac2b0bef8c659b9f = 0;
      temparr = arrayremove(temparr, player);
      continue;
    }

    dist = distance2d(player.origin, crate.origin);

    if(dist > 7875) {
      objidpoolmanager::objective_playermask_hidefrom(crate.var_e0c869300077c153, player);
      objidpoolmanager::objective_playermask_hidefrom(crate.var_62986e9b17bbce5f, player);
      objidpoolmanager::objective_playermask_hidefrom(crate.var_15263822ed81485c, player);
      player.var_ac2b0bef8c659b9f = 0;
    }
  }

  crate.var_dfa79c3848dc781c = temparr;
}

function function_aa9b4a287f84707d(player) {
  proximitytrigger = self;

  if(!isPlayer(player) && !isagent(player)) {
    return;
  }

  if(!(isDefined(proximitytrigger.fortress) && isDefined(proximitytrigger.fortress.crate) && isDefined(player.team))) {
    return;
  }

  fortress = proximitytrigger.fortress;
  crate = fortress.crate;

  if(!crate.captured) {
    return;
  }

  if(!isDefined(crate.trackedteams)) {
    crate.trackedteams = [];
  }

  foreach(teamdata in crate.trackedteams) {
    if(teamdata.teamname == player.team) {
      if(isPlayer(player) && !teamdata.captured && !function_7c987058553527d5(player, crate) && !level.var_4a5de2a2eae8e2b0) {
        player.var_6ff6e99be330dbe8 = "ui_map_icon_drop_loadout_locked";
        player.var_ac2b0bef8c659b9f = 0;
        player function_45fce9b682d625bc("ui_br_stronghold_mission_progress", teamdata.var_c0a589157c1e2f56, 0, 4, 0);
        player function_45fce9b682d625bc("ui_br_stronghold_mission_progress", teamdata.snapshotentcount, 4, 4, 0);
      }

      return;
    }
  }

  entcount = 0;

  if(isDefined(proximitytrigger.touchents)) {
    var_3c95ca4481836f2f = arrayremove(proximitytrigger.touchents, player);
    entcount = var_3c95ca4481836f2f.size;

    if(entcount > level.var_ab0b674f0af233f6) {
      entcount = level.var_ab0b674f0af233f6;
    }
  }

  teamdata = spawnStruct();
  teamdata.teamname = player.team;
  teamdata.var_c0a589157c1e2f56 = entcount;
  teamdata.snapshotentcount = 0;
  teamdata.var_1f5ee3bbcbc6c78d = undefined;
  var_dae47568cfd6060d = isDefined(crate.capturedteam) && isDefined(player.team) && crate.capturedteam == player.team;

  if(isPlayer(player) && !var_dae47568cfd6060d && !function_7c987058553527d5(player, crate) && !level.var_4a5de2a2eae8e2b0) {
    player.var_6ff6e99be330dbe8 = "ui_map_icon_drop_loadout_locked";
    player.var_ac2b0bef8c659b9f = 0;
    player function_45fce9b682d625bc("ui_br_stronghold_mission_progress", teamdata.var_c0a589157c1e2f56, 0, 4, 1);
    player function_45fce9b682d625bc("ui_br_stronghold_mission_progress", teamdata.snapshotentcount, 4, 4, 0);
  }

  if(var_dae47568cfd6060d) {
    teamdata.captured = 1;
  } else {
    teamdata.captured = 0;
  }

  if(!teamdata.var_1f5ee3bbcbc6c78d && !level.var_4a5de2a2eae8e2b0) {
    cratecaptured = isDefined(crate.capturedteam) && isDefined(player.team) && crate.capturedteam == player.team;

    if(!cratecaptured) {
      teamplayers = player::getteamarray(player.team, 0);

      foreach(teammember in teamplayers) {
        entnum = teammember getentitynumber();
        var_81308148e57c507e = isDefined(proximitytrigger.touchents[entnum]);

        if(!function_7c987058553527d5(teammember, crate) && var_81308148e57c507e) {
          teammember thread function_5cd83872bdf9270d();
        }
      }

      teamdata.var_1f5ee3bbcbc6c78d = 1;
    }
  }

  crate.trackedteams[crate.trackedteams.size] = teamdata;
}

function function_d5f180e4dbf3d804(player) {
  proximitytrigger = self;

  if(!isPlayer(player) && !isagent(player)) {
    return;
  }

  teamname = undefined;

  if(isDefined(player.team)) {
    teamname = player.team;
  } else if(isDefined(player.agentteam)) {
    teamname = player.agentteam;
  } else {
    return;
  }

  if(!(isDefined(proximitytrigger.fortress) && isDefined(proximitytrigger.fortress.crate))) {
    return;
  }

  fortress = proximitytrigger.fortress;
  crate = fortress.crate;

  if(!crate.captured || !isDefined(crate.trackedteams)) {
    return;
  }

  foreach(teamdata in crate.trackedteams) {
    if(teamdata.captured) {
      continue;
    }

    validsnapshot = isDefined(teamdata.snapshotentcount) && isDefined(teamdata.var_c0a589157c1e2f56);
    teammembers = player::getteamarray(teamdata.teamname);

    if(!validsnapshot) {
      if(isDefined(teammembers)) {
        foreach(teammember in teammembers) {
          if(isDefined(teammember.team)) {
            teammember function_aa9b4a287f84707d(player);
          }
        }
      }

      continue;
    }

    if(isDefined(teamname) && teamdata.teamname != teamname && !level.var_4a5de2a2eae8e2b0) {
      if(validsnapshot && teamdata.snapshotentcount != teamdata.var_c0a589157c1e2f56) {
        teamdata.snapshotentcount += 1;

        foreach(teammember in teammembers) {
          teammember.var_6ff6e99be330dbe8 = "ui_map_icon_drop_loadout_locked";
          teammember.var_ac2b0bef8c659b9f = 0;

          if(isPlayer(teammember) && !function_7c987058553527d5(teammember, crate)) {
            teammember function_45fce9b682d625bc("ui_br_stronghold_mission_progress", teamdata.snapshotentcount, 4, 4, 0);
          }
        }
      }
    }

    if(validsnapshot && teamdata.snapshotentcount == teamdata.var_c0a589157c1e2f56) {
      if(!teamdata.var_c2860d6269d576a8) {
        if(isDefined(level.var_9d2627a322ae8721)) {
          fortress[[level.var_9d2627a322ae8721]](teamdata.teamname, 1);
        }

        foreach(teammember in teammembers) {
          entnum = teammember getentitynumber();
          var_81308148e57c507e = isDefined(proximitytrigger.touchents[entnum]);

          if(isPlayer(teammember) && player::isreallyalive(teammember) && !function_7c987058553527d5(teammember, crate) && var_81308148e57c507e) {
            teammember thread hud_message::showsplash("stronghold_complete");
          }
        }

        teamdata.var_c2860d6269d576a8 = 1;
      }

      foreach(teammember in teammembers) {
        if(isPlayer(teammember) && player::isreallyalive(teammember) && !function_7c987058553527d5(teammember, crate) && !level.var_4a5de2a2eae8e2b0) {
          crate function_a5a4e51b72179cb6(teammember);
          teamdata.captured = 1;
          break;
        }
      }

      if(level.var_e922a115855e578b) {
        thread function_bfa72076355a7c05(fortress, "high", level.var_5b37a1a45b3e2c10, 0, 1);
      }
    }
  }
}

function function_5cd83872bdf9270d() {
  player = self;
  wait 3;
  player thread hud_message::showsplash("stronghold_reinforcement");
}

function function_9db9e30af3acccb(fortress, lootcache) {
  if(!isDefined(fortress)) {
    return;
  }

  if(fortress function_153fcb93eebbea13()) {
    function_a8ecc253ad92b4e0(fortress, lootcache);
    return;
  }

  function_ab4e2f27a84d719(fortress, lootcache);
}

function function_cae39b63eab21a69(fortress, lootcache) {
  if(!isDefined(fortress)) {
    return;
  }

  if(!fortress function_153fcb93eebbea13()) {}

  function_1176dcc7d10dbb04(fortress, 1);
}

function function_a5a4e51b72179cb6(player, missionreward, missionfail, bdelay, var_dc9860d0e478f408) {
  kiosk = self;

  if(!isDefined(kiosk.players)) {
    kiosk.players = [];
  }

  if(!kiosk.visible) {
    if(missionreward) {
      if(var_dc9860d0e478f408 && getdvarint(@ "hash_13c3754911cca521", 1)) {
        kiosk setscriptablepartstate("br_plunder_box_stronghold", "opening");
      } else {
        kiosk setscriptablepartstate("br_plunder_box_stronghold", "visible_disarmed");
      }
    } else {
      kiosk setscriptablepartstate("br_plunder_box_stronghold", "visible_blank");
    }

    kiosk.visible = 1;
    kiosk.var_dea12ed962e61597 = 1;

    if(isDefined(player) && isDefined(player.team)) {
      logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, kiosk.fortress) + ": Fortress Kiosk made usable for team for " + player.team + ".");
    }
  }

  if(!missionfail && isDefined(player) && isDefined(player.team)) {
    teamplayers = player::getteamarray(player.team, 0);

    if(isDefined(teamplayers)) {
      if(level.var_4a5de2a2eae8e2b0) {
        kiosk.players = [];

        foreach(matchplayer in level.players) {
          kiosk function_f4e1ae6ec70d2b0d(matchplayer);
        }
      }

      foreach(player in teamplayers) {
        if(!function_7c987058553527d5(player, kiosk)) {
          if(level.var_4a5de2a2eae8e2b0) {
            kiosk enablescriptablepartplayeruse("br_plunder_box_stronghold", player);
          }

          kiosk.players[kiosk.players.size] = player;
          player setclientomnvar("ui_br_stronghold_mission_progress", 0);
          player.var_6ff6e99be330dbe8 = "ui_map_icon_drop_loadout_blue";
          player.var_ac2b0bef8c659b9f = 0;
        }
      }
    }
  }

  if(missionreward || missionfail) {
    if(missionfail && bdelay) {
      wait 0.75;
    }

    if(!isDefined(kiosk)) {
      return;
    }

    if(!level.var_4a5de2a2eae8e2b0 || !kiosk.captured) {
      kiosk thread function_2a7a2d468acd67d1();
    }

    kiosk.captured = 1;
    kiosk.trackedteams = [];
  }

  if(missionreward) {
    kiosk.capturedteam = player.team;
  }
}

function function_f4e1ae6ec70d2b0d(player) {
  kiosk = self;

  if(!isPlayer(player)) {
    return;
  }

  player.var_6ff6e99be330dbe8 = "ui_map_icon_drop_loadout_unavailable";
  player.var_ac2b0bef8c659b9f = 0;
  kiosk disablescriptablepartplayeruse("br_plunder_box_stronghold", player);

  if(!level.var_4a5de2a2eae8e2b0) {
    kiosk setscriptablepartstate("br_plunder_box_stronghold", "visible_blank");
  }

  br_analytics::function_652e081ac81413f2(kiosk.origin, player.team, player);
}

function function_8770c405ef97a9ad(cleanup) {
  kiosk = self;
  kiosk.players = [];
  kiosk.var_43355c6fab4683be = [];
  kiosk.visible = 0;
  kiosk.trackedteams = [];

  if(cleanup) {
    level.var_cf625460d2e608a6--;
    logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, kiosk.fortress) + ": Removing Fortress Kiosk for a new map total of " + level.var_cf625460d2e608a6 + ".");
    br_analytics::function_50a1cbe375b7af1e(kiosk.fortress.origin, level.var_cf625460d2e608a6);
    kiosk.fortress.crate = undefined;
    kiosk freescriptable();
  }
}

function function_45fce9b682d625bc(var_48646764f8a928fa, value, bitoffset, bitwidth, breset) {
  mask = (1 << bitwidth) - 1;
  var_4f8c437e3c881604 = (value &mask) << bitoffset;
  invertedmask = ~(mask << bitoffset);
  prevvalue = self getclientomnvar(var_48646764f8a928fa);

  if(breset) {
    self setclientomnvar(var_48646764f8a928fa, var_4f8c437e3c881604);
    return;
  } else if(!isDefined(prevvalue)) {
    prevvalue = invertedmask;
  }

  cleanedbase = prevvalue &invertedmask;

  if(!isDefined(var_4f8c437e3c881604)) {
    return;
  }

  repackedvalue = cleanedbase + var_4f8c437e3c881604;

  if(repackedvalue != prevvalue) {
    self setclientomnvar(var_48646764f8a928fa, repackedvalue);
  }
}

function function_7e5b23ca9029ba7f(fortress) {
  if(!isDefined(fortress.crate)) {
    return;
  }

  fortress.crate airdrop::overridecapturestring(&"mp_br_ingame/stronghold_ai_count");
  triggerobject = fortress.crate airdrop::gettriggerobject(fortress.crate.useobject);
  triggerobject makeusable();
  triggerobject sethintstringparams(fortress.var_852cf2e2a116519, fortress.elites.size);
  triggerobject sethintrequiresholding(1);
  triggerobject sethintinoperable(1);
  fortress.crate.triggerobject = triggerobject;
  thread function_631686e7be570605(fortress);
}

function function_631686e7be570605(fortress) {
  if(!isDefined(fortress.crate)) {
    return;
  }

  cratetriggerobject = fortress.crate.triggerobject;

  while(!fortress.cleared) {
    if(isDefined(cratetriggerobject) && cratetriggerobject isusable()) {
      cratetriggerobject sethintstringparams(fortress.elites.size - fortress.var_852cf2e2a116519, fortress.elites.size);
      cratetriggerobject sethintinoperable(1);
    }

    wait 0.5;
  }

  fortress.crate thread function_15c8242184a5f772();
  cratetriggerobject sethintinoperable(0);
  cratetriggerobject makeusable();
  leveldata = airdrop::getleveldata(fortress.crate.cratetype);
  fortress.crate airdrop::overridecapturestring(leveldata.capturestring);
}

function function_15c8242184a5f772() {
  level endon(#"game_ended");
  crate = self;
  crate.var_dfa79c3848dc781c = [];

  while(isDefined(crate)) {
    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      if(!player::isreallyalive(player) || player br_public::isplayeringulag()) {
        if(arraycontains(crate.var_dfa79c3848dc781c, player)) {
          crate.var_dfa79c3848dc781c = arrayremove(crate.var_dfa79c3848dc781c, player);
        }

        continue;
      }

      dist = distance2d(player.origin, crate.origin);

      if(dist <= level.var_7476c027a98c2f1f && !arraycontains(crate.var_dfa79c3848dc781c, player)) {
        crate hudoutlineenableforclient(player, "outlinefill_nodepth_cyan");
        crate.var_dfa79c3848dc781c[crate.var_dfa79c3848dc781c.size] = player;
        continue;
      }

      if(dist > level.var_7476c027a98c2f1f && arraycontains(crate.var_dfa79c3848dc781c, player)) {
        crate hudoutlinedisableforclient(player);
        crate.var_dfa79c3848dc781c = arrayremove(crate.var_dfa79c3848dc781c, player);
      }
    }

    wait 0.5;
  }
}

function brstronghold_spawnfunction() {
  level endon(#"game_ended");

  if(!isDefined(level.var_df22daa69acc2d5)) {
    return;
  }

  if(getdvarint(@ "activewarzone_enabled", 0)) {
    thread br_activewarzone::function_1f89f41b19597c4();
  } else {
    logstring("Active Warzone Disabled - Not Spawning");
  }

  if(function_15f893a51b7d6d7c()) {
    thread function_16e646464941a746();
  }

  logstring("BR STRONGHOLD: " + level.var_df22daa69acc2d5.chosenfortresses.size + " total chosen fortresses.");
  level.var_6b73689306db064 = [];
  level.var_df22daa69acc2d5.var_2605c4a80c1ae66 = [];

  foreach(fortress in level.var_df22daa69acc2d5.chosenfortresses) {
    fortress.script_poi = poi::poi_findpoioriginisin(fortress.origin);
    fortress function_400de6666be1bcb();
    fortress thread brstronghold_lockdown(1);
    waitframe();
  }

  timestart = gettime();

  while(isDefined(level.var_6b73689306db064.size) && level.var_6b73689306db064.size > 0) {
    wait 0.1;
    currenttime = gettime();
    timewaiting = currenttime - timestart;

    if(timewaiting >= 10000) {
      logstring("BR STRONGHOLD: " + level.var_df22daa69acc2d5.chosenfortresses.size + " lockdown timeout as single fortress or bad arr procs blocked beyond maxtime: " + 10000 + "(ms).");
      break;
    }
  }

  foreach(var_4302df3c6a0050ae in level.var_df22daa69acc2d5.var_2605c4a80c1ae66) {
    level.var_df22daa69acc2d5.chosenfortresses = arrayremove(level.var_df22daa69acc2d5.chosenfortresses, var_4302df3c6a0050ae);
  }

  thread br_contract_manager::function_4fc77f3ec3e6e634();

  if(level.var_372917288315121c) {
    level activity_manager::function_40cd457dbeb09b94();
  }

  spawnarray = level.var_df22daa69acc2d5.chosenfortresses;
  var_91a4a8fb94dc37e7 = isDefined(level.var_dc1822b9f253703a) || isDefined(level.var_3333b48fc74218b1);

  if(var_91a4a8fb94dc37e7) {
    spawnarray = utility::array_randomize(spawnarray);
  }

  foreach(fortress in spawnarray) {
    if(!function_15f893a51b7d6d7c()) {
      fortress thread function_46fb5c42be509d98();
    }

    if(function_15f893a51b7d6d7c()) {
      thread function_6253db9191f5fff3(fortress);
      continue;
    }

    thread brstronghold_spawn(fortress);
  }

  thread function_d437ce691d9702d3();

  if(!function_15f893a51b7d6d7c()) {
    if(level.var_eb651c12337dfa66 >= 30 || level.var_8ceb24f15d6b1fbc == 1) {
      br_publicevents::showsplashtoall("stronghold_active_normal");
    }
  }

  thread function_978e358b2723c9e6();
  game_utility::function_48cf7b776b9642d3();
}

function function_15f893a51b7d6d7c() {
  if(level.var_c539b46c14049306) {
    return 1;
  }

  var_1198cd5cbff70396 = level.var_8ceb24f15d6b1fbc && isDefined(level.var_eb651c12337dfa66);
  circledelay = istrue(level.var_8c0b4fc81a140c5f);
  alivecountdelay = level.var_5c590d03a8075004 && br::getalivecount(1) > level.var_ccfce1136eeb2988;
  shoulddelay = var_1198cd5cbff70396 || circledelay || alivecountdelay;
  return shoulddelay;
}

function brstronghold_isactive() {
  return !function_15f893a51b7d6d7c() || level.var_fc0f8b175a2221f7;
}

function function_6de63d8dc192783d(usesplash = 1) {
  level.var_fc0f8b175a2221f7 = 1;
  level notify(#"hash_b9d03524089b1656");

  if(level.var_eb651c12337dfa66 >= 30 || level.var_8ceb24f15d6b1fbc == 1) {
    if(!level.var_4b457165bcd7401b && usesplash) {
      br_publicevents::showsplashtoall("stronghold_active_normal");
      br_public::brleaderdialog("strongholds_active", undefined, undefined, undefined, 1);
    }
  }
}

function function_16e646464941a746() {
  level endon(#"hash_f799bcfcf6982521");

  if(isDefined(level.br_pe_data[%"stronghold"]) && level.br_pe_data[%"stronghold"].weight > 0) {
    level waittill(#"hash_beb440716948e1b5");

    if(level.var_e9d6b5d6fc8c12f0[%"stronghold"] > 0) {
      function_6de63d8dc192783d();
      return;
    }

    function_6de63d8dc192783d(0);
    return;
  }

  if(level.var_c539b46c14049306) {
    wait 8;
    waitframe();
    function_6de63d8dc192783d();
    return;
  }

  if(level.var_8c0b4fc81a140c5f && !level.br_circle_disabled) {
    level waittill(#"br_circle_set");

    while(level.br_circle.circleindex < level.var_c0e677eb6211256b) {
      level waittill(#"br_circle_set");
    }
  } else {
    var_1198cd5cbff70396 = level.var_8ceb24f15d6b1fbc && isDefined(level.var_eb651c12337dfa66);

    if(var_1198cd5cbff70396) {
      level waittill(#"br_c130_in_bounds");
      wait level.var_eb651c12337dfa66;
    }
  }

  if(level.var_5c590d03a8075004) {
    while(br::getalivecount(1) > level.var_ccfce1136eeb2988) {
      wait 3;
    }
  }

  waitframe();
  usesplash = level.var_dc1822b9f253703a > 0;
  function_6de63d8dc192783d(usesplash);
}

function function_978e358b2723c9e6() {
  if(function_15f893a51b7d6d7c()) {
    level waittill(#"hash_b9d03524089b1656");
  }

  tabletsshown = 0;

  foreach(tablet in level.contractmanager.hiddentablets) {
    if(tablet.strongholdcontract) {
      tablet br_contract_manager::tabletshow();
      tabletsshown++;

      if(tabletsshown >= 40) {
        return;
      }
    }
  }
}

function function_6253db9191f5fff3(fortress) {
  fortress.unspawned = 1;
  level waittill(#"hash_b9d03524089b1656");
  wait 0.3;
  brstronghold_spawn(fortress);
}

function brstronghold_spawn(fortress, blacksitespawn, teamplayers) {
  fortress.unspawned = 1;
  var_b21a1faf885950f3 = !level.br_circle_disabled && level.var_ff1acb894c45b156 && !br_circle_util::ispointindangercircle(fortress.origin);
  var_369dc6933ee2966f = level.var_a65fa3d1aea8bb87 && blacksitespawn;
  invalidspawn = !fortress function_f505a44785c5935();
  dangerspawn = !var_369dc6933ee2966f && !level.var_b10fd3201e9c8bef && !br_circle_util::ispointindangercircle(fortress.origin) || var_b21a1faf885950f3;

  if(invalidspawn || dangerspawn) {
    if(!isDefined(level.var_df22daa69acc2d5.var_f4745f0757974212)) {
      level.var_df22daa69acc2d5.var_f4745f0757974212 = 1;
    } else {
      level.var_df22daa69acc2d5.var_f4745f0757974212++;
    }

    if(!fortress.var_ff6b362c0e1742ae) {
      rejectedfortress = function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress);

      if(isDefined(rejectedfortress)) {
        logstring("BR STRONGHOLD " + rejectedfortress + ": Fortress rejected for a total of " + level.var_df22daa69acc2d5.var_f4745f0757974212 + ".");
      } else {
        logstring("BR STRONGHOLD Unknown(Not found in chosen list)" + ": Fortress rejected for a total of " + level.var_df22daa69acc2d5.var_f4745f0757974212 + ".");
      }
    }

    br_analytics::function_8388da16c0a648f3(fortress.origin, level.var_df22daa69acc2d5.var_f4745f0757974212);
    fortress function_81f21fd88dd003a0(blacksitespawn);
    return 0;
  }

  if(fortress.isblacksite && !blacksitespawn) {
    if(!isDefined(level.var_df22daa69acc2d5.blacksites)) {
      level.var_df22daa69acc2d5.blacksites = [];
    }

    if(!arraycontains(level.var_df22daa69acc2d5.blacksites, fortress)) {
      level.var_df22daa69acc2d5.blacksites[level.var_df22daa69acc2d5.blacksites.size] = fortress;
      return;
    } else {
      return;
    }
  }

  if(fortress.isblacksite && blacksitespawn) {
    if(!isDefined(level.var_df22daa69acc2d5.var_8efca00e8fde6123)) {
      level.var_df22daa69acc2d5.var_8efca00e8fde6123 = 1;
    } else {
      level.var_df22daa69acc2d5.var_8efca00e8fde6123++;
    }

    logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress) + ": Spawning Blacksite Fortress for a total of " + level.var_df22daa69acc2d5.var_8efca00e8fde6123 + ".");
    br_analytics::function_7921776b3ede8652(fortress.origin, level.var_df22daa69acc2d5.var_8efca00e8fde6123);
  } else {
    if(!isDefined(level.var_df22daa69acc2d5.var_214099efcacfd5b)) {
      level.var_df22daa69acc2d5.var_214099efcacfd5b = 0;
    }

    if(level.var_df22daa69acc2d5.var_214099efcacfd5b < level.var_dc1822b9f253703a && !level.var_4b457165bcd7401b) {
      level.var_df22daa69acc2d5.var_214099efcacfd5b++;
      fortress.infiltrated = 1;
      logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress) + ": Spawning Normal Fortress for a total of " + level.var_df22daa69acc2d5.var_214099efcacfd5b + ".");
      br_analytics::function_260394e330e2b430(fortress.origin, level.var_df22daa69acc2d5.var_214099efcacfd5b);
    } else {
      if(!isDefined(level.var_df22daa69acc2d5.var_f4745f0757974212)) {
        level.var_df22daa69acc2d5.var_f4745f0757974212 = 1;
      } else {
        level.var_df22daa69acc2d5.var_f4745f0757974212++;
      }

      var_f8044e828e6d52e0 = function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress);
      fortress function_81f21fd88dd003a0(blacksitespawn);
      logstring("BR STRONGHOLD " + var_f8044e828e6d52e0 + ": Max spawend - Fortress rejected for a total of " + level.var_df22daa69acc2d5.var_f4745f0757974212 + ".");
      return 0;
    }
  }

  fortress function_b6b85f90f7c4e44c(teamplayers);
  return 1;
}

function function_b6b85f90f7c4e44c(teamplayers) {
  fortress = self;
  fortress.unspawned = undefined;
  ai_fortress::function_79d9eca9e180767a(fortress, teamplayers);
  ai_fortress::function_6afabfde369e039c(fortress, 0);
  function_f1b72d840e910aa0(fortress);
  brstronghold_spawnagents(fortress);
  function_7438154839bbbe49(0, fortress);

  if(level.var_840fa6c6bd307481) {
    if(level.var_fc865cc3ae280efc) {
      thread function_7549c1d8cbd0d1ad(fortress, "high");
    } else {
      thread function_964c99021a08b9ad(fortress, "high");
    }
  }

  if(level.var_eaaa1841476cce9c) {
    fortress thread function_feee18affe01fadd();
  }

  if(level.var_b2fa73a98d40e877) {
    fortress thread function_585d852903174770();
  }

  if(!level.br_circle_disabled) {
    fortress thread function_adaf9e3b1bea6aa3();
    fortress thread function_d86732b437f6cb83();
  }
}

function function_bd0bf99e483eee4e(fortress, origin = (0, 0, 0), angles = (0, 0, 0)) {
  var_ef091d37dff54373 = "br_loot_cache_stronghold";

  if(fortress.isblacksite) {
    var_ef091d37dff54373 = "br_loot_cache_blacksite";
  }

  cache = spawnscriptable(var_ef091d37dff54373, origin, angles);
  cache.fortress = fortress;

  if(cache getscriptableparthasstate("body", "closed_usable")) {
    cache setscriptablepartstate("body", "closed_usable");
  }

  return cache;
}

function function_819ce16fe9df507a(fortress) {
  cachepoints = getunusedlootcachepoints(fortress.origin, 7000, 0, 1);

  if(cachepoints.size == 0) {
    return;
  }

  cachepoint = undefined;

  while(cachepoints.size > 0) {
    cachepoint = utility::array_random(cachepoints);
    arrayremove(cachepoints, cachepoint);

    if(ai_fortress::function_b503355797d23e54(cachepoint.origin, fortress)) {
      break;
    }
  }

  if(!isDefined(cachepoint)) {
    return;
  }

  disablelootspawnpoint(cachepoint.index);
  return function_bd0bf99e483eee4e(fortress, cachepoint.origin, cachepoint.angles);
}

function function_ab4e2f27a84d719(fortress, lootcache) {
  if(isDefined(lootcache)) {
    fortress.var_1c4900e7e922180d = arrayremove(fortress.var_1c4900e7e922180d, lootcache);
  }

  if(game_utility::getgametype() != "plunder") {
    return;
  }

  if(fortress.var_1c4900e7e922180d.size <= 0) {
    fortress ai_fortress::function_d744396943e61a4d();
    fortress.objectiveiconid = undefined;
  }
}

function function_d437ce691d9702d3(var_bb260ef83821d2db) {
  level endon(#"game_ended");

  while(true) {
    checktime = undefined;

    foreach(fortress in level.var_df22daa69acc2d5.chosenfortresses) {
      tier = fortress function_999adf66330f4aa8();

      if(fortress.unspawned && tier != "black") {
        checktime = 1;
        break;
      }
    }

    if(isDefined(checktime)) {
      wait checktime;
      continue;
    }

    break;
  }

  function_4eae41e107505dfb();
}

function function_4eae41e107505dfb() {
  var_3f126f53aca783e5 = getlootscriptablearray("br_loot_cache_stronghold");
  var_eb6ec17d4056a713 = getlootscriptablearray("br_loot_cache_blacksite");
  var_787ee891d55bd848 = arraycombine(var_3f126f53aca783e5, var_eb6ec17d4056a713);

  foreach(cache in var_787ee891d55bd848) {
    var_f883fb8fc16328e4 = undefined;

    if(level.var_2d1b263dfec926be > 0) {
      fortressessorted = ai_fortress::function_2ca05298e27ede3a(cache.origin);
      maxchecks = int(min(level.var_2d1b263dfec926be, fortressessorted.size));
      var_f8044e828e6d52e0 = 0;

      while(var_f8044e828e6d52e0 < maxchecks) {
        fortress = fortressessorted[var_f8044e828e6d52e0];

        if(isDefined(fortress) && ai_fortress::function_b503355797d23e54(cache.origin, fortress)) {
          var_f883fb8fc16328e4 = fortress;
          break;
        }

        var_f8044e828e6d52e0 += 1;
      }
    }

    if(!isDefined(var_f883fb8fc16328e4)) {
      var_f883fb8fc16328e4 = ai_fortress::function_997810f29cc3f923(cache.origin);
    }

    cache.fortress = var_f883fb8fc16328e4;

    if(var_f883fb8fc16328e4 function_153fcb93eebbea13()) {
      if(!isDefined(var_f883fb8fc16328e4.var_1b06fd68f7e62787)) {
        var_f883fb8fc16328e4.var_1b06fd68f7e62787 = [];
      }

      var_f883fb8fc16328e4.var_1b06fd68f7e62787[var_f883fb8fc16328e4.var_1b06fd68f7e62787.size] = cache;
      continue;
    }

    if(!var_f883fb8fc16328e4.isblacksite && !level.var_d401ee6620dc17e3) {
      cache setscriptablepartstate("body", "hidden");
      continue;
    }

    if(!isDefined(var_f883fb8fc16328e4.var_1c4900e7e922180d)) {
      var_f883fb8fc16328e4.var_1c4900e7e922180d = [];
    }

    var_f883fb8fc16328e4.var_1c4900e7e922180d[var_f883fb8fc16328e4.var_1c4900e7e922180d.size] = cache;
  }
}

function function_81f21fd88dd003a0(blacksitespawn) {
  fortress = self;

  if(!level.var_31f0310ed28810ed || !isDefined(fortress)) {
    return;
  }

  if(blacksitespawn) {
    return;
  }

  level.var_df22daa69acc2d5.chosenfortresses = arrayremove(level.var_df22daa69acc2d5.chosenfortresses, fortress);
  level.var_df22daa69acc2d5.var_2605c4a80c1ae66 = arraycombineunique(level.var_df22daa69acc2d5.var_2605c4a80c1ae66, [fortress]);
  function_f1b72d840e910aa0(fortress, &function_ef92ed46cb9a7911, 0, 1);

  if(level.var_d3a332406b780208) {
    if(!isDefined(level.var_df22daa69acc2d5.var_aac550297c730bb6)) {
      level.var_df22daa69acc2d5.var_aac550297c730bb6 = 0;
    }

    if(level.var_df22daa69acc2d5.var_aac550297c730bb6 < level.var_b37bb69a03c64f10) {
      fortress function_5328efdbad07452c();
    }
  }
}

function function_5328efdbad07452c() {
  fortress = self;
  fortress.abandoned = 1;
  level.var_df22daa69acc2d5.var_aac550297c730bb6++;
  fortress.var_a899109e8e92a421 = "stronghold_low";

  if(!getdvarint(@ "hash_ef50fad6149001b6", 0) && isDefined(fortress.stronghold_fx)) {
    fortress.stronghold_fx setscriptablepartstate("name_fx", fortress.var_a899109e8e92a421, 0);
  }

  ai_fortress::function_79d9eca9e180767a(fortress);
  function_71f32d9d99bb2f0c(fortress, 1);
}

function function_153fcb93eebbea13() {
  fortress = self;
  return istrue(fortress.abandoned);
}

function function_a8ecc253ad92b4e0(fortress, lootcache) {
  if(isDefined(lootcache)) {
    fortress.var_1b06fd68f7e62787 = arrayremove(fortress.var_1b06fd68f7e62787, lootcache);
  }

  if(!level.var_aeee3cfc037a5a1d) {
    return;
  }

  if(fortress.var_1b06fd68f7e62787.size <= 0) {
    function_71f32d9d99bb2f0c(fortress, 0);
  }
}

function function_71f32d9d99bb2f0c(fortress, active) {
  if(active) {
    objidpoolmanager::function_6dfdf7da8037a1ee(fortress.var_3fe94b69c43ce3d5);
    return;
  }

  objidpoolmanager::function_eb808b97701a4793(fortress.var_3fe94b69c43ce3d5);
}

function function_1176dcc7d10dbb04(fortress, active) {
  if(fortress function_153fcb93eebbea13()) {
    function_71f32d9d99bb2f0c(fortress, active);
    return;
  }

  if(!isDefined(fortress.objectiveiconid)) {
    ai_fortress::function_79d9eca9e180767a(fortress);
    return;
  }

  ai_fortress::function_6afabfde369e039c(fortress, active);
}

function function_e0fc600c4a7ef0ec(dropstruct, teamplayers, originalteam, var_ab3db0431a0d3160, dropinfo) {
  player = self;

  if(!isDefined(level.var_df22daa69acc2d5.blacksites) || isDefined(level.var_df22daa69acc2d5.blacksites) && level.var_df22daa69acc2d5.blacksites.size < 0) {
    return;
  }

  spawned = 0;
  blacksite = undefined;

  if(isDefined(level.var_3333b48fc74218b1) && !isDefined(level.var_df22daa69acc2d5.var_30cc7babcbb0ca1a)) {
    level.var_df22daa69acc2d5.var_30cc7babcbb0ca1a = [];
  }

  while(!spawned) {
    if(isDefined(level.var_3333b48fc74218b1) && isDefined(level.var_df22daa69acc2d5.var_30cc7babcbb0ca1a)) {
      if(level.var_df22daa69acc2d5.var_30cc7babcbb0ca1a.size >= level.var_3333b48fc74218b1) {
        spawned = 1;
        blacksite = utility::array_random(level.var_df22daa69acc2d5.var_30cc7babcbb0ca1a);
        logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, blacksite) + ": Claiming Blacksite Fortress for spawn AGAIN, " + level.var_df22daa69acc2d5.blacksites.size + " black sites remaining.");
        br_analytics::function_7921776b3ede8652(blacksite.origin, level.var_df22daa69acc2d5.blacksites.size);
        continue;
      }
    }

    if(isDefined(level.br_circle) && level.var_a65fa3d1aea8bb87) {
      bestvalue = undefined;
      currentvalue = undefined;
      var_dd1895584a885aab = undefined;

      if(isDefined(level.br_circle.br_finalcircleoverride)) {
        var_dd1895584a885aab = level.br_circle.br_finalcircleoverride;
      } else {
        finalcircleindex = level.br_level.br_circlecenters.size - 1;
        var_4b53104f994e6c22 = br_circle::function_9448d46c0e4395c1();

        if(isDefined(var_4b53104f994e6c22)) {
          finalcircleindex = var_4b53104f994e6c22;
        }

        var_dd1895584a885aab = level.br_level.br_circlecenters[finalcircleindex];
      }

      foreach(site in level.var_df22daa69acc2d5.blacksites) {
        if(level.var_557e63636ff21c5d) {
          currentvalue = br_circle::getmintimetillpointindangercircle(site.origin);

          if(isDefined(bestvalue) && isDefined(currentvalue) && bestvalue > currentvalue) {
            continue;
          }
        } else {
          currentvalue = distance2d(var_dd1895584a885aab, site.origin);

          if(isDefined(bestvalue) && isDefined(currentvalue) && bestvalue < currentvalue) {
            continue;
          }
        }

        bestvalue = currentvalue;
        blacksite = site;
      }
    } else {
      blacksite = utility::array_random(level.var_df22daa69acc2d5.blacksites);
    }

    if(!isDefined(blacksite)) {
      return;
    }

    level.var_df22daa69acc2d5.blacksites = arrayremove(level.var_df22daa69acc2d5.blacksites, blacksite);
    logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, blacksite) + ": Claiming Blacksite Fortress for spawn " + level.var_df22daa69acc2d5.blacksites.size + " black sites remaining.");
    br_analytics::function_7921776b3ede8652(blacksite.origin, level.var_df22daa69acc2d5.blacksites.size);
    spawned = brstronghold_spawn(blacksite, 1, teamplayers);
  }

  if(isDefined(blacksite)) {
    level.var_df22daa69acc2d5.var_30cc7babcbb0ca1a[level.var_df22daa69acc2d5.var_30cc7babcbb0ca1a.size] = blacksite;
    return player function_30128ad2ab80b07d(dropstruct, blacksite, undefined, originalteam, var_ab3db0431a0d3160, dropinfo);
  }
}

function function_585e02e41b6f11c(fortress, revealall, teamplayers, originalteam, currentteam) {
  if(revealall) {
    if(isDefined(fortress.objectiveiconid)) {
      foreach(player in level.players) {
        notcurrentteam = isDefined(player.team) && isDefined(currentteam) && player.team != currentteam;

        if(player::isreallyalive(player) && !player br_public::isplayeringulag() && notcurrentteam) {
          player hud_message::showsplash("stronghold_active_blacksite_enemy");
        }

        arraycombineunique(player.var_38ecfc2e6520d344, [fortress]);
      }

      br_contract_manager::showquestobjicontoall(fortress.objectiveiconid);
    }

    return;
  }

  if(fortress.captured) {
    return;
  }

  if(isDefined(originalteam) && isDefined(currentteam) && originalteam != currentteam) {
    originalteamplayers = player::getteamarray(originalteam, 0);

    foreach(teamplayer in originalteamplayers) {
      teamplayer setclientomnvar("ui_br_stronghold_mission", 35);
    }
  }

  foreach(teamplayer in teamplayers) {
    function_ac70b975664ce3d0(fortress, teamplayer, 1);
    thread br_public::brleaderdialogplayer("blacksite_reveal", teamplayer, undefined, undefined, 2);
  }

  objective_showtoplayersinmask(fortress.objectiveiconid);
}

function private function_ac70b975664ce3d0(fortress, player, shouldshowsplash) {
  if(isDefined(player.var_38ecfc2e6520d344) && arraycontains(player.var_38ecfc2e6520d344, fortress)) {
    return;
  }

  if(shouldshowsplash && player::isreallyalive(player) && !player br_public::isplayeringulag()) {
    var_aed9394be30996a7 = "stronghold_active_blacksite";

    if(isDefined(level.var_810882c1766858b7)) {
      var_aed9394be30996a7 = level.var_810882c1766858b7;
    }

    player hud_message::showsplash(var_aed9394be30996a7);
  }

  ai_fortress::function_c723a1684d8f42e(fortress, player);
  player calloutmarkerping::function_5d7b7302e94b97c2(fortress.objectiveiconid);
  player function_e1d2a4560d6fbbd7(fortress);

  if(!isDefined(player.var_38ecfc2e6520d344)) {
    player.var_38ecfc2e6520d344 = [];
  }

  player.var_38ecfc2e6520d344[player.var_38ecfc2e6520d344.size] = fortress;
}

function function_e1d2a4560d6fbbd7(blacksite) {
  player = self;
  omnvarstate = player getclientomnvar("ui_br_stronghold_mission");
  isonmission = isDefined(blacksite.missiontrigger.touchents) && arraycontains(blacksite.missiontrigger.touchents, player);

  if(!isDefined(blacksite.var_861420630ba9b002)) {
    blacksite.var_861420630ba9b002 = [];
  }

  blacksite.var_861420630ba9b002 = arraycombineunique(blacksite.var_861420630ba9b002, [player.team]);

  if(isDefined(omnvarstate)) {
    isprevstate = omnvarstate == 17;
    isnextstate = omnvarstate == 20;
  } else {
    player setclientomnvar("ui_br_stronghold_mission", 19);
    return;
  }

  if(!isonmission && isDefined(omnvarstate) && !isprevstate && !isnextstate) {
    player setclientomnvar("ui_br_stronghold_mission", 19);
  }
}

function function_7549c1d8cbd0d1ad(fortress, priorityoverride) {
  level endon(#"game_ended");

  if(level.var_282f5cc95a99cc60) {
    thread function_964c99021a08b9ad(fortress);
  }

  while(isDefined(fortress)) {
    if(level.var_7a54a4a010519c25 && fortress.infiltrated && !fortress.var_ea08280a3685fc19) {
      thread function_bfa72076355a7c05(fortress, "high", level.var_9bc89fe66ac04d76, 0);
      fortress.var_ea08280a3685fc19 = 1;

      if(level.var_4c7105fd3b201936) {}
    }

    if(level.var_555122d85610c219 && fortress.captured && !fortress.var_aa21f6bd22b2a8f7) {
      thread function_bfa72076355a7c05(fortress, "high", level.var_a3866efbc885d52, 0);
      fortress.var_aa21f6bd22b2a8f7 = 1;

      if(level.var_4c7105fd3b201936) {}
    }

    wait level.var_ebea5595de93aa2f;
  }
}

function function_964c99021a08b9ad(fortress, priorityoverride, var_76ecab2b6ef9cb88, var_5ff00156d140798c) {
  level endon(#"game_ended");

  if(!isDefined(fortress.missiontrigger)) {
    return;
  }

  if(!isDefined(priorityoverride)) {
    priorityoverride = "high";
  }

  numtospawn = 0;
  var_7ebaee7d9f3ceda9 = 1;

  if(!var_5ff00156d140798c) {
    var_7ebaee7d9f3ceda9 = level.var_af1a7ffabdbe42a9;
  }

  if(isDefined(var_76ecab2b6ef9cb88)) {
    numtospawn = fortress.tieroverride * var_76ecab2b6ef9cb88 * var_7ebaee7d9f3ceda9;
  } else {
    numtospawn = fortress.tieroverride * level.var_b124e8063690ab0d * var_7ebaee7d9f3ceda9;
  }

  agentpackage = ai_reinforcements::function_c6a741f41aaede19(numtospawn, level.spawnset["guard"], 2);
  agentpackage.reinforcementtype = "Helicopter";
  br_analytics::function_5165f197e4a55ae4(fortress.origin, int(numtospawn));
  infildestination = fortress.missiontrigger.origin;

  if(isDefined(fortress.crate)) {
    infildestination = fortress.crate.origin;
  }

  br_analytics::function_5165f197e4a55ae4(fortress.origin, int(numtospawn));
  ai_reinforcements::reinforce_requestreinforcements(numtospawn, infildestination, priorityoverride, fortress.uniquename, "fortressDoorOpened", undefined, undefined, 1, fortress.poiname, undefined, fortress.missiontrigger.radius / 2, fortress.missiontrigger.radius / 4, agentpackage);
  logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress) + ": Spawning reinforcements.");
}

function function_bfa72076355a7c05(fortress, priorityoverride, var_76ecab2b6ef9cb88, var_bbbadc252f17d7eb, var_5ff00156d140798c) {
  level endon(#"game_ended");

  if(isDefined(fortress.proximitytrigger) && !fortress.proximitytrigger.reinforce) {
    return;
  }

  skipspawn = 0;

  if(fortress.var_b33fc44a0383dbe9 || var_bbbadc252f17d7eb) {
    fortress.var_b33fc44a0383dbe9 = 0;
    fortress.var_da2ab3f1816089fd = 0;
    skipspawn = 1;
    thread function_964c99021a08b9ad(fortress, priorityoverride, var_76ecab2b6ef9cb88, var_5ff00156d140798c);
  }

  if(isDefined(fortress.var_da2ab3f1816089fd) && fortress.var_da2ab3f1816089fd > 0) {
    return;
  }

  if(!isDefined(fortress.var_da2ab3f1816089fd)) {
    fortress.var_da2ab3f1816089fd = 0;
    thread function_964c99021a08b9ad(fortress, priorityoverride, var_76ecab2b6ef9cb88, var_5ff00156d140798c);
    skipspawn = 1;
  }

  while(isDefined(fortress)) {
    if(fortress.var_da2ab3f1816089fd < level.var_9d3b74f7cc5e5398) {
      fortress.var_da2ab3f1816089fd += level.var_ebea5595de93aa2f;
      wait level.var_ebea5595de93aa2f;
      continue;
    }

    if(!skipspawn) {
      fortress.var_da2ab3f1816089fd = 0;
      thread function_964c99021a08b9ad(fortress, priorityoverride, var_76ecab2b6ef9cb88, var_5ff00156d140798c);
    } else {
      fortress.var_b33fc44a0383dbe9 = 1;
    }

    break;
  }
}

function function_f1b72d840e910aa0(fortress, var_48aa31f0038f1538, blacksiteoverride, unspawned) {
  if(!fortress.isblacksite || fortress.isblacksite && blacksiteoverride) {
    if(isDefined(fortress.lockeddoors)) {
      foreach(door in fortress.lockeddoors) {
        function_292070e1322554e5(door, var_48aa31f0038f1538);
      }

      if(!unspawned) {
        logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress) + " :ALL " + fortress.lockeddoors.size + " lockedDoors of Blacksite Unlocked.");
        br_analytics::function_bedff60ccc7001ef(fortress.origin, fortress.lockeddoors.size);
      }
    }
  }

  if(isDefined(fortress.lockeddoors_interior)) {
    foreach(door in fortress.lockeddoors_interior) {
      function_292070e1322554e5(door, var_48aa31f0038f1538);
    }

    if(!unspawned) {
      logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress) + " :ALL " + fortress.lockeddoors_interior.size + " lockedDoors_interior of fortress Unlocked.");
      br_analytics::function_66135999ffc34351(fortress.origin, fortress.lockeddoors_interior.size);
    }
  }
}

function function_292070e1322554e5(door, var_48aa31f0038f1538) {
  locksandkeys::function_b26544f8905e3a11(door);

  if(isDefined(door.connecteddoor)) {
    door.connecteddoor scriptabledoorfreeze(0);
  }

  if(isDefined(var_48aa31f0038f1538)) {
    door thread[[var_48aa31f0038f1538]](door, undefined);
    return;
  }

  if(isDefined(door.var_de79f5d2971427a8)) {
    door thread[[door.var_de79f5d2971427a8]](door, undefined);
  }
}

function brstronghold_lockdown(var_9a9401ee2f5ca999) {
  level endon(#"game_ended");
  fortress = self;
  fortress endon(#"hash_43a600b044a951e3");
  fortress.var_9a9401ee2f5ca999 = var_9a9401ee2f5ca999 && level.var_334b5114c577d93a;
  activatetraps = level.var_b4886bd43ebfaafd;
  keynameoverride = undefined;

  if(fortress.isblacksite) {
    keynameoverride = "blacksite";
  } else {
    keynameoverride = "br_fortress";
  }

  foreach(door in fortress.lockeddoors) {
    timestart = gettime();

    while(!door scriptabledoorisclosed()) {
      level.var_6b73689306db064[level.var_6b73689306db064.size] = fortress;
      wait 0.1;
      currenttime = gettime();
      timewaiting = currenttime - timestart;

      if(timewaiting >= 8000) {
        level.var_6b73689306db064 = arrayremove(level.var_6b73689306db064, fortress);
        level.var_df22daa69acc2d5.var_2605c4a80c1ae66[level.var_df22daa69acc2d5.var_2605c4a80c1ae66.size] = fortress;
        logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress) + ": Stronghold could not close open door in time - not activated.");
        return;
      }
    }

    if(arraycontains(level.var_6b73689306db064, fortress)) {
      level.var_6b73689306db064 = arrayremove(level.var_6b73689306db064, fortress);
    }
  }

  ai_fortress::function_a40880395f853edc(fortress, fortress.var_9a9401ee2f5ca999, 1, 0, 0, keynameoverride, &function_7b7115bcf46052a0, &brstronghold_spawnagents, activatetraps, undefined, 1);

  if(fortress.var_9a9401ee2f5ca999) {
    ai_fortress::function_216b657de5c2cf33();
    return;
  }

  fortress.unlocked = 1;
}

function brstronghold_spawnagents(fortress) {
  if(!level.var_f09c09edd65b39cb && !fortress.isblacksite) {
    return;
  }

  if(fortress.isblacksite) {
    fortress.var_b5569bbb33636dab = arraycombine(fortress.guardnodes, fortress.elites, fortress.boss);
  }

  var_e439edaf955bdf1 = level.var_f1b30633850f63b5 && fortress.shouldspawnboss;

  if(level.var_d8e5613a2c11dcfa && var_e439edaf955bdf1) {
    bosscount = 1;

    if(level.var_894d55edd05ef043) {
      bosscount = level.var_894d55edd05ef043;
    }

    for(spawned = 0; spawned < bosscount; spawned++) {
      thread function_53010dffa616bc38(fortress);
    }
  }

  if(fortress.elites.size > 0) {
    numtospawn = fortress.elites.size * fortress.tieroverride / 1 * level.var_af1a7ffabdbe42a9;

    while(fortress.elites.size > numtospawn) {
      nodetoremove = fortress.elites[randomint(fortress.elites.size)];
      fortress.elites = arrayremove(fortress.elites, nodetoremove);
    }
  } else if(fortress.guardnodes.size > 0) {
    numtospawn = fortress.guardnodes.size * fortress.tieroverride / 1 * level.var_af1a7ffabdbe42a9;

    while(fortress.guardnodes.size > numtospawn) {
      nodetoremove = fortress.guardnodes[randomint(fortress.guardnodes.size)];
      fortress.guardnodes = arrayremove(fortress.guardnodes, nodetoremove);
    }
  }

  if(isDefined(fortress.tieroverride) && (fortress.tieroverride == 1 || fortress.tieroverride == 1) && !level.var_95ef8aca9092c9ee) {
    fortress.elites = arraycombine(fortress.elites, fortress.guardnodes);
    fortress.guardnodes = [];

    if(isarray(fortress.patrolpaths)) {
      for(i = 0; i < fortress.patrolpaths.size; i++) {
        if(isarray(fortress.patrolpaths[i].path)) {
          fortress.patrolpaths[i].path[0].agent_type = "elite";
        }
      }
    }
  } else if(fortress.isblacksite && level.var_95ef8aca9092c9ee) {
    fortress.elites = [];
    fortress.guardnodes = arraycombine(fortress.elites, fortress.guardnodes);

    if(isarray(fortress.patrolpaths)) {
      for(i = 0; i < fortress.patrolpaths.size; i++) {
        if(isarray(fortress.patrolpaths[i].path)) {
          if(i % 2 == 0) {
            fortress.patrolpaths[i].path[0].agent_type = "tier1";
            continue;
          }

          fortress.patrolpaths[i].path[0].agent_type = "tier2";
        }
      }
    }
  }

  ai_fortress::fortress_spawnagents(fortress, undefined);
}

function function_53010dffa616bc38(fortress) {
  bossnode = undefined;
  fortress waittill(#"hash_5a37e7d305f6448a");

  if(fortress.elites.size > 0) {
    bossnode = fortress.elites[randomint(fortress.elites.size)];
    fortress.elites = arrayremove(fortress.elites, bossnode);
  } else if(fortress.guardnodes.size > 0) {
    bossnode = fortress.guardnodes[randomint(fortress.guardnodes.size)];
    fortress.guardnodes = arrayremove(fortress.guardnodes, bossnode);
  } else if(level.var_c14935de5eb9632a && isDefined(fortress.var_b5569bbb33636dab) && fortress.var_b5569bbb33636dab.size > 0) {
    bossnode = fortress.var_b5569bbb33636dab[randomint(fortress.var_b5569bbb33636dab.size)];
  }

  if(isDefined(bossnode)) {
    bossname = function_4a222f92535c1510();

    if(isDefined(bossname)) {
      bossnode.var_33269eb3509be063 = fortress;
      boss = br_bosses::spawnboss(bossname, bossnode);

      if(isDefined(boss)) {
        boss.shoulddropweapon = istrue(level.var_20e1127c1da8832b);
        logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress) + " :Boss " + bossname + " spawned.");
        br_analytics::branalytics_spawnboss(fortress.origin, bossname);
        boss.var_de04c2fb38eec74a = 1;
        boss.var_1db1f2ef9c7f9036 = 350;
        boss.var_aaf12cbad4692c1b = 150;
        boss.goalheight = 80;
        boss.allowlongdeath = 1;
        boss.maxhealth = int(level.var_82b487c6eeaa99b9 * level.var_b2613d846d7edd32);
        boss.health = int(level.var_82b487c6eeaa99b9 * level.var_b2613d846d7edd32);
        boss.maxarmorhealth = int(level.var_9eae17470d33fc2d * level.var_38f3d6c9dca9ace);
        boss.armorhealth = int(level.var_9eae17470d33fc2d * level.var_38f3d6c9dca9ace);
        boss.var_b4f0389b47375993 = int(level.var_63383f67bf1f6c49 * level.var_1148e08e2afb2c82);
        boss.helmethealth = int(level.var_63383f67bf1f6c49 * level.var_1148e08e2afb2c82);

        if(!isDefined(fortress.var_7122779b17a63699)) {
          fortress.var_7122779b17a63699 = [];
        }

        fortress.var_7122779b17a63699[fortress.var_7122779b17a63699.size] = boss;
        boss.fortress = fortress;

        if(bossname == "pyro") {
          boss.maxarmorhealth = 3000 * level.var_feb89cb3e63b72c7;
          boss.var_9bc84bec504dd782 = &namespace_3d78262d89dbe647::function_d1aff350047f9613;
        }
      }
    }
  }

  if(level.var_19d6d7c7f86572de) {
    level thread br_bosses::function_f69affa8cf63ac05(boss);
  }

  fortress.spawnedboss = 1;
  fortress notify(#"hash_2174523118b37d83");
}

function function_4a222f92535c1510() {
  if(getdvarint(@ "hash_c3ad6b4640ed1b6c", 0)) {
    return "zombie_santa";
  }

  if(randomfloat(1) <= level.var_a4df06915cd4fafc) {
    return "pyro";
  }

  return "mi8jugg";
}

function function_7b7115bcf46052a0(door, player) {
  if(isDefined(door.fortress) && !door.fortress.unlocked && !door.fortress.unspawned) {
    door.fortress.unlocked = 1;

    if(door.fortress.isblacksite) {
      if(!door.fortress.infiltrated) {
        door.fortress.infiltrated = 1;
        function_f1b72d840e910aa0(door.fortress, undefined, 1);
        function_585e02e41b6f11c(door.fortress, 1, undefined, undefined, player.team);
        logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, door.fortress) + ": First blacksite fortress door unlocked.");
        br_analytics::function_bcdbb0a74b3dd7cf(door.fortress.origin);
      }
    }

    wait randomfloatrange(1, 3);

    if(isDefined(player)) {
      audio_utility::function_1012cb0220d80268(player.origin, 128, "dmz_stronghold_unlock", player.team, undefined, "dmz_stronghold_unlock_classic");
    }

    subarea = door.fortress.subarea;

    if(isDefined(subarea.var_78bcabc0658b4d55)) {
      foreach(agent in subarea.var_78bcabc0658b4d55) {
        if(isagent(agent)) {
          agent.ignoreall = 0;
          continue;
        }

        if(isint(agent)) {
          agent_utils::function_50bb14a8f7b54037(agent, "fortressAgent_setIgnoreAgentPostSpawn", &ai_fortress::fortressagent_setignoreagentpostspawn);
        }
      }
    }
  }

  if(door.fortress.unspawned) {
    locksandkeys::function_52e797fa8b9c3016(door);

    if(isDefined(door.connecteddoor)) {
      locksandkeys::function_52e797fa8b9c3016(door.connecteddoor);
    }
  }
}

function function_ef92ed46cb9a7911(door, player) {
  if(isDefined(door.fortress) && !door.fortress.unlocked) {
    door.fortress.unlocked = 1;
  }
}

function function_feee18affe01fadd() {
  level endon(#"game_ended");
  fortress = self;
  crate = fortress.crate;

  if(!isDefined(crate)) {
    return;
  }

  crate endon(#"death");

  while(true) {
    crate waittill(#"brLoadoutCapture", player);

    if(!isPlayer(player) || !isalive(player)) {
      continue;
    }

    fortress childthread function_c8818e928cea5e4b();
  }
}

function function_c8818e928cea5e4b() {
  level endon(#"game_ended");
  fortress = self;

  if(!(isDefined(fortress.subarea) && isDefined(fortress.subarea.trigger))) {
    return;
  }

  trigger = fortress.subarea.trigger;
  trigger endon(#"death");
  level endon(#"game_ended");
  self notify(#"hash_f6d7722f0db2abb5");
  self endon(#"hash_f6d7722f0db2abb5");

  while(true) {
    playersgone = 1;

    foreach(player in level.players) {
      if(isPlayer(player) && isalive(player) && ispointinvolume(player.origin, trigger)) {
        playersgone = 0;
        break;
      }

      waitframe();
    }

    if(playersgone) {
      fortress function_1374f38873456b85();
      wait 1;

      if(fortress.var_9a9401ee2f5ca999) {
        ai_fortress::fortress_lockdoors(fortress, &function_7b7115bcf46052a0);
        fortress ai_fortress::function_216b657de5c2cf33();
        ai_fortress::function_6afabfde369e039c(fortress, 0);
      }

      thread ai_fortress::fortress_spawnagents(fortress, undefined);
      return;
    }

    wait 5;
  }
}

function function_adaf9e3b1bea6aa3() {
  fortress = self;
  level endon(#"endingSceneStop");
  fortress endon(#"hash_a42e3803bda75281");
  level waittill(#"br_ending_start");
  fortress function_585d852903174770(1);
}

function function_d86732b437f6cb83() {
  fortress = self;
  level endon(#"br_ending_start");
  fortress endon(#"hash_a42e3803bda75281");

  if(!(isDefined(level.var_5fffda97c82504c6) && isDefined(level.br_level.br_circleradii) && isDefined(level.br_level.br_circleradii.size))) {
    return;
  }

  if(level.var_5fffda97c82504c6 < 1 || level.br_level.br_circleradii.size - 1 <= level.var_5fffda97c82504c6) {
    return;
  }

  level waittill(#"br_circle_set");

  while(level.br_circle.circleindex < level.br_level.br_circleradii.size - 1 - level.var_5fffda97c82504c6) {
    level waittill(#"br_circle_set");
  }

  fortress function_585d852903174770(1);
}

function function_585d852903174770(forcekill) {
  level endon(#"game_ended");
  fortress = self;
  fortress notify(#"hash_43a600b044a951e3");
  fortress endon(#"hash_43a600b044a951e3");

  if(level.var_69579ddd45aa87e3 && fortress.isblacksite && !forcekill) {
    return;
  }

  while(true) {
    if(!level.br_circle_disabled && !br_circle_util::ispointindangercircle(fortress.origin) || forcekill) {
      if(level.var_372917288315121c) {
        fortress function_7265752f2d12bf06(fortress.missiontrigger);
      }

      if(level.var_d42ac103f92f547a) {
        fortress function_7265752f2d12bf06(fortress.proximitytrigger);
      }

      fortress.isactive = 0;
      br_analytics::function_a58367d0a8c05a55(fortress.origin);
      fortress function_1374f38873456b85();

      if(isDefined(fortress.crate)) {
        fortress.crate function_8770c405ef97a9ad(1);
      }

      fortress ai_fortress::function_d744396943e61a4d();

      if(level.var_406a3be6ca4247fe) {
        fortress notify(#"fortressDisabled");
      }

      if(!forcekill) {
        fortress notify(#"hash_a42e3803bda75281");
      }

      if(fortress.isblacksite) {
        if(isDefined(level.var_df22daa69acc2d5.var_8efca00e8fde6123)) {
          level.var_df22daa69acc2d5.var_8efca00e8fde6123--;

          if(level.var_df22daa69acc2d5.var_8efca00e8fde6123 <= 0) {
            lootid = loot::getlootidfromref("loot_multi_key_fortress");

            foreach(player in level.players) {
              if(player namespace_b89e5a196c93a093::function_511e6d4f61a60220(lootid)) {
                player namespace_b89e5a196c93a093::function_f0398a1e115d3553(lootid);
              }
            }

            keys = getlootscriptablearray("loot_multi_key_fortress");

            foreach(key in keys) {
              key freescriptable();
            }
          }
        }
      }

      return;
    }

    wait 5;
  }
}

function function_1374f38873456b85() {
  fortress = self;

  if(!fortress.spawnedagents) {
    return;
  }

  subarea = fortress.subarea;

  if(!(isDefined(subarea) && isDefined(subarea.var_78bcabc0658b4d55))) {
    return;
  }

  foreach(agent in subarea.var_78bcabc0658b4d55) {
    if(!isDefined(agent)) {
      continue;
    }

    if(isagent(agent)) {
      agent ai_mp_controller::function_4e92866e05e4c204();
    } else if(isint(agent)) {
      agent_utils::function_585134f4744c6f80(agent);
    }

    waitframe();
  }

  if(isDefined(fortress.var_cbe40b22f0067262)) {
    fortress.var_cbe40b22f0067262.var_870c8b3b94ff78f6 = 0;
  }

  foreach(patrol in fortress.patrolpaths) {
    if(isDefined(patrol)) {
      patrol.claimed = undefined;
    }
  }

  fortress.var_7122779b17a63699 = undefined;
  fortress notify(#"hash_3212a3c50172f0ea");
  fortress.spawnedagents = 0;
}

function function_cf587279c3eb48bf() {
  level endon(#"game_ended");

  foreach(fortress in level.var_df22daa69acc2d5.chosenfortresses) {
    subarea = fortress.subarea;

    if(!(isDefined(subarea) && isDefined(subarea.var_78bcabc0658b4d55))) {
      continue;
    }

    foreach(agent in subarea.var_78bcabc0658b4d55) {
      if(!isDefined(agent)) {
        continue;
      }

      if(isagent(agent)) {
        agent.accuracy = 0.4;
        continue;
      }

      if(isint(agent)) {
        agent_utils::function_3d1ccb7ed2f7c332(agent, "brStronghold_publicEventAgentPostSpawn", &brstronghold_publiceventagentpostspawn);
      }
    }
  }

  wait 90;

  foreach(fortress in level.var_df22daa69acc2d5.chosenfortresses) {
    subarea = fortress.subarea;

    if(!(isDefined(subarea) && isDefined(subarea.var_78bcabc0658b4d55))) {
      continue;
    }

    foreach(agent in subarea.var_78bcabc0658b4d55) {
      if(!isDefined(agent)) {
        continue;
      }

      if(isagent(agent)) {
        agent.accuracy = agent.baseaccuracy;
        continue;
      }

      if(isint(agent)) {
        agent_utils::function_50bb14a8f7b54037(agent, "brStronghold_publicEventAgentPostSpawn", &brstronghold_publiceventagentpostspawn);
      }
    }
  }
}

function brstronghold_publiceventagentpostspawn(agent) {
  agent.accuracy = 0.4;
}

function defaulttrue() {
  return true;
}

function function_46fb5c42be509d98() {
  if(getdvarint(@ "hash_ef50fad6149001b6", 0) != 0) {
    return;
  }

  while(!isDefined(level.br_ac130)) {
    wait 0.1;
  }

  fwd_ang = level.br_ac130.angles;
  fwd_ang += (0, -90, 0);
  fortress = self;
  fortress function_f6bc73bdd2c1c9ae(fortress.var_a899109e8e92a421, fortress.origin, fwd_ang);
  fortress thread function_27baecbd672ea106();
}

function function_f6bc73bdd2c1c9ae(scriptablestate, pos, fwd_ang) {
  fortress = self;

  if(self.isblacksite && getdvarint(@ "hash_634e713979b0981a", 1)) {
    return;
  }

  fx_model = function_dc120931c0b22eb();
  pos += (0, 0, 1000);
  stronghold_fx_scriptable = spawn("script_model", pos);
  stronghold_fx_scriptable setModel(fx_model);
  stronghold_fx_scriptable.angles = fwd_ang;
  stronghold_fx_scriptable setscriptablepartstate("name_fx", scriptablestate, 0);
  stronghold_fx_scriptable forcenetfieldhighlod(1);
  fortress.stronghold_fx = stronghold_fx_scriptable;
}

function function_27baecbd672ea106() {
  fortress = self;

  if(isDefined(level.br_ac130)) {
    level.br_ac130 waittill(#"death");
  }

  wait 90;

  if(isDefined(fortress.stronghold_fx)) {
    fortress.stronghold_fx delete();
  }
}

function function_dc120931c0b22eb() {
  if(game_utility::function_d2460960855e0301()) {
    return "jup_tag_origin_name_fx";
  } else if(game_utility::function_87c1e942653b7c63()) {
    return "iw9_tag_origin_name_fx";
  } else if(game_utility::function_36de887ad1f5532e()) {
    return "iw9_tag_origin_name_fx_delta";
  }

  return "jup_tag_origin_name_fx";
}

function function_fb5fbbc2fcf4a080(player, duration, uavtype, var_dc9860d0e478f408) {
  fortress = self;
  fortress.captured = 1;
  fortress.capturedteam = player.team;
  timetoadd = fortress.tieroverride * 15;

  if(isDefined(fortress.crate)) {
    fortress.crate function_a5a4e51b72179cb6(player, 1, undefined, undefined, var_dc9860d0e478f408);
    fortress.crate.teams = [];
  }

  if(!isDefined(uavtype)) {
    uavtype = "uav";
  }

  if(!isDefined(duration)) {
    duration = level.uavsettings[uavtype].timeout + timetoadd;
  }

  if(fortress.isblacksite) {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
      if(isDefined(player.leaderboarddata["blacksitesCaptured"])) {
        player.leaderboarddata["blacksitesCaptured"] = player.leaderboarddata["blacksitesCaptured"] + 1;
      }

      if(isDefined(level.leaderboardfunc["blacksitesCaptured"])) {
        [[level.leaderboardfunc["blacksitesCaptured"]]](player, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x11d>");

      if(isDefined(player.pers["blacksitesCaptured"])) {
        player.pers["blacksitesCaptured"] = player.pers["blacksitesCaptured"] + 1;
      }
    }

    player challenges::function_f23280f44e3b326b();
  } else {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
      if(isDefined(player.leaderboarddata["strongholdsCaptured"])) {
        player.leaderboarddata["strongholdsCaptured"] = player.leaderboarddata["strongholdsCaptured"] + 1;
      }

      if(isDefined(level.leaderboardfunc["strongholdsCaptured"])) {
        [[level.leaderboardfunc["strongholdsCaptured"]]](player, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x11d>");

      if(isDefined(player.pers["strongholdsCaptured"])) {
        player.pers["strongholdsCaptured"] = player.pers["strongholdsCaptured"] + 1;
      }
    }

    player challenges::function_76ad82ed8e7f497();
  }

  if(level.var_4d2ffb649fcef6ea) {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
      if(isDefined(player.leaderboarddata["objectivesCompleted"])) {
        player.leaderboarddata["objectivesCompleted"] = player.leaderboarddata["objectivesCompleted"] + 1;
      }

      if(isDefined(level.leaderboardfunc["objectivesCompleted"])) {
        [[level.leaderboardfunc["objectivesCompleted"]]](player, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x11d>");

      if(isDefined(player.pers["objectivesCompleted"])) {
        player.pers["objectivesCompleted"] = player.pers["objectivesCompleted"] + 1;
      }
    }

    player br_public::updatebrscoreboardstat("missionsCompleted", player.pers["objectivesCompleted"]);
  }

  ai_fortress::function_5c4950ffd6422e84(fortress, 1, player);
  level thread br_contract_manager::utilflare_shootflare(fortress.origin, "dom", 0);
  logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress) + ": Stronghold Captured!");
  br_analytics::function_53d2b9e1defc9123(fortress.origin);

  if(level.var_4a5de2a2eae8e2b0) {
    ai_fortress::function_6afabfde369e039c(fortress, 1);
    fortress notify(#"fortressTaken");
    waitframe();
  }

  player thread brstronghold_uav(duration, fortress, uavtype);
  fortress thread function_fec9337e546ae621(player, duration);
}

function brstronghold_uav(duration, fortress, uavtype) {
  fortress endon(#"fortressDisabled");
  fortress endon(#"fortressTaken");
  fortress endon(#"fortressNeutralized");
  player = self;
  streakinfo = killstreak_utility::createstreakinfo(uavtype, player);
  streakinfo.skipequippedstreakcheck = 1;
  uavradius = level.var_bc8e20ab6553f489;
  var_2a6a46f1e5442b6b = 3;
  var_f8155fd74690d733 = 6;

  if(fortress.isblacksite) {
    uavradius = level.var_1b9f79a8f3f18e76;
    var_2a6a46f1e5442b6b = 4;
    var_f8155fd74690d733 = 4;
  }

  team = player.pers["team"];
  launchorigin = fortress.origin;
  function_be0d1c9c2246865b(player, team, streakinfo);

  if(level.var_6288dd5fd95775d4) {
    fortress function_efe6d5f7103fbd8a(team, uavradius);
  }

  timepassed = 0;

  while(timepassed < duration && isDefined(fortress) && fortress.captured) {
    if(!isDefined(team)) {
      break;
    }

    triggerportableradarpingteam(launchorigin, team, uavradius, var_2a6a46f1e5442b6b * 1000);
    wait var_f8155fd74690d733;

    if(level.var_94b609c560a7150f) {
      continue;
    }

    timepassed += var_f8155fd74690d733;
  }
}

function function_be0d1c9c2246865b(player, team, streakinfo) {
  vostreakname = streakinfo.streakname;
  killstreak_utility::killstreak_dangernotifyplayersinrange(player, team, level.var_bc8e20ab6553f489, vostreakname);
}

function function_fec9337e546ae621(player, duration) {
  wait duration;
}

function function_f505a44785c5935() {
  fortress = self;
  zoneinfo = function_4e52a812b6d1d965(fortress.name);
  zonename = zoneinfo.name;

  if(!isDefined(zonename)) {
    fortress.var_ff6b362c0e1742ae = 1;
    logstring("BR STRONGHOLD: Fortress Name - " + fortress.name + " does not have a valid zone. Rejecting...");
    return false;
  }

  if(!isDefined(fortress.loadout) || fortress.loadout.size <= 0) {
    logstring("BR STRONGHOLD: Fortress Name - " + fortress.name + " does not have a valid loadout node. Rejecting...");
    return false;
  }

  if(!arraycontains(level.var_df22daa69acc2d5.chosenfortresses, fortress)) {
    fortress.var_ff6b362c0e1742ae = 1;
    logstring("BR STRONGHOLD: Zone Name - " + zonename + " is not contained within the chosenFortresses array. Rejecting...");
    return false;
  }

  logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress) + ": Zone Name - " + zonename + ".");
  br_analytics::function_32a5495e17a9e823(fortress.origin, string(fortress.name) + ": Zone Name - " + zonename);
  fortress.bounds = zoneinfo;

  if(!isDefined(fortress.bounds)) {
    logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress) + ": Zone Name - " + zonename + " has undefined zone bounds. Rejecting...");
    br_analytics::function_7cef8d7c6fb93cba(fortress.origin, string(fortress.name) + ": Zone Name - " + zonename + " has undefined zone bounds. Rejecting.");
    return false;
  }

  halfsize = fortress.bounds.halfsize;
  avghalfsize = (halfsize[0] + halfsize[1]) / 2;
  midpoint = fortress.bounds.midpoint;
  startpoint = (midpoint[0], midpoint[1], midpoint[2] - halfsize[2] * 2.975);
  radius = avghalfsize * 2.975;
  var_fc6ba673f7b70edf = distance2d(fortress.origin, startpoint);

  if(var_fc6ba673f7b70edf >= radius) {
    logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, fortress) + ": Zone Name - " + zonename + " has a mismatched zone bounds. Rejecting...");
    br_analytics::function_175ef6ef4a73e9b3(fortress.origin, string(fortress.name) + ": Zone Name - " + zonename + "has a mismatched zone bounds. Rejecting.");
    return false;
  }

  return true;
}

function function_db2e36dbd2ed01f(player, dropstruct) {
  if(level.var_3333b48fc74218b1 > 0 && isDefined(player)) {
    if(randomfloatrange(0, 100) <= level.var_c124edcdf6869cf1) {
      keys = player function_e0fc600c4a7ef0ec(dropstruct, player::getteamarray(player.team, 0), player.team, 1, self);
      return keys;
    }

    return;
  }
}

function function_30128ad2ab80b07d(dropstruct, blacksite, keyent, originalteam, var_ab3db0431a0d3160, dropinfo) {
  player = self;

  if(!isDefined(blacksite)) {
    return;
  }

  teamplayers = player::getteamarray(player.team, 0);

  foreach(teamplayer in teamplayers) {
    omnvarstate = teamplayer getclientomnvar("ui_br_stronghold_mission");

    if(isDefined(omnvarstate) && omnvarstate == 19) {
      teamplayer setclientomnvar("ui_br_stronghold_mission", 34);
    }

    if(isDefined(teamplayer.var_38ecfc2e6520d344) && arraycontains(teamplayer.var_38ecfc2e6520d344, blacksite)) {
      teamplayer.var_38ecfc2e6520d344 = arrayremove(teamplayer.var_38ecfc2e6520d344, blacksite);
    }

    if(blacksite.infiltrated) {}
  }

  blacksitekey = undefined;

  if(blacksite.captured) {
    teamplayers = player::getteamarray(player.team, 0);

    foreach(teamplayer in teamplayers) {
      omnvarstate = teamplayer getclientomnvar("ui_br_stronghold_mission");

      if(isDefined(omnvarstate) && (omnvarstate != 20 || omnvarstate != 36 || omnvarstate != 21)) {
        teamplayer setclientomnvar("ui_br_stronghold_mission", 255);
      }
    }

    return;
  }

  keys = undefined;

  if(isDefined(keyent)) {
    blacksitekey = keyent;
  } else if(var_ab3db0431a0d3160) {
    keys = [];
    origin = player.origin;
    angles = player.angles;

    if(isDefined(dropinfo)) {
      origin = dropinfo.origin;
      angles = dropinfo.angles;
    }

    spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(origin, angles);
    blacksitekey = namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("loot_multi_key_fortress", 1, spawnoptions);
    blacksitekey.originalteam = originalteam;
    keys[keys.size] = blacksitekey;
  } else {
    spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(player.origin, player.angles);
    blacksitekey = namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("loot_multi_key_fortress", 1, spawnoptions);
    blacksitekey.originalteam = originalteam;
    blacksitekey.var_1fa50852a5cc3a1 = ai_fortress::function_386da8b7d1afe346(blacksitekey.origin);
  }

  blacksitekey.blacksite = blacksite;

  if(isDefined(dropstruct.tree)) {
    blacksitekey.tree = dropstruct.tree;
  }

  blacksitekey thread function_62b43bf5b5d904ca();
}

function function_62b43bf5b5d904ca() {
  blacksitekey = self;
  objectiveiconid = objidpoolmanager::requestobjectiveid(99);
  wait 1;

  if(!isDefined(blacksitekey)) {
    return;
  }

  if(objectiveiconid != -1) {
    objidpoolmanager::objective_add_objective(objectiveiconid, "current", blacksitekey.origin, "ui_map_icon_obj_jailkey");
    objidpoolmanager::function_8aca17b6b24b886e(objectiveiconid, 19);
    objidpoolmanager::update_objective_setbackground(objectiveiconid, 1);
    objidpoolmanager::objective_playermask_hidefromall(objectiveiconid);
    objidpoolmanager::objective_set_play_intro(objectiveiconid, 1);
    objective_sethideelevation(objectiveiconid, 1);
  }

  blacksitekey.objectiveiconid = objectiveiconid;
  blacksitekey thread function_b4fe289b42efaa2e();
}

function function_b4fe289b42efaa2e() {
  level endon(#"game_ended");
  blacksitekey = self;
  blacksitekey.var_dfa79c3848dc781c = [];
  objid = blacksitekey.objectiveiconid;

  while(isDefined(blacksitekey)) {
    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      var_81308148e57c507e = 1;

      if(level.var_30730c2055da4de2) {
        dist = distance2d(player.origin, blacksitekey.origin);
        var_81308148e57c507e = dist <= 7875;
      }

      if(var_81308148e57c507e && !arraycontains(blacksitekey.var_dfa79c3848dc781c, player)) {
        objidpoolmanager::objective_playermask_addshowplayer(objid, player);
        blacksitekey.var_dfa79c3848dc781c[blacksitekey.var_dfa79c3848dc781c.size] = player;
      }
    }

    blacksitekey function_6a69c6fb6395a663();
    wait 0.5;
  }

  objidpoolmanager::returnobjectiveid(objid);
}

function function_6a69c6fb6395a663() {
  level endon(#"game_ended");
  blacksitekey = self;
  objid = blacksitekey.objectiveiconid;
  var_8558a6727d9eef36 = [];

  foreach(player in blacksitekey.var_dfa79c3848dc781c) {
    if(!isDefined(player)) {
      continue;
    }

    if(!player::isreallyalive(player) || player br_public::isplayeringulag()) {
      objidpoolmanager::objective_playermask_hidefrom(objid, player);
      continue;
    }

    if(level.var_30730c2055da4de2) {
      dist = distance2d(player.origin, blacksitekey.origin);

      if(dist > 7875) {
        objidpoolmanager::objective_playermask_hidefrom(objid, player);
        continue;
      }
    }

    var_8558a6727d9eef36[var_8558a6727d9eef36.size] = player;
  }

  blacksitekey.var_dfa79c3848dc781c = var_8558a6727d9eef36;
}

function function_7438154839bbbe49(var_4d07d4d3f6c0810c, var_b639f2dfb4114988) {
  if(var_4d07d4d3f6c0810c) {
    foreach(fortress in level.var_df22daa69acc2d5.chosenfortresses) {
      fortress.bounds = function_4e52a812b6d1d965(fortress.name);
      halfsize = fortress.bounds.halfsize;
      avghalfsize = (halfsize[0] + halfsize[1]) / 2;
      midpoint = fortress.bounds.midpoint;
      startpoint = (midpoint[0], midpoint[1], midpoint[2] - halfsize[2] * 2.975);
      height = 2 * halfsize[2] * 2.975;
      radius = avghalfsize * 2.975;
      fortress.missiontrigger = spawn("trigger_radius", startpoint, 0, int(radius), int(height));
      fortress.missiontrigger.radius = radius;
      fortress.missiontrigger.height = height;
      fortress.missiontrigger.entnum = fortress.missiontrigger getentitynumber();
      fortress.missiontrigger.fortress = fortress;
      fortress.missiontrigger.var_ab79500ea1b0290c = 3000;
      fortress.activity = fortress.activities[randomint(fortress.activities.size)];

      if(fortress.activity == "poi") {
        fortress.shouldspawnboss = 1;
      }

      fortress thread activity_manager::function_93138313116d2f3e(fortress.missiontrigger, fortress.activity);
    }

    return;
  }

  if(isDefined(var_b639f2dfb4114988)) {
    var_b639f2dfb4114988.bounds = function_4e52a812b6d1d965(var_b639f2dfb4114988.name);
    halfsize = var_b639f2dfb4114988.bounds.halfsize;
    avghalfsize = (halfsize[0] + halfsize[1]) / 2;
    midpoint = var_b639f2dfb4114988.bounds.midpoint;
    startpoint = (midpoint[0], midpoint[1], midpoint[2] - halfsize[2] * 3);
    height = 2 * halfsize[2] * 3;
    radius = avghalfsize * 3;
    var_b639f2dfb4114988.proximitytrigger = spawn("trigger_radius", startpoint, 0, int(radius), int(height));
    var_b639f2dfb4114988.proximitytrigger.radius = radius;
    var_b639f2dfb4114988.proximitytrigger.height = height;
    var_b639f2dfb4114988.proximitytrigger.entnum = var_b639f2dfb4114988.proximitytrigger getentitynumber();
    var_b639f2dfb4114988.proximitytrigger.fortress = var_b639f2dfb4114988;
    var_b639f2dfb4114988.proximitytrigger.var_ab79500ea1b0290c = 500;
    var_b639f2dfb4114988 thread function_ec17802d78e0d64b(var_b639f2dfb4114988.proximitytrigger);
  }
}

function function_7265752f2d12bf06(trigger) {
  if(!isDefined(trigger)) {
    return;
  }

  trigger notify(#"deleted");
  trigger delete();
  trigger = undefined;
}

function function_ec17802d78e0d64b(proximitytrigger) {
  triggerowner = self;
  level endon(#"game_ended");
  proximitytrigger endon(#"deleted");
  proximitytrigger.touchents = [];
  proximitytrigger.var_311cf43f7ca50818 = [];
  triggerowner thread function_75573ff5f278436f(proximitytrigger, 500);
  triggerowner thread function_224a1371756ba925(proximitytrigger);

  while(true) {
    validenter = 0;
    proximitytrigger waittill(#"trigger", ent);

    if(!triggerowner.unlocked) {
      continue;
    }

    if(ent vehicle::is_vehicle() && !isDefined(ent.streakinfo)) {
      occupants = vehicle_occupancy::get_all_occupants(ent);

      if(!isDefined(occupants)) {
        continue;
      }

      foreach(occupant in occupants) {
        if(proximitytrigger function_2e689f265adef2b5(occupant)) {
          validenter = proximitytrigger function_5eb2013dd72f4c0f(occupant, proximitytrigger.entnum, triggerowner);

          if(validenter) {
            proximitytrigger function_da5dd63d84e537f4(occupant);
            proximitytrigger function_aa9b4a287f84707d(occupant);

            if(isDefined(level.var_18646a2f90081429) && isPlayer(ent)) {
              proximitytrigger[[level.var_18646a2f90081429]](occupant);
            }
          }
        }
      }

      continue;
    }

    if(proximitytrigger function_2e689f265adef2b5(ent)) {
      validenter = proximitytrigger function_5eb2013dd72f4c0f(ent, proximitytrigger.entnum, triggerowner);

      if(validenter) {
        proximitytrigger function_da5dd63d84e537f4(ent);
        proximitytrigger function_aa9b4a287f84707d(ent);

        if(isDefined(level.var_18646a2f90081429) && isPlayer(ent)) {
          proximitytrigger[[level.var_18646a2f90081429]](ent);
        }
      }
    }
  }
}

function function_da5dd63d84e537f4(player) {
  proximitytrigger = self;
  playerentnum = player getentitynumber();

  if(!isDefined(proximitytrigger.touchents[playerentnum])) {
    proximitytrigger notify(#"hash_dc7414dbd8411b32", player);
    proximitytrigger.touchents[playerentnum] = player;
    proximitytrigger.var_311cf43f7ca50818[playerentnum] = gettime();
    return;
  }

  proximitytrigger.var_311cf43f7ca50818[playerentnum] = gettime();
}

function function_2e689f265adef2b5(player) {
  triggervol = self;

  if(!isPlayer(player) && !isagent(player)) {
    return false;
  }

  if(!player::isreallyalive(player)) {
    return false;
  }

  if(triggervol.trigger_off) {
    return false;
  }

  if(player.classname == "script_vehicle") {
    return false;
  }

  return true;
}

function function_5eb2013dd72f4c0f(player, triggerentnum, triggerowner) {
  if(isDefined(triggerowner) && isDefined(triggerowner.proximitytrigger)) {
    return player function_332c37f1ddcdc0d3(triggerowner);
  }

  return 0;
}

function function_332c37f1ddcdc0d3(triggerowner) {
  player = self;

  if(!isPlayer(player) && isagent(player)) {
    return true;
  }

  if(isDefined(triggerowner.proximitytrigger.touchents) && !arraycontains(triggerowner.proximitytrigger.touchents, player)) {
    if(level.var_9acae728d91ae4fa && triggerowner.cleared) {
      thread function_bfa72076355a7c05(triggerowner, "high", level.var_416c4689567e4578, 0);
    }
  }

  return true;
}

function function_75573ff5f278436f(proximitytrigger, var_d8d451311562bd9c) {
  assert(isDefined(proximitytrigger), "<dev string:x143>");
  triggerowner = self;
  level endon(#"game_ended");
  proximitytrigger endon(#"deleted");
  proximitytrigger endon(#"activity_ended");

  if(!isDefined(var_d8d451311562bd9c)) {
    var_d8d451311562bd9c = 9000;
  }

  var_ab79500ea1b0290c = 0;

  if(!isDefined(proximitytrigger.var_ab79500ea1b0290c)) {
    var_ab79500ea1b0290c = 300;
  } else {
    var_ab79500ea1b0290c = proximitytrigger.var_ab79500ea1b0290c;
  }

  resolutions = var_ab79500ea1b0290c / 1000;
  assert(resolutions > 0, "<dev string:x17a>");

  while(true) {
    wait resolutions;

    foreach(playerentnum, touchent in proximitytrigger.touchents) {
      if(!isDefined(touchent)) {
        proximitytrigger.touchents[playerentnum] = undefined;
        proximitytrigger.var_311cf43f7ca50818[playerentnum] = undefined;
        continue;
      }

      assert(isDefined(proximitytrigger.var_311cf43f7ca50818[playerentnum]), "<dev string:x19d>");
      currenttime = gettime();
      var_7b60738d2c66d7dc = currenttime - proximitytrigger.var_311cf43f7ca50818[playerentnum];

      if(var_7b60738d2c66d7dc > var_d8d451311562bd9c) {
        proximitytrigger notify(#"trigger_exit", touchent);
        proximitytrigger.touchents[playerentnum] = undefined;
        proximitytrigger.var_311cf43f7ca50818[playerentnum] = undefined;

        if(isDefined(level.var_1a46609d8b9f696) && isPlayer(touchent)) {
          proximitytrigger[[level.var_1a46609d8b9f696]](touchent);
        }

        proximitytrigger function_d5f180e4dbf3d804(touchent);

        if(isDefined(proximitytrigger.touchents.size) && proximitytrigger.touchents.size == 0) {
          if(isDefined(triggerowner.objectiveiconid)) {
            if(!level.var_4a5de2a2eae8e2b0 || !isDefined(triggerowner.capturedteam)) {
              ai_fortress::function_6afabfde369e039c(triggerowner, 0);
            }
          }
        }
      }
    }
  }
}

function function_224a1371756ba925(proximitytrigger) {
  assert(isDefined(proximitytrigger), "<dev string:x143>");
  var_ab79500ea1b0290c = 0;

  if(!isDefined(proximitytrigger.var_ab79500ea1b0290c)) {
    var_ab79500ea1b0290c = 300;
  } else {
    var_ab79500ea1b0290c = proximitytrigger.var_ab79500ea1b0290c;
  }

  resolutions = var_ab79500ea1b0290c / 1000;
  assert(resolutions > 0, "<dev string:x17a>");

  while(true) {
    wait resolutions;
    proximitytrigger.aicount = 0;
    proximitytrigger.playercount = 0;
    proximitytrigger.reinforce = 1;

    foreach(touchent in proximitytrigger.touchents) {
      if(!isDefined(touchent)) {
        continue;
      }

      if(!isPlayer(touchent) && isagent(touchent)) {
        proximitytrigger.aicount++;
        continue;
      }

      if(isPlayer(touchent)) {
        proximitytrigger.playercount++;
      }
    }

    if(level.var_96458f2173506e0 > 0) {
      if(proximitytrigger.aicount >= level.var_96458f2173506e0) {
        proximitytrigger.reinforce = 0;
      } else {
        proximitytrigger.reinforce = 1;
      }

      if(level.var_5991131fbbb4f443 > 0) {
        if(!proximitytrigger.reinforce) {
          if(proximitytrigger.aicount + proximitytrigger.playercount >= level.var_96458f2173506e0 + level.var_5991131fbbb4f443) {
            proximitytrigger.reinforce = 0;
            continue;
          }

          proximitytrigger.reinforce = 1;
        }
      }
    }
  }
}

function private function_f41e53384697f799(params) {
  playerassimilated = self;
  oldteam = params.oldteam;
  newteam = params.newteam;

  if(isDefined(playerassimilated.var_38ecfc2e6520d344)) {
    foreach(blacksite in playerassimilated.var_38ecfc2e6520d344) {
      ai_fortress::function_17a15917ce6217a(blacksite, playerassimilated);
    }

    playerassimilated.var_38ecfc2e6520d344 = undefined;
  }

  var_9b78984da0fe2732 = playerassimilated namespace_b89e5a196c93a093::function_8ca9685ec86d37c1([8525]);

  foreach(var_45535b46b324902b in var_9b78984da0fe2732) {
    playerassimilated thread br_pickups::quickdropitem(10, var_45535b46b324902b, 0);
  }

  playerassimilated setclientomnvar("ui_br_stronghold_mission_progress", 0);
  newteammembers = player::getteamarray(newteam, 0);

  foreach(teammember in newteammembers) {
    if(teammember != playerassimilated) {
      if(isDefined(teammember.var_38ecfc2e6520d344)) {
        foreach(blacksite in teammember.var_38ecfc2e6520d344) {
          function_ac70b975664ce3d0(blacksite, playerassimilated, 0);
        }
      }

      var_60f60cfce71904a4 = teammember getclientomnvar("ui_br_stronghold_mission");

      switch (var_60f60cfce71904a4) {
        case 0:
        case 21:
        case 36:
          var_60f60cfce71904a4 = 255;
          break;
        default:
          break;
      }

      playerassimilated setclientomnvar("ui_br_stronghold_mission", var_60f60cfce71904a4);
      break;
    }
  }

  if(isDefined(level.var_df22daa69acc2d5.chosenfortresses)) {
    foreach(fortress in level.var_df22daa69acc2d5.chosenfortresses) {
      if(isDefined(fortress.capturedteam)) {
        if(fortress.capturedteam == oldteam && !fortress.isblacksite) {
          ai_fortress::function_c723a1684d8f42e(fortress, playerassimilated);

          if(level.var_6288dd5fd95775d4) {
            fortress game_utility::questcircle_showtoplayer(playerassimilated);
          }

          continue;
        }

        if(fortress.capturedteam == newteam) {
          ai_fortress::function_e3a02b21079aef7b(fortress, playerassimilated);

          if(level.var_6288dd5fd95775d4) {
            fortress game_utility::questcircle_hidefromplayer(playerassimilated);
          }
        }
      }
    }
  }

  if(isDefined(level.var_8c4fce57cd6b7e35)) {
    [[level.var_8c4fce57cd6b7e35]](playerassimilated, oldteam, newteam);
  }
}

function function_7c987058553527d5(player, crate) {
  if(isDefined(crate.players) && arraycontains(crate.players, player)) {
    return true;
  }

  if(isDefined(crate.var_43355c6fab4683be) && arraycontains(crate.var_43355c6fab4683be, player)) {
    return true;
  }

  return false;
}

function function_efe6d5f7103fbd8a(team, circleradius) {
  game_utility::questcircle_create("active_uav_tower_radius", self.origin, circleradius);
  game_utility::questcircle_showtoall();

  if(isDefined(team)) {
    foreach(player in teams::getteamdata(team, "players")) {
      game_utility::questcircle_hidefromplayer(player);
    }
  }

  thread function_bb8b12d9b18e7759();
}

function function_bb8b12d9b18e7759() {
  utility::waittill_any("fortressDisabled", "fortressTaken", "fortressNeutralized");

  if(game_utility::function_985c90b550503e0d()) {
    game_utility::questcircle_delete();
  }
}

function function_1b79cef08c68dd9a(alias) {
  if(!self.isplayingvo) {
    self.isplayingvo = 1;
    soundname = "dx_br_jpbm_" + game["dialog"][alias];
    self playsoundonmovingent(soundname);
    length = lookupsoundlength(soundname);
    wait length / 1000 + 1;
    self.isplayingvo = 0;
    return;
  }
}

function function_126ff0458ad4d383(alias, players) {
  br_public::brleaderdialog(alias, 0, players, 1, undefined, undefined, "dx_br_jpbm_");
}

function function_f819e58b5bd0ab06(fortress, var_88c2ad3fa1a1e915, newstate) {
  player = self;

  if(!isDefined(player)) {
    playerxuid = "";
  } else {
    playerxuid = player getxuid();
  }

  if(!isDefined(player)) {
    playerteam = "";
  } else {
    playerteam = player.team;
  }

  switch (newstate) {
    case #"hash_4f37b2e4955fbc1f":
      previousstate = "neutral";
      break;
    case #"hash_748816eb741534fa":
      previousstate = "captured";
      break;
    default:
      previousstate = "neutral";
      break;
  }

  if(isDefined(fortress.var_6c3269056152e4e)) {
    timesincelastchange = int((gettime() - fortress.var_6c3269056152e4e) / 1000);
  } else {
    timesincelastchange = -1;
    fortress.var_6c3269056152e4e = gettime();
  }

  if(!isDefined(player)) {
    player = gamelogic_mp::gethostplayer();
  }

  player dlog_recordplayerevent("dlog_event_br_stronghold_event", ["player_xuid", playerxuid, "team_name", playerteam, "stronghold_identifier", fortress.script_noteworthy, "stronghold_type", fortress.var_1b1265fd87bc3e4c, "previous_state", previousstate, "new_state", newstate, "cause_of_state_change", var_88c2ad3fa1a1e915, "time_since_last_change", timesincelastchange, "is_blacksite", string(istrue(fortress.isblacksite))]);
}

function function_52cb97d4414456b1(fortress, point) {
  if(!(isDefined(fortress) && isDefined(fortress.bounds))) {
    return false;
  }

  largesthalfsize = max(fortress.bounds.halfsize[0], fortress.bounds.halfsize[1]);
  largesthalfsize *= largesthalfsize;

  if(distance2dsquared(point, fortress.bounds.midpoint) > largesthalfsize) {
    return false;
  }

  if(abs(point[2] - fortress.bounds.midpoint[2]) > fortress.bounds.halfsize[2]) {
    return false;
  }

  return true;
}

function function_fd6ff3cc01d0ff9(point) {
  if(!isDefined(level.var_df22daa69acc2d5)) {
    return false;
  }

  foreach(blacksite in level.var_df22daa69acc2d5.blacksites) {
    if(function_52cb97d4414456b1(blacksite, point)) {
      return true;
    }
  }

  return false;
}

function function_808624bd20afd944() {
  level endon(#"game_ended");

  while(!flags::gameflagexists("<dev string:x1cc>")) {
    waitframe();
  }

  flags::gameflagwait("<dev string:x1cc>");

  while(true) {
    if(getdvarint(@ "hash_b4c88bd48b0a11df", 0)) {
      foreach(fortress in level.var_df22daa69acc2d5.chosenfortresses) {
        fortress childthread function_c8818e928cea5e4b();
      }

      setDvar(@ "hash_b4c88bd48b0a11df", 0);
    } else if(getdvarint(@ "hash_f73acffeb6f8f97a", 0)) {
      level thread function_cf587279c3eb48bf();
      setDvar(@ "hash_f73acffeb6f8f97a", 0);
    }

    wait 1;
  }
}

function function_aab322d532079043() {
  level endon(#"game_ended");

  if(level.var_d26079230a58b284) {
    while(!isDefined(level.struct_class_names)) {
      waitframe();
    }

    level.buildingslist = spawnStruct();
    level.buildingslist.var_a57bbf78ba7c0325 = [];
    var_a57bbf78ba7c0325 = utility::getStructArray("<dev string:x35>", "<dev string:x1da>");
    assert(isDefined(var_a57bbf78ba7c0325), "<dev string:x1e5>");
    level.buildingslist.var_a57bbf78ba7c0325 = var_a57bbf78ba7c0325;

    if(level.buildingslist.size <= 0) {
      assert(isDefined(level.buildingslist), "<dev string:x206>");
      println("<dev string:x224>");
      println("<dev string:x23b>");
      println("<dev string:x241>");
      return;
    }

    function_229425cf5443f36b();

    while(true) {
      if(isDefined(level.buildingslist.var_a57bbf78ba7c0325)) {
        foreach(building in level.buildingslist.var_a57bbf78ba7c0325) {
          if(!isDefined(building.circledeployed)) {
            building.circledeployed = 0;
          }

          if(!isDefined(building.targetname)) {
            continue;
          }

          if(isDefined(building.loadout)) {
            building.var_f3079e7b02a1734e = 1;
          }

          if(building.var_f3079e7b02a1734e && building.targetname == "<dev string:x35>") {
            line(building.origin, building.origin + (0, 0, building.buildingnumber * 15 + 2500), (0.9, 0.45, 0.16), 1, 1, 1);

            if(isDefined(building.details)) {
              debugstar(building.origin + (0, 0, building.buildingnumber * 15 + 2500), (0.9, 0.45, 0.16), 1, building.details, 8);
            } else {
              debugstar(building.origin + (0, 0, building.buildingnumber * 15 + 2500), (0.9, 0.45, 0.16), 1, "<dev string:x25c>", 8);
            }

            continue;
          }

          if(building.targetname == "<dev string:x35>") {
            line(building.origin, building.origin + (0, 0, building.buildingnumber * 15 + 1500), (0, 0.53, 1), 1, 1, 1);

            if(isDefined(building.details)) {
              debugstar(building.origin + (0, 0, building.buildingnumber * 15 + 1500), (0, 0.53, 1), 1, building.details, 8);
              continue;
            }

            debugstar(building.origin + (0, 0, building.buildingnumber * 15 + 1500), (0, 0.53, 1), 1, "<dev string:x275>", 8);
          }
        }
      }

      waitframe();
    }
  }
}

function function_229425cf5443f36b() {
  buildingnumber = 1;
  println("<dev string:x224>");

  foreach(building in level.buildingslist.var_a57bbf78ba7c0325) {
    building.buildingnumber = buildingnumber;
    building.details = building.targetname + "<dev string:x290>" + building.buildingnumber + "<dev string:x292>" + building.origin + "<dev string:x292>" + building.script_noteworthy;
    println(building.targetname + "<dev string:x290>" + buildingnumber + "<dev string:x292>" + building.origin + "<dev string:x292>" + building.script_noteworthy);
    buildingnumber++;
  }

  println("<dev string:x241>");
  buildingnumber = undefined;
}

function function_da1bee517955b90e() {
  level.var_3da5fa4b1d1c1a91 = getDvar(@ "hash_cdeb1ca71e6be198", "<dev string:x296>");
  level.var_65ccfca19a9bd20e = getDvar(@ "hash_b35fcff8546c9263", "<dev string:x2d1>");
  level.var_57b95342637711cb = getDvar(@ "hash_6d1915e851755f48", "<dev string:x314>");
  level.var_c53bc3f765892cf4 = getDvar(@ "hash_13bcb7740a523cb3", "<dev string:x350>");
  var_1f7a07256b6c3c0d = function_afcf9bc4bf850f48();
  lootzones = [];

  for(zoneindex = 0; zoneindex < var_1f7a07256b6c3c0d; zoneindex++) {
    zoneinfo = function_4e52a812b6d1d965(zoneindex);
    lootzones[lootzones.size] = zoneinfo.name;
  }

  hotzones = spawnStruct();
  hotzones.blacksites = [];
  hotzones.strongholds = [];

  if(lootzones.size <= 0) {
    println("<dev string:x392>");
    return;
  }

  var_ecfdfd8ee6408912 = [];

  foreach(lootzone in lootzones) {
    if(issubstr(lootzone, "<dev string:x3d7>")) {
      var_ecfdfd8ee6408912[var_ecfdfd8ee6408912.size] = lootzone;
    }
  }

  poinames = [];

  foreach(lootzone in var_ecfdfd8ee6408912) {
    [poi] = strtoksubstr(lootzone, "<dev string:x3df>");

    if(isDefined(poi)) {
      if(!arraycontains(poinames, poi)) {
        poinames[poinames.size] = poi;
      }

      if(arraycontains(level.var_c8e15d9ca76c4a06, lootzone)) {
        if(!isDefined(hotzones.blacksites[poi])) {
          hotzones.blacksites[poi] = [];
        }

        hotzones.blacksites[poi][hotzones.blacksites[poi].size] = lootzone;
        continue;
      }

      if(!isDefined(hotzones.strongholds[poi])) {
        hotzones.strongholds[poi] = [];
      }

      hotzones.strongholds[poi][hotzones.strongholds[poi].size] = lootzone;
    }
  }

  var_74bfbb047d44ee2e = getDvar(@ "hash_5b99e4cd7a9e446", "<dev string:x3e1>");
  var_2614dd9157f00d = openfile(var_74bfbb047d44ee2e, "<dev string:x404>");
  var_66f9d61ebbddebcd = "<dev string:x40a>";
  var_66f9d61ebbddebcd += "<dev string:x455>";
  fprintln(var_2614dd9157f00d, var_66f9d61ebbddebcd);
  var_66f9d61ebbddebcd = "<dev string:x46c>";

  foreach(poi in poinames) {
    if(isDefined(hotzones.blacksites[poi]) && hotzones.blacksites[poi].size > 0) {
      var_66f9d61ebbddebcd += "<dev string:x46d>";

      foreach(hotzone in hotzones.blacksites[poi]) {
        var_66f9d61ebbddebcd += function_1ca920bcfaf19bec(hotzone, 1);
      }

      var_66f9d61ebbddebcd += "<dev string:x477>";
      fprintln(var_2614dd9157f00d, var_66f9d61ebbddebcd);
      var_66f9d61ebbddebcd = "<dev string:x46c>";
    }
  }

  var_66f9d61ebbddebcd += "<dev string:x477>";
  var_66f9d61ebbddebcd += "<dev string:x479>";
  fprintln(var_2614dd9157f00d, var_66f9d61ebbddebcd);
  var_66f9d61ebbddebcd = "<dev string:x46c>";

  foreach(poi in poinames) {
    if(isDefined(hotzones.strongholds[poi]) && hotzones.strongholds[poi].size > 0) {
      var_66f9d61ebbddebcd += "<dev string:x46d>";

      foreach(hotzone in hotzones.strongholds[poi]) {
        var_66f9d61ebbddebcd += function_1ca920bcfaf19bec(hotzone, 0);
      }

      var_66f9d61ebbddebcd += "<dev string:x477>";
      fprintln(var_2614dd9157f00d, var_66f9d61ebbddebcd);
      var_66f9d61ebbddebcd = "<dev string:x46c>";
    }
  }

  closefile(var_2614dd9157f00d);
}

function function_1ca920bcfaf19bec(hotzonename, isblacksite) {
  var_1b2bdab4d99d0237 = "<dev string:x490>" + hotzonename + "<dev string:x496>";

  if(isblacksite) {
    var_1b2bdab4d99d0237 += level.var_57b95342637711cb + "<dev string:x4a1>" + level.var_c53bc3f765892cf4 + "<dev string:x4a3>";
  } else {
    var_1b2bdab4d99d0237 += level.var_3da5fa4b1d1c1a91 + "<dev string:x4a1>" + level.var_65ccfca19a9bd20e + "<dev string:x4a3>";
  }

  return var_1b2bdab4d99d0237;
}

# /