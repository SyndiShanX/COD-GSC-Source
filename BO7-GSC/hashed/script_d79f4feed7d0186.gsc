/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_d79f4feed7d0186.gsc
*********************************************/

#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_35ea2ad71d73089b;
#using script_56e2519a4d33f9a2;
#using script_6995a3eb7d571a9f;
#using script_d661692006989e6;
#using scripts\common\utility;

#namespace circle_peek;

function init() {
  killstreaks::registerkillstreak("circle_peek", &function_4afece668af0e2ac, undefined);
  game["dialog"]["use_circle_peek"] = "4sit_wzan_klls";
}

function weapongivenchoppergunner(streakinfo) {
  return true;
}

function function_2175a48ea3af0f31() {
  streakinfo = killstreak_utility::createstreakinfo("circle_peek", self);
  return function_4afece668af0e2ac(streakinfo);
}

function function_ac4807df7989715a() {
  streakinfo = killstreak_utility::createstreakinfo("circle_peek", self);
  streakinfo.skipequippedstreakcheck = 1;
  return function_4afece668af0e2ac(streakinfo, 1);
}

function function_4afece668af0e2ac(streakinfo, directuse) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return 0;
    }
  }

  if(!directuse) {
    bundle = level.streakglobals.streakbundles["circle_peek"];

    if(isDefined(bundle) && isDefined(bundle.deployweaponname)) {
      deployresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, makeweapon(bundle.deployweaponname));
    } else {
      deployweaponobj = makeweapon("ks_gesture_phone_mp");
      deployresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, deployweaponobj);
    }

    if(!deployresult) {
      return 0;
    }
  }

  var_a227ad75bf74130d = bundle.var_6513e2e48e33be16 ?? getdvarint(@ "hash_f07b00937abc199e", 1);

  if(isDefined(level.teamswithcirclepeek[self.team]) && level.teamswithcirclepeek[self.team] >= var_a227ad75bf74130d) {
    lower_message::setlowermessageomnvar("circle_peek_soft_limit", undefined, 5);
    return 0;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return 0;
    }
  }

  if(var_a227ad75bf74130d == 0) {
    result = function_49e18e194b93d52b(streakinfo);
  } else {
    result = function_3be01c54b726f6bd(streakinfo, var_a227ad75bf74130d);
  }

  if(!result) {
    return result;
  }

  if(utility::issharedfuncdefined(#"killstreak", #"logkillstreakevent")) {
    self[[utility::getsharedfunc(#"killstreak", #"logkillstreakevent")]](streakinfo.streakname, self.origin);
  }

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    self thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_" + streakinfo.streakname, self);
  }

  thread killstreak_utility::playkillstreaktacomdialog(streakinfo, "use_" + "circle_peek", #"use", 1);
  level thread br_public::brleaderdialogteam("use_circle_peek", self.team, 0, undefined, undefined, "dx_br_brdm_");
  return 1;
}

function function_49e18e194b93d52b(streakinfo) {
  if(!isDefined(level.teamswithcirclepeek)) {
    self iprintlnbold("<dev string:x24>");

    return false;
  }

  if(!isDefined(level.br_circle.circleindex)) {
    self iprintlnbold("<dev string:x68>");

    return false;
  }

  if(!isDefined(level.teamswithcirclepeek[self.team])) {
    level.teamswithcirclepeek[self.team] = 0;
  }

  var_eba196f43a2bef60 = level.teamswithcirclepeek[self.team] + level.br_circle.circleindex + 1;
  thread function_3ab5bf2e6717fb6a();

  for(i = var_eba196f43a2bef60; i < level.circlepeeks.size; i++) {
    br_contract_manager::questrewardcirclepeek(self.team);
  }

  return true;
}

function function_3be01c54b726f6bd(streakinfo, var_a227ad75bf74130d) {
  if(!isDefined(level.teamswithcirclepeek)) {
    self iprintlnbold("<dev string:x24>");

    return false;
  }

  if(!isDefined(level.br_circle.circleindex)) {
    self iprintlnbold("<dev string:x68>");

    return false;
  }

  if(!isDefined(level.teamswithcirclepeek[self.team])) {
    level.teamswithcirclepeek[self.team] = 0;
  }

  var_eba196f43a2bef60 = level.teamswithcirclepeek[self.team] + level.br_circle.circleindex + 1;
  thread function_3ab5bf2e6717fb6a();

  for(i = var_eba196f43a2bef60; i < var_eba196f43a2bef60 + var_a227ad75bf74130d; i++) {
    if(level.teamswithcirclepeek[self.team] < var_a227ad75bf74130d) {
      br_contract_manager::questrewardcirclepeek(self.team);
    }
  }

  return true;
}

function function_3ab5bf2e6717fb6a() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  wait 0.45;
  setomnvar("ui_minimap_pulse", 2);
}