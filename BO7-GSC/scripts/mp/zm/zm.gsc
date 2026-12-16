/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\zm.gsc
**************************************/

#using scripts\mp\electric_power_switch.gsc;
#using scripts\mp\loot_crystal.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using script_17aac58f7828f476;
#using scripts\mp\zm\systems\zm_exfil.gsc;
#using scripts\mp\zm\zm_vehicle_ai_interact.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\systems\loot_drops.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\zm\points.gsc;
#using scripts\mp\crafting_table.gsc;
#using script_2498b7c75f1dee2d;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\zm\traps\traps.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\zm_telemetry.gsc;
#using scripts\mp\zm\systems\weapons\zm_damage.gsc;
#using scripts\mp\zm\zm_ui.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\systems\zm_armor.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\currency.gsc;
#using scripts\mp\weaponmetadata.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\common\field_upgrades\field_upgrades.gsc;
#using scripts\mp\purchasemenu.gsc;
#using script_44cd18225e55c2ac;
#using scripts\mp\arsenal.gsc;
#using script_49e4a4c208f44b76;
#using script_4bf223434bdc0646;
#using scripts\mp\magicbox.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\ammo_cache.gsc;
#using script_54da1af5927ef919;
#using scripts\mp\equipmentroundscaling.gsc;
#using scripts\mp\zm\systems\zm_catchup.gsc;
#using scripts\mp\health_overcharge.gsc;
#using scripts\mp\zm\systems\zm_milestones.gsc;
#using scripts\mp\zm\systems\zm_live_spectate.gsc;
#using scripts\mp\loot_roulette.gsc;
#using scripts\mp\doorbuy.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\mp\zm\spawners\procedural_spawner.gsc;
#using scripts\mp\zm\systems\items\zm_item.gsc;
#using scripts\mp\common\equipment\decoy_grenade.gsc;
#using script_7381472113d2aa0b;
#using script_762e73cd6088bff;
#using script_76a9469bdb2c8bb1;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\content_manager.gsc;
#using script_7ebf3468c1644f46;
#using scripts\mp\zm\systems\zm_equipment_oob.gsc;
#using script_9b5f893c39bde3a;
#using script_aa3bac81ad4fc8e;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\mp\zm\systems\zm_lighting_visionset.gsc;
#using scripts\mp\zm\systems\zm_ascender.gsc;
#using script_d661692006989e6;
#using scripts\asm\asm;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\player_broadcasting;
#using scripts\common\scene;
#using scripts\common\status_effects\status_effects;
#using scripts\common\throttle;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\visibility_mode;
#using scripts\common\weapon;
#using scripts\mp\ai_behavior;
#using scripts\mp\armor;
#using scripts\mp\compass;
#using scripts\mp\equipment;
#using scripts\mp\events;
#using scripts\mp\gameobjects;
#using scripts\mp\hud_message;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\mp_gameskill;
#using scripts\mp\playerlogic;
#using scripts\mp\weapons;
#using scripts\mp\zm\systems\zm_powerups;

#namespace zm;

function init() {
  profilestart();
  function_46c56b307b8e7488();
  profilestop();
}

function private function_46c56b307b8e7488() {
  println("<dev string:x24>");
  level.var_4276627efc461310 = 1;
  level.disableforfeit = 1;
  level.var_c998633bab11f3f8 = 1;
  level.allowfauxdeath = 0;
  level.var_3d48adb3865dfbe9 = 1;
  level thread gameobjects::main([game_utility::getgametype()]);
  level lui_game_event_aggregator::registeronluieventcallback(&luinotifylistener);
  ui::lui_registercallback("bink_complete", &function_db9be41dd86505c2);

  if(!isDefined(level.var_cc5333971c918a27)) {
    level.var_cc5333971c918a27 = [];
  }

  level.var_59b27686ba033588 = &namespace_2c0a06b7d96890b6::endgame;
  level.var_d5a94b280b9c9c35 = &namespace_2c0a06b7d96890b6::forceend;

  if(!isDefined(level.bypassclasschoicefunc)) {
    level.bypassclasschoicefunc = &function_e4935b4a13a0e0ee;
  }

  level.var_a190593393675f2f = &function_8ded22154ab967d4;
  setDvar(@ "hash_be73a4d94209c1e6", 1);
  setDvar(@ "hash_330e06df155c6425", 1);
  level callback::add(#"start_game_ended", &function_4b24165e9a654aa1);
  level.ai_badPathHandler = &ai_behavior::ai_badPathHandler;
  activity_common::function_3abef4d1ee430ea4();
  function_ba30454b4c2e38f4();

  level thread namespace_f3ca0c3e29bc6891::function_c007cc2059c63bd4();

  if(getdvarint(@ "hash_7140e37dd1c137c4", 0)) {
    level callback::add(#"player_spawned", &function_bb6410e521a32fce);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c3b495b702a9a954"][#"init"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]();
  }

  level.var_63141d9a04f77f16 = 1;
  level.var_1dff0459b58198e9 = 1;
  level.var_c86b662f976464a8 = 1;
  ammo_mod::function_d511871d4bc28a3c();
  mp_gameskill::init_gameskill();
  namespace_af5a2e4a7277c1d::init_player();
  interaction::init_interaction();
  currency::init_currency();
  purchasemenu::init();
  events::function_b8b24a291af69f1d();
  field_upgrades::init();
  namespace_c1746ced58d135d7::function_970b74565837c2a7();
  content_manager::function_dc0695f879f6ac86();
  zone_manager::function_a30464771b9f315f();
  zm_cleanup_manager::function_5e83117395926ed2();
  level thread zm_powerups::function_8814f20eb9ae6e88();
  namespace_775af9b7afedb6d1::function_af704fa5835178c9();
  namespace_ce77b5e0fc016a5a::function_71ce452e0d02483e();
  namespace_3b8461e49e1c492b::function_29d953fffbc016d2();
  agent_spawner::function_caa536316cfe8531();
  namespace_1677fa52d81058a6::function_45f93f3ece6fbebd();
  agent_spawner::function_da6c989ec2c8c5fa("procedural");
  weaponmetadata::function_8c1696141e0ce32c();
  namespace_d50fa30cd4ed0709::function_908a2dcbd3569390();
  function_f3ae3c143cc88a3a();

  if(!(level.gametypebundle.disableammocaches ?? 0)) {
    ammocachebundle = level.gametypebundle.var_e65cc233843a50c6 ?? level.gamemodebundle.ammocachebundle ?? "ammocache:zm_ammo_cache";
    ammo_cache::function_f7857af99a3e702("ammocache:" + ammocachebundle);
  }

  level.var_787f52d8df79647f = &function_4559429a1ca8e627;
  utility::registersharedfunc(#"doorbuy", #"hash_1388194a849c420b", &function_285e210835704584);
  doorbuy::function_3a9ed49a80b0af77();
  level thread function_c7b8ae0344379472();
  magicbox::function_bfabc0b272ff94ad();
  pack_a_punch::function_1df7c43f96254346();

  if(level.gametypebundle.var_879f04b0b8155388 ?? 1) {
    ARSENAL::function_c6ea6e017128d1f9();
  }

  level.var_cfde89929188f64e = &function_6206247d3b634534;
  electric_power_switch::function_a47e3b0aafcc9895();

  if(level.gametypebundle.craftingtableenabled ?? 1) {
    crafting_table::function_31bd929e00389dcc();
  }

  namespace_540fdcba6b27a70d::function_a9480dd3a6339d6a();
  namespace_35d7a88a59082733::function_40d09bcb6ac535a();
  status_effects::function_36719164038cc9ce();
  loot_crystal::function_29af1fc3f46ca5d2();
  level thread function_309ae33b63d236f3();
  namespace_959ce9e1202b2f83::function_5b060a8b1988fdfa();
  thread namespace_c7157c2cd884c5d5::function_e1cb87cfea109536();
  namespace_c0b0d8882c98e10a::function_1ac9944c8a67692b();

  if(level.gametypebundle.var_1054418b8e6f91fd) {
    zm_exfil::function_e53ab160f63ffdff();
  }

  zm_ascender::function_a9780a38ea67567c();
  namespace_320d494e3dbfe75c::function_fbde45a76358209f();
  level thread traps::pre_init();
  level thread zm_lighting_visionset::function_b86ffd467ca46a0f();
  zm_fasttravel::pre_init();
  level.issp = 0;
  currency::function_6c07a4b577bcf190(#"essence", &points::function_8f0a9502ff7321a, &points::function_40dc4b206b63ac2e, &points::function_95df551cd7179ba3, &points::function_b660af7031bca4bd, "ui_zm_core_purchase_success", "ui_zm_core_purchase_deny");
  currency::function_6c07a4b577bcf190(#"salvage", undefined, undefined, undefined, undefined, "ui_zm_core_purchase_success", "ui_zm_core_purchase_deny");
  currency::function_6c07a4b577bcf190(#"rare_salvage", undefined, undefined, undefined, undefined, "ui_zm_core_purchase_success", "ui_zm_core_purchase_deny");
  utility::registersharedfunc(#"game", #"roundnumberdifficulty", &function_660652a095953ef7);
  utility::registersharedfunc(#"ai", #"get_aitype_default_spawn_team_sharedfunc", &zm_utility::function_bd2c15d9f0354e97);
  utility::registersharedfunc(#"objective", #"hash_10d5e3bb8a551724", &function_1c605a2fb7b14b7);
  utility::registersharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", &function_85e846efc524b903);
  level.var_1d60d14f8b3f4580 = throttle::throttle_initialize("set_minimap_floor");

  level thread function_ac84867b8fbf687c();

  callback::add(#"player_connect", &function_1c077eb1ecd1777e);
  callback::add(#"hash_cc06eb1d45f33a0c", &function_5757e9ad7c6a6a28);
  callback::add(#"player_spawned", &function_66e8eb1686ec4a3c);
  callback::add("pre_gesture_weapon_fired", &pre_gesture_weapon_fired);
  callback::add("on_gesture_weapon_fired", &on_gesture_weapon_fired);
  callback::add("on_gesture_weapon_fire_failed", &on_gesture_weapon_fire_failed);
  callback::add("setup_traversal", &function_f3a23f01973d6b07);
  level callback::add("smokeGrenade_playerGiveBlindeye", &function_680b224b3f0d6884);
  level callback::add("smokeGrenade_playerRemoveBlindeye", &function_473c5aba19ee9ce7);
  level.allowclasschoicefunc = &function_36c0c0cbba48456c;
  level.var_5297cc84d8e87d08 = 1;
  level.dangerzoneskipequipment = 1;
  level.var_3d90777bfb7fc504 = [zm_utility::function_bd2c15d9f0354e97()];
  level.var_c6dcb0838c445ea2 = 1;
  level thread function_834dd4def52c71f7();
  level.var_ccae9ce6e34ea885 = 1;
  namespace_741e2a2d2074a946::init();
  level thread function_40bb7a6ed9eeaebd();
  level.ongrenadeused = &ongrenadeused;
  namespace_9fef9c96e2cb928b::init();
  utility::registersharedfunc(#"zombie", #"hash_a016072684a7a2ff", &zm_utility::function_b93288512cab9b8c);
  utility::registersharedfunc(#"zombie", #"take_weapons", &zm_utility::function_92275a9d3969d91d);
  utility::registersharedfunc(#"zombie", #"hash_2af84b1e8f1b7713", &zm_utility::function_d47920bb0d5fa327);
  utility::registersharedfunc(#"zombie", #"hash_2d15fed71300da16", &zm_utility::function_663d59490abc834f);
  compass::function_d876edab17bb774();
  weapons::function_735029c75b75fc4a("decoy_grenade");
  weapons::registerusedcallback("decoy_grenade", &function_12d3e6293a73c2b);
  level._effect["oob_teleport_splash"] = loadfxasset("vfx_t10_gameplay_zm_bgb_anywhere_but_here_teleport_zmb");
  level.var_d1e3e0e075671fee = &function_7e41c227f323cc59;
  analytics::init();
  level thread utility::callsharedfunc(#"dev", #"hash_8346b110c4eeaf2d");
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"kill_all", &function_1c370c8f9963bfe2);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_22c0d4cf18b74683", &function_2a1cb60a3ca2e928);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_85274c459a38724a", &function_7e3e7ac4507e9b8b);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"give_shotgun", &function_a2ba7e26ec23c3b2);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_f45b1b565a5c0fc4", &function_d8d1e27ae617c238);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_9bc2318ce9da1c72", &function_b021d4c5c5fa9093);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_80a6995952af9c85", &function_4fd7b2d2e2f5598e);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_92fe8ea3588c5712", &function_da3e53fbe52502eb);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_50b7d56e79fec47a", &function_af70f57600e93468);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_c6b4372088791021", &function_db3f6071558ccb35);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_2b6b1d39b325b60c", &function_2df65d1dfd301b8c);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_3095048566c06452", &function_a5e2cade5d168680);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_b5439b31ea51a98e", &function_32168a598547df5f);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_c2aa5d55a1bc4c08", &function_d25b56d985861f79);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_9197b4d6eaf0a215", &function_88c3e2d1f1b5a040);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_ff977cf713f83204", &function_688331259da6db7);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_4e09bb61efca237a", &function_b9f114d16ddfab9);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_c1edf7b9dae29898", &function_427cca46a6c07fe1);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_42446634f805d3e", &function_10286ffefd8b17da);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_2819395223d2abf5", &function_b13f30f59462e5ab);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_665fff3b69b28cbf", &function_65b5ed11b8ad4a41);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_b48628f8509c29e", &function_f55fe9dd8591c4f6);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_b23431d9d4855891", &function_1de25903e09fcd33);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_bc15158c51d2ecf6", &function_9c3fc3550398e550);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_1ead7bcd0e0f0025", &function_7f922b3445957602);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_5dec65733c945039", &function_d1fba3f1fb1aafd5);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_32323eb231fdb24e", &function_1128eb35dd4dfaba);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_68ebd4d1a93f55ef", &function_e3891ec2c6811d19);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_84b72bf483733511", &function_cb4db3a730e8257);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_77f87eccdb94d15b", &function_a51fa2105e0f353d);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_ec961c6ec19f7337", &function_33dedaa75a02eb95);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_56d11122fa3a3928", &function_e32479f3aa4d3982);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_625d13cea1814cbf", &function_5641171d0af273f7);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_393830f4a276b894", &function_2d3253c1e36508ff);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_535d6b9a873ce3d9", &function_60168d75ab67ca5d);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_9a87edbaef818bc3", &function_36119ade864b82b7);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"open_sesame", &function_536e8dce8f94036d);
  utility::registersharedfunc(#"game", #"gettracecontents", &gettracecontents);
  utility::registersharedfunc(#"weapon", #"hash_d69e4c0c46754e0e", &function_d8f1ec0f93a731df);
  utility::registersharedfunc(#"weapon", #"hash_ae9beb9893470d3a", &function_1c2edc817fcecd9f);
  level thread function_ff28d7d30eef0baf();
  scene::function_85b13b837056bc8b(&function_1951918f0f9808bc);
  level utility::flag_set("zm_init_done");

  function_3098bba5e4584efd();
  function_e574cdc082845869();

  if(getdvarint(@ "hash_ead72691a7d4475", 0)) {
    zm_utility::function_9b91e8ba219b49ba();
  }

  scene::function_85b13b837056bc8b(&function_6a09203192cdbb7c);
  scene::function_53de0775d8452750(&function_582eb77351bda75b);
  scene::function_85b13b837056bc8b(&function_39366566e65edae9);
  scene::function_53de0775d8452750(&function_337caccb9bec2ca0);
}

function private function_39366566e65edae9() {
  if(!self.isskipping) {
    logstring("====ZM IGCs: Enabling DOF dvar r_isScriptedSequence for scripted sequence====");
    setDvar(@ "hash_a4cb6137c5bc6bb6", 1);
  }
}

function private function_337caccb9bec2ca0() {
  logstring("====ZM IGCs: Disabling DOF dvar r_isScriptedSequence for scripted sequence====");
  setDvar(@ "hash_a4cb6137c5bc6bb6", 0);
}

function private function_6a09203192cdbb7c() {
  if(level utility::flag("playing_game_over_scene")) {
    return;
  }

  a_players = scene::function_5fe163f439457bd0();

  foreach(player in a_players) {
    player.var_b9a43612c09a3d01 = 1;
    player.var_3d090afcb6aae884 = 1;
  }
}

function private function_582eb77351bda75b() {
  a_players = scene::function_5fe163f439457bd0();

  foreach(player in a_players) {
    player.var_b9a43612c09a3d01 = undefined;
    player.var_3d090afcb6aae884 = undefined;
  }
}

function function_1951918f0f9808bc() {
  players = scene::function_5fe163f439457bd0();

  foreach(player in players) {
    player utility::callsharedfunc(#"damage_effects", #"hash_7ff5e70e05a98fb0");
  }
}

function function_e4935b4a13a0e0ee() {
  if(level.matchmakingmatch) {
    return "custom1";
  }

  return "default" + randomintrange(1, 11);
}

function private function_ff28d7d30eef0baf() {
  level endon(#"game_ended");
  level waittill(#"hash_d35633fbf2414299");
  var_c02623363f72c878 = getsystemtime() + getdvarint(@ "hash_3d871d4cd062eb1c", 7200);

  while(true) {
    if(getsystemtime() >= var_c02623363f72c878) {
      break;
    }

    wait 150;
  }

  namespace_26d663378124a997::function_765b8058cc2bd0a4();

  if(!zm_save::function_7f95062d1bfe23b5()) {
    level thread namespace_2c0a06b7d96890b6::forceend(78);
  }
}

function function_12d3e6293a73c2b(grenade) {
  grenade endon(#"death");
  thread decoy_grenade::used(grenade);
  grenade waittill(#"hash_c860830af05fa677");
  ground_pos = utility::groundpos(grenade.origin + 20 * (grenade.stucknormal ?? (0, 0, 0)));
  grenade.var_25346c448bb89a37 = getclosestpointonnavmesh(ground_pos);

  if(!grenade namespace_9fef9c96e2cb928b::function_22c557fc0817e9f3(ground_pos, 1)) {
    grenade decoy_grenade::_destroy();
    return;
  }

  grenade.attractor = zombie_attractor_manager::add_attractor(grenade, 1, grenade.tableinfo.bundle.var_ca694ff612181976, 0, &function_cd096832971d4e85, &function_a92d75a1117625fc, 0, undefined, 1);
  grenade.attractor.var_9bc09bc79f28a18e = 1;
  grenade thread function_7de4ee6d3709aa7f();
}

function function_7de4ee6d3709aa7f() {
  if(getdvarint(@ "hash_f12f6f51a952373d", 0) && self.attractor.source) {
    debug_print = 1;
    var_49701458407d4208 = self.attractor.source getentitynumber();
    println("<dev string:x63>" + var_49701458407d4208 + "<dev string:x99>");
  }

  self waittill(#"death");

  if(isDefined(self.attractor)) {
    zombie_attractor_manager::remove_attractor(self.attractor);
  }

  if(debug_print) {
    println("<dev string:x9b>" + var_49701458407d4208 + "<dev string:x99>");
  }
}

function function_cd096832971d4e85(attractor, ai) {
  return attractor.source.var_25346c448bb89a37;
}

function function_a92d75a1117625fc(attractor, ai) {
  return ai.aicategory == "normal" && !ai.var_840153567385cc6b && !ai.var_d017ffd8c071969b;
}

function function_1c605a2fb7b14b7(objectiveindex, var_93507dbfb9d9835b) {
  var_6e29236c25700339 = isent(var_93507dbfb9d9835b) ? var_93507dbfb9d9835b.origin : var_93507dbfb9d9835b;
  var_817225d6c2d30846 = spawnStruct();
  var_817225d6c2d30846 thread function_3065692a1ee04e24(objectiveindex, var_6e29236c25700339);
}

function private function_3065692a1ee04e24(objectiveindex, var_580f6130186c0aa) {
  throttle::throttle_wait_in_queue(level.var_1d60d14f8b3f4580, self);

  if(!objective_isValid(objectiveindex)) {
    return;
  }

  minimap_floor = undefined;
  zone_struct = zone_manager::function_90e5c3e2272b0130(var_580f6130186c0aa);

  if(isDefined(zone_struct)) {
    if(!isDefined(zone_struct.var_2f61810d6a0814f1)) {
      zone_struct.var_2f61810d6a0814f1 = compass::function_483843a0193811ed(zone_struct.origin);
    }

    minimap_floor = zone_struct.var_2f61810d6a0814f1;
  }

  if(!isDefined(minimap_floor)) {
    minimap_floor = compass::function_483843a0193811ed(var_580f6130186c0aa);
  }

  if(isDefined(minimap_floor)) {
    function_4d5329cea2eab731(objectiveindex, minimap_floor);
  }
}

function function_85e846efc524b903(scriptable, var_19f27ce7d2499368, var_532aa5e9196e01c5 = 1) {
  if(!(isent(scriptable) && scriptable isscriptable()) && !(!isent(scriptable) && scriptable isscriptableinstance())) {
    return;
  }

  if(!scriptable getscriptablehaspart(var_19f27ce7d2499368)) {
    return;
  }

  var_817225d6c2d30846 = spawnStruct();
  var_817225d6c2d30846 thread function_bffdb4afc349ae70(scriptable, var_19f27ce7d2499368, var_532aa5e9196e01c5);
}

function private function_bffdb4afc349ae70(scriptable, var_19f27ce7d2499368, var_532aa5e9196e01c5 = 1) {
  if(scriptable utility::ent_flag("minimap_floor_setup_init")) {
    return;
  }

  scriptable utility::ent_flag_clear("minimap_floor_setup_complete");
  scriptable utility::ent_flag_set("minimap_floor_setup_init");
  throttle::throttle_wait_in_queue(level.var_1d60d14f8b3f4580, self);

  if(!isDefined(scriptable)) {
    return;
  }

  minimap_floor = undefined;
  zone_struct = zone_manager::function_90e5c3e2272b0130(scriptable.origin);

  if(isDefined(zone_struct)) {
    if(!isDefined(zone_struct.var_2f61810d6a0814f1)) {
      zone_struct.var_2f61810d6a0814f1 = compass::function_483843a0193811ed(zone_struct.origin);
    }

    minimap_floor = zone_struct.var_2f61810d6a0814f1;
  }

  if(!isDefined(minimap_floor)) {
    minimap_floor = compass::function_483843a0193811ed(scriptable.origin);
  }

  if(isDefined(minimap_floor)) {
    scriptable function_d5cf89aeedbf41b(var_19f27ce7d2499368, minimap_floor);
  }

  if(var_532aa5e9196e01c5) {
    assert(scriptable getscriptableparthasstate(var_19f27ce7d2499368, "<dev string:xd6>"), "<dev string:xdd>" + var_19f27ce7d2499368 + "<dev string:xf9>");
    scriptable setscriptablepartstate(var_19f27ce7d2499368, "active");
  }

  var_a9f68714997a078a = scriptable getscriptableindex();

  if(var_a9f68714997a078a > 0) {
    level.var_ac84867b8fbf687c[var_a9f68714997a078a] = {
      #zone_name: zone_struct.zone_name, #minimap_floor: minimap_floor, #var_30c419a777fc68f5: scriptable.origin, #scriptable: scriptable
    };
  }

  scriptable utility::ent_flag_set("minimap_floor_setup_complete");
  scriptable utility::ent_flag_clear("minimap_floor_setup_init");
}

function private function_ac84867b8fbf687c() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_6e718638876b3599")) {
      if(level.players[0]) {
        distance_squared = squared(getdvarint(@ "hash_7f4c99591432f419", 1000));

        foreach(var_a9f68714997a078a, debug_data in level.var_ac84867b8fbf687c) {
          if(!isDefined(debug_data.scriptable)) {
            level.var_ac84867b8fbf687c[var_a9f68714997a078a] = undefined;
            continue;
          }

          if(distancesquared(level.players[0].origin, debug_data.scriptable.origin) <= distance_squared) {
            var_c9624e069ddafd91 = debug_data.minimap_floor + "<dev string:x10f>" + (debug_data.zone_name ?? "<dev string:x112>") + "<dev string:x11a>";
            debugstar(debug_data.var_30c419a777fc68f5, (0, 1, 1), 31, var_c9624e069ddafd91);

            if(debug_data.scriptable.origin != debug_data.var_30c419a777fc68f5) {
              line(debug_data.scriptable.origin, debug_data.var_30c419a777fc68f5, (0, 1, 1), 1, 0, 31);
            }
          }
        }
      }
    }

    wait 1;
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
  self endon(#"disconnect");
  self.var_7bf6812e0ef8bdc9 = 0;
  var_df61301d7023216f = self.var_964cdfd67779cbcb >= 3;

  if(var_df61301d7023216f) {
    ai_array = getaiarray();
    var_ff92bea6bb23c944 = 0;

    foreach(ai in ai_array) {
      if(ai && ai.aicategory === "boss") {
        var_ff92bea6bb23c944 = 1;
      }
    }

    if(!var_ff92bea6bb23c944) {
      var_df61301d7023216f = 0;
      self.var_964cdfd67779cbcb = undefined;
    }
  }

  while(isalive(self) && isDefined(self.var_83ab1a8d0c5b82cf) && gettime() < self.var_83ab1a8d0c5b82cf && self.var_7bf6812e0ef8bdc9 < 1 && !var_df61301d7023216f) {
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

  if(self.var_7bf6812e0ef8bdc9 >= 1) {
    if(!isDefined(self.var_964cdfd67779cbcb)) {
      self.var_964cdfd67779cbcb = 0;
    }

    self.var_964cdfd67779cbcb += 1;
  }

  self.var_7bf6812e0ef8bdc9 = undefined;
  self.smoke_kills = 0;
  val::reset_all("smokegrenade");
  self.var_83ab1a8d0c5b82cf = undefined;
}

function function_473c5aba19ee9ce7(params) {
  if(!isDefined(self.perks["specialty_blindeye"])) {
    self.var_83ab1a8d0c5b82cf = undefined;
  }
}

function private function_660652a095953ef7(v_origin) {
  return zm_utility::get_round_number();
}

function function_1c077eb1ecd1777e(params) {
  thread function_227815b59ea09688();

  if(!level utility::flag("initial_player_connected")) {
    level utility::flag_set("initial_player_connected");
  }

  self setclientomnvar("ui_match_start_hud_intro_animation", 0);
  self setclientomnvar("ui_hud_intro_widgets_visible", 0);
  self.var_7326969d4218b720 = 0;
  self.gameskill = mp_gameskill::get_gameskill();
  mp_gameskill::apply_difficulty_settings(1);
  self.entity_number = self getentitynumber();
  namespace_af5a2e4a7277c1d::function_1c077eb1ecd1777e(params);
  function_94aef4cde2608438(params);
  thread function_b57b1842373df764();
  callback::add(#"player_spawned", &on_player_spawned);
  callback::add("purchase_trap", &function_ade6654fd796e429);
  callback::add("equipped_super", &function_96f133ac9990d815);
  callback::add(#"player_weapon_change", &on_weapon_change);
  ui::lui_registercallback("field_upgrade_edit", &function_8ecee1306b911d5c);
  thread compass::function_a7fe4d42da59fc1b();
}

function function_5757e9ad7c6a6a28(params) {
  var_d78b30af2dfb0c8b = currency::function_ad84292aa04c4412(#"essence") ?? 500;
  var_782124882ab7220c = currency::function_ad84292aa04c4412(#"salvage") ?? 0;
  var_ea11691ab375cfe9 = currency::function_ad84292aa04c4412(#"rare_salvage") ?? 0;

  var_d78b30af2dfb0c8b = getdvarint(@ "hash_fa72e80a5f2b2405", var_d78b30af2dfb0c8b);
  var_782124882ab7220c = getdvarint(@ "hash_444223dae39edb2", var_782124882ab7220c);
  var_ea11691ab375cfe9 = getdvarint(@ "hash_56a6051a07a094f7", var_ea11691ab375cfe9);

  currency::init_player_currency(#"essence", var_d78b30af2dfb0c8b);
  currency::init_player_currency(#"salvage", var_782124882ab7220c);
  currency::init_player_currency(#"rare_salvage", var_ea11691ab375cfe9);
}

function private function_8ecee1306b911d5c(superid) {
  if(!val::get("super_switching")) {
    return;
  }

  while(isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
    perk::removeperk("specialty_overcharge_field_upgrade");
  }

  superref = perkpackage::function_74d21cbb27f74e78(superid);
  self.var_f20215e1fa71682a = superref;
  self.var_225bc3d2a79af41f = 0;
  self setclientomnvar("ui_super_charge_num", 0);

  if(self isspectatingplayer()) {
    thread function_cd2a69ae6811a20d(superref);
  } else {
    perkpackage::perkpackage_giveimmediate(superref);
    perkpackage::perkpackage_reset();
    superinfo = self.super;

    if(isDefined(superinfo) && isDefined(superinfo.staticdata)) {
      superinfo.staticdata.var_5afeac4251aa48da = &field_upgrades::function_547d8d27c323ad0;
    }
  }

  callback::callback("field_upgrade_edit_notify", {
    #superref: superref
  });
}

function private function_96f133ac9990d815(params) {
  superinfo = params.player.super;

  if(isDefined(superinfo) && isDefined(superinfo.staticdata)) {
    superinfo.staticdata.var_5afeac4251aa48da = &field_upgrades::function_547d8d27c323ad0;
  }
}

function private function_cd2a69ae6811a20d(superref) {
  self endon(#"disconnect");
  self waittill(#"spawned_player");
  perkpackage::perkpackage_giveimmediate(superref);
  perkpackage::perkpackage_reset();
  superinfo = self.super;

  if(isDefined(superinfo) && isDefined(superinfo.staticdata)) {
    superinfo.staticdata.var_5afeac4251aa48da = &field_upgrades::function_547d8d27c323ad0;
  }
}

function private function_dabf9dc50fe937c0(params) {
  asm::setup_level_ents_procedural();
}

function private function_f3a23f01973d6b07(params) {
  asm::function_222bc7369d339dc0(params);
}

function function_ba30454b4c2e38f4() {
  player_broadcasting::function_7fc000126b792810();
}

function private function_6206247d3b634534(weaponobj) {
  var_2e08e94c9cb1747c = weaponobj.var_1616e6fbba9a722d;

  if(isDefined(level.weaponmetadata[var_2e08e94c9cb1747c])) {
    var_e491cc4ce8526125 = level.weaponmetadata[var_2e08e94c9cb1747c].var_6c2dc03affad7ce0;
    var_e9ca9da4b737395 = level.weaponmetadata[var_2e08e94c9cb1747c].var_6ec5e9b28d8ba1f4;
    var_8416de761caf3df = level.weaponmetadata[var_2e08e94c9cb1747c].var_c5e9a849426045ca;

    if(isDefined(var_e491cc4ce8526125) && weaponobj hasattachment(var_e491cc4ce8526125) || isDefined(var_e9ca9da4b737395) && weaponobj hasattachment(var_e9ca9da4b737395) || isDefined(var_8416de761caf3df) && weaponobj hasattachment(var_8416de761caf3df)) {
      return weaponobj;
    }

    var_730c764888e73db3 = level.weaponmetadata[var_2e08e94c9cb1747c].var_a0f67da9669fe547;

    if(var_730c764888e73db3) {
      foreach(override in var_730c764888e73db3) {
        if(override.var_26bf283b8c9a61c2 && weaponobj hasattachment(override.var_26bf283b8c9a61c2) || override.var_8187f1380726e98f && weaponobj hasattachment(override.var_8187f1380726e98f) || override.var_d89ee8f086c17999 && weaponobj hasattachment(override.var_d89ee8f086c17999)) {
          return weaponobj;
        }
      }
    }

    if(isDefined(var_e491cc4ce8526125) && weaponobj canuseattachment(var_e491cc4ce8526125)) {
      weaponobj = weaponobj withattachment(var_e491cc4ce8526125);
    }
  }

  return weaponobj;
}

function function_36c0c0cbba48456c() {
  if(zm_save::function_1dda3554974a999e()) {
    return 0;
  }
}

function function_824ea4febe3f5318(params) {
  str_team = getDvar(@ "scr_force_team", "allies");

  if(self.sessionteam != str_team) {
    self.sessionteam = str_team;
  }

  return str_team;
}

function function_94aef4cde2608438(params) {
  if(getdvarint(@ "hash_7a75f04e0597089f", 0) > 0) {
    return;
  }

  if(utility::flag("begin_round_logic") && level.gametypebundle.var_dc9908e56ab8c95d && zm_utility::get_round_number() > 1) {
    if(zm_save::function_fcccc3d2a616b1c7()) {
      var_6787895101874fb4 = zm_save::function_2118e49f685f9489();

      if(isDefined(var_6787895101874fb4)) {
        return;
      }
    }

    thread function_e9f45ef2e268f8c7();
  }
}

function private on_player_spawned(params) {
  self endon(#"disconnect");
  visibility_mode::visibilitymode_unpackvalue();

  if(self.var_7326969d4218b720) {
    self setclientomnvar("ui_hud_intro_widgets_visible", 1);
    self setclientomnvar("ui_match_start_hud_intro_animation", 0);
  } else {
    self setclientomnvar("ui_hud_intro_widgets_visible", 0);
    self setclientomnvar("ui_match_start_hud_intro_animation", 0);
    childthread function_94084f883d9c1dd3();
    utility::flag_wait("begin_round_logic");
    self.var_7326969d4218b720 = 1;
    self setclientomnvar("ui_match_start_hud_intro_animation", 1);
  }

  if(!level utility::flag("initial_player_spawned")) {
    level utility::flag_set("initial_player_spawned");
  }

  self.var_fd68d41f12eb9022 = undefined;

  foreach(player in level.players) {
    player notify(#"refresh_revives");
    player armor::function_92490792e5aee06e(1);
  }

  if(zm_save::function_1dda3554974a999e()) {
    return;
  }

  if(self.var_ab2d3d86a080c80a) {
    while(!self.var_282313ba8fafa8c6) {
      waitframe();
    }
  }

  foreach(weapon in self.primaryinventory) {
    if(!item_weapon::function_42dc19da11258ab1(weapon)) {
      continue;
    }

    if(level.gamemodebundle.var_1976506fada1193b) {
      maxammo = utility::get_max_stock_ammo(weapon, 0);
      self setweaponammostock(weapon, maxammo);
    } else {
      self givemaxammo(weapon);
    }

    self setweaponammoclip(weapon, weaponclipsize(weapon));

    if(weapon.hasalternate) {
      var_b6f3bc7f628fdf40 = weapon getaltweapon();

      if(level.gamemodebundle.var_1976506fada1193b) {
        maxammo = utility::get_max_stock_ammo(weapon, 0);
        self setweaponammostock(weapon, maxammo);
      } else {
        self givemaxammo(var_b6f3bc7f628fdf40);
      }

      var_83e55048826dcd05 = self getweaponammoclip(var_b6f3bc7f628fdf40);
      var_b11feea92c35d08e = weaponclipsize(var_b6f3bc7f628fdf40);

      if(var_83e55048826dcd05 < var_b11feea92c35d08e) {
        self setweaponammoclip(var_b6f3bc7f628fdf40, var_b11feea92c35d08e);
      }
    }
  }

  if(isbot(self)) {
    self allowmelee(0);
    self[[level.bot_funcs["bot_set_difficulty"]]]("veteran");
    thread function_8c7cf78fb5a864f8();
  }
}

function private function_94084f883d9c1dd3() {
  utility::flag_wait("loading_screen_fade_out_begin");
  var_15eb1687efb47b29 = gettime();

  if(getdvarint(@ "hash_d2c9de3016c60680", 0)) {
    logstring("[ZM START FADE] TO black start time: " + var_15eb1687efb47b29);
  }

  utility::fadetoblackforplayer(self, 1, 0.5);
  utility::flag_wait_or_timeout("begin_round_logic", level.var_a4cfd83be97ed632 ?? 10);
  var_8ed7aabeb15ae611 = gettime() - var_15eb1687efb47b29;
  var_5ee623b1b84df56f = int(utility::function_4b74c15943231980(0.5));

  if(getdvarint(@ "hash_d2c9de3016c60680", 0)) {
    logstring("[ZM START FADE] Wait time since fade-to-black start: " + var_8ed7aabeb15ae611 + " when the min expected time is: " + var_5ee623b1b84df56f);
  }

  if(var_5ee623b1b84df56f > 0 && var_8ed7aabeb15ae611 < var_5ee623b1b84df56f) {
    if(getdvarint(@ "hash_d2c9de3016c60680", 0)) {
      logstring("[ZM START FADE] waiting extra time: " + var_5ee623b1b84df56f - var_8ed7aabeb15ae611);
    }

    wait utility::function_6f5d2e1f1ff70482(var_5ee623b1b84df56f - var_8ed7aabeb15ae611);
  }

  wait getdvarfloat(@ "hash_c98adec3e0248fc9");
  utility::flag_set("zm_fade_from_black_start");
  utility::fadetoblackforplayer(self, 0, 2);
}

function function_e9f45ef2e268f8c7() {
  self endon(#"disconnect");
  self.var_ab2d3d86a080c80a = 1;
  self.var_ecd137896e764b1f = 1;
  val::set("zm_jip", "damage", 0);
  val::set("zm_jip", "ignoreme", 1);
  msg = utility::waittill_any_return("loadout_class_selected", "spawned_player");

  if(msg == "loadout_class_selected") {
    self waittill(#"spawned_player");
  }

  if(level.var_a2ec909b9c4522c9) {
    waitframe();

    if(!self.var_237c284740b6615a) {
      self.var_ab2d3d86a080c80a = 0;
      self.var_282313ba8fafa8c6 = 1;
      self.var_ecd137896e764b1f = undefined;
      params = spawnStruct();
      params.var_51a48a1d3fd28e26 = zm_utility::get_round_number();
      callback::add("on_player_hotjoin_spawn", &namespace_8320e993a3b332ba::on_player_spawned);
      callback::callback("on_player_hotjoin_spawn", params);
      callback::remove("on_player_hotjoin_spawn", &namespace_8320e993a3b332ba::on_player_spawned);

      foreach(player in level.players) {
        player notify(#"refresh_revives");
        player armor::function_92490792e5aee06e(1);
      }

      val::reset_all("zm_jip");
      return;
    }
  }

  self playerhide();
  self.var_ab2d3d86a080c80a = 0;
  self.var_282313ba8fafa8c6 = 1;
  playerlogic::removefromalivecount(0, "hotjoin");
  thread playerlogic::spawnspectator();
  lower_message::setlowermessageomnvar("spawn_next_round");
  self playershow();
  self.health = 0;
  val::reset_all("zm_jip");
  thread function_38f3a72a07f88ef3();
  self waittill(#"spawned_player");
  self.var_ecd137896e764b1f = undefined;
  params = spawnStruct();
  params.var_51a48a1d3fd28e26 = zm_utility::get_round_number();
  callback::callback("on_player_hotjoin_spawn", params);

  foreach(player in level.players) {
    player notify(#"refresh_revives");
    player armor::function_92490792e5aee06e(1);
  }
}

function function_38f3a72a07f88ef3() {
  self endon(#"disconnect");
  self endon(#"spawned_player");

  while(!self isspectatinganyone()) {
    waitframe();
  }

  callback::callback("on_player_hotjoin_spectate");
}

function function_834dd4def52c71f7() {
  level endon(#"game_ended");

  if(!level.gametypebundle.var_dc9908e56ab8c95d) {
    return;
  }

  if(game_utility_mp::privatematch()) {
    return;
  }

  var_6f66525402a2b755 = undefined;

  while(true) {
    var_c73a9983196b473a = 1;
    var_1603f86c9b25eae0 = 1;
    var_951e0055d00cd8e2 = level.gametypebundle.var_711588fc55a2c263 ?? 5;
    n_round = zm_utility::get_round_number();

    if(n_round > var_951e0055d00cd8e2) {
      var_1603f86c9b25eae0 = 0;
    }

    var_d4784b26827633db = level.gametypebundle.var_2f9c535d8f37c369 ?? 10;
    var_b7a4e5a6789c694b = zm_quest::function_374f7d357f13d4ed();
    var_26a386771c9d759d = isDefined(level.var_6a439dd1670b61e3) && [[level.var_6a439dd1670b61e3]]();

    if(n_round >= var_d4784b26827633db || var_b7a4e5a6789c694b || var_26a386771c9d759d || level.var_fe9e4f6f7a5b0965) {
      setnojipscore(1, 1);
      setnojiptime(1, 1);
      level.nojip = 1;
      level thread utility::callsharedfunc(#"zm", #"hash_23531ae6b4a96397");
      return;
    }

    if(var_1603f86c9b25eae0) {
      var_c73a9983196b473a = 1;
    } else {
      players = level.players;
      alive_players = [];

      foreach(player in players) {
        if(isalive(player)) {
          alive_players[alive_players.size] = player;
        }
      }

      min_players = level.gametypebundle.var_d8902fd4fc094ac4 ?? 0;
      var_9fd7ae3fa1f11f75 = level.gametypebundle.var_cbbb2b11e6f8dc77 ?? 0;

      if(players.size >= min_players && alive_players.size >= var_9fd7ae3fa1f11f75) {
        var_c73a9983196b473a = 1;
      } else {
        var_c73a9983196b473a = 0;
      }
    }

    if(var_c73a9983196b473a != var_6f66525402a2b755) {
      setnojipscore(!var_c73a9983196b473a, !var_c73a9983196b473a);
      setnojiptime(!var_c73a9983196b473a, !var_c73a9983196b473a);
      level.nojip = !var_c73a9983196b473a;
      var_6f66525402a2b755 = var_c73a9983196b473a;
      level thread utility::callsharedfunc(#"zm", #"hash_23531ae6b4a96397");
    }

    wait 0.5;
  }
}

function private function_4559429a1ca8e627() {
  self.interact endon(#"death");
  utility::flag_wait("begin_round_logic");
  var_78682ee82f98ddcc = 750;
  var_f8eae4305d7cf3d4 = 250;
  var_41c826fabce9e09d = self.script_cost;

  while(true) {
    utility::flag_wait("solo_game");

    if(self.script_cost >= var_78682ee82f98ddcc) {
      self.script_cost -= var_f8eae4305d7cf3d4;
    }

    if(isent(self.interact) && self.interact isusable()) {
      self.interact sethintstringparams(self.script_cost);
    }

    utility::flag_waitopen("solo_game");
    self.script_cost = var_41c826fabce9e09d;

    if(isent(self.interact) && self.interact isusable()) {
      self.interact sethintstringparams(self.script_cost);
    }

    waitframe();
  }
}

function private function_285e210835704584(player, var_5d54fc0b3c9de492) {
  level endon(#"game_ended");
  var_77898ab40e53d0ae = player zone_manager::get_current_zone(1, 1);
  var_3e2a2d3b710fe310 = player.origin;
  doors = self.doors;
  var_598a0a58388cb375 = self.script_label;

  if(isstring(self.s_doorbuy.script_string)) {
    var_5b729eb71e91a756 = self.s_doorbuy.script_string;
  }

  if(!isstring(var_5b729eb71e91a756) && isDefined(self.s_doorbuy.script_flag_set)) {
    var_94f8c1d1d1291cd0 = strtok(self.s_doorbuy.script_flag_set, " ");
    var_b3eb00bce5e6b29d = strtok(self.s_doorbuy.script_flag_set, ",");
    var_54196d8915743f8c = arraycombineunique(var_94f8c1d1d1291cd0, var_b3eb00bce5e6b29d);

    if(isDefined(var_77898ab40e53d0ae)) {
      foreach(var_baef2bba3edf69ae in var_54196d8915743f8c) {
        var_5b729eb71e91a756 = function_65c4987207c15757(var_77898ab40e53d0ae, var_baef2bba3edf69ae);

        if(isstring(var_5b729eb71e91a756)) {
          break;
        }

        waitframe();
      }
    }
  }

  if(!isstring(var_5b729eb71e91a756) && isDefined(var_77898ab40e53d0ae)) {
    var_ef4876bd458fd06f = [];
    var_c96b1c3cfbbd6aac = var_77898ab40e53d0ae.var_c96b1c3cfbbd6aac ?? [];

    foreach(var_cb654196db135b90, var_82733f6af6e5f6d7 in var_c96b1c3cfbbd6aac) {
      foreach(var_46f1327fcd04fb1e in var_54196d8915743f8c ?? []) {
        if(var_77898ab40e53d0ae.zone_name != var_cb654196db135b90 && var_82733f6af6e5f6d7.var_46f1327fcd04fb1e == var_46f1327fcd04fb1e) {
          var_ef4876bd458fd06f = arraycombineunique(var_ef4876bd458fd06f, [var_cb654196db135b90]);
        }
      }
    }

    if(var_ef4876bd458fd06f.size > 0) {
      var_5b729eb71e91a756 = var_ef4876bd458fd06f[0];
    } else {
      waitframe();
      var_5b729eb71e91a756 = function_4d6d5b82fa329c46(doors, var_3e2a2d3b710fe310);

      if(!isstring(var_5b729eb71e91a756)) {
        waitframe();
        var_5b729eb71e91a756 = function_4c070c69f27f5e42(var_54196d8915743f8c);
      }
    }
  }

  if(isstring(var_5b729eb71e91a756)) {
    zone_struct = zone_manager::function_14488b22d0abde53(var_5b729eb71e91a756);

    if(isDefined(zone_struct) && isstring(zone_struct.display_name)) {
      var_8d0140d158bbf8dd = level.calloutglobals.areaidmap[zone_struct.display_name];

      if(isnumber(var_8d0140d158bbf8dd)) {
        var_3d5b45f716852725 = "zm_doorbuy";

        switch (var_598a0a58388cb375 ?? "") {
          case #"hash_1654e7123b279f86":
            var_3d5b45f716852725 += "_zipline";
            break;
          case #"hash_cad497cc5b985285":
            var_3d5b45f716852725 += "_barrier";
            break;
          default:
            var_3d5b45f716852725 += "_default";
            break;
        }

        var_3d5b45f716852725 += "_contributed";

        if(var_5d54fc0b3c9de492) {
          var_3d5b45f716852725 += "_half";
        }

        foreach(var_704a5c9f731d405a in level.players) {
          var_704a5c9f731d405a thread hud_message::showsplash(var_3d5b45f716852725, var_8d0140d158bbf8dd, player);
        }
      }
    }

    return;
  }

  if(getdvarint(@ "hash_dcc93261118b82e3", 0) == 1) {
    player utility::callsharedfunc(#"hud", #"showerrormessage", %"hash_63f66465ee75ced3");
  }

  if(isstring(self.target2)) {
    var_b875378e4a45d8a4 = self.target2;
  } else if(isstring(self.target)) {
    var_b875378e4a45d8a4 = self.target;
  } else if(isstring(self.script_flag_set)) {
    var_b875378e4a45d8a4 = self.script_flag_set;
  } else {
    var_b875378e4a45d8a4 = "<dev string:x11c>";
  }

  println("<dev string:x131>" + var_b875378e4a45d8a4 + "<dev string:x169>");
}

function private function_65c4987207c15757(var_77898ab40e53d0ae, var_baef2bba3edf69ae) {
  if(isstring(var_baef2bba3edf69ae)) {
    var_d7364f6efb29ee15 = zone_manager::function_9fa10720d3e689e4();
    var_ef4876bd458fd06f = [];

    foreach(var_5869a97a8366d6e4 in var_d7364f6efb29ee15) {
      foreach(var_e6bf50b63f98627a, var_b8b266cbe77bb324 in var_5869a97a8366d6e4.var_c96b1c3cfbbd6aac) {
        if(var_b8b266cbe77bb324.var_46f1327fcd04fb1e == var_baef2bba3edf69ae) {
          if(var_e6bf50b63f98627a != var_77898ab40e53d0ae.zone_name) {
            var_ef4876bd458fd06f = arraycombineunique(var_ef4876bd458fd06f, [var_e6bf50b63f98627a]);
          }
        }
      }
    }

    if(var_ef4876bd458fd06f.size == 1) {
      return var_ef4876bd458fd06f[0];
    }
  }
}

function private function_4d6d5b82fa329c46(doors, var_3e2a2d3b710fe310) {
  var_5b729eb71e91a756 = undefined;
  var_864969385056fc98 = undefined;

  foreach(door in doors) {
    if(isvector(door.var_9e2546ba1240db54)) {
      var_3be8b06a2396f840 = distance2dsquared(var_3e2a2d3b710fe310, door.var_9e2546ba1240db54);

      if(!isDefined(var_864969385056fc98) || var_864969385056fc98 < var_3be8b06a2396f840) {
        var_864969385056fc98 = var_3be8b06a2396f840;
        var_6d6d7f6e5fd4b7cf = door.var_9e2546ba1240db54;
      }
    }
  }

  if(isvector(var_6d6d7f6e5fd4b7cf)) {
    var_cf915110c1552a3b = getclosestpointonnavmesh(var_6d6d7f6e5fd4b7cf);

    if(isDefined(var_cf915110c1552a3b)) {
      var_2c6c7413a5094972 = zone_manager::function_90e5c3e2272b0130(var_cf915110c1552a3b);

      if(isDefined(var_2c6c7413a5094972.zone_name)) {
        var_5b729eb71e91a756 = var_2c6c7413a5094972.zone_name;
      }
    }
  }

  return var_5b729eb71e91a756;
}

function private function_4c070c69f27f5e42(var_54196d8915743f8c) {
  foreach(var_baef2bba3edf69ae in var_54196d8915743f8c) {
    if(isstring(var_baef2bba3edf69ae)) {
      var_d7364f6efb29ee15 = zone_manager::function_9fa10720d3e689e4();
      var_ef4876bd458fd06f = [];

      foreach(var_5869a97a8366d6e4 in var_d7364f6efb29ee15) {
        foreach(var_b8b266cbe77bb324 in var_5869a97a8366d6e4.var_c96b1c3cfbbd6aac) {
          if(var_b8b266cbe77bb324.var_46f1327fcd04fb1e === var_baef2bba3edf69ae) {
            return var_5869a97a8366d6e4.zone_name;
          }
        }
      }
    }
  }
}

function function_b57b1842373df764() {
  if(getdvarint(@ "zombie_cheat", 0) < 1 || getdvarint(@ "zombie_cheat", 0) > 3) {
    return;
  }

  waitframe();
  currency::add_currency_amount(#"essence", 100000);
  currency::add_currency_amount(#"salvage", 25000);
  currency::add_currency_amount(#"rare_salvage", 25000);
  utility::flag_wait("begin_round_logic");

  if(getdvarint(@ "zombie_cheat", 0) == 3) {
    zm_utility::open_sesame();
  }

  if(!isbot(self)) {
    adddebugcommand("<dev string:x1c4>");
    adddebugcommand("<dev string:x1c9>");
  }

  setDvar(@ "hash_cfcdb945d0507870", 1);
}

function ongrenadeused(weaponname, grenade) {
  weapon = utility::function_64003742d8f5c781(weaponname);

  switch (weapon.basenamehash) {
    case % "cer_monkey_bomb_zm":
    case % "hash_b814fcfdc44ae39":
    case % "monkey_bomb_mp":
    case % "sat_monkey_bomb_zm":
      var_32dbca3143d9c4a5 = level.sharedfuncs[#"monkey_bomb"][#"used"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        self thread[[var_32dbca3143d9c4a5]](grenade);
      }

      break;
    default:
      break;
  }
}

function private function_66e8eb1686ec4a3c(params) {
  if(level.gametype != "zm_rb") {
    return;
  }

  level endon(#"game_ended");
  self endon(#"death");
  var_b8e4e0e1d352e2c8 = [];
  radius = 1000;

  while(true) {
    var_6bb1cd2c9c8911c6 = function_7e646101a8622bc3(radius);

    foreach(p in var_b8e4e0e1d352e2c8) {
      if(visibility_mode::function_7037e2a45b50f307()) {
        continue;
      }

      if(!isDefined(p) || arraycontains(var_6bb1cd2c9c8911c6, p)) {
        continue;
      }

      p hudoutlinedisableforclient(self);
      self hudoutlinedisableforclient(p);
      var_b8e4e0e1d352e2c8 = arrayremove(var_b8e4e0e1d352e2c8, p);
    }

    var_b8e4e0e1d352e2c8 = function_5713d46873b29625(var_b8e4e0e1d352e2c8);

    foreach(p in var_6bb1cd2c9c8911c6) {
      if(isDefined(p) && !arraycontains(var_b8e4e0e1d352e2c8, p) && !self.var_b9a43612c09a3d01) {
        p hudoutlineenableforclients([self], "friendly_player");
        self hudoutlineenableforclients([p], "friendly_player");
        var_b8e4e0e1d352e2c8[var_b8e4e0e1d352e2c8.size] = p;
      }
    }

    waitframe();
  }
}

function private function_7e646101a8622bc3(radius) {
  var_6bb1cd2c9c8911c6 = [];

  foreach(player in level.players) {
    if(!isalive(player) || player.team != self.team) {
      continue;
    }

    if(player.var_b9a43612c09a3d01 || getdvarint(@ "hash_d174eb86cb9725af", 0) || player.var_3d090afcb6aae884) {
      continue;
    }

    if(player vehicle::is_in_vehicle()) {
      continue;
    }

    if(distancesquared(player.origin, self.origin) > squared(radius)) {
      continue;
    }

    var_6bb1cd2c9c8911c6[var_6bb1cd2c9c8911c6.size] = player;
  }

  return var_6bb1cd2c9c8911c6;
}

function luinotifylistener(notification, value) {
  if(notification === "versus_done") {
    utility::flag_set("loading_screen_over");
  }
}

function function_db9be41dd86505c2(params) {
  utility::flag_set("loading_screen_fade_out_begin");
}

function private function_227815b59ea09688() {
  level endon(#"game_ended");

  if(utility::flag("loading_screen_over")) {
    return;
  }

  var_78a6cc658835358a = getdvarint(@ "hash_976d1ac4cb52adfe", 15);
  level utility::flag_wait_or_timeout("loading_screen_over", var_78a6cc658835358a);
  utility::flag_set("loading_screen_over");
}

function private function_70d79ec7071084b1() {
  level notify(#"hash_d35633fbf2414299");
}

function private function_40bb7a6ed9eeaebd() {
  level utility::flag_wait("rockable_cars_init");

  foreach(car in level.rockablecars.cars) {
    if(!isDefined(car)) {
      continue;
    }

    car.var_680baa076be6d8b = 1;
  }
}

function private function_e9847738b15473bc() {
  var_130021f567c253d5 = [];

  if(level.var_e35ab30242703f86.size) {
    var_130021f567c253d5 = level.var_e35ab30242703f86;
  } else {
    var_130021f567c253d5 = getEntArray("mp_global_intermission", #classname);
  }

  return var_130021f567c253d5;
}

function private function_3098bba5e4584efd() {
  devgui::function_9082edeb5db93280("<dev string:x1d3>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1d7>", "<dev string:x1e3>", &function_634b2305c894bab4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ef>", "<dev string:x204>", &function_4c7b4acce99e2008);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x219>", "<dev string:x22d>", &function_886e4bcec5d3a0cb);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x248>", "<dev string:x248>", &function_9897ce48adf767c1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x260>", "<dev string:x260>", &function_bcd04333fd9c3d80);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x275>", "<dev string:x290>", &function_d4167cae5a020a98);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2ab>", "<dev string:x2cb>", &function_235cb2f6ed75fb83);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2eb>", "<dev string:x30a>", &function_70d79ec7071084b1);
  devgui::function_77df7fe7dd273e10();
  level thread function_664699efe9c8686a();
}

function private function_664699efe9c8686a() {
  if(utility::issharedfuncdefined(#"zm", #"hash_a67755ed46279248")) {
    level[[utility::getsharedfunc(#"zm", #"hash_a67755ed46279248")]]();
  } else if(utility::flag_exist("<dev string:x329>")) {
    utility::flag_wait("<dev string:x329>");
  }

  devgui::function_9082edeb5db93280("<dev string:x33b>");
  var_130021f567c253d5 = function_e9847738b15473bc();

  foreach(index, var_2b1b675299282754 in var_130021f567c253d5) {
    devgui::function_cd4e263c1f3018ae("<dev string:x354>" + index, "<dev string:x369>" + index, &function_6af751df11165c90);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_6af751df11165c90(params) {
  var_130021f567c253d5 = function_e9847738b15473bc();

  foreach(index, var_2b1b675299282754 in var_130021f567c253d5) {
    if(index == int(params[0])) {
      if(isent(var_2b1b675299282754)) {
        camera_ent = var_2b1b675299282754;
      } else {
        if(!isDefined(var_2b1b675299282754.camera_ent)) {
          var_2b1b675299282754.camera_ent = utility::spawn_tag_origin(var_2b1b675299282754.origin, var_2b1b675299282754.angles);
          var_2b1b675299282754.camera_ent.var_4226a37fed37a2df = 1;
        }

        camera_ent = var_2b1b675299282754.var_c8692c885ac9b10d;
      }

      if(level.players[0].var_1d281b9d06a583b9 == camera_ent) {
        var_3ceb6e29b2b668ed = 1;
      }

      if(isDefined(level.players[0].var_1d281b9d06a583b9)) {
        level.players[0] cameraunlink();

        if(level.players[0].var_1d281b9d06a583b9.var_4226a37fed37a2df) {
          level.players[0].var_1d281b9d06a583b9 delete();
        }
      }

      if(var_3ceb6e29b2b668ed) {
        level.players[0].var_1d281b9d06a583b9 = undefined;
        return;
      }

      level.players[0] cameralinkTo(camera_ent, #"tag_origin", 0, 1);
      level.players[0].var_1d281b9d06a583b9 = camera_ent;
      return;
    }
  }
}

function private function_634b2305c894bab4() {
  zm_utility::open_sesame();
}

function private function_4c7b4acce99e2008() {
  value = getdvarint(@ "player_sustainammo", 0);

  if(value == 0) {
    announcement("<dev string:x383>");
    value = 1;
  } else {
    announcement("<dev string:x396>");
    value = 0;
  }

  setDvar(@ "player_sustainammo", value);
}

function private function_e574cdc082845869() {
  if(getdvarint(@ "zombie_cheat", 0) == 2) {
    setDvar(@ "hash_d2852a591ce94742", 0);
  }
}

function private function_886e4bcec5d3a0cb(params) {
  player = function_a8d27574578f1f31(params[0]);

  foreach(player in level.players) {
    player thread function_bb6410e521a32fce();
  }
}

function private function_9897ce48adf767c1() {
  foreach(player in level.players) {
    player currency::add_currency_amount(#"essence", 100000);
  }
}

function private function_bcd04333fd9c3d80() {
  foreach(player in level.players) {
    var_62390e8fc3a809c3 = player currency::get_currency_amount(#"essence");
    success = player currency::attempt_purchase(#"essence", var_62390e8fc3a809c3 - 1);
  }
}

function private function_d4167cae5a020a98() {
  var_df00f5fbf4a6d195 = getdvarint(@ "hash_72e4d6b8f8afa03", 0);
  var_df00f5fbf4a6d195 = !var_df00f5fbf4a6d195;
  setDvar(@ "hash_72e4d6b8f8afa03", var_df00f5fbf4a6d195);
  iprintlnbold(var_df00f5fbf4a6d195 ? "<dev string:x3aa>" : "<dev string:x3c6>");
}

function private function_235cb2f6ed75fb83() {
  level.var_4a4831f495f1cbfd = !level.var_4a4831f495f1cbfd;
  iprintlnbold(level.var_4a4831f495f1cbfd ? "<dev string:x3e1>" : "<dev string:x3fa>");
}

function private function_536e8dce8f94036d(params) {
  zm_utility::open_sesame();
}

function private function_a8d27574578f1f31(var_10b2c932d88db4c0) {
  player = undefined;

  if(var_10b2c932d88db4c0 == "random") {
    player = utility::array_random(level.players);
  } else {
    if(var_10b2c932d88db4c0 == "me") {
      var_10b2c932d88db4c0 = getDvar(@ "hash_6680968c4b8d69c3");
    }

    foreach(var_5e2221840c5be55d in level.players) {
      if(issubstr(tolower(var_5e2221840c5be55d.name), tolower(var_10b2c932d88db4c0))) {
        return var_5e2221840c5be55d;
      }
    }
  }

  return player;
}

function private function_e9035d5d64c6a4f4(params) {
  players = level.players;

  foreach(param in params) {
    var_937c2d4105a3bc27 = strtok(param, ":");

    if(isstartstr(param, "player:")) {
      players = [function_a8d27574578f1f31(var_937c2d4105a3bc27[1])];
    }
  }

  return players;
}

function private function_33dedaa75a02eb95(params) {
  player = undefined;

  if(isDefined(params)) {
    foreach(param in params) {
      var_937c2d4105a3bc27 = strtok(param, ":");

      if(isstartstr(param, "player:")) {
        player = function_a8d27574578f1f31(var_937c2d4105a3bc27[1]);
      }
    }
  }

  if(!isDefined(player)) {
    if(isDefined(params[0])) {
      player = function_a8d27574578f1f31(params[0]);
    }
  }

  if(!isDefined(player)) {
    foreach(player in level.players) {
      player function_de4644a84368893e();
    }

    return;
  }

  player function_de4644a84368893e();
}

function private function_de4644a84368893e() {
  var_eb532084d0a4da3 = [%"itemspawnentry:zm_t10_item_aether_crystal", %"itemspawnentry:zm_t10_item_aether_crystal_2", %"itemspawnentry:zm_t10_item_aether_crystal_3", %"hash_4c599d18f654328c", %"itemspawnentry:zm_t10_item_aether_tool", %"itemspawnentry:zm_t10_item_aether_tool_2", %"itemspawnentry:zm_t10_item_aether_tool_3", %"itemspawnentry:zm_t10_item_aether_tool_4", %"hash_7a0163ba7eb3481"];
  i = int(var_eb532084d0a4da3.size * -1 / 2);

  foreach(item_upgrade in var_eb532084d0a4da3) {
    itembundle = getscriptbundle(item_upgrade);

    if(itembundle) {
      origin = self.origin + anglesToForward(self.angles) * 100 + anglestoright(self.angles) * 30 * i;
      spawnoptions = common_item::function_bc5ff2958b71a708(origin);
      item = common_item::function_61c2c0251e742ffd(itembundle, common_item::function_ea3b3088d82fd357(itembundle, spawnoptions) ?? 1, spawnoptions);
      i++;
    }
  }

  var_fa2b2eced9c0f2 = isDefined(getscriptbundle(%"itemspawnentry:zm_t10_item_ammomod_brainrot"));
  var_d9cc18422d324bde = var_fa2b2eced9c0f2 ? % "hash_17b4362c2379998b" : % "hash_3488eacd282fa292";
  var_eb532084d0a4da3 = ["ammomod_brainrot", "ammomod_cryofreeze", "ammomod_deadwire", "ammomod_napalmburst", "ammomod_shadowvortex", "ammomod_shatterblast", "ammomod_fw"];
  i = int(var_eb532084d0a4da3.size * -1 / 2);

  foreach(item_upgrade in var_eb532084d0a4da3) {
    item_upgrade = hashcat(var_d9cc18422d324bde, item_upgrade);
    itembundle = getscriptbundle(item_upgrade);

    if(!itembundle) {
      continue;
    }

    origin = self.origin + anglesToForward(self.angles) * 200 + anglestoright(self.angles) * 30 * i;
    spawnoptions = common_item::function_bc5ff2958b71a708(origin);
    item = common_item::function_61c2c0251e742ffd(itembundle, common_item::function_ea3b3088d82fd357(itembundle, spawnoptions) ?? 1, spawnoptions);
    i++;
  }

  for(var_5f6d595ca8fc8d1 = undefined; !isDefined(var_5f6d595ca8fc8d1); var_5f6d595ca8fc8d1 = getscriptbundle(var_d58bac4c3accb27d)) {
    var_d58bac4c3accb27d = utility::array_random(level.weaponmetadata).itementry;

    if(var_d58bac4c3accb27d) {}
  }

  if(var_5f6d595ca8fc8d1) {
    spawnoptions = common_item::function_65c7b093a7001815(self.origin + anglesToForward(self.angles) * 10);
    var_8a61d4195b4b6e64 = item_weapon::function_b960bc85ea91de14(var_5f6d595ca8fc8d1, spawnoptions);
  }
}

function private function_e32479f3aa4d3982(params) {
  player = undefined;
  var_eb4245657a7a5503 = undefined;

  if(isDefined(params)) {
    var_eb4245657a7a5503 = params[0];

    foreach(param in params) {
      var_937c2d4105a3bc27 = strtok(param, ":");

      if(isstartstr(param, "player:")) {
        player = function_a8d27574578f1f31(var_937c2d4105a3bc27[1]);
      }
    }
  }

  if(isDefined(var_eb4245657a7a5503)) {
    if(!isDefined(player)) {
      iprintlnbold("Giving all players' gobblegum of" + var_eb4245657a7a5503);

      foreach(player in level.players) {
        player function_e10aa2b205130c2d(var_eb4245657a7a5503);
      }

      return;
    }

    player function_e10aa2b205130c2d(var_eb4245657a7a5503);
  }
}

function private function_e10aa2b205130c2d(var_eb4245657a7a5503) {
  bgb::function_c068e36660508e7c(var_eb4245657a7a5503);
}

function private function_5641171d0af273f7(params) {
  player = undefined;

  if(isDefined(params)) {
    player = params[0];

    foreach(param in params) {
      var_937c2d4105a3bc27 = strtok(param, ":");

      if(isstartstr(param, "player:")) {
        player = function_a8d27574578f1f31(var_937c2d4105a3bc27[1]);
      }
    }
  } else if(isPlayer(self)) {
    player = self;
  }

  if(!isDefined(player)) {
    iprintlnbold("Removing all players' gobblegums");

    foreach(player in level.players) {
      player bgb::take(1);
      player bgb::take(2);
      player bgb::take(3);
    }

    return;
  }

  player bgb::take(1);
  player bgb::take(2);
  player bgb::take(3);
}

function private function_60168d75ab67ca5d(params) {
  player = undefined;
  var_b59dbd906cfe46ed = undefined;

  if(isDefined(params)) {
    var_b59dbd906cfe46ed = params[0];

    foreach(param in params) {
      var_937c2d4105a3bc27 = strtok(param, ":");

      if(isstartstr(param, "player:")) {
        player = function_a8d27574578f1f31(var_937c2d4105a3bc27[1]);
      }
    }
  }

  if(isDefined(var_b59dbd906cfe46ed)) {
    if(!isDefined(player)) {
      iprintlnbold("Setting all players' perk layouts to " + var_b59dbd906cfe46ed);

      foreach(player in level.players) {
        player function_a02470e428fd330c(var_b59dbd906cfe46ed);
      }

      return;
    }

    player function_a02470e428fd330c(var_b59dbd906cfe46ed);
  }
}

function private function_a02470e428fd330c(var_b59dbd906cfe46ed) {
  if(var_b59dbd906cfe46ed === "none") {
    zombie_perks::function_89001bef9994a3cb();
    return;
  }

  if(var_b59dbd906cfe46ed === "all") {
    zombie_perks::function_a0329bb1c47eda09();
    return;
  }

  if(var_b59dbd906cfe46ed === "core") {
    zombie_perks::function_89001bef9994a3cb();
    zombie_perks::give_perk("specialty_juggernog");
    zombie_perks::give_perk("specialty_quickrevive");
    zombie_perks::give_perk("specialty_speedcola");
    zombie_perks::give_perk("specialty_staminup");
    return;
  }

  if(var_b59dbd906cfe46ed === "launch") {
    zombie_perks::function_89001bef9994a3cb();
    zombie_perks::give_perk("specialty_juggernog");
    zombie_perks::give_perk("specialty_quickrevive");
    zombie_perks::give_perk("specialty_speedcola");
    zombie_perks::give_perk("specialty_staminup");
    zombie_perks::give_perk("specialty_elemental_pop");
    zombie_perks::give_perk("specialty_phd_flopper");
    zombie_perks::give_perk("specialty_death_perception");
    zombie_perks::give_perk("specialty_deadshot");
    zombie_perks::give_perk("specialty_m_mod");
  }
}

function private function_36119ade864b82b7(params) {
  player = undefined;

  if(isDefined(params)) {
    armor_level = int(params[0]);

    foreach(param in params) {
      var_937c2d4105a3bc27 = strtok(param, ":");

      if(isstartstr(param, "player:")) {
        player = function_a8d27574578f1f31(var_937c2d4105a3bc27[1]);
      }
    }
  }

  if(!isDefined(player)) {
    foreach(player in level.players) {
      player armor::function_b359444c252374fc(armor::function_db9ebf086f67fe92());
      player namespace_74c85f0ddf2d285f::function_fdbe2cad6d8bb7e7(armor_level);
    }

    return;
  }

  player armor::function_b359444c252374fc(armor::function_db9ebf086f67fe92());
  player namespace_74c85f0ddf2d285f::function_fdbe2cad6d8bb7e7(armor_level);
}

function private function_a51fa2105e0f353d(params) {
  weapon = undefined;
  pap_level = undefined;
  player = undefined;

  if(isDefined(params)) {
    weapon = params[0];

    foreach(param in params) {
      var_937c2d4105a3bc27 = strtok(param, ":");

      if(isstartstr(param, "player:")) {
        player = function_a8d27574578f1f31(var_937c2d4105a3bc27[1]);
        continue;
      }

      if(isstartstr(param, "pap:")) {
        pap_level = int(var_937c2d4105a3bc27[1]);
        continue;
      }

      if(isstartstr(param, "weapon:")) {
        weapon = var_937c2d4105a3bc27[1];
      }
    }
  }

  if(!isDefined(player)) {
    foreach(player in level.players) {
      player function_1693f9e934b707ea(weapon, pap_level);
    }

    return;
  }

  player function_1693f9e934b707ea(weapon, pap_level);
}

function function_1693f9e934b707ea(weapon, pap_level) {
  var_3e578008983f0cb7 = undefined;
  var_93a075a9c7373fe7 = [];
  var_63428c079ad75056 = strtok(level.mapname, "_");

  if(!isDefined(weapon)) {
    weapon = var_63428c079ad75056[var_63428c079ad75056.size - 1];
  }

  foreach(var_b87c8459d148bf6a in level.weaponmetadata) {
    if(var_b87c8459d148bf6a.iswonderweapon) {
      if(isDefined(level.var_c5111f0d24e5789a)) {
        foreach(var_85e24551e6e77484 in level.var_c5111f0d24e5789a) {
          if(var_b87c8459d148bf6a.itementry === var_85e24551e6e77484) {
            var_93a075a9c7373fe7[var_b87c8459d148bf6a.weapon] = var_b87c8459d148bf6a;
            break;
          }
        }
      }

      if(issubstr(var_b87c8459d148bf6a.weapon, var_63428c079ad75056[var_63428c079ad75056.size - 1])) {
        var_93a075a9c7373fe7[var_b87c8459d148bf6a.weapon] = var_b87c8459d148bf6a;
        continue;
      }

      if(issubstr(var_b87c8459d148bf6a.weapon, weapon)) {
        var_3e578008983f0cb7 = var_b87c8459d148bf6a.itementry;
      }
    }
  }

  if(!isDefined(var_3e578008983f0cb7)) {
    var_3e578008983f0cb7 = utility::array_random(var_93a075a9c7373fe7).itementry;
  }

  if(!isDefined(var_3e578008983f0cb7)) {
    iprintlnbold("<dev string:x415>");

    return;
  }

  var_5f6d595ca8fc8d1 = getscriptbundle(var_3e578008983f0cb7);

  if(!isDefined(level.weaponmetadata[getxhashasset(var_5f6d595ca8fc8d1.ref)].var_6ec5e9b28d8ba1f4)) {
    pap_level = 0;
  }

  spawnoptions = common_item::function_65c7b093a7001815(self.origin + anglesToForward(self.angles) * 50);
  spawnoptions.var_545526f5ef64607 = pap_level;
  item = common_item::function_61c2c0251e742ffd(var_5f6d595ca8fc8d1, undefined, spawnoptions);
}

function private function_2a1cb60a3ca2e928(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_bb6410e521a32fce();
  }
}

function private function_7e3e7ac4507e9b8b(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_76df503bca498ac5(params);
  }
}

function private function_a2ba7e26ec23c3b2(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_96f0772aadbaf24(params);
  }
}

function private function_d8d1e27ae617c238(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_3aecae5b0150ce40(params);
  }
}

function private function_b021d4c5c5fa9093(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_cc76d4f2768fccfb(params);
  }
}

function private function_4fd7b2d2e2f5598e(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_e3310c6bc5f0cc52(params);
  }
}

function private function_da3e53fbe52502eb(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_6977b98ba2ebeed9(params);
  }
}

function private function_88c3e2d1f1b5a040(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_53cd25a30a3920a(params);
  }
}

function private function_688331259da6db7(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_42d384ca3c76eee3(params);
  }
}

function private function_b9f114d16ddfab9(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_13013f80cf2fb2f9(params);
  }
}

function private function_427cca46a6c07fe1(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_ac57ca8aaf8e8179(params);
  }
}

function function_10286ffefd8b17da(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_lm_zeus_orange"], var_c581df04bc80fd1a, ["sat_stock_akimbo_lm_zeus"]);
}

function function_b13f30f59462e5ab(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_sh_corso_orange"], var_c581df04bc80fd1a, ["sat_microreflex01_sh", "sat_bar_range_sh_corso", "sat_laser_focuslaser_sh_corso", "sat_firemod_pump_sh_corso", "sat_muzzle_suppressor_sh_corso", "sat_stock_movespeed_sh_corso", "sat_underbarrel_mixunder_sh_corso"]);
}

function function_65b5ed11b8ad4a41(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_pi_atlas_orange"], var_c581df04bc80fd1a, ["sat_mag_extmag2_pi_atlas", "sat_bar_range_pi_atlas", "sat_stock_akimbo_pi_atlas", "sat_firemod_springs_pi_atlas", "sat_muzzle_suppressor_pi_atlas"]);
}

function private function_1de25903e09fcd33(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_sn_baltic_orange"], var_c581df04bc80fd1a, ["sat_ub_crossbar_sn_baltic", "sat_ironsights_sn_baltic_minigun"]);
}

function private function_9c3fc3550398e550(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_ar_vulture_orange"], var_c581df04bc80fd1a, ["sat_underbarrel_dual_fire_ar_vulture_pap", "sat_underbarrel_dual_fire_ar_vulture"]);
}

function private function_1128eb35dd4dfaba(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_dm_tasman_ultra"], var_c581df04bc80fd1a);
}

function private function_d1fba3f1fb1aafd5(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_sh_terrier_ultra"], var_c581df04bc80fd1a);
}

function private function_e3891ec2c6811d19(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_sm_mammoth_ultra"], var_c581df04bc80fd1a);
}

function private function_cb4db3a730e8257(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_sm_stoat_ultra"], var_c581df04bc80fd1a);
}

function function_f55fe9dd8591c4f6(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_dm_kara_orange"], var_c581df04bc80fd1a, ["sat_mag_extmag_dm_kara", "sat_microreflex03_dmr", "sat_muzzle_suppressor_dm_kara", "sat_bar_highcal_dm_kara", "sat_stock_adsmove_dm_kara", "sat_firemod_boltcarrier_dm_kara", "sat_laser_focuslaser_dm_kara", "sat_underbarrel_mixunder_dm_kara"]);
}

function private function_32168a598547df5f(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_ac3d92a4bc86ac2d(params);
  }
}

function private function_d25b56d985861f79(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_48270aa76a6c671f(params);
  }
}

function private function_af70f57600e93468(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_45dc39b49054520b(params);
  }
}

function private function_db3f6071558ccb35(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_53b7f32d9beb3c88(params);
  }
}

function private function_2df65d1dfd301b8c(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_cafca0d7f0551fef(params);
  }
}

function private function_a5e2cade5d168680(params) {
  players = function_e9035d5d64c6a4f4(params);

  foreach(player in players) {
    player thread function_9f76eeda3e5677e3(params);
  }
}

function function_bb6410e521a32fce(params) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  currency::add_currency_amount(#"essence", 50000);
  currency::add_currency_amount(#"rare_salvage", 50000);
  currency::add_currency_amount(#"salvage", 50000);
  zombie_perks::function_89001bef9994a3cb();
  zombie_perks::function_a0329bb1c47eda09();
  primary_equipment = ["equip_cluster_grenade"];
  equipment_mp::giveequipment(utility::array_random(primary_equipment), "primary");
  equipment_mp::giveequipment("equip_decoy", "secondary");
  function_5641171d0af273f7();
  bgb::function_c068e36660508e7c("perkaholic");
  bgb::function_c068e36660508e7c("free_fire");
  bgb::function_c068e36660508e7c("idle_eyes");
  killstreaks = ["dawg"];
  killstreaks::awardkillstreak(utility::array_random(killstreaks), "other", undefined, undefined, undefined, 1);
  namespace_74c85f0ddf2d285f::function_fdbe2cad6d8bb7e7(3);
  var_30d4e33cc4e1705f = utility::array_random(["super_healing_aura", "super_frenzied_guard", "super_energy_mine", "super_aether_shroud", "super_dark_flare", "super_tesla_storm", "super_frost_blast", "super_wiley_fox"]);
  thread perkpackage::perkpackage_givedebug(var_30d4e33cc4e1705f);
  function_f1fa974d7683ac26();
}

function function_96f0772aadbaf24(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_t10_item_weapon_sh_p25_uncle12_orange"], var_c581df04bc80fd1a, ["t10_muzzles_choke2_sh_uncle12", "t10_bar_highcal_sh_uncle12", "t10_mags_extclip2_sh_uncle12", "t10_stocks_hipfiremove_sh_uncle12", "t10_lasers_hipaccuracy_sh_uncle12"]);
}

function function_3aecae5b0150ce40(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_t10_item_weapon_sh_p27_jhavana_orange"], var_c581df04bc80fd1a, ["t10_muzzles_suppressor_sh_jhavana", "t10_underbarrel_mixunder2_sh_jhavana", "t10_mags_extclip2_sh_jhavana", "t10_grips_mixgrip_sh_jhavana", "t10_stocks_hipfiremove_sh_jhavana", "t10_ammo_12g_db_sh_jhavana", "t10_lasers_focuslaser_sh_jhavana"]);
}

function function_cc76d4f2768fccfb(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_sh_akita_orange"], var_c581df04bc80fd1a, ["sat_ammo_12g_short_db_sh_akita", "sat_bar_range_sh_akita", "sat_grip_sh_akita", "sat_ironsights_sh_akita", "sat_laser_hipaccuracy_sh_akita", "sat_mag_extmag2_sh_akita", "sat_muzzle_mono_suppressor_sh_akita", "sat_rec_sh_akita", "sat_stock_sh_akita", "sat_underbarrel_recoil_sh_akita"]);
}

function function_e3310c6bc5f0cc52(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_la_fang_orange"], var_c581df04bc80fd1a);
}

function function_6977b98ba2ebeed9(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_pi_timir_orange"], var_c581df04bc80fd1a, ["sat_bar_highcal_pi_timir", "sat_stock_akimbo_pi_timir"]);
}

function function_ac3d92a4bc86ac2d(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_t10_item_weapon_ar_p06_asvalor_orange"], var_c581df04bc80fd1a, ["t10_microreflex01_ar", "t10_ub_gl_smoke_ar_asvalor", "t10_stocks_mixstock2_ar_asvalor", "t10_bar_ar_p06", "t10_mags_extclip3_ar_asvalor", "t10_grips_quickdraw_ar_asvalor", "t10_lasers_strelok_ar_asvalor", "t10_firemod_boltcarrier_ar_asvalor"]);
}

function function_53cd25a30a3920a(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_ar_vulture_orange"], var_c581df04bc80fd1a, ["sat_microreflex01_ar", "sat_muzzle_mono_suppressor_ar_vulture", "sat_bar_range_ar_vulture", "sat_grip_quickdraw_ar_vulture", "sat_mag_extmag2_ar_vulture", "sat_stock_hipfiremove_ar_vulture", "sat_underbarrel_recoil_ar_vulture", "sat_firemod_springs_ar_vulture"]);
}

function function_42d384ca3c76eee3(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_ar_heron_orange"], var_c581df04bc80fd1a, ["sat_microreflex01_ar", "sat_muzzle_mono_suppressor_ar_heron", "sat_bar_range_ar_heron", "sat_grip_quickdraw_ar_heron", "sat_mag_extmag2_ar_heron", "sat_laser_strelok_ar_heron", "sat_underbarrel_recoil_ar_heron", "sat_firemod_springs_ar_heron"]);
}

function function_13013f80cf2fb2f9(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_sl_crossbow_orange"], var_c581df04bc80fd1a, ["sat_mag_tribolt_sl_crossbow", "sat_ammo_crossbow_bolt_explode"]);
}

function function_ac57ca8aaf8e8179(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_lm_hades_orange"], var_c581df04bc80fd1a, ["sat_mag_extmag2_lm_hades"]);
}

function function_8bcaae76cd9d0ca5(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_lm_zeus_orange"], var_c581df04bc80fd1a, ["sat_stock_akimbo_lm_zeus"]);
}

function function_38963ca6e38777be(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_sh_corso_orange"], var_c581df04bc80fd1a, ["sat_microreflex01_sh", "sat_bar_range_sh_corso", "sat_laser_focuslaser_sh_corso", "sat_firemod_pump_sh_corso", "sat_muzzle_suppressor_sh_corso", "sat_stock_movespeed_sh_corso", "sat_underbarrel_mixunder_sh_corso"]);
}

function function_f1fa974d7683ac26(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_sn_baltic_orange"], var_c581df04bc80fd1a, ["sat_ub_crossbar_sn_baltic", "sat_ironsights_sn_baltic_minigun"]);
}

function function_84a58c1f69437814(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_pi_atlas_orange"], var_c581df04bc80fd1a, ["sat_mag_extmag2_pi_atlas", "sat_bar_range_pi_atlas", "sat_stock_akimbo_pi_atlas", "sat_firemod_springs_pi_atlas", "sat_muzzle_suppressor_pi_atlas"]);
}

function function_a0f3dbdf8009cf91(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_dm_kara_orange"], var_c581df04bc80fd1a, ["sat_mag_extmag_dm_kara", "sat_microreflex03_dmr", "sat_muzzle_suppressor_dm_kara", "sat_bar_highcal_dm_kara", "sat_stock_adsmove_dm_kara", "sat_firemod_boltcarrier_dm_kara", "sat_laser_focuslaser_dm_kara", "sat_underbarrel_mixunder_dm_kara"]);
}

function function_48270aa76a6c671f(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_t10_item_weapon_ar_p47_gilroy_orange"], var_c581df04bc80fd1a, ["t10_muzzles_suppressor_ar_gilroy", "t10_bar_highcal_ar_gilroy", "t10_underbarrel_gl_dc_ar_gilroy", "t10_mags_10rd_ar_gilroy", "t10_grips_mixgrip_ar_gilroy", "t10_stocks_adsmove_ar_gilroy", "t10_lasers_hipaccuracy_ar_gilroy", "t10_firemod_springs_ar_gilroy"]);
}

function private function_76df503bca498ac5(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  var_5f93dc298e7c7e1f = params[1] != "0";

  if(var_5f93dc298e7c7e1f) {
    function_73e9d8333305c222(["zm_t10_item_weapon_sn_p09_droger_orange"], var_c581df04bc80fd1a, ["t10_firemod_trigger_sn_droger", "t10_mags_extclip2_sn_droger"]);
    return;
  }

  function_73e9d8333305c222(["zm_t10_item_weapon_sn_p08_ultiger_orange"], var_c581df04bc80fd1a, ["t10_mags_extclip2_sn_ultiger", "t10_bar_highcal_sn_ultiger", "t10_stocks_hipfiremove_sn_ultiger", "t10_lasers_mixlaser_sn_ultiger", "t10_firemod_bolt_sn_ultiger"]);
}

function function_53b7f32d9beb3c88(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_pi_alcor_orange"], var_c581df04bc80fd1a, ["sat_laser_hipaccuracy_pi_alcor", "sat_mag_extmag2_pi_alcor", "sat_stock_akimbo_pi_alcor"]);
}

function function_45dc39b49054520b(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_t10_item_weapon_pi_p13_usugar9_orange"], var_c581df04bc80fd1a, ["t10_akimbo_usugar9", "t10_mags_extclip2_pi_usugar45", "t10_firemod_trigger_pi_usugar45"]);
}

function function_cafca0d7f0551fef(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_t10_item_weapon_pi_p14_stiger_orange"], var_c581df04bc80fd1a, ["t10_akimbo_stiger", "t10_mags_extclip3_pi_stiger", "t10_muzzles_suppressor_pi_stiger", "t10_bar_range_pi_stiger", "t10_lasers_hipaccuracy_pi_stiger"]);
}

function function_9f76eeda3e5677e3(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_t10_item_weapon_pi_p12_paris30_orange"], var_c581df04bc80fd1a, ["t10_akimbo_paris30", "t10_mag_burst_pi_paris30", "t10_selectburst_pi_paris30"]);
}

function function_7f922b3445957602(params) {
  var_c581df04bc80fd1a = params[0] != "0";
  function_73e9d8333305c222(["zm_sat_item_weapon_ww_firefly"], var_c581df04bc80fd1a);
}

function function_73e9d8333305c222(var_f5014f8d49ac38, var_c581df04bc80fd1a = 1, attachments) {
  weaponslist = var_f5014f8d49ac38;
  var_c052fa2749fb7aae = utility::array_random(weaponslist);

  if(!var_c581df04bc80fd1a) {
    var_c052fa2749fb7aae = utility::string_replace(var_c052fa2749fb7aae, "_orange", "");
  } else if(!issubstr(var_c052fa2749fb7aae, "_orange")) {
    var_c052fa2749fb7aae += "_orange";
  }

  var_35a0d33d42f16f6d = getscriptbundle("itemspawnentry:" + var_c052fa2749fb7aae);
  spawnoptions = common_item::function_b5f9898fe07a29f9(self);
  weaponobj = item_weapon::function_477bf1207c6672a5(var_35a0d33d42f16f6d);
  spawnoptions.weapon = weaponobj;

  if(isDefined(attachments)) {
    foreach(attachment in attachments) {
      new_weapon = weapons::addattachmenttoweapon(spawnoptions.weapon, attachment);

      if(isDefined(new_weapon)) {
        spawnoptions.weapon = new_weapon;
      }
    }
  }

  weaponitem = common_item::function_61c2c0251e742ffd(var_35a0d33d42f16f6d, undefined, spawnoptions);

  if(var_c581df04bc80fd1a) {
    weaponitem.var_951c89546ec50477 = 3;
    var_a712e5c1310e4718 = ["brainrot", "deadwire", "napalmburst", "cryofreeze", "shadowvortex", "shatterblast", "lightray"];
    ammomodname = utility::array_random(var_a712e5c1310e4718);
    var_ace202d0c6b9306a = 0;

    while(!isDefined(level.ammo_mods[ammomodname])) {
      ammomodname = utility::array_random(var_a712e5c1310e4718);
      var_ace202d0c6b9306a++;

      if(var_ace202d0c6b9306a > 10) {
        ammomodname = undefined;
      }
    }

    weaponitem.ammomod_name = ammomodname;
  }

  common_item::function_2b5e2ff57d5f392(weaponitem);
}

function private function_2d3253c1e36508ff(params) {
  player = undefined;

  if(isDefined(params)) {
    player = function_a8d27574578f1f31(params[0]);

    foreach(param in params) {
      var_937c2d4105a3bc27 = strtok(param, ":");

      if(isstartstr(param, "player:")) {
        player = function_a8d27574578f1f31(var_937c2d4105a3bc27[1]);
      }
    }
  }

  if(!isDefined(player)) {
    level.var_30b8287d56bb98de = !level.var_30b8287d56bb98de;

    foreach(player in level.players) {
      if(level.var_30b8287d56bb98de) {
        iprintlnbold("Giving infinite self revives to all players");
        player laststand::function_39844c1e879cc048(9999);
        continue;
      }

      iprintlnbold("Removing self revives from all players");
      player laststand::function_39844c1e879cc048(0);
    }

    return;
  }

  player.var_30b8287d56bb98de = !player.var_30b8287d56bb98de;

  if(player.var_30b8287d56bb98de) {
    player laststand::function_39844c1e879cc048(9999);
    return;
  }

  player laststand::function_39844c1e879cc048(0);
}

function private function_7e41c227f323cc59(timeoutendnotify, clearnotify) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  spawn_point = undefined;
  var_34a9f08379082aa2 = [];

  if(!isDefined(self)) {
    return;
  }

  if(isDefined(self.var_e596d52df0e4ad4)) {
    zone_manager::function_ce45b62d4566c1e4(self.var_e596d52df0e4ad4.zone_struct, self, 0);
  }

  if(self isvehicleactive() && isDefined(self.vehicle) && self.vehicle vehicle::is_boat()) {
    self leavevehicle(0);

    while(isDefined(self.vehicle)) {
      waitframe();
    }
  }

  if(isDefined(level.var_89fd4e9ed5a695af)) {
    profilestart();
    spawnpoint = level[[level.var_89fd4e9ed5a695af]](self);
    profilestop();
  } else {
    spawnpoint = namespace_af5a2e4a7277c1d::function_4edc86bda6052f6e();
  }

  if(!isDefined(spawnpoint)) {
    if(isDefined(self.var_c713f483656fb3dd)) {
      var_8a87eb49936b3ae2 = self.var_c713f483656fb3dd.var_6f9c4e415e80942f;
      spawnpoint = namespace_af5a2e4a7277c1d::function_c107082b3aabba7d(var_8a87eb49936b3ae2);
    }
  }

  if(!isDefined(spawnpoint)) {
    spawnpoint = self[[level.getspawnpoint]]();
  }

  assert(isDefined(spawnpoint), "<dev string:x436>" + self.name);

  if(isDefined(spawnpoint)) {
    should_teleport = self.var_e39ecdb6e8092826 || self.var_946d3fe38a85ecfb ? 0 : 1;
    game_utility::fadetoblackforplayerkeepui(self, 1, 0.25);

    if(!player::isinlaststand(self)) {
      self dodamage(self.health + 100, self.origin, self);
      waitframe();
    }

    if(isalive(self) && !self isspectatingplayer()) {
      self setvelocity((0, 0, 0));
      self setOrigin(spawnpoint.origin, should_teleport);
      self setplayerangles(spawnpoint.angles);
      waitframe();
      playFX(level._effect["oob_teleport_splash"], self.origin);
    }

    level thread game_utility::fadetoblackforplayerkeepui(self, 0, 0.25);
  }
}

function private function_c7b8ae0344379472() {
  level endon(#"game_ended");
  utility::flag_wait("begin_round_logic");

  foreach(doorbuy in level.a_s_doorbuys) {
    if(isDefined(doorbuy.interact)) {
      doorbuy.interact interaction::function_e4a4753e6eac02d7();
    }
  }
}

function private function_1c370c8f9963bfe2(params) {
  all_ai = getaiarray();

  foreach(ai in all_ai) {
    ai kill();
  }
}

function private function_309ae33b63d236f3() {
  level endon(#"game_ended");
  utility::flag_wait_any("loot_roulette_initialized", "loot_roulette_disabled");

  if(utility::flag("loot_roulette_initialized")) {
    namespace_ad415de7a4f1a769::function_4f3a09596afa4f87(&function_6682f1ce8afec332);
  }
}

function private function_6682f1ce8afec332(subclass, position, angles, var_e22515fa4eb37b17, var_5d4ca5032c7f3b76, index) {
  if(isDefined(subclass)) {
    subclass = getscriptbundle(subclass);
    var_6c190092cbb9bb14 = {
      #var_7641cfe6462ad78c: var_5d4ca5032c7f3b76, #var_82fb01db4c58032: angles, #spawn_pos: position, #zombie_type: subclass.name
    };
    zm_utility::function_5f46b6e741572ed0(var_e22515fa4eb37b17, ["normal"], &function_7aaf7eeff3c77f6a, var_6c190092cbb9bb14);
  }
}

function private function_7aaf7eeff3c77f6a(sparams) {
  zombie = agent_manager::spawn_agent(sparams.zombie_type, sparams.spawn_pos, sparams.var_82fb01db4c58032, "team_two_hundred");

  if(isDefined(zombie)) {
    zombie agent_spawner::function_ce10e453e7f7bb8e(sparams.spawner);
    zombie.no_powerups = 1;

    if(sparams.var_7641cfe6462ad78c) {
      zombie.var_a13bed1ac47e1b2c = 1;
    }

    zombie val::group_set("roulette_ai_spawn", 0);
    wait 0.25;
    zombie val::group_reset("roulette_ai_spawn");
    return zombie;
  }
}

function function_f3ae3c143cc88a3a() {
  function_f1a8355f3b3f3da("samtrial", "script_noteworthy");
  function_f1a8355f3b3f3da("samtrial_killzone", "script_noteworthy");
  function_f1a8355f3b3f3da("samtrial_holdzone", "script_noteworthy");
  function_f1a8355f3b3f3da("samtrial_holdzone_and_killzone", "script_noteworthy");
}

function function_f1a8355f3b3f3da(name, type) {
  var_62638af37653ded7 = utility::getStructArray(name, type);

  foreach(destination in var_62638af37653ded7) {
    var_90db3ca596abe899 = function_e5fd24c8ee2b91cb(destination.script_location);

    foreach(col in var_90db3ca596abe899) {
      col notsolid();
    }
  }
}

function function_e5fd24c8ee2b91cb(var_be0b569819ed320) {
  var_90db3ca596abe899 = [];
  var_609b50508c1ded90 = getEntArray("trial_col", #targetname);

  if(isDefined(var_609b50508c1ded90)) {
    foreach(trial_col in var_609b50508c1ded90) {
      if(trial_col.script_location == var_be0b569819ed320) {
        var_90db3ca596abe899[var_90db3ca596abe899.size] = trial_col;
      }
    }
  }

  return var_90db3ca596abe899;
}

function gettracecontents(contentsfor = "default") {
  switch (contentsfor) {
    case #"toma_strike":
      return ["physicscontents_water", "physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_vehicle", "physicscontents_characterproxy"];
    case #"hash_7038dec66d8275be":
    default:
      return ["physicscontents_water", "physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_vehicle"];
  }
}

function private function_8c7cf78fb5a864f8() {
  self notify(#"hash_360683a4c87be6eb");
  self endon(#"hash_360683a4c87be6eb");
  self endon(#"death");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"hash_ef47b53296157ce6");
    weapons = self getweaponslistprimaries();

    foreach(weapon in weapons) {
      self setweaponammostock(weapon, weaponmaxammo(weapon));
    }
  }
}

function private function_ade6654fd796e429(params) {
  activator = params.activator;
  trap_name = params.trap_name;
  var_3d5b45f716852725 = "splash_" + trap_name;

  foreach(player in level.players) {
    player thread hud_message::showsplash(var_3d5b45f716852725, undefined, activator);
  }
}

function private function_d8f1ec0f93a731df(weapon, teammate) {
  if(self.team != teammate.team) {
    return;
  }

  var_f701773818298fb4 = 1;

  if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
    var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, teammate);
  }

  if(!var_f701773818298fb4) {
    return;
  }

  if(weapon.var_727203abf46db6d1 && !player::isinlaststand(self)) {
    if(player::isinlaststand(teammate)) {
      thread function_988ffebc67841664(teammate);
    }
  }
}

function private function_988ffebc67841664(teammate) {
  level endon(#"game_ended");
  val::set("WEAPON_REVIVE_TAMMATE_FLAG_ZM", "toggle_remote_revive", 1);

  if(!teammate.beingrevived && teammate.laststandreviveent) {
    teammate.beingremoterevived = 1;
    reviveent = teammate.laststandreviveent;
    reviveent notify(#"trigger", self);
  }

  teammate utility::waittill_notify_or_timeout("laststand_revived", 10);

  if(self) {
    val::reset("WEAPON_REVIVE_TAMMATE_FLAG_ZM", "toggle_remote_revive");
  }
}

function function_8ded22154ab967d4(spawnpoint) {
  self endon(#"disconnect");
  self function_eceef703be8d89c3(spawnpoint.origin);

  if(self getclientomnvar("ui_br_squad_eliminated_active") == 0) {
    var_7a9ca10a30ea7f85 = 1;
    utility::fadetoblackforplayer(self, 1, 0, 1, 1, "fadeToBlackIntermission");
  }

  wait 1;

  if(var_7a9ca10a30ea7f85) {
    level thread utility::fadetoblackforplayer(self, 0, 1, 1, 1, "fadeToBlackIntermission");
  }
}

function private function_1c2edc817fcecd9f(weapon) {
  return weapon.basename == "sat_me_ballisticknife_mp";
}

function private on_weapon_change(params) {
  var_7068c97ad157148 = weapon::getweaponrootname(params.weapon);

  if(var_7068c97ad157148 == "sat_me_nashira" || var_7068c97ad157148 == "sat_me_elnath") {
    thread function_abbbf012be970db8();
  }
}

function private function_abbbf012be970db8() {
  self notify(#"hash_a5a1cf96a261962b");
  self endon(#"hash_a5a1cf96a261962b");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.var_fd68d41f12eb9022 = undefined;

  while(true) {
    result = utility::waittill_any_return("heavy_melee_in", "weapon_change");

    if(result == "weapon_change") {
      return;
    }

    self.var_fd68d41f12eb9022 = 1;
    result = utility::waittill_any_return("heavy_melee_start", "melee_fired", "weapon_change", "mantle_start", "offhand_end");
    self.var_fd68d41f12eb9022 = undefined;

    if(result == "weapon_change") {
      return;
    }

    waitframe();
  }
}

function private function_4b24165e9a654aa1(params) {
  setDvar(@ "hash_330e06df155c6425", 0);
}

function private pre_gesture_weapon_fired(params) {
  val::set("zm_gestures", "interactions", 0);
  val::set("zm_gestures", "weapon_pickup", 0);
}

function private on_gesture_weapon_fired(params) {
  gesture = params.gesture;
  thread function_57dd0ed6270eb249(gesture);
}

function private on_gesture_weapon_fire_failed(params) {
  if(isPlayer(self)) {
    val::reset("zm_gestures", "interactions");
    val::reset("zm_gestures", "weapon_pickup");
  }
}

function private function_57dd0ed6270eb249(gesture) {
  while(isPlayer(self) && self function_a6d700f2335edc93()) {
    waitframe();
  }

  if(isPlayer(self)) {
    val::reset("zm_gestures", "interactions");
    val::reset("zm_gestures", "weapon_pickup");
  }
}