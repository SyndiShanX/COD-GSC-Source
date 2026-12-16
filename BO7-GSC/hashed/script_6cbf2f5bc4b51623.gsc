/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6cbf2f5bc4b51623.gsc
**********************************************/

#using script_124cc8e9fbd972b9;
#using script_14d76aa023628152;
#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\loot\common_inventory.gsc;
#using script_194f8050b4a6d3a1;
#using script_19aec99df234f03a;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using script_26633cc19c31f1db;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_2bcdd4c5a6662216;
#using scripts\mp\currency.gsc;
#using scripts\mp\weaponmetadata.gsc;
#using script_3c8ea7f78632414c;
#using scripts\mp\music_br.gsc;
#using script_43c750266ef75ab1;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_c130.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_item_database.gsc;
#using script_5419a3cef3ae9d6;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using scripts\mp\br\gametypes\br_infils_util.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\squad_wipe_streak.gsc;
#using script_629fd7d4479d556d;
#using script_6395e6ab2f9d20a6;
#using scripts\mp\squads.gsc;
#using scripts\mp\br\gametypes\br_spectate.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_6e841597aa154b0f;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using script_71cef547a69e4a26;
#using scripts\mp\common\equipment\decoy_grenade.gsc;
#using script_734dce84c468439b;
#using script_762e73cd6088bff;
#using scripts\mp\br\gametypes\br_spawnrespawn.gsc;
#using script_df8c162c8d4de02;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\conditional_container;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\equipment;
#using scripts\mp\events;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_ammo;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\menus;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\operator;
#using scripts\mp\outofbounds;
#using scripts\mp\parachute;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace br_gametype_blight;

function main() {
  callback::add("brGametypeInit", &init);
  level.forceteamassignmentoverride = &function_973f1d933bdf1237;
  level.brenableagents = 1;
  level.supportsai = 1;
  level.var_5195f9fa56bdff5 = 1;
  level.var_a27e6eedf72c9dd1 = 1;
  level.var_90854497526d85e2 = 1;
  level.var_4b1d806e34262a54 = 1;
  level.var_d5c2787fbd88bebd = 1;
  level thread function_18db07862a1fa985("match_state_prematch");
  br::main();

  if(!level.var_c339a4b8c7451a75) {
    level.getspawnpoint = &function_252a75189cbd00d4;
  }

  level.bypassclasschoicefunc = &function_c521ed1cde1f13ca;
  level.var_3d90777bfb7fc504 = ["axis"];
  namespace_1b22622750fbaba3::init();
  weaponmetadata::function_8c1696141e0ce32c();
  level.br_endgamesplashcallback = &function_8f261015e4f861ae;
  level.br_ending_delay = 3;
  level.br_skipending = 1;
}

function init(params) {
  level.var_e9d8bf820ea543c9 = {};
  level.var_e9d8bf820ea543c9.var_a8076168a4212e9f = getDvar(@ "hash_6f65885e90f96a04", "mp_saw_manticore_s6_blight_cs");
  level.var_e9d8bf820ea543c9.var_8395a0d335e96d8d = getdvarint(@ "hash_c6f74b1d7655192e", 60);
  level.var_e9d8bf820ea543c9.time_limit = getmatchrulesdata("commonOption", "timeLimit");
  level.var_e9d8bf820ea543c9.var_e4b282a855625dd5 = getdvarfloat(@ "hash_f993740b296b2aac", 1);
  level.var_e9d8bf820ea543c9.var_bd3d5c5e3b3e4082 = getdvarfloat(@ "hash_6795c03339145a93", 1);
  level.var_e9d8bf820ea543c9.var_a208d7d8cdbeda0 = getdvarint(@ "hash_caf7878fd2b1deef", 1);
  level.var_e9d8bf820ea543c9.var_2e8243d05444447a = getdvarint(@ "hash_910e8220bc4beecd", 60);
  level.var_e9d8bf820ea543c9.var_3459ea044f2c17a = getdvarint(@ "hash_e2e284db249799cb", 1);
  level.var_e9d8bf820ea543c9.var_c1cc5d06d218d38e = common_item_database::function_a4f0a21951180013("wz_consumable_self_revive");
  utility::registersharedfunc(#"gametype", #"hash_e1a48c13a7e1e696", &function_b0c9d22416a3c49a);
  utility::registersharedfunc(#"gametype", #"markplayeraseliminatedonkilled", &function_55afff28bffb52d4);
  utility::registersharedfunc(#"gametype", #"mayconsiderplayerdead", &function_ee0f54cba034e45b);
  utility::registersharedfunc(#"gametype", #"laststandallowed", &function_6ebc44048f38fc94);
  utility::registersharedfunc(#"gametype", #"spawnhandled", &function_4625a17a2b7eddcf);
  utility::registersharedfunc(#"gametype", #"playerkilledspawn", &function_9f5630ad6d7a503b);
  utility::registersharedfunc(#"gametype", #"infilsequence", &function_e81ea78b68a99fed);
  utility::registersharedfunc(#"gametype", #"isteameliminated", &function_e63b08cdf3694f0f);
  utility::registersharedfunc(#"gametype", #"getrespawnloadout", &function_9dd94976f58656ab);
  utility::registersharedfunc(#"gametype", #"playershouldrespawn", &function_ba0dbb6375b27b99);
  utility::registersharedfunc(#"gametype", #"hash_1ca6f9c7ab29f828", &br::nakeddrophandleloadout);
  utility::registersharedfunc(#"gametype", #"hash_9274b776f2a290a6", &function_fbdcfa99b49388e6);
  utility::registersharedfunc(#"gametype", #"allowmeleevehicledamage", &function_22623d18d6e2f656);
  utility::registersharedfunc(#"gametype", #"hash_bf0d1ea65f9e7abe", &function_679512e045a398c2);
  utility::registersharedfunc(#"gametype", #"droponplayerdeath", &function_4c3d731e7b33f4a5);
  utility::registersharedfunc(#"gametype", #"hash_ded3090518300d77", &function_9a78810c38dfc0ad);
  utility::registersharedfunc(#"gametype", #"endgame", &function_7b660176bcb5f641);
  utility::registersharedfunc(#"gametype", #"onplayerkilled", &function_e1a27ff520405a4);
  utility::registersharedfunc(#"gamemode", #"hash_8d3beab1cbd2cada", &function_5d9a2cd26f2b3d5b);
  level thread function_6db9b6d3de5ff382();
  function_e9a261a6007dc5c8();
  function_a9e04f32926ebbd7();
  function_e30f9b2d06b54c66();
  function_566df31dd8fdaaf1();
  function_cde1cb3613ffdafb();
  level thread init_dialog();
  level.brgametype.var_13ffbac52ef44379 = getdvarint(@ "hash_c528d703cb1f905e", 1);
  utility::delaythread(5, &function_472cfaca3cf1ecdd);
  utility::registersharedfunc(#"zombie_damage", #"hash_35082172ddd8a685", &zombie_damage::function_d6b3758de76a3b86);
  callback::add("smokeGrenade_playerGiveBlindeye", &function_d916bae096e090d5);
  callback::add("smokeGrenade_playerRemoveBlindeye", &function_4d1e80e942b6cc06);
  weapons::function_735029c75b75fc4a("decoy_grenade");
  weapons::registerusedcallback("decoy_grenade", &function_12d3e6293a73c2b);

  init_debug();
}

function function_472cfaca3cf1ecdd() {
  audio_utility::snd_transient_load("br_zxp");
}

function function_5b29239c7d7841e9() {
  utility::flag_wait("ai_spawn_director_initialized");
  function_5c8d67de275a7b84(0);
}

function function_2c4cbdc176aed4cc() {
  function_5c8d67de275a7b84(1);
}

function function_18db07862a1fa985(tag) {
  utility::flag_wait("ai_spawn_director_initialized");
  function_a25acb62ddab20e2(tag, 1);
  level.var_e9d8bf820ea543c9.var_86b56771a4fa03ca = tag;
}

function function_6db9b6d3de5ff382() {
  level endon(#"game_ended");
  level.var_e9d8bf820ea543c9.var_19d6c645f3884bd = [];

  if(level.var_e9d8bf820ea543c9.var_a8076168a4212e9f == "") {
    flag_name = "create_script_initialized";
  } else {
    flag_name = level.var_e9d8bf820ea543c9.var_a8076168a4212e9f + "_completed";
  }

  utility::flag_wait(flag_name);
  var_a6f0b9d25fdae5d0 = ["blight_infil_spawn", "blight_infected_scene", "blight_ambient_spawn_blocker"];

  foreach(target_name in var_a6f0b9d25fdae5d0) {
    level.var_e9d8bf820ea543c9.var_19d6c645f3884bd[target_name] = utility::getStructArray(target_name, "targetname");
  }
}

function function_e058aef95ca4e05a() {
  level.var_e9d8bf820ea543c9.var_b61d88b8eb479612 = 0;
  level.var_e9d8bf820ea543c9.var_43b997b493055a51 = 0;
  level.var_e9d8bf820ea543c9.var_3627c224998a23bb = getdvarint(@ "hash_7ac5fa1e48e5e396", 15000);
  level.var_e9d8bf820ea543c9.var_26d75b7715a707cf = getdvarint(@ "hash_6bdc44aca2fd795a", 300);
  level.var_e9d8bf820ea543c9.var_fcbdf6efd84e7e83 = getdvarint(@ "hash_b696362544bd4c15", 50);
  level.var_e9d8bf820ea543c9.var_c08710cff86ce264 = getdvarint(@ "hash_a272fc6a3659182b", 25);
  level.var_e9d8bf820ea543c9.var_2653eb09f0d23bbf = getdvarint(@ "hash_9d8c2abc36f40b73", 10);
  level.var_e9d8bf820ea543c9.var_415b101f17d8fa2c = getdvarint(@ "hash_62636be61edcdc08", 25);
  level.var_e9d8bf820ea543c9.var_65fa2b5d2770cb2d = getdvarint(@ "hash_722374974d6cf830", 1) != 0;
  level.var_e9d8bf820ea543c9.var_bdd4992f4669ffa9 = getdvarfloat(@ "hash_2528cd56ceb21d36", 1);
  level.var_e9d8bf820ea543c9.var_52f27d401c3aee8b = level.var_e9d8bf820ea543c9.var_bdd4992f4669ffa9;
  level.var_e9d8bf820ea543c9.var_bea6d01c509bc044 = [{
    #multiplier: getdvarfloat(@ "hash_b500248f8c7a4470", 1.5), #threshold: getdvarint(@ "hash_a99c954f03495c3e", 50), #type: "percent"}, {
    #multiplier: getdvarfloat(@ "hash_feb63987c3da7144", 2), #threshold: getdvarint(@ "hash_17b4117346845f4a", 25), #type: "percent"}, {
    #multiplier: getdvarfloat(@ "hash_dc3eca5e3b4efb64", 2.5), #threshold: getdvarint(@ "hash_c83173d33cbe456a", 5), #type: "survivors"}];
  currency::function_6c07a4b577bcf190("dna_sample", undefined, undefined, &function_6d16c5e59603aa8b);
  level thread function_38707ded255ad51a();
}

function function_e9a261a6007dc5c8() {
  setomnvar(o "ui_only_default_loadouts", 1);
  var_7fa0950be59f5f9 = getscriptbundle(level.classtablename);
  var_d2f8a9659e85cb03 = getdvarint(@ "hash_18bac806cec1a906", 5);
  var_62cdf7ae2c130828 = [];
  var_62a45d7eb2909926 = [];

  foreach(i, var_d57be58ee7808fa1 in var_7fa0950be59f5f9.classlist) {
    var_178ac71b8d3da156 = getscriptbundle(hashcat(%"classtableentry:", var_d57be58ee7808fa1.entry));
    var_b662f7daaabd57ef = class::function_79947c7814a64d0e(var_178ac71b8d3da156);
    var_c8fe78223937111a = menus::getclasschoice(100 + i);

    if(i < var_d2f8a9659e85cb03) {
      var_62cdf7ae2c130828[var_c8fe78223937111a] = var_b662f7daaabd57ef;
      continue;
    }

    var_62a45d7eb2909926[var_c8fe78223937111a] = var_b662f7daaabd57ef;
  }

  function_148b3ad649a8d126(var_62a45d7eb2909926);
  function_f598e8e228c32608(var_62cdf7ae2c130828);
}

function function_148b3ad649a8d126(loadouts) {
  level.var_e9d8bf820ea543c9.var_1e73f85e31434a7 = loadouts;
  level.var_e9d8bf820ea543c9.var_e641644471a017ce = utility::array_random(loadouts);
  assert(level.var_e9d8bf820ea543c9.var_e641644471a017ce);
}

function function_f598e8e228c32608(loadouts) {
  level.var_e9d8bf820ea543c9.var_7e81163bc9b61ee9 = loadouts;
  level.var_e9d8bf820ea543c9.var_1b92ea09b2011c5f = utility::array_random(getarraykeys(loadouts));
  level.var_e9d8bf820ea543c9.var_10ffd8fcb285600 = loadouts[level.var_e9d8bf820ea543c9.var_1b92ea09b2011c5f];
  level.brgametype.var_9286479699f5ca9b = getdvarint(@ "hash_fb97a0687ce79e14", 1);
  level.brgametype.var_2d4806127526d579 = getdvarint(@ "hash_ec758320492bf8e", 1);

  if(level.brgametype.var_2d4806127526d579 != -1) {
    level.brgametype.var_97ef3254270cf0b3 = [];
    level.brgametype.var_97ef3254270cf0b3[0] = level.brgametype.var_2d4806127526d579;
    var_97ef3254270cf0b3 = strtok(getDvar(@ "hash_5503e93341fca8ba", "2:3,4:5"), ",");

    foreach(var_3481bfa65d96b0a in var_97ef3254270cf0b3) {
      data = strtok(var_3481bfa65d96b0a, ":");
      assert(data.size == 2, "<dev string:x24>");
      assert(int(data[0]) != 0, "<dev string:x4f>");
      level.brgametype.var_97ef3254270cf0b3[int(data[0])] = int(data[1]);
    }

    level.brgametype.var_14218428ebed4a75 = level.brgametype.var_97ef3254270cf0b3.size - 1;
  }

  if(level.brgametype.var_9286479699f5ca9b) {
    level.var_996fc22e6a2c14a2 = class::getclassindex(level.var_e9d8bf820ea543c9.var_1b92ea09b2011c5f);
  }

  if(!level.br_allowloadout) {
    level.modeloadoutupdateammo = &br::brloadoutupdateammo;
    level.var_bece8079501efa50 = &br::function_ea36aaaded0fd51f;
    level.giveloadouteverytime = 1;
  }
}

function function_a9e04f32926ebbd7() {
  level.brgametype.var_6648f001bf5c77a2 = getdvarint(@ "hash_b888acf624f2866e", 90);
  level.brgametype.var_641e0cf69a87e2ba = getdvarint(@ "hash_8d8bfaa130e05e87", 5);
  level.brgametype.var_ca4eee2c3590b638 = getdvarint(@ "hash_2e59dee4a76a9041", 120);
  level.brgametype.var_8854b2d070c2e9d8 = getdvarint(@ "hash_1f2f87ee3591bee6", 500);
}

function function_566df31dd8fdaaf1() {
  br_gametypes::disablefeature(#"gulag");
  br_gametypes::disablefeature(#"hash_56a2d01019099833");
  events::function_b8b24a291af69f1d();
  level.var_6dec2a870f55b3c2 = 1;
}

function private function_c521ed1cde1f13ca() {
  class = "default1";
  self.pers["class"] = class;
  return class;
}

function function_cde1cb3613ffdafb() {
  bundle = getscriptbundle(%"hash_2f939fb56b709520");
  level.var_e9d8bf820ea543c9.var_94dc8e8b32f90fdb = [];

  foreach(entry in bundle.var_f437355af0c34bc6) {
    level.var_e9d8bf820ea543c9.var_94dc8e8b32f90fdb[level.var_e9d8bf820ea543c9.var_94dc8e8b32f90fdb.size] = entry.scenebundle;
  }
}

function init_dialog() {
  utility::registersharedfunc(#"blight", #"play_dialog", &function_86e69830b4062c31);
  level waittill(#"hash_bb95e0eb0e85637");
  level.var_d0dcfd1df517304f = 0;
  game["dialog"]["gametype_giant_infected_name"] = "dx_br_msmt_giin_haan_ggi1";
  game["dialog"]["gametype_giant_infected_desc"] = "dx_br_msmt_giin_haan_gdgi";
  game["dialog"]["random_zombie_selection_soon"] = "dx_br_msmt_giin_haan_rzss";
  game["dialog"]["random_zombie_selected"] = "dx_br_msmt_giin_haan_rzsl";
  game["dialog"]["respawn_as_zombie"] = "dx_br_msmt_giin_haan_reaz";
  game["dialog"]["respawning_enemy_in_area"] = "giin_haan_zsnw";
  game["dialog_prefix"]["respawning_enemy_in_area"] = "dx_br_msmt_";
  game["dialog"]["25perc_infected"] = "dx_br_msmt_giin_haan_25pi";
  game["dialog"]["50perc_infected"] = "dx_br_msmt_giin_haan_50pi";
  game["dialog"]["75perc_infected"] = "dx_br_msmt_giin_haan_75pi";
  game["dialog"]["5_survivors_remaining"] = "dx_br_msmt_giin_haan_5svr";
  game["dialog"]["3_survivors_remaining"] = "dx_br_msmt_giin_haan_3svr";
  game["dialog"]["1_survivor_remaining"] = "dx_br_msmt_giin_haan_1svr";
  game["dialog"]["match_timer_halftime"] = "dx_br_msmt_giin_haan_mthf";
  game["dialog"]["match_timer_five_minutes_left"] = "dx_br_msmt_giin_haan_mt4l";
  game["dialog"]["match_timer_one_minute_left"] = "dx_br_msmt_giin_haan_mt1l";
  game["dialog"]["zombie_powers_upgraded"] = "dx_br_msmt_giin_haan_zpup";
  game["dialog"]["25perc_dna_collected"] = "dx_br_msmt_giin_haan_25pd";
  game["dialog"]["50perc_dna_collected"] = "dx_br_msmt_giin_haan_50pd";
  game["dialog"]["75perc_dna_collected"] = "dx_br_msmt_giin_haan_75pd";
  game["dialog"]["100perc_dna_collected"] = "dx_br_msmt_giin_haan_100d";
  game["dialog"]["survivors_win"] = "dx_br_msmt_giin_haan_svwi";
  game["dialog"]["zombies_win"] = "dx_br_msmt_giin_haan_zmwi";
  game["dialog"]["public_event_supply_airdrop"] = "dx_br_msmt_giin_haan_pesa";
  game["dialog"]["public_event_vehicle_airdrop"] = "dx_br_msmt_giin_haan_peva";
  game["dialog"]["public_event_dna_airdrop"] = "dx_br_msmt_giin_haan_peda";
  game["dialog"]["public_event_jugg_suit_airdrop"] = "dx_br_msmt_giin_haan_peja";
  game["dialog"]["public_event_wonder_weapon_airdrop"] = "dx_br_msmt_giin_haan_peww";
  game["dialog"]["player_wonder_weapon_equipped_proximity_warning"] = "dx_br_msmt_giin_haan_wwpx";
  game["dialog"]["survivor_weapon_upgraded"] = "dx_br_msmt_giin_haan_svwu";
  game["dialog"]["circle_collapse"] = "dx_br_msmt_giin_haan_cico";
  game["dialog"]["zombie_respawns_disabled_soon_survivors"] = "dx_br_msmt_giin_haan_zrds";
  game["dialog"]["zombie_respawns_disabled_soon_zombies"] = "dx_br_msmt_giin_haan_zrdz";
  game["dialog"]["zombie_respawns_disabled_survivors"] = "dx_br_msmt_giin_haan_zrxs";
  game["dialog"]["zombie_respawns_disabled_zombies"] = "dx_br_msmt_giin_haan_zrxz";
  level.var_e9d8bf820ea543c9.dialog = {};
  level.var_e9d8bf820ea543c9.dialog.var_57fd777098624476 = 0;
  level.var_e9d8bf820ea543c9.dialog.var_1535bbfe6970dd05 = [{
    #threshold: 25, #type: "percent", #key: "25perc_infected"}, {
    #threshold: 50, #type: "percent", #key: "50perc_infected"}, {
    #threshold: 75, #type: "percent", #key: "75perc_infected"}, {
    #threshold: 5, #type: "survivors", #key: "5_survivors_remaining"}, {
    #threshold: 3, #type: "survivors", #key: "3_survivors_remaining"}, {
    #threshold: 1, #type: "survivors", #key: "1_survivor_remaining"}];
  level.var_e9d8bf820ea543c9.dialog.var_c55b8f91c88c203a = 0;
  level.var_e9d8bf820ea543c9.dialog.var_a830bff5d787c9a9 = [{
    #threshold: 25, #key: "25perc_dna_collected"}, {
    #threshold: 50, #key: "50perc_dna_collected"}, {
    #threshold: 75, #key: "75perc_dna_collected"}, {
    #threshold: 100, #key: "100perc_dna_collected"}];
}

function function_86e69830b4062c31(dialog, var_16638b9bb24628a4, delay = 0) {
  target = undefined;

  if(isarray(var_16638b9bb24628a4)) {
    target = var_16638b9bb24628a4;
  } else if(isPlayer(var_16638b9bb24628a4)) {
    target = [var_16638b9bb24628a4];
  } else if(isstring(var_16638b9bb24628a4)) {
    target = teams::getteamdata(var_16638b9bb24628a4, "players");
  } else {
    assertmsg("<dev string:x6c>" + dialog + "<dev string:x8c>");
    return;
  }

  br_public::brleaderdialog(dialog, 0, target, 1, delay, undefined, "");
}

function function_ab4e4a2017d89a67() {
  survivor_count = teams::getteamdata("allies", "players").size;
  infected_count = teams::getteamdata("axis", "players").size;
  total_count = survivor_count + infected_count;

  if(total_count <= 0) {
    return;
  }

  var_c402eadfe600a75f = infected_count * 100 / total_count;
  var_b3a396c4ddf75a93 = -1;

  for(i = level.var_e9d8bf820ea543c9.dialog.var_57fd777098624476; i < level.var_e9d8bf820ea543c9.dialog.var_1535bbfe6970dd05.size; i++) {
    entry = level.var_e9d8bf820ea543c9.dialog.var_1535bbfe6970dd05[i];
    valid = 0;

    switch (entry.type) {
      case #"hash_29d064edbf33703a":
        valid = var_c402eadfe600a75f >= entry.threshold;
        break;
      case #"hash_de7c048858d4d584":
        valid = survivor_count <= entry.threshold;
        break;
    }

    if(valid) {
      var_b3a396c4ddf75a93 = i;
    }
  }

  if(var_b3a396c4ddf75a93 < 0) {
    return;
  }

  level.var_e9d8bf820ea543c9.dialog.var_57fd777098624476 = var_b3a396c4ddf75a93 + 1;
  function_86e69830b4062c31(level.var_e9d8bf820ea543c9.dialog.var_1535bbfe6970dd05[var_b3a396c4ddf75a93].key, "allies");
}

function function_5d07eb2290abebcf() {
  if(level.var_e9d8bf820ea543c9.var_3627c224998a23bb <= 0) {
    return;
  }

  var_8ea4668cc65d3668 = level.var_e9d8bf820ea543c9.var_b61d88b8eb479612 * 100 / level.var_e9d8bf820ea543c9.var_3627c224998a23bb;
  var_b3a396c4ddf75a93 = -1;

  for(i = level.var_e9d8bf820ea543c9.dialog.var_c55b8f91c88c203a; i < level.var_e9d8bf820ea543c9.dialog.var_a830bff5d787c9a9.size; i++) {
    if(var_8ea4668cc65d3668 >= level.var_e9d8bf820ea543c9.dialog.var_a830bff5d787c9a9[i].threshold) {
      var_b3a396c4ddf75a93 = i;
    }
  }

  if(var_b3a396c4ddf75a93 < 0) {
    return;
  }

  level.var_e9d8bf820ea543c9.dialog.var_c55b8f91c88c203a = var_b3a396c4ddf75a93 + 1;
  function_86e69830b4062c31(level.var_e9d8bf820ea543c9.dialog.var_a830bff5d787c9a9[var_b3a396c4ddf75a93].key, "allies");
}

function function_5597a9e3b1925cfc() {
  if(level.var_e9d8bf820ea543c9.time_limit < 180) {
    return;
  }

  times = [level.var_e9d8bf820ea543c9.time_limit * 0.5, 300, 60];
  var_ac95f30cc4b95651 = ["match_timer_halftime", "match_timer_five_minutes_left", "match_timer_one_minute_left"];
  var_678d235a8a9c7fcb = gettime() * 0.001;
  var_2f8012fd13af7ff3 = var_678d235a8a9c7fcb + level.var_e9d8bf820ea543c9.time_limit;

  for(i = 0; i < times.size; i++) {
    wait var_2f8012fd13af7ff3 - var_678d235a8a9c7fcb - times[i];
    var_678d235a8a9c7fcb = gettime() * 0.001;
    function_86e69830b4062c31(var_ac95f30cc4b95651[i], level.players);
  }
}

function function_e30f9b2d06b54c66() {
  level.brgametype.var_e61994d389be1cc3 = getdvarint(@ "hash_c40bed1c6c93721c", 0);

  if(level.brgametype.var_e61994d389be1cc3) {
    utility::delaythread(level.framedurationseconds, &namespace_9f3964457e09acb7::function_d95b296cb7d6b294, "saw_airdrop_blight_weapon", &function_37eb1543bf6a4acd, &function_1e8637e9de8e144c, &function_be47d6fad7ac5a99);
  }
}

function init_activities() {
  level endon(#"game_ended");

  if(level.var_c339a4b8c7451a75) {
    return;
  }

  activity_common::function_9fd46b47e0d8481d(13, &function_e9cfbcd076e6aa5e);
  level.var_e9d8bf820ea543c9.var_b2704241e55b5ca5 = activity_instance_common::createactivityinstance("BLIGHT_FINALE", "finale");
  activity_common::function_2dd4f07fa5c3e911("ActivitySuccess", &function_bb5870a6bfcb1d90, "BLIGHT_FINALE");
  activity_common::function_2dd4f07fa5c3e911("ActivityFailure", &function_6408b1de541e8fd1, "BLIGHT_FINALE");
  function_42f5c75c93755894();
  level.var_e9d8bf820ea543c9.var_f3df3e7851ff02a = getdvarint(@ "hash_d8a44c494a3ab3ad", 1);
  level.var_e9d8bf820ea543c9.var_7659fcceeec3dda1 = [];
  level.var_e9d8bf820ea543c9.var_300d6f8744c75f9c = [];
  level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41 = [];
  var_b2ff4a361ac822f5 = level.gametypebundle.var_ae100eea97c7fcc7[#"hash_d0392b6883a8a63b"];
  var_c90586b5c0134950 = var_b2ff4a361ac822f5.activitylist;
  level.var_e9d8bf820ea543c9.var_aaf3e6f20f49660d = [];

  foreach(entry in var_c90586b5c0134950) {
    var_15e05fb26c5838a1 = entry.activity;
    type = var_15e05fb26c5838a1.activitytype;
    var_4c77a551a4b64dcd = getdvarint(hashcat(@ "hash_b4f3f261e9af0fa2", type), 0);

    if(var_4c77a551a4b64dcd) {
      continue;
    }

    var_5537b7783b622b98 = getdvarint(hashcat(@ "hash_20df75384a6f9d79", type), var_15e05fb26c5838a1.var_62b562f8da847626);
    var_c8055debb85181e = getdvarint(hashcat(@ "hash_56f766ffbfe5b93f", type), var_15e05fb26c5838a1.var_38929d9767d427c);
    var_c024105e10188736 = getdvarint(hashcat(@ "hash_16dba23a9bd40b3f", type), var_15e05fb26c5838a1.var_c0cc07294e59e2c);
    var_e3fc2e8fc90e232d = getdvarint(hashcat(@ "hash_86aeeaf1c8d7e5e", type), var_15e05fb26c5838a1.var_f9418c8764ac631b);
    var_5758451b780b91cc = getdvarint(hashcat(@ "hash_99aba1ec0a72881", type), var_15e05fb26c5838a1.var_acb2ecb0fc735ece);
    level.var_e9d8bf820ea543c9.var_aaf3e6f20f49660d[type] = {
      #var_5758451b780b91cc: var_5758451b780b91cc, #var_e3fc2e8fc90e232d: var_e3fc2e8fc90e232d, #var_c024105e10188736: var_c024105e10188736, #var_c8055debb85181e: var_c8055debb85181e, #var_5537b7783b622b98: var_5537b7783b622b98
    };
    level.var_e9d8bf820ea543c9.var_7659fcceeec3dda1[type] = [];
    var_bfdb318ef9079a34 = namespace_9085ae059032a84f::function_d795f5e961e88824(type);

    foreach(name in var_bfdb318ef9079a34) {
      variant = activity_instance_common::createactivityinstance(type, name);
      level.var_e9d8bf820ea543c9.var_7659fcceeec3dda1[type][level.var_e9d8bf820ea543c9.var_7659fcceeec3dda1[type].size] = variant;
      level.var_e9d8bf820ea543c9.var_300d6f8744c75f9c[level.var_e9d8bf820ea543c9.var_300d6f8744c75f9c.size] = variant;
      function_26abe599a8b916bb(variant);
    }
  }

  level function_bb5d187dd7b938ba();

  foreach(entry in var_c90586b5c0134950) {
    level thread function_84469a1c59bdb6bb(entry.activity, level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_be307fd6a7c3f648[entry.activity.activitytype]);
    level thread function_6325e0feaf56d335(entry.activity, level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_ad1fa2b6321474f5[entry.activity.activitytype]);
  }
}

function private function_bb5d187dd7b938ba() {
  flags::function_2f3408423ccc9b2e("initial_spawns_selected");
  level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba = {};
  var_b2ff4a361ac822f5 = level.gametypebundle.var_ae100eea97c7fcc7[#"hash_d0392b6883a8a63b"];
  var_3544ddcee231a636 = var_b2ff4a361ac822f5.generalsettings;
  var_49783ed112e7a24c = getdvarint(@ "hash_40af28432093f2e3", var_3544ddcee231a636.var_fa9403e574847a1);
  var_d8dfdc22d462ef44 = getdvarint(@ "hash_c8758cb17c1c12df", var_3544ddcee231a636.var_59615d2ecdcc195f);
  var_d34fa2d06a50c573 = level.var_e9d8bf820ea543c9.var_300d6f8744c75f9c;
  var_6051ffdbbc260e10 = [];
  var_5c517c0d9e7d09ed = [];
  var_be307fd6a7c3f648 = [];
  var_f9fc19b48d1fc4f1 = [];

  foreach(instance in level.var_e9d8bf820ea543c9.var_300d6f8744c75f9c) {
    foreach(cluster in level.var_e9d8bf820ea543c9.var_aba7c9f65a2bf5f1) {
      if(!cluster.used) {
        continue;
      }

      dist = distance2dsquared(cluster.origin, instance.var_441d26d05f86b224);

      if(dist < squared(var_49783ed112e7a24c)) {
        if(!isDefined(var_f9fc19b48d1fc4f1[instance.type])) {
          var_f9fc19b48d1fc4f1[instance.type] = [];
        }

        var_6051ffdbbc260e10[var_6051ffdbbc260e10.size] = instance;
        var_f9fc19b48d1fc4f1[instance.type][var_f9fc19b48d1fc4f1[instance.type].size] = instance;
        var_d34fa2d06a50c573 = arrayremove(var_d34fa2d06a50c573, instance);
      }
    }
  }

  level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_cd53e10e1f1e74d7 = randomintrange(1, 5);
  var_42e93646acbdd240 = level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_cd53e10e1f1e74d7;
  var_7bd1f382bb3860b3 = [];

  for(i = 0; i < 4; i++) {
    var_696b98d6f248e722 = [];
    level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_696b98d6f248e722[var_42e93646acbdd240] = [];
    var_6afbbcf4dd24af42 = arrayrandomize(level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[var_42e93646acbdd240]);

    for(idx = 0; idx < var_6afbbcf4dd24af42.size; idx++) {
      instance = var_6afbbcf4dd24af42[idx];

      if(!arraycontains(var_d34fa2d06a50c573, instance)) {
        continue;
      }

      if(!isDefined(var_be307fd6a7c3f648[instance.type])) {
        var_be307fd6a7c3f648[instance.type] = [];
      }

      if(!isDefined(var_f9fc19b48d1fc4f1[instance.type])) {
        var_f9fc19b48d1fc4f1[instance.type] = [];
      }

      if(!isDefined(var_7bd1f382bb3860b3[instance.type])) {
        var_7bd1f382bb3860b3[instance.type] = 0;
      }

      if(!isDefined(var_696b98d6f248e722[instance.type])) {
        var_696b98d6f248e722[instance.type] = 0;
      }

      if(!isDefined(level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_696b98d6f248e722[var_42e93646acbdd240][instance.type])) {
        level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_696b98d6f248e722[var_42e93646acbdd240][instance.type] = 0;
      }

      if(var_7bd1f382bb3860b3[instance.type] >= level.var_e9d8bf820ea543c9.var_aaf3e6f20f49660d[instance.type].var_c8055debb85181e) {
        var_6051ffdbbc260e10[var_6051ffdbbc260e10.size] = instance;
        var_f9fc19b48d1fc4f1[instance.type][var_f9fc19b48d1fc4f1[instance.type].size] = instance;
        var_d34fa2d06a50c573 = arrayremove(var_d34fa2d06a50c573, instance);
        continue;
      }

      if(var_696b98d6f248e722[instance.type] >= level.var_e9d8bf820ea543c9.var_aaf3e6f20f49660d[instance.type].var_e3fc2e8fc90e232d) {
        var_6051ffdbbc260e10[var_6051ffdbbc260e10.size] = instance;
        var_f9fc19b48d1fc4f1[instance.type][var_f9fc19b48d1fc4f1[instance.type].size] = instance;
        var_d34fa2d06a50c573 = arrayremove(var_d34fa2d06a50c573, instance);
        continue;
      }

      if(var_5c517c0d9e7d09ed.size == 0) {
        var_5c517c0d9e7d09ed[var_5c517c0d9e7d09ed.size] = instance;
        var_be307fd6a7c3f648[instance.type][var_be307fd6a7c3f648[instance.type].size] = instance;
        var_d34fa2d06a50c573 = arrayremove(var_d34fa2d06a50c573, instance);
        var_7bd1f382bb3860b3[instance.type]++;
        var_696b98d6f248e722[instance.type]++;
        level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_696b98d6f248e722[var_42e93646acbdd240][instance.type]++;
        continue;
      }

      var_6c697f031ddf2edf = 0;

      foreach(var_269d36df8a77f67f in var_5c517c0d9e7d09ed) {
        var_222cd977387f3329 = distance2dsquared(var_269d36df8a77f67f.var_441d26d05f86b224, instance.var_441d26d05f86b224);

        if(var_222cd977387f3329 < squared(var_d8dfdc22d462ef44)) {
          var_6c697f031ddf2edf = 1;
          break;
        }
      }

      if(var_6c697f031ddf2edf) {
        var_6051ffdbbc260e10[var_6051ffdbbc260e10.size] = instance;
        var_f9fc19b48d1fc4f1[instance.type][var_f9fc19b48d1fc4f1[instance.type].size] = instance;
        var_d34fa2d06a50c573 = arrayremove(var_d34fa2d06a50c573, instance);
        continue;
      }

      var_5c517c0d9e7d09ed[var_5c517c0d9e7d09ed.size] = instance;
      var_be307fd6a7c3f648[instance.type][var_be307fd6a7c3f648[instance.type].size] = instance;
      var_7bd1f382bb3860b3[instance.type]++;
      var_696b98d6f248e722[instance.type]++;
      level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_696b98d6f248e722[var_42e93646acbdd240][instance.type]++;
    }

    var_42e93646acbdd240++;

    if(var_42e93646acbdd240 > 4) {
      var_42e93646acbdd240 = 1;
    }
  }

  level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_7bd1f382bb3860b3 = arraycopy(var_7bd1f382bb3860b3);
  level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_6051ffdbbc260e10 = arraycopy(var_6051ffdbbc260e10);
  level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_f9fc19b48d1fc4f1 = arraycopy(var_f9fc19b48d1fc4f1);
  level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_5c517c0d9e7d09ed = arraycopy(var_5c517c0d9e7d09ed);
  level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_be307fd6a7c3f648 = arraycopy(var_be307fd6a7c3f648);

  foreach(type, var_56ebe0a71791e375 in var_7bd1f382bb3860b3) {
    if(var_56ebe0a71791e375 < level.var_e9d8bf820ea543c9.var_aaf3e6f20f49660d[type].var_5537b7783b622b98) {
      function_1c715140bb66dc3d(type);
    }
  }

  if(!level.var_e9d8bf820ea543c9.var_3137b835d4dac91f) {
    foreach(type, data in level.var_e9d8bf820ea543c9.var_aaf3e6f20f49660d) {
      if(data.var_c024105e10188736) {
        if(!isDefined(level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_ad1fa2b6321474f5)) {
          level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_ad1fa2b6321474f5 = [];
        }

        if(!isDefined(level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_ad1fa2b6321474f5[type])) {
          level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_ad1fa2b6321474f5[type] = [];
        }

        if(level.var_e9d8bf820ea543c9.var_aaf3e6f20f49660d[type].var_5758451b780b91cc) {
          foreach(instance in level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_be307fd6a7c3f648[type]) {
            level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_ad1fa2b6321474f5[type][level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_ad1fa2b6321474f5[type].size] = instance.var_92d44ce3003a3b22;
          }

          foreach(instance in level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_f9fc19b48d1fc4f1[type]) {
            if(instance.state != "Active") {
              activity_instance_common::function_9aeeabe50fc9cc3e(instance);
            }
          }

          continue;
        }

        level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_ad1fa2b6321474f5[type] = level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_f9fc19b48d1fc4f1[type];
      }
    }
  }

  function_b46176641d013e85();
}

function private function_1c715140bb66dc3d(activity_type) {
  var_b2ff4a361ac822f5 = level.gametypebundle.var_ae100eea97c7fcc7[#"hash_d0392b6883a8a63b"];
  var_3544ddcee231a636 = var_b2ff4a361ac822f5.generalsettings;
  var_d8dfdc22d462ef44 = getdvarint(@ "hash_c8758cb17c1c12df", var_3544ddcee231a636.var_59615d2ecdcc195f);
  var_2342d19d5b0f9ddf = 0;
  var_673a1cd19e9213ae = 10;
  var_42e93646acbdd240 = level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_cd53e10e1f1e74d7;

  while(var_2342d19d5b0f9ddf < var_673a1cd19e9213ae && level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_7bd1f382bb3860b3[activity_type] < level.var_e9d8bf820ea543c9.var_aaf3e6f20f49660d[activity_type].var_5537b7783b622b98) {
    var_2342d19d5b0f9ddf++;
    var_d8dfdc22d462ef44 -= 500 * var_2342d19d5b0f9ddf;
    var_d8dfdc22d462ef44 = max(1, var_d8dfdc22d462ef44);

    for(i = 0; i < 4; i++) {
      if(level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_7bd1f382bb3860b3[activity_type] >= level.var_e9d8bf820ea543c9.var_aaf3e6f20f49660d[activity_type].var_5537b7783b622b98) {
        break;
      }

      var_6afbbcf4dd24af42 = arrayrandomize(level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[var_42e93646acbdd240]);

      for(idx = 0; idx < var_6afbbcf4dd24af42.size; idx++) {
        if(level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_7bd1f382bb3860b3[activity_type] >= level.var_e9d8bf820ea543c9.var_aaf3e6f20f49660d[activity_type].var_5537b7783b622b98) {
          break;
        }

        instance = var_6afbbcf4dd24af42[idx];

        if(arraycontains(level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_be307fd6a7c3f648[activity_type], instance) || instance.type != activity_type) {
          continue;
        }

        if(!isDefined(level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_7bd1f382bb3860b3[instance.type])) {
          level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_7bd1f382bb3860b3[instance.type] = 0;
        }

        if(!isDefined(level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_696b98d6f248e722[var_42e93646acbdd240][instance.type])) {
          level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_696b98d6f248e722[var_42e93646acbdd240][instance.type] = 0;
        }

        if(level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_7bd1f382bb3860b3[instance.type] >= level.var_e9d8bf820ea543c9.var_aaf3e6f20f49660d[instance.type].var_c8055debb85181e) {
          continue;
        }

        if(level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_696b98d6f248e722[var_42e93646acbdd240][instance.type] >= level.var_e9d8bf820ea543c9.var_aaf3e6f20f49660d[instance.type].var_e3fc2e8fc90e232d) {
          continue;
        }

        var_6c697f031ddf2edf = 0;

        foreach(var_269d36df8a77f67f in level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_5c517c0d9e7d09ed) {
          var_222cd977387f3329 = distance2dsquared(var_269d36df8a77f67f.var_441d26d05f86b224, instance.var_441d26d05f86b224);

          if(var_222cd977387f3329 < squared(var_d8dfdc22d462ef44)) {
            var_6c697f031ddf2edf = 1;
            break;
          }
        }

        if(var_6c697f031ddf2edf) {
          continue;
        }

        level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_5c517c0d9e7d09ed[level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_5c517c0d9e7d09ed.size] = instance;
        level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_be307fd6a7c3f648[instance.type][level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_be307fd6a7c3f648[instance.type].size] = instance;
        level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_6051ffdbbc260e10 = arrayremove(level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_6051ffdbbc260e10, instance);
        level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_f9fc19b48d1fc4f1[instance.type] = arrayremove(level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_f9fc19b48d1fc4f1[instance.type], instance);
        level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_7bd1f382bb3860b3[instance.type]++;
        level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_696b98d6f248e722[var_42e93646acbdd240][instance.type]++;
      }

      var_42e93646acbdd240++;

      if(var_42e93646acbdd240 > 4) {
        var_42e93646acbdd240 = 1;
      }
    }

    waitframe();
  }
}

function private function_26abe599a8b916bb(activity_instance) {
  var_bc82a85600570711 = (0, 0, 0);
  var_b85216ee45ee6071 = (0, 0, activity_instance.var_441d26d05f86b224[2]);
  var_93efd9b61314b3c6 = anglesToForward(var_bc82a85600570711);
  var_74f83b5b6f7894d4 = anglestoleft(var_bc82a85600570711);
  var_d6d205347cfe035f = vectorNormalize(var_b85216ee45ee6071 - activity_instance.var_441d26d05f86b224);
  vector_dot = vectordot(var_93efd9b61314b3c6, var_d6d205347cfe035f);
  var_e4c79d7ad773194f = vectordot(var_74f83b5b6f7894d4, var_d6d205347cfe035f);

  if(vector_dot > 0) {
    if(var_e4c79d7ad773194f > 0) {
      quadrant = 3;

      if(!isDefined(level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant])) {
        level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant] = [];
      }

      level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant][level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant].size] = activity_instance;
    } else {
      quadrant = 1;

      if(!isDefined(level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant])) {
        level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant] = [];
      }

      level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant][level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant].size] = activity_instance;
    }
  } else if(var_e4c79d7ad773194f > 0) {
    quadrant = 4;

    if(!isDefined(level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant])) {
      level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant] = [];
    }

    level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant][level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant].size] = activity_instance;
  } else {
    quadrant = 2;

    if(!isDefined(level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant])) {
      level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant] = [];
    }

    level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant][level.var_e9d8bf820ea543c9.var_c9a988d9e3cf0d41[quadrant].size] = activity_instance;
  }

  activity_instance.var_999e39929f655e29 = quadrant;
}

function private function_84469a1c59bdb6bb(var_15e05fb26c5838a1, var_1a8e13a5f7fcac80) {
  level endon(#"game_ended", #"finale_bomb_armed", #"finale_started");
  level endon(#"hash_5a3ae2a0a696ee1f");
  delay = getdvarint(hashcat(@ "hash_3ef3f61394e749e9", var_15e05fb26c5838a1.activitytype), var_15e05fb26c5838a1.var_e718fa46a25a62d1);

  if(delay > 0) {
    flags::function_2f3408423ccc9b2e("infil_complete");
    wait delay;
  } else {
    flags::function_2f3408423ccc9b2e("initial_spawns_selected");
  }

  foreach(instance in var_1a8e13a5f7fcac80) {
    activity_instance_common::function_46135a69bddfec2c(instance);
  }

  if(var_1a8e13a5f7fcac80[0] && isDefined(var_15e05fb26c5838a1.var_550217baa20805bd) && var_15e05fb26c5838a1.var_550217baa20805bd != "") {
    var_1a8e13a5f7fcac80[0] namespace_3192fb6d0258167::function_cb4750c84882dd07(var_15e05fb26c5838a1.var_550217baa20805bd);
  }
}

function private function_6325e0feaf56d335(var_15e05fb26c5838a1, var_2b5558fed446b09) {
  level endon(#"game_ended", #"finale_bomb_armed", #"finale_started");
  level endon(#"hash_5a3ae2a0a696ee1f");

  if(var_2b5558fed446b09.size == 0) {
    return;
  }

  delay = getdvarint(hashcat(@ "hash_3f3f9b2014c2b8ab", var_15e05fb26c5838a1.activitytype), var_15e05fb26c5838a1.var_a470c8290d28af9b);

  if(delay > 0) {
    flags::function_2f3408423ccc9b2e("infil_complete");
    wait delay;
  } else {
    flags::function_2f3408423ccc9b2e("initial_spawns_selected");
  }

  var_8136c02a74d91ff = [];

  foreach(instance in level.activities.instances) {
    if(instance.type == var_15e05fb26c5838a1.activitytype && instance.state == "Active") {
      var_8136c02a74d91ff[var_8136c02a74d91ff.size] = instance;
    }
  }

  var_c024105e10188736 = level.var_e9d8bf820ea543c9.var_aaf3e6f20f49660d[var_15e05fb26c5838a1.activitytype].var_c024105e10188736;
  var_c8055debb85181e = level.var_e9d8bf820ea543c9.var_aaf3e6f20f49660d[var_15e05fb26c5838a1.activitytype].var_c8055debb85181e;
  var_8c2b6450be727420 = min(var_c024105e10188736, var_c8055debb85181e - var_8136c02a74d91ff.size);

  if(var_8c2b6450be727420 > 0) {
    var_2b5558fed446b09 = arrayrandomize(var_2b5558fed446b09);
    var_829607649f7880a = 0;
    var_8a26c962d5504af1 = var_2b5558fed446b09[0];

    for(i = 0; i < var_2b5558fed446b09.size; i++) {
      instance = var_2b5558fed446b09[i];

      if(!activity_instance_common::isactivityinstance(instance)) {
        var_3845f4a3a611804b = 1;

        foreach(var_bb226d50087b5d76 in var_8136c02a74d91ff) {
          if(instance == var_bb226d50087b5d76.var_92d44ce3003a3b22) {
            var_3845f4a3a611804b = 0;
            break;
          }
        }

        if(var_3845f4a3a611804b) {
          instance = activity_instance_common::createactivityinstance(var_15e05fb26c5838a1.activitytype, instance);
          var_8a26c962d5504af1 = instance;
        } else {
          continue;
        }
      }

      instance.var_829607649f7880a = 1;
      activity_instance_common::function_46135a69bddfec2c(instance);
      var_829607649f7880a++;

      if(var_829607649f7880a == var_8c2b6450be727420) {
        break;
      }
    }

    if(var_8a26c962d5504af1 && activity_instance_common::isactivityinstance(var_8a26c962d5504af1) && isDefined(var_15e05fb26c5838a1.var_550217baa20805bd) && var_15e05fb26c5838a1.var_550217baa20805bd != "") {
      var_8a26c962d5504af1 namespace_3192fb6d0258167::function_cb4750c84882dd07(var_15e05fb26c5838a1.var_550217baa20805bd);
    }
  }

  foreach(instance in var_2b5558fed446b09) {
    if(activity_instance_common::isactivityinstance(instance) && instance.state != "Active") {
      activity_instance_common::function_9aeeabe50fc9cc3e(instance);
    }
  }
}

function function_e9cfbcd076e6aa5e(params) {
  conditional_container = params[0];
  activity_instance = params[1];
  types = ["BR_PUBLIC_EVENT_JUGGERNAUT", "BR_PUBLIC_EVENT_RESTOCK", "BLIGHT_CRATE_DROP"];

  if(arraycontains(types, activity_instance.type)) {
    conditional_container::addcondition(conditional_container, &function_c9ba43997feb67bd, []);
  }
}

function private function_c9ba43997feb67bd(player, params) {
  return player.team != "axis";
}

function function_b0c9d22416a3c49a() {
  level thread init_activities();
  flags::gameflaginit("infil_complete", 0);
  flags::gameflaginit("initial_spawns_selected", 0);
  level thread function_218e075c30dcddb2();
  br_infils_util::function_3855f5796f4d2b65();
}

function function_218e075c30dcddb2() {
  flags::gameflagwait("prematch_fade_done");
  function_e058aef95ca4e05a();
  level thread function_2503658c1f77908c();

  if(level.brgametype.var_e61994d389be1cc3) {
    level thread function_bb517f5d695440ab();
  }

  level.disableforfeit = 1;
  level.forceteamassignmentoverride = undefined;
  level callback::add(#"player_death", &on_player_death);
  level callback::add("lootcache_looted", &function_7f1c01552efc241d);
  level callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
  level callback::add(#"hash_d06b059fdd983fc3", &function_df57daa0d3068c2a);
  level callback::add(#"player_damaged", &on_player_damaged);
  level thread function_cd3f04e1b0ac352b();
  level thread function_f8f7965414d843f();
  level thread function_b04d974eaf8775f9();
  level thread function_6005f8ac721eaeb5();
  ai_spawn_director::function_c83497dcedebe189(&on_agent_spawned);
}

function function_f8f7965414d843f() {
  level endon(#"game_ended");
  function_831ed812280386ab();

  for(;;) {
    survivor_count = teams::getteamdata("allies", "players").size;
    infected_count = teams::getteamdata("axis", "players").size;

    if(survivor_count <= 0) {
      level.var_e9d8bf820ea543c9.var_4e0724a077f375d3 = "wipeout";
      level thread[[level.endgame]]("axis");
      return;
    }

    setomnvar("ui_allies_team_size", survivor_count);
    setomnvar("ui_axis_team_size", infected_count);

    if(level.var_e9d8bf820ea543c9.var_65fa2b5d2770cb2d) {
      function_637c8da31eb5180c(survivor_count, infected_count);
    }

    if(level.var_e9d8bf820ea543c9.var_9df63a352b2aee7f) {
      function_a66d00edcfdd324e(survivor_count, infected_count);
    }

    function_ab4e4a2017d89a67();
    wait 1;
  }
}

function private function_831ed812280386ab() {
  level.var_e9d8bf820ea543c9.var_9df63a352b2aee7f = getdvarint(@ "hash_212d1a22bef74d9e", 1) != 0;
  level.var_e9d8bf820ea543c9.var_dc1db3cfbe66b079 = getdvarint(@ "hash_99322a7461f87374", 5);
  level.var_e9d8bf820ea543c9.var_b524628cb475a388 = getdvarint(@ "hash_63b26556962327c8", 60) * 1000;
  level.var_e9d8bf820ea543c9.var_45e4ae07133a674 = getdvarint(@ "hash_c3de8d3d665a020", 180) * 1000;
  level.var_e9d8bf820ea543c9.var_ef07716953661a8c = 0;
  level.var_e9d8bf820ea543c9.var_ba2e087b7fe399a2 = undefined;

  if(!level.var_e9d8bf820ea543c9.var_9df63a352b2aee7f || level.players.size < level.var_e9d8bf820ea543c9.var_dc1db3cfbe66b079) {
    return;
  }

  level thread function_dc452564a0567406();
}

function private function_dc452564a0567406() {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("infil_complete");
  level.var_e9d8bf820ea543c9.var_ba2e087b7fe399a2 = gettime() + level.var_e9d8bf820ea543c9.var_45e4ae07133a674;
}

function private function_a66d00edcfdd324e(survivor_count, infected_count) {
  if(infected_count >= level.var_e9d8bf820ea543c9.var_dc1db3cfbe66b079) {
    return;
  }

  if(!isDefined(level.var_e9d8bf820ea543c9.var_ba2e087b7fe399a2) || survivor_count <= 0) {
    return;
  }

  current_time = gettime();

  if(current_time > level.var_e9d8bf820ea543c9.var_ba2e087b7fe399a2) {
    return;
  }

  if(current_time < level.var_e9d8bf820ea543c9.var_ef07716953661a8c) {
    return;
  }

  squad = function_eda467da940d80b(infected_count);

  if(!isDefined(squad)) {
    return;
  }

  level.var_e9d8bf820ea543c9.var_ef07716953661a8c = current_time + level.var_e9d8bf820ea543c9.var_b524628cb475a388;
  level thread function_227859c7ab91b3a9(squad);
}

function private function_227859c7ab91b3a9(squad) {
  level endon(#"game_ended");
  function_9e11c2208d303f4("infected_minimum_warning", squad.players, 0);
  var_3a5964117be9d1ff = 2.5;
  wait var_3a5964117be9d1ff;

  foreach(player in squad.players) {
    player.var_6cf6bb8f5cd14857 = 1;
    player.var_6fb0d9648c7de9e0 = 1;
    level thread game_utility::fadetoblackforplayer(player, 1, var_3a5964117be9d1ff);
  }

  wait var_3a5964117be9d1ff;

  foreach(player in squad.players) {
    if(isalive(player)) {
      player suicide();
    }
  }
}

function private function_eda467da940d80b(infected_count) {
  Needed = level.var_e9d8bf820ea543c9.var_dc1db3cfbe66b079 - infected_count + 1;
  candidates = [];

  foreach(squad in level.squaddata["allies"]) {
    if(!isDefined(squad)) {
      continue;
    }

    alive_players = [];

    foreach(player in squad.players) {
      if(isalive(player)) {
        alive_players[alive_players.size] = player;
      }
    }

    if(alive_players.size == 0) {
      continue;
    }

    candidates[candidates.size] = {
      #players: alive_players
    };
  }

  if(candidates.size == 0) {
    return;
  }

  best = undefined;

  foreach(candidate in candidates) {
    if(candidate.players.size < Needed) {
      continue;
    }

    if(!isDefined(best) || candidate.players.size < best.players.size) {
      best = candidate;
    }
  }

  if(isDefined(best)) {
    return best;
  }

  foreach(candidate in candidates) {
    if(!isDefined(best) || candidate.players.size > best.players.size) {
      best = candidate;
    }
  }

  return best;
}

function function_b04d974eaf8775f9() {
  level endon(#"game_ended");

  if(!level.timelimit) {
    level.timelimit = level.var_e9d8bf820ea543c9.time_limit;
  }

  gamelogic_mp::pausetimer();
  level waittill(#"infil_complete");
  gamelogic_mp::resumetimer();
  level childthread function_5597a9e3b1925cfc();
  setomnvar("ui_match_timer_hidden", 0);

  if(getdvarint(@ "hash_39478b3f18e1b4af", 0)) {
    return;
  }

  time_to_wait = level.var_e9d8bf820ea543c9.time_limit;
  level.var_e9d8bf820ea543c9.start_time = gettime();

  while(true) {
    result = utility::waittill_any_timeout(time_to_wait, "finale_bomb_armed", "finale_started");

    switch (result) {
      case #"hash_53164ee2dbe50280":
        time_remaining = gamelogic_mp::gettimeremaining();
        var_a44f67a72c6aa4fa = 0;

        if(level.var_e9d8bf820ea543c9.var_a208d7d8cdbeda0) {
          if(time_remaining < level.var_e9d8bf820ea543c9.var_2e8243d05444447a * 1000) {
            var_a44f67a72c6aa4fa = function_d894c3263499d8bb(time_remaining);
          }
        }

        time_to_wait = (time_remaining + var_a44f67a72c6aa4fa) * 0.001;
        break;
      case #"hash_b35e230b014bc9df":
        gamelogic_mp::pausetimer();
        setomnvar("ui_match_timer_hidden", 1);
        return;
      case #"hash_d4dde12b38318c68":
        utility::flag_set("blight_ending");
        level.var_e9d8bf820ea543c9.var_4e0724a077f375d3 = "time";
        level thread[[level.endgame]]("axis");
        return;
    }
  }
}

function function_d894c3263499d8bb(time_remaining) {
  if(level.timelimit == 0) {
    return 0;
  }

  if(!isDefined(level.extratime)) {
    level.extratime = 0;
  }

  var_b484cd1cf481e0e2 = level.var_e9d8bf820ea543c9.var_2e8243d05444447a;
  var_b7c814d77cccdfcb = function_b25817cae82671d3(var_b484cd1cf481e0e2 - time_remaining * 0.001);
  var_5e9c63c8746e7992 = int(var_b484cd1cf481e0e2 * 1000 - time_remaining);
  level.extratime += var_b7c814d77cccdfcb;
  gamelogic_mp::pausetimer();
  gamelogic_mp::resumetimer(var_5e9c63c8746e7992 + time_remaining);
  setomnvar(o "ui_match_extra_time", var_b7c814d77cccdfcb);
  return var_5e9c63c8746e7992;
}

function function_bb517f5d695440ab() {
  level endon(#"game_ended");
  var_3d9dacdb4ec3aae1 = level.var_e9d8bf820ea543c9.var_26d75b7715a707cf;

  for(;;) {
    if(level.var_e9d8bf820ea543c9.var_b61d88b8eb479612 >= var_3d9dacdb4ec3aae1) {
      level.var_e9d8bf820ea543c9.var_43b997b493055a51++;
      var_3d9dacdb4ec3aae1 = (level.var_e9d8bf820ea543c9.var_43b997b493055a51 + 1) * level.var_e9d8bf820ea543c9.var_26d75b7715a707cf;
      crates = namespace_9f3964457e09acb7::function_879c6e5ae52233df("saw_airdrop_blight_weapon", undefined, "allies");

      foreach(crate in crates) {
        function_9449b795b43ccbe0(crate);
      }
    }

    wait 1;
  }
}

function on_player_connect(params) {}

function on_player_death(params) {
  if(params.inflictor.classname == "worldspawn") {
    return;
  }

  if(params.victim.team == "allies") {
    if(params.attacker.team == "axis") {
      challenges::function_37e945722d6497f3(params.attacker, "gametype_blight_human_turned", 1);
    }

    if(level.brgametype.var_13ffbac52ef44379) {
      level thread squad_wipe_streak::function_7f9f39bdef5ccab9(params.victim);
    }

    if(level.var_e9d8bf820ea543c9.var_3459ea044f2c17a && params.meansofdeath != "MOD_SUICIDE") {
      foreach(data in params.victim.attackerdata) {
        if(data.var_2a11f150d0e7dca4 > 0 && !data.downedby) {
          continue;
        }

        if(data.var_2a11f150d0e7dca4 == 0 && data.killedby) {
          continue;
        }

        if(data.downedby && data.killedby) {
          continue;
        }

        if(isDefined(data.damage)) {
          if(data.damage >= 70) {
            bonusmagnitude = 2;
          } else if(data.damage >= 35) {
            bonusmagnitude = 1;
          }
        }

        data.attackerent thread gamescore::processassist(params.victim, params.objweapon, bonusmagnitude, data.damage);
      }
    }
  }
}

function function_124cb988feaa92bf(params) {
  if(params.victim.team == "axis" && !level.var_e9d8bf820ea543c9.var_62e093c366f2a38b) {
    quantity = level.var_e9d8bf820ea543c9.var_fcbdf6efd84e7e83;
    itemname = item_currency::function_a3eadb2d3c329589("dna_sample", quantity);
    return [{
      #quantity: quantity, #itemname: itemname
    }];
  }

  return [];
}

function function_7f1c01552efc241d(params) {
  if(params.player.team == "allies") {
    quantity = level.var_e9d8bf820ea543c9.var_c08710cff86ce264;
    item_name = item_currency::function_a3eadb2d3c329589("dna_sample", quantity);
    common_item::function_57b88e025e5fb03e(item_name, quantity, params.spawnoptions);
  }
}

function on_agent_spawned(agent, requestid, data) {
  agent.health = level.var_e9d8bf820ea543c9.var_f1569c16a29ffcbf;

  if(!data.ambient) {
    return;
  }

  var_81a5a78b4d1c8ec = utility::random_weighted(level.var_e9d8bf820ea543c9.var_fc6261768b030b78, level.var_e9d8bf820ea543c9.var_95b2260ee357c0bd);
  agent zombie_utils::function_a8ce00e0448cb6f0(var_81a5a78b4d1c8ec, "zombie_movement_type", 1);
}

function private function_6005f8ac721eaeb5() {
  level endon(#"game_ended");
  level.var_e9d8bf820ea543c9.var_5a03b54a5f809f51 = [{
    #weights: [50, 45, 5, 0], #health: 150, #time: 0
  }, {
    #weights: [35, 50, 15, 0], #health: 200, #time: 300
  }, {
    #weights: [0, 25, 50, 25], #health: 300, #time: 900
  }];
  level.var_e9d8bf820ea543c9.var_fc6261768b030b78 = ["walk", "run", "sprint", "super_sprint"];
  level.var_e9d8bf820ea543c9.var_95b2260ee357c0bd = arraycopy(level.var_e9d8bf820ea543c9.var_5a03b54a5f809f51[0].weights, 0);
  level.var_e9d8bf820ea543c9.var_f1569c16a29ffcbf = level.var_e9d8bf820ea543c9.var_5a03b54a5f809f51[0].health;
  level.var_e9d8bf820ea543c9.var_79fcf1b00922dc8b = 0;
  start_time = gettime();

  while(true) {
    wait 10;
    var_f5ec2e43f6cfeea0 = (gettime() - start_time) * 0.001;

    if(function_88edd6bcd9ca78b2(var_f5ec2e43f6cfeea0)) {
      break;
    }
  }
}

function private function_88edd6bcd9ca78b2(var_f5ec2e43f6cfeea0) {
  keyframes = level.var_e9d8bf820ea543c9.var_5a03b54a5f809f51;

  while(level.var_e9d8bf820ea543c9.var_79fcf1b00922dc8b < keyframes.size - 1 && var_f5ec2e43f6cfeea0 >= keyframes[level.var_e9d8bf820ea543c9.var_79fcf1b00922dc8b + 1].time) {
    level.var_e9d8bf820ea543c9.var_79fcf1b00922dc8b++;
  }

  var_376496f970e76851 = level.var_e9d8bf820ea543c9.var_79fcf1b00922dc8b;

  if(var_376496f970e76851 >= keyframes.size - 1) {
    var_43abbec57beacb5b = keyframes[keyframes.size - 1];
    level.var_e9d8bf820ea543c9.var_95b2260ee357c0bd = arraycopy(var_43abbec57beacb5b.weights, 0);
    level.var_e9d8bf820ea543c9.var_f1569c16a29ffcbf = var_43abbec57beacb5b.health;
    return true;
  }

  from = keyframes[var_376496f970e76851];
  to = keyframes[var_376496f970e76851 + 1];
  frac = math::lerp_fraction(from.time, to.time, var_f5ec2e43f6cfeea0);
  level.var_e9d8bf820ea543c9.var_f1569c16a29ffcbf = function_b25817cae82671d3(math::lerp(from.health, to.health, frac));

  for(i = 0; i < level.var_e9d8bf820ea543c9.var_fc6261768b030b78.size; i++) {
    level.var_e9d8bf820ea543c9.var_95b2260ee357c0bd[i] = function_b25817cae82671d3(math::lerp(from.weights[i], to.weights[i], frac));
  }

  return false;
}

function function_8c5e06ee1e60aeb7(params) {
  if(params.victim.var_a211faaaf743616 || !isPlayer(params.eattacker)) {
    return;
  }

  if(randomint(101) > 25) {
    return;
  }

  quantity = level.var_e9d8bf820ea543c9.var_2653eb09f0d23bbf;
  spawn_options = common_item::function_b5f9898fe07a29f9(params.victim);
  item_name = item_currency::function_a3eadb2d3c329589("dna_sample", quantity);
  common_item::function_57b88e025e5fb03e(item_name, quantity, spawn_options);
}

function function_ee0f54cba034e45b(player) {
  return true;
}

function function_55afff28bffb52d4(player) {
  return false;
}

function function_6ebc44048f38fc94(deathdata) {
  return deathdata.victim.team == "allies";
}

function function_4625a17a2b7eddcf(player) {
  return flags::gameflag("prematch_done");
}

function function_e63b08cdf3694f0f(team) {
  return false;
}

function function_9f5630ad6d7a503b(death_data, final_death) {
  if(!flags::gameflag("prematch_done")) {
    return false;
  }

  if(level.gameended || utility::flag("blight_ending")) {
    death_data.victim thread br_spectate::spawnspectator(death_data, 1, 0);
    return false;
  }

  var_6f730d714708f0af = function_c0163e1578ea09b0();
  thread function_b3283af49c10d434("axis", var_6f730d714708f0af, self.var_6cf6bb8f5cd14857);
  return true;
}

function function_e81ea78b68a99fed() {
  level thread function_cdf1070dc65f3d83();
}

function private function_8499ed0926316541(var_52f9bd64feef6c51, group_size) {
  var_2268f11e5e8b2b5a = [];
  buckets = [];

  for(i = group_size - 1; i > 0; i--) {
    buckets[i] = [];
  }

  foreach(squad in var_52f9bd64feef6c51) {
    if(squad.players.size >= group_size) {
      var_2268f11e5e8b2b5a[var_2268f11e5e8b2b5a.size] = {
        #players: squad.players
      };
      continue;
    }

    if(squad.players.size > 0) {
      buckets[squad.players.size][buckets[squad.players.size].size] = squad;
    }
  }

  next = [];

  for(size = 1; size < group_size; size++) {
    if(isDefined(buckets[size])) {
      buckets[size] = arrayrandomize(buckets[size]);
    }

    next[size] = 0;
  }

  var_564dc86c0a0e7be = [];

  for(;;) {
    var_cc6f31f9e6ee6052 = 0;

    for(size = group_size - 1; size >= 1; size--) {
      if(isDefined(buckets[size]) && next[size] < buckets[size].size) {
        var_cc6f31f9e6ee6052 = size;
        break;
      }
    }

    if(var_cc6f31f9e6ee6052 == 0) {
      break;
    }

    var_25607de04ffff6f0 = [];

    foreach(player in buckets[var_cc6f31f9e6ee6052][next[var_cc6f31f9e6ee6052]].players) {
      var_25607de04ffff6f0[var_25607de04ffff6f0.size] = player;
    }

    next[var_cc6f31f9e6ee6052]++;
    remaining = group_size - var_25607de04ffff6f0.size;

    for(var_c6f57fdb6f0086d1 = remaining; var_c6f57fdb6f0086d1 >= 1; var_c6f57fdb6f0086d1--) {
      while(var_c6f57fdb6f0086d1 <= remaining && isDefined(buckets[var_c6f57fdb6f0086d1]) && next[var_c6f57fdb6f0086d1] < buckets[var_c6f57fdb6f0086d1].size) {
        foreach(player in buckets[var_c6f57fdb6f0086d1][next[var_c6f57fdb6f0086d1]].players) {
          var_25607de04ffff6f0[var_25607de04ffff6f0.size] = player;
        }

        next[var_c6f57fdb6f0086d1]++;
        remaining = group_size - var_25607de04ffff6f0.size;
      }
    }

    if(var_25607de04ffff6f0.size < group_size) {
      var_564dc86c0a0e7be[var_564dc86c0a0e7be.size] = {
        #players: var_25607de04ffff6f0
      };
      continue;
    }

    var_2268f11e5e8b2b5a[var_2268f11e5e8b2b5a.size] = {
      #players: var_25607de04ffff6f0
    };
  }

  return {
    #var_564dc86c0a0e7be: var_564dc86c0a0e7be, #var_57df5bc9610becc4: var_2268f11e5e8b2b5a
  };
}

function function_3f8eb87f855a3b12(group_size, var_c4e8ac3e0f06a0db) {
  squads = [];

  foreach(squad in level.squaddata["allies"]) {
    if(getdvarint(@ "hash_926883e2c429851a", 0)) {
      skip = 0;

      foreach(player in squad.players) {
        if(isbot(player) || player isplayerheadless()) {
          skip = 1;
          break;
        }
      }

      if(skip) {
        continue;
      }
    }

    squads[squads.size] = squad;
  }

  var_6ed21c51e2e18aa8 = function_8499ed0926316541(squads, group_size);
  var_2268f11e5e8b2b5a = var_6ed21c51e2e18aa8.var_57df5bc9610becc4;
  var_b7084280e7c81564 = getdvarint(@ "hash_200e1eff7c87cab2", 1);
  var_d5cadca02bc215ea = var_2268f11e5e8b2b5a.size * group_size > var_c4e8ac3e0f06a0db;

  if(!var_b7084280e7c81564 || !var_d5cadca02bc215ea) {
    var_2268f11e5e8b2b5a = arraycombine(var_2268f11e5e8b2b5a, var_6ed21c51e2e18aa8.var_564dc86c0a0e7be);
  }

  var_2268f11e5e8b2b5a = arrayrandomize(var_2268f11e5e8b2b5a);
  infected = [];

  for(i = 0; i < var_2268f11e5e8b2b5a.size && infected.size < var_c4e8ac3e0f06a0db; i++) {
    foreach(player in var_2268f11e5e8b2b5a[i].players) {
      infected[infected.size] = player;
    }
  }

  return infected;
}

function function_cdf1070dc65f3d83() {
  flags::gameflagset("prematch_fade_done");
  function_5b29239c7d7841e9();
  function_827d2127e7621f7d();
  level.gamemodebundle.var_6e029a8992f30541 = 1;
  level.forcegivesuper = &item_super::function_ea946b46f6cd671f;
  level.gametypebundle.prematchsuper = "none";
  players = teams::getteamdata("allies", "players");
  group_size = squad_utility::function_9599490322af9407();
  infected_count = getdvarint(@ "hash_6c464fec50c98c06", 8);
  var_e11e13b966667bd2 = getdvarint(@ "hash_c66d175e5ad1fbbd", 1);

  switch (var_e11e13b966667bd2) {
    case 1:
      infected = function_3f8eb87f855a3b12(group_size, infected_count);
      humans = arrayremove(players, infected);
      break;
    case 2:
      humans = utility::array_slice_random(players, infected_count);
      infected = arrayremove(players, humans);
      break;
    case 0:
    default:
      humans = players;
      infected = [];
      break;
  }

  if(humans.size == 0 && infected.size > 0) {
    candidates = infected;

    if(candidates.size > 1) {
      candidates = arrayremove(candidates, level.player);
    }

    var_389f4713c25e206e = utility::array_random(candidates);
    humans[humans.size] = var_389f4713c25e206e;
    infected = arrayremove(infected, var_389f4713c25e206e);
  }

  if(getdvarint(@ "hash_ec7ec67c705ad147", 0) && !arraycontains(infected, level.player)) {
    infected[infected.size] = level.player;
    humans = arrayremove(humans, level.player);
  }

  level.var_e9d8bf820ea543c9.var_8cb18e7257da6a2b = arraycopy(infected);
  utility::array_thread(level.players, &common_item::function_8d9d36a5c7542cab, 1);

  if(!level.br_infils_disabled) {
    var_18a0c7ef4f7fad83 = arrayrandomize(level.var_e9d8bf820ea543c9.var_19d6c645f3884bd["blight_infected_scene"]);
    assert(infected.size <= var_18a0c7ef4f7fad83.size, "<dev string:x9f>" + var_18a0c7ef4f7fad83.size + "<dev string:xe6>" + infected.size + "<dev string:xf3>");

    foreach(idx, player in infected) {
      base = var_18a0c7ef4f7fad83[idx % var_18a0c7ef4f7fad83.size];
      scene_root = {
        #angles: base.angles, #origin: base.origin
      };
      player thread function_cf9f42d55c1b0b3e(base.script_scenescriptbundle, scene_root);
    }

    function_251d50cc62b19c98(humans);
  } else {
    foreach(player in infected) {
      scene_root = {
        #angles: player.angles, #origin: player.origin
      };
      player thread function_cf9f42d55c1b0b3e(utility::array_random(level.var_e9d8bf820ea543c9.var_94dc8e8b32f90fdb), scene_root);
    }

    foreach(player in humans) {
      player thread function_7505a4087bf69526({
        #angles: player.angles, #origin: player.origin
      });
    }
  }

  flags::gameflagset("initial_spawns_selected");
  wait 10;
  level.var_e9d8bf820ea543c9.var_26dc92ca3c027a03 = gettime();
  flags::gameflagset("infil_complete");
  function_86e69830b4062c31("gametype_giant_infected_name", humans);
  function_86e69830b4062c31("gametype_giant_infected_desc", humans, 1);
  wait 3;
  function_2c4cbdc176aed4cc();
  level thread function_18db07862a1fa985("match_state_live");
  level thread function_1a55252685d6a95e();
}

function private function_9598743e75c66e94(players) {
  var_c6cf4b680826df39 = [];

  foreach(player in players) {
    if(!isDefined(var_c6cf4b680826df39[player.sessionsquadid])) {
      var_c6cf4b680826df39[player.sessionsquadid] = [];
    }

    var_c6cf4b680826df39[player.sessionsquadid][var_c6cf4b680826df39[player.sessionsquadid].size] = player;
  }

  squads = [];

  foreach(var_52953c60362d0e99 in var_c6cf4b680826df39) {
    squads[squads.size] = {
      #players: var_52953c60362d0e99
    };
  }

  return squads;
}

function function_251d50cc62b19c98(humans) {
  group_size = squad_utility::function_9599490322af9407();
  squads = function_9598743e75c66e94(humans);
  var_6ed21c51e2e18aa8 = function_8499ed0926316541(squads, group_size);
  var_633cf7a51a80acf0 = arraycombine(var_6ed21c51e2e18aa8.var_57df5bc9610becc4, var_6ed21c51e2e18aa8.var_564dc86c0a0e7be);
  var_633cf7a51a80acf0 = arrayrandomize(var_633cf7a51a80acf0);
  var_b4b8c6fa16246385 = getdvarint(@ "hash_ed7dc3fd9ec56671", 1);

  if(var_b4b8c6fa16246385) {
    clusters = [];

    foreach(spawn_point in level.var_e9d8bf820ea543c9.var_19d6c645f3884bd["blight_infil_spawn"]) {
      if(!isDefined(clusters[spawn_point.script_noteworthy])) {
        clusters[spawn_point.script_noteworthy] = [];
      }

      clusters[spawn_point.script_noteworthy][clusters[spawn_point.script_noteworthy].size] = spawn_point;
    }

    clusters = arrayrandomize(clusters);
    var_bf2175812079f8bb = 0;
    var_9fd91b9e801f009a = 0;
    spawns = arrayrandomize(clusters[0]);

    foreach(group_index, group in var_633cf7a51a80acf0) {
      function_f2d1bdbcce55b8be(group.players, spawns[var_9fd91b9e801f009a]);
      var_9fd91b9e801f009a++;

      if(var_9fd91b9e801f009a >= spawns.size) {
        var_919993071023fb97 = group_index == var_633cf7a51a80acf0.size - 1;
        var_ef1943a4773a65be = var_bf2175812079f8bb == clusters.size - 1;
        assert(var_919993071023fb97 || !var_ef1943a4773a65be, "<dev string:xf6>");
        var_bf2175812079f8bb++;
        spawns = arrayrandomize(clusters[var_bf2175812079f8bb]);
        var_9fd91b9e801f009a = 0;
      }
    }
  } else {
    spawns = arrayrandomize(level.var_e9d8bf820ea543c9.var_19d6c645f3884bd["blight_infil_spawn"]);
    var_9fd91b9e801f009a = 0;

    foreach(group_index, group in var_633cf7a51a80acf0) {
      function_f2d1bdbcce55b8be(group.players, spawns[var_9fd91b9e801f009a]);
      var_9fd91b9e801f009a++;
      var_919993071023fb97 = group_index == var_633cf7a51a80acf0.size - 1;
      var_eb422fc2cda7dfdb = var_9fd91b9e801f009a == spawns.size - 1;
      assert(var_919993071023fb97 || !var_eb422fc2cda7dfdb, "<dev string:xf6>");
    }
  }

  var_2a35fef81ecc5b99 = [];

  foreach(idx, cluster in clusters) {
    var_31ebc537d891bb1f = (0, 0, 0);

    foreach(spawn_point in cluster) {
      var_31ebc537d891bb1f += spawn_point.origin;
    }

    var_31ebc537d891bb1f /= cluster.size;
    var_5c7ecdf99ebf5770 = {
      #used: idx <= var_bf2175812079f8bb, #name: idx, #origin: var_31ebc537d891bb1f
    };
    function_3719622570eab651(var_5c7ecdf99ebf5770);
    var_2a35fef81ecc5b99[var_2a35fef81ecc5b99.size] = var_5c7ecdf99ebf5770;
  }

  level.var_e9d8bf820ea543c9.var_aba7c9f65a2bf5f1 = arraycopy(var_2a35fef81ecc5b99);
}

function private function_f2d1bdbcce55b8be(players, spawn_point) {
  foreach(slot, player in players) {
    function_2b3821ec5ae28a59(player, spawn_point, slot);
  }
}

function private function_2b3821ec5ae28a59(player, spawn_point, slot) {
  origin = spawn_point.origin;
  angles = spawn_point.angles;
  offset = anglesToForward(angles) * 50;
  offset = rotatevector(offset, (0, -15 + slot * 90, 0));
  origin += offset;
  origin = br_public::droptogroundmultitrace(origin, 100);
  player thread function_7505a4087bf69526({
    #angles: angles, #origin: origin
  });
}

function private function_3719622570eab651(cluster) {
  var_bc82a85600570711 = (0, 0, 0);
  var_b85216ee45ee6071 = (0, 0, cluster.origin[2]);
  var_93efd9b61314b3c6 = anglesToForward(var_bc82a85600570711);
  var_74f83b5b6f7894d4 = anglestoleft(var_bc82a85600570711);
  var_d6d205347cfe035f = vectorNormalize(var_b85216ee45ee6071 - cluster.origin);
  vector_dot = vectordot(var_93efd9b61314b3c6, var_d6d205347cfe035f);
  var_e4c79d7ad773194f = vectordot(var_74f83b5b6f7894d4, var_d6d205347cfe035f);

  if(vector_dot > 0) {
    if(var_e4c79d7ad773194f > 0) {
      quadrant = 3;
    } else {
      quadrant = 1;
    }
  } else if(var_e4c79d7ad773194f > 0) {
    quadrant = 4;
  } else {
    quadrant = 2;
  }

  cluster.var_999e39929f655e29 = quadrant;
}

function function_827d2127e7621f7d() {
  foreach(blocker in level.var_e9d8bf820ea543c9.var_19d6c645f3884bd["blight_ambient_spawn_blocker"]) {
    function_1c4c7ef874191be2("blight_infil", blocker.origin, blocker.radius, 1);
  }

  utility::delaycall(60, &function_314a16bd86565779);
}

function function_314a16bd86565779() {
  function_71799ce2c69ce5a9("blight_infil");
}

function function_973f1d933bdf1237(params) {
  return "allies";
}

function private function_7b660176bcb5f641(winner, var_88ecad960a09d6fa) {
  var_22392512aa68e918 = winner == "allies" ? "survivors_win" : "zombies_win";
  game["dialog"]["team_loss"] = undefined;
  function_86e69830b4062c31(var_22392512aa68e918, level.players, 2);
  level thread function_5b29239c7d7841e9();
  survivor_count = teams::getteamdata("allies", "players").size;
  infected_count = teams::getteamdata("axis", "players").size;
  elapsed_time = (gettime() - level.var_e9d8bf820ea543c9.start_time) * 0.001;
  eventparams = [];
  eventparams[eventparams.size] = "match_end_reason";
  eventparams[eventparams.size] = level.var_e9d8bf820ea543c9.var_4e0724a077f375d3;
  eventparams[eventparams.size] = "survivor_count";
  eventparams[eventparams.size] = survivor_count;
  eventparams[eventparams.size] = "infected_count";
  eventparams[eventparams.size] = infected_count;
  eventparams[eventparams.size] = "dna_collected";
  eventparams[eventparams.size] = level.var_e9d8bf820ea543c9.var_b61d88b8eb479612;
  eventparams[eventparams.size] = "time_elapsed_seconds";
  eventparams[eventparams.size] = elapsed_time;
  dlog_recordevent("dlog_event_blight_game_ended", eventparams);
}

function private function_8f261015e4f861ae(winner) {
  var_41c06f7771b6d563 = teams::getfriendlyplayers(winner, 0);
  var_1b4360c1127d7b11 = teams::getenemyplayers(winner, 0);
  var_ca079f0038cca1c5 = gamelogic_mp::getbrendsplashpostgamestate();

  foreach(player in var_41c06f7771b6d563) {
    player setclientomnvar("ui_br_player_position", 1);
    player setclientomnvar("post_game_state", var_ca079f0038cca1c5);
    player setclientomnvar("ui_br_end_game_splash_type", 1);
  }

  foreach(player in var_1b4360c1127d7b11) {
    player setclientomnvar("ui_br_player_position", 2);
    player setclientomnvar("post_game_state", var_ca079f0038cca1c5);
    player setclientomnvar("ui_br_end_game_splash_type", 1);
  }
}

function function_b3283af49c10d434(target_team, spawn_point, var_e69562235889eed7 = 0) {
  assert(isDefined(self), "<dev string:x123>");
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");
  player notify(#"hash_d0f2eb189feee4b8");
  player.var_1be091ba55db848e = "blight";
  respawnstruct = function_28d55e4634552238(target_team, var_e69562235889eed7);
  var_2c3a974c7421fb74 = target_team == "axis" ? level.var_e9d8bf820ea543c9.var_e4b282a855625dd5 : undefined;
  player br_spawnrespawn::br_doingrespawn(var_2c3a974c7421fb74, respawnstruct, spawn_point);
}

function function_28d55e4634552238(target_team, var_e69562235889eed7 = 0) {
  rs = br_spawnrespawn::function_1ecfc7c6647ddf97();
  rs br_spawnrespawn::function_ffd4cf4c20eae881(&function_c3ab5a8acb841dfc);
  rs br_spawnrespawn::function_b9b32e1004a183cb(&function_d6d2d6300c8c2898);
  rs br_spawnrespawn::function_ecc6ed28c3fae86b(&function_f7ee3315cdf0f422);
  rs br_spawnrespawn::function_7275e4fc001d486a(&function_e40506ebbeaa8031);
  rs.optparams.target_team = target_team;
  rs.optparams.var_e69562235889eed7 = var_e69562235889eed7;

  if(var_e69562235889eed7) {
    rs.var_a0a01a52bcfcfd1c = 1;
    rs.var_2c83bdee0e9be99c = 1;
  }

  return rs;
}

function function_c3ab5a8acb841dfc(optparams) {
  target_team = optparams.target_team;

  if(self.team != target_team) {
    if(self.team == "allies" && target_team == "axis") {
      function_e350c0052f866283("converted_to_zombie");
    }

    self setclientomnvar(o "ui_sharp_bonuses_progress", 0);
    profilestart();
    squad = teams::function_72b89edf6b47c40a(self);
    menus::addtoteam(target_team, 0, isalive(self), 1);
    squads::setsquad(target_team);

    foreach(player in squad.players) {
      if(player::isinlaststand(player) && player.laststandreviveent) {
        laststand::function_9199954e53abe5f(player.laststandreviveent, self);
      }
    }

    profilestop();

    if(target_team == "axis") {
      function_86e69830b4062c31("respawn_as_zombie", self, 4);
      function_9e11c2208d303f4("zombie_infected", self, 4);
    }
  }

  namespace_e64c5e79597af2f4::function_5e3b7fab0d6d1449();
  namespace_69e3a436b5d8370e::function_5f06be4b62682c68(0);
  return true;
}

function function_d6d2d6300c8c2898(optparams) {
  if(isbot(self)) {
    self.var_e2512b84b839d80f = 1;
  }

  if(self.var_6fb0d9648c7de9e0) {
    level thread game_utility::fadetoblackforplayer(self, 0, level.framedurationseconds);
    self.var_6fb0d9648c7de9e0 = undefined;
  }

  var_af1feabe896eff01 = self.team == "axis";

  if(var_af1feabe896eff01) {
    namespace_b1a7df293b7913d::setup(1);
    thread function_13d905feff777b6a();
    function_4eff634a8afb54cd(self, 1);
  } else {
    namespace_b1a7df293b7913d::setup(0);

    if(optparams.var_e69562235889eed7) {
      thread function_5d3d152a057e2084();
    }

    function_211ae758a9239007(1);
  }

  if(!isDefined(self.var_e8cb96927a316f01)) {
    self.var_e8cb96927a316f01 = 0;
  }

  self setclientomnvar(o "hash_40c3738a2c002c4c", var_af1feabe896eff01);
  level thread br::updateplayerandteamcountui();
}

function private function_f7ee3315cdf0f422(optparams) {
  if(self.team == "axis" && !optparams.var_e69562235889eed7) {
    wait level.var_e9d8bf820ea543c9.var_bd3d5c5e3b3e4082;
  }
}

function private function_e40506ebbeaa8031(optparams) {
  if(self.team == "axis") {
    common_item::function_8d9d36a5c7542cab(0);
    supers_mp::clearsuper();
    self.var_6cf6bb8f5cd14857 = undefined;
  }
}

function private function_ba0dbb6375b27b99(player) {
  return true;
}

function private function_76c72c86f14efd69() {}

function private function_fbdcfa99b49388e6(winnerplayers) {}

function private function_22623d18d6e2f656(data) {
  attacker = data.attacker ?? data.inflictor;
  return attacker br_public::playeriszombie() || isscriptedagent(attacker);
}

function private function_679512e045a398c2(winnerplayers, var_c71a8bc30a7b241b) {}

function private function_4c3d731e7b33f4a5() {
  victim = self;
  spawnoptions = common_item::function_b5f9898fe07a29f9(victim);
  spawnoptions.isdeathevent = 1;
  spawnoptions.var_50e31f8c119ef961 = 0;
  spawnoptions.var_6907b0f7d628ff8f = "death";
  var_1b9cfc3902582d02 = victim.team == "allies";
  filter = common_inventory::function_369198873216ea88(victim);
  filter.dropweapons = 0;
  filter.var_63a972c1c7fbe528 = 0;
  filter.var_785db7350d9162dd = var_1b9cfc3902582d02;
  filter.var_d062e9e8bd8100b1 = var_1b9cfc3902582d02;
  additionalitems = function_124cb988feaa92bf({
    #victim: victim
  });
  victim common_inventory::function_4c281d89a14b4a16(spawnoptions, filter);
  spawnoptions.var_7a166247da860246 = arraycombine(spawnoptions.var_7a166247da860246, additionalitems);
  level thread common_inventory::function_993f81a1c4d8bbc1(spawnoptions);
  return true;
}

function private function_9a78810c38dfc0ad() {
  spawnoptions = common_item::function_b5f9898fe07a29f9(self);
  spawnoptions.isdeathevent = 0;
  spawnoptions.var_50e31f8c119ef961 = 0;
  filter = common_inventory::function_369198873216ea88(self);
  filter.dropweapons = 0;
  filter.var_63a972c1c7fbe528 = 0;
  common_inventory::function_4c281d89a14b4a16(spawnoptions, filter);
  level thread common_inventory::function_993f81a1c4d8bbc1(spawnoptions);
  return true;
}

function private function_e1a27ff520405a4(deathdata) {
  if(!flags::gameflag("prematch_done")) {
    return;
  }

  victim = deathdata.victim;

  if(victim.team == "allies") {
    aliveplayers = teams::getteamdata("allies", "alivePlayers");

    if(aliveplayers.size == 1 && !utility::flag("final_survivor")) {
      level thread function_24a11027a198507f(aliveplayers[0]);
      return;
    }

    if(aliveplayers.size == 0) {
      level.var_e9d8bf820ea543c9.var_4e0724a077f375d3 = "wipeout";
      level thread[[level.endgame]]("axis");
    }
  }
}

function private function_5d9a2cd26f2b3d5b(owner, owner_team) {
  return teams::getteamdata(owner_team, "players");
}

function private function_211ae758a9239007(max_ammo) {
  item_ammo::function_a530c73bf2e2b013(0, 0, max_ammo);
  primaryequipment = equipment_mp::getcurrentequipment("primary");
  secondaryequipment = equipment_mp::getcurrentequipment("secondary");
  var_64475d2b78c272c3 = function_5713d46873b29625([primaryequipment, secondaryequipment]);

  foreach(equipment in var_64475d2b78c272c3) {
    var_c8eb89f9e85900d2 = equipment_mp::getequipmentammo(equipment);

    if(var_c8eb89f9e85900d2 == 0) {
      equipment_mp::incrementequipmentammo(equipment, 1);
    }
  }
}

function private function_7505a4087bf69526(spawn_point) {
  self endon(#"death_or_disconnect");
  self.respawningbr = isalive(self);
  function_b3283af49c10d434("allies", spawn_point, 1);
  self.respawningbr = undefined;
  function_211ae758a9239007();
  function_2ffc9ff578abb765();

  if(laststand::function_7072b516e6cffb7c() < level.gametypebundle.var_a6e51b07b899b200) {
    itembundle = getscriptbundle(level.var_e9d8bf820ea543c9.var_c1cc5d06d218d38e);
    common_item::function_360e96e0447f17f9(itembundle, 1);
  }

  common_item::function_8d9d36a5c7542cab(0);
}

function private function_cf9f42d55c1b0b3e(scriptbundlename, scene_root) {
  self endon(#"death_or_disconnect");

  if(!isDefined(scene_root)) {
    scene_root = {
      #angles: self.angles, #origin: self.origin
    };
  }

  game_utility::fadetoblackforplayer(self, 1, level.framedurationseconds);

  if(self.sessionstate != "spectator") {
    self setOrigin(scene_root.origin);
    self setplayerangles(scene_root.angles ?? (0, 0, 0));
  }

  thread function_17155c9eec4b6833();
  function_e07b4ada8d132094();
  val::set(#"game_over", "show_hud", 0);
  val::set(#"game_over", "freezecontrols", 1);
  self.var_d2f7473b71aa03c4 = 1;
  function_2ffc9ff578abb765();
  scene::add_scene_func(scriptbundlename, &function_e8b0b9129d4400f9, "callback_play");
  scene::add_scene_func(scriptbundlename, &function_3a0de8f79d8554ef, "callback_done");
  function_86e69830b4062c31("random_zombie_selected", self);
  level thread function_66211dfc41993e50(self, scene_root);
  scene_root scene::function_b95eab90f9ebc981(self);
  scene_root scene::pre_stream_play(2.5, self, undefined, scriptbundlename);
}

function private function_66211dfc41993e50(player, scene_root) {
  scene_root endon(#"hash_b86305ebb70849d");
  player endon(#"hash_b86305ebb70849d");
  player waittill(#"death_or_disconnect");
  scene_root scene::cleanup(1);
}

function private function_17155c9eec4b6833() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_b86305ebb70849d");

  for(;;) {
    self waittill(#"giveloadout");
    function_e07b4ada8d132094();
  }
}

function private function_e07b4ada8d132094() {
  operatorref = % "t10_usa_pl_john";
  operatorbundle = getoperatorscriptbundle(operatorref);
  var_2106ff72782c3841 = operatorbundle.defaultskin;
  operator::createoperatorcustomization(operatorref, var_2106ff72782c3841);
}

function private function_e8b0b9129d4400f9() {
  player = undefined;
  entities = scene::get_entities();

  foreach(ent in entities) {
    if(!isPlayer(ent)) {
      continue;
    }

    player = ent;
    break;
  }

  wait 0.1;
  game_utility::fadetoblackforplayer(player, 0, 1);
}

function private function_3a0de8f79d8554ef() {
  player = undefined;
  entities = scene::get_entities();

  foreach(ent in entities) {
    if(isscriptedai(ent)) {
      if(ent.magic_bullet_shield) {
        ent ai::stop_magic_bullet_shield();
      }

      ent.nocorpse = 1;
      ent.var_a13bed1ac47e1b2c = 1;
      ent.var_b6fba264632f0984 = "despawn";
      ent kill();
    }

    if(isPlayer(ent)) {
      player = ent;
    }

    if(ent.classname == "script_model") {
      ent delete();
    }
  }

  player notify(#"hash_b86305ebb70849d");
  self notify(#"hash_b86305ebb70849d");

  if(!player val::get("<dev string:x147>")) {
    player operator::createoperatorcustomization();
    player val::nuke_all();
    player.var_d2f7473b71aa03c4 = undefined;
    return;
  }

  player.var_6cf6bb8f5cd14857 = 1;
  player br_spawnrespawn::function_1d2f70d591e967bc();
  player kill();
  player.var_d2f7473b71aa03c4 = undefined;
}

function private function_2ffc9ff578abb765() {
  self.plotarmor = undefined;
  self setclientomnvar(o "ui_br_infiled", 1);
  self skydive_setdeploymentstatus(1);
  self skydive_setbasejumpingstatus(1);
  self clearsoundsubmix("mp_br_lobby_fade", 1.5);
}

function private function_9dd94976f58656ab() {
  result = {
    #quickloadout: 1, #noextraammo: 0, #respawnloadout: function_4fd7190cef23c071()
  };
  return result;
}

function private function_4fd7190cef23c071() {
  if(self.team == "allies") {
    var_10ffd8fcb285600 = level.var_e9d8bf820ea543c9.var_7e81163bc9b61ee9[function_265605eda353bb62()];

    if(level.brgametype.var_2d4806127526d579 == -1) {
      return var_10ffd8fcb285600;
    }

    loadout = arraycopy(var_10ffd8fcb285600);

    for(i = 5; i >= level.brgametype.var_2d4806127526d579; i--) {
      loadout["loadoutPrimaryAttachment" + (i > 0 ? i : "")] = "none";
      loadout["loadoutSecondaryAttachment" + (i > 0 ? i : "")] = "none";
    }

    return loadout;
  }

  return level.var_e9d8bf820ea543c9.var_e641644471a017ce;
}

function private function_265605eda353bb62() {
  if(level.brgametype.var_9286479699f5ca9b) {
    return level.var_e9d8bf820ea543c9.var_1b92ea09b2011c5f;
  }

  if(!isDefined(level.var_e9d8bf820ea543c9.var_7e81163bc9b61ee9[self.class])) {
    assert(isDefined(level.var_e9d8bf820ea543c9.var_7e81163bc9b61ee9[self.class]));
    return;
  }

  return self.class;
}

function private function_6d16c5e59603aa8b(amount) {
  if(self.team == "allies") {
    amount = int(amount * level.var_e9d8bf820ea543c9.var_52f27d401c3aee8b);
    level.var_e9d8bf820ea543c9.var_b61d88b8eb479612 += amount;

    if(level.var_e9d8bf820ea543c9.var_b61d88b8eb479612 >= level.var_e9d8bf820ea543c9.var_3627c224998a23bb && !level.var_e9d8bf820ea543c9.var_62e093c366f2a38b) {
      level.var_e9d8bf820ea543c9.var_62e093c366f2a38b = 1;
      level thread function_25fee4a8503cc66d();
    }

    function_5d07eb2290abebcf();
  } else {
    points::doscoreevent(#"hash_cde1b2055c084ad0");
  }

  currency::function_9f4bd7c92079e530(amount, "dna_sample");
  function_b6781da7ed913abf();
}

function private function_637c8da31eb5180c(survivor_count, infected_count) {
  multiplier = level.var_e9d8bf820ea543c9.var_bdd4992f4669ffa9;
  total_count = survivor_count + infected_count;

  if(total_count <= 0) {
    level.var_e9d8bf820ea543c9.var_52f27d401c3aee8b = multiplier;
    return;
  }

  var_6ed2e9e83a27e6ad = survivor_count * 100 / total_count;

  foreach(entry in level.var_e9d8bf820ea543c9.var_bea6d01c509bc044) {
    valid = 0;

    switch (entry.type) {
      case #"hash_29d064edbf33703a":
        valid = var_6ed2e9e83a27e6ad <= entry.threshold;
        break;
      case #"hash_de7c048858d4d584":
        valid = survivor_count <= entry.threshold;
        break;
    }

    if(valid && entry.multiplier > multiplier) {
      multiplier = entry.multiplier;
    }
  }

  level.var_e9d8bf820ea543c9.var_52f27d401c3aee8b = multiplier;
}

function private function_38707ded255ad51a() {
  level.var_e9d8bf820ea543c9.hud = {};
  var_52a77d70b2fc4bef = newhudelem();
  var_52a77d70b2fc4bef.x = 10;
  var_52a77d70b2fc4bef.y = 25;
  var_52a77d70b2fc4bef.alignx = "left";
  var_52a77d70b2fc4bef.aligny = "top";
  var_52a77d70b2fc4bef.vertalign = "fullscreen";
  var_52a77d70b2fc4bef.horizalign = "fullscreen";
  var_52a77d70b2fc4bef.font = "smallfixed";
  var_52a77d70b2fc4bef.fontscale = 0.75;
  var_52a77d70b2fc4bef.color = (0.5, 1, 0.5);
  var_52a77d70b2fc4bef settext(&"hash_373df2129444e213");
  var_21b349c0d87fb0b4 = newhudelem();
  var_21b349c0d87fb0b4.x = 10;
  var_21b349c0d87fb0b4.y = 50;
  var_21b349c0d87fb0b4.alignx = "left";
  var_21b349c0d87fb0b4.aligny = "top";
  var_21b349c0d87fb0b4.vertalign = "fullscreen";
  var_21b349c0d87fb0b4.horizalign = "fullscreen";
  var_21b349c0d87fb0b4.font = "smallfixed";
  var_21b349c0d87fb0b4.fontscale = 0.75;
  var_21b349c0d87fb0b4.color = (1, 0.5, 0.5);
  var_21b349c0d87fb0b4 settext(&"hash_1b218844072a99ad");
  var_a70b5dfafbe87d4a = newhudelem();
  var_a70b5dfafbe87d4a.x = 10;
  var_a70b5dfafbe87d4a.y = 75;
  var_a70b5dfafbe87d4a.alignx = "left";
  var_a70b5dfafbe87d4a.aligny = "top";
  var_a70b5dfafbe87d4a.vertalign = "fullscreen";
  var_a70b5dfafbe87d4a.horizalign = "fullscreen";
  var_a70b5dfafbe87d4a.font = "smallfixed";
  var_a70b5dfafbe87d4a.fontscale = 0.75;
  var_a70b5dfafbe87d4a.color = (1, 1, 1);
  var_a70b5dfafbe87d4a settext(&"hash_2bafe3582c058111");
  function_b6781da7ed913abf();
}

function private function_b6781da7ed913abf() {
  amount = level.var_e9d8bf820ea543c9.var_b61d88b8eb479612;
  var_a159d147b71debfd = level.var_e9d8bf820ea543c9.var_3627c224998a23bb;
  setomnvar("ui_main_objective_progress_percentage", int(clamp(amount / var_a159d147b71debfd * 100, 0, 100)));
}

function private function_25fee4a8503cc66d() {
  level endon(#"game_ended");

  if(!isDefined(level.var_e9d8bf820ea543c9.var_b2704241e55b5ca5)) {
    level.var_e9d8bf820ea543c9.var_4e0724a077f375d3 = "no_bomb_end";
    level thread[[level.endgame]]("allies");
    return;
  }

  level notify(#"finale_started");
  activity_instance_common::function_46135a69bddfec2c(level.var_e9d8bf820ea543c9.var_b2704241e55b5ca5);
  activity_participation::function_fb0ec90aaf6d4c61(level.var_e9d8bf820ea543c9.var_b2704241e55b5ca5, teams::getteamdata("allies", "players"));

  if(level.var_e9d8bf820ea543c9.var_f3df3e7851ff02a) {
    foreach(instance in level.var_e9d8bf820ea543c9.var_300d6f8744c75f9c) {
      if(activity_instance_common::getactivitystate(instance) == "Active") {
        activity_instance_common::endactivity(instance, 0);
      }
    }
  }

  level waittill(#"finale_bomb_armed");
  music_br::function_800a641abdbdca63(#"hash_5ed131eea5532c56");
}

function private function_bb5870a6bfcb1d90(var_8fb6571535ac1544) {
  level.var_e9d8bf820ea543c9.var_4e0724a077f375d3 = "bomb_exploded";
  level thread[[level.endgame]]("allies");
}

function private function_6408b1de541e8fd1(var_8fb6571535ac1544) {
  level.var_e9d8bf820ea543c9.var_4e0724a077f375d3 = "bomb_destroyed";
  level thread[[level.endgame]]("axis");
}

function private function_13d905feff777b6a(immediate = 0) {
  self notify(#"hash_d2294e427e3dd038");
  self endon(#"hash_d2294e427e3dd038");
  level endon(#"game_ended");
  self endon(#"hash_27eaf97f3f25fa11");
  self endon(#"death_or_disconnect");

  if(!isDefined(self.var_ecb816c18201341f)) {
    self.var_ecb816c18201341f = {
      #var_f1ae21ce5bedf426: 0, #var_3a859dd63e87bd56: 0, #var_7e7231dce60fc802: 0
    };
  }

  if(!immediate) {
    self waittill(#"hash_e9b720711d3ad92f");
    var_93754e7ee4a1bb07 = function_1df0da80cb0b2e8();
    var_45767ee012da78a0 = function_aa7c4abc05c82f0();
    var_49601a6077682425 = maxint(var_93754e7ee4a1bb07, var_45767ee012da78a0);

    if(var_49601a6077682425 > self.var_ecb816c18201341f.var_f1ae21ce5bedf426) {
      self.var_ecb816c18201341f.var_f1ae21ce5bedf426 = var_49601a6077682425;
    }

    for(i = 0; i <= self.var_ecb816c18201341f.var_f1ae21ce5bedf426; i++) {
      namespace_69e3a436b5d8370e::function_323d8c9159939a6d(i);
      function_3556c75bf083cb03(i);
    }
  } else {
    namespace_69e3a436b5d8370e::function_323d8c9159939a6d(self.var_ecb816c18201341f.var_f1ae21ce5bedf426);
    function_3556c75bf083cb03(self.var_ecb816c18201341f.var_f1ae21ce5bedf426);
  }

  var_1dd7d171ec645a72 = level.brgametype.var_641e0cf69a87e2ba;

  if(self.var_ecb816c18201341f.var_f1ae21ce5bedf426 >= var_1dd7d171ec645a72) {
    self setclientomnvar(o "ui_sharp_bonuses_progress_show", 0);
    return;
  }

  var_762b9bc7a7712bac = level.brgametype.var_6648f001bf5c77a2 * 1000;
  var_22f910ddeefe0445 = (self.var_ecb816c18201341f.var_f1ae21ce5bedf426 + 1) * var_762b9bc7a7712bac;
  var_75c0f406111e9648 = 0;
  self setclientomnvar(o "ui_sharp_bonuses_progress_show", 1);

  while(self.var_ecb816c18201341f.var_f1ae21ce5bedf426 < var_1dd7d171ec645a72) {
    waitframe();
    self.var_ecb816c18201341f.var_7e7231dce60fc802 += level.frameduration;
    var_1bb48629120674cc = self.var_ecb816c18201341f.var_7e7231dce60fc802 + self.var_ecb816c18201341f.var_3a859dd63e87bd56;
    self setclientomnvar(o "ui_sharp_bonuses_progress", (var_1bb48629120674cc - var_75c0f406111e9648) / (var_22f910ddeefe0445 - var_75c0f406111e9648));

    if(var_1bb48629120674cc >= var_22f910ddeefe0445) {
      self.var_ecb816c18201341f.var_f1ae21ce5bedf426++;
      namespace_69e3a436b5d8370e::function_323d8c9159939a6d(self.var_ecb816c18201341f.var_f1ae21ce5bedf426);
      function_3556c75bf083cb03(self.var_ecb816c18201341f.var_f1ae21ce5bedf426);
      var_75c0f406111e9648 = var_22f910ddeefe0445;
      var_22f910ddeefe0445 = (self.var_ecb816c18201341f.var_f1ae21ce5bedf426 + 1) * var_762b9bc7a7712bac;
      function_86e69830b4062c31("zombie_powers_upgraded", self, 1);
      function_9e11c2208d303f4("zombie_upgrade", self);
    }
  }

  self setclientomnvar(o "ui_sharp_bonuses_progress_show", 0);
}

function private function_2718073dd0301bf1(seconds) {
  if(!isDefined(self.var_ecb816c18201341f)) {
    self.var_ecb816c18201341f = {
      #var_f1ae21ce5bedf426: 0, #var_3a859dd63e87bd56: 0, #var_7e7231dce60fc802: 0
    };
  }

  self.var_ecb816c18201341f.var_3a859dd63e87bd56 += int(seconds * 1000);
}

function private function_1df0da80cb0b2e8() {
  if(!isDefined(level.var_e9d8bf820ea543c9.var_26dc92ca3c027a03)) {
    return 0;
  }

  var_1bee3fcd310cb7af = gettime() - level.var_e9d8bf820ea543c9.var_26dc92ca3c027a03;
  var_762b9bc7a7712bac = level.brgametype.var_ca4eee2c3590b638 * 1000;
  return clampint(int(var_1bee3fcd310cb7af / var_762b9bc7a7712bac), 0, level.brgametype.var_641e0cf69a87e2ba);
}

function private function_aa7c4abc05c82f0() {
  return clampint(int(ceil(self.var_e8cb96927a316f01 / 2)), 0, level.brgametype.var_641e0cf69a87e2ba);
}

function private function_3556c75bf083cb03(tier) {
  profilestart();

  switch (tier) {
    case 0:
      namespace_e64c5e79597af2f4::function_f238e3323d605b12("guts_throw", "tactical");
      break;
    case 1:
      namespace_e64c5e79597af2f4::function_f238e3323d605b12("emp_blast", "lethal");
      break;
    case 2:
      namespace_b1a7df293b7913d::function_480c4f23fe4bde5(1.2);
      perk::giveperk("specialty_walljump_buffed");
      break;
    case 3:
      namespace_e64c5e79597af2f4::function_f238e3323d605b12("power_jump", "ads");
      break;
    case 4:
      self.maxhealth += 150;
      self.health = self.maxhealth;
      break;
    case 5:
      thread namespace_b1a7df293b7913d::function_4e23e4a6ab2dbd4d();
      thread namespace_b1a7df293b7913d::function_fc5818c7014a06ce();
      self setclientomnvar(o "ui_sharp_bonuses_progress", 0);
      break;
    default:
      break;
  }

  profilestop();
}

function private function_df57daa0d3068c2a(params) {
  var_7014b02f0d21fb48 = function_589b2d3d02d0d41a(params.event, params.points, self.team);
  function_d7888ed91d2016b5(params, var_7014b02f0d21fb48);

  if(self.team == "allies") {
    function_30c220d4f5fe66b5(var_7014b02f0d21fb48);
    return;
  }

  if(self.team == "axis") {
    function_2718073dd0301bf1(var_7014b02f0d21fb48 * 0.001);
  }
}

function private function_589b2d3d02d0d41a(event, points, team) {
  if(team == "axis") {
    switch (event) {
      case #"elimination_melee":
        points = 300;
        break;
      default:
        break;
    }

    return (points * 100);
  }

  return points;
}

function private function_9ec71f1b6a661608(tier, var_73f0f5700aa0b94d = 0) {
  if(level.brgametype.var_97ef3254270cf0b3[tier]) {
    thread function_d51cbc351210c949(function_265605eda353bb62(), tier);

    if(var_73f0f5700aa0b94d) {
      function_86e69830b4062c31("survivor_weapon_upgraded", self, 1);
      function_9e11c2208d303f4("human_upgrade", self);
    }
  } else {
    switch (tier) {
      case 3:
        armor_satchel = spawnscriptable(%"brloot_satchel_armor", (0, 0, 0));
        common_item::function_2b5e2ff57d5f392(armor_satchel);
        break;
      case 5:
        self.maxhealth += 50;
        self.health = self.maxhealth;
        self setclientomnvar(o "ui_sharp_bonuses_progress", 0);
        break;
    }
  }

  if(tier >= level.brgametype.var_641e0cf69a87e2ba) {
    self setclientomnvar(o "ui_sharp_bonuses_progress_show", 0);
    return;
  }

  self setclientomnvar(o "ui_sharp_bonuses_progress_show", 1);
}

function private function_30c220d4f5fe66b5(amount) {
  if(!isDefined(self.var_2e98b0b0d460c271)) {
    self.var_2e98b0b0d460c271 = 0;
  }

  self.var_2e98b0b0d460c271 += amount;
  var_5f8f38c773b1e60a = self.var_2e98b0b0d460c271 / level.brgametype.var_8854b2d070c2e9d8;
  self setclientomnvar(o "ui_sharp_bonuses_progress", var_5f8f38c773b1e60a - int(var_5f8f38c773b1e60a));
  var_ae446d4735272df3 = int(self.var_2e98b0b0d460c271 / level.brgametype.var_8854b2d070c2e9d8);
  var_c9cab7dd509d679c = namespace_69e3a436b5d8370e::function_c6facc0238baaa44() + 1;
  var_9e7a8acc23a7a859 = var_ae446d4735272df3 - var_c9cab7dd509d679c;

  if(var_9e7a8acc23a7a859 > 0) {
    namespace_69e3a436b5d8370e::function_5522ec1a2a1200a5(var_9e7a8acc23a7a859);
    function_9ec71f1b6a661608(var_ae446d4735272df3, 1);
  }
}

function private function_1a55252685d6a95e() {
  level endon(#"game_ended");

  while(true) {
    wait level.var_e9d8bf820ea543c9.var_8395a0d335e96d8d;
    humans = teams::getteamdata("allies", "players");
    infected = teams::getteamdata("axis", "players");

    if(!humans.size) {
      return;
    }

    total_count = humans.size + infected.size;
    var_9175e54d42ccf953 = #"hash_d663d3fef961336f";

    if(total_count > 0) {
      var_3464f36f8c25ab50 = humans.size * 100 / total_count;

      if(var_3464f36f8c25ab50 <= 25) {
        var_9175e54d42ccf953 = #"hash_7d3a0243b85d8a21";
      } else if(var_3464f36f8c25ab50 <= 50) {
        var_9175e54d42ccf953 = #"hash_cd69bdeb2e1cde65";
      }
    }

    foreach(human in humans) {
      human points::doscoreevent(var_9175e54d42ccf953);
    }
  }
}

function private function_d7888ed91d2016b5(params, var_7014b02f0d21fb48) {
  if(!getdvarint(@ "hash_22b5fcb0eb096e0e", 1)) {
    return;
  }

  if(isbot(self) || !namespace_9d055687ffe7a8f4::function_f78eef1203724422()) {
    return;
  }

  if(!isDefined(self.var_4bfabe2338b216d8)) {
    self.var_4bfabe2338b216d8 = [];
  }

  var_2cf289162280e798 = {
    #time: gettime(), #spm: namespace_9d055687ffe7a8f4::function_8f71c8ffb480ebc3(), #var_4f45da8c14fb8877: var_7014b02f0d21fb48, #points: params.points, #event: params.event
  };
  self.var_4bfabe2338b216d8[self.var_4bfabe2338b216d8.size] = var_2cf289162280e798;
}

function private function_e350c0052f866283(reason) {
  if(!isDefined(self.var_4bfabe2338b216d8) || self.var_4bfabe2338b216d8.size == 0) {
    return;
  }

  total = 0;

  foreach(var_2cf289162280e798 in self.var_4bfabe2338b216d8) {
    total += var_2cf289162280e798.points;
  }

  logstring("[BLIGHT_SCORE_TIMELINE] player=" + self.name + " reason=" + reason + " time=" + gettime() + " eventCount=" + self.var_4bfabe2338b216d8.size + " totalPoints=" + total);

  foreach(index, var_2cf289162280e798 in self.var_4bfabe2338b216d8) {
    logstring("[BLIGHT_SCORE_TIMELINE] [" + index + "] time=" + var_2cf289162280e798.time + " event=" + var_2cf289162280e798.event + " points=" + var_2cf289162280e798.points + " tierValue=" + var_2cf289162280e798.var_4f45da8c14fb8877 + " spm=" + var_2cf289162280e798.spm);
  }

  self.var_4bfabe2338b216d8 = [];
}

function private function_cd3f04e1b0ac352b() {
  level waittill(#"game_ended");

  foreach(player in level.players) {
    player function_e350c0052f866283("match_end");
  }
}

function private on_player_damaged(params) {
  if(isPlayer(params.eattacker) && params.eattacker.team == "axis") {
    if(params.einflictor.equipmentref == "equip_guts") {
      params.eattacker thread points::doscoreevent(#"hash_95768332f140f47b");
    }
  }
}

function private function_42f5c75c93755894() {
  level.var_e9d8bf820ea543c9.var_5a957b2d0a4d7749 = ["restock": {
    #bundle: % "hash_7d173dd584d84174", #variant: "restock_default", #type: "BR_PUBLIC_EVENT_RESTOCK"}, "crate_drop": {
    #bundle: % "hash_38c8625c49d2717c", #variant: "crate_drop_default", #type: "BLIGHT_CRATE_DROP"}];

  foreach(event in level.var_e9d8bf820ea543c9.var_5a957b2d0a4d7749) {
    namespace_9085ae059032a84f::function_74af1ab4059e3c06(event.bundle, event.variant);
  }

  level.var_e9d8bf820ea543c9.var_8e0961f85fb2cc94 = [{
    #time: 90, #ref: "crate_drop"}, {
    #time: 180, #ref: "restock"}, {
    #time: 270, #ref: "crate_drop"}, {
    #time: 450, #ref: "restock"}, {
    #time: 510, #ref: "crate_drop"}];
}

function private function_2503658c1f77908c() {
  level endon(#"game_ended");
  level endon(#"finale_started");
  elapsed = 0;

  foreach(event in level.var_e9d8bf820ea543c9.var_8e0961f85fb2cc94) {
    delay = event.time - elapsed;

    if(delay > 0) {
      wait delay;
    }

    elapsed = event.time;
    function_cd27efce43ea8668(event.ref);
  }
}

function private function_cd27efce43ea8668(ref) {
  activity_instance_common::createactivityinstance(level.var_e9d8bf820ea543c9.var_5a957b2d0a4d7749[ref].type, level.var_e9d8bf820ea543c9.var_5a957b2d0a4d7749[ref].variant);
}

function private function_1e8637e9de8e144c(isfirstactivation) {
  profilestart();
  profilestop();
}

function private function_37eb1543bf6a4acd(crate) {
  retval = br::br_selectdropbagclass(crate);

  if(!retval) {
    return;
  }

  utility::callsharedfunc(#"br", #"superslotcleanup");
  br::br_giveselectedclass(self, 0, 0);

  if(!isDefined(self.var_e8cb96927a316f01)) {
    self.var_e8cb96927a316f01 = 0;
  }

  if(self.var_e8cb96927a316f01 < level.brgametype.var_14218428ebed4a75) {
    self.var_e8cb96927a316f01++;
  }

  index = class::getclassindex(self.class);
  key = menus::getclasschoice(100 + index);
  thread function_d51cbc351210c949(key, self.var_e8cb96927a316f01);

  if(crate.obj_id) {
    objidpoolmanager::objective_playermask_hidefrom(crate.obj_id, self);
  }
}

function private function_be47d6fad7ac5a99(immediate) {
  profilestart();

  if(self.obj_id) {
    objidpoolmanager::returnobjectiveid(self.obj_id);
    self.obj_id = undefined;
  }

  profilestop();
}

function private function_9449b795b43ccbe0(crate) {
  objid = objidpoolmanager::requestobjectiveid(99);

  if(objid != -1) {
    objidpoolmanager::objective_add_objective(objid, "current", crate.origin, "ui_mp_br_mapmenu_icon_boss_chopper_event_dropbox");
    objidpoolmanager::update_objective_setbackground(objid, 1);
    objidpoolmanager::function_586b631e7bbb592a(objid, 1);
    objidpoolmanager::update_objective_onentity(objid, crate);
    objidpoolmanager::update_objective_setzoffset(objid, 75);
    objidpoolmanager::objective_set_play_intro(objid, 0);
    objidpoolmanager::objective_set_play_outro(objid, 0);
    objidpoolmanager::objective_showdistance(objid, 1);
    objidpoolmanager::function_373aaf492aabde6f(objid, 255, 198, 0, 1);
    function_24edb8a97f6832f0(objid, 1);
    function_8eab38514b79538d(objid, 2000);
    objidpoolmanager::function_b525bee82d7796da(objid, &"mp_ingame_only/supply_crate_caps");
    objidpoolmanager::update_objective_setneutrallabel(objid, &"mp_ingame_only/supply_crate_caps");
    objidpoolmanager::function_19410dd520bff519(objid, "allies");
    crate.obj_id = objid;
  }
}

function private function_d51cbc351210c949(key, tier) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.var_e8cb96927a316f01 = tier;
  function_a8f3497a1feba61(level.var_e9d8bf820ea543c9.var_7e81163bc9b61ee9[key], tier);
  thread function_9c7a9e9eebf253e2();
}

function private function_9c7a9e9eebf253e2() {
  self endon(#"disconnect");
  self setclientomnvar("ui_show_current_weapon_info", 1);
  wait 1;
  self setclientomnvar("ui_show_current_weapon_info", 0);
}

function private function_a8f3497a1feba61(var_10ffd8fcb285600, tier = -1) {
  self notify(#"hash_a4aadce135981ba5");
  self endon(#"hash_a4aadce135981ba5");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_408522e3869135b = level.brgametype.var_97ef3254270cf0b3[tier];

  if(!var_408522e3869135b) {
    return;
  }

  while(!function_746f47c06fdc1a56()) {
    waitframe();
  }

  firstweapon = item_weapon::function_80e13ca8b843fd9e();
  var_5a9373a5a155235a = item_weapon::function_7e6b6d717dfe28d8();

  foreach(weapon in [var_5a9373a5a155235a, firstweapon]) {
    if(weapon.basename == var_10ffd8fcb285600["loadoutPrimary"] + "_mp") {
      loadoutattachments = [var_10ffd8fcb285600["loadoutPrimaryAttachment"], var_10ffd8fcb285600["loadoutPrimaryAttachment1"], var_10ffd8fcb285600["loadoutPrimaryAttachment2"], var_10ffd8fcb285600["loadoutPrimaryAttachment3"], var_10ffd8fcb285600["loadoutPrimaryAttachment4"]];
      weapon_name = var_10ffd8fcb285600["loadoutPrimary"];
    } else {
      loadoutattachments = [var_10ffd8fcb285600["loadoutSecondaryAttachment"], var_10ffd8fcb285600["loadoutSecondaryAttachment1"], var_10ffd8fcb285600["loadoutSecondaryAttachment2"], var_10ffd8fcb285600["loadoutSecondaryAttachment3"], var_10ffd8fcb285600["loadoutSecondaryAttachment4"]];
      weapon_name = var_10ffd8fcb285600["loadoutSecondary"];
    }

    loadoutattachments = arrayremove(loadoutattachments, "none");

    foreach(attachment in loadoutattachments) {
      assert(weapon::attachmentisselectable(weapon_name, attachment));
    }

    if(loadoutattachments.size > 0) {
      var_f50cf7ed8834672b = utility::array_slice(loadoutattachments, 0, var_408522e3869135b);
    }

    switch (tier) {
      case 2:
        camo = "sat_camo_pap_firefly_02";
        var_e9ca9da4b737395 = level.weaponmetadata[weapon.var_1616e6fbba9a722d].var_6ec5e9b28d8ba1f4;
        break;
      case 4:
        camo = "sat_camo_pap_firefly_03";
        var_e9ca9da4b737395 = level.weaponmetadata[weapon.var_1616e6fbba9a722d].var_c5e9a849426045ca;
        break;
    }

    if(var_e9ca9da4b737395) {
      arrayinsert(var_f50cf7ed8834672b, var_e9ca9da4b737395, 0);
    }

    newweaponobj = weapon::buildweapon(weapon_name, var_f50cf7ed8834672b, camo);
    function_8a51e33a51dcbeeb(weapon, newweaponobj);
  }
}

function private function_8a51e33a51dcbeeb(weapon, var_ab3d86fd09bad221) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_1dd5fd3c089a62d8 = self isalternatemode(weapon) && weapons::shouldweaponsavealtstate(weapon);
  var_655d50058af3cb04 = {
    #weapon: weapon, #var_5156a93210ad2807: 1, #dontdrop: 1
  };
  item_weapon::function_d5633f7b51532440(var_655d50058af3cb04);
  item_weapon::function_96add18b226ff731(var_ab3d86fd09bad221, 1, undefined, 1);
  item_weapon::function_165956c3013b4abf(var_ab3d86fd09bad221);

  if(var_1dd5fd3c089a62d8 && var_ab3d86fd09bad221.hasalternate) {
    self setalternatemode(var_ab3d86fd09bad221, 1);
  }

  item_ammo::function_46e5ccf39665fcf4(weapon, 0, 0, 1);
}

function private function_5d3d152a057e2084() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  val::set(#"hash_dc7009846579cbe3", "show_hud", 0);
  val::set(#"hash_dc7009846579cbe3", "freezecontrols", 1);
  self setcamerathirdperson(1);
  var_9351ed0421033dac = self.origin + (0, 0, 1000);
  camera = utility::function_1808878d1c511ce8(var_9351ed0421033dac, (90, self.angles[1], 0));
  self startcameratween(0.2, 0);
  self cameralinkTo(camera, "tag_origin", 1, 1);
  self waittill(#"hash_88b506e95217aeab");
  self playsoundevent("manticore_s6_blight_camera_fade_up");
  thread gameobjects::forceunsetdemeanor(1);
  target_angles = self getplayerangles();
  var_74ba9df13250d0ef = self getEye() + rotatevector((-85, -17, 11), target_angles);
  camera moveTo(var_74ba9df13250d0ef, 2, 1, 1);
  wait 1;
  camera rotateTo(target_angles, 1, 0.9, 0.1);
  camera waittill(#"movedone");
  wait 0.1;
  self cameraunlink();
  self setcamerathirdperson(0);
  camera delete();
  wait 0.5;
  thread gameobjects::forceunsetdemeanor(0);
  val::reset_all(#"hash_dc7009846579cbe3");
}

function private function_746f47c06fdc1a56() {
  can_use = common_item::function_c6f3ef3dcb4c55c0("weapon", #"hash_9e49dfaa7c147654");

  if(!self[[can_use]]()) {
    return false;
  }

  if(self ismeleeing()) {
    return false;
  }

  if(self ismantling() || self ishanging()) {
    return false;
  }

  if(self isonzipline() || self isonascender()) {
    return false;
  }

  if(self isonladder()) {
    return false;
  }

  if(self ismeatshieldactive()) {
    return false;
  }

  if(!self isweaponsenabled()) {
    return false;
  }

  if(self function_c14b349706b01c1b() || self function_a6d700f2335edc93()) {
    return false;
  }

  if(self isskydiving() || self isinfreefall() || self isparachuting()) {
    return false;
  }

  if(supers_mp::issuperinuse(#"default") || supers_mp::function_f863d9ef10bf403f(#"default") || supers_mp::function_ec7e2ab9a462557b()) {
    return false;
  }

  if(self function_5616aa6e4686fae5() || self isthrowinggrenade() || self isthrowingbackgrenade()) {
    return false;
  }

  return true;
}

function private function_9e11c2208d303f4(splash_ref, target, delay) {
  level thread function_756df6fe031c3b34(splash_ref, target, delay);
}

function private function_756df6fe031c3b34(splash_ref, target, delay) {
  level endon(#"game_ended");

  if(delay > 0) {
    wait delay;
  }

  if(isPlayer(target)) {
    target thread hud_message::showsplash(splash_ref, undefined, undefined, undefined, undefined, "saw_blight_splashlist");
    return;
  }

  targets = undefined;

  if(isstring(target)) {
    targets = teams::getteamdata(target, "players");
  } else if(isarray(target)) {
    targets = target;
  }

  if(!targets) {
    return;
  }

  foreach(target in targets) {
    target thread hud_message::showsplash(splash_ref, undefined, undefined, undefined, undefined, "saw_blight_splashlist");
  }
}

function private function_24a11027a198507f(player) {
  utility::flag_set("final_survivor");
  instance = {
    #var_ca369031b554da2f: player
  };
  instance function_33b378cd7835392b();
  instance namespace_4aabd2c8a4353c13::function_37e7688019b2a3e2(player);

  if(!player killstreak::isjuggernaut()) {
    item = spawnscriptable(%"brloot_perk_specialist_saw", (0, 0, 0));
    player common_item::function_2b5e2ff57d5f392(item);
  }

  player thread points::doscoreevent(#"final_survivor");
  level thread hud_util::teamplayercardsplash("callout_final_survivor", player);
  player thread function_5e0398e3cf667711();
}

function private function_33b378cd7835392b() {
  br_contract_manager::createquestobjicon("ui_mp_br_mapmenu_icon_assassin_objective_enemy", "active");
  objective_disableping(self.objectiveiconid, 1);
  function_a4c2c03f8f522e1e();
  thread function_28175ef959beca49();
}

function private function_a4c2c03f8f522e1e() {
  var_daf01c0dd0a81b6d = arrayremove(level.players, self.var_ca369031b554da2f);

  foreach(player in var_daf01c0dd0a81b6d) {
    br_contract_manager::showquestobjicontoplayer(player);
  }
}

function private function_28175ef959beca49() {
  self.var_ca369031b554da2f endon(#"death_or_disconnect");

  while(true) {
    wait 5;
    objidpoolmanager::update_objective_position(self.objectiveiconid, self.var_ca369031b554da2f.origin);
  }
}

function private function_b7ec978fe92352af(candidate) {
  if(outofbounds::ispointinoutofbounds(candidate)) {
    return false;
  }

  if(!br_c130::ispointinbounds(candidate, 1)) {
    return false;
  }

  if(br_circle::_ispointinbadarea(candidate)) {
    return false;
  }

  if(!utility::function_d9f2bbbeb0e054b8(candidate + (0, 0, 50))) {
    return false;
  }

  if(utility::ispointinwater(candidate - (0, 0, 32))) {
    return false;
  }

  return true;
}

function private function_e6de5f4315812e8c(candidate, var_66539d73ab258ad8) {
  var_e87dc5ed48a2f3d3 = [];
  yaw = 0;

  while(yaw < 360) {
    dir = anglesToForward((0, yaw, 0));
    probe = candidate + dir * var_66539d73ab258ad8;

    if(!br_c130::ispointinbounds(probe, 0)) {
      var_e87dc5ed48a2f3d3[var_e87dc5ed48a2f3d3.size] = dir;
    }

    yaw += 45;
  }

  return var_e87dc5ed48a2f3d3;
}

function private function_bc7d56b587af8045(candidate, var_12f4779e6f0308e9) {
  var_66539d73ab258ad8 = getdvarfloat(@ "hash_958b0b3783d02ae7", 1024);
  iterations = getdvarint(@ "hash_f9656d2f23f974fc", 3);

  for(i = 0; i < iterations; i++) {
    var_e87dc5ed48a2f3d3 = function_e6de5f4315812e8c(candidate, var_66539d73ab258ad8);

    if(var_e87dc5ed48a2f3d3.size == 0) {
      return candidate;
    }

    push = (0, 0, 0);

    foreach(dir in var_e87dc5ed48a2f3d3) {
      push -= dir;
    }

    if(lengthsquared(push) < 0.01) {
      var_184fdd74d2fc5bf0 = var_12f4779e6f0308e9 ?? level.br_level.br_mapcenter ?? (0, 0, 0);
      push = var_184fdd74d2fc5bf0 - candidate;
    }

    push = vectorNormalize(push);
    var_16a098908f045fa7 = getclosestpointonnavmesh(candidate + push * var_66539d73ab258ad8);

    if(distance2dsquared(var_16a098908f045fa7, candidate) < 1) {
      return;
    }

    line(candidate, var_16a098908f045fa7, (1, 0.5, 0), 1, 0, int(10 / level.framedurationseconds));

    candidate = var_16a098908f045fa7;
  }

  if(function_e6de5f4315812e8c(candidate, var_66539d73ab258ad8).size > 0) {
    return;
  }

  return candidate;
}

function private function_aef47d9dd0a162e0(point, radius, var_74a7a2532330a840) {
  candidates = [];

  for(i = 0; i < var_74a7a2532330a840; i++) {
    yaw = randomfloatrange(0, 360);
    direction = anglesToForward((0, yaw, 0));
    candidate = getclosestpointonnavmesh(point + direction * radius);
    candidate = function_bc7d56b587af8045(candidate, point);

    if(!isDefined(candidate)) {
      continue;
    }

    if(!function_b7ec978fe92352af(candidate)) {
      continue;
    }

    candidates[candidates.size] = candidate;
  }

  return candidates;
}

function private function_252a75189cbd00d4() {
  loc = utility::array_random(level.prematchspawnorigins);
  radius = randomfloatrange(loc.minradius, loc.radius);
  angles = (getdvarfloat(@ "hash_d6f7a211c05b441f", 75), randomintrange(0, 360), 0);
  offset = anglesToForward(angles) * -1;
  origin = loc.origin + offset * radius;
  spawnpoint = {
    #index: -1, #forceangles: 1, #angles: angles, #origin: origin
  };
  return spawnpoint;
}

function private function_c0163e1578ea09b0() {
  if(!getdvarint(@ "hash_a8ccd64d95090cc1", 1)) {
    return;
  }

  if(!isDefined(self.lastdeathpos)) {
    return;
  }

  radius = getdvarint(@ "hash_340bea1e8845b61b", 8000);
  var_74a7a2532330a840 = getdvarint(@ "hash_a4c229c0dbeb0887", 8);
  candidates = function_aef47d9dd0a162e0(self.lastdeathpos, radius, var_74a7a2532330a840);

  if(candidates.size == 0) {
    return;
  }

  [var_9769f2423cd8015f] = function_9a4ee51bfbb6efd5(candidates);
  scalar = getdvarfloat(@ "hash_350b715e957e177a", 0.75);
  height_offset = int(parachute::getc130height() * scalar);
  spawn_offset = (0, 0, height_offset);
  origin = br::getoffsetspawnoriginmultitrace(var_9769f2423cd8015f, spawn_offset);
  angles = br_spawnrespawn::function_46f3bef64ca7cfca(origin, self.lastdeathpos);
  return {
    #angles: angles, #origin: origin
  };
}

function private function_9a4ee51bfbb6efd5(candidates) {
  var_9769f2423cd8015f = undefined;
  var_f41c9b9aa1c30308 = undefined;

  foreach(candidate in candidates) {
    influence = getplayerinfluenceatposition(candidate, 1);

    if(!isDefined(var_f41c9b9aa1c30308) || influence < var_f41c9b9aa1c30308) {
      var_f41c9b9aa1c30308 = influence;
      var_9769f2423cd8015f = candidate;
    }
  }

  return [var_9769f2423cd8015f, var_f41c9b9aa1c30308];
}

function private function_5e0398e3cf667711() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_5fb16675e24ec8ef = namespace_69e3a436b5d8370e::function_8af42f15cd41334c();

  while(var_5fb16675e24ec8ef < 5) {
    namespace_69e3a436b5d8370e::function_5522ec1a2a1200a5(1);
    var_5fb16675e24ec8ef = namespace_69e3a436b5d8370e::function_8af42f15cd41334c();
    function_9ec71f1b6a661608(var_5fb16675e24ec8ef);
  }
}

function private function_d916bae096e090d5(params) {
  if(params.time_left > 0) {
    var_83ab1a8d0c5b82cf = gettime() + utility::function_4b74c15943231980(params.time_left);

    if(!isDefined(self.var_83ab1a8d0c5b82cf)) {
      self.var_83ab1a8d0c5b82cf = var_83ab1a8d0c5b82cf;
      thread function_a8cb0626ab4cd31c();
      return;
    }

    self.var_83ab1a8d0c5b82cf = max(self.var_83ab1a8d0c5b82cf, var_83ab1a8d0c5b82cf);
  }
}

function private function_a8cb0626ab4cd31c() {
  self endon(#"disconnect");

  while(isalive(self) && gettime() < self.var_83ab1a8d0c5b82cf) {
    var_c6feb687ab60965 = getaiarrayinradius(self.origin, 60, "axis");
    var_234bd4378a876350 = var_c6feb687ab60965.size == 0;
    val::set("smokegrenade", "ignoreme", var_234bd4378a876350);
    wait 0.5;
  }

  self.var_627b8caa0d7d2801 = 0;
  val::reset_all("smokegrenade");
  self.var_83ab1a8d0c5b82cf = undefined;
}

function private function_4d1e80e942b6cc06(params) {
  if(!isDefined(self.perks["specialty_blindeye"])) {
    self.var_83ab1a8d0c5b82cf = undefined;
  }
}

function private function_12d3e6293a73c2b(grenade) {
  grenade endon(#"death");
  thread decoy_grenade::used(grenade);
  grenade waittill(#"hash_c860830af05fa677");
  grenade.attractor = zombie_attractor_manager::add_attractor(grenade, 1, grenade.tableinfo.bundle.var_ca694ff612181976, 0, undefined, &function_a92d75a1117625fc, 0, self.team, 1);
  grenade thread function_7de4ee6d3709aa7f();
  var_4bc2dcb755f719f6 = getaiarrayinradius(grenade.origin, grenade.tableinfo.bundle.var_ca694ff612181976);

  foreach(ai in var_4bc2dcb755f719f6) {
    ai aieventlistenerevent("decoy_grenade", grenade, grenade.origin);
  }
}

function private function_7de4ee6d3709aa7f() {
  self waittill(#"death");

  if(isDefined(self.attractor)) {
    zombie_attractor_manager::remove_attractor(self.attractor);
  }
}

function private function_a92d75a1117625fc(attractor, ai) {
  return ai.aicategory == "normal";
}

function private init_debug() {
  devgui::function_9082edeb5db93280("<dev string:x14d>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x155>", "<dev string:x167>", &function_bb7ac7893efbade6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x180>", "<dev string:x19a>", &function_511b948018473702);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1b2>", "<dev string:x1cb>", &function_2adb9dbbc5ff3ff1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1e9>", "<dev string:x21a>", &function_be1f718c2d0d7d4f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x247>", "<dev string:x278>", &function_f90dc9a073fcd9a4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2a7>", "<dev string:x2c3>", &function_deea71709f4d2c8f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2e6>", "<dev string:x302>", &function_e8724156ec2f6954);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x325>", "<dev string:x336>", &function_84c56b031124e4c5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x34e>", "<dev string:x367>", &function_42c231f1d407349);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x37e>", "<dev string:x396>", &function_196e203673490108);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3b3>", "<dev string:x3ce>", &function_a0aedef46184d7d7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3ee>", "<dev string:x409>", &function_85f0b4512cf707e3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x426>", "<dev string:x444>", &function_64c4da7b21ced155);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x46f>", "<dev string:x484>", &function_1dbdf1765a499853);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4a0>", "<dev string:x4b5>", &function_1000900547a4d76e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4d1>", "<dev string:x4e9>", &function_4e33a986b5815f24);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x513>", "<dev string:x52c>", &function_e2c8a99f1592bc00);

  foreach(key, val in level.var_e9d8bf820ea543c9.var_1e73f85e31434a7) {
    devgui::function_cd4e263c1f3018ae("<dev string:x550>" + key, "<dev string:x560>" + "<dev string:x570>" + "<dev string:x575>" + key, &function_6a2fd898e05ad844);
  }

  var_2a88723414227592 = 0;

  foreach(key, val in level.var_e9d8bf820ea543c9.var_7e81163bc9b61ee9) {
    devgui::function_cd4e263c1f3018ae("<dev string:x577>" + key + "<dev string:x586>", "<dev string:x592>" + key + "<dev string:x575>" + var_2a88723414227592, &function_6948ba8b19d99f5d);

    foreach(tier, _ in level.brgametype.var_97ef3254270cf0b3) {
      devgui::function_cd4e263c1f3018ae("<dev string:x577>" + key + "<dev string:x5a9>" + tier, "<dev string:x5b4>" + key + "<dev string:x575>" + var_2a88723414227592 + "<dev string:x575>" + tier, &function_782a48465afc06da);
    }

    var_2a88723414227592++;
  }

  devgui::function_502a7d5e4d9dfa5b("<dev string:x5ca>", "<dev string:x5dd>", &function_d64799ee5e7fb308);
  setdevdvarifuninitialized(@ "hash_a27ff17573099185", 100, 1, 10000);
  devgui::function_581b7f2e243b8ae4("<dev string:x5f7>", "<dev string:x602>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x621>", "<dev string:x634>", &function_d3e9ebd184e818d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x651>", "<dev string:x662>", &function_de681e0ab020dee1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x67d>", "<dev string:x69a>", &function_5557746cc184d3a3);

  foreach(str_scene_name in level.var_e9d8bf820ea543c9.var_94dc8e8b32f90fdb) {
    devgui::function_cd4e263c1f3018ae("<dev string:x6b1>" + str_scene_name, "<dev string:x6ce>" + str_scene_name, &function_1692a1bb7a68666);
    devgui::function_cd4e263c1f3018ae("<dev string:x6e6>" + str_scene_name, "<dev string:x6ce>" + str_scene_name + "<dev string:x706>", &function_1692a1bb7a68666);
  }

  devgui::function_cd4e263c1f3018ae("<dev string:x70f>", "<dev string:x738>", &function_1692a1bb7a68666);
  var_e3ab3467d97ec9f3 = [{
    #bundle: getscriptbundle(%"hash_1ecf7e16d6ea7bef"), #name: "<dev string:x756>"}, {
    #bundle: getscriptbundle(%"hash_3b840d742c4ce7ad"), #name: "<dev string:x775>"}];

  foreach(list in var_e3ab3467d97ec9f3) {
    path = "<dev string:x78b>" + list.name + "<dev string:x795>";

    foreach(splash in list.bundle.splash_list) {
      name = getxhashsourcename(splash.ref);
      devgui::function_cd4e263c1f3018ae(path + name, "<dev string:x797>" + name + "<dev string:x575>" + list.name, &function_fc658a9261348c32);
    }
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_bb7ac7893efbade6(params) {
  player = level.player;

  if(!isalive(player)) {
    return;
  }

  player.respawningbr = 1;
  player function_b3283af49c10d434("<dev string:x570>");
  player.respawningbr = undefined;
}

function private function_511b948018473702(params) {
  player = level.player;

  if(!isalive(player)) {
    return;
  }

  player namespace_b1a7df293b7913d::setup(1);
}

function private function_deea71709f4d2c8f() {
  level notify(#"hash_f1bfa4b872ea7a18");
  level thread function_eae3d25b6b1cf0c6();
}

function private function_e8724156ec2f6954() {
  level notify(#"hash_f1bfa4b872ea7a18");

  if(isDefined(level.var_5e27e0e2ed6f644b)) {
    level.var_5e27e0e2ed6f644b destroy();
    level.var_5e27e0e2ed6f644b = undefined;
  }
}

function private function_eae3d25b6b1cf0c6() {
  level endon(#"game_ended");
  level endon(#"hash_f1bfa4b872ea7a18");

  if(isDefined(level.var_5e27e0e2ed6f644b)) {
    level.var_5e27e0e2ed6f644b destroy();
  }

  level.var_5e27e0e2ed6f644b = newhudelem();
  level.var_5e27e0e2ed6f644b.x = 25;
  level.var_5e27e0e2ed6f644b.y = 200;
  level.var_5e27e0e2ed6f644b.color = (1, 1, 1);
  level.var_5e27e0e2ed6f644b.alpha = 1;
  level.var_5e27e0e2ed6f644b.hidden = 0;
  level.var_5e27e0e2ed6f644b.var_3d413c404ce8bc30 = 0;
  level.var_5e27e0e2ed6f644b.fontscale = 1;

  while(true) {
    text = "<dev string:x7ab>";
    text += "<dev string:x7c3>" + level.var_e9d8bf820ea543c9.var_f1569c16a29ffcbf;
    text += "<dev string:x7cd>";

    if(isarray(level.var_e9d8bf820ea543c9.var_fc6261768b030b78)) {
      for(i = 0; i < level.var_e9d8bf820ea543c9.var_fc6261768b030b78.size; i++) {
        text += "<dev string:x7e2>" + level.var_e9d8bf820ea543c9.var_fc6261768b030b78[i] + "<dev string:x7e6>" + level.var_e9d8bf820ea543c9.var_95b2260ee357c0bd[i];
      }
    }

    level.var_5e27e0e2ed6f644b setdevtext(text);
    wait 0.5;
  }
}

function private function_1dbdf1765a499853() {
  level notify(#"hash_b293419657fc557c");
  level thread function_ad24afeb6a3c3bd2();
}

function private function_1000900547a4d76e() {
  level notify(#"hash_b293419657fc557c");
}

function private function_ad24afeb6a3c3bd2() {
  level endon(#"game_ended");
  level endon(#"hash_b293419657fc557c");
  var_e2fb812c18e59daa = (0, 0, 40);

  for(;;) {
    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      color = (1, 1, 1);

      if(player.team == "<dev string:x7e9>") {
        color = (0, 1, 0);
      } else if(player.team == "<dev string:x570>") {
        color = (1, 0, 0);
      }

      print3d(player.origin + var_e2fb812c18e59daa, player.sessionsquadid, color, 1, 1);
    }

    waitframe();
  }
}

function private function_be1f718c2d0d7d4f(params) {
  player = level.player;

  if(!isDefined(player.lastdeathpos)) {
    return;
  }

  function_e05519ff2725234a(player.lastdeathpos);
}

function private function_f90dc9a073fcd9a4(params) {
  player = level.player;
  function_e05519ff2725234a(player.origin);
}

function private function_e05519ff2725234a(var_d750f91b48ab8727) {
  duration = int(10 / level.framedurationseconds);
  radius = getdvarint(@ "hash_340bea1e8845b61b", 8000);
  var_74a7a2532330a840 = getdvarint(@ "hash_a4c229c0dbeb0887", 8);
  candidates = function_aef47d9dd0a162e0(var_d750f91b48ab8727, radius, var_74a7a2532330a840);

  if(candidates.size == 0) {
    return;
  }

  debugstar(var_d750f91b48ab8727, (1, 1, 1), duration, "<dev string:x7f0>", 1);
  line(var_d750f91b48ab8727, (var_d750f91b48ab8727[0], var_d750f91b48ab8727[1], 12000), (1, 1, 1), 1, 0, duration);

  foreach(candidate in candidates) {
    influence = getplayerinfluenceatposition(candidate, 1);
    debugstar(candidate, (1, 1, 0), duration, string(influence), 1);
    line(candidate, (candidate[0], candidate[1], 12000), (1, 1, 0), 1, 0, duration);
  }

  var_7679a5c286441209 = function_9a4ee51bfbb6efd5(candidates);
  var_9769f2423cd8015f = var_7679a5c286441209[0];
  var_f41c9b9aa1c30308 = var_7679a5c286441209[1];
  debugstar(var_9769f2423cd8015f, (0, 1, 0), duration, "<dev string:x7f4>" + var_f41c9b9aa1c30308, 1.5);
  line(var_9769f2423cd8015f, (var_9769f2423cd8015f[0], var_9769f2423cd8015f[1], 12000), (0, 1, 0), 1, 0, duration, 10);
}

function private function_84c56b031124e4c5(params) {
  player = level.player;

  if(!isalive(player)) {
    return;
  }

  player.respawningbr = 1;
  player function_b3283af49c10d434("<dev string:x7e9>");
  player.respawningbr = undefined;
}

function private function_42c231f1d407349(params) {
  player = level.player;

  if(!isalive(player)) {
    return;
  }

  player namespace_b1a7df293b7913d::setup(0);
}

function private function_64c4da7b21ced155(params) {
  player = level.player;
  var_64bb57aa2d6e8b35 = level.squaddata[player.team][player.sessionsquadid];

  if(!isDefined(var_64bb57aa2d6e8b35)) {
    return;
  }

  alive_players = [];

  foreach(squadmate in var_64bb57aa2d6e8b35.players) {
    if(isalive(squadmate)) {
      alive_players[alive_players.size] = squadmate;
    }
  }

  if(alive_players.size == 0) {
    return;
  }

  level thread function_227859c7ab91b3a9({
    #players: alive_players
  });
}

function private function_6a2fd898e05ad844(params) {
  team = params[0];
  key = params[1];
  var_d67928d605da1431 = team == "<dev string:x570>" ? level.var_e9d8bf820ea543c9.var_1e73f85e31434a7 : level.var_e9d8bf820ea543c9.var_7e81163bc9b61ee9;
  loadout = var_d67928d605da1431[key];
  player = level.player;
  player.pers["<dev string:x7fa>"] = loadout;
  player class::preloadandqueueclass("<dev string:x80a>", 1);
  player thread class::swaploadout();
}

function private function_196e203673490108(params) {
  if(!flags::gameflag("<dev string:x813>")) {
    return;
  }

  player = level.player;

  if(player.team != "<dev string:x7e9>") {
    return;
  }

  if(player.var_37de20ad419f177c >= level.gametypebundle.awardtiers.size) {
    return;
  }

  player namespace_69e3a436b5d8370e::function_5522ec1a2a1200a5(1);
  var_5fb16675e24ec8ef = player namespace_69e3a436b5d8370e::function_8af42f15cd41334c();
  player function_9ec71f1b6a661608(var_5fb16675e24ec8ef);
  player.var_e8cb96927a316f01 = var_5fb16675e24ec8ef;
}

function private function_a0aedef46184d7d7(params) {
  if(!flags::gameflag("<dev string:x813>")) {
    return;
  }

  player = level.player;

  if(player.team != "<dev string:x7e9>") {
    return;
  }

  if(!player.var_37de20ad419f177c || player.var_37de20ad419f177c == 0) {
    return;
  }

  player namespace_69e3a436b5d8370e::function_5522ec1a2a1200a5(-1);
}

function private function_85f0b4512cf707e3(params) {
  level thread function_24a11027a198507f(level.player);
}

function private function_2adb9dbbc5ff3ff1(params) {
  if(!flags::gameflag("<dev string:x813>")) {
    return;
  }

  player = level.player;

  if(player.team != "<dev string:x570>") {
    return;
  }

  if(player.var_ecb816c18201341f.var_f1ae21ce5bedf426 >= level.brgametype.var_641e0cf69a87e2ba) {
    return;
  }

  var_762b9bc7a7712bac = level.brgametype.var_6648f001bf5c77a2 * 1000;
  player.var_ecb816c18201341f.var_f1ae21ce5bedf426++;
  player.var_ecb816c18201341f.var_7e7231dce60fc802 = player.var_ecb816c18201341f.var_f1ae21ce5bedf426 * var_762b9bc7a7712bac;
  player thread function_13d905feff777b6a(1);
}

function private function_6948ba8b19d99f5d(params, player) {
  key = params[0];
  var_2a88723414227592 = int(params[1]);
  loadout = level.var_e9d8bf820ea543c9.var_7e81163bc9b61ee9[key];
  var_5f981efc956662af = "<dev string:x821>" + var_2a88723414227592 + 1;

  if(!isDefined(player)) {
    player = level.player;
  }

  player.class = var_5f981efc956662af;
  player.pers["<dev string:x829>"] = var_5f981efc956662af;
  player.loadoutbrfieldupgrade = loadout["<dev string:x82f>"];

  if(isDefined(level.var_996fc22e6a2c14a2)) {
    var_48e2f092ad02e23c = level.var_996fc22e6a2c14a2;
    level.var_996fc22e6a2c14a2 = undefined;
    setDvar(@ "hash_d2d81d15778565ca", 1);
  }

  player class::preloadandqueueclass(var_5f981efc956662af, 1);
  player class::swaploadout();
  player function_211ae758a9239007();

  if(var_48e2f092ad02e23c) {
    level.var_996fc22e6a2c14a2 = var_48e2f092ad02e23c;
    setDvar(@ "hash_d2d81d15778565ca", 0);
  }
}

function private function_782a48465afc06da(params) {
  key = params[0];
  var_2a88723414227592 = int(params[1]);
  tier = int(params[2]);
  player = level.player;
  var_5f981efc956662af = "<dev string:x821>" + var_2a88723414227592 + 1;

  if(player.class != var_5f981efc956662af) {
    function_6948ba8b19d99f5d(params, player);
  }

  player thread function_d51cbc351210c949(key, tier);
}

function private function_d64799ee5e7fb308() {
  player = level.player;

  if(!player val::get("<dev string:x844>")) {
    return;
  }

  player thread br_spawnrespawn::function_1d2f70d591e967bc();
  player thread function_5d3d152a057e2084();
  wait 1;
  player thread br_spawnrespawn::function_24b79e9319c6f02f();
  player notify(#"hash_88b506e95217aeab");
}

function private function_d3e9ebd184e818d(params) {
  player = level.player;
  amount = getdvarint(@ "hash_a27ff17573099185", 100);
  player currency::add_currency_amount("<dev string:x84d>", amount);
}

function private function_de681e0ab020dee1(params) {
  amount = getdvarint(@ "hash_a27ff17573099185", 100);
  level.var_e9d8bf820ea543c9.var_b61d88b8eb479612 += amount;
  function_b6781da7ed913abf();
}

function private function_5557746cc184d3a3(params) {
  player = level.player;
  amount = getdvarint(@ "hash_a27ff17573099185", 100);
  item_name = item_currency::function_a3eadb2d3c329589("<dev string:x84d>", amount);
  offset = anglesToForward(player.angles) * 50;
  spawn_options = common_item::function_65c7b093a7001815(player.origin + offset, player.angles);
  common_item::function_57b88e025e5fb03e(item_name, amount, spawn_options);
}

function private function_1692a1bb7a68666(params) {
  scriptbundlename = params[0];
  players = [level.player];

  if(params[1] == "<dev string:x858>") {
    players = arrayremove(level.players, level.player);
  }

  foreach(player in players) {
    if(scriptbundlename == "<dev string:x860>") {
      if(level.var_e9d8bf820ea543c9.var_19d6c645f3884bd["<dev string:x867>"].size == 0) {
        return;
      }

      node = function_47c86977a18df38b(level.var_e9d8bf820ea543c9.var_19d6c645f3884bd["<dev string:x867>"], player.origin);

      if(!node) {
        continue;
      }

      scene_root = {
        #angles: node.angles, #origin: node.origin
      };
      scriptbundlename = node.script_scenescriptbundle;
    } else {
      scene_root = {
        #angles: player.angles, #origin: player.origin
      };
    }

    player val::set(#"hash_a40cb59996604577", "<dev string:x147>", 0);
    player thread function_cf9f42d55c1b0b3e(scriptbundlename, scene_root);
  }
}

function private function_fc658a9261348c32(args) {
  splash_ref = args[0];
  splash_list = args[1];
  level.players[0] hud_message::showsplash(splash_ref, undefined, undefined, undefined, 0, splash_list, 1);
}

function private function_4e33a986b5815f24() {
  if(level.var_e9d8bf820ea543c9.var_3137b835d4dac91f) {
    level.var_e9d8bf820ea543c9.var_3137b835d4dac91f = 0;
    level notify(#"hash_5a3ae2a0a696ee1f");
    return;
  }

  level.var_e9d8bf820ea543c9.var_3137b835d4dac91f = 1;
  function_b46176641d013e85();
}

function private function_b46176641d013e85() {
  if(level.var_e9d8bf820ea543c9.var_3137b835d4dac91f) {
    level notify(#"hash_5a3ae2a0a696ee1f");

    foreach(instance in level.var_e9d8bf820ea543c9.var_bb5d187dd7b938ba.var_5c517c0d9e7d09ed) {
      color = instance.type == "<dev string:x87d>" ? (0, 1, 0) : (1, 0, 0);
      debug::sphere(instance.var_441d26d05f86b224 + (0, 0, 300), 50, color, undefined, "<dev string:x88b>");
      debug::line(instance.var_441d26d05f86b224 + (0, 0, 300), instance.var_441d26d05f86b224 + (0, 0, 5000), color, undefined, "<dev string:x88b>");
    }

    foreach(cluster in level.var_e9d8bf820ea543c9.var_aba7c9f65a2bf5f1) {
      if(cluster.used) {
        debug::sphere(cluster.origin, 10, (0, 0, 1), undefined, "<dev string:x88b>");
        debug::line(cluster.origin, cluster.origin + (0, 0, 10000), (0, 0, 1), undefined, "<dev string:x88b>");
      }
    }
  }
}

function private function_e2c8a99f1592bc00() {
  level.var_e9d8bf820ea543c9.var_3137b835d4dac91f = 1;
  level notify(#"hash_5a3ae2a0a696ee1f");

  foreach(cluster in level.var_e9d8bf820ea543c9.var_aba7c9f65a2bf5f1) {
    cluster.used = 0;
  }

  clusters = arraycopy(level.var_e9d8bf820ea543c9.var_aba7c9f65a2bf5f1);
  clusters = arrayrandomize(clusters);

  for(i = 0; i < 3; i++) {
    cluster = clusters[i];
    cluster.used = 1;
    debug::sphere(cluster.origin, 10, (0, 0, 1), undefined, "<dev string:x88b>");
    debug::line(cluster.origin, cluster.origin + (0, 0, 10000), (0, 0, 1), undefined, "<dev string:x88b>");
  }

  iprintlnbold("<dev string:x8a8>");
  level thread function_bb5d187dd7b938ba();
}

# /