/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ob\systems\ob_exfil.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_1539edd625bc1ef0;
#using scripts\mp\loot\common_inventory.gsc;
#using script_194f8050b4a6d3a1;
#using script_1ade2fa7cae9593d;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\currency.gsc;
#using script_3c8ea7f78632414c;
#using script_499d04fa6ff12c91;
#using script_49e4a4c208f44b76;
#using scripts\mp\pack_a_punch.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ob\systems\ob_laststand.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\squads.gsc;
#using scripts\mp\loot\common_instance_inventory.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\gasmask;
#using scripts\common\hud_util;
#using scripts\common\telemetry_utils;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\armor;
#using scripts\mp\equipment;
#using scripts\mp\gamelogic;
#using scripts\mp\gametypes\ob;
#using scripts\mp\hud_message;
#using scripts\mp\juggernaut;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\playerlogic;
#using scripts\mp\rank;
#using scripts\mp\scoreboard;

#namespace namespace_3a2a361a08f89b78;

function function_7f23a5cbd0837bd3() {
  level.var_cdacce741094543b = &"shared_hintstrings/exfil_start_use_ob";
  level.var_1ba181e75a0b8dbc = &utility::empty_init_func;
  level.var_a347479bbc614700 = "EXFIL_OB";
  level.var_5d57c0ef0a0a2e4f = "exfil_activity_ob_definition";
  exfil::function_c9d4f32197ee2e57();
  level.var_9b826d9aa08bb857 = &function_3f8df1e212e765e8;
  level.var_9f0a7ee32653dd0a = &function_7945ba0143ab037d;
  level.var_d1c505330bef7d45 = &function_2d39b258c075b58e;
  level.var_e3788ed969087ff7 = &function_568b269c748ba2b6;
  level.var_332b3043c5d5ba49 = &function_999fac80e1134904;
  level.var_557007fc804faab8 = &function_db3261dc07872e31;
  level.var_6694eca554285e63 = &function_4133eceb2c4aa058;
  level.var_debdb619ad8d39d = throttle::throttle_initialize("ob_exfil_player", 1, level.framedurationseconds * 3);
  level.var_a4fc99047bac7beb = 1;
  callback::add("on_exfil_player_joined", &function_85e942eb198bd238);
  callback::add("on_exfil_player_failure", &function_48f3ce97b0a410c9);
  callback::add("on_exfil_player_available", &function_a663816910fe6c20);
  callback::add("on_exfil_ai_spawned", &on_exfil_ai_spawned);
  callback::add("on_exfil_vehicle_spawned", &on_exfil_vehicle_spawned);
  utility::registersharedfunc(#"instanceinventory", #"hash_ccc5f2dafff95dea", &function_391b310b880fab80);
  activity_common::function_2dd4f07fa5c3e911("ActivityBegin", &function_f335edf02e6fb9ee, "REV_OB_EXFIL");

  level thread function_c3ef255fb9a9dd4f();
}

function function_c3ef255fb9a9dd4f() {
  utility::flag_wait("<dev string:x24>");
  devgui::function_9082edeb5db93280("<dev string:x37>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5a>", "<dev string:x6c>", &function_af7242616e8d77e7);
  devgui::function_77df7fe7dd273e10();
}

function function_af7242616e8d77e7(params) {
  var_4330daa3578f7ce9 = getdvarint(@ "hash_bc321023e9100f4", 0);
  setDvar(@ "hash_bc321023e9100f4", !var_4330daa3578f7ce9);
}

function function_4133eceb2c4aa058() {
  return getdvarint(@ "ob_exfil_wait_time", 1);
}

function function_999fac80e1134904(s_exfil, var_5a5626a7d4b2feb) {
  var_9dc00de0bc176b3c = var_5a5626a7d4b2feb squad_utility::getsquadmembers(undefined, 1);
  s_exfil.var_7db480c215b37745 = [var_5a5626a7d4b2feb];

  foreach(var_8a958389218cbbb3 in var_9dc00de0bc176b3c) {
    if(isDefined(var_8a958389218cbbb3.s_exfil) && isDefined(var_8a958389218cbbb3.s_exfil.var_ef4bbec27b8c2609)) {
      if(var_8a958389218cbbb3 == var_5a5626a7d4b2feb) {
        var_5a5626a7d4b2feb exfil::function_c628843257429820();
        s_exfil.var_7db480c215b37745 = arraycombineunique(s_exfil.var_7db480c215b37745, [var_5a5626a7d4b2feb]);
      }

      continue;
    }

    s_exfil.var_7db480c215b37745 = arraycombineunique(s_exfil.var_7db480c215b37745, [var_8a958389218cbbb3]);
  }

  s_exfil.var_957e9d25e3f9e03 = s_exfil.var_7db480c215b37745;

  foreach(player in s_exfil.var_957e9d25e3f9e03) {
    activity_participation::function_bc67362dace4370c(s_exfil.var_ef4bbec27b8c2609, player);
    player.s_exfil = s_exfil;
  }

  callback::callback("on_exfil_player_available", s_exfil);
  utility::array_thread(s_exfil.var_957e9d25e3f9e03, &hud_message::showsplash, "cp_mp_exfil_inbound");
  wait 2;
}

function function_db3261dc07872e31(var_3e017e77298439f1) {
  if(getdvarint(@ "aether_storm_enabled", 1) == 0) {
    return [[level.var_37ee95c5464d47be]]("exfil", var_3e017e77298439f1);
  }

  utility::flag_wait("aether_storm_initialized");

  if(level.aether_storm.var_23121cf2e235e55e) {
    return [[level.var_37ee95c5464d47be]]("exfil", var_3e017e77298439f1);
  }

  var_3c0048361ebeefe7 = utility::callsharedfunc(#"exfil", #"hash_5e7a1f9e07bb1d56");
  var_adade63cdf72d5f6 = (level.aether_storm.var_2b144efe1cc8dee2 - level.aether_storm.var_ddadcc992aaf985) / level.aether_storm.var_daf65605507e6f78;
  var_6e24caece90847f4 = level.aether_storm.var_8d952068cc269c3e;
  var_6e24caece90847f4 -= level.aether_storm.var_825bd66440c3f74a;
  var_6e24caece90847f4 -= getdvarint(@ "hash_eb873c5e99093d11", 50);
  var_6e24caece90847f4 -= getdvarint(@ "hash_346baccb7a031727", 7);
  var_9111c62f7782c925 = [];

  foreach(s_exfil in var_3e017e77298439f1) {
    if(s_exfil == var_3c0048361ebeefe7) {
      continue;
    }

    var_9bdd35a2204b7a7c = distance2d(s_exfil.origin, level.aether_storm.starting_origin);
    var_2f6e21b8fa700fd9 = (var_9bdd35a2204b7a7c - level.aether_storm.var_ddadcc992aaf985) / var_adade63cdf72d5f6;

    if(var_2f6e21b8fa700fd9 >= var_6e24caece90847f4) {
      continue;
    }

    var_9111c62f7782c925[var_9111c62f7782c925.size] = s_exfil;
  }

  return [[level.var_37ee95c5464d47be]]("exfil", var_9111c62f7782c925);
}

function function_2d39b258c075b58e(player) {
  if(isDefined(self.s_exfil) && self.s_exfil.var_df00f5fbf4a6d195) {
    return false;
  }

  if(getdvarint(@ "hash_bc321023e9100f4", 0) || exfil::function_9aa9df8577941cb0()) {
    return true;
  }

  if(!namespace_e55955ff7520be97::function_762fb7fa3dbba07a(player)) {
    return false;
  }

  var_8bf625e85bb744c3 = namespace_e55955ff7520be97::function_f2a52859f0878e78(player);
  var_951ceeca3c015eb1 = 0;

  foreach(var_50f46c15a3ec2837 in var_8bf625e85bb744c3) {
    if(var_50f46c15a3ec2837.success) {
      var_951ceeca3c015eb1++;
    }
  }

  if(var_951ceeca3c015eb1 > 0) {
    return true;
  }

  return false;
}

function function_568b269c748ba2b6(s_exfil, var_a05c06150704bdef) {
  if(getdvarint(@ "hash_37e686acc7d62c47", 0)) {
    return;
  }

  var_8de44035c62f2f4f = region_difficulty_manager::function_e95a73996d4d3229(s_exfil.var_42ada65a735fd2f3.origin);
  var_7b6bd2b9ec2e6495 = exfil::function_3e68f7962cd82ad3(s_exfil);

  if(var_a05c06150704bdef) {
    switch (var_8de44035c62f2f4f) {
      case #"hash_7bb2cd766703d463":
      case #"hash_a1e09f51896088fb":
      default:
        return ("ai_encounter:" + var_7b6bd2b9ec2e6495.var_27280423a99c490e);
      case #"hash_af83e47edfa8900a":
        return ("ai_encounter:" + var_7b6bd2b9ec2e6495.var_875686cec8de4e93);
      case #"hash_5343b465e56ec9a4":
        return ("ai_encounter:" + var_7b6bd2b9ec2e6495.var_e7c64b9c87a7c3d);
      case #"hash_651f76c0ad6741ec":
        return ("ai_encounter:" + var_7b6bd2b9ec2e6495.var_dd36743d5dc93a9e);
    }

    return;
  }

  switch (var_8de44035c62f2f4f) {
    case #"hash_7bb2cd766703d463":
    case #"hash_a1e09f51896088fb":
    default:
      return ("ai_encounter:" + var_7b6bd2b9ec2e6495.var_4f1af6a1c9aabb85);
    case #"hash_af83e47edfa8900a":
      return ("ai_encounter:" + var_7b6bd2b9ec2e6495.var_15ffd4100ea6e872);
    case #"hash_5343b465e56ec9a4":
      return ("ai_encounter:" + var_7b6bd2b9ec2e6495.var_e120b455215d99ec);
    case #"hash_651f76c0ad6741ec":
      return ("ai_encounter:" + var_7b6bd2b9ec2e6495.var_53e9db8c805ec5b1);
  }
}

function function_3f8df1e212e765e8() {
  if(utility::percent_chance(10)) {
    return function_b3988325430ce242("zombie_base_armored_heavy");
  }

  return function_b3988325430ce242("zombie_base");
}

function on_exfil_ai_spawned(params) {
  new_health = getdvarint(@ "hash_30b03a2625dd852c", -1);

  if(new_health > 0) {
    self.health = new_health;
  }

  if(self.basearchetype == "zombie_base") {
    var_8de44035c62f2f4f = region_difficulty_manager::function_e95a73996d4d3229(self.origin);
    var_be10289044c6269d = "run";

    switch (var_8de44035c62f2f4f) {
      case #"hash_7bb2cd766703d463":
      default:
        if(utility::percent_chance(5)) {
          var_be10289044c6269d = "sprint";
        }

        break;
      case #"hash_af83e47edfa8900a":
        if(utility::percent_chance(33)) {
          var_be10289044c6269d = "sprint";
        }

        break;
      case #"hash_5343b465e56ec9a4":
      case #"hash_651f76c0ad6741ec":
        var_be10289044c6269d = "sprint";
        break;
    }

    zombie_utils::function_a8ce00e0448cb6f0(var_be10289044c6269d, "exfil", 24);

    if(isPlayer(self.var_d67b0672ab8c1f3a) && isalive(self.var_d67b0672ab8c1f3a) && !player::isinlaststand(self.var_d67b0672ab8c1f3a)) {
      self aieventlistenerevent("combat", self.var_d67b0672ab8c1f3a, self.var_d67b0672ab8c1f3a.origin);
    }
  }
}

function on_exfil_vehicle_spawned(params) {
  if(getdvarint(@ "hash_37aa7620b893be20", 1) != 0) {
    self.var_eb66888cf4bb4822 = 1;
  }
}

function function_7945ba0143ab037d(player, var_fbc25c50869eceb3 = #"none") {
  player endon(#"disconnect");
  assert(!isDefined(player.exfilpos), "<dev string:x81>");
  s_exfil = player.s_exfil;
  var_4cd5258d174c1e23 = player.s_exfil.var_4cd5258d174c1e23;
  player val::set("exfil", "damage", 0);
  player.var_4c1251d28c2b0dde = 1;

  if(!player.var_bdeeca1e699ddbdb) {
    wait 2.5;

    if(exfil::function_6c954b552067189f() && isDefined(var_4cd5258d174c1e23)) {
      wait getdvarfloat(@ "hash_1862302145751eaf", 13);
    }
  }

  if(player.isjuggernaut) {
    player juggernaut::jugg_removejuggernaut({
      #instantdeath: 1
    });
    wait 1;
  }

  if(isDefined(s_exfil)) {
    s_exfil notify(#"hash_f57d7855e246f596");
  }

  player.var_4c1251d28c2b0dde = undefined;

  if(isDefined(var_4cd5258d174c1e23) && !player.var_22bd8935826c4bc5) {
    player.var_5cd415442d3a3551 = undefined;
    player.var_1f12c6803897a86d = undefined;
    player.var_bdeeca1e699ddbdb = undefined;
    player val::reset("exfil", "damage");
    player setplayermusicstate("");
    return;
  }

  player function_ee9a0881801e609f();

  if(utility::issharedfuncdefined(#"OVERLORD", #"hash_5041a8f1a1c8b981")) {
    utility::callsharedfunc(#"OVERLORD", #"hash_5041a8f1a1c8b981", [player]);
  }

  var_500989f5b9957c2f = 1;

  foreach(other_player in level.players) {
    if(other_player == player) {
      continue;
    }

    if(!other_player.var_5cd415442d3a3551 && ob_laststand::function_5461d55290ca1ab6(other_player)) {
      var_500989f5b9957c2f = 0;
      break;
    }
  }

  s_exfil.door = self;
  var_b34148127d620c14 = "none";

  switch (var_fbc25c50869eceb3) {
    case #"hash_8387230f6a9afb9c":
      var_b34148127d620c14 = "rift_run";
      break;
    default:
      break;
  }

  if(isDefined(s_exfil.instance) && isDefined(s_exfil.instance.script_noteworthy)) {
    var_b34148127d620c14 = s_exfil.instance.script_noteworthy;
  }

  function_e94f75fb46982689(player, var_b34148127d620c14);

  if(utility::callsharedfunc(#"hash_8fd876b939ed2c16", #"hash_5bfa264bf14059d8", player, s_exfil, var_500989f5b9957c2f)) {
    return;
  }

  thread function_b6621a660c647f03(player, s_exfil, var_500989f5b9957c2f, var_fbc25c50869eceb3);
}

function function_b6621a660c647f03(player, s_exfil, var_500989f5b9957c2f, var_fbc25c50869eceb3 = #"none") {
  if(!isDefined(player)) {
    return;
  }

  player endon(#"disconnect");
  level thread game_utility::fadetoblackforplayer(player, 1, 0.25);
  player.exfilpos = player.origin;
  wait 0.25;
  throttle::throttle_wait_in_queue(level.var_debdb619ad8d39d, player);

  if(isDefined(level.var_1e0643fea933c8d2)) {
    player.exfilpos = player[[level.var_1e0643fea933c8d2]]();
  }

  player val::set("exfil", "crouch", 0);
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
  player val::set("exfil", "allow_skill_select", 0);
  player val::set("exfil", "allow_reward_select", 0);
  player notify(#"skills_tut_hint_complete");
  player freezecontrols(1);
  player playerhide();
  fullyextracted = 1;
  var_9dc00de0bc176b3c = player squad_utility::getsquadmembers();

  foreach(var_8a958389218cbbb3 in var_9dc00de0bc176b3c) {
    if(!var_8a958389218cbbb3.var_5cd415442d3a3551) {
      fullyextracted = 0;
      break;
    }
  }

  if(level.onlinegame) {
    var_f8d65686412d8c5e = player getfireteammembers();

    foreach(var_fdbca7eaf92508dd in var_f8d65686412d8c5e) {
      if(!var_fdbca7eaf92508dd.var_5cd415442d3a3551) {
        fullyextracted = 0;
        break;
      }
    }
  }

  if(fullyextracted) {
    player setclientomnvar("ui_dmz_extract_successful", 2);
  } else {
    player setclientomnvar("ui_dmz_extract_successful", 1);
  }

  player function_362b877b21b7310d(s_exfil, var_fbc25c50869eceb3);
  level.skipplaybodycountsound = 1;
  player playerlogic::removefromalivecount(1);
  teams::validatealivecount("extract", player.team, player);

  if(fullyextracted) {
    if(isDefined(player.exfilpos) && isDefined(player.angles)) {
      player playerlogic::spawnintermission({
        #angles: player.angles, #origin: player.exfilpos
      }, undefined, 0);
    } else if(isDefined(player.origin) && isDefined(player.angles)) {
      player playerlogic::spawnintermission({
        #angles: player.angles, #origin: player.origin
      }, undefined, 0);
    } else {
      player playerlogic::spawnintermission(undefined, undefined, 0);
    }
  } else {
    namespace_7e21d1c06d9a6833::function_3e2a2e88b6fbc377(player, undefined);
  }

  var_9dc00de0bc176b3c = player squad_utility::getsquadmembers();
  var_41ae879e3b77457 = player squad_utility::getsquadmembers(undefined, 1);

  if(!isDefined(var_41ae879e3b77457) || var_41ae879e3b77457.size == 0) {
    thread[[level.onsquadeliminated]](var_9dc00de0bc176b3c, !var_500989f5b9957c2f);
  }

  level thread game_utility::fadetoblackforplayer(player, 0, 1);
  player setclientomnvar("ui_play_again_disabled", 1);
  player setclientomnvar("ui_br_squad_eliminated_active", 1);
  player setclientomnvar("ui_round_end_title", game["round_end"]["victory"]);
  player setclientomnvar("ui_round_end_reason", game["end_reason"]["objective_completed"]);

  if(getdvarint(@ "hash_c68e810840841e3a", 0)) {
    player thread function_e585df665b627129();
  }

  player.var_256023926003441e = 1;
  player notify(#"exfil_fully_completed");
  self notify(#"exfil_fully_completed");
  wait 5.5;
  level thread game_utility::fadetoblackforplayer(player, 1, 0.5);
  wait 0.5;
  level thread game_utility::fadetoblackforplayer(player, 0, 0.5);
}

function private function_ee9a0881801e609f() {
  var_ccc91d79bfa22c3a = activity_participation::function_e8eabd79cc49540e(self);

  foreach(instanceid, activityinfostruct in var_ccc91d79bfa22c3a) {
    activityinstance = level.activities.instances[instanceid];
    activity_participation::function_61aa2b2879f2c0a2(activityinstance, self, 1);
  }
}

function function_362b877b21b7310d(s_exfil, var_fbc25c50869eceb3 = #"none") {
  assert(isPlayer(self));
  player = self;
  player function_c5c0e1efe37f8b1b();
  function_d1f3eea4316ea439(player);
  player setplayerdata(level.var_6f9b00680ed002d8, "hasPlayedAvalonFreeroam", 1);
  waitframe();

  if(namespace_8847b452ba111ea8::isenabled()) {
    player namespace_8847b452ba111ea8::function_b1b5b47fe399f1e7(1);

    if(!player.inventoryfinalized) {
      player namespace_8847b452ba111ea8::function_8fd84f733b81e456();
    }
  } else {
    player function_58014c16460ffa28();
    player common_inventory::function_1202b827227d4ad2();
  }

  waitframe();
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"seasonalevents"][#"hash_8952a213e730d2de"];

  if(var_32dbca3143d9c4a5 && player[[var_32dbca3143d9c4a5]]()) {
    gamelogic_mp::function_a7f2ba55c82bfa95(player);
  }

  player ob::function_8ad966643eb205e0(1);
  player callback::callback(#"exfil_success");
  player callback::callback(#"ob_exfil_success", {
    #var_953978ef0f995f86: var_fbc25c50869eceb3, #exfil: s_exfil
  });
  ob::function_82226ec4c6925388(player, 1);
  gamelogic_mp::processlobbydataforclient(player);
  scoreboard::processcommonplayerdataforplayer(player);
  processlobbydata();

  if(isDefined(player.matchbonus)) {
    player setclientomnvar("ui_round_end_match_bonus", player.matchbonus, 1);
  }

  player setclientdvar(@ "ui_opensummary", 1);
  player utility::ent_flag_set("ob_exfil_finalized");
}

function function_e585df665b627129() {
  self endon(#"disconnect");
  wait 2;
  squads::leavesquad(self.team, self.sessionsquadid);
}

function function_85e942eb198bd238(s_exfil) {}

function function_48f3ce97b0a410c9(s_exfil) {}

function function_a663816910fe6c20(s_exfil) {}

function function_e7342b2976589225(var_9ac2a9920107bedc) {
  level endon(#"game_ended");
  var_9ac2a9920107bedc = getdvarint(@ "hash_3f1b45f1b20047ff", var_9ac2a9920107bedc ?? 120);
  end_time = gettime() + var_9ac2a9920107bedc * 1000;

  while(gettime() < end_time) {
    var_5419f30929711491 = 0;

    foreach(player in level.players) {
      if(player.var_5cd415442d3a3551 && !player.var_256023926003441e) {
        var_5419f30929711491 = 1;
        break;
      }
    }

    if(!var_5419f30929711491) {
      return;
    }

    wait 1;
  }
}

function processlobbydata() {
  if(getdvarint(@ "online_mp_clientmatchdata_enabled") != 0) {
    if(game_utility_mp::matchmakinggame() && !game_utility_mp::privatematch()) {
      setclientmatchdata("isPublicMatch", 1);
    } else {
      setclientmatchdata("isPublicMatch", 0);
    }

    sendclientmatchdata();
  }
}

function function_c5c0e1efe37f8b1b() {
  backpacksize = common_inventory::function_9cd65c8312048802();
  backpackweapon = common_inventory::function_7bf60ff8870e96b4();
  weaponslist = self getweaponslistprimaries();

  for(i = 0; i < backpacksize; i++) {
    lootid = common_inventory::inventory_getlootidatbackpackindex(i);
    params = spawnStruct();
    params.lootid = lootid;
    callback::callback("item_exfiled", params);
  }

  foreach(weapon in weaponslist) {
    variantid = weapon.variantid;

    if(!isDefined(weapon.variantid)) {
      variantid = 0;
    }

    rootname = weapon::getweaponrootname(weapon);
    ref = rootname;

    if(variantid) {
      ref = rootname + "_v" + variantid;
    }

    lootid = common_item::items_getlootidfromref(ref);

    if(lootid) {
      params = spawnStruct();
      params.weapon = weapon;
      params.lootid = lootid;
      callback::callback("weapon_exfiled", params);
    }
  }
}

function function_58014c16460ffa28() {
  if(!isDefined(level.var_27762746ddff35b6)) {
    function_95784bef27db072d();
  }

  backpacksize = common_inventory::function_9cd65c8312048802();
  backpackweapon = common_inventory::function_7bf60ff8870e96b4();

  if(isDefined(backpackweapon)) {
    itemname = item_weapon::function_3c60845f4139b91d(backpackweapon);

    if(isDefined(itemname)) {
      function_c1d0b38d58baa20d(common_item::function_b01955b20c77371d(itemname));
    }
  }

  weaponslist = self getweaponslistprimaries();

  foreach(weapon in weaponslist) {
    variantid = weapon.variantid;

    if(!isDefined(weapon.variantid)) {
      variantid = 0;
    }

    rootname = weapon::getweaponrootname(weapon);
    ref = rootname;

    if(variantid) {
      ref = rootname + "_v" + variantid;
    }

    lootid = common_item::items_getlootidfromref(ref);
    function_c1d0b38d58baa20d(lootid);
  }

  var_8fb8e1fb220cca48 = common_item::function_c4c43ebb7aa636dc("tactical");

  if(isDefined(var_8fb8e1fb220cca48) && var_8fb8e1fb220cca48.count > 0) {
    lootid = common_item::function_b01955b20c77371d(var_8fb8e1fb220cca48.name);
    function_c1d0b38d58baa20d(lootid);
  }

  var_8fb8e1fb220cca48 = common_item::function_c4c43ebb7aa636dc("lethal");

  if(isDefined(var_8fb8e1fb220cca48) && var_8fb8e1fb220cca48.count > 0) {
    lootid = common_item::function_b01955b20c77371d(var_8fb8e1fb220cca48.name);
    function_c1d0b38d58baa20d(lootid);
  }

  var_8fb8e1fb220cca48 = common_item::function_c4c43ebb7aa636dc("super");

  if(isDefined(var_8fb8e1fb220cca48) && var_8fb8e1fb220cca48.count > 0) {
    lootid = common_item::function_b01955b20c77371d(var_8fb8e1fb220cca48.name);
    function_c1d0b38d58baa20d(lootid);
  }

  var_8fb8e1fb220cca48 = common_item::function_c4c43ebb7aa636dc("killstreak");

  if(isDefined(var_8fb8e1fb220cca48) && var_8fb8e1fb220cca48.count > 0) {
    lootid = common_item::function_b01955b20c77371d(var_8fb8e1fb220cca48.name);
    function_c1d0b38d58baa20d(lootid);
  }
}

function function_95784bef27db072d() {
  acquisitionlist = getscriptbundle("acquisitionlist:acquisition_list_jup_ob");

  if(!isDefined(acquisitionlist)) {
    return;
  }

  level.var_27762746ddff35b6 = [];
  level.var_1a468d78faa2c0e4 = [];

  foreach(var_3cba3934af2dd55 in acquisitionlist.acquisitionlist) {
    if(!isDefined(var_3cba3934af2dd55.itembundle)) {
      continue;
    }

    var_4af3573de3b6e7cb = getscriptbundle(var_3cba3934af2dd55.itembundle);
    var_d77f881d0f65d850 = common_item::function_779887309ec71dfe(var_4af3573de3b6e7cb);

    if(!isDefined(var_d77f881d0f65d850)) {
      continue;
    }

    level.var_1a468d78faa2c0e4[var_d77f881d0f65d850] = var_4af3573de3b6e7cb;

    if(!isDefined(var_4af3573de3b6e7cb.var_a0dfcfe7a32af7b2)) {
      continue;
    }

    var_99f427e72bfc246d = getscriptbundle(var_4af3573de3b6e7cb.var_a0dfcfe7a32af7b2);
    var_fef6db33a1fe9322 = common_item::function_779887309ec71dfe(var_99f427e72bfc246d);

    if(!isDefined(var_fef6db33a1fe9322)) {
      continue;
    }

    level.var_27762746ddff35b6[var_fef6db33a1fe9322] = var_99f427e72bfc246d;
  }
}

function function_c1d0b38d58baa20d(lootid) {
  if(!isDefined(lootid) || lootid < 1) {
    return;
  }

  if(!isDefined(level.var_1a468d78faa2c0e4[lootid])) {
    return;
  }

  for(i = 0; i < 10; i++) {
    var_4554df64183a32a = self getplayerdata(level.outbreakdata, "squadMembers", "ownedAcquisitionSetup", i, "lootID");

    if(!isDefined(var_4554df64183a32a) || var_4554df64183a32a == 0) {
      self setplayerdata(level.outbreakdata, "squadMembers", "ownedAcquisitionSetup", i, "lootID", lootid);
      return;
    }
  }
}

function function_f335edf02e6fb9ee(var_8fb6571535ac1544) {
  activity = self;
}

function function_67cac34230978c9e() {
  if(!isDefined(level.var_27762746ddff35b6)) {
    function_95784bef27db072d();
  }

  var_3bd74208532ff4af = [];
  var_91335465cea304c0 = [];
  var_42cf513a77bb356 = [];

  for(backpackindex = 0; backpackindex < common_inventory::function_7d8024a0beed38ae(); backpackindex++) {
    lootid = common_inventory::inventory_getlootidatbackpackindex(backpackindex);
    var_3bd74208532ff4af[var_3bd74208532ff4af.size] = lootid;

    if(isDefined(lootid) && lootid != 0) {
      itembundle = common_item::function_b202b16941992cca(lootid);

      if(isDefined(itembundle) && itembundle.var_de7f3047419a5c39) {
        if(itembundle.subtype == "schematic") {
          var_42cf513a77bb356[var_42cf513a77bb356.size] = lootid;
          continue;
        }

        if(isDefined(level.var_27762746ddff35b6[lootid])) {
          var_91335465cea304c0[var_91335465cea304c0.size] = lootid;
        }
      }
    }
  }

  return [var_3bd74208532ff4af, var_91335465cea304c0, var_42cf513a77bb356];
}

function function_96b13be3ded29bab(var_80332670868723c3) {
  weapons = self getweaponslistall();

  foreach(weapon in weapons) {
    rootname = weapon::getweaponrootname(weapon);
    variantid = weapon.variantid;

    if(!isDefined(weapon.variantid)) {
      variantid = 0;
    }

    ref = rootname;

    if(variantid) {
      ref = rootname + "_v" + variantid;
    }

    lootid = common_item::items_getlootidfromref(ref);
    var_80332670868723c3[var_80332670868723c3.size] = lootid;
  }

  ref = equipment_mp::getcurrentequipment("primary");

  if(isDefined(ref)) {
    equipmentammo = equipment_mp::getequipmentslotammo("primary");
    lootid = loot::getlootidfromref(ref);
    var_80332670868723c3[var_80332670868723c3.size] = lootid;
  }

  ref = equipment_mp::getcurrentequipment("secondary");

  if(isDefined(ref)) {
    equipmentammo = equipment_mp::getequipmentslotammo("secondary");
    lootid = loot::getlootidfromref(ref);
    var_80332670868723c3[var_80332670868723c3.size] = lootid;
  }

  ref = killstreaks::getkillstreakinslot(1);

  if(isDefined(ref)) {
    lootid = loot::getlootidfromref(ref.streakname);
    var_80332670868723c3[var_80332670868723c3.size] = lootid;
  }

  if(self.hasplatepouch) {
    lootid = loot::getlootidfromref("armor_satchel");
    var_80332670868723c3[var_80332670868723c3.size] = lootid;
  }

  if(gasmask::hasgasmask(self)) {
    lootid = loot::getlootidfromref("gas_mask");
    var_80332670868723c3[var_80332670868723c3.size] = lootid;
  }

  itemname = self.equipment["health"];
  itemcount = equipment_mp::getequipmentslotammo("health");

  if(isDefined(itemname) && isDefined(itemcount) && itemcount > 0) {
    for(i = 0; i < itemcount; i++) {
      lootid = loot::getlootidfromref(level.armorref ?? "equip_armorplate");
      var_80332670868723c3[var_80332670868723c3.size] = lootid;
    }
  }

  if(self.platecarrierlevel > 1) {
    if(self.platecarrierlevel == 2) {
      lootid = loot::getlootidfromref("brloot_plate_carrier_2");
      var_80332670868723c3[var_80332670868723c3.size] = lootid;
    } else if(self.platecarrierlevel == 3) {
      lootid = loot::getlootidfromref("brloot_plate_carrier_3");
      var_80332670868723c3[var_80332670868723c3.size] = lootid;
    }
  }

  return var_80332670868723c3;
}

function function_e94f75fb46982689(player, var_953978ef0f995f86) {
  current_team = "unset";

  if(isDefined(player.sessionteam)) {
    current_team = player.sessionteam;
  }

  if(isDefined(player.team)) {
    current_team = player.team;
  }

  [var_3bd74208532ff4af, var_91335465cea304c0, var_42cf513a77bb356] = player function_67cac34230978c9e();
  var_8de44035c62f2f4f = region_difficulty_manager::function_e95a73996d4d3229(player.origin);
  var_80332670868723c3 = [];
  var_80332670868723c3 = player function_96b13be3ded29bab(var_80332670868723c3);
  data = spawnStruct();
  data.player = player;
  data.current_team = current_team;
  data.x = player.origin[0];
  data.y = player.origin[1];
  data.z = player.origin[2];
  data.xrot = player.angles[0];
  data.yrot = player.angles[1];
  data.zrot = player.angles[2];
  data.matchtimeelapsed = int(game_utility_mp::getsecondspassed());
  data.extractiontype = "0";
  data.var_8338cacd5176ae75 = player currency::get_currency_amount(#"essence");
  data.backpackitems = var_3bd74208532ff4af;
  data.var_5a0720e8de1bf2c7 = var_91335465cea304c0;
  data.var_c1633cfffad9086d = var_42cf513a77bb356;
  data.loadoutitems = var_80332670868723c3;
  data.difficulty = var_8de44035c62f2f4f;
  data.var_953978ef0f995f86 = var_953978ef0f995f86;
  telemetry_utils::function_af2d366f9522f76f("callback_ob_on_exfil", data);
}

function function_d1f3eea4316ea439(player) {
  var_aa39aa89e16428af = currency::function_87fbe1244fd5eddd();

  if(!(isDefined(var_aa39aa89e16428af) && isDefined(isDefined(var_aa39aa89e16428af.var_6c5745cb9a2e94)))) {
    player points::doscoreevent(#"dmz_extraction_bonus", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, {
      #var_ef32324b503188b8: 1
    });
    return;
  }

  var_322e5c49284238c1 = undefined;

  foreach(var_45b18c4db2fd169e in var_aa39aa89e16428af.var_6c5745cb9a2e94) {
    if(var_45b18c4db2fd169e.currency == % "currency:jup_ob_essence") {
      var_322e5c49284238c1 = var_45b18c4db2fd169e;
      break;
    }
  }

  assert(isDefined(var_322e5c49284238c1), "<dev string:xa2>");
  var_b94a99a956c4539a = 0;
  var_179c5ec24cf75338 = player armor::function_22290101992e4874();
  var_f75a49fb81d80fd = player currency::get_currency_amount(#"essence");
  backpackindex = 0;

  while(backpackindex < player common_inventory::function_9cd65c8312048802()) {
    lootid = player common_inventory::inventory_getlootidatbackpackindex(backpackindex);

    if(!isDefined(lootid) || lootid == 0) {} else {
      quantity = player common_inventory::inventory_getquantityatbackpackindex(backpackindex);

      if(!isDefined(quantity) || quantity == 0) {} else {
        bundle = common_item::function_b202b16941992cca(lootid);

        if(!(isDefined(bundle) && isDefined(bundle.ref))) {} else {
          var_f536224d4a72a0f = currency::function_9f81e184afb4d72b(bundle.ref);

          if(isDefined(var_f536224d4a72a0f) && isDefined(var_f536224d4a72a0f.value)) {
            var_f75a49fb81d80fd += quantity * var_f536224d4a72a0f.value;
          } else if(bundle.subtype == "schematic") {
            var_b94a99a956c4539a += 1;
          } else if(!bundle.var_de7f3047419a5c39) {
            var_179c5ec24cf75338 += bundle.var_2b0a27d4be7d298b ? 1 : quantity;
          }
        }
      }
    }

    backpackindex += 1;
  }

  var_17aab47292667d7c = 0;
  var_b4d25f19f3c4b0df = 0;
  var_b88a60109c9dae9d = 0;
  var_e30d90005029722c = 0;
  primaryweaponobj = player item_weapon::function_e7484276ad85f220(#"hash_95573b006ee1ee86");

  if(isDefined(primaryweaponobj)) {
    if(weapon::iswonderweapon(primaryweaponobj)) {
      var_e30d90005029722c += 1;
    } else {
      var_17aab47292667d7c += player item_weapon::function_fb81bd2fe070faa6(primaryweaponobj);
      var_b88a60109c9dae9d += player pack_a_punch::get_pap_level(primaryweaponobj);

      if(player ammo_mod::function_8f59fe6e051356ce(primaryweaponobj)) {
        var_b4d25f19f3c4b0df += 1;
      }
    }
  }

  secondaryweaponobj = player item_weapon::function_e7484276ad85f220(#"hash_95573c006ee1f039");

  if(isDefined(secondaryweaponobj)) {
    if(weapon::iswonderweapon(secondaryweaponobj)) {
      var_e30d90005029722c += 1;
    } else {
      var_17aab47292667d7c += player item_weapon::function_fb81bd2fe070faa6(secondaryweaponobj);
      var_b88a60109c9dae9d += player pack_a_punch::get_pap_level(secondaryweaponobj);

      if(player ammo_mod::function_8f59fe6e051356ce(secondaryweaponobj)) {
        var_b4d25f19f3c4b0df += 1;
      }
    }
  }

  var_2f493ccccbf55051 = player zombie_perks::function_dd0c371138c3ae0d();
  var_afadeb717b493b6b = var_2f493ccccbf55051.size;
  extractionxp = player rank::getscoreinfoxp(#"dmz_extraction_bonus") ?? 0;
  var_12766f90b31fcdbb = var_b94a99a956c4539a * (var_aa39aa89e16428af.schematicsxp ?? 0);
  var_3070e867622c2171 = var_179c5ec24cf75338 * (var_aa39aa89e16428af.var_a855d4ce6b914a32 ?? 0);
  rarityxp = var_17aab47292667d7c * (var_aa39aa89e16428af.rarityxp ?? 0);
  ammomodxp = var_b4d25f19f3c4b0df * (var_aa39aa89e16428af.ammomodxp ?? 0);
  packapunchxp = var_b88a60109c9dae9d * (var_aa39aa89e16428af.packapunchxp ?? 0);
  wonderweaponxp = var_e30d90005029722c * (var_aa39aa89e16428af.wonderweaponxp ?? 0);
  var_2fbc80e2133aa33c = var_afadeb717b493b6b * (var_aa39aa89e16428af.var_2fbc80e2133aa33c ?? 0);
  var_9387e26b512d4608 = var_f75a49fb81d80fd * (var_322e5c49284238c1.ratio ?? 0);

  if(isDefined(var_322e5c49284238c1.max) && var_322e5c49284238c1.max != 0) {
    var_9387e26b512d4608 = int(min(var_9387e26b512d4608, var_322e5c49284238c1.max));
  }

  player.var_f08336591b471edf = rarityxp + ammomodxp + packapunchxp;
  player points::doscoreevent(#"dmz_extraction_bonus", undefined, undefined, extractionxp + var_12766f90b31fcdbb + var_3070e867622c2171 + player.var_f08336591b471edf + wonderweaponxp + var_2fbc80e2133aa33c + var_9387e26b512d4608, undefined, undefined, undefined, undefined, undefined, undefined, {
    #var_ef32324b503188b8: 1
  });
  player.var_eb64e02eb122d6e2 = int(var_f75a49fb81d80fd * getdvarfloat(@ "hash_eb99be1539a07c71", 0.1));

  if(namespace_8847b452ba111ea8::isenabled()) {
    i = 0;

    while(i < 3) {
      player namespace_8847b452ba111ea8::function_414fe7abd6cb9cdc(5, i, player.var_eb64e02eb122d6e2);
      i += 1;
    }

    i = 0;

    while(i < 3) {
      player namespace_8847b452ba111ea8::function_414fe7abd6cb9cdc(6, i, player.var_eb64e02eb122d6e2);
      i += 1;
    }

    if(getdvarint(@ "hash_b0b8d806784726d0", 1)) {
      i = 0;

      while(i < 25) {
        player namespace_8847b452ba111ea8::function_414fe7abd6cb9cdc(11, i, player.var_eb64e02eb122d6e2);
        i += 1;
      }
    }
  }
}

function function_e2a674af714aea99(var_6e37a3a6235aa608) {
  if((var_6e37a3a6235aa608 ?? 0) > 0) {
    return true;
  }

  if(getdvarint(@ "ob_map_transition_playlist", 0)) {
    return true;
  }

  return false;
}

function function_7ba10c84dd40a242(players, playlistid, var_205c545a5e2d10b3, var_9d7aad92ea8a6b71, objective = 0, playagain = 0) {
  if(function_e2a674af714aea99(playlistid)) {
    if(!isDefined(var_9d7aad92ea8a6b71)) {
      var_9d7aad92ea8a6b71 = getDvar(@ "hash_ca08f59b64628422", "");
    }

    if(var_9d7aad92ea8a6b71 == "") {
      var_9d7aad92ea8a6b71 = undefined;
    }

    map_to_map_cinematic(players, var_9d7aad92ea8a6b71);

    foreach(player in players) {
      if(!isDefined(player)) {
        continue;
      }

      player callback::callback(#"hash_8f04f402f9d538d4");
      player.var_4b1f798ecbed7345 = !playagain;
      player.var_773876ee6a382571 = spawnStruct();

      if(namespace_8847b452ba111ea8::isenabled() && !playagain) {
        player namespace_8847b452ba111ea8::function_b1b5b47fe399f1e7(1);

        if(!player.inventoryfinalized) {
          player namespace_8847b452ba111ea8::function_8fd84f733b81e456();
        }
      }

      ob::function_82226ec4c6925388(player, 1);
      logstring("quest exfil MapToMapMatchmaking called for player " + player.name + " entnum " + player getentitynumber() + " playlistID: " + playlistid);
      player setplayerdata(level.var_6f9b00680ed002d8, "activeAvalonObjectiveIndex", objective);
    }

    function_ad739d35f90477ab(players, playlistid, undefined, var_205c545a5e2d10b3, objective);
  }
}

function private map_to_map_cinematic(players, var_9d7aad92ea8a6b71) {
  if(!isDefined(var_9d7aad92ea8a6b71)) {
    return;
  }

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    player val::set("map_to_map_cinematic", "world_fade", 1);
    player val::set("map_to_map_cinematic", "show_hud", 0);
    player thread hud_util::fade_out(0, level.var_8899b54bb25b4c92 ?? "black");
    var_f9950c2c42c0c44c = var_9d7aad92ea8a6b71;
    var_e9a9b46c611d832 = 1107296256;

    if(!level.var_d2cd3259bd5f8dcf && level.gamemodebundle.var_f5ac7b0c2eec9eb3 && getdvarint(@ "hash_fad480b7b3734a97", 1)) {
      var_f9950c2c42c0c44c = level.gamemodebundle.var_f5ac7b0c2eec9eb3;
      var_e9a9b46c611d832 |= 2;
    }

    player playcinematicforplayer(var_f9950c2c42c0c44c, 1, 0, var_e9a9b46c611d832);
  }

  waitframe();
}

function function_391b310b880fab80(player) {
  if(player.var_4b1f798ecbed7345) {
    return true;
  }

  if(getdvarint(@ "hash_f68809e89102fb57", 0)) {
    return true;
  }

  return false;
}