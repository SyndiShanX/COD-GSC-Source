/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_56e2519a4d33f9a2.gsc
**********************************************/

#using script_13865ca76df87ea;
#using script_14d76aa023628152;
#using script_16ea1b94f0f381b3;
#using scripts\mp\chaff_debuff.gsc;
#using script_194f8050b4a6d3a1;
#using script_2bf5529af94c9a0;
#using script_33e3590e7eb028f3;
#using script_353e34c229ca1589;
#using script_35ea2ad71d73089b;
#using script_40ba88e19d658263;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using scripts\mp\common\equipment\haywire.gsc;
#using script_5c71abbf7c9f54bc;
#using script_629fd7d4479d556d;
#using script_785265c2027066bf;
#using script_7b1e082b2533e255;
#using script_86dd12fbdc320b2;
#using scripts\common\callbacks;
#using scripts\common\elevator;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\omnvar_utility;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_omnvar_utility;
#using scripts\common\vehicle_spawn;
#using scripts\common\vehicle_tracking;
#using scripts\common\weapon;
#using scripts\mp\damage;
#using scripts\mp\emp_debuff;
#using scripts\mp\hostmigration;
#using scripts\mp\movers;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\spawnlogic;

#namespace killstreak_utility;

function createstreakinfo(streakname, owner) {
  streakinfo = {
    #destructions: 0, #debuffAssists: 0, #debuffkills: 0, #RESTOCKS: 0, #grenadeKills: 0, #kills: 0, #damage: 0, #hits: 0, #shots_fired: 0, #score: 0, #owner: owner, #streakname: streakname
  };

  if(isDefined(owner)) {
    streakinfo.id = getuniquekillstreakid(owner);
    streakinfo.lifeid = owner getcurrentplayerlifeidforkillstreak();
    streakinfo.team = owner.team;
    streakinfo.bundle = owner killstreak::function_85b2d8e857ab4898(streakname);
  } else {
    streakinfo.id = 0;
    streakinfo.lifeid = 0;
    streakinfo.bundle = level killstreak::function_85b2d8e857ab4898(streakname);
  }

  if(utility::issharedfuncdefined(#"killstreak", #"createcustomstreakdata")) {
    streakinfo = [[utility::getsharedfunc(#"killstreak", #"createcustomstreakdata")]](streakinfo, streakname);
  }

  if(isDefined(streakname) && isDefined(level.streakglobals)) {
    streakinfo.streakindex = level.streakglobals.var_9e0ca257f60b78aa[streakname] ?? -1;
  } else {
    streakinfo.streakindex = 0;
  }

  return streakinfo;
}

function function_b555369eba6b0252(damagestate, damageamount, damagestatefunc) {
  if(!isDefined(self.damagestates)) {
    self.damagestates = [];
    self.currentdamagestate = 0;
  }

  if(isDefined(self.damagestates[damagestate])) {
    assertmsg("<dev string:x24>");
    return;
  }

  self.damagestates[damagestate] = spawnStruct();
  self.damagestates[damagestate].damageamount = damageamount;
  self.damagestates[damagestate].damagestatefunc = damagestatefunc;
}

function killstreak_updatedamagestate(currenthealth, playdialog) {
  damagestate = undefined;
  states = self.damagestates;
  var_d7cd38585713cb37 = undefined;

  if(isDefined(states)) {
    if(currenthealth <= states[3].damageamount) {
      if(self.currentdamagestate != 3) {
        damagestate = 3;
        var_d7cd38585713cb37 = #"damage_heavy";
      }
    } else if(currenthealth <= states[2].damageamount) {
      if(self.currentdamagestate != 2) {
        damagestate = 2;
        var_d7cd38585713cb37 = #"damage_medium";
      }
    } else if(currenthealth <= states[1].damageamount) {
      if(self.currentdamagestate != 1) {
        damagestate = 1;
        var_d7cd38585713cb37 = #"damage_light";
      }
    }
  }

  if(isDefined(damagestate)) {
    if(isDefined(self.owner) && self.ispiloted) {
      self.owner setclientomnvar("ui_killstreak_damage_state", damagestate);
    }

    self[[states[damagestate].damagestatefunc]]();
    self.currentdamagestate = damagestate;
  }

  if(isDefined(var_d7cd38585713cb37) && playdialog) {
    self.owner playkillstreaktacomdialog(self.streakinfo, undefined, var_d7cd38585713cb37, 1);
  }

  if(isDefined(self.owner) && self.ispiloted) {
    self.owner setclientomnvar("ui_killstreak_health", currenthealth / self.maxhealth);
  }
}

function getuniquekillstreakid(player) {
  if(!isDefined(player.pers["nextKillstreakID"])) {
    player.pers["nextKillstreakID"] = 0;
  }

  uniqueid = player.pers["nextKillstreakID"];
  player.pers["nextKillstreakID"]++;
  return uniqueid;
}

function getcurrentplayerlifeidforkillstreak() {
  if(!isDefined(self.pers["deaths"])) {
    return 0;
  }

  return self.pers["deaths"];
}

function killstreak_setmainvision(visionsetname) {
  if(visionsetname == "") {
    self visionsetthermalforplayer("");
    self visionsetkillstreakforplayer("");
    return;
  }

  visionsetinfo = killstreak_shared::function_dfddef6ddb119ee9(visionsetname);

  if(!isDefined(visionsetinfo)) {
    return;
  }

  fadeintime = visionsetinfo.fadeintime;

  if(visionsetinfo.type == "thermal") {
    self visionsetthermalforplayer(visionsetname);
    return;
  }

  self visionsetkillstreakforplayer(visionsetname);
}

function killstreak_setsubvision(visionsetinfo) {
  self endon(#"disconnect");
  self notify(#"hash_e67f1b5b3c4ffe29");
  self endon(#"hash_e67f1b5b3c4ffe29");
  visionsetname = visionsetinfo.name;
  fadeintime = visionsetinfo.fadeintime;
  fadewait = visionsetinfo.fadewait;
  fadeouttime = visionsetinfo.fadeouttime;
  self visionsetfadetoblackforplayer(visionsetname, fadeintime);
  result = utility::waittill_any_timeout(fadewait, "returning_killstreak_player");

  if(result != "timeout") {
    fadeouttime = 0;
  }

  self visionsetfadetoblackforplayer("", fadeouttime);
}

function registervisibilityomnvarforkillstreak(streakname, omnvarid, omnvarvalue) {
  if(!isDefined(level.killstreak_visbilityomnvarlist)) {
    level.killstreak_visbilityomnvarlist = [];
  }

  assert(isDefined(omnvarid) && omnvarid != "<dev string:x7e>", "<dev string:x82>");

  if(isDefined(level.killstreak_visbilityomnvarlist[streakname][omnvarid])) {
    assertmsg("<dev string:xe1>");
    return;
  }

  omnvarvalueexists = 0;

  foreach(var_100cd131e6adbf53 in level.killstreak_visbilityomnvarlist) {
    foreach(existingvalue in var_100cd131e6adbf53) {
      if(omnvarvalue == existingvalue) {
        omnvarvalueexists = 1;
        break;
      }
    }

    if(omnvarvalueexists) {
      assertmsg("<dev string:x134>");
      return;
    }
  }

  level.killstreak_visbilityomnvarlist[streakname][omnvarid] = omnvarvalue;
}

function function_d546aaa588f088c3(streakname, omnvarstate) {
  omnvarvalue = undefined;

  if(omnvarstate == "off") {
    omnvarvalue = 0;
  } else {
    assert(isDefined(level.killstreak_visbilityomnvarlist[streakname][omnvarstate]), "<dev string:x1d3>");
    omnvarvalue = level.killstreak_visbilityomnvarlist[streakname][omnvarstate];
  }

  if(isPlayer(self)) {
    self setclientomnvar(o "ui_killstreak_controls", omnvarvalue);
  }
}

function killstreakcanbeusedatroundstart(streakname) {
  bundle = level.streakglobals.streakbundles[streakname];

  if(!isDefined(bundle)) {
    return false;
  }

  return istrue(bundle.var_fcb2e564a772857d);
}

function function_d734101502c23572(streakname) {
  bundle = level.streakglobals.streakbundles[streakname];

  if(!isDefined(bundle)) {
    return;
  }

  return bundle.minimapicon;
}

function function_7f760f39556df2e2() {
  return level.gamemodebundle.var_b6c4a130ec9cef72 ?? "ks_use_crate_mp";
}

function function_99456b220fc6798e(streakname, var_e72afb01bd5265a1, bundle, iconsize, var_97753f9fa027d9e2) {
  icon = function_d734101502c23572(streakname) ?? var_e72afb01bd5265a1;

  if(!icon) {
    assertmsg("<dev string:x236>");
    return;
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"game"][#"createobjective"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    minimapid = self[[var_32dbca3143d9c4a5]](icon, self.team, 0, 1, var_97753f9fa027d9e2, iconsize);
  } else {
    minimapid = undefined;
  }

  if(!isDefined(minimapid)) {
    assertmsg("<dev string:x29a>");
    return;
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"game"][#"hash_7d7c99a2b3349596"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](minimapid, 0);
  }

  function_38c992e07c477802(minimapid, 1);

  if(bundle.var_e68b27347b49f603) {
    function_a7ef321168907608(minimapid, 1);
  }

  return minimapid;
}

function isvalidkillstreak(streakname) {
  return getkillstreakindex(streakname) != -1;
}

function getkillstreakindex(streakname) {
  return level.streakglobals.var_9e0ca257f60b78aa[streakname] ?? -1;
}

function isridekillstreak(streakname) {
  bundle = function_f943c0602acdc2af(streakname);
  return bundle.var_a9780531cf636956 ?? 0;
}

function ismapselectkillstreak(streakname) {
  bundle = function_f943c0602acdc2af(streakname);
  return bundle.ismapselect ?? 0;
}

function function_f30fd40c050e5557(streakname) {
  bundle = function_f943c0602acdc2af(streakname);
  return bundle.var_b5be2429ba1e1955 ?? 0;
}

function function_c29a6186f91aaa2c(streakname) {
  bundle = function_f943c0602acdc2af(streakname);
  return bundle.deployableinair ?? 0;
}

function function_f9d9723c7169ec39(streakname) {
  return killstreak::function_85b2d8e857ab4898(streakname).usetime;
}

function function_8bec29aceea719c3(weapon) {
  weapobj = utility::function_64003742d8f5c781(weapon);

  if(!isDefined(weapobj)) {
    return false;
  }

  return weapobj.var_cf7a85eacc24f37f == #"remotedevice" && weapobj.var_6c68ab6e3782ff83 == #"tablet";
}

function function_ca1af65b4230eb71(weapon) {
  weapobj = utility::function_64003742d8f5c781(weapon);

  if(!isDefined(weapobj)) {
    return false;
  }

  return weapobj.var_cf7a85eacc24f37f == #"hash_c81ab47217a89b29" && weapobj.var_6c68ab6e3782ff83 == #"tablet";
}

function function_2910a801443e6b84(weapon) {
  weapobj = utility::function_64003742d8f5c781(weapon);

  if(!isDefined(weapobj)) {
    return false;
  }

  return weapobj.var_cf7a85eacc24f37f == #"gesture" && weapobj.var_6c68ab6e3782ff83 == #"Phone";
}

function function_603ce692d8e119af(weapon) {
  weapobj = utility::function_64003742d8f5c781(weapon);

  if(!isDefined(weapobj)) {
    return false;
  }

  return weapobj.var_cf7a85eacc24f37f == #"gesture" && weapobj.var_6c68ab6e3782ff83 == #"radio";
}

function function_f45c61b25dd7ae02(streakname) {
  streakindex = level.streakglobals.var_9e0ca257f60b78aa[streakname];
  self setclientomnvar("ui_remote_control_sequence", streakindex);
  thread function_f95f0252b1552cea();
}

function function_f95f0252b1552cea() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  animlength = 1;
  utility::waittill_any_timeout(animlength, "death");
  function_9e544e095762719a();
}

function function_9e544e095762719a() {
  self setclientomnvar("ui_remote_control_sequence", -1);
}

function killstreak_setupvehicledamagefunctionality(streakname, killstreakvehicle, scorepopup, vodestroyed, destroyedsplash, var_c96bcef6709d6df1, var_d188942a41771ea1, premoddamagecallback, postmoddamagecallback, deathcallback) {
  bundle = level.streakglobals.streakbundles[streakname];
  var_9d16794c5cd5960b = 1;
  vehicleref = killstreakvehicle vehicle::get_ref();
  var_8b655e88122f8770 = vehicleref ?? streakname;

  if(bundle.var_156a03d2f4ec6ea2) {
    var_9d16794c5cd5960b = 0;
  }

  if(isDefined(var_c96bcef6709d6df1)) {
    [[var_c96bcef6709d6df1]](streakname);
  }

  if(isDefined(var_d188942a41771ea1)) {
    [[var_d188942a41771ea1]](streakname);
  }

  if(utility::issharedfuncdefined(#"killstreak", #"killstreakmakevehicle")) {
    killstreakvehicle[[utility::getsharedfunc(#"killstreak", #"killstreakmakevehicle")]](var_8b655e88122f8770, scorepopup, vodestroyed, destroyedsplash);
  }

  if(utility::issharedfuncdefined(#"killstreak", #"killstreaksetpremoddamagecallback")) {
    killstreakvehicle[[utility::getsharedfunc(#"killstreak", #"killstreaksetpremoddamagecallback")]](var_8b655e88122f8770, premoddamagecallback);
  }

  if(utility::issharedfuncdefined(#"killstreak", #"killstreaksetpostmoddamagecallback")) {
    killstreakvehicle[[utility::getsharedfunc(#"killstreak", #"killstreaksetpostmoddamagecallback")]](var_8b655e88122f8770, postmoddamagecallback);
  }

  if(var_9d16794c5cd5960b) {
    if(utility::issharedfuncdefined(#"killstreak", #"killstreaksetdeathcallback")) {
      killstreakvehicle[[utility::getsharedfunc(#"killstreak", #"killstreaksetdeathcallback")]](var_8b655e88122f8770, deathcallback);
    }

    return;
  }

  if(utility::issharedfuncdefined(#"killstreak", #"hash_eb373f8102edadec")) {
    killstreakvehicle[[utility::getsharedfunc(#"killstreak", #"hash_eb373f8102edadec")]](var_8b655e88122f8770, deathcallback);
  }
}

function function_82efbf260da9f6f() {
  var_1599cf1155ab06dc = self.owner;

  if(self.oob) {
    var_1599cf1155ab06dc setclientomnvar("ui_out_of_bounds_type", 0);
    var_1599cf1155ab06dc setclientomnvar("ui_out_of_bounds_countdown", 0);
  }
}

function function_6824a8404514032c() {
  var_c9af3e7a99aeba2e = self.owner;
  oobtype = undefined;
  oobtimeleft = undefined;

  if(isDefined(self.oob) && isDefined(self.oobendtime) && isDefined(self.oobtype)) {
    oobtype = self.oobtype;
    oobtimeleft = int(max(0, self.oobendtime - gettime()));
    oobtimeleft = int(gettime() + oobtimeleft);
  }

  if(oobtype && isDefined(oobtimeleft)) {
    var_c9af3e7a99aeba2e setclientomnvar("ui_out_of_bounds_type", oobtype);
    var_c9af3e7a99aeba2e setclientomnvar("ui_out_of_bounds_countdown", oobtimeleft);
  }
}

function function_2c6a2b2cb28d923a() {
  thermalvisionset = "killstreak_thermal";

  if(isDefined(level.killstreakthermalvisionset)) {
    thermalvisionset = level.killstreakthermalvisionset;
  }

  if(isDefined(level.mapname) && (issubstr(level.mapname, "_shipment") || issubstr(level.mapname, "mp_skerries"))) {
    thermalvisionset = "killstreak_thermal_fog";
  }

  return thermalvisionset;
}

function function_9fa8f0ebfc2c137d(ent) {
  teamtocheck = ent.pers["team"];

  if(isbrgamemode()) {
    if(utility::issharedfuncdefined(#"game", #"brgetoperatorteam")) {
      teamtocheck = [[utility::getsharedfunc(#"game", #"brgetoperatorteam")]](ent);
    }
  }

  return teamtocheck;
}

function function_1dd205ebd00d2b41(ent) {
  return ent.operatorcustomization.dialogset ?? function_9fa8f0ebfc2c137d(ent);
}

function function_daa9374e3f6779a5(streakname, charactersuffix) {
  if(function_3d2c08e068bcdf08()) {
    return;
  }

  ent = self;

  if(isDefined(self.owner)) {
    ent = self.owner;
  }

  if(!isDefined(streakname)) {
    streakname = "chopper_gunner";
  }

  if(isPlayer(ent)) {
    teamtocheck = function_9fa8f0ebfc2c137d(ent);
    moderef = "mp";
    mapref = "mp_killstreak";
    sceneref = streakname;
    dialog = streakname + "_static_crash";
    eventref = game["dialog"][getxhash(dialog)];

    if(!isDefined(eventref)) {
      eventref = "killstreak_remote_operator_static";
    }

    charactertype = streakname;

    if(isDefined(charactersuffix)) {
      charactertype = streakname + "_" + charactersuffix;
    }

    characterref = function_4dfddef901e095ef(charactertype, teamtocheck);

    if(!isDefined(characterref)) {
      iprintln("<dev string:x2e0>");

      return;
    }

    dialogalias = dialog_utility::createdialogalias(moderef, mapref, sceneref, characterref, eventref);

    if(isDefined(dialogalias)) {
      ent queuedialogforplayer(#"queue2", dialogalias, dialog, 1);
    }
  }
}

function function_6f7e20373992cbeb(streakname, dialog, teamtocheck, charactersuffix) {
  if(!dialog_utility::function_43fdffbf2a27712c(dialog)) {
    iprintln("<dev string:x317>" + dialog + "<dev string:x33a>");

    return;
  }
}

function function_330d902b6358b2e2() {
  if(isPlayer(self)) {
    return self;
  }

  var_7237854e3be197ca = self.owner;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }
}

function function_bcb0879012eb108e(owner, bypasscooldown) {
  if(function_3d2c08e068bcdf08(owner)) {
    return false;
  }

  if(!isDefined(owner.currentkillstreakopvo)) {
    return true;
  }

  return istrue(bypasscooldown);
}

function playkillstreaktacomdialog(streakinfo, legacydialog, dialog, bypasscooldown, delaytime, charactersuffix, group, groupoverride, killstreakowner) {
  assert(isstruct(streakinfo));
  streakname = streakinfo.streakname;
  voiceindex = streakinfo.id ?? 0;

  if(!isDefined(killstreakowner)) {
    killstreakowner = function_330d902b6358b2e2();
  }

  if(!killstreakowner) {
    return false;
  }

  if(delaytime > 0) {
    killstreakowner endon(#"disconnect");
    hostmigration::function_e4966571d4968fe9(delaytime);
  }

  if(!function_bcb0879012eb108e(killstreakowner, bypasscooldown)) {
    return false;
  }

  teamtocheck = function_9fa8f0ebfc2c137d(killstreakowner);
  var_54ee4b7fae6d3690 = function_95548c33a4ab45f8(dialog, teamtocheck, streakname, #"pilots");

  if(!isstruct(var_54ee4b7fae6d3690)) {
    return false;
  }

  voiceindex = function_7a79f62377065cf4(var_54ee4b7fae6d3690, voiceindex);
  killstreakowner dialog_utility::dialogonplayer(dialog, var_54ee4b7fae6d3690, teamtocheck, group, groupoverride, undefined, voiceindex);
  killstreakowner.currentkillstreakopvo = dialog;
  killstreakowner thread function_dd5b4d4c4181332e(5);
  return true;
}

function private function_1d659903f3aad5a6(team) {
  validteam = isDefined(team) && arraycontains(level.teamnamelist, team);

  if(!validteam) {
    iprintln("<dev string:x364>");

    return;
  }

  teamoperator = "SpecGru";

  if(team == "axis") {
    teamoperator = "KorTac";
  }

  return teamoperator;
}

function private function_4dfddef901e095ef(charactertype, teamtocheck) {
  teamref = function_1d659903f3aad5a6(teamtocheck);

  if(!isDefined(teamref)) {
    return;
  }

  characterstring = undefined;

  switch (charactertype) {
    case #"hash_10e585c25e7e9f60":
    case #"hash_27002778019fb447":
    case #"hash_634b246c3da5c56f":
    case #"hash_e171e5b86ef0a4cc":
    case #"hash_e51f2e3d5cdd8ed8":
      characterstring = "UAV Operator";
      break;
    case #"hash_bf2f9adbd2b41d5":
    case #"hash_2289ec11d77bce8f":
    case #"hash_28d0236400e33fd0":
    case #"hash_4ad475e6e15635bd":
    case #"hash_56979e0566996b2e":
    case #"hash_887ad77192b9c4fb":
    case #"hash_de3d319cd367bcba":
      characterstring = "Helo Pilot";
      break;
    case #"hash_7a687f6a4d685110":
    case #"hash_9e36e3bd3a9dd00d":
    case #"hash_a1031216158c7882":
    case #"hash_cf0ef5bef19a311b":
      characterstring = "Drone Pilot";
      break;
    case #"hash_4220be38a5f150b8":
    case #"hash_8c766d6477287bb6":
    case #"hash_b161e185f1b8e117":
      characterstring = "Airstrike Pilot";
      break;
    case #"hash_5735de454adee67b":
      characterstring = "Chopper Pilot";
      break;
    case #"hash_349713b5ad494dda":
    case #"hash_c45eaeb429cf1944":
      characterstring = "Chopper Gunner";
      break;
    case #"hash_659acc60bd11cb8e":
      characterstring = "Gunship Pilot";
      break;
    case #"hash_4a2b7af7e8ddbb45":
      characterstring = "Gunship Nav";
      break;
    case #"hash_413c38e72fe8b5bf":
      characterstring = "Gunship Sensor";
      break;
    case #"hash_b4ac3581c343a029":
      characterstring = "Mortar Gunner";
      break;
    case #"hash_49b9f9219b968090":
    case #"hash_ed469a6bfff6b265":
      characterstring = "EMP Plane Pilot";
      break;
    case #"hash_6362d6aae3e5a62e":
      characterstring = "Drone Swarm Operator";
      break;
  }

  characteroperator = undefined;

  if(isDefined(characterstring)) {
    characteroperator = teamref + " " + characterstring;
  }

  return characteroperator;
}

function function_7a79f62377065cf4(var_54ee4b7fae6d3690, voiceindex) {
  return voiceindex % var_54ee4b7fae6d3690.aliases.size;
}

function function_5ed2f75453655b0f(streakinfo, slotindex, omnvarname, blockedtype) {
  if(!isDefined(omnvarname)) {
    return;
  }

  self setclientomnvar(omnvarname, blockedtype);
  var_ff4a2061bfac6877 = "watchForBlockedReset_" + (isnumber(slotindex) ? slotindex : getxhashhexname(slotindex));
  self notify(var_ff4a2061bfac6877);
  self endon(var_ff4a2061bfac6877);
  utility::function_f755811828e739dd(getdvarfloat(@ "hash_2c20dac7438222f8", 2.5), level, "game_ended");

  if(self) {
    omnvar_utility::function_8734497daff87527(omnvarname, -1);
  }
}

function function_8b88dd572355be1f(streakinfo, slotindex, blockedtype) {
  thread function_5ed2f75453655b0f(streakinfo, slotindex, level.streakglobals.var_aba2e3dac1e7edca[slotindex], blockedtype);
}

function function_9ab9f18ea24992f3(slotindex, delay) {
  var_dd8b1627be9af04d = level.streakglobals.var_aba2e3dac1e7edca[slotindex];

  if(!var_dd8b1627be9af04d) {
    return;
  }

  if(self getclientomnvar(var_dd8b1627be9af04d) == -1) {
    return;
  }

  if(delay) {
    wait delay;
  }

  if(self) {
    self notify("watchForBlockedReset_" + (isnumber(slotindex) ? slotindex : getxhashhexname(slotindex)));
    omnvar_utility::function_8734497daff87527(var_dd8b1627be9af04d, -1);
  }
}

function function_3d2c08e068bcdf08(listenplayer) {
  if(level.disableannouncer) {
    return true;
  }

  if(level.showingfinalkillcam) {
    return true;
  }

  if(isDefined(listenplayer)) {
    if(listenplayer.var_a367d2c471f89d37) {
      return true;
    }

    if(level.gulag.var_e4c82af12e81450 && (listenplayer.jailed || listenplayer.gulagarena || listenplayer.gulag)) {
      return true;
    }
  }

  return false;
}

function function_bf1e678d7e03a550() {
  listenplayer = self;

  if(!isPlayer(self)) {
    if(isDefined(self.owner)) {
      listenplayer = self.owner;
    } else {
      return;
    }
  }

  return listenplayer;
}

function playkillstreakoperatordialog(streakname, dialog, dialogset) {
  listenplayer = function_bf1e678d7e03a550();

  if(!isDefined(listenplayer)) {
    return;
  }

  if(function_3d2c08e068bcdf08(listenplayer)) {
    return;
  }

  var_54ee4b7fae6d3690 = function_95548c33a4ab45f8(dialog, dialogset, streakname);

  if(isDefined(var_54ee4b7fae6d3690)) {
    listenplayer dialog_utility::dialogonplayer(dialog, var_54ee4b7fae6d3690, listenplayer.pers["team"]);
  }
}

function function_2102f7ae8505ebc6(streakinfo, team, ownerplayer, dialogkey, var_da70d9c72be1f43b) {
  if(function_3d2c08e068bcdf08()) {
    return;
  }

  listenplayers = level.gametypebundle.var_fa876d7281ea44dc ? ownerplayer squad_utility::getsquadmembers(team, 0) : teams::getteamdata(team, "players");
  excludelist = var_da70d9c72be1f43b ? [ownerplayer] : [];
  othersplitscreenplayer = ownerplayer getothersplitscreenplayer();

  if(isDefined(othersplitscreenplayer)) {
    excludelist[excludelist.size] = othersplitscreenplayer;
  }

  if(isstruct(streakinfo)) {
    streakname = streakinfo.streakname;
  } else {
    streakname = streakinfo;
  }

  dialogset = function_1dd205ebd00d2b41(ownerplayer);

  foreach(player in listenplayers) {
    if(arraycontains(excludelist, player)) {
      continue;
    }

    player playkillstreakoperatordialog(streakname, dialogkey, dialogset);
  }
}

function playkillstreakteamleaderdialog(streakinfo, legacydialog, dialog = legacydialog, multidialog) {
  if(function_3d2c08e068bcdf08(self)) {
    return;
  }

  if(isstruct(streakinfo)) {
    streakname = streakinfo.streakname;
  } else {
    streakname = streakinfo;
  }

  listenplayer = function_bf1e678d7e03a550();

  if(!isDefined(listenplayer)) {
    return;
  }

  if(listenplayer.var_a367d2c471f89d37) {
    return;
  }

  teamtocheck = function_9fa8f0ebfc2c137d(listenplayer);
  var_54ee4b7fae6d3690 = function_95548c33a4ab45f8(dialog, teamtocheck, streakname);

  if(!isstruct(var_54ee4b7fae6d3690)) {
    listenplayer function_9feea55a058467d5(streakname, legacydialog, teamtocheck);
    return;
  }

  if(isDefined(multidialog)) {
    multientry = function_95548c33a4ab45f8(multidialog, teamtocheck, streakname);

    if(isstruct(multientry)) {
      if(listenplayer dialog_utility::function_ab67da8d856d4d0e(dialog, multientry, teamtocheck)) {
        return;
      }
    }
  }

  listenplayer dialog_utility::dialogonplayer(dialog, var_54ee4b7fae6d3690, teamtocheck);
}

function function_9feea55a058467d5(streakname, dialog, teamtocheck) {
  var_ea92011b0b2d0bd3 = isDefined(game["dialog"][teamtocheck]) && isDefined(game["dialog"][teamtocheck][dialog]);

  if(!isDefined(game["dialog"][dialog]) && !var_ea92011b0b2d0bd3) {
    iprintln("<dev string:x38e>" + dialog + "<dev string:x33a>");

    return;
  }

  if(var_ea92011b0b2d0bd3 && isDefined(game["dialog"][teamtocheck][dialog]) && !isarray(game["dialog"][teamtocheck][dialog])) {
    dialogalias = game["dialog"][teamtocheck][dialog];
  } else {
    moderef = "mp";
    mapref = function_93dd3cc4e297d2e9(streakname);
    sceneref = streakname;
    eventref = game["dialog"][dialog];
    characterref = dialog_utility::function_8f16d04b74c7bcd1(teamtocheck);

    if(!isDefined(characterref) || !dialog_utility::function_57c828aa1fdae86f(characterref)) {
      iprintln("<dev string:x3b6>");

      return;
    }

    if(streakname == "remote_turret") {
      sceneref = "sentry_gun";
    } else if(streakname == "missile_drone") {
      sceneref = "attack_drone";
    }

    dialogalias = dialog_utility::createdialogalias(moderef, mapref, sceneref, characterref, eventref);

    if(!isDefined(dialogalias)) {
      return;
    }

    dialogalias = tolower(dialogalias);

    if(streakname == "emp") {
      character = tolower(dialog_utility::function_b857dac241739eeb("Character", characterref));

      if(eventref == "killstreak_team_leader_earned") {
        dialogalias = "dx_mp_core_anno_" + character + "_cere";
      } else if(dialog == "emp_teamleader_enemy_inbound") {
        dialogalias = "dx_mp_core_anno_" + character + "_ceho";
      }
    } else if(streakname == "drone_swarm" && dialog == "drone_swarm_teamleader_enemy_inbound") {
      character = tolower(dialog_utility::function_b857dac241739eeb("Character", characterref));
      dialogalias = "dx_mp_core_anno_" + character + "_cdre";

      if(character == "spet") {
        dialogalias += "_01";
      }
    }
  }

  group = undefined;

  if(isxhash(dialog)) {
    group = "killstreak_earned";
    dialog = getxhashhexname(dialog);
  }

  self queuedialogforplayer(#"queue1", dialogalias, dialog, 2, group);
}

function private function_93dd3cc4e297d2e9(streakname) {
  mapref = "mp_killstreak";

  if(streakname == "radar_drone_recon") {
    mapref = "mp_fieldupgrade";
  }

  return mapref;
}

function private function_dd5b4d4c4181332e(delaytime) {
  self endon(#"disconnect");
  self notify(#"clear_stored_dialog");
  self endon(#"clear_stored_dialog");
  wait delaytime;

  if(isDefined(self.currentkillstreakopvo)) {
    self.currentkillstreakopvo = undefined;
  }
}

function function_a324263efbaae5dc(streakinfo, team, excludelist, dialogkey, legacykey, multikey, distancecheck, var_5b415c263e1d902) {
  listenplayers = [];

  if(utility::issharedfuncdefined(#"game", #"hash_5efb2e5bbff12fc6")) {
    killstreakowner = undefined;

    if(isPlayer(self)) {
      killstreakowner = self;
    } else if(isDefined(self.owner)) {
      killstreakowner = self.owner;
    }

    listenplayers = [[utility::getsharedfunc(#"game", #"hash_5efb2e5bbff12fc6")]](team, killstreakowner.sessionsquadid);
  } else {
    listenplayers = teams::getteamdata(team, "players");
  }

  function_97d917e5f3c1e519(streakinfo, listenplayers, excludelist, dialogkey, legacykey, multikey, distancecheck, var_5b415c263e1d902);
}

function function_97d917e5f3c1e519(streakinfo, listenplayers, excludelist, dialogkey, legacykey, multikey, distancecheck, var_5b415c263e1d902) {
  distancechecksq = distancecheck * distancecheck;

  foreach(player in listenplayers) {
    if(arraycontains(excludelist, player)) {
      continue;
    }

    if(distancesquared(player.origin, var_5b415c263e1d902.origin) <= distancechecksq) {
      player playkillstreakteamleaderdialog(streakinfo, legacykey, dialogkey, multikey);
    }
  }
}

function function_27ff5d18674ca253(streakinfo, listenplayers, excludelist = [], dialogkey, legacykey, multikey) {
  foreach(player in listenplayers) {
    if(arraycontains(excludelist, player)) {
      continue;
    }

    player playkillstreakteamleaderdialog(streakinfo, legacykey, dialogkey, multikey);
  }
}

function function_313bd3ef50ebe16a(streakinfo, team, excludelist, dialogkey, legacykey, multikey) {
  listenplayers = [];

  if(utility::issharedfuncdefined(#"game", #"hash_5efb2e5bbff12fc6")) {
    killstreakowner = undefined;

    if(isPlayer(self)) {
      killstreakowner = self;
    } else if(isDefined(self.owner)) {
      killstreakowner = self.owner;
    }

    listenplayers = [[utility::getsharedfunc(#"game", #"hash_5efb2e5bbff12fc6")]](team, killstreakowner.sessionsquadid);
  } else {
    listenplayers = teams::getteamdata(team, "players");
  }

  function_27ff5d18674ca253(streakinfo, listenplayers, excludelist, dialogkey, legacykey, multikey);
}

function playkillstreakusedialog(streakinfo) {
  if(function_3d2c08e068bcdf08()) {
    return;
  }

  if(isstruct(streakinfo)) {
    streakname = streakinfo.streakname;
  } else {
    streakname = streakinfo;
  }

  killstreakowner = undefined;

  if(isPlayer(self)) {
    killstreakowner = self;
  } else if(isDefined(self.owner)) {
    killstreakowner = self.owner;
  }

  dialogteam = killstreakowner.pers["team"];
  idx = dialogteam;

  if(utility::issharedfuncdefined(#"game", #"squadasteamenabled") && [[utility::getsharedfunc(#"game", #"squadasteamenabled")]]()) {
    idx = killstreakowner.sessionsquadid;
  }

  if(level.teambased) {
    if(!isDefined(level.killstreakactivatedtime[streakname])) {
      level.killstreakactivatedtime[streakname] = [];
    }

    if(isDefined(level.killstreakactivatedtime[streakname][idx])) {
      if(gettime() < level.killstreakactivatedtime[streakname][idx]) {
        return;
      }
    }

    level.killstreakactivatedtime[streakname][idx] = gettime() + 10000;
  }

  excludelist = [killstreakowner];

  if(level.teambased) {
    othersplitscreenplayer = killstreakowner getothersplitscreenplayer();

    if(isDefined(othersplitscreenplayer)) {
      excludelist[excludelist.size] = othersplitscreenplayer;
    }

    var_3319fcb3a81761ab = canplaykillstreakdialog(streakname, 1);
    var_de83af633bad4fc = canplaykillstreakdialog(streakname);

    if(var_3319fcb3a81761ab) {
      if(level.gamemodebundle.var_38c5f40cfbab8ec1) {
        function_2102f7ae8505ebc6(streakinfo, dialogteam, killstreakowner, #"inbound_friendly", 1);
      } else {
        function_313bd3ef50ebe16a(streakinfo, dialogteam, excludelist, #"inbound_friendly", streakname + "_teamleader_friendly_inbound");
      }
    }

    if(var_de83af633bad4fc) {
      foreach(team in level.teamnamelist) {
        if(team == dialogteam) {
          continue;
        }

        bundle = level.streakglobals.streakbundles[streakname];

        if(bundle.var_d30c96521f865aa2 > 0) {
          function_a324263efbaae5dc(streakinfo, team, excludelist, #"inbound_enemy", streakname + "_teamleader_enemy_inbound", #"inbound_enemy_multi", bundle.var_d30c96521f865aa2, self);
          continue;
        }

        function_313bd3ef50ebe16a(streakinfo, team, excludelist, #"inbound_enemy", streakname + "_teamleader_enemy_inbound", #"inbound_enemy_multi");
      }
    }

    return;
  }

  bundle = level.streakglobals.streakbundles[streakname];

  if(bundle.var_d30c96521f865aa2 > 0) {
    function_97d917e5f3c1e519(streakinfo, level.players, excludelist, #"inbound_enemy", streakname + "_teamleader_enemy_inbound", #"inbound_enemy_multi", bundle.var_d30c96521f865aa2, self);
    return;
  }

  function_27ff5d18674ca253(streakinfo, level.players, excludelist, #"inbound_enemy", streakname + "_teamleader_enemy_inbound", #"inbound_enemy_multi");
}

function canplaykillstreakdialog(streakname, friendly) {
  bundle = function_f943c0602acdc2af(streakname);
  var_6ef658c3d36f8bed = isbrgamemode() || game_utility::function_8d8af1d3e14d5c3b();

  if(var_6ef658c3d36f8bed) {
    if(friendly) {
      if(bundle.var_ae30053dfb9622a) {
        return false;
      }
    } else if(bundle.var_21c2a6999c3f6157) {
      return false;
    }
  }

  if(!friendly) {
    if(bundle.var_200b4d848a5c2dc9) {
      return false;
    }
  }

  return true;
}

function getkillstreakdialogcooldown() {
  return 10;
}

function function_582d52b10a1972e5(streakname) {
  bundle = level.streakglobals.streakbundles[streakname];

  if(!isDefined(bundle)) {
    return false;
  }

  return istrue(bundle.var_9b243c28b41fb79f);
}

function killstreak_dangernotifyplayersinrange(owner, ownerteam, range, streakname, location, overrideheight, var_5c7a807a516538d2, approachangles) {
  if(!isDefined(streakname)) {
    return;
  }

  var_34e0e5c5257b6432 = function_1dfaaaee60477937(streakname);

  if(!var_34e0e5c5257b6432) {
    return;
  }

  var_6fed019339051788 = location ?? owner.origin;
  bundle = function_f943c0602acdc2af(streakname);
  var_c54fe264895d5914 = bundle.var_1d652cf96b21772c;
  var_8ae86d6397f74f5b = bundle.var_9ee55b3440903fda ?? 0;
  var_fdf5d39dd3b2401a = bundle.var_a4e67ab84e29a87d ?? 0;
  playersinrange = [];

  if(var_5c7a807a516538d2) {
    var_febd844e3d0fa655 = isDefined(approachangles) ? approachangles : owner.angles[1];
    fwd = anglesToForward((0, var_febd844e3d0fa655, 0));
    offset = int(range * 0.5);
    var_54f76868e4306452 = [var_6fed019339051788 - fwd * offset, var_6fed019339051788, var_6fed019339051788 + fwd * offset];

    if(getdvarint(@ "hash_d218c959e1a09e1d", 0)) {
      foreach(var_e5e89a2661b66c15 in var_54f76868e4306452) {
        start = var_e5e89a2661b66c15 + (0, 0, 1000);
        end = var_e5e89a2661b66c15 + (0, 0, -1000);
        cylinder(start, end, range, (1, 0.5, 0), 1, 500);
      }
    }

    foreach(var_e5e89a2661b66c15 in var_54f76868e4306452) {
      var_1b15aa3e9427f6d4 = function_690d867c00549791(owner, ownerteam, var_e5e89a2661b66c15, range, var_c54fe264895d5914, streakname, overrideheight, var_8ae86d6397f74f5b);
      playersinrange = arraycombineunique(playersinrange, var_1b15aa3e9427f6d4);
    }
  } else {
    if(getdvarint(@ "hash_d218c959e1a09e1d", 0)) {
      start = var_6fed019339051788 + (0, 0, 1000);
      end = var_6fed019339051788 + (0, 0, -1000);
      cylinder(start, end, range, (0, 1, 0), 1, 500);
    }

    playersinrange = function_690d867c00549791(owner, ownerteam, var_6fed019339051788, range, var_c54fe264895d5914, streakname, overrideheight, var_8ae86d6397f74f5b);
  }

  foreach(player in playersinrange) {
    killstreak_dangernotifyplayer(player, streakname, owner, var_fdf5d39dd3b2401a);
  }
}

function function_1e1ca079700e042(owner, player, streakname) {
  if(!isDefined(streakname)) {
    return;
  }

  var_34e0e5c5257b6432 = function_1dfaaaee60477937(streakname);

  if(!var_34e0e5c5257b6432) {
    return;
  }

  if(owner == player && !function_291e9b4df4c2e98f(streakname)) {
    return;
  }

  killstreak_dangernotifyplayer(player, streakname);
}

function private function_1dfaaaee60477937(streakname) {
  bundle = function_f943c0602acdc2af(streakname);
  var_6ef658c3d36f8bed = isbrgamemode() || game_utility::function_8d8af1d3e14d5c3b();

  if(var_6ef658c3d36f8bed) {
    if(bundle.var_183a1fee9e7241e4) {
      return true;
    }
  }

  return function_582d52b10a1972e5(streakname);
}

function private killstreak_dangernotifyplayer(player, streakname, owner, var_ca59a063cc5d262d) {
  if(isagent(player)) {
    player thread function_fc271c29304a99bd(owner, var_ca59a063cc5d262d);
    return;
  }

  if(level.var_91d0747280f9e90c && function_582d52b10a1972e5(streakname)) {
    if(utility::issharedfuncdefined(#"killstreak", #"dangernotifyplayer")) {
      [[utility::getsharedfunc(#"killstreak", #"dangernotifyplayer")]](player, streakname, undefined, undefined, owner);
    } else {
      dangernotifyplayer(player, streakname, undefined, undefined, owner);
    }

    return;
  }

  function_19118c649ca7f73e(player, streakname, owner);
}

function dangernotifyplayer(player, notifytype, timeoutoverride, isfriendlyplayer, owner) {
  notifynumber = 0;

  switch (notifytype) {
    case #"hash_b4ac3581c343a029":
      notifynumber = 1;
      break;
    case #"hash_8c766d6477287bb6":
      notifynumber = 2;
      break;
    case #"hash_256bff2a9cc092c8":
      notifynumber = 3;
      break;
    case #"hash_6f819beef2080ba9":
      notifynumber = 4;
      break;
    case #"hash_13b68af513c903e8":
      notifynumber = 5;
      break;
    case #"hash_80c5f88142053bf4":
      notifynumber = 6;
      break;
    case #"hash_72237571b4515421":
    case #"hash_b3b9048fbdb1c48f":
      notifynumber = 7;
      break;
    case #"hash_6cf2279b8aabef9f":
      notifynumber = 8;
      break;
    case #"hash_e71cf650b470aa20":
      notifynumber = 9;
      break;
    case #"hash_422614db7b615a5b":
      notifynumber = 10;
      break;
    case #"hash_eaa69e667c221114":
      notifynumber = 11;
      break;
    case #"hash_e5ede0f09328ea53":
      notifynumber = 12;
      break;
    case #"hash_ca1da21e366e13f":
    case #"hash_634b246c3da5c56f":
    case #"hash_e171e5b86ef0a4cc":
      notifynumber = 13;
      break;
    case #"hash_42fd64e842a4c3d7":
      notifynumber = 14;
      break;
    case #"hash_577495088db80465":
      notifynumber = 16;
      break;
    case #"hash_9956fc544449f64":
      notifynumber = 17;
      break;
    case #"hash_2cb2b7f44f2f6237":
      notifynumber = 18;
      break;
    case #"hash_568092dc521d2e1d":
      notifynumber = 19;
      break;
    default:
      break;
  }

  function_19118c649ca7f73e(player, notifytype, owner);

  if(notifynumber > 0) {
    player setclientomnvar("ui_br_danger_warning", notifynumber);
    dangernotifyresetforplayer(player, timeoutoverride);
  }
}

function function_fc271c29304a99bd(owner, delay) {
  self endon(#"death");
  level endon(#"game_ended");
  wait delay;

  if(isalive(self)) {
    stealtheventbroadcastsimple("cover_blown", owner, self.origin);
  }
}

function dangernotifyresetforplayer(player, timeoutoverride) {
  playerid = player getxuid();

  if(!isDefined(timeoutoverride)) {
    timeoutoverride = 4;
  }

  level notify("danger_notify_start_" + playerid);
  level thread watchdangerresetaction(player, playerid, "death_or_disconnect");
  level thread watchdangerresetaction(player, playerid, undefined, timeoutoverride);
}

function watchdangerresetaction(player, playerid, action, timeout) {
  level endon("danger_notify_start_" + playerid);
  level endon("danger_notify_finished_" + playerid);
  level endon(#"game_ended");

  if(isDefined(action)) {
    player waittill(action);
  } else if(isDefined(timeout)) {
    wait timeout;
  }

  if(isDefined(player)) {
    player setclientomnvar("ui_br_danger_warning", 0);
  }

  level notify("danger_notify_finished_" + playerid);
}

function function_19118c649ca7f73e(player, notifytype, owner) {
  var_4e745cd12bb09ca9 = 1;

  if(isDefined(level.var_9010a3d9d2f1c4ad) && isDefined(level.var_c65d360ae9b3f43a)) {
    if(isDefined(level.var_c65d360ae9b3f43a[notifytype]) && gettime() < level.var_c65d360ae9b3f43a[notifytype][player.guid]) {
      var_4e745cd12bb09ca9 = 0;
    } else {
      level.var_c65d360ae9b3f43a[notifytype][player.guid] = gettime() + level.var_9010a3d9d2f1c4ad * 1000;
    }
  }

  if(var_4e745cd12bb09ca9 && isvalidkillstreak(notifytype) && player.team != owner.team) {
    player playkillstreakteamleaderdialog(notifytype, notifytype + "_teamleader_enemy_inbound", #"inbound_enemy");
  }
}

function private function_291e9b4df4c2e98f(streakname, var_c54fe264895d5914) {
  if(!isDefined(streakname)) {
    return false;
  }

  if(isDefined(level.var_abfa95c246ced9c3) && !level.var_abfa95c246ced9c3 && !var_c54fe264895d5914) {
    return false;
  }

  bundle = function_f943c0602acdc2af(streakname);

  if(bundle.var_ab752d62f06a9b91) {
    return true;
  }

  return false;
}

function private function_690d867c00549791(owner, ownerteam, location, range, var_c54fe264895d5914, streakname, overrideheight, var_8ae86d6397f74f5b) {
  var_282106689455dd16 = [];
  var_1f39d5da859f3177 = [];

  if(!function_291e9b4df4c2e98f(streakname, var_c54fe264895d5914)) {
    var_1f39d5da859f3177 = [owner];
  }

  if(level.teambased) {
    if(utility::issharedfuncdefined(#"gamemode", #"hash_8d3beab1cbd2cada")) {
      var_1f39d5da859f3177 = utility::callsharedfunc(#"gamemode", #"hash_8d3beab1cbd2cada", owner, ownerteam);
    } else if(utility::issharedfuncdefined(#"game", #"hash_5efb2e5bbff12fc6")) {
      var_1f39d5da859f3177 = utility::callsharedfunc(#"game", #"hash_5efb2e5bbff12fc6", ownerteam, owner.sessionsquadid);
    } else {
      var_1f39d5da859f3177 = level.teamdata[ownerteam]["players"];
    }

    if(function_291e9b4df4c2e98f(streakname) && isDefined(var_1f39d5da859f3177)) {
      var_1f39d5da859f3177 = arrayremove(var_1f39d5da859f3177, owner);
    }
  }

  if(!isDefined(location)) {
    location = owner.origin;
  }

  if(!isDefined(range)) {
    range = 5000;
  }

  if(var_c54fe264895d5914) {
    foreach(player in var_1f39d5da859f3177) {
      var_a9e11e209cb587aa = function_1f4d8fce0c748142(player.origin, range, var_1f39d5da859f3177, var_282106689455dd16, overrideheight, var_8ae86d6397f74f5b);
      var_282106689455dd16 = arraycombine(var_282106689455dd16, var_a9e11e209cb587aa);
    }
  } else {
    var_282106689455dd16 = function_1f4d8fce0c748142(location, range, var_1f39d5da859f3177, undefined, overrideheight, var_8ae86d6397f74f5b);
  }

  return var_282106689455dd16;
}

function function_1f4d8fce0c748142(location, range, var_1f39d5da859f3177, var_aace098c32466a9c, overrideheight, var_8ae86d6397f74f5b) {
  enemiesinrange = [];

  if(var_8ae86d6397f74f5b) {
    enemyplayersinrange = utility::function_f754506ecfae9afb(location, range, var_1f39d5da859f3177, overrideheight);
  } else {
    enemyplayersinrange = utility::playersincylinder(location, range, var_1f39d5da859f3177, overrideheight);
  }

  foreach(enemyplayer in enemyplayersinrange) {
    if(!isDefined(enemyplayer) || isbot(enemyplayer) || !enemyplayer player::isreallyalive() || enemyplayer player::isreallyalive() && enemyplayer.gulag) {
      continue;
    }

    if(isagent(enemyplayer) && !var_8ae86d6397f74f5b) {
      continue;
    }

    if(function_e85c7b4e201d4ced(enemyplayer, var_aace098c32466a9c)) {
      continue;
    }

    enemiesinrange[enemiesinrange.size] = enemyplayer;
  }

  return enemiesinrange;
}

function private function_e85c7b4e201d4ced(enemyplayer, var_aace098c32466a9c) {
  if(!isDefined(var_aace098c32466a9c) || var_aace098c32466a9c.size == 0) {
    return 0;
  }

  var_8a0d8abacb0af5a2 = 0;

  foreach(var_cb0605ff1cbb22bf in var_aace098c32466a9c) {
    if(var_cb0605ff1cbb22bf == enemyplayer) {
      var_8a0d8abacb0af5a2 = 1;
      break;
    }
  }

  return var_8a0d8abacb0af5a2;
}

function function_e6fc48237c0a5166(influencerkey, location, team, owner) {
  if(game_utility_mp::lpcfeaturegated()) {
    return;
  }

  function_43ef8750f44fafce();

  if(!utility::issharedfuncdefined(#"spawn", #"addspawninfluencer")) {
    return;
  }

  self.dangerzoneid = [[utility::getsharedfunc(#"spawn", #"addspawninfluencer")]](influencerkey, location, team, owner);
}

function function_56141a75b0286674(influencerkey, owner, team, overrideorigin) {
  origin = overrideorigin ?? self.origin;

  if(game_utility_mp::lpcfeaturegated()) {
    return;
  }

  function_43ef8750f44fafce();

  if(!utility::issharedfuncdefined(#"spawn", #"addspawninfluencer")) {
    return;
  }

  self.dangerzoneid = [[utility::getsharedfunc(#"spawn", #"addspawninfluencer")]](influencerkey, origin, team, owner, self);
}

function private function_ad95b605cfc96f9b() {
  level endon(#"game_ended");
  utility::waittill_any("deleted", "death", "danger_zone_removed");

  if(isDefined(self.var_a9673f63c24533f1)) {
    self.var_a9673f63c24533f1 delete();
    self.var_a9673f63c24533f1 = undefined;
  }
}

function function_43ef8750f44fafce(dangerzoneid) {
  if(!isDefined(dangerzoneid) && !isDefined(self.dangerzoneid)) {
    return;
  }

  if(!utility::issharedfuncdefined(#"spawn", #"isspawninfluenceractive") || !utility::issharedfuncdefined(#"spawn", #"removespawninfluencer")) {
    return;
  }

  if(!isDefined(dangerzoneid)) {
    dangerzoneid = self.dangerzoneid;
  }

  if(isDefined(dangerzoneid) && [[utility::getsharedfunc(#"spawn", #"isspawninfluenceractive")]](dangerzoneid)) {
    [[utility::getsharedfunc(#"spawn", #"removespawninfluencer")]](dangerzoneid);
  }

  self.dangerzoneid = undefined;
  self notify(#"danger_zone_removed");
}

function function_6356b61ad86581cc(targetlocation, iconname, owner, zoffset, lifetime, scriptablename) {
  dangermarker = spawn("script_model", targetlocation);
  dangermarker.icon = iconname;
  dangermarker.owner = owner;

  if(!isDefined(zoffset)) {
    zoffset = 50;
  }

  dangermarker.zoffset = zoffset;

  if(!isDefined(lifetime)) {
    lifetime = 5;
  }

  dangermarker.lifetime = lifetime;
  modelname = "tag_origin";

  if(isDefined(scriptablename)) {
    modelname = scriptablename;
    dangermarker.scriptable = scriptablename;
  }

  dangermarker setModel(modelname);
  dangermarker setotherent(owner);

  if(utility::issharedfuncdefined(#"game", #"requestobjectiveid")) {
    dangermarker.objidnum = [[utility::getsharedfunc(#"game", #"requestobjectiveid")]](99);
  }

  dangermarker function_50838faf7b2ef5ad(dangermarker.objidnum);
  dangermarker thread function_18590747d58927b9();
}

function private function_50838faf7b2ef5ad(objid) {
  icon = self.icon;
  owner = self.owner;
  zoffset = self.zoffset;
  objective_icon(objid, icon);
  objective_showtoplayersinmask(objid);
  objective_addclienttomask(objid, owner);
  objective_onentity(objid, self);
  objective_setzoffset(objid, zoffset);
  objective_setplayintro(objid, 0);
  objective_setplayoutro(objid, 0);
  objective_setbackground(objid, 1);

  if(level.teambased) {
    objective_setownerteam(objid, owner.team);
  } else {
    objective_setownerclient(objid, owner);
  }

  objective_state(objid, "current");
}

function private function_18590747d58927b9() {
  self endon(#"death");
  lifetime = self.lifetime;

  if(isDefined(self.scriptable)) {
    self setscriptablepartstate("target", "on", 0);
  }

  hostmigration::function_e4966571d4968fe9(lifetime);

  if(isDefined(self)) {
    if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
      [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.objidnum);
    }

    self delete();
  }
}

function streakcanseetarget(startpos, endpos, ignorelist) {
  icansee = 0;
  contents = trace::create_contents(0, 1, 0, 1, 1, 0);

  if(trace::ray_trace_passed(startpos, endpos, ignorelist, contents)) {
    icansee = 1;
  }

  return icansee;
}

function function_9c51f918f2c46115(startingpos, startingangles, var_b73036c14b59d133, flightdistance, ignorelist) {
  setdvarifuninitialized(@ "hash_313823a110b35022", 0);
  flightangles = (0, startingangles[1], 0);
  entforward = anglesToForward(flightangles);
  entright = anglestoright(flightangles);
  contents = trace::create_default_contents(1);

  if(!isDefined(flightdistance)) {
    flightdistance = 15000;
  }

  var_4159891f0b5bc03 = [startingpos - entforward * flightdistance, startingpos + entforward * flightdistance, startingpos + entright * flightdistance, startingpos - entright * flightdistance, startingpos + (entforward + entright) * flightdistance, startingpos + (entforward - entright) * flightdistance, startingpos + (entright - entforward) * flightdistance, startingpos + (-1 * entforward - entright) * flightdistance];

  if(!isDefined(var_b73036c14b59d133)) {
    var_b73036c14b59d133 = 512;
  }

  flightpath = spawnStruct();
  flightpath.start = startingpos;
  flightpath.end = undefined;
  flightpath.angles = undefined;

  debugdrawpath = getdvarint(@ "hash_313823a110b35022", 0);

  foreach(dirpos in var_4159891f0b5bc03) {
    var_8ba4b8834e7ce583 = vectorNormalize(dirpos - startingpos);
    endingpos = startingpos + var_8ba4b8834e7ce583 * flightdistance;
    traceresult = trace::sphere_trace(startingpos, endingpos, var_b73036c14b59d133, ignorelist, contents);

    if(isDefined(traceresult["hittype"]) && traceresult["hittype"] != "hittype_none") {
      positionhit = traceresult["position"];
      mindistthreshold = flightdistance * 0.75;
      mindistthresholdsq = mindistthreshold * mindistthreshold;

      if(distance2dsquared(startingpos, positionhit) >= mindistthresholdsq) {
        flightangles = vectortoangles(dirpos - startingpos);
        forwarddir = anglesToForward(flightangles);
        distdiff = distance2d(dirpos, positionhit);
        flightpath.end = dirpos - forwarddir * distdiff;
        flightpath.angles = flightangles;

        if(debugdrawpath) {
          level thread debug_utility::drawline(startingpos, dirpos, 30, (1, 1, 0));
          level thread debug_utility::drawsphere(positionhit, 50, 30, (1, 1, 0));
          level thread debug_utility::drawsphere(flightpath.end, 50, 30, (0, 1, 0));
        }

        break;
      }

      if(debugdrawpath) {
        level thread debug_utility::drawline(startingpos, dirpos, 30, (1, 0, 0));
        level thread debug_utility::drawsphere(positionhit, 50, 30, (1, 0, 0));
      }

      continue;
    } else {
      if(debugdrawpath) {
        level thread debug_utility::drawline(startingpos, dirpos, 30, (0, 1, 0));
      }
    }

    flightpath.end = dirpos;
    flightpath.angles = vectortoangles(dirpos - startingpos);
    break;
  }

  return flightpath;
}

function function_92b58f17af03198f(streakname, streakowner, hintstring, var_b9a68085ae16a617, var_c5cae0bb868c074c, hinticon, var_51ce1369e6f222cc, var_7e9dc92529ec1ac3) {
  if(!isDefined(streakowner)) {
    iprintln("<dev string:x3f2>");

    return;
  }

  if(!isDefined(streakowner.var_f71cd0657bc26adf)) {
    streakowner.var_f71cd0657bc26adf = [];
    level thread function_2aa564a23946109b(streakowner);
  }

  if(!isDefined(function_66160ad6f52dcbf5(streakname, streakowner, var_b9a68085ae16a617))) {
    if(!isDefined(streakowner.var_f71cd0657bc26adf[streakname])) {
      streakowner.var_f71cd0657bc26adf[streakname] = [];
    }

    useobj = spawn("script_model", self.origin);
    useobj setModel("tag_origin");
    useobj linkTo(self, function_e6297e9c110a410b(streakname), (0, 0, 0), (0, 0, 0));
    useobj.owner = streakowner;
    useobj.streakname = streakname;
    useobj.activeuseobject = 0;
    useobj.parentent = self;
    useobj.var_555022e9e2bb2127 = 0;
    useobj.var_4d9e72b8a25735a1 = istrue(var_c5cae0bb868c074c);

    if(utility::issharedfuncdefined(#"killstreak", #"setkillstreakcontrolpriority")) {
      useobj[[utility::getsharedfunc(#"killstreak", #"setkillstreakcontrolpriority")]](streakowner, hintstring, 360, 360, 65535, 65535, 1, 1);
    }

    if(isDefined(var_51ce1369e6f222cc)) {
      useobj setuseholdduration(var_51ce1369e6f222cc);
    }

    streakowner.var_f71cd0657bc26adf[streakname][var_b9a68085ae16a617] = useobj;

    if(streakname == "hover_jet") {
      if(!streakowner.remoteturretactive) {
        function_966fa988728dbfbf(useobj);
      }
    } else {
      function_966fa988728dbfbf(useobj);
    }

    level thread function_f297e0bb7db277c5(useobj);
    level thread function_8fd6d96c3946a806(useobj, var_7e9dc92529ec1ac3);
    return useobj;
  }
}

function private function_2aa564a23946109b(owner) {
  owner endon(#"disconnect");
  level endon(#"game_ended");

  setdevdvarifuninitialized(@ "hash_c2417142804c1c76", 0);

  focususe = getdvarint(@ "hash_c2417142804c1c76", 0);

  if(!focususe) {
    return;
  }

  while(true) {
    var_b2c46d4ec59fbecc = owner.var_f71cd0657bc26adf;
    var_51dcc320b1484073 = undefined;
    bestdistance = undefined;

    foreach(var_701a6e8f2c95a76b in var_b2c46d4ec59fbecc) {
      foreach(useobj in var_701a6e8f2c95a76b) {
        if(isDefined(useobj)) {
          if(function_b1ac3315d378db26(useobj)) {
            if(!isDefined(bestdistance)) {
              bestdistance = distance2dsquared(useobj.origin, owner getvieworigin());
              var_51dcc320b1484073 = useobj;
              continue;
            }

            newdistance = distance2dsquared(useobj.origin, owner getvieworigin());

            if(newdistance < bestdistance) {
              bestdistance = newdistance;
              var_51dcc320b1484073 = useobj;
            }
          }
        }
      }
    }

    if(isDefined(var_51dcc320b1484073)) {
      if(!function_6d9bd39f4b42df95(var_51dcc320b1484073)) {
        function_966fa988728dbfbf(var_51dcc320b1484073, 1);
      }
    }

    wait 0.05;
  }
}

function function_966fa988728dbfbf(useobj, highlight) {
  if(isDefined(useobj)) {
    owner = useobj.owner;

    if(isDefined(owner)) {
      function_9d7137eb1e7848f2(owner);
      var_23e02023c695785f = function_acd01e9515a3b842(owner);

      if(isDefined(var_23e02023c695785f)) {
        var_23e02023c695785f.var_555022e9e2bb2127 = 0;
        var_23e02023c695785f notify(#"hash_35ea742f5dccf4fa");
      }

      if(owner namespace_9d8e359c3b1041e5::isjuggernautsharedfunc()) {
        if(!useobj.var_4d9e72b8a25735a1) {
          function_bea4bda17e40ffb0(owner, useobj);
        } else {
          function_78bf21874602e770(useobj, highlight);
        }

        return;
      }

      if(owner.inlaststand) {
        function_bea4bda17e40ffb0(owner, useobj);
        return;
      }

      function_78bf21874602e770(useobj, highlight);
    }
  }
}

function private function_9d7137eb1e7848f2(owner) {
  activestreakobj = function_e90788a3eb76165b(owner);

  if(isDefined(activestreakobj)) {
    function_376bd9cf8daa8b21(activestreakobj);
  }
}

function private function_78bf21874602e770(useobj, highlight) {
  useobj enableplayeruse(useobj.owner);
  useobj.activeuseobject = 1;

  if(highlight) {
    useobj notify(#"useObj_start_highlight");
  }

  useobj.parentent.useobj = useobj;
}

function private function_376bd9cf8daa8b21(useobj) {
  useobj disableplayeruse(useobj.owner);
  useobj.activeuseobject = 0;
}

function function_bea4bda17e40ffb0(owner, useobjoverride) {
  if(!isPlayer(owner)) {
    iprintln("<dev string:x447>");

    return;
  }

  level thread function_5b758fa3902a0bf8(owner, useobjoverride);
}

function private function_5b758fa3902a0bf8(owner, useobjoverride) {
  level endon(#"game_ended");
  activestreakobj = function_e90788a3eb76165b(owner);

  if(isDefined(useobjoverride)) {
    activestreakobj = useobjoverride;
  }

  if(isDefined(activestreakobj)) {
    if(activestreakobj.var_4d9e72b8a25735a1 && owner namespace_9d8e359c3b1041e5::isjuggernautsharedfunc()) {
      return;
    }

    owner endon(#"disconnect");
    activestreakobj notify(#"hash_298330c0418e8851");
    activestreakobj endon(#"hash_298330c0418e8851");
    activestreakobj endon(#"hash_35ea742f5dccf4fa");
    activestreakobj endon(#"death");
    activestreakobj.var_555022e9e2bb2127 = 1;
    function_376bd9cf8daa8b21(activestreakobj);
    activestreakobj waittill(#"hash_7269af65208e3f69");
    function_78bf21874602e770(activestreakobj);
  }
}

function function_c463ddccb4054cc2(owner) {
  var_ee1c2107c51265f2 = function_acd01e9515a3b842(owner);

  if(isDefined(var_ee1c2107c51265f2)) {
    var_ee1c2107c51265f2.var_555022e9e2bb2127 = 0;
    var_ee1c2107c51265f2 notify(#"hash_7269af65208e3f69");
  }
}

function function_79acee879fb17c4a(owner, streakname) {
  if(!isDefined(owner.var_f71cd0657bc26adf)) {
    return;
  }

  foreach(var_1200d30f73065e57 in owner.var_f71cd0657bc26adf[streakname]) {
    function_78c6d27f0cc66c06(var_1200d30f73065e57, 0);
  }
}

function private function_f297e0bb7db277c5(useobj) {
  useobj endon(#"death");
  focususe = getdvarint(@ "hash_c2417142804c1c76", 0);

  if(!focususe) {
    return;
  }

  var_fd8c4ce7eca1e005 = "outline_nodepth_useobj_";
  function_aecb3e39b0ad4475(useobj, var_fd8c4ce7eca1e005 + "default");

  while(true) {
    result = useobj utility::waittill_any_return("useObj_start_highlight", "useObj_stop_highlight");

    if(result == "useObj_start_highlight") {
      useobj.highlighted = 1;
      function_aecb3e39b0ad4475(useobj, var_fd8c4ce7eca1e005 + "highlight");
      level childthread function_129dde8a1a0c467(useobj);
      continue;
    }

    useobj.highlighted = 0;
    function_aecb3e39b0ad4475(useobj, var_fd8c4ce7eca1e005 + "default");
  }
}

function private function_aecb3e39b0ad4475(useobj, outlineasset) {
  function_91c9efd5244cc54a(useobj);

  if(utility::issharedfuncdefined(#"outline", #"outlineenableforplayer")) {
    useobj.outlineid = [[utility::getsharedfunc(#"outline", #"outlineenableforplayer")]](useobj.parentent, useobj.owner, outlineasset, "killstreak");
  }
}

function private function_91c9efd5244cc54a(useobj) {
  if(isDefined(useobj.outlineid)) {
    if(utility::issharedfuncdefined(#"outline", #"outlinedisable")) {
      [[utility::getsharedfunc(#"outline", #"outlinedisable")]](useobj.outlineid, useobj.parentent);
    }
  }
}

function private function_129dde8a1a0c467(useobj) {
  while(function_b1ac3315d378db26(useobj)) {
    waitframe();
  }

  useobj notify(#"useObj_stop_highlight");
}

function private function_b1ac3315d378db26(useobj) {
  return useobj.owner worldpointinreticle_circle(useobj.origin, 80, 200);
}

function private function_6d9bd39f4b42df95(useobj) {
  return istrue(useobj.highlighted);
}

function private function_8fd6d96c3946a806(useobj, var_7e9dc92529ec1ac3) {
  level endon(#"game_ended");
  notifylist = ["death", "explode", "leaving", "crashing", "hacked"];

  if(isDefined(var_7e9dc92529ec1ac3)) {
    notifylist = var_7e9dc92529ec1ac3;
  }

  result = useobj.parentent utility::waittill_any_in_array_return(notifylist);
  function_78c6d27f0cc66c06(useobj);
}

function function_66160ad6f52dcbf5(streakname, owner, var_b9a68085ae16a617) {
  useobject = undefined;

  if(isDefined(owner.var_f71cd0657bc26adf[streakname][var_b9a68085ae16a617])) {
    useobject = owner.var_f71cd0657bc26adf[streakname][var_b9a68085ae16a617];
  }

  return useobject;
}

function function_e90788a3eb76165b(owner) {
  if(!(isDefined(owner) && isDefined(owner.var_f71cd0657bc26adf))) {
    return;
  }

  activeuseobj = undefined;

  foreach(var_701a6e8f2c95a76b in owner.var_f71cd0657bc26adf) {
    foreach(useobj in var_701a6e8f2c95a76b) {
      if(useobj.activeuseobject) {
        activeuseobj = useobj;
        break;
      }
    }
  }

  return activeuseobj;
}

function private function_acd01e9515a3b842(owner) {
  if(!(isDefined(owner) && isDefined(owner.var_f71cd0657bc26adf))) {
    return;
  }

  var_23e02023c695785f = undefined;

  foreach(var_701a6e8f2c95a76b in owner.var_f71cd0657bc26adf) {
    foreach(useobj in var_701a6e8f2c95a76b) {
      if(useobj.var_555022e9e2bb2127) {
        var_23e02023c695785f = useobj;
        break;
      }
    }
  }

  return var_23e02023c695785f;
}

function private function_b4d4294dd3f9b65d(useobj) {
  return istrue(useobj.activeuseobject);
}

function private function_e6297e9c110a410b(streakname) {
  bundle = function_f943c0602acdc2af(streakname);

  if(isDefined(bundle.linktotag)) {
    return bundle.linktotag;
  }

  return "tag_origin";
}

function private function_78c6d27f0cc66c06(useobj, var_d1498f2ef36609b1) {
  if(isDefined(useobj)) {
    if(!isDefined(var_d1498f2ef36609b1)) {
      var_d1498f2ef36609b1 = 1;
    }

    function_91c9efd5244cc54a(useobj);
    owner = useobj.owner;
    streakname = useobj.streakname;

    if(isDefined(owner)) {
      foreach(objid, var_1200d30f73065e57 in owner.var_f71cd0657bc26adf[streakname]) {
        if(var_1200d30f73065e57 == useobj) {
          owner.var_f71cd0657bc26adf[streakname][objid] = undefined;
        }
      }

      if(var_d1498f2ef36609b1) {
        function_376bd9cf8daa8b21(useobj);
        activeobjects = useobj.owner.var_f71cd0657bc26adf;

        if(activeobjects.size > 0) {
          newuseobj = undefined;

          foreach(var_701a6e8f2c95a76b in activeobjects) {
            foreach(activeobj in var_701a6e8f2c95a76b) {
              if(isDefined(activeobj) && activeobj.parentent != useobj.parentent) {
                newuseobj = activeobj;
                break;
              }
            }
          }

          if(isDefined(newuseobj)) {
            function_966fa988728dbfbf(newuseobj);
          }
        }
      }
    }

    useobj delete();
  }
}

function private function_9792e41d13b5978a() {
  self endon(#"death");

  while(true) {
    level thread debug_utility::drawsphere(self.origin, 10, 0.05, (0, 1, 0));
    wait 0.05;
  }
}

function function_3244fa2d2d2dac67(streakname) {
  return level.streakglobals.var_9e0ca257f60b78aa[streakname];
}

function function_785239235d790099(var_387ef6d4839d0489, var_516be9c5949b966f) {
  self endon(#"disconnect");

  if(var_516be9c5949b966f) {
    thread function_bc61c67673a39086();
    wait 0.05;
  }

  if(!isDefined(var_387ef6d4839d0489)) {
    var_387ef6d4839d0489 = "80_instant_noscale";
  }

  self lerpfovbypreset(var_387ef6d4839d0489);
}

function private function_bc61c67673a39086() {
  self endon(#"disconnect");
  self notify(#"hash_7a9ec5cbfb906624");
  self endon(#"hash_7a9ec5cbfb906624");
  self lerpfovscalefactor(0, 0);
  level waittill(#"start_game_ended");
  function_f1c03b279632ba1e();
}

function function_f1c03b279632ba1e() {
  self notify(#"hash_7a9ec5cbfb906624");
  thread function_785239235d790099("default");
  self lerpfovscalefactor(1, 0);
}

function function_f943c0602acdc2af(streakname) {
  return killstreak::function_85b2d8e857ab4898(streakname);
}

function function_87741a4d2a352cec(streakname) {
  return level.streakglobals.streakbundles[streakname].var_d80db24c90d421fb;
}

function function_b6b11f0a43228153(weaponobj) {
  var_fe5c2d510475007e = killstreak::getkillstreaknamefromweapon(weaponobj);

  if(!isDefined(var_fe5c2d510475007e)) {
    return;
  }

  bundle = function_f943c0602acdc2af(var_fe5c2d510475007e);
  return bundle;
}

function function_9ce4d95fd9ec1228(weaponobj) {
  bundle = function_b6b11f0a43228153(weaponobj);
  bundlehash = bundle.var_d80db24c90d421fb;
  return bundlehash;
}

function function_e88d91359aa0273() {
  if(level.nukecost) {
    return level.nukecost;
  }

  nukeref = level.gamemodebundle.nukeref ?? "nuke";
  var_5303c78e5c7ea26f = function_f943c0602acdc2af(nukeref);
  nukecost = var_5303c78e5c7ea26f.kills ?? 30;
  return nukecost;
}

function function_6348c97b79ee8a08(vehicle, owner, cleanupfunc, teleportvehicle, var_bbebaab60c4232ef) {
  if(!isDefined(vehicle)) {
    iprintln("<dev string:x4a2>");

    return;
  }

  vehicle function_9b17524926263186(0);

  if(var_bbebaab60c4232ef) {
    return;
  }

  if(isDefined(owner)) {
    owner endon(#"disconnect");
  }

  vehicle endon(#"death");
  vehicle endon(#"explode");
  level endon(#"game_ended");

  if(!isDefined(cleanupfunc)) {
    iprintln("<dev string:x506>");

    return;
  }

  debugteleport = getdvarint(@ "hash_5fbef6e1f0b6624c", 0);

  if(debugteleport) {
    teleportvehicle = 1;
  }

  var_1ed880df52e3f6df = spawnStruct();
  var_1ed880df52e3f6df.cleanupfunc = cleanupfunc;
  var_1ed880df52e3f6df.failurefunc = &function_b2e790ef833c55d;
  var_1ed880df52e3f6df.tryteleport = istrue(teleportvehicle);
  vehicle.var_1ed880df52e3f6df = var_1ed880df52e3f6df;

  while(true) {
    var_74cee9fb24b4e9a0 = getdvarint(@ "hash_873b7ff40bb2a37e", 0);

    if(var_74cee9fb24b4e9a0 > 0) {
      unstablevehiclelist = [vehicle];
      level notify(#"hash_1865f918bb86f0c2", unstablevehiclelist);

      if(var_74cee9fb24b4e9a0 == 1) {
        setDvar(@ "hash_873b7ff40bb2a37e", 0);
        wait 1;
      } else {
        wait 5;
      }

      vehicle.var_fd6626d450940184 = undefined;
    }

    waitframe();
  }
}

function private function_b2e790ef833c55d(reason) {
  self endon(#"death");
  self endon(#"explode");
  level endon(#"game_ended");

  if(self.var_fd6626d450940184) {
    return;
  }

  self.var_fd6626d450940184 = 1;
  killstreakintegrity = self.var_1ed880df52e3f6df;

  if(self.iscrashing || self.isleaving) {
    self thread[[killstreakintegrity.cleanupfunc]]();
    return;
  }

  if(!killstreakintegrity.tryteleport) {
    return;
  }

  result = function_1d2842e51535da95(self, 500);

  if(!result) {
    iprintln("<dev string:x555>");

    self thread[[killstreakintegrity.cleanupfunc]]();
  }
}

function function_cb23708aacf1bcc9(vehicle, var_2b1659fc7a1fc9cb) {
  if(game_utility::islargemap()) {
    return;
  }

  if(isDefined(vehicle.owner)) {
    vehicle.owner endon(#"disconnect");
  }

  vehicle endon(#"death");
  vehicle endon(#"explode");
  level endon(#"game_ended");
  outofbounds::registerentforoob(vehicle, "killstreak");

  if(isDefined(var_2b1659fc7a1fc9cb)) {
    vehicle.var_2b1659fc7a1fc9cb = var_2b1659fc7a1fc9cb;
  }

  airstrikeheight = getkillstreakairstrikeheightent();
  var_79e4024dba760173 = 3000;
  var_a2177e7c02c96665 = level.mapcenter ?? (0, 0, 0);
  level childthread function_6f0c3bb423882c9d(vehicle, var_79e4024dba760173, var_a2177e7c02c96665);
}

function private function_6f0c3bb423882c9d(vehicle, var_79e4024dba760173, var_a2177e7c02c96665) {
  vehicle endon(#"death");
  vehicle endon(#"crashing");
  var_310eb32985bd2183 = var_79e4024dba760173 * var_79e4024dba760173;

  setdvarifuninitialized(@ "hash_567cc0058f47dbf", var_79e4024dba760173);

  oobtrigger = level.outofboundstriggers[0];

  if(!isDefined(oobtrigger)) {
    iprintlnbold("<dev string:x5aa>");

    return;
  }

  while(true) {
    override = getdvarint(@ "hash_567cc0058f47dbf", var_79e4024dba760173);

    if(override != var_79e4024dba760173) {
      var_310eb32985bd2183 = override * override;
    }

    var_57a2c5156d9e151f = distance2dsquared(vehicle.origin, var_a2177e7c02c96665);

    if(var_57a2c5156d9e151f >= var_310eb32985bd2183) {
      if(!vehicle.var_4dcb2fffc1cc639f) {
        vehicle.var_65c6b1940f2e9d1f = undefined;
        vehicle.var_4dcb2fffc1cc639f = 1;
      }
    } else if(vehicle.var_4dcb2fffc1cc639f) {
      vehicle.var_65c6b1940f2e9d1f = 1;
      vehicle.var_4dcb2fffc1cc639f = undefined;
    }

    wait 0.05;
  }
}

function function_1d2842e51535da95(vehicle, distanceoffset) {
  vehicle endon(#"death");
  vehicle endon(#"explode");
  vehicle endon(#"leaving");
  vehicle endon(#"crashing");
  level endon(#"game_ended");
  vehicleorigin = vehicle.origin;
  forward = anglesToForward(vehicle.angles);
  right = anglestoright(vehicle.angles);
  up = anglestoup(vehicle.angles);
  contents = trace::create_default_contents(1);
  ignore = vehicle;
  locationchecks = [vehicleorigin + forward * distanceoffset, vehicleorigin - forward * distanceoffset, vehicleorigin + right * distanceoffset, vehicleorigin - right * distanceoffset, vehicleorigin + up * distanceoffset, vehicleorigin - up * distanceoffset, vehicleorigin + 0.707 * (forward + right) * distanceoffset, vehicleorigin + 0.707 * (forward - right) * distanceoffset, vehicleorigin + 0.707 * (right - forward) * distanceoffset, vehicleorigin + 0.707 * (-1 * forward - right) * distanceoffset];
  var_81ddafb4f0b7e910 = 0;

  foreach(potentiallocation in locationchecks) {
    if(trace::sphere_trace_passed(vehicleorigin, potentiallocation, 300, ignore, contents)) {
      level thread debug_utility::drawline(vehicleorigin, potentiallocation, 30, (0, 1, 0));
      level thread debug_utility::drawsphere(potentiallocation, 25, 30, (0, 1, 0));

      vehicle vehicle_teleport(potentiallocation, vehicle.angles);
      var_81ddafb4f0b7e910 = 1;
      break;
    }

    wait 0.05;
  }

  return var_81ddafb4f0b7e910;
}

function function_802f695dcbbeb824(owner, streakinfo, spawnloc, spawnangles, var_a213b0eb2076a1e7, var_65354c0b7473812, deathfunc, removefunc, spawndata) {
  streakname = streakinfo.streakname;
  bundle = function_f943c0602acdc2af(streakname);

  if(isDefined(bundle) && isDefined(streakinfo) && isDefined(streakinfo.mpstreaksysteminfo) && isDefined(streakinfo.mpstreaksysteminfo.blueprintindex)) {
    bundle = function_9e9b7aee0666a23f(bundle, streakinfo.mpstreaksysteminfo.blueprintindex);
  }

  if(!isDefined(spawndata)) {
    spawndata = spawnStruct();
  }

  spawndata.origin = spawnloc;
  spawndata.angles = spawnangles ?? owner.angles;
  spawndata.team = owner.team;
  spawndata.modelname = bundle.modelbase;
  spawndata vehicle_spawn::prevent_respawn();
  vehicle = undefined;

  if(bundle.var_5e5355e63232bd08) {
    if(vehicle::has_data(getxhashasset(bundle.deployedvehicle))) {
      data = vehicle::get_data(getxhashasset(bundle.deployedvehicle));

      if(data.damage.ignoreoob) {
        spawndata vehicle_spawn::set_flag(11);
      }
    }

    vehicle = vehicle::spawn(getxhashasset(bundle.deployedvehicle), spawndata);
  } else if(isDefined(bundle.deployedvehiclebundle)) {
    if(bundle.deployedvehiclebundle.damage.ignoreoob) {
      spawndata vehicle_spawn::set_flag(11);
    }

    vehicle = vehicle::spawn(function_9f067a51fb15854(bundle.deployedvehiclebundle), spawndata);
  } else {
    spawndata.targetname = streakname;
    spawndata.vehicletype = bundle.deployedvehicle;
    faildata = spawnStruct();
    vehicle = vehicle_tracking::spawn_vehicle(spawndata, faildata);
  }

  if(!isDefined(vehicle)) {
    return;
  }

  if(isDefined(bundle.maxhealth)) {
    vehicle.maxhealth = bundle.maxhealth;
    vehicle.health = bundle.maxhealth;
  }

  if(!isDefined(vehicle.owner)) {
    vehicle.owner = owner;
  }

  if(!isDefined(vehicle.team)) {
    vehicle.team = owner.team;
  }

  if(!isDefined(vehicle.vehiclename)) {
    vehicle.vehiclename = function_9f067a51fb15854(spawndata.vehicletype);
  }

  vehicle.streakinfo = streakinfo;
  vehicle.tanktype = streakname;
  vehicle.lifetime = bundle.lifetime;

  var_ae24eaad32921ae2 = getdvarint(@ "hash_2c01d701bac5d9d3", 0);

  if(var_ae24eaad32921ae2) {
    vehicle.lifetime = 9999;
  }

  vehicle_damage::function_f22ce6c0cf2d903b(vehicle);
  level thread function_6348c97b79ee8a08(vehicle, vehicle.owner, deathfunc);
  vehicle = function_f2dcf053ee32cbbe(vehicle);
  weapon_utility::setlockedoncallback(vehicle, &function_2ac36ce174f455a8);
  weapon_utility::setlockedonremovedcallback(vehicle, &function_abd7943686667b46);
  vehicle sentientpoolmanager::registersentient("Killstreak_Ground", vehicle.owner);
  spawnlogic::addspawnviewer(vehicle);

  if(bundle.isground) {
    vehicle.maxspeedforward = vehicle vehicle_gettopspeedforward();
    vehicle.maxspeedreverse = vehicle vehicle_gettopspeedreverse();
    data = spawnStruct();
    data.deathoverridecallback = &function_b1d001969b8b03dd;
    vehicle thread movers::handle_moving_platforms(data);
  }

  vehicle.childoutlineents = [vehicle];
  function_e35e972766437006(vehicle, var_a213b0eb2076a1e7, var_65354c0b7473812, deathfunc, removefunc);

  if(bundle.var_c56b0231474b9c98) {
    outofbounds::registerentforoob(vehicle, "killstreak");
  }

  function_2e83aa2265513a59(vehicle);
  function_2e83aa2265513a59(vehicle, 1);
  function_f470ce74ddcc91b9(vehicle);
  function_6930484c5bb41ed4(vehicle);
  return vehicle;
}

function private function_9e9b7aee0666a23f(bundle, blueprintindex) {
  genericblueprintname = undefined;

  if(bundle.genericblueprintlist.blueprints.size > 0 && blueprintindex > 0) {
    genericblueprintname = bundle.genericblueprintlist.blueprints[blueprintindex - 1].genericblueprint;
  } else if(isDefined(bundle.genericblueprintlist.blueprint_default)) {
    genericblueprintname = bundle.genericblueprintlist.blueprint_default;
  }

  var_26e1fa796a5f83d1 = bundle.var_e0230db751877a59 ?? bundle.var_b10905350747afcc;

  if(isDefined(genericblueprintname)) {
    var_26e1fa796a5f83d1 = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(genericblueprintname, #"xmodel", #"xcompositemodel");
  }

  bundle.modelbase = var_26e1fa796a5f83d1;
  return bundle;
}

function private function_9f067a51fb15854(var_f518fe9aba9af002) {
  var_822ee5de03b7b5e = undefined;
  var_392972dd4d85c2d8 = strtok(var_f518fe9aba9af002, "_");

  foreach(token in var_392972dd4d85c2d8) {
    if(token == "mp") {
      break;
    }

    if(isDefined(var_822ee5de03b7b5e)) {
      var_822ee5de03b7b5e = var_822ee5de03b7b5e + "_" + token;
      continue;
    }

    var_822ee5de03b7b5e = token;
  }

  return var_822ee5de03b7b5e;
}

function private function_2ac36ce174f455a8() {
  var_deb596d315f498c8 = self hascomponent("p2p");

  if(var_deb596d315f498c8) {
    return;
  }

  vehicle_omnvar::show_warning("missileLocking", self.owner, "killstreak");
}

function private function_abd7943686667b46() {
  var_deb596d315f498c8 = self hascomponent("p2p");

  if(var_deb596d315f498c8) {
    return;
  }

  vehicle_omnvar::hide_warning("missileLocking", self.owner, "killstreak");
}

function private function_e35e972766437006(vehicle, var_a213b0eb2076a1e7, var_65354c0b7473812, deathfunc, removefunc) {
  streakname = vehicle.streakinfo.streakname;
  bundle = function_f943c0602acdc2af(streakname);
  vehicleref = streakname;

  if(bundle.var_5e5355e63232bd08) {
    vehicleref = getxhashasset(bundle.deployedvehicle);
  } else if(isDefined(bundle.deployedvehiclebundle)) {
    vehicleref = function_9f067a51fb15854(bundle.deployedvehiclebundle);

    if(isstring(vehicleref) && vehicle::has_data(vehicleref)) {
      if(level.projectbundle.var_53c4124af039142e) {
        if(isDefined(vehicle::get_data(vehicleref).vehicle)) {
          vehicleref = vehicle::get_data(vehicleref).vehicle;
        }
      } else if(isDefined(vehicle::get_data(vehicleref).bundlename)) {
        vehicleref = vehicle::get_data(vehicleref).bundlename;
      }
    }
  }

  function_534056f647761135(vehicle, vehicleref, var_a213b0eb2076a1e7, var_65354c0b7473812, deathfunc, removefunc);
  vehicle function_b555369eba6b0252(1, int(vehicle.health * 0.75), &function_3b845e11f35506b6);
  vehicle function_b555369eba6b0252(2, int(vehicle.health * 0.5), &function_7596666d132298b3);
  vehicle function_b555369eba6b0252(3, int(vehicle.health * 0.25), &function_f96369ec86baca83);
}

function private function_534056f647761135(vehicle, vehicleref, var_a213b0eb2076a1e7, var_65354c0b7473812, deathfunc, removefunc) {
  var_a213b0eb2076a1e7 = var_a213b0eb2076a1e7 ?? &function_eb06ce1c34e659a;
  var_65354c0b7473812 = var_65354c0b7473812 ?? &function_1dc97336abb7f983;
  deathfunc = deathfunc ?? &function_ee55c90b7dc4eac2;
  vehicle_damage::set_pre_mod_damage_callback(vehicleref, var_a213b0eb2076a1e7);
  vehicle_damage::set_post_mod_damage_callback(vehicleref, var_65354c0b7473812);
  vehicle_damage::set_death_callback(vehicleref, deathfunc);

  if(isDefined(removefunc)) {
    vehicle.var_f736be8d41f7109 = removefunc;
  }
}

function private function_eb06ce1c34e659a(data) {
  damage = data.damage;
  attacker = data.attacker;
  return true;
}

function private function_1dc97336abb7f983(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  idflags = data.idflags;
  newhealth = self.health - damage;

  if(newhealth <= 0) {
    newhealth = 0;
  }

  killstreak_updatedamagestate(newhealth);
  return true;
}

function private function_3b845e11f35506b6() {
  if(self getscriptablehaspart("body_damage_light")) {
    self setscriptablepartstate("body_damage_light", "on");
    return;
  }

  if(self getscriptablehaspart("damageLight")) {
    self setscriptablepartstate("damageLight", "lowSpeed", 0);
  }
}

function private function_7596666d132298b3() {
  if(self getscriptablehaspart("body_damage_medium")) {
    self setscriptablepartstate("body_damage_medium", "on");
    return;
  }

  if(self getscriptablehaspart("damageMedium")) {
    self setscriptablepartstate("damageLight", "off", 0);
    self setscriptablepartstate("damageMedium", "lowSpeed", 0);
  }
}

function private function_f96369ec86baca83() {
  if(self getscriptablehaspart("body_damage_heavy")) {
    self setscriptablepartstate("body_damage_heavy", "on");
    return;
  }

  if(self getscriptablehaspart("damageHeavy")) {
    self setscriptablepartstate("damageMedium", "off", 0);
    self setscriptablepartstate("damageHeavy", "lowSpeed", 0);
  }
}

function private function_ee55c90b7dc4eac2(data) {
  if(!isDefined(scorepopup)) {
    scorepopup = "destroyed_" + self.streakname;
  }

  if(!isDefined(vodestroyed)) {
    vodestroyed = "destroyed_" + self.streakname;
  }

  if(!isDefined(destroyedsplash)) {
    destroyedsplash = "callout_destroyed_" + self.streakname;
  }

  skipdeathnotify = 1;
  damage::onkillstreakkilled(self.streakname, data.attacker, data.objweapon, data.meansofdeath, data.damage, scorepopup, vodestroyed, destroyedsplash, skipdeathnotify);
  thread function_732fe7c86dbeedfa(data);
}

function private function_732fe7c86dbeedfa(data) {
  if(self.isdying) {
    return;
  }

  function_6d0063da22401055(self);
  function_2ddcff128dcf48e8(self);
}

function private function_6d0063da22401055(vehicle) {
  vehicle notify(#"explode");
  vehicle.isdying = 1;
  vehicle stoploopsound();
  wait 0.25;
}

function private function_2ddcff128dcf48e8(vehicle) {
  if(!isDefined(vehicle)) {
    assertmsg("<dev string:x600>");
    return;
  }

  if(isDefined(vehicle.var_f736be8d41f7109)) {
    [[vehicle.var_f736be8d41f7109]](vehicle);
  }

  bundle = function_f943c0602acdc2af(vehicle.streakinfo.streakname);

  if(bundle.var_5e5355e63232bd08 || isDefined(bundle.deployedvehiclebundle)) {
    vehicle::death(vehicle);
    return;
  }

  vehicle_tracking::deregister_instance(vehicle);
  vehicle_tracking::delete_vehicle(vehicle);
}

function private function_2e83aa2265513a59(vehicle, var_9b55f122c8a2773a, var_7e8e0e949db4b387, var_6b2142490d56edba) {
  if(var_9b55f122c8a2773a) {
    var_7e8e0e949db4b387 = var_7e8e0e949db4b387 ?? &function_f6048e02b636cb29;
    var_6b2142490d56edba = var_6b2142490d56edba ?? &function_b1a7349b0cfb6870;

    if(level.killstreak_emp_initialized) {
      vehicle.ksempapplycallback = var_7e8e0e949db4b387;
    }

    if(level.killstreak_emp_initialized) {
      vehicle.ksempclearcallback = var_6b2142490d56edba;
    }

    return;
  }

  var_7e8e0e949db4b387 = var_7e8e0e949db4b387 ?? &function_a5fb01db9d8bcb7b;
  var_6b2142490d56edba = var_6b2142490d56edba ?? &function_56db887ad49dba;
  vehicle emp_debuff::set_start_emp_callback(var_7e8e0e949db4b387);
  vehicle emp_debuff::set_clear_emp_callback(var_6b2142490d56edba);
}

function private function_f470ce74ddcc91b9(vehicle, var_c7162a234b4bdf, var_231d00ef6afb7e42) {
  var_c7162a234b4bdf = var_c7162a234b4bdf ?? &function_d96ed94df9a6001b;
  var_231d00ef6afb7e42 = var_231d00ef6afb7e42 ?? &function_7ae19c59351a925a;
  vehicle chaff_debuff::function_4118b0299dc40ea(var_c7162a234b4bdf);
  vehicle chaff_debuff::function_324dd42a2703bc25(var_231d00ef6afb7e42);
}

function private function_6930484c5bb41ed4(vehicle, var_ce1639a4c97f4ecd, var_38f7e81e0feb0e09) {
  var_ce1639a4c97f4ecd = var_ce1639a4c97f4ecd ?? &function_9718c8dc1d5c023c;
  var_38f7e81e0feb0e09 = var_38f7e81e0feb0e09 ?? &function_bfb55add1ef9758d;
  vehicle haywire::function_7f69a1eb3d590f76(var_ce1639a4c97f4ecd);
  vehicle haywire::function_d7496c23fe4085d4(var_38f7e81e0feb0e09);
}

function private function_a5fb01db9d8bcb7b(data) {
  if(!isDefined(self.owner)) {
    return;
  }

  function_3cd56be406a3386c(1);
  self vehicle_turnengineoff();
}

function private function_f6048e02b636cb29(data) {
  function_a5fb01db9d8bcb7b(data);
}

function private function_56db887ad49dba(isdeath) {
  if(!isDefined(self.owner)) {
    return;
  }

  self vehicle_turnengineon();

  if(!isdeath) {
    function_3cd56be406a3386c(0);
  }

  self.owner thread emp_debuff::stop_emp_scramble(5);
}

function private function_b1a7349b0cfb6870(data) {
  function_56db887ad49dba();
}

function private function_d96ed94df9a6001b(data) {
  if(!isDefined(self.owner)) {
    return;
  }

  function_3cd56be406a3386c(1);
  self vehicle_turnengineoff();

  if(isPlayer(self.owner)) {
    self.owner thread chaff_debuff::function_f966e23bd8f1adb5(5);
  }
}

function private function_7ae19c59351a925a(isdeath) {
  if(!isDefined(self.owner)) {
    return;
  }

  self vehicle_turnengineon();

  if(!isdeath) {
    function_3cd56be406a3386c(0);
  }

  self.owner thread chaff_debuff::function_c1fa63136ba5a433(5);
}

function private function_9718c8dc1d5c023c(data) {
  remotetank = data.victim;

  if(!isDefined(remotetank.owner) || remotetank.ishaywire) {
    return;
  }

  var_deb596d315f498c8 = self hascomponent("p2p");

  if(!var_deb596d315f498c8) {
    vehicle_omnvar::show_warning("shockStickAttached", remotetank.owner, remotetank vehicle::get_ref());
  }

  remotetank.ishaywire = 1;
}

function private function_bfb55add1ef9758d(data) {
  remotetank = data.victim;

  if(!isDefined(remotetank.owner)) {
    return;
  }

  var_deb596d315f498c8 = self hascomponent("p2p");

  if(!var_deb596d315f498c8) {
    vehicle_omnvar::hide_warning("shockStickAttached", remotetank.owner, remotetank vehicle::get_ref());
  }

  remotetank.ishaywire = 0;
}

function private function_3cd56be406a3386c(isenabled) {
  var_deb596d315f498c8 = self hascomponent("p2p");

  if(!var_deb596d315f498c8) {
    self.owner player_utility::_freezelookcontrols(isenabled);
    self.owner player_utility::_freezecontrols(isenabled);
  }

  function_f9d66a45e0548609(isenabled, var_deb596d315f498c8);
}

function private function_f9d66a45e0548609(isenabled, var_deb596d315f498c8) {
  if(!isenabled) {
    if(var_deb596d315f498c8) {
      self setconfigvalue("p2p", "pause", 1);
    } else {
      vehicle_omnvar::show_warning("movementDisabled", self.owner, vehicle::get_ref());
      self function_92e333ef50ff2c83(1);
      self.veh_throttle = 0;
    }

    return;
  }

  if(var_deb596d315f498c8) {
    self setconfigvalue("p2p", "resume", 1);
    return;
  }

  vehicle_omnvar::hide_warning("movementDisabled", self.owner, vehicle::get_ref());
  self function_92e333ef50ff2c83(0);
}

function private function_b1d001969b8b03dd(data) {
  if(isDefined(self.deathfunc)) {
    [[self.deathfunc]](data);
  }
}

function private function_f2dcf053ee32cbbe(vehicle) {
  vehicle setentityhudoutlinedata(3, vehicle.team);
  return vehicle;
}

function function_b80f6b1fd6002e2d(attacker, target, ignorelist) {
  if(!isDefined(target)) {
    return false;
  }

  if(isarray(ignorelist) && arraycontains(ignorelist, target)) {
    return false;
  }

  if(isPlayer(target)) {
    if(!target player::isreallyalive() || target.sessionstate != "playing") {
      return false;
    }

    if(target.notarget) {
      return false;
    }

    if(target == attacker.owner) {
      return false;
    }

    if(!isDefined(target.pers["team"])) {
      return false;
    }

    if(target.pers["team"] == "spectator") {
      return false;
    }

    if(level.teambased) {
      if(target.pers["team"] == attacker.team) {
        return false;
      }
    }

    if(isDefined(target.perks["specialty_blindeye"])) {
      return false;
    }
  } else if(isagent(target)) {
    if(!isalive(target)) {
      return false;
    }

    if(isDefined(target.agent_type) && issubstr(target.agent_type, "civilian")) {
      return false;
    }

    if(level.teambased) {
      if(target.team == attacker.team) {
        return false;
      }
    }
  }

  return true;
}

function function_aff5860402b132d7(friendlyteam) {
  foreach(team in level.teamnamelist) {
    if(team == friendlyteam) {
      continue;
    }

    if(level.var_f3d1cde89907a07a) {
      foreach(squadindex, squad in level.squaddata[team]) {
        index = squadindex;

        if(level.uavmodels[index].size > 0) {
          foreach(uav in level.uavmodels[index]) {
            if(isDefined(uav.uavtype) && uav.uavtype != "counter_uav") {
              return true;
            }
          }
        }
      }

      continue;
    }

    if(level.uavmodels[team].size > 0) {
      foreach(uav in level.uavmodels[team]) {
        if(isDefined(uav.uavtype) && uav.uavtype != "counter_uav") {
          return true;
        }
      }
    }
  }

  return false;
}

function function_42e821f8603be9e6(enemy) {
  if(uav_bigmap::function_cdd5542320f92744()) {
    return ((teamhasuav_ignorecuav(self.team) || uav_bigmap::function_45375faf54fa8ecc(self, enemy)) && !enemy helper_drone::function_11513d6fb722aba8());
  }

  return teamhasuav(self.team);
}

function teamhasuav(team) {
  foreach(entry in level.teamnamelist) {
    if(entry == team) {
      continue;
    }

    if(isDefined(level.uavmodels)) {
      if(level.var_f3d1cde89907a07a) {
        foreach(squadindex, squadarray in level.squaddata[entry]) {
          index = squadindex;

          if(level.uavmodels[index].size > 0) {
            foreach(uav in level.uavmodels[index]) {
              if(!isDefined(uav)) {
                continue;
              }

              if(uav.uavtype == "counter_uav") {
                return false;
              }
            }
          }
        }

        continue;
      }

      if(level.uavmodels[entry].size > 0) {
        foreach(uav in level.uavmodels[entry]) {
          if(!isDefined(uav)) {
            continue;
          }

          if(uav.uavtype == "counter_uav") {
            return false;
          }
        }
      }
    }
  }

  if(isDefined(level.uavmodels)) {
    if(level.var_f3d1cde89907a07a) {
      foreach(squadindex, squadarray in level.squaddata[team]) {
        index = squadindex;

        if(level.uavmodels[index].size > 0) {
          foreach(uav in level.uavmodels[index]) {
            if(!isDefined(uav)) {
              continue;
            }

            if(uav.uavtype == "uav" || uav.uavtype == "directional_uav") {
              return true;
            }
          }
        }
      }
    } else if(level.uavmodels[team].size > 0) {
      foreach(uav in level.uavmodels[team]) {
        if(!isDefined(uav)) {
          continue;
        }

        if(uav.uavtype == "uav" || uav.uavtype == "directional_uav") {
          return true;
        }
      }
    }
  }

  if(level.var_d0e77ff44ad01536.size > 0) {
    foreach(falseflag in level.var_d0e77ff44ad01536) {
      if(!isDefined(falseflag.owner) || !isDefined(falseflag.owner.team)) {
        continue;
      }

      if(falseflag.owner.team == team) {
        return true;
      }
    }
  }

  return false;
}

function teamhasuav_ignorecuav(team) {
  if(isDefined(level.uavmodels)) {
    if(level.var_f3d1cde89907a07a) {
      foreach(squadindex, squadarray in level.squaddata[team]) {
        index = squadindex;

        if(level.uavmodels[index].size > 0) {
          foreach(uav in level.uavmodels[index]) {
            if(!isDefined(uav)) {
              continue;
            }

            if(uav.uavtype == "uav" || uav.uavtype == "directional_uav") {
              return true;
            }
          }
        }
      }
    } else if(level.uavmodels[team].size > 0) {
      foreach(uav in level.uavmodels[team]) {
        if(!isDefined(uav)) {
          continue;
        }

        if(uav.uavtype == "uav" || uav.uavtype == "directional_uav") {
          return true;
        }
      }
    }
  }

  if(isDefined(level.var_9f462aa58e87d9c9)) {
    if(level.var_f3d1cde89907a07a) {
      foreach(squadindex, squadarray in level.squaddata[team]) {
        index = squadindex;

        if(level.var_9f462aa58e87d9c9[index].size > 0) {
          foreach(uav in level.var_9f462aa58e87d9c9[index]) {
            if(!isDefined(uav)) {
              continue;
            }

            if(uav.uavtype == "uav" || uav.uavtype == "directional_uav") {
              return true;
            }
          }
        }
      }
    } else if(level.var_9f462aa58e87d9c9[team].size > 0) {
      foreach(uav in level.var_9f462aa58e87d9c9[team]) {
        if(!isDefined(uav)) {
          continue;
        }

        if(uav.uavtype == "uav" || uav.uavtype == "directional_uav") {
          return true;
        }
      }
    }
  }

  return false;
}

function enemyhascuav(team) {
  if(level.supportdrones.size > 0) {
    foreach(drone in level.supportdrones) {
      if(level.teambased && drone.team == team) {
        continue;
      }

      if(drone.helperdronetype == "scrambler_drone_guard") {
        return true;
      }
    }
  }

  return false;
}

function isuavactiveforteam(team, squadindex) {
  index = squadindex ?? team;

  if(!isDefined(level.uavmodels[index])) {
    return false;
  }

  return level.uavmodels[index].size > 0;
}

function function_479014a0a76bf3f7(team, squadindex) {
  index = squadindex ?? team;

  if(!isDefined(level.uavmodels[index])) {
    return false;
  }

  foreach(uav in level.uavmodels[index]) {
    if(!isDefined(uav)) {
      continue;
    }

    if(uav.uavtype == "uav" || uav.uavtype == "directional_uav") {
      return true;
    }
  }

  return false;
}

function getkillstreakdeployweapon(streakname) {
  deployweapon = undefined;

  switch (streakname) {
    case #"hash_2289ec11d77bce8f":
    case #"hash_56979e0566996b2e":
    case #"hash_887ad77192b9c4fb":
      deployweapon = "deploy_airdrop_mp";
      break;
    case #"hash_4ad475e6e15635bd":
    case #"hash_e65b15f734e5ab84":
      deployweapon = "deploy_juggernaut_mp";
      break;
    case #"hash_9e36e3bd3a9dd00d":
      deployweapon = "ks_assault_drone_mp";
      break;
    case #"hash_691f39dddd9116b8":
    case #"hash_c03ed6f6f4fe9dad":
    case #"hash_e1c89484d98f3ec7":
    case #"hash_e477c24ee18bb2f6":
    case #"hash_f64c697bfb4c6b54":
      deployweapon = "ks_gesture_generic_mp";
      break;
    case #"hash_27002778019fb447":
    case #"hash_634b246c3da5c56f":
    case #"hash_e171e5b86ef0a4cc":
      deployweapon = "ks_gesture_phone_mp";
      break;
    case #"hash_b4ac3581c343a029":
      deployweapon = "iw9_laser_large_ir_mp";
      break;
    case #"hash_8c766d6477287bb6":
      deployweapon = "iw9_spotter_scope_mp";
      break;
    case #"hash_28d0236400e33fd0":
    case #"hash_349713b5ad494dda":
    case #"hash_413c38e72fe8b5bf":
    case #"hash_6362d6aae3e5a62e":
    case #"hash_c45eaeb429cf1944":
    case #"hash_cf0ef5bef19a311b":
    case #"hash_ed469a6bfff6b265":
      deployweapon = "ks_remote_device_mp";
      break;
    case #"hash_bf2f9adbd2b41d5":
    case #"hash_4220be38a5f150b8":
    case #"hash_a1031216158c7882":
    case #"hash_b161e185f1b8e117":
    case #"hash_e6bea339d3cbd3e8":
      deployweapon = "ks_remote_map_mp";
      break;
    case #"hash_52d9b7ed584bec3e":
      deployweapon = "deploy_manual_turret_mp";
      break;
    case #"hash_4d5aa76e8707f47b":
      deployweapon = "deploy_sentry_mp";
      break;
    case #"hash_ab5712e297cd430e":
      deployweapon = "deploy_remote_turret_mp";
      break;
    case #"hash_195360490caa3220":
      deployweapon = "ks_remote_nuke_mp";
      break;
  }

  return deployweapon;
}

function iskillstreakdeployweapon(weapon) {
  if(!isDefined(weapon)) {
    assertmsg("<dev string:x66c>");
    return 0;
  }

  weaponname = undefined;

  if(isweapon(weapon)) {
    weaponname = weapon.basename;
  } else {
    weaponname = weapon::getweaponassetname(weapon);

    if(!isDefined(weaponname)) {
      weaponname = weapon;
    }
  }

  var_e3d49e7eab9776e9 = 0;

  switch (weaponname) {
    case #"hash_14ab8140c657b518":
    case #"hash_1898ea54a0bc6404":
    case #"hash_33c7f389fa9d6dd5":
    case #"hash_348d48446d91aedd":
    case #"hash_405f9521b5ee8402":
    case #"hash_448b7248104bfa9c":
    case #"hash_45e409945333f912":
    case #"hash_7c4413e7cf0adce3":
    case #"hash_807ae3204119bd41":
    case #"hash_879b8ea58093f02c":
    case #"hash_aacdf3a6d5b91585":
    case #"hash_b43c2e4c05fafc4b":
    case #"hash_c280a34cde90f5eb":
    case #"hash_d9266153a899a37c":
    case #"hash_f194befae42e3476":
      var_e3d49e7eab9776e9 = 1;
      break;
  }

  return var_e3d49e7eab9776e9;
}

function function_d84b70a08674a174(weaponobj) {
  var_8086c3a12b7ee8f6 = 0;

  if(!(isDefined(weaponobj) && isDefined(weaponobj.basename))) {
    return var_8086c3a12b7ee8f6;
  }

  switch (weaponobj.basename) {
    case #"hash_b43c2e4c05fafc4b":
      var_8086c3a12b7ee8f6 = 1;
      break;
  }

  return var_8086c3a12b7ee8f6;
}

function function_1b357b025e90e8cc(weaponobj) {
  var_610e51869032dbf2 = 0;

  if(!(isDefined(weaponobj) && isDefined(weaponobj.basename))) {
    return var_610e51869032dbf2;
  }

  switch (weaponobj.basename) {
    case #"hash_33c7f389fa9d6dd5":
      var_610e51869032dbf2 = 1;
      break;
  }

  return var_610e51869032dbf2;
}

function function_75333d343673ab1c(weaponobj) {
  var_3d7c38623597a046 = 0;

  if(!(isDefined(weaponobj) && isDefined(weaponobj.basename))) {
    return var_3d7c38623597a046;
  }

  switch (weaponobj.basename) {
    case #"hash_5f2ad7140f378ee1":
    case #"hash_f194befae42e3476":
      var_3d7c38623597a046 = 1;
      break;
  }

  return var_3d7c38623597a046;
}

function iskillstreakgestureweapon(weaponobj) {
  isgestureweapon = 0;

  if(!(isDefined(weaponobj) && isDefined(weaponobj.basename))) {
    return isgestureweapon;
  }

  switch (weaponobj.basename) {
    case #"hash_c280a34cde90f5eb":
    case #"hash_d9266153a899a37c":
      isgestureweapon = 1;
      break;
  }

  return isgestureweapon;
}

function getkillstreakgameweapons(streakname) {
  ingameweapons = [];

  switch (streakname) {
    case #"hash_4ad475e6e15635bd":
      var_bb4d5974aeb87ccd = level.streakglobals.streakbundles[streakname];
      var_52603d9eb229bc67 = getscriptbundle(var_bb4d5974aeb87ccd.var_b35bb5546fa92f2c);

      if(var_52603d9eb229bc67) {
        if(var_52603d9eb229bc67.primaryweapon) {
          ingameweapons[ingameweapons.size] = var_52603d9eb229bc67.primaryweapon;
        }

        if(var_52603d9eb229bc67.secondaryweapon) {
          ingameweapons[ingameweapons.size] = var_52603d9eb229bc67.secondaryweapon;
        }
      } else {
        assertmsg("<dev string:x6a0>");
      }

      break;
    case #"hash_52d9b7ed584bec3e":
      ingameweapons = ["manual_turret_mp"];
      break;
    case #"hash_4d5aa76e8707f47b":
      ingameweapons = ["sentry_turret_mp"];
      break;
    case #"hash_ab5712e297cd430e":
      ingameweapons = ["remote_turret_mp"];
      break;
  }

  return ingameweapons;
}

function function_d1858fae8aa00c9(streakname) {
  bundle = level.streakglobals.streakbundles[streakname];
  var_18d6d490d0be3383 = [];

  foreach(entry in bundle.var_1d56092e31a23c6b) {
    var_18d6d490d0be3383[var_18d6d490d0be3383.size] = entry.weapon;
  }

  return var_18d6d490d0be3383;
}

function getnumactivekillstreakperteam(team, trackinglist, squadindex) {
  var_e16f9311130733d4 = team;
  numactive = 0;

  if(isDefined(squadindex) && utility::issharedfuncdefined(#"game", #"squadasteamenabled") && [[utility::getsharedfunc(#"game", #"squadasteamenabled")]]()) {
    var_e16f9311130733d4 = squadindex;
  }

  foreach(killstreakent in trackinglist) {
    if(killstreakent.team == var_e16f9311130733d4) {
      numactive++;
    }
  }

  return numactive;
}

function getkillstreakairstrikeheightent() {
  var_57c415d28ce85e19 = undefined;
  var_11b30278b32646c = getdvarint(@ "hash_f9fb0f40bb53d30d", 0);

  if(isDefined(game_utility::getlocaleid())) {
    var_57c415d28ce85e19 = game_utility::getlocaleent("airstrikeheight");

    if(var_11b30278b32646c != 0) {
      var_57c415d28ce85e19.origin = (var_57c415d28ce85e19.origin[0], var_57c415d28ce85e19.origin[1], var_11b30278b32646c);
    }

    return var_57c415d28ce85e19;
  }

  airstrikeheights = getEntArray("airstrikeheight", #targetname);

  if(airstrikeheights.size > 1) {
    iprintlnbold("<dev string:x706>");
  }

  var_57c415d28ce85e19 = airstrikeheights[0];

  if(var_11b30278b32646c != 0) {
    var_57c415d28ce85e19.origin = (var_57c415d28ce85e19.origin[0], var_57c415d28ce85e19.origin[1], var_11b30278b32646c);
  }

  return var_57c415d28ce85e19;
}

function function_c2b6095d5a30fa86(weaponobject) {
  speedscale = 1;

  if(isDefined(weaponobject)) {
    switch (weaponobject.basename) {
      case #"hash_1898ea54a0bc6404":
      case #"hash_879b8ea58093f02c":
        speedscale = 0.78;
        break;
      case #"hash_f4d2562ef860c1c0":
        speedscale = 0.87;
        break;
      case #"hash_448b7248104bfa9c":
        speedscale = 0.91;
        break;
      default:
        baseweaponname = weapon::function_170e300815e9c1a2(weaponobject);
        speedscale = level.weaponmapdata[baseweaponname].speed ?? 1;
        break;
    }
  }

  return speedscale;
}

function restorekillstreakplayerangles(player) {
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!player player::isreallyalive()) {
    return;
  }

  restorepitch = 0;
  restoreroll = 0;
  wait 0.05;
  var_2f9e1349ec2a4b90 = player getplayerangles();
  restoreyaw = var_2f9e1349ec2a4b90[1];

  if(isDefined(player.restoreangles) && !player_utility::function_c0192d3e90f65e0e(player)) {
    restoreyaw = player.restoreangles[1];
  }

  player setplayerangles((restorepitch, restoreyaw, restoreroll));
  player.restoreangles = undefined;
}

function recordkillstreakendstats(streakinfo) {
  if(!isDefined(streakinfo)) {
    return;
  }

  if(!streakinfo.var_9d9eb4c709bffed9) {
    return;
  }

  if(streakinfo.var_c0a2080fc59d32d4) {
    return;
  }

  streakinfo.var_c0a2080fc59d32d4 = 1;
  thread function_58562d9c78c16ac1(streakinfo);
}

function function_58562d9c78c16ac1(streakinfo) {
  self endon(#"disconnect");

  if(!isDefined(streakinfo.mpstreaksysteminfo)) {
    return;
  }

  if(isDefined(streakinfo.var_66b36a56400a5730)) {
    assertmsg("<dev string:x7bb>");
    return;
  } else {
    streakinfo.var_66b36a56400a5730 = 1;
  }

  streakinfo.mpstreaksysteminfo.matchtime = gettime();
  streakinfo.mpstreaksysteminfo.playerpos = self.origin;
  wait 1;

  if(!isDefined(self)) {
    return;
  }

  if(utility::issharedfuncdefined(#"challenges", #"onkillstreakend")) {
    streakitem = streakinfo.mpstreaksysteminfo;

    if(isDefined(streakitem)) {
      name = streakitem.streakname;
      totalkills = streakinfo.kills;
      loot_source = streakitem.source;
      [[utility::getsharedfunc(#"challenges", #"onkillstreakend")]](self, name, totalkills, loot_source);
    }
  }

  if(!utility::issharedfuncdefined(#"dlog", #"hash_fc33a2bead163cec")) {
    return;
  }

  streakitem = streakinfo.mpstreaksysteminfo;

  if(!isDefined(streakitem)) {
    return;
  }

  params = {
    #var_f088013d20169bf3: streakinfo.bundle.var_f088013d20169bf3 ?? #"none", #source: streakitem.source, #score: streakinfo.score, #destructions: streakinfo.destructions, #debuffAssists: streakinfo.debuffAssists, #debuffkills: streakinfo.debuffkills, #RESTOCKS: streakinfo.RESTOCKS, #grenadeKills: streakinfo.grenadeKills, #kills: streakinfo.kills, #hits: streakinfo.hits, #shotsfired: streakinfo.shots_fired, #expiredbydeath: istrue(streakinfo.expiredbydeath), #playerpos: streakitem.playerpos, #matchtime: streakitem.matchtime, #pickedup: streakitem.isgimme, #streakname: streakitem.streakname, #streakmatchlifeid: streakitem.streakmatchlifeid, #owner: streakitem.owner
  };
  [[utility::getsharedfunc(#"dlog", #"hash_fc33a2bead163cec")]](params);
  callback::callback("killstreak_end", params);
}

function playerkillstreakgetownerlookatignoreents() {
  ignoreents = undefined;

  if(isDefined(self.vehicle)) {
    ignoreents = [self.vehicle];
  } else {
    groundent = self getgroundentity();

    if(isDefined(groundent) && groundent.classname == "script_vehicle") {
      ignoreents = [groundent];
    }
  }

  return ignoreents;
}

function movingplatform_playerlink(player) {
  if(getdvarint(@ "hash_82ce3832ac5efa6d", 0) == 0) {
    return;
  }

  movingplatform = player getmovingplatformparent();

  if(isDefined(movingplatform) && function_1b5a5947da36bea(movingplatform)) {
    player playerlinkTo(movingplatform);
    player playerlinkedoffsetenable();
    player.movingplatforment = movingplatform;
  }
}

function function_1b5a5947da36bea(movingplatform) {
  if(utility::function_c88d082fda96f51b(movingplatform)) {
    return true;
  }

  if(elevator::function_193f6a2bf2851074(movingplatform)) {
    return true;
  }

  if(isarray(level.var_707cd2d86c3d9168)) {
    foreach(callback in level.var_707cd2d86c3d9168) {
      if([[callback]](movingplatform)) {
        return true;
      }
    }
  }

  return false;
}

function function_947e7b15331fd6e3(movingplatform) {
  if(utility::function_c88d082fda96f51b(movingplatform)) {
    return true;
  }

  if(isarray(level.var_7dd6b31a25e077eb)) {
    foreach(callback in level.var_7dd6b31a25e077eb) {
      if([[callback]](movingplatform)) {
        return true;
      }
    }
  }

  return false;
}

function movingplatform_playerunlink(player) {
  if(isDefined(player.movingplatforment)) {
    player.movingplatforment = undefined;
    player unlink();
  }
}

function function_44cbe91072276a84(callback) {
  if(!isarray(level.var_707cd2d86c3d9168)) {
    level.var_707cd2d86c3d9168 = [];
  }

  level.var_707cd2d86c3d9168[level.var_707cd2d86c3d9168.size] = callback;
}

function function_dcf4549703176a17(callback) {
  if(!isarray(level.var_7dd6b31a25e077eb)) {
    level.var_7dd6b31a25e077eb = [];
  }

  level.var_7dd6b31a25e077eb[level.var_7dd6b31a25e077eb.size] = callback;
}

function function_40efaac4d5b5a5b8(slotnumber, failedmessage) {
  self notify(#"failed_streak_activation");
  self endon(#"disconnect");
  self endon(#"death");
  self endon(#"failed_streak_activation");
  self setclientomnvar("ui_killstreak_cannot_be_used", slotnumber);
  waitframe();
  self setclientomnvar("ui_killstreak_cannot_be_used", 0);
}

function killstreak_registerminimapinfo(bundle, var_6ac9ffca25da0eb, enableping, var_13ecbe20ea1c02d7) {
  if(isDefined(bundle) && isDefined(bundle.minimapicon)) {
    createfunc = undefined;
    enemyobjid = undefined;

    if(utility::issharedfuncdefined(#"game", #"createobjectiveengineer")) {
      createfunc = utility::getsharedfunc(#"game", #"createobjectiveengineer");
    }

    if(isDefined(createfunc)) {
      enemyobjid = self[[createfunc]](bundle.minimapicon, 1, 1, "icon_regular");
    }

    if(isDefined(enemyobjid)) {
      objidpoolmanager::function_e4d6a71507372662(enemyobjid, 0);

      if(enableping) {
        objective_setpings(enemyobjid, 1);

        if(var_13ecbe20ea1c02d7) {
          function_461834c350793158(enemyobjid, 0);
        }
      }

      function_e48b79edd0844c46(enemyobjid);
    }
  }

  return enemyobjid;
}

function function_e48b79edd0844c46(killstreakobjid) {
  if(!isDefined(level.var_2a5b98496d5d09a1)) {
    level.var_2a5b98496d5d09a1 = [];
  }

  level.var_2a5b98496d5d09a1[killstreakobjid] = self;

  foreach(player in level.var_9b088d39aebb092d) {
    if(player_utility::playersareenemies(player, self.owner)) {
      objidpoolmanager::objective_playermask_addshowplayer(killstreakobjid, player);
    }
  }

  thread function_a465585550852de9(killstreakobjid);
}

function function_a465585550852de9(killstreakobjid) {
  self waittill(#"death");
  function_42bca17144b9b543(killstreakobjid);
}

function function_42bca17144b9b543(killstreakobjid) {
  foreach(player in level.var_9b088d39aebb092d) {
    objidpoolmanager::objective_playermask_hidefrom(killstreakobjid, player);
  }

  level.var_2a5b98496d5d09a1[killstreakobjid] = undefined;
}

function function_3b33dde6cf9d04b7(streakinfo, switchresult, weaponobj) {
  if(!switchresult) {
    killstreakdeploy::getridofkillstreakdeployweapon(weaponobj);
  }
}

function function_8ac1515799ff58a5(streakinfo, deployweapon, ignorecancel, var_ab90edc40c0a980b, equipdelaytime, deployanimtime, var_825ad58d5c4b9461, var_834e1ea1f94aef8a) {
  wait equipdelaytime;
  marker = undefined;

  if(utility::issharedfuncdefined(#"killstreak", #"gettargetmarker")) {
    marker = [[utility::getsharedfunc(#"killstreak", #"gettargetmarker")]](streakinfo, ignorecancel, var_825ad58d5c4b9461);
  }

  if(!isDefined(self) || !player::isreallyalive()) {
    return;
  }

  if(!(isDefined(marker) && isDefined(marker.location))) {
    killstreak_switchbacklastweapon(deployweapon, undefined, undefined, var_834e1ea1f94aef8a);
    return;
  }

  if(var_ab90edc40c0a980b) {
    self freezecontrols(1);
  }

  if(self hasweapon(deployweapon)) {
    thread killstreak_switchbacklastweapon(deployweapon, 1, 1, var_834e1ea1f94aef8a);
  }

  wait deployanimtime;

  if(var_ab90edc40c0a980b) {
    self freezecontrols(0);
  }

  return marker;
}

function killstreak_switchbacklastweapon(deployweapon, immediateswitch, optionaltimedelay, var_834e1ea1f94aef8a) {
  if(optionaltimedelay > 0) {
    self endon(#"death_or_disconnect");
    level endon(#"game_ended");
    hostmigration::function_3fb60bed1477170f("equip_deploy_cancel", optionaltimedelay);
  }

  if(!isDefined(var_834e1ea1f94aef8a)) {
    var_834e1ea1f94aef8a = getdvarint(@ "hash_dba4a054e67dd255", 0) == 1;
  }

  lastweaponobj = weapon_utility::restoreweaponstates(self.lastdroppableweaponobj, var_834e1ea1f94aef8a);

  if(!isDefined(lastweaponobj) || !self hasweapon(lastweaponobj)) {
    if(isDefined(self.lastnormalweaponobj)) {
      lastweaponobj = self.lastnormalweaponobj;
    } else {
      lastweaponobj = makeweapon("iw9_fists_mp");
    }
  }

  if(immediateswitch) {
    inventory_utility::_switchtoweaponimmediate(lastweaponobj);
  } else {
    inventory_utility::_switchtoweapon(lastweaponobj);
  }

  inventory_utility::_takeweapon(deployweapon);
}

function function_7aef34478569525d(owner, hinttag, hinttextkey) {
  hintpos = self gettagorigin(hinttag);

  if(!isDefined(self.useownerobj)) {
    if(utility::issharedfuncdefined(#"game", #"createhintobject")) {
      self.useownerobj = [[utility::getsharedfunc(#"game", #"createhintobject")]](hintpos, "HINT_BUTTON", undefined, hinttextkey, undefined, undefined, "show");
    }
  } else {
    hintpos = self gettagorigin(hinttag);
    self.useownerobj setusableenabled(1);
    self.useownerobj dontinterpolate();
    self.useownerobj.origin = hintpos;
  }

  foreach(player in level.players) {
    if(player != owner) {
      self.useownerobj disableplayeruse(player);
      continue;
    }

    self.useownerobj enableplayeruse(player);
  }

  self.useownerobj linkTo(self, hinttag);
}

function killstreak_watchpickup(streakinfo, onpickupcallback) {
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    self.useownerobj waittill(#"trigger", player);

    if(isDefined(player) && !self.owner killstreak_canpickup(player)) {
      continue;
    }

    self.useownerobj setusableenabled(0);
    self.owner[[onpickupcallback]](self, streakinfo);
  }
}

function private killstreak_canpickup(player) {
  if(player != self) {
    return false;
  }

  if(player.isjuggernaut) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/jugg_cannot_be_picked_up");
    }

    return false;
  }

  return true;
}

function function_a5054fd7c6a8fbf8(var_ba542993efa4cc6b = 0) {
  var_a0c22fb59c812023 = 0;

  if(var_ba542993efa4cc6b) {
    weapon = self getcurrentweapon();

    if(isDefined(weapon.basename)) {
      var_a0c22fb59c812023 = killstreakdeploy::function_9670f0716ada309b(weapon.basename);
    }
  }

  var_ede75c4102fa5c52 = function_9215693d851efb5();
  return var_ede75c4102fa5c52.size > 0 || var_a0c22fb59c812023;
}

function function_9215693d851efb5() {
  var_ede75c4102fa5c52 = [];
  weaponbasename = getweaponbasename(self getcurrentweapon());

  if(level.killstreakweaponmap[weaponbasename]) {
    var_ede75c4102fa5c52[var_ede75c4102fa5c52.size] = level.killstreakweaponmap[weaponbasename];
  }

  if(!isPlayer(self) || !isDefined(level.activekillstreaks)) {
    return var_ede75c4102fa5c52;
  }

  if(isDefined(self.triggeringstreak)) {
    var_ede75c4102fa5c52[var_ede75c4102fa5c52.size] = self.triggeringstreak;
  }

  if(!isDefined(level.activekillstreaks) || level.activekillstreaks.size < 1) {
    return var_ede75c4102fa5c52;
  }

  foreach(killstreak in level.activekillstreaks) {
    if(killstreak.owner != self) {
      continue;
    }

    if(!killstreak::isremotekillstreak(killstreak.streakname)) {
      var_ede75c4102fa5c52[var_ede75c4102fa5c52.size] = killstreak;
    }

    if(utility::isusingremote()) {
      var_ede75c4102fa5c52[var_ede75c4102fa5c52.size] = killstreak;
    }
  }

  return var_ede75c4102fa5c52;
}

function function_e4f54128963e182(var_bda53394c108f2e) {
  if(!isDefined(var_bda53394c108f2e)) {
    return;
  }

  myteam = self.team;
  enemyplayers = teams::getenemyplayers(myteam, 1);

  if(!isDefined(self.var_d531dfce96022f1b)) {
    self.var_d531dfce96022f1b = [];
  }

  if(isDefined(self.var_d531dfce96022f1b[var_bda53394c108f2e]) && isDefined(self.var_d531dfce96022f1b[var_bda53394c108f2e].secondaryweapons)) {
    foreach(weaponstring in self.var_d531dfce96022f1b[var_bda53394c108f2e].secondaryweapons) {
      self.var_d531dfce96022f1b[weaponstring] = undefined;
    }
  }

  self.var_d531dfce96022f1b[var_bda53394c108f2e] = {
    #secondaryweapons: [], #enemies: [], #isprimaryweapon: 1
  };

  if(isDefined(enemyplayers)) {
    foreach(enemy in enemyplayers) {
      self.var_d531dfce96022f1b[var_bda53394c108f2e].enemies[enemy getentitynumber()] = 1;
    }
  }
}

function function_3fcc14f5507d62f4(primaryweaponstring, var_3379e10fc74caea) {
  if(!(isDefined(primaryweaponstring) && isDefined(var_3379e10fc74caea))) {
    return;
  }

  if(!isDefined(self.var_d531dfce96022f1b[primaryweaponstring])) {
    return;
  }

  self.var_d531dfce96022f1b[var_3379e10fc74caea] = {
    #primaryweaponstring: primaryweaponstring, #isprimaryweapon: 0
  };
  self.var_d531dfce96022f1b[primaryweaponstring].secondaryweapons[self.var_d531dfce96022f1b[primaryweaponstring].secondaryweapons.size] = var_3379e10fc74caea;
}

function function_1a3ccf01a47067a(streakname) {
  bundle = level.streakglobals.streakbundles[streakname];

  if(!isDefined(bundle)) {
    return false;
  }

  return istrue(bundle.watchforlaststand);
}

function function_95548c33a4ab45f8(dialogref, dialogset, streakname, var_7de9d1e850f0ac6e = #"events") {
  streakname = isstring(streakname) ? getxhash(streakname) : streakname;
  var_54ee4b7fae6d3690 = dialog_utility::function_51c8a1c4bba55ed2(dialogref, dialogset, streakname, var_7de9d1e850f0ac6e);

  if(!isDefined(var_54ee4b7fae6d3690) && #"events" != var_7de9d1e850f0ac6e) {
    var_54ee4b7fae6d3690 = dialog_utility::function_51c8a1c4bba55ed2(dialogref, dialogset, streakname, #"events");
  }

  return var_54ee4b7fae6d3690;
}

function function_b5d94c2d60f51b9d(streakname) {
  bundle = function_f943c0602acdc2af(streakname);
  var_7e129d737561c8de = [];

  if(isDefined(bundle.var_b3e31427f8687c24)) {
    foreach(weaponentry in bundle.var_b3e31427f8687c24) {
      if(isDefined(weaponentry)) {
        if(isDefined(weaponentry.var_e2bc8b2314f1db1a)) {
          weaponentry.var_e2bc8b2314f1db1a = getxhash(weaponentry.var_e2bc8b2314f1db1a);
        }

        var_7e129d737561c8de[var_7e129d737561c8de.size] = weaponentry;
      }
    }
  }

  return var_7e129d737561c8de;
}

function private function_66716662e7f512c(array) {
  var_90521cb0e3b2a40b = "ui_show_killstreak_targeted_warning";

  foreach(e in array) {
    if(e) {
      self setclientomnvar(var_90521cb0e3b2a40b, 1);
      return;
    }
  }

  self setclientomnvar(var_90521cb0e3b2a40b, 0);
}

function function_3e94cbbe710e9a77(streakname) {
  if(!isDefined(streakname)) {
    return;
  }

  self.var_a0063f4a3cefd663 = self.var_a0063f4a3cefd663 ?? [];
  self.var_a0063f4a3cefd663[streakname] = 1;
  function_66716662e7f512c(self.var_a0063f4a3cefd663);
}

function function_b3c5f355ab785704(streakname) {
  if(!isDefined(self) || !isDefined(streakname) || !isDefined(self.var_a0063f4a3cefd663)) {
    return;
  }

  self.var_a0063f4a3cefd663[streakname] = 0;
  function_66716662e7f512c(self.var_a0063f4a3cefd663);
}

function killstreak_cancel() {
  assert(isPlayer(self));
  assert(level.gametypebundle.var_711e33239e4c9925);
  self notify(#"killstreak_cancel");
  self notify(#"equip_deploy_cancel");
  thread callback::callback(#"killstreak_cancel");
}

function function_7ab4bfe11ada17a(bundle) {
  profilestart();

  if(bundle.var_8b43cd747014ec7e) {
    self preloadcinematicforplayer(bundle.var_8b43cd747014ec7e);
  }

  if(bundle.var_d30c20664d0c31fd) {
    self preloadcinematicforplayer(bundle.var_d30c20664d0c31fd);
  }

  profilestop();
}

function function_d0d9fe7a213e3bd3(bundle) {
  function_a482418ca03fc95c(bundle.var_8b43cd747014ec7e, bundle.var_d09f98defa2e28d1, bundle.var_da39d780d31dca03);
}

function function_7018f59706013760(bundle) {
  function_a482418ca03fc95c(bundle.var_d30c20664d0c31fd, bundle.var_d8ddf669bf22ef2a, bundle.var_d914f0a479f09d7c);
}

function private function_a482418ca03fc95c(cinematic, sfx, transitionduration) {
  if(!namespace_9d8e359c3b1041e5::isalivesharedfunc()) {
    return;
  }

  if(cinematic) {
    self playcinematicforplayer(cinematic);
  }

  if(sfx) {
    self playlocalsound(sfx);
    transitiontimesec = transitionduration ?? 1.25;
    result = utility::waittill_any_timeout(transitiontimesec, "death");

    if(isDefined(self) && result == "death") {
      self stoplocalsound(sfx);
    }
  }
}

function function_e8c147dda937916b(killstreakent, timeoutduration, var_d5d1f70b7c01c307, var_69fb75ce43100ed0, var_19706c9246084284, ...) {
  level endon(#"game_ended");
  killstreakent endon(#"death");
  killstreakent.owner endon(#"disconnect");
  killstreakent.owner endon(#"joined_team");

  if(!isDefined(var_d5d1f70b7c01c307)) {
    var_d5d1f70b7c01c307 = 0;
  }

  if(isDefined(var_69fb75ce43100ed0)) {
    foreach(endonnotify, var_1efeae4949e73a32 in var_69fb75ce43100ed0) {
      if(!isDefined(var_1efeae4949e73a32) || !isstring(endonnotify)) {
        continue;
      }

      var_1efeae4949e73a32 endon(endonnotify);
    }
  }

  if(!isDefined(timeoutduration)) {
    timeoutduration = killstreakent.lifetime;
  }

  timeelapsed = 0;

  while(timeelapsed < timeoutduration) {
    if(var_d5d1f70b7c01c307) {
      timepercent = (timeoutduration - timeelapsed) / timeoutduration;
      timepercent = int(ceil(clamp(timepercent, 0, 1) * 100));
      killstreakent.owner setclientomnvar("ui_killstreak_countdown_percent", timepercent);
    }

    timeelapsed += level.framedurationseconds;
    waitframe();
  }

  if(var_19706c9246084284) {
    if(varargcount != vararg.size) {
      return;
    }

    level thread[[var_19706c9246084284]](flat_args(vararg, varargcount));
  }
}

function function_1445fdb5facb4aea(owner, var_92ae03076d511fc2) {
  mapcenter = level.mapcenter ?? (0, 0, 0);
  ownerorigin = owner.origin ?? mapcenter;

  if(var_92ae03076d511fc2) {
    return ownerorigin;
  }

  if(game_utility::islargemap()) {
    if(level.gametype == "arm" || level.gametype == "conflict" || level.gametype == "gwtdm") {
      if(level.hqmidpoint) {
        mapcenter = level.hqmidpoint;
      }
    } else if(level.gametype == "frontal") {
      return mapcenter;
    } else {
      mapcenter = ownerorigin;
    }
  } else if(level.gametype == "dd") {
    mapcenter = ownerorigin;
  }

  return mapcenter;
}

function function_cf8a306884be6cf9(owner, streakinfo, var_276716d840bbc3a3 = 5, var_9d54685975d848ee = [], var_5a597655aa69f56e, var_86d4201d6f4635fc, playdialog = 1, var_bf58dc8263382e27 = 0) {
  owner endon(#"disconnect");

  if(!streakinfo || var_9d54685975d848ee.size == 0) {
    return;
  }

  owner notify("startKillWatch_" + streakinfo.streakname);
  owner endon("startKillWatch_" + streakinfo.streakname);
  killcount = owner function_b83311637c6f6368(streakinfo, var_276716d840bbc3a3, var_9d54685975d848ee, var_5a597655aa69f56e);

  if(isDefined(var_86d4201d6f4635fc)) {
    [[var_86d4201d6f4635fc]](owner, streakinfo, killcount, playdialog, var_bf58dc8263382e27);
  } else {
    function_d38cad12209f6799(owner, streakinfo, killcount, playdialog, var_bf58dc8263382e27);
  }

  return killcount;
}

function private function_b83311637c6f6368(streakinfo, var_276716d840bbc3a3, var_456dd191c25b4db9, var_5a597655aa69f56e) {
  self endon(#"disconnect");
  self endon("startKillWatch_" + streakinfo.streakname);
  level endon(#"game_ended");
  var_3bf34db4dd19b205 = [];

  foreach(weapon in var_456dd191c25b4db9) {
    weaponname = weapon;

    if(!isstring(weapon)) {
      if(isweapon(weapon)) {
        weaponname = getweaponbasename(weapon);
      } else if(isstruct(weapon)) {
        weaponname = weapon.weaponname;
      }
    }

    var_3bf34db4dd19b205[var_3bf34db4dd19b205.size] = weaponname;
  }

  childthread function_c83797d72bff1c57(streakinfo, var_3bf34db4dd19b205);

  if(var_5a597655aa69f56e) {
    utility::waittill_any_timeout_no_endon_death(var_276716d840bbc3a3, var_5a597655aa69f56e);
  } else {
    wait var_276716d840bbc3a3;
  }

  self notify("endKillWatch_" + streakinfo.streakname);
  var_43aedd83bfb647a9 = self.killstreakkills[streakinfo.streakname];
  self.killstreakkills[streakinfo.streakname] = 0;
  return var_43aedd83bfb647a9;
}

function private function_c83797d72bff1c57(streakinfo, var_456dd191c25b4db9) {
  self endon("endKillWatch_" + streakinfo.streakname);

  if(!isDefined(self.killstreakkills[streakinfo.streakname])) {
    self.killstreakkills[streakinfo.streakname] = 0;
  }

  while(true) {
    results = utility::waittill_any_return_params("update_rapid_kill_buffered", "update_rapid_agent_kill_buffered");
    var_95795539e2a8343 = results[1];

    if(!isstring(var_95795539e2a8343)) {
      continue;
    }

    foreach(weapon in var_456dd191c25b4db9) {
      if(var_95795539e2a8343 == weapon) {
        self.killstreakkills[streakinfo.streakname]++;
      }
    }
  }
}

function private function_d38cad12209f6799(owner, streakinfo, killcount, playdialog, var_bf58dc8263382e27) {
  if(playdialog) {
    var_3e98d14c4a20efe = #"miss";

    if(killcount) {
      var_3e98d14c4a20efe = killcount > 1 ? #"hit_multi" : #"hit";
    }

    if(!owner.var_203e3041fb5ac684[streakinfo.streakname] || owner.var_203e3041fb5ac684[streakinfo.streakname] + var_bf58dc8263382e27 * 1000 <= gettime()) {
      owner playkillstreaktacomdialog(streakinfo, undefined, var_3e98d14c4a20efe, 1);
      owner.var_203e3041fb5ac684[streakinfo.streakname] = gettime();
    }
  }
}

function function_13c253845c82599(killstreakent, var_c591ebb1bf37c97c = 300, var_94a9da2bc650ec8b = 10, var_524de72ebd6fd5d3) {
  killstreakent endon(#"death");
  killstreakent endon(#"leaving");
  killstreakent endon(#"crashing");
  owner = killstreakent.owner;
  owner endon(#"disconnect");

  if(var_524de72ebd6fd5d3) {
    owner endon(var_524de72ebd6fd5d3);
  }

  while(true) {
    visibletargets = [];
    var_398323f92536c9af = player_utility::getplayerlookatpos(owner);

    if(var_398323f92536c9af) {
      nearbyplayers = utility::playersinsphere(var_398323f92536c9af, var_c591ebb1bf37c97c);

      foreach(player in nearbyplayers) {
        if(!function_b80f6b1fd6002e2d(killstreakent, player)) {
          continue;
        }

        visibletargets[visibletargets.size] = player;
      }

      if(!owner attackButtonPressed() && !owner adsButtonPressed() && visibletargets.size && (!killstreakent.var_673e28eb116c1ca || killstreakent.var_673e28eb116c1ca + var_94a9da2bc650ec8b * 1000 <= gettime())) {
        var_ada774aa7804d542 = visibletargets.size > 1 ? #"spotted_multi" : #"spotted_single";
        killstreakent playkillstreaktacomdialog(killstreakent.streakinfo, undefined, var_ada774aa7804d542, 1);
        killstreakent.var_673e28eb116c1ca = gettime();
      }
    }

    wait 0.5;
  }
}