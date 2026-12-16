/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_509d466932bca53e.gsc
**********************************************/

#using script_1180c859f9cc1fbc;
#using script_1407e72346815bc3;
#using script_14d76aa023628152;
#using scripts\mp\common\equipment\throwing_knife_mp.gsc;
#using script_15c7dc779b327c9b;
#using script_1709f5071634a3de;
#using script_194f8050b4a6d3a1;
#using script_1ade2fa7cae9593d;
#using scripts\mp\common\equipment\tactical_camera.gsc;
#using script_208a12cbcccbfa63;
#using script_26f5997b01261edd;
#using script_294bdda953661ca4;
#using script_2b51dca51198db31;
#using script_2bf5529af94c9a0;
#using script_2d110487966779fc;
#using script_2d7afcaab397c334;
#using script_319c90e90d9e6ecb;
#using script_3528d80049ffbcc0;
#using script_353e34c229ca1589;
#using script_35ea2ad71d73089b;
#using scripts\mp\agents\agent_utils.gsc;
#using script_3c73e783818a9a01;
#using script_3c8ea7f78632414c;
#using script_3e324432284ce2c9;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_4b675da9f6a1fd20;
#using script_4ca4a30b15eb95bb;
#using script_4ee44c794c53009e;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_56e2519a4d33f9a2;
#using script_5ad24b30e5045cbe;
#using script_5b3343e89efb05b6;
#using script_5e0cc00f069082d4;
#using script_5efe37e054c73937;
#using script_60e83c26eb0cc317;
#using script_614a6922f8440723;
#using script_629fd7d4479d556d;
#using script_6549c4611bbb9960;
#using scripts\mp\anim_scene.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\mp\common\equipment\gas_grenade.gsc;
#using script_6b56b541550363b5;
#using script_6ecce26a00447bae;
#using script_734dce84c468439b;
#using script_74b851b7aa1ef32d;
#using script_762e73cd6088bff;
#using script_76a9469bdb2c8bb1;
#using scripts\mp\common\equipment\nvg.gsc;
#using script_7af4b8f37e520205;
#using script_7b1e082b2533e255;
#using script_7ca947eb17954434;
#using script_7dfe0b190edeca84;
#using script_9b5f893c39bde3a;
#using script_f11689e279a5173;
#using scripts\anim\notetracks_mp;
#using scripts\asm\asm_mp;
#using scripts\common\damage_effects;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_mines;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_tracking;
#using scripts\common\weapon;
#using scripts\mp\agents\agent_utility;
#using scripts\mp\analyticslog;
#using scripts\mp\anim;
#using scripts\mp\armor;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\compass;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\dev;
#using scripts\mp\emp_debuff;
#using scripts\mp\emp_debuff_mp;
#using scripts\mp\ent_manager;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\equipment_interact;
#using scripts\mp\events;
#using scripts\mp\execution;
#using scripts\mp\execution_mp;
#using scripts\mp\featurebans;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\common;
#using scripts\mp\hostmigration;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\juggernaut;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\matchdata;
#using scripts\mp\menus;
#using scripts\mp\movers;
#using scripts\mp\mp_agent;
#using scripts\mp\mp_gameskill;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\operator;
#using scripts\mp\outofbounds;
#using scripts\mp\oxygenmask_mp;
#using scripts\mp\playerhealth;
#using scripts\mp\playerlogic;
#using scripts\mp\poi;
#using scripts\mp\rank;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\shellshock;
#using scripts\mp\spawnlogic;
#using scripts\mp\supers;
#using scripts\mp\vehicles\vehicle_mp;
#using scripts\mp\weapons;

#namespace namespace_c1ad58c9f2d22230;

function init() {
  if(!isDefined(level.players)) {
    level.players = [];
  }

  level.var_6eeb39c05788e049 = &utility::issharedfuncdefined;
  level.var_5129ad3fc87067ba = &utility::getsharedfunc;
  anim_init();
  hud_init();
  splash_init();

  if(!game["isLaunchChunk"]) {
    killstreak_init();
  }

  equipment_init();
  perk_init();
  player_init();
  loadout_init();

  if(!game["isLaunchChunk"]) {
    vehicle_init();
  }

  ping_init();
  game_init();
  spawn_init();
  objective_init();

  if(!game["isLaunchChunk"]) {
    emp_init();
  }

  execution_init();
  entity_init();
  weapons_init();
  function_534246ca22df6341();
  damage_init();
  sound_init();
  flares_init();
  shellshock_init();
  fx_init();
  ai_init();
  bots_init();
  agents_init();
  outline_init();
  game_utility_init();
  dvar_utility_init();
  rank_init();
  supers_init();
  gamescore_init();
  dlog_init();
  challenges_init();
  team_utility_init();
  stealth_init();
  gameskill_init();
  poi_init();
  aggregator_init();
  cameras_init();
  battlechatter_init();
  host_migration_init();
  function_356d0d186855d9();
  function_dcd0527cda0b07c1();
  script_init();
  loot_init();
  gasmask_init();
  health_init();
  function_3c5c752814691ea1();
  utility::registersharedfunc(#"game", #"runleanthreadmode", &game_utility_mp::runleanthreadmode);
  utility::flag_set("shared_functions_initialized");
}

function gameskill_init() {
  utility::registersharedfunc(#"gameskill", #"updateplayerattackeraccuracy", &mp_gameskill::update_player_attacker_accuracy);
}

function poi_init() {
  if(game_utility::getgametype() == "dmz") {
    utility::registersharedfunc(#"poi", #"issystemactive", &dmz_poi::function_b078e6ac9ab6707b);
    utility::registersharedfunc(#"poi", #"hash_9a418db7bcbe45df", &dmz_poi::function_151d17b02b1a1a54);
    utility::registersharedfunc(#"poi", #"isactive", &dmz_poi::function_a4891870d8e24df2);
    return;
  }

  utility::registersharedfunc(#"poi", #"issystemactive", &poi::poi_issystemactive);
  utility::registersharedfunc(#"poi", #"hash_9a418db7bcbe45df", &poi::poi_findpoioriginisin);
  utility::registersharedfunc(#"poi", #"hash_274d8f14575dd2c1", &poi::function_356e66e91a150a02);
  utility::registersharedfunc(#"poi", #"isactive", &poi::function_4da557e2eb873ee6);
}

function stealth_init() {
  utility::registersharedfunc(#"stealth", #"event_broadcast_generic", &event::event_broadcast_generic);
  utility::registersharedfunc(#"stealth", #"init", &manager_mp::init);
  utility::registersharedfunc(#"stealth_music", #"init", &stealth_music_mp::init);
  utility::registersharedfunc(#"stealth_enemy", #"init", &enemy_mp::init);
  utility::registersharedfunc(#"stealth", #"revertaiaccuracy", &manager_mp::revertaiaccuracy);
  utility::registersharedfunc(#"stealth", #"hash_88f1e6bd1abde097", &manager_mp::dropaiaccuracy);
}

function anim_init() {
  utility::registersharedfunc(#"anim", #"scriptmodelplayanimdeltamotion", &function_5dcd2d3a7a266a1);
  utility::registersharedfunc(#"anim", #"asm_playfacialanim", &asm_mp::asm_playfacialanim_mp);
  utility::registersharedfunc(#"anim", #"handlenotetrack", &notetracks_mp::handlenotetrack);
  utility::registersharedfunc(#"anim", #"anim_scene", &anim_scene::anim_scene);
  utility::registersharedfunc(#"anim", #"hash_b9f4226add616f8a", &anim_scene::anim_scene_create_actor);
  utility::registersharedfunc(#"anim", #"anim_player_solo", &anim_mp::anim_player_solo);
}

function hud_init() {
  utility::registersharedfunc(#"hud", #"hash_1332020e40385b86", &entityheadicons::setheadicon_createnewicon);
  utility::registersharedfunc(#"hud", #"setheadiconfactionimage", &entityheadicons::setheadicon_factionimage);
  utility::registersharedfunc(#"hud", #"setheadiconequipment", &entityheadicons::setheadicon_equipment);
  utility::registersharedfunc(#"hud", #"setheadicondeleteicon", &entityheadicons::setheadicon_deleteicon);
  utility::registersharedfunc(#"hud", #"hash_f1797dc75abe3ec9", &entityheadicons::setheadicon_removeclientfrommask);
  utility::registersharedfunc(#"hud", #"hash_f87cc43478995323", &entityheadicons::setheadicon_addclienttomask);
  utility::registersharedfunc(#"hud", #"showsplash", &hud_message::showsplash);
  utility::registersharedfunc(#"hud", #"teamplayercardsplash", &hud_util::teamplayercardsplash);
  utility::registersharedfunc(#"hud", #"showerrormessage", &hud_message::showerrormessage);
  utility::registersharedfunc(#"hud", #"hash_c7e4b934519559a1", &hud_util::createhudelem);
  utility::registersharedfunc(#"hud", #"showelem", &hud_util::showelem);
  utility::registersharedfunc(#"hud", #"hash_950b5a03d0ca1ca2", &hud_util::hideelem);
  utility::registersharedfunc(#"hud", #"setparent", &hud_util::setparent);
  utility::registersharedfunc(#"hud", #"hash_6f07e8aa7e74982", &function_66dc8b6ae969f66d);
  utility::registersharedfunc(#"hud", #"debug_iprintln", &hud_util::function_fc45922cb446818a);
}

function splash_init() {
  utility::registersharedfunc(#"splash", #"registersplashbundle", &hud_message::function_b4446495b4d8f194);
}

function killstreak_init() {
  utility::registersharedfunc(#"killstreak", #"registervisibilityomnvarforkillstreak", &killstreak_utility::registervisibilityomnvarforkillstreak);
  utility::registersharedfunc(#"killstreak", #"createstreakinfo", &killstreak_utility::createstreakinfo);
  utility::registersharedfunc(#"killstreak", #"streakdeploy_doweapontabletdeploy", &killstreakdeploy::streakdeploy_doweapontabletdeploy);
  utility::registersharedfunc(#"killstreak", #"getkillstreakairstrikeheightent", &killstreak_utility::getkillstreakairstrikeheightent);
  utility::registersharedfunc(#"killstreak", #"playkillstreaktacomdialog", &killstreak_utility::playkillstreaktacomdialog);
  utility::registersharedfunc(#"killstreak", #"playkillstreakteamleaderdialog", &killstreak_utility::playkillstreakteamleaderdialog);
  utility::registersharedfunc(#"killstreak", #"hash_925d159a404f2c61", &killstreak_utility::function_d546aaa588f088c3);
  utility::registersharedfunc(#"killstreak", #"restorekillstreakplayerangles", &killstreak_utility::restorekillstreakplayerangles);
  utility::registersharedfunc(#"killstreak", #"recordkillstreakendstats", &killstreak_utility::recordkillstreakendstats);
  utility::registersharedfunc(#"killstreak", #"hash_bf17c172d25e8b3d", &killstreaks::function_2d953e6a25a2ccd4);
  utility::registersharedfunc(#"killstreak", #"killstreak_setmainvision", &killstreak_utility::killstreak_setmainvision);
  utility::registersharedfunc(#"killstreak", #"killstreak_setsubvision", &killstreak_utility::killstreak_setsubvision);
  utility::registersharedfunc(#"killstreak", #"iskillstreakweapon", &weapon::iskillstreakweapon);
  utility::registersharedfunc(#"killstreak", #"killstreak_registerminimapinfo", &killstreak_utility::killstreak_registerminimapinfo);
  utility::registersharedfunc(#"killstreak", #"killstreak_setupvehicledamagefunctionality", &killstreak_utility::killstreak_setupvehicledamagefunctionality);
  utility::registersharedfunc(#"killstreak", #"killstreak_updatedamagestate", &killstreak_utility::killstreak_updatedamagestate);
  utility::registersharedfunc(#"killstreak", #"playerkillstreakgetownerlookatignoreents", &killstreak_utility::playerkillstreakgetownerlookatignoreents);
  utility::registersharedfunc(#"killstreak", #"killstreak_dangernotifyplayersinrange", &killstreak_utility::killstreak_dangernotifyplayersinrange);
  utility::registersharedfunc(#"killstreak", #"streakdeploy_doweaponfireddeploy", &killstreakdeploy::streakdeploy_doweaponfireddeploy);
  utility::registersharedfunc(#"killstreak", #"streakdeploy_doweaponswitchdeploy", &killstreakdeploy::streakdeploy_doweaponswitchdeploy);
  utility::registersharedfunc(#"killstreak", #"killstreak_switchbacklastweapon", &killstreak_utility::killstreak_switchbacklastweapon);
  utility::registersharedfunc(#"killstreak", #"getridofkillstreakdeployweapon", &killstreakdeploy::getridofkillstreakdeployweapon);
  utility::registersharedfunc(#"killstreak", #"hash_1fa18935c88e6b0c", &killstreak_utility::function_e4f54128963e182);
  utility::registersharedfunc(#"killstreak", #"hash_e8bc04d0addc2342", &killstreak_utility::function_3fcc14f5507d62f4);
  utility::registersharedfunc(#"killstreak", #"getkillstreakminimapicon", &killstreak_utility::function_d734101502c23572);
  utility::registersharedfunc(#"killstreak", #"hash_183e3c892b7ef047", &killstreaks::function_b0968a642165bfd8);
  utility::registersharedfunc(#"killstreak", #"hash_5f93815d19d9921b", &killstreaks::function_b3d3d7cda6e39b82);
  utility::registersharedfunc(#"killstreak", #"hash_3163ed1117273710", &killstreaks::function_fc31d62878be253b);
  utility::registersharedfunc(#"killstreak", #"getplayerstreakdata", &killstreaks::getplayerstreakdata);
  utility::registersharedfunc(#"killstreak", #"init", &init_mp::init);
  utility::registersharedfunc(#"killstreak", #"addtoactivekillstreaklist", &killstreak::addtoactivekillstreaklist);
  utility::registersharedfunc(#"killstreak", #"logkillstreakevent", &matchdata::logkillstreakevent);
  utility::registersharedfunc(#"killstreak", #"givekillstreak", &killstreaks::givekillstreak);
  utility::registersharedfunc(#"killstreak", #"hash_df668152abd6a89c", &killstreaks::dokillstreakaction);
  utility::registersharedfunc(#"killstreak", #"killstreakmakevehicle", &killstreak::killstreak_make_vehicle);
  utility::registersharedfunc(#"killstreak", #"killstreaksetpremoddamagecallback", &killstreak::killstreak_set_pre_mod_damage_callback);
  utility::registersharedfunc(#"killstreak", #"killstreaksetpostmoddamagecallback", &killstreak::killstreak_set_post_mod_damage_callback);
  utility::registersharedfunc(#"killstreak", #"killstreaksetdeathcallback", &killstreak::killstreak_set_death_callback);
  utility::registersharedfunc(#"killstreak", #"hash_eb373f8102edadec", &killstreak::function_ca92421b98cb1c5);
  utility::registersharedfunc(#"killstreak", #"maxvehiclesallowed", &killstreak::maxvehiclesallowed);
  utility::registersharedfunc(#"killstreak", #"currentactivevehiclecount", &killstreak::currentactivevehiclecount);
  utility::registersharedfunc(#"killstreak", #"allowridekillstreakplayerexit", &killstreaks::allowridekillstreakplayerexit);
  utility::registersharedfunc(#"killstreak", #"killstreakhit", &killstreaks::killstreakhit);
  utility::registersharedfunc(#"killstreak", #"getmodifieddamageusingdamagetuning", &killstreak::getmodifieddamageusingdamagetuning);
  utility::registersharedfunc(#"killstreak", #"getmodifiedantikillstreakdamage", &killstreak::getmodifiedantikillstreakdamage);
  utility::registersharedfunc(#"killstreak", #"iskillstreakweapon", &weapon::iskillstreakweapon);
  utility::registersharedfunc(#"killstreak", #"hash_a32facf8aac952e6", &killstreak::dodamagetokillstreak);
  utility::registersharedfunc(#"killstreak", #"removefromactivekillstreaklist", &killstreak::removefromactivekillstreaklist);
  utility::registersharedfunc(#"killstreak", #"awardkillstreakfromstruct", &killstreaks::awardkillstreakfromstruct);
  utility::registersharedfunc(#"killstreak", #"getselectmappoint", &mapselect::function_ec95e9f1b6d329fb);
  utility::registersharedfunc(#"killstreak", #"hash_bc456c37cf700436", &mapselect::function_74e31405d43e142);
  utility::registersharedfunc(#"killstreak", #"setkillstreakcontrolpriority", &killstreak::setkillstreakcontrolpriority);
  utility::registersharedfunc(#"killstreak", #"hash_b5eddc2dc7204c48", &killstreaks::updatescrapassistdataforcecredit);
  utility::registersharedfunc(#"killstreak", #"hash_f2d5befc5c885d5a", &killstreaks::updatescrapassistdata);
  utility::registersharedfunc(#"killstreak", #"processscrapassist", &events::processscrapassist);
  utility::registersharedfunc(#"killstreak", #"gettargetmarker", &target_marker::gettargetmarker);
  utility::registersharedfunc(#"killstreak", #"waittill_confirm_or_cancel", &mapselect::waittill_confirm_or_cancel);
  utility::registersharedfunc(#"killstreak", #"awardkillstreak", &killstreaks::awardkillstreak);
  utility::registersharedfunc(#"killstreak", #"registerkillstreak", &killstreaks::registerkillstreak);
  utility::registersharedfunc(#"killstreak", #"registerkillstreakdamagedealingweapon", &killstreaks::registerkillstreakdamagedealingweapon);
  utility::registersharedfunc(#"killstreak", #"getkillstreaknamefromweapon", &killstreak::getkillstreaknamefromweapon);
  utility::registersharedfunc(#"killstreak", #"registerkillstreakstowableweapon", &killstreaks::registerkillstreakstowableweapon);
  utility::registersharedfunc(#"killstreak", #"handlemovingplatform", &manual_turret_mp::manual_turret_handlemovingplatform);
  utility::registersharedfunc(#"killstreak", #"registerkillstreakweaponfire", &killstreaks::function_9cd71155dc67fd8c);
  utility::registersharedfunc(#"killstreak", #"hash_5f93815d19d9921b", &killstreaks::function_b3d3d7cda6e39b82);
  utility::registersharedfunc(#"killstreak", #"hash_3163ed1117273710", &killstreaks::function_fc31d62878be253b);
  utility::registersharedfunc(#"killstreak", #"getplayerstreakdata", &killstreaks::getplayerstreakdata);
  utility::registersharedfunc(#"killstreak", #"hash_ae9fad232ee97408", &killstreak_utility::function_b5d94c2d60f51b9d);
  utility::registersharedfunc(#"player", #"isenemy", &player_utility::isenemy);
  utility::registersharedfunc(#"challenges", #"onhack", &challenges::function_8e891c96efe9f293);
}

function equipment_init() {
  utility::registersharedfunc(#"equipment", #"hash_e54f01be6ce23bab", &equipment_utility::function_364a1a0e0c018518);
  utility::registersharedfunc(#"throwing_knife", #"init", &throwing_knife_mp::throwing_knife_mp_init);
  utility::registersharedfunc(#"equipment", #"takeequipment", &equipment_mp::takeequipment);
  utility::registersharedfunc(#"equipment", #"giveequipment", &equipment_mp::giveequipment);
  utility::registersharedfunc(#"equipment", #"hasequipment", &equipment_mp::hasequipment);
  utility::registersharedfunc(#"equipment", #"findequipmentslot", &equipment_mp::findequipmentslot);
  utility::registersharedfunc(#"equipment", #"getequipmentammo", &equipment_mp::getequipmentammo);
  utility::registersharedfunc(#"equipment", #"setequipmentammo", &equipment_mp::setequipmentammo);
  utility::registersharedfunc(#"equipment", #"getequipmenttableinfo", &equipment_mp::getequipmenttableinfo);
  utility::registersharedfunc(#"equipment", #"getequipmentreffromweapon", &equipment_mp::getequipmentreffromweapon);
  utility::registersharedfunc(#"equipment", #"getequipmentbundlefromweaponname", &equipment_mp::getequipmentbundlefromweaponname);
  utility::registersharedfunc(#"equipment", #"hash_a31173b8db8c74c0", &equipment_mp::hackequipment);
  utility::registersharedfunc(#"equipment", #"hash_d1613d1359f2871d", &weapons::isplantedequipment);
  utility::registersharedfunc(#"equipment", #"deleteexplosive", &weapons::deleteexplosive);
  utility::registersharedfunc(#"equipment", #"givescoreforequipment", &killstreaks::givescoreforequipment);
  utility::registersharedfunc(#"equipment", #"makeexplosiveusabletag", &weapons::makeexplosiveusabletag);
  utility::registersharedfunc(#"equipment", #"hash_abbcd9152e41d77f", &nvg::function_c58b7b66805088f5);
  utility::registersharedfunc(#"equipment", #"combatrecordtacticalstat", &damage::combatrecordtacticalstat);
  utility::registersharedfunc(#"oxygenmask", #"init", &oxygenmask_mp::init);
  utility::registersharedfunc(#"equipment", #"remoteinteractsetup", &equipment_interact::remoteinteractsetup);
  utility::registersharedfunc(#"equipment", #"getmineignorelist", &equipment::get_mine_ignore_list);
  utility::registersharedfunc(#"equipment", #"watchflightcollision", &equipment::watch_flight_collision);
}

function entity_init() {
  utility::registersharedfunc(#"entity", #"registerspawn", &ent_manager::registerspawn);
  utility::registersharedfunc(#"entity", #"registerspawncount", &ent_manager::registerspawncount);
  utility::registersharedfunc(#"entity", #"deregisterspawn", &ent_manager::deregisterspawn);
  utility::registersharedfunc(#"entity", #"touchingbadtrigger", &entity::touchingbadtrigger);
  utility::registersharedfunc(#"entity", #"hash_cb0d9e569e0f2002", &script::delayentdelete);
  utility::registersharedfunc(#"entity", #"istouchingboundstrigger", &entity::istouchingboundstrigger);
}

function perk_init() {
  utility::registersharedfunc(#"perk", #"giveperk", &perk::giveperk);
  utility::registersharedfunc(#"perk", #"removeperk", &perk::removeperk);
  utility::registersharedfunc(#"perk", #"giveperk", &perk::giveperk);
  utility::registersharedfunc(#"perk", #"activateperk", &perks::activateperk);
  utility::registersharedfunc(#"perk", #"block", &perk::blockperkfunction);
  utility::registersharedfunc(#"perk", #"Unblock", &perk::unblockperkfunction);
  utility::registersharedfunc(#"perk", #"perkpackage_giveoverridefieldupgrades", &perkpackage::perkpackage_giveoverridefieldupgrades);
  utility::registersharedfunc(#"perk", #"notifyperkbuffactive", &perks::notifyperkbuffactive);
  utility::registersharedfunc(#"perk", #"setperkbuffactive", &perks::setperkbuffactive);
  utility::registersharedfunc(#"perk", #"isperkinloadout", &perks::isperkinloadout);
}

function player_init() {
  utility::registersharedfunc(#"player", #"playerisalive", &player::isreallyalive);
  utility::registersharedfunc(#"player", #"getsuperfaction", &player_utility::getplayersuperfaction);
  utility::registersharedfunc(#"player", #"enableplayeruse", &enableplayeruse);
  utility::registersharedfunc(#"player", #"disableplayeruse", &disableplayeruse);
  utility::registersharedfunc(#"player", #"playerhide", &player_utility::function_dbe5a52a6654a982);
  utility::registersharedfunc(#"player", #"playershow", &player_utility::function_b54a1e23734ef07);
  utility::registersharedfunc(#"player", #"playersareenemies", &player_utility::playersareenemies);
  utility::registersharedfunc(#"player", #"getplayerdata", &getplayerdata);
  utility::registersharedfunc(#"player", #"setplayerdata", &setplayerdata);
  utility::registersharedfunc(#"player", #"controlturreton", &controlturreton);
  utility::registersharedfunc(#"player", #"controlturretoff", &controlturretoff);
  utility::registersharedfunc(#"player", #"suicide", &suicide);
  utility::registersharedfunc(#"player", #"ishost", &ishost);
  utility::registersharedfunc(#"player", #"getplayerguid", &player_utility::getplayerguid);
  utility::registersharedfunc(#"player", #"setscriptmoverkillcam", &setscriptmoverkillcam);
  utility::registersharedfunc(#"player", #"hash_d65b880897cec134", &challenges::challengesenabledforplayer);
  utility::registersharedfunc(#"player", #"getplayerclientnum", &player_utility::getplayerclientnum);
  utility::registersharedfunc(#"player", #"setusingremote", &player::setusingremote);
  utility::registersharedfunc(#"player", #"clearusingremote", &player::clearusingremote);
  utility::registersharedfunc(#"player", #"freezecontrols", &player::_freezecontrols);
  utility::registersharedfunc(#"player", #"freezecontrolsdebug", &player::function_b8d64912ebafb09);
  utility::registersharedfunc(#"player", #"freezelookcontrols", &player::_freezelookcontrols);

  utility::registersharedfunc(#"player", #"printgameaction", &print::printgameaction);

  utility::registersharedfunc(#"player", #"doscoreevent", &points::doscoreevent);
  utility::registersharedfunc(#"player", #"hash_c2eed707cc193392", &player::setthirdpersondof);
  utility::registersharedfunc(#"player", #"hideminimap", &player::hideminimap);
  utility::registersharedfunc(#"player", #"showminimap", &player::showminimap);
  utility::registersharedfunc(#"player", #"getplayersinradius", &player_utility::script_getplayersinradius);
  utility::registersharedfunc(#"player", #"hash_dd0be52eabcd58ce", &player_utility::isfriendly);
  utility::registersharedfunc(#"player", #"isreallyalive", &player::isreallyalive);
  utility::registersharedfunc(#"player", #"hash_99817435900eafd7", &class::loadout_finalizeweapons);
  utility::registersharedfunc(#"player", #"getoperatorref", &operator::getoperatorref);
  utility::registersharedfunc(#"player", #"getsuperfactionindex", &operator::function_2d5c14a8c98cf89d);
  utility::registersharedfunc(#"player", #"hash_6dd14ba6248f5d2b", &operator::function_dc48b1d8163a5d60);
  utility::registersharedfunc(#"player", #"hash_a53ceb859c8f1796", &player::isinlaststand);
  utility::registersharedfunc(#"player", #"hash_f8183f8fa80095b9", &player::isaliveandnotinlaststand);
  utility::registersharedfunc(#"player", #"disableclassswapallowed", &class::disableclassswapallowed);
  utility::registersharedfunc(#"player", #"getgametypehealthperframe", &playerhealth::getgametypehealthperframe);
  utility::registersharedfunc(#"player", #"issuperinuse", &supers_mp::issuperinuse);
  utility::registersharedfunc(#"player", #"getcurrentsuper", &supers_mp::getcurrentsuper);
  utility::registersharedfunc(#"player", #"getcurrentsuperref", &supers_mp::getcurrentsuperref);
  utility::registersharedfunc(#"player", #"hasselfrevivetoken", &laststand::hasselfrevivetoken);
  utility::registersharedfunc(#"player", #"hash_80ecf55a4faa8347", &laststand::exit);
  utility::registersharedfunc(#"player", #"hash_a9665bbe77d890a2", &laststand::function_16a34021e980083d);
  utility::registersharedfunc(#"player", #"isjuggernaut", &killstreak::isjuggernaut);
  utility::registersharedfunc(#"player", #"hash_896c9a2df0338ae3", &juggernaut::jugg_removejuggernaut);
  utility::registersharedfunc(#"player", #"preloadandqueueclass", &class::preloadandqueueclass);
  utility::registersharedfunc(#"player", #"savefavoriteloadout", &class::savefavoriteloadout);
  utility::registersharedfunc(#"player", #"playerwaittillstreamhintcomplete", &streamhint::playerwaittillstreamhintcomplete);
  utility::registersharedfunc(#"player", #"doonactionscoreevent", &namespace_5f4bb62dbf67ff87::doonactionscoreevent);
  utility::registersharedfunc(#"player", #"getuniqueid", &player::getuniqueid);
  utility::registersharedfunc(#"player", #"hash_19068109bf82667c", &gameobjects::init_player_gameobjects);
  utility::registersharedfunc(#"player", #"shellshock", &shellshock_utility_cpmp::_shellshock);
  utility::registersharedfunc(#"player", #"stopshellshock", &shellshock_utility_cpmp::_stopshellshock);
  utility::registersharedfunc(#"player", #"fadetoblackforplayer", &game_utility::fadetoblackforplayer);
  utility::registersharedfunc(#"player", #"playerhasmoved", &playerlogic::playerhasmoved);
  utility::registersharedfunc(#"player", #"checkhit", &weapons::checkhit);
  utility::registersharedfunc(#"player", #"setdof_cruisefirst", undefined);
  utility::registersharedfunc(#"player", #"hash_80107141a969fd8a", &weapons::addextramovespeed);
  utility::registersharedfunc(#"player", #"hash_e8056e3228b2fa4b", &weapons::removeextramovespeed);
  utility::registersharedfunc(#"player", #"updatemovespeed", &weapons::updatemovespeedscale);
  utility::registersharedfunc(#"player", #"hash_f68bac609381d644", &weapons::function_6dc9cf7257519243);
  utility::registersharedfunc(#"player", #"hash_17aaf00cf60c7a97", &weapons::function_c0a6483a3e0d7ebe);
  utility::registersharedfunc(#"player", #"setscriptmoverkillcam", &setscriptmoverkillcam);
  utility::registersharedfunc(#"player", #"hash_9b3d8cb1332935cd", &compass::setupminimap);
  utility::registersharedfunc(#"player", #"hash_c7518ff78ce0b708", &armor::function_2e65f2dc03880e80);
  utility::registersharedfunc(#"player", #"hash_a539df2469b1b179", &armor::function_d5a70920ade0262e);
  utility::registersharedfunc(#"player", #"hash_5ddff9b3adcdae3a", &armor::function_521cde7757e75f0b);
  utility::registersharedfunc(#"player", #"hash_8622afcf80deaeac", &common::function_ac4bf3256b2545e3);
  utility::registersharedfunc(#"player", #"hash_f42c37ef5b209a91", &common::function_a0f5c85d465c5f0a);
  utility::registersharedfunc(#"player", #"hash_b885d6037185a56e", &common::function_11a0a06c67c80f4d);
  utility::registersharedfunc(#"player", #"hash_1f1ccdc6843fdbb", &common::function_8ff835bf23198a0);
  utility::registersharedfunc(#"player", #"hash_a769545511e9bef", &common::function_d85a92c557ea5a52);
  utility::registersharedfunc(#"player", #"hash_8474559e450a5def", &isspectatinganyone);
}

function host_migration_init() {
  utility::registersharedfunc(#"hostmigration", #"waitlongdurationwithpause", &hostmigration::waitlongdurationwithhostmigrationpause);
  utility::registersharedfunc(#"hostmigration", #"waittillnotifyortimeoutpause", &hostmigration::waittill_notify_or_timeout_hostmigration_pause);
}

function vehicle_init() {
  utility::registersharedfunc(#"vehicle", #"vehicle_damage_clearvisuals", &vehicle_damage::clear_visuals);
  utility::registersharedfunc(#"vehicle", #"getvehicle", &player_utility::getvehicle);
  utility::registersharedfunc(#"vehicle", #"hash_b5fe1e65eb52639c", &vehicle_occupancy::function_338f50d73ebf6fe4);
  utility::registersharedfunc(#"vehicle", #"vehicle_occupancy_exit", &vehicle_occupancy::exit);
  utility::registersharedfunc(#"vehicle", #"vehicleminesgetleveldataformine", &vehicle_mines::function_143a1628400aebb1);
  utility::registersharedfunc(#"vehicle", #"vehicleminesisfriendlytomine", &vehicle_mines::function_56d954c642e8acea);
  utility::registersharedfunc(#"vehicle", #"vehicleminesshouldvehicletriggermine", &vehicle_mines::function_60d53a1a3bd504cd);
  utility::registersharedfunc(#"vehicle", #"vehicleminesminetrigger", &vehicle_mines::trigger_mine);
  utility::registersharedfunc(#"vehicle", #"vehicleshowonminimap", &vehicleshowonminimap);
  utility::registersharedfunc(#"vehicle", #"vehicleshowonminimapforclient", &vehicleshowonminimapforclient);
  utility::registersharedfunc(#"vehicle", #"spawnhelicopter", &spawnhelicopter);
  utility::registersharedfunc(#"vehicle", #"setvehicleturretcamo", &setvehicleturretcamo);
  utility::registersharedfunc(#"vehicle", #"init", &vehicle_mp::vehicle_mp_init);
  utility::registersharedfunc(#"vehicle", #"incrementfauxvehiclecount", &killstreak::incrementfauxvehiclecount);
  utility::registersharedfunc(#"vehicle", #"decrementfauxvehiclecount", &killstreak::decrementfauxvehiclecount);
  utility::registersharedfunc(#"vehicle", #"clearvehiclereservation", &vehicle_tracking::function_4f76f5b4541acef1);
  utility::registersharedfunc(#"vehicle", #"hash_f8b63fea7b6f753f", &vehicle::isvehicleweapon);
  utility::registersharedfunc(#"vehicle", #"hash_d619f6815b2b6782", &damage_utility::register_vehicle_damage_callback);
  utility::create_func_ref("fastrope_anim", &vehicle_mp::fastrope_anim);
  utility::create_func_ref("vehicle_door_anim", &vehicle_mp::vehicle_anim);
  utility::create_func_ref("vehiclePlayAnim", &vehicleplayanim);
  utility::create_func_ref("vehicleClearAnims", &vehicleclearanims);
}

function ping_init() {
  utility::registersharedfunc(#"ping", #"create", &calloutmarkerping::createcallout);
  utility::registersharedfunc(#"ping", #"hash_83e18743373d032b", &calloutmarkerping::function_3c501da3379eca0a);
}

function game_init() {
  utility::registersharedfunc(#"game", #"forcenetfieldhighlod", &function_2fbc21ea8098cbcd);
  utility::registersharedfunc(#"game", #"hash_d52a48c01b2f580e", &getprogressiondata);
  utility::registersharedfunc(#"game", #"setprogressiondata", &setprogressiondata);
  utility::registersharedfunc(#"game", #"hash_9b0dc89d7217eab6", &game_utility::gettimepassed);
  utility::registersharedfunc(#"game", #"shouldmodesetsquads", &squad_utility::shouldmodesetsquads);
  utility::registersharedfunc(#"game", #"isusingmatchrulesdata", &isusingmatchrulesdata);
  utility::registersharedfunc(#"game", #"getmatchrulesdata", &getmatchrulesdata);
  utility::registersharedfunc(#"game", #"getmatchdata", &getmatchdata);
  utility::registersharedfunc(#"game", #"getgametype", &game_utility::getgametype);
  utility::registersharedfunc(#"game", #"isdedicatedserver", &isdedicatedserver);
  utility::registersharedfunc(#"game", #"getteamdata", &teams::getteamdata);
  utility::registersharedfunc(#"game", #"createobjective", &objidpoolmanager::createobjective);
  utility::registersharedfunc(#"game", #"createobjectiveengineer", &objidpoolmanager::createobjective_engineer);
  utility::registersharedfunc(#"game", #"createobjectivehidden", &objidpoolmanager::createobjective_hidden);
  utility::registersharedfunc(#"game", #"requestobjectiveid", &objidpoolmanager::requestobjectiveid);
  utility::registersharedfunc(#"game", #"returnobjectiveid", &objidpoolmanager::returnobjectiveid);
  utility::registersharedfunc(#"game", #"hash_7d7c99a2b3349596", &objidpoolmanager::function_e4d6a71507372662);
  utility::registersharedfunc(#"game", #"handlemovingplatforms", &movers::handle_moving_platforms);
  utility::registersharedfunc(#"game", #"handlemovingplatformtouch", &movers::handle_moving_platform_touch);
  utility::registersharedfunc(#"game", #"registerentforoob", &outofbounds::registerentforoob);
  utility::registersharedfunc(#"game", #"clearoob", &outofbounds::clearoob);
  utility::registersharedfunc(#"game", #"onenteroobtrigger", &outofbounds::onenteroobtrigger);
  utility::registersharedfunc(#"game", #"onexitoobtrigger", &outofbounds::onexitoobtrigger);
  utility::registersharedfunc(#"game", #"checkinvalidoobtriggers", &outofbounds::checkinvalidoobtriggers);
  utility::registersharedfunc(#"game", #"getsquadmates", &teams::getsquadmates);
  utility::registersharedfunc(#"game", #"hash_eb292e2312a12f68", &player_frame_update_aggregator::registerplayerframeupdatecallback);
  utility::registersharedfunc(#"game", #"trysaylocalsound", &battlechatter_mp::trysaylocalsound);
  utility::registersharedfunc(#"game", #"addrecentattacker", &battlechatter_mp::addrecentattacker);
  utility::registersharedfunc(#"game", #"hash_ba0793a371e873b6", &print::tutorialprint);
  utility::registersharedfunc(#"game", #"setovertimelimitdvar", &game_utility_mp::setovertimelimitdvar);
  utility::registersharedfunc(#"game", #"gethostplayer", &gamelogic_mp::gethostplayer);
  utility::registersharedfunc(#"game", #"makeenterexittrigger", &trigger::makeenterexittrigger);
  utility::registersharedfunc(#"game", #"registersentient", &sentientpoolmanager::registersentient);
  utility::registersharedfunc(#"game", #"unregistersentient", &sentientpoolmanager::unregistersentient);
  utility::registersharedfunc(#"game", #"hash_fd5418c08e9b35ce", &flags::gameflagclear);
  utility::registersharedfunc(#"game", #"hash_cc3439d8b0f2281f", &flags::gameflag);
  utility::registersharedfunc(#"game", #"getitemdroporiginandangles", &pickups::getitemdroporiginandangles);
  utility::registersharedfunc(#"game", #"hash_81832f796cc7fa73", &game_utility_mp::isjuggermoshgamemode);
  utility::registersharedfunc(#"game", #"getoperatorcustomization", &operator::getoperatorcustomization);
  utility::registersharedfunc(#"game", #"registeronluieventcallback", &lui_game_event_aggregator::registeronluieventcallback);
  utility::registersharedfunc(#"game", #"isloadoutindexdefault", &menus::isloadoutindexdefault);
  utility::registersharedfunc(#"game", #"getclasschoice", &menus::getclasschoice);
  utility::registersharedfunc(#"game", #"createhintobject", &gameobjects::createhintobject);
  utility::registersharedfunc(#"game", #"processtouchent", &gameobjects::processtouchent);
  utility::registersharedfunc(#"game", #"updateuiprogress", &gameobjects::updateuiprogress);
  utility::registersharedfunc(#"game", #"non_player_add_ignore_damage_signature", &damage::non_player_add_ignore_damage_signature);
  utility::registersharedfunc(#"game", #"non_player_remove_ignore_damage_signature", &damage::non_player_remove_ignore_damage_signature);
  utility::registersharedfunc(#"game", #"registerscoreinfo", &rank::registerscoreinfo);
  utility::registersharedfunc(#"game", #"addspawnviewer", &spawnlogic::addspawnviewer);
  utility::registersharedfunc(#"game", #"removespawnviewer", &spawnlogic::removespawnviewer);
  utility::registersharedfunc(#"game", #"ispointinoutofbounds", &outofbounds::ispointinoutofbounds);
  utility::registersharedfunc(#"game", #"hash_9f5916152dc84f2a", &spawnlogic::findboxcenter);
  utility::registersharedfunc(#"game", #"isteamreviveenabled", &game_utility_mp::isteamreviveenabled);
  utility::registersharedfunc(#"game", #"hash_b59823ee25c7e338", &common::function_6b65663570bf5d41);
  utility::registersharedfunc(#"game", #"hash_3344b007b716de5", &game_utility_mp::function_18eeb0e3becb75c2);
  utility::registersharedfunc(#"game", #"hash_d29df7993be117ab", &game_utility_mp::islifelimited);
  utility::registersharedfunc(#"game", #"squadasteamenabled", &teams::squadasteamenabled);
  utility::registersharedfunc(#"game", #"hash_5efb2e5bbff12fc6", &teams::function_d032b36d01bbbab3);
  utility::registersharedfunc(#"game", #"islaststandenabled", &game_utility_mp::islaststandenabled);
}

function spawn_init() {
  utility::registersharedfunc(#"spawn", #"removespawninfluencer", &spawnlogic::removespawninfluencer);
  utility::registersharedfunc(#"spawn", #"addspawninfluencer", &spawnlogic::addspawninfluencer);
  utility::registersharedfunc(#"spawn", #"isspawninfluenceractive", &spawnlogic::isspawninfluenceractive);
  utility::registersharedfunc(#"spawn", #"getcodehandlefromscripthandle", &spawnlogic::influencepoint_getcodehandlefromscripthandle);
}

function objective_init() {
  utility::registersharedfunc(#"objective", #"showtoplayer", &objidpoolmanager::objective_playermask_addshowplayer);
  utility::registersharedfunc(#"objective", #"hidefromplayer", &objidpoolmanager::objective_playermask_hidefrom);
  utility::registersharedfunc(#"objective", #"hidefromall", &objidpoolmanager::objective_playermask_hidefromall);
  utility::registersharedfunc(#"objective", #"setminimapalphafromentity", &objidpoolmanager::function_fdc7130613f3a8ea);
  utility::registersharedfunc(#"objective", #"objective_add_objective", &objidpoolmanager::objective_add_objective);
  utility::registersharedfunc(#"objective", #"objective_set_play_intro", &objidpoolmanager::objective_set_play_intro);
  utility::registersharedfunc(#"objective", #"objective_set_play_outro", &objidpoolmanager::objective_set_play_outro);
  utility::registersharedfunc(#"objective", #"update_objective_onentity", &objidpoolmanager::update_objective_onentity);
  utility::registersharedfunc(#"objective", #"update_objective_setbackground", &objidpoolmanager::update_objective_setbackground);
  utility::registersharedfunc(#"objective", #"update_objective_ownerteam", &objidpoolmanager::update_objective_ownerteam);
  utility::registersharedfunc(#"objective", #"update_objective_ownerclient", &objidpoolmanager::update_objective_ownerclient);
}

function emp_init() {
  utility::registersharedfunc(#"emp", #"clear_emp", &emp_debuff::clear_emp);
  utility::registersharedfunc(#"emp", #"allow_emp", &emp_debuff::allow_emp);
  utility::registersharedfunc(#"emp", #"emp_debuff_get_emp_count", &emp_debuff::emp_debuff_get_emp_count);
  utility::registersharedfunc(#"emp", #"is_empd", &emp_debuff::is_empd);
  utility::registersharedfunc(#"emp", #"play_scramble", &emp_debuff::play_scramble);
  utility::registersharedfunc(#"emp", #"stop_scramble", &emp_debuff::stop_scramble);
  utility::registersharedfunc(#"emp", #"emp_debuff_get_emp_ents", &emp_debuff::empdebuff_get_emp_ents);
  utility::registersharedfunc(#"emp", #"init", &emp_debuff_mp::emp_debuff_init);
  utility::registersharedfunc(#"emp", #"emp_debuff_register", &emp_debuff::emp_debuff_register);
  utility::registersharedfunc(#"emp", #"emp_debuff_deregister", &emp_debuff::emp_debuff_deregister);
}

function execution_init() {
  utility::registersharedfunc(#"executions", #"is_in_takedown", &execution::is_in_takedown);
  utility::registersharedfunc(#"execution", #"isinexecutionattack", &isinexecutionattack);
  utility::registersharedfunc(#"execution", #"isinexecutionvictim", &isinexecutionvictim);
  utility::registersharedfunc(#"execution", #"init", &execution_mp::execution_mp_init);
}

function function_534246ca22df6341() {
  utility::registersharedfunc(#"weapons", #"hash_ab76b187280ae421", &damage_effects::enableburnfx);
  utility::registersharedfunc(#"weapons", #"disableburnfx", &damage_effects::disableburnfx);
  utility::registersharedfunc(#"weapons", #"hash_d4f96f0f31a2a165", &damage_effects::enableburnfxfortime);
}

function weapons_init() {
  utility::registersharedfunc(#"weapons", #"setmissileminimapvisible", &function_ac9df9f2a8e033db);
  utility::registersharedfunc(#"weapons", #"setmissileimpactminimapicon", &function_519a796719d62198);
  utility::registersharedfunc(#"weapons", #"hash_a02d1dbbb057f8b0", &function_681f2a0d5c7420db);
  utility::registersharedfunc(#"weapons", #"hash_b36b4b3fd3a15594", &function_d0fcbff5a25cc481);
  utility::registersharedfunc(#"weapons", #"hash_3db33cbf4379d27d", &function_d93054349b7f4e82);
  utility::registersharedfunc(#"weapons", #"saveweaponstates", &weapon_utility::saveweaponstates);
  utility::registersharedfunc(#"weapons", #"switchtoweapon", &inventory_utility::_switchtoweapon);
  utility::registersharedfunc(#"weapons", #"switchtoweaponimmediate", &inventory_utility::_switchtoweaponimmediate);
  utility::registersharedfunc(#"weapons", #"giveweapon", &inventory_utility::_giveweapon);
  utility::registersharedfunc(#"weapons", #"takeweapon", &inventory_utility::_takeweapon);
  utility::registersharedfunc(#"weapons", #"getridofweapon", &inventory_utility::getridofweapon);
  utility::registersharedfunc(#"weapons", #"forcevalidweapon", &inventory_utility::forcevalidweapon);
  utility::registersharedfunc(#"weapons", #"domonitoredweaponswitch", &inventory_utility::domonitoredweaponswitch);
  utility::registersharedfunc(#"weapons", #"isswitchingtoweaponwithmonitoring", &inventory_utility::isswitchingtoweaponwithmonitoring);
  utility::registersharedfunc(#"weapons", #"abortmonitoredweaponswitch", &inventory_utility::abortmonitoredweaponswitch);
  utility::registersharedfunc(#"weapons", #"iscurrentweapon", &inventory_utility::iscurrentweapon);
  utility::registersharedfunc(#"weapons", #"givegunlessweapon", &inventory_utility::givegunlessweapon);
  utility::registersharedfunc(#"weapons", #"hash_dd63ae4d5f594a39", &inventory_utility::takegunlessweapon);
  utility::registersharedfunc(#"weapons", #"issharpmeleeweapon", &weapon_utility::issharpmeleeweapon);
  utility::registersharedfunc(#"weapons", #"islockedonto", &weapon_utility::islockedonto);
  utility::registersharedfunc(#"weapons", #"hasincoming", &weapon_utility::hasincoming);
  utility::registersharedfunc(#"weapons", #"hasbunkerbustersattached", &weapon_utility::hasbunkerbustersattached);
  utility::registersharedfunc(#"weapons", #"isbulletweapon", &weapon_utility::isbulletweapon);
  utility::registersharedfunc(#"weapons", #"hash_591d84c60e3b7802", &weapon_utility::function_d2c8356dc369d9ce);
  utility::registersharedfunc(#"weapons", #"hash_e2adafa41f9e4a45", &weapon_utility::function_d2c8356dc369d9ce);
  utility::registersharedfunc(#"weapons", #"_launchgrenade", &weapon::_launchgrenade);
  utility::registersharedfunc(#"weapons", #"hash_cbe6f240c4185aed", &weapon::mapweapon);
  utility::registersharedfunc(#"weapons", #"gas_createtrigger", &gas_grenade::gas_createtrigger);
  utility::registersharedfunc(#"weapons", #"iscacprimaryorsecondary", &weapon::iscacprimaryorsecondary);
  utility::registersharedfunc(#"weapons", #"attachmentisselectable", &weapon::attachmentisselectable);
  utility::registersharedfunc(#"weapons", #"attachmentisdefault", &weapon::function_41e030f22f72468c);
  utility::registersharedfunc(#"weapons", #"hash_8f8c7ad6b7361eb1", &weapons::function_7cc000a4d4bc9a60);
  utility::registersharedfunc(#"weapons", #"savetogglescopestates", &weapons::savetogglescopestates);
  utility::registersharedfunc(#"weapons", #"savealtstates", &weapons::savealtstates);
  utility::registersharedfunc(#"weapons", #"updatesavedaltstate", &weapons::updatesavedaltstate);
  utility::registersharedfunc(#"weapons", #"hash_4d5ead594208e17c", &weapons::function_bc0af64402b25353);
  utility::registersharedfunc(#"weapons", #"updatetogglescopestate", &weapons::updatetogglescopestate);
  utility::registersharedfunc(#"weapons", #"onequipmentplanted", &weapons::onequipmentplanted);
  utility::registersharedfunc(#"weapons", #"removeequip", &weapons::removeequip);
  utility::registersharedfunc(#"weapons", #"magicbullet", &weapon_utility::_magicbullet);
  utility::registersharedfunc(#"weapons", #"watchforplacementfirestate", &target_marker::watchforplacementfirestate);
  utility::registersharedfunc(#"weapons", #"dropweaponfordeath", &weapons::dropweaponfordeath);
  utility::registersharedfunc(#"weapons", #"hash_fdfca8c2fd92a9de", &weapon::getweapongroup);
  utility::registersharedfunc(#"weapons", #"issuperweapon", &weapon::issuperweapon);
  utility::registersharedfunc(#"weapons", #"monitordisownedequipment", &weapons::monitordisownedequipment);
  utility::registersharedfunc(#"weapons", #"minedamagemonitor", &weapons::minedamagemonitor);
  utility::registersharedfunc(#"weapons", #"outlineequipmentforowner", &weapons::outlineequipmentforowner);
  utility::registersharedfunc(#"weapons", #"makeexplosiveunusuabletag", &weapons::makeexplosiveunusuabletag);
  utility::registersharedfunc(#"weapons", #"explosivetrigger", &weapons::explosivetrigger);
  utility::registersharedfunc(#"weapons", #"addlockedon", &weapon_utility::addlockedon);
  utility::registersharedfunc(#"weapons", #"removelockedon", &weapon_utility::removelockedon);
  utility::registersharedfunc(#"weapons", #"ismissilelauncherlockonallowed", &weapon_utility::ismissilelauncherlockonallowed);
  utility::registersharedfunc(#"weapons", #"lockonlaunchergettargetarray", &weapons::lockonlaunchers_gettargetarray);
  utility::registersharedfunc(#"weapons", #"iscurrenttertiaryweapon", &weapon::iscurrenttertiaryweapon);
  utility::registersharedfunc(#"weapons", #"hash_591d84c60e3b7802", &weapon_utility::function_d2c8356dc369d9ce);
  utility::registersharedfunc(#"weapons", #"hash_e2adafa41f9e4a45", &weapon_utility::function_d2c8356dc369d9ce);
  utility::registersharedfunc(#"weapons", #"hash_b8e796d000003888", &weapon::isgesture);
  utility::registersharedfunc(#"weapons", #"hash_e8487ac95841b053", &weapon::buildweapon);
  utility::registersharedfunc(#"weapons", #"hash_d5579912a54a3561", &weapon_utility::watchtargetlockedontobyprojectile);

  if(common_item::items_isenabled()) {
    utility::registersharedfunc(#"weapons", #"hash_3095ace2af602519", &item_weapon::function_80e13ca8b843fd9e);
    utility::registersharedfunc(#"weapons", #"hash_2331be816b77366d", &item_weapon::function_7e6b6d717dfe28d8);
  } else {
    utility::registersharedfunc(#"weapons", #"hash_3095ace2af602519", &weapon::function_dce93539f9791cd0);
    utility::registersharedfunc(#"weapons", #"hash_2331be816b77366d", &weapon::function_4816b0b66e714dd8);
  }

  utility::registersharedfunc(#"weapons_dev", #"gui_giveattachment_internal", &dev_mp::gui_giveattachment_internal);
}

function damage_init() {
  utility::registersharedfunc(#"damage", #"isheadshot", &damage_utility::isheadshot);
  utility::registersharedfunc(#"damage", #"adddamagemodifier", &damage_utility::adddamagemodifier);
  utility::registersharedfunc(#"damage", #"removedamagemodifier", &damage_utility::removedamagemodifier);
  utility::registersharedfunc(#"damage", #"isstuckdamage", &damage_utility::isstuckdamage);
  utility::registersharedfunc(#"damage", #"enqueuecorpsetablefunc", &damage::enqueuecorpsetablefunc);
  utility::registersharedfunc(#"damage", #"dequeuecorpsetablefunc", &damage::dequeuecorpsetablefunc);
  utility::registersharedfunc(#"damage", #"updatedamagefeedback", &damagefeedback::updatedamagefeedback);
  utility::registersharedfunc(#"damage", #"onkillstreakkilled", &damage::onkillstreakkilled);
  utility::registersharedfunc(#"damage", #"logattackerkillstreak", &damage::logattackerkillstreak);
  utility::registersharedfunc(#"damage", #"hash_f1088336953cf1b9", &damage::handledamagefeedback);
  utility::registersharedfunc(#"damage", #"_suicide", &damage::_suicide);
  utility::registersharedfunc(#"damage", #"hudicontype", &damagefeedback::hudicontype);
  utility::registersharedfunc(#"damage", #"handleapdamage", &damage::handleapdamage);
  utility::registersharedfunc(#"damage", #"monitordamage", &damage::monitordamage);
  utility::registersharedfunc(#"damage", #"isfmjdamage", &damage::isfmjdamage);
  utility::registersharedfunc(#"damage", #"hash_d7392453b7fe2f85", &damage::handleapammodamage);
  utility::registersharedfunc(#"damage", #"hash_bfe8f662ef6288f5", &damage::istacticaldamage);
  utility::registersharedfunc(#"damage", #"validateattacker", &damage::_validateattacker);
}

function sound_init() {
  utility::registersharedfunc(#"sound", #"playsoundtoplayer", &playsoundtoplayer_cp_mp);
  utility::registersharedfunc(#"sound", #"hash_c1ada96a574a6fd2", &dialog::leaderdialogonplayer);
  utility::registersharedfunc(#"sound", #"trysaylocalsound", &battlechatter_mp::trysaylocalsound);
  utility::registersharedfunc(#"sound", #"playkillstreakdeploydialog", &battlechatter_mp::playkillstreakdeploydialog);
  utility::registersharedfunc(#"sound", #"hash_880419d2290c0329", &sound::play_sound_on_tag);
  utility::registersharedfunc(#"sound", #"hash_ebec9891877bda7d", &player::codcastersetplayerstatuseffect);
}

function flares_init() {
  utility::registersharedfunc(#"flares", #"hash_c8c23ade5da7f4bb", &flares::flares_handleincomingstinger);
  utility::registersharedfunc(#"flares", #"reducereserves", &flares::flares_reducereserves);
  utility::registersharedfunc(#"flares", #"deploy", &flares::flares_deploy);
  utility::registersharedfunc(#"flares", #"playfx", &flares::flares_playfx);
}

function shellshock_init() {
  utility::registersharedfunc(#"shellshock", #"artillery_earthquake", &shellshock::artillery_earthquake);
  utility::registersharedfunc(#"shellshock", #"hash_e236cb7604250109", &shellshock::grenade_earthquakeatposition);
}

function ai_init() {
  utility::registersharedfunc(#"ai", #"giveaiweapon", &function_5b86372aa279b26b);
  utility::registersharedfunc(#"ai", #"onusedarmorplate", &agent_utils::function_4e993a7242cafcc2);
  utility::registersharedfunc(#"ai", #"getcorpseentity", &getcorpseentity);
}

function bots_init() {
  utility::registersharedfunc(#"bots", #"botsetstance", &botsetstance);
  utility::registersharedfunc(#"bots", #"botpressbutton", &botpressbutton);
  utility::registersharedfunc(#"bots", #"hash_c042b2ad22baf81f", &botclearbutton);
}

function fx_init() {
  utility::registersharedfunc(#"fx", #"spawnfxforclient", &function_d918a74b34d5d23);
  utility::registersharedfunc(#"fx", #"setfxkilldefondelete", &function_2834566d5f04fcb);
}

function agents_init() {
  namespace_abe3c6a0d1969d3c::function_cd44eebeae7412f5();
  utility::registersharedfunc(#"agents", #"deactivateagent", &agent_utility::deactivateagent);
  utility::registersharedfunc(#"agents", #"hash_b0162154b29139b5", &mp_agent::spawnnewagentaitype);
}

function outline_init() {
  utility::registersharedfunc(#"outline", #"outlinedisable", &outline::outlinedisable);
  utility::registersharedfunc(#"outline", #"outlineenableforplayer", &outline::outlineenableforplayer);
  utility::registersharedfunc(#"outline", #"outlineenableforteam", &outline::outlineenableforteam);
  utility::registersharedfunc(#"outline", #"hash_ad068ada1bc7aadd", &outline::_hudoutlineviewmodelenable);
  utility::registersharedfunc(#"outline", #"hash_ce25f2d2639fdd76", &outline::_hudoutlineviewmodeldisable);
}

function game_utility_init() {
  utility::registersharedfunc(#"game_utility", #"createprojectilepartition", &game_utility::createprojectilepartition);
  utility::registersharedfunc(#"game_utility", #"hash_2db015103a87210", &game_utility::function_affd501b220b03c5);
  utility::registersharedfunc(#"game_utility", #"hash_c7bd2494f8cf6f3c", &isdedicatedserver);
  utility::registersharedfunc(#"game_utility", #"init", &game_utility_mp::game_utility_mp_init);
}

function battlechatter_init() {
  level.var_37c0365dad77223 = &function_404906047e600bb9;
}

function function_404906047e600bb9(origin, maxdist = level.bcs_maxdist) {
  return function_955f614470e71cb2(origin, maxdist);
}

function dvar_utility_init() {
  utility::registersharedfunc(#"hash_5b005e45c3fa4bdf", #"hash_af05c3e889f62b9a", &dvars::getfloatproperty);
}

function rank_init() {
  utility::registersharedfunc(#"rank", #"hash_b4c081ca47d526a4", &rank::getscoreinfovalue);
  utility::registersharedfunc(#"rank", #"getscoreinfoxp", &rank::getscoreinfoxp);
  utility::registersharedfunc(#"rank", #"giverankxp", &rank::giverankxp);
  utility::registersharedfunc(#"rank", #"hash_fa38071832f37bbf", &rank::scoreeventpopup);
  utility::registersharedfunc(#"rank", #"displayscoreeventpoints", &points::displayscoreeventpoints);
  utility::registersharedfunc(#"rank", #"killeventtextpopup", &events::killeventtextpopup);
}

function supers_init() {
  utility::registersharedfunc(#"supers", #"givesuper", &supers_mp::givesuper);
  utility::registersharedfunc(#"supers", #"givesuperpoints", &supers_mp::givesuperpoints);
  utility::registersharedfunc(#"supers", #"superusefinished", &supers_mp::superusefinished);
  utility::registersharedfunc(#"supers", #"getsuperpointsneeded", &supers_mp::getsuperpointsneeded);
  utility::registersharedfunc(#"supers", #"hash_fc677b6b2e7fd6bf", &supers_mp::combatrecordsupermisc);
  utility::registersharedfunc(#"supers", #"hasaprrounds", &super_suppression_rounds::suppressionrounds_hasaprrounds);
  utility::registersharedfunc(#"supers", #"setsuperbasepoints", &supers_mp::setsuperbasepoints);
  utility::registersharedfunc(#"supers", #"refundsuper", &supers_mp::refundsuper);
  utility::registersharedfunc(#"supers", #"setsuperisinuse", &supers_mp::setsuperisinuse);
  utility::registersharedfunc(#"supers", #"setsuperisactive", &supers_mp::setsuperisactive);
  utility::registersharedfunc(#"supers", #"getcurrentsuper", &supers_mp::getcurrentsuper);
  utility::registersharedfunc(#"supers", #"trygiveuseweapon", &supers_mp::trygiveuseweapon);
  utility::registersharedfunc(#"supers", #"issuperinuse", &supers_mp::issuperinuse);
  utility::registersharedfunc(#"supers", #"updatesuperuiprogress", &supers_mp::updatesuperuiprogress);
  utility::registersharedfunc(#"supers", #"hash_81cd209cd0c8ecfe", &supers_mp::updatesuperuistate);
  utility::registersharedfunc(#"supers", #"getsuperbundlefromoffhandweaponname", &supers_mp::getsuperbundlefromoffhandweaponname);
  utility::registersharedfunc(#"supers", #"getsuperweapon", &supers_mp::getsuperweapon);
  utility::registersharedfunc(#"supers", #"handlesuperuistatechange", &supers_mp::handlesuperuistatechange);
  utility::registersharedfunc(#"supers", #"hash_d0c1f597fe066ed4", &supers_mp::function_328cd660d9471655);
  utility::registersharedfunc(#"supers", #"hash_7539ea2b0ba9b967", &supers_mp::function_63dcc4ff1dda9316);
  utility::registersharedfunc(#"supers", #"hash_5f9f3719cc732dd9", &supers_mp::function_ce731345fd5bb066);
  utility::registersharedfunc(#"supers", #"hash_eb21ce00d0d2a9ba", &supers_mp::function_8431cb348bce2a35);
  utility::registersharedfunc(#"supers", #"hash_9ab85ffac4b7745d", &supers_mp::function_b2c265eac24778f2);
}

function gamescore_init() {
  utility::registersharedfunc(#"hash_c7e424223cd6227b", #"hash_9ae5cd9ee10c9315", &gamescore::trackdebuffassist);
  utility::registersharedfunc(#"hash_c7e424223cd6227b", #"hash_db1c7a049ec90cb8", &gamescore::untrackdebuffassist);
}

function dlog_init() {
  utility::registersharedfunc(#"dlog", #"hash_b3a02403c5fa01b2", &analyticslog::logevent_fieldupgradeexpired);
  utility::registersharedfunc(#"dlog", #"hash_fc33a2bead163cec", &analyticslog::logevent_killstreakexpired);
}

function challenges_init() {
  utility::registersharedfunc(#"challenges", #"onvehiclekilled", &challenges::vehiclekilled);
  utility::registersharedfunc(#"challenges", #"reportvehicleevent", &challenges::reportvehicleevent);
  utility::registersharedfunc(#"challenges", #"onfieldupgradeend", &challenges::function_31c9b007b2bdc1aa);
  utility::registersharedfunc(#"challenges", #"onkillstreakend", &challenges::function_5a6550a72220daf8);
  utility::registersharedfunc(#"challenges", #"onping", &challenges::function_a9d044c119da4540);
  utility::registersharedfunc(#"challenges", #"hash_fdebb4c8cc9f1d5e", &challenges::function_cf263d7c7bd3344b);
}

function team_utility_init() {
  utility::registersharedfunc(#"team_utility", #"hash_5de02d9395de8621", &join_team_aggregator::registeronplayerjointeamcallback);
  utility::registersharedfunc(#"team_utility", #"getfriendlyplayers", &teams::getfriendlyplayers);
  utility::registersharedfunc(#"team_utility", #"getenemyplayers", &teams::getenemyplayers);
}

function aggregator_init() {
  utility::registersharedfunc(#"aggregator", #"registeronluieventcallback", &lui_game_event_aggregator::registeronluieventcallback);
}

function cameras_init() {
  utility::registersharedfunc(#"CAMERAS", #"hash_80de1f6532269c6d", &tactical_camera::tacticalcamera_hack);
}

function loadout_init() {
  utility::registersharedfunc(#"loadout", #"cac_getflcextraequipmentprimary", &class::cac_getflcextraequipmentprimary);
  utility::registersharedfunc(#"loadout", #"cac_getflcextraequipmentsecondary", &class::cac_getflcextraequipmentsecondary);
  utility::registersharedfunc(#"loadout", #"table_getflcextraequipmentprimary", &class::table_getflcextraequipmentprimary);
  utility::registersharedfunc(#"loadout", #"hash_96388767c1f59fd9", &class::table_getflcextraequipmentsecondary);
  utility::registersharedfunc(#"loadout", #"loadout_getclasstype", &class::loadout_getclasstype);
  utility::registersharedfunc(#"loadout", #"hash_c550982edd11c6cb", &class::cac_getextraequipmentprimary);
  utility::registersharedfunc(#"loadout", #"hash_b19221c85188b3ef", &class::cac_getextraequipmentsecondary);
  utility::registersharedfunc(#"loadout", #"hash_949ff3f9d30b937c", &class::table_getextraequipmentprimary);
  utility::registersharedfunc(#"loadout", #"hash_f5a30b1ddb4dc4b4", &class::table_getextraequipmentsecondary);
}

function function_356d0d186855d9() {
  utility::create_func_ref("setsaveddvar", &setdvar);
  utility::registersharedfunc(#"engine", #"hash_ff8355771dcc2c20", &function_a7788cadc8c2c6b1);
  utility::registersharedfunc(#"engine", #"setomnvarforallclients", &setomnvarforallclients);
}

function function_dcd0527cda0b07c1() {
  utility::registersharedfunc(#"featurebans", #"hash_b48bbbe473ee5a3c", &featurebans::function_5ee30699dd0c6001);
}

function gasmask_init() {
  utility::registersharedfunc(#"gasmask", #"toggleloopingcoughaudiosupression", &function_e13d0af3e40e5a30);
  utility::registersharedfunc(#"gasmask", #"playequipgesture", &function_8d61fc1459a97a5e);
  utility::registersharedfunc(#"gasmask", #"iscrackenabled", &function_886af139d6e4047c);
  utility::registersharedfunc(#"gasmask", #"crackthresholdone", &gasmaskcrackthresholdone);
  utility::registersharedfunc(#"gasmask", #"crackthresholdtwo", &gasmaskcrackthresholdtwo);
  utility::registersharedfunc(#"gasmask", #"hash_cc0d1013d30337b6", &function_c286ecb6979d89c);
}

function health_init() {
  utility::registersharedfunc(#"playerhealth", #"hash_edc16c12ca11400", &playerhealth::function_fd91e6d94cab77e7);
  utility::registersharedfunc(#"playerhealth", #"hash_325a50f0cddc1ff", &playerhealth::function_b1fb4d148779580e);
}

function function_3c5c752814691ea1() {
  utility::registersharedfunc(#"bots", #"botsetstance", &botsetstance);
  utility::registersharedfunc(#"bots", #"botpressbutton", &botpressbutton);
  utility::registersharedfunc(#"bots", #"botsetflag", &botsetflag);
  utility::registersharedfunc(#"bots", #"hash_af78c5b5a80e13b4", &botsetscriptmove);
  utility::registersharedfunc(#"killstreak", #"equipkillstreak", &killstreaks::equipkillstreak);
  utility::registersharedfunc(#"killstreak", #"hash_ea61dcbd28c71abe", &killstreaks::getequippedkillstreakslotbyname);
  utility::registersharedfunc(#"killstreak", #"hash_b60857d4695788d6", &killstreaks::getkillstreakinslot);
  utility::registersharedfunc(#"killstreak", #"hash_c50c090866d6b55d", &killstreaks::triggerkillstreak);
  utility::registersharedfunc(#"test", #"hash_e8487ac95841b053", &weapon::buildweapon);
  utility::registersharedfunc(#"test", #"getplayerunoid", &getplayerunoid);
  utility::registersharedfunc(#"laststand", #"hash_937909b5e3eb98ab", &laststand::function_7072b516e6cffb7c);
  utility::registersharedfunc(#"laststand", #"hash_cce6b6252122ca0", &laststand::function_a2e03a85015b1897);
  utility::registersharedfunc(#"laststand", #"hash_937909b5e3eb98ab", &laststand::function_7072b516e6cffb7c);
  utility::registersharedfunc(#"laststand", #"hash_a53ceb859c8f1796", &player::isinlaststand);
  utility::registersharedfunc(#"hash_f10502ba9a1e39b7", #"dropitem", &dropitem);
}

function private script_init() {
  utility::registersharedfunc(#"script", #"hash_ef833ca514caad4b", &script::function_e1c5c030f026248c);
}

function private loot_init() {
  utility::registersharedfunc(#"loot", #"getlootiteminfofromref", &getlootiteminfofromref);
  utility::registersharedfunc(#"loot", #"hash_ca4103c28ac67fef", &loot::function_f54ecb89dfab8e8c);
  utility::registersharedfunc(#"loot", #"hash_e6e225cd660c4758", &loot::function_72263d7f509cd8cd);
}

function private function_2fbc21ea8098cbcd(set) {
  self forcenetfieldhighlod(set);
}

function private playsoundtoplayer_cp_mp(aliasname, player, srcentity) {
  self playsoundtoplayer(aliasname, player, srcentity);
}

function private function_d918a74b34d5d23(fxid, position, player, forward, up) {
  return spawnfxforclient(fxid, position, player, forward, up);
}

function private function_2834566d5f04fcb() {
  self setfxkilldefondelete();
}

function private function_5b86372aa279b26b(weapname) {
  self giveweapon(weapname);
}

function private function_5dcd2d3a7a266a1(animname, notifystring, animstarttimeseconds, blendtype) {
  self scriptmodelplayanimdeltamotion(animname, notifystring, animstarttimeseconds, blendtype);
}

function private function_ac9df9f2a8e033db(set) {
  self setmissileminimapvisible(set);
}

function private function_519a796719d62198(iconname) {
  self setmissileimpactminimapicon(iconname);
}

function private function_e13d0af3e40e5a30(ison) {
  if(ison) {
    white_phosphorus::enableloopingcoughaudiosupression();
    return;
  }

  white_phosphorus::disableloopingcoughaudiosupression();
}

function private function_8d61fc1459a97a5e(ison) {
  if(ison) {
    self forceplaygestureviewmodel("ges_visor_down");
    return;
  }

  self forceplaygestureviewmodel("ges_visor_up");
}

function private function_886af139d6e4047c() {
  return isDefined(level.gametypebundle) && level.gametypebundle.var_7c3cdc5f1a8fb090;
}

function private gasmaskcrackthresholdone() {
  return level.gametypebundle.gasmaskcrackthresholdone;
}

function private gasmaskcrackthresholdtwo() {
  return level.gametypebundle.gasmaskcrackthresholdtwo;
}

function private function_c286ecb6979d89c(var_c08cfbfa9f0c5482) {
  if(var_c08cfbfa9f0c5482) {
    operator::function_89e5e91ee0fb0836();
    return;
  }

  operator::setgendersoundcontext();
}