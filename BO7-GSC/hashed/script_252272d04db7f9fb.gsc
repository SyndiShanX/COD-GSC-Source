/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_252272d04db7f9fb.gsc
**********************************************/

#using script_1f995c07c7e9620d;
#using script_26ccbfe3954cacf4;
#using script_45f92bdf8beeb527;
#using script_4a0d1f5f6be0f8c7;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\objective_marker_bundle_helper_mp.gsc;
#using script_5b557d6d63a5762a;
#using script_69528c03da3f4e0f;
#using script_71b5fd8d3826feb1;
#using scripts\mp\gametypes\br_gametype_bongo.gsc;
#using script_cf99b3cf14a336f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\anim;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_spawn;
#using scripts\mp\bots\bots_gametype_br_super;
#using scripts\mp\flags;
#using scripts\mp\gametypes\br;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\gametypes\br_gametype_resurgence;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_spawnrespawn;
#using scripts\mp\gametypes\br_spectate;
#using scripts\mp\gametypes\br_utility;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_redeploy_token;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\playerlogic;
#using scripts\mp\utility\game;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\teams;

#namespace namespace_19aea6b9c17c4d39;

function main() {
  utility::registersharedfunc(#"bongo", #"hash_78743c4ea292242b", &init);
  utility::registersharedfunc(#"bongo", #"hash_e438fed9d0ae7675", &function_4638b3d408603e5b);
  namespace_1c49f08b7377d36f::main();
}

function private init() {
  level.brgametype.issolos = game_utility::function_f24780eadd3fb772() == 1;

  if(!isDefined(level.brgametype.var_8fd6d40106436cee)) {
    level.brgametype.var_8fd6d40106436cee = game_utility_mp::function_4b7180ed8c2e9742("gametypebundle_hop");
  }

  level.var_c4bd1afa9e7b69cd = level.brgametype.var_8fd6d40106436cee.var_c4bd1afa9e7b69cd ?? 0;

  if(!level.var_df4cec3ca8079332) {
    level.var_df4cec3ca8079332 = [];
  }

  level.var_df4cec3ca8079332[level.brgametype.var_8fd6d40106436cee.cop_vehicle] = hashcat(%"vehiclebundle:", level.brgametype.var_8fd6d40106436cee.var_7628b486a50709a);
  level.var_df4cec3ca8079332[level.brgametype.var_8fd6d40106436cee.robber_vehicle] = hashcat(%"vehiclebundle:", level.brgametype.var_8fd6d40106436cee.var_7e8fd07d816b1ae8);
  level.var_df4cec3ca8079332["veh_sat_atv_wz"] = % "hash_cbf43e43d9cd40f";
  level.var_df4cec3ca8079332["veh_sat_civ_lnd_dirt_bike_wz"] = % "hash_20eff49adffb0ed2";
  level.var_df4cec3ca8079332["veh_sat_mil_light_heli_wz"] = % "hash_6fa038e9a9e269bd";
  level.var_df4cec3ca8079332["veh_sat_medium_truck_wz_hp"] = % "hash_264ecce44bf826f8";
  level.var_df4cec3ca8079332["veh_sat_utv_wz_hp"] = % "hash_546db1583dbeae87";
  level.var_df4cec3ca8079332["veh_sat_atv_wz_hp"] = % "hash_cbf43e43d9cd40f";
  level.var_df4cec3ca8079332["veh_sat_civ_lnd_dirt_bike_wz_hp"] = % "hash_20eff49adffb0ed2";
  level.var_df4cec3ca8079332["veh_sat_mil_light_heli_wz_hp"] = % "hash_6fa038e9a9e269bd";
  level.var_df4cec3ca8079332["veh_sat_mil_amphibious_wz"] = % "hash_cbf43e43d9cd40f";
  level.var_df4cec3ca8079332["veh_sat_mil_lnd_cargo_truck_wz"] = % "hash_20eff49adffb0ed2";
  setDvar(@ "hash_c826281b89a28526", 0);
  level.br_totalvehiclesmax = getdvarint(@ "hash_a789bb87e90ceddb", 148);
  utility::registersharedfunc(#"gametype", #"playerkilledspawn", &playerkilledspawn);
  utility::registersharedfunc(#"gametype", #"mayconsiderplayerdead", &function_e3991984ce4b6492);
  utility::registersharedfunc(#"gametype", #"markplayeraseliminatedonkilled", &function_68f3ad0fe3d6c811);
  level callback::add(#"on_squad_eliminated", &onteameliminated);
  utility::registersharedfunc(#"gametype", #"hash_e1a48c13a7e1e696", &onstartgametype);
  utility::registersharedfunc(#"hash_ad01fbce0f57133e", #"hash_7c60971242b15aa4", &function_be0fdcaee832bb62);
  utility::registersharedfunc(#"hash_ad01fbce0f57133e", #"hash_cc0191b67a6cf165", &function_cc7feecb1c38842f);
  utility::registersharedfunc(#"gametype", #"circletimer", &circletimer);
  utility::registersharedfunc(#"gametype", #"triggerrespawnoverlay", &triggerrespawnoverlay);
  utility::registersharedfunc(#"gametype", #"getbestspectatecandidate", &getbestspectatecandidate);
  namespace_613b018c29d57937::init();
  level thread namespace_d1e925d07109ee96::init();
  level thread namespace_4a529cbf42ea49f3::init();
  level callback::add(#"br_player_respawn", &onplayerrespawn);
  level callback::add("lootcache_looted", &function_5dab87b36071db7d);
  level.var_c1e88774b14bd70d = [];
  level.var_81350fe8269259c3 = [];
  level.var_be7dc7b1a3809a1f = 0;
  level.var_6d454742ba233c0b = 1;
  level.var_142284b8acb971a6 = 1;
  level.var_3849192d8ea84f19 = 5;
  level.var_e59843fd7ff816d1 = "wz_sat_br_spawn_list_bongo_hop_safecrack";
  setomnvar("ui_br_resurgence_respawn_enabled", 1);
}

function private onstartgametype() {
  level callback::callback("register_activity_variant_definitions");
  activity_common::function_2dd4f07fa5c3e911("PlayerAbandon", &namespace_ca8fd3ab54564038::function_48061001a97cc2f8);
  activity_common::function_2dd4f07fa5c3e911("ActivitySuccess", &namespace_ca8fd3ab54564038::function_ad2ea3c3e115a045);
  activity_common::function_2dd4f07fa5c3e911("ActivityFailure", &namespace_ca8fd3ab54564038::function_e29020afdbb7965f);
  activity_common::function_2dd4f07fa5c3e911("ActivityBegin", &namespace_ca8fd3ab54564038::function_f72dd7a28ebcbf83);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &namespace_ca8fd3ab54564038::function_4b55ce0113456ec6);
  common_item::function_13398f0f1186a3f8("br_loot_cache_bongo_hop_legendary", &function_ad651c9cff8165a4);
  function_6bf21f2e19a101a4();
  thread function_a7afc3cf8542a4ac();
  thread function_f728c865d546a045();
  thread function_4c6cd4783450e543();
  thread function_f080e4cf163b830();

  level thread function_fdb030c0eeba0cb3();
}

function private function_a7afc3cf8542a4ac() {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("prematch_fade_done");

  foreach(player in level.players) {
    if(isalive(player)) {
      player namespace_22d2a598fec57beb::function_32b1665a06561d9f();
      player setclientomnvar("ui_br_resurgence_respawn_type", level.brgametype.issolos);
      player.respawndelay = 0;
    }
  }
}

function private function_4c6cd4783450e543() {
  flags::function_2f3408423ccc9b2e("prematch_done");

  foreach(player in level.players) {
    player playsoundtoplayer(#"hash_acde51c9ce5339c9", player);
  }

  flags::function_2f3408423ccc9b2e("br_ready_to_jump");

  foreach(player in level.players) {
    player playsoundtoplayer(#"hash_67f4d96f93b29b25", player);
  }
}

function private function_fdb030c0eeba0cb3() {
  level endon(#"game_ended");

  for(;;) {
    wait 0.5;
    var_564cfa1b0c7c9188 = getdvarint(@ "hash_d1b23d4cb7270cfd", 0);

    if(var_564cfa1b0c7c9188 == 1) {
      setDvar(@ "hash_d1b23d4cb7270cfd", 0);
      setomnvar("<dev string:x24>", 1);
      setomnvar("<dev string:x45>", int(gettime() + 90000) - 1);
      br_public::brleaderdialog("<dev string:x64>", undefined, undefined, undefined, undefined, undefined);

      foreach(player in level.players) {
        if(isDefined(player)) {
          player thread hud_message::showsplash("<dev string:x76>");
        }
      }

      continue;
    }

    if(var_564cfa1b0c7c9188 == 2) {
      setDvar(@ "hash_d1b23d4cb7270cfd", 0);
      setomnvar("<dev string:x45>", 0);

      foreach(player in level.players) {
        if(isDefined(player)) {
          player thread hud_message::showsplash("<dev string:xa6>");
        }
      }
    }
  }
}

function private function_f728c865d546a045() {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("br_circle_init");
  var_11d7be6b49a57b52 = level.var_528d678aa54b1f26;

  if(!isDefined(var_11d7be6b49a57b52) || var_11d7be6b49a57b52 <= 0) {
    return;
  }

  if(var_11d7be6b49a57b52 > level.br_level.br_circleclosetimes.size) {
    var_11d7be6b49a57b52 = level.br_level.br_circleclosetimes.size;
  }

  totaltime = 0;

  for(i = 0; i < var_11d7be6b49a57b52; i++) {
    totaltime += level.br_level.br_circleclosetimes[i] + level.br_level.br_circledelaytimes[i];
  }

  totaltimems = int(totaltime * 1000);
  starttimems = gettime();
  var_95ad0500abb003ce = starttimems + totaltimems;
  setomnvar("ui_resurgence_respawn_end_time", var_95ad0500abb003ce);

  for(remainingtimems = totaltimems; remainingtimems > 90000; remainingtimems = totaltimems - elapsedtimems) {
    wait(remainingtimems - 90000) / 1000;
    elapsedtimems = gettime() - starttimems;
  }

  setomnvar("ui_resurgence_respawn_end_time", int(gettime() + remainingtimems) - 1);
  br_public::brleaderdialog("resurgence_ending", undefined, undefined, undefined, undefined, undefined);

  foreach(player in level.players) {
    if(isDefined(player)) {
      player thread hud_message::showsplash("br_resurgence_reinforcement_closing_improvement");
    }
  }

  while(level.brgametype.respawnenable) {
    wait 0.5;
  }

  setomnvar("ui_resurgence_respawn_end_time", 0);

  foreach(player in level.players) {
    if(isDefined(player)) {
      player thread hud_message::showsplash("br_resurgence_reinforcement_closed_improvement");
    }
  }
}

function private onplayerrespawn(params) {
  player = params.player;

  if(!isDefined(player) || !isalive(player)) {
    return;
  }

  circleindex = 0;

  if(isDefined(level.br_circle) && isDefined(level.br_circle.circleindex) && level.br_circle.circleindex >= 0) {
    circleindex = level.br_circle.circleindex;
  }

  circlenum = circleindex + 1;
  armorlevel = 1;
  armorref = "wz_consumable_armor_upgrade_level_" + armorlevel;
  armorbundlename = common_item_database::function_a4f0a21951180013(armorref);

  if(isDefined(armorbundlename)) {
    var_b58ff6dadc67c9c2 = common_item::function_90c3e0c1fd55d6b6(armorbundlename);

    if(isDefined(var_b58ff6dadc67c9c2)) {
      armoritem = common_item::function_77600f92048df72d(var_b58ff6dadc67c9c2);

      if(isDefined(armoritem)) {
        player common_item::function_bbba261e6fdc7e52("armor_upgrade");
        player common_item::function_96119bed8ab4c5d9(armoritem, 1);
      }
    }
  }

  var_3db5ac2883efd88e = int(min(circlenum, 2));
  var_5c426cc3a7802efc = common_item_database::function_a4f0a21951180013("wz_consumable_aether_upgrade");

  if(isDefined(var_5c426cc3a7802efc)) {
    var_f32a60d91704ce68 = common_item::function_90c3e0c1fd55d6b6(var_5c426cc3a7802efc);

    if(isDefined(var_f32a60d91704ce68)) {
      for(i = 0; i < var_3db5ac2883efd88e; i++) {
        var_e63edd7a776b8230 = common_item::function_77600f92048df72d(var_f32a60d91704ce68);

        if(isDefined(var_e63edd7a776b8230)) {
          player namespace_59f541aa58338894::function_8e3f598397e9125a(var_f32a60d91704ce68, var_e63edd7a776b8230, 1, undefined);
          waitframe();
        }
      }
    }
  }

  if(circleindex >= 2) {
    var_c513a7abba488d29 = 3;
    secondaryoffhand = player getcurrentoffhand("secondaryoffhand");

    if(isDefined(secondaryoffhand) && secondaryoffhand != level.weaponnone) {
      player setweaponammoclip(secondaryoffhand, var_c513a7abba488d29);
    }
  }

  player namespace_22d2a598fec57beb::function_32b1665a06561d9f();
}

function private function_be0fdcaee832bb62(player, activity) {
  if(self) {
    self setscriptablepartstate(#"icon", #"hash_24f41d533362856d");
    thread function_906fcf68ed3cf8fc();
  }

  if(player) {
    player setclientomnvar("ui_veh_occupant_faction", 0);
    player namespace_22d2a598fec57beb::function_32b1665a06561d9f();
  }
}

function private function_906fcf68ed3cf8fc() {
  level endon(#"game_ended");

  if(getdvarint(@ "hash_c7d45c9bf172373d", 1) == 1) {
    wait getdvarfloat(@ "hash_ae241240433af868", 2);

    foreach(var_b8cc867f77d0e198 in level.players) {
      if(isalive(var_b8cc867f77d0e198) && var_b8cc867f77d0e198.team != self.capturingteam && utility::function_92fc197c20834b39(var_b8cc867f77d0e198, self.origin, getdvarfloat(@ "hash_c981e985d7474007", 10000))) {
        var_b8cc867f77d0e198 hud_message::showsplash("br_bongo_safecrack_inprogress");
        var_b8cc867f77d0e198 playsoundtoplayer(#"hash_f80ef89fca75afc8", var_b8cc867f77d0e198);
      }
    }
  }
}

function private function_cc7feecb1c38842f(team, activity) {
  if(self) {
    self setscriptablepartstate(#"icon", #"hidden");
  }
}

function private function_e3991984ce4b6492(player) {
  if(!flags::gameflag("prematch_fade_done")) {
    return 1;
  }

  var_7237854e3be197ca = manager::SurvivalCurveMayConsiderBotDead(player);

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(level.brgametype.issolos) {
    if(level.brgametype.respawnenable || player.var_322ec515f9672dab) {
      if(!isDefined(player.respawndelay)) {
        player.respawndelay = 0;
      }

      if(player.respawndelay <= 0) {
        player.respawngranted = 1;
        return 0;
      }
    }

    player hiderespawntimer();
    return 1;
  }

  if(level.brgametype.respawnenable || player.var_322ec515f9672dab) {
    player thread function_9e4fab22b1ee4f84();
  }

  return 1;
}

function private function_9e4fab22b1ee4f84() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"squad_wiped");

  if(!level.brgametype.issolos) {
    thread function_d03013b9d7651524();
  }

  respawndelay = getdvarint(@ "hash_5f556f5f371aaa46", 30);

  if(respawndelay <= 0) {
    respawndelay = 1;
  }

  showrespawntimer(respawndelay);

  while(respawndelay > 0) {
    if(!level.brgametype.respawnenable) {
      break;
    }

    br_public::updatebrscoreboardstat("respawnInSeconds", respawndelay);
    br_gametype_resurgence::function_6f6222b4837d3c31(respawndelay);
    wait 1;
    respawndelay--;
  }

  hiderespawntimer();
  br_public::updatebrscoreboardstat("respawnInSeconds", 0);

  if(!isalive(self)) {
    self notify(#"hash_d0f2eb189feee4b8");
    thread function_69a6f0ec858af897();
    self.var_1be091ba55db848e = "hop_respawn";
    respawnstruct = function_7f652a83b203c54c();
    br_spawnrespawn::br_doingrespawn(undefined, respawnstruct);
  }
}

function private function_7f652a83b203c54c() {
  rs = br_spawnrespawn::function_1ecfc7c6647ddf97(undefined, undefined, undefined);
  rs br_spawnrespawn::function_ffd4cf4c20eae881(&function_b00b433451373690);
  rs br_spawnrespawn::function_ecc6ed28c3fae86b(undefined, 4);
  rs br_spawnrespawn::function_b9b32e1004a183cb(&function_57719f2019a58d34, 4);
  return rs;
}

function private function_b00b433451373690(optparams) {
  if(!level.brgametype.issolos) {
    if(self.respawningfromtoken) {
      return false;
    }

    self.respawningfromtoken = 1;
    playerlogic::addtoalivecount("hop_respawn", 1);
    namespace_2afd1329f38a0c5e::function_190ce3e2e0f50a8a();
    br_utility::unmarkplayeraseliminated(self);
  }

  return true;
}

function private function_57719f2019a58d34(optparams) {
  if(!level.brgametype.issolos) {
    namespace_2afd1329f38a0c5e::function_16ab0a48337237ef();
    return;
  }

  thread function_68488950b474b4c9();
}

function private function_68488950b474b4c9() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"death_or_disconnect");
  respawndelay = getdvarint(@ "hash_5f556f5f371aaa46", 30);
  self.respawndelay = respawndelay;
  showrespawntimer(respawndelay);

  while(self.respawndelay > 0) {
    br_gametype_resurgence::function_6f6222b4837d3c31(self.respawndelay);
    wait 1;
    self.respawndelay--;
  }

  hiderespawntimer();
  thread hud_message::showsplash("br_resurgence_respawn_active_improvement");
}

function private function_db3158bb9dfb1c69(deathdata, finaldeath) {
  player = deathdata.victim;

  if(player.respawngranted) {
    player.respawngranted = undefined;
    player notify(#"hash_d0f2eb189feee4b8");
    player thread function_69a6f0ec858af897();
    player.var_1be091ba55db848e = "hop_respawn";
    player.alreadyaddedtoalivecount = 1;
    respawnstruct = function_7f652a83b203c54c();
    player thread br_spawnrespawn::br_doingrespawn(undefined, respawnstruct);
    return;
  }

  player.respawngranted = undefined;

  if(player && !player.disconnecting) {
    player thread br_spectate::spawnspectator(deathdata, finaldeath);
  }
}

function private function_d03013b9d7651524() {
  self notify("2d91677fe3f08e56");
  self endon("2d91677fe3f08e56");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_d0f2eb189feee4b8");

  while(true) {
    if(function_13af61f48b1accb5(self)) {
      hiderespawntimer();
      br_public::updatebrscoreboardstat("respawnInSeconds", 0);
      self notify(#"squad_wiped");
      return;
    }

    waitframe();
  }
}

function private function_13af61f48b1accb5(player) {
  var_1258ac31d654c37f = teams::getteamdata(player.team, "aliveCount");
  var_c6bff23824195f2c = br::function_e45241986b39c3a8(player.team);
  return var_1258ac31d654c37f + var_c6bff23824195f2c == 0;
}

function private function_68f3ad0fe3d6c811() {
  namespace_943a9317064e5565::onmarkplayeraseliminated_shared(self);

  if(isbot(self) && self.respawningfromtoken) {
    return false;
  }

  if(!level.brgametype.issolos) {
    return true;
  }

  hasforcerespawn = istrue(self.var_322ec515f9672dab);
  self.var_322ec515f9672dab = undefined;
  var_1fd2519c36453ab4 = self.respawndelay > 0;
  return flags::gameflag("prematch_fade_done") && (var_1fd2519c36453ab4 || !level.brgametype.respawnenable && !hasforcerespawn);
}

function private playerkilledspawn(deathdata, finaldeath) {
  if(!level.br_prematchstarted) {
    return false;
  }

  if(level.brgametype.issolos) {
    function_db3158bb9dfb1c69(deathdata, finaldeath);
  } else {
    attacker = deathdata.attacker;
    var_4ea7c3cc2d40e475 = undefined;

    if(isPlayer(attacker) && attacker != deathdata.victim) {
      var_4ea7c3cc2d40e475 = {
        #attacker: attacker
      };
    }

    if(!function_13af61f48b1accb5(deathdata.victim)) {
      if(deathdata.victim && !deathdata.victim.disconnecting) {
        deathdata.victim thread br_spectate::spawnspectator(var_4ea7c3cc2d40e475);
      }
    } else {
      players = teams::getteamdata(self.team, "players");

      foreach(player in players) {
        if(player && !player.disconnecting) {
          spectatedplayer = player getspectatingplayer();

          if(!spectatedplayer || player == self || spectatedplayer == self) {
            player thread br_spectate::spawnspectator(var_4ea7c3cc2d40e475);
          }
        }
      }
    }
  }

  return true;
}

function private function_4638b3d408603e5b() {
  utility::registersharedfunc(#"player", #"isplayerwaitingresurgencerespawn", &function_8e84514aa850eb7e);
}

function private function_8e84514aa850eb7e() {
  if(level.brgametype.issolos) {
    return false;
  }

  return !isalive(self) && level.brgametype.respawnenable && self.respawndelay > 0;
}

function private onteameliminated(obj) {
  if(!obj || !obj.team) {
    return;
  }

  playersonteam = teams::getteamdata(obj.team, "players");

  foreach(member in playersonteam) {
    if(member && isbot(member)) {
      member thread bots_gametype_br_super::function_7fb069819a6ed860();
    }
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

function private function_5dab87b36071db7d(params) {
  cache = params.cacheinstance;

  if(cache && cache.type == "br_loot_cache_bongo_hop_legendary") {
    level.var_c1e88774b14bd70d = arraycombineunique(level.var_c1e88774b14bd70d, [cache]);

    if(isDefined(cache.marker)) {
      cache.marker.var_8df89ed250ace0df = 1;
    }
  }
}

function private function_6bf21f2e19a101a4() {
  caches = getentitylessscriptablearray(undefined, undefined, undefined, undefined, "body");
  bundlexhash = hashcat(%"hash_334a4b8da1c7fd3f", "wz_loot_cache_legendary_marker");

  foreach(cache in caches) {
    if(cache.type != "br_loot_cache_bongo_hop_legendary") {
      continue;
    }

    function_a2ec86d8ebdb5741(cache, bundlexhash);
  }
}

function private function_a2ec86d8ebdb5741(cache, bundlexhash) {
  obj_id = objective_marker_bundle_helper_mp::mp_createobjectivemarkerfrombundlexhash(bundlexhash, 1);

  if(!isDefined(obj_id) || obj_id == -1) {
    return;
  }

  objidpoolmanager::update_objective_state(obj_id, "active");
  objidpoolmanager::update_objective_position(obj_id, cache.origin);
  objidpoolmanager::objective_playermask_hidefromall(obj_id);
  marker = spawnStruct();
  marker.obj_id = obj_id;
  marker.cache = cache;
  marker.origin = cache.origin;
  cache.marker = marker;
  level.var_81350fe8269259c3[level.var_81350fe8269259c3.size] = marker;
}

function private function_ad651c9cff8165a4(params) {
  cache = params.item;

  if(!isDefined(cache)) {
    return;
  }

  bundlexhash = hashcat(%"hash_334a4b8da1c7fd3f", "wz_loot_cache_legendary_marker");
  function_a2ec86d8ebdb5741(cache, bundlexhash);
}

function private circletimer(circleindex) {
  namespace_1c49f08b7377d36f::circletimer(circleindex);
  level thread function_522b8ab836e5c726();
  level thread function_2a27225447fe7b3b();
}

function private function_522b8ab836e5c726() {
  self notify("607fa8a726d5c9d0");
  self endon("607fa8a726d5c9d0");
  level endon(#"game_ended");

  foreach(cache in level.var_c1e88774b14bd70d) {
    if(cache) {
      if(isDefined(cache.marker)) {
        cache.marker.var_8df89ed250ace0df = 0;
      }

      cache thread function_e05dbd25daca8098();
      wait 0.1;
    }
  }

  level.var_c1e88774b14bd70d = [];
}

function private triggerrespawnoverlay() {
  wait 0.5;
  return true;
}

function private function_e05dbd25daca8098() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"closed");
  self.var_fac9f8e0a78bc01c = 1;
  wait 1;

  if(!self) {
    return;
  }

  self setscriptablepartstate("body", "fully_open_unusable_fx2");
  wait 1;

  if(!self) {
    return;
  }

  self setscriptablepartstate("body", "fully_open_unusable_fx3");
  wait 1;

  if(!self) {
    return;
  }

  self.contents = undefined;
  var_f67995529827f79 = common_cache::function_73fc13f2febd3a2(self.type);

  if(isDefined(var_f67995529827f79.spawnlist) && isDefined(var_f67995529827f79.spawncount)) {
    common_cache::function_a136b84fc5c0dfab(self, var_f67995529827f79.spawnlist, var_f67995529827f79.spawncount, 1);
  }

  self.var_fac9f8e0a78bc01c = 0;
  self setscriptablepartstate("body", "closing");
  self notify(#"closed");
}

function private getbestspectatecandidate(victim, attacker) {
  playertospectate = undefined;
  var_9af526209faf87b7 = br_spectate::function_eb549f5bc7846054(1);
  var_4684bb6938a2a4dc = br_spectate::function_f60269abe1b22d3c();

  if(victim.nextplayertospectate && br_spectate::isvalidspectatetarget(victim.nextplayertospectate, var_4684bb6938a2a4dc)) {
    playertospectate = victim.nextplayertospectate;
    victim.nextplayertospectate = undefined;
  }

  if(!br_spectate::isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc)) {
    playertospectate = victim br_spawnrespawn::playergetbestrespawnteammate(undefined, undefined, 1, var_9af526209faf87b7);
  }

  if(!br_spectate::isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc) && victim.team) {
    friendlies = teams::getfriendlyplayers(victim.team);
    friendlies = arrayremove(friendlies, victim);
    playertospectate = br_spectate::function_6b01b638404dd110(victim, friendlies, 0);
  }

  if(!br_spectate::isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc) && isPlayer(attacker)) {
    attackerteam = attacker.team;
    victimteam = victim.team;

    if(!(isDefined(attackerteam) && isDefined(victimteam)) || attackerteam != victimteam) {
      if(isalive(attacker) && !attacker.gulag && !attacker.inlaststand && (!isbot(attacker) || !var_9af526209faf87b7)) {
        playertospectate = attacker;
      } else if(attackerteam) {
        teammates = teams::getfriendlyplayers(attackerteam);
        playertospectate = br_spectate::function_6b01b638404dd110(victim, teammates);
      }
    }
  }

  if(!br_spectate::isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc) && isPlayer(attacker) && attacker != victim) {
    playertospectate = br_spectate::getnextspectatecandidatefromchain(attacker);
  }

  if(!br_spectate::isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc)) {
    playertospectate = br_spectate::function_6b01b638404dd110(victim, level.players);
  }

  if(!br_spectate::isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc)) {
    playertospectate = br_spectate::function_308b65a4f0831abb(victim);
  }

  if(br_spectate::isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc)) {
    return playertospectate;
  }
}

function private function_2a27225447fe7b3b() {
  level endon(#"game_ended");

  foreach(player in level.players) {
    if(player) {
      player.var_9bccaca3ba7eeef3 = 0;
    }
  }
}

function private function_f080e4cf163b830() {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  var_619ba6a74b81266e = [];

  while(level.brgametype.var_8fd6d40106436cee.var_bf6dbd4a2b38526d ?? 1) {
    circleindex = level.br_circle.circleindex ?? 0;

    if(circleindex > (level.brgametype.var_8fd6d40106436cee.var_1c2b80c03d09778b ?? getdvarint(@ "hash_3800b1dd17e32a91", 2))) {
      circleorigin = level.br_level.br_circlecenters[circleindex];
      circleradius = level.br_level.br_circleradii[circleindex];
      var_735d51011eaaa154 = function_5ed30b6cd33d240();

      if(vehicle_spawn::can_spawn_vehicle(var_735d51011eaaa154) && (var_619ba6a74b81266e[circleindex] ?? 0) < (level.brgametype.var_8fd6d40106436cee.var_68bb3a526d2afd9b ?? getdvarint(@ "hash_b17f38e8ecbd29c8", 5))) {
        var_726dba9213c2edd2 = br_circle::getrandompointincircle(circleorigin, circleradius);
        var_4559c412e4cd2fb1 = var_726dba9213c2edd2;
        var_726dba9213c2edd2 += (0, 0, 2500);
        spawn_data = spawnStruct();
        spawn_data.origin = var_726dba9213c2edd2;
        chute = spawn("script_model", spawn_data.origin);
        chute setModel("veh_t10_mil_air_parachute_carepackage_mp");
        var_c48212a6de68c2d3 = vehicle::spawn(var_735d51011eaaa154, spawn_data);
        chute thread function_8d9185b74a37dcf8(var_c48212a6de68c2d3, 2);
        var_bbdd8f5feb7305da = animation::function_cd8b99431e720772("care_package_chute", "care_package_drop");
        chute utility::self_func("scriptModelPlayAnim", level.scr_anim["care_package_chute"]["care_package_drop"], undefined, 7, var_bbdd8f5feb7305da);
        var_c48212a6de68c2d3 thread function_f2dadc090548ef87(var_4559c412e4cd2fb1, 3);
        var_c48212a6de68c2d3 waittill(#"hash_bcaad0168e8569ad");
        var_4e92051de0fe1e1 = chute.origin + (0, 0, 5000);
        chute function_f2dadc090548ef87(var_4e92051de0fe1e1, 4);
        chute delete();
      }

      var_619ba6a74b81266e[circleindex] = (var_619ba6a74b81266e[circleindex] ?? 0) + 1;
    }

    waitframe();
  }
}

function private function_5ed30b6cd33d240() {
  vehicles = [%"hash_546db1583dbeae87", %"hash_264ecce44bf826f8", %"hash_cbf43e43d9cd40f", %"hash_20eff49adffb0ed2"];
  return vehicles[randomint(vehicles.size)];
}

function private function_8d9185b74a37dcf8(vehicle, var_6d3efbfd9786e393) {
  self linkTo(vehicle, "tag_origin", (0, 0, 0), (0, 0, 0));
  utility::waittill_notify_or_timeout("death", var_6d3efbfd9786e393);

  if(self) {
    self unlink();
  }

  vehicle notify(#"hash_bcaad0168e8569ad");
}

function private function_f2dadc090548ef87(var_f1202df822675b7c, var_6a802d00fef30e24) {
  self endon(#"death");

  if(!isDefined(var_6a802d00fef30e24)) {
    self.origin = var_f1202df822675b7c;
    return;
  }

  var_75fbb8c94bed04ed = 0;
  var_ca9fe654e96763bb = 0;
  origin_position = self.origin;

  while(var_ca9fe654e96763bb < 1) {
    var_ca9fe654e96763bb = clamp(var_75fbb8c94bed04ed / var_6a802d00fef30e24, 0, 1);
    new_position = vectorlerp(origin_position, var_f1202df822675b7c, var_ca9fe654e96763bb);
    self.origin = new_position;
    var_75fbb8c94bed04ed += level.framedurationseconds;
    waitframe();
  }
}