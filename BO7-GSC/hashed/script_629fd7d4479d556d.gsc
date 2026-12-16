/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_629fd7d4479d556d.gsc
**********************************************/

#using script_3528d80049ffbcc0;
#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using script_56e2519a4d33f9a2;
#using script_5ad24b30e5045cbe;
#using script_6995a3eb7d571a9f;
#using script_7af4b8f37e520205;
#using script_7b1e082b2533e255;
#using script_86dd12fbdc320b2;
#using scripts\common\damage_tuning;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\weapon;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\entityheadicons;
#using scripts\mp\hud_util;
#using scripts\mp\vehicles\damage;

#namespace killstreak;

function hasplayerdiedwhileusingkillstreak(streakinfo) {
  return streakinfo.lifeid != killstreak_utility::getcurrentplayerlifeidforkillstreak();
}

function addtoactivekillstreaklist(streak, threatbiasgroup, owner, outline, teamheadicon, var_845024a5b0bb57cb, endnotifyoverride) {
  if(isstruct(streak)) {
    streakinfo = streak;
    streakname = streakinfo.streakname;
  } else {
    streakinfo = undefined;
    streakname = streak;
  }

  assert(isDefined(streakname), "<dev string:x24>");
  entnumber = self getentitynumber();

  if(isDefined(streakname)) {
    if(isremotekillstreak(streak) || self.remotekillstreak) {
      addtoremotekillstreaklist(entnumber);
      thread removefromremotekillstreaklistondeath(entnumber);
    }

    if(isuavkillstreak(streakname)) {
      addtouavlist(entnumber, owner);
      thread removefromuavlistondeath(entnumber, owner);
    } else if(isairstrikekillstreak(streakname)) {
      addtoairstrikelist(entnumber);
      thread removefromairstrikelistondeath(entnumber);
    } else if(islittlebirdkillstreak(streakname)) {
      addtolittlebirdlist(entnumber);
      thread removefromlittlebirdlistondeath(entnumber);
    } else if(ishelikillstreak(streakname)) {
      addtohelilist(entnumber);
      thread removefromhelilistondeath(entnumber);
    } else if(isturretkillstreak(streakname)) {
      addtoturretlist(entnumber);
      thread removefromturretlistondeathorcarry(entnumber);
    } else if(function_e8fd44aed0b7e44f(streakname)) {
      function_45a1150ecedbfbc3();
      thread function_80d7210dbee48d0a(entnumber);
    } else if(isprojectilekillstreak(streakname) || self.isprojectile) {
      addtoprojectilelist(entnumber);
      thread removefromprojectilelistondeath(entnumber);
    } else if(issupportdronekillstreak(streakname)) {
      addtosupportdronelist(entnumber);
      thread removefromsupportdronelistondeath(entnumber);
    } else if(isassaultdronekillstreak(streakname)) {
      addtoassaultdronelist(entnumber);
      thread removefromassaultdronelistondeath(entnumber);
    } else if(function_f2ba3c00491f1185(streakname)) {
      function_be0afefdd5f0b7a1(entnumber);
      thread function_c96d231cebe1c470(entnumber);
    } else {
      addtoplayerkillstreaklist(entnumber);
      thread removefromplayerkillstreaklistondeath(entnumber);
    }

    if(killstreak_shared::iskillstreaklockonable(streakname)) {
      function_80e13cda8d6717d7(1);
    }
  }

  level.activekillstreaks[entnumber] = self;
  level.activekillstreaks[entnumber].streakname = streakname;

  if(self.team) {
    if(!isDefined(level.var_d29307e7a921c9d3[self.team])) {
      level.var_d29307e7a921c9d3[self.team] = [];
    }

    level.var_d29307e7a921c9d3[self.team][entnumber] = self;
  }

  bundle = level.streakglobals.streakbundles[streakname];
  self.isairkillstreak = 0;

  if(isDefined(bundle.threatbiasgroupname)) {
    self.isairkillstreak = bundle.threatbiasgroupname == #"killstreak_air";
  } else {
    self.isairkillstreak = threatbiasgroup == "Killstreak_Air";
  }

  if(!bundle.var_590ce85b8bf088f9) {
    if(self.isairkillstreak) {
      self enableplayermarks(#"air_killstreak");
    } else {
      self enableplayermarks(#"killstreak");
    }

    if(level.teambased) {
      self filteroutplayermarks(owner.team);
    } else {
      self filteroutplayermarks(owner);
    }
  }

  if(outline && level.gamemodebundle.var_3b43279f885bc8f8 && !isDefined(self.outlineid)) {
    self.outlineid = outline::outlineenableforplayer(self, owner, "killstreak_own", "lowest");
    thread removeoutlineonnotify(self.outlineid, endnotifyoverride);
  }

  if(teamheadicon && !isDefined(self.headiconid)) {
    imageoverride = self.var_30656af96b2ac2a4.size > 0 ? bundle.buffedheadicon : undefined;
    self.headiconid = entityheadicons::setheadicon_killstreak(self, imageoverride);
    thread removeteamheadicononnotify(self.headiconid, endnotifyoverride);
  }

  thread function_80129b729abf4fed(streakname);
}

function function_80e13cda8d6717d7(var_35e325aa0f556986 = 1) {
  self.affectedbylockon = var_35e325aa0f556986;

  if(!var_35e325aa0f556986) {
    self notify(#"disable_lockon");
  }

  utility::callsharedfunc(#"flare_system", #"hash_58a53f4881a5cfa7", var_35e325aa0f556986);
}

function removeoutlineonnotify(outlineid, endnotifyoverride) {
  wait_array = ["death"];

  if(isDefined(endnotifyoverride)) {
    arraycombineunique(wait_array, endnotifyoverride);
  }

  utility::waittill_any_in_array_return_no_endon_death(wait_array);
  outline::outlinedisable(outlineid, self);

  if(self) {
    self.outlineid = undefined;
  }
}

function removeteamheadicononnotify(icon, endnotifyoverride) {
  if(!isDefined(endnotifyoverride)) {
    return;
  }

  if(isarray(endnotifyoverride)) {
    wait_array = endnotifyoverride;
  } else {
    wait_array = [endnotifyoverride];
  }

  utility::waittill_any_in_array_return_no_endon_death(wait_array);
  entityheadicons::setheadicon_deleteicon(icon);
}

function removefromactivekillstreaklist(entnumber) {
  level.activekillstreaks[entnumber] = undefined;

  if(self.team && level.var_d29307e7a921c9d3[self.team][entnumber]) {
    level.var_d29307e7a921c9d3[self.team][entnumber] = undefined;
  }
}

function function_5158f3269030d0fc(friendlyteam) {
  result = [];

  foreach(team, var_17b0586745d41556 in level.var_d29307e7a921c9d3) {
    if(team == friendlyteam) {
      continue;
    }

    foreach(ks in var_17b0586745d41556) {
      result[result.size] = ks;
    }
  }

  return result;
}

function activekillstreaklistcontains(entnumber) {
  if(!isDefined(level.activekillstreaks)) {
    return false;
  }

  return isDefined(level.activekillstreaks[entnumber]);
}

function addtoremotekillstreaklist(entnumber) {
  if(!isDefined(level.remotekillstreaks)) {
    level.remotekillstreaks = [];
  }

  level.remotekillstreaks[entnumber] = self;
}

function removefromremotekillstreaklistondeath(entnumber) {
  self waittill(#"death");
  function_e35316622279e7b3();
  level.remotekillstreaks[entnumber] = undefined;
}

function function_e35316622279e7b3() {
  if(self.var_37ea0fa5533244a1) {
    utility::waittill_notify_or_timeout("killstreak_end_active_state", 1.5);
  }
}

function addtouavlist(entnumber, owner) {
  if(!isDefined(level.uavmodels)) {
    level.uavmodels = [];
  }

  if(level.teambased) {
    if(level.var_f3d1cde89907a07a) {
      level.uavmodels[owner.sessionsquadid][level.uavmodels[owner.sessionsquadid].size] = self;
    } else {
      if(!isDefined(level.uavmodels[self.team])) {
        level.uavmodels[self.team] = [];
      }

      level.uavmodels[self.team][level.uavmodels[self.team].size] = self;
    }
  } else {
    level.uavmodels[self.owner.guid + "_" + gettime()] = self;
  }

  if(isDefined(self.owner)) {
    if(self.uavtype == "uav") {
      if(!isDefined(self.owner.activeuavcount)) {
        self.owner.activeuavcount = 0;
      }

      self.owner.activeuavcount += 1;
      return;
    }

    if(self.uavtype == "directional_uav") {
      self.owner.var_44f1c37319244499 = 1;
      return;
    }

    if(self.uavtype == "counter_uav") {
      self.owner.var_9605e867634181ab = 1;
    }
  }
}

function removefromuavlistondeath(entnumber, owner) {
  self waittill(#"death");

  if(isDefined(self.uavrig)) {
    self.uavrig delete();
  }

  if(level.teambased) {
    if(level.var_f3d1cde89907a07a) {
      level.uavmodels[owner.sessionsquadid] = function_5713d46873b29625(level.uavmodels[owner.sessionsquadid]);
    } else {
      level.uavmodels[self.team] = function_5713d46873b29625(level.uavmodels[self.team]);
    }
  } else {
    level.uavmodels = function_5713d46873b29625(level.uavmodels);
  }

  if(isDefined(self.owner)) {
    if(self.uavtype == "uav") {
      self.owner.activeuavcount -= 1;

      if(self.owner.activeuavcount <= 0) {
        self.owner.activeuavcount = undefined;
      }
    } else if(self.uavtype == "directional_uav") {
      self.owner.var_44f1c37319244499 = undefined;
    } else if(self.uavtype == "counter_uav") {
      self.owner.var_9605e867634181ab = undefined;
    }
  }

  removefromactivekillstreaklist(entnumber);

  if(isDefined(self)) {
    self delete();
  }

  level notify(#"uav_update");
}

function addtoairstrikelist(entnumber) {
  if(!isDefined(level.airstrikemodels)) {
    level.airstrikemodels = [];
  }

  level.airstrikemodels[entnumber] = self;
}

function removefromairstrikelistondeath(entnumber) {
  self waittill(#"death");
  level.airstrikemodels[entnumber] = undefined;
  removefromactivekillstreaklist(entnumber);
}

function addtolittlebirdlist(entnumber) {
  if(!isDefined(level.littlebirds)) {
    level.littlebirds = [];
  }

  level.littlebirds[entnumber] = self;
}

function removefromlittlebirdlistondeath(entnumber) {
  self waittill(#"death");
  level.littlebirds[entnumber] = undefined;
  removefromactivekillstreaklist(entnumber);
}

function addtohelilist(entnumber) {
  if(!isDefined(level.helis)) {
    level.helis = [];
  }

  level.helis[entnumber] = self;
}

function removefromhelilist(entnumber) {
  level.helis[entnumber] = undefined;
  removefromactivekillstreaklist(entnumber);
}

function removefromhelilistondeath(entnumber) {
  self waittill(#"death");
  level.helis[entnumber] = undefined;
  removefromactivekillstreaklist(entnumber);
}

function addtoturretlist(entnumber) {
  if(!isDefined(level.turrets)) {
    level.turrets = [];
  }

  level.turrets[entnumber] = self;
}

function removefromturretlistondeathorcarry(entnumber) {
  utility::waittill_any("death", "carried");
  level.turrets[entnumber] = undefined;
  removefromactivekillstreaklist(entnumber);
}

function function_45a1150ecedbfbc3() {
  weapon::registermine();
}

function function_80d7210dbee48d0a(entnumber) {
  self waittill(#"death");
  weapon::deregistermine();
  removefromactivekillstreaklist(entnumber);
}

function function_be0afefdd5f0b7a1(entnumber) {
  if(!isDefined(level.var_5e6217ef7ffd4108)) {
    level.var_5e6217ef7ffd4108 = [];
  }

  level.var_5e6217ef7ffd4108[entnumber] = self;
}

function function_c96d231cebe1c470(entnumber) {
  self waittill(#"death");
  level.var_5e6217ef7ffd4108[entnumber] = undefined;
  removefromactivekillstreaklist(entnumber);
}

function addtosupportdronelist(entnumber) {
  if(!isDefined(level.supportdrones)) {
    level.supportdrones = [];
  }

  level.supportdrones[entnumber] = self;
}

function removefromsupportdronelistondeath(entnumber) {
  self waittill(#"death");
  level.supportdrones[entnumber] = undefined;
  removefromactivekillstreaklist(entnumber);
}

function addtoassaultdronelist(entnumber) {
  if(!isDefined(level.assaultdrones)) {
    level.assaultdrones = [];
  }

  level.assaultdrones[entnumber] = self;
}

function removefromassaultdronelistondeath(entnumber) {
  self waittill(#"death");
  level.assaultdrones[entnumber] = undefined;
  removefromactivekillstreaklist(entnumber);
}

function addtoprojectilelist(entnumber) {
  if(!isDefined(level.projectilekillstreaks)) {
    level.projectilekillstreaks = [];
  }

  self.isprojectilekillstreak = 1;
  level.projectilekillstreaks[entnumber] = self;
}

function removefromprojectilelistondeath(entnumber) {
  self waittill(#"death");
  function_e35316622279e7b3();
  level.projectilekillstreaks[entnumber] = undefined;
  removefromactivekillstreaklist(entnumber);
}

function addtoplayerkillstreaklist(entnumber) {
  if(!isDefined(level.playerkillstreaks)) {
    level.playerkillstreaks = [];
  }

  level.playerkillstreaks[entnumber] = self;
}

function removefromplayerkillstreaklistondeath(entnumber) {
  self waittill(#"death");
  function_e35316622279e7b3();
  level.playerkillstreaks[entnumber] = undefined;
  removefromactivekillstreaklist(entnumber);
}

function setkillstreakcontrolpriority(owner, hintstring, hintdisplayfov, var_17fc8fec71a04755, hintrange, userange, usepriority, var_cd060c54b771be2f, hinticon) {
  self makeusable();

  if(isDefined(hinticon)) {
    self setCursorHint("HINT_BUTTON");
    self sethinticon(hinticon);
  } else {
    self setCursorHint("HINT_NOICON");
  }

  self sethintonobstruction("show");
  self setHintString(hintstring);
  self sethintdisplayfov(hintdisplayfov);
  self setusefov(var_17fc8fec71a04755);
  self sethintdisplayrange(hintrange);
  self setuserange(userange);
  self setuseholdduration("duration_short");

  if(!isDefined(usepriority)) {
    usepriority = -1;
  }

  self setusepriority(usepriority);
  level thread applyplayercontrolonconnect(self);

  foreach(player in level.players) {
    if(player == owner && !var_cd060c54b771be2f) {
      self enableplayeruse(player);
      continue;
    }

    self disableplayeruse(player);
  }
}

function applyplayercontrolonconnect(killstreakuseent) {
  killstreakuseent endon(#"death");
  level endon(#"game_ended");

  while(true) {
    level waittill(#"connected", player);
    killstreakuseent disableplayeruse(player);
  }
}

function applykillstreakplayeroutline(player, streakendnotify) {
  assert(isDefined(self.owner), "<dev string:x66>");
  assert(isDefined(self.team), "<dev string:xa0>");
  killstreakteam = self.team;
  killstreakowner = self.owner;
  hudoutlineasset = undefined;
  perkcheck = undefined;

  if(!player player::isreallyalive() || player.team == "spectator" || player.team == "codcaster") {
    return;
  }

  if(player == killstreakowner) {
    hudoutlineasset = "outlinefill_depth_cyan";
  } else if(player != killstreakowner) {
    if(level.teambased && player.team != killstreakteam || !level.teambased) {
      hudoutlineasset = "outlinefill_depth_orange";
      perkcheck = 1;
    } else {
      return;
    }
  }

  if(isDefined(hudoutlineasset)) {
    if(perkcheck) {
      if(isDefined(player.perks["specialty_noplayertarget"])) {
        return;
      }
    }

    id = outline::outlineenableforplayer(player, self.owner, hudoutlineasset, "killstreak");
    thread watchoutlineremoveonkillstreakend(id, player, streakendnotify);
    thread watchoutlineremoveonplayerend(id, player, streakendnotify);
  }
}

function watchoutlineremoveonkillstreakend(id, player, streakendnotify) {
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self waittill(streakendnotify);
  outline::outlinedisable(id, player);
}

function watchoutlineremoveonplayerend(id, player, streakendnotify) {
  self endon(streakendnotify);
  level endon(#"game_ended");
  player waittill(#"death_or_disconnect");
  outline::outlinedisable(id, player);
}

function getmodifieddamageusingdamagetuning(attacker, objweapon, mod, damageamount, maxhealth, var_20cb8f4e47f3353e, data) {
  modifieddamage = damage_tuning::getmodifieddamageusingdamagetuning(attacker, objweapon, mod, damageamount, maxhealth, var_20cb8f4e47f3353e, data);
  modifieddamage = damage::handleapdamage(objweapon, mod, modifieddamage, attacker);
  return modifieddamage;
}

function function_f779001cde237dc(weaponname, damagesize) {
  assert(damagesize == #"oneshot" || damagesize == #"large" || damagesize == #"medium" || damagesize == #"low" || damagesize == #"tick" || damagesize == #"donotregister");

  if(damagesize == #"donotregister") {
    return;
  }

  level.var_4ef5a6a094dcb0a0[weaponname] = damagesize;
}

function getmodifiedantikillstreakdamage(attacker, objweapon, meansofdeath, amount, maxhealth, divisorlrg, divisormed, divisorlow, divisormelee, divisortick, explodeoverride) {
  var_9bdf7cb3f330c64e = 0;
  var_41da35cb997c2cc0 = 0;

  if(isDefined(meansofdeath)) {
    switch (meansofdeath) {
      case #"hash_4fb186ef47273ade":
      case #"hash_5f1054c48d66fd1c":
      case #"hash_966768b3f0c94767":
        break;
      case #"hash_3c20f39c73a1422b":
      case #"hash_571e46e17a3cf2e3":
      case #"hash_66cb246f3e55fbe2":
      case #"hash_a5123f4d02745600":
      case #"hash_a86d8c43482948a4":
      case #"hash_a911a1880d996edb":
      case #"hash_c22b13f81bed11f0":
      case #"hash_d8646db4e6ee3658":
        var_41da35cb997c2cc0 = 1;
        break;
      default:
        break;
    }
  }

  if(var_41da35cb997c2cc0) {
    divisor = undefined;

    if(meansofdeath != "MOD_MELEE") {
      damagesize = undefined;

      if(isDefined(level.var_4ef5a6a094dcb0a0) && isDefined(objweapon)) {
        damagesize = level.var_4ef5a6a094dcb0a0[objweapon.basename];
      }

      if(!isDefined(damagesize) && isDefined(objweapon)) {
        switch (objweapon.basename) {
          case #"hash_48cc3a9a58208f82":
          case #"hash_85ea99fcbe4116a4":
          case #"hash_aae52fc2913829d0":
            damagesize = #"oneshot";
            break;
          case #"hash_3e782fd775b72022":
          case #"hash_a273a49e013eb008":
          case #"hash_e704ecf8710c6f57":
          case #"hash_c5c19fe9ae40cd0c":
          case #"hash_13608f01c909bed3":
          case #"hash_13a265ac820ea0df":
          case #"hash_4f9064f9a7a4b7d1":
          case #"hash_1a8f43f197f508a0":
          case #"hash_7917bb9ef2886e20":
          case #"hash_7a687f6a4d685110":
          case #"hash_c124ad09158500e9":
          case #"hash_1d6b88bde28b109a":
          case #"hash_fe08358bc8f9a34a":
          case #"hash_5c272c0617caebf0":
          case #"hash_1fa9e128f4c7b140":
          case #"hash_24936ab5bf8a0e20":
          case #"hash_5cbb3a1a84d47f1d":
          case #"hash_5e8f81314553dd36":
          case #"hash_7b6c28c7a47537b7":
          case #"hash_2f1a9d8e2f127205":
          case #"hash_a9e31b8ffd42a67b":
          case #"hash_a54e19ae2e8d865c":
          case #"hash_348ae4b5cc97ad79":
          case #"hash_3532a220183691a5":
          case #"hash_7de9687a97e62d93":
          case #"hash_f55c20924061bd15":
          case #"hash_6b9700922cc910a9":
          case #"hash_cb6c35c79573eb64":
            damagesize = #"large";
            break;
          case #"hash_79ee9dd492804fa":
          case #"hash_996455d7b14b362":
          case #"hash_fbca161190fca27d":
          case #"hash_fc4c0a8ee31549bb":
          case #"hash_12a2863ecf2eeecd":
          case #"hash_fd76dc693da26245":
          case #"hash_fd79e0693da4a728":
          case #"hash_1ba6982534c8d1d6":
          case #"hash_1cb3f2dbe85b8540":
          case #"hash_1ee2bbd1bc80ea9a":
          case #"hash_254b6e155434f84d":
          case #"hash_259ae6e25d936c3e":
          case #"hash_25fc06d658620968":
          case #"hash_2654d1bcc59b62b6":
          case #"hash_3226ebed78234b14":
          case #"hash_33aef56fb95396fd":
          case #"hash_359ac460bda5f9b8":
          case #"hash_3f2944fd91792508":
          case #"hash_471c36daeb2a655a":
          case #"hash_4e213f6d3f76b400":
          case #"hash_4fd5d83c1a7f06a7":
          case #"hash_51f4f5345b01f136":
          case #"hash_62a9688b69906271":
          case #"hash_6ac8f418ee829465":
          case #"hash_708fb6e22f87a3a4":
          case #"hash_73b4956c8f4b5217":
          case #"hash_82a5b9368f3f35ae":
          case #"hash_78ee9dd491b3907":
          case #"hash_91a48ebfd2d03a40":
          case #"hash_9386cafe3d8d6d59":
          case #"hash_9f73f49d822d9acc":
          case #"hash_a0bfc30978e56904":
          case #"hash_a622e958420b92a0":
          case #"hash_a9e5050965551dca":
          case #"hash_acaf314732f4c8e4":
          case #"hash_aef479d2af969a2d":
          case #"hash_af540b603005b109":
          case #"hash_af7c176030248498":
          case #"hash_b1d4d0d68c2b0c0f":
          case #"hash_b4fb660fd7773831":
          case #"hash_bac656916e53b91c":
          case #"hash_badacfdae124cc01":
          case #"hash_c6ea1214797e3ea1":
          case #"hash_cd6b1f03c24c25ff":
          case #"hash_cf8515f17748a7d2":
          case #"hash_d1ffad9819388638":
          case #"hash_d30fa952a74e1642":
          case #"hash_d4532f8e0fa86548":
          case #"hash_d7f368cf53337cfd":
          case #"hash_892911bfe6164871":
          case #"hash_e7af9caef1aa7899":
          case #"hash_e9ee40174ddfa406":
          case #"hash_ec580a77ee20c7bd":
          case #"hash_edf51f8e5118b630":
          case #"hash_ee243b8e513db31d":
          case #"hash_f003a3dc14dbdf3f":
          case #"hash_f5f81c45da642380":
          case #"hash_f816d2efb1dcbed0":
            damagesize = #"medium";
            break;
          case #"hash_e5bd5c73b30f4a5":
          case #"hash_17c70dc48424ba92":
          case #"hash_1a9da8a4fac9fde4":
          case #"hash_81d0787e9a579f3c":
          case #"hash_d30bcd7e470500f3":
          case #"hash_6a2e4f9c54756dc7":
          case #"hash_d6565ec12efca627":
          case #"hash_996849dc6e47c18f":
          case #"hash_dd4d572af14a12c2":
          case #"hash_e36b3928a0e518fa":
          case #"hash_6547ec525f1340da":
          case #"hash_8c12df11df01f306":
          case #"hash_56ee829cc162271a":
          case #"hash_c3639c6f29cf149a":
          case #"hash_c4b9b21ecac2ced4":
          case #"hash_1e6ad4ef0904a0f1":
          case #"hash_5e4ccaa178cac19c":
          case #"hash_4b87af60037f526f":
          case #"hash_435258fc47768fa7":
          case #"hash_cce14c95e4764532":
          case #"hash_a009d256608f52ce":
          case #"hash_ca48d454faafb042":
            damagesize = #"low";
            break;
          case #"hash_104394c101679f9e":
          case #"hash_a49fac234083ff01":
          case #"hash_d78eda24c2fd8252":
          case #"hash_b8c7008e1d8543df":
          case #"hash_4c7de5619284e175":
          case #"hash_8fd6158eb96a1f15":
            damagesize = #"tick";
            break;
        }
      }
    } else {
      damagesize = #"melee";
    }

    if(isDefined(damagesize)) {
      if(damagesize == #"oneshot") {
        self.largeprojectiledamage = 1;
        self.killoneshot = 1;
        divisor = 1;
      } else if(damagesize == #"large") {
        self.largeprojectiledamage = 1;
        divisor = divisorlrg;
      } else if(damagesize == #"medium") {
        self.largeprojectiledamage = 1;
        divisor = divisormed;
      } else if(damagesize == #"low") {
        self.largeprojectiledamage = 0;
        divisor = divisorlow;
      } else if(damagesize == #"tick") {
        self.largeprojectiledamage = 0;
        divisor = divisortick;
      } else if(damagesize == #"melee") {
        self.largeprojectiledamage = 0;
        divisor = divisormelee;
      }
    }

    if(divisor) {
      assert(isDefined(maxhealth), "<dev string:xd9>");
    }

    if(isDefined(divisor) && isDefined(maxhealth)) {
      amount = ceil(maxhealth / divisor);
      var_9bdf7cb3f330c64e = 1;
    }
  }

  if(isDefined(explodeoverride)) {
    self.largeprojectiledamage = explodeoverride;
  }

  var_215f461ee332af42 = 0;

  var_215f461ee332af42 = getdvarint(@ "hash_10368af4dee3ba2c", 0);

  if(!var_9bdf7cb3f330c64e && isDefined(objweapon)) {
    amount = damage::handleshotgundamage(objweapon, meansofdeath, amount);
    amount = damage::handleapdamage(objweapon, meansofdeath, amount, attacker);
    amount = damage::function_a8689e5a2448ca1(amount, objweapon, attacker, meansofdeath);
    amount = damage::function_8280f3321b0c7d40(amount, objweapon, attacker);
  }

  if(isDefined(attacker) && isDefined(self.owner) && !var_215f461ee332af42) {
    if(isDefined(attacker.owner)) {
      attacker = attacker.owner;
    }

    if(attacker == self.owner && !self.killoneshot) {
      amount = ceil(amount / 2);
    }
  }

  return int(amount);
}

function nulldamagecheck(attacker) {
  return attacker == self.owner;
}

function dodamagetokillstreak(damage, attacker, inflictor, victimteam, sourceorigin, meansofdeath, weaponname) {
  direction_vec = (0, 0, 0);
  point = (0, 0, 0);
  angles = (0, 0, 0);
  normal = (0, 0, 0);
  modelname = "";
  tagname = "";
  partname = "";
  idflags = undefined;

  if(isDefined(victimteam)) {
    if(level.teambased) {
      if(!entity::isvalidteamtarget(attacker, victimteam, self)) {
        return;
      }
    } else if(!entity::isvalidffatarget(attacker, victimteam, self)) {
      return;
    }
  }

  if(isagent(self)) {
    self dodamage(damage, sourceorigin, attacker, inflictor, meansofdeath, weaponname);
    return;
  }

  if(vehicle::is_vehicle()) {
    self dodamage(damage, sourceorigin, attacker, inflictor, meansofdeath, weaponname);
    return;
  }

  weapon = makeweaponfromstring(weaponname);
  self notify(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, weapon, sourceorigin, angles, normal, inflictor);
}

function playdlightfx(posoffset, angleoffset) {
  self endon(#"death");

  if(!isDefined(posoffset)) {
    posoffset = (0, 0, 0);
  }

  if(!isDefined(angleoffset)) {
    angleoffset = (0, 0, 0);
  }

  dlightfx = utility::getfx("dlight_large");

  if(self.isairdrop) {
    dlightfx = utility::getfx("dlight_small");
  }

  self.fxdlightent = spawn("script_model", self.origin);
  self.fxdlightent setModel("tag_origin");
  self.fxdlightent linkTo(self, "tag_origin", posoffset, angleoffset);
  self.fxdlightent thread deleteonparentdeath(self);
  wait 0.1;
  playFXOnTag(dlightfx, self.fxdlightent, "tag_origin");
}

function deleteonparentdeath(parent) {
  self endon(#"death");
  parent waittill(#"death");

  if(isDefined(self)) {
    self delete();
  }
}

function isaffectedbyblindeye(killstreakname) {
  switch (killstreakname) {
    case #"hash_576b868dbf9eab17":
    case #"hash_8b0d967838e55b97":
      return true;
  }

  return false;
}

function function_7acb73c1355e75ce(attacker, killstreakowner, killstreakinfo) {
  victim = self;

  if(!isDefined(victim)) {
    return;
  }

  if(!isDefined(killstreakowner)) {
    return;
  }

  if(!isDefined(killstreakinfo)) {
    return;
  }

  if(!isDefined(damage::_validateattacker(attacker))) {
    return;
  }

  victim_team = victim.team ?? victim.agentteam;
  var_5a3cfe554c96d512 = victim_team == attacker.team;

  if(var_5a3cfe554c96d512) {
    return;
  }

  if(attacker == killstreakowner) {
    if(!isDefined(killstreakinfo.debuffkills)) {
      killstreakinfo.debuffkills = 0;
    }

    killstreakinfo.debuffkills++;
    return;
  }

  if(attacker.team == killstreakowner.team) {
    if(!isDefined(killstreakinfo.debuffAssists)) {
      killstreakinfo.debuffAssists = 0;
    }

    killstreakinfo.debuffAssists++;
  }
}

function function_b700fb2ad0fa69e9(victim, var_9e937bb145d126d3, killstreakinfo) {
  if(!isDefined(victim)) {
    return;
  }

  if(!isDefined(var_9e937bb145d126d3)) {
    return;
  }

  if(!isDefined(killstreakinfo)) {
    return;
  }

  victim_team = victim.team ?? victim.agentteam;
  var_5a3cfe554c96d512 = victim_team == var_9e937bb145d126d3.team;

  if(var_5a3cfe554c96d512) {
    return;
  }

  if(!isDefined(killstreakinfo.destructions)) {
    killstreakinfo.destructions = 0;
  }

  killstreakinfo.destructions++;
}

function watchsupertrophynotify(owner) {
  owner endon(#"disconnect");
  self endon(#"explode");

  while(true) {
    owner waittill(#"hash_e48f56f6b662855f", trophyowner, trophyweaponname, targetweaponname, targetorigin, targetangles);

    if(targetweaponname != self.weapon_name) {
      continue;
    }

    owner damagefeedback::updatedamagefeedback("");
    break;
  }
}

function watchhostmigrationlifetime(var_7e6667fe856c7a51, lifetime, lifetimefunc) {
  if(var_7e6667fe856c7a51 != "death") {
    self endon(#"death");
  }

  self endon(var_7e6667fe856c7a51);
  level endon(#"game_ended");
  startinglifetime = gettime() + int(lifetime * 1000);
  level waittill(#"host_migration_begin");
  self notify(#"hash_c57511ed0c340dae");
  hoststarttime = gettime();
  remaininglifetime = startinglifetime - hoststarttime;
  level waittill(#"host_migration_end");
  hostendtime = gettime();
  newtime = hostendtime + remaininglifetime;
  remaininglifetime /= 1000;

  if(isDefined(self.streakname) && killstreak_utility::isridekillstreak(self.streakname)) {
    self.owner setclientomnvar("ui_killstreak_countdown", newtime);
  }

  self[[lifetimefunc]](remaininglifetime);
}

function getenemytargets(owner) {
  enemytargets = [];

  foreach(player in level.players) {
    if(owner player_utility::isenemy(player)) {
      enemytargets[enemytargets.size] = player;
    }
  }

  return enemytargets;
}

function _beginlocationselection(streakname, selectortype, var_fcc5b8f63709e0ee, size) {
  self beginlocationselection(selectortype, var_fcc5b8f63709e0ee, "circle_marker", size);
  self.selectinglocation = 1;
  self setblurforplayer(10.3, 0.3);
  thread endselectiononaction("cancel_location");
  thread endselectiononaction("death");
  thread endselectiononaction("disconnect");
  thread endselectiononaction("used");
  thread endselectiononaction("weapon_change");
  self endon(#"hash_de79ac7f3d2be058");
  thread endselectiononendgame();

  if(isDefined(streakname) && self.team != "spectator" && self.team != "codcaster") {
    if(isDefined(self.streakmsg)) {
      self.streakmsg destroy();
    }

    if(self issplitscreenplayer()) {
      self.streakmsg = hud_util::createfontstring("default", 1.3);
      self.streakmsg hud_util::setpoint("CENTER", "CENTER", 0, -98);
      return;
    }

    self.streakmsg = hud_util::createfontstring("default", 1.6);
    self.streakmsg hud_util::setpoint("CENTER", "CENTER", 0, -190);
  }
}

function stoplocationselection(disconnected, reason = "generic") {
  if(!disconnected) {
    self setblurforplayer(0, 0.3);
    self endlocationselection();
    self.selectinglocation = undefined;

    if(isDefined(self.streakmsg)) {
      self.streakmsg destroy();
    }
  }

  self notify(#"hash_de79ac7f3d2be058", reason);
}

function endselectiononaction(waitfor) {
  self endon(#"hash_de79ac7f3d2be058");
  self waittill(waitfor);
  thread stoplocationselection(waitfor == "disconnect", waitfor);
}

function endselectiononendgame() {
  self endon(#"hash_de79ac7f3d2be058");
  level waittill(#"game_ended");
  thread stoplocationselection(0, "end_game");
}

function streakshouldchain(streakname) {
  var_b91de1d16961c644 = killstreaks::calcstreakcost(streakname);
  nextstreakname = killstreaks::getnextstreakname();
  nextstreakcost = killstreaks::calcstreakcost(nextstreakname);
  return var_b91de1d16961c644 < nextstreakcost;
}

function streakcheckistargetindoors(targetpos, ignorelist) {
  isindoors = 0;
  contents = trace::create_contents(0, 1, 0, 1, 1, 0);

  if(!trace::ray_trace_passed(targetpos, targetpos + (0, 0, 10000), ignorelist, contents)) {
    isindoors = 1;
  }

  return isindoors;
}

function function_e8fd44aed0b7e44f(streakname) {
  var_e8fd44aed0b7e44f = 0;

  switch (streakname) {
    case #"hash_472d8b6c2f51a9c8":
    case #"hash_4d35eb58f9d545f0":
      var_e8fd44aed0b7e44f = 1;
      break;
  }

  return var_e8fd44aed0b7e44f;
}

function isremotekillstreak(streak) {
  if(isstring(streak)) {
    bundle = level.streakglobals.streakbundles[streak];

    if(isDefined(bundle) && bundle.isremotekillstreak) {
      return 1;
    }
  }

  if(isstruct(streak)) {
    return streak.bundle.isremotekillstreak;
  }

  streakname = streak;

  if(!isDefined(streakname)) {
    return 0;
  }

  remotekillstreak = 0;

  switch (streakname) {
    case #"hash_1b2a5d618e12f1c":
    case #"hash_11368ff3af541278":
    case #"hash_1fd582647e25c2c1":
    case #"hash_28d0236400e33fd0":
    case #"hash_3188799009d92bfe":
    case #"hash_349713b5ad494dda":
    case #"hash_363a333139801cbd":
    case #"hash_3cf911edc78eff33":
    case #"hash_413c38e72fe8b5bf":
    case #"hash_568092dc521d2e1d":
    case #"hash_59aa7e461fc04a44":
    case #"hash_76e78a4e69f5d4f7":
    case #"hash_9e36e3bd3a9dd00d":
    case #"hash_ab5712e297cd430e":
    case #"hash_bc14c03f08cfdfbd":
    case #"hash_c45eaeb429cf1944":
    case #"hash_cf0ef5bef19a311b":
      remotekillstreak = 1;
      break;
  }

  return remotekillstreak;
}

function isuavkillstreak(streakname) {
  isuav = 0;

  switch (streakname) {
    case #"hash_10e585c25e7e9f60":
    case #"hash_634b246c3da5c56f":
    case #"hash_e171e5b86ef0a4cc":
    case #"hash_e51f2e3d5cdd8ed8":
      isuav = 1;
      break;
  }

  return isuav;
}

function isairstrikekillstreak(streakname) {
  isairstrike = 0;

  switch (streakname) {
    case #"hash_195360490caa3220":
    case #"hash_413c38e72fe8b5bf":
    case #"hash_4220be38a5f150b8":
    case #"hash_568092dc521d2e1d":
    case #"hash_62810d05099e0103":
    case #"hash_7a687f6a4d685110":
    case #"hash_8c766d6477287bb6":
    case #"hash_a1031216158c7882":
    case #"hash_b161e185f1b8e117":
      isairstrike = 1;
      break;
  }

  return isairstrike;
}

function islittlebirdkillstreak(streakname) {
  islittlebird = 0;

  switch (streakname) {
    case #"hash_2289ec11d77bce8f":
    case #"hash_56979e0566996b2e":
      islittlebird = 1;
      break;
  }

  return islittlebird;
}

function ishelikillstreak(streakname) {
  isheli = 0;

  switch (streakname) {
    case #"hash_bf2f9adbd2b41d5":
    case #"hash_349713b5ad494dda":
    case #"hash_363a333139801cbd":
    case #"hash_887ad77192b9c4fb":
    case #"hash_c45eaeb429cf1944":
      isheli = 1;
      break;
  }

  return isheli;
}

function isturretkillstreak(streakname) {
  isturret = 0;

  switch (streakname) {
    case #"hash_ca256b5fd9d5adf":
    case #"hash_19dd9a3a4147e09e":
    case #"hash_4d5aa76e8707f47b":
    case #"hash_52d9b7ed584bec3e":
    case #"hash_ab5712e297cd430e":
    case #"hash_b571a6187bf67f9e":
    case #"hash_bf9dfeadd230a5a9":
      isturret = 1;
      break;
  }

  return isturret;
}

function isprojectilekillstreak(streakname) {
  isprojectile = 0;

  switch (streakname) {
    case #"hash_28d0236400e33fd0":
    case #"hash_568092dc521d2e1d":
    case #"hash_6362d6aae3e5a62e":
    case #"hash_7a687f6a4d685110":
    case #"hash_b4ac3581c343a029":
      isprojectile = 1;
      break;
  }

  return isprojectile;
}

function issupportdronekillstreak(streakname) {
  var_1267f0672e65bc29 = 0;

  switch (streakname) {
    case #"hash_27002778019fb447":
    case #"hash_e40585107590f016":
      var_1267f0672e65bc29 = 1;
      break;
  }

  return var_1267f0672e65bc29;
}

function function_17736ca3e3ad4382(streakname) {
  if(!streakname) {
    return 0;
  }

  switch (streakname) {
    case #"hash_8ef5b52c9e784884":
    case #"hash_e40585107590f016":
      return 1;
    default:
      return 0;
  }
}

function isassaultdronekillstreak(streakname) {
  isassaultdrone = 0;

  switch (streakname) {
    case #"hash_9e36e3bd3a9dd00d":
    case #"hash_cf0ef5bef19a311b":
      isassaultdrone = 1;
      break;
  }

  return isassaultdrone;
}

function iscarepackage(ent) {
  return ent.id == "care_package";
}

function function_2512509a946854ce() {
  return isjuggernaut() || function_27766a07ce1d112a();
}

function isjuggernaut() {
  return istrue(self.isjuggernaut);
}

function function_27766a07ce1d112a() {
  return isDefined(self.var_3743638e74262366);
}

function function_e39ecdb6e8092826() {
  return istrue(self.var_e39ecdb6e8092826);
}

function function_f2ba3c00491f1185(streakname) {
  if(!isai(self)) {
    return false;
  }

  return streakname == "dawg";
}

function isflyingkillstreak(streakname) {
  switch (streakname) {
    case #"hash_13353c75b92b3fcc":
    case #"hash_26a12ee6db5cd83c":
    case #"hash_2916b409ed596650":
    case #"hash_413c38e72fe8b5bf":
    case #"hash_56979e0566996b2e":
    case #"hash_8c766d6477287bb6":
    case #"hash_d5cb9b4efa4e54b6":
    case #"hash_ea61c6ba128ead64":
      return 1;
    default:
      return 0;
  }
}

function function_d0ba5a46af5ef559(streakname) {
  bundle = function_85b2d8e857ab4898(streakname);

  if(!bundle) {
    return false;
  }

  cost = bundle.kills;

  if(level.gamemodebundle.var_ca28d6ea31f4a5cd) {
    streaktype = killstreaks::function_1af62c6d1c8f5668();
    cost = getscriptbundlefieldvalue(bundle.var_d80db24c90d421fb, streaktype.var_b4f65a426c8f35fc);
  } else if(isDefined(self.perks["specialty_killstreak_to_scorestreak"]) && streakname != "nuke") {
    cost = bundle.scorecost;
  } else if(isDefined(self.perks["specialty_support_killstreaks"])) {
    cost = bundle.supportcost;
  }

  return cost ?? 0;
}

function function_5dc4f0799a3948b8(streakname, cost) {
  if(isDefined(level.var_dc0f8343f76888b8.overrides)) {
    foreach(override in level.var_dc0f8343f76888b8.overrides) {
      if(streakname == override.ref && isDefined(override.cost)) {
        return override.cost;
      }
    }
  }

  if(isDefined(self.var_9dd169071832cb54[streakname])) {
    foreach(value in self.var_9dd169071832cb54[streakname].values) {
      if(value < cost) {
        cost = value;
      }
    }
  }

  if(isDefined(self.perks["specialty_hardline"]) && cost > 0) {
    if(isDefined(self.var_c81ed234731dd25a) && arraycontains(self.var_c81ed234731dd25a, streakname)) {
      if(cost && getdvarfloat(@ "hash_43017d2e803cc731", 1) != 1) {
        cost = function_59f83d347c4e3afd(cost);
      }

      return cost;
    }

    if(isDefined(self.perks["specialty_killstreak_to_scorestreak"])) {
      if(arraycontains(getarraykeys(self.var_897084b42d897956), streakname)) {
        cost = self.var_897084b42d897956[streakname];
      }
    } else if(arraycontains(getarraykeys(self.var_a336e68c123b86b2), streakname)) {
      cost = self.var_a336e68c123b86b2[streakname];
    }
  }

  if(cost && getdvarfloat(@ "hash_43017d2e803cc731", 1) != 1) {
    cost = function_59f83d347c4e3afd(cost);
  }

  return cost;
}

function private function_59f83d347c4e3afd(cost) {
  if(isDefined(self.perks["specialty_killstreak_to_scorestreak"])) {
    return max(10, int(round(getdvarfloat(@ "hash_43017d2e803cc731", 1) * cost * 0.1)) * 10);
  }

  return max(1, int(getdvarfloat(@ "hash_43017d2e803cc731", 1) * cost));
}

function getkillstreakoverheadicon(streakname) {
  bundle = level.streakglobals.streakbundles[streakname];

  if(!isDefined(bundle)) {
    return "";
  }

  return bundle.overheadicon ?? "";
}

function function_debef5ec569c4557(streakname) {
  bundle = level.streakglobals.streakbundles[streakname];

  if(!isDefined(bundle)) {
    return false;
  }

  return istrue(bundle.var_108bb2cc215e8361);
}

function currentactivevehiclecount(extra = 0) {
  count = extra;

  if(isDefined(level.helis)) {
    count += level.helis.size;
  }

  if(isDefined(level.littlebirds)) {
    count += level.littlebirds.size;
  }

  if(isDefined(level.ugvs)) {
    count += level.ugvs.size;
  }

  if(isDefined(level.bradley) && isDefined(level.bradley.vehicles)) {
    count += level.bradley.size;
  }

  if(isDefined(level.supportdrones)) {
    count += level.supportdrones.size;
  }

  if(isDefined(level.assaultdrones)) {
    count += level.assaultdrones.size;
  }

  return count;
}

function maxvehiclesallowed() {
  return 16;
}

function fauxvehiclecount() {
  return level.fauxvehiclecount;
}

function incrementfauxvehiclecount(value) {
  if(!isDefined(value)) {
    level.fauxvehiclecount++;
    return;
  }

  level.fauxvehiclecount += value;
}

function decrementfauxvehiclecount(value) {
  if(!isDefined(value)) {
    level.fauxvehiclecount--;
  } else {
    level.fauxvehiclecount -= value;
  }

  if(level.fauxvehiclecount < 0) {
    level.fauxvehiclecount = 0;
  }
}

function isassaultkillstreak(refstring) {
  switch (refstring) {
    case #"hash_26a12ee6db5cd83c":
    case #"hash_634b246c3da5c56f":
    case #"hash_e171e5b86ef0a4cc":
      return 1;
    default:
      return 0;
  }
}

function isresourcekillstreak(refstring) {
  switch (refstring) {
    case #"hash_155f01fe111e3395":
    case #"hash_283643e4f79541f8":
    case #"hash_36653f7e35d0878d":
    case #"hash_6969314db2c192ea":
    case #"hash_c244f66a067b8deb":
    case #"hash_c72f9e2dc5fac20b":
      return 1;
    default:
      return 0;
  }
}

function issupportkillstreak(refstring) {
  return false;
}

function isspecialistkillstreak(refstring) {
  return false;
}

function gethelipilotmeshoffset() {
  return (0, 0, 5000);
}

function gethelipilottraceoffset() {
  return (0, 0, 2500);
}

function isnavmeshkillstreak(streakname) {
  requiresnavmesh = 0;
  return requiresnavmesh;
}

function iscontrollingproxyagent() {
  if(isalive(self.playerproxyagent)) {
    return true;
  }

  return false;
}

function killshouldaddtokillstreak(objweapon) {
  if(isbrgamemode()) {
    return true;
  }

  if(isDefined(self.perks["specialty_explosivebullets"])) {
    return false;
  }

  if(weapon::iskillstreakweapon(objweapon.basename) && !weapon::function_1344ad15d2d7bd21(objweapon.basename)) {
    return false;
  }

  if(level.var_4ee6fb337a3c7ac[objweapon.basename]) {
    return false;
  }

  if(!points::function_1e926c5e888a364b(objweapon)) {
    return false;
  }

  return true;
}

function getairdropcrates() {
  if(isDefined(level.cratedata)) {
    return level.cratedata.crates;
  }

  return [];
}

function getnumairdropcrates() {
  if(isDefined(level.cratedata)) {
    return level.cratedata.crates.size;
  }

  return 0;
}

function attackerinremotekillstreak() {
  if(!self) {
    return false;
  }

  if(self == level.gunshipplayer) {
    return true;
  }

  if(self == level.chopper.gunner) {
    return true;
  }

  if(self.using_remote_tank) {
    return true;
  }

  return false;
}

function killstreak_make_vehicle(streakname, scorepopup, vodestroyed, destroyedsplash) {
  self.vehiclename = streakname;
  self.scorepopup = scorepopup;
  self.vodestroyed = vodestroyed;
  self.destroyedsplash = destroyedsplash;
  self enableplayermarks(#"killstreak");

  if(level.teambased) {
    self filteroutplayermarks(self.team);
  } else {
    self filteroutplayermarks(self.owner);
  }

  vehicle_damage::get_vehicle_mod_damage_data(streakname, 1);
}

function killstreak_vehicle_callback_init() {
  if(!level.kscallbackinitcomplete) {
    level.kscallbackinitcomplete = 1;
    level.kspremoddamagecallback = &killstreak_pre_mod_damage_callback;
    level.kspostmoddamagecallback = &killstreak_post_mod_damage_callback;
    level.ksdeathcallback = &killstreak_death_callback;
  }
}

function killstreak_pre_mod_damage_callback(data) {
  damage = data.damage;
  attacker = data.attacker;

  if(!self.killoneshot && !self.debugdamage && data.meansofdeath != "MOD_CRUSH") {
    if(attacker == self.owner) {
      damage = int(ceil(damage * 0.5));
    }

    data.damage = damage;
  }

  shouldcontinue = 1;
  premoddamagecallback = self.kspremoddamagecallback;

  if(isDefined(premoddamagecallback)) {
    shouldcontinue = self[[premoddamagecallback]](data);
  }

  return shouldcontinue;
}

function killstreak_post_mod_damage_callback(data) {
  killstreaks::killstreakhit(data.attacker, data.objweapon, self, data.meansofdeath, data.damage, data);
  shouldcontinue = 1;
  postmoddamagecallback = self.kspostmoddamagecallback;

  if(isDefined(postmoddamagecallback)) {
    shouldcontinue = self[[postmoddamagecallback]](data);
  }

  return shouldcontinue;
}

function killstreak_death_callback(data) {
  damage::onkillstreakkilled(self.streakname, data.attacker, data.objweapon, data.meansofdeath, data.damage, self.scorepopup, self.vodestroyed, self.destroyedsplash, self.skipdeathnotify, {
    #inflictor: data.inflictor
  });
  shouldcontinue = 1;
  deathcallback = self.ksdeathcallback;

  if(isDefined(deathcallback)) {
    shouldcontinue = self[[deathcallback]](data);
  }

  return shouldcontinue;
}

function killstreak_set_pre_mod_damage_callback(streakname, premoddamagecallback) {
  killstreak_vehicle_callback_init();
  damage::set_pre_mod_damage_callback(streakname, level.kspremoddamagecallback);
  self.kspremoddamagecallback = premoddamagecallback;
}

function killstreak_set_post_mod_damage_callback(streakname, postmoddamagecallback) {
  killstreak_vehicle_callback_init();
  damage::set_post_mod_damage_callback(streakname, level.kspostmoddamagecallback);
  self.kspostmoddamagecallback = postmoddamagecallback;
}

function killstreak_set_death_callback(streakname, deathcallback) {
  killstreak_vehicle_callback_init();
  damage::set_death_callback(streakname, level.ksdeathcallback);
  self.ksdeathcallback = deathcallback;
}

function function_ca92421b98cb1c5(streakname, var_b0f8c9baf11cb3dc) {
  damage::function_9fa090b5ca027c76(streakname, var_b0f8c9baf11cb3dc);
}

function getkillstreaknamefromweapon(objweapon) {
  return level.killstreakweaponmap[objweapon.basename];
}

function doesstreakinfomatchequippedstreak(streakinfo, slot) {
  if(!isDefined(streakinfo)) {
    return false;
  }

  if(!isDefined(self.streakdata)) {
    return false;
  }

  if(!isDefined(self.streakdata.streaks[slot])) {
    return false;
  }

  streakdata = self.streakdata.streaks[slot];

  if(!(isDefined(streakinfo.streakname) && isDefined(streakdata.streakname)) || streakinfo.streakname != streakdata.streakname) {
    return false;
  }

  if(!(isDefined(streakinfo.id) && isDefined(streakdata.uniqueid)) || streakinfo.id != streakdata.uniqueid) {
    return false;
  }

  return true;
}

function function_80129b729abf4fed(streakname) {
  level endon(#"game_ended");
  devdvar = @ "hash_b4fe29a00bfde823";
  setdevdvarifuninitialized(devdvar, 0);

  while(isDefined(self)) {
    debugdamage = getdvarint(devdvar, 0);

    if(!debugdamage) {
      if(self.debugdamage) {
        self.debugdamage = undefined;
      }

      waitframe();
      continue;
    }

    self.debugdamage = 1;
    damageamount = 0;
    damagemod = "<dev string:x120>";
    debugweapon = "<dev string:x12e>";

    switch (debugdamage) {
      case 1:
        damageamount = int(self.maxhealth * 0.25);
        break;
      case 2:
        damageamount = int(self.maxhealth * 0.5);
        break;
      case 3:
        damageamount = int(self.maxhealth * 0.75);
        break;
      case 4:
        damageamount = self.maxhealth;
        damagemod = "<dev string:x13f>";
        debugweapon = "<dev string:x150>";
        break;
      case 5:
        damageamount = self.maxhealth;
        break;
    }

    if(damageamount >= self.health) {
      self notify(#"debug_death");
    }

    self dodamage(damageamount, self.origin, self.owner, self.owner, damagemod, makeweapon(debugweapon));
    waitframe();
    setDvar(devdvar, 0);
  }
}

# /