/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_78dcf4b51856ca89.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_48223b96171804c0;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\operator;
#using scripts\mp\utility\killstreak_utility;

#namespace namespace_3c99656168985a2f;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(#"zm_dinj", &init);
}

function init() {
  initkillstreak();
  level callback::add(#"on_ai_killed", &on_ai_killed);
  level utility::registersharedfunc(#"zm_dinj", #"hash_389d91ff0ab89542", &function_a988e13c9d87b831);
  namespace_543b7a436c37c5c8::init(#"zm_dinj");
}

function private function_da30defaa0ef3896(streakitem) {
  bundle = level.streakglobals.streakbundles["zm_dinj"];

  if(bundle.mutantinjectiondata.var_46baaf51940dbaae != "") {
    namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("zm_dinj", utility::function_d0cb6b33aff40a94(bundle.mutantinjectiondata.var_46baaf51940dbaae), #"low");
  }
}

function private function_17bbdbb7710eaac6(streakinfo) {
  config = function_20f3890e6cfc0e4();
  assert(isDefined(config), "<dev string:x24>");
  function_5146ce3fa9d3d5c1(config, streakinfo);
  assert(isDefined(self.var_601e02a7a3cf108f), "<dev string:x62>");
  self.var_c6059f9f285eb6f0 = undefined;

  if(!namespace_543b7a436c37c5c8::canactivate(streakinfo.streakname)) {
    return false;
  }

  if(!function_438f8d5aa32b39ec(streakinfo.mpstreaksysteminfo.var_5426f332543eceac)) {
    return false;
  }

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  if(self.var_d43bbb33841dcc9d) {
    self.var_d43bbb33841dcc9d = undefined;
  }

  thread namespace_543b7a436c37c5c8::function_51ca6df64b58e2eb(&function_14be0963e56d73dc, &exitcallback);
  return true;
}

function private initkillstreak() {
  if(utility::issharedfuncdefined(#"killstreak", #"registerkillstreak")) {
    self[[utility::getsharedfunc(#"killstreak", #"registerkillstreak")]]("zm_dinj", &function_17bbdbb7710eaac6, &function_da30defaa0ef3896);
  }

  killstreak_utility::registervisibilityomnvarforkillstreak("zm_dinj", "on", 28);
}

function private function_14be0963e56d73dc(params) {
  bundle = level.streakglobals.streakbundles["zm_dinj"];

  if(bundle.mutantinjectiondata.soundsubmix != "") {
    self setsoundsubmix(bundle.mutantinjectiondata.soundsubmix);
  }
}

function private exitcallback(params) {
  bundle = level.streakglobals.streakbundles["zm_dinj"];

  if(bundle.mutantinjectiondata.soundsubmix != "") {
    self clearsoundsubmix(bundle.mutantinjectiondata.soundsubmix);
  }
}

function private function_5146ce3fa9d3d5c1(var_74cd5ddd2ae148ba, streakinfo) {
  bundle = level.streakglobals.streakbundles["zm_dinj"];
  assert(bundle.mutantinjectiondata.var_46baaf51940dbaae != "<dev string:xa5>", "<dev string:xa6>");
  namespace_543b7a436c37c5c8::function_64a3fcac1c224b2c(var_74cd5ddd2ae148ba, streakinfo, #"zm_dinj", bundle.mutantinjectiondata.var_46baaf51940dbaae);
  assert(isDefined(self.var_601e02a7a3cf108f), "<dev string:x62>");
  self.var_601e02a7a3cf108f.var_6bdf94084b4da872 = "is_zm_minj";
  self.var_601e02a7a3cf108f.var_be28f4c5f7e79a1 = "is_zm_minj_sprint";
  self.var_601e02a7a3cf108f.var_1808a7b360181f64 = "zm_dinj_transform_in";
  self.var_601e02a7a3cf108f.var_7906d7272ef134f5 = "deep_water_transform_cam";
  self.var_601e02a7a3cf108f.var_73f51affb3b28b53 = "sprint_vfx";
  self.var_601e02a7a3cf108f.var_8152e2282f3b3caa = &function_8152e2282f3b3caa;
  self.var_601e02a7a3cf108f.var_8f3bcdac5d9009b = &function_8f3bcdac5d9009b;
  self.var_601e02a7a3cf108f.var_e38f13b5654b5514 = &function_e38f13b5654b5514;
  self.var_601e02a7a3cf108f.var_3dad763ff705788d = &function_3dad763ff705788d;
  self.var_601e02a7a3cf108f.var_b602c5d0276c5b6 = &function_b602c5d0276c5b6;
  self.var_601e02a7a3cf108f.var_20a634c3d7f708bf = &function_acf106534287e588;
  self.var_601e02a7a3cf108f.var_69224c24ef535a12 = 1;
}

function private function_438f8d5aa32b39ec(var_5426f332543eceac = 0) {
  bundle = level.streakglobals.streakbundles["zm_dinj"];
  assert(isDefined(bundle.mutantinjectiondata.operator), "<dev string:xf4>");
  operator = bundle.mutantinjectiondata.operator;
  operatorrefs = operator::getoperatorrefs();

  if(operator && !isDefined(operatorrefs[operator])) {
    operator::function_449035ab2454100(operator);
  }

  allows = [];
  allows["disallow_loot_but_auto_loot"] = 1;
  allows["damage"] = 0;
  namespace_543b7a436c37c5c8::function_cfe6a5fed7778f67(allows, 0);

  if(!var_5426f332543eceac) {
    deployresult = namespace_9d8e359c3b1041e5::streakdeploy_doweaponswitchdeploysharedfunc(self.var_601e02a7a3cf108f.streakinfo, self.var_601e02a7a3cf108f.deployweaponobj, 1);

    if(!deployresult) {
      namespace_543b7a436c37c5c8::function_cfe6a5fed7778f67(allows, 1);
      return false;
    }
  }

  if(namespace_9d8e359c3b1041e5::issuperinusesharedfunc()) {
    if(utility::issharedfuncdefined(#"supers", #"superusefinished")) {
      self thread[[utility::getsharedfunc(#"supers", #"superusefinished")]](0, 0, 1);
    }
  }

  thread function_81fc8ad4da036927(var_5426f332543eceac);
  self.streakinfo = self.var_601e02a7a3cf108f.streakinfo;
  self.streakinfo.kills = 0;
  return true;
}

function private function_81fc8ad4da036927(var_5426f332543eceac = 0) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  bundle = level.streakglobals.streakbundles["zm_dinj"];
  operator_skin = bundle.mutantinjectiondata.operatorskin;
  suit = level.var_75c7b100ae39fcf1 ?? bundle.mutantinjectiondata.suit;
  assert(isDefined(suit) && isDefined(operator_skin), "<dev string:x131>");
  namespace_543b7a436c37c5c8::function_81fc8ad4da036927(operator_skin);

  if(!var_5426f332543eceac) {
    var_d854877d78da6f90 = bundle.mutantinjectiondata.var_d854877d78da6f90;
    xanim = var_d854877d78da6f90.id;
    var_10b4c828ad0c4b77 = !namespace_543b7a436c37c5c8::function_f247f77ac7ba541a(self.var_601e02a7a3cf108f.deployweaponobj, xanim);
  } else {
    var_10b4c828ad0c4b77 = 0;
  }

  namespace_543b7a436c37c5c8::function_8b2421e41e3a9eb1(var_10b4c828ad0c4b77, suit, operator_skin);
}

function private function_8152e2282f3b3caa(params) {
  bundle = level.streakglobals.streakbundles["zm_dinj"];
  var_52e62810914f1014 = bundle.mutantinjectiondata.var_d85d937d78e4a8a2;
  xanim = var_52e62810914f1014.id;
  aliasname = getanimname(var_52e62810914f1014.id);
  utility::function_32b24db3127bff40("zm_dinj_transform_in", "vfx_on");
  utility::function_32b24db3127bff40("zm_dinj_ambient_vfx", "vfx_on");
  self playanimscriptsceneevent("scripted_scene", aliasname, 0);
  var_9f6622d996f47152 = getanimlength(xanim);
  msg = utility::waittill_any_timeout(var_9f6622d996f47152, "mutant_injecton_instant_exit");
  return msg;
}

function private function_8f3bcdac5d9009b(params) {
  if(utility::issharedfuncdefined(self.var_601e02a7a3cf108f.var_d31dc7187a8cc4db, #"hash_828e82c992ab103b")) {
    self[[utility::getsharedfunc(self.var_601e02a7a3cf108f.var_d31dc7187a8cc4db, #"hash_828e82c992ab103b")]]();
  }

  if(utility::issharedfuncdefined(self.var_601e02a7a3cf108f.var_d31dc7187a8cc4db, #"hash_25813f7a5a02ae90")) {
    self[[utility::getsharedfunc(self.var_601e02a7a3cf108f.var_d31dc7187a8cc4db, #"hash_25813f7a5a02ae90")]]();
  }

  if(utility::issharedfuncdefined(self.var_601e02a7a3cf108f.var_d31dc7187a8cc4db, #"scream")) {
    self[[utility::getsharedfunc(self.var_601e02a7a3cf108f.var_d31dc7187a8cc4db, #"scream")]]();
  }

  utility::ent_flag_set("is_mutant_injection_disciple");
}

function private function_e38f13b5654b5514(var_9c59d77c78951729, var_5db1c89714d236fd) {
  utility::function_32b24db3127bff40("sprint_vfx", "off");
  utility::function_32b24db3127bff40("zm_dinj_ambient_vfx", "off");
  utility::ent_flag_clear("is_mutant_injection_disciple");
}

function private function_3dad763ff705788d(params) {
  utility::function_32b24db3127bff40("zm_dinj_transform_out", "vfx_on");
  bundle = level.streakglobals.streakbundles["zm_dinj"];
  var_6fe663f3fb948213 = bundle.mutantinjectiondata.var_b499cb2de0e829f;
  xanim = var_6fe663f3fb948213.id;
  aliasname = getanimname(var_6fe663f3fb948213.id);
  self playanimscriptsceneevent("scripted_scene", aliasname, 0);
  var_9f6622d996f47152 = getanimlength(xanim);
  msg = utility::waittill_any_timeout(var_9f6622d996f47152, "mutant_injecton_instant_exit");
  return msg;
}

function private function_b602c5d0276c5b6(params) {
  if(params.var_647d934381f24be2) {
    utility::function_32b24db3127bff40("zm_dinj_transform_end", "vfx_on");
  }
}

function private function_20f3890e6cfc0e4() {
  if(!isDefined(config)) {
    config = {};
  }

  config = namespace_543b7a436c37c5c8::function_a4d6e1d92b3d3491(config, #"zm_dinj");
  config.var_5376762b3f28b8f6["mantle"] = undefined;
  return config;
}

function function_a988e13c9d87b831() {
  return utility::function_d0cb6b33aff40a94(#"mutant_injection_disciple");
}

function private on_ai_killed(params) {
  if(isDefined(params.eattacker) && params.eattacker.var_e39ecdb6e8092826) {
    if(params.eattacker.streakinfo.streakname != "zm_dinj") {
      return;
    }

    if(isDefined(params.eattacker.streakinfo.kills)) {
      params.eattacker.streakinfo.kills++;
    }

    params.eattacker thread namespace_543b7a436c37c5c8::function_2c5f5babb946cfc7();
  }
}

function private function_acf106534287e588(params) {
  if(params.isactive) {
    self.game_extrainfo |= 134217728;
    return;
  }

  self.game_extrainfo &= ~int(134217728);
}