/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_50689c1d9e3ef00a.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_728c42c3a24edb82;
#using script_86dd12fbdc320b2;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\script;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\objidpoolmanager;

#namespace toma_strike;

function function_fa2d3c85e0485e01(var_65246a83e689f027, dvar_str, bundle_val, default_val) {
  function_a016aad7fcd3132f(var_65246a83e689f027, dvar_str, bundle_val, default_val, #"int");
}

function function_c8fb055aea67850a(var_65246a83e689f027, dvar_str, bundle_val, default_val) {
  function_a016aad7fcd3132f(var_65246a83e689f027, dvar_str, bundle_val, default_val, #"float");
}

function function_a016aad7fcd3132f(var_65246a83e689f027, dvar_str, bundle_val, default_val, value_type) {
  level.var_c78c69f53f3a8f4e[var_65246a83e689f027] = function_43c2d5456991f187(dvar_str, bundle_val, default_val);

  if(isDefined(value_type)) {
    level.var_c78c69f53f3a8f4e[var_65246a83e689f027].type = value_type;
  }
}

function function_43c2d5456991f187(dvar_str, bundle_val, default_val) {
  var_38dca6af9a1f0358 = spawnStruct();

  if(isDefined(dvar_str)) {
    var_38dca6af9a1f0358.dvarstr = dvar_str;
  }

  if(isDefined(bundle_val)) {
    var_38dca6af9a1f0358.bundle_val = bundle_val;
  }

  if(isDefined(default_val)) {
    var_38dca6af9a1f0358.default_val = default_val;
  } else {
    var_38dca6af9a1f0358.default_val = 0;
  }

  return var_38dca6af9a1f0358;
}

function function_857af6ad64793086(var_65246a83e689f027) {
  var_38dca6af9a1f0358 = level.var_c78c69f53f3a8f4e[var_65246a83e689f027];

  if(!isDefined(var_38dca6af9a1f0358)) {
    return 0;
  }

  if(isDefined(var_38dca6af9a1f0358.bundle_val)) {
    return var_38dca6af9a1f0358.bundle_val;
  }

  if(!(isDefined(var_38dca6af9a1f0358.dvarstr) && isDefined(var_38dca6af9a1f0358.type))) {
    return var_38dca6af9a1f0358.default_val;
  }

  if(var_38dca6af9a1f0358.type == #"float") {
    return getdvarfloat(var_38dca6af9a1f0358.dvarstr, var_38dca6af9a1f0358.default_val);
  } else if(var_38dca6af9a1f0358.type == #"int") {
    return getdvarint(var_38dca6af9a1f0358.dvarstr, var_38dca6af9a1f0358.default_val);
  }

  return var_38dca6af9a1f0358.default_val;
}

function init() {
  if(utility::issharedfuncdefined(#"toma_strike", #"init")) {
    [[utility::getsharedfunc(#"toma_strike", #"init")]]();
  }

  level.toma_strikes = [];
  level.toma_strikes_count = 0;
  level.var_c34a57306e2957dd = getdvarint(@ "scr_toma_strike_notify_time", 0);
  init_toma_strike_vo();
  function_c94dd818d01b8e41();
  function_f9d63903ee273edc();
  bundle = level.streakglobals.streakbundles["toma_strike"];

  setdevdvarifuninitialized(@ "hash_1eb5365bdad13b78", 0);
  setdevdvarifuninitialized(@ "hash_604652367665c1e0", 1);

  utility::flag_set("toma_strike_initialized");
}

function init_toma_strike_vo() {
  game["dialog"]["toma_strike" + "_use"] = "killstreak_remote_operator" + "_request_response";
  game["dialog"]["toma_strike" + "_hit_target"] = "killstreak_remote_operator" + "_hit_target";
  game["dialog"]["toma_strike" + "_miss_target"] = "killstreak_remote_operator" + "_miss_target";
}

function function_c94dd818d01b8e41() {
  level.var_199beb4f90307ec8 = "toma_strike_placement";
  val::group_register(level.var_199beb4f90307ec8, ["offhand_weapons", "melee", "execution_attack", "weapon_pickup"]);
}

function function_3d12a331ff768e38(var_28ed962522598df3) {
  bundle = killstreak::function_85b2d8e857ab4898("toma_strike") ?? {
    #toma_weapon_name: undefined
  };
  level.toma_weapon_name = bundle.toma_weapon_name ?? "toma_proj_mp";

  if(var_28ed962522598df3 == 1) {
    function_fa2d3c85e0485e01(#"selection_radius", @ "hash_ca710d92e3e6f796", bundle.var_8424482c098e65e7, 900);
    function_fa2d3c85e0485e01(#"launch_delay", @ "hash_fa567925d565ce1f", bundle.var_b52de306e47a26e9, 5);
    function_fa2d3c85e0485e01(#"num_waves", @ "hash_5f34f197c71def3c", bundle.toma_waves, 4);
    function_fa2d3c85e0485e01(#"hash_3082f1a04b68416a", @ "hash_9d9d004060864d1f", bundle.var_9384b1dcfed5180, 4);
    function_c8fb055aea67850a(#"MIN_TIME_PER_WAVE", @ "hash_791db5592ca32e41", bundle.var_636d553abe724a92, 3.25);
    function_c8fb055aea67850a(#"MAX_TIME_PER_WAVE", @ "hash_6b6230528e92a697", bundle.var_4a0c5326888e4040, 4);
    function_c8fb055aea67850a(#"MIN_TIME_PER_PAYLOAD", @ "hash_4539fb841b0d72ce", bundle.var_f2b2623ffe533a33, 0.5);
    function_c8fb055aea67850a(#"MAX_TIME_PER_PAYLOAD", @ "hash_32f455fe26173e84", bundle.var_a42e89120729a7a9, 0.75);
    function_c8fb055aea67850a(#"MISSILE_TRAVEL_TIME", @ "hash_a394734820792b88", bundle.var_a3e907f0ab1136e9, 4);
    return;
  }

  if(var_28ed962522598df3 == 2) {
    function_fa2d3c85e0485e01(#"selection_radius", @ "hash_ca710d92e3e6f796", bundle.var_8424482c098e65e7, 50);
    function_fa2d3c85e0485e01(#"launch_delay", @ "hash_fa567925d565ce1f", bundle.var_b52de306e47a26e9, 0);
    function_fa2d3c85e0485e01(#"num_waves", @ "hash_5f34f197c71def3c", bundle.toma_waves, 1);
    function_fa2d3c85e0485e01(#"hash_3082f1a04b68416a", @ "hash_9d9d004060864d1f", bundle.var_9384b1dcfed5180, 14);
    function_c8fb055aea67850a(#"MIN_TIME_PER_WAVE", @ "hash_791db5592ca32e41", bundle.var_636d553abe724a92, 3.25);
    function_c8fb055aea67850a(#"MAX_TIME_PER_WAVE", @ "hash_6b6230528e92a697", bundle.var_4a0c5326888e4040, 4);
    function_c8fb055aea67850a(#"MIN_TIME_PER_PAYLOAD", @ "hash_4539fb841b0d72ce", bundle.var_f2b2623ffe533a33, 0.2);
    function_c8fb055aea67850a(#"MAX_TIME_PER_PAYLOAD", @ "hash_32f455fe26173e84", bundle.var_a42e89120729a7a9, 0.8);
    function_c8fb055aea67850a(#"MISSILE_TRAVEL_TIME", @ "hash_a394734820792b88", bundle.var_a3e907f0ab1136e9, 1.5);
    return;
  }

  function_fa2d3c85e0485e01(#"selection_radius", @ "hash_ca710d92e3e6f796", bundle.var_8424482c098e65e7, 450);
  function_fa2d3c85e0485e01(#"launch_delay", @ "hash_fa567925d565ce1f", bundle.var_b52de306e47a26e9, 2);
  function_fa2d3c85e0485e01(#"num_waves", @ "hash_5f34f197c71def3c", bundle.toma_waves, 4);
  function_fa2d3c85e0485e01(#"hash_3082f1a04b68416a", @ "hash_9d9d004060864d1f", bundle.var_9384b1dcfed5180, 4);
  function_c8fb055aea67850a(#"MIN_TIME_PER_WAVE", @ "hash_791db5592ca32e41", bundle.var_636d553abe724a92, 3.25);
  function_c8fb055aea67850a(#"MAX_TIME_PER_WAVE", @ "hash_6b6230528e92a697", bundle.var_4a0c5326888e4040, 4);
  function_c8fb055aea67850a(#"MIN_TIME_PER_PAYLOAD", @ "hash_4539fb841b0d72ce", bundle.var_f2b2623ffe533a33, 0.5);
  function_c8fb055aea67850a(#"MAX_TIME_PER_PAYLOAD", @ "hash_32f455fe26173e84", bundle.var_a42e89120729a7a9, 0.75);
  function_c8fb055aea67850a(#"MISSILE_TRAVEL_TIME", @ "hash_a394734820792b88", bundle.var_a3e907f0ab1136e9, 4);
}

function function_f9d63903ee273edc() {
  setdvarifuninitialized(@ "hash_1eb5365bdad13b78", 0);
  setdvarifuninitialized(@ "hash_ca710d92e3e6f796", 450);
  setdvarifuninitialized(@ "hash_fa567925d565ce1f", 2);
  setdvarifuninitialized(@ "hash_3417b331cd0f5b4f", 6);
  setdvarifuninitialized(@ "hash_5f34f197c71def3c", 4);
  setdvarifuninitialized(@ "hash_9d9d004060864d1f", 4);
  setdvarifuninitialized(@ "hash_791db5592ca32e41", 3.25);
  setdvarifuninitialized(@ "hash_6b6230528e92a697", 4);
  setdvarifuninitialized(@ "hash_4539fb841b0d72ce", 0.5);
  setdvarifuninitialized(@ "hash_32f455fe26173e84", 0.75);
  setdvarifuninitialized(@ "hash_a394734820792b88", 4);
}

function function_684ce77914d543e2(var_1b589287e785c19) {
  var_28ed962522598df3 = getdvarint(@ "hash_1eb5365bdad13b78", 0);

  if(var_28ed962522598df3 == var_1b589287e785c19) {
    return;
  }

  if(var_1b589287e785c19 == 0) {
    setDvar(@ "hash_1eb5365bdad13b78", 0);
    setDvar(@ "hash_ca710d92e3e6f796", 450);
    setDvar(@ "hash_fa567925d565ce1f", 2);
    setDvar(@ "hash_3417b331cd0f5b4f", 6);
    setDvar(@ "hash_5f34f197c71def3c", 4);
    setDvar(@ "hash_9d9d004060864d1f", 4);
    setDvar(@ "hash_791db5592ca32e41", 3.25);
    setDvar(@ "hash_6b6230528e92a697", 4);
    setDvar(@ "hash_4539fb841b0d72ce", 0.5);
    setDvar(@ "hash_32f455fe26173e84", 0.75);
    setDvar(@ "hash_a394734820792b88", 4);
  } else if(var_1b589287e785c19 == 1) {
    setDvar(@ "hash_1eb5365bdad13b78", 1);
    setDvar(@ "hash_ca710d92e3e6f796", 900);
    setDvar(@ "hash_fa567925d565ce1f", 5);
    setDvar(@ "hash_3417b331cd0f5b4f", 6);
    setDvar(@ "hash_5f34f197c71def3c", 4);
    setDvar(@ "hash_9d9d004060864d1f", 4);
    setDvar(@ "hash_791db5592ca32e41", 3.25);
    setDvar(@ "hash_6b6230528e92a697", 4);
    setDvar(@ "hash_4539fb841b0d72ce", 0.5);
    setDvar(@ "hash_32f455fe26173e84", 0.75);
    setDvar(@ "hash_a394734820792b88", 4);
  } else if(var_1b589287e785c19 == 2) {
    setDvar(@ "hash_1eb5365bdad13b78", 2);
    setDvar(@ "hash_ca710d92e3e6f796", 50);
    setDvar(@ "hash_fa567925d565ce1f", 0);
    setDvar(@ "hash_3417b331cd0f5b4f", 14);
    setDvar(@ "hash_5f34f197c71def3c", 1);
    setDvar(@ "hash_9d9d004060864d1f", 14);
    setDvar(@ "hash_791db5592ca32e41", 3.25);
    setDvar(@ "hash_6b6230528e92a697", 4);
    setDvar(@ "hash_4539fb841b0d72ce", 0.2);
    setDvar(@ "hash_32f455fe26173e84", 0.8);
    setDvar(@ "hash_a394734820792b88", 1.5);
  }

  self.var_ca5dd26ab39d925b = function_857af6ad64793086(#"MISSILE_TRAVEL_TIME") - 0.075;
}

function trytomastriketriggered(streakinfo) {
  streakname = streakinfo.streakname;
  var_28ed962522598df3 = getdvarint(@ "hash_1eb5365bdad13b78", 0);
  return true;
}

function gettimeremaining() {
  shortestleft = undefined;

  foreach(strike in level.toma_strikes) {
    timeleft = int(max(1, strike.starttimems + strike.totaltimesec * 1000 - gettime()));

    if(!isDefined(shortestleft) || timeleft < shortestleft) {
      shortestleft = timeleft;
    }
  }

  return int(utility::function_6f5d2e1f1ff70482(shortestleft)) + 1;
}

function weapongiventomastrike(streakinfo) {
  if(isbrgamemode()) {
    self setclientomnvar("ui_using_clusterstrike", 1);
  }

  return true;
}

function weaponfiredtomastrike(streakinfo, firedweaponobj, firedprojectile) {
  if(!isDefined(streakinfo.targetoverride)) {
    mappoint = tomastrike_getownerlookat(self, streakinfo);

    if(!isDefined(mappoint)) {
      utility::callsharedfunc(#"hud", #"showerrormessage", %"killstreaks/invalid_point");
      utility::callsharedfunc(#"toma_strike", #"invalidtargetposition");
      return "continue";
    }

    if(utility::issharedfuncdefined(#"killstreak", #"hash_3687f10503075830")) {
      if(!self[[utility::getsharedfunc(#"killstreak", #"hash_3687f10503075830")]](mappoint)) {
        utility::callsharedfunc(#"hud", #"showerrormessage", %"killstreaks/invalid_point");
        utility::callsharedfunc(#"toma_strike", #"invalidtargetposition");
        return "continue";
      }
    }

    if(streakinfo.markers.size == 0) {
      bundle = streakinfo.bundle;

      if(bundle.var_8771a3dbfc3b5dbe && !namespace_9d8e359c3b1041e5::function_99585ce0ed7d5df7(streakinfo, mappoint)) {
        return "continue";
      }
    }
  }

  if(namespace_9d8e359c3b1041e5::is_empdsharedfunc()) {
    utility::callsharedfunc(#"hud", #"showerrormessage", %"killstreaks/cannot_be_used");
    return "continue";
  }

  if(isbrgamemode()) {
    self setclientomnvar("ui_using_clusterstrike", 0);
  }

  marker = function_5a4dbdee755d8fd7(streakinfo, mappoint);
  streakinfo.markers[streakinfo.markers.size] = marker;
  thread function_2bb2540764ac76b6(streakinfo);

  if(streakinfo.markers.size < streakinfo.var_6d32ae6f8cb439d4) {
    return "continue";
  }

  utility::callsharedfunc(#"sound", #"playkillstreakdeploydialog", streakinfo.streakname);
  thread namespace_9d8e359c3b1041e5::playkillstreaktacomdialogsharedfunc(streakinfo, "toma_strike" + "_use", #"use", 1, 2);
  self notify(#"hash_b29435a3a44b69f0");
  return "success";
}

function function_2bb2540764ac76b6(streakinfo) {
  self notify(#"hash_198545284e4a3932");
  self endon(#"hash_198545284e4a3932");
  self endon(#"hash_b29435a3a44b69f0");
  utility::waittill_any_ents(self, "death", self, "disconnect", self, "weapon_change", level, "game_ended");

  foreach(marker in streakinfo.markers) {
    marker notify(#"hash_4c1a49a027c1b272", "killstreak_cancelled");
  }
}

function tryusetomastrike() {
  streakinfo = namespace_9d8e359c3b1041e5::createstreakinfosharedfunc("toma_strike", self);
  return tryusetomastrikefromstruct(streakinfo);
}

function tryusetomastrikefromstruct(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  var_28ed962522598df3 = function_2828cb52fc7c81ef();
  function_3d12a331ff768e38(var_28ed962522598df3);

  if(utility::issharedfuncdefined(#"killstreak", #"hash_8c6567a01fb8c81a")) {
    self thread[[utility::getsharedfunc(#"killstreak", #"hash_8c6567a01fb8c81a")]](streakinfo);
  }

  streakinfo.var_6d32ae6f8cb439d4 = streakinfo.bundle.var_36b9f21e3007a8b4;
  streakinfo.markers = [];

  if(var_28ed962522598df3 == 1 && isDefined(self.kstargetlocation)) {
    streakinfo.targetoverride = self.kstargetlocation;
    streakinfo.striketype = var_28ed962522598df3;
    self.kstargetlocation = undefined;
    firedresult = weaponfiredtomastrike(streakinfo, undefined, undefined);

    if(firedresult != "success") {
      return false;
    }
  } else {
    if(isDefined(level.var_199beb4f90307ec8)) {
      streakinfo.var_21f1b0b4d8d3ea8f = level.var_199beb4f90307ec8;
    }

    deployweaponname = streakinfo.bundle.deployweaponname ?? "iw9_laser_large_ir_mp";
    deployresult = namespace_9d8e359c3b1041e5::streakdeploy_doweaponfireddeploysharedfunc(streakinfo, makeweapon(deployweaponname), "weapon_fired", &weapongiventomastrike, &function_5b3c77949b8996d7, &weaponfiredtomastrike);

    if(!deployresult) {
      if(isbrgamemode()) {
        self setclientomnvar("ui_using_clusterstrike", 0);
      }

      streakinfo notify(#"toma_strike_canceled");

      if(utility::issharedfuncdefined(#"killstreak", #"hash_7af048d104650b20")) {
        self thread[[utility::getsharedfunc(#"killstreak", #"hash_7af048d104650b20")]](streakinfo);
      }

      return false;
    }
  }

  if(utility::issharedfuncdefined(#"killstreak", #"hash_764fee55301f33f3")) {
    self thread[[utility::getsharedfunc(#"killstreak", #"hash_764fee55301f33f3")]]();
  }

  streakinfo.streakduration = 20;

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  self.var_e73f627a785541a2[streakinfo.streakname] = 0;

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    level thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_toma_strike", self);
  }

  utility::callsharedfunc(#"killstreak", #"logkillstreakevent", streakinfo.streakname, self.origin);
  starttomastrike(var_28ed962522598df3, streakinfo);

  if(isbrgamemode()) {
    self.var_6a87b5d2e21d59be = gettime();
  }

  return true;
}

function function_2828cb52fc7c81ef() {
  var_28ed962522598df3 = getdvarint(@ "hash_1eb5365bdad13b78", 0);

  if(isbrgamemode() && isPlayer(self)) {
    var_28ed962522598df3 = 1;
    function_684ce77914d543e2(var_28ed962522598df3);
  } else if(isagent(self)) {
    var_28ed962522598df3 = 2;
    function_684ce77914d543e2(var_28ed962522598df3);
  } else {
    var_28ed962522598df3 = 0;
  }

  function_684ce77914d543e2(var_28ed962522598df3);
  return var_28ed962522598df3;
}

function function_bc1265319f0001e1(target, var_b9f13b776244947c, var_756626aaf0ce5668, var_6f50b012a8dd6332, var_89ba4f440f386ce, launchdelayoverride) {
  self endon(#"death_or_disconnect");
  var_28ed962522598df3 = function_2828cb52fc7c81ef();
  streakinfo = namespace_9d8e359c3b1041e5::createstreakinfosharedfunc("toma_strike", self);
  function_3d12a331ff768e38(var_28ed962522598df3);

  if(var_28ed962522598df3 == 2) {
    if(isDefined(var_756626aaf0ce5668)) {
      if(isPlayer(target) && isDefined(target.vehicle) && isDefined(target.vehicle vehicle::get_ref())) {
        setDvar(@ "hash_a394734820792b88", var_756626aaf0ce5668.vehiclesetting);
        self.var_ca5dd26ab39d925b = var_756626aaf0ce5668.vehiclesetting - 0.075;
      } else {
        setDvar(@ "hash_a394734820792b88", var_756626aaf0ce5668.walksetting);
        self.var_ca5dd26ab39d925b = var_756626aaf0ce5668.walksetting - 0.075;
      }
    }
  }

  tomaid = function_6b4303b8a0349775();
  streakinfo.var_6f50b012a8dd6332 = var_6f50b012a8dd6332;
  streakinfo.var_89ba4f440f386ce = var_89ba4f440f386ce;
  streakinfo.launchdelayoverride = launchdelayoverride;
  streakinfo.var_b9f13b776244947c = var_b9f13b776244947c;
  level.toma_strikes[tomaid] = self;
  function_559b67e08ba0b55c(tomaid, var_28ed962522598df3, target);
  tomastrike_attacktarget(var_28ed962522598df3, undefined, target, streakinfo, tomaid);
  level.toma_strikes[tomaid] = undefined;
}

function starttomastrike(striketype, streakinfo) {
  tomaid = function_6b4303b8a0349775();
  function_559b67e08ba0b55c(tomaid, striketype);
  thread tomastrike_watchgameend(tomaid, streakinfo);
  thread function_97186af8813e4508(tomaid, streakinfo);
  thread function_44a65df9c1a20b24(tomaid, streakinfo);

  foreach(marker in streakinfo.markers) {
    thread tomastrike_attacktarget(striketype, undefined, marker, streakinfo, tomaid);
  }

  streakinfo notify(#"killstreak_finished_with_deploy_weapon");

  if(utility::issharedfuncdefined(#"toma_strike", #"munitionused")) {
    self[[utility::getsharedfunc(#"toma_strike", #"munitionused")]]();
  }

  if(utility::issharedfuncdefined(#"player", #"doonactionscoreevent")) {
    self[[utility::getsharedfunc(#"player", #"doonactionscoreevent")]](2, "tomaStrikeUsed");
  }
}

function tomastrike_getownerlookat(owner, streakinfo) {
  if(utility::issharedfuncdefined(#"game", #"gettracecontents")) {
    content = [[utility::getsharedfunc(#"game", #"gettracecontents")]](#"toma_strike");
  } else {
    content = ["physicscontents_water", "physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_vehicle", "physicscontents_characterproxy"];
  }

  contentoverride = physics_createcontents(content);
  starttrace = owner getvieworigin();

  if(owner getcamerathirdperson()) {
    starttrace = owner getcamerathirdpersonorigin();
  }

  endtrace = starttrace + anglesToForward(owner getplayerangles()) * (streakinfo.tracemaxdist ?? 50000);
  ignoreents = owner namespace_9d8e359c3b1041e5::playerkillstreakgetownerlookatignoreentssharedfunc();

  if(streakinfo.var_8c2e877a905d558d) {
    trace = trace::ray_trace_detail(starttrace, endtrace, ignoreents, contentoverride);
  } else {
    trace = trace::ray_trace(starttrace, endtrace, ignoreents, contentoverride);
  }

  endpos = undefined;

  if(isDefined(trace["hittype"]) && trace["hittype"] != "hittype_none") {
    endpos = trace["position"];
  }

  return endpos;
}

function function_6b4303b8a0349775() {
  level.toma_strikes_count++;

  if(getdvarint(@ "hash_1eb5365bdad13b78", 0) == 2) {
    return (self getentitynumber() + "_" + level.toma_strikes_count);
  }

  if(isPlayer(self)) {
    return (self getxuid() + "_" + level.toma_strikes_count);
  }

  return self getentitynumber() + "_" + level.toma_strikes_count;
}

function tomastrike_watchgameend(tomaid, streakinfo) {
  level endon("toma_strike_clean_up_" + tomaid);
  level waittill(#"game_ended");

  if(self && streakinfo) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]](streakinfo);
    }
  }
}

function function_97186af8813e4508(tomaid, streakinfo) {
  level endon(#"game_ended");
  level thread function_5b6dccd0187356d2("disconnect", tomaid, self);
  level thread function_5b6dccd0187356d2("joined_team", tomaid, self);
  level thread function_5b6dccd0187356d2("toma_strike_finished_" + tomaid, tomaid);
  level waittill("toma_strike_clean_up_" + tomaid);

  if(utility::issharedfuncdefined(#"killstreak", #"tomastrikeendfunc")) {
    self thread[[utility::getsharedfunc(#"killstreak", #"tomastrikeendfunc")]]();
  }

  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: streakinfo
  });

  if(isDefined(self)) {
    namespace_9d8e359c3b1041e5::recordkillstreakendstatssharedfunc(streakinfo);
  }

  level.toma_strikes[tomaid] = undefined;
}

function function_5b6dccd0187356d2(actionnotify, tomaid, player) {
  level endon("toma_strike_clean_up_" + tomaid);
  notifyobject = level;

  if(isDefined(player)) {
    notifyobject = player;
  }

  notifyobject waittill(actionnotify);
  level notify("toma_strike_clean_up_" + tomaid);
}

function function_44a65df9c1a20b24(tomaid, streakinfo) {
  level endon(#"game_ended");
  self notify(#"hash_abd2fc202f5b741f");
  self endon(#"hash_abd2fc202f5b741f");
  self.var_3800574a3cb43b1a = 0;
  childthread function_9dab37234ee110bb(tomaid);
  childthread function_55dc0a87618f089d(tomaid);
  level waittill("toma_strike_finished_" + tomaid);

  if(isDefined(self)) {
    played = 0;

    if(self.var_3800574a3cb43b1a == 3) {
      played = namespace_9d8e359c3b1041e5::playkillstreaktacomdialogsharedfunc(streakinfo, "toma_strike" + "_hit_target", #"kill_3", 1);
    }

    if(!played && self.var_3800574a3cb43b1a == 2) {
      played = namespace_9d8e359c3b1041e5::playkillstreaktacomdialogsharedfunc(streakinfo, "toma_strike" + "_hit_target", #"kill_2", 1);
    }

    if(!played && self.var_3800574a3cb43b1a == 1) {
      played = namespace_9d8e359c3b1041e5::playkillstreaktacomdialogsharedfunc(streakinfo, "toma_strike" + "_hit_target", #"kill_1", 1);
    }

    if(!played && self.var_3800574a3cb43b1a > 1) {
      played = namespace_9d8e359c3b1041e5::playkillstreaktacomdialogsharedfunc(streakinfo, "toma_strike" + "_hit_target", #"kill_multi", 1);
    }

    if(!played && self.var_3800574a3cb43b1a >= 1) {
      played = namespace_9d8e359c3b1041e5::playkillstreaktacomdialogsharedfunc(streakinfo, "toma_strike" + "_hit_target", #"hit", 1);
    }

    var_e0b2621941054a4f = 0;

    if(!played && var_e0b2621941054a4f) {
      namespace_9d8e359c3b1041e5::playkillstreaktacomdialogsharedfunc(streakinfo, "toma_strike" + "_hit_damage", #"hit", 1);
      return;
    }

    if(self.var_3800574a3cb43b1a == 0) {
      namespace_9d8e359c3b1041e5::playkillstreaktacomdialogsharedfunc(streakinfo, "toma_strike" + "_miss_target", #"miss", 1);
    }
  }
}

function function_9dab37234ee110bb(tomaid) {
  level endon("toma_strike_finished_" + tomaid);

  while(isDefined(self)) {
    self waittill(#"update_rapid_kill_buffered", recentkillcount, var_95795539e2a8343);

    if(isstring(var_95795539e2a8343) && var_95795539e2a8343 == level.toma_weapon_name) {
      self.var_3800574a3cb43b1a++;
    }
  }
}

function function_55dc0a87618f089d(tomaid) {
  level endon("toma_strike_finished_" + tomaid);

  while(isDefined(self)) {
    self waittill(#"update_rapid_agent_kill_buffered", recentkillcount, var_bda53394c108f2e);

    if(var_bda53394c108f2e == level.toma_weapon_name) {
      self.var_3800574a3cb43b1a++;
    }
  }
}

function function_559b67e08ba0b55c(tomaid, striketype, target) {
  level.toma_strikes[tomaid] = spawnStruct();
  level.toma_strikes[tomaid].starttimems = gettime();
  level.toma_strikes[tomaid].totaltimesec = function_857af6ad64793086(#"launch_delay");
  level.toma_strikes[tomaid].strikedelay = [];
  explosiontype = getdvarint(@ "hash_604652367665c1e0", 1);
  var_c89ed29a58a1c345 = function_857af6ad64793086(#"num_waves");
  var_c11b16cce6cf81ee = function_857af6ad64793086(#"hash_3082f1a04b68416a");
  var_c3dc6dc0fbcf4017 = function_857af6ad64793086(#"MIN_TIME_PER_WAVE");
  var_afeaad0d882fca6d = function_857af6ad64793086(#"MAX_TIME_PER_WAVE");
  var_a4db596a495f0704 = function_857af6ad64793086(#"MIN_TIME_PER_PAYLOAD");
  var_c9bade25e3dc4c62 = function_857af6ad64793086(#"MAX_TIME_PER_PAYLOAD");

  if(explosiontype == 1) {
    if(striketype == 2) {
      if(isDefined(level.ob.warlordparameters["Rainmaker"])) {
        var_c11b16cce6cf81ee = level.ob.warlordparameters["Rainmaker"].var_56ee9e92c7925429;
        var_c89ed29a58a1c345 = level.ob.warlordparameters["Rainmaker"].var_3e332114dc548da2;
      }
    }

    level.toma_strikes[tomaid].wavedelay = [];

    for(i = 0; i < var_c89ed29a58a1c345; i++) {
      level.toma_strikes[tomaid].strikedelay[i] = [];

      for(j = 0; j < var_c11b16cce6cf81ee; j++) {
        timetowait = var_a4db596a495f0704 == var_c9bade25e3dc4c62 ? var_a4db596a495f0704 : randomfloatrange(var_a4db596a495f0704, var_c9bade25e3dc4c62);
        level.toma_strikes[tomaid].totaltimesec += timetowait;
        level.toma_strikes[tomaid].strikedelay[i][j] = timetowait;
      }

      timetowait = var_c3dc6dc0fbcf4017 == var_afeaad0d882fca6d ? var_c3dc6dc0fbcf4017 : randomfloatrange(var_c3dc6dc0fbcf4017, var_afeaad0d882fca6d);
      level.toma_strikes[tomaid].totaltimesec += timetowait;
      level.toma_strikes[tomaid].wavedelay[i] = timetowait;
    }

    return;
  }

  [numstrikes, radius] = function_530c3cfffa0f987a(striketype);

  for(i = 0; i < numstrikes; i++) {
    timetowait = randomfloatrange(1.35, 2.5);
    level.toma_strikes[tomaid].totaltimesec += timetowait;
    level.toma_strikes[tomaid].strikedelay[i] = timetowait;
  }
}

function function_f5823cf9bbfbcb95(tomaid, explosiontype, strikeindex) {
  assert(explosiontype != 1);
  return level.toma_strikes[tomaid].strikedelay[strikeindex];
}

function function_c41014e54d9149b9(tomaid, explosiontype, waveindex, strikeindex) {
  assert(explosiontype == 1);
  return level.toma_strikes[tomaid].strikedelay[waveindex][strikeindex];
}

function function_26fadce9fa5c822c(tomaid, explosiontype, waveindex) {
  assert(explosiontype == 1);
  return level.toma_strikes[tomaid].wavedelay[waveindex];
}

function function_530c3cfffa0f987a(striketype) {
  numstrikes = getdvarint(@ "hash_3417b331cd0f5b4f");
  radius = function_857af6ad64793086(#"selection_radius");
  return [numstrikes, radius];
}

function function_23ee00b330358b3e(tomaid) {
  return level.toma_strikes[tomaid].strikedelay.size;
}

function function_a0d2ac91c1c95a07(tomaid, waveid) {
  return level.toma_strikes[tomaid].strikedelay[waveid].size;
}

function function_55e16bcb3d1a287b(markerorigin, var_147ece74855f6277, ownerforward, ownerright) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  bundle = killstreak::function_85b2d8e857ab4898("toma_strike") ?? spawnStruct();

  if(!bundle.var_fd11cac1749d39b6 || !isDefined(bundle.var_4c3705a00e2cd38a)) {
    return;
  }

  if(isDefined(bundle.var_677dab3dfea67027)) {
    wait bundle.var_677dab3dfea67027;
  }

  launchpos = tomastrike_findoptimallaunchpos(markerorigin, var_147ece74855f6277, ownerforward, ownerright);
  soundpos = length2d(launchpos - self.origin) * vectornormalize2(launchpos - self.origin) * 2 + self.origin;

  if(isbrgamemode()) {
    playsoundatpos((markerorigin[0], markerorigin[1], 7000), bundle.var_4c3705a00e2cd38a);
    return;
  }

  playsoundatpos((soundpos[0], soundpos[1], 0), bundle.var_4c3705a00e2cd38a);
}

function tomastrike_attacktarget(striketype, vehicle, marker, streakinfo, tomaid) {
  self endon(#"disconnect", #"joined_team");
  level endon(#"game_ended");
  marker notify(#"hash_4c1a49a027c1b272", "attackStarted");
  self notify(#"drone_target_placed");

  if(isDefined(self)) {
    var_c2ecf940026626e0 = level.sharedfuncs[#"killstreak"][#"hash_1fa18935c88e6b0c"];

    if(isDefined(var_c2ecf940026626e0)) {
      self[[var_c2ecf940026626e0]](level.toma_weapon_name);
    }
  }

  streakinfo.shots_fired++;
  markerorigin = undefined;

  if(isDefined(marker)) {
    if(isvector(marker)) {
      markerorigin = marker;
    } else {
      markerorigin = marker.origin;
    }
  }

  numstrikes = getdvarint(@ "hash_3417b331cd0f5b4f", 6);
  radius = function_857af6ad64793086(#"selection_radius");

  if(isDefined(streakinfo.var_b9f13b776244947c)) {
    radius = streakinfo.var_b9f13b776244947c;
  }

  if(striketype == 1) {
    if(utility::issharedfuncdefined(#"br", #"challengeevaluator")) {
      paramstruct = spawnStruct();
      paramstruct.streakinfo = streakinfo;
      paramstruct.targetsite = markerorigin;
      self[[utility::getsharedfunc(#"br", #"challengeevaluator")]]("br_mastery_pointBlank_tomahawk", paramstruct);
    }
  }

  bundle = streakinfo.bundle;
  launchheight = bundle.var_8c0093bd62972936;
  namespace_9d8e359c3b1041e5::killstreak_dangernotifyplayersinrangesharedfunc(self, self.team, radius + 300, streakinfo.streakname, markerorigin, isbrgamemode() ? 6000 : launchheight);
  delaytime = function_857af6ad64793086(#"launch_delay");

  if(isDefined(streakinfo.launchdelayoverride)) {
    delaytime = streakinfo.launchdelayoverride;
  }

  ownerforward = anglesToForward(self.angles);
  ownerright = anglestoright(self.angles);
  var_147ece74855f6277 = ownerforward;

  if(isPlayer(self)) {
    var_147ece74855f6277 = anglesToForward(self getplayerangles());
  }

  thread function_55e16bcb3d1a287b(markerorigin, var_147ece74855f6277, ownerforward, ownerright);
  namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(delaytime);

  clusterdebugon = getdvarint(@ "scr_debugairstrike", 0);

  if(clusterdebugon) {
    thread debug::sphere(markerorigin, 20, (1, 1, 1), 20);
  }

  explosiontype = getdvarint(@ "hash_604652367665c1e0", 1);

  if(!isDefined(self.attackrange)) {
    self.attackrange = 4000;
  }

  var_4b93b1a95d43d553 = self.attackrange * self.attackrange;

  if(!isDefined(self.var_57a843751bdea6d8)) {
    self.var_57a843751bdea6d8 = 0;
  }

  var_113f938830a85120 = self.var_57a843751bdea6d8 * self.var_57a843751bdea6d8;

  if(!bundle.var_35d4abd106522062) {
    if(isDefined(level.var_3d90777bfb7fc504)) {
      badplace = function_30c25bea1909556f(markerorigin, (radius, radius, 100), (0, 0, 0), level.var_3d90777bfb7fc504);
    } else {
      badplace = createnavbadplacebybounds(markerorigin, (radius, radius, 100), (0, 0, 0));
    }

    level thread function_1333829808d5f64e(badplace, tomaid);
  }

  if(explosiontype == 1) {
    var_c89ed29a58a1c345 = function_23ee00b330358b3e(tomaid);

    for(i = 0; i < var_c89ed29a58a1c345; i++) {
      var_c11b16cce6cf81ee = function_a0d2ac91c1c95a07(tomaid, i);

      if(isDefined(streakinfo.var_6f50b012a8dd6332)) {
        var_c11b16cce6cf81ee = streakinfo.var_6f50b012a8dd6332;
      }

      var_c9bade25e3dc4c62 = function_857af6ad64793086(#"MAX_TIME_PER_PAYLOAD");
      var_a4db596a495f0704 = function_857af6ad64793086(#"MIN_TIME_PER_PAYLOAD");
      var_afeaad0d882fca6d = function_857af6ad64793086(#"MAX_TIME_PER_WAVE");
      var_c3dc6dc0fbcf4017 = function_857af6ad64793086(#"MIN_TIME_PER_WAVE");

      if(isDefined(level.ob) && isDefined(level.ob.warlordparameters["Rainmaker"])) {
        if(isPlayer(marker) && isDefined(marker.vehicle) && isDefined(marker.vehicle vehicle::get_ref())) {
          var_c9bade25e3dc4c62 = level.ob.warlordparameters["Rainmaker"].var_e80db4daca6fd9d2.vehiclesetting;
          var_a4db596a495f0704 = level.ob.warlordparameters["Rainmaker"].var_a4db596a495f0704.vehiclesetting;
          var_afeaad0d882fca6d = level.ob.warlordparameters["Rainmaker"].var_afeaad0d882fca6d.vehiclesetting;
          var_c3dc6dc0fbcf4017 = level.ob.warlordparameters["Rainmaker"].var_c3dc6dc0fbcf4017.vehiclesetting;
        } else {
          var_c9bade25e3dc4c62 = level.ob.warlordparameters["Rainmaker"].var_e80db4daca6fd9d2.walksetting;
          var_a4db596a495f0704 = level.ob.warlordparameters["Rainmaker"].var_a4db596a495f0704.walksetting;
          var_afeaad0d882fca6d = level.ob.warlordparameters["Rainmaker"].var_afeaad0d882fca6d.walksetting;
          var_c3dc6dc0fbcf4017 = level.ob.warlordparameters["Rainmaker"].var_c3dc6dc0fbcf4017.walksetting;
        }
      }

      for(j = 0; j < var_c11b16cce6cf81ee; j++) {
        if(striketype == 2) {
          enemyplayer = marker;
          targetposition = enemyplayer.origin;

          if(isDefined(self.var_3d83320616ebb0ab)) {
            targetposition = [[self.var_3d83320616ebb0ab]](j, function_6b4303b8a0349775(), enemyplayer);
          }

          if(isDefined(targetposition)) {
            var_4d99e8552caf305a = findunobstructedfiringinfo(targetposition, radius, var_147ece74855f6277, ownerforward, ownerright, i, j);
            thread tomastrike_firestrike(striketype, var_4d99e8552caf305a, streakinfo);
          }
        } else {
          var_4d99e8552caf305a = findunobstructedfiringinfo(markerorigin, radius, var_147ece74855f6277, ownerforward, ownerright, i, j);
          thread tomastrike_firestrike(striketype, var_4d99e8552caf305a, streakinfo);
        }

        if(isDefined(streakinfo.var_89ba4f440f386ce)) {
          wait streakinfo.var_89ba4f440f386ce;
          continue;
        }

        if(isDefined(var_c9bade25e3dc4c62) && isDefined(var_a4db596a495f0704)) {
          timetowait = var_a4db596a495f0704 == var_c9bade25e3dc4c62 ? var_a4db596a495f0704 : randomfloatrange(var_a4db596a495f0704, var_c9bade25e3dc4c62);
          wait timetowait;
          continue;
        }

        timetowait = function_c41014e54d9149b9(tomaid, explosiontype, i, j);
        wait timetowait;
      }

      if(isDefined(var_afeaad0d882fca6d) && isDefined(var_c3dc6dc0fbcf4017)) {
        timetowait = var_c3dc6dc0fbcf4017 == var_afeaad0d882fca6d ? var_c3dc6dc0fbcf4017 : randomfloatrange(var_c3dc6dc0fbcf4017, var_afeaad0d882fca6d);
        wait timetowait;
        continue;
      }

      timetowait = function_26fadce9fa5c822c(tomaid, explosiontype, i);
      wait timetowait;
    }
  } else {
    for(i = 0; i < numstrikes; i++) {
      if(striketype == 2) {
        var_4d99e8552caf305a = findunobstructedfiringinfo(marker.origin, radius, var_147ece74855f6277, ownerforward, ownerright, 0, i);
      } else {
        var_4d99e8552caf305a = findunobstructedfiringinfo(markerorigin, radius, var_147ece74855f6277, ownerforward, ownerright, 0, i);
      }

      thread tomastrike_firestrike(striketype, var_4d99e8552caf305a, streakinfo);
      namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(randomfloatrange(1.35, 2.5));
    }
  }

  utility::callsharedfunc(#"killstreak", #"killstreak_explosionnearai", markerorigin, 1000, "allies", "toma_strike");
  level notify("toma_strike_finished_" + tomaid);
}

function findunobstructedfiringinfo(var_ff2c40cf5f0d3cc8, var_d0b84b2215b34610, var_147ece74855f6277, ownerforward, ownerright, var_e563c7b55d6eb727, var_56aff40dfda39956) {
  gravity = getdvarfloat(@ "bg_gravity", 800);

  if(getdvarint(@ "bg_bristotallynormal", 0)) {
    gravity = getdvarfloat(@ "hash_2f4cf62df1af9a6", 125);
  }

  var_4d99e8552caf305a = spawnStruct();
  var_ae8856ebc968addf = tomastrike_findoptimallaunchpos(var_ff2c40cf5f0d3cc8, var_147ece74855f6277, ownerforward, ownerright);
  var_2bfd178bc84d73d7 = vectorNormalize(var_ff2c40cf5f0d3cc8 - (var_ae8856ebc968addf[0], var_ae8856ebc968addf[1], 0));
  var_50e6a9e25a9fba6d = tomastrike_getrandombombingpoint(var_ff2c40cf5f0d3cc8, var_d0b84b2215b34610, var_2bfd178bc84d73d7, var_e563c7b55d6eb727, var_56aff40dfda39956);
  var_7dae7f8ea43ba5c8 = (0, 0, -1 * gravity);
  traveltime = function_857af6ad64793086(#"MISSILE_TRAVEL_TIME");
  var_9dce17a116cdf149 = (var_50e6a9e25a9fba6d.point - 0.5 * var_7dae7f8ea43ba5c8 * squared(traveltime) - var_ae8856ebc968addf) / traveltime;

  clusterdebugon = getdvarint(@ "scr_debugairstrike", 0);

  if(clusterdebugon) {
    thread debug::sphere(var_50e6a9e25a9fba6d.point, 20, (1, 1, 0), 20);
    thread debug::line(var_ae8856ebc968addf, var_50e6a9e25a9fba6d.point, (1, 1, 0), 20);
  }

  if(!isDefined(self.var_ca5dd26ab39d925b)) {
    self.var_ca5dd26ab39d925b = function_857af6ad64793086(#"MISSILE_TRAVEL_TIME") - 0.075;
  }

  var_2dd8674712c19866 = var_ae8856ebc968addf + var_9dce17a116cdf149 * self.var_ca5dd26ab39d925b + 0.5 * var_7dae7f8ea43ba5c8 * squared(self.var_ca5dd26ab39d925b);
  var_4d99e8552caf305a.sourcepos = var_ae8856ebc968addf;
  var_4d99e8552caf305a.entityhit = var_50e6a9e25a9fba6d.entityhit;
  var_4d99e8552caf305a.entityhittype = var_50e6a9e25a9fba6d.entityhittype;
  var_4d99e8552caf305a.goalpos = var_50e6a9e25a9fba6d.point;
  var_4d99e8552caf305a.preexplpos = var_2dd8674712c19866;
  var_4d99e8552caf305a.initvelocity = var_9dce17a116cdf149;
  var_4d99e8552caf305a.var_471d07fbd87e726b = traveltime;
  return var_4d99e8552caf305a;
}

function delayscriptablechangethread(delaytime) {
  self.owner endon(#"disconnect");
  self endon(#"death");
  self.owner utility::waittill_any_timeout(delaytime, "stop_marker_guide");
  self setscriptablepartstate("target", "off", 0);
  self delete();
}

function tomastrike_getrandombombingpoint(var_ff2c40cf5f0d3cc8, var_d0b84b2215b34610, var_2bfd178bc84d73d7, var_e563c7b55d6eb727, var_56aff40dfda39956) {
  randdist = randomint(var_d0b84b2215b34610);
  randangle = randomint(360);
  x = var_ff2c40cf5f0d3cc8[0] + randdist * cos(randangle);
  y = var_ff2c40cf5f0d3cc8[1] + randdist * sin(randangle);
  z = var_ff2c40cf5f0d3cc8[2];
  point = (x, y, z);

  if(isDefined(var_2bfd178bc84d73d7)) {
    point -= var_2bfd178bc84d73d7 * 100;
  }

  traceheightoffset = 10000;

  if(isDefined(level.toma_strike_trace_offset)) {
    traceheightoffset = level.toma_strike_trace_offset;
  }

  pointinfo = spawnStruct();
  contents = trace::create_default_contents(1);
  trace = trace::ray_trace(point + (0, 0, traceheightoffset), point - (0, 0, traceheightoffset), undefined, contents);

  if(isDefined(trace["entity"])) {
    entity = trace["entity"];
    pointinfo.entityhit = entity;

    if(tomastrike_isflyingvehicle(entity) || tomastrike_isflyingkillstreak(entity)) {
      pointinfo.entityhittype = "flying";
    }
  }

  if(isDefined(trace["position"])) {
    point = trace["position"];
  }

  pointinfo.point = point;
  utility::callsharedfunc(#"toma_strike", #"hash_992596e61dee82dd", pointinfo, var_e563c7b55d6eb727, var_56aff40dfda39956, var_ff2c40cf5f0d3cc8, var_d0b84b2215b34610, var_2bfd178bc84d73d7);
  return pointinfo;
}

function tomastrike_isflyingvehicle(entity) {
  return isDefined(vehicle::get_ref()) && entity vehicle::can_fly();
}

function tomastrike_isflyingkillstreak(entity) {
  return isDefined(entity.streakinfo) && entity.sentientpool == "Killstreak_Air";
}

function function_1333829808d5f64e(badplace, tomaid) {
  level endon(#"game_ended");
  level waittill("toma_strike_clean_up_" + tomaid);
  destroynavobstacle(badplace);
}

function tomastrike_firestrike(striketype, var_4d99e8552caf305a, streakinfo, vehicle) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(isDefined(vehicle)) {
    self earthquakeforplayer(0.35, 1, vehicle.origin, 1000);
    self playlocalsound("weap_cluster_fire");
  }

  missile = magicgrenademanual(level.toma_weapon_name, var_4d99e8552caf305a.sourcepos, var_4d99e8552caf305a.initvelocity, function_857af6ad64793086(#"MISSILE_TRAVEL_TIME") + 2, self);
  bundle = streakinfo.bundle ?? {
    #var_aa3f05d6cb252306: undefined
  };

  if(level.streakglobals.var_3feb5f5305e6fe83) {
    missile function_681f2a0d5c7420db(streakinfo.bundle.var_77216bac95c39355);
    missile function_d0fcbff5a25cc481(streakinfo.bundle.var_4d7d4b6afc661107);
    missile function_d93054349b7f4e82(var_4d99e8552caf305a.goalpos);
  }

  missile setentityowner(self);
  missile setotherent(self);
  missile.owner = self;
  missile.team = self.team;
  missile.streakinfo = streakinfo;
  missile function_a2b0b5b0211fcbed(1, var_4d99e8552caf305a.goalpos);
  killcament = spawn("script_model", var_4d99e8552caf305a.sourcepos);
  killcament linkTo(missile, "tag_origin", (10, 0, 10), (0, 0, 0));
  missile.killcament = killcament;
  missile.explodeent = spawn("script_model", missile.origin);
  missile.explodeent setModel(bundle.var_aa3f05d6cb252306 ?? "ks_toma_strike_missile_mp");
  missile.explodeent linkTo(missile);
  missile.explodeent dontinterpolate();
  missile.explodeent setentityowner(self);
  missile.explodeent.killcament = killcament;

  if(!self.var_5d350bc7166e50ce && utility::issharedfuncdefined(#"spawn", #"addspawninfluencer")) {
    [[utility::getsharedfunc(#"spawn", #"addspawninfluencer")]](#"hash_39046aa32b2153cf", var_4d99e8552caf305a.goalpos, self.team);
  }

  missile setscriptablepartstate("launch", "active", 0);
  missile setscriptablepartstate("trail", "active", 0);
  missile thread toma_strike_watch_owner();
  missile thread function_f8b73ca080dc9bfb();

  if(bundle.var_bba29000ee818e74) {
    missile.angles = generateaxisanglesfromforwardvector(var_4d99e8552caf305a.initvelocity, missile.angles);
    missile thread function_a72b7bee7ef1d4d4();
  }

  explosiontype = getdvarint(@ "hash_604652367665c1e0", 1);
  var_c70fe14f2661a47e = function_857af6ad64793086(#"MISSILE_TRAVEL_TIME") - (bundle.var_da553973a8961a09 ?? 0.5);
  killcamendpos = var_4d99e8552caf305a.preexplpos;

  if(explosiontype != 1) {
    missile thread toma_strike_watch_airexplosion(var_4d99e8552caf305a.preexplpos, var_4d99e8552caf305a.entityhit, var_4d99e8552caf305a.entityhittype, self.var_ca5dd26ab39d925b);
  } else {
    missile thread toma_strike_watch_airexplosion(undefined, undefined, undefined, function_857af6ad64793086(#"MISSILE_TRAVEL_TIME") + 1);
  }

  if(var_4d99e8552caf305a.var_471d07fbd87e726b) {
    missile thread toma_strike_delay_hide(var_4d99e8552caf305a.var_471d07fbd87e726b);
  }

  missile thread toma_strike_watch_stuck(explosiontype, vectortoangles(var_4d99e8552caf305a.initvelocity), gettime(), var_4d99e8552caf305a.initvelocity);
  missile.killcament thread toma_strike_move_killcam(var_c70fe14f2661a47e, killcamendpos);
}

function function_5a8f351cdf789664(groundexplodepos, var_1e4591e5c045a586, stuckto, owner, starttime, streakinfo) {
  level endon(#"game_ended");
  self.exploding = 1;
  var_1ab7db68120283ff = toma_strike_create_explosion(groundexplodepos, var_1e4591e5c045a586, stuckto, owner, starttime, streakinfo);
  var_1ab7db68120283ff.killcament = self.killcament;
  explodepart = "explode_large";

  if(self.waterimpact) {
    explodepart += "_water";
  } else if(streakinfo.var_df3d94091dbd9fc3) {
    playrumbleonposition("artillery_rumble", self.origin);
  }

  haspart = var_1ab7db68120283ff getscriptablehaspart(explodepart);
  var_1ab7db68120283ff setscriptablepartstate(explodepart, "active", 1);

  if(isDefined(self.explodeent)) {
    self.explodeent delete();
  }

  self delete();
  namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(3);

  if(isDefined(var_1ab7db68120283ff)) {
    if(isDefined(var_1ab7db68120283ff.killcament)) {
      var_1ab7db68120283ff.killcament delete();
    }

    var_1ab7db68120283ff delete();
  }
}

function function_d97b038fa7aa08c6(var_310c207acff4725) {
  self endon(#"death");
  self.exploding = 1;
  self.explodeent unlink();
  self.explodeent.origin = var_310c207acff4725;
  self.explodeent setscriptablepartstate("explode", "active", 0);
  namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(3);

  if(isDefined(self.explodeent)) {
    self.explodeent delete();
  }

  function_a2b0b5b0211fcbed(0);

  if(isDefined(self.killcament)) {
    self.killcament delete();
  }

  self delete();
}

function toma_strike_delay_hide(delaytime) {
  self endon(#"death");

  if(delaytime > 0.02) {
    wait delaytime - 0.02;
    self setscriptablepartstate("visibility", "hide", 1);
  }
}

function toma_strike_watch_owner() {
  self endon(#"hash_67f9d59cdcb60bfe");
  self endon(#"death");
  self endon(#"hash_7419a6ae62fb730b");
  owner = self.owner;
  owner utility::waittill_any("disconnect", "joined_team");

  if(isDefined(self.killcament)) {
    self.killcament delete();
  }

  namespace_9d8e359c3b1041e5::setmissileminimapvisiblesharedfunc(0);
  thread function_d97b038fa7aa08c6(self.origin);
  self notify(#"hash_f0d4a2ca833ee95c");
}

function function_f8b73ca080dc9bfb() {
  self endon(#"death");
  owner = self.owner;
  owner endon(#"disconnect");

  while(true) {
    if(owner.ksempd) {
      self notify(#"hash_67f9d59cdcb60bfe");

      if(isDefined(self.killcament)) {
        self.killcament delete();
      }

      namespace_9d8e359c3b1041e5::setmissileminimapvisiblesharedfunc(0);
      thread function_d97b038fa7aa08c6(self.origin);
      self notify(#"hash_f0d4a2ca833ee95c");
      break;
    }

    waitframe();
  }
}

function function_a72b7bee7ef1d4d4() {
  self endon(#"death");
  self endon(#"hash_67f9d59cdcb60bfe");
  self endon(#"missile_stuck");
  self endon(#"missile_water_impact");
  self endon(#"hash_7419a6ae62fb730b");
  self endon(#"hash_f0d4a2ca833ee95c");
  prevloc = self getorigin();

  while(true) {
    if(!isDefined(prevloc)) {
      prevloc = self getorigin();
      waitframe();
      continue;
    }

    currloc = self getorigin();

    if(!isDefined(currloc)) {
      waitframe();
      continue;
    }

    self.angles = anglelerpquat(self.angles, vectortoangles(currloc - prevloc), self.streakinfo.var_a3fe3d63cfa0baa3 ?? 1);
    prevloc = currloc;
    waitframe();
  }
}

function toma_strike_watch_airexplosion(var_310c207acff4725, entityhit, entityhittype, explosiondelay) {
  self endon(#"death");
  self endon(#"hash_f0d4a2ca833ee95c");
  self endon(#"hash_7419a6ae62fb730b");
  namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(explosiondelay);
  namespace_9d8e359c3b1041e5::setmissileminimapvisiblesharedfunc(0);

  if(!isDefined(var_310c207acff4725)) {
    var_310c207acff4725 = self.origin;
  }

  thread function_d97b038fa7aa08c6(var_310c207acff4725);

  if(utility::issharedfuncdefined(#"toma_strike", #"damageoverride")) {
    [[utility::getsharedfunc(#"toma_strike", #"damageoverride")]](var_310c207acff4725, 500, 500, 500, self.owner, "MOD_EXPLOSIVE", makeweapon(level.toma_weapon_name));
    return;
  }

  if(isDefined(entityhit) && entityhittype == "flying") {
    entityhit dodamage(500, var_310c207acff4725, self.owner, self, "MOD_EXPLOSIVE", makeweapon(level.toma_weapon_name));
  }
}

function toma_strike_move_killcam(var_6edb5cd6057d3905, endpos) {
  if(isDefined(self)) {
    self endon(#"death");
    namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(var_6edb5cd6057d3905);
    self unlink();
    self moveTo(endpos, 5);
    namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(7);
    self delete();
  }
}

function toma_strike_watch_stuck(explosiontype, launchangles, launchtimems, launchvelocity) {
  self endon(#"death");
  self endon(#"hash_f0d4a2ca833ee95c");
  stuckto = function_4c2011ea1469ed8a();
  function_a2b0b5b0211fcbed(2);

  if(explosiontype != 1 && gettime() - launchtimems < self.var_ca5dd26ab39d925b * 1000) {
    thread function_d97b038fa7aa08c6(self.origin);
    self notify(#"hash_f0d4a2ca833ee95c");
    return;
  }

  wait 0.05;
  gravityaccel = -1 * getdvarfloat(@ "bg_gravity", 800);
  traveltime = (gettime() - launchtimems) / 1000;
  impactvelocity = launchvelocity + (0, 0, gravityaccel * traveltime);

  if(isPlayer(stuckto)) {
    toma_strike_stuck_player(explosiontype, self, stuckto, launchangles, impactvelocity);
  } else {
    toma_strike_stuck(explosiontype, stuckto, launchangles, impactvelocity);
  }

  self notify(#"hash_7419a6ae62fb730b");
}

function function_4c2011ea1469ed8a() {
  self endon(#"death");
  self endon(#"hash_f0d4a2ca833ee95c");
  impactinfo = killstreak_shared::killstreak_waittillexplode("missile_stuck", "missile_water_impact");
  stuckto = undefined;

  if(isDefined(impactinfo)) {
    if(impactinfo.msg == "missile_stuck") {
      stuckto = impactinfo.param1;
    } else if(impactinfo.msg == "missile_water_impact") {
      self.waterimpact = 1;
    }
  }

  return stuckto;
}

function toma_strike_stuck(explosiontype, stuckto, launchangles, impactvelocity) {
  angles = undefined;
  forward = vectorNormalize(impactvelocity);
  up = anglestoup(self.angles);
  right = anglestoright(launchangles);

  if(self.waterimpact) {
    up = (0, 0, 1);
  }

  if(abs(vectordot(forward, up)) >= 0.9848) {
    angles = toma_strike_rebuild_angles_up_right(up, right);
  } else {
    angles = toma_strike_rebuild_angles_up_forward(up, forward);
  }

  self.angles = angles;

  if(explosiontype == 1) {
    thread function_5a8f351cdf789664(self.origin, angles, stuckto, self.owner, gettime(), self.streakinfo);
    return;
  }

  thread toma_strike_launch_cluster(self, self.origin, angles, stuckto, gettime());
}

function toma_strike_stuck_player(explosiontype, grenade, stuckto, launchangles, impactvelocity) {
  impactvelocity *= (0, 0, 1);
  caststart = grenade.origin;
  castdir = (0, 0, -1);
  castend = caststart + castdir * 128;
  contents = physics_createcontents(["physicscontents_missileclip", "physicscontents_glass", "physicscontents_water", "physicscontents_item", "physicscontents_vehicle"]);
  castresults = physics_raycast(caststart, castend, contents, grenade, 0, "physicsquery_closest", 1);

  if(castresults.size > 0) {
    castend = castresults[0]["position"];
    casthitnorm = castresults[0]["normal"];
    casthitent = castresults[0]["entity"];
    castend -= casthitnorm * 1;
    gravityaccel = -1 * getdvarfloat(@ "bg_gravity", 800);
    d = vectordot(castend - caststart, castdir);
    t = sqrt(2 * d / -1 * gravityaccel);
    up = casthitnorm;
    right = anglestoright(launchangles);
    impactangles = toma_strike_rebuild_angles_up_right(up, right);

    if(explosiontype == 1) {
      thread function_5a8f351cdf789664(self.origin, impactangles, stuckto, self.owner, gettime(), self.streakinfo);
      return;
    }

    thread toma_strike_launch_cluster(grenade, castend, impactangles, casthitent, gettime() + t * 1000);
  }
}

function toma_strike_launch_cluster(grenade, impactorigin, impactangles, impactent, impacttime) {
  owner = grenade.owner;
  killcament = grenade.killcament;
  impactnormal = anglestoup(impactangles);
  caststart = impactorigin + impactnormal * 1;
  castend = caststart + impactnormal * 25;
  contents = physics_createcontents(["physicscontents_missileclip", "physicscontents_glass", "physicscontents_water", "physicscontents_item", "physicscontents_vehicle"]);
  castresults = physics_raycast(caststart, castend, contents, grenade, 0, "physicsquery_closest", 1);

  if(castresults.size > 0) {
    castend = castresults[0]["position"] - impactnormal * 1;
  }

  borigin = castend;
  shareddata = toma_strike_get_shared_data(owner, grenade.streakinfo, impacttime, killcament);
  castdata = toma_strike_get_cast_data();
  branch = toma_strike_create_branch(shareddata, castdata, undefined, borigin, impactangles, impactent, 0, undefined, undefined);
  shareddata.branches[shareddata.branches.size] = branch;
  branch.killcament = killcament;
  forward = anglesToForward(impactangles);
  right = anglestoright(impactangles);
  up = anglestoup(impactangles);
  bforward = rotatepointaroundvector(up, forward, 30);
  bright = vectorNormalize(vectorcross(bforward, up));
  bup = vectorcross(bright, forward);
  bangles = axistoangles(bforward, bright, bup);
  castdata = toma_strike_get_cast_data();
  branch = toma_strike_create_branch(shareddata, castdata, undefined, borigin, bangles, impactent, 0, undefined, undefined);
  branch.killcament = killcament;
  shareddata.branches[shareddata.branches.size] = branch;
  bforward = rotatepointaroundvector(up, forward, -30);
  bright = vectorNormalize(vectorcross(bforward, up));
  bup = vectorcross(bright, forward);
  bangles = axistoangles(bforward, bright, bup);
  castdata = toma_strike_get_cast_data();
  branch = toma_strike_create_branch(shareddata, castdata, undefined, borigin, bangles, impactent, 0, undefined, undefined);
  branch.killcament = killcament;
  shareddata.branches[shareddata.branches.size] = branch;
  shareddata toma_strike_shared_data_register_cast();

  foreach(branch in shareddata.branches) {
    branch thread toma_strike_start_branch();
  }
}

function toma_strike_start_branch() {
  killcament = self.killcament;

  if(utility::issharedfuncdefined(#"toma_strike", #"molotov_branch_draw_hits")) {
    self thread[[utility::getsharedfunc(#"toma_strike", #"molotov_branch_draw_hits")]]();
  }

  if(!isDefined(self.preventstarttime)) {
    self.preventstarttime = gettime();
  }

  if(!isDefined(self.startingcasttype)) {
    if(!self.shareddata toma_strike_shared_data_is_complete()) {
      explent = toma_strike_branch_create_explosion(self.startingorigin, self.startingangles, self.startingstuckto, self.shareddata.streakinfo);
      explent.killcament = killcament;
      explent thread toma_strike_start_explosion();
      self.iscomplete = 1;
      self.shareddata toma_strike_shared_data_is_complete(1);

      self.hitpositions[self.hitpositions.size] = self.startingorigin;
      self.hittypes[self.hittypes.size] = 1;
    }

    return;
  }

  self.caststart = self.startingorigin;
  self.castend = undefined;
  self.castangles = self.startingangles;
  self.castdir = undefined;
  self.casttype = self.startingcasttype;
  self.startingorigin = undefined;
  self.startingangles = undefined;
  self.startingcasttype = undefined;

  while(true) {
    if(self.shareddata toma_strike_shared_data_is_complete()) {
      break;
    }

    if(toma_strike_branch_is_complete()) {
      break;
    }

    if(!self.shareddata toma_strike_shared_data_can_cast_this_frame()) {
      waitframe();
      continue;
    }

    if(self.casttype == 0) {
      firstforwardmodanglesfunc = self.castdata.firstforwardmodanglesfunc;

      if(isDefined(firstforwardmodanglesfunc)) {
        self.castangles = [[firstforwardmodanglesfunc]](self.castangles);
        self.castdata.firstforwardmodanglesfunc = undefined;
      }
    }

    self.castdir = toma_strike_get_cast_dir(self.castangles, self.casttype);
    self.castend = self.caststart + self.castdir * toma_strike_get_cast_dist(self.casttype, self.castdata);
    casthit = undefined;
    casthitpos = undefined;
    casthitnorm = undefined;
    casthitent = undefined;
    casthitangles = undefined;
    castresults = physics_raycast(self.caststart, self.castend, self.shareddata.castcontents, undefined, 0, "physicsquery_closest", 1);

    if(castresults.size > 0) {
      casthit = 1;
      casthitpos = castresults[0]["position"];
      casthitnorm = castresults[0]["normal"];
      casthitent = castresults[0]["entity"];
    }

    switch (self.casttype) {
      case 0:
        if(casthit) {
          toma_strike_branch_register_cast(self.casttype, 0, casthitpos);
          var_578abdcb9fea30ac = 1;

          if(isDefined(self.castdata.firstforwarddist)) {
            castvec = casthitpos - self.caststart;
            castdist = vectordot(castvec, self.castdir);
            self.castdata.firstforwarddist -= castdist;

            if(self.castdata.firstforwarddist > self.castdata.firstforwardmindist) {
              var_578abdcb9fea30ac = 0;
            } else {
              self.castdata.firstforwarddist = undefined;
            }
          }

          casthitangles = toma_strike_rebuild_angles_up_right(casthitnorm, anglestoright(self.castangles));

          if(var_578abdcb9fea30ac) {
            explent = toma_strike_branch_create_explosion(casthitpos, casthitangles, casthitent, self.shareddata.streakinfo);
            explent.killcament = killcament;
            explent thread toma_strike_start_explosion();
          }

          self.casttype = 2;
          self.caststart = casthitpos + casthitnorm * 1;
          self.castangles = casthitangles;
        } else {
          toma_strike_branch_register_cast(self.casttype, undefined, undefined);

          if(isDefined(self.castdata.firstforwarddist)) {
            castvec = self.castend - self.caststart;
            castdist = vectordot(castvec, self.castdir);
            self.castdata.firstforwarddist -= castdist;

            if(self.castdata.firstforwarddist <= self.castdata.firstforwardmindist) {
              self.castdata.firstforwarddist = undefined;
            }
          }

          self.casttype = 1;
          self.caststart = self.castend;
        }

        break;
      case 1:
        if(casthit) {
          casthitangles = toma_strike_rebuild_angles_up_right(casthitnorm, anglestoright(self.castangles));
          explent = toma_strike_branch_create_explosion(casthitpos, casthitangles, casthitent, self.shareddata.streakinfo);
          explent.killcament = killcament;
          explent thread toma_strike_start_explosion();
          normdot = vectordot(anglestoup(self.castangles), casthitnorm);

          if(normdot < 0.9848) {
            toma_strike_branch_register_cast(self.casttype, 2, casthitpos);
            self.casttype = 2;
            self.caststart = casthitpos + casthitnorm * 1;
            self.castangles = casthitangles;
          } else {
            toma_strike_branch_register_cast(self.casttype, 1, casthitpos);
            self.casttype = 0;
          }
        } else {
          toma_strike_branch_register_cast(self.casttype, undefined, undefined);
          self.caststart = self.castend;
        }

        break;
      case 2:
        if(casthit) {
          toma_strike_branch_register_cast(self.casttype, 3, casthitpos);
          self.casttype = 0;
          self.caststart = casthitpos + casthitnorm * 1;
        } else {
          toma_strike_branch_register_cast(self.casttype, undefined, undefined);
          self.casttype = 0;
        }

        break;
    }

    waittillframeend();
  }

  self.iscomplete = 1;
  self.shareddata toma_strike_shared_data_is_complete(1);
  self.shareddata.branches = [];
}

function toma_strike_branch_create_explosion(origin, angles, stuckto, streakinfo) {
  delayms = 50;

  if(true) {
    delayms = randomintrange(50, 350);
  }

  starttime = self.preventstarttime + delayms;
  ent = toma_strike_create_explosion(origin + anglestoup(angles), angles, stuckto, self.shareddata.owner, starttime, streakinfo);
  self.preventstarttime = starttime;
  self.ents[self.ents.size] = ent;
  self.shareddata toma_strike_shared_data_register_ent();
  return ent;
}

function private function_7adbbe8a4b551689() {
  if(!isDefined(level.var_d2057eb693bfdb83)) {
    bundle = killstreak::function_85b2d8e857ab4898("toma_strike") ?? {
      #var_d2057eb693bfdb83: undefined
    };
    level.var_d2057eb693bfdb83 = bundle.var_d2057eb693bfdb83 ?? "ks_toma_strike_cluster_mp";
  }

  return level.var_d2057eb693bfdb83;
}

function toma_strike_create_explosion(origin, angles, stuckto, owner, starttime, streakinfo) {
  ent = spawn("script_model", origin);
  ent.angles = angles;
  ent.stuckto = stuckto;
  ent.owner = owner;
  ent.starttime = starttime;
  ent.streakinfo = streakinfo;
  var_d2057eb693bfdb83 = function_7adbbe8a4b551689();
  ent setModel(var_d2057eb693bfdb83);

  if(isDefined(owner)) {
    ent setotherent(owner);
    ent setentityowner(owner);
  }

  if(isDefined(stuckto) && (!isagent(stuckto) || isalive(stuckto))) {
    ent linkTo(stuckto);
  }

  return ent;
}

function toma_strike_start_explosion() {
  self endon(#"death");
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");

  if(isDefined(self.stuckto)) {
    self.stuckto endon(#"death");
  }

  while(gettime() < self.starttime) {
    waitframe();
  }

  thread toma_strike_explosion_end();
}

function toma_strike_explosion_end() {
  self setscriptablepartstate("explode", "active", 0);
  wait 1;
  self delete();
}

function toma_strike_shared_data_register_cast() {
  self.caststotal++;
  self.caststhisframe++;
  self.frametimestamp = gettime();
}

function toma_strike_shared_data_register_ent() {
  self.entstotal++;
}

function toma_strike_shared_data_can_cast_this_frame() {
  if(self.frametimestamp < gettime()) {
    self.frametimestamp = gettime();
    self.caststhisframe = 0;
  }

  return self.caststhisframe < 3;
}

function toma_strike_shared_data_is_complete(var_4a9d8dc725fefd) {
  iscomplete = 0;

  if(self.caststotal >= 60) {
    iscomplete = 1;
  } else if(self.entstotal >= 20) {
    iscomplete = 1;
  } else if(var_4a9d8dc725fefd) {
    var_fda75b85789eb4d3 = 1;

    foreach(branch in self.branches) {
      if(!branch toma_strike_branch_is_complete()) {
        var_fda75b85789eb4d3 = 0;
        break;
      }
    }

    if(var_fda75b85789eb4d3) {
      iscomplete = 1;
    }
  }

  if(iscomplete) {
    self.iscomplete = 1;
  }

  return iscomplete;
}

function toma_strike_branch_register_cast(casttype, casthittype, hitposition) {
  self.shareddata toma_strike_shared_data_register_cast();
  self.casts++;

  if(isDefined(casthittype)) {
    if(casthittype == 0 || casthittype == 1 || casthittype == 2) {
      self.castfails = 0;
    }
  } else if(casttype == 1) {
    self.castfails++;
  }

  debugmsg = undefined;

  if(isDefined(casthittype)) {
    debugmsg = undefined;

    switch (casthittype) {
      case 0:
        debugmsg = "<dev string:x24>";
        break;
      case 1:
        debugmsg = "<dev string:x30>";
        break;
      case 2:
        debugmsg = "<dev string:x39>";
        break;
      case 3:
        debugmsg = "<dev string:x49>";
        break;
    }

    self.hitpositions[self.hitpositions.size] = hitposition;
    self.hittypes[self.hittypes.size] = casthittype;
  } else {
    switch (casttype) {
      case 0:
        debugmsg = "<dev string:x50>";
        break;
      case 1:
        debugmsg = "<dev string:x58>";
        break;
      case 2:
        debugmsg = "<dev string:x62>";
        break;
    }
  }

  if(level.var_569988d90e2df561) {
    if(isDefined(debugmsg)) {
      println(debugmsg);
    }
  }

}

function toma_strike_branch_is_complete(var_4a9d8dc725fefd) {
  iscomplete = 0;
  var_fda75b85789eb4d3 = undefined;

  if(self.shareddata toma_strike_shared_data_is_complete()) {
    iscomplete = 1;
  } else if(isDefined(self.castdata) && self.castfails >= self.castdata.maxfails) {
    iscomplete = 1;
  } else if(isDefined(self.castdata) && self.casts >= self.castdata.maxcasts) {
    iscomplete = 1;
  } else if(isDefined(self.castdata) && self.ents.size >= self.castdata.maxents) {
    iscomplete = 1;
  } else if(var_4a9d8dc725fefd) {
    var_fda75b85789eb4d3 = 1;

    foreach(branch in self.branches) {
      if(!branch toma_strike_branch_is_complete()) {
        var_fda75b85789eb4d3 = 0;
        break;
      }
    }

    if(var_fda75b85789eb4d3) {
      iscomplete = 1;
    }
  }

  if(iscomplete && !self.iscomplete) {
    oncompletedfunc = self.oncompletedfunc;

    if(isDefined(oncompletedfunc)) {
      self[[oncompletedfunc]]();
    }

    println("<dev string:x65>");

    if(var_fda75b85789eb4d3) {
      iscomplete = 0;

      foreach(branch in self.branches) {
        if(!branch toma_strike_branch_is_complete()) {
          var_fda75b85789eb4d3 = 0;
          break;
        }
      }

      if(var_fda75b85789eb4d3) {
        iscomplete = 1;
      }
    }
  }

  if(iscomplete) {
    self.iscomplete = 1;
  }

  return iscomplete;
}

function toma_strike_create_branch(shareddata, castdata, parent, startingorigin, startingangles, startingstuckto, startingcasttype, preventstarttime, oncompletedfunc) {
  branch = spawnStruct();
  branch.shareddata = shareddata;
  branch.castdata = castdata;
  branch.startingorigin = startingorigin;
  branch.startingangles = startingangles;
  branch.startingstuckto = startingstuckto;
  branch.startingcasttype = startingcasttype;
  branch.oncompletedfunc = oncompletedfunc;
  branch.ents = [];
  branch.branches = [];
  branch.hitpositions = [];
  branch.hittypes = [];
  branch.casts = 0;
  branch.castfails = 0;
  branch.preventstarttime = preventstarttime;
  return branch;
}

function toma_strike_get_shared_data(owner, streakinfo, impacttime, killcament) {
  shareddata = spawnStruct();
  shareddata.owner = owner;
  shareddata.team = owner.team;
  shareddata.streakinfo = streakinfo;
  shareddata.impacttime = impacttime;
  shareddata.branches = [];
  shareddata.entstotal = 0;
  shareddata.caststotal = 0;
  shareddata.caststhisframe = 0;
  shareddata.frametimestamp = gettime();
  shareddata.castcontents = physics_createcontents(["physicscontents_missileclip", "physicscontents_glass", "physicscontents_water", "physicscontents_item", "physicscontents_vehicle"]);
  return shareddata;
}

function toma_strike_get_cast_data() {
  castdata = spawnStruct();
  castdata.distforward = 125;
  castdata.distdown = 50;
  castdata.distup = 25;
  castdata.maxcasts = 12;
  castdata.maxfails = 3;
  castdata.maxents = 4;
  return castdata;
}

function toma_strike_get_cast_dir(angles, casttype) {
  switch (casttype) {
    case 0:
      return anglesToForward(angles);
    case 1:
      return (-1 * anglestoup(angles));
    case 2:
      return anglestoup(angles);
  }
}

function toma_strike_get_cast_dist(casttype, castdata) {
  switch (casttype) {
    case 0:
      var_7237854e3be197ca = castdata.firstforwarddist;

      if(isDefined(var_7237854e3be197ca)) {
        return var_7237854e3be197ca;
      }

      return castdata.distforward;
    case 1:
      return castdata.distdown;
    case 2:
      return castdata.distup;
  }
}

function private function_a2b0b5b0211fcbed(var_5207c09168cffe2d, var_6724e78afd1bec95) {
  bundle = level.streakglobals.streakbundles["toma_strike"] ?? {
    #var_aa3f05d6cb252306: undefined
  };
  var_d0fd0dc6e83e37fa = getdvarint(@ "hash_2cfbf02c634789ea", 1);

  switch (var_5207c09168cffe2d) {
    case 0:
      if(isDefined(self.minimapid)) {
        if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
          [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.minimapid);
        }

        self.minimapid = undefined;
      }

      break;
    case 1:
      var_f920b37e2fe18c87 = istrue(bundle.var_310b1dcd4f1fac27);

      if(var_d0fd0dc6e83e37fa == 0) {
        namespace_9d8e359c3b1041e5::setmissileminimapvisiblesharedfunc(1);

        if(level.streakglobals.var_3feb5f5305e6fe83) {
          namespace_9d8e359c3b1041e5::function_bc3d11edade5004(bundle.var_77216bac95c39355);
          namespace_9d8e359c3b1041e5::function_2774ff2792a00056(bundle.var_4d7d4b6afc661107);
          namespace_9d8e359c3b1041e5::function_fe287412c2a2bb55(var_6724e78afd1bec95);
        }
      } else if(!var_f920b37e2fe18c87) {
        minimapid = undefined;

        if(utility::issharedfuncdefined(#"game", #"createobjective")) {
          minimapid = self[[utility::getsharedfunc(#"game", #"createobjective")]]("hud_icon_minimap_killstreak_mortar_strike", self.team, undefined, 1, 1);
        }

        if(isDefined(minimapid)) {
          self.minimapid = minimapid;
          function_38c992e07c477802(self.minimapid, 1);
          function_461834c350793158(self.minimapid, 1);

          if(level.streakglobals.var_3feb5f5305e6fe83) {
            function_46a5a0ae8a411d8d(self.minimapid, bundle.var_77216bac95c39355);
            function_a9992b78cd05e28b(self.minimapid, bundle.var_4d7d4b6afc661107);
            function_82408b23a25468f3(self.minimapid, var_6724e78afd1bec95);
          }

          objective_sethideelevation(self.minimapid, 1);
          objective_setminimapiconsize(self.minimapid, "icon_medium");
        }
      }

      if(isDefined(bundle.minimapicon)) {
        namespace_9d8e359c3b1041e5::setmissileimpactminimapiconsharedfunc(bundle.minimapicon);
      }

      break;
    case 2:
      if(isDefined(bundle.impacticon)) {
        namespace_9d8e359c3b1041e5::setmissileminimapvisiblesharedfunc(1);
        namespace_9d8e359c3b1041e5::setmissileimpactminimapiconsharedfunc(bundle.impacticon);
      } else if(var_d0fd0dc6e83e37fa == 0) {
        namespace_9d8e359c3b1041e5::setmissileminimapvisiblesharedfunc(0);
      } else {
        namespace_9d8e359c3b1041e5::setmissileminimapvisiblesharedfunc(1);
      }

      if(isDefined(self.minimapid)) {
        if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
          [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.minimapid);
        }

        self.minimapid = undefined;
      }

      break;
    default:
      assertmsg("<dev string:x7d>" + var_5207c09168cffe2d + "<dev string:x91>");
      break;
  }
}

function private function_5a4dbdee755d8fd7(streakinfo, markerorigin) {
  owner = self;

  if(streakinfo.striketype == 1 && isDefined(streakinfo.targetoverride)) {
    markerorigin = streakinfo.targetoverride;
  }

  bundle = streakinfo.bundle;
  marker = spawn("script_model", markerorigin);

  if(!isDefined(marker)) {
    script::demoforcesre("Unable to spawn toma strike [toma_strike_createMarker] " + (markerorigin ?? "unknown origin "));
    return;
  }

  marker setModel(bundle.var_a94094e4a53aaa38 ?? "ks_toma_strike_marker_mp");
  marker.objidnum = 0;

  if(utility::issharedfuncdefined(#"game", #"requestobjectiveid")) {
    marker.objidnum = [[utility::getsharedfunc(#"game", #"requestobjectiveid")]](99);
  }

  objidpoolmanager::function_e4d6a71507372662(marker.objidnum, 0);
  marker.icon = bundle.var_7ff6896acc57338 ?? "hud_icon_killstreak_tomastrike";
  marker setotherent(owner);
  marker toma_strike_setmarkerobjective(marker.objidnum, marker.icon, owner, 50);
  marker thread toma_strike_handlemarkerscriptable();
  return marker;
}

function toma_strike_setmarkerobjective(objid, icon, owner, offset) {
  if(utility::issp()) {
    return;
  }

  objective_icon(objid, icon);
  objective_showtoplayersinmask(objid);
  objective_addclienttomask(objid, owner);
  objective_onentity(objid, self);
  objective_setzoffset(objid, offset);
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

function toma_strike_handlemarkerscriptable() {
  self endon(#"death");
  self setscriptablepartstate("target", "on", 0);
  self waittill(#"hash_4c1a49a027c1b272", update);

  if(update == "attackStarted") {
    wait 10;
  } else {
    assert(update == "<dev string:xb4>");
  }

  if(isDefined(self)) {
    if(self.objidnum != -1 && !objidpoolmanager::function_fb05d646a96ed99e(self.objidnum) && utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
      [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.objidnum);
    }

    self delete();
  }
}

function toma_strike_rebuild_angles_up_right(up, right) {
  forward = vectorNormalize(vectorcross(up, right));
  right = vectorcross(forward, up);
  return axistoangles(forward, right, up);
}

function toma_strike_rebuild_angles_up_forward(up, forward) {
  right = vectorNormalize(vectorcross(forward, up));
  forward = vectorcross(up, right);
  return axistoangles(forward, right, up);
}

function tomastrike_findoptimallaunchpos(markerorigin, var_147ece74855f6277, ownerforward, ownerright) {
  contents = trace::create_default_contents(1);
  trace = trace::ray_trace(markerorigin - var_147ece74855f6277 * 30, markerorigin + var_147ece74855f6277 * 1000, undefined, contents);
  coord = trace["position"] + trace["normal"] * 20;
  targetpos = coord;
  bundle = killstreak::function_85b2d8e857ab4898("toma_strike") ?? {
    #var_5b4b935104ac5ab6: undefined
  };
  launchheight = bundle.var_8c0093bd62972936 ?? 5000;
  var_f3401a2195395d24 = bundle.var_576f052fb6674214 ?? 0;
  var_c09eeec12b11a47 = bundle.var_8eb617bdd424ff53 ?? 0;
  var_5b3eac5d3b856cef = 0;

  if(var_c09eeec12b11a47 > 0) {
    var_5b3eac5d3b856cef = randomfloat(var_c09eeec12b11a47 * 2) - var_c09eeec12b11a47;
  }

  trajectoryangle = (bundle.var_5b4b935104ac5ab6 ?? 45) + var_5b3eac5d3b856cef;
  targetforward = launchheight * tan(trajectoryangle);
  var_4159891f0b5bc03 = [targetpos + ownerforward * 100, targetpos - ownerforward * 100, targetpos + ownerright * 100, targetpos - ownerright * 100, targetpos + (ownerforward + ownerright) * 100, targetpos + (ownerforward - ownerright) * 100, targetpos + (ownerright - ownerforward) * 100, targetpos + (-1 * ownerforward - ownerright) * 100];
  var_54454e7b516826d3 = vectorNormalize(var_4159891f0b5bc03[0] - targetpos);
  bestlaunchpos = targetpos + (0, 0, launchheight) - var_54454e7b516826d3 * targetforward;

  foreach(dirpos in var_4159891f0b5bc03) {
    direction = vectorNormalize(dirpos - targetpos);
    starttracepos = bestlaunchpos;

    if(var_f3401a2195395d24 > 0) {
      starttracepos = targetpos + (randomfloatrange(var_f3401a2195395d24 * -1, var_f3401a2195395d24), randomfloatrange(var_f3401a2195395d24 * -1, var_f3401a2195395d24), launchheight + randomfloatrange(var_f3401a2195395d24 * -1, var_f3401a2195395d24)) - direction * targetforward;
    } else {
      starttracepos = targetpos + (0, 0, launchheight) - direction * targetforward;
    }

    endtracepos = targetpos;
    traceresult = trace::ray_trace_passed(starttracepos, endtracepos, undefined, contents);

    if(!traceresult) {
      continue;
    }

    bestlaunchpos = starttracepos;
    break;
  }

  return bestlaunchpos;
}

function function_5b3c77949b8996d7(streakinfo, switchresult) {
  if(switchresult) {
    thread function_8d95410fa63e0f3b(streakinfo);
  }
}

function function_8d95410fa63e0f3b(streakinfo) {
  self endon(#"death_or_disconnect");
  self endon(#"deploy_cancelled");
  self endon(#"hash_f9101839fb3c7101");
  waitframe();
  self endon(#"weapon_change");
  airstrike::function_1f199e14c878a314(streakinfo);
  var_b63a200bca5472e1 = 0;

  while(true) {
    playerads = self playerads();

    if(playerads == 1 && !var_b63a200bca5472e1) {
      airstrike::function_1f199e14c878a314(streakinfo);
      var_b63a200bca5472e1 = 1;
    } else if(playerads < 1 && var_b63a200bca5472e1) {
      var_b63a200bca5472e1 = 0;
    }

    wait 0.5;
  }
}