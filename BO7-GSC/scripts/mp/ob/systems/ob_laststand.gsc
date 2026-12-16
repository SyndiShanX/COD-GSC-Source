/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ob\systems\ob_laststand.gsc
**************************************************/

#using scripts\mp\ai\ai_category.gsc;
#using script_14d76aa023628152;
#using script_1539edd625bc1ef0;
#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\mp\ob\points.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\loot\common_kiosk.gsc;
#using script_37e87851cbfac2fa;
#using script_3edd59d0d3fc3262;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_utility.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ob\systems\ob_laststand.gsc;
#using script_5560f3066718e34c;
#using script_636bd827a012af12;
#using scripts\mp\squads.gsc;
#using script_734dce84c468439b;
#using script_be7da0439d09064;
#using script_d661692006989e6;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\omnvar_utility;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\class;
#using scripts\mp\gametypes\ob;
#using scripts\mp\hud_message;
#using scripts\mp\laststand;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;
#using scripts\mp\parachute;
#using scripts\mp\playerlogic;
#using scripts\mp\rank;
#using scripts\mp\supers;

#namespace ob_laststand;

function function_ee467d774aa709eb() {
  callback::add(#"player_death", &on_player_death);
  callback::add(#"hash_5e4c0033a7bbd7f", &function_35510bf17e85df72);
  callback::add(#"player_spawned", &on_player_spawn);
  callback::add(#"player_laststand", &on_player_laststand);
  callback::add(#"hash_8a9074faaf7b732f", &function_b0f8cce4da821455);
  callback::add(#"player_connect", &on_player_connect);
  callback::add(#"player_disconnect", &on_player_disconnect);
  callback::add(#"hash_34d8a133c38aed30", &function_e1959307d2c4b856);
  callback::add(#"hash_1384af1e0796f01c", &function_5f7514b664ba0082);
  callback::add(#"player_damaged", &function_f4739afb9914ca9d);
  callback::add(#"hash_2dc336c43ab3674a", &function_f48303c815049051);
  callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
  callback::add("lootcache_looted", &function_59f98c7c985cae0a);
  callback::add("register_activities", &function_74957fa2c36123b6);
  level.var_cea48c906bf4064c = &function_5ef09411f5b7730b;
  level.var_9a60c4c20cb97af8 = getdvarint(@ "hash_d6c686e2745925e3", 0);
  level.var_fbf8452b59163047 = !level.var_9a60c4c20cb97af8;
  level.var_449c32a0f392eed7 = &function_c575289d9269e8e2;
  level.var_7cd8e1e9a9b20ebd = &function_79541447c353b013;
  level.modeonlaststandfunc = &function_75124ea4281be96f;
  level.modeonexitlaststandfunc = &function_564f86a40e69f8d;
  level.var_9a7facf0cbad27fd = &function_c1ff5f7338491b7;
  level.modelaststandallowed = &function_3256a69d9c275f90;
  level.modeplayerkilledspawn = &function_ee4fa3a0eef23519;
  level.var_db5fcc527a2c7a07 = &function_ad5c273b6c6c5163;
  level.var_da5320efd1fd6732 = 1;
  level.var_9a96921d9d23cc4f = &function_bda96b5d86433b85;
  level.var_dfb67545daf1d5b = 1;
  level.laststand_always_disable_damage = getdvarint(@ "hash_d9aac3c340a73886", 1);
  level.var_85e1bb3816730b4 = getdvarint(@ "hash_eabfa08be1d07d87", 1);
  level.var_b60df5645662c1a7 = 1;
  level.var_894cf9c132c87505 = 1;
  level.var_b0c9362b57570972 = &function_eabda615f06d7507;
  level.var_7fe4ad01224b8c00 = getdvarint(@ "hash_e05251a329fd0d9d", 0);
  level.var_9a67c2c3b00a701 = 1;
  level.var_eb2add0a0ffb773e = 1;
  level.var_62b49c3b2ec4111a = 1;
  level.var_57e7ae44ad961329 = 0;
  level.var_b4a0865dad65fa19 = &function_f240a465b1830dd0;
  level.var_e00bbb7e3b09cb1e = &function_55afd03f5c7cdb2c;
}

function function_3256a69d9c275f90(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration) {
  if(isDefined(attacker) && attacker vehicle::ishelicopter() && smeansofdeath == "MOD_CRUSH") {
    return true;
  }

  if(utility::callsharedfunc(#"ob_pvp", #"is_enabled")) {
    var_bb7d1e92f3a4300e = 0;
    var_9dc00de0bc176b3c = squad_utility::getsquadmembers();

    foreach(player in var_9dc00de0bc176b3c) {
      var_8d374192aaaef9dc = self != player && !player::isinlaststand(player);

      if(player.sessionstate == "playing" && (var_8d374192aaaef9dc || player laststand::function_7072b516e6cffb7c() > 0 || isalive(player.var_b93d6394e79d80e9))) {
        var_bb7d1e92f3a4300e = 1;
        break;
      }
    }

    if(!var_bb7d1e92f3a4300e) {
      return false;
    }
  }

  return true;
}

function on_player_connect(params) {
  thread function_3e438411b53fd646();
}

function on_player_disconnect(params) {
  if(isDefined(self.var_9219230342b14e47)) {
    self.var_9219230342b14e47 delete();
  }

  thread function_c9abd6c2db378137(params);
  thread function_718d6480e23758b9(0);
}

function function_bda96b5d86433b85() {
  usetime = 3000;
  return usetime;
}

function private function_dc5288bd53b8ee3e() {
  itembundle = getscriptbundlefieldvalues(%"hash_35298bd2d2aff71f", [#"ref"]);

  if(self.var_c1cc5d06d218d38e || !isDefined(itembundle.ref)) {
    return;
  }

  self.var_c1cc5d06d218d38e = {
    #name: % "hash_35298bd2d2aff71f", #ref: itembundle.ref
  };
}

function function_3e438411b53fd646() {
  self endon(#"disconnect");
  laststand::function_39844c1e879cc048(0);
  self.var_aecc486f34e4dd66 = 0;
  self.var_4877be4da79014b0 = level.coop_reload == 1 ? 0 : level.gametypebundle.var_4292e4b6ecbd86b5;
  self.var_63cd4b355dddbeba = level.coop_reload == 1 ? 0 : level.gametypebundle.var_c5ebe645f8758bc3;
  self waittill(#"spawned_player");
  utility::ent_flag_wait("squad_play_begin");

  if(level.var_bb86f77304f193c4.var_3d6368d667a0a3df && !self.var_4a59d674db96c66a) {
    self waittill(#"infil_igc_finished");
  }

  thread function_c9abd6c2db378137();
  var_9dc00de0bc176b3c = squad_utility::getsquadmembers();

  if(var_9dc00de0bc176b3c.size == 1) {
    self.var_4877be4da79014b0 = min(self.var_4877be4da79014b0, laststand::function_a40d280a3420d81());
    laststand::function_39844c1e879cc048(self.var_4877be4da79014b0);
    function_dc5288bd53b8ee3e();

    if(laststand::function_7072b516e6cffb7c() > 0) {
      self.var_97c1f54b280353f7 = 1;
    }

    return;
  }

  self.var_63cd4b355dddbeba = min(self.var_63cd4b355dddbeba, laststand::function_a40d280a3420d81());
  laststand::function_39844c1e879cc048(self.var_63cd4b355dddbeba);
}

function function_c9abd6c2db378137(params) {
  level notify(#"notify_check_self_revive_for_hotjoin");
  level endon(#"notify_check_self_revive_for_hotjoin");
  var_9dc00de0bc176b3c = squad_utility::getsquadmembers();
  var_3846f640e6ac5378 = 0;
  var_31f016079b15de0e = 0;
  waitframe();
  var_9dc00de0bc176b3c = function_5713d46873b29625(var_9dc00de0bc176b3c);

  if(var_9dc00de0bc176b3c.size == 1) {
    var_3846f640e6ac5378 = 1;

    foreach(player in var_9dc00de0bc176b3c) {
      if(!player utility::ent_flag("solo_game")) {
        var_31f016079b15de0e = 1;
        player utility::ent_flag_set("solo_game");
      }
    }
  } else {
    foreach(player in var_9dc00de0bc176b3c) {
      if(player utility::ent_flag("solo_game")) {
        var_31f016079b15de0e = 1;
        player utility::ent_flag_clear("solo_game");
      }
    }
  }

  if(var_31f016079b15de0e) {
    foreach(player in var_9dc00de0bc176b3c) {
      if(player.var_97c1f54b280353f7) {
        if(var_3846f640e6ac5378) {
          if(player laststand::function_7072b516e6cffb7c() <= 0) {
            player laststand::function_39844c1e879cc048(int(max(0, player.var_4877be4da79014b0 - player.var_aecc486f34e4dd66)));
            player function_dc5288bd53b8ee3e();
          }

          continue;
        }

        var_c32e5e08ab4aaf7c = int(max(0, player.var_63cd4b355dddbeba - player.var_aecc486f34e4dd66));

        if(player laststand::function_7072b516e6cffb7c() < var_c32e5e08ab4aaf7c || level.var_bb86f77304f193c4.var_f6dec41819b96914) {
          player laststand::function_39844c1e879cc048(var_c32e5e08ab4aaf7c);
        }

        player utility::ent_flag_clear("solo_game");
      }
    }
  }
}

function function_5ef09411f5b7730b() {
  thread laststand::bleedoutthink();
  thread laststand::suicidesetup();

  if(getdvarint(@ "hash_fc9bc06d7d582da9", 0)) {
    val::set("ob_laststand", "damage", 0);
  }

  val::set("ob_laststand", "ignoreme", 1);
  self.var_8c6994db17370ca5 = 0;
  utility::waittill_any_ents(self, "death_or_disconnect", self, "last_stand_exit", level, "game_ended");

  if(!isDefined(self)) {
    return;
  }

  self.var_5c81ab2cabcc273f = 1;
  lower_message::setlowermessageomnvar("clear_lower_msg");
  self forceusehintoff();
  wait 1.5;

  if(isDefined(self)) {
    val::reset_all("ob_laststand");
  }
}

function private function_a4955d9c00844785(player, var_5e345b7563120cc5, locationoverride) {
  var_5e345b7563120cc5.var_9931a97c1857a514 = player[[level.var_9a7facf0cbad27fd]](player getspectatingplayer(), locationoverride);
  var_5e345b7563120cc5.done = 1;
  var_5e345b7563120cc5 notify(#"done");
}

function function_15ff9d8452ce550(locationoverride, anglesoverride) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  utility::ent_flag_set("team_reviving");
  var_5e345b7563120cc5 = spawnStruct();
  thread function_a4955d9c00844785(self, var_5e345b7563120cc5, locationoverride);
  game_utility::fadetoblackforplayerkeepui(self, 1, 0.8);

  if(!var_5e345b7563120cc5.done) {
    var_5e345b7563120cc5 waittill(#"done");
  }

  if((level.var_bb86f77304f193c4.var_6708d7a570f5945b ?? "") == "MissionFail" && self.squadwiped) {
    utility::ent_flag_clear("team_reviving", 1);
    return;
  }

  spectatedplayer = self getspectatingplayer();

  if(isDefined(anglesoverride)) {
    self.var_5acd906128ef37bd = anglesoverride;
  } else if(isDefined(var_5e345b7563120cc5.var_9931a97c1857a514.angles)) {
    self.var_5acd906128ef37bd = var_5e345b7563120cc5.var_9931a97c1857a514.angles;
  } else if(isDefined(spectatedplayer)) {
    self.var_5acd906128ef37bd = spectatedplayer getplayerangles(1);
  }

  self.var_30ee31fc6dba492a = var_5e345b7563120cc5.var_9931a97c1857a514.origin;
  self.forcespawnorigin = self.var_30ee31fc6dba492a;

  if(utility::issharedfuncdefined(#"hash_7fb2e1e120e72d78", #"hash_9f00c7b90e8946a8")) {
    utility::callsharedfunc(#"hash_7fb2e1e120e72d78", #"hash_9f00c7b90e8946a8", self);
  }

  function_eabda615f06d7507();
  thread game_utility::fadetoblackforplayerkeepui(self, 0, 0.3);
  utility::callsharedfunc(#"ob_infil", #"hash_516c884e13c5892d", self, self getorigin());
  utility::ent_flag_clear("team_reviving", 1);
}

function function_c1ff5f7338491b7(spectatedplayer, locationoverride) {
  assert(isPlayer(self));
  var_cc505c2415ad82ba = isvector(locationoverride) ? locationoverride : locationoverride.origin;
  var_6d2049ffa77d21b8 = isstruct(locationoverride) ? locationoverride.angles : undefined;
  respawnlocation = {
    #origin: var_cc505c2415ad82ba ?? self getorigin()
  };

  if(isvector(var_cc505c2415ad82ba)) {
    spectatedplayer = undefined;
    var_5ecfd0dc93e0634f = getplayersinradius(var_cc505c2415ad82ba, 20, 60, 1);

    if(isDefined(var_5ecfd0dc93e0634f) && var_5ecfd0dc93e0634f.size > 0) {
      spectatedplayer = var_5ecfd0dc93e0634f[0];
    }
  }

  if(level.var_bb86f77304f193c4.var_9b5ba3d7a98a30c0) {
    if(isDefined(spectatedplayer)) {
      var_1195a6bd532e8db6 = spectatedplayer getorigin();
    } else {
      var_1195a6bd532e8db6 = respawnlocation.origin;
    }

    respawnlocation = function_d49cb106e94455fb(self, var_1195a6bd532e8db6, spectatedplayer);
  } else if(isDefined(spectatedplayer)) {
    respawnlocation = function_92c887ce7a7f2c71(self, spectatedplayer);
  }

  if(isDefined(var_6d2049ffa77d21b8)) {
    respawnlocation.angles = var_6d2049ffa77d21b8;
  }

  return respawnlocation;
}

function function_d49cb106e94455fb(var_802db3e17ea190a7, var_1195a6bd532e8db6, spectatedplayer) {
  var_f23a37e910bdaa24 = function_7801d05a86b06144(var_1195a6bd532e8db6, 2362, 0, 250, 128);

  if(var_f23a37e910bdaa24.size > 0) {
    room = var_f23a37e910bdaa24[0].roomindex;
  }

  if(isPlayer(spectatedplayer)) {
    var_487914b143c0dd7e = spectatedplayer getorigin();
    var_b3d027a7c26f4d9 = anglesToForward(spectatedplayer getplayerangles(1));
  }

  var_20eee2a5921c6537 = [];
  var_f33cd93b94a74905 = 3543;
  nearbyvehicles = vehicle_getarrayinradius(var_1195a6bd532e8db6, var_f33cd93b94a74905, 6000);

  foreach(vehicle in nearbyvehicles) {
    if(vehicle.isheli && isPlayer(vehicle.owner)) {
      var_20eee2a5921c6537[var_20eee2a5921c6537.size] = vehicle.origin;
    }
  }

  foreach(door in level.exfildoors.var_ae6c2f1d694981e5) {
    if(door.var_336008feba6b5556 && isalive(door.var_336008feba6b5556)) {
      bossorigin = door.var_336008feba6b5556 getorigin();

      if(distance2dsquared(bossorigin, var_1195a6bd532e8db6) < var_f33cd93b94a74905) {
        var_20eee2a5921c6537[var_20eee2a5921c6537.size] = bossorigin;
      }
    }
  }

  collisioncontents = trace::create_contents(1, 1, 1, 1, 1, 1, 1, 0, 1);
  capsule = var_802db3e17ea190a7 getcollision("stand");
  playerradius = capsule.capsule_radius;
  playerheight = capsule.capsule_halfheight + capsule.capsule_midpoint_height + capsule.capsule_radius - 12;
  var_165aaf0f15703848 = undefined;
  var_31455fd01e34bcbe = 8;

  foreach(node in var_f23a37e910bdaa24) {
    var_8565ba2f9a69b882 = node.roomindex == room;

    if(!var_8565ba2f9a69b882 && isDefined(var_165aaf0f15703848)) {
      continue;
    }

    if(distance2dsquared(node.groundpos, var_1195a6bd532e8db6) < 1296) {
      continue;
    }

    if(isDefined(var_487914b143c0dd7e) && isDefined(var_b3d027a7c26f4d9)) {
      var_97642d9e5513a9e9 = node.groundpos - var_487914b143c0dd7e;
      dot = vectordot2(var_97642d9e5513a9e9, var_b3d027a7c26f4d9);

      if(dot > 0.525) {
        if(distance2dsquared(var_487914b143c0dd7e, node.groundpos) < 10000) {
          continue;
        }
      }
    }

    var_385b288dc4ee117c = 1;

    foreach(var_4d080f710fb8349e in var_20eee2a5921c6537) {
      if(distance2dsquared(node.groundpos, var_4d080f710fb8349e) < 1394761) {
        var_385b288dc4ee117c = 0;
        break;
      }
    }

    if(!var_385b288dc4ee117c) {
      continue;
    }

    var_904a3efb81950aca = trace::capsule_get_closest_point(node.groundpos + (0, 0, 12), playerradius, playerheight, undefined, 0, var_802db3e17ea190a7, collisioncontents);
    var_31455fd01e34bcbe--;
    capsuletracepassed = var_904a3efb81950aca["hittype"] == "hittype_none";

    if(capsuletracepassed) {
      if(var_8565ba2f9a69b882) {
        return {
          #success: 1, #origin: node.groundpos
        };
      } else {
        var_165aaf0f15703848 = node.groundpos;
      }
    }

    if(var_31455fd01e34bcbe == 0) {
      var_31455fd01e34bcbe = 8;
      waitframe();
    }
  }

  if(isDefined(var_165aaf0f15703848)) {
    return {
      #success: 1, #origin: var_165aaf0f15703848
    };
  }

  return {
    #success: 0, #origin: var_1195a6bd532e8db6
  };
}

function function_92c887ce7a7f2c71(var_802db3e17ea190a7, var_bd41d75543855041, defaultorigin) {
  var_88e18c906700fd14 = var_bd41d75543855041 getorigin();
  var_667851a18c63f996 = var_bd41d75543855041 getplayerangles();

  if(isfunction(var_bd41d75543855041.var_333c3fe63fb6f429)) {
    var_381e4f461f49d90 = var_bd41d75543855041[[var_bd41d75543855041.var_333c3fe63fb6f429]]();
    var_88e18c906700fd14 = var_381e4f461f49d90.origin;
    var_667851a18c63f996 = var_381e4f461f49d90.angles;
  }

  spawnlocation = defaultorigin ?? var_88e18c906700fd14;
  success = 0;
  playerangles = var_667851a18c63f996;
  var_3c70057e7da12a5d = playerangles[1] + 180;
  collisioncontents = trace::create_contents(1, 1, 1, 1, 1, 1, 1, 0, 1);
  spawndistance = 60;
  var_ede3f7c1dea19544 = 10;
  var_461780541fb7e83b = 360 / var_ede3f7c1dea19544;
  zoffset = (0, 0, 24);
  maxheightdifference = 60;
  tracestart = spawnlocation + zoffset;
  sign = 1;
  checkangle = var_3c70057e7da12a5d;

  for(i = 0; i < var_ede3f7c1dea19544; i++) {
    checkangle += sign * var_461780541fb7e83b * i;
    sign *= -1;
    var_757a8f64ef79cd35 = (cos(checkangle) * spawndistance, sin(checkangle) * spawndistance, 0);
    traceend = spawnlocation + var_757a8f64ef79cd35 + zoffset;
    var_38ff0b46d72a541c = trace::ray_trace_passed(tracestart, traceend, var_bd41d75543855041, collisioncontents);

    if(!var_38ff0b46d72a541c) {
      continue;
    }

    groundtrace = trace::ray_trace(traceend, traceend - (0, 0, 500), var_bd41d75543855041, collisioncontents);
    groundtrace = trace::convert_surface_flag(groundtrace);
    var_c4dc867605521234 = isDefined(groundtrace["position"]) && groundtrace["hittype"] != "hittype_none" && abs(groundtrace["position"][2] - spawnlocation[2]) < maxheightdifference;

    if(!var_c4dc867605521234) {
      continue;
    }

    var_3c3712ac408c6b5c = outofbounds::ispointinoutofbounds(groundtrace["position"], var_802db3e17ea190a7.team);

    if(var_3c3712ac408c6b5c) {
      continue;
    }

    if(utility::issharedfuncdefined(#"hash_b6a497710e3ba456", #"hash_fd82c3a7d29b9af2")) {
      var_3c3712ac408c6b5c = utility::callsharedfunc(#"hash_b6a497710e3ba456", #"hash_fd82c3a7d29b9af2", groundtrace["position"], var_802db3e17ea190a7);

      if(var_3c3712ac408c6b5c) {
        continue;
      }
    }

    if(isDefined(var_802db3e17ea190a7.var_9a977a42fb54bd86)) {
      regiondifficulty = region_difficulty_manager::function_e95a73996d4d3229(groundtrace["position"]);

      if(regiondifficulty != var_802db3e17ea190a7.var_9a977a42fb54bd86) {
        continue;
      }
    }

    capsule = var_802db3e17ea190a7 getcollision("stand");
    playerradius = capsule.capsule_radius;
    playerheight = capsule.capsule_halfheight + capsule.capsule_midpoint_height + capsule.capsule_radius - 12;
    var_904a3efb81950aca = trace::capsule_get_closest_point(groundtrace["position"] + (0, 0, 12), playerradius, playerheight, undefined, 0, var_bd41d75543855041, collisioncontents);

    if(var_904a3efb81950aca["hittype"] == "hittype_none") {
      spawnlocation = groundtrace["position"];
      success = 1;
      break;
    }
  }

  return {
    #success: success, #angles: playerangles, #origin: spawnlocation
  };
}

function private function_bd69d51ea0ecf02e() {
  self endon(#"disconnect");
  var_113161cf478b76ec = level.var_bb86f77304f193c4.var_8f5e003b1af65bd1 ?? 30;

  if(utility::issharedfuncdefined(#"hash_7fb2e1e120e72d78", #"hash_afc40a0d2915db27")) {
    var_113161cf478b76ec = utility::callsharedfunc(#"hash_7fb2e1e120e72d78", #"hash_afc40a0d2915db27", self, var_113161cf478b76ec);
  }

  function_66782b7e588cb9f5(var_113161cf478b76ec, var_113161cf478b76ec, 1);
  self.respawndelay = var_113161cf478b76ec;
  self.respawndelta = 0;
  self.var_7418be40eeb57cfe = undefined;
  isreallyalive = 0;

  while(self.respawndelay > 0) {
    isreallyalive = isalive(self) && self.sessionstate == "playing";

    if(self.squadwiped || self.var_b7437a2d0279e0ac) {
      break;
    }

    if(isreallyalive) {
      self.respawndelay = 0;
    } else {
      function_fe2e4ec30cae8a7c(self.respawndelay);

      if(self.respawndelay == 1) {
        self playsoundtoplayer("match_start_tick_in1", self);
      } else if(self.respawndelay <= 5) {
        self playsoundtoplayer("match_start_tick", self);
      }

      self.var_beaa7a0f2d159264 = undefined;

      if(self.respawndelta > 0) {
        function_3ddd9035faca69e0(self.respawndelta, self.var_7418be40eeb57cfe);
        self.var_7418be40eeb57cfe = undefined;
      } else {
        function_638d8fe07235b7d5();
      }
    }

    self.respawndelta = 0;
    wait 1;
    self.respawndelay--;
  }

  function_66782b7e588cb9f5(0, 0, 0);
  function_638d8fe07235b7d5();
  isreallyalive = isalive(self) && self.sessionstate == "playing";

  if(!self.squadwiped && !self.var_b7437a2d0279e0ac && !isreallyalive) {
    locationoverride = undefined;
    anglesoverride = undefined;

    if(utility::issharedfuncdefined(#"hash_191fc34350eebf23", #"hash_cb2779e19a817757")) {
      var_87186220c15bcee8 = utility::callsharedfunc(#"hash_191fc34350eebf23", #"hash_cb2779e19a817757", self);

      if(var_87186220c15bcee8) {
        locationoverride = var_87186220c15bcee8.location;
        anglesoverride = var_87186220c15bcee8.angles;
      }
    }

    thread function_15ff9d8452ce550(locationoverride, anglesoverride);
    self playsoundtoteam("evt_ob_player_respawn_3d", self.team, self, self);
    self playsoundtoplayer("evt_ob_player_respawn_2d", self);
  }
}

function function_eabda615f06d7507() {
  if(!isDefined(self) || !(isPlayer(self) || isagent(self))) {
    return;
  }

  self notify(#"hash_2eae51baadac8fa7");
  assert(isvector(self.var_30ee31fc6dba492a), "<dev string:x24>");
  self sethidenameplate(0);
  self.healthregendisabled = 0;
  self.liveragdoll = 0;
  stopspectateplayer(self getentitynumber(), 1, 0);
  player::updatesessionstate("playing");
  self setsolid(1);
  thread function_27c95a30ced35550();
  player::_freezecontrols(0, undefined, "liveRagdoll");
  player::_freezelookcontrols(0, undefined);
  class::setthirdpersonview();
  self.var_14955bc056bab547 = 1;
  self.setspawnpoint = undefined;
  self.forcespawnorigin = self.var_30ee31fc6dba492a;
  playerlogic::spawnclient(1);
  self dontinterpolate();
  v_spawn = self.var_30ee31fc6dba492a;

  if(isvector(v_spawn)) {
    v_spawn = getgroundposition(self.var_30ee31fc6dba492a, 16);
    v_spawn = isvector(v_spawn) ? v_spawn : self.var_30ee31fc6dba492a;
  } else {
    v_spawn = self.origin;
  }

  framecount = 0;

  while(self.sessionstate != "playing" && framecount <= 2) {
    framecount++;
    waitframe();
  }

  if(self.sessionstate == "playing") {
    self setOrigin(v_spawn + (0, 0, 4));

    if(isDefined(self.var_5acd906128ef37bd)) {
      self setplayerangles(self.var_5acd906128ef37bd);
    }
  }

  self dontinterpolate();
  self.var_30ee31fc6dba492a = undefined;
  self.var_5acd906128ef37bd = undefined;
  curstance = self getstance();

  if(curstance != "stand") {
    contentoverride = trace::create_contents(0, 1, 1, 1, 0, 0, 1, 1, 0);
    canstand = trace::ray_trace_passed(self.origin, utility::function_f02ebab438642e16("stand"), self, contentoverride);

    if(canstand) {
      self setstance("stand", 0, 1, 1);
    }
  }

  if(getdvarint(@ "hash_96b4daf3d61bbc69", 0)) {
    points::function_3d419d8542442d64();
  }

  class::loadout_updateplayeractionslots();
  self.wasrevived = 1;
}

function private function_27c95a30ced35550() {
  self notify(#"hash_d25119d47b82c6db");
  self endon(#"hash_d25119d47b82c6db");
  self endon(#"death_or_disconnect");

  while(function_ba821a96d0af754d(self) || !player::isreallyalive(self)) {
    waitframe();
  }

  if(self.var_b7437a2d0279e0ac) {
    return;
  }

  if(!function_ba821a96d0af754d(self)) {
    self function_53d446e6e6a7f1ac(0);
    self function_715e8b27564eeece(0);
  }

  self stopliveragdoll();
  var_6bd631daa20a035 = 0;

  while(!var_6bd631daa20a035) {
    weapons = self getweaponslistprimaries();
    weapon = self getcurrentweapon();

    if(isnullweapon(weapon) && weapons.size > 0 && !self isswitchingweapon()) {
      self switchtoweaponimmediate(weapons[0]);
    } else if(!isnullweapon(weapon)) {
      var_6bd631daa20a035 = 1;
    }

    waitframe();
  }
}

function function_5f7514b664ba0082(params) {
  if(!isDefined(self) || !(isPlayer(self) || isagent(self))) {
    return;
  }

  squad = teams::function_72b89edf6b47c40a(self);

  if(squad.respawning || squad.reviving) {
    self.var_b2b283c015cf3bd4 = 1;
    return;
  }

  player::_freezecontrols(1, undefined, "liveRagdoll");
  player::_freezelookcontrols(1, undefined);
  self sethidenameplate(1);
  self.healthregendisabled = 1;
  self setsolid(0);

  if(player::isreallyalive(self)) {
    if(!function_ba821a96d0af754d(self)) {
      self function_53d446e6e6a7f1ac(1);
      self function_715e8b27564eeece(1);
    }

    self startliveragdoll();
    self.var_8aee7d81428d098e = gettime();
  }

  self.liveragdoll = 1;
  class::setthirdpersonview();
  self.var_30ee31fc6dba492a = self.origin;
}

function function_35510bf17e85df72(params) {
  squad = teams::function_72b89edf6b47c40a(self);

  if(squad.respawning) {
    return;
  }

  if(!player::isinlaststand(self)) {
    thread ob_story_mission_utils::function_7ce217a3236fe968("ob_sm_checkpoint_loadout");
  }
}

function on_player_death(params) {
  squad = teams::function_72b89edf6b47c40a(self);

  if(squad.respawning) {
    return;
  }

  self.br_iseliminated = 1;
  br_public::function_7813786b92d850ff(1);
  br_public::setplayerdownedextrainfo(0);
  br_utility::updateplayereliminatedomnvar();
  val::set("ob_death", "ignoreme", 1);

  if(getdvarint(@ "hash_96b4daf3d61bbc69", 0)) {
    points::function_66253092b6523c6d();
  }

  if(isDefined(params.inflictor) && isDefined(params.attacker)) {
    self lookatkiller(params.inflictor, params.attacker);
  }

  thread function_718d6480e23758b9(0);
}

function function_ad5c273b6c6c5163(corpse, animduration) {
  self endon(#"disconnect");
  corpse endon(#"death");
  self waittill(#"spawned_player");
  corpse delete();
}

function function_ee4fa3a0eef23519(deathdata, finaldeath) {
  deathdata.victim val::set("ob_death", "ignoreme", 1);

  if(!level.gameended && !deathdata.victim.liveragdoll) {
    utility::delaythread(0.1, &namespace_7e21d1c06d9a6833::function_3e2a2e88b6fbc377, deathdata.victim, deathdata);
    deathdata.victim lower_message::setlowermessageomnvar("br_standby_for_respawn");
  }

  if(level.var_bb86f77304f193c4.var_bd54e57709992bf7) {
    deathdata.victim thread function_bd69d51ea0ecf02e();
  }

  return true;
}

function function_aa09ca0d3d2bbf7c() {
  self endon(#"disconnect");
  wait 0.15;
  inventory_utility::_switchtoweaponimmediate(self.primaryweapons[0]);
}

function on_player_spawn(params) {
  self endon(#"disconnect");

  if(!level.gameended) {
    val::reset("ob_death", "ignoreme");
  }

  if(self.br_iseliminated) {
    self.var_a4393726eb566b8f = undefined;

    if(!game_utility_mp::isteamreviveenabled()) {
      waitframe();

      foreach(weapon in self.primaryweapons) {
        self givemaxammo(weapon);
        self setweaponammoclip(weapon, weaponclipsize(weapon));
      }
    }
  }

  if(isDefined(self.var_9219230342b14e47)) {
    self.var_9219230342b14e47 delete();
  }

  self.br_iseliminated = undefined;
  br_public::function_7813786b92d850ff(0);
  self.healthregendisabled = undefined;
  self.liveragdoll = 0;
  self.squadwiped = undefined;
  br_utility::updateplayereliminatedomnvar();
  br_public::setplayerdownedextrainfo(0);
  laststand::setplayerbeingrevivedextrainfo(0);
  laststand::updatesquadmemberlaststandreviveprogress(self, self, 0, 1);

  if(!self.var_70cb41192d5c7a1f) {
    if(isbot(self)) {
      self endon(#"death_or_disconnect");
      wait 4;
    }

    self.var_70cb41192d5c7a1f = 1;
    devgui::function_9082edeb5db93280("<dev string:x50>");
    devgui::function_cd4e263c1f3018ae(self.name, "<dev string:x6f>" + self.name, &function_f1810183eba7481b);
    devgui::function_77df7fe7dd273e10();
  }
}

function private function_fdbf7295ed761218(weapon) {
  if(!weapon) {
    return false;
  }

  if(!weapon::iscacprimaryorsecondary(weapon) && !weapon::isfistsonly(weapon)) {
    return false;
  }

  if(weapon::iskillstreakweapon(weapon) || weapon::issuperuseweapon(weapon) || weapon::function_707f7162a89aa0e0(weapon) || self function_8eb1b5d840aac85d(weapon)) {
    return false;
  }

  return true;
}

function private function_c5b8cac7b87fc592() {
  self.var_e4646dd860ad6049 = self.primaryweapons;
  self.var_fde03100c88f699e = self getcurrentweapon();

  if(!function_fdbf7295ed761218(self.var_fde03100c88f699e)) {
    self.var_fde03100c88f699e = undefined;
  }
}

function function_55afd03f5c7cdb2c(player) {
  if(!level.var_bb86f77304f193c4.customloadouts && !isDefined(player.var_e4646dd860ad6049)) {
    player function_c5b8cac7b87fc592();
  }
}

function on_player_laststand(params) {
  thread br_public::setplayerdownedextrainfo(1);
  function_c5b8cac7b87fc592();
  var_9dc00de0bc176b3c = squad_utility::getsquadmembers();

  foreach(var_8a958389218cbbb3 in var_9dc00de0bc176b3c) {
    if(!isDefined(var_8a958389218cbbb3) || var_8a958389218cbbb3 == self) {
      continue;
    }

    var_8a958389218cbbb3 thread hud_message::showsplash("br_teammate_down", undefined, self);
    var_8a958389218cbbb3 thread namespace_a815064a7da3b72f::function_e05ce093ad06ba05(self);
  }
}

function function_b0f8cce4da821455(params) {
  br_public::setplayerdownedextrainfo(0);
  timesec = function_8486bcf58a05b227(#"reviver");

  if(timesec > 0 && isPlayer(params.reviver)) {
    var_6c22a8fefb4c3789 = function_1bf928cd0a0d998d(params.reviver);
    function_73b8e2811b11fe15(var_6c22a8fefb4c3789, 3, params.reviver, #"reviver");
  }

  self endon(#"death_or_disconnect");
  wait 0.25;
  self.maxhealth = int(max(self.laststandrevivehealth ?? level.laststandrevivehealth, self.maxhealth));
  self.health = self.maxhealth;
  self.var_e4646dd860ad6049 = undefined;
  self.var_fde03100c88f699e = undefined;
}

function function_f1810183eba7481b(params) {
  var_85cc4ceee30acd7f = params[0];

  foreach(player in level.players) {
    if(player.name == var_85cc4ceee30acd7f) {
      player thread function_771beddbdcc99c3e(player.origin);
      break;
    }
  }
}

function function_c575289d9269e8e2() {
  var_4bb5a7d352effc8 = [];
  weaponlist = self.primaryweapons;
  self.var_348359045a2cf8e1 = 1;

  foreach(weaponobject in weaponlist) {
    weaponname = weaponobject.basename;

    if(weaponclass(weaponobject) == "pistol" || weapon::getweapongroup(weaponobject) == "weapon_pistol") {
      var_f94f2806d9ba625f = spawnStruct();
      var_f94f2806d9ba625f.weaponname = weaponname;
      var_f94f2806d9ba625f.weaponobject = weaponobject;
      var_4bb5a7d352effc8 = arraycombineunique(var_4bb5a7d352effc8, [var_f94f2806d9ba625f]);
    }
  }

  if(var_4bb5a7d352effc8.size == 1) {
    return var_4bb5a7d352effc8[0].weaponobject;
  } else if(!var_4bb5a7d352effc8.size) {
    var_3f7f963c1d0a720c = level.laststandweapon;
    var_3f7f963c1d0a720c = weapon_utility::function_d2c8356dc369d9ce(var_3f7f963c1d0a720c);
    var_3f7f963c1d0a720c = var_3f7f963c1d0a720c withattachment("backup_pistol");
    self.var_348359045a2cf8e1 = 0;
    return var_3f7f963c1d0a720c;
  }

  var_26d38f99dfa3b59f = var_4bb5a7d352effc8[0].weaponname;
  var_c1e8ec291728a76a = 0;

  if(isarray(level.weaponmetadata)) {
    foreach(var_fe68cd50dcda7fdc in level.weaponmetadata) {
      if(var_fe68cd50dcda7fdc.laststandpriority > var_c1e8ec291728a76a && isDefined(var_fe68cd50dcda7fdc.weapon)) {
        foreach(var_f94f2806d9ba625f in var_4bb5a7d352effc8) {
          if(var_f94f2806d9ba625f.weaponname == var_fe68cd50dcda7fdc.weapon) {
            var_c1e8ec291728a76a = var_fe68cd50dcda7fdc.laststandpriority;
            var_26d38f99dfa3b59f = var_fe68cd50dcda7fdc.weapon;
            break;
          }
        }
      }
    }
  }

  foreach(var_f94f2806d9ba625f in var_4bb5a7d352effc8) {
    if(var_f94f2806d9ba625f.weaponname == var_26d38f99dfa3b59f) {
      return var_f94f2806d9ba625f.weaponobject;
    }
  }
}

function private function_f48303c815049051(params) {
  var_3f7f963c1d0a720c = params.weapon;
  ammo_stock = 0;
  var_af12f26fc76b4683 = namespace_299913de46d0a77::function_35a4b91d1599df3e(self);

  if(!isDefined(var_af12f26fc76b4683) || ob::nightmare()) {
    ammo_stock = var_3f7f963c1d0a720c.clipsize * 2;
  }

  if(!var_3f7f963c1d0a720c hasattachment("backup_pistol")) {
    self.laststandweaponobj = var_3f7f963c1d0a720c;
    self.var_59df6d01d46ff816 = self getweaponammoclip(var_3f7f963c1d0a720c);
    self.var_b505fde2232657ae = self getweaponammostock(var_3f7f963c1d0a720c);
  }

  self setweaponammoclip(var_3f7f963c1d0a720c, var_3f7f963c1d0a720c.clipsize);
  self setweaponammostock(var_3f7f963c1d0a720c, ammo_stock);
}

function function_75124ea4281be96f() {
  thread function_718d6480e23758b9(0);
  thread ob_story_mission_utils::function_7ce217a3236fe968("ob_sm_checkpoint_loadout");
}

function function_e1959307d2c4b856(params) {
  if(isDefined(params.progress) && level.var_9a67c2c3b00a701) {
    if(!self function_f955946904715208()) {
      damage = self.var_8c6994db17370ca5 ?? 0;
      self.health = int(self.maxhealth * params.progress - damage);

      if(self.health < 0) {
        self.var_bf82e408b7a0e3c3 = 1;
      }

      if(isDefined(self.laststandreviveent) && isDefined(self.laststandreviveent.objidnum)) {
        objidpoolmanager::objective_set_progress(self.laststandreviveent.objidnum, params.progress);
      }
    }
  }
}

function function_f4739afb9914ca9d(params) {
  victim = params.victim;

  if(!isPlayer(victim)) {
    return;
  }

  if(!victim.inlaststand || !isDefined(victim.var_8c6994db17370ca5)) {
    return;
  }

  victim.var_8c6994db17370ca5 += params.idamage;
}

function function_564f86a40e69f8d(revived) {
  squad = teams::function_72b89edf6b47c40a(self);

  if(squad.respawning) {
    return;
  }

  if(self.laststandweaponobj) {
    if(self.var_59df6d01d46ff816) {
      self setweaponammoclip(self.laststandweaponobj, self.var_59df6d01d46ff816);
    }

    if(self.var_b505fde2232657ae) {
      self setweaponammostock(self.laststandweaponobj, self.var_b505fde2232657ae);
    }

    self.laststandweaponobj = undefined;
    self.var_59df6d01d46ff816 = undefined;
    self.var_b505fde2232657ae = undefined;
  }

  if(isDefined(self.var_8c6994db17370ca5)) {
    self.var_8c6994db17370ca5 = undefined;
  }

  thread function_718d6480e23758b9(revived);
}

function private function_79541447c353b013() {
  assert(isPlayer(self));
  var_850001ba16258e16 = 1;
  var_8e5fb11bbcaa20c5 = squad_utility::getsquadmembers();
  var_8e5fb11bbcaa20c5 = function_5713d46873b29625(var_8e5fb11bbcaa20c5);

  foreach(player in var_8e5fb11bbcaa20c5) {
    if(namespace_d09a185ed4e90d62::function_cf564904f7af50b3(player)) {
      continue;
    }

    if(function_5461d55290ca1ab6(player)) {
      var_850001ba16258e16 = 0;
      break;
    }

    if(utility::issharedfuncdefined(#"hash_191fc34350eebf23", #"hash_3ca2423be7fff6d1")) {
      if(utility::callsharedfunc(#"hash_191fc34350eebf23", #"hash_3ca2423be7fff6d1", player)) {
        var_850001ba16258e16 = 0;
        break;
      }

      continue;
    }

    if(utility::issharedfuncdefined(#"hash_7fb2e1e120e72d78", #"hash_24ed85b21a923519")) {
      if(utility::callsharedfunc(#"hash_7fb2e1e120e72d78", #"hash_24ed85b21a923519", player)) {
        var_850001ba16258e16 = 0;
        break;
      }
    }
  }

  return var_850001ba16258e16;
}

function private function_718d6480e23758b9(revived) {
  if(!isPlayer(self)) {
    return;
  }

  self notify(#"hash_6317a01a6a121dcf");
  self endon(#"hash_6317a01a6a121dcf");
  self endon(#"disconnect");
  var_8e5fb11bbcaa20c5 = squad_utility::getsquadmembers();

  if(revived) {
    return;
  }

  self.var_8cdc5cf2e8ede158 = gettime();
  waitframe();

  if(!isPlayer(self)) {
    return;
  }

  var_8d3929caca159f9f = self[[level.var_7cd8e1e9a9b20ebd]]();
  var_f607b52aa0e3107 = level.var_bb86f77304f193c4.var_6708d7a570f5945b ?? "MissionFail";

  if(var_8d3929caca159f9f && var_f607b52aa0e3107 == "MissionFail") {
    var_7688e0b1d6c8be55 = [];
    var_939a1a0f05e141e3 = [];

    foreach(player in var_8e5fb11bbcaa20c5) {
      if(namespace_d09a185ed4e90d62::function_cf564904f7af50b3(player)) {
        var_7688e0b1d6c8be55[var_7688e0b1d6c8be55.size] = player;
        continue;
      }

      var_939a1a0f05e141e3[var_939a1a0f05e141e3.size] = player;
    }

    if(var_7688e0b1d6c8be55.size > 0) {
      var_8e5fb11bbcaa20c5 = var_939a1a0f05e141e3;
      var_bf5d6dd3cd7a83bf = undefined;
      var_75ed518240f11e29 = undefined;

      foreach(player in var_8e5fb11bbcaa20c5) {
        team = player.team;
        player squads::leavesquad(team, player.sessionsquadid);

        if(!isDefined(var_bf5d6dd3cd7a83bf)) {
          player squads::requestnewsquad(team, undefined, 0);
          var_bf5d6dd3cd7a83bf = team;
          var_75ed518240f11e29 = player.sessionsquadid;
          continue;
        }

        player squads::joinsquad(var_bf5d6dd3cd7a83bf, var_75ed518240f11e29);
      }
    }
  }

  var_8e5fb11bbcaa20c5 = function_5713d46873b29625(var_8e5fb11bbcaa20c5);

  if(var_8d3929caca159f9f) {
    foreach(player in var_8e5fb11bbcaa20c5) {
      player.squadwiped = 1;
      player setclientomnvar("ui_play_again_disabled", 1);
    }
  }

  var_958151dbd0f282ec = 0;

  foreach(player in level.players) {
    if(function_5461d55290ca1ab6(player)) {
      var_958151dbd0f282ec = 1;
      break;
    }
  }

  if(isDefined(self.team) && isDefined(self.sessionsquadid)) {
    squad_leader = squad_utility::getsquadleader(self.team, self.sessionsquadid);
  }

  var_750304047466e7cc = squad_leader;

  if(var_8d3929caca159f9f) {
    var_6f4459c3295038dd = -1;

    foreach(player in var_8e5fb11bbcaa20c5) {
      if(player.var_8cdc5cf2e8ede158 > var_6f4459c3295038dd) {
        var_750304047466e7cc = player;
        var_6f4459c3295038dd = player.var_8cdc5cf2e8ede158;
      }
    }
  }

  if(var_8d3929caca159f9f && !level.gameended && self == var_750304047466e7cc) {
    self thread[[level.onsquadeliminated]](var_8e5fb11bbcaa20c5, var_958151dbd0f282ec);
  }
}

function function_5461d55290ca1ab6(player) {
  if(!isalive(player)) {
    return false;
  }

  inlaststand = player::isinlaststand(player);

  if(!inlaststand && player.sessionstate == "playing") {
    return true;
  }

  if(inlaststand && level.var_bb86f77304f193c4.var_814ae297f7beff7a) {
    return true;
  }

  if(player laststand::function_7072b516e6cffb7c() > 0) {
    return true;
  }

  if(isalive(player.var_b93d6394e79d80e9)) {
    return true;
  }

  if(player.var_827349988bcc9c49) {
    return true;
  }

  superref = supers_mp::getcurrentsuperref();

  if(superref == "super_survival_life_drain" && player val::get("supers")) {
    return true;
  }

  return false;
}

function function_f240a465b1830dd0(purchaseindex) {
  itemindex = purchaseindex;
  itemdata = common_kiosk::function_74433c19fcc10b90(itemindex);
  assert(isDefined(itemdata));
  cost = common_kiosk::_getactualcost(self, itemdata);
  cost *= 100;
  var_9523b72d963ae8bc = undefined;
  squad = squad_utility::getsquadmembers();

  foreach(squadmate in squad) {
    if(!isDefined(squadmate) || squadmate == self) {
      continue;
    }

    if(!isalive(squadmate) && !squadmate.var_34a141f0e31b78e) {
      var_9523b72d963ae8bc = squadmate;
      break;
    }
  }

  if(isDefined(var_9523b72d963ae8bc)) {
    var_9523b72d963ae8bc.var_a4393726eb566b8f = 1;
    var_784c59eb642085 = self.origin + anglesToForward(self.angles) * 300;
    var_9523b72d963ae8bc thread function_771beddbdcc99c3e(var_784c59eb642085);
  }
}

function function_771beddbdcc99c3e(v_start) {
  level thread br_contract_manager::utilflare_shootflare(v_start, "revive");
  spawnheight = getdvarfloat(@ "hash_50f18343f33b6153", 8000);
  spawnorigin = v_start;
  spawnorigin += (0, 0, spawnheight);
  self.var_34a141f0e31b78e = 1;
  var_e112bbd4603b3430 = 0;
  var_6d1c3057335c2b69 = 0.5;
  thread playerlogic::managerespawnfade(var_e112bbd4603b3430, var_6d1c3057335c2b69);

  if(var_e112bbd4603b3430 > 0) {
    self waittill(#"fadedown_complete");
  }

  facingorigin = (level.mapcorners[0].origin + level.mapcorners[1].origin) * 0.5;
  toselection = facingorigin - spawnorigin;
  spawnangles = vectortoangles(vectorNormalize(toselection));
  self.var_34a141f0e31b78e = undefined;

  if(!isalive(self) || self.sessionstate == "spectator") {
    self notify(#"force_spawn");
    waitframe();

    if(!isalive(self) || self.sessionstate == "spectator") {
      self.var_14955bc056bab547 = 1;
      playerlogic::spawnclient();
    }
  }

  self setOrigin(spawnorigin);
  self setplayerangles(spawnangles);

  if(level.parachutecancutautodeploy) {
    self skydive_cutautodeployon();
  } else {
    self skydive_cutautodeployoff();
  }

  if(level.parachutecancutparachute) {
    self skydive_cutparachuteon();
  } else {
    self skydive_cutparachuteoff();
  }

  thread parachute::startfreefall(level.parachutedeploydelay, 0, undefined, undefined, 1);

  if(isDefined(self.primaryweapons)) {
    foreach(weapon in self.primaryweapons) {
      self givemaxammo(weapon);
      self setweaponammoclip(weapon, weaponclipsize(weapon));
    }
  }
}

function function_e21c3192ded4d927() {
  return istrue(self.br_iseliminated);
}

function private function_8486bcf58a05b227(event) {
  if(!event) {
    return 0;
  }

  if(!isDefined(level.var_67fb19a6c8627a49)) {
    level.var_67fb19a6c8627a49 = [];
  }

  if(!isDefined(level.var_67fb19a6c8627a49[event])) {
    timesec = 0;

    if(level.var_bb86f77304f193c4.var_3801e18ab64ea667.size > 0) {
      foreach(action in level.var_bb86f77304f193c4.var_3801e18ab64ea667) {
        if(action.event == event) {
          timesec = action.reductionsec ?? 0;
          break;
        }
      }
    }

    level.var_67fb19a6c8627a49[event] = timesec;
    return timesec;
  }

  return level.var_67fb19a6c8627a49[event];
}

function private function_73b8e2811b11fe15(players, deltasec, player, event) {
  if(!isarray(players)) {
    players = [players];
  }

  var_3b8bcf25197a6b6d = isDefined(event) && rank::scoreeventhastext(event);

  foreach(player in players) {
    if(player.respawndelay > 0) {
      player.respawndelay = maxint(0, player.respawndelay - deltasec);
      player.respawndelta += deltasec;

      if(var_3b8bcf25197a6b6d && (!isDefined(player.var_7418be40eeb57cfe) || player.var_7418be40eeb57cfe.timesec < deltasec)) {
        if(!isDefined(player.var_7418be40eeb57cfe)) {
          player.var_7418be40eeb57cfe = spawnStruct();
        }

        player.var_7418be40eeb57cfe.timesec = deltasec;
        player.var_7418be40eeb57cfe.playerid = player.sessionuimemberindex + 1;
        player.var_7418be40eeb57cfe.event = event;
      }
    }
  }
}

function private function_1bf928cd0a0d998d(player) {
  var_6c22a8fefb4c3789 = [];
  squadmembers = player squad_utility::getsquadmembers();

  foreach(squadmember in squadmembers) {
    if(!isalive(squadmember)) {
      var_6c22a8fefb4c3789[var_6c22a8fefb4c3789.size] = squadmember;
    }
  }

  return var_6c22a8fefb4c3789;
}

function private function_8c5e06ee1e60aeb7(var_e2350dd35f65c1ea) {
  if(self.var_b6fba264632f0984 == "despawn") {
    return;
  }

  if(!isDefined(var_e2350dd35f65c1ea.eattacker)) {
    return;
  }

  if(isPlayer(var_e2350dd35f65c1ea.eattacker.owner)) {
    var_e2350dd35f65c1ea.eattacker = var_e2350dd35f65c1ea.eattacker.owner;
  } else if(isDefined(var_e2350dd35f65c1ea.eattacker.vehicletype)) {
    var_e2350dd35f65c1ea.eattacker = var_e2350dd35f65c1ea.eattacker getvehicleowner();
  }

  if(!isPlayer(var_e2350dd35f65c1ea.eattacker)) {
    return;
  }

  var_6c22a8fefb4c3789 = function_1bf928cd0a0d998d(var_e2350dd35f65c1ea.eattacker);

  if(var_6c22a8fefb4c3789.size == 0) {
    return;
  }

  var_750dc3e859f143fa = ai_category::function_e6e323e14b12152e(var_e2350dd35f65c1ea.victim);
  event = undefined;

  switch (var_750dc3e859f143fa) {
    case #"normal":
      event = #"elimination_kill_normal";
      break;
    case #"advanced":
      event = #"elimination_kill_advanced";
      break;
    case #"special":
      event = #"elimination_kill_special";
      break;
    case #"elite":
      event = #"elimination_kill_elite";
      break;
    case #"boss":
      event = #"elimination_kill_boss";
      break;
    default:
      reductionsec = 0;
      break;
  }

  reductionsec = function_8486bcf58a05b227(event);

  if(reductionsec > 0) {
    function_73b8e2811b11fe15(var_6c22a8fefb4c3789, reductionsec, var_e2350dd35f65c1ea.eattacker, event);
  }
}

function private function_59f98c7c985cae0a(params) {
  if(!isPlayer(params.player)) {
    return;
  }

  timesec = function_8486bcf58a05b227(#"container_looted");

  if(timesec <= 0) {
    return;
  }

  var_6c22a8fefb4c3789 = function_1bf928cd0a0d998d(params.player);
  function_73b8e2811b11fe15(var_6c22a8fefb4c3789, timesec, params.player, #"container_looted");
}

function private function_74957fa2c36123b6(params) {
  activity_common::function_2dd4f07fa5c3e911("ActivitySuccess", &function_ad2ea3c3e115a045);
}

function private function_ad2ea3c3e115a045(relevantinfostruct) {
  timesec = function_8486bcf58a05b227(#"ob_minor_activity_complete_green");

  if(timesec <= 0) {
    return;
  }

  if(isarray(relevantinfostruct.playerlist)) {
    var_cd502f7a90c6a4c0 = [];

    foreach(player in relevantinfostruct.playerlist) {
      if(isPlayer(player)) {
        if(!isDefined(var_cd502f7a90c6a4c0[player.team])) {
          var_cd502f7a90c6a4c0[player.team] = [];
        }

        if(!isDefined(var_cd502f7a90c6a4c0[player.team][player.sessionsquadid])) {
          var_cd502f7a90c6a4c0[player.team][player.sessionsquadid] = player;
        }
      }
    }

    foreach(team in var_cd502f7a90c6a4c0) {
      foreach(var_1d7a3771e4f98833 in team) {
        var_6c22a8fefb4c3789 = function_1bf928cd0a0d998d(var_1d7a3771e4f98833);
        function_73b8e2811b11fe15(var_6c22a8fefb4c3789, timesec, var_1d7a3771e4f98833, #"ob_minor_activity_complete_green");
      }
    }
  }
}

function private function_fe2e4ec30cae8a7c(var_c4b64c0f1a5c0a3c, shouldforceupdate) {
  packeddata = self getclientomnvar("ui_resurgenceRespawnTimer");
  packeddata = omnvar_utility::repackomnvar(1, 7, packeddata, var_c4b64c0f1a5c0a3c);

  if(shouldforceupdate) {
    forceupdate = !omnvar_utility::unpackvalue(15, 1, packeddata);
    packeddata = omnvar_utility::repackomnvar(15, 1, packeddata, forceupdate);
  }

  self setclientomnvar("ui_resurgenceRespawnTimer", packeddata);
}

function private function_66782b7e588cb9f5(var_c4b64c0f1a5c0a3c, totaltimesec, isshow) {
  assert(var_c4b64c0f1a5c0a3c <= totaltimesec, "<dev string:x81>");
  packeddata = 0;
  packeddata = omnvar_utility::repackomnvar(0, 1, packeddata, isshow);
  packeddata = omnvar_utility::repackomnvar(1, 7, packeddata, var_c4b64c0f1a5c0a3c);
  packeddata = omnvar_utility::repackomnvar(8, 7, packeddata, totaltimesec);
  self setclientomnvar("ui_resurgenceRespawnTimer", packeddata);
}

function private function_638d8fe07235b7d5() {
  self setclientomnvar("ui_resurgence_action_feedback", 0);
}

function private function_3ddd9035faca69e0(respawndelta, var_8f3fc94709e0c230) {
  currentvalue = self getclientomnvar("ui_resurgence_action_feedback");
  eventid = 0;
  isscriptbundlesplash = 0;

  if(isDefined(var_8f3fc94709e0c230.event)) {
    eventid = rank::function_f465d08c4d101328(var_8f3fc94709e0c230.event);

    if(!isDefined(eventid) || eventid < 0) {
      eventid = rank::getscoreinfocategory(var_8f3fc94709e0c230.event, #"splashtablerow");
    } else {
      isscriptbundlesplash = 1;
    }
  }

  haspenalty = 0;
  forceupdate = !omnvar_utility::unpackvalue(24, 1, currentvalue);
  packeddata = currentvalue;

  if(isDefined(var_8f3fc94709e0c230.playerid)) {
    packeddata = omnvar_utility::repackomnvar(0, 3, packeddata, var_8f3fc94709e0c230.playerid);
  }

  packeddata = omnvar_utility::repackomnvar(3, 1, packeddata, isscriptbundlesplash);
  packeddata = omnvar_utility::repackomnvar(4, 12, packeddata, eventid);
  packeddata = omnvar_utility::repackomnvar(16, 7, packeddata, respawndelta);
  packeddata = omnvar_utility::repackomnvar(23, 1, packeddata, haspenalty);
  packeddata = omnvar_utility::repackomnvar(24, 1, packeddata, forceupdate);
  self setclientomnvar("ui_resurgence_action_feedback", packeddata);
}