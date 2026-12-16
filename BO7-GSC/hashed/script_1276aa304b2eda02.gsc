/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1276aa304b2eda02.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\talking_gun.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_2b51dca51198db31;
#using script_30a611dc97bb45c;
#using script_4f9ce8d249a99f4a;
#using script_7b1e082b2533e255;
#using script_d661692006989e6;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\challenges;
#using scripts\mp\emp_debuff;
#using scripts\mp\equipment;
#using scripts\mp\gamelogic;
#using scripts\mp\gamescore;
#using scripts\mp\hud_util;
#using scripts\mp\objidpoolmanager;

#namespace pop_candy;

function autoexec main() {
  level callback::add(#"hash_244314ef9125e636", &function_ca3a49b985b3f353);
  level callback::add(#"player_laststand", &function_f7054d0660eed0d9);
  function_a30e2c080111df15();
}

function function_a30e2c080111df15() {
  utility::flag_wait("equipment_initialized");
  bundle = equipment_mp::function_c90a9aa89b223dd7("equip_pop_candy");

  if(!bundle) {
    return;
  }

  level.var_7a0204322ef07aac = {};
  level.var_7a0204322ef07aac.deployweapon = bundle.var_b9c09a91e3baf77c;
  level.var_7a0204322ef07aac.useweapon = bundle.useweapon;
  setdvarifuninitialized(@ "hash_2c2f86c12d052853", 1500);
  setdvarifuninitialized(@ "hash_c6ca3119971c129a", 1250);
  setdvarifuninitialized(@ "hash_6bcb94a5fd374f02", 4000);
  setdvarifuninitialized(@ "hash_530b8614084ec7c", 1.75);
  setdvarifuninitialized(@ "hash_48c8c5b7939e8836", 1500);
  setdvarifuninitialized(@ "hash_7c7b1526bb05c131", 3);
  setdvarifuninitialized(@ "hash_ffb3f86c1ecd47d1", 0);
  setdvarifuninitialized(@ "hash_e86bd1bee69ea01a", 0);
  setdvarifuninitialized(@ "hash_2a372602724067ed", 10);
  setdvarifuninitialized(@ "hash_5abceda4251bf9c8", 0.6);
  setdvarifuninitialized(@ "hash_1c125ba60e650e3", 3);
  setdvarifuninitialized(@ "hash_35405c826048a028", 3);
  setdvarifuninitialized(@ "hash_37f09b615a8e10d8", 0);
  level callback::add(#"hash_87cda323aeaa1d00", &function_1b365d66cd63ef2f);
  level callback::add(#"hash_bc34a094578a56b7", &function_d5fd544d1ac2c1d2);

  if(utility::issharedfuncdefined(#"jamming_system", #"hash_eb3c0dbf85c7f9de")) {
    utility::callsharedfunc(#"jamming_system", #"hash_eb3c0dbf85c7f9de", "equip_pop_candy");
  }

  thread utility::callsharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", {
    #var_b130132e5ed6d96a: 1, #var_5552a43f1597f9ff: 1, #customhit: 1, #equipref: "equip_pop_candy"});
}

function function_1b365d66cd63ef2f(params) {
  if(params.objweapon.basename == function_ef6d520550bbc418()) {
    function_b6c3ef42548a766(params.objweapon);
  }
}

function function_58d607d8d0fe53d7(params) {
  if(params.grenade == function_ef6d520550bbc418()) {
    function_b6c3ef42548a766(params.grenade);
  }
}

function function_d5fd544d1ac2c1d2(params) {
  if(params.ref == "equip_pop_candy" && self.var_5ef152ad729e326e) {
    equipment_mp::setequipmentslotammo("secondary", self.var_5ef152ad729e326e);
    self.var_5ef152ad729e326e = undefined;
  }
}

function function_b6c3ef42548a766(grenade) {
  challenges::function_3d7a169dbae062fb("equip_pop_candy", self, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
  thread function_2474953d766a5a02();
  thread function_6e09018aa2e60c03(grenade);
  wait 1.75;
  thread function_5d854ee8b71d1a50();
  talking_gun::talkinggun_event(self, #"equipment_deployed");

  if(getdvarint(@ "hash_37f09b615a8e10d8", 0)) {
    thread function_d2aa0f0a39eef36();
  }

  if(!function_95599afb602b5263()) {
    function_ec2518e8898e2e71(grenade, 0);
    return;
  }

  objweapon = makeweapon(function_ef6d520550bbc418());
  thread function_c7f3da95455fb52f(objweapon);
  var_302f7fa4abfc0af7 = getdvarint(@ "hash_e86bd1bee69ea01a", 0);

  if(var_302f7fa4abfc0af7) {
    thread function_be9e10e9d9228929();
  }
}

function private function_6e09018aa2e60c03(grenade) {
  eventdata = utility::callsharedfunc(#"analytics", #"hash_22a37c3ed1cf5035", {
    #equipref: "equip_pop_candy", #attacker: self, #einflictor: grenade
  });
}

function private function_95599afb602b5263() {
  radius = getdvarfloat(@ "hash_2c2f86c12d052853", 1500);
  height = getdvarfloat(@ "hash_6bcb94a5fd374f02", 4000);
  players = getplayersinradius(self.origin, radius, height, undefined, teams::getteamdata(self.team, "players"));
  return players && players.size > 0;
}

function private function_ec2518e8898e2e71(grenade, success) {
  if(!success) {
    self.var_5ef152ad729e326e = equipment_mp::getequipmentslotammo("secondary");
    lower_message::setlowermessageomnvar("pop_candy_no_targets", undefined, 5);
  }

  function_a5e08d293e5fa3df(success);
  thread utility::callsharedfunc(#"analytics", #"hash_e348d92f8fdade0c", {
    #position: self.origin, #equipref: "equip_pop_candy", #owner: self, #ent: grenade
  });
}

function private function_a5e08d293e5fa3df(success) {
  bundle = equipment_mp::function_c90a9aa89b223dd7("equip_pop_candy");

  if(!bundle) {
    return;
  }

  var_373594f2781cf26 = success ? bundle.var_afd7a9e1a06f96e5 : bundle.var_cab556401ea48bf8;

  if(var_373594f2781cf26) {
    self playlocalsound(var_373594f2781cf26);
  }
}

function function_5d854ee8b71d1a50() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self earthquakeforplayer(0.1, 1, self.origin, 2000);
  self setscriptablepartstate("pop_candy_pulse", "pulse", 0);
  self setscriptablepartstate("pop_candy_blast", "initial_blast", 0);
  utility::waittill_any_timeout(1, "death");
  self setscriptablepartstate("pop_candy_pulse", "off", 0);
  self setscriptablepartstate("pop_candy_blast", "off", 0);
}

function function_be9e10e9d9228929() {
  radius = getdvarint(@ "hash_2c2f86c12d052853", 1500);
  sweeptime = getdvarint(@ "hash_c6ca3119971c129a", 1250);
  triggerportableradarping(self.origin, self, radius, sweeptime);
  wait 0.2;
  triggerportableradarping(self.origin, self, radius, sweeptime);
}

function function_733680205629c9da(attacker, victim) {
  if(!isDefined(victim)) {
    return false;
  }

  if(isagent(victim)) {
    return false;
  }

  if(isPlayer(victim)) {
    if(victim isplayerheadless()) {
      return false;
    }

    if(victim == attacker) {
      return false;
    }

    if(!player::isreallyalive(victim)) {
      return false;
    }

    if(!player_utility::playersareenemies(attacker, victim)) {
      return false;
    }

    if(victim utility::isusingremote()) {
      return false;
    }

    if(isDefined(victim.perks["specialty_blindeye"])) {
      attacker iprintlnbold("Failed to upload virus");
      return false;
    }

    if(victim[[utility::getsharedfunc(#"jamming_system", #"hash_f3a152be2dbc14b9")]]()) {
      return false;
    }

    if(victim.var_28aa1e3338af6677) {
      return false;
    }

    var_fabe120503ab8a1f = getdvarfloat(@ "hash_35405c826048a028", 3);

    if(var_fabe120503ab8a1f > 0 && isDefined(victim.var_a2678850d4bd250a) && (gettime() - victim.var_a2678850d4bd250a) / 1000 < var_fabe120503ab8a1f) {
      return false;
    }

    return true;
  }

  return false;
}

function function_c7f3da95455fb52f(objweapon) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self notify(#"hash_55ae1320dedb4542");
  self endon(#"hash_55ae1320dedb4542");
  time = getdvarfloat(@ "hash_2a372602724067ed", 10);
  players = function_c272a44d64505a88();

  foreach(player in players) {
    function_ede2b0eab20aeb98(player);

    if(!function_733680205629c9da(self, player)) {
      continue;
    }

    data = damage_utility::packdamagedata(self, player, 1, objweapon, "MOD_EXPLOSIVE", self, self.origin);
    player thread popcandy_apply_player(data, function_c4e1118de7da4ded(player));
    obituary(player, self, objweapon, "MOD_UNKNOWN", [self, player]);
    thread utility::callsharedfunc(#"analytics", #"hash_c7076e2f7f3569a0", {
      #victim: player, #attacker: self, #grenade: objweapon
    });
  }

  function_ec2518e8898e2e71(objweapon, 1);
}

function function_d498ae1c937fab66(target) {
  if(!isDefined(self.var_a5475175d0240e61)) {
    self.var_a5475175d0240e61 = [];
  }

  entitynum = target getentitynumber();
  lifeindex = self.matchdatalifeindex ?? 0;

  if(!isDefined(self.var_a5475175d0240e61[entitynum]) || self.var_a5475175d0240e61[entitynum] > lifeindex) {
    self.var_a5475175d0240e61[entitynum] = lifeindex;

    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      self thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](#"pop_candy_virus_player");
    }

    if(isDefined(self.super)) {
      if(!isDefined(self.super.hitcount)) {
        self.super.hitcount = 1;
      }

      self.super.hitcount++;
    }
  }
}

function popcandy_apply_player(data, overridetime) {
  data.victim notify(#"hash_e786c863bbdeaf26");
  data.victim endon(#"hash_e786c863bbdeaf26");
  data.victim endon(#"death_or_disconnect");
  data.victim endon(#"hash_d2be2c0c3eb0874f");
  var_7de6a2918859fc41 = getdvarfloat(@ "hash_ffb3f86c1ecd47d1", 0);
  data.victim thread popcandy_applyvirus(data.attacker);
  data.attacker thread function_d498ae1c937fab66(data.victim);
  gamescore::trackdebuffassist(data.attacker, data.victim, data.objweapon.basename);
  data.victim function_83ca8f5e4526d408();

  if(var_7de6a2918859fc41) {
    data.victim childthread function_b5e54cac92022e5(data.attacker);
  }

  if(getdvarint(@ "hash_37f09b615a8e10d8", 0)) {
    data.victim thread function_21dbcf66496ef918(data.attacker);
  }

  data.victim childthread function_36f6c85685b0397e();
  level thread battlechatter_mp::trysaylocalsound(data.attacker, #"bc_equipment_stuck_tracker");
  msg = function_d9e749ceccee7ec7(data, overridetime);

  if(isDefined(data.victim)) {
    if(player::isreallyalive(data.attacker)) {
      gamescore::untrackdebuffassist(data.attacker, data.victim, data.objweapon.basename);
    }
  }
}

function function_d9e749ceccee7ec7(data, overridetime) {
  data.victim endon(#"death_or_disconnect");
  level endon(#"game_ended");
  time = getdvarfloat(@ "hash_2a372602724067ed", 10);

  if(isDefined(overridetime)) {
    time = overridetime;
  }

  msg = utility::waittill_notify_or_timeout_return("pop_candy_cleared", time);
  return msg;
}

function function_c4e1118de7da4ded(victim) {
  defaulttime = getdvarfloat(@ "hash_2a372602724067ed", 10);
  return defaulttime;
}

function popcandy_applyvirus(attacker) {
  self notify(#"popcandy_applyvirus");
  self endon(#"popcandy_applyvirus");
  self endon(#"disconnect");

  if(isDefined(self.var_28aa1e3338af6677)) {
    function_3a9f599c88edadb1(5);
  }

  self setscriptablepartstate("pop_candy_state", "active");
  self.var_28aa1e3338af6677 = attacker;
  self.var_772d31b1e5e3ae57 = gettime();
  level thread battlechatter_mp::trysaylocalsound(self, #"bc_equipment_stuck_tracker_self");
  thread function_5effa0c04d386f55();
  msg = function_a2d4fb69740ce37e(attacker);
  reason = function_d481c91f3f44def3(msg);

  if(isDefined(self.var_28aa1e3338af6677)) {
    function_3a9f599c88edadb1(reason);
  }
}

function function_36f6c85685b0397e() {
  victimplayers = teams::getteamdata(self.team, "players");
  var_1b8737767e4a0b81 = victimplayers;

  foreach(player in victimplayers) {
    if(!function_733680205629c9da(self, player) || !isalive(player) || player br_public::isplayerinorgoingtogulag()) {
      filteredplayers = arrayremove(var_1b8737767e4a0b81, player);
    }
  }

  victimplayer = utility::get_array_of_closest(self.origin, filteredplayers, undefined, 3);
  level thread battlechatter_mp::trysaylocalsound(victimplayer, #"bc_equipment_stuck_tracker_hostile");
}

function function_2474953d766a5a02() {
  self endon(#"hash_e786c863bbdeaf26");
  self endon(#"death_or_disconnect");
  self endon(#"hash_f0959f09a0fa1c3f");
  self playsoundatviewheight(#"hash_e1352452c26377b2");
}

function function_5effa0c04d386f55() {
  self endon(#"hash_e786c863bbdeaf26");
  self endon(#"death_or_disconnect");
  self endon(#"hash_f0959f09a0fa1c3f");
  thread function_da29cab503317d66();
  thread function_776b19367cb1b5bb();
}

function function_776b19367cb1b5bb() {
  self endon(#"hash_e786c863bbdeaf26");
  self endon(#"death_or_disconnect");
  self endon(#"hash_f0959f09a0fa1c3f");

  while(true) {
    self playlocalsound(#"hash_f5c170361a455859");
    self playlocalsound(#"hash_d240d8065218778b");
    emp_debuff::play_scramble(2);
    self earthquakeforplayer(0.07, 1, self.origin, 2000);
    wait 1;

    if(emp_debuff::function_67d03d9afb12016d(2)) {
      emp_debuff::stop_scramble(2);
    }

    wait 1.8;
  }
}

function function_da29cab503317d66() {
  self endon(#"death_or_disconnect");
  sfxloop = spawn("script_origin", (0, 0, 0));
  sfxloop showonlytoplayer(self);
  sfxloop linkTo(self, "tag_origin", (0, 0, 50), (0, 0, 0));
  sfxloop endon(#"death");
  thread utility::delete_on_death(sfxloop);
  sfxloop playLoopSound(#"hash_9e62a55800be3a47");
  self waittill("stop sound" + #"hash_9e62a55800be3a47");
  sfxloop stoploopsound(#"hash_9e62a55800be3a47");
  sfxloop delete();
}

function function_3a9f599c88edadb1(reason) {
  if(isDefined(self)) {
    if(isPlayer(self)) {
      function_86f5fccb34f60fe9(reason);

      if(self.var_475b3adccf14b1f6) {
        function_b9cc2ed4ed9be7df();
      }

      if(isDefined(self getheldoffhand()) && self getheldoffhand().basename == "t10_walkie_pop_candy_gesture_wz") {
        self releaseoffhand();
      }

      thread utility::stop_loop_sound_on_entity(#"hash_9e62a55800be3a47");
      self.var_857192ff06cb8d = undefined;

      if(isDefined(self.var_c446d25f1a21d19d)) {
        objidpoolmanager::returnobjectiveid(self.var_c446d25f1a21d19d);
        objidpoolmanager::returnobjectiveid(self.var_e3cdc8fac28cc817);
      }

      if(isDefined(self.var_62e252050d3d0e00)) {
        self.var_62e252050d3d0e00 destroy();
      }

      if(emp_debuff::function_67d03d9afb12016d(2)) {
        emp_debuff::stop_scramble(2);
      }

      if(isDefined(self.var_d1ccdaf446b48c5c)) {
        level.var_656ae20c7105aaf8[self.var_d1ccdaf446b48c5c getentitynumber()] = undefined;
        self.var_d1ccdaf446b48c5c delete();
      }

      self.var_28aa1e3338af6677 = undefined;
      self.var_772d31b1e5e3ae57 = undefined;
      self.var_6884c7ea5e8d4f12 = undefined;
      self.var_64d6bcaa6fceffb = undefined;
      self.var_35f515a18a15eedb = undefined;
      self.var_475b3adccf14b1f6 = undefined;
      self.var_c446d25f1a21d19d = undefined;
      self.var_e3cdc8fac28cc817 = undefined;
      val::reset_all("pop_candy_removal");
      self.var_a2678850d4bd250a = gettime();
    }

    self playlocalsound(#"hash_cf0330b101033900");
    self setscriptablepartstate("pop_candy_state", "deactivated");

    if(reason == 2) {
      level thread battlechatter_mp::trysaylocalsound(self, #"bc_equipment_stuck_tracker_removed");
    }

    self notify("stop sound" + #"hash_9e62a55800be3a47");
    self notify(#"hash_f0959f09a0fa1c3f");
  }
}

function function_b5e54cac92022e5(attacker) {
  thread function_f88c605c64186b76();
  thread function_5e6b3bd38ee6fc28(attacker);
  function_57d1a6c2aa5619ee(attacker);
  thread function_69652ef37a4767ea(attacker);
}

function function_a2d4fb69740ce37e(attacker) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  childthread function_817ce3c3c95f1fe8();
  msg = utility::waittill_any_timeout(10, "popCandy_victimDeath", "pop_candy_virus_ended_early", "pop_candy_virus_emp", "jammer_ping_hidden_started");
  return msg;
}

function function_817ce3c3c95f1fe8() {
  self waittill(#"death");
  self notify(#"popCandy_victimDeath");
}

function function_83ca8f5e4526d408() {
  if(utility::issharedfuncdefined(#"game", #"requestobjectiveid")) {
    self.var_c446d25f1a21d19d = [[utility::getsharedfunc(#"game", #"requestobjectiveid")]](99);
    self.var_e3cdc8fac28cc817 = [[utility::getsharedfunc(#"game", #"requestobjectiveid")]](99);

    if(getdvarint(@ "hash_5cc63a8735deb30b", 0)) {
      function_a524a4547278290a(self.var_c446d25f1a21d19d, 0);
    }

    function_a524a4547278290a(self.var_e3cdc8fac28cc817, 1);
    thread function_ca63ba314f1fe013();
  }
}

function function_a524a4547278290a(objid, var_be871959ad0f20b4) {
  if(!(isDefined(self) && isDefined(objid)) || !objective_isValid(objid)) {
    return;
  }

  var_1cd2507cd336d3e3 = getdvarfloat(@ "hash_48c8c5b7939e8836", 1500) + 200;
  objstate = var_be871959ad0f20b4 ? "active" : "current";
  icon = var_be871959ad0f20b4 ? "ui_mp_br_icon_pop_candy_virus" : "ui_mp_br_icon_pop_candy_virus";
  showdistance = var_be871959ad0f20b4 ? var_1cd2507cd336d3e3 : var_1cd2507cd336d3e3;
  objidpoolmanager::objective_add_objective(objid, objstate, self.origin, icon, "icon_large");
  objidpoolmanager::objective_set_play_intro(objid, 0);
  objidpoolmanager::objective_set_play_outro(objid, 0);
  objective_settint(objid, 255, 25, 25);
  objective_setbackground(objid, 1);
  objective_setzoffset(objid, 85);
  function_2b8e3d3ae2a6414a(objid, 1);
  objective_setshowoncompass(objid, var_be871959ad0f20b4, 5);
  objective_setshowdistance(objid, int(showdistance));
  objective_setfadedisabled(objid, 1);
  objidpoolmanager::update_objective_onentity(objid, self);
  function_ac9886e0e2860e18(objid, var_1cd2507cd336d3e3 - 200, var_1cd2507cd336d3e3);
  objidpoolmanager::function_47538e88c008b84b(objid);
}

function function_ca63ba314f1fe013() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_f0959f09a0fa1c3f");
  self endon(#"hash_d2be2c0c3eb0874f");
  level endon(#"game_ended");
  var_1cd2507cd336d3e3 = getdvarfloat(@ "hash_48c8c5b7939e8836", 1500);
  playerstates = [];
  waittime = 1;

  while(true) {
    if(!(isDefined(self) && isDefined(self.var_c446d25f1a21d19d))) {
      break;
    }

    foreach(player in level.players) {
      if(player == self || !player_utility::playersareenemies(self, player)) {
        continue;
      }

      playerguid = utility::callsharedfunc(#"player", #"getplayerguid", player);
      distance = distance2d(self.origin, player.origin);

      if(distance <= var_1cd2507cd336d3e3) {
        if(!isDefined(playerstates[playerguid])) {
          playerstates[playerguid] = {
            #inview: 0, #inrange: 0
          };
        }

        waittime = distance < var_1cd2507cd336d3e3 ? distance < var_1cd2507cd336d3e3 * 0.3 ? 0.05 : distance < var_1cd2507cd336d3e3 * 0.7 ? 0.08 : 0.1 : (distance < var_1cd2507cd336d3e3 * 2 ? 1 : distance < var_1cd2507cd336d3e3 * 4 ? 2 : 3) + randomfloat(0.1);

        if(!playerstates[playerguid].inrange) {
          objidpoolmanager::objective_playermask_addshowplayer(self.var_e3cdc8fac28cc817, player);
          playerstates[playerguid].inrange = 1;
        }

        if(player function_54e47c731c391192(self)) {
          if(!playerstates[playerguid].inview) {
            objidpoolmanager::objective_playermask_addshowplayer(self.var_c446d25f1a21d19d, player);
            playerstates[playerguid].inview = 1;
          }
        } else if(playerstates[playerguid].inview) {
          objidpoolmanager::objective_playermask_hidefrom(self.var_c446d25f1a21d19d, player);
          playerstates[playerguid].inview = 0;
        }

        continue;
      }

      if(playerstates[playerguid] && playerstates[playerguid].inrange) {
        objidpoolmanager::objective_playermask_hidefrom(self.var_e3cdc8fac28cc817, player);
        playerstates[playerguid].inrange = 0;
      }
    }

    wait waittime;
  }
}

function function_54e47c731c391192(var_28bf6e85dc304b8f) {
  within_fov = utility::within_fov(self getEye(), self.angles, var_28bf6e85dc304b8f getEye(), cos(self playergetzoomfov()));

  if(!within_fov) {
    return false;
  }

  trace = trace::ray_trace(self getEye(), var_28bf6e85dc304b8f getEye());
  ray_trace_passed = trace["fraction"] > 0.9 || trace["entity"] === var_28bf6e85dc304b8f;
  return istrue(ray_trace_passed);
}

function function_a5d4f6cdab01d70b() {
  if(isDefined(self.super) && isDefined(self.super.hitcount)) {
    challenges::function_a0936b0e5b4550f3("equip_pop_candy", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), self.super.hitcount);
    self.super.hitcount = undefined;
  }

  self.var_a5475175d0240e61 = undefined;
  self notify(#"hash_d2be2c0c3eb0874f");
}

function function_f88c605c64186b76() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_f0959f09a0fa1c3f");
  self endon(#"hash_d2be2c0c3eb0874f");
  level endon(#"game_ended");

  if(!isDefined(self) || !player::isreallyalive(self)) {
    return;
  }

  hinttime = getdvarfloat(@ "hash_2a372602724067ed", 10);

  if(self usinggamepad()) {
    thread function_742b6da0743c06eb(&"wz_functionals/pop_candy_hold");
    return;
  }

  thread function_742b6da0743c06eb(&"wz_functionals/pop_candy_hold_kb");
}

function function_5e6b3bd38ee6fc28(attacker) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_f0959f09a0fa1c3f");
  self endon(#"hash_d2be2c0c3eb0874f");
  level endon(#"game_ended");
  self waittill(#"hash_c07161338c7356e7", var_5fb69c1c4d5967af, weapon);

  if(isPlayer(var_5fb69c1c4d5967af) && utility::issharedfuncdefined(#"player", #"doscoreevent")) {
    var_5fb69c1c4d5967af thread utility::callsharedfunc(#"player", #"doscoreevent", #"destroyed_equipment", weapon);
  }

  self notify(#"pop_candy_virus_emp");
}

function function_69652ef37a4767ea(attacker) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_f0959f09a0fa1c3f");
  self endon(#"pop_candy_virus_ended_early");
  level endon(#"game_ended");
  self.var_35f515a18a15eedb = 0;
  self.var_475b3adccf14b1f6 = 0;
  holdtime = getdvarfloat(@ "hash_7c7b1526bb05c131", 3);
  duration = getdvarfloat(@ "hash_2a372602724067ed", 10);
  speedscale = getdvarfloat(@ "hash_5abceda4251bf9c8", 0.6);

  if(getdvarint(@ "hash_37f09b615a8e10d8", 0) && isai(self)) {
    thread function_1a47dce94e38c345(holdtime, duration);
    return;
  }

  while(self.var_35f515a18a15eedb < holdtime + 0.35) {
    buttonpressed = self activatekeypressed();

    if(buttonpressed) {
      if(self.var_35f515a18a15eedb >= 0.35 && !self.var_475b3adccf14b1f6) {
        self giveandfireoffhand(makeweapon("t10_walkie_pop_candy_gesture_wz"));

        if(function_ed1c36b6501afd9c()) {
          function_b9cc2ed4ed9be7df();
          self.var_475b3adccf14b1f6 = 1;
          self.var_64d6bcaa6fceffb = 1;
          self setclientomnvar("ui_securing", 29);
          self notify(#"hash_4631059a85a2a652");
          self setscriptablepartstate("pop_candy_state", "removal");
          val::set_array("pop_candy_removal", ["usability"], 0);
          val::set("pop_candy_removal", "move_speed_scale", speedscale);
        }
      }

      if(self.var_475b3adccf14b1f6) {
        if(!function_ed1c36b6501afd9c() || function_ed1c36b6501afd9c() && self function_7d9f109338409783()) {
          function_a67c2ce48c75d52b();
        } else {
          progresspercentage = min((self.var_35f515a18a15eedb - 0.35) / holdtime, 1);
          self setclientomnvar("ui_securing_progress", progresspercentage);
        }
      }

      self.var_35f515a18a15eedb += level.framedurationseconds;
    } else if(!buttonpressed && self.var_475b3adccf14b1f6) {
      function_a67c2ce48c75d52b();
    }

    waitframe();
  }

  self notify(#"pop_candy_virus_ended_early");
}

function function_57d1a6c2aa5619ee(attacker) {
  origin = self.origin + anglesToForward(self.angles) * 10;
  self.var_d1ccdaf446b48c5c = spawn("script_origin", origin);
  self.var_d1ccdaf446b48c5c linkTo(self);
  self.var_d1ccdaf446b48c5c.trackedplayer = self;
  self.var_d1ccdaf446b48c5c.owner = attacker;
  self.var_d1ccdaf446b48c5c.team = attacker.team;

  if(!isDefined(level.trackers)) {
    level.var_656ae20c7105aaf8 = [];
  }

  level.var_656ae20c7105aaf8[self.var_d1ccdaf446b48c5c getentitynumber()] = self.var_d1ccdaf446b48c5c;
  self.var_d1ccdaf446b48c5c emp_debuff::set_apply_emp_callback(&function_e3b39f72b421c1a8);
  self.var_d1ccdaf446b48c5c utility::callsharedfunc(#"emp", #"setemp_applied_callback", &function_e3b39f72b421c1a8);
}

function function_e3b39f72b421c1a8(data) {
  self.trackedplayer notify(#"hash_c07161338c7356e7", data.attacker, data.objweapon);
}

function function_b9cc2ed4ed9be7df() {
  self setclientomnvar("ui_securing", 0);
  self setclientomnvar("ui_securing_progress", 0);
}

function function_742b6da0743c06eb(text, time) {
  self notify(#"hash_421b0334495ca7af");
  self endon(#"hash_421b0334495ca7af");
  self.var_62e252050d3d0e00 = hud_util::createfontstring("default", 1);
  self.var_62e252050d3d0e00 hud_util::setpoint("CENTER", undefined, 0, -90);
  self.var_62e252050d3d0e00 settext(text);
  self.var_62e252050d3d0e00.scramblerdisabled = 1;
}

function private function_a67c2ce48c75d52b() {
  self.var_475b3adccf14b1f6 = 0;
  self.var_35f515a18a15eedb = 0;
  function_b9cc2ed4ed9be7df();
  self notify(#"hash_fba5e0aba00ae29e");
  self setscriptablepartstate("pop_candy_state", "active");
  val::reset_all("pop_candy_removal");

  if(function_ed1c36b6501afd9c()) {
    self releaseoffhand();
  }

  wait 1;
}

function private function_d481c91f3f44def3(msg) {
  reason = -1;

  if(!isDefined(msg)) {
    return -1;
  }

  switch (msg) {
    case #"hash_d4dde12b38318c68":
      reason = 0;
      break;
    case #"hash_1be935e75103bbe8":
      reason = 0;
      break;
    case #"hash_d48c1f9eceb23eaf":
      reason = 2;
      break;
    case #"hash_a59d9599a7329fe1":
      reason = 3;
      break;
    case #"hash_4404ec5fa0a6ef01":
      reason = 4;
      break;
  }

  return reason;
}

function private function_c272a44d64505a88() {
  var_68096eadbbd30035 = getdvarint(@ "hash_1c125ba60e650e3", 3);
  radius = getdvarfloat(@ "hash_2c2f86c12d052853", 1500);
  height = getdvarfloat(@ "hash_6bcb94a5fd374f02", 4000);
  players = getplayersinradius(self.origin, radius, height, undefined, teams::getteamdata(self.team, "players"));
  filteredplayers = players;

  foreach(player in players) {
    if(!function_733680205629c9da(self, player)) {
      filteredplayers = arrayremove(filteredplayers, player);
    }
  }

  players = filteredplayers;

  if(var_68096eadbbd30035 > 0 && players.size > var_68096eadbbd30035) {
    players = utility::get_array_of_closest(self.origin, players, undefined, var_68096eadbbd30035);
  }

  return players;
}

function private function_6757db0d4993912e(players) {
  trackedteams = [];
  selectedplayers = [];

  foreach(player in players) {
    teamid = player.team;

    if(isDefined(trackedteams[teamid])) {
      continue;
    }

    var_1d4443a7cb2c7925 = function_9ce5f65c34a2639b(teamid, player);

    if(isDefined(var_1d4443a7cb2c7925)) {
      selectedplayers[selectedplayers.size] = var_1d4443a7cb2c7925;
      trackedteams[teamid] = 1;
    }
  }

  return selectedplayers;
}

function private function_9ce5f65c34a2639b(teamid, player) {
  team = teams::function_d032b36d01bbbab3(teamid, player.sessionsquadid);
  var_1d4443a7cb2c7925 = utility::array_random(team);
  return var_1d4443a7cb2c7925;
}

function private function_86f5fccb34f60fe9(reason) {
  if(!isDefined(self)) {
    return;
  }

  secondsaffected = isDefined(self.var_772d31b1e5e3ae57) ? int((gettime() - self.var_772d31b1e5e3ae57) / 1000) : 0;
  var_6884c7ea5e8d4f12 = istrue(self.var_6884c7ea5e8d4f12);
  var_6bcf4b42301d195e = istrue(self.var_64d6bcaa6fceffb);
  self dlog_recordplayerevent("dlog_event_pop_candy_end", ["seconds_affected", secondsaffected, "removal_reason", reason, "downed_by_pop_candy", var_6884c7ea5e8d4f12, "attempted_removal", var_6bcf4b42301d195e]);
}

function private function_ed1c36b6501afd9c() {
  currentoffhand = self getheldoffhand();
  return isDefined(currentoffhand) && currentoffhand.basename == "t10_walkie_pop_candy_gesture_wz";
}

function private function_ede2b0eab20aeb98(player) {
  if(self == player) {
    return;
  }

  if(player_utility::playersareenemies(self, player)) {
    level thread battlechatter_mp::trysaylocalsound(player, #"bc_fieldupgrade_incoming_pop_candy");
  }
}

function private function_ca3a49b985b3f353(data) {
  attacker = data.attacker;
  victim = data.victim;

  if(!isDefined(victim.var_28aa1e3338af6677) || !player_utility::playersareenemies(attacker, victim)) {
    return;
  }

  weaponobj = level.var_7a0204322ef07aac.objweapon ?? makeweapon(function_ef6d520550bbc418());
  attacker thread gamelogic_mp::threadedsetweaponstatbyname(weaponobj, 1, "buff_kills");
  victim thread gamelogic_mp::threadedsetweaponstatbyname(weaponobj, 1, "killed_while_debuffed_by");
}

function function_f7054d0660eed0d9(data) {
  attacker = data.attacker;
  victim = data.victim;

  if(!(isDefined(victim) && isDefined(victim.var_28aa1e3338af6677)) || !player_utility::playersareenemies(attacker, victim)) {
    return;
  }

  victim.var_6884c7ea5e8d4f12 = 1;
}

function private function_ef6d520550bbc418() {
  return level.var_7a0204322ef07aac.useweapon ?? "sat_pop_candy_wz";
}

function function_21dbcf66496ef918(attacker) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_f0959f09a0fa1c3f");
  self endon(#"hash_d2be2c0c3eb0874f");
  level endon(#"game_ended");
  starttime = gettime();
  duration = getdvarfloat(@ "hash_2a372602724067ed", 10);

  while(true) {
    var_1cd2507cd336d3e3 = getdvarfloat(@ "hash_48c8c5b7939e8836", 1500);
    color = (1, 0, 0);
    secondselapsed = (gettime() - starttime) / 1000;

    if(attacker function_54e47c731c391192(self)) {
      color = (0, 1, 0);
    }

    thread debug::drawsphere(self getEye() + (0, 0, 20), 8, 0.05, color);
    print3d(self getEye() + (0, 0, 30), duration - secondselapsed, color, 1, 1, 1, 1);
    cylinder(self.origin, self.origin + (0, 0, 2), var_1cd2507cd336d3e3, color, 1, 1);
    thread debug::drawline(self.origin, self.origin - (var_1cd2507cd336d3e3, 0, 0), 0.05, color);
    thread debug::drawline(self.origin, self.origin + (var_1cd2507cd336d3e3, 0, 0), 0.05, color);
    thread debug::drawline(self.origin, self.origin - (0, var_1cd2507cd336d3e3, 0), 0.05, color);
    thread debug::drawline(self.origin, self.origin + (0, var_1cd2507cd336d3e3, 0), 0.05, color);
    wait 0.05;
  }
}

function function_d2aa0f0a39eef36() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_f0959f09a0fa1c3f");
  self endon(#"hash_d2be2c0c3eb0874f");
  radius = getdvarfloat(@ "hash_2c2f86c12d052853", 1500);

  while(true) {
    cylinder(self.origin, self.origin + (0, 0, 2), radius, (0, 0, 1), 1, 1);
    wait 0.05;
  }
}

function function_1a47dce94e38c345(holdtime, duration) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_f0959f09a0fa1c3f");
  self endon(#"pop_candy_virus_ended_early");
  wait randomfloatrange(1, duration - holdtime);
  self.var_475b3adccf14b1f6 = 1;
  self giveandfireoffhand(makeweapon("<dev string:x24>"));
  self setscriptablepartstate("<dev string:x44>", "<dev string:x54>");
  wait holdtime;
  self releaseoffhand();
  self notify(#"pop_candy_virus_ended_early");
}

# /