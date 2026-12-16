/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_gametype_bongo.gsc
*********************************************************/

#using scripts\mp\ai\ai_category.gsc;
#using script_149ff34eed9c940e;
#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_177814a24639f88a;
#using scripts\mp\loot\common_inventory.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_239a365a92ee4476;
#using script_2498b7c75f1dee2d;
#using script_281f743dd62ba3d7;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_gametype_resurgence.gsc;
#using script_32d93a194074fa6a;
#using script_35ee5e2cef30eea2;
#using script_3953cae29477fdd4;
#using scripts\mp\currency.gsc;
#using script_3c8ea7f78632414c;
#using scripts\mp\magicbox.gsc;
#using script_4e799892aa6878b1;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using script_53d999e26576a580;
#using scripts\mp\loot\common_cache.gsc;
#using script_5b34ba0cf5f2a07;
#using script_61b40095fd0502f0;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\mp\br\gametypes\br_spectate.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\mp\common\equipment\decoy_grenade.gsc;
#using script_734dce84c468439b;
#using script_76a9469bdb2c8bb1;
#using script_7c0a42353e91fe0a;
#using script_cf99b3cf14a336f;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ae_utility;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\create_script_utility;
#using scripts\common\devgui;
#using scripts\common\mega_jump;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_compass;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\armor;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\challenges;
#using scripts\mp\equipment;
#using scripts\mp\events;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_ammo;
#using scripts\mp\loot\common_item_redeploy_token;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\mp_gameskill;
#using scripts\mp\playerlogic;
#using scripts\mp\rank;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace br_gametype_bongo;

function private autoexec __init__system__() {
  system::register(#"hash_e9283b3c8203a86b", #"br_ftue", undefined, &function_1bcc113b03d90ea4);
}

function main() {
  level.var_dd10333ade220938 = &init;
  br::main();
  lui_game_event_aggregator::registeronluieventcallback(&luinotifylistener);
  level.onplayerconnect = &onplayerconnect;
  level.modeloadoutupdateammo = &brloadoutupdateammo;
  create_script_utility::initialize_create_script();
  level thread ai_mp_controller::function_71bf1a00b0b8d267();
  utility::flag_wait("ai_spawn_director_initialized");
  level.totalspawnedai = 0;
  level.var_1e9432f20e98727f = 0;
  ai_spawn_director::function_c83497dcedebe189(&function_f7ca46b47cd383c6);
  level.var_129ae32cb395a9b2 = 1;
  level thread namespace_5970578351c6b870::init();
  namespace_775af9b7afedb6d1::function_af704fa5835178c9(3);
  var_939bf28f6913716d = createentitytypemask(["etype_ai", "etype_vehicle", "etype_turret", "etype_scriptmover"]);
  utility::callsharedfunc(#"hash_c3b495b702a9a954", #"init", var_939bf28f6913716d);
  weapons::function_735029c75b75fc4a("decoy_grenade");
  weapons::registerusedcallback("decoy_grenade", &function_12d3e6293a73c2b);
  br_monkey_bomb::init();

  if(isDefined(level.var_d75b25dcd841b686)) {
    [[level.var_d75b25dcd841b686]]();
  }

  level thread namespace_7a356570d87c3c16::init();
  level.brgametype.dialogprefix = "dx_br_brbm_";
}

function init() {
  br_gametypes::disablefeature(#"hash_5aaafc2b620d773c");
  br_gametypes::enablefeature(#"hash_7a655b41b7ab5262");
  setDvar(@ "hash_f8822db2f03f2db2", 1);
  utility::registersharedfunc(#"gametype", #"hash_e1a48c13a7e1e696", &onstartgametype);
  utility::registersharedfunc(#"gametype", #"markplayeraseliminatedonkilled", &markplayeraseliminatedonkilled);
  utility::registersharedfunc(#"telemetry", #"hash_c2ff97bbe61f0a3f", &function_4b3f03861f9d84f2);
  utility::registersharedfunc(#"challenges", #"hash_8c96973f38ba6767", &function_b023f79a238af6c2);
  utility::registersharedfunc(#"challenges", #"hash_6f27f58883286481", &function_5630a424365d6258);
  utility::registersharedfunc(#"challenges", #"hash_f7f21e7a2c2c67a4", &function_802cd3977a14218f);
  utility::registersharedfunc(#"challenges", #"hash_3a656de5d74b8c5", &function_6b45ab0efdcc9f96);
  utility::registersharedfunc(#"dawg", #"hash_dcb19f7ac172bc76", &function_a6cc0e69a3ee461f);

  if(getdvarint(@ "hash_96c7a6018b4d886", 1)) {
    level callback::add(#"on_super_use_finished", &function_68200d5bc659c0d5);
    level callback::add(#"hash_bc34a094578a56b7", &function_7a1543ba502d0376);
    level callback::add(#"hash_38b2572138ff7edc", &function_dc24ba8ef5faebe8);
  }

  if(getdvarint(@ "hash_fc996f940e123cef", 0)) {
    level callback::add(#"hash_aa7c0dbef3e86ee4", &function_21410e464931875c);
  }

  if(getdvarint(@ "hash_9a24546b5ffd8cf3", 0) != 1) {
    level callback::add("bongo_cradle_gas_expanding", &function_5f6d33567e962f8b);
  }

  if(getdvarint(@ "hash_d525cd4753d86dfe", 1)) {
    utility::registersharedfunc(#"gametype", #"hash_4d30403ee025b771", &function_493fcd4e3e24cba1);
  }

  if(getdvarint(@ "hash_9437eaeb2611bed", 1)) {
    events::function_b8b24a291af69f1d();
    level.var_2365b76f19ea37ea = &function_2365b76f19ea37ea;
  }

  if(getdvarint(@ "hash_b93dc42c107f8ad4", 0) == 1) {
    setomnvar(o "ui_br_resurgence_respawn_enabled", 1);
    level.brgametype.respawnenable = 1;
    level.respawndelay = getdvarint(@ "hash_3d7b6d32ef954953", 90);
    level.var_528d678aa54b1f26 = getdvarint(@ "hash_9ad97ad901e22d7e", 2);
    level.var_8690dec2acaf2b3 = getdvarint(@ "hash_b10c1f8e0655fd6e", 1) == 1;

    if(level.var_8690dec2acaf2b3) {
      level.var_be7dc7b1a3809a1f = getdvarint(@ "hash_5d2fe8129b7c8f5d", 1) == 1;
    }

    utility::registersharedfunc(#"gametype", #"circletimer", &circletimer);
    utility::registersharedfunc(#"gametype", #"playergulagautowinwait", &playergulagautowinwait);
    utility::registersharedfunc(#"gametype", #"playerkilledspawn", &playerkilledspawn);
    utility::registersharedfunc(#"gametype", #"triggerrespawnoverlay", &triggerrespawnoverlay);
    utility::registersharedfunc(#"gametype", #"onspawnplayer", &onspawnplayer);
    utility::registersharedfunc(#"gametype", #"hash_7441ed4c82dce578", &function_358fbfe7ed4ab979);
    callback::add(#"player_item_pickup", &function_a9cc756d803543a5);
  }

  level.var_9455be8dc926ce7b = getdvarint(@ "hash_f851134f5e3344b3", 0);

  if(level.var_9455be8dc926ce7b == 1) {
    level.var_2a04d6af4dc510d7 = getdvarint(@ "hash_a43964299f2fe76c", 4);
    level.var_8adaef60fe79cdc3 = getdvarint(@ "hash_3d2b1d3e5437b7d4", 0) == 1;
  }

  level callback::add(#"player_weapon_change", &function_77fd0cdd4306c912);
  level callback::add(#"hash_a53dbb54312833e9", &function_ffc8fdaddd15f3a9);
  level callback::add("zombie_melee_pre", &function_15ca8eb0cb0049bc);
  level callback::add("GuildBotInitOverride", &function_b7d9926f8689a93d);
  level callback::add(#"player_death", &function_b1aba1b51a0d44d7);
  level callback::add(#"player_disconnect", &function_b1aba1b51a0d44d7);
  level callback::add(#"on_ai_killed", &onagentkilled);
  level callback::add(#"hash_ab3afa9c65b57dc9", &function_ce8b77c5f4063e91);
  level callback::add(#"player_used_item", &function_b424b66bf9048ab0);
  level callback::add(#"on_used_super", &function_7c22a3bc6a315a9b);
  level callback::add(#"hash_6d84bb11b9d0a738", &function_e82f7ede9c660f85);
  utility::registersharedfunc(#"br_infils", #"hash_f3c68636c0e494a1", &function_be334704d96df6b0);
  utility::registersharedfunc(#"gametype", #"allowmeleevehicledamage", &function_c3daa1416b99eb6a);
  utility::registersharedfunc(#"bongo", #"hash_e4108d66df2f65d3", &function_3b4bee4a10e4fc72);
  utility::registersharedfunc(#"bongo", #"hash_ccf830b44797af61", &function_38da480cae458734);
  utility::registersharedfunc(#"bongo", #"hash_bcaa98394557d852", &function_12c802b01c13329);
  utility::registersharedfunc(#"dawg", #"hash_70fa1fdad51f3de7", &function_ecb37cd67f5ac146);
  utility::registersharedfunc(#"hash_b8f5b4ffeda887e3", #"hash_bcbfb56578aa60e", &function_6eaff88c5aa159fc);
  utility::registersharedfunc(#"gametype", #"hash_f9e2fd3c47c40374", &function_ecba7a34dc3dca21);

  if(getdvarint(@ "hash_ab9d174ee749fb7c", 1)) {
    utility::registersharedfunc(#"common_item_weapon", #"hash_79fad35fafa507cc", &function_5bb506241fcceb23);
    utility::registersharedfunc(#"common_item_weapon", #"hash_a09b97b1335d2c79", &function_1436202e0ca47ce4);
  }

  thread function_8477f14dd10fca72();
  thread function_3a9fbc1e338ab1dc();
  thread function_fe8d148f4fd52d1e();
  utility::callsharedfunc(#"bongo", #"hash_78743c4ea292242b");

  function_e843548d6ce02b75();
  thread function_b8f8a2460061c23e();
}

function private function_fe8d148f4fd52d1e() {
  level waittill(#"hash_bb95e0eb0e85637");
  game["dialog"]["gametype"] = "";
  game["dialog"]["primary_objective"] = "sabm_wzba_boio";
  game["dialog"]["circle_closing"] = "sabm_wzba_bogc";
  game["dialog"]["final_circle"] = "sabm_wzba_bofc";
  game["dialog"]["deploy_squad_leader"] = "sabm_wzba_botl";
  game["dialog"]["respawning_enemy_in_area"] = "sabm_wzba_boeo";
  game["dialog"]["team_victory"] = "sabm_wzba_bogw";
  game["dialog"]["team_loss"] = "";
  game["dialog"]["last_man_standing"] = "sabm_wzba_boms";
  game["dialog"]["prematch_end"] = "sabm_wzba_boed";
  game["dialog"]["prematch_enter"] = "sabm_wzba_boer";
  game["dialog"]["top_10"] = "sabm_wzba_bote";
  game["dialog"]["top_2"] = "sabm_wzba_botw";
  game["dialog"]["top_25"] = "sabm_wzba_botf";
  game["dialog"]["top_5"] = "sabm_wzba_bofi";
  game["dialog"]["offense_obj"] = "";
  game["dialog"]["defense_obj"] = "";
  game["dialog"]["obj_extraction"] = "";
  game["dialog"]["first_circle"] = "";
  game["dialog"]["new_circle"] = "";
  game["dialog"]["match_start"] = "";
  game["dialog"]["supply_drop_incoming"] = "";
  game["dialog"]["top_3"] = "";
  game["dialog"]["top_50"] = "";
  game["dialog"]["top_5_lose"] = "";
  game["dialog"]["top_10_lose"] = "";
  game["dialog"]["top_25_lose"] = "";
  game["dialog"]["finish_calls"] = "";
  game["dialog"]["br_sitrep_circle_in"] = "";
  game["dialog"]["br_sitrep_circle_mixed"] = "";
  game["dialog"]["br_sitrep_circle_out"] = "";
  game["dialog"]["br_sitrep_circle_outfar"] = "";
}

function private function_6eaff88c5aa159fc(activityinstance) {
  activitytype = activityinstance.type;
  activityorigin = activity_instance_common::function_776ee11e7acc64a5(activityinstance);
  activityinstanceid = activityinstance.id;
  br_analytics::function_b63e427a9d8c7f20(activitytype, activityorigin, activityinstanceid);
}

function private function_8477f14dd10fca72() {
  level waittill(#"hash_5c4f91c47dfb2ee6");
  utility::registersharedfunc(#"player", #"isplayerwaitingresurgencerespawn", &function_d21c5807836ea93c);
  utility::callsharedfunc(#"bongo", #"hash_e438fed9d0ae7675");
}

function private function_d5837527917f714c(player) {
  return !namespace_2afd1329f38a0c5e::items_respawntokendisabled() && namespace_2afd1329f38a0c5e::function_6932ae7663f88c8e();
}

function private markplayeraseliminatedonkilled() {
  return !function_d5837527917f714c(self);
}

function private function_3a9fbc1e338ab1dc() {
  utility::flag_wait("activity_nexus_init_complete");
  activity_common::function_9fd46b47e0d8481d(6, &function_80549647da0bf11d);
}

function private function_e82f7ede9c660f85(params) {
  oldweapon = params.oldweapon;
  newweapon = params.newweapon;
  var_160c7928ef9a8280 = item_weapon::function_a23ea7289efe03ed(oldweapon);
  var_5e349add54e29fab = item_weapon::function_a23ea7289efe03ed(newweapon);

  if(var_160c7928ef9a8280 && var_5e349add54e29fab) {
    if(namespace_59f541aa58338894::function_2e03bb7a00789440(var_160c7928ef9a8280, var_5e349add54e29fab)) {
      return true;
    }
  }

  return false;
}

function function_493fcd4e3e24cba1(params) {
  activityinstance = params.activityinstance;
  var_6ed30aec353fd4dc = params.var_6ed30aec353fd4dc;
  exp = params.exp;

  if(isDefined(activityinstance.var_bb1d8da7823929c3)) {
    var_332f929de1894b2b = activityinstance.var_bb1d8da7823929c3.var_332f929de1894b2b;
  } else if(isDefined(activityinstance)) {
    var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activityinstance);
  }

  if(!isDefined(exp)) {
    exp = var_332f929de1894b2b.var_eee681d9591bb1a1 ?? 0;
  }

  scoreevent = #"hash_376a621453a0fd19";

  if(isDefined(var_6ed30aec353fd4dc)) {
    scoreevent = var_6ed30aec353fd4dc;
  } else if(var_332f929de1894b2b.var_b7cb63381d74cf9f) {
    scoreevent = var_332f929de1894b2b.var_b7cb63381d74cf9f;
  }

  if(isDefined(params.player)) {
    player = params.player;
    player thread points::doscoreevent(scoreevent, undefined, undefined, exp, undefined, undefined, undefined, undefined, undefined, undefined, {
      #var_ef32324b503188b8: 1
    });
    weaponxp = int(exp * 0.2);
    lastweaponobj = player.lastnormalweaponobj;
    player br::givebrweaponxp(#"", weaponxp, lastweaponobj, 0, 0);
    return;
  }

  var_86737cbe11bf496e = activityinstance.var_86737cbe11bf496e ?? [];

  foreach(player in var_86737cbe11bf496e) {
    player thread points::doscoreevent(scoreevent, undefined, undefined, exp, undefined, undefined, undefined, undefined, undefined, undefined, {
      #var_ef32324b503188b8: 1
    });
    weaponxp = int(exp * 0.2);
    lastweaponobj = player.lastnormalweaponobj;
    player br::givebrweaponxp(#"", weaponxp, lastweaponobj, 0, 0);
  }
}

function private onstartgametype() {
  function_8ea16ca3f07fde8f();
}

function private brloadoutupdateammo(loadoutweapons) {
  if(!flags::gameflag("prematch_done")) {
    br::brloadoutupdateammo(loadoutweapons);
    return;
  }

  magcount = getdvarint(@ "hash_2c0326036764dcc0", 2);
  var_840506655edf7035 = item_ammo::function_66fcda3aac586229();
  var_232857ed7c70890f = common_inventory_groups::function_406c484eeb9cca87() ? common_inventory_groups::function_c27ac785b5373b73() : undefined;
  var_4375d83555c8dd6f = var_232857ed7c70890f[0];
  var_ac9ac87f293120e4 = var_232857ed7c70890f[1];
  backpacksize = common_inventory::function_9cd65c8312048802();
  var_a296fd8f25166c9c = function_2b4e5bd4aec17046(var_840506655edf7035, var_4375d83555c8dd6f, var_ac9ac87f293120e4, backpacksize);

  foreach(ammotype in var_840506655edf7035) {
    var_8bb1b2bde27b267c = magcount * item_ammo::function_b956ec34b65538e(ammotype);
    item = {
      #count: var_8bb1b2bde27b267c, #type: ammotype
    };
    bundle = common_item::function_80af1e9daffacc7d(ammotype);
    bundlename = common_item::function_e044c3e813daec3a(bundle);
    var_6ecc64ede36ab68 = undefined;

    if(var_a296fd8f25166c9c) {
      var_6ecc64ede36ab68 = var_a296fd8f25166c9c.var_66e476b922e17668[ammotype];
    }

    common_inventory::function_1a85f583119d9740(bundlename, bundle, item, undefined, undefined, undefined, var_6ecc64ede36ab68);
  }
}

function private function_2b4e5bd4aec17046(var_840506655edf7035, var_4375d83555c8dd6f, var_ac9ac87f293120e4, backpacksize) {
  if(!(isDefined(var_4375d83555c8dd6f) && isDefined(var_ac9ac87f293120e4))) {
    return;
  }

  if(!isDefined(level.var_30275ba2c64712f3)) {
    level.var_30275ba2c64712f3 = [];
  }

  if(!isDefined(level.var_30275ba2c64712f3[var_ac9ac87f293120e4])) {
    level.var_30275ba2c64712f3[var_ac9ac87f293120e4] = [];
  }

  cacheentry = level.var_30275ba2c64712f3[var_ac9ac87f293120e4][backpacksize];

  if(cacheentry) {
    return cacheentry;
  }

  var_66e476b922e17668 = [];

  foreach(ammotype in var_840506655edf7035) {
    ammobundle = common_item::function_80af1e9daffacc7d(ammotype);

    if(!ammobundle) {
      continue;
    }

    var_5f9b626d7f849469 = common_inventory_groups::function_9cfb83fd532b7894(ammobundle, var_4375d83555c8dd6f, backpacksize);
    var_66e476b922e17668[ammotype] = var_5f9b626d7f849469;
  }

  cacheentry = {
    #var_66e476b922e17668: var_66e476b922e17668
  };
  level.var_30275ba2c64712f3[var_ac9ac87f293120e4][backpacksize] = cacheentry;
  return cacheentry;
}

function private function_8ea16ca3f07fde8f() {
  activity_common::function_2dd4f07fa5c3e911("PlayerAbandon", &namespace_ca8fd3ab54564038::function_48061001a97cc2f8);
  activity_common::function_2dd4f07fa5c3e911("ActivitySuccess", &namespace_ca8fd3ab54564038::function_ad2ea3c3e115a045);
  activity_common::function_2dd4f07fa5c3e911("ActivityFailure", &namespace_ca8fd3ab54564038::function_e29020afdbb7965f);
  activity_common::function_2dd4f07fa5c3e911("ActivityBegin", &namespace_ca8fd3ab54564038::function_f72dd7a28ebcbf83);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &namespace_ca8fd3ab54564038::function_4b55ce0113456ec6);
}

function private function_4b3f03861f9d84f2() {
  player = self;
  is_prematch = gamelogic_mp::inprematch();
  player dlog_recordplayerevent("dlog_event_blackout_player_match_end_supp", ["activities_completed", player.endmatchstats["activitiesCompleted"] ?? 0, "mystery_boxes_opened", player.endmatchstats["mysteryBoxesOpened"] ?? 0, "teammates_resdeployed", player.endmatchstats["teammatesRedeployed"] ?? 0, "weapon_upgrades_used", player.endmatchstats["weaponUpgradesUsed"] ?? 0, "special_enemies_killed", player.endmatchstats["specialEnemiesKilled"] ?? 0, "survival_time", isDefined(level.starttime) ? gettime() - level.starttime : 0, "is_prematch", is_prematch]);
}

function private function_d21c5807836ea93c() {
  return !isalive(self) && function_d5837527917f714c(self);
}

function function_b023f79a238af6c2(activityinstance) {
  keyname = #"activity_type";

  switch (activityinstance.type) {
    case #"hash_73504feb2e27bfdd":
      return ae_utility::function_2d1565a236387b2(keyname, #"guild_drone");
    case #"hash_b20ba2ef3cf75a10":
      return ae_utility::function_2d1565a236387b2(keyname, #"safecracker");
    case #"hash_d7e979cafde512e1":
      return ae_utility::function_2d1565a236387b2(keyname, #"mangler");
    case #"hash_4d5fd8a7d49e24cb":
      return ae_utility::function_2d1565a236387b2(keyname, #"surprise_shipment");
    case #"hash_9f0c3ab8804734ea":
      if(istrue(activityinstance.var_32736e4d8d0785dc)) {
        return ae_utility::function_2d1565a236387b2(keyname, #"hop_vehicle_bounty");
      }

      return ae_utility::function_2d1565a236387b2(keyname, #"target_uplink");
    case #"hash_5d8504eeea9b13c":
      return ae_utility::function_2d1565a236387b2(keyname, #"care_package_drop");
    case #"hash_795c80924c32a4f5":
      var_d5f28e79ca7a9bf7 = activity_instance_common::function_a45920af4495e9f(self).var_d5f28e79ca7a9bf7;

      if(!isDefined(var_d5f28e79ca7a9bf7)) {
        return;
      }

      switch (var_d5f28e79ca7a9bf7.type) {
        case #"hash_a017438730c08880":
          return ae_utility::function_2d1565a236387b2(keyname, #"relay_antenna");
        case #"hash_ad6cd9fa15067b56":
          return ae_utility::function_2d1565a236387b2(keyname, #"redeploy_tower");
        default:
          return;
      }
    default:
      return;
  }
}

function private function_802cd3977a14218f(player, var_f3499f446103ab2f) {
  if(player namespace_5970578351c6b870::function_1cb6b6bbdfc6eee7()) {
    return challenges::function_a23641f33e985edb(var_f3499f446103ab2f, ae_utility::function_2d1565a236387b2(#"hash_f42835693a3d7da5", #"hash_1d0178fe6b730379"));
  }

  return var_f3499f446103ab2f;
}

function function_6b45ab0efdcc9f96(var_34c4673a21bda4c, victim) {
  if(issubstr(victim.agent_type, "bot") || issubstr(victim.agent_type, "dawg")) {
    return challenges::function_a23641f33e985edb(var_34c4673a21bda4c, ae_utility::function_2d1565a236387b2(#"hash_22d8c6e760626656", #"guild_robot"));
  }

  if(issubstr(victim.agent_type, "zombie")) {
    return challenges::function_a23641f33e985edb(var_34c4673a21bda4c, ae_utility::function_2d1565a236387b2(#"hash_22d8c6e760626656", #"zombie"));
  }

  return var_34c4673a21bda4c;
}

function private function_5630a424365d6258(player, var_ab3d86fd09bad221) {
  if(!var_ab3d86fd09bad221.weaponupgradeitem) {
    challenges::function_37e945722d6497f3(player, "weapon_full_upgrade", 1);
  }
}

function private function_1bcc113b03d90ea4() {
  if(getdvarint(@ "hash_9a24546b5ffd8cf3", 0) != 1) {
    namespace_44e8cefed76aa88e::function_feeeaf4be5bd0641(&function_feeeaf4be5bd0641);
  }
}

function private function_feeeaf4be5bd0641() {
  ftue_tip::function_d454ba9425f5164c(1, "bongo_ftue_activity_rewards", &function_dbace31f2ca4796a);
  ftue_tip::function_d454ba9425f5164c(2, "bongo_ftue_armor_upgrades", &function_4691cbb4e4d170e3);
  ftue_tip::function_d454ba9425f5164c(3, "bongo_ftue_charging_station_reward", &function_e2d7a9351c002ce7);
  ftue_tip::function_d454ba9425f5164c(4, "bongo_ftue_consumable_perks", &function_e9dc4a38cbd806a9);
  ftue_tip::function_d454ba9425f5164c(5, "bongo_ftue_cradle_breach_far", &function_5e4a5a19255cec06, &function_5ca72d69c4792e03);
  ftue_tip::function_d454ba9425f5164c(6, "bongo_ftue_cradle_breach_inside", &function_86d9e36415882465, &function_5ca72d69c4792e03);
  ftue_tip::function_d454ba9425f5164c(7, "bongo_ftue_cradle_breach_near", &function_33a2de94d8ffe1e7, &function_5ca72d69c4792e03);
  ftue_tip::function_d454ba9425f5164c(8, "bongo_ftue_cradle_crates", &function_8037fd752696ce58);
  ftue_tip::function_d454ba9425f5164c(9, "bongo_ftue_dead_player", &function_d7b05f5c1a04b38);
  ftue_tip::function_d454ba9425f5164c(10, "bongo_ftue_instanced_rewards", &function_8037fd752696ce58);
  ftue_tip::function_d454ba9425f5164c(11, "bongo_ftue_inventory", &function_5aaa036783b984e5);
  ftue_tip::function_d454ba9425f5164c(12, "bongo_ftue_mangler", &function_5260053c37da3a09);
  ftue_tip::function_d454ba9425f5164c(13, "bongo_ftue_redeploy_systems", &function_c9a35a424570a0f1);
  ftue_tip::function_d454ba9425f5164c(14, "bongo_ftue_respawn_token_1", &function_5b711399865b5676);
  ftue_tip::function_d454ba9425f5164c(15, "bongo_ftue_respawn_token_2", &function_8037fd752696ce58);
  ftue_tip::function_d454ba9425f5164c(16, "bongo_ftue_weapon_builds", &function_6bb7884ae4eabac6);
  common_item::function_5734400f32ca9803("item_select", &function_3848129c7496491f);
}

function private function_b9f7dba79c13a918(params) {
  if(params.itembundle.rarity != 7 || !params.itembundle.var_dd54d02596151fda) {
    return;
  }

  if(!isDefined(level.var_b0b91d00efa5756b)) {
    level.var_b0b91d00efa5756b = 0;
  }

  if(params.itembundle.subtype == "ww") {
    level.var_b0b91d00efa5756b += 1;
    showsplashtoall = getdvarint(@ "hash_c18fa79a46c1dbaa", 1);
    splashref = "br_bongo_cradle_breach_wonder_weapon_earned";
  } else {
    level.var_b0b91d00efa5756b += 1;
    showsplashtoall = getdvarint(@ "hash_2a7fcdd764284587", 1);

    if(isDefined(params.itembundle.var_4391c2a234042527) && params.itembundle.var_4391c2a234042527 != "") {
      splashref = params.itembundle.var_4391c2a234042527;
    } else {
      splashref = "br_bongo_cradle_breach_exotic_weapon_earned";
    }
  }

  var_1f6a8790110b69fb = showsplashtoall ? level.players : teams::getteamdata(self.team, "players");

  foreach(player in var_1f6a8790110b69fb) {
    player thread hud_message::showsplash(splashref, undefined, self);
  }

  var_d90fa846849344c7 = getdvarint(@ "hash_3a7ad9de0be94968", 1);

  if(var_d90fa846849344c7 >= 0 && level.var_b0b91d00efa5756b >= var_d90fa846849344c7) {
    magicbox::function_6f00dd035f2d8f9a(1, 1);
  }
}

function private on_item_pickup(params) {
  item = params.item;
  itembundle = params.itembundle;

  if(itembundle && itembundle.inventoryslot == "Weapon") {
    self.var_1bf06f44a37d953 = 1;
    self.lastweaponpickuptime = gettime();
  }
}

function private function_15ca8eb0cb0049bc(params) {
  if(!isvector(params.meleetarget) && params.meleetarget.equipmentref == "equip_mini_sentry") {
    params.var_948a2ae89285ee6a += getdvarint(@ "hash_4f97e116995b57a9", 30);
  }
}

function private function_b7d9926f8689a93d(params) {
  self.meleedamageoverride = 100;
}

function private function_c3daa1416b99eb6a(data) {
  if(self.equipmentref == "equip_mini_sentry") {
    return true;
  }

  return false;
}

function onplayerconnect(player) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  thread br::onplayerconnect(player);
  thread function_a77de51ace7331da(player);
  thread function_e53d35bb022dec50(player);
  thread function_69f55db548ce3cfe(player);
  thread function_831a807ed595d53d(player);
  player.gameskill = mp_gameskill::get_gameskill();
  player mp_gameskill::apply_difficulty_settings(1);

  if(player isplayerheadless()) {
    var_4730c4d2c7bad45d = getdvarint(@ "hash_e64fdf9fad1f589c", 2);

    if(var_4730c4d2c7bad45d == 1) {
      player mega_jump::function_7cb8808e66231f24(1);
    } else if(var_4730c4d2c7bad45d == 2) {
      thread function_4803628655aa3aff(player);
    }
  }

  player currency::init_player_currency("salvage", currency::function_ad84292aa04c4412("salvage"));
  player callback::add("magicbox_purchase", &function_b9f7dba79c13a918);
  player callback::add(#"player_item_pickup", &on_item_pickup);

  for(i = 0; i < common_inventory::function_7d8024a0beed38ae(); i++) {
    player common_inventory::inventory_setbackpackitematindex(i, 0, 0);
  }

  player childthread function_98be71c6574b03ed();
  player callback::add("lootcache_looted", &function_977b46892e8a7d4c);
  thread function_edb27b5c85c71d5f(player);

  foreach(var_3b0c06617cfe33e7 in level.var_d9a59c65e30b6e7c) {
    if(var_3b0c06617cfe33e7.var_f74a60fb93085714) {
      var_3b0c06617cfe33e7 function_6113853a877d5460(player);
      continue;
    }

    var_3b0c06617cfe33e7 function_d6a7b7ef13a57f38(player);
  }
}

function private function_98be71c6574b03ed() {
  flags::gameflagwait("infil_animatic_complete");
  thread ftue_player::function_ae0296f83b974598(&function_f8df8893fdca7f93);
  thread ftue_player::function_257c9575891b6d7d(&function_d9b69094bff48166);
}

function private function_f8df8893fdca7f93() {
  self.var_152df6048aa53e05 = 1;
}

function private function_d9b69094bff48166() {
  if(!self.var_152df6048aa53e05) {
    return;
  }

  self.var_95f3bf0dc049c633 = 1;
}

function private function_977b46892e8a7d4c(params) {
  cache = params.cacheinstance;

  if(cache && cache.type == "br_loot_cache_aether") {
    namespace_44e8cefed76aa88e::function_5d5fef02540a4a39(#"bongo_ftue_cradle_crates");
    callback::remove("lootcache_looted", &function_977b46892e8a7d4c);
  }
}

function private function_3848129c7496491f(params) {
  itembundle = params.itembundle;

  if(itembundle && itembundle.subtype == "item_select") {
    owningteam = params.spawnoptions.var_86e1dfe484f8411a;
    players = teams::getteamdata(owningteam, "players");

    foreach(player in players) {
      player thread function_899c631884d5c94f();
      player calloutmarkerping::function_920a63c06abdefe8(params.item getscriptableindex());
    }
  }
}

function private function_899c631884d5c94f() {
  namespace_44e8cefed76aa88e::function_5d5fef02540a4a39(#"bongo_ftue_instanced_rewards");
}

function private function_1ae38b877faa38d() {
  namespace_44e8cefed76aa88e::function_5d5fef02540a4a39(#"bongo_ftue_respawn_token_2");
}

function function_69f55db548ce3cfe(player) {
  player endon(#"disconnect");

  while(isDefined(player)) {
    player waittill(#"skydive_end");

    while(true) {
      if(player isonground() || player isswimming()) {
        break;
      }

      waitframe();
    }

    player setclientomnvar("ui_br_altimeter_state", 0);
  }
}

function private function_a77de51ace7331da(player) {
  player endon(#"disconnect");

  while(player) {
    player waittill(#"skydive_beginfreefall");
    wait 1;
    vel = player getvelocity();
    var_e9b547c46485e58c = length((vel[0], vel[1], 0));

    if(var_e9b547c46485e58c < getdvarfloat(@ "hash_8da99fac25838947", 50)) {
      playerangles = player getplayerangles(1);
      var_b276b0c578a86b0c = anglesToForward((0, playerangles[1], 0)) * getdvarfloat(@ "hash_3bcd1d9ef294beaf", 100);
      player setvelocity(vel + var_b276b0c578a86b0c);
    }
  }
}

function function_e53d35bb022dec50(player) {
  player endon(#"disconnect");

  while(isDefined(player)) {
    player waittill(#"skydive_deployparachute");
    player setclientomnvar("ui_br_altimeter_state", 2);

    while(true) {
      player setscriptablepartstate("wingsuit_flaps", "on");
      msg = player utility::waittill_any_return("giveLoadout", "skydive_end", "last_stand_enter", "death_or_disconnect");

      if(!isDefined(player)) {
        return;
      }

      if(msg == "giveLoadout") {
        continue;
      }

      break;
    }

    player setscriptablepartstate("wingsuit_flaps", "off");
    player.var_391c5dbd8fb94d36 = gettime();
    var_5dcd933eaf9241d2 = 0;

    if(!player isonground() && !player isswimming() && !player.inlaststand) {
      var_5dcd933eaf9241d2 = 1;
    }

    player setclientomnvar("ui_br_altimeter_state", var_5dcd933eaf9241d2);
    player setshowcontrail(0);

    if(player.inlaststand) {
      player skydive_interrupt();
    }
  }
}

function function_4803628655aa3aff(player) {
  player endon(#"disconnect");
  assert(player isplayerheadless());

  while(true) {
    player waittill(#"skydive_beginfreefall");
    player mega_jump::function_7cb8808e66231f24(1);
    player utility::waittill_any("skydive_end", "last_stand_enter", "death");
    player mega_jump::function_7cb8808e66231f24(0);
  }
}

function function_bbe3d6cf9ddda498(origin, radius) {
  var_a576a6c21214b164 = common_item::function_70d4affb770e8103("wz_consumable_cache_loot_aether");
  return getlootscriptablearrayinradius(var_a576a6c21214b164, undefined, origin, radius);
}

function function_e5e54b4110a6b8c(cache) {
  cache.contents = undefined;
  common_cache::function_cad109a4d37ddbb(cache);
}

function function_d27a2e72415f2267(cache) {
  cache setscriptablepartstate(#"body", #"hidden");
}

function private function_77fd0cdd4306c912(params) {
  var_9ffea708a12df7c3 = undefined;
  weapon = params.weapon;

  if(params.weapon) {
    weapon = weapon getnoaltweapon();
    itembundlename = item_weapon::function_a23ea7289efe03ed(weapon);

    if(itembundlename) {
      var_9ffea708a12df7c3 = function_43b5ed5a14a56573(#"hash_80fe616a66bc2b79", itembundlename);
    }
  }

  if(!isbot(self)) {
    self setclientomnvar("ui_br_current_weapon_item_bundle", var_9ffea708a12df7c3 ?? 0);
  }

  self.lastweaponchangetime = gettime();
  function_6d5d93bec67d8661(self);
}

function private function_ffc8fdaddd15f3a9(params) {
  function_6d5d93bec67d8661(self);
}

function private function_6d5d93bec67d8661(player) {
  if(isbot(player)) {
    return;
  }

  var_8331a067ef724477 = undefined;
  primaryweapon = player item_weapon::function_e7484276ad85f220(#"hash_95573b006ee1ee86");

  if(primaryweapon) {
    primaryweapon = primaryweapon getnoaltweapon();
    itembundlename = item_weapon::function_a23ea7289efe03ed(primaryweapon);

    if(itembundlename) {
      var_8331a067ef724477 = function_43b5ed5a14a56573(#"hash_80fe616a66bc2b79", itembundlename);
    }
  }

  self setclientomnvar("ui_br_primary_weapon_item_bundle", var_8331a067ef724477 ?? 0);
  var_350d89c580bb12d7 = undefined;
  secondaryweapon = player item_weapon::function_e7484276ad85f220(#"hash_95573c006ee1f039");

  if(secondaryweapon) {
    secondaryweapon = secondaryweapon getnoaltweapon();
    itembundlename = item_weapon::function_a23ea7289efe03ed(secondaryweapon);

    if(itembundlename) {
      var_350d89c580bb12d7 = function_43b5ed5a14a56573(#"hash_80fe616a66bc2b79", itembundlename);
    }
  }

  self setclientomnvar("ui_br_secondary_weapon_item_bundle", var_350d89c580bb12d7 ?? 0);
}

function private function_f7ca46b47cd383c6(agent, requestid, spawndata) {
  if(agent.type == "zombie") {
    agent.shoulddropweapon = 0;
    agent zombie_utils::function_a8ce00e0448cb6f0("sprint", "bongo", 1);
  }

  switch (agent.subclass) {
    case #"hash_2e6334b07cfe8d2f":
      agent.agentname = &"br_gametype_bongo/activity_charging_station_bot_name";
      agent.var_24954f14e27b448d = 0;
      break;
    case #"hash_b0491209df7b4b5c":
      vehicle_compass::function_e527b9d6ae381350(agent.turret, agent.team);
    case #"hash_d792b257b9ee46a":
      agent.agentname = &"ai/juggerbot";
      agent.shoulddropweapon = 0;
      agent.elite = 1;
      break;
    case #"hash_2f5c52f1e6ef9284":
      agent.var_24954f14e27b448d = 1;
      agent.elite = 1;
      break;
    default:
      agent.var_24954f14e27b448d = 0;
      break;
  }

  logstring("Current AI Count [Request ID " + requestid + "]: " + function_da26e38f24f90f2f(requestid));
  level.totalspawnedai++;
  level.var_1e9432f20e98727f++;
  logstring("Total AI spawned: " + level.totalspawnedai);
  logstring("Total Alive AI (spawned): " + level.var_1e9432f20e98727f);

  if(!isDefined(agent.var_4e488c422f5bc60a)) {
    agent.var_4e488c422f5bc60a = spawnStruct();
  }

  agent.var_4e488c422f5bc60a.requestid = requestid;
  agent.var_4e488c422f5bc60a.spawntime = gettime();
  agent.var_4e488c422f5bc60a.spawnposition = agent.origin;
  agent.var_4e488c422f5bc60a.var_6ee27c96ed7716ae = level.var_1e9432f20e98727f;
  agent.agentdamagefeedback = 1;
  agent thread watchdeath();
}

function private function_a6cc0e69a3ee461f(team, var_128d0f326e6e2418) {
  return team == "team_hundred_ninety_seven" ? var_128d0f326e6e2418.var_6a7a70f3ad78ede2 : var_128d0f326e6e2418.var_a6cc0e69a3ee461f;
}

function private watchdeath() {
  agent = self;
  var_4e488c422f5bc60a = agent.var_4e488c422f5bc60a;
  agent waittill(#"death");
  level.var_1e9432f20e98727f--;
  logstring("Total Alive AI (death): " + level.var_1e9432f20e98727f);
  dlog_recordevent("dlog_event_br_agent_life", ["aitype", agent.classname, "context", var_4e488c422f5bc60a.context ?? "", "encounter", var_4e488c422f5bc60a.encounter ?? "", "spawn_encounter_spawned_count", var_4e488c422f5bc60a.var_42c6f8c34f383f4f ?? 0, "spawn_encounter_killed_count", var_4e488c422f5bc60a.var_1b499234b1c34b81 ?? 0, "spawn_request_id", var_4e488c422f5bc60a.requestid, "spawn_time", var_4e488c422f5bc60a.spawntime, "spawn_x", var_4e488c422f5bc60a.spawnposition[0], "spawn_y", var_4e488c422f5bc60a.spawnposition[1], "spawn_match_alive_ai_count", var_4e488c422f5bc60a.var_6ee27c96ed7716ae, "death_time", gettime(), "death_reason", agent.damagemod, "death_x", agent.origin[0], "death_y", agent.origin[1], "death_match_alive_ai_count", level.var_1e9432f20e98727f, "last_attacker", agent.lastattacker.name ?? ""]);
  namespace_5c4d20478f7c27fb::function_333e692c891758bb(namespace_5c4d20478f7c27fb::function_501ceea91ee698e7(agent.lastattacker), "specialEnemiesKilled");
}

function private function_68200d5bc659c0d5(params) {
  self endon(#"death_or_disconnect");
  wait 1;

  if(supers_mp::issuperready()) {
    return;
  }

  common_inventory_groups::function_d1ad55b9507ab500(0, 5, 1, 0, 4, 2);
}

function private function_dc24ba8ef5faebe8(params) {
  self endon(#"death_or_disconnect");

  if(getdvarint(@ "hash_3ea133694797e10b", 1)) {
    while(utility::isusingremote()) {
      waitframe();
    }
  }

  wait 1;

  if(!item_killstreak::hasanykillstreak()) {
    common_inventory_groups::function_d1ad55b9507ab500(0, 6, 1, 0, 3, 2, 1);
  }
}

function private function_7a1543ba502d0376(params) {
  if(equipment_mp::getequipmentslotammo(params.slot) != 0) {
    return;
  }

  if(params.ref == "equip_c4") {
    return;
  }

  if(params.slot == "primary") {
    function_27a2925e174c2868(params);
    return;
  }

  function_9a8577e27e2b2f93(params);
}

function private function_9a8577e27e2b2f93(params) {
  params.player endon(#"death_or_disconnect");
  wait 1;

  if(params.player function_41360f0bcfc012aa()) {
    while(params.player function_41360f0bcfc012aa()) {
      waitframe();
    }

    wait 1;
  }

  if(equipment_mp::getequipmentslotammo(params.slot) != 0) {
    return;
  }

  common_inventory_groups::function_d1ad55b9507ab500(0, 7, 1, 0, 1, 2, 1);
}

function private function_27a2925e174c2868(params) {
  params.player endon(#"death_or_disconnect");
  wait 1;

  if(equipment_mp::getequipmentslotammo(params.slot) != 0) {
    return;
  }

  common_inventory_groups::function_d1ad55b9507ab500(0, 8, 1, 0, 2, 2, 1);
}

function private function_2365b76f19ea37ea(victim, eattacker, einflictor, smeansofdeath, sweapon, shitloc, typestring, kiastring) {
  var_7912b7fee009f972 = kiastring;
  eliminationscoreevent = function_b908e47ab1e62455(kiastring, victim) ?? var_7912b7fee009f972;

  if(eliminationscoreevent) {
    foreach(player in self.var_57700436ec65d38c) {
      if(eattacker == player) {
        continue;
      }

      var_af019b261d1e4ac3 = victim function_5a9ad0e34e4ab14(victim);
      player thread function_3f53c38c75f535c4(eliminationscoreevent, var_af019b261d1e4ac3, victim, kiastring);
    }
  }

  var_efcd3c6186bc0de4 = function_5090f3ec0ba26c38(einflictor, kiastring, victim);

  if(var_efcd3c6186bc0de4) {
    eattacker thread function_3f53c38c75f535c4(var_efcd3c6186bc0de4, sweapon, victim, kiastring);
    return;
  }

  var_4a889c940fcc8655 = function_cf457fa5aaa1b729(eattacker, kiastring, victim);

  if(var_4a889c940fcc8655) {
    eattacker thread function_3f53c38c75f535c4(var_4a889c940fcc8655, sweapon, victim, kiastring);
    return;
  }

  if(eliminationscoreevent && !function_e63b3413758b4e5e(kiastring)) {
    eattacker thread function_3f53c38c75f535c4(eliminationscoreevent, sweapon, victim, kiastring);
  } else {
    eattacker thread function_3f53c38c75f535c4(kiastring, sweapon, victim, kiastring);
  }

  level callback::callback(#"on_ai_killed_medal", {
    #sweapon: sweapon, #smeansofdeath: smeansofdeath, #victim: victim, #eattacker: eattacker
  });
}

function function_3f53c38c75f535c4(var_7912b7fee009f972, sweapon, victim, kiastring) {
  if(!isDefined(level.var_578946f4004599af)) {
    level.var_578946f4004599af = throttle::throttle_initialize("bongo_killing_score_event", 2, level.framedurationseconds);
  }

  var_1819ea4dc4ef3a41 = spawnStruct();
  throttle::throttle_wait_in_queue(level.var_578946f4004599af, var_1819ea4dc4ef3a41);

  if(issubstr(var_7912b7fee009f972, "executed")) {
    wait 1;
  }

  if(isDefined(self)) {
    points::doscoreevent(var_7912b7fee009f972, sweapon, undefined, undefined, victim);
  }
}

function private function_5a9ad0e34e4ab14(player) {
  if(!isPlayer(player)) {
    return level.weaponnone;
  }

  playerid = player getentitynumber();

  if(!self.var_d4b7ed447e2bf50c[playerid]) {
    return level.weaponnone;
  }

  return self.var_d4b7ed447e2bf50c[playerid];
}

function private function_41e7b7e813d58123(scoreevent, enemy) {
  var_341278e375769ff6 = ai_category::function_e6e323e14b12152e(enemy);

  switch (var_341278e375769ff6) {
    case #"normal":
      return hashcat(scoreevent, "_normal");
    case #"special":
      return hashcat(scoreevent, "_special");
    case #"hvt":
    case #"elite":
      return hashcat(scoreevent, "_elite");
    case #"boss":
      return hashcat(scoreevent, "_boss");
    default:
      assertmsg("<dev string:x24>" + enemy.subclass);
      return;
  }
}

function private function_b908e47ab1e62455(kiastring, enemy) {
  assert(isDefined(kiastring), "<dev string:x62>");

  if(!isDefined(self.var_57700436ec65d38c) || self.var_57700436ec65d38c.size <= 0) {
    return;
  }

  scoreevent = hashcat(#"elimination", "_kill");
  scoreevent = function_41e7b7e813d58123(scoreevent, enemy);
  return function_e63b3413758b4e5e(scoreevent) ? scoreevent : undefined;
}

function private function_cf457fa5aaa1b729(attacker, kiastring, enemy) {
  assert(isDefined(kiastring), "<dev string:x62>");

  if(!self.last_dmg_struct.biscritical) {
    return;
  }

  if(self.last_dmg_struct.eattacker != attacker && self.var_1480bf6f03b7e0be.eattacker != attacker) {
    return;
  }

  scoreevent = hashcat(#"critical", "_kill");
  scoreevent = function_41e7b7e813d58123(scoreevent, enemy);
  return function_e63b3413758b4e5e(scoreevent) ? scoreevent : undefined;
}

function private function_5090f3ec0ba26c38(inflictor, kiastring, enemy) {
  assert(isDefined(kiastring), "<dev string:x62>");

  if(!inflictor.vehicletype || inflictor function_a7378c4908103226()) {
    return;
  }

  scoreevent = hashcat(#"vehicle", "_kill");
  scoreevent = function_41e7b7e813d58123(scoreevent, enemy);
  return function_e63b3413758b4e5e(scoreevent) ? scoreevent : undefined;
}

function private function_e63b3413758b4e5e(scoreevent) {
  return rank::getscoreinfovalue(scoreevent) > 0;
}

function circletimer(circleindex) {
  function_37e867e69810d3fd(circleindex);

  if(!level.brgametype.respawnenable) {
    return;
  }

  if(circleindex < level.var_528d678aa54b1f26) {
    return;
  }

  level.brgametype.respawnenable = 0;
  function_d118ca011051b83d();
  function_29144786a2589318();
}

function private function_d118ca011051b83d() {
  foreach(player in level.players) {
    if(!level.var_142284b8acb971a6) {
      player thread hud_message::showsplash("br_bongo_redeploy_token_disabled");
    }

    if(player br_public::hasrespawntoken()) {
      player namespace_2afd1329f38a0c5e::function_16ab0a48337237ef(1);
    }
  }
}

function private function_29144786a2589318() {
  var_476a5aea7cc860fe = getlootscriptablearray("brloot_bongo_redeploy_token", undefined);

  foreach(lootitem in var_476a5aea7cc860fe) {
    common_item::function_869d7676e359a627(lootitem);
  }
}

function private function_37e867e69810d3fd(circleindex) {
  if(!level.var_9455be8dc926ce7b) {
    return;
  }

  if(circleindex == level.var_2a04d6af4dc510d7) {
    thread function_7e7ee7aafd1a5579();
  }
}

function private function_7e7ee7aafd1a5579() {
  if(!level.vehicle || !level.vehicle.aircraft) {
    return;
  }

  aircraft = level.vehicle.aircraft;

  foreach(vehicle in aircraft) {
    if(!vehicle || !isalive(vehicle)) {
      continue;
    }

    if(level.var_8adaef60fe79cdc3) {
      vehicle vehicle_occupancy::eject_all_occupants(vehicle);
    }

    vehicle vehicle_occupancy::disable_engine();
    vehicle dodamage(99999, vehicle.origin, undefined, undefined);
  }
}

function private function_358fbfe7ed4ab979(victim, attacker, wasdeath) {
  if(!wasdeath) {
    function_af18e76dbcc3247b(victim, attacker);
  }
}

function private function_af18e76dbcc3247b(victim, attacker) {
  function_650acbf80e2026a1(victim, "handleInstantRespawn - start");

  if(getdvarint(@ "hash_34915c52fb93cc4", 1) && victim.var_e6802b344c54573c) {
    function_650acbf80e2026a1(victim, "handleInstantRespawn - bail, already respawning");
    return;
  }

  var_e1a9eed87f0c7851 = victim function_e7b6a060e65e4abf();

  if(level.var_8690dec2acaf2b3) {
    if(var_e1a9eed87f0c7851.size > 0) {
      if(level.var_be7dc7b1a3809a1f) {
        player = function_8abaf82c3748dfe6(var_e1a9eed87f0c7851);
        player.var_ad882e8f12cd3d2a = 0;
        function_650acbf80e2026a1(victim, "handleInstantRespawn - single respawn of ", player);
        thread br_spectate::function_716fddf4830ea0cb(player);
      } else {
        foreach(player in var_e1a9eed87f0c7851) {
          player.var_ad882e8f12cd3d2a = 0;
        }
      }
    }
  }

  if(getdvarint(@ "hash_b05afa6110e5da42", 0) == 1) {
    if(isDefined(victim) && !victim.disconnecting) {
      victim thread br_spectate::spawnspectator({
        #attacker: attacker
      });
    }

    return;
  }

  alivecount = teams::getteamdata(victim.team, "aliveCount");

  if(alivecount > 0 || var_e1a9eed87f0c7851.size > 0) {
    if(isDefined(victim) && !victim.disconnecting) {
      function_650acbf80e2026a1(victim, "handleInstantRespawn - spawnSpectator victim");
      victim thread br_spectate::spawnspectator({
        #attacker: attacker
      });
    }

    return;
  }

  function_650acbf80e2026a1(victim, "handleInstantRespawn - spawnSpectator team");
  players = teams::getteamdata(self.team, "players");

  foreach(player in players) {
    spectatedplayer = player getspectatingplayer();

    if(isDefined(player) && !player.disconnecting && !spectatedplayer || player == self || spectatedplayer == self) {
      player thread br_spectate::spawnspectator({
        #attacker: attacker
      });
    }
  }
}

function private playerkilledspawn(deathdata, finaldeath) {
  if(!level.br_prematchstarted) {
    return false;
  }

  if(getdvarint(@ "hash_ecf2cee884be2cf3", 1)) {
    function_af18e76dbcc3247b(deathdata.victim, deathdata.attacker);
    return true;
  }

  var_e1a9eed87f0c7851 = deathdata.victim function_e7b6a060e65e4abf();

  if(level.var_8690dec2acaf2b3) {
    if(var_e1a9eed87f0c7851.size > 0) {
      if(level.var_be7dc7b1a3809a1f) {
        player = function_8abaf82c3748dfe6(var_e1a9eed87f0c7851);
        player.var_ad882e8f12cd3d2a = 0;
      } else {
        foreach(player in var_e1a9eed87f0c7851) {
          player.var_ad882e8f12cd3d2a = 0;
        }
      }
    }
  }

  if(getdvarint(@ "hash_b05afa6110e5da42", 0) == 1) {
    deathdata.victim thread br_spectate::spawnspectator(deathdata, finaldeath);
  } else {
    alivecount = teams::getteamdata(deathdata.victim.team, "aliveCount");

    if(alivecount > 0 || var_e1a9eed87f0c7851.size > 0) {
      deathdata.victim thread playerlogic::spawnspectator(br_spectate::function_bbd17501369f5227(deathdata.victim.origin), deathdata.victim.angles);
    } else {
      players = teams::getteamdata(self.team, "players");

      foreach(player in players) {
        player thread br_spectate::spawnspectator(deathdata, finaldeath);
      }
    }
  }

  return true;
}

function private function_e7b6a060e65e4abf() {
  var_e1a9eed87f0c7851 = [];
  players = teams::getteamdata(self.team, "players");

  foreach(player in players) {
    if(isalive(player)) {
      return [];
    }

    if(getdvarint(@ "hash_34918c52fb9435d", 1) && player.var_e6802b344c54573c) {
      return [];
    }

    if(player namespace_2afd1329f38a0c5e::function_6932ae7663f88c8e()) {
      var_e1a9eed87f0c7851[var_e1a9eed87f0c7851.size] = player;
    }
  }

  return var_e1a9eed87f0c7851;
}

function private function_8abaf82c3748dfe6(players) {
  var_92ec223733462b9f = level.respawndelay + 1;
  var_c4308a1949316dd2 = players[0];

  foreach(player in players) {
    if(player.var_ad882e8f12cd3d2a < var_92ec223733462b9f) {
      var_92ec223733462b9f = player.var_ad882e8f12cd3d2a;
      var_c4308a1949316dd2 = player;
    }
  }

  return var_c4308a1949316dd2;
}

function private playergulagautowinwait(sponsor, tokenused) {
  var_7237854e3be197ca = sponsor;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  function_650acbf80e2026a1(self, "playerGulagAutoWinWait - start");
  self.tokenused = tokenused;

  if(!tokenused) {
    return;
  }

  respawndelay = level.respawndelay;

  if(respawndelay <= 0) {
    return 1;
  }

  if(level.var_8690dec2acaf2b3) {
    var_e1a9eed87f0c7851 = function_e7b6a060e65e4abf();

    if(var_e1a9eed87f0c7851.size > 0) {
      if(!level.var_be7dc7b1a3809a1f) {
        foreach(player in var_e1a9eed87f0c7851) {
          player.var_ad882e8f12cd3d2a = 0;
        }

        return 1;
      }
    }
  }

  showrespawntimer(respawndelay);
  self.var_ad882e8f12cd3d2a = respawndelay;
  function_94ac6882af8c06c();
  self.var_ad882e8f12cd3d2a = 0;
  function_650acbf80e2026a1(self, "playerGulagAutoWinWait - end");
  self notify(#"hash_ed25060c573844a0");
  thread function_69a6f0ec858af897();
  hiderespawntimer();
  return 1;
}

function private function_94ac6882af8c06c() {
  while(self.var_ad882e8f12cd3d2a > 0) {
    br_public::updatebrscoreboardstat("respawnInSeconds", self.var_ad882e8f12cd3d2a);
    br_gametype_resurgence::function_6f6222b4837d3c31(self.var_ad882e8f12cd3d2a);
    wait 1;
    self.var_ad882e8f12cd3d2a--;
  }
}

function private showrespawntimer(timer) {
  br_gametype_resurgence::function_12b97810099f2b4d();
  br_gametype_resurgence::function_6f6222b4837d3c31(timer);
  br_gametype_resurgence::function_dd217918caad1c89(undefined);
}

function private hiderespawntimer() {
  br_gametype_resurgence::function_e9f3e6b5a7d226b0();
  br_gametype_resurgence::function_6f6222b4837d3c31(0);
  br_gametype_resurgence::function_dd217918caad1c89(undefined);
}

function private function_69a6f0ec858af897() {
  self endon(#"disconnect");
  self.var_e6802b344c54573c = 1;
  self waittill(#"spawned");
  self.var_e6802b344c54573c = undefined;
}

function private triggerrespawnoverlay(overlaytype) {
  return level.brgametype.respawnenable;
}

function private function_a9cc756d803543a5(params) {
  if(!isDefined(params.itembundle) || params.itembundle.ref != "wz_consumable_bongo_redeploy_token") {
    return;
  }

  if(!level.brgametype.respawnenable) {
    return;
  }

  thread hud_message::showsplash("br_bongo_redeploy_token_acquired");
  function_1ae38b877faa38d();
}

function private function_b1aba1b51a0d44d7(deathdata) {
  player = self;
  teammates = teams::getteamdata(player.team, "players");

  foreach(teammate in teammates) {
    function_1f186ea5a6da8c7f(teammate, teammates);
  }
}

function private function_1f186ea5a6da8c7f(player, teammates) {
  deadcount = 0;

  foreach(teammate in teammates) {
    if(teammate == player) {
      continue;
    }

    if(!teammate player::isreallyalive()) {
      deadcount++;
    }
  }

  player setclientomnvar("ui_br_dead_teammates_count", deadcount);
}

function private onspawnplayer() {
  squadmembers = teams::function_d032b36d01bbbab3(self.team, self.sessionsquadid);

  if(!gamelogic_mp::inprematch() && !self.var_97345ad56d0406fa && (getdvarint(@ "hash_a022047eb4adbe14", 0) || game["state"] != "postgame")) {
    foreach(squadmember in squadmembers) {
      if(squadmember == self) {
        if(self.tokenused) {
          self.tokenused = undefined;
          squadmember thread hud_message::showsplash("br_bongo_redeploy_token_used");
          squadmember.var_1622158e490fc100 = 1;
        }

        continue;
      }

      if(!self.var_ecce78452b9a6c18) {
        squadmember thread hud_message::showsplash("br_bongo_teammate_respawn", undefined, self);
        continue;
      }

      squadmember thread hud_message::showsplash("br_bongo_teammate_respawn_station", undefined, self);
    }
  }

  thread function_42ace0b8829848f1();
  self.var_ecce78452b9a6c18 = undefined;
  function_b1aba1b51a0d44d7();
  utility::callsharedfunc(#"bongo", #"hash_906725c3e73ef582");
}

function function_12d3e6293a73c2b(grenade) {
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

function function_7de4ee6d3709aa7f() {
  self waittill(#"death");

  if(isDefined(self.attractor)) {
    zombie_attractor_manager::remove_attractor(self.attractor);
  }
}

function function_a92d75a1117625fc(attractor, ai) {
  return ai.aicategory == "normal";
}

function private function_be334704d96df6b0() {
  var_a9e15a4d8006eff8 = {
    #lifetime: 90, #var_39fdbbf3afe22f53: "sat_br_avalon_hotzones_floating_name_fx", #var_19733a4972a03471: "sat_br_avalon_floating_name_fx", #anglesoffset: (0, -90, 0), #offset: (0, 0, 500)
  };
  return var_a9e15a4d8006eff8;
}

function private function_dbace31f2ca4796a(params) {
  return self.var_95f3bf0dc049c633;
}

function private function_4691cbb4e4d170e3(params) {
  return isDefined(self.armor_upgrade);
}

function private function_e2d7a9351c002ce7(params) {
  var_75cd5739161097b = activity_participation::function_e8eabd79cc49540e(self, ["BONGO_CHARGING_STATION"]);

  foreach(var_c37c3ef849485cf5 in var_75cd5739161097b) {
    activity = activity_common::getactivityinstance(var_c37c3ef849485cf5.instanceid);

    if(activity.state == "Active") {
      return true;
    }
  }

  return false;
}

function private function_e9dc4a38cbd806a9(params) {
  for(i = 9; i <= 13; i++) {
    if(common_inventory::inventory_getlootidatbackpackindex(i)) {
      return true;
    }
  }

  return false;
}

function private function_5f6d33567e962f8b(params) {
  activity = params.activity;
  origin = activity.bomborigin;
  var_6d5baab9981064b5 = activity.var_332f929de1894b2b.expandradius;
  var_1b2c0fbd412c55cc = getplayersinradius(origin, var_6d5baab9981064b5);
  function_ea60f5815ec598bf(var_1b2c0fbd412c55cc, 1, 1);
  nearplayers = getplayersinradius(origin, 5000);
  function_ea60f5815ec598bf(nearplayers, 2);
  function_ea60f5815ec598bf(level.players, 3);
  level callback::remove("bongo_cradle_gas_expanding", &function_5f6d33567e962f8b);
}

function private function_ea60f5815ec598bf(players, result, force) {
  foreach(player in players) {
    if(!isDefined(player.var_4a9aafb627b3bde3) || force) {
      player.var_4a9aafb627b3bde3 = result;
    }
  }
}

function private function_a2ae779fd4b00218(player) {
  if(!self.var_911b45616e7598c2 && isDefined(player.var_4a9aafb627b3bde3)) {
    return player.var_4a9aafb627b3bde3;
  }

  return 0;
}

function private function_5e4a5a19255cec06(params) {
  var_b2965858feab4199 = function_a2ae779fd4b00218(self);
  return var_b2965858feab4199 == 3;
}

function private function_86d9e36415882465(params) {
  var_b2965858feab4199 = function_a2ae779fd4b00218(self);
  return var_b2965858feab4199 == 1;
}

function private function_33a2de94d8ffe1e7(params) {
  var_b2965858feab4199 = function_a2ae779fd4b00218(self);
  return var_b2965858feab4199 == 2;
}

function private function_5ca72d69c4792e03(tipid, notificationid) {
  self.var_911b45616e7598c2 = 1;
  ftue_tip::function_517f769824070ef6(tipid, notificationid);
}

function private function_d7b05f5c1a04b38(params) {
  var_25434392f016bfe = !player::isreallyalive(self) && self.sessionstate == #"spectator";
  return var_25434392f016bfe;
}

function private function_5aaa036783b984e5(params) {
  for(i = 5; i <= 8; i++) {
    if(common_inventory::inventory_getlootidatbackpackindex(i)) {
      return true;
    }
  }

  return false;
}

function private function_5260053c37da3a09(params) {
  var_f40d18b11163fedd = activity_participation::function_e8eabd79cc49540e(self, ["BONGO_ELITE_ENEMY"]);
  return var_f40d18b11163fedd.size > 0;
}

function private function_c9a35a424570a0f1(params) {
  teammates = teams::getteamdata(self.team, "players");

  foreach(teammate in teammates) {
    if(teammate == self) {
      continue;
    }

    if(!player::isreallyalive(teammate) && teammate.sessionstate == #"spectator") {
      return true;
    }
  }

  return false;
}

function private function_5b711399865b5676(params) {
  if(self.sessionstate == #"spectator") {
    return 0;
  }

  return self.var_1622158e490fc100;
}

function private function_6bb7884ae4eabac6(params) {
  if(!self isonground()) {
    return false;
  }

  if(!self.var_1bf06f44a37d953) {
    return false;
  }

  var_1e3f7bdab5ec0f4c = 6250;
  var_5a4e302ffd4b631a = gettime() - self.lastweaponchangetime < var_1e3f7bdab5ec0f4c;
  var_d8119acb64603997 = gettime() - self.lastweaponpickuptime < var_1e3f7bdab5ec0f4c;

  if(var_5a4e302ffd4b631a || var_d8119acb64603997) {
    return false;
  }

  currentweapon = self getcurrentweapon();

  if(!isDefined(currentweapon) || isnullweapon(currentweapon) || weapon::isfistweapon(currentweapon)) {
    return false;
  }

  itembundlename = item_weapon::function_a23ea7289efe03ed(currentweapon);

  if(!itembundlename) {
    return false;
  }

  itembundle = getscriptbundle(itembundlename);

  if(!itembundle) {
    return false;
  }

  return isDefined(itembundle.var_dd54d02596151fda);
}

function private function_8037fd752696ce58(params) {
  return false;
}

function private function_edb27b5c85c71d5f(player) {
  player endon(#"disconnect");

  if(!getdvarint(@ "hash_73deae6bc6f167db")) {
    return;
  }

  flags::function_2f3408423ccc9b2e("prematch_fade_done");

  if(level.var_87b5616c20a9602d) {
    var_aad5f79efa645830 = level.var_87b5616c20a9602d utility::function_67292ed50d12c006();

    foreach(var_451edc7d53a7f763 in var_aad5f79efa645830) {
      foreach(var_f1395f9056b7b785 in var_451edc7d53a7f763) {
        function_43891dc1856ceef1(var_f1395f9056b7b785, [player]);
      }
    }
  }

  foreach(var_f1395f9056b7b785 in level.var_6fc8ae7c0ec79a4b) {
    function_43891dc1856ceef1(var_f1395f9056b7b785, [player]);
  }

  if(!level.var_4508d217b77df9cc) {
    var_2439dc8be20ad247 = getdvarint(@ "hash_acab7b7dcb40168b", 4);
    level.var_4508d217b77df9cc = throttle::throttle_initialize("bongo_hidden_scriptable_manage", var_2439dc8be20ad247);
  }

  while(true) {
    throttle::throttle_wait_in_queue(level.var_4508d217b77df9cc, player);
    function_3f5f9aba0613d6c9(player);
  }
}

function private function_49f338be8a5662c1(player) {
  if(player.br_isplayerbeforeinitialinfildeploy || !isalive(player) || player.ffsm_state == 1) {
    return;
  }

  if(player isvehicleactive()) {
    return [getdvarint(@ "hash_9d240a8053daf65d"), getdvarint(@ "hash_70008f25f9207a20")];
  }

  return [getdvarint(@ "hash_290d30cc0d01c12a"), getdvarint(@ "hash_29d3990a48ef18e7")];
}

function private function_3f5f9aba0613d6c9(player) {
  var_c5eeb5bf17cb0c55 = function_49f338be8a5662c1(player);

  if(var_c5eeb5bf17cb0c55) {
    revealradius = var_c5eeb5bf17cb0c55[0];
    var_5021324462e58d80 = var_c5eeb5bf17cb0c55[1];

    if(getdvarint(@ "hash_e196fc8cbfa9c57c", 0)) {
      if(!player.var_50ae509df1db4b4) {
        player.var_50ae509df1db4b4 = spawnquestcircle("<dev string:x77>", player.origin[0], player.origin[1], revealradius);
      }

      player.var_50ae509df1db4b4 moveTo((player.origin[0], player.origin[1], revealradius), 0.05);
    }

    function_12c802b01c13329(player.team, player.origin, revealradius, var_5021324462e58d80);
  }
}

function private function_12c802b01c13329(team, var_99b3f454edb6911, revealradius, var_5021324462e58d80 = 0) {
  if(!getdvarint(@ "hash_73deae6bc6f167db")) {
    return;
  }

  if(level.var_87b5616c20a9602d) {
    teammates = teams::getteamdata(team, "players");
    var_38e5206eb6099202 = level.var_87b5616c20a9602d utility::function_822c5feaca90abc1(var_99b3f454edb6911, revealradius, 0);

    foreach(var_f1395f9056b7b785 in var_38e5206eb6099202) {
      if(var_5021324462e58d80 == 0 || abs(var_f1395f9056b7b785.origin[2] - var_99b3f454edb6911[2]) < var_5021324462e58d80) {
        function_b34353b790457af9(var_f1395f9056b7b785, teammates);
      }
    }
  }

  foreach(var_f1395f9056b7b785 in level.var_6fc8ae7c0ec79a4b) {
    if(distance2dsquared(var_f1395f9056b7b785.origin, var_99b3f454edb6911) < revealradius * revealradius) {
      if(var_5021324462e58d80 == 0 || abs(var_f1395f9056b7b785.origin[2] - var_99b3f454edb6911[2]) < var_5021324462e58d80) {
        function_b34353b790457af9(var_f1395f9056b7b785, teammates);
      }
    }
  }
}

function private function_b34353b790457af9(scriptable, players) {
  if(isDefined(scriptable.scriptedobjid)) {
    foreach(player in players) {
      objective_addclienttomask(scriptable.scriptedobjid, player);
    }

    return;
  }

  if(isent(scriptable)) {
    foreach(player in players) {
      scriptable showtoplayer(player);
    }

    return;
  }

  foreach(player in players) {
    scriptable function_6113853a877d5460(player);
  }
}

function private function_43891dc1856ceef1(scriptable, players) {
  if(isDefined(scriptable.scriptedobjid)) {
    objective_showtoplayersinmask(scriptable.scriptedobjid);

    foreach(player in players) {
      objective_removeclientfrommask(scriptable.scriptedobjid, player);
    }

    return;
  }

  if(isent(scriptable)) {
    foreach(player in players) {
      scriptable hidefromplayer(player);
    }

    return;
  }

  foreach(player in players) {
    scriptable function_d6a7b7ef13a57f38(player);
  }
}

function private function_3b4bee4a10e4fc72(scriptable, var_93d7c08934e6fe53) {
  level.var_d9a59c65e30b6e7c = arraycombine([scriptable], level.var_d9a59c65e30b6e7c);
  scriptable.var_f74a60fb93085714 = var_93d7c08934e6fe53;

  foreach(player in level.players) {
    if(var_93d7c08934e6fe53) {
      scriptable function_6113853a877d5460(player);
      continue;
    }

    scriptable function_d6a7b7ef13a57f38(player);
  }
}

function private function_38da480cae458734(scriptable, moving) {
  if(!getdvarint(@ "hash_73deae6bc6f167db")) {
    return;
  }

  if(moving) {
    if(!isDefined(level.var_6fc8ae7c0ec79a4b)) {
      level.var_6fc8ae7c0ec79a4b = [];
    }

    level.var_6fc8ae7c0ec79a4b[level.var_6fc8ae7c0ec79a4b.size] = scriptable;
  } else {
    if(!level.var_87b5616c20a9602d) {
      level.var_87b5616c20a9602d = utility::create_partition([], getdvarint(@ "hash_290d30cc0d01c12a"), 1);
    }

    level.var_87b5616c20a9602d utility::add_to_partition(scriptable);
  }

  function_43891dc1856ceef1(scriptable, level.players);
}

function private function_ecb37cd67f5ac146() {
  self.agentdamagefeedback = 1;

  if(getdvarint(@ "hash_d16b43142c5bb967", 1)) {
    thread function_b923221d6d025a66();
  }
}

function private function_b923221d6d025a66() {
  if(!self.owner) {
    return;
  }

  self endon(#"death");
  self.owner endon(#"death_or_disconnect");

  while(true) {
    wait 5;

    if(distance2dsquared(self.origin, self.owner.origin) > 640000) {
      var_21dccfbaa7ef91cc = self.owner.origin + anglestoright(self.owner.angles) * 100;
      dawg::function_8f769ad7e90f97e2(var_21dccfbaa7ef91cc);
    }

    if(getdvarint(@ "hash_9cac85d6351e1df", 0)) {
      if(self.var_5450284b654f895f) {
        sphere(self.var_5450284b654f895f, 50, (1, 0, 0), 0, 80);
      }

      circle(self.origin, 800, undefined, (1, 0, 0), 0, 80);
    }
  }
}

function private function_80549647da0bf11d(params) {
  activityinstance = params[0];
  player = params[1];
  var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activityinstance);

  if(!var_332f929de1894b2b.focussettings || var_332f929de1894b2b.focussettings.size == 0) {
    return 0;
  }

  var_befbc96b0835bd10 = function_f05dc41b3b80a656(activityinstance, player);
  var_cb9af2eda74a082f = var_332f929de1894b2b.focussettings[var_befbc96b0835bd10];
  assert(isDefined(var_cb9af2eda74a082f), "<dev string:x84>" + activityinstance.varianttag + "<dev string:x9d>" + var_befbc96b0835bd10);
  var_14cb88a508208eca = activity_instance_common::function_776ee11e7acc64a5(activityinstance);
  var_6ced70cdaff3108 = distance2d(player.origin, var_14cb88a508208eca);
  var_1dc0f8fbb086aca4 = lerp(var_cb9af2eda74a082f.var_a73ae914fecc263c, var_cb9af2eda74a082f.var_47618e5c0ecd31e9, (var_6ced70cdaff3108 - var_cb9af2eda74a082f.closedistance) / (var_cb9af2eda74a082f.fardistance - var_cb9af2eda74a082f.closedistance));

  if(var_cb9af2eda74a082f.var_a73ae914fecc263c < var_cb9af2eda74a082f.var_47618e5c0ecd31e9) {
    return clamp(var_1dc0f8fbb086aca4, var_cb9af2eda74a082f.var_a73ae914fecc263c, var_cb9af2eda74a082f.var_47618e5c0ecd31e9);
  }

  return clamp(var_1dc0f8fbb086aca4, var_cb9af2eda74a082f.var_47618e5c0ecd31e9, var_cb9af2eda74a082f.var_a73ae914fecc263c);
}

function private function_f05dc41b3b80a656(activityinstance, player) {
  if(activityinstance.var_d7902a99156f281e) {
    return activityinstance[[activityinstance.var_d7902a99156f281e]](player);
  }

  return activityinstance.var_befbc96b0835bd10 ?? 0;
}

function private function_ecba7a34dc3dca21(item, lootid) {
  if(!common_inventory_groups::function_406c484eeb9cca87()) {
    return false;
  }

  if(!common_inventory::function_7ec5937e3b3d86e0(item.scriptablename)) {
    return false;
  }

  if(item.weaponobj) {
    return false;
  }

  itembundle = common_item::function_80af1e9daffacc7d(item.type);
  itembundlename = common_item::function_e044c3e813daec3a(itembundle);
  var_93ca4f09d0d5e3f8 = common_inventory::function_e332683b9ad5368b(lootid, 1, 0, item) || common_item::function_5f81801cb8c86ac2(itembundlename, itembundle, item);

  if(var_93ca4f09d0d5e3f8) {
    return false;
  }

  if(!item.var_328ae4e0cf700246 && getdvarint(@ "hash_e26fe7859bf552e9", 1)) {
    item magicbox::function_d6cb29bad3ee9a9(self);
  }

  return true;
}

function onagentkilled(sparams) {
  if(!isagent(self)) {
    return;
  }

  player = sparams.eattacker;

  if(isPlayer(player)) {
    deathdata = spawnStruct();
    deathdata.hitloc = sparams.shitloc;
    weapongroup = weapon::getweapongroup(sparams.sweapon);
    player events::function_a2d92a4b5cb17d36(self, sparams.sweapon, weapongroup, sparams.smeansofdeath, sparams.einflictor, deathdata);
    challenges::onagentkilled(self, sparams.einflictor, player, sparams.idamage, sparams.smeansofdeath, sparams.sweapon, player.modifiers);
  }
}

function private luinotifylistener(notification, lootid) {
  switch (notification) {
    case #"hash_c329c47183e8fb37":
      if(self.var_474b55d348aba0ff == lootid) {
        rootname = self.var_23d45d4663c7f493;

        if(!isDefined(self.var_1d4ab7f129d85a07[rootname])) {
          self.var_1d4ab7f129d85a07[rootname] = [];
        }

        self.var_1d4ab7f129d85a07[rootname][self.var_1d4ab7f129d85a07[rootname].size] = lootid;
        self.var_474b55d348aba0ff = undefined;
        self.var_23d45d4663c7f493 = undefined;
        self notify(#"ui_bongo_unlock_status_complete");
      }

      break;
    case #"hash_b5c371b85d6670ec":
      if(self.var_474b55d348aba0ff == lootid) {
        self.var_474b55d348aba0ff = undefined;
        self notify(#"ui_bongo_unlock_status_complete");
      }

      break;
  }
}

function private function_831a807ed595d53d(player) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(!getdvarint(@ "hash_ab9d174ee749fb7c", 1)) {
    return;
  }

  if(isbot(player) || player isplayerheadless()) {
    return;
  }

  if(!level.var_1810412d48219c71) {
    level.var_1810412d48219c71 = [];
    var_74d81d009f700d36 = strtok(getDvar(@ "hash_8453e9ceae2a862c", ""), ",");

    foreach(lootid in var_74d81d009f700d36) {
      level.var_1810412d48219c71[level.var_1810412d48219c71.size] = int(lootid);
    }
  }

  foreach(rootname in level.commonitem.var_e0eee057e60c129f) {
    var_b0637a440bc9418a = weapon::function_d5894d0f984841a(rootname);
    var_b0637a440bc9418a = arrayremove(var_b0637a440bc9418a, var_74d81d009f700d36);
    var_b0637a440bc9418a = arrayrandomize(var_b0637a440bc9418a);

    foreach(camoLootID in var_b0637a440bc9418a) {
      player.var_474b55d348aba0ff = camoLootID;
      player.var_23d45d4663c7f493 = rootname;
      player setclientomnvar("ui_bongo_is_item_unlocked", camoLootID);
      player utility::waittill_any_timeout(5, "ui_bongo_unlock_status_complete");

      if(player.var_1d4ab7f129d85a07[rootname].size >= getdvarint(@ "hash_df882c8c04d0dee6", 15)) {
        break;
      }
    }
  }
}

function private function_e9bf1c3c6539defa(player, weaponobj) {
  rootname = getweaponrootstring(weaponobj);
  return player.var_1d4ab7f129d85a07[rootname];
}

function private function_1436202e0ca47ce4(weaponobj) {
  if(weaponobj.var_e4de3f79b4ac164f >= 6) {
    return;
  }

  return weaponobj function_9c6bf5d30861db6();
}

function private function_5bb506241fcceb23(weaponobj) {
  if(!flags::gameflag("prematch_done")) {
    return;
  }

  if(weaponobj.var_e4de3f79b4ac164f >= 6) {
    return;
  }

  if(self.var_2e6e138927b1b4b7) {
    weaponobj = weaponobj function_9c6bf5d30861db6();
    return weaponobj withcamo(self.var_2e6e138927b1b4b7);
  }

  camoLootID = utility::array_random(function_e9bf1c3c6539defa(self, weaponobj));

  if(camoLootID) {
    var_392e20342fab8ef5 = getlootiteminfofromid(camoLootID);
    var_307e7a513a367517 = getscriptbundlefieldvalue(hashcat(%"hash_1345cc24140e89b8", var_392e20342fab8ef5.itemref), #"ref");
    weaponobj = weaponobj function_9c6bf5d30861db6();
    return weaponobj withcamo(var_307e7a513a367517);
  }
}

function private function_e843548d6ce02b75() {
  devgui::function_9082edeb5db93280("<dev string:xbe>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc5>", "<dev string:xdc>", &function_ae647a9a4a3006c4);
  devgui::function_eaac4ba4b3caf621("<dev string:xf3>", @ "hash_e37ddcdfdafd20d6");
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x123>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x13d>", "<dev string:x146>", &function_b9618c1c8f468227);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x162>", "<dev string:x16b>", &function_36700a1279fe3abc);
  devgui::function_eaac4ba4b3caf621("<dev string:x187>", @ "hash_e196fc8cbfa9c57c");
  devgui::function_77df7fe7dd273e10();
}

function private function_ae647a9a4a3006c4() {
  caches = function_bbe3d6cf9ddda498(level.origin, 10000);

  foreach(cache in caches) {
    function_e5e54b4110a6b8c(cache);
  }
}

function private function_b8f8a2460061c23e() {
  level endon(#"game_ended");
  var_830ab6b194397ae4 = level.activities.activitynexussettings.var_523ebb34350932c3 ?? 2;

  while(true) {
    if(!getdvarint(@ "hash_e37ddcdfdafd20d6", 0) || !level.players.size) {
      wait var_830ab6b194397ae4;
      continue;
    }

    player = level.players[0];
    var_ccc91d79bfa22c3a = activity_participation::function_e8eabd79cc49540e(player);

    if(var_ccc91d79bfa22c3a.size == 0) {
      wait var_830ab6b194397ae4;
      continue;
    }

    foreach(var_89e86063b91ce05c in player.activities.var_8c40c952c3b561f4) {
      activityinstance = activity_common::getactivityinstance(var_89e86063b91ce05c.instanceid);

      if(!activityinstance) {
        continue;
      }

      var_befbc96b0835bd10 = function_f05dc41b3b80a656(activityinstance, player);
      var_1dc0f8fbb086aca4 = function_80549647da0bf11d([activityinstance, player]);
      var_461b437c9d0a6159 = activityinstance.varianttag + "<dev string:x19a>" + var_befbc96b0835bd10 + "<dev string:x1a5>" + int(var_1dc0f8fbb086aca4);
      print3d(activity_instance_common::function_776ee11e7acc64a5(activityinstance) + (0, 0, 72), var_461b437c9d0a6159, (1, 1, 0), 1, 1, int(var_830ab6b194397ae4 * level.frameduration), 1);
    }

    wait var_830ab6b194397ae4;
  }
}

function private function_b9618c1c8f468227() {
  var_aad5f79efa645830 = level.var_87b5616c20a9602d utility::function_67292ed50d12c006();

  foreach(var_451edc7d53a7f763 in var_aad5f79efa645830) {
    foreach(var_f1395f9056b7b785 in var_451edc7d53a7f763) {
      function_b34353b790457af9(var_f1395f9056b7b785, level.players);
    }
  }

  foreach(var_f1395f9056b7b785 in level.var_6fc8ae7c0ec79a4b) {
    function_b34353b790457af9(var_f1395f9056b7b785, level.players);
  }
}

function private function_36700a1279fe3abc() {
  var_aad5f79efa645830 = level.var_87b5616c20a9602d utility::function_67292ed50d12c006();

  foreach(var_451edc7d53a7f763 in var_aad5f79efa645830) {
    foreach(var_f1395f9056b7b785 in var_451edc7d53a7f763) {
      function_43891dc1856ceef1(var_f1395f9056b7b785, level.players);
    }
  }

  foreach(var_f1395f9056b7b785 in level.var_6fc8ae7c0ec79a4b) {
    function_43891dc1856ceef1(var_f1395f9056b7b785, level.players);
  }
}

function function_650acbf80e2026a1(player, msg, player2) {
  if(getdvarint(@ "hash_7e850dd9a35660d2", 1)) {
    name = player.testname ?? player.name;
    str = "SPECTATE DEBUG: " + gettime() + " - " + name + " - " + player.team + " - " + msg;

    if(player2) {
      name2 = player2.testname ?? player2.name;
      str += name2 + " - " + player2.team;
    }

    logstring(str);
  }
}

function private function_8159e997216be3cc(player) {
  if(!isPlayer(player)) {
    return;
  }

  attackerweapon = player.lastdroppableweaponobj;

  if(!isDefined(attackerweapon)) {
    return;
  }

  ammotype = item_ammo::function_b162feeed34a4640(attackerweapon);

  if(!isDefined(ammotype)) {
    return;
  }

  return ammotype;
}

function private function_ce8b77c5f4063e91(params) {
  items = [];

  if(getdvarint(@ "hash_2473de83683b80db", 0)) {
    currentplatecount = params.victim armor::function_22290101992e4874();
    var_4a228ff7b1cc5b08 = getdvarint(@ "hash_cbb18513ea1f28fd", 1);

    if(currentplatecount <= 0 && var_4a228ff7b1cc5b08 > 0) {
      armorbundlename = common_item_database::function_a4f0a21951180013(level.armorref ?? "equip_armorplate");
      items[items.size] = {
        #itemname: armorbundlename, #quantity: var_4a228ff7b1cc5b08
      };
    }
  }

  if(getdvarint(@ "hash_12b368c1f5477a56", 0)) {
    if(isPlayer(params.attacker) && params.attacker != params.victim) {
      ammotype = function_8159e997216be3cc(params.attacker);

      if(isDefined(ammotype)) {
        var_641d0819f6d09277 = common_item_database::function_a4f0a21951180013(ammotype);

        if(isDefined(var_641d0819f6d09277)) {
          var_2f04bf092b60d380 = max(getdvarint(@ "hash_8eab0ce1274dcc15", 1), 1);
          ammocount = item_ammo::function_b956ec34b65538e(ammotype);
          items[items.size] = {
            #itemname: var_641d0819f6d09277, #quantity: ammocount * var_2f04bf092b60d380
          };
        }
      }
    }
  }

  var_75fa7259e37b2202 = 0;

  if(getdvarint(@ "hash_d92876b9d403255a", 1)) {
    if(!var_75fa7259e37b2202 && isPlayer(params.victim) && params.victim.wasexecuted) {
      var_3d53ebca264c4609 = common_item_database::function_a4f0a21951180013("wz_consumable_aether_upgrade");

      if(isDefined(var_3d53ebca264c4609)) {
        items[items.size] = {
          #itemname: var_3d53ebca264c4609, #quantity: 1
        };
        var_75fa7259e37b2202 = 1;
      }
    }
  }

  if(getdvarint(@ "hash_834d3b6717fc6a53", 1)) {
    if(!var_75fa7259e37b2202 && isPlayer(params.attacker) && namespace_2acee5c054dc328c::function_54071707336fc8a4(params.victim, params.attacker)) {
      var_3d53ebca264c4609 = common_item_database::function_a4f0a21951180013("wz_consumable_aether_upgrade");

      if(isDefined(var_3d53ebca264c4609)) {
        items[items.size] = {
          #itemname: var_3d53ebca264c4609, #quantity: 1
        };
        var_75fa7259e37b2202 = 1;
      }
    }
  }

  return items;
}

function private function_b424b66bf9048ab0(params) {
  if(!isDefined(params.itemtype)) {
    return;
  }

  if(params.itemtype == "armor_upgrade" && isDefined(self.var_dc25f38845adc28a)) {
    function_fd756909a71f5519();
  }
}

function private function_7c22a3bc6a315a9b(params) {
  player = params.player;
  superinfo = params.superinfo;

  if(superinfo.staticdata.ref == namespace_b59f0f232e15b39b::function_712a3c3caa4ef0a7() && player.armor_upgrade) {
    player function_fd756909a71f5519();
  }
}

function private function_fd756909a71f5519() {
  challenges::function_37e945722d6497f3(self, "trauma_kit_and_armor_acquired", 1);
}

function private function_21410e464931875c(params) {
  if(!isPlayer(self)) {
    return;
  }

  var_6c8d6fa014a94cee = utility::callsharedfunc(#"hash_a171ae94b0eed741", #"hash_10300f9a006a73f6");
  var_b2fa03dc20b7a455 = var_6c8d6fa014a94cee.tier ?? 0;

  if(var_b2fa03dc20b7a455 <= 0) {
    return;
  }

  if(getdvarint(@ "hash_b772360e3178554d", 0)) {
    common_item::function_bbba261e6fdc7e52("armor_upgrade");
    return;
  }

  if(var_b2fa03dc20b7a455 >= 2) {
    bundlename = common_item_database::function_a4f0a21951180013("wz_consumable_armor_upgrade_level_" + var_b2fa03dc20b7a455 - 1);

    if(!isDefined(bundlename)) {
      return;
    }

    itembundle = common_item::function_90c3e0c1fd55d6b6(bundlename);

    if(!isDefined(itembundle)) {
      return;
    }

    item = common_item::function_77600f92048df72d(itembundle);

    if(!isDefined(item)) {
      return;
    }

    common_item::function_bbba261e6fdc7e52("armor_upgrade");
    common_item::function_96119bed8ab4c5d9(item, 1);
  }
}

function private function_42ace0b8829848f1() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!getdvarint(@ "hash_17db5a220f717c2d", 0)) {
    return;
  }

  if(isbot(self)) {
    return;
  }

  self enableoffhandweapons();
  self notifyonplayercommand("bongo_dpad_down_press", "+actionslot 2");
  self notifyonplayercommand("bongo_dpad_down_release", "-actionslot 2");

  while(true) {
    msg = utility::waittill_any_return("bongo_dpad_down_press", "bongo_dpad_down_release");

    switch (msg) {
      case #"hash_ac5bee6f4428bad3":
        function_f2938698a132a5b4();
        break;
      case #"hash_5b199afd1a4e06e1":
        function_926f0e3d2885f804();
        break;
    }
  }
}

function private function_f2938698a132a5b4() {
  assert(isPlayer(self));

  if(self isthrowinggrenade()) {
    return;
  }

  self disableoffhandweapons();
  val::set("quick_equip", "killstreaks", 0);
  thread function_2e40a71c3c7abdb9();
}

function private function_926f0e3d2885f804() {
  assert(isPlayer(self));
  self enableoffhandweapons();
  val::reset("quick_equip", "killstreaks");
  self notify(#"hash_523d39f7b248ccdf");
}

function private function_2e40a71c3c7abdb9() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_523d39f7b248ccdf");
  var_d03e180fce043c56 = 10000;
  timestart = gettime();
  var_37dd4e31585ad223 = 0;
  var_693facdd00f2c1fd = 0;
  var_8e93f2483f218a8 = 0;

  while(gettime() - timestart < var_d03e180fce043c56) {
    var_3c81dc792bcf66a8 = self fragButtonPressed();
    var_32501c51dcaaaa06 = self secondaryoffhandbuttonPressed();
    var_c8417ce0f572ab65 = self superbuttonPressed();

    if(var_3c81dc792bcf66a8 && !var_37dd4e31585ad223) {
      thread function_6dffc57aabe6a0a2();
    }

    if(var_32501c51dcaaaa06 && !var_693facdd00f2c1fd) {
      thread function_2e48343c354d6885();
    }

    if(var_c8417ce0f572ab65 && !var_8e93f2483f218a8) {
      thread function_6b5af22de57932b3();
    }

    var_37dd4e31585ad223 = var_3c81dc792bcf66a8;
    var_693facdd00f2c1fd = var_32501c51dcaaaa06;
    var_8e93f2483f218a8 = var_c8417ce0f572ab65;
    waitframe();
  }

  function_926f0e3d2885f804();
}

function private function_6dffc57aabe6a0a2() {
  common_inventory_groups::function_d1ad55b9507ab500(0, 8, 1, 0, 2, 2, 1);
}

function private function_2e48343c354d6885() {
  if(self function_41360f0bcfc012aa()) {
    return;
  }

  common_inventory_groups::function_d1ad55b9507ab500(0, 7, 1, 0, 1, 2, 1);
}

function private function_6b5af22de57932b3() {
  common_inventory_groups::function_d1ad55b9507ab500(0, 5, 1, 0, 4, 2, 1);
}