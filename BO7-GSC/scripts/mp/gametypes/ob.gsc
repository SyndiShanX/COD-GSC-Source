/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\ob.gsc
***************************************/

#using script_11083f13727030d8;
#using script_127f8e5756ef723;
#using script_14d76aa023628152;
#using script_14d95c611b71b01;
#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\overlord.gsc;
#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using script_17aac58f7828f476;
#using scripts\mp\loot\common_inventory.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\cash.gsc;
#using script_1f01ba433c716f7f;
#using script_2498b7c75f1dee2d;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using script_26ccbfe3954cacf4;
#using script_2b51dca51198db31;
#using script_2bf5529af94c9a0;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\mp\ob\points.gsc;
#using scripts\mp\ob\systems\ob_locksandkeys.gsc;
#using script_3096e542be453453;
#using script_3125d27cd2a6fa46;
#using script_31badac00bd53097;
#using script_33880d6290cb4604;
#using script_353e34c229ca1589;
#using script_35b4377a4acf9201;
#using scripts\mp\loot\common_kiosk.gsc;
#using script_37e6b1587adf7c3d;
#using script_37e87851cbfac2fa;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\weaponmetadata.gsc;
#using script_3cb3908b3094b567;
#using scripts\mp\common\field_upgrades\field_upgrades.gsc;
#using script_3ec1997cc944cda8;
#using script_3edd59d0d3fc3262;
#using scripts\mp\purchasemenu.gsc;
#using script_439923dbe5efdccd;
#using scripts\mp\br\gametypes\br_gametype_dmz.gsc;
#using script_46774d443b311d9a;
#using scripts\mp\arsenal.gsc;
#using script_48619caa0ec627d8;
#using script_48f5e14d6e16ff6;
#using scripts\mp\ob\systems\ob_analytics.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\pack_a_punch.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ob\systems\ob_laststand.gsc;
#using script_5162cdac792ad9fb;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\ammo_cache.gsc;
#using script_54da1af5927ef919;
#using script_56c5d4a1842a6f0c;
#using script_578b5c7a3fa0d038;
#using scripts\mp\equipmentroundscaling.gsc;
#using script_5a667976c580ca8c;
#using scripts\mp\ob\systems\ob_exfil.gsc;
#using scripts\mp\health_overcharge.gsc;
#using script_60ffcd3f8e03f804;
#using script_614a6922f8440723;
#using script_635b466cce8013a7;
#using script_636bd827a012af12;
#using script_648849bfc50f87f8;
#using scripts\mp\ammopouch.gsc;
#using scripts\mp\loot\common_instance_inventory.gsc;
#using scripts\mp\common\equipment\support_box.gsc;
#using scripts\mp\common\equipment\gas_grenade.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\mp\common\equipment\decoy_grenade.gsc;
#using script_734dce84c468439b;
#using script_7381472113d2aa0b;
#using script_76a9469bdb2c8bb1;
#using script_79385a9417dacb61;
#using scripts\mp\content_manager.gsc;
#using scripts\mp\wallbuy.gsc;
#using scripts\common\string_messaging_util.gsc;
#using script_7fc66d5bc7bbad87;
#using script_9b5f893c39bde3a;
#using scripts\mp\ob\systems\ob_humans.gsc;
#using scripts\mp\telemetry_coop.gsc;
#using scripts\anim\battlechatter;
#using scripts\anim\shared;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ae_utility;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\create_script_utility;
#using scripts\common\devgui;
#using scripts\common\dialogue_speaker;
#using scripts\common\math;
#using scripts\common\player_broadcasting;
#using scripts\common\save;
#using scripts\common\scriptable;
#using scripts\common\scripted_widgets;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\status_effects\status_effects;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_tracking;
#using scripts\common\weapon;
#using scripts\mp\ai_behavior;
#using scripts\mp\armor;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\class;
#using scripts\mp\coop;
#using scripts\mp\damagefeedback;
#using scripts\mp\dev;
#using scripts\mp\emp_debuff;
#using scripts\mp\events;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\bradley_spawner;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hud_util;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\mp_gameskill;
#using scripts\mp\ob\ob_skill_select;
#using scripts\mp\ob\ob_upgrade_splash;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\operator;
#using scripts\mp\outofbounds;
#using scripts\mp\parachute;
#using scripts\mp\playerlogic;
#using scripts\mp\rank;
#using scripts\mp\scoreboard;
#using scripts\mp\spawnlogic;
#using scripts\mp\supers;
#using scripts\mp\team_assimilation;
#using scripts\mp\weapons;

#namespace ob;

function autoexec function_7cf8dacb278a2665() {
  system::ignore(#"wallbuy");

  if(getdvarint(@ "hash_457f677ce86242b1", 1)) {
    utility::registersharedfunc(#"create_script", #"correct_kvps", &function_47bf608e051b3a94);
  }

  level function_93b37e8f9d577a9();
}

function main() {
  adddebugcommand("<dev string:x24>");

  function_8e85a31e9afefe86();
  function_43c82cf8640089c();
  setomnvar("requires_scriptmover_ladder_checks", 1);
  setdvarifuninitialized(@ "hash_663785f69f5eebc2", 1);

  setdvarifuninitialized(@ "hash_d9b0b583dfa242d5", -1);

  setdvarifuninitialized(@ "hash_efe61e5ef2327056", 0);
  setdvarifuninitialized(@ "hash_c507ccdd176eb91c", 250);
  level.var_76e37dcc8fbd3461 = 0;
  level.var_2e19dce62d41e878 = 0;
  level.var_27a577c921d994b1 = 1;
  globallogic::init();
  globallogic::setupcallbacks();
  utility::registersharedfunc(#"vehiclespawn", #"shouldspawnvehicles", &function_5d9a305e97b31f41);
  utility::registersharedfunc(#"player", #"hash_e67978577988fba", &function_2299ea8a7da91728);
  utility::registersharedfunc(#"scene", #"can_skip", &function_77cc2e7dc69b921e);
  utility::registersharedfunc(#"scene", #"played", &function_39b9cb4bb7b86536);
  utility::registersharedfunc(#"weapon", #"hash_ae9beb9893470d3a", &function_1c2edc817fcecd9f);
  utility::registersharedfunc(#"weapon", #"hash_d632d4a2fa14261c", &function_5ec16980330fc36f);
  allowed[0] = game_utility::getgametype();
  gameobjects::main(allowed);
  assert(!isDefined(level.ob));
  level.ob = spawnStruct();
  level.var_f7735c8a5a7ab2fe = 1;
  level.var_309f8f867be84cac = level.callbackplayerdamage;
  level.callbackplayerdamage = &callback_playerdamage;
  level.var_c998633bab11f3f8 = 1;
  level.bypassclasschoicefunc = &function_302d3d999a2ab368;
  level.modeallowmeleevehicledamage = &modeallowmeleevehicledamage;
  level.var_9cf78b20e77139e1 = getdvarint(@ "hash_8bb2a144372e07d4", 0);
  level.challengesallowed = level.playerxpenabled || getdvarint(@ "force_challenges");
  level.playerxpenabled = level.playerxpenabled && !getdvarint(@ "hash_bb592538abf3a4");
  level.weaponxpenabled = level.weaponxpenabled && !getdvarint(@ "hash_bb592538abf3a4");
  level.ondeadevent = &function_22f0ef363443df94;
  level.updategameevents = &function_4c3d35d28fd1c731;
  level.var_cfde89929188f64e = &function_f831c835efd0c8f;
  level.onarmorboxusedbyplayer = &function_6e1c0f9f9398767e;
  level.onplayerconnect = &onplayerconnect;
  level.onplayerdisconnect = &onplayerdisconnect;
  level.onsquadeliminated = &onsquadeliminated;
  level.var_2a486bda36a2b6e1 = &squad_revive;
  level.var_4b952efbd94b6032 = &namespace_263eda46b6c7ce3f::function_1d26c75ee282c588;

  if(!getdvarint(@ "hash_71f24507cb921036", 0)) {
    level.var_820a394c85bc5b35 = &namespace_fe3c3990d2d8af7f::function_8f66f3d6c219c850;
  }

  level.dangerzoneskipequipment = 1;
  level.var_3d90777bfb7fc504 = ["team_two_hundred"];
  level.blockweapondrops = 1;
  level.var_76b3c0b7aff5a045 = 1;
  level.var_3e0ce9b4c749525f = 1;
  level.outbreakdata = "mp";
  namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  level.var_e0b31e63f5a29e85 = &function_6449d55f51ddd5dc;
  level.var_8b4ae0e9bea5384c = &function_c8e3878a15a2af2d;
  level.var_ec8e0db9b18cc122 = &function_8fde74820e858c23;
  level.var_50bffd5c74875fc0 = &function_9fb6f9710ba1c1cb;
  level.var_87a21a3e41dc2e5d = &function_87a21a3e41dc2e5d;
  level.var_190a8d6a5539850d = &function_69dde66ec31e2d3c;
  level.var_6f6e0bbb01a6e290 = &function_404297677fd17a31;
  level.var_b60d1f50eaf8eb5 = 1;
  level.var_500bdbbdd7fd9c5e = "deaths_door_ob";
  level.var_bb767a3f16846f6a = ["team_two_hundred", "team_hundred_ninety"];
  level.var_bb767a3f16846f6a = arraycombineunique(level.var_bb767a3f16846f6a, level.teamnamelist);
  level.ontimelimit = &function_5f3f40175e5b2290;
  level.endgameontimelimit = level.var_bb86f77304f193c4.endgameontimelimit ?? 0;
  level.var_78b9080b72b6a9e9 = level.var_bb86f77304f193c4.var_78b9080b72b6a9e9 ?? 0;
  level.var_66836fa3819d74f5 = getdvarfloat(@ "hash_6c0befc3b6955ffa", level.var_bb86f77304f193c4.var_66836fa3819d74f5 ?? 35);
  level.var_9de2d66a20de512f = 1;
  level.var_b05cefe0c59dde7f = 1;

  if(level.var_bb86f77304f193c4.var_f85e441eff15e5b9) {
    level.var_2d9ba93014f6c7ac = level.var_bb86f77304f193c4.var_7027f7c71f225609;
  }

  if(level.var_bb86f77304f193c4.customloadouts) {
    if(isDefined(level.var_6488d1fb560a08fb)) {
      level.var_4f5a28dc55958c3 = level.var_47dbf341b5d1d5b5[level.var_6488d1fb560a08fb].classtable;
    }

    level.custom_giveloadout = &ob_story_mission_utils::function_d4b28732504a2a08;
  }

  level.var_7ff252f5a821e8be = &function_455cb5d032a44e17;
  level.modeplayerskipdialog = &modeplayerskipdialog;
  level.var_cd610bf5eb732b79 = throttle::throttle_initialize("dist_tracking", getdvarint(@ "hash_a5863203bd890f51", 1));
  level.var_b4168e1409511b77 = throttle::throttle_initialize("log_starting_loadout", getdvarint(@ "hash_7753e675e77cb21f", 1));
  level.var_2b776ef2fff962ed = throttle::throttle_initialize("inc_rank_xp", getdvarint(@ "hash_4261bac4ca06ff45", 1));
  level.var_90854497526d85e2 = getdvarint(@ "hash_38c2fc8b2e1387e8", 1);

  level.var_3f907696327a5b83 = &function_2806f81fa2ea8071;
  level.var_8b324f76eefee199 = &function_2587d13c3df5255a;
  level.var_b6c6978dacab8f7b = &function_f8f455a78d742eb6;

  create_script_utility::initialize_create_script();
  level.outofboundstime = getdvarfloat(@ "scr_outofboundstime");
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);

  if(level.var_bb86f77304f193c4.regiondifficultyenabled) {
    level.var_bd706167fc97713c = &region_difficulty_manager::function_e95a73996d4d3229;
    level callback::add("region_difficulties_registered", &function_200a0708fe5eb8c4);
  }

  mp_gameskill::init_gameskill();
  level._effect["vfx_gameplay_tier2_helmet_pop"] = loadfxasset("vfx_iw9_gameplay_mp_tier2_helmet_pop");
  level._effect["vfx_gameplay_tier3_helmet_pop"] = loadfxasset("vfx_iw9_gameplay_mp_tier3_helmet_pop");
  level.getspawnpoint = &function_e48d80448b8e47b6;
  level.var_3aa9646314b3783c = &function_e48d80448b8e47b6;
  level.onstartgametype = &function_c0383f1863e317ec;
  level.var_4a6d258c51f26789 = 1;
  level.var_c0dd81d8b3b40fed = level.var_bb86f77304f193c4.var_c0dd81d8b3b40fed;
  level.ongrenadeused = &ongrenadeused;
  level.var_aa144e985816508e = &function_b1df1ea3cf62da44;
  level.assists_disabled = 1;
  level.var_6ecea52a1c8dd49c = ["EXOTIC": 6, "LEGENDARY": 5, "EPIC": 4, "RARE": 3, "UNCOMMON": 2, "COMMON": 1, "NONE": 0];
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  common::updatecommongametypedvars();
  function_27459deefbb3631d();
  level.var_f0d527566ff71ca9 = &ai_behavior::function_f0d527566ff71ca9;
  level thread function_761dc41a4441eb61();
  callback::add(#"player_item_pickup", &on_item_pickup);
  callback::add(#"player_item_drop", &function_40d1ae0558dff795);
  callback::add(#"hash_47152191e641a442", &function_6e36fb04b9107521);
  callback::add("player_region_difficulty_change", &function_5bced35dc60a673e);
  level callback::add("smokeGrenade_playerGiveBlindeye", &function_680b224b3f0d6884);
  level callback::add("smokeGrenade_playerRemoveBlindeye", &function_473c5aba19ee9ce7);
  level callback::add("smoke_grenade_explode", &function_9ff471f79ecb7a0c);
  level callback::add(#"hash_fd05279c5637ddd8", &function_6b73b44ec7fbb517);
  level callback::add(#"hash_6cd8138b7ddba849", &function_3721322b21535888);
  level ui::lui_registercallback("toggle_camera_view", &function_d566a147fead1cc4);
  level ui::lui_registercallback("rescue_token_choice", &function_101eeee7792fd5c8);
  function_fe9120b53b0e2ec6();
  namespace_8847b452ba111ea8::init();
  utility::registersharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", &function_964fa3e772176135);
  callback::add(#"player_spawned", &function_8f0941e4910c2d09);
  utility::registersharedfunc(#"game", #"hash_9067d157d8b692fd", &function_c837736567972df);
  level thread function_42fdd6735ef5c60d();
  level thread namespace_b8d72de9b59ab016::init();
  weapons::function_735029c75b75fc4a("decoy_grenade");
  weapons::registerusedcallback("decoy_grenade", &function_12d3e6293a73c2b);
  callback::add("onEnterVehicle", &function_27a6341bb7cafb63);
  level callback::callback("ob_season_main");
  setDvar(@ "scr_ob_achievements", 0);
  setDvar(@ "bg_cinematicfullscreen", 0);
  namespace_dae454506d8db4e::function_bcd56458b237e607();
  setdvarifuninitialized(@ "hash_7a1447160ba151fe", 1);
  setdvarifuninitialized(@ "hash_963f5137f2da3632", 1);
  utility::flag_wait("dep_systems_init_complete");
  level thread utility::callsharedfunc(#"dev", #"hash_8346b110c4eeaf2d");
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_2e80ee4bba64f5c3", &function_cec07f622c5c280e);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_47045ba43d4ad8aa", &function_ed184ddd925f8bb7);
  namespace_6b322b49d0321852::init();
  utility::flag_set("power_on");
  function_1e6caab5b22b28b8();
  level callback::add(#"hash_dd3cc659d7255154", &function_cffd377194114f5a);
  level callback::add(#"player_connect", &function_43c959b042e94c86);
  level callback::add(#"player_disconnect", &function_3ed562145759f1ca);
  level callback::add(#"grenade_fire", &function_8b784bd15ce91ebd);
  level callback::add(#"hash_a37055ba835716e3", &function_dee6fc2ab9da0116);
  level.var_d1e3e0e075671fee = &function_cead8d397ba3841b;

  if(!level.var_bb86f77304f193c4.var_aab22481530ff9ff) {
    if(!getdvarint(@ "hash_7ec573c54effb570", 0)) {
      level ui::lui_registercallback("scoreboard_open", &function_ad6b75b48648a54d);
      level ui::lui_registercallback("scoreboard_close", &function_cc915dbd12a2132f);
      level callback::add(#"player_spawned", &function_7e5a8a7f05e5dd9e);
    }
  }

  if(function_b58a2fbfcf3b1ec4()) {
    utility::delaythread(level.framedurationseconds, &utility::registersharedfunc, #"instanceinventory", #"getactiveoperatorskinlootid", &function_bd3eb5a6df1ba83c);
    utility::delaythread(level.framedurationseconds, &utility::registersharedfunc, #"instanceinventory", #"getactiveoperatorexecutionlootid", &function_858a16046dff3559);
  }

  utility::registersharedfunc(#"hud", #"hash_30cfbd3bcf7e335b", &function_5999b072e034a785);
  level utility::delaythread(level.framedurationseconds, &function_adb121e2595d57bb);
  level utility::delaythread(level.framedurationseconds, &function_3f278f1ba87e188b);
  level callback::add(#"hash_399a5fbd0e29ab64", &ob_story_mission_utils::function_f21cd61a6b760846);
  level lui_game_event_aggregator::registeronluieventcallback(&onleavegamecallback);
  utility::registersharedfunc(#"gamemode", #"hash_c263cfe56b50336d", &function_f3ae338ffaddb320);
  utility::registersharedfunc(#"kfe", #"hash_68c86563573d840e", &function_b6a575d47f726f13);
  utility::registersharedfunc(#"hash_707f1890c1954c56", #"hash_68c86563573d840e", &function_f8de346a501c160c);
  utility::registersharedfunc(#"guild_drone", #"hash_68c86563573d840e", &function_ecbaf0c24df917f9);
  utility::registersharedfunc(#"ob", #"hash_cc4e2bcf7e45b223", &function_aae50a9de45f694a);
  utility::registersharedfunc(#"ob", #"hash_4e9c432bfc3f4504", &function_f8c8e746921a184f);
  utility::registersharedfunc(#"skill", #"hash_51e6fd623b95a9a9", &function_ce69adb2648e06a8);
  utility::create_func_ref("anim_placeweaponon", &function_c9acc880e65f180c);

  if(level.var_bb86f77304f193c4.var_54fe9ffb47ebdeb4) {
    level zombie_utils::function_dfae6a5bd222c586(&function_a6478a93b711a8f);
    level agent_utils::function_168d65b5587f8d40(&function_a6478a93b711a8f);
  }

  if(level.var_bb86f77304f193c4.var_47ec7221a07110ad) {
    level.var_fb6491c4ee5eaf0d = &function_bfe775be7afd0a53;
    level.var_8547e3f3b843ca02 = &function_f4d1a1d65c62c9bb;
  }

  level callback::add(#"hash_e6c52cbe24abf037", &function_ecfac372a50af16a);
}

function function_c9acc880e65f180c(weapon, position, activeweapon) {
  if(isagent(self)) {
    if(position == "none") {
      self.var_3ec51183ec8ac443 = self.weapon;
      self.weapon = nullweapon();
      return;
    }

    shared::placeweaponon(weapon, position, activeweapon);
  }
}

function function_7e5a8a7f05e5dd9e(params) {
  self endon(#"death_or_disconnect");
  thread function_589ef76957098915();
  utility::ent_flag_wait("loading_done");
  level utility::flag_wait("ob_infil_completed");

  while(!function_6e4f382a54cdd6fe()) {
    waitframe();
  }

  function_5c592c62c3b96e7c("zones_tutorial");
  var_371d749e875ea931 = getdvarint(@ "hash_7279874d4dd88d79", 0);
  utility::callsharedfunc(#"hint", #"add_wait", "zones_tut_hint", 15, undefined, undefined, undefined, undefined, var_371d749e875ea931);
  val::reset_all("zones_tutorial");
}

function function_5c592c62c3b96e7c(label) {
  val::set(label, "ignoreme", 1);
  val::set(label, "damage", 0);
}

function function_6e4f382a54cdd6fe() {
  return (self isonground() || self function_fbf06f80548d841d()) && !self isswimunderwater() && !(level.var_bb86f77304f193c4.var_3d6368d667a0a3df && !self.var_4a59d674db96c66a);
}

function nightmare() {
  var_bb86f77304f193c4 = function_8e85a31e9afefe86();
  return var_bb86f77304f193c4.nightmaremode ?? 0;
}

function function_8f108c1498edc15c() {
  return getdvarint(@ "hash_efe61e5ef2327056", 0) != 0;
}

function function_71d92b0f7ff75922() {
  return getdvarint(@ "hash_1d9e37e7703dd788", 0) != 0;
}

function function_2b9dde49097a039e() {
  assert(isPlayer(self));
  player = self;

  if(!player.respawnitems) {
    respawnitems = player class::respawnitems_saveplayeritemstostruct();
    player class::respawnitems_assignrespawnitems(respawnitems);
  }
}

function private function_3721322b21535888(params) {
  if(nightmare()) {
    thread ob_story_mission_utils::function_6fd9c77130917eb1();
  }
}

function private function_ad6b75b48648a54d(param) {
  self notify(#"hash_ae3d918f2458f107");
  self endon(#"hash_ae3d918f2458f107");
  self endon(#"death_or_disconnect");
  thread utility::callsharedfunc(#"hint", #"close", "zones_tut_hint");
  var_371d749e875ea931 = 0;

  var_371d749e875ea931 = getdvarint(@ "hash_7279874d4dd88d79", 0);

  if(utility::callsharedfunc(#"save", #"hash_2a5f8046c389a769", "hint_zones_tac_map") && !var_371d749e875ea931) {
    return;
  }

  while(!self istacmapactive()) {
    waitframe();
  }

  if(!function_6e4f382a54cdd6fe()) {
    return;
  }

  function_5c592c62c3b96e7c("tacmap_hint");
  utility::callsharedfunc(#"hint", #"add_simple", "hint_zones_tac_map", &"sat_ob/hint_tac_map", undefined, undefined, undefined, undefined, undefined, var_371d749e875ea931, 1);
}

function private function_cc915dbd12a2132f(param) {
  val::reset_all("tacmap_hint");
  var_371d749e875ea931 = 0;

  var_371d749e875ea931 = getdvarint(@ "hash_7279874d4dd88d79", 0);

  if(utility::callsharedfunc(#"hint", #"hash_699371aca60fb099") != "hint_zones_tac_map" && (!utility::callsharedfunc(#"save", #"hash_2a5f8046c389a769", "hint_zones_tac_map") || var_371d749e875ea931)) {
    return;
  }

  utility::callsharedfunc(#"hint", #"close", "hint_zones_tac_map");
}

function function_589ef76957098915() {
  self endon(#"death_or_disconnect");
  self waittill(#"hash_62ed5d719e775673");
  function_5c592c62c3b96e7c("skills_tutorial");
  var_371d749e875ea931 = getdvarint(@ "hash_7279874d4dd88d79", 0);
  utility::callsharedfunc(#"hint", #"add_wait", "skills_tut_hint", 15, undefined, "skills_tut_hint_complete", undefined, undefined, var_371d749e875ea931);
  val::reset_all("skills_tutorial");
}

function private function_3f278f1ba87e188b() {
  max_count = 128;
  level.var_79b3a496addf34e1 = [];

  if(level.gamemodebundle.var_760aade4663213de) {
    bundle = getscriptbundle(level.gamemodebundle.var_760aade4663213de);

    if(bundle.cinematicslist) {
      foreach(cinematic in bundle.cinematicslist) {
        bundle = getscriptbundle(cinematic.cinematic);

        if(bundle.cinematicname) {
          level.var_79b3a496addf34e1[tolower(bundle.cinematicname)] = level.var_79b3a496addf34e1.size;
        }
      }
    }
  }

  if(level.var_bb86f77304f193c4.var_feadb065738eedc9) {
    var_94eca50ecbfc748b = max_count - 1;

    foreach(ref in level.var_bb86f77304f193c4.var_feadb065738eedc9) {
      if(!isDefined(ref.hintref)) {
        continue;
      }

      level.var_79b3a496addf34e1[tolower(ref.hintref)] = var_94eca50ecbfc748b;
      var_94eca50ecbfc748b--;
    }
  }

  assert(level.var_79b3a496addf34e1.size < max_count);
  utility::registersharedfunc(#"cinematic", #"hash_c38a697a104f0b6f", &function_65b2157eb711327c);
  utility::registersharedfunc(#"cinematic", #"hash_3778ec1073d58943", &function_74584d38b8df92d0);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_e1af39275866f30f", &function_d936871d2ff088cb);
}

function private function_adb121e2595d57bb() {
  if(level.var_bb86f77304f193c4.var_9731e17148428b95) {
    level.var_5847daec28125178 = [];

    foreach(hintref in level.var_bb86f77304f193c4.var_9731e17148428b95) {
      if(!isDefined(hintref.hintref)) {
        continue;
      }

      level.var_5847daec28125178[hintref.hintref] = level.var_5847daec28125178.size;
    }
  }

  utility::registersharedfunc(#"save", #"hash_2a5f8046c389a769", &function_aeb4e7dceebb2f7e);
  utility::registersharedfunc(#"save", #"hash_5cd3f51ee0e4154d", &function_a5880170e841eeaa);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_9266612d4ddf29f9", &function_edcecad6b701177a);
}

function private function_93b37e8f9d577a9() {
  if(game_utility_mp::matchmakinggame() || getdvarint(@ "hash_14b345d46f1e9d77", 0)) {
    if(!getdvarint(@ "hash_71c6a68f6d4e36a7", 0)) {
      setDvar(@ "hash_9b383028dfd6542d", 0);
    }

    setDvar(@ "hash_c437d843ba5aece9", 1);
    var_d9176028b0927c0e = getdvarint(@ "hash_a6a8cfe5f012e87a", int(level.gametypebundle.var_f21903a24e3d5816 ?? 0));
    setDvar(@ "hash_a6a8cfe5f012e87a", var_d9176028b0927c0e);
    level.var_6efaf96150acaafa = 1;
    level.var_5ab0498cf1ac995e = 1;
    level callback::add(#"hash_57a74c8771bf7e7", &dontconsiderafk);
  }
}

function private dontconsiderafk(params) {
  if(isPlayer(self)) {
    if(getdvarint(@ "hash_71c6a68f6d4e36a7", 0) || val::get("cinematics_participant") && !val::get("in_interactive_UI") || self iscontrolsfrozen() || !(self isconnected() && self.sessionstate == "playing") || self.var_da890394bac5ecb9 && self.var_da890394bac5ecb9 >= gettime()) {
      self.pers["distTrackingPassedOrResetTime"] = namespace_60583ab69efea94::function_a10af3f5e26c28da();
      return true;
    }
  }

  if(getdvarint(@ "hash_335a84b21fdcec64", 1)) {
    if(self.pers["kills"] - self.pers["killsSinceLastAFKCheck"] > 0 || self.pers["assists"] - self.pers["assistsSinceLastAFKCheck"] > 0) {
      self.pers["distTrackingPassedOrResetTime"] = namespace_60583ab69efea94::function_a10af3f5e26c28da();
      namespace_60583ab69efea94::function_9592b6d120cfac02();
      return true;
    }
  }

  if(getdvarint(@ "hash_e824f683c231d5d", 1)) {
    if((self iscommandinputstale() || self iscommandinputrepetitive()) && self.sessionstate == "playing" && self isswimming()) {
      self.var_11fdb6c972ee0ba9 = self.origin;
    }
  }

  return false;
}

function private function_f3ae338ffaddb320(origin, radius) {
  var_99d121d255aa145 = level.activekillstreaks;
  all_vehicles = vehicle_tracking::function_5820a38c9873992e();
  var_7359d959f8a747aa = [[level.getactiveequipmentarray]]();
  var_2d8c132b555d51f5 = getEntArray("misc_turret", #classname);
  all_mines = weapon::function_3aafcaf7ff6dea9e();
  all_targets = [];
  all_targets = arraycombineunique(all_targets, var_99d121d255aa145, var_7359d959f8a747aa, all_vehicles, var_2d8c132b555d51f5, all_mines);
  var_be67c9a01ba53501 = [];
  radius_squared = radius * radius;

  foreach(target in all_targets) {
    if(target.team == self.team) {
      continue;
    }

    dist = distancesquared(origin, target.origin);

    if(dist <= radius_squared) {
      var_be67c9a01ba53501[var_be67c9a01ba53501.size] = target;
    }
  }

  return var_be67c9a01ba53501;
}

function private function_f8de346a501c160c(origin, radius, var_2c7447d7fe3cfd01) {
  if(!level.ob.cysts) {
    return;
  }

  var_c478e0fa4a70aaaf = [];
  radius_squared = radius * radius;

  foreach(cyst in level.ob.cysts) {
    if(!cyst || !cyst.origin) {
      continue;
    }

    if(var_2c7447d7fe3cfd01.aliveonly && cyst.health <= 0) {
      continue;
    }

    dist = distancesquared(origin, cyst.origin);

    if(dist <= radius_squared) {
      var_c478e0fa4a70aaaf[var_c478e0fa4a70aaaf.size] = cyst;
    }
  }

  return var_c478e0fa4a70aaaf;
}

function private function_ecbaf0c24df917f9(origin, radius, var_2c7447d7fe3cfd01) {
  var_724e8998b70c095d = [];
  var_12d7839d21faa478 = radius * radius;
  var_fbb5bf89fe3cc603 = [];
  var_fbb5bf89fe3cc603 = arraycombineunique(var_fbb5bf89fe3cc603, level.ob.drones);
  var_fbb5bf89fe3cc603 = arraycombineunique(var_fbb5bf89fe3cc603, level.var_2bf7293aea305a40);

  foreach(var_76e562d512f7d65c in var_fbb5bf89fe3cc603) {
    dist = distancesquared(origin, var_76e562d512f7d65c.origin);

    if(dist <= var_12d7839d21faa478) {
      var_724e8998b70c095d[var_724e8998b70c095d.size] = var_76e562d512f7d65c;
    }
  }

  return var_724e8998b70c095d;
}

function private function_b6a575d47f726f13(origin, radius, var_2c7447d7fe3cfd01) {
  assert(var_2c7447d7fe3cfd01.var_4a30f4e7673a9038, "<dev string:x37>");
  candidates = var_2c7447d7fe3cfd01.var_4a30f4e7673a9038 function_f3ae338ffaddb320(origin, radius);

  if(!var_2c7447d7fe3cfd01.vehicles) {
    foreach(candidate in candidates) {
      if(candidate vehicle::is_vehicle() && !candidate.turrettype) {
        candidates = arrayremove(candidates, candidate);
      }
    }
  }

  return candidates;
}

function function_8e85a31e9afefe86() {
  if(!isDefined(level.var_bb86f77304f193c4)) {
    if(!isDefined(level.gametypebundle)) {
      level.gametypebundle = getgametypescriptbundle();
    }

    if(level.gametypebundle.var_bb86f77304f193c4) {
      level.var_bb86f77304f193c4 = getscriptbundle(level.gametypebundle.var_bb86f77304f193c4);
    } else {
      level.var_bb86f77304f193c4 = getscriptbundle(%"hash_179cc1dca1a65126");
    }
  }

  return level.var_bb86f77304f193c4;
}

function private function_1e6caab5b22b28b8() {
  var_38217b7ff42373ad = getEntArray("ammo_restock_location", #targetname);

  foreach(var_65391794ea9b92ec in var_38217b7ff42373ad) {
    var_65391794ea9b92ec delete();
  }

  var_5acdf10127501aa8 = ["gunship_interior_probe", "gunship_shadow_brush", "ks_gunship_light_only", "chopper_interior_probe"];

  foreach(var_e91e337baead62cb in var_5acdf10127501aa8) {
    var_15893aa9c4af1935 = getEntArray(var_e91e337baead62cb, #targetname);

    foreach(enttoremove in var_15893aa9c4af1935) {
      enttoremove delete();
    }

    var_15893aa9c4af1935 = getEntArray(var_e91e337baead62cb, #script_noteworthy);

    foreach(enttoremove in var_15893aa9c4af1935) {
      enttoremove delete();
    }
  }
}

function function_12d3e6293a73c2b(grenade) {
  grenade endon(#"death");
  thread decoy_grenade::used(grenade);
  grenade waittill(#"hash_c860830af05fa677");
  grenade.attractor = zombie_attractor_manager::add_attractor(grenade, 1, grenade.tableinfo.bundle.var_ca694ff612181976, 0, undefined, &function_a92d75a1117625fc, 0, undefined, 1);
  grenade thread function_7de4ee6d3709aa7f();
  var_4bc2dcb755f719f6 = getaiarrayinradius(grenade.origin, grenade.tableinfo.bundle.var_ca694ff612181976);

  foreach(ai in var_4bc2dcb755f719f6) {
    ai aieventlistenerevent("decoy_grenade", grenade, grenade.origin);
  }
}

function function_7de4ee6d3709aa7f() {
  self waittill(#"death");

  if(isDefined(self.attractor)) {
    zombie_attractor_manager::remove_attractor(self.attractor);
  }
}

function function_a92d75a1117625fc(attractor, ai) {
  return ai.aicategory == "normal";
}

function private function_42fdd6735ef5c60d() {
  level endon(#"game_ended");

  while(true) {
    while(!isDefined(level.players) || level.players.size == 0) {
      waitframe();
    }

    while(true) {
      if(getdvarint(@ "hash_3e28e5148669b319", 0) == 1) {
        break;
      }

      waitframe();
    }

    host = dev_mp::devfindhost();

    while(true) {
      if(isDefined(host)) {
        host.radarmode = "fast_radar";
        host.radarshowenemydirection = 1;
        host.hasradar = 1;
        triggeroneoffradarsweep(host);
      } else {
        break;
      }

      if(getdvarint(@ "hash_3e28e5148669b319", 0) == 0) {
        break;
      }

      wait 0.2;
    }

    waitframe();
  }
}

function private function_69dde66ec31e2d3c(instances) {
  spawnedinstances = instances;

  if(isDefined(level.var_37ee95c5464d47be)) {
    spawnedinstances = [[level.var_37ee95c5464d47be]]("kiosk", instances, &common_kiosk::function_2282260e9dc07a4b);
    common_kiosk::setspawninstances(spawnedinstances);
  }

  return spawnedinstances;
}

function private function_404297677fd17a31(instances) {
  if(isDefined(level.var_37ee95c5464d47be)) {
    instances = [[level.var_37ee95c5464d47be]]("ammo_restock", instances);
  }

  var_bb86f77304f193c4 = function_8e85a31e9afefe86();

  if(isDefined(var_bb86f77304f193c4) && var_bb86f77304f193c4.var_49178f6e5c220274) {
    scriptable::scriptable_addusedcallbackbypart("military_ammo_restock_story", utility::getsharedfunc(#"gamemode", #"hash_1d6ce49bbd2c11e5"));
    scriptables = getentitylessscriptablearray(undefined, undefined, undefined, undefined, #"military_ammo_restock_story");

    foreach(scriptable in scriptables) {
      function_9bebf79aee6c7add(scriptable);
      scriptable setscriptablepartstate(#"military_ammo_restock_story", #"useable_on");
    }
  }

  return instances;
}

function private function_6449d55f51ddd5dc(var_85f9b34a2668217c) {
  dialogue_speaker::function_b0416685f20159bb(var_85f9b34a2668217c);
}

function private function_c8e3878a15a2af2d(var_8f504e21a91cd373) {
  dialogue_speaker::function_9ae8803cdfe7e69a(var_8f504e21a91cd373);
}

function on_item_pickup(params) {
  if(isDefined(params.item.var_464bcbfd685e06e0)) {
    level utility::flag_set("act1_keycard");
  }
}

function function_40d1ae0558dff795(params) {}

function function_5ec16980330fc36f(weaponobj) {
  return issubstr(weaponobj.basename, "exotic");
}

function function_6e36fb04b9107521(params) {
  return function_5ec16980330fc36f(params.newweapon) && function_5ec16980330fc36f(params.oldweapon) && weapon::function_6b74ecd475e99b4(params.newweapon) == weapon::function_6b74ecd475e99b4(params.oldweapon);
}

function modeplayerskipdialog(dialog) {
  if(dialog == "offense_obj" || dialog == "mission_draw" || dialog == "mission_success" || dialog == "mission_failure") {
    return true;
  }

  return false;
}

function function_455cb5d032a44e17() {
  level.var_97d7c13d242bcb15 = &function_8fe9049f28859154;
  level.var_2400b422ed778f5 = &function_369904628de4af46;
  callback::add("on_zombie_ai_killed", &function_2681469bc06a457e);
  callback::add(#"player_item_pickup", &function_8f89d6b0fca3d798);
  callback::add("magicbox_purchase", &function_347f0908950b7692);
  callback::add("on_exfil_start", &function_53ec07add38df3b7);
  callback::add(#"player_vehicle_enter", &function_d0d5858cdba85881);
}

function function_d0d5858cdba85881(params) {
  if(params.seatid == "driver") {
    if(params.vehicle vehicle::ishelicopter() || params.vehicle vehicle::can_fly()) {
      level thread battlechatter_mp::trysaylocalsound(self, #"hash_7f9cb44aa4541be7");
      return;
    }

    level thread battlechatter_mp::trysaylocalsound(self, #"hash_6cf4b973d23bd8ba");
  }
}

function function_53ec07add38df3b7(params) {
  if(isPlayer(params.var_5a5626a7d4b2feb)) {
    level thread battlechatter_mp::trysaylocalsound(params.var_5a5626a7d4b2feb, #"hash_b39b603ba5e4e6ef");
  }
}

function function_347f0908950b7692(params) {
  if((utility::cointoss() || getdvarint(@ "hash_554f88d64e501ed2", 0)) && common_item::function_16e8c106491eeaca(params.itembundle) == "killstreak") {
    level thread battlechatter_mp::trysaylocalsound(self, #"hash_a30a3abc55466355");
  }
}

function function_8f89d6b0fca3d798(params) {
  if((utility::cointoss() || getdvarint(@ "hash_554f88d64e501ed2", 0)) && common_item::function_16e8c106491eeaca(params.itembundle) == "killstreak") {
    level thread battlechatter_mp::trysaylocalsound(self, #"hash_a30a3abc55466355");
  }
}

function function_8fe9049f28859154(var_25d80124122c8304, pingindex) {
  if(isDefined(var_25d80124122c8304)) {
    var_8f61757e9d1e9a0e = var_25d80124122c8304.type ?? var_25d80124122c8304.model;
  }

  var_6675b0888e2dbc2 = self function_689a4266a29aac13(pingindex);

  if(function_4c1b7cae739d9840(var_6675b0888e2dbc2)) {
    iprintln("<dev string:x78>");

    itembundlename = common_item::function_33a2c00e46263d99(var_25d80124122c8304);

    if(isDefined(itembundlename)) {
      if(issubstr(var_8f61757e9d1e9a0e, "contract_starter")) {
        return % "ping_objective_spotted_generic";
      }

      itembundle = getscriptbundle(itembundlename);

      if(isDefined(itembundle.pingvo)) {
        return itembundle.pingvo;
      }
    }

    if(var_8f61757e9d1e9a0e == "guild_ammo_restock_model") {
      return % "ping_ammo_cache";
    }

    if(var_8f61757e9d1e9a0e == "sat_ob_activity_vtol_boss_laptop_marker" || var_8f61757e9d1e9a0e == "sat_wc_poi_boss_objective_marker_scriptable") {
      return % "hash_6bd05c32d9c01291";
    }

    if(issubstr(var_8f61757e9d1e9a0e, "sat_ob_activity") || issubstr(var_8f61757e9d1e9a0e, "objective_marker") || var_8f61757e9d1e9a0e == "ob_cradle_vent" || var_8f61757e9d1e9a0e == "ob_safecrack_safe_hackable" || var_8f61757e9d1e9a0e == "sat_ob_prime_target_marker_scriptable" || var_8f61757e9d1e9a0e == "sat_ob_flight_school_portal" || var_8f61757e9d1e9a0e == "sat_ob_supply_drop_computer_station") {
      return % "ping_objective_spotted_generic";
    }

    if(issubstr(var_8f61757e9d1e9a0e, "jailbreak_machine")) {
      return % "ping_objective_spotted_generic";
    }

    if(issubstr(var_8f61757e9d1e9a0e, "sat_ob_exfil_site")) {
      return % "ping_objective_spotted_generic";
    }

    if(issubstr(var_8f61757e9d1e9a0e, "scriptable_juggerbot")) {
      if(var_25d80124122c8304.entity.team != self.team) {
        return % "bc_killstreak_incoming_jugg";
      }
    }

    var_6b36812269920859 = function_402ca439bbef017b(var_6675b0888e2dbc2);

    if(var_6b36812269920859) {
      return var_6b36812269920859;
    } else if(issubstr(var_8f61757e9d1e9a0e, "redeploy_drone")) {
      return % "ping_loot_equipment_redeploydrone";
    } else if(issubstr(var_8f61757e9d1e9a0e, "intel")) {
      return % "ping_intel";
    }
  } else if(function_4095a4f8e53eb368(var_6675b0888e2dbc2)) {
    iprintln("<dev string:xa0>");

    if(var_25d80124122c8304.subclass == "dawg") {
      if(var_25d80124122c8304.activity_instance.type == "REV_OB_ESCORT_DAWG") {
        return % "ping_objective_spotted_generic";
      }

      if(var_25d80124122c8304.team == self.team) {
        return #"hash_fe627f96d984fd11";
      }

      return % "bc_killstreak_incoming_dawg";
    }

    if(issubstr(var_8f61757e9d1e9a0e, "sentry_turret_ob")) {
      if(var_25d80124122c8304.team == self.team) {
        return #"hash_fe627f96d984fd11";
      }

      return % "bc_killstreak_incoming_sentry";
    }

    if(issubstr(var_8f61757e9d1e9a0e, "vtol")) {
      if(var_25d80124122c8304.targetname == "veh_sat_mil_vtol_ob_exfil") {
        return % "ping_exfil_vtol";
      }

      if(isDefined(var_25d80124122c8304.activityinstance.type)) {
        switch (var_25d80124122c8304.activityinstance.type) {
          case #"hash_5ae5c8c9e5f0949e":
          case #"hash_c787e75163d79f13":
          case #"hash_d04841f4b6f4de1f":
            return % "bc_killstreak_incoming_vtol_warship";
          default:
            break;
        }
      }
    }
  }

  var_252c12c7dd0debc9 = self calloutmarkerping_getgscobjectiveindex(pingindex);

  if(isDefined(var_252c12c7dd0debc9) && var_252c12c7dd0debc9 != -1) {
    var_c8426c73d8246750 = objective_geticon(var_252c12c7dd0debc9);

    if(isDefined(var_c8426c73d8246750)) {
      switch (var_c8426c73d8246750) {
        case #"hash_bc7c8368320949a":
        case #"hash_99f2853347e1f624":
        case #"hash_cb5c7780d03d379a":
        case #"hash_cd3c20633235b051":
        case #"hash_d5c729eaa1ade458":
        case #"hash_deb3670b13c2c04a":
          return % "ping_objective_spotted_generic";
        case #"hash_fc6ed4f92b07e09":
        case #"hash_1b92a43638211ed6":
          return % "hash_6bd05c32d9c01291";
        default:
          break;
      }
    }
  }
}

function function_369904628de4af46(lootid) {
  lootinfo = getlootiteminfofromid(lootid);
  itemsb = "calloutmarkerpingitem:" + lootinfo.itemref;
  calloutmarkerpingitem = getscriptbundle(itemsb);

  if(isDefined(calloutmarkerpingitem.var_5eda534db5470a3a)) {
    return calloutmarkerpingitem.var_5eda534db5470a3a;
  }
}

function function_2681469bc06a457e(params) {
  playerattacker = params.eattacker;

  if(isDefined(playerattacker) && !isPlayer(playerattacker) && isPlayer(playerattacker.owner)) {
    playerattacker = playerattacker.owner;
  }

  if(isPlayer(playerattacker)) {
    if(isDefined(self.aicategory)) {
      switch (self.aicategory) {
        case #"hash_7b0e2f2ed84f34":
        case #"hash_4e47eb6c32f5b165":
        case #"hash_8c089e813083e510":
          if(utility::percent_chance(25) || getdvarint(@ "hash_554f88d64e501ed2", 0)) {
            level thread battlechatter_mp::trysaylocalsound(playerattacker, #"hash_f32d3ee94cbf425d");
          }

          break;
        case #"hash_7e8a002ed096276c":
          level thread battlechatter_mp::trysaylocalsound(playerattacker, #"hash_f32d3ee94cbf425d");
          break;
        default:
          if(utility::percent_chance(5) || getdvarint(@ "hash_554f88d64e501ed2", 0)) {
            level thread battlechatter_mp::trysaylocalsound(playerattacker, #"bc_general_kill_zombie_generic");
          }

          break;
      }
    }
  }
}

function function_c45ecde154a303bb() {
  var_a604a2ef0cc02f4e = ["default"];
  var_7a8f196a38b61ed3 = ["mp_jup_bigmap", "mp_jup_st_a", "mp_jup_st_b", "mp_jup_st_c", "mp_jup_st_d", "mp_jup_st_e", "mp_jup_st_f", "mp_jup_st_g", "mp_jup_st_h", "mp_jup_st_i", "mp_jup_resort_gw", "mp_jup_gw_fallout", "mp_jup_st_c_gw"];
  mapname = game_utility::getmapname();
  var_3108dd61e525dac3 = arraycontains(var_7a8f196a38b61ed3, mapname);

  if(var_3108dd61e525dac3) {
    var_a604a2ef0cc02f4e = ["none", "default", "exterior", "partcover", "dyn_interior"];
  }

  return var_a604a2ef0cc02f4e;
}

function function_d8c32ff5ad8a145d() {
  wait 1;
  var_a604a2ef0cc02f4e = function_c45ecde154a303bb();

  foreach(var_1d0e6a04f8bf5109 in var_a604a2ef0cc02f4e) {
    if(var_1d0e6a04f8bf5109 != "none") {}
  }
}

function function_57581333af4f507c() {
  waitframe();
  flags::gameflagwait("prematch_done");

  if(level.var_bb86f77304f193c4.var_3d6368d667a0a3df) {
    utility::flag_wait("ob_infil_completed");
    var_4ad262d95bf84e44 = gettime();
  }

  if(level.var_bb86f77304f193c4.var_e5ecfe4bb09ccc28 > 0) {
    wait level.var_bb86f77304f193c4.var_e5ecfe4bb09ccc28;
    var_4ad262d95bf84e44 = gettime();
  }

  if(isDefined(var_4ad262d95bf84e44)) {
    level.starttime = var_4ad262d95bf84e44;
  }

  level function_dc06e1059093b7ea();
  level thread function_e85c7178a3cc258d();
  level thread function_da5d81773c9a0c63();
}

function private function_e85c7178a3cc258d() {
  self notify(#"hash_72456d7ff6f8067d");
  self endon(#"hash_72456d7ff6f8067d");
  level endon(#"game_ended");
  namespace_1f7e71e464d5b687::function_911122e50c8bdf4d(0);

  if(!level.timelimit) {
    level.timelimit = int(game_utility_mp::function_82e3606d184524fe());
  }

  var_dd79395dbfbe4824 = 0;

  if(level.var_a3c598cb6d49cbcd) {
    var_7ba67953c22aec19 = level.var_a3c598cb6d49cbcd.var_a413cd9733d02b97;
  }

  var_1ea021981c85943a = getdvarint(@ "hash_69864e95509992b0", var_7ba67953c22aec19 ?? 0) * 1000;

  while(true) {
    var_912ac16dee9651d9 = getdvarint(@ "hash_7a1447160ba151fe", 1) && level.timelimit > 0 && (level.var_bb86f77304f193c4.var_a8d204ef2aca288b ?? 0);
    var_9be99611725c332d = int(level.timelimit) * 1000;
    var_81be8b5a673cab1c = (level.var_bb86f77304f193c4.var_a8d204ef2aca288b ?? 0) * 1000;
    level.var_aa651267740d4cb1 = level.starttime + var_9be99611725c332d - var_1ea021981c85943a;
    remainingtimems = int(max(0, level.var_aa651267740d4cb1 - gettime()));
    var_1fc364b674098b44 = var_912ac16dee9651d9 && remainingtimems <= var_81be8b5a673cab1c ? level.var_aa651267740d4cb1 : 0;

    if(var_dd79395dbfbe4824 != var_1fc364b674098b44 && !namespace_1f7e71e464d5b687::function_77e7abcf06d7183b()) {
      namespace_1f7e71e464d5b687::function_911122e50c8bdf4d(var_1fc364b674098b44);
      var_dd79395dbfbe4824 = var_1fc364b674098b44;
      setomnvar("ui_pvp_countdown_state", 1);
      level notify(#"set_br_circle_redflash_timer");
      var_223d843cc0f931f8 = (remainingtimems - 60000) / 1000;

      if(var_223d843cc0f931f8 > 0) {
        thread utility::delaythreadendon(var_223d843cc0f931f8, "set_br_circle_redflash_timer", &function_8246bd45973f7b4d, "ui_br_circle_state", 9);
      } else {
        function_8246bd45973f7b4d("ui_br_circle_state", 9);
      }
    }

    waittime = max(level.framedurationseconds, (remainingtimems - var_81be8b5a673cab1c) / 1000);
    level utility::waittill_any_timeout(waittime, "scr_devchangetimelimit");
  }
}

function private function_8246bd45973f7b4d(omnvarname, value) {
  setomnvar(omnvarname, value);
}

function private function_da5d81773c9a0c63() {
  self notify(#"hash_5cdb9a29fea9394b");
  self endon(#"hash_5cdb9a29fea9394b");
  level endon(#"game_ended");
  var_d1e1db238cd8639e = [];
  var_d8509ce0379e778c = 0;

  while(level.endgameontimelimit) {
    var_b3263e84e5ab8645 = getdvarint(@ "hash_963f5137f2da3632", 1);

    if(var_d8509ce0379e778c != level.var_aa651267740d4cb1) {
      var_5ad2931b7eff3935 = (level.var_aa651267740d4cb1 - gettime()) / 1000;

      for(i = 0; i < level.var_2d9ba93014f6c7ac.size; i++) {
        if(var_5ad2931b7eff3935 > level.var_2d9ba93014f6c7ac[i].var_bc152547c76d56df) {
          var_d1e1db238cd8639e[i] = undefined;
          continue;
        }

        var_d1e1db238cd8639e[i] = 1;
      }
    }

    var_d8509ce0379e778c = level.var_aa651267740d4cb1;
    remainingtime = (var_d8509ce0379e778c - gettime()) / 1000;

    if(level.endgameontimelimit && remainingtime <= 0 && level.timelimit > 0) {
      namespace_1f7e71e464d5b687::function_911122e50c8bdf4d(0);
      level thread function_ed9135365efab59b();
      break;
    }

    for(var_ba7f60fd15b443b0 = level.var_2d9ba93014f6c7ac.size - 1; var_ba7f60fd15b443b0 >= 0; var_ba7f60fd15b443b0--) {
      var_c16c6e0c5ccc25d7 = level.var_2d9ba93014f6c7ac[var_ba7f60fd15b443b0];

      if(var_d1e1db238cd8639e[var_ba7f60fd15b443b0]) {
        break;
      }

      if(var_b3263e84e5ab8645 && remainingtime <= var_c16c6e0c5ccc25d7.var_bc152547c76d56df + 1) {
        if(var_c16c6e0c5ccc25d7.splashref) {
          hud_util::showsplashtoall(var_c16c6e0c5ccc25d7.splashref);
        }

        if(var_c16c6e0c5ccc25d7.var_2f2cce0aee532740) {
          overlord::playevent(var_c16c6e0c5ccc25d7.var_2f2cce0aee532740, level.players, undefined, undefined, 1);
        }

        level callback::callback(var_c16c6e0c5ccc25d7.var_bc152547c76d56df + "_seconds_to_end");
        var_d1e1db238cd8639e[var_ba7f60fd15b443b0] = 1;
      }
    }

    if(level.endgameontimelimit && remainingtime < 1) {
      waitframe();
      continue;
    }

    wait 0.5;
  }
}

function function_5bced35dc60a673e(params) {
  if(isDefined(params.player) && level.mapname == "mp_sat_lm_avalon_ob") {
    if(isDefined(params.new_difficulty)) {
      switch (params.new_difficulty) {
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
    }

    if(state != "") {
      function_89182a274183f293(state, state, params.player);
      return;
    }

    function_89182a274183f293("cradle", state, params.player);
  }
}

function function_761dc41a4441eb61() {
  level thread function_f453e1a575874d6e();

  level.var_f567e74fce4a6b8a = 1;
  level thread namespace_9f8cf08ab6a1554c::function_3bb25673ef6bac7f();
  level thread function_d8c32ff5ad8a145d();
  level.var_63141d9a04f77f16 = 1;
  level.var_1dff0459b58198e9 = 1;
  level.var_c86b662f976464a8 = 1;
  ammo_mod::function_d511871d4bc28a3c();
  level.vending_machines_powered_on_at_start = 1;
  scriptable::scriptable_addusedcallback(&function_b9a6acd0d6a237e5);

  if(getdvarint(@ "hash_71f24507cb921036", 0)) {
    currency::function_6c07a4b577bcf190(#"cash", undefined, &function_e4b9ea34f13d05ab);
  } else {
    currency::function_6c07a4b577bcf190(#"essence", &points::function_dcd33ad493bf320e, &points::function_5ec07217e48081ca, &points::function_92bed85d036b006f, &points::function_da2d936f7db411e1, "ui_zm_core_purchase_success", "ui_zm_core_purchase_deny");
    currency::function_6c07a4b577bcf190(#"power_shard", &points::function_dcd33ad493bf320e, &points::function_5ec07217e48081ca, &points::function_92bed85d036b006f, &points::function_da2d936f7db411e1, "ui_zm_core_purchase_success", "ui_zm_core_purchase_deny");
  }

  currency::init_currency();
  points::init();
  purchasemenu::init();
  field_upgrades::init(0);

  if(level.var_bb86f77304f193c4.var_4b02304772b4b6ef) {
    parachute::initparachutedvars();
  }

  namespace_775af9b7afedb6d1::function_af704fa5835178c9(3);
  namespace_ce77b5e0fc016a5a::function_71ce452e0d02483e();
  namespace_3b8461e49e1c492b::function_29d953fffbc016d2();
  ob_laststand::function_ee467d774aa709eb();
  namespace_f2acdc78e71b81d5::function_b7e3895443f3d6fc(createentitytypemask(["etype_player", "etype_ai", "etype_vehicle", "etype_turret", "etype_scriptmover"]));
  level._effect["vfx_sat_spawner_zombie_base_ob_harrow_spawn_in"] = loadfxasset("vfx_t10_levels_sp_interrogation_itn_mndstm_harrow_bamf_01");
  level._effect["vfx_sat_spawner_zombie_base_ob_harrow_spawn_out"] = loadfxasset("vfx_t10_levels_sp_interrogation_itn_mndstm_harrow_bamf_02");
  level._effect["vfx_sat_spawner_zombie_base_ob_harrow_death"] = loadfxasset("vfx_t10_levels_sp_interrogation_itn_mndstm_imp_med_glass_shard_fatal_01");
  callback::add("on_zombie_ai_spawned", &function_24bb5c2aa0708efb);
  callback::add("on_zombie_ai_killed", &function_ef109129414097fb);
  level.armoronweaponswitchlongpress = 1;
  namespace_b8f5cba718e6c263::function_2d66dd9e5865a2ac();
  namespace_263eda46b6c7ce3f::function_9e771b5cabdaeaea();
  weaponmetadata::function_8c1696141e0ce32c();
  level.var_c42dd935c4b19dde = &function_f21ae3809399440;

  if(level.var_bb86f77304f193c4.var_463b243f0fbd7481) {
    assertmsg("<dev string:xc4>");
  }

  namespace_f2445a4de17ee25::function_1f15847c0cdeb124();
  namespace_35d7a88a59082733::function_40d09bcb6ac535a();
  events::function_b8b24a291af69f1d();
  function_5720c6bb7c4f32aa();
  function_64827187e5f07e04();
  function_5f97542b46c2d92d();
  function_c35abe9234164753();
  status_effects::function_36719164038cc9ce();
  init_vehicles();
  utility::registersharedfunc(#"ai", #"hash_28d452ebde67664b", &function_3262713c75e61f18);
  function_1a70fdeabb0f7b6d();
  utility::registersharedfunc(#"ai", #"hash_e1a345cbb430661c", &function_2681d1060bd51f68);
  utility::registersharedfunc(#"ai", #"hash_e2521119339c3814", &function_6b5ab24a78d837b8);
  analytics::init();
  namespace_e20cdf6ea1d9f830::init();

  if(!isDefined(level.var_a67a07be9f1df1cc) && !function_9fb6f9710ba1c1cb()) {
    namespace_9feb759ec883c880::init();
  }

  namespace_4e066437f254875b::init();

  callback::add(#"player_connect", &function_1c077eb1ecd1777e);
  callback::add(#"player_spawned", &on_player_spawned);
  callback::add(#"hash_cc06eb1d45f33a0c", &function_37904b06ac0bfaf1);
  callback::add(#"player_disconnect", &on_disconnect);
  callback::add(#"hash_5e4592c44a328e44", &function_838f150fa7e375ad);
  level.onplayerkilled = &on_player_killed;

  if(level.var_bb86f77304f193c4.regiondifficultyenabled) {
    utility::registersharedfunc(#"game", #"roundnumberdifficulty", &function_810ba1f3db522bf4);
  }

  utility::registersharedfunc(#"game", #"hash_9b0dc89d7217eab6", &game_utility::gettimepassed);
  utility::flag_set("ob_systems_init_complete");
  content_manager::function_dc0695f879f6ac86();
  waitframe();
  function_ed3e11cc7f763ee4();
  utility::flag_set("dep_systems_init_complete");
}

function function_ed3e11cc7f763ee4() {
  thread function_6a5403fcc26f0b60();
  function_e3d1033a1281ca5c();
  thread namespace_6280c51a6036a58a::function_50b2379a3d7b5489();
  thread namespace_fa5f8e222758b3bb::function_96a76672850ef7f8();
  thread namespace_2745d12b842cc671::init();
  thread function_57581333af4f507c();
  flags::gameflaginit("br_ready_to_jump", 0);
  namespace_60b91e84a69cf1cc::function_a9480dd3a6339d6a();
  namespace_ecbc94f6db35570d::function_f7e67b142e5c0110();
  namespace_f2445a4de17ee25::function_7ffefdc47a564d4c();
  level thread function_5c4abaa0d060e64c();

  if(level.gametypebundle.var_879f04b0b8155388 ?? 1) {
    ARSENAL::function_c6ea6e017128d1f9();
  }

  ammo_cache::function_f7857af99a3e702("ammocache:zm_ammo_cache");

  if(level.var_36f39959994992f9) {
    [[level.var_36f39959994992f9]]();
  }
}

function function_6a5403fcc26f0b60() {
  utility::flag_wait("ai_spawn_director_initialized");
  utility::flag_wait("create_script_initialized");
  waitframe();
  level.default_goalradius = 2048;
  level callback::add("region_difficulties_registered", &function_da3837eda9123641);
  function_da3837eda9123641();

  level thread function_19b5ec86c504956b();

  ai_spawn_director::process_create_script();
  ai_spawn_director::function_ce4d6b81417e3b34();
  thread ai_spawn_director::function_dee86930a11f3d9e();

  if(level.var_bb86f77304f193c4.var_178ff8fb207ff859) {
    ai_spawn_director::function_bb42c0a4dc530693(&function_b1cf36b00525f1ab);
    function_dba9fa2322a36bc4();
  }

  if(!level.var_bb86f77304f193c4.var_49178f6e5c220274) {
    function_a25acb62ddab20e2("aftermath", 1);
  }

  utility::flag_set("ob_merc_ambients_initialized");
}

function function_da3837eda9123641() {
  if(isDefined(level.var_bb131187d6741752)) {
    zones = function_439821f7c1510694();

    foreach(zone in zones) {
      checkpoint = zone.midpoint + (0, 0, 100);
      difficulty = [[level.var_bb131187d6741752]](checkpoint);

      if(isDefined(difficulty) && difficulty != "difficulty_undefined") {
        function_2a814d41ec6b9609(zone.zoneindex, difficulty, 1);

        if(getdvarint(@ "hash_3e3abf5eda87eba6", 0) == 1) {
          assert(isDefined(level.var_2f699c8203773173));
          region = [[level.var_2f699c8203773173]](checkpoint);

          if(isDefined(region)) {
            function_2a814d41ec6b9609(zone.zoneindex, region.name, 1);
          }
        }
      }
    }
  }
}

function private function_19b5ec86c504956b() {
  var_a5b0e65e7b78ad29 = getdvarint(@ "scr_region_difficulty", 0);

  while(true) {
    wait 2;
    var_858a207e9e859736 = getdvarint(@ "scr_region_difficulty", 0);

    if(var_858a207e9e859736 != var_a5b0e65e7b78ad29) {
      var_a5b0e65e7b78ad29 = var_858a207e9e859736;
      function_da3837eda9123641();
    }
  }
}

function function_fef95c2d95cbeb8(zoneindex, subzones) {
  if(isDefined(level.var_bb131187d6741752)) {
    foreach(subzone in subzones) {
      checkpoint = subzone.midpoint + (0, 0, 100);
      difficulty = [[level.var_bb131187d6741752]](checkpoint);

      if(isDefined(difficulty) && difficulty != "difficulty_undefined") {
        function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, difficulty, 1);
      }

      var_ec26e28f145336d6 = 1;

      foreach(region in level.var_1ce1e4cbc9d171f5) {
        if(ispointinvolume(checkpoint, region)) {
          var_ec26e28f145336d6 = 0;
        }
      }

      if(var_ec26e28f145336d6) {
        function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, "ob_zombie_ambient", 1);
        function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, "ob_zombie_encounter_dense", 1);
        continue;
      }

      function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, "ob_merc_ambient", 1);
    }
  }
}

function function_41864428efa58008() {
  if(getdvarint(@ "hash_4ccbbd355da5f0d", 0) == 1) {
    function_a25acb62ddab20e2("ob_zombie_ambient_waves", 1);
  }

  if(getdvarint(@ "hash_2f3e35c3ad3a0cf7", 0) == 0) {
    function_a25acb62ddab20e2("ob_zombie_encounter_dense", 1);
    return;
  }

  var_8fd3348790a8b37 = "ob_zombie_biome_";
  var_817778e6066508c3 = "ob_zombie_encounter_";
  var_ddaffdfa5b623237 = utility::getStructArray("ai_biome_struct", "targetname");
  zones = function_439821f7c1510694();

  foreach(var_b4805f22c7e43fda in var_ddaffdfa5b623237) {
    if(isDefined(var_b4805f22c7e43fda.radius) && isDefined(var_b4805f22c7e43fda.script_noteworthy)) {
      var_e47c881b1f2e5a48 = function_92feb781f39c229(var_b4805f22c7e43fda.origin, var_b4805f22c7e43fda.radius);

      foreach(zone in var_e47c881b1f2e5a48) {
        function_2a814d41ec6b9609(zone.zoneindex, var_8fd3348790a8b37 + var_b4805f22c7e43fda.script_noteworthy, 1);
      }

      var_9aefa2f0cf41c2ca = function_99a5f7bfb440cb49(var_b4805f22c7e43fda.origin, var_b4805f22c7e43fda.radius);

      foreach(subzone in var_9aefa2f0cf41c2ca) {
        function_5866063fb64cf1a9(subzone.zoneindex, subzone.subzoneindex, var_817778e6066508c3 + var_b4805f22c7e43fda.script_noteworthy, 1);
      }
    }
  }

  foreach(zone in zones) {
    if(!function_e932f2aa37f3247d(zone.zoneindex, var_8fd3348790a8b37 + "dense")) {
      function_2a814d41ec6b9609(zone.zoneindex, var_8fd3348790a8b37 + "light", 1);
    }

    var_6fc05153254295d2 = function_6978793539ff1cb4(zone.zoneindex);

    foreach(subzone in var_6fc05153254295d2) {
      if(!function_3e3bdb7fe0cb3e8d(subzone.zoneindex, subzone.subzoneindex, var_817778e6066508c3 + "dense")) {
        function_5866063fb64cf1a9(subzone.zoneindex, subzone.subzoneindex, var_817778e6066508c3 + "light", 1);
      }
    }
  }
}

function function_b1cf36b00525f1ab(zoneindex, subzones) {
  if(isDefined(level.var_bb131187d6741752)) {
    foreach(subzone in subzones) {
      checkpoint = subzone.midpoint + (0, 0, 100);
      difficulty = [[level.var_bb131187d6741752]](checkpoint);

      if(isDefined(difficulty) && difficulty != "difficulty_undefined") {
        function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, difficulty, 1);
      }

      if(getdvarint(@ "hash_466d098eed7d3d9f", 0)) {
        foreach(subzone in subzones) {
          if(subzone.var_20d6d0656474ee79) {
            function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, "ob_zombie_ambient", 0);
            function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, "ob_zombie_encounter_dense", 0);
            function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, "ob_merc_ambient", 1);
            continue;
          }

          function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, "ob_zombie_ambient", 1);
          function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, "ob_zombie_encounter_dense", 1);
          function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, "ob_merc_ambient", 0);
        }
      }
    }
  }
}

function function_dba9fa2322a36bc4() {
  zones = function_439821f7c1510694();

  foreach(zone in zones) {
    if(!getdvarint(@ "hash_466d098eed7d3d9f", 0)) {
      if(zone.var_20d6d0656474ee79) {
        function_2a814d41ec6b9609(zone.zoneindex, "ob_zombie_ambient", 0);
        function_2a814d41ec6b9609(zone.zoneindex, "ob_zombie_encounter_dense", 0);
        function_2a814d41ec6b9609(zone.zoneindex, "ob_merc_ambient", 1);
      } else {
        function_2a814d41ec6b9609(zone.zoneindex, "ob_zombie_ambient", 1);
        function_2a814d41ec6b9609(zone.zoneindex, "ob_zombie_encounter_dense", 1);
        function_2a814d41ec6b9609(zone.zoneindex, "ob_merc_ambient", 0);
      }

      continue;
    }

    subzones = function_6978793539ff1cb4(zone.zoneindex);

    foreach(subzone in subzones) {
      if(subzone.var_20d6d0656474ee79) {
        function_5866063fb64cf1a9(zone.zoneindex, subzone.subzoneindex, "ob_zombie_ambient", 0);
        function_5866063fb64cf1a9(zone.zoneindex, subzone.subzoneindex, "ob_zombie_encounter_dense", 0);
        function_5866063fb64cf1a9(zone.zoneindex, subzone.subzoneindex, "ob_merc_ambient", 1);
        continue;
      }

      function_5866063fb64cf1a9(zone.zoneindex, subzone.subzoneindex, "ob_zombie_ambient", 1);
      function_5866063fb64cf1a9(zone.zoneindex, subzone.subzoneindex, "ob_zombie_encounter_dense", 1);
      function_5866063fb64cf1a9(zone.zoneindex, subzone.subzoneindex, "ob_merc_ambient", 0);
    }
  }
}

function function_ecb8a8d58a90a87() {
  level endon(#"game_ended");
  setDvar(@ "ai_spawn_director_enable_ambient_player_deny_spawn", 0);
  level.var_eaa997904ee44406 = [];
  level.var_eaa997904ee44406[level.var_eaa997904ee44406.size] = {
    #var_b4f2ee5fe0f97d3c: 3, #radius: 1000, #var_b093185f25bf490c: [%"hash_567e93fc2b07bc8", %"hash_caf7cc15deebeb8"]
  };
  level.var_eaa997904ee44406[level.var_eaa997904ee44406.size] = {
    #var_b4f2ee5fe0f97d3c: 2, #radius: 850, #var_b093185f25bf490c: [%"hash_65d38e806627c4e4", %"hash_3ed975c9b20dbb54"]
  };
  level.var_eaa997904ee44406[level.var_eaa997904ee44406.size] = {
    #var_b4f2ee5fe0f97d3c: -1, #radius: 750, #var_b093185f25bf490c: [%"hash_1ea2aee0d80e00e4", %"hash_536903ab36c47754"]
  };
  level.var_a946a9ef8bbf3cc8 = [#"difficulty_easy", #"difficulty_normal", #"difficulty_hard"];
  level.var_4152880985d1ce88 = [];

  level thread function_9e2234d4a6dcd50d();

  while(true) {
    cooldownmin = getdvarint(@ "hash_ae1de1052e51b9a9", 25);
    cooldownmax = getdvarint(@ "hash_adfad3052e2b5327", 35);
    cooldowntime = randomintrange(cooldownmin, cooldownmax) * 1000;
    var_5a5d8a8745694ca0 = cooldowntime * 0.25;

    foreach(teamname, squadarray in level.squaddata) {
      foreach(squad in squadarray) {
        if(squad.players.size > 0) {
          if(!isDefined(level.var_4152880985d1ce88[teamname])) {
            level.var_4152880985d1ce88[teamname] = [];
          }

          if(!isDefined(level.var_4152880985d1ce88[teamname][squad.index])) {
            var_4152880985d1ce88 = spawnStruct();
            var_4152880985d1ce88.var_2d8041df79adb2db = gettime() + cooldowntime;
            var_4152880985d1ce88.teamname = teamname;
            var_4152880985d1ce88.squadindex = squad.index;
            level.var_4152880985d1ce88[teamname][squad.index] = var_4152880985d1ce88;

            function_8121392d85850abf(var_4152880985d1ce88, "<dev string:x110>");
          }

          var_4152880985d1ce88 = level.var_4152880985d1ce88[teamname][squad.index];

          if(isDefined(var_4152880985d1ce88.requestid)) {
            function_d437466ac51600a2(squad, var_4152880985d1ce88);

            if(!isDefined(var_4152880985d1ce88.requestid)) {
              if(var_4152880985d1ce88.var_ee9a7fa633b098c9) {
                var_4152880985d1ce88.var_2d8041df79adb2db = gettime() + var_5a5d8a8745694ca0;
              } else {
                var_4152880985d1ce88.var_2d8041df79adb2db = gettime() + cooldowntime;
              }

              var_4152880985d1ce88.var_ee9a7fa633b098c9 = undefined;
            }

            continue;
          }

          if(gettime() >= var_4152880985d1ce88.var_2d8041df79adb2db) {
            function_289ee28fe719a67c(squad, var_4152880985d1ce88);

            if(!isDefined(var_4152880985d1ce88.requestid)) {
              var_4152880985d1ce88.var_2d8041df79adb2db = gettime() + var_5a5d8a8745694ca0;
            }
          }
        }
      }
    }

    wait 1;
  }
}

function function_131ba0d0b06f9ea4(squad) {
  var_f3d1b04c7da61fba = 0;

  foreach(player in squad.players) {
    var_f3d1b04c7da61fba += player.powertier ?? 1;
  }

  var_f3d1b04c7da61fba = float(var_f3d1b04c7da61fba) / float(squad.players.size);
  var_f3d1b04c7da61fba = int(var_f3d1b04c7da61fba);
  return var_f3d1b04c7da61fba;
}

function function_289ee28fe719a67c(squad, var_4152880985d1ce88) {
  var_d5a99b7cdbf655e4 = getdvarint(@ "hash_c01cbdb6944be54e", 1500);
  var_880b2b26b9114f94 = [];

  foreach(player in squad.players) {
    if(getdvarint(@ "hash_d2dd881c73a7c6f9", 0) == 1 && !function_7ee822e93093763e(player.origin, "ob_merc_ambient")) {
      continue;
    }

    if(!player::isaliveandnotinlaststand(player)) {
      function_8121392d85850abf(var_4152880985d1ce88, "<dev string:x123>" + player.name);

      continue;
    }

    if(player isvehicleactive()) {
      function_8121392d85850abf(var_4152880985d1ce88, "<dev string:x13f>" + player.name);

      continue;
    }

    placementstruct = spawnStruct();
    var_f2f4ec76cfded579 = anglesToForward(player.angles);
    var_f2f4ec76cfded579 = vectorNormalize((var_f2f4ec76cfded579[0], var_f2f4ec76cfded579[1], 0));
    placementstruct.midpoint = player.origin + var_f2f4ec76cfded579 * var_d5a99b7cdbf655e4;
    var_eb0043c70866696e = var_d5a99b7cdbf655e4 * 0.66;
    placementstruct.halfsize = (var_eb0043c70866696e, var_eb0043c70866696e, var_d5a99b7cdbf655e4);

    if(isDefined(var_4152880985d1ce88.var_f69740879732f528) && isDefined(var_4152880985d1ce88.var_b349a444a8a3582d)) {
      var_5727fbf315f10c82 = placementstruct.halfsize + (var_4152880985d1ce88.var_b349a444a8a3582d, var_4152880985d1ce88.var_b349a444a8a3582d, var_4152880985d1ce88.var_b349a444a8a3582d);

      if(math::function_47d0ed373b25c699(var_4152880985d1ce88.var_f69740879732f528, placementstruct.midpoint - var_5727fbf315f10c82, placementstruct.midpoint + var_5727fbf315f10c82)) {
        function_8121392d85850abf(var_4152880985d1ce88, "<dev string:x15c>" + player.name);

        continue;
      }
    }

    subzones = function_918216a34b974826(placementstruct.midpoint, placementstruct.halfsize);
    var_222683c6c7441756 = 0;

    foreach(subzone in subzones) {
      if(subzone.var_20d6d0656474ee79) {
        var_222683c6c7441756 = 1;
        break;
      }
    }

    if(var_222683c6c7441756) {
      function_8121392d85850abf(var_4152880985d1ce88, "<dev string:x189>" + player.name);

      continue;
    }

    if(function_9bee3f0ef32b20f9(placementstruct.midpoint, placementstruct.halfsize)) {
      function_8121392d85850abf(var_4152880985d1ce88, "<dev string:x1b6>" + player.name);

      continue;
    }

    placementstruct.player = player;
    var_880b2b26b9114f94[var_880b2b26b9114f94.size] = placementstruct;
  }

  if(var_880b2b26b9114f94.size == 0) {
    return;
  }

  placementstruct = utility::array_random(var_880b2b26b9114f94);
  var_36a319af0d8ffaa7 = getdvarint(@ "hash_1adfe5d5dc66ced6", 2500);

  if(function_38f824c0718f4f15(placementstruct.midpoint, var_36a319af0d8ffaa7)) {
    function_8121392d85850abf(var_4152880985d1ce88, "<dev string:x1e4>");

    return;
  }

  encounterlocation = function_1ada91bd6e407f6f(placementstruct.midpoint, placementstruct.halfsize);

  if(!isDefined(encounterlocation)) {
    function_8121392d85850abf(var_4152880985d1ce88, "<dev string:x217>");

    return;
  }

  var_f3d1b04c7da61fba = function_131ba0d0b06f9ea4(squad);
  var_f3d1b04c7da61fba = int(clamp(var_f3d1b04c7da61fba - 1, 0, level.var_a946a9ef8bbf3cc8.size - 1));
  var_b156d0558a070c41 = level.var_a946a9ef8bbf3cc8[var_f3d1b04c7da61fba];
  influencesum = getplayerinfluenceatposition(encounterlocation, 1);
  var_df1008009afea9d1 = getplayerinfluenceatposition(encounterlocation, 0);

  if(var_df1008009afea9d1 <= 0 || influencesum <= 0) {
    return;
  }

  var_b4f2ee5fe0f97d3c = influencesum / var_df1008009afea9d1;
  var_c290ab18bbfda620 = undefined;

  foreach(encounterstruct in level.var_eaa997904ee44406) {
    if(var_b4f2ee5fe0f97d3c >= encounterstruct.var_b4f2ee5fe0f97d3c) {
      var_c290ab18bbfda620 = encounterstruct;
      break;
    }
  }

  assert(isDefined(var_c290ab18bbfda620));
  var_26399b5eaf24923f = function_99a5f7bfb440cb49(encounterlocation, var_c290ab18bbfda620.radius);

  foreach(var_966798b249ac64a9 in var_26399b5eaf24923f) {
    var_966798b249ac64a9 = function_28e6db29ed75c40f(encounterlocation);

    if(isDefined(var_966798b249ac64a9.var_8cf9e0b76d8f0c36)) {
      var_9d4adc9837113ba6 = function_9b649316adcccbaa(var_966798b249ac64a9.var_8cf9e0b76d8f0c36);

      if(isDefined(var_9d4adc9837113ba6)) {
        if(distancesquared(var_9d4adc9837113ba6.origin, encounterlocation) < (var_9d4adc9837113ba6.radius + var_c290ab18bbfda620.radius) * (var_9d4adc9837113ba6.radius + var_c290ab18bbfda620.radius)) {
          function_8121392d85850abf(var_4152880985d1ce88, "<dev string:x243>");

          return;
        }
      }
    }
  }

  encounterbundle = utility::array_random(var_c290ab18bbfda620.var_b093185f25bf490c);
  requestid = ai_spawn_director::spawn_request(encounterbundle, encounterlocation, var_c290ab18bbfda620.radius, 1, 1, 1, 0);

  if(!isDefined(requestid)) {
    return;
  }

  function_1a9d724a960fa19d(requestid, var_b156d0558a070c41, 1);
  var_4152880985d1ce88.requestid = requestid;
  var_4152880985d1ce88.var_f69740879732f528 = encounterlocation;
  var_4152880985d1ce88.var_b349a444a8a3582d = var_c290ab18bbfda620.radius;

  function_8121392d85850abf(var_4152880985d1ce88, "<dev string:x270>" + getxhashsourcename(encounterbundle) + "<dev string:x28b>" + requestid + "<dev string:x298>" + getxhashsourcename(var_b156d0558a070c41));

  ai_spawn_director::function_5a08798970350207(requestid, &function_1605d2422ea624db, getclosestpointonnavmesh(placementstruct.player.origin));
}

function function_1605d2422ea624db(requestid, var_7d1439e46ec0bb8) {
  data = function_9b649316adcccbaa(requestid);

  if(!isDefined(var_7d1439e46ec0bb8)) {
    var_7d1439e46ec0bb8 = data.origin;
  }

  foreach(agent in data.ai) {
    agent setgoalpos(var_7d1439e46ec0bb8, data.radius);

    if(isDefined(self.fnsetstealthstate)) {
      agent[[self.fnsetstealthstate]]("combat");
    }
  }
}

function function_d437466ac51600a2(squad, var_4152880985d1ce88) {
  assert(isDefined(var_4152880985d1ce88.requestid));
  requestdata = function_9b649316adcccbaa(var_4152880985d1ce88.requestid);

  if(!isDefined(requestdata)) {
    function_8121392d85850abf(var_4152880985d1ce88, "<dev string:x2a9>");

    var_4152880985d1ce88.requestid = undefined;
    return;
  }

  if(requestdata.status != 12) {
    var_510bc4d60252b5a1 = 0;
    var_36b42e69bc55fa48 = getdvarint(@ "hash_9228ffb894c67123", 3500);

    foreach(player in squad.players) {
      if(distancesquared(player.origin, requestdata.origin) < var_36b42e69bc55fa48 * var_36b42e69bc55fa48) {
        var_510bc4d60252b5a1 = 1;
        break;
      }
    }

    if(!var_510bc4d60252b5a1) {
      function_8121392d85850abf(var_4152880985d1ce88, "<dev string:x2ca>");

      if(!requestdata.alert) {
        var_4152880985d1ce88.var_ee9a7fa633b098c9 = 1;
      }

      ai_spawn_director::function_c0dbeea93ba5e2fe(var_4152880985d1ce88.requestid, 0);
    }
  }
}

function function_38f824c0718f4f15(origin, radius) {
  foreach(teamname, squadarray in level.squaddata) {
    foreach(squad in squadarray) {
      var_4152880985d1ce88 = level.var_4152880985d1ce88[teamname][squad.index];

      if(isDefined(var_4152880985d1ce88.requestid)) {
        requestdata = function_9b649316adcccbaa(var_4152880985d1ce88.requestid);

        if(isDefined(requestdata)) {
          if(distancesquared(requestdata.origin, origin) < radius * radius) {
            return true;
          }
        }
      }
    }
  }

  return false;
}

function function_9e2234d4a6dcd50d() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_6ac666b332f1c0a1", 0) == 1) {
      foreach(teamname, squadarray in level.squaddata) {
        foreach(squad in squadarray) {
          var_4152880985d1ce88 = level.var_4152880985d1ce88[teamname][squad.index];

          if(!isDefined(var_4152880985d1ce88)) {
            continue;
          }

          debugstring = teamname + "<dev string:x304>" + squad.index + "<dev string:x306>";

          if(squad.players.size > 0) {
            debugstring += "<dev string:x309>" + function_131ba0d0b06f9ea4(squad) + "<dev string:x317>";
          }

          if(isDefined(var_4152880985d1ce88.requestid)) {
            debugstring += "<dev string:x319>" + var_4152880985d1ce88.requestid + "<dev string:x317>";
          } else {
            cooldowntime = (var_4152880985d1ce88.var_2d8041df79adb2db - gettime()) / 1000;
            cooldowntime = int(max(0, cooldowntime));
            debugstring += "<dev string:x326>" + cooldowntime + "<dev string:x317>";
          }

          function_eb8a9b1df0b00b2b(debugstring);
        }
      }
    }

    waitframe();
  }
}

function function_8121392d85850abf(var_4152880985d1ce88, text) {
  if(getdvarint(@ "hash_524b898bc957e9b3", 0) == 1) {
    println("<dev string:x333>" + var_4152880985d1ce88.teamname + "<dev string:x304>" + var_4152880985d1ce88.squadindex + "<dev string:x306>" + text);
  }
}

function function_5c4abaa0d060e64c() {
  level endon(#"game_ended");
  waitframe();
  waittime = getdvarint(@ "hash_db5f1beff575d62c", 30);
  wait waittime;
  callback::callback("ob_content_process_create_script");
}

function function_200a0708fe5eb8c4(params) {
  if(level.var_7626e61d0c3b9106) {
    return;
  }

  level.var_7626e61d0c3b9106 = 1;
  namespace_f072bc6489450c19::function_4082fc62e5b96f18();
  namespace_25dc0c69c91b4981::function_68099524fad557d0();
  namespace_34bb2a33b8502c64::init();
  level.var_9bc9a23f5202a8db = &namespace_34bb2a33b8502c64::function_36f1eac78c060f20;
  namespace_a7ce7b03b05c117d::function_4c3bd700506293e0();
  function_ba30454b4c2e38f4();

  if(level.var_27db84deef4475fd) {}

  utility::flag_wait("content_manager_initialized");
  function_99cb822c8459b546();

  if(level.var_bb86f77304f193c4.exfilsenabled) {
    if(isDefined(level.var_316fff387ea8d0c2)) {
      thread[[level.var_316fff387ea8d0c2]]();
    } else {
      namespace_3a2a361a08f89b78::function_7f23a5cbd0837bd3();
    }
  }

  level thread function_f700821c03e96ff2();
  namespace_9e2e014d1479d97c::function_8b2bbbb5b2347c13();
  activity_common::function_2dd4f07fa5c3e911("ActivityEnd", &function_aab51b292333c1a5);
}

function function_e4b9ea34f13d05ab(plunder) {
  self.currency[#"cash"] = plunder;
  cash::playersetplunderomnvar(plunder);
}

function function_1a70fdeabb0f7b6d() {
  level.var_a6163894496fed14 = [];
  level.var_a6163894496fed14[0] = 50;
  level.var_a6163894496fed14[1] = 100;
  level.var_a6163894496fed14[2] = 400;
  level.var_a6163894496fed14[3] = 800;
}

function private function_12d1fa486aca9990(var_31389415574c377f, var_39bc414888da0b04, damage_ratio, var_8f69c955fdeea3da) {
  if(var_31389415574c377f.var_b31ef781986c2f56 && !gas_grenade::function_aad3f9ba4ac6be30(var_39bc414888da0b04)) {
    return;
  }

  current_time = gettime();
  var_a188228d695e436e = var_39bc414888da0b04.var_e4bcca7ae7bbff3a ?? 1000;

  if(damage_ratio > 0 && (!isDefined(self.var_f1daab3ca831723) || self.var_f1daab3ca831723 + var_a188228d695e436e <= current_time)) {
    if(var_39bc414888da0b04.iscrossbow) {
      crossbowlevel = var_39bc414888da0b04.crossbowlevel ?? 0;
      var_713531a838deb169 = level.var_a6163894496fed14[crossbowlevel];
    } else {
      var_713531a838deb169 = self.maxhealth * damage_ratio;
    }

    if(var_39bc414888da0b04.var_4a204f123199db39) {
      var_713531a838deb169 = var_39bc414888da0b04.var_4a204f123199db39;
    }

    self dodamage(var_713531a838deb169, self.origin, var_39bc414888da0b04.owner, var_39bc414888da0b04, "MOD_ELEMENTAL_TOXIC", var_31389415574c377f.useweapon);
    self.var_f1daab3ca831723 = current_time;
  }

  if(var_8f69c955fdeea3da < 1) {
    effect_slow::slow("gasgrenade", var_8f69c955fdeea3da, 1, var_39bc414888da0b04.owner, undefined, undefined, "toxic");
  }
}

function function_3262713c75e61f18(var_39bc414888da0b04, var_31389415574c377f) {
  self endon(#"death");

  if(!isagent(self)) {
    return;
  }

  damage_ratio = 0;
  var_8f69c955fdeea3da = 1;

  if(self.type == "zombie") {
    if(isDefined(self.aicategory)) {
      switch (self.aicategory) {
        case #"hash_8c089e813083e510":
          damage_ratio = 0.05;
          var_8f69c955fdeea3da = 0.5;
          break;
        case #"hash_7b0e2f2ed84f34":
        case #"hash_4e47eb6c32f5b165":
          damage_ratio = 0.025;
          var_8f69c955fdeea3da = 0.5;
          break;
        default:
          damage_ratio = 0.05;
          var_8f69c955fdeea3da = 0.5;
          break;
      }
    }
  } else if(ai::is_warlord()) {
    damage_ratio = 0.025;
  } else if(self.type == "human") {
    var_8f69c955fdeea3da = 0.5;

    switch (self.subclass) {
      case #"hash_91cd18ea8bf6d95":
        damage_ratio = 0.05;
        break;
      case #"hash_3c0ffb3dab1a9835":
        damage_ratio = 0.025;
        break;
      default:
        damage_ratio = 0.05;
        break;
    }
  }

  function_12d1fa486aca9990(var_31389415574c377f, var_39bc414888da0b04, damage_ratio, var_8f69c955fdeea3da);
}

function function_810ba1f3db522bf4(v_origin) {
  assert(isDefined(v_origin), "<dev string:x341>");
  var_8de44035c62f2f4f = region_difficulty_manager::function_e95a73996d4d3229(v_origin);
  n_round = region_difficulty_manager::function_d33b93a54f11258d(var_8de44035c62f2f4f);
  return n_round;
}

function init_vehicles() {}

function function_f08c864b5e9eb5e2(var_fdcd361c98360bb1, params) {
  assert(isarray(params));
  params[0] thread function_74ea2c137bcaa403(var_fdcd361c98360bb1, params[1], params[2], params[3], params[4], params[5], params[6], params[7]);

  if(isDefined(params[8])) {
    params[0] thread[[params[8]]](params[6]);
  }
}

function function_f7f4d2abfb3b1fd6(var_fdcd361c98360bb1, params) {
  assert(isarray(params));
  params[0] thread function_45021e00fc76b26b(var_fdcd361c98360bb1, params[1], params[2], params[3], params[4], params[5], params[6], params[7]);
  params[0] thread[[params[8]]](params[6]);
}

function function_99cb822c8459b546() {
  if(isofflinetoolrun(31)) {
    return;
  }

  level callback::callback("register_activities");
  level callback::callback("register_objectives");
  level callback::callback("register_features");
  level callback::callback("activities_registered");
}

function private function_aab51b292333c1a5(var_8fb6571535ac1544) {
  foreach(player in var_8fb6571535ac1544.playerlist) {
    if(isPlayer(player) && !isalive(player)) {
      player notify(#"force_spawn");
    }
  }
}

function function_ba30454b4c2e38f4() {
  level.var_7f0add0c229d09e7 = "scripted_widget_objective_text_sat_ob";
  level.var_dfb337e81a3bbf6 = "scripted_widget_objective_group_sat_ob";
  player_broadcasting::function_7fc000126b792810();
  player_broadcasting::function_f5e10214f3edd9df("TitleSplash", &function_af41b6fdce38201c);
  string_messaging_util::function_162973038bb20b3();
}

function function_af41b6fdce38201c(players, splash_broadcast, broadcast_command) {
  data_objects = splash_broadcast player_broadcasting::function_d95fdf9867bbbdc3();

  if(data_objects.size == 0 || splash_broadcast player_broadcasting::getbroadcasttype() != "TitleSplash") {
    return;
  }

  for(var_ca5c5d5b39d3d0cb = 0; var_ca5c5d5b39d3d0cb < data_objects.size; var_ca5c5d5b39d3d0cb++) {
    data_object = data_objects[var_ca5c5d5b39d3d0cb];
    namespace_8f542cd1b399b165::function_ad4e2822c5f9b8f9(players, splash_broadcast, data_object, broadcast_command);
  }
}

function function_e3d1033a1281ca5c() {
  level.var_65df62f6a75eea2e = ["team_two_hundred", "civilian", "team_hundred_ninety", "allies", "team_players", "ignored_by_zombies", "rushing_omega_agents"];

  foreach(var_4eca0a22161f8b69 in level.var_65df62f6a75eea2e) {
    if(!threatbiasgroupexists(var_4eca0a22161f8b69)) {
      createthreatbiasgroup(var_4eca0a22161f8b69);
    }
  }

  level callback::add(#"player_spawned", &function_13b44aa789560876);
  level callback::add("on_agent_spawned", &function_1fe0963c623edfc7);
  level callback::add("on_agent_spawned", &function_b03b2f19ffe98a6f);
  level callback::add("on_agent_spawned", &function_a183870ba1341285);
  setignoremegroup("ignored_by_zombies", "team_two_hundred");
  utility::registersharedfunc(#"player", #"hash_d1ade7b3c059cba9", &function_7852f419c0d0211c);
  level.var_83d22984577c2e1c = &function_a734b153a015ea9;
  setignoremegroup("team_two_hundred", "rushing_omega_agents");
}

function function_a734b153a015ea9(var_760e9a17ea240f22) {
  function_7852f419c0d0211c("aether_shroud", var_760e9a17ea240f22);
}

function function_7852f419c0d0211c(source, var_1a52166ad44834e7) {
  assert(isPlayer(self));
  assert(isstring(source));

  if(!isDefined(self.var_82df83e451515a80)) {
    self.var_82df83e451515a80 = [];
  }

  self.var_82df83e451515a80[source] = var_1a52166ad44834e7 ? 1 : undefined;

  if(self.var_82df83e451515a80.size > 0) {
    self setthreatbiasgroup("ignored_by_zombies");
    return;
  }

  self setthreatbiasgroup("team_players");
}

function function_c770a8f20cb08b5d(enable) {
  if(self.team != "team_hundred_ninety") {
    assertmsg("<dev string:x37f>");
    return;
  }

  if(enable) {
    assert(arraycontains(level.var_65df62f6a75eea2e, "<dev string:x3c5>"));
    self setthreatbiasgroup("rushing_omega_agents");
    return;
  }

  function_1fe0963c623edfc7();
}

function function_13b44aa789560876(params) {
  self setthreatbiasgroup("team_players");
}

function function_1fe0963c623edfc7(params) {
  if(isDefined(self.team) && arraycontains(level.var_65df62f6a75eea2e, self.team)) {
    self setthreatbiasgroup(self.team);
  }
}

function function_b03b2f19ffe98a6f(params) {
  if(isDefined(level.var_bb131187d6741752)) {
    difficulty = [[level.var_bb131187d6741752]](self.origin);
  } else {
    difficulty = "difficulty_easy";
  }

  if(self.type == "zombie") {
    switch (difficulty) {
      case #"hash_7bb2cd766703d463":
        self.attackeraccuracy = getdvarfloat(@ "hash_de6dc5f654aea557", 5);
        break;
      case #"hash_af83e47edfa8900a":
        self.attackeraccuracy = getdvarfloat(@ "hash_fa7ecf4ab69de0b4", 4);
        break;
      case #"hash_5343b465e56ec9a4":
        self.attackeraccuracy = getdvarfloat(@ "hash_f80c5b3399cc105a", 1);
        break;
      case #"hash_651f76c0ad6741ec":
      case #"hash_c0250ffc2e87f2ff":
      case #"hash_c02510fc2e87f492":
        self.attackeraccuracy = getdvarfloat(@ "hash_bab34333b64588f3", 1);
        break;
      default:
        break;
    }
  }
}

function function_a183870ba1341285(params) {
  if(self.unittype == "soldier" && isDefined(self.subclass)) {
    switch (self.subclass) {
      case #"hash_91cd18ea8bf6d95":
      case #"hash_284b2545dbaa82f7":
        self.var_b89463f307cbc06a = 0;
        self.var_5107c41a503d61c9 = 1;
        break;
      case #"hash_e907579ab7e94379":
        self.var_b89463f307cbc06a = 0;
        self.var_5107c41a503d61c9 = 2;
        break;
      default:
        self.var_b89463f307cbc06a = 0;
        self.var_5107c41a503d61c9 = 3;
        break;
    }
  }
}

function function_5720c6bb7c4f32aa() {
  utility::registersharedfunc(#"squad_utility", #"hash_ca8a81a3ee73b2f6", &function_f086c81f5f530cd);
  callback::add(#"squad_created", &function_86a70c9c34c2a5f9);
  callback::add(#"hash_cc06eb1d45f33a0c", &function_96f4cdc101535ade);
  callback::add(#"hash_cef9136f9b434dc1", &function_6e3ef1350639cb6a);
}

function private function_86a70c9c34c2a5f9(params) {
  logstring("==OB SQUAD CREATEDTeam: " + params.team + "; Squad Index: " + params.index);
  level thread function_eaacd66cbcfbe0de();
}

function private function_96f4cdc101535ade(params) {
  logstring("==OB SQUAD JOINPlayer: " + self.name + "; Team: " + params.team + "; Squad Index: " + params.index + "; Member Index: " + params.memberindex);
  level thread function_eaacd66cbcfbe0de();
}

function private function_6e3ef1350639cb6a(params) {
  logstring("==OB SQUAD LEAVEPlayer: " + self.name + "; Team: " + params.team + "; Squad Index: " + params.index + "; Member Index: " + params.memberindex);
  level thread function_eaacd66cbcfbe0de();
}

function function_f086c81f5f530cd(testteam, aliveonly) {
  var_9dc00de0bc176b3c = [];
  team = testteam ?? self.team;

  if(!isDefined(self)) {
    assertmsg("<dev string:x3da>");
    return var_9dc00de0bc176b3c;
  }

  if(!isDefined(team)) {
    logstring("==OB SQUAD GET SQUAD MEMBERS: " + self.name + " entnum " + self getentitynumber() + " doesn't have a defined team");
  }

  if(!isDefined(self.sessionsquadid)) {
    logstring("==OB SQUAD GET SQUAD MEMBERS: " + self.name + " entnum " + self getentitynumber() + " doesn't have a defined sessionsquadid");
  }

  if(!isDefined(self.sessionuimemberindex)) {
    logstring("==OB SQUAD GET SQUAD MEMBERS: " + self.name + " entnum " + self getentitynumber() + " doesn't have a defined sessionuimemberindex");
  }

  if(isDefined(team) && isDefined(self.sessionsquadid) && isDefined(level.squaddata[team][self.sessionsquadid]) && isarray(level.squaddata[team][self.sessionsquadid].players)) {
    foreach(player in level.squaddata[team][self.sessionsquadid].players) {
      if(!aliveonly || aliveonly && isalive(player) && player.sessionstate == "playing") {
        var_9dc00de0bc176b3c[var_9dc00de0bc176b3c.size] = player;
      }
    }
  }

  if(!var_9dc00de0bc176b3c.size && isPlayer(self)) {
    if(team == self.team && (!aliveonly || aliveonly && isalive(self) && self.sessionstate == "playing")) {
      var_9dc00de0bc176b3c[var_9dc00de0bc176b3c.size] = self;
      logstring("==OB SQUAD GET SQUAD MEMBERS: Returning " + self.name + " entnum " + self getentitynumber() + " instead of empty squad. Squad ID somehow undefined?");
    }
  }

  var_4ae65e852a5402d9 = utility::callsharedfunc(#"hash_7fb2e1e120e72d78", #"hash_9d96968e4defe402", self.team, self.sessionsquadid);

  if(isarray(var_4ae65e852a5402d9) && var_4ae65e852a5402d9.size > 0) {
    var_9dc00de0bc176b3c = arraycombineunique(var_4ae65e852a5402d9, var_9dc00de0bc176b3c);
  }

  return var_9dc00de0bc176b3c;
}

function function_64827187e5f07e04() {
  callback::add(#"player_spawned", &function_4f65ec947ab32a4d);
}

function function_5f97542b46c2d92d() {
  setDvar(@ "compassmaxrange", 5000);
  thread function_93bc8b705618ea84();
}

function function_c35abe9234164753() {
  mapinfo = getmapscriptbundle();
  range = mapinfo.var_c507716a604ea099 ? mapinfo.var_5b748cabae67ff89 : mapinfo.maxrange;

  if(range > 0) {
    setomnvar("ui_br_minimap_radius", range);
  }
}

function function_93bc8b705618ea84() {
  utility::flag_wait("ai_spawn_director_initialized");

  if(getdvarint(@ "ob_limit_zombie_abom", 1) == 1) {
    function_a25acb62ddab20e2("ob_limit_zombie_abom", 1);
  }

  if(getdvarint(@ "ob_disable_zombie_base", 0) == 1) {
    function_a25acb62ddab20e2("ob_disable_zombie_base", 1);
  }

  if(getdvarint(@ "ob_disable_zombie_disciple", 0) == 1) {
    function_a25acb62ddab20e2("ob_disable_zombie_disciple", 1);
  }

  if(getdvarint(@ "ob_disable_zombie_hellhound", 0) == 1) {
    function_a25acb62ddab20e2("ob_disable_zombie_hellhound", 1);
  }

  if(getdvarint(@ "ob_disable_zombie_mangler", 0) == 1) {
    function_a25acb62ddab20e2("ob_disable_zombie_mangler", 1);
  }

  if(getdvarint(@ "ob_disable_zombie_mimic", 0) == 1) {
    function_a25acb62ddab20e2("ob_disable_zombie_mimic", 1);
  }

  if(getdvarint(@ "ob_disable_zombie_abom", 0) == 1) {
    function_a25acb62ddab20e2("ob_disable_zombie_abom", 1);
  }
}

function function_27459deefbb3631d() {
  if(level.gametypebundle.var_a0bc95847e61dfe1) {
    setnojipscore(1);
    setnojiptime(1);
    return;
  }

  setnojipscore(0);
  setnojiptime(0);
  level thread function_e14e64d38b355a1f();
}

function private function_e14e64d38b355a1f() {
  level endon(#"game_ended");
  level waittill(#"matchstarttimer_done");
  timeout = getdvarint(@ "hash_67e537056ee477e0", -1);

  if(getdvarint(@ "hash_176b2103002d5a24", 0)) {
    timeout = -1;
  }

  if(timeout >= 0) {
    wait timeout;
    setnojiptime(1);
    brmatchstarted();
  }
}

function function_4f65ec947ab32a4d(params) {
  if(!self.var_b8cfeb206bb587fc) {
    self.var_b8cfeb206bb587fc = 1;
    weapons = self getweaponslistprimaries();

    foreach(weapon in weapons) {
      self givemaxammo(weapon);
      self setweaponammoclip(weapon, weaponclipsize(weapon));
    }
  }

  if(self.primaryweapons.size > 0) {
    primaryweaponobj = self.primaryweapons[0];
    primaryweapon = getcompleteweaponname(primaryweaponobj);
    self.primaryweaponobj = primaryweaponobj;
    self.primaryweapon = primaryweapon;
  }

  if(self.primaryweapons.size > 1) {
    secondaryweaponobj = self.primaryweapons[1];
    secondaryweapon = getcompleteweaponname(secondaryweaponobj);
    self.secondaryweaponobj = secondaryweaponobj;
    self.secondaryweapon = secondaryweapon;
  }
}

function function_4eaee7dee55cd6c0() {
  self endon(#"death_or_disconnect");
  val::set("spawn_wait_ignore", "ignoreme", 1);

  if(level.var_bb86f77304f193c4.var_3d6368d667a0a3df && !getdvarint(@ "hash_2fe0283b419ff08a", 0)) {
    utility::flag_wait("ob_infil_completed");
  }

  var_a9dc6c55ba247349 = gettime();

  while(gettime() - var_a9dc6c55ba247349 < 180000) {
    if(self.pers["totalDistTraveled"] > 0) {
      break;
    } else if(self.pers["shotsFired"] > 0) {
      break;
    }

    wait 1;
  }

  val::reset_all("spawn_wait_ignore");
}

function on_player_spawned(params) {
  self endon(#"disconnect");

  if(self.deaths > 0) {
    self setclientomnvar("ui_disable_scoreboard", 0);
  }

  var_478cf6944312ff00 = getdvarint(@ "scr_start_currency", 0);

  if(var_478cf6944312ff00 == 1) {
    currency::add_currency_amount(#"essence", 400);
  } else if(var_478cf6944312ff00 > 0) {
    currency::add_currency_amount(#"essence", var_478cf6944312ff00);
  }

  var_fb22ef4a26be66dd = spawnStruct();
  var_fb22ef4a26be66dd.player = self;
  callback::callback("infilled_with_super", var_fb22ef4a26be66dd);

  if(self.var_fe6accc35e05dd3d) {
    if(!game_utility_mp::isteamreviveenabled()) {
      common_inventory::function_1cc2d5027325dc95();
    } else if(isDefined(self.var_a2fee6e691fd624c)) {
      perkpackage::perkpackage_giveimmediate(self.var_a2fee6e691fd624c);
      self.var_a2fee6e691fd624c = undefined;
    }

    self.var_fe6accc35e05dd3d = undefined;
  } else if(!namespace_8847b452ba111ea8::isenabled()) {
    common_inventory::function_1202b827227d4ad2();
    common_inventory::function_4e7fa885e76e773e(common_inventory::function_ddf98332913ae51());
  }

  var_d45e8494aa475665 = getDvar(@ "hash_1c51b6e011fc2b75", "none");

  if(var_d45e8494aa475665 != "none") {
    var_d45e8494aa475665 = strtok(var_d45e8494aa475665, ",");

    foreach(var_bf9e5aaaca2445ed in var_d45e8494aa475665) {
      spawnoptions = common_item::function_b5f9898fe07a29f9(self);
      item = common_item::items_spawnitemfromscriptable(var_bf9e5aaaca2445ed, undefined, spawnoptions);
      common_item::function_96119bed8ab4c5d9(item, 0, 1);
    }
  }

  function_6e30e6ba565d7fa7();
  thread function_4eaee7dee55cd6c0();
  var_a9dca0ca8517d53a = getdvarint(@ "hash_89f5285b9abcc3b2", -1);

  if(var_a9dca0ca8517d53a != -1) {
    namespace_b8d72de9b59ab016::function_a609520d9907524c(self, var_a9dca0ca8517d53a, 10);
  }

  thread function_96a90b8fcc7c1d1d();

  if(getdvarint(@ "hash_98f8a446faaed6b5", "")) {
    if(getDvar(@ "hash_41e9406014a271b5", "") == self.operatorcustomization.skinref) {
      perkpackage::perkpackage_giveimmediate("super_active_camo");
    } else if(getDvar(@ "hash_ae4a322975a1557", "") == self.operatorcustomization.skinref) {
      perkpackage::perkpackage_giveimmediate("super_rallying_cry");
    } else if(getDvar(@ "hash_b744f86d6b83377e", "") == self.operatorcustomization.skinref) {
      perkpackage::perkpackage_giveimmediate("super_vision_pulse");
    }
  }

  if(getdvarint(@ "hash_c011b1842b233c88", 0)) {
    if(self.loadoutfieldupgrade1 == "none" && self.loadoutfieldupgrade2 == "none" && !isDefined(self.overridefieldupgrade1) && !isDefined(self.overridefieldupgrade2)) {
      abilities = ["super_active_camo", "super_rallying_cry", "super_vision_pulse"];
      perkpackage::perkpackage_giveimmediate(utility::array_random(abilities));
    }
  }

  if(!isDefined(self.var_9a977a42fb54bd86)) {
    thread function_86ef6f9996499233();
  }

  squad = teams::function_72b89edf6b47c40a(self);
  var_8c5067d0870248c8 = self.var_8c5067d0870248c8 ?? squad.var_8c5067d0870248c8 ?? undefined;

  if(var_8c5067d0870248c8) {
    ob_story_mission_utils::function_9d7c461c00f2f588(var_8c5067d0870248c8, 1);
  }

  self.var_a6e870d8e686a116 = self.perkpackagedata.super;
  level thread function_eaacd66cbcfbe0de();
}

function function_37904b06ac0bfaf1(params) {
  thread function_d3b1691153843cbd();
  function_aae50a9de45f694a(params);
}

function function_3cc23382db426150() {
  forcedoperators = function_b58a2fbfcf3b1ec4();
  return isarray(forcedoperators) && isDefined(forcedoperators[0].operator);
}

function private function_858a16046dff3559(params) {
  return false;
}

function private function_bd3eb5a6df1ba83c(params) {
  return false;
}

function function_b58a2fbfcf3b1ec4() {
  forcedoperators = level.forcedoperators;

  if(!isDefined(forcedoperators)) {
    forcedoperators = level.var_bb86f77304f193c4.forcedoperators;
  }

  return forcedoperators;
}

function function_bb87aa4b7a02a73b() {
  assert(isPlayer(self));
  player = self;
  var_f2faa910f08ba15c = undefined;

  if(getdvarint(@ "hash_ea303cda79562854", "")) {
    var_5e135969deb5ec66 = hashcat(@ "hash_cbacb5a2e3f207f4", player.name, "_force_operator_skin");
    var_f2faa910f08ba15c = getDvar(var_5e135969deb5ec66, "");
  } else if(function_3cc23382db426150()) {
    squad = teams::function_72b89edf6b47c40a(player);

    if(!isDefined(squad)) {
      return;
    }

    var_e92588fc8796b686 = undefined;
    missiondata = save::function_1c77864e253647fc();
    var_3626df613c277694 = missiondata.squads[squad.index];
    forcedoperators = function_b58a2fbfcf3b1ec4();

    if(!isDefined(var_3626df613c277694)) {
      var_3626df613c277694 = {};
      missiondata.squads[squad.index] = var_3626df613c277694;
    }

    available = [];

    foreach(slot in forcedoperators) {
      available[available.size] = available.size;
    }

    foreach(squadplayer in squad.players) {
      if(!squadplayer isconnected()) {
        continue;
      }

      if(squadplayer == player) {
        var_e92588fc8796b686 = var_3626df613c277694.var_cb57883a946fccc8[squadplayer.guid];
        continue;
      }

      if(isDefined(var_3626df613c277694.var_cb57883a946fccc8[squadplayer.guid])) {
        available = arrayremove(available, var_3626df613c277694.var_cb57883a946fccc8[squadplayer.guid]);
      }
    }

    if(!isDefined(var_e92588fc8796b686) || !arraycontains(available, var_e92588fc8796b686)) {
      var_e92588fc8796b686 = player function_74424269de0092f2();

      if(!isDefined(var_e92588fc8796b686) || !arraycontains(available, var_e92588fc8796b686)) {
        var_e92588fc8796b686 = available[0];
      }

      var_3626df613c277694.var_cb57883a946fccc8[player.guid] = var_e92588fc8796b686;
    }

    var_e84b901338047f8b = getdvarint(@ "hash_d9b0b583dfa242d5", -1);

    if(var_e84b901338047f8b >= 0 && var_e84b901338047f8b <= 3) {
      var_e92588fc8796b686 = var_e84b901338047f8b;
    }

    if(isDefined(var_e92588fc8796b686)) {
      var_f2faa910f08ba15c = forcedoperators[var_e92588fc8796b686].operator;
      player function_b102e77e27b689c6(var_e92588fc8796b686);
    }
  }

  return var_f2faa910f08ba15c;
}

function function_d3b1691153843cbd() {
  assert(isPlayer(self));
  player = self;
  var_f2faa910f08ba15c = player function_bb87aa4b7a02a73b();

  if(var_f2faa910f08ba15c) {
    squad = teams::function_72b89edf6b47c40a(player);
    logstring("[FORCED OPERATOR] Squad " + squad.index + ": " + player.name + ":" + player getentitynumber() + " assigned " + var_f2faa910f08ba15c);
    var_c8255ed7498c56a2 = operator::function_de170b6ef0100e22(var_f2faa910f08ba15c);

    if(isDefined(var_c8255ed7498c56a2)) {
      operatorref = operator::function_30f20ce375c4ee40(getxhashasset(var_c8255ed7498c56a2));
      player operator::createoperatorcustomization(getxhashasset(operatorref), var_c8255ed7498c56a2);
      player player::_setsuit(player.operatorcustomization.suit, 1);
      return true;
    }
  }

  return false;
}

function private function_b102e77e27b689c6(forcedOperatorIndex) {
  assert(isPlayer(self));
  player = self;

  if(level.onlinegame) {
    if(!isDefined(forcedOperatorIndex)) {
      forcedOperatorIndex = 0;
    } else {
      forcedOperatorIndex += 1;
    }

    player setplayerdata(level.var_6f9b00680ed002d8, "forcedOperatorIndex", forcedOperatorIndex);
  }
}

function private function_74424269de0092f2() {
  assert(isPlayer(self));
  player = self;

  if(level.onlinegame) {
    forcedOperatorIndex = player getplayerdata(level.var_6f9b00680ed002d8, "forcedOperatorIndex");

    if(forcedOperatorIndex > 0) {
      return (forcedOperatorIndex - 1);
    }
  }

  return player.sessionuimemberindex;
}

function function_26fd7480f329bfda(operators) {
  if(isarray(operators)) {
    level.forcedoperators = [];

    foreach(operator in operators) {
      level.forcedoperators[level.forcedoperators.size] = {
        #operator: operator
      };
    }
  } else {
    level.forcedoperators = undefined;
  }

  foreach(player in level.players) {
    player function_d3b1691153843cbd();
  }
}

function function_1b5f2c79fff5a75e() {
  result = 0;

  if(level.onlinegame) {
    var_f9448fb7d63d23b7 = getonlinematchid();
    result = int(var_f9448fb7d63d23b7);
  }

  return result;
}

function function_27a6341bb7cafb63(params) {
  if(isDefined(params.player)) {
    params.player thread function_1de71dc8bd28c340();
  }
}

function function_1de71dc8bd28c340() {
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"exit_vehicle");
  println("<dev string:x420>");
  objweapon = makeweapon("emp_pulse_mp");

  if(!isDefined(level.var_c06a52714d5c681b)) {
    level.var_c06a52714d5c681b = throttle::throttle_initialize("ddos", 1, level.framedurationseconds);
  }

  while(true) {
    if(vehicle_occupancy::function_3080323254ba6900(self)) {
      throttle::throttle_wait_in_queue(level.var_c06a52714d5c681b, self);

      if(isDefined(self.vehicle)) {
        if(getdvarint(@ "hash_b808e932765b36b6", 1) == 0) {
          playedeffect = 0;
          zombies = getaiarrayinradius(self.origin, getdvarint(@ "hash_71eb35d288cf5376", 1300));
          contents = trace::create_contents(0, 1, 1, 0, 0, 1, 0);
          Specials = 0;

          foreach(zombie in zombies) {
            if(function_1aa5b91384ee1410(zombie)) {
              Specials++;

              if(!self.vehicle.var_240fd1eb1d0416cc) {
                if(getdvarint(@ "hash_cedfd894822951d7", 0) == 1) {
                  println("<dev string:x42d>" + zombie.aicategory);
                  println("<dev string:x442>" + zombie.origin);
                  println("<dev string:x453>" + self.vehicle.origin);
                  println("<dev string:x46a>" + distancesquared(zombie.origin, self.vehicle.origin));
                }

                info = physics_raycast(zombie.origin, self.vehicle.origin + self.vehicle vehicle_getvelocity() * 0.75, contents, [zombie, self.vehicle], 0, "physicsquery_closest");

                if(!info.size || !isDefined(info[0]["hittype"])) {
                  if(!playedeffect) {
                    playsoundatpos(self.origin, "iw9_emp_blast");
                    playedeffect = 1;
                  }

                  self.vehicle thread function_7005512d3af9fa54(getdvarint(@ "hash_d9b247c13aab9329", 10), zombie);
                  data = damage_utility::packdamagedata(self, self.vehicle, 1, objweapon, "MOD_EXPLOSIVE", zombie, zombie.origin);
                  emp_debuff::function_1fdeda386a85c7c7(data, getdvarint(@ "hash_d9b247c13aab9329", 10), 0);
                  self.vehicle.var_95563a5710b2477c = zombie;
                }
              }
            }
          }

          if(zombies.size == 0 || Specials == 0) {
            self.vehicle emp_debuff::clear_emp();
            self.vehicle vehphys_parkingbrake(0);
            self.vehicle.var_95563a5710b2477c = undefined;
            self.vehicle.var_240fd1eb1d0416cc = 0;
          }
        } else {
          return;
        }
      }
    } else {
      println("<dev string:x47d>");
    }

    wait 0.1;
  }
}

function private function_1aa5b91384ee1410(ai) {
  if(!isalive(ai)) {
    return false;
  }

  if(isDefined(ai.type) && ai.type != "zombie") {
    return false;
  }

  if(issubstr(ai.subclass, "zombie_disciple")) {
    return false;
  }

  if(isDefined(ai.aicategory)) {
    switch (ai.aicategory) {
      case #"hash_7b0e2f2ed84f34":
      case #"hash_4e47eb6c32f5b165":
      case #"hash_7e8a002ed096276c":
      case #"hash_8c089e813083e510":
        return true;
    }
  }

  return false;
}

function function_7005512d3af9fa54(duration, target) {
  self endon(#"death");
  target endon(#"death");
  self.var_240fd1eb1d0416cc = 1;

  while(duration > 0) {
    duration -= 0.1;
    dist = getdvarint(@ "hash_81fa3ca40de5904c", 150);

    if(distancesquared(self.origin, target.origin) < dist * dist) {
      self vehphys_parkingbrake(1);
      wait duration;
      break;
    }

    wait 0.1;
  }

  self.var_240fd1eb1d0416cc = 0;
}

function function_d77d6c8f2ed70000(duration, attacker) {
  self endon(#"death");
  objweapon = makeweapon("emp_pulse_mp");
  thread function_7005512d3af9fa54(duration, self);
  data = damage_utility::packdamagedata(attacker, self, 1, objweapon, "MOD_EXPLOSIVE", attacker, attacker.origin);
  emp_debuff::function_1fdeda386a85c7c7(data, duration, 0);
  wait duration;
}

function function_96a90b8fcc7c1d1d() {
  self notify(#"hash_301af1e2fe72838b");
  self endon(#"hash_301af1e2fe72838b");
  self endon(#"disconnect");

  if(!isbot(self)) {
    self notifyonplayercommand("tac_map_toggle", "togglemap");
  }

  while(true) {
    self waittill(#"tac_map_toggle");
    params = spawnStruct();
    params.player = self;
    callback::callback("player_tac_map_toggled", params);
  }
}

function function_680b224b3f0d6884(params) {
  if(params.time_left > 0) {
    var_83ab1a8d0c5b82cf = gettime() + utility::function_4b74c15943231980(params.time_left);

    if(!isDefined(self.var_83ab1a8d0c5b82cf)) {
      self.var_83ab1a8d0c5b82cf = var_83ab1a8d0c5b82cf;
      thread function_2511c7a8aa02456e();
      return;
    }

    self.var_83ab1a8d0c5b82cf = max(self.var_83ab1a8d0c5b82cf, var_83ab1a8d0c5b82cf);
  }
}

function private function_2511c7a8aa02456e() {
  self endon(#"death");

  while(gettime() < self.var_83ab1a8d0c5b82cf) {
    if(!self.var_1136ead1ffb2b240) {
      var_af032e7ac465d49c = 1;
      ai_array = getaiarrayinradius(self.origin, 60);

      foreach(ai in ai_array) {
        if(isDefined(ai.team) && ai.team != self.team) {
          var_af032e7ac465d49c = 0;
          break;
        }
      }

      val::set("smokegrenade", "ignoreme", var_af032e7ac465d49c);
    }

    waitframe();
  }

  val::reset_all("smokegrenade");
  self.var_83ab1a8d0c5b82cf = undefined;
}

function function_473c5aba19ee9ce7(params) {
  if(!isDefined(self.perks["specialty_blindeye"])) {
    self.var_83ab1a8d0c5b82cf = undefined;
  }
}

function function_9ff471f79ecb7a0c(params) {
  level endon(#"game_ended");

  if(!(isDefined(params) && isDefined(params.endtime))) {
    return;
  }

  while(gettime() < params.endtime) {
    if(isDefined(params.position) && isDefined(params.smokeradius)) {
      agent_array = getaiarrayinradius(params.position, params.smokeradius);

      foreach(agent in agent_array) {
        if(isDefined(agent)) {
          agent.var_19d4f81159d7fb95 = gettime();
        }
      }
    }

    wait 1;
  }
}

function function_6e30e6ba565d7fa7() {
  difficulty = region_difficulty_manager::function_e95a73996d4d3229(self.origin);

  if(isDefined(difficulty)) {
    var_e7b67b42155f71ee = level.region_difficulty_manager.var_532918cb2247b170[difficulty];

    if(isDefined(var_e7b67b42155f71ee)) {
      self setclientomnvar("ui_region_difficulty", var_e7b67b42155f71ee);
    }
  }
}

function function_fd5be1e26f733f53() {
  self endon(#"death");
  self endon(#"disconnect");
  flags::gameflagwait("prematch_done");

  if(self.primaryweapons.size > 2 && self hasweapon(level.defaultfist)) {
    self takeweapon(level.defaultfist);
  }
}

function function_be7937d83d0efd2e(delay) {
  self endon(#"disconnect");
  wait delay;
  self setclientomnvar("ui_disable_scoreboard", 0);
}

function on_player_killed(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, killid) {
  self.var_fe6accc35e05dd3d = 1;

  if(game_utility_mp::isteamreviveenabled()) {
    self.var_a2fee6e691fd624c = self.perkpackagedata.super;
    utility::callsharedfunc(#"hash_97265276bf6710bd", #"hash_e93fcf06d557342f");
  }

  self setclientomnvar("ui_disable_scoreboard", 1);
  thread function_be7937d83d0efd2e(0.1);
  level thread function_eaacd66cbcfbe0de();
}

function function_838f150fa7e375ad(params) {
  foreach(player in level.players) {
    if(!squad_utility::function_6a77a8d0f8eb25b5(params.victim, player)) {
      objidpoolmanager::objective_playermask_addshowplayer(params.victim.revive.objidnum, player);
    }
  }
}

function callback_playerconnect() {
  self waittill(#"begin");

  if(!isDefined(level.player)) {
    spawnpoints = getEntArray("mp_global_intermission", #classname);
    self spawn(spawnpoints[0].origin, spawnpoints[0].angles);
    self.maxhealth = 10000000;
    self.health = 10000000;
  }
}

function callback_playerdamage(einflictor, eattacker, idamage, idflags, smeansofdeath, fdistance, objweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, var_2300d396e46c0fe7, var_cdd29ad5d1362c2, var_6e998899533df3cf, willknockdown, additionalparams) {
  if(isDefined(eattacker) && eattacker vehicle::is_vehicle()) {
    if(isarray(eattacker.occupants) && eattacker.occupants.size == 0 && isarray(eattacker.riders) && eattacker.riders.size == 0 && !isDefined(eattacker.driver) && !eattacker.var_19a36b17776e8e85 && eattacker.team != "team_hundred_ninety") {
      return;
    } else if(isDefined(eattacker.veh_speed) && eattacker.veh_speed < 25 && smeansofdeath == "MOD_IMPACT") {
      return;
    }
  }

  if(self.var_a10f7b74f982f0f0 == eattacker) {
    return;
  }

  if(isPlayer(eattacker) && eattacker == self && zombie_perks::has_perk("specialty_phd_flopper")) {
    return;
  }

  if(utility::callsharedfunc(#"hash_7fb2e1e120e72d78", #"hash_6cd786f132518d1e", self, eattacker, idamage, objweapon)) {
    return;
  }

  var_bee88dc45b24de19 = function_8e85a31e9afefe86();

  if(var_bee88dc45b24de19.var_1b75777a39c05888 && eattacker.classname == "trigger_hurt" && smeansofdeath == "MOD_TRIGGER_HURT" && objweapon == nullweapon()) {
    utility::callsharedfunc(#"ob_infil", #"hash_516c884e13c5892d", self, self.origin, 1);
    return;
  }

  if(isai(eattacker) && isDefined(eattacker.var_7f8ab9bb9f4957fc)) {
    idamage = [[eattacker.var_7f8ab9bb9f4957fc]](idamage, eattacker, objweapon);
  }

  foreach(var_1617dd51250abbbc, var_3aba1f804f6938cb in self.var_bd752fd42b2e2193) {
    if(var_3aba1f804f6938cb && isDefined(level.zombie_augments[var_1617dd51250abbbc])) {
      var_db377b69c4a1ac33 = level.zombie_augments[var_1617dd51250abbbc].var_c9c15e179d5eefad ?? 0.1;
      idamage = clampint(int(idamage * (1 - var_db377b69c4a1ac33)), 0, maxint(idamage, 1));
    }
  }

  [[level.var_309f8f867be84cac]](einflictor, eattacker, idamage, idflags, smeansofdeath, fdistance, objweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, var_2300d396e46c0fe7, var_cdd29ad5d1362c2);
}

function function_1c077eb1ecd1777e(params) {
  self.gameskill = mp_gameskill::get_gameskill();
  mp_gameskill::apply_difficulty_settings(1);
  thread function_b57b1842373df764();
  thread function_9d2174ef02e374c5();

  if(!isDefined(self.pers["killsSinceLastAFKCheck"])) {
    namespace_60583ab69efea94::function_9592b6d120cfac02();
  }
}

function on_disconnect(params) {}

function function_302d3d999a2ab368() {
  if(isbot(self)) {
    return "callback";
  }

  if(level.rankedmatch) {
    return "custom1";
  }

  return "class0";
}

function private modeallowmeleevehicledamage(data) {
  return true;
}

function private function_d68ca4b67917fed6(player) {
  if(isDefined(player.pers["lives"])) {
    return player.pers["lives"];
  }

  return 0;
}

function private function_4c3d35d28fd1c731() {
  totalplayers = 0;
  level.teamswithplayers = [];
  var_4db28074a8fd272 = [];

  foreach(team in level.teamnamelist) {
    if(team == "team_two_hundred") {
      continue;
    }

    var_4db28074a8fd272[var_4db28074a8fd272.size] = team;
  }

  foreach(team in var_4db28074a8fd272) {
    teamcount = teams::getteamdata(team, "teamCount");
    totalplayers += teamcount;

    if(teamcount) {
      level.teamswithplayers[level.teamswithplayers.size] = team;
    }
  }

  if(game_utility_mp::matchmakinggame() && !flags::gameflag("prematch_done")) {
    return;
  }

  if(level.teamswithplayers.size == 1 && level.var_622fa5d42976d500) {
    return;
  }

  if(!game_utility_mp::gamehasstarted()) {
    return;
  }

  if(level.ingraceperiod && !isDefined(level.overrideingraceperiod)) {
    return;
  }
}

function private function_f831c835efd0c8f(weaponobj) {
  var_2e08e94c9cb1747c = weapon::getweaponrootname(weaponobj);

  if(isDefined(level.weaponmetadata[var_2e08e94c9cb1747c])) {
    var_e491cc4ce8526125 = level.weaponmetadata[var_2e08e94c9cb1747c].var_6c2dc03affad7ce0;
    var_e9ca9da4b737395 = level.weaponmetadata[var_2e08e94c9cb1747c].var_6ec5e9b28d8ba1f4;

    if(isDefined(var_e491cc4ce8526125) && weaponobj hasattachment(var_e491cc4ce8526125) || isDefined(var_e9ca9da4b737395) && weaponobj hasattachment(var_e9ca9da4b737395)) {
      return weaponobj;
    }

    if(isDefined(var_e491cc4ce8526125) && weaponobj canuseattachment(var_e491cc4ce8526125)) {
      weaponobj = weaponobj withattachment(var_e491cc4ce8526125);
    }
  }

  return weaponobj;
}

function private function_39e352609a3a1c9(v_pos) {
  if(isDefined(level.var_bd706167fc97713c)) {
    var_8de44035c62f2f4f = [[level.var_bd706167fc97713c]](v_pos);

    switch (var_8de44035c62f2f4f) {
      case #"hash_7bb2cd766703d463":
      default:
        var_2b2422344b2c733d = purchasemenu::function_1196b529b4f34317(#"pap_green");

        if(isDefined(var_2b2422344b2c733d)) {
          var_2b2422344b2c733d.var_25ddb1e60e22af9a = "green";
        }

        break;
      case #"hash_af83e47edfa8900a":
        var_2b2422344b2c733d = purchasemenu::function_1196b529b4f34317(#"pap_yellow");

        if(isDefined(var_2b2422344b2c733d)) {
          var_2b2422344b2c733d.var_25ddb1e60e22af9a = "yellow";
        }

        break;
      case #"hash_5343b465e56ec9a4":
        var_2b2422344b2c733d = purchasemenu::function_1196b529b4f34317(#"pap_orange_red");

        if(isDefined(var_2b2422344b2c733d)) {
          var_2b2422344b2c733d.var_25ddb1e60e22af9a = "orange";
        }

        break;
      case #"hash_651f76c0ad6741ec":
        var_2b2422344b2c733d = purchasemenu::function_1196b529b4f34317(#"pap_orange_red");

        if(isDefined(var_2b2422344b2c733d)) {
          var_2b2422344b2c733d.var_25ddb1e60e22af9a = "red";
        }

        break;
    }
  }

  if(!isDefined(var_2b2422344b2c733d)) {
    var_2b2422344b2c733d = purchasemenu::function_1196b529b4f34317(#"pap_orange_red");
  }

  return var_2b2422344b2c733d;
}

function private function_7f3495b83a4c12c4() {
  level endon(#"game_ended");
  wait 10;
  gamelogic_mp::forceend();
}

function function_8ad966643eb205e0(var_2f6522b1ffffd2e5, var_205c30650c4c42de, var_7cde6f7cf60c3fea) {
  if(!isDefined(self) || isDefined(self.disconnecting)) {
    return;
  }

  if(self.var_d58ee66c64228bb0 && isDefined(var_205c30650c4c42de) && !var_205c30650c4c42de) {
    return;
  }

  var_e891cfbfc639970a = self.pers["telemetry"];
  eliminations = var_e891cfbfc639970a.eliminations ?? 0;
  var_ed93caa31822c908 = var_e891cfbfc639970a.var_33ee29ad0a6e1b2d ?? 0;
  var_33b1d3c82b9b98c7 = var_e891cfbfc639970a.var_20493845b7cc4a40 ?? 0;
  var_9f7d77f1709816e7 = var_e891cfbfc639970a.var_5307e3cf16a5bdad ?? 0;
  contractscompleted = var_e891cfbfc639970a.contracts_completed ?? 0;
  var_3cfe155c6e748f0d = var_e891cfbfc639970a.var_88e10d3cc488f214 ?? 0;
  activitiescompleted = var_e891cfbfc639970a.activities_completed ?? 0;
  var_4995e1d5c2707e0f = var_e891cfbfc639970a.var_154ccc7fb4e6d47a ?? 0;
  var_717c463e8aa62ae7 = var_e891cfbfc639970a.var_c2225c1506b504f0 ?? 0;
  var_8113c83c6ba2707 = var_e891cfbfc639970a.var_71230fde1cb2cadd ?? 0;
  var_5075beee48c3498e = (var_2f6522b1ffffd2e5 ? rank::getscoreinfoxp(#"dmz_extraction_bonus") : 0) ?? 0;
  var_bb588d8494abfb33 = var_e891cfbfc639970a.var_4b94a5f78a1af15c ?? 0;
  var_b0d9433380c6fab3 = var_e891cfbfc639970a.var_37f0effd5b074179 ?? 0;
  var_1ce4b4cdb26ab236 = var_e891cfbfc639970a.var_1ce4b4cdb26ab236 ?? 0;

  if(var_7cde6f7cf60c3fea) {
    eliminations += self getplayerdata(level.outbreakdata, "DMZaarValue", 0);
    var_ed93caa31822c908 += self getplayerdata(level.outbreakdata, "DMZaarValue", 1);
    var_33b1d3c82b9b98c7 += self getplayerdata(level.outbreakdata, "DMZaarValue", 2);
    var_9f7d77f1709816e7 += self getplayerdata(level.outbreakdata, "DMZaarValue", 3);
    contractscompleted += self getplayerdata(level.outbreakdata, "DMZaarValue", 4);
    var_3cfe155c6e748f0d += self getplayerdata(level.outbreakdata, "DMZaarValue", 5);
    activitiescompleted += self getplayerdata(level.outbreakdata, "DMZaarValue", 6);
    var_4995e1d5c2707e0f += self getplayerdata(level.outbreakdata, "DMZaarValue", 7);
    var_717c463e8aa62ae7 += self getplayerdata(level.outbreakdata, "DMZaarValue", 8);
    var_8113c83c6ba2707 += self getplayerdata(level.outbreakdata, "DMZaarValue", 9);
    var_5075beee48c3498e += self getplayerdata(level.outbreakdata, "DMZaarValue", 10);
    var_bb588d8494abfb33 += self getplayerdata(level.outbreakdata, "DMZaarValue", 11);
    var_b0d9433380c6fab3 += self getplayerdata(level.outbreakdata, "DMZaarValue", 12);
    var_1ce4b4cdb26ab236 += self getplayerdata(level.outbreakdata, "DMZaarValue", 13);
  }

  var_eaa1e4853aa390e9 = 0;
  var_e045a890094e3bfc = 0;
  var_fbd4b2fd37c7ce47 = 0;

  if(!var_2f6522b1ffffd2e5) {
    var_de385a6178156735 = getdvarint(@ "hash_308563c9c75af8a3", level.var_858d230de58cc743.var_de385a6178156735 ?? 0);
    var_eaa1e4853aa390e9 = clampint(var_de385a6178156735, 0, self.powertier - 1);

    foreach(skillref, skilllevel in self.var_dca458d5323eaa16) {
      skillcategory = level.var_5ff959d4abc65644[skillref][skilllevel].skillcategory;

      if(skillcategory == #"end_game") {
        var_e045a890094e3bfc += skilllevel + 1;
        continue;
      }

      if(skillcategory == #"nightmare") {
        var_fbd4b2fd37c7ce47 += skilllevel + 1;
      }
    }
  }

  var_f95284e22aab40c7 = 0;
  squadmembers = squad_utility::getsquadmembers(undefined, 0);

  foreach(player in squadmembers) {
    if(!player.var_6c2982c1a050d76a && player function_f8c8e746921a184f()) {
      var_f95284e22aab40c7 = 1;
      break;
    }
  }

  foreach(player in squadmembers) {
    player setclientomnvar("ui_ob_squad_has_rescue_tokens", var_f95284e22aab40c7);
  }

  self setplayerdata(level.outbreakdata, "DMZaarValue", 0, eliminations);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 1, var_ed93caa31822c908);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 2, var_33b1d3c82b9b98c7);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 3, var_9f7d77f1709816e7);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 4, contractscompleted);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 5, var_3cfe155c6e748f0d);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 6, activitiescompleted);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 7, var_4995e1d5c2707e0f);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 8, var_717c463e8aa62ae7);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 9, var_8113c83c6ba2707);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 10, var_5075beee48c3498e);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 11, var_bb588d8494abfb33);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 12, var_b0d9433380c6fab3);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 13, var_1ce4b4cdb26ab236);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 14, var_eaa1e4853aa390e9);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 15, var_e045a890094e3bfc);
  self setplayerdata(level.outbreakdata, "DMZaarValue", 16, var_fbd4b2fd37c7ce47);
  self.var_d58ee66c64228bb0 = 1;
}

function function_daeaf0f2a453b0fb() {
  player = self;
  player endon(#"disconnect");

  if(!isDefined(player) || player.var_b7437a2d0279e0ac || player.var_5cd415442d3a3551) {
    return;
  }

  player.var_b7437a2d0279e0ac = 1;

  if(isDefined(level.var_bb86f77304f193c4.var_3ae91db174863832)) {
    overlord::playevent(level.var_bb86f77304f193c4.var_3ae91db174863832, [player], undefined, 1);
  }

  stopspectateplayer(player getentitynumber(), 1, 0);
  player function_8ad966643eb205e0(0);
  level thread game_utility::fadetoblackforplayer(player, 1, 0.25);
  wait 0.25;

  if(getdvarint(@ "hash_9dac79d9771de8aa", 0)) {
    spawnoptions = common_item::function_b5f9898fe07a29f9(player);
    spawnoptions.isdeathevent = 1;
    player common_inventory::function_71114c5adfb01f7b(spawnoptions);

    if(getdvarint(@ "hash_f54d1567cf2a90b6", 1) && isDefined(level.var_c29d903007598945.ammopouchitem)) {
      itembundlename = hashcat(%"itemspawnentry:", level.var_c29d903007598945.ammopouchitem);
      common_item::function_61c2c0251e742ffd(itembundlename, undefined, common_item::function_b5f9898fe07a29f9(player));
    }
  }

  if(isalive(player) && player.sessionstate == "playing") {
    player playerlogic::removefromalivecount(1);
    teams::validatealivecount("disconnect", player.team, player);
  }

  if(namespace_8847b452ba111ea8::isenabled() && !player.inventoryfinalized) {
    var_818d5a253f7c8ed8 = getdvarint(@ "hash_308563c9c75af8a3", level.var_858d230de58cc743.var_de385a6178156735 ?? 0);
    self setclientomnvar("ui_ob_power_tier", maxint(0, namespace_cfae64f3a0392b9e::function_6d4cdb24ee2c66c0() - var_818d5a253f7c8ed8));
    waitframe();
    var_66ebe1680dda711e = getdvarint(@ "hash_3dfc0391c5bca8fb", -1);

    if(var_66ebe1680dda711e > 0 && player function_28ce5f44a5393018() >= var_66ebe1680dda711e) {
      behavior = getdvarint(@ "hash_21622ef31c2d15b4", 1);
      logstring("[OB_PERSIST] Finalized player " + (player.name ?? "") + " with behavior " + behavior + " due to squad wiping while inactive.");
    } else if(player function_f8c8e746921a184f()) {
      behavior = getdvarint(@ "hash_b2d79cf2a7eccb03", 3);
      logstring("[OB_PERSIST] Finalized player " + (player.name ?? "") + " with behavior " + behavior + " due to squad wiping with rescue tokens.");
    } else {
      behavior = getdvarint(@ "hash_fefa40bd10088534", 0);
      logstring("[OB_PERSIST] Finalized player " + (player.name ?? "") + "with behavior " + behavior + " due to squad wiping.");
    }

    namespace_dc6122bf4abd5dcc::function_fb68f5b81171bdb0(player, behavior);
    waitframe();
  }

  function_82226ec4c6925388(player, 0);
  gamelogic_mp::processlobbydataforclient(player);
  scoreboard::processcommonplayerdataforplayer(player);
  namespace_3a2a361a08f89b78::processlobbydata();
  level thread game_utility::fadetoblackforplayer(player, 0, 1);

  if(!player.var_5cd415442d3a3551) {
    player setclientomnvar("ui_dmz_extract_successful", 0);
  }

  player setclientomnvar("ui_br_squad_eliminated_active", 1);
  player setclientomnvar("ui_round_end_title", game["round_end"]["defeat"]);
  player setclientomnvar("ui_round_end_reason", game["end_reason"]["objective_failed"]);

  if(isDefined(player.matchbonus)) {
    player setclientomnvar("ui_round_end_match_bonus", player.matchbonus, 1);
  }

  player setclientdvar(@ "ui_opensummary", 1);
  player setclientomnvar("ui_play_again_disabled", 1);
  wait 5.5;
  level thread game_utility::fadetoblackforplayer(player, 1, 0.5);
  wait 0.5;
  level thread game_utility::fadetoblackforplayer(player, 0, 0.5);
}

function onplayerconnect(player) {
  assert(isPlayer(player), "<dev string:x48c>");
  var_bee88dc45b24de19 = function_8e85a31e9afefe86();

  if(var_bee88dc45b24de19.var_bc533c47307aeca8) {
    thread function_1c6fa94687dab0f7(player);
  }

  if(!team_assimilation::function_8fe74e094005f15d() || player function_d0c44a7c029750fc()) {
    player team_assimilation::function_aa6d43748d8cc8f4(player, "ob_permanent");
  }
}

function onplayerdisconnect(player) {
  if(level.laststand && !player.var_b7437a2d0279e0ac && !player.var_5cd415442d3a3551) {
    player thread ob_laststand::function_564f86a40e69f8d(0);
  } else {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"seasonalevents"][#"hash_8952a213e730d2de"];

    if(var_32dbca3143d9c4a5 && player[[var_32dbca3143d9c4a5]]()) {
      gamelogic_mp::function_a7f2ba55c82bfa95(player);
    }

    level thread function_648c6072830219c1();
  }

  level thread function_eaacd66cbcfbe0de();
  level thread function_cdcc7221533919f6(player);
}

function private function_648c6072830219c1() {
  level endon(#"game_ended");
  level endon(#"hash_22205a1008b99266");
  function_eaacbfdec82539d0({
    #var_87ba0edac8114658: &function_e54528d68de00641, #var_f60f0122ff7dcb19: 1
  });
}

function private function_e54528d68de00641() {
  return level.players.size == 0;
}

function function_36bd9bf34f291abb() {
  var_958151dbd0f282ec = 0;

  foreach(player in level.players) {
    if(ob_laststand::function_5461d55290ca1ab6(player)) {
      var_958151dbd0f282ec = 1;
      break;
    }
  }

  return var_958151dbd0f282ec;
}

function private function_cdcc7221533919f6(player) {
  playingcount = 0;
  squad = teams::function_72b89edf6b47c40a(player);

  if(isarray(squad.players)) {
    foreach(squadplayer in squad.players) {
      if(player == squadplayer) {
        continue;
      }

      if(squadplayer.sessionstate == "playing") {
        playingcount++;
      }
    }

    if(playingcount == 0) {
      var_bc6076a466686652 = function_36bd9bf34f291abb();
      [[level.onsquadeliminated]](squad.players, var_bc6076a466686652);
    }
  }
}

function function_8fde74820e858c23(player) {
  level endon(#"hash_22205a1008b99266");

  if(!isDefined(player) || player.var_5cd415442d3a3551) {
    return;
  }

  player thread function_daeaf0f2a453b0fb();
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"seasonalevents"][#"hash_8952a213e730d2de"];

  if(var_32dbca3143d9c4a5 && player[[var_32dbca3143d9c4a5]]()) {
    gamelogic_mp::function_a7f2ba55c82bfa95(player);
  }

  if(isalive(player) && player.sessionstate == "playing") {
    player kill();
  }

  player.var_81c3ae54e6c166c2 = 1;
  squadmembers = player squad_utility::getsquadmembers();

  foreach(member in squadmembers) {
    if(!member.var_81c3ae54e6c166c2) {
      return;
    }
  }

  level thread function_eaacd66cbcfbe0de();
  thread function_6cf6821e09e7f397(player.team, player);
}

function function_6cf6821e09e7f397(team, player) {
  var_958151dbd0f282ec = function_36bd9bf34f291abb();

  if(!var_958151dbd0f282ec && !level.gameended) {
    time_to_wait = isDefined(level.var_a67a07be9f1df1cc) ? 0 : undefined;
    function_eaacbfdec82539d0({
      #time_to_wait: time_to_wait, #var_f60f0122ff7dcb19: 1
    });
  }
}

function onsquadeliminated(var_8e5fb11bbcaa20c5, var_958151dbd0f282ec) {
  foreach(player in var_8e5fb11bbcaa20c5) {
    if(!isPlayer(player) || player.var_5cd415442d3a3551) {
      continue;
    }

    if(player.sessionstate == "playing") {
      player telemetry_coop::player_death_event("was_killed");
    }

    player telemetry_coop::player_death_event("was_wiped");
  }

  squad = teams::function_72b89edf6b47c40a(var_8e5fb11bbcaa20c5[0]);

  if(squad.var_ce3d9b0b597c0927.var_24ecc90a66d9fd2a) {
    return;
  }

  switch (level.var_bb86f77304f193c4.var_6708d7a570f5945b ?? "MissionFail") {
    case #"hash_32f2f53dea36515":
      function_5885cf9cd9cd365f(var_8e5fb11bbcaa20c5, var_958151dbd0f282ec);
      break;
    case #"hash_b48db283fdbd24c1":
    default:
      function_745e9922e3232e53(var_8e5fb11bbcaa20c5, var_958151dbd0f282ec);
      break;
  }
}

function function_745e9922e3232e53(var_8e5fb11bbcaa20c5, var_958151dbd0f282ec) {
  level endon(#"hash_22205a1008b99266");

  if(!isDefined(level.var_a67a07be9f1df1cc) && var_958151dbd0f282ec) {
    foreach(player in var_8e5fb11bbcaa20c5) {
      var_2db61d99668e52ca = utility::callsharedfunc(#"hash_97265276bf6710bd", #"hash_348c1ada8ab9898f", player);

      if(var_2db61d99668e52ca) {
        return;
      }
    }
  }

  level callback::callback(#"hash_513cfdee5f84f52d", {
    #var_8e5fb11bbcaa20c5: var_8e5fb11bbcaa20c5
  });

  foreach(player in var_8e5fb11bbcaa20c5) {
    if(isDefined(player) && !player.var_5cd415442d3a3551 && !player.var_b7437a2d0279e0ac) {
      var_32dbca3143d9c4a5 = level.sharedfuncs[#"seasonalevents"][#"hash_8952a213e730d2de"];

      if(var_32dbca3143d9c4a5 && player[[var_32dbca3143d9c4a5]]()) {
        gamelogic_mp::function_a7f2ba55c82bfa95(player);
      }

      player thread function_daeaf0f2a453b0fb();

      if(isalive(player) && player.sessionstate == "playing") {
        player kill();
      }
    }
  }

  level thread function_eaacd66cbcfbe0de();

  if(level.gameended) {
    return;
  }

  if(isDefined(level.var_a67a07be9f1df1cc)) {
    if(nightmare()) {
      function_eaacbfdec82539d0({
        #var_4cb92f643611004: 1
      });
    } else {
      function_eaacbfdec82539d0({
        #time_to_wait: 0
      });
    }

    return;
  }

  if(!var_958151dbd0f282ec) {
    function_eaacbfdec82539d0({
      #var_f60f0122ff7dcb19: 1, #var_4cb92f643611004: 1
    });
  }
}

function function_5885cf9cd9cd365f(var_8e5fb11bbcaa20c5, var_958151dbd0f282ec) {
  level endon(#"game_ended");
  playingcount = 0;
  squad = teams::function_72b89edf6b47c40a(var_8e5fb11bbcaa20c5[0]);
  assert(isDefined(squad.players));

  foreach(player in var_8e5fb11bbcaa20c5) {
    if(namespace_d09a185ed4e90d62::function_cf564904f7af50b3(player)) {
      logstring("==OB ON SQUAD ELIMINATED CEHCKPOINT RESPAWN Squad wiped while player still loading. Player[" + player.name + "] Team[" + player.team + "] Squad[" + player.sessionsquadid + "]");
    }
  }

  var_b91e72be8e4d31f6 = squad.var_b91e72be8e4d31f6 ?? [];
  level callback::callback(#"hash_3c10b892d5a6a8cd", {
    #var_8e5fb11bbcaa20c5: var_8e5fb11bbcaa20c5, #var_b91e72be8e4d31f6: var_b91e72be8e4d31f6, #squad: squad
  });
  spawnpoints = [];

  foreach(index, player in squad.players) {
    if(namespace_d09a185ed4e90d62::function_cf564904f7af50b3(player)) {
      continue;
    }

    var_b0cf1b4901d4b5fb = int(clamp(index, 0, max(0, var_b91e72be8e4d31f6.size - 1)));
    spawnpoints[index] = var_b91e72be8e4d31f6[var_b0cf1b4901d4b5fb];
    player coop::function_eb6e09941acb48e9();
    origin = isstruct(spawnpoints[index]) ? spawnpoints[index].origin : spawnpoints[index];

    if(!isDefined(origin)) {
      origin = namespace_d09a185ed4e90d62::function_dffa38b3d22956d6(player);
    }

    if(isDefined(origin)) {
      player utility::player_prestream_camera(origin, 3);
    }

    if(player.sessionstate == "playing") {
      playingcount++;
    }
  }

  squad.respawning = 1;

  if(playingcount > 0) {
    wait 1;
  }

  foreach(index, player in squad.players) {
    if(!isPlayer(player)) {
      continue;
    }

    if(namespace_d09a185ed4e90d62::function_cf564904f7af50b3(player)) {
      continue;
    }

    player thread coop::player_fade_with_shader(1, playingcount > 0 ? 0.5 : 0);
    player val::set("checkpoint_respawn", "freezecontrols", 1);
    player val::set("checkpoint_respawn", "ignoreme", 1);
    player val::set("checkpoint_respawn", "damage", 0);
    player val::set("checkpoint_respawn_hud", "show_hud", 0);
    player val::set("checkpoint_respawn_hud", "show_crosshair", 0);
  }

  if(playingcount > 0) {
    wait 0.75;
  }

  foreach(index, player in squad.players) {
    if(isalive(player) && player.sessionstate == "playing") {
      player kill();
    }
  }

  var_92f2efd409eac087 = squad[[level.var_2a486bda36a2b6e1]]({
    #spawnpoints: spawnpoints
  });
  level callback::callback(#"hash_30551a2bbdd04e2c", {
    #var_92f2efd409eac087: var_92f2efd409eac087, #squad: squad
  });
  utility::players_stream_wait(squad.players, 6.25);
  squad.respawning = undefined;

  foreach(index, player in squad.players) {
    if(!isPlayer(player)) {
      continue;
    }

    if(namespace_d09a185ed4e90d62::function_cf564904f7af50b3(player)) {
      continue;
    }

    player val::reset_all("checkpoint_respawn");
    player utility::delaythread(0.4, &val::reset_all, "checkpoint_respawn_hud");
    player thread coop::player_fade_with_shader(0, 0.5);
  }
}

function private function_eaacbfdec82539d0(params) {
  if(level.gameended) {
    return;
  }

  if(!isDefined(params)) {
    params = {};
  }

  var_4cb92f643611004 = params.var_4cb92f643611004 ?? 0;
  var_f60f0122ff7dcb19 = params.var_f60f0122ff7dcb19 ?? 0;
  time_to_wait = params.time_to_wait ?? level.var_66836fa3819d74f5 ?? 35;
  reason = params.reason ?? "mp_faction_eliminated";

  if(var_4cb92f643611004) {
    level.gameended = 1;
  }

  if(var_f60f0122ff7dcb19) {
    namespace_3a2a361a08f89b78::function_e7342b2976589225();
  }

  wait time_to_wait;

  if(var_4cb92f643611004) {
    level.gameended = 0;
  } else if(level.gameended) {
    return;
  }

  if(isDefined(params.var_87ba0edac8114658) && ![[params.var_87ba0edac8114658]]()) {
    return;
  }

  save::clear_all();
  level thread gamelogic_mp::endgame("none", game["end_reason"][reason]);
}

function squad_revive(options) {
  squad = self;
  assert(isDefined(squad.players));
  squad.reviving = 1;
  var_92f2efd409eac087 = [];
  var_e95cd7cdbf426ac0 = 0;
  var_2f690832ca1f3dc5 = arraycopy(squad.players);

  foreach(index, player in squad.players) {
    if(!isPlayer(player)) {
      continue;
    }

    player.var_f7b891d8cdeddf0 = undefined;
    player val::set("squad_revive", "ignoreme", 1);
    player val::set("squad_revive", "damage", 0);

    if(player.sessionstate == "playing" && player player::isreallyalive() && !player.inlaststand) {
      var_2f690832ca1f3dc5 = arrayremove(var_2f690832ca1f3dc5, player);
      continue;
    }

    if(options.var_9172157ef0919145) {
      player val::set("squad_revive", "freezecontrols", 1);
      player thread coop::player_fade_with_shader(1, 0, options.var_17e6d63e925355f9 ?? "black");
      player.var_f7b891d8cdeddf0 = 1;
    }

    if(player.sessionstate == "playing" && player.inlaststand) {
      player laststand::exit("last_stand_revived", player);
    }

    if(playerlogic::function_f50f2e6bc47756b7(player.team, player)) {
      player playerlogic::removefromalivecount();
    }

    spawnpoint = undefined;
    spawnangles = undefined;

    if(isarray(options.spawnpoints)) {
      spawnpoint = options.spawnpoints[index];
    }

    if(!isDefined(spawnpoint)) {
      spawnstruct = namespace_d09a185ed4e90d62::function_d90cc6bf931664bd(player);
      spawnpoint = spawnstruct.position;
      spawnangles = spawnstruct.angles;
    }

    player thread ob_laststand::function_15ff9d8452ce550(spawnpoint, spawnangles);
    var_92f2efd409eac087[var_92f2efd409eac087.size] = spawnpoint;
    var_e95cd7cdbf426ac0++;
  }

  if(options.var_3f2a8f26b3615c7a && var_e95cd7cdbf426ac0 > 0) {
    var_33e88df24f3ac8f8 = 0;

    while(!var_33e88df24f3ac8f8) {
      var_33e88df24f3ac8f8 = 1;

      foreach(index, player in squad.players) {
        if(!isPlayer(player)) {
          continue;
        }

        if(player utility::ent_flag("team_reviving")) {
          var_33e88df24f3ac8f8 = 0;
          break;
        }
      }

      if(!var_33e88df24f3ac8f8) {
        waitframe();
      }
    }

    if(isDefined(var_2f690832ca1f3dc5[0]) && options.var_fb469857fbd728c0) {
      squad utility::players_stream_wait(var_2f690832ca1f3dc5);
    }
  }

  foreach(index, player in squad.players) {
    if(!isPlayer(player)) {
      continue;
    }

    var_9ad4b18d8bce6f93 = !(player.sessionstate == "playing" && player player::isreallyalive() && !player.inlaststand);

    if(var_9ad4b18d8bce6f93) {
      player playsoundtoplayer("evt_ob_player_respawn_2d", player);
    }

    if(options.var_fb469857fbd728c0 && player.var_f7b891d8cdeddf0) {
      player thread coop::player_fade_with_shader(0, 0.5, options.var_a8b863804bbef751 ?? "black");
      player.var_f7b891d8cdeddf0 = undefined;
    }

    player val::reset_all("squad_revive");
  }

  squad.reviving = undefined;
  return var_92f2efd409eac087;
}

function private function_22f0ef363443df94(team) {
  var_dfc5922657a4904a = teams::getteamdata(team, "alivePlayers");

  if(level.laststand && isDefined(var_dfc5922657a4904a) && var_dfc5922657a4904a.size > 0) {
    var_dfc5922657a4904a[0] thread ob_laststand::function_564f86a40e69f8d(0);
    return;
  }

  if(isDefined(team) && team != "all") {
    thread onsquadeliminated(teams::getteamdata(team, "players"));
    namespace_3a2a361a08f89b78::function_e7342b2976589225();
    gamelogic_mp::default_ondeadevent(team);
  }
}

function private function_5f3f40175e5b2290() {
  level endon(#"game_ended");

  if(game_utility_mp::function_82e3606d184524fe() == 0 || !level.endgameontimelimit || level.gameended) {
    return;
  }

  var_78b9080b72b6a9e9 = level.var_78b9080b72b6a9e9;

  foreach(player in level.players) {
    if(!isDefined(player) || player.var_b7437a2d0279e0ac || player.var_5cd415442d3a3551) {
      continue;
    }

    if(var_78b9080b72b6a9e9) {
      player thread function_49cccaf6bd6d480d();
      continue;
    }

    player thread function_daeaf0f2a453b0fb();

    if(isalive(player) && player.sessionstate == "playing") {
      player kill();
    }
  }

  reason = var_78b9080b72b6a9e9 ? "time_limit_reached" : "mp_faction_eliminated";
  function_eaacbfdec82539d0({
    #reason: reason, #var_f60f0122ff7dcb19: 1, #var_4cb92f643611004: 1
  });
}

function private function_6b73b44ec7fbb517(params) {
  players = params.players;

  foreach(player in players) {
    if(!player) {
      continue;
    }

    player thread function_49cccaf6bd6d480d();
  }
}

function private function_49cccaf6bd6d480d() {
  player = self;
  player endon(#"death_or_disconnect");

  if(!isDefined(player) || player.var_b7437a2d0279e0ac || player.var_5cd415442d3a3551) {
    return;
  }

  player.var_b7437a2d0279e0ac = 1;

  if(!isDefined(player.s_exfil)) {
    player.s_exfil = {};
  }

  player function_8ad966643eb205e0(0);
  level thread game_utility::fadetoblackforplayer(player, 1, 0.25);
  wait 0.25;
  player val::set("exfil", "breath_system", 0);
  player val::set("exfil", "cg_drawcrosshair", 0);
  player val::set("exfil", "crouch", 0);
  player val::set("exfil", "damage", 0);
  player val::set("exfil", "gesture", 0);
  player val::set("exfil", "allow_jump", 0);
  player val::set("exfil", "killstreaks", 0);
  player val::set("exfil", "melee", 0);
  player val::set("exfil", "offhand_weapons", 0);
  player val::set("exfil", "prone", 0);
  player val::set("exfil", "sprint", 0);
  player val::set("exfil", "supers", 0);
  player val::set("exfil", "usability", 0);
  player val::set("exfil", "weapon", 0);
  player val::set("exfil", "allow_movement", 0);
  player val::set("exfil", "fire", 0);
  player val::set("exfil", "weapon_switch", 0);
  player val::set("exfil", "ignoreme", 1);
  player val::set("exfil", "show_weapon_hud", 0);
  player freezecontrols(1);
  player playerhide();
  player cleardamageindicators();

  if(namespace_8847b452ba111ea8::isenabled() && !player.inventoryfinalized) {
    self setclientomnvar("ui_ob_power_tier", namespace_cfae64f3a0392b9e::function_6d4cdb24ee2c66c0() - getdvarint(@ "hash_308563c9c75af8a3", level.var_858d230de58cc743.var_de385a6178156735 ?? 0));
    waitframe();
    var_66ebe1680dda711e = getdvarint(@ "hash_3dfc0391c5bca8fb", -1);

    if(var_66ebe1680dda711e > 0 && player function_28ce5f44a5393018() >= var_66ebe1680dda711e) {
      behavior = getdvarint(@ "hash_9ec878725c4f5b17", 1);
      logstring("[OB_PERSIST] Finalized player " + (player.name ?? "") + "with behavior " + behavior + " due to the time limit while inactive.");
    } else if(player function_f8c8e746921a184f()) {
      behavior = getdvarint(@ "hash_f0f9f8425f552dde", 3);
      logstring("[OB_PERSIST] Finalized player " + (player.name ?? "") + "with behavior " + behavior + " due to the time limit with rescue tokens.");
    } else {
      behavior = getdvarint(@ "hash_7c2feccf51851b39", 0);
      logstring("[OB_PERSIST] Finalized player " + (player.name ?? "") + "with behavior " + behavior + " due to the time limit.");
    }

    namespace_dc6122bf4abd5dcc::function_fb68f5b81171bdb0(player, behavior);
    waitframe();
  }

  if(isalive(player) && player.sessionstate == "playing") {
    player playerlogic::removefromalivecount(1);
    teams::validatealivecount("disconnect", player.team, player);
  }

  function_82226ec4c6925388(player, 0);
  gamelogic_mp::processlobbydataforclient(player);
  scoreboard::processcommonplayerdataforplayer(player);
  namespace_3a2a361a08f89b78::processlobbydata();
  level thread game_utility::fadetoblackforplayer(player, 0, 1);
  player setclientomnvar("ui_dmz_extract_successful", level.var_bb86f77304f193c4.var_7ea75d85ef4e3004);
  player setclientomnvar("ui_br_squad_eliminated_active", 1);
  player setclientomnvar("ui_round_end_title", game["round_end"][level.var_bb86f77304f193c4.var_7ea75d85ef4e3004 ? "victory" : "defeat"]);
  player setclientomnvar("ui_round_end_reason", game["end_reason"]["time_limit_reached"]);

  if(isDefined(player.matchbonus)) {
    player setclientomnvar("ui_round_end_match_bonus", player.matchbonus, 1);
  }

  player setclientdvar(@ "ui_opensummary", 1);
  groundposition = getgroundposition(player.origin, 5);

  if(isDefined(groundposition) && isDefined(player.angles)) {
    player playerlogic::spawnintermission({
      #angles: player.angles, #origin: groundposition + (0, 0, 100)
    }, undefined, 0);
  } else if(isDefined(player.origin) && isDefined(player.angles)) {
    player playerlogic::spawnintermission({
      #angles: player.angles, #origin: player.origin + (0, 0, 100)
    }, undefined, 0);
  } else {
    player playerlogic::spawnintermission(undefined, undefined, 0);
  }

  if(!level.var_bb86f77304f193c4.var_aab22481530ff9ff) {
    wait 5.5;
    level thread game_utility::fadetoblackforplayer(player, 1, 0.5);
    wait 0.5;
    level thread game_utility::fadetoblackforplayer(player, 0, 0.5);
  }
}

function function_9fb6f9710ba1c1cb() {
  return getdvarint(@ "ob_rift_run", 0) || getdvarint(@ "hash_596076b5ab54d511", 0) || getdvarint(@ "hash_c385fef4df4638cb", 0) || getdvarint(@ "hash_3a4e983e54a9ae7e", 0);
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
}

function function_96afd00ee03dbfe1() {
  setdevdvarifuninitialized(@ "hash_2ca79cccbf7ca293", 0);

  while(true) {
    if(getdvarint(@ "hash_2ca79cccbf7ca293", 0) == 1) {
      enemies = getaiarray();

      if(isDefined(enemies) && enemies.size > 0) {
        foreach(enemy in enemies) {
          print3d(enemy.origin + (0, 0, 60), enemy.team);
        }
      }
    }

    waitframe();
  }
}

function function_2b3bf58bf5cb872b() {
  setdevdvarifuninitialized(@ "hash_f228754ff84bd8d", 0);

  while(true) {
    if(getdvarint(@ "hash_f228754ff84bd8d", 0) == 1) {
      enemies = getaiarray();

      if(isDefined(enemies) && enemies.size > 0) {
        foreach(enemy in enemies) {
          print3d(enemy.origin + (0, 0, 60), enemy.agent_type);
        }
      }
    }

    waitframe();
  }
}

function function_da527c0afdad7853() {
  setdevdvarifuninitialized(@ "hash_a7493d6bda4d686b", 0);

  while(true) {
    if(getdvarint(@ "hash_a7493d6bda4d686b", 0) == 1) {
      enemies = getaiarray();

      if(isDefined(enemies) && enemies.size > 0) {
        foreach(enemy in enemies) {
          maxarmor = enemy.maxarmorhealth ?? 0;
          var_e249e05d356c3081 = enemy.var_b4f0389b47375993 ?? 0;
          currentarmor = enemy.armorhealth ?? 0;
          var_ae85996d361b6302 = enemy.helmethealth ?? 0;
          print3d(enemy.origin + (0, 0, 60), "<dev string:x4b2>" + var_ae85996d361b6302 + "<dev string:x4c2>" + var_e249e05d356c3081);
          print3d(enemy.origin + (0, 0, 80), "<dev string:x4c4>" + currentarmor + "<dev string:x4c2>" + maxarmor);
        }
      }
    }

    waitframe();
  }
}

function function_9c1814e69d43f392() {
  setdevdvarifuninitialized(@ "hash_6411df3f4e8d0b8a", 0);

  while(true) {
    if(getdvarint(@ "hash_6411df3f4e8d0b8a", 0) == 1) {
      ai_array = getaiarray();

      if(isDefined(ai_array) && ai_array.size > 0) {
        foreach(enemy in ai_array) {
          maxhealth = enemy.maxhealth ?? 0;
          currenthealth = enemy.health ?? 0;
          print3d(enemy.origin + (0, 0, 60), "<dev string:x4d3>" + currenthealth + "<dev string:x4c2>" + maxhealth);
        }
      }
    }

    waitframe();
  }
}

function function_9ac37da225e0a1b8(params) {
  ammomod = params[0];

  foreach(player in level.players) {
    currentweapon = player getcurrentweapon();
    player ammo_mod::add_ammo_mod_to_weapon(currentweapon, ammomod);
  }
}

function function_f9cd8503680985ca() {
  foreach(player in level.players) {
    player armor::function_164c824617d7e8d7(1);
  }
}

function function_7a329848ee400209() {
  foreach(player in level.players) {
    player armor::setarmorhealth(self.maxarmorhealth);
  }
}

function function_77ca5956bfce0c3a(params) {
  var_58c716ea2bcfef26 = params[0];
  give_weapon = params[1];
  weapon_rarity = params[2];
  ammo_mods = ["<dev string:x4e3>", "<dev string:x4ec>", "<dev string:x4f5>", "<dev string:x501>", "<dev string:x50c>"];
  perks = ["<dev string:x519>", "<dev string:x52d>", "<dev string:x543>", "<dev string:x556>", "<dev string:x56a>", "<dev string:x582>", "<dev string:x59d>", "<dev string:x5b0>"];
  supers = ["<dev string:x5c4>", "<dev string:x5d8>", "<dev string:x5eb>", "<dev string:x5fd>", "<dev string:x60f>", "<dev string:x624>"];
  var_8f24b34b8b14a6ed = "<dev string:x636>";
  var_ca71893b4666a6d7 = "<dev string:x647>";
  var_a726e366f519513c = [];
  var_a726e366f519513c["<dev string:x664>"] = [];
  var_a726e366f519513c["<dev string:x664>"]["<dev string:x667>"] = "<dev string:x66c>";
  var_a726e366f519513c["<dev string:x664>"]["<dev string:x68b>"] = "<dev string:x691>";
  var_a726e366f519513c["<dev string:x664>"]["<dev string:x6b6>"] = "<dev string:x6bb>";
  var_a726e366f519513c["<dev string:x664>"]["<dev string:x6df>"] = "<dev string:x6e6>";
  var_a726e366f519513c["<dev string:x664>"]["<dev string:x70c>"] = "<dev string:x713>";
  var_a726e366f519513c["<dev string:x739>"] = [];
  var_a726e366f519513c["<dev string:x739>"]["<dev string:x667>"] = "<dev string:x741>";
  var_a726e366f519513c["<dev string:x739>"]["<dev string:x68b>"] = "<dev string:x762>";
  var_a726e366f519513c["<dev string:x739>"]["<dev string:x6b6>"] = "<dev string:x789>";
  var_a726e366f519513c["<dev string:x739>"]["<dev string:x6df>"] = "<dev string:x7af>";
  var_a726e366f519513c["<dev string:x739>"]["<dev string:x70c>"] = "<dev string:x7d7>";
  var_86f6be54bad92b97 = 0;

  switch (var_58c716ea2bcfef26) {
    case #"hash_bd22c9933c8ead48":
      var_86f6be54bad92b97 = 1;
      break;
    case #"hash_f484b092d351500e":
      var_86f6be54bad92b97 = 2;
      break;
    case #"hash_b76c1b30b726b92c":
      var_86f6be54bad92b97 = 3;
      break;
    case #"hash_40f74392d7695be8":
      var_86f6be54bad92b97 = 3;
      break;
    default:
      var_86f6be54bad92b97 = 0;
      break;
  }

  foreach(player in level.players) {
    zombie_perks::function_37e0f84be7459e57([player.name]);
    waitframe();

    if(var_58c716ea2bcfef26 != "<dev string:x83a>") {
      player armor::setarmorhealth(self.maxarmorhealth);
      waitframe();
      player armor::function_164c824617d7e8d7(1);
      waitframe();
      var_e1897080aa3a4026 = randomint(supers.size);
      player perkpackage::perkpackage_givedebug(supers[var_e1897080aa3a4026]);
      waitframe();
      player currency::add_currency_amount(#"essence", 10000);
      waitframe();
    }

    if(give_weapon == "<dev string:x849>") {
      weapon_name = var_a726e366f519513c["<dev string:x664>"]["<dev string:x667>"];

      if(isDefined(weapon_rarity)) {
        weapon_name = var_a726e366f519513c["<dev string:x664>"][weapon_rarity];
      }

      fakeitem = spawnStruct();
      max_stock_ammo = 180;
      var_827e6c420604dd2 = weapon_name;
      item_bundle = getscriptbundle("<dev string:x854>" + var_827e6c420604dd2);
      fakeitem.count = common_item::function_598dd39282efb544(max_stock_ammo);
      player common_item::function_3f39e7be347cf7e1(item_bundle, fakeitem);
      wait 2;
      currentweapon = player getcurrentweapon();
      player pack_a_punch::pap_weapon(currentweapon, int(max(var_86f6be54bad92b97 - 1, 0)));

      if(var_86f6be54bad92b97 > 0) {
        waitframe();
        var_98b91990c0e83cd4 = randomint(ammo_mods.size);
        player ammo_mod::add_ammo_mod_to_weapon(currentweapon, ammo_mods[var_98b91990c0e83cd4]);
        waitframe();
      }

      wait 1.5;
      player inventory_utility::_switchtoweaponimmediate(player.primaryweapons[0]);
      wait 1.5;
      weapon_name = var_a726e366f519513c["<dev string:x739>"]["<dev string:x667>"];

      if(isDefined(weapon_rarity)) {
        weapon_name = var_a726e366f519513c["<dev string:x739>"][weapon_rarity];
      }

      fakeitem = spawnStruct();
      max_stock_ammo = 180;
      var_827e6c420604dd2 = weapon_name;
      item_bundle = getscriptbundle("<dev string:x854>" + var_827e6c420604dd2);
      fakeitem.count = common_item::function_598dd39282efb544(max_stock_ammo);
      player common_item::function_3f39e7be347cf7e1(item_bundle, fakeitem);
      wait 2;
      currentweapon = player getcurrentweapon();
      player pack_a_punch::pap_weapon(currentweapon, int(max(var_86f6be54bad92b97 - 1, 0)));
      wait 1.5;

      if(var_86f6be54bad92b97 > 0) {
        waitframe();
        var_98b91990c0e83cd4 = randomint(ammo_mods.size);
        player ammo_mod::add_ammo_mod_to_weapon(currentweapon, ammo_mods[var_98b91990c0e83cd4]);
        waitframe();
      }
    }

    wait 0.5;

    switch (var_58c716ea2bcfef26) {
      case #"hash_bd22c9933c8ead48":
        player zombie_perks::give_perk(perks[0], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[1], 0);
        break;
      case #"hash_f484b092d351500e":
        player zombie_perks::give_perk(perks[0], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[1], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[2], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[3], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[4], 0);
        waitframe();
        break;
      case #"hash_b76c1b30b726b92c":
        player zombie_perks::give_perk(perks[0], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[1], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[2], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[3], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[4], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[5], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[6], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[7], 0);
        break;
      case #"hash_40f74392d7695be8":
        if(give_weapon == "<dev string:x849>") {
          fakeitem = spawnStruct();
          max_stock_ammo = weaponmaxammo(var_8f24b34b8b14a6ed);
          item_bundle = getscriptbundle("<dev string:x854>" + var_ca71893b4666a6d7);
          fakeitem.count = common_item::function_598dd39282efb544(max_stock_ammo);
          player common_item::function_3f39e7be347cf7e1(item_bundle, fakeitem);
          wait 0.25;
          currentweapon = player getcurrentweapon();
          player pack_a_punch::pap_weapon(currentweapon, int(max(var_86f6be54bad92b97 - 1, 0)));

          if(var_86f6be54bad92b97 > 0) {
            waitframe();
            var_98b91990c0e83cd4 = randomint(ammo_mods.size);
            player ammo_mod::add_ammo_mod_to_weapon(currentweapon, ammo_mods[var_98b91990c0e83cd4]);
            waitframe();
          }

          wait 0.25;
          weapon_name = var_a726e366f519513c["<dev string:x664>"]["<dev string:x667>"];

          if(isDefined(weapon_rarity)) {
            weapon_name = var_a726e366f519513c["<dev string:x664>"][weapon_rarity];
          }

          fakeitem = spawnStruct();
          max_stock_ammo = 180;
          var_827e6c420604dd2 = weapon_name;
          item_bundle = getscriptbundle("<dev string:x854>" + var_827e6c420604dd2);
          fakeitem.count = common_item::function_598dd39282efb544(max_stock_ammo);
          player common_item::function_3f39e7be347cf7e1(item_bundle, fakeitem);
          wait 0.25;
          currentweapon = player getcurrentweapon();
          player pack_a_punch::pap_weapon(currentweapon, int(max(var_86f6be54bad92b97 - 1, 0)));

          if(var_86f6be54bad92b97 > 0) {
            waitframe();
            var_98b91990c0e83cd4 = randomint(ammo_mods.size);
            player ammo_mod::add_ammo_mod_to_weapon(currentweapon, ammo_mods[var_98b91990c0e83cd4]);
            waitframe();
          }
        }

        wait 0.5;
        player zombie_perks::give_perk(perks[0], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[1], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[2], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[3], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[4], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[5], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[6], 0);
        wait 0.25;
        player zombie_perks::give_perk(perks[7], 0);
        break;
      default:
        if(give_weapon == "<dev string:x849>") {
          fakeitem = spawnStruct();
          max_stock_ammo = 180;
          var_827e6c420604dd2 = "<dev string:x864>";
          item_bundle = getscriptbundle("<dev string:x854>" + var_827e6c420604dd2);
          fakeitem.count = common_item::function_598dd39282efb544(max_stock_ammo);
          player common_item::function_3f39e7be347cf7e1(item_bundle, fakeitem);
        }

        waitframe();
        break;
    }
  }
}

function function_c535ee5b3876f7d5(params) {
  value = params[0];

  foreach(player in level.players) {
    player thread function_d5b20260a2b86286(value);
  }
}

function function_d5b20260a2b86286(value) {
  self notify(#"hash_368269951d475425");
  self endon(#"hash_368269951d475425");
  self endon(#"disconnect");
  self endon(#"hash_6bab4ba2a10f5c08");
  level thread game_utility::fadetoblackforplayer(self, 1, 0.25);
  wait 0.25;
  level thread game_utility::fadetoblackforplayer(self, 0, 1);
  utility::hidehudenable();
  function_8ad966643eb205e0(value == "<dev string:x881>", 1);
  self setclientomnvar("<dev string:x889>", value == "<dev string:x881>");
  self setclientomnvar("<dev string:x8a3>", 1);
  self setclientomnvar("<dev string:x8c1>", game["<dev string:x8d4>"][value == "<dev string:x881>" ? "<dev string:x8de>" : "<dev string:x8e6>"]);

  if(value == "<dev string:x8ed>") {
    self setclientomnvar("<dev string:x8f5>", game["<dev string:x909>"]["<dev string:x914>"]);
  }

  self setclientomnvar("<dev string:x927>", 1);

  if(!level.var_bb86f77304f193c4.var_aab22481530ff9ff) {
    wait 5.5;
    level thread game_utility::fadetoblackforplayer(self, 1, 0.5);
    wait 0.5;
    level thread game_utility::fadetoblackforplayer(self, 0, 0.5);
  }
}

function function_a2290f08583db867() {
  foreach(player in level.players) {
    player notify(#"hash_6bab4ba2a10f5c08");
    player utility::hidehuddisable();
    player setclientomnvar("<dev string:x889>", 0);
    player setclientomnvar("<dev string:x8a3>", 0);
  }
}

function function_be7b57a610270cff() {
  foreach(player in level.players) {
    if(!isDefined(player.pers["<dev string:x93e>"])) {
      player.pers["<dev string:x93e>"] = {};
    }

    var_e891cfbfc639970a = player.pers["<dev string:x93e>"];
    var_e891cfbfc639970a.eliminations = 2341;
    var_e891cfbfc639970a.var_33ee29ad0a6e1b2d = var_e891cfbfc639970a.eliminations * rank::getscoreinfoxp(#"elimination_kill_normal");
    var_e891cfbfc639970a.var_20493845b7cc4a40 = 41;
    var_e891cfbfc639970a.var_5307e3cf16a5bdad = var_e891cfbfc639970a.var_20493845b7cc4a40 * rank::getscoreinfoxp(#"elimination_kill_elite");
    var_e891cfbfc639970a.contracts_completed = 19;
    var_e891cfbfc639970a.var_88e10d3cc488f214 = var_e891cfbfc639970a.contracts_completed * rank::getscoreinfoxp(#"hash_b0db9fe6943b84a7");
    var_e891cfbfc639970a.activities_completed = 27;
    var_e891cfbfc639970a.var_154ccc7fb4e6d47a = var_e891cfbfc639970a.activities_completed * rank::getscoreinfoxp(#"hash_901dd58f4f5fbef6");
    var_e891cfbfc639970a.var_c2225c1506b504f0 = 1;
    var_e891cfbfc639970a.var_71230fde1cb2cadd = 1000;
    var_e891cfbfc639970a.var_4b94a5f78a1af15c = 92;
    var_e891cfbfc639970a.var_37f0effd5b074179 = var_e891cfbfc639970a.var_4b94a5f78a1af15c;
    var_e891cfbfc639970a.var_1ce4b4cdb26ab236 = 18395;
  }
}

function function_f453e1a575874d6e() {
  level thread function_96afd00ee03dbfe1();
  level thread function_2b3bf58bf5cb872b();
  level thread function_da527c0afdad7853();
  level thread function_9c1814e69d43f392();
  level thread namespace_f3ca0c3e29bc6891::function_c007cc2059c63bd4();
  level thread namespace_e613a6e333a2b64a::function_c5da992f63af4e7a();
  level thread namespace_7d05876ef5beb3c6::function_e85f4fc58f417516();
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x948>");
  devgui::function_cd4e263c1f3018ae("<dev string:x956>", "<dev string:x964>", &function_9ac37da225e0a1b8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x978>", "<dev string:x986>", &function_9ac37da225e0a1b8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x99a>", "<dev string:x9ac>", &function_9ac37da225e0a1b8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x9c3>", "<dev string:x9d4>", &function_9ac37da225e0a1b8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x9ea>", "<dev string:x9fd>", &function_9ac37da225e0a1b8, 0);
  devgui::function_77df7fe7dd273e10();
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:xa15>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa1f>", "<dev string:xa2a>", &function_7a329848ee400209, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa35>", "<dev string:xa46>", &function_f9cd8503680985ca, 0);
  devgui::function_77df7fe7dd273e10();
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:xa57>");
  devgui::function_cd4e263c1f3018ae("<dev string:xa8b>", "<dev string:xa97>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xac1>", "<dev string:xace>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xaf9>", "<dev string:xb05>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xb2f>", "<dev string:xb3d>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xb69>", "<dev string:xb77>", &function_77ca5956bfce0c3a, 0);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:xba3>");
  devgui::function_cd4e263c1f3018ae("<dev string:xbcb>", "<dev string:xbde>", &function_77ca5956bfce0c3a, 0);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:xc01>");
  devgui::function_cd4e263c1f3018ae("<dev string:xa8b>", "<dev string:xc35>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xac1>", "<dev string:xc5e>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xaf9>", "<dev string:xc88>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xb2f>", "<dev string:xcb1>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xb69>", "<dev string:xcdc>", &function_77ca5956bfce0c3a, 0);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:xd07>");
  devgui::function_cd4e263c1f3018ae("<dev string:xbcb>", "<dev string:xd2f>", &function_77ca5956bfce0c3a, 0);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:xd51>");
  devgui::function_cd4e263c1f3018ae("<dev string:xa8b>", "<dev string:xd85>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xac1>", "<dev string:xdae>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xaf9>", "<dev string:xdd8>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xb2f>", "<dev string:xe01>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xb69>", "<dev string:xe2c>", &function_77ca5956bfce0c3a, 0);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:xe57>");
  devgui::function_cd4e263c1f3018ae("<dev string:xbcb>", "<dev string:xe7f>", &function_77ca5956bfce0c3a, 0);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:xea1>");
  devgui::function_cd4e263c1f3018ae("<dev string:xa8b>", "<dev string:xed5>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xac1>", "<dev string:xf00>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xaf9>", "<dev string:xf2c>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xb2f>", "<dev string:xf57>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xb69>", "<dev string:xf84>", &function_77ca5956bfce0c3a, 0);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:xfb1>");
  devgui::function_cd4e263c1f3018ae("<dev string:xbcb>", "<dev string:xfd9>", &function_77ca5956bfce0c3a, 0);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:xffd>");
  devgui::function_cd4e263c1f3018ae("<dev string:x1022>", "<dev string:x102e>", &function_77ca5956bfce0c3a, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xbcb>", "<dev string:x1053>", &function_77ca5956bfce0c3a, 0);
  devgui::function_77df7fe7dd273e10();
  waitframe();

  if(getdvarint(@ "debug_common_item", 0)) {
    devgui::function_9082edeb5db93280("<dev string:x1076>");
    devgui::function_cd4e263c1f3018ae("<dev string:x108d>", "<dev string:x1095>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x10b5>", "<dev string:x10bd>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_77df7fe7dd273e10();
    devgui::function_9082edeb5db93280("<dev string:x10e5>");
    devgui::function_cd4e263c1f3018ae("<dev string:x10f9>", "<dev string:x110c>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1129>", "<dev string:x1146>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x116d>", "<dev string:x1181>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x11b0>", "<dev string:x11c0>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x11ed>", "<dev string:x11fd>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x122a>", "<dev string:x123c>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x126b>", "<dev string:x1286>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x12b2>", "<dev string:x12cb>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x12f2>", "<dev string:x130a>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1330>", "<dev string:x1349>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1374>", "<dev string:x138c>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x13b6>", "<dev string:x13cc>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1407>", "<dev string:x1425>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1468>", "<dev string:x1481>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x14bf>", "<dev string:x14e0>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1526>", "<dev string:x153b>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1575>", "<dev string:x1592>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x15d4>", "<dev string:x15f0>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1631>", "<dev string:x1647>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1677>", "<dev string:x168e>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x16bf>", "<dev string:x16cc>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x16eb>", "<dev string:x16f8>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1717>", "<dev string:x1724>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1743>", "<dev string:x1750>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_77df7fe7dd273e10();
    devgui::function_9082edeb5db93280("<dev string:x176f>");
    devgui::function_cd4e263c1f3018ae("<dev string:x1787>", "<dev string:x178f>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x17bb>", "<dev string:x17ca>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x17f3>", "<dev string:x1800>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1827>", "<dev string:x1831>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1855>", "<dev string:x1863>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x188b>", "<dev string:x189c>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x18c5>", "<dev string:x18d8>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1903>", "<dev string:x1914>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x193d>", "<dev string:x194e>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1977>", "<dev string:x198a>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x19b5>", "<dev string:x19c0>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x19e5>", "<dev string:x19ef>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1a13>", "<dev string:x1a23>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1a4c>", "<dev string:x1a5a>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_77df7fe7dd273e10();
    devgui::function_9082edeb5db93280("<dev string:x1a82>");
    devgui::function_cd4e263c1f3018ae("<dev string:x1a9a>", "<dev string:x1aa2>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1ac5>", "<dev string:x1acd>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1af0>", "<dev string:x1afb>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1b21>", "<dev string:x1b2e>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1b54>", "<dev string:x1b60>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1b87>", "<dev string:x1b92>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1bb7>", "<dev string:x1bd0>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1bfd>", "<dev string:x1c0c>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1c2d>", "<dev string:x1c3d>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1c68>", "<dev string:x1c7e>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1cae>", "<dev string:x1cb8>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1cda>", "<dev string:x1cef>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1d1c>", "<dev string:x1d30>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1d5c>", "<dev string:x1d6b>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1d91>", "<dev string:x1d9e>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1dc6>", "<dev string:x1dd1>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1df7>", "<dev string:x1e00>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1e23>", "<dev string:x1e27>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1e46>", "<dev string:x1e57>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1e79>", "<dev string:x1e84>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1ea9>", "<dev string:x1ebe>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1eed>", "<dev string:x1efa>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1f21>", "<dev string:x1f2f>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1f58>", "<dev string:x1f5f>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1f81>", "<dev string:x1f8b>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1fb0>", "<dev string:x1fb8>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x1fdb>", "<dev string:x1fe2>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x2004>", "<dev string:x2016>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x2035>", "<dev string:x2041>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x2068>", "<dev string:x207c>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x20a6>", "<dev string:x20b2>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x20d9>", "<dev string:x20e4>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x210a>", "<dev string:x2121>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x2140>", "<dev string:x2146>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x2167>", "<dev string:x2172>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x2192>", "<dev string:x219c>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x21c1>", "<dev string:x21ce>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x21f6>", "<dev string:x21fd>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x221f>", "<dev string:x222e>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_77df7fe7dd273e10();
    devgui::function_9082edeb5db93280("<dev string:x2254>");
    var_ede8dc2bd98a820 = getscriptbundle("<dev string:x226e>" + "<dev string:x227d>");

    if(isDefined(var_ede8dc2bd98a820)) {
      foreach(itementry in var_ede8dc2bd98a820.itementries) {
        if(!isDefined(itementry.itemspawnentry)) {
          continue;
        }

        itembundle = getscriptbundle(itementry.itemspawnentry);
        devgui::function_cd4e263c1f3018ae(itembundle.ref, "<dev string:x2295>" + itembundle.ref, &common_item::function_dd0af5e64babbd1e);
      }
    }

    devgui::function_77df7fe7dd273e10();
    devgui::function_9082edeb5db93280("<dev string:x22a1>");
    devgui::function_cd4e263c1f3018ae("<dev string:x22bd>", "<dev string:x22c5>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_cd4e263c1f3018ae("<dev string:x22e9>", "<dev string:x22ed>", &common_item::function_dd0af5e64babbd1e);
    devgui::function_77df7fe7dd273e10();
  }

  if(isarray(level.var_2d9ba93014f6c7ac)) {
    devgui::function_9082edeb5db93280("<dev string:x230e>");

    foreach(var_c16c6e0c5ccc25d7 in level.var_2d9ba93014f6c7ac) {
      var_bc152547c76d56df = var_c16c6e0c5ccc25d7.var_bc152547c76d56df + 5;
      devgui::function_cd4e263c1f3018ae(var_bc152547c76d56df + "<dev string:x2321>", "<dev string:x232a>" + var_bc152547c76d56df, &function_70107e681e982a4a);
    }

    devgui::function_cd4e263c1f3018ae(5 + "<dev string:x2321>", "<dev string:x2343>", &function_70107e681e982a4a);
    devgui::function_77df7fe7dd273e10();
  }

  devgui::function_9082edeb5db93280("<dev string:x235d>");
  devgui::function_cd4e263c1f3018ae("<dev string:x2365>", "<dev string:x2375>", &function_c535ee5b3876f7d5, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x238a>", "<dev string:x239a>", &function_c535ee5b3876f7d5, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x23ac>", "<dev string:x23bc>", &function_c535ee5b3876f7d5, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x23d1>", "<dev string:x23e1>", &function_be7b57a610270cff, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x23f5>", "<dev string:x23ff>", &function_a2290f08583db867, 0);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x2412>");
  devgui::function_cd4e263c1f3018ae("<dev string:x241b>", "<dev string:x242e>", &function_bc848d0b05d602fd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x2449>", "<dev string:x2458>", &function_bc848d0b05d602fd, 0);
  devgui::function_77df7fe7dd273e10();
}

function private function_bc848d0b05d602fd(params) {
  switch (params[0]) {
    case #"hash_685a66df2982bb5":
      InvalidOpCode(0x44, 2);

    case #"hash_96fb661fe80d2c73":
      missiondata = save::function_1c77864e253647fc();
      missiondata.targetnames = level.struct_class_names["<dev string:x2485>"];
      break;
  }
}

function private function_70107e681e982a4a(params) {
  if(level.var_a3c598cb6d49cbcd) {
    var_7ba67953c22aec19 = level.var_a3c598cb6d49cbcd.var_a413cd9733d02b97;
  }

  var_5bb94c1fc1709146 = int(params[0]);
  var_1ea021981c85943a = getdvarint(@ "hash_69864e95509992b0", var_7ba67953c22aec19 ?? 0) * 1000;
  var_5bb94c1fc1709146 += var_1ea021981c85943a / 1000;
  setdevdvar(@ "scr_devchangetimelimit", var_5bb94c1fc1709146);
}

function function_b57b1842373df764() {
  self endon(#"disconnect");

  if(getdvarint(@ "zombie_cheat", 0) < 1 || getdvarint(@ "zombie_cheat", 0) > 3) {
    return;
  }

  waitframe();
  currency::add_currency_amount(#"essence", 100000);

  adddebugcommand("<dev string:x2490>");
}

function function_cec07f622c5c280e(params) {
  foreach(player in level.players) {
    player player::_setsuit(params[0]);
  }

  iprintlnbold("Changing suit to: " + params[0]);
}

function function_45021e00fc76b26b(var_fdcd361c98360bb1, var_3f77d5fa92c1edbb, var_680dd98b10b9cd0b, var_689261288cfc8aba, var_929867162a18a932, var_a98d07f7a054ff29, activitytype, varianttag) {
  utility::flag_init(var_680dd98b10b9cd0b);
  utility::flag_clear(var_680dd98b10b9cd0b);
  thread function_1ed3cd42afe47834(var_3f77d5fa92c1edbb, var_680dd98b10b9cd0b);
  self setscriptablepartstate("cursor_hint", "usable");
  self waittill(#"trigger");

  if(!utility::flag(var_680dd98b10b9cd0b)) {
    utility::flag_set(var_680dd98b10b9cd0b);
  }

  activityinstance = activity_instance_common::createactivityinstance(activitytype, varianttag, undefined);

  if(isDefined(var_929867162a18a932)) {
    activityinstance[[var_929867162a18a932]]();
  }

  if(isDefined(var_689261288cfc8aba)) {
    iprintln(var_689261288cfc8aba);
  }
}

function function_74ea2c137bcaa403(var_fdcd361c98360bb1, var_3f77d5fa92c1edbb, var_680dd98b10b9cd0b, var_689261288cfc8aba, var_929867162a18a932, var_a98d07f7a054ff29, activitytype, varianttag) {
  utility::flag_init(var_680dd98b10b9cd0b);
  utility::flag_set(var_680dd98b10b9cd0b);

  if(!(self == level) && self getscriptablehaspart("cursor_hint")) {
    self setscriptablepartstate("cursor_hint", "used");
  }

  activityinstance = activity_instance_common::createactivityinstance(activitytype, varianttag, undefined);

  if(isDefined(var_929867162a18a932)) {
    activityinstance[[var_929867162a18a932]]();
  }

  if(isDefined(var_689261288cfc8aba)) {
    iprintln(var_689261288cfc8aba);
  }
}

function function_1ed3cd42afe47834(var_ed466fad37317edc, var_d965d0d3bc6eec0b) {
  level endon(#"game_ended");
  level endon(var_d965d0d3bc6eec0b);
  var_769513f28e17dcf5 = 200;

  while(!utility::flag(var_d965d0d3bc6eec0b)) {
    players = getentarrayinradius("player", #classname, self.origin, var_769513f28e17dcf5);

    if(isDefined(players) && players.size > 0) {
      print3d(self.origin, var_ed466fad37317edc, (1, 1, 1), 1, 0.2, 1, 1);
    }

    waitframe();
  }
}

function function_b9a6acd0d6a237e5(instance, part, state, player, bautouse, usestring) {
  if(!isDefined(instance) || !issubstr(instance.type, "fr_cursorhint")) {
    return;
  }

  if(instance getscriptablehaspart("cursor_hint")) {
    instance setscriptablepartstate("cursor_hint", "used");
    instance.user = player;
    instance notify(#"trigger");
  }
}

function function_6e1c0f9f9398767e(player) {
  platecount = player armor::function_22290101992e4874();
  platemax = player armor::function_db9ebf086f67fe92();
  var_1fd4f9927be13502 = platemax - platecount;
  player armor::function_164c824617d7e8d7(var_1fd4f9927be13502);
  player damagefeedback::hudicontype("br_armor");
  support_box::supportbox_playusesound(player);
  player thread support_box::supportbox_onplayeruseanim();
  return true;
}

function private function_4a14f82bfdcf6482() {
  var_2cd5b04d98113417 = spawnlogic::getspawnpointarray("mp_tdm_spawn_allies_start");

  if(var_2cd5b04d98113417.size == 0) {
    return;
  }

  spawnlogic::setactivespawnlogic(#"default");
  spawnlogic::addstartspawnpoints("mp_tdm_spawn_allies_start");
  spawnlogic::addspawnpointslegacy("allies", "mp_tdm_spawn_allies_start");
  attackers = spawnlogic::getspawnpointarray("mp_tdm_spawn_allies_start");
  spawnlogic::registerspawnset("start_attackers", attackers);
  spawnlogic::addspawnpointslegacy("allies", "mp_tdm_spawn");
  spawns = spawnlogic::getspawnpointarray("mp_tdm_spawn");
  spawnlogic::registerspawnset("normal", spawns);
}

function private function_71de78725e6aa3c0() {
  return level.mapname == "mp_jup_bigmap" || level.mapname == "mp_sat_lm_avalon_ob";
}

function private function_e1e35dce0bfd83ce(player) {
  if(!isDefined(level.var_5ab633011dc6c590)) {
    function_a750eeb946ec62dd();
  }

  if(!(isDefined(player) && isDefined(player.sessionsquadid))) {
    return;
  }

  if(isDefined(player.var_edad2fa6e6359eab)) {
    return player.var_edad2fa6e6359eab;
  }

  scriptnoteworthy = level.var_5ab633011dc6c590[player.sessionsquadid].script_noteworthy;
  spawngroup = level.var_20ee11961b580423[scriptnoteworthy];
  indextoremove = undefined;
  spawnpoint = undefined;

  foreach(index, point in spawngroup) {
    indextoremove = index;
    spawnpoint = point;
    break;
  }

  if(!(isDefined(spawnpoint) && isDefined(indextoremove))) {
    return;
  }

  player.var_edad2fa6e6359eab = spawnpoint;

  if(getdvarint(@ "hash_282f4faf2e902127", 1)) {
    level.var_20ee11961b580423[scriptnoteworthy][indextoremove] = undefined;

    if(isint(indextoremove)) {
      function_cdc669dbc8ea2101(level.var_20ee11961b580423[scriptnoteworthy]);
    }

    level.var_20ee11961b580423[scriptnoteworthy][level.var_20ee11961b580423[scriptnoteworthy].size] = spawnpoint;
  } else {
    level.var_20ee11961b580423[scriptnoteworthy][indextoremove] = undefined;
  }

  var_fe60d0f57ac5a498 = "==OB [PRESTREAM SPAWNS]" + player.name + " picked spawn point at: " + spawnpoint.origin;
  var_fe60d3f57ac5ab31 = "==OB [PRESTREAM SPAWNS]" + player.name + " has sessionsquadid of: " + player.sessionsquadid + ", member index of: " + player.sessionuimemberindex;

  println(var_fe60d0f57ac5a498);
  println(var_fe60d3f57ac5ab31);

  logstring(var_fe60d0f57ac5a498);
  logstring(var_fe60d3f57ac5ab31);
  return spawnpoint;
}

function private function_a750eeb946ec62dd() {
  if(!function_71de78725e6aa3c0()) {
    return;
  }

  spawnpoints = [];

  if(getdvarint(@ "hash_15be61bf160724ef", 1) && !function_8e85a31e9afefe86().var_49178f6e5c220274 && !getdvarint(@ "hash_2fe0283b419ff08a", 0)) {
    for(script_noteworthy = 0; script_noteworthy < 32; script_noteworthy++) {
      point = {
        #index: 0, #script_noteworthy: script_noteworthy, #angles: (0, 0, 0), #origin: (56200, -68000, 18520)
      };
      spawnpoints[spawnpoints.size] = point;
      spawnpoints[spawnpoints.size] = point;
      spawnpoints[spawnpoints.size] = point;
      spawnpoints[spawnpoints.size] = point;
    }
  } else {
    var_8357d50f958d6ce3 = "mp/ob_spawnpoints.csv";
    rownum = tablelookupgetnumrows("mp/ob_spawnpoints.csv");

    for(rowindex = 0; rowindex < rownum; rowindex++) {
      scriptnoteworthy = tablelookupbyrow(var_8357d50f958d6ce3, rowindex, 2);

      if(!isDefined(scriptnoteworthy) || scriptnoteworthy == "") {
        continue;
      }

      scriptnoteworthy = int(scriptnoteworthy);
      origin = tablelookupbyrow(var_8357d50f958d6ce3, rowindex, 0);
      origin = strtok(origin, " ");
      origin = (float(origin[0]), float(origin[1]), float(origin[2]));
      angles = tablelookupbyrow(var_8357d50f958d6ce3, rowindex, 1);
      angles = strtok(angles, " ");
      angles = (float(angles[0]), float(angles[1]), float(angles[2]));
      spawnpoints[spawnpoints.size] = {
        #index: 0, #script_noteworthy: scriptnoteworthy, #angles: angles, #origin: origin
      };
    }
  }

  level.var_5ab633011dc6c590 = arrayrandomize(spawnpoints, function_f3a1c62774ecf8e7() & 65535);
  spawngroups = [];

  if(getdvarint(@ "hash_1f0c801b878349e0", 1)) {
    foreach(spawnpoint in spawnpoints) {
      if(!isDefined(spawngroups[spawnpoint.script_noteworthy])) {
        spawngroups[spawnpoint.script_noteworthy] = [];
      }

      spawngroups[spawnpoint.script_noteworthy][spawngroups[spawnpoint.script_noteworthy].size] = spawnpoint;
    }
  } else {
    var_afd5a968e27dae5f = getspawnarray("mp_ob_spawn_start");

    foreach(spawnpoint in var_afd5a968e27dae5f) {
      if(!isDefined(spawnpoint.script_noteworthy)) {
        continue;
      }

      index = int(spawnpoint.script_noteworthy);

      if(!isDefined(spawngroups[index])) {
        spawngroups[index] = [];
      }

      spawngroups[index][spawngroups[index].size] = spawnpoint;
    }
  }

  level.var_20ee11961b580423 = spawngroups;
}

function private initspawns() {
  level.spawnmins = (2.14748e+09, 2.14748e+09, 2.14748e+09);
  level.spawnmaxs = (-2.14748e+09, -2.14748e+09, -2.14748e+09);
  level.var_d5adf83bde10c3f2 = [];
  var_89dee3addf2bb947 = getDvar(@ "hash_fbf20cf3ae039362", "");
  var_19d86366cdf8254b = strtok(var_89dee3addf2bb947, ",");
  var_ef6ab45ad62abdfa = getDvar(@ "hash_81ecb9cb95ca6315", "");
  var_23e7d1f0fc32c4e = strtok(var_ef6ab45ad62abdfa, ",");
  var_afd5a968e27dae5f = getspawnarray("mp_ob_spawn_start");
  var_a9e9025a9b5787d7 = max(var_afd5a968e27dae5f.size, 32);

  for(i = 0; i < var_a9e9025a9b5787d7; i++) {
    squadspawnpoints = [];

    foreach(spawnpoint in var_afd5a968e27dae5f) {
      if(var_19d86366cdf8254b.size && arraycontains(var_19d86366cdf8254b, spawnpoint.script_noteworthy)) {
        continue;
      }

      if(var_23e7d1f0fc32c4e.size && !arraycontains(var_23e7d1f0fc32c4e, spawnpoint.script_noteworthy)) {
        continue;
      }

      v_ground = getgroundposition(spawnpoint.origin, 32, 100, 1000);

      if(spawnpoint.origin[2] < v_ground[2]) {
        spawnpoint.v_original_origin = spawnpoint.origin;
        spawnpoint.origin = v_ground;
      } else if(!isDefined(v_ground) || spawnpoint.origin[2] > v_ground[2] && spawnpoint.origin[2] - v_ground[2] >= 1000) {
        continue;
      }

      if(int(spawnpoint.script_noteworthy) == i) {
        level.spawnmins = spawnlogic::expandmins(level.spawnmins, spawnpoint.origin);
        level.spawnmaxs = spawnlogic::expandmaxs(level.spawnmaxs, spawnpoint.origin);
        squadspawnpoints[squadspawnpoints.size] = spawnpoint;
      }
    }

    if(squadspawnpoints.size > 0) {
      assert(squadspawnpoints.size >= level.maxsquadsize, "<dev string:x2495>" + level.maxsquadsize + "<dev string:x24e2>" + squadspawnpoints.size + "<dev string:x24ec>");
      level.var_d5adf83bde10c3f2[level.var_d5adf83bde10c3f2.size] = squadspawnpoints;
    }
  }

  if(isDefined(level.var_d5adf83bde10c3f2) && level.var_d5adf83bde10c3f2.size) {
    n_index = randomint(level.var_d5adf83bde10c3f2.size);
    var_4c1d25fba26a6bde = [];

    for(i = 0; i < level.var_d5adf83bde10c3f2.size; i++) {
      var_4c1d25fba26a6bde[i] = level.var_d5adf83bde10c3f2[n_index];
      n_index++;

      if(n_index > level.var_d5adf83bde10c3f2.size - 1) {
        n_index -= level.var_d5adf83bde10c3f2.size;
      }
    }

    level.var_d5adf83bde10c3f2 = var_4c1d25fba26a6bde;
  }

  level.obspawnarray = var_afd5a968e27dae5f;

  if(level.var_9cf78b20e77139e1) {
    function_4a14f82bfdcf6482();
  }

  spawnlogic::finalizemap();
}

function private function_842e2b51b1a14fd5(player) {
  if(isDefined(player.var_edad2fa6e6359eab)) {
    return player.var_edad2fa6e6359eab;
  }

  spawnpoint = undefined;

  if(player.sessionsquadid < level.var_d5adf83bde10c3f2.size) {
    squadspawnpoints = level.var_d5adf83bde10c3f2[player.sessionsquadid];
    spawnpoint = squadspawnpoints[player.sessionuimemberindex];
  }

  if(!isDefined(spawnpoint) && level.var_d5adf83bde10c3f2.size) {
    squadspawnpoints = level.var_d5adf83bde10c3f2[0];
    spawnpoint = squadspawnpoints[player.sessionuimemberindex];

    if(!isDefined(spawnpoint)) {
      spawnpoint = squadspawnpoints[0];
    }

    if(isDefined(spawnpoint)) {
      println("<dev string:x24ee>" + player.sessionsquadid + "<dev string:x252f>" + player.sessionuimemberindex + "<dev string:x2540>");
      logstring("==OB SPAWN Not enough spawn points in array found for Squad ID: " + player.sessionsquadid + ", Member Index: " + player.sessionuimemberindex + " so using index 0 in spawn array as a fallback");
    }
  }

  player.var_edad2fa6e6359eab = spawnpoint;
  return spawnpoint;
}

function private function_abf55ebc4bf1d404(player) {
  var_8e5fb11bbcaa20c5 = player squad_utility::getsquadmembers(undefined, 1);
  a_alive_players = teams::getteamdata(player.team, "alivePlayers");
  var_c60831fe9b32324 = function_d6d6b6cb0f58c78b(var_8e5fb11bbcaa20c5) ?? function_d6d6b6cb0f58c78b(a_alive_players);

  if(isDefined(var_c60831fe9b32324)) {
    return var_c60831fe9b32324;
  }

  if(level.obspawnarray.size > 0) {
    return level.obspawnarray[randomint(level.obspawnarray.size)];
  }

  iprintlnbold("<dev string:x256f>" + player.sessionsquadid + "<dev string:x25ab>");
}

function private function_d6d6b6cb0f58c78b(a_players) {
  a_players = arrayremove(a_players, self);
  a_players = arrayrandomize(a_players);
  var_c60831fe9b32324 = spawnStruct();
  min = 75;
  max = 100;

  foreach(other_player in a_players) {
    random_x = randomintrange(min, max) * (utility::cointoss() ? 1 : -1);
    random_y = randomintrange(min, max) * (utility::cointoss() ? 1 : -1);
    var_c60831fe9b32324.origin = getclosestpointonnavmesh(other_player.origin + (random_x, random_y, 0));

    if(!isDefined(var_c60831fe9b32324.origin)) {
      continue;
    }

    var_c60831fe9b32324.angles = other_player.angles;
    var_c60831fe9b32324.index = 0;
    return var_c60831fe9b32324;
  }
}

function private function_24bb5c2aa0708efb(params) {
  if(function_7a4b6c8d8f5f0853()) {
    emp_debuff::add_emp_ent(self);
    emp_debuff::set_apply_emp_callback(&function_fe1207aba7e5a04);
  }

  if(self.classname == "actor_sat_spawner_zombie_base_ob_harrow") {
    playFX(utility::getfx("vfx_sat_spawner_zombie_base_ob_harrow_spawn_in"), self.origin + (0, 0, 32));
    self.nocorpse = 1;
  }
}

function private function_7a4b6c8d8f5f0853() {
  return self.aicategory == "normal";
}

function private function_fe1207aba7e5a04(params) {
  utility::callsharedfunc(#"zombie", #"stunzombie", 1.5, "stunned_on");
}

function private function_ef109129414097fb(params) {
  if(self.classname == "actor_sat_spawner_zombie_base_ob_harrow") {
    if(isDefined(params.eattacker) && params.eattacker.classname == "worldspawn") {
      playFX(utility::getfx("vfx_sat_spawner_zombie_base_ob_harrow_spawn_out"), self.origin);
    }

    if(params.objweapon.basename == "energy_mine" || params.objweapon.classname == "throwingknife") {
      playFX(utility::getfx("vfx_sat_spawner_zombie_base_ob_harrow_death"), self.origin);
    }
  }
}

function private function_c0383f1863e317ec() {
  setclientnamemode("auto_change");

  if(isDefined(level.var_1885dec6f8399bd0)) {
    thread[[level.var_1885dec6f8399bd0]]();
  } else {
    namespace_d309f1e222dd5623::function_66a1f5e9e40284ba();
  }

  game_utility_mp::setobjectivetext("allies", &"objectives/ob");
  game_utility_mp::setobjectivescoretext("allies", &"objectives/ob_score");
  game_utility_mp::setobjectivehinttext("allies", &"objectives/ob_hint");

  if(!isDefined(level.var_4ff066f519fa9449) || ![[level.var_4ff066f519fa9449]]()) {
    initspawns();
  }

  if(team_assimilation::function_8fe74e094005f15d()) {
    level.splashlistoverride = "splash_list_jup_ob";
    level thread team_assimilation::init();
    utility::registersharedfunc(#"hud", #"showbrdmzsplash", &br_gametype_dmz::showdmzsplash);

    if(getdvarint(@ "hash_231e75b4e3b83cb0", 0)) {
      utility::callsharedfunc(#"hash_97265276bf6710bd", #"hash_4c2d49f7b099c110");
    }
  }

  bradley_spawner::inittankspawns();
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"seasonalevents"][#"hash_8952a213e730d2de"];

  if(var_32dbca3143d9c4a5 && self[[var_32dbca3143d9c4a5]]()) {}
}

function private function_e48d80448b8e47b6() {
  spawnpoint = undefined;

  if(function_71de78725e6aa3c0() && getdvarint(@ "hash_ea2511831ad6764e", 1)) {
    spawnpoint = function_e1e35dce0bfd83ce(self);

    if(!isDefined(spawnpoint)) {
      spawnpoint = function_842e2b51b1a14fd5(self);
    }

    if(!isDefined(spawnpoint) && level.var_9cf78b20e77139e1) {
      spawnlogic::activatespawnset("start_attackers", 1);
      spawnpoint = spawnlogic::getspawnpoint(self, "allies", undefined, "start_attackers");
    }
  } else if(spawnlogic::shoulduseteamstartspawn()) {
    spawnpoint = function_842e2b51b1a14fd5(self);

    if(!isDefined(spawnpoint) && level.var_9cf78b20e77139e1) {
      spawnlogic::activatespawnset("start_attackers", 1);
      spawnpoint = spawnlogic::getspawnpointlegacy(self, "allies", undefined, "start_attackers");
    }
  } else {
    spawnpoint = function_abf55ebc4bf1d404(self);

    if(!isDefined(spawnpoint) && level.var_9cf78b20e77139e1) {
      spawnlogic::activatespawnset("normal", 1);
      spawnpoint = spawnlogic::getspawnpointlegacy(self, "allies", undefined, "normal");
    }
  }

  assert(isDefined(spawnpoint), "<dev string:x25df>" + self.sessionsquadid + "<dev string:x2603>" + self.sessionuimemberindex);
  return spawnpoint;
}

function private function_f700821c03e96ff2() {
  level endon(#"game_ended");
  utility::flag_wait("wallbuy_ready");

  if(isDefined(level.var_38f42d124c1fc599)) {
    var_8cca7b5a1f89eee4 = [];

    foreach(Wallbuy in level.var_38f42d124c1fc599) {
      if(isDefined(Wallbuy.var_f9b6c5834058f21c)) {
        region = region_difficulty_manager::function_f9fbb630598afdc7(Wallbuy.origin);

        if(isDefined(region)) {
          if(!isDefined(var_8cca7b5a1f89eee4[region.index])) {
            var_8cca7b5a1f89eee4[region.index] = [];
            var_8cca7b5a1f89eee4[region.index]["white"] = 0;
            var_8cca7b5a1f89eee4[region.index]["green"] = 0;
            var_8cca7b5a1f89eee4[region.index]["blue"] = 0;
            var_8cca7b5a1f89eee4[region.index]["purple"] = 0;
            var_8cca7b5a1f89eee4[region.index]["orange"] = 0;
            var_8cca7b5a1f89eee4[region.index]["total"] = 1;
            continue;
          }

          var_8cca7b5a1f89eee4[region.index]["total"]++;
        }
      }
    }

    var_aff7fb88eb057e52 = arrayrandomize(getarraykeys(level.var_38f42d124c1fc599));

    foreach(key in var_aff7fb88eb057e52) {
      Wallbuy = level.var_38f42d124c1fc599[key];

      if(isDefined(Wallbuy.var_f9b6c5834058f21c)) {
        region = region_difficulty_manager::function_f9fbb630598afdc7(Wallbuy.origin);

        if(isDefined(region)) {
          difficulty = region_difficulty_manager::function_e95a73996d4d3229(Wallbuy.origin);
          var_7c0d29caa7b948c6 = function_b133d479b74617ca(var_8cca7b5a1f89eee4, region, difficulty);
          var_8cca7b5a1f89eee4[region.index][var_7c0d29caa7b948c6]++;
        } else {
          var_7c0d29caa7b948c6 = "green";
        }

        Wallbuy::function_6ad7ea470d0872aa(Wallbuy, var_7c0d29caa7b948c6);
        waitframe();
      }
    }
  }
}

function function_b133d479b74617ca(var_8cca7b5a1f89eee4, region, difficulty) {
  var_43aa7486a8e3de18 = var_8cca7b5a1f89eee4[region.index]["white"];
  var_4f3c4a7addf06187 = var_8cca7b5a1f89eee4[region.index]["green"];
  var_eee9775b441c3881 = var_8cca7b5a1f89eee4[region.index]["blue"];
  var_b2ddf6fd16c3f84c = var_8cca7b5a1f89eee4[region.index]["purple"];
  var_63c123f5676b45ae = var_8cca7b5a1f89eee4[region.index]["orange"];
  var_4aa2be259b0c6791 = var_8cca7b5a1f89eee4[region.index]["total"];
  var_7c0d29caa7b948c6 = "white";

  switch (difficulty) {
    case #"hash_7bb2cd766703d463":
    case #"hash_a1e09f51896088fb":
      var_7c0d29caa7b948c6 = "green";

      if(var_43aa7486a8e3de18 < var_4aa2be259b0c6791 * 0) {
        var_7c0d29caa7b948c6 = "white";
      } else if(var_4f3c4a7addf06187 < var_4aa2be259b0c6791 * 0.7) {
        var_7c0d29caa7b948c6 = "green";
      } else if(var_eee9775b441c3881 < var_4aa2be259b0c6791 * 0.2) {
        var_7c0d29caa7b948c6 = "blue";
      } else if(var_b2ddf6fd16c3f84c < var_4aa2be259b0c6791 * 0.1) {
        var_7c0d29caa7b948c6 = "purple";
      }

      break;
    case #"hash_af83e47edfa8900a":
      var_7c0d29caa7b948c6 = "blue";

      if(var_4f3c4a7addf06187 < var_4aa2be259b0c6791 * 0.2) {
        var_7c0d29caa7b948c6 = "green";
      } else if(var_eee9775b441c3881 < var_4aa2be259b0c6791 * 0.55) {
        var_7c0d29caa7b948c6 = "blue";
      } else if(var_b2ddf6fd16c3f84c < var_4aa2be259b0c6791 * 0.25) {
        var_7c0d29caa7b948c6 = "purple";
      } else if(var_63c123f5676b45ae < var_4aa2be259b0c6791 * 0) {
        var_7c0d29caa7b948c6 = "orange";
      }

      break;
    case #"hash_5343b465e56ec9a4":
      var_7c0d29caa7b948c6 = "purple";

      if(var_eee9775b441c3881 < var_4aa2be259b0c6791 * 0) {
        var_7c0d29caa7b948c6 = "blue";
      } else if(var_b2ddf6fd16c3f84c < var_4aa2be259b0c6791 * 0.4) {
        var_7c0d29caa7b948c6 = "purple";
      } else if(var_63c123f5676b45ae < var_4aa2be259b0c6791 * 0.6) {
        var_7c0d29caa7b948c6 = "orange";
      }

      break;
    case #"hash_651f76c0ad6741ec":
      var_7c0d29caa7b948c6 = "orange";

      if(var_b2ddf6fd16c3f84c < var_4aa2be259b0c6791 * 0.4) {
        var_7c0d29caa7b948c6 = "purple";
      } else if(var_63c123f5676b45ae < var_4aa2be259b0c6791 * 0.6) {
        var_7c0d29caa7b948c6 = "orange";
      }

      break;
  }

  return var_7c0d29caa7b948c6;
}

function ongrenadeused(weaponname, grenade) {
  weapon = utility::function_64003742d8f5c781(weaponname);

  switch (weapon.basenamehash) {
    case % "sat_aether_blade_ob":
      thread utility::callsharedfunc(#"aether_blade", #"hash_9f1b33881342c2c7", grenade);
      break;
    default:
      break;
  }
}

function function_b1df1ea3cf62da44(sweapon) {
  return false;
}

function function_fe9120b53b0e2ec6() {
  if(getdvarint(@ "hash_e21e718cfe10e8c2", 1) == 0) {
    return;
  }

  level.vehiclealarmtime = 20;
  level.var_ceb922993e45aec6 = utility::function_4b74c15943231980(120);
  callback::add("car_alarm_on", &car_alarm_on);
  callback::add("car_alarm_off", &car_alarm_off);
}

function function_5bd8e4c660e9977a(attractor, zombie) {
  if(zombie.aicategory == "normal") {
    return (zombie.team == "team_two_hundred");
  }

  return false;
}

function car_alarm_on(params) {
  if(!isent(params.vehicle)) {
    return;
  }

  params.vehicle thread function_eb2b9c2ad16e510b();
  level zombie_attractor_manager::function_7eb1aaa8bc7cc15(params.vehicle, undefined, 512, 1, &function_b3e92f4bbce418d4, &function_5bd8e4c660e9977a, undefined);
  params.vehicle endon(#"hash_ccbfe83fa968ffaf");
  teams = ["team_two_hundred", "team_hundred_ninety", "axis"];

  while(isDefined(params.vehicle)) {
    event::event_broadcast_generic("decoy_grenade", getclosestpointonnavmesh(params.vehicle.origin), 1500, params.vehicle, teams);
    wait 1;
  }
}

function function_eb2b9c2ad16e510b() {
  self notify(#"hash_ccbfe83fa968ffaf");
  self endon(#"hash_ccbfe83fa968ffaf");
  self waittill(#"death");
  level zombie_attractor_manager::function_dcfb4c31f1d97cd2(self);
}

function car_alarm_off(params) {
  params.vehicle notify(#"hash_ccbfe83fa968ffaf");

  if(!isent(params.vehicle)) {
    return;
  }

  level zombie_attractor_manager::function_dcfb4c31f1d97cd2(params.vehicle);
}

function function_b3e92f4bbce418d4(attractor, zombie) {
  var_6271e36734e22cd3 = level zombie_attractor_manager::function_38b842ff334146e7(attractor);
  var_a4ec8f192ced84e2 = math::function_1243a6cc6a030f2a(zombie.origin, var_6271e36734e22cd3.origin, var_6271e36734e22cd3.half_size * 0.25, var_6271e36734e22cd3.angles);
  return getclosestpointonnavmesh(var_a4ec8f192ced84e2);
}

function function_9d2174ef02e374c5() {
  if(getdvarint(@ "ob_third_person", 1) == 0) {
    return;
  }

  thread function_8f0941e4910c2d09();

  if(!isbot(self)) {
    self notifyonplayercommand("ob_down_press", "+actionslot 2");
    self notifyonplayercommand("ob_down_release", "-actionslot 2");
    self notifyonplayercommand("ob_down_toggle", "third_person_toggle");
  }

  thread function_947ad0e23995cada();
}

function function_947ad0e23995cada() {
  self endon(#"disconnect");
  var_3cb45f3e8fffbb05 = 0;
  var_b5fa3e733d8bfb48 = 500;
  var_2e7980c6e49ab862 = var_b5fa3e733d8bfb48 / 1000;
  var_d3081cc8b026a873 = 1000;
  value = undefined;

  while(true) {
    if(var_3cb45f3e8fffbb05 == 0) {
      value = utility::waittill_any_return("ob_down_press", "ob_down_release", "ob_down_toggle");
    } else {
      value = utility::waittill_any_timeout(var_2e7980c6e49ab862, "ob_down_release");
    }

    if(!isalive(self) || !isDefined(value)) {
      continue;
    }

    if(isDefined(self.var_6eec07112ad043b8) && gettime() < self.var_6eec07112ad043b8 + var_d3081cc8b026a873) {
      var_3cb45f3e8fffbb05 = 0;
      continue;
    }

    var_f1a4fb89f4d20731 = 0;

    if(value == "ob_down_release") {
      var_3cb45f3e8fffbb05 = 0;
    } else if(value == "timeout" || value == "ob_down_toggle") {
      var_f1a4fb89f4d20731 = 1;
      var_3cb45f3e8fffbb05 = 0;
    } else if(var_3cb45f3e8fffbb05 == 0) {
      var_3cb45f3e8fffbb05 = gettime();
    }

    if(var_f1a4fb89f4d20731) {
      function_34c3c4b41d5d08ac();
    }
  }
}

function function_34c3c4b41d5d08ac(override) {
  if(!isPlayer(self)) {
    assertmsg("<dev string:x260c>");
    return;
  }

  if(self.disable_third_person_toggle) {
    return;
  }

  var_2a0ed06899021dec = getdvarint(@ "hash_c507ccdd176eb91c", 0);

  if(var_2a0ed06899021dec && self.var_ca6ca955f2c4c8af && gettime() - self.var_ca6ca955f2c4c8af < var_2a0ed06899021dec) {
    return;
  }

  self.var_ca6ca955f2c4c8af = undefined;

  if(isDefined(self.var_7efe9d6a267112b9)) {
    return;
  }

  if(function_d7c97fb472078b4b(self)) {
    return;
  }

  if(isalive(self) && !vehicle_occupancy::function_3080323254ba6900(self)) {
    var_4e696c1264ef4e4a = self getcamerathirdperson();

    if(isDefined(override)) {
      var_4e696c1264ef4e4a = !override;
    }

    self setcamerathirdperson(!var_4e696c1264ef4e4a);
    self setclientomnvar("ui_toggle_third_person", !var_4e696c1264ef4e4a);
    self setplayerdata("common", "mpProgression", "thirdPerson", !var_4e696c1264ef4e4a);
  }
}

function function_d566a147fead1cc4(value) {
  function_34c3c4b41d5d08ac();
}

function function_8f0941e4910c2d09(params) {
  self endon(#"disconnect");
  level utility::flag_wait("ob_infil_completed");
  waitframe();
  var_2f074dacf1c6f38f = self getplayerdata("common", "mpProgression", "thirdPerson");

  if(!isDefined(var_2f074dacf1c6f38f)) {
    return;
  }

  if(var_2f074dacf1c6f38f) {
    function_34c3c4b41d5d08ac(1);
    return;
  }

  function_34c3c4b41d5d08ac(0);
}

function function_87a21a3e41dc2e5d(kiosk, player) {
  if(isDefined(kiosk.regiondifficulty)) {
    return;
  }

  var_8de44035c62f2f4f = region_difficulty_manager::function_e95a73996d4d3229(kiosk.origin);
  ref = undefined;

  switch (var_8de44035c62f2f4f) {
    case #"hash_7bb2cd766703d463":
      ref = "_ob_green";
      break;
    case #"hash_af83e47edfa8900a":
      ref = "_ob_yellow";
      break;
    case #"hash_5343b465e56ec9a4":
      ref = "_ob_orange";
      break;
    case #"hash_651f76c0ad6741ec":
      ref = "_ob_red";
      break;
  }

  if(isDefined(ref)) {
    projectname = tolower(getprojectname());
    kiosk.regiondifficulty = var_8de44035c62f2f4f;
    kiosk.overrideindex = common_kiosk::function_9d041619b6fccf18(projectname + ref);
  }
}

function function_964fa3e772176135(scriptable, var_19f27ce7d2499368, var_532aa5e9196e01c5 = 1) {
  if(!(isent(scriptable) && scriptable isscriptable()) && !(!isent(scriptable) && scriptable isscriptableinstance())) {
    return;
  }

  if(!scriptable getscriptablehaspart(var_19f27ce7d2499368)) {
    return;
  }

  if(var_532aa5e9196e01c5) {
    scriptable setscriptablepartstate(var_19f27ce7d2499368, "active");
  }

  scriptable utility::ent_flag_set("minimap_floor_setup_complete");
}

function function_c837736567972df(origin) {
  region = region_difficulty_manager::function_f9fbb630598afdc7(origin);

  if(isDefined(region)) {
    difficulty = region_difficulty_manager::function_e95a73996d4d3229(origin);
    var_bb86f77304f193c4 = function_8e85a31e9afefe86();

    if(difficulty == "difficulty_easy") {
      return (var_bb86f77304f193c4.var_49178f6e5c220274 ? % "hash_5e2e5febe270612e" : % "hash_62a62052c4641fb4");
    } else if(difficulty == "difficulty_normal") {
      return (var_bb86f77304f193c4.var_49178f6e5c220274 ? % "hash_5e2e5eebe2705f7b" : % "hash_62a62352c46424cd");
    } else if(difficulty == "difficulty_hard") {
      return (var_bb86f77304f193c4.var_49178f6e5c220274 ? % "hash_5e2e5debe2705dc8" : % "hash_62a62252c464231a");
    } else if(difficulty == "difficulty_darkaether" || difficulty == "difficulty5" || difficulty == "difficulty6") {
      return % "hash_62a61d52c4641a9b";
    }
  }

  return % "hash_62a62052c4641fb4";
}

function function_7175a27043635515(ai) {
  if(ai.aicategory == "boss") {
    return true;
  }

  if(level.players.size < 3) {
    return false;
  }

  return true;
}

function function_1c6fa94687dab0f7(player) {
  player callback::add(#"hash_1c82c96d0d334fcc", &function_30a99fc360b7ad21);
  var_bb86f77304f193c4 = function_8e85a31e9afefe86();
  var_bc533c47307aeca8 = isDefined(var_bb86f77304f193c4) && istrue(var_bb86f77304f193c4.var_bc533c47307aeca8);

  while(isDefined(player)) {
    player.var_99174a5b9d360749 = getdvarint(@ "hash_7a55eeee7c09274d", 1) == 1 && var_bc533c47307aeca8;
    player waittill(#"skydive_deployparachute");
    level callback::callback(#"hash_66f9c5f6c9b09f1d", {
      #player: player
    });

    if(player.var_99174a5b9d360749) {
      player attach(%"c_sat_gear_wingsuit_flaps_02_blackops");
    }

    player thread parachute::infilparachutevfx(1, 0, istrue(player.var_8b4dd1978732538));
    var_7fc83b11ade25e3f = ["skydive_end", "last_stand_enter", "death_or_disconnect"];

    if(getdvarint(@ "hash_511a0b121e17b192", 1) == 1) {
      var_7fc83b11ade25e3f[var_7fc83b11ade25e3f.size] = "skydive_touch";
    }

    player utility::waittill_any_in_array(var_7fc83b11ade25e3f);

    if(!isDefined(player)) {
      return;
    }

    level callback::callback(#"hash_bd6ca3ad421766ad", {
      #player: player
    });

    if(player.var_99174a5b9d360749) {
      player detach(%"c_sat_gear_wingsuit_flaps_02_blackops");

      if(getdvarint(@ "hash_7d59269051759e99", 1)) {
        player utility::callsharedfunc(#"hint", #"close", "hint_wingsuit_dive", 1);
      }
    }

    player setshowcontrail(0);

    if(player.inlaststand) {
      player skydive_interrupt();
    }
  }
}

function function_30a99fc360b7ad21(params) {
  if(isPlayer(self) && getdvarint(@ "hash_7a55eeee7c09274d", 1)) {
    suit = "sat_wingsuit_ob";
    var_bb86f77304f193c4 = function_8e85a31e9afefe86();

    if(isDefined(var_bb86f77304f193c4) && var_bb86f77304f193c4.var_49178f6e5c220274) {
      suit = "sat_wingsuit_ob_am";
    }

    if(var_bb86f77304f193c4.var_bc533c47307aeca8) {
      self.operatorcustomization.suit = suit;
    }
  }
}

function function_cffd377194114f5a(params) {
  equip = getDvar(@ "hash_5dd31f84feaeab10");

  if(equip) {
    params.struct.loadoutequipmentsecondary = equip;
  }
}

function private function_2881078fe4de8155(params) {
  self notify(#"hash_b9fad3414d022ce7");
  self endon(#"hash_b9fad3414d022ce7");
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(isarray(params.end)) {
    foreach(end in params.end) {
      self endon(end);
    }
  } else if(isstring(params.end)) {
    self endon(params.end);
  }

  timeout = gettime() + 5000;

  while(isDefined(self) && gettime() <= timeout) {
    wait 0.5;
    battlechatter::broadcastnotify(self.origin, 1000, "react_player", "react_in_air_above", {
      #var_8332568a86e033a2: 300, #var_282bf9970a98e27e: self.team, #otherent: self
    });
  }
}

function private function_379415314a404ded() {
  self notify(#"hash_4214c733ab729ee1");
  self endon(#"hash_4214c733ab729ee1");
  self endon(#"disconnect");
  level endon(#"game_ended");

  while(isDefined(self)) {
    self waittill(#"weapon_raise_code", weapon);

    if(!isDefined(weapon.basename)) {
      continue;
    }

    if(issubstr(weapon.basename, "_ks_") || weapon.basename == "war_machine_sat_ob") {
      battlechatter::broadcastnotify(self.origin, 1000, "react_player", "react_special_weapon", {
        #var_282bf9970a98e27e: self.team, #otherent: self
      });
    }

    weapon::fixupplayerweapons(self, weapon);
  }
}

function private function_8b784bd15ce91ebd(params) {
  basename = params.grenade.weapon_object.basename;

  if(isstring(basename)) {
    switch (basename) {
      case #"hash_2401b16bd3d7ed91":
      case #"hash_2d4c698a8ac977dd":
      case #"hash_3db80493b4c32477":
      case #"hash_5644b2746e600adb":
      case #"hash_8c8bafe3bfb473ee":
      case #"hash_982c1181bacf807d":
      case #"hash_b55fa15f5c89958d":
        battlechatter::broadcastnotify(self.origin, 1000, "react_player", "react_generic_tech", {
          #var_282bf9970a98e27e: self.team, #otherent: self
        });
        break;
    }
  }
}

function private onleavegamecallback(channel, val) {
  if(channel != "end_game") {
    return;
  }

  foreach(player in level.players) {
    player setclientdvar(@ "ui_opensummary", 1);
  }
}

function private function_43c959b042e94c86(params) {
  thread function_379415314a404ded();

  if(function_b58a2fbfcf3b1ec4() && !nightmare()) {
    self.pers["forceDefaultLoadouts"] = 1;
  }

  if(nightmare()) {
    function_1e14e3fe82ea2c1("nm");
  }
}

function private function_3ed562145759f1ca(params) {
  level thread namespace_b3838f71602cbab1::function_de34b08af866fc29();

  if(!nightmare()) {
    namespace_299913de46d0a77::function_f253e939765d2e39(self.consoleactivity);
  }
}

function private function_dee6fc2ab9da0116(params) {
  thread function_2881078fe4de8155(params);
}

function function_eaacd66cbcfbe0de() {
  level notify(#"updatePlayerAndTeamCountUI");
  level endon(#"updatePlayerAndTeamCountUI");
  waittillframeend();

  if(utility::issharedfuncdefined(#"gametype", #"updatePlayerAndTeamCountUI")) {
    utility::callsharedfunc(#"gametype", #"updatePlayerAndTeamCountUI");
    return;
  }

  totalplayers = level.players.size;
  aliveplayercount = 0;
  var_8f65f4e5b11b753f = [];

  if(getdvarint(@ "hash_4be96532b2d09108", 0)) {
    for(i = 0; i < totalplayers; i++) {
      player = level.players[i];

      if(player manager::function_7f3b0449df3d77e() || player.team == "spectator" || player.team == "codcaster") {
        continue;
      }

      if(!player.var_81c3ae54e6c166c2) {
        aliveplayercount++;
        var_8f65f4e5b11b753f[player.sessionsquadid] = 1;
      }
    }
  } else if(isarray(level.squaddata)) {
    foreach(squaddata in level.squaddata) {
      var_bb348c663cefe7b5 = aliveplayercount;

      foreach(squad in squaddata) {
        if(!isDefined(squad.players) || squad.players.size == 0) {
          continue;
        }

        foreach(member in squad.players) {
          if(member manager::function_7f3b0449df3d77e() || member.team == "spectator" || member.team == "codcaster") {
            continue;
          }

          if(!member.var_81c3ae54e6c166c2) {
            aliveplayercount++;
          }
        }

        if(var_bb348c663cefe7b5 != aliveplayercount) {
          var_8f65f4e5b11b753f[var_8f65f4e5b11b753f.size] = 1;
        }
      }
    }
  }

  foreach(uibot in manager::function_cda6de7e2ba52066()) {
    aliveplayercount++;
    var_8f65f4e5b11b753f[uibot.sessionsquadid] = 1;
  }

  level.var_fc71e82557e9a9c2 = aliveplayercount;
  level.var_dc2950d536420066 = var_8f65f4e5b11b753f.size;

  var_2d13161b905894b7 = 255;
  assert(aliveplayercount <= var_2d13161b905894b7);
  assert(var_8f65f4e5b11b753f.size <= var_2d13161b905894b7);

  var_a187995f65a64fdb = (var_8f65f4e5b11b753f.size << 8) + aliveplayercount;
  setomnvar("ui_br_match_stats", var_a187995f65a64fdb);
}

function private function_2681d1060bd51f68() {
  if(self.type == "zombie") {
    if(self.aicategory) {
      switch (self.aicategory) {
        case #"hash_84fcf5e68d7230b2":
          return 1;
        case #"hash_8c089e813083e510":
          return 2;
        case #"hash_7b0e2f2ed84f34":
        case #"hash_4e47eb6c32f5b165":
          return 3;
        case #"hash_7e8a002ed096276c":
          return 4;
        default:
          assertmsg("<dev string:x2634>" + self.aicategory);
          return;
      }
    } else {
      assertmsg("<dev string:x264d>" + self.agent_type + "<dev string:x2666>" + self.origin);
    }
  } else if(self.type == "human") {
    assert(isDefined(self.powertier), "<dev string:x266f>" + self.classname + "<dev string:x2666>" + self.origin + "<dev string:x26b2>" + self.agent_type);
    return self.powertier;
  }

  assertmsg("<dev string:x26bf>" + self.type);
}

function private function_6b5ab24a78d837b8() {
  var_68ed513d06bf30be = function_8e85a31e9afefe86();

  if(!self isscriptable() || !isDefined(var_68ed513d06bf30be) || !var_68ed513d06bf30be.var_dd074b974a9738d6) {
    return false;
  }

  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

  if(ai_tier == 3 && !self.var_aed908ffd655a777) {
    self setscriptablepartstate("icon", "active", 0);
    return true;
  }

  return false;
}

function private function_5d9a305e97b31f41() {
  var_bb86f77304f193c4 = function_8e85a31e9afefe86();

  if(!isDefined(var_bb86f77304f193c4) || !var_bb86f77304f193c4.var_49178f6e5c220274) {
    return false;
  }

  return true;
}

function function_1737d21aae7148d2() {
  var_634def8fea97b9d8 = getDvar(@ "start", "default");

  if(var_634def8fea97b9d8 != "default" && var_634def8fea97b9d8 != "no_game") {
    return ob_story_mission_utils::validate_activity_name(var_634def8fea97b9d8);
  }

  return getDvar(@ "hash_364afa6c813448af", "default");
}

function private function_43c82cf8640089c() {
  level.var_47dbf341b5d1d5b5 = [];

  if(!isDefined(level.gamemodebundle.var_d45aa868ba2a098f)) {
    return;
  }

  missionlist = getscriptbundle(level.gamemodebundle.var_d45aa868ba2a098f);

  if(!isDefined(missionlist.missions)) {
    return;
  }

  var_795b0e4689c6165e = 0;

  foreach(index, var_7e8bcf04e90880d8 in missionlist.missions) {
    if(!isDefined(var_7e8bcf04e90880d8.bundle)) {
      continue;
    }

    mission = getscriptbundle(var_7e8bcf04e90880d8.bundle);

    if(isDefined(mission.var_37b63cc026bcd3a0)) {
      if(isDefined(mission.var_e9c5e4620b383360)) {
        var_795b0e4689c6165e = mission.var_e9c5e4620b383360;
      }

      struct = {
        #classtable: mission.var_5158d288dbe4dbe9, #index: index, #var_795b0e4689c6165e: var_795b0e4689c6165e, #hash: mission.var_a64305ba9e4c9692, #name: mission.var_37b63cc026bcd3a0
      };
      level.var_47dbf341b5d1d5b5[struct.name] = struct;
    }
  }

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_346e2100fa4e4a03", &function_f8f455a78d742eb6);
}

function private function_74a5d753c2addf3b() {
  var_185b7eee7f124221 = newhudelem();
  var_185b7eee7f124221.alignx = "<dev string:x26d0>";
  var_185b7eee7f124221.aligny = "<dev string:x26d5>";
  var_185b7eee7f124221.x = 80;
  var_185b7eee7f124221.y = 320;
  var_185b7eee7f124221.alpha = 0;
  var_185b7eee7f124221.foreground = 1;
  var_185b7eee7f124221.color = (1, 1, 1);
  var_185b7eee7f124221.fontscale = 1.25;
  var_185b7eee7f124221 setdevtext("<dev string:x26dc>");
  var_185b7eee7f124221 fadeovertime(0.5);
  var_185b7eee7f124221.alpha = 1;
  level.var_b69c74a8c957053a.var_185b7eee7f124221 = var_185b7eee7f124221;
  var_7a46ef65d7b42021 = newhudelem();
  var_7a46ef65d7b42021.alignx = "<dev string:x26d0>";
  var_7a46ef65d7b42021.aligny = "<dev string:x26d5>";
  var_7a46ef65d7b42021.x = 80;
  var_7a46ef65d7b42021.y = 335;
  var_7a46ef65d7b42021.alpha = 0;
  var_7a46ef65d7b42021.foreground = 1;
  var_7a46ef65d7b42021.color = (1, 1, 1);
  var_7a46ef65d7b42021.fontscale = 1.25;
  var_7a46ef65d7b42021 setdevtext("<dev string:x2725>");
  var_7a46ef65d7b42021 fadeovertime(0.5);
  var_7a46ef65d7b42021.alpha = 1;
  level.var_b69c74a8c957053a.var_7a46ef65d7b42021 = var_7a46ef65d7b42021;
}

function private function_b728eac9eda48ad5() {
  if(isDefined(level.var_b69c74a8c957053a.var_185b7eee7f124221)) {
    level.var_b69c74a8c957053a.var_185b7eee7f124221 destroy();
    level.var_b69c74a8c957053a.var_185b7eee7f124221 = undefined;
  }

  if(isDefined(level.var_b69c74a8c957053a.var_7a46ef65d7b42021)) {
    level.var_b69c74a8c957053a.var_7a46ef65d7b42021 destroy();
    level.var_b69c74a8c957053a.var_7a46ef65d7b42021 = undefined;
  }
}

function private function_df710e59a5c4e5a9(var_923e580ef6de6aeb, var_81b3069083e30d73, buttondata) {
  player = self;
  player endon(#"death_or_disconnect");
  player endon(#"hash_56f1edfb43a3f4f9");

  while(true) {
    player waittill(var_923e580ef6de6aeb);
    buttondata.pressed = var_81b3069083e30d73;
  }
}

function private function_2587d13c3df5255a() {
  activitynames = [];

  foreach(var_7e8bcf04e90880d8 in level.var_47dbf341b5d1d5b5) {
    activitynames[activitynames.size] = var_7e8bcf04e90880d8.name;
  }

  return activitynames;
}

function private function_f8f455a78d742eb6(params) {
  activityname = params[0] ?? "???";
  squad = undefined;
  players = level.players;

  if(isPlayer(self)) {
    squad = teams::function_72b89edf6b47c40a(self);

    if(isarray(squad.players)) {
      players = squad.players;
    }
  }

  if(level.onlinegame) {
    var_5292109424207d62 = getDvar(@ "hash_5e7e9657295373d7", "");

    if(var_5292109424207d62 == "" || var_5292109424207d62 == "rvnqa") {
      level thread function_e1170951b62312fc(players, activityname, "<dev string:x2776>");

      return;
    }
  }

  if(squad && activityname == "sag_stronghold_end") {
    squad.var_a2a77a7acd2c4fdb = 1;
    activityname = "sag_stronghold";
  }

  if(!isDefined(level.var_47dbf341b5d1d5b5[activityname])) {
    return;
  }

  if(isDefined(squad)) {
    squad.var_b91e72be8e4d31f6 = undefined;
  }

  level thread function_e1170951b62312fc(players, activityname);

  namespace_299913de46d0a77::function_75999b5f1f828a61([players]);

  foreach(var_7e8bcf04e90880d8 in level.var_47dbf341b5d1d5b5) {
    if(activityname != var_7e8bcf04e90880d8.name) {
      namespace_299913de46d0a77::function_816f0a4e9ae934d5([var_7e8bcf04e90880d8.hash, players]);
      continue;
    }

    namespace_299913de46d0a77::function_4be2d88978819f75([var_7e8bcf04e90880d8.hash, players]);
    setDvar(@ "start", var_7e8bcf04e90880d8.name);
    break;
  }

  namespace_d09a185ed4e90d62::function_e2631975ae393a9d();
  function_b2d4c209cff8d689(players, activityname);

  foreach(player in players) {
    playerpos = namespace_d09a185ed4e90d62::function_dffa38b3d22956d6(player);

    if(isDefined(playerpos)) {
      playerpos = namespace_d09a185ed4e90d62::function_d7465d10fe54d67(playerpos);

      if(player.sessionstate == "playing") {
        player setOrigin(playerpos);
      }
    }
  }
}

function function_b2d4c209cff8d689(players, activityname, noscreenfx = 1) {
  assert(isarray(players));

  if(nightmare()) {
    return;
  }

  if(!isDefined(activityname)) {
    return;
  }

  if(!isDefined(level.var_47dbf341b5d1d5b5[activityname])) {
    return;
  }

  foreach(var_7e8bcf04e90880d8 in level.var_47dbf341b5d1d5b5) {
    if(activityname == var_7e8bcf04e90880d8.name && isDefined(var_7e8bcf04e90880d8.var_795b0e4689c6165e)) {
      foreach(player in players) {
        if(player.var_8c5067d0870248c8 != var_7e8bcf04e90880d8.var_795b0e4689c6165e) {
          player.var_8c5067d0870248c8 = var_7e8bcf04e90880d8.var_795b0e4689c6165e;
          player thread ob_story_mission_utils::function_9d7c461c00f2f588(var_7e8bcf04e90880d8.var_795b0e4689c6165e, noscreenfx);
        }

        squad = teams::function_72b89edf6b47c40a(player);

        if(isDefined(squad)) {
          squad.var_8c5067d0870248c8 = var_7e8bcf04e90880d8.var_795b0e4689c6165e;
        }
      }

      return;
    }
  }
}

function private function_2806f81fa2ea8071() {
  iprintln("DEV start points menu opened");

  foreach(player in level.players) {
    player setclientomnvar("ui_disable_scoreboard", 1);
    player setclientomnvar("ui_disable_wheel_widgets", 1);
  }

  level.var_b69c74a8c957053a = spawnStruct();
  level.var_b69c74a8c957053a.var_f86cff22b86f0047 = spawnStruct();
  level.var_b69c74a8c957053a.var_7c80023d124dced6 = spawnStruct();
  level.var_b69c74a8c957053a.var_c44254d8e64ec9c8 = spawnStruct();
  level.var_b69c74a8c957053a.var_a552931437911c3e = spawnStruct();

  foreach(player in level.players) {
    player val::set("ob_sm_display_starts", "freezecontrols", 1);
    player val::set("ob_sm_display_starts", "damage", 0);
    player scripted_widgets::create("dev_start_menu_input", "scripted_widget_input_handler_sm_debug_starts");
    player thread function_df710e59a5c4e5a9("start_point_up_press", 1, level.var_b69c74a8c957053a.var_f86cff22b86f0047);
    player thread function_df710e59a5c4e5a9("start_point_up_release", 0, level.var_b69c74a8c957053a.var_f86cff22b86f0047);
    player thread function_df710e59a5c4e5a9("start_point_down_press", 1, level.var_b69c74a8c957053a.var_7c80023d124dced6);
    player thread function_df710e59a5c4e5a9("start_point_down_release", 0, level.var_b69c74a8c957053a.var_7c80023d124dced6);
    player thread function_df710e59a5c4e5a9("start_point_cancel_release", 1, level.var_b69c74a8c957053a.var_c44254d8e64ec9c8);
    player thread function_df710e59a5c4e5a9("start_point_confirm_release", 1, level.var_b69c74a8c957053a.var_a552931437911c3e);
  }

  function_74a5d753c2addf3b();

  elems = dev_mp::start_list_menu();
  title = dev_mp::create_start("Selected Start:", -1);
  title.color = (1, 1, 1);
  strings = [];
  activitynames = [[level.var_8b324f76eefee199]]();

  foreach(actname in activitynames) {
    strings[strings.size] = "[" + actname + "]";
  }

  activitynames[activitynames.size] = "cancel";
  strings[strings.size] = "[cancel]";
  selected = activitynames.size - 1;
  up_pressed = 0;
  down_pressed = 0;
  var_30e02d7597b2de2b = 0;
  var_2a92ba1bab6cc7b4 = function_1737d21aae7148d2();

  while(selected > 0) {
    if(activitynames[selected] == var_2a92ba1bab6cc7b4) {
      var_30e02d7597b2de2b = 1;
      break;
    }

    selected--;
  }

  if(!var_30e02d7597b2de2b) {
    selected = activitynames.size - 1;
  }

  dev_mp::start_list_settext(elems, strings, selected);
  old_selected = selected;
  last_presstime = 0;

  while(true) {
    if(old_selected != selected) {
      dev_mp::start_list_settext(elems, strings, selected);
      old_selected = selected;
    }

    if(gettime() - last_presstime > 150) {
      up_pressed = 0;
      down_pressed = 0;
    }

    if(!up_pressed) {
      if(level.var_b69c74a8c957053a.var_f86cff22b86f0047.pressed) {
        up_pressed = 1;
        last_presstime = gettime();
        selected--;
      }
    } else if(!level.var_b69c74a8c957053a.var_f86cff22b86f0047.pressed) {
      up_pressed = 0;
    }

    if(!down_pressed) {
      if(level.var_b69c74a8c957053a.var_7c80023d124dced6.pressed) {
        down_pressed = 1;
        last_presstime = gettime();
        selected++;
      }
    } else if(!level.var_b69c74a8c957053a.var_7c80023d124dced6.pressed) {
      down_pressed = 0;
    }

    if(selected < 0) {
      selected = activitynames.size - 1;
    }

    if(selected >= activitynames.size) {
      selected = 0;
    }

    if(level.var_b69c74a8c957053a.var_c44254d8e64ec9c8.pressed) {
      dev_mp::start_display_cleanup(elems, title);
      break;
    }

    if(level.var_b69c74a8c957053a.var_a552931437911c3e.pressed) {
      activityname = activitynames[selected];

      if(activityname == "cancel") {
        dev_mp::start_display_cleanup(elems, title);
        break;
      }

      dev_mp::start_display_cleanup(elems, title);

      if(isfunction(level.var_b6c6978dacab8f7b)) {
        thread[[level.var_b6c6978dacab8f7b]]([activityname]);
      }

      foreach(player in level.players) {
        player setclientomnvar("ui_disable_scoreboard", 0);
        player setclientomnvar("ui_disable_wheel_widgets", 0);
      }

      break;
    }

    waitframe();
  }

  function_b728eac9eda48ad5();

  foreach(player in level.players) {
    player scripted_widgets::destroy("dev_start_menu_input");
    player notify(#"hash_56f1edfb43a3f4f9");
    player val::reset_all("ob_sm_display_starts");
    player setclientomnvar("ui_disable_scoreboard", 0);
    player setclientomnvar("ui_disable_wheel_widgets", 0);
  }

  level.var_b69c74a8c957053a = undefined;
}

function function_e1170951b62312fc(players, activityname, text) {
  if(!isDefined(text)) {
    text = "<dev string:x2791>";
  }

  assert(isarray(players));

  if(!isstring(activityname)) {
    return;
  }

  cleanup = [];

  foreach(player in players) {
    hudelem = newclienthudelem(player);
    hudelem.alignx = "<dev string:x279e>";
    hudelem.aligny = "<dev string:x26d5>";
    hudelem.x = 320;
    hudelem.y = 270;
    hudelem.foreground = 1;
    hudelem.color = (1, 0.5, 0.3);
    hudelem.fontscale = 2;
    hudelem setdevtext(text + activityname + "<dev string:x27a5>");
    cleanup[cleanup.size] = hudelem;
  }

  wait 4;

  foreach(hudelem in cleanup) {
    if(isDefined(hudelem)) {
      hudelem destroy();
    }
  }
}

function function_47bf608e051b3a94(struct) {
  struct.var_c58c73b693c2719b = undefined;
  struct.groupid = undefined;
}

function private function_aeb4e7dceebb2f7e(hint_ref) {
  if(!isDefined(level.var_5847daec28125178[hint_ref])) {
    assertmsg("<dev string:x27a9>" + hint_ref + "<dev string:x27bd>");
    return 0;
  }

  return self getplayerdata(level.var_6f9b00680ed002d8, "hintsSeen", level.var_5847daec28125178[hint_ref]);
}

function private function_a5880170e841eeaa(hint_ref, seen) {
  self notify(#"hash_38655a615438a559");
  self endon(#"hash_38655a615438a559");
  self endon(#"disconnect");

  if(!isDefined(level.var_5847daec28125178[hint_ref])) {
    assertmsg("<dev string:x27a9>" + hint_ref + "<dev string:x27bd>");
    return;
  }

  self setplayerdata(level.var_6f9b00680ed002d8, "hintsSeen", level.var_5847daec28125178[hint_ref], seen);
  waitframe();
  self function_432458e83a394206(3);
}

function private function_edcecad6b701177a(params) {
  if(isPlayer(self)) {
    foreach(key, index in level.var_5847daec28125178) {
      thread function_a5880170e841eeaa(key, 0);
    }
  }
}

function private function_65b2157eb711327c(name) {
  if(!isPlayer(self)) {
    return 1;
  }

  if(!getdvarint(@ "hash_70e0b48e9ed1fb6f", 0)) {
    return 1;
  }

  if(!isstring(name)) {
    return 1;
  }

  index = level.var_79b3a496addf34e1[tolower(name)];

  if(!isDefined(index)) {
    return 1;
  }

  return self getplayerdata(level.var_6f9b00680ed002d8, "cinematicSeen", index);
}

function private function_74584d38b8df92d0(name, seen) {
  self notify(#"hash_9372d108386dad1");
  self endon(#"hash_9372d108386dad1");

  if(!isPlayer(self)) {
    return;
  }

  self endon(#"disconnect");

  if(!isstring(name)) {
    return;
  }

  index = level.var_79b3a496addf34e1[tolower(name)];

  if(!isDefined(index)) {
    return;
  }

  self setplayerdata(level.var_6f9b00680ed002d8, "cinematicSeen", index, seen);
  waitframe();
  self function_432458e83a394206(3);
}

function private function_d936871d2ff088cb(params) {
  foreach(name, index in level.var_79b3a496addf34e1) {
    thread function_74584d38b8df92d0(name, 0);
  }
}

function private function_77cc2e7dc69b921e(sceneroot, sceneplay) {
  if(!sceneroot.scenedata.scenescriptbundle.bool_skippable) {
    return true;
  }

  if(!sceneplay.hasplayers) {
    return true;
  }

  var_26c39e21f22efcb3 = getdvarint(@ "hash_70e0b48e9ed1fb6f", 0);

  if(!var_26c39e21f22efcb3) {
    return true;
  }

  var_32fbe678a0bfe2e6 = sceneroot.script_scenescriptbundle;
  var_287d1eb59659426e = 0;
  var_fe8f20474765c1e4 = 0;

  foreach(sceneobject in sceneroot.scenedata.sceneobjectdata) {
    if(isPlayer(sceneobject.entity)) {
      var_287d1eb59659426e++;

      if(sceneobject.entity function_65b2157eb711327c(var_32fbe678a0bfe2e6)) {
        var_fe8f20474765c1e4++;
      }

      continue;
    }

    if(sceneobject.sceneobject.variant_type == "Types_XCam") {
      var_287d1eb59659426e = 0;
      var_fe8f20474765c1e4 = 0;

      foreach(player in level.players) {
        if(!isPlayer(player)) {
          continue;
        }

        var_287d1eb59659426e++;

        if(player function_65b2157eb711327c(var_32fbe678a0bfe2e6)) {
          var_fe8f20474765c1e4++;
        }
      }

      break;
    }
  }

  if(var_26c39e21f22efcb3 == 1 && var_fe8f20474765c1e4 == 0 || var_26c39e21f22efcb3 == 2 && var_fe8f20474765c1e4 < var_287d1eb59659426e) {
    return false;
  }

  return true;
}

function private function_39b9cb4bb7b86536(sceneroot, sceneplay) {
  if(!sceneroot.scenedata.scenescriptbundle.bool_skippable) {
    return;
  }

  if(!sceneplay.hasplayers) {
    return;
  }

  var_32fbe678a0bfe2e6 = sceneroot.script_scenescriptbundle;

  foreach(sceneobject in sceneroot.scenedata.sceneobjectdata) {
    if(isPlayer(sceneobject.entity)) {
      sceneobject.entity thread function_74584d38b8df92d0(var_32fbe678a0bfe2e6, 1);
      continue;
    }

    if(sceneobject.sceneobject.variant_type == "Types_XCam") {
      foreach(player in level.players) {
        player thread function_74584d38b8df92d0(var_32fbe678a0bfe2e6, 1);
      }

      break;
    }
  }
}

function private function_5999b072e034a785() {
  return % "hash_a0cd80b29aaf0a3";
}

function private function_d7c97fb472078b4b(player) {
  if(player && player.var_c6059f9f285eb6f0) {
    return true;
  }

  return false;
}

function private function_2299ea8a7da91728() {
  telemetry_data = [];
  var_53cf9c1b0c8caa1 = function_b58a2fbfcf3b1ec4();

  if(!var_53cf9c1b0c8caa1) {
    var_2ecb0ace7a19551 = supers_mp::getcurrentsuper().staticdata.ref ?? #"";
    var_be29098e0904a3e7 = supers_mp::getcurrentsuper(#"tactical").staticdata.ref ?? #"";
    var_e9784982091ed78e = laststand::function_7072b516e6cffb7c();
    var_61049c84782d521b = utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_20f154cc7ce486fe") ?? #"";
    telemetry_data = ["super_ability", var_2ecb0ace7a19551, "minor_ability", var_be29098e0904a3e7, "self_revives", var_e9784982091ed78e, "combat_rating", var_61049c84782d521b];

    if(isarray(self.var_dca458d5323eaa16)) {
      if(isDefined(self.var_dca458d5323eaa16[#"health_upgrade"])) {
        telemetry_data = arraycombine(telemetry_data, ["skill_health_upgrade", self.var_dca458d5323eaa16[#"health_upgrade"]]);
      }

      if(isDefined(self.var_dca458d5323eaa16[#"armor_upgrade"])) {
        telemetry_data = arraycombine(telemetry_data, ["skill_armor_upgrade", self.var_dca458d5323eaa16[#"armor_upgrade"]]);
      }

      if(isDefined(self.var_dca458d5323eaa16[#"move_speed_upgrade"])) {
        telemetry_data = arraycombine(telemetry_data, ["skill_speed_upgrade", self.var_dca458d5323eaa16[#"move_speed_upgrade"]]);
      }

      if(isDefined(self.var_dca458d5323eaa16[#"damage_upgrade"])) {
        telemetry_data = arraycombine(telemetry_data, ["skill_damage_upgrade", self.var_dca458d5323eaa16[#"damage_upgrade"]]);
      }

      if(isDefined(self.var_dca458d5323eaa16[#"equipment_hound"])) {
        telemetry_data = arraycombine(telemetry_data, ["skill_equipment_hound", self.var_dca458d5323eaa16[#"equipment_hound"]]);
      }
    }
  }

  return telemetry_data;
}

function private function_b61c2868056fd497(player) {
  result = {};
  result.var_27fd0d2a449557bf = player.var_27fd0d2a449557bf;
  result.var_755ed09478df002 = player.var_755ed09478df002;

  if(player.vehicle && player.var_420a3b8802c6905e) {
    result.var_755ed09478df002 = player.var_420a3b8802c6905e;
  }

  return result;
}

function function_cead8d397ba3841b(timeoutendnotify, clearnotify) {
  destination = undefined;
  var_81b3e02be8bba6f0 = undefined;
  squad = teams::function_72b89edf6b47c40a(self);

  if(isarray(squad.players)) {
    var_5a9a3ba4ce3deac = sortbydistance(squad.players, self.origin);

    foreach(squadplayer in var_5a9a3ba4ce3deac) {
      if(squadplayer.sessionstate != "playing") {
        continue;
      }

      if(level.var_bb86f77304f193c4.var_96de51e7c7623219 && squadplayer != self) {
        var_92b35d9896c198c = region_difficulty_manager::function_e95a73996d4d3229(squadplayer.origin);

        if(var_92b35d9896c198c != self.var_9a977a42fb54bd86) {
          continue;
        }
      }

      if(squadplayer.var_27fd0d2a449557bf) {
        if(!squadplayer.oob) {
          destination = function_b61c2868056fd497(squadplayer);
          break;
        }

        if(!var_81b3e02be8bba6f0) {
          var_81b3e02be8bba6f0 = function_b61c2868056fd497(squadplayer);
        }
      }
    }
  }

  if(var_81b3e02be8bba6f0 && !destination) {
    destination = var_81b3e02be8bba6f0;
  }

  var_27fd0d2a449557bf = destination.var_27fd0d2a449557bf;
  var_755ed09478df002 = destination.var_755ed09478df002;

  if(var_27fd0d2a449557bf) {
    var_27fd0d2a449557bf = namespace_d09a185ed4e90d62::function_b2a877843ebea2a5(var_27fd0d2a449557bf, self);
    var_27fd0d2a449557bf = namespace_d09a185ed4e90d62::function_d7465d10fe54d67(var_27fd0d2a449557bf);

    if(!var_755ed09478df002) {
      var_755ed09478df002 = (0, 0, 0);
    }

    var_755ed09478df002 = vectorNormalize(var_755ed09478df002);
    var_ea72e06df273cb1d = (var_755ed09478df002[0], var_755ed09478df002[1], 0);
    waterheight = getwaterheightatlocation(var_27fd0d2a449557bf);

    if(var_27fd0d2a449557bf[2] < waterheight) {
      var_27fd0d2a449557bf = (var_27fd0d2a449557bf[0], var_27fd0d2a449557bf[1], waterheight);
    }

    thread teleport_player_in_bounds_stream_wait();
    angles = (0, vectortoangles(var_ea72e06df273cb1d * -1)[1], 0);
    coop::teleport_player(self, {
      #angles: angles, #origin: var_27fd0d2a449557bf
    }, 1);
    outofbounds::clearoob(self, 0);

    if(self.var_e39ecdb6e8092826 && self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba) {
      if(utility::issharedfuncdefined(#"mutant_injection", #"hash_4bfddcf91d41bf20")) {
        self[[utility::getsharedfunc(#"mutant_injection", #"hash_4bfddcf91d41bf20")]](self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.allows, 0);
      }
    }

    return;
  }

  self kill();
}

function private teleport_player_in_bounds_stream_wait() {
  self notify(#"hash_cb7f12719b4dda18");
  self endon(#"hash_cb7f12719b4dda18");
  assert(isPlayer(self));
  self endon(#"disconnect");
  coop::player_fade_with_shader(1, 0);
  val::set("teleport_player_in_bounds_stream_wait", "damage", 0);
  val::set("teleport_player_in_bounds_stream_wait", "ignoreme", 1);
  val::set("teleport_player_in_bounds_stream_wait", "freezecontrols", 1);
  val::set("teleport_player_in_bounds_stream_wait", "allow_movement", 0);
  utility::players_stream_wait([self], 1);
  val::reset_all("teleport_player_in_bounds_stream_wait");
  coop::player_fade_with_shader(0, 0.5);
}

function function_86ef6f9996499233() {
  self notify(#"hash_68b42b186808df0a");
  self endon(#"hash_68b42b186808df0a");
  assert(isPlayer(self));
  player = self;
  player endon(#"death_or_disconnect");

  while(true) {
    if(player.sessionstate == "playing" && !player.oob && player isonground() && !isDefined(player getlinkedparent()) && !player utility::ent_flag("scene_active")) {
      player.var_27fd0d2a449557bf = player.origin;
      player.var_755ed09478df002 = player getvelocity();
    }

    wait randomfloatrange(1, 2);
  }
}

function private function_dc06e1059093b7ea() {
  if(level.var_a3c598cb6d49cbcd) {
    return;
  }

  if(level.var_bb86f77304f193c4) {
    var_89604269ae418b = level.var_bb86f77304f193c4.overtimesettings;
  }

  if(!isDefined(var_89604269ae418b)) {
    var_89604269ae418b = {};
  }

  var_89604269ae418b.var_8c5cc9af3baff2fb = getdvarint(@ "hash_a86b7a32fdb689d2", var_89604269ae418b.overtimeenabled ?? 0) == 1;

  if(!var_89604269ae418b.var_8c5cc9af3baff2fb) {
    return;
  }

  level.var_a3c598cb6d49cbcd = {};
  var_a3c598cb6d49cbcd = level.var_a3c598cb6d49cbcd;
  var_a3c598cb6d49cbcd.var_a413cd9733d02b97 = getdvarint(@ "hash_69864e95509992b0", var_89604269ae418b.overtimetime ?? 30);
  var_a3c598cb6d49cbcd.var_d12598e91b6083d = var_89604269ae418b.damageenabled;
  var_a3c598cb6d49cbcd.var_5d0b296c95ee1fbe = var_89604269ae418b.coughenabled;
  var_a3c598cb6d49cbcd.var_9695602532b6330a = var_89604269ae418b.effectsenabled;

  if(var_a3c598cb6d49cbcd.var_d12598e91b6083d == 1) {
    var_a3c598cb6d49cbcd.var_1532ab9316e76760 = getdvarint(@ "hash_8e3b991e019407c5", var_89604269ae418b.startdamage ?? 10);
    var_a3c598cb6d49cbcd.var_2aea3067472baf01 = getdvarint(@ "hash_49155b4b37ae9f4a", var_89604269ae418b.enddamage ?? 10);
    var_a3c598cb6d49cbcd.var_caf341eecd74a230 = getdvarfloat(@ "hash_240a30725733299f", var_89604269ae418b.ramptime ?? 20);
    var_a3c598cb6d49cbcd.var_521ef154231d433b = getdvarfloat(@ "hash_fd8e570aa79d6e54", var_89604269ae418b.ticktime ?? 1);
  }

  if(var_a3c598cb6d49cbcd.var_5d0b296c95ee1fbe == 1) {
    var_a3c598cb6d49cbcd.var_b2db66e0e19d121 = getdvarint(@ "hash_2dd8ea53026ea806", var_89604269ae418b.coughchance ?? 20);
    var_a3c598cb6d49cbcd.var_901bbf37b8e1d668 = getdvarfloat(@ "hash_5737ecef82693f67", var_89604269ae418b.coughcooldown ?? 5);
  }

  if(var_a3c598cb6d49cbcd.var_9695602532b6330a == 1) {
    var_a3c598cb6d49cbcd.var_e212ec474ea59c10 = var_89604269ae418b.shellshockref;
    var_a3c598cb6d49cbcd.var_9e69006fbbf21bdb = var_89604269ae418b.shellshockduration ?? 7;
    var_a3c598cb6d49cbcd.var_15b46f12b1ddc60a = var_89604269ae418b.var_4d10fe12a5ebb13a == 1;
    var_a3c598cb6d49cbcd.var_3fcd7a9ca9495e87 = var_89604269ae418b.var_fe62232fe38abf95 == 1;
  }
}

function private function_ed9135365efab59b() {
  if(!level.var_a3c598cb6d49cbcd) {
    return;
  }

  level.var_a3c598cb6d49cbcd callback::add("player_entered_overtime_damage", &function_fba8354609fecb7);
  level.var_a3c598cb6d49cbcd callback::add("player_exited_overtime_damage", &function_26dfac6b30060825);
  level.var_a3c598cb6d49cbcd thread function_8a8ca509d0daaa76();
}

function private function_fba8354609fecb7(params) {
  player = params.player;

  if(self.var_e212ec474ea59c10 && self.var_9e69006fbbf21bdb && utility::issharedfuncdefined(#"player", #"shellshock")) {
    player[[utility::getsharedfunc(#"player", #"shellshock")]](self.var_e212ec474ea59c10, #"gas", self.var_9e69006fbbf21bdb);
  }

  if(self.var_15b46f12b1ddc60a || self.var_3fcd7a9ca9495e87) {
    var_9e6c61f06d68f6d9 = region_difficulty_manager::function_dc53171229eb2097(region_difficulty_manager::function_e95a73996d4d3229(player.origin));
    var_ef19168aca17d772 = "difficulty5";
    var_d3ca9e567a0d1511 = {
      #new_difficulty: var_ef19168aca17d772, #var_705eae6dbfaf5fad: var_9e6c61f06d68f6d9, #player: player
    };
  }

  if(self.var_15b46f12b1ddc60a) {
    thread region_difficulty_manager::function_aec1065e06c4336e(var_d3ca9e567a0d1511);
  }

  if(self.var_3fcd7a9ca9495e87) {
    thread region_difficulty_manager::function_b1af95c2d8f522c7(var_d3ca9e567a0d1511);
  }
}

function private function_26dfac6b30060825(params) {
  player = params.player;

  if(self.var_e212ec474ea59c10 && self.var_9e69006fbbf21bdb && utility::issharedfuncdefined(#"player", #"shellshock")) {
    player[[utility::getsharedfunc(#"player", #"stopshellshock")]]();
  }

  if(self.var_15b46f12b1ddc60a || self.var_3fcd7a9ca9495e87) {
    var_9e6c61f06d68f6d9 = region_difficulty_manager::function_dc53171229eb2097(region_difficulty_manager::function_e95a73996d4d3229(player.origin));
    var_ef19168aca17d772 = "difficulty5";
    var_d3ca9e567a0d1511 = {
      #new_difficulty: var_9e6c61f06d68f6d9, #var_705eae6dbfaf5fad: var_ef19168aca17d772, #player: player
    };
  }

  if(self.var_15b46f12b1ddc60a) {
    thread region_difficulty_manager::function_aec1065e06c4336e(var_d3ca9e567a0d1511);
  }

  if(self.var_3fcd7a9ca9495e87) {
    thread region_difficulty_manager::function_b1af95c2d8f522c7(var_d3ca9e567a0d1511);
  }
}

function private function_3f080e8eff225196(params) {
  if(!isDefined(params.player)) {
    return 0;
  }

  player = params.player;

  if(isDefined(level.var_b5c6c8dd795d5519)) {
    return [[level.var_b5c6c8dd795d5519]](params);
  }

  var_6406b411db6be5c4 = isalive(player) && !player.var_b7437a2d0279e0ac;
  return var_6406b411db6be5c4;
}

function private function_8a8ca509d0daaa76() {
  level endon(#"game_ended");
  var_786baafee0050f49 = self.var_1532ab9316e76760;
  tick_time = self.var_521ef154231d433b;
  var_578d71b7c00fc4ba = min(self.var_1532ab9316e76760, self.var_2aea3067472baf01);
  var_6a02108301e17dc = max(self.var_1532ab9316e76760, self.var_2aea3067472baf01);

  if(self.var_caf341eecd74a230 > 0) {
    var_8016a7d304b7815c = (self.var_2aea3067472baf01 - self.var_1532ab9316e76760) * tick_time / self.var_caf341eecd74a230;
  }

  if(!isDefined(var_8016a7d304b7815c)) {
    var_8016a7d304b7815c = 0;
  }

  while(true) {
    foreach(player in level.players) {
      params = {
        #player: player
      };
      var_178caee86648dbab = function_3f080e8eff225196(params);
      var_2e9bd5dd445936a5 = player getentitynumber();

      if(var_178caee86648dbab) {
        if(!self.var_a8910f13c700fd2f[var_2e9bd5dd445936a5]) {
          self.var_a8910f13c700fd2f[var_2e9bd5dd445936a5] = 1;
          callback::callback("player_entered_overtime_damage", params);
        }
      } else {
        if(self.var_a8910f13c700fd2f[var_2e9bd5dd445936a5]) {
          self.var_a8910f13c700fd2f[var_2e9bd5dd445936a5] = 0;
          callback::callback("player_exited_overtime_damage", params);
        }

        continue;
      }

      if(!isalive(player) || player.plotarmor) {
        continue;
      }

      dflags = 4194304;
      player dodamage(int(var_786baafee0050f49), player.origin, player, undefined, "MOD_TRIGGER_HURT", undefined, "none", undefined, dflags);
      player armor::damagearmor(int(var_786baafee0050f49), undefined, player, "MOD_TRIGGER_HURT");

      if(randomint(100) < self.var_b2db66e0e19d121) {
        function_6104e81286096d0(player);
      }
    }

    var_786baafee0050f49 = clamp(var_786baafee0050f49 + var_8016a7d304b7815c, var_578d71b7c00fc4ba, var_6a02108301e17dc);
    wait tick_time;
  }
}

function private function_6104e81286096d0(player) {
  level endon(#"game_ended");
  self endon(#"death");

  if(!player player::isreallyalive()) {
    return;
  }

  if(player.isjuggernaut) {
    return;
  }

  if(gettime() < player.var_810cbb89b17399a4) {
    return;
  }

  player.var_810cbb89b17399a4 = gettime() + self.var_901bbf37b8e1d668;

  if(!isai(player)) {
    player playsoundtoplayer(#"gas_player_cough", player, player);
  }

  var_553ba779c31e442 = player function_f0194b512d8d650c();
  var_8d27e0901584cdf7 = randomint(game["dialogue"][var_553ba779c31e442].size);
  coughsoundalias = game["dialogue"][var_553ba779c31e442][var_8d27e0901584cdf7];
  player playSound(coughsoundalias, player, player);
}

function private function_f0194b512d8d650c() {
  var_553ba779c31e442 = "allies_male_cough";
  defaultoperatorteam = operator::function_1e32019139bf7206();

  if(defaultoperatorteam == "axis") {
    if(operator::isfemale()) {
      var_553ba779c31e442 = "axis_female_cough";
    } else {
      var_553ba779c31e442 = "axis_male_cough";
    }
  } else if(operator::isfemale()) {
    var_553ba779c31e442 = "allies_female_cough";
  } else {
    var_553ba779c31e442 = "allies_male_cough";
  }

  return var_553ba779c31e442;
}

function function_8a0b0cc1f79811af(slot) {
  superref = supers_mp::getcurrentsuperref(slot);
  self setclientomnvar("ui_ob_upgrade_splash_type", 0);
  self setclientomnvar("ui_ob_upgrade_splash_asset_index", level.superglobals.staticsuperdata[superref].id + 1);
  namespace_7d05876ef5beb3c6::function_53a940c51aeaf9ad();
  self waittill(#"upgradesplashhide");
  namespace_7d05876ef5beb3c6::function_e6f0b39659b32a01();
}

function function_7684428f2ac101cb() {
  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["kills"])) {
      self.leaderboarddata["kills"] = self.leaderboarddata["kills"] + 1;
    }

    if(isDefined(level.leaderboardfunc["kills"])) {
      [[level.leaderboardfunc["kills"]]](self, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x2806>");

    if(isDefined(self.pers["kills"])) {
      self.pers["kills"] = self.pers["kills"] + 1;
    }
  }

  self.kills = self.pers["kills"];
  stats::setextrascore0(self.pers["telemetry"].var_4b94a5f78a1af15c);
  stats::setextrascore1(self.pers["telemetry"].var_20493845b7cc4a40);
}

function function_3a18e9c58b507939() {
  stats::setextrascore2(self.pers["telemetry"].contracts_completed);
}

function function_bbbbcc328c957e78() {
  stats::setextrascore3(self.pers["telemetry"].activities_completed);
}

function function_2c2ba98432629961() {
  stats::setextrascore4(self.pers["telemetry"].var_1ce4b4cdb26ab236);
}

function function_332da4f77cda494() {
  stats::function_fe615555f60e88b9((utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_20f154cc7ce486fe") ?? 1) - 1);
}

function function_82226ec4c6925388(player, var_651fca0a85f7702f) {
  var_9f8ead27d4440432 = player.pers["firstConnectTime"] ?? 0;

  if(var_9f8ead27d4440432 < game["startTimeFromMatchStart"]) {
    var_9f8ead27d4440432 = game["startTimeFromMatchStart"];
  }

  timeplayed = (gettime() - var_9f8ead27d4440432) / 1000;
  timeplayed = min(timeplayed, getdvarint(@ "hash_a7dfb8ddbbbe7b83", 3000));
  playerscore = player gamelogic_mp::calculatematchbonus(var_651fca0a85f7702f ? #"win" : #"loss", timeplayed);
  player gamelogic_mp::givematchbonus(var_651fca0a85f7702f ? "win" : "loss", playerscore);
  player.matchbonus = playerscore;
  player gamelogic_mp::calculateweaponmatchbonus(timeplayed);
  player.var_5e3fe087595f4105 = 1;
}

function private function_1c2edc817fcecd9f(weapon) {
  return weapon.basename == "sat_me_ballisticknife_mp";
}

function function_ed184ddd925f8bb7(params) {
  if(!isPlayer(self)) {
    return;
  }

  foreach(var_5ff959d4abc65644 in level.var_5ff959d4abc65644) {
    foreach(bundle in var_5ff959d4abc65644) {
      if(isstruct(bundle)) {
        utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", bundle.skillref);
      }
    }
  }

  self.var_1db23e0735771ec5 = 0;
  self.var_38cdb896b8360654 = 0;
  self.var_bebfa3d6ed66382e = undefined;

  if(self.var_dca458d5323eaa16) {
    self.skilltracks = [];
  } else {
    self.var_9432219327bb75a3 = [];
  }

  ob_story_mission_utils::function_3b9c5aa009cba304("classtable_sat_ob_nightmare_dev", int(params[0]), 4, undefined, undefined, 1, 1, 1);
}

function private function_f21ae3809399440(weapon) {
  if(weaponmetadata::function_8ebb73e054860e6f(weapon)) {
    return 1;
  }

  switch (weapon.basenamehash) {
    case % "sat_me_nashiraexotic_mp":
    case % "sat_me_shockbaton_mp":
    case % "sat_me_knife_mp":
    case % "sat_me_ballisticknife_mp":
    case % "sat_me_saiph_mp":
    case % "sat_me_maru_mp":
    case % "sat_me_castor_mp":
    case % "sat_me_nashira_mp":
      return 1;
    default:
      return 0;
  }
}

function function_f8c8e746921a184f() {
  if(self.var_77fecdad95537975) {
    return 1;
  }

  if(isDefined(self.rescueTokenBalance)) {
    return self.rescueTokenBalance;
  }

  rescueTokenLootID = getscriptbundlefieldvalue(%"consumable:sat_ob_rescue_token", #"lootid");
  var_cde1d02c5741d1ef = self getplayerdata("common", "rescueTokenLootID");

  if(getdvarint(@ "hash_9c89e9f794f09bf0", 1) && var_cde1d02c5741d1ef != rescueTokenLootID) {
    return 0;
  }

  self.rescueTokenBalance = self getplayerdata("common", "rescueTokenBalance");
  return self.rescueTokenBalance;
}

function private function_ce69adb2648e06a8(weapon, list) {
  assert(list);
  assert(isweapon(weapon));
  weaponname = getweaponbasename(weapon);

  foreach(var_3a0fc6fdc44c64cc in list) {
    if(weaponname == var_3a0fc6fdc44c64cc.var_3a0fc6fdc44c64cc) {
      return true;
    }
  }

  return false;
}

function function_101eeee7792fd5c8(used) {
  if(used) {
    self setclientomnvar("ui_ob_power_tier", namespace_cfae64f3a0392b9e::function_6d4cdb24ee2c66c0());

    if(self.var_77fecdad95537975) {
      self setplayerdata("common", "rescueTokenBalance", 0);
      self.var_77fecdad95537975 = undefined;
      var_c453b6b761894b40 = 1;
    } else {
      rescueTokenLootID = getscriptbundlefieldvalue(%"consumable:sat_ob_rescue_token", #"lootid");
      var_cde1d02c5741d1ef = self getplayerdata("common", "rescueTokenLootID");

      if(var_cde1d02c5741d1ef != rescueTokenLootID) {
        logstring("[OB_PERSIST] Player had an invalid rescue token loot ID in their player data. Expected: " + rescueTokenLootID + ", Actual: " + var_cde1d02c5741d1ef);

        if(getdvarint(@ "hash_9c89e9f794f09bf0", 1)) {
          return 0;
        }
      }

      aeeventname = #"ob_rescue_token_used";
      aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
      eventparams = [];
      eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"version")] = 1;
      self function_2e45314624fdfdb8(aeeventid, eventparams);
      rescueTokenBalance = self getplayerdata("common", "rescueTokenBalance");
      self setplayerdata("common", "rescueTokenLootID", 0);
      self setplayerdata("common", "rescueTokenBalance", max(rescueTokenBalance - 1, 0));
      var_c453b6b761894b40 = 0;
    }

    self dlog_recordplayerevent("dlog_event_ob_player_rescue_token_used", ["matchtime_ms", gettime() ?? -1, "level", maxint(255, self.powertier ?? 0), "balance", maxint(255, function_f8c8e746921a184f() ?? 0), "ingame_loot", var_c453b6b761894b40 ? 1 : 0, "playlist_name", getplaylistname() ?? ""]);
    behavior = getdvarint(@ "hash_3ee416320843a945", 2);
    logstring("[OB_PERSIST] Finalized player " + (self.name ?? "") + " with behavior " + behavior + " due to using a rescue token.");
    namespace_dc6122bf4abd5dcc::function_fb68f5b81171bdb0(self, behavior);
  } else {
    behavior = getdvarint(@ "hash_f3d1ed658ba197eb", 0);
    logstring("[OB_PERSIST] Finalized player " + (self.name ?? "") + " with behavior " + behavior + " due to not using a rescue token.");
    namespace_dc6122bf4abd5dcc::function_fb68f5b81171bdb0(self, behavior);
  }

  self.var_6c2982c1a050d76a = 1;
  var_25fb274a1071fb6e = 0;
  squadmembers = squad_utility::getsquadmembers(undefined, 0);

  foreach(player in squadmembers) {
    if(!player.var_6c2982c1a050d76a && player function_f8c8e746921a184f()) {
      var_25fb274a1071fb6e = 1;
      break;
    }
  }

  foreach(player in squadmembers) {
    player setclientomnvar("ui_ob_squad_has_rescue_tokens", var_25fb274a1071fb6e);
  }

  return used;
}

function private function_a6478a93b711a8f(params) {
  attacker = params.eattacker;

  if(!isPlayer(attacker) && !isPlayer(attacker.owner)) {
    return params.idamage;
  }

  if(!supers_mp::function_4ae7eb52b7c57b(params.objweapon) && !params.einflictor.superref) {
    return params.idamage;
  }

  multiplier = level.var_bb86f77304f193c4.var_54fe9ffb47ebdeb4;

  if(multiplier) {
    return (params.idamage * multiplier);
  }

  return params.idamage;
}

function function_aae50a9de45f694a(params) {
  if(!isPlayer(self)) {
    return;
  }

  self setclientomnvar(o "hash_f898b926f28a3acc", self.var_ed1c1b178bc1175b ?? 0);
  squadmembers = squad_utility::getsquadmembers(undefined, 0);

  foreach(var_4a1f4484a4b2ade7 in squadmembers) {
    foreach(member2 in squadmembers) {
      var_4a1f4484a4b2ade7 setclientomnvar(hashcat(o "hash_ac5331d18c6af71f", member2.sessionuimemberindex), member2.var_ed1c1b178bc1175b ?? 0);
    }
  }
}

function private function_48aff000e13c7d2c(streakinfo) {
  return streakinfo.streakname == "rcxd" || streakinfo.streakname == "remote_robot";
}

function private function_bfe775be7afd0a53(streakinfo) {
  if(function_48aff000e13c7d2c(streakinfo)) {
    val::set("ob_killstreakDeploy", "ignoreme", 1);
    val::set("ob_killstreakDeploy", "damage", 0);
  }
}

function private function_f4d1a1d65c62c9bb(streakinfo) {
  if(!function_48aff000e13c7d2c(streakinfo)) {
    return;
  }

  self notify(#"hash_3daffa395f1c0ff2");
  self endon(#"death_or_disconnect");
  self endon(#"hash_3daffa395f1c0ff2");
  var_2a058c774d141673 = getdvarfloat(@ "hash_ce87fe7875b267e3", 1);

  if(var_2a058c774d141673 > 0) {
    wait var_2a058c774d141673;
  }

  val::reset_all("ob_killstreakDeploy");
}

function private function_ecfac372a50af16a(params) {
  var_9e140b4551a552fb = [];

  foreach(scriptable in self.linkedchildren) {
    if(scriptable getscriptableisloot()) {
      var_9e140b4551a552fb[var_9e140b4551a552fb.size] = scriptable;
    }
  }

  foreach(scriptable in var_9e140b4551a552fb) {
    scriptable utility::scriptable_clearparententity();
    scriptable.origin = (scriptable.origin[0], scriptable.origin[1], self.origin[2] + 30);
  }
}