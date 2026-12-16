/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_311ceee0479ff157.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_2bf5529af94c9a0;
#using script_353e34c229ca1589;
#using scripts\mp\mtx_weapon.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_56e2519a4d33f9a2;
#using scripts\mp\common\equipment\gas_grenade.gsc;
#using script_734dce84c468439b;
#using script_762e73cd6088bff;
#using script_7b1e082b2533e255;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\scene;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\equipment;
#using scripts\mp\execution;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\matchdata;
#using scripts\mp\operator;
#using scripts\mp\parachute;
#using scripts\mp\playerhealth;
#using scripts\mp\teams;

#namespace namespace_72e1451c3da970dd;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(#"zm_minj", &init);
}

function init() {
  initkillstreak();
  scene::function_85b13b837056bc8b(&function_132b97f092b35f74);
  utility::registersharedfunc(#"mutant_injection", #"hash_fb0506fe08879737", &function_d2137a316b39f44a);
  utility::registersharedfunc(#"mutant_injection", #"hash_a5f95a84b4e1bbaf", &function_6fa2b0b46d2abcf7);
  utility::registersharedfunc(#"mutant_injection", #"hash_e7b746f6b1c554e2", &function_7b49c94999eac823);
  utility::registersharedfunc(#"mutant_injection", #"hash_ecf84bd6211da88b", &function_2b562b60a3d69e6f);
  utility::registersharedfunc(#"mutant_injection", #"hash_bf45c4f329b9467", &function_971088f00ed2508b);
  utility::registersharedfunc(#"mutant_injection", #"hash_2f590838fdf8226f", &function_99c9f95e96f25130);
  utility::registersharedfunc(#"mutant_injection", #"hash_4bfddcf91d41bf20", &function_cfe6a5fed7778f67);
  callback::add(#"player_item_pickup", &on_item_pickup);
  callback::add(#"hash_6998a4a69df2653", &function_ecdca0c410f5f75a);
  callback::add(#"on_ai_killed", &on_ai_killed);
  callback::add("on_player_warp", &function_af17ea51d05592a2);

  setdvarifuninitialized(@ "hash_96b98824693e429", 0);

  if(utility::issharedfuncdefined(#"mutant_injection", #"init")) {
    self[[utility::getsharedfunc(#"mutant_injection", #"init")]]();
  }
}

function private function_da30defaa0ef3896(streakitem) {
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("zm_minj", utility::function_d0cb6b33aff40a94(#"mutant_injection_cannon"), #"low");
}

function private function_17bbdbb7710eaac6(streakinfo) {
  config = function_20f3890e6cfc0e4();
  assert(isDefined(config), "<dev string:x24>");
  function_5146ce3fa9d3d5c1(config, streakinfo);
  assert(isDefined(self.var_601e02a7a3cf108f), "<dev string:x62>");
  self.var_c6059f9f285eb6f0 = undefined;

  if(!canactivate()) {
    return false;
  }

  utility::callsharedfunc(#"killstreak", #"hash_c719d29e9f3adc98", self);
  var_3473d433c0962e25 = function_438f8d5aa32b39ec();
  utility::callsharedfunc(#"killstreak", #"hash_ef973cf35c5555b5", self);

  if(!var_3473d433c0962e25) {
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

  thread function_51ca6df64b58e2eb();
  return true;
}

function private initkillstreak() {
  if(utility::issharedfuncdefined(#"killstreak", #"registerkillstreak")) {
    self[[utility::getsharedfunc(#"killstreak", #"registerkillstreak")]]("zm_minj", &function_17bbdbb7710eaac6, &function_da30defaa0ef3896);

    if(isDefined(level.var_94f0c87765712326)) {
      foreach(var_17fe9f11c178a854 in level.var_94f0c87765712326) {
        self[[utility::getsharedfunc(#"killstreak", #"registerkillstreak")]](var_17fe9f11c178a854, &function_17bbdbb7710eaac6, &function_da30defaa0ef3896);
      }
    }
  }

  killstreak_utility::registervisibilityomnvarforkillstreak("zm_minj", "on", 17);
}

function private function_51ca6df64b58e2eb() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_d275b9f0df73d46f && self.var_946d3fe38a85ecfb) {
    msg = [];
  } else {
    msg = utility::waittill_any_return_params("mutantinjection_start", "mutant_injection_transform_interrupt");
  }

  if(msg["message"] == "mutant_injection_transform_interrupt") {
    level callback::callback(#"killstreak_finish_use", {
      #streakinfo: self.var_601e02a7a3cf108f.streakinfo
    });

    if(self.var_946d3fe38a85ecfb) {
      var_ca9707420a823084 = msg[0] == "mutant_injecton_instant_exit";
      function_2b562b60a3d69e6f(0, var_ca9707420a823084);
    }

    return;
  }

  self enableplayerbreathsystem(0);
  self setsoundsubmix("cer_zm_mutantinjection_duration_plr");
  killstreak_utility::function_d546aaa588f088c3("zm_minj", "on");
  self setclientomnvar("ui_exit_progress", 0);
  endons = ["mutantinjection_end", "death_or_disconnect"];

  if(utility::issharedfuncdefined(#"mutant_injection", #"hash_2a99682c5fc5e5ab")) {
    thread utility::callsharedfunc(#"mutant_injection", #"hash_2a99682c5fc5e5ab", endons);
  } else {
    player::function_ba055eee4438741e("exit_mutant_injection", "stance", &function_f1fb169fa73a0601, undefined, endons, 1, &function_1617690e741ab65b, "gamepad_only");
    player::function_ba055eee4438741e("exit_mutant_injection", "movedown", &function_f1fb169fa73a0601, undefined, endons, 1, &function_1617690e741ab65b, "kbm_only");
  }

  if(utility::issharedfuncdefined(#"mutant_injection", #"hash_37fa5a9389061f40")) {
    thread utility::callsharedfunc(#"mutant_injection", #"hash_37fa5a9389061f40", ["mutantinjection_end", "mutantinjection_exit"]);
  } else {
    thread function_f78e95f89df37e96(["mutantinjection_end", "mutantinjection_exit"]);
  }

  msg = utility::waittill_any_return("mutant_injection_time_out", "mutantinjection_end", "mutantinjection_exit");

  while(getdvarint(@ "hash_96b98824693e429", 0) == 1) {
    waitframe();
  }

  var_bde139952227cf18 = gettime();
  var_12a049f040c1f5b3 = self.origin;
  var_c8d8ef735391b0e = 225;

  while(!self isonground() && !self isswimming() && !self isswimunderwater()) {
    waitframe();

    if(gettime() - var_bde139952227cf18 >= 1000 && distancesquared(self.origin, var_12a049f040c1f5b3) <= var_c8d8ef735391b0e) {
      break;
    }
  }

  self clearsoundsubmix("cer_zm_mutantinjection_duration_plr");
  self enableplayerbreathsystem(1);
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: self.var_601e02a7a3cf108f.streakinfo
  });
  killstreak_utility::function_d546aaa588f088c3("zm_minj", "off");

  if(self.var_e39ecdb6e8092826) {
    var_9c59d77c78951729 = msg == "mutant_injection_time_out";
    thread function_2b562b60a3d69e6f(var_9c59d77c78951729, self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_573b7ef5186ac8c6);
  }
}

function private function_f1fb169fa73a0601(var_c1fa5c1e922e62d6) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");

  if(isDefined(self)) {
    self setclientomnvar("ui_exit_progress", 1);
    wait 0.1;
    self.var_7c3f6f044dd61c1 = undefined;
    self notify(#"mutantinjection_exit");
    self setclientomnvar("ui_exit_progress", 0);
  }
}

function private function_1617690e741ab65b(var_c1fa5c1e922e62d6, progress, iscomplete) {
  var_4659d2db90ce8d11 = !iscomplete && progress == 0;
  var_396cd01eb7f30190 = 0;

  if(var_4659d2db90ce8d11) {
    self.var_7c3f6f044dd61c1 = undefined;
  } else if(progress > 0) {
    if(!isDefined(self.var_7c3f6f044dd61c1)) {
      self.var_7c3f6f044dd61c1 = gettime() - progress;
    }

    var_396cd01eb7f30190 = (gettime() - self.var_7c3f6f044dd61c1) / 1000;
  }

  self setclientomnvar("ui_exit_progress", var_396cd01eb7f30190);
}

function private function_f78e95f89df37e96(var_84db2d2a9ac4b4d4) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(isarray(var_84db2d2a9ac4b4d4)) {
    foreach(note in var_84db2d2a9ac4b4d4) {
      self endon(note);
    }
  }

  streakname = function_3033707e7b408423();
  bundle = level.streakglobals.streakbundles[streakname];
  var_754614a544b1c1e8 = bundle.mutantinjectiondata.duration > 0 ? bundle.mutantinjectiondata.duration : 45;
  duration = utility::function_4b74c15943231980(var_754614a544b1c1e8);
  start_time = gettime();
  self.var_d0ad45ee045f5167 = start_time + duration;
  self.var_c6059f9f285eb6f0 = start_time;

  while(gettime() < self.var_d0ad45ee045f5167) {
    var_ca9fe654e96763bb = (self.var_d0ad45ee045f5167 - gettime()) / duration;
    self setclientomnvar("ui_zm_zm_minj_progress", var_ca9fe654e96763bb);
    waitframe();
  }

  self setclientomnvar("ui_zm_zm_minj_progress", 0);
  self.var_d0ad45ee045f5167 = undefined;
  self.var_c6059f9f285eb6f0 = undefined;
  self notify(#"mutant_injection_time_out");
}

function function_4860a77f84a3ed4d(var_25649f6f94b19043) {
  self.var_d0ad45ee045f5167 += var_25649f6f94b19043;
}

function private function_132b97f092b35f74() {
  function_d2137a316b39f44a(1);
}

function private function_5316ad8325da7f35() {
  if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
    self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/cannot_be_used");
  }
}

function private function_5146ce3fa9d3d5c1(var_74cd5ddd2ae148ba, streakinfo) {
  if(!isDefined(self.var_601e02a7a3cf108f)) {
    self.var_601e02a7a3cf108f = {};
  }

  var_601e02a7a3cf108f = self.var_601e02a7a3cf108f;
  var_601e02a7a3cf108f.var_74cd5ddd2ae148ba = var_74cd5ddd2ae148ba;
  var_601e02a7a3cf108f.streakinfo = streakinfo;
  var_601e02a7a3cf108f.var_a9c6c85962429e1c = self.operatorcustomization.operatorref;
  var_601e02a7a3cf108f.var_716d2096928c8cab = self.operatorcustomization.skinref;
  var_601e02a7a3cf108f.prevexecution = undefined;
  var_601e02a7a3cf108f.var_7b7aea5124610b5e = undefined;
  var_601e02a7a3cf108f.var_20a634c3d7f708bf = &function_8c25aa430f650eb5;

  if(isDefined(self.operatorcustomization.execution)) {
    var_601e02a7a3cf108f.prevexecution = self.operatorcustomization.execution;
    var_601e02a7a3cf108f.var_7b7aea5124610b5e = execution::execution_getpropweaponbyref(var_601e02a7a3cf108f.prevexecution);
  }

  var_4e696c1264ef4e4a = self getcamerathirdperson();

  if(var_4e696c1264ef4e4a) {
    var_601e02a7a3cf108f.var_5828aa3111d7fa78 = 1;
  }

  if(self getweaponslistprimaries().size > 1) {
    var_601e02a7a3cf108f.lastweaponobj = self getcurrentweapon();
    var_601e02a7a3cf108f.var_1dada9372a229a6b = [];
    weaplist = self getweaponslistprimaries();
    meleeoverrideweapon = self getweaponmeleeslot();

    foreach(weap in weaplist) {
      ismeleeoverrideweapon = !isnullweapon(meleeoverrideweapon) && weap == meleeoverrideweapon;

      if(!weap.isalternate) {
        var_e6eaf06d3a46fe9a = {};
        var_e6eaf06d3a46fe9a.weaponobj = weap;
        var_e6eaf06d3a46fe9a.clipammo = self getweaponammoclip(weap);
        var_e6eaf06d3a46fe9a.stockammo = self getweaponammostock(weap);
        var_e6eaf06d3a46fe9a.var_31b84291bf81176d = self function_8eb1b5d840aac85d(weap);
        var_e6eaf06d3a46fe9a.ismeleeoverrideweapon = ismeleeoverrideweapon;
        altweapon = weap getaltweapon();
        var_e6eaf06d3a46fe9a.altclipammo = self getweaponammoclip(altweapon);
        var_e6eaf06d3a46fe9a.altstockammo = self getweaponammostock(altweapon);
        var_601e02a7a3cf108f.var_1dada9372a229a6b[var_601e02a7a3cf108f.var_1dada9372a229a6b.size] = var_e6eaf06d3a46fe9a;
      }
    }
  }

  streakname = function_3033707e7b408423();
  bundle = level.streakglobals.streakbundles[streakname];
  weaponinfo = function_34faa7c5b07e9eb2(bundle.mutantinjectiondata.ismeleeonly);
  var_601e02a7a3cf108f.weapon = weaponinfo.primaryweapon;
  var_601e02a7a3cf108f.weaponvariantid = var_74cd5ddd2ae148ba.var_11c7412d6ca58160 ?? -1;
  var_601e02a7a3cf108f.bundle = bundle;
  var_601e02a7a3cf108f.deployweaponobj = makeweapon(bundle.deployweaponname);
  var_601e02a7a3cf108f.var_cd7fbd135a81723f = bundle.mutantinjectiondata.var_cd7fbd135a81723f ?? 1;
  var_601e02a7a3cf108f.var_f4cfb89f123543d9 = bundle.mutantinjectiondata.var_f4cfb89f123543d9 ?? 0;
  var_601e02a7a3cf108f.validstance = function_7554b9424397983(var_74cd5ddd2ae148ba);
  var_601e02a7a3cf108f.var_7af881f6b70d3122 = bundle.mutantinjectiondata.operator;
  var_601e02a7a3cf108f.var_c26e357af0d8c2af = bundle.mutantinjectiondata.suit;
  var_601e02a7a3cf108f.var_caa1317bb3a230a7 = bundle.mutantinjectiondata.operatorskin;
  var_601e02a7a3cf108f.var_69224c24ef535a12 = 1;

  if(bundle.mutantinjectiondata.ismeleeonly) {
    var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.allows["fire"] = 0;
    var_601e02a7a3cf108f.ismeleeonly = 1;
  }

  if(var_601e02a7a3cf108f.lastweaponobj.isalternate) {
    var_601e02a7a3cf108f.lastweaponobj = var_601e02a7a3cf108f.lastweaponobj getnoaltweapon();
  }

  if(utility::issharedfuncdefined(#"mutant_injection", #"hash_f752c690ca79f0ea")) {
    self[[utility::getsharedfunc(#"mutant_injection", #"hash_f752c690ca79f0ea")]](var_74cd5ddd2ae148ba, streakinfo);
  }
}

function private canactivate() {
  if(function_620f88a1b583b28b()) {
    function_5316ad8325da7f35();
    return false;
  }

  if(self.var_ff2e0673e13ac2ee) {
    function_5316ad8325da7f35();
    return false;
  }

  if(!isalive(self) || self.inlaststand) {
    function_5316ad8325da7f35();
    return false;
  }

  if(isDefined(self.carrier) || utility::isusingremote() || !self isonground()) {
    function_5316ad8325da7f35();
    return false;
  }

  if(self.var_d1c4c78b9fb7d153) {
    function_5316ad8325da7f35();
    return false;
  }

  if(!isnullweapon(self getheldoffhand())) {
    function_5316ad8325da7f35();
    return false;
  }

  if(self isswitchingweapon()) {
    function_5316ad8325da7f35();
    return false;
  }

  bundle = level.streakglobals.streakbundles["zm_minj"];
  var_1ac1cdf8bd22438a = bundle.mutantinjectiondata.var_1ac1cdf8bd22438a ?? 5;
  hit_water = function_6b881f365c07434c(var_1ac1cdf8bd22438a);

  if(hit_water) {
    function_5316ad8325da7f35();
    return false;
  }

  if(self isdiving()) {
    function_5316ad8325da7f35();
    return false;
  }

  if(isweapon(self.var_601e02a7a3cf108f.lastweaponobj) && isnullweapon(self.var_601e02a7a3cf108f.lastweaponobj)) {
    function_5316ad8325da7f35();
    return false;
  }

  if(!isDefined(self.var_601e02a7a3cf108f.validstance)) {
    function_5316ad8325da7f35();
    return false;
  }

  if(!isDefined(self.var_601e02a7a3cf108f.streakinfo)) {
    function_5316ad8325da7f35();
    return false;
  }

  if(!isDefined(self.var_601e02a7a3cf108f.bundle.deployweaponname)) {
    function_5316ad8325da7f35();
    return false;
  }

  if(!isDefined(self.var_601e02a7a3cf108f.deployweaponobj)) {
    function_5316ad8325da7f35();
    return false;
  }

  if(utility::issharedfuncdefined(#"mutant_injection", #"canactivate")) {
    if(!self[[utility::getsharedfunc(#"mutant_injection", #"canactivate")]]()) {
      function_5316ad8325da7f35();
      return false;
    }
  }

  return true;
}

function private function_438f8d5aa32b39ec() {
  var_9b06650aa540abbc = function_eb473d6ac5f83a82().operator;
  operatorrefs = operator::getoperatorrefs();

  if(var_9b06650aa540abbc && !isDefined(operatorrefs[var_9b06650aa540abbc])) {
    operator::function_449035ab2454100(var_9b06650aa540abbc);
  }

  allows = [];
  allows["disallow_loot_but_auto_loot"] = 1;
  allows["damage"] = 0;
  allows["supers"] = 0;
  function_cfe6a5fed7778f67(allows, 0);

  if(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_d275b9f0df73d46f) {} else {
    deployresult = namespace_9d8e359c3b1041e5::streakdeploy_doweaponswitchdeploysharedfunc(self.var_601e02a7a3cf108f.streakinfo, self.var_601e02a7a3cf108f.deployweaponobj, 1);

    if(!deployresult) {
      function_cfe6a5fed7778f67(allows, 1);
      return false;
    }
  }

  if(namespace_9d8e359c3b1041e5::issuperinusesharedfunc()) {
    if(utility::issharedfuncdefined(#"supers", #"superusefinished")) {
      self thread[[utility::getsharedfunc(#"supers", #"superusefinished")]](0, 0, 1);
    }
  }

  thread function_81fc8ad4da036927();
  self.streakinfo = self.var_601e02a7a3cf108f.streakinfo;
  self.streakinfo.kills = 0;
  return true;
}

#using_animtree("script_model");

function private function_f247f77ac7ba541a(deployweaponobj) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  thread function_28574f8ad2fa1b99();
  animlength = getanimlength(%t10_mstr_mangler_1p_transformation) - 0.5;
  msg = utility::waittill_any_timeout(animlength, "mutant_injecton_instant_exit", "weapon_change", "cancel_all_killstreak_deployments");
  self notify(#"hash_f5c8864fef988d68");
  val::set("mutant_injection_no_weapon_raise", "weapon", 0);
  inventory_utility::_takeweapon(deployweaponobj);
  val::reset_all("mutant_injection_no_weapon_raise");

  if(isDefined(msg) && msg != "timeout") {
    return false;
  }

  return true;
}

function private function_28574f8ad2fa1b99() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_f5c8864fef988d68");

  while(true) {
    var_20484cf5170a926b = 0;

    if(player_utility::isswimmingunderwater()) {
      var_20484cf5170a926b = 1;
    }

    if(var_20484cf5170a926b) {
      self notify(#"cancel_all_killstreak_deployments");
      self notify(#"mutant_injecton_instant_exit");
      break;
    }

    waitframe();
  }
}

function private function_20a634c3d7f708bf(player, isactive) {
  playersquadindex = player.sessionsquadid;
  var_25f925f48ee1e217 = player.sessionuimemberindex;

  if(!squad_utility::issquadmode()) {
    var_25f925f48ee1e217 = 0;
    player function_47457b9ec007482e("ui_is_player_at_squad_index_mutant", var_25f925f48ee1e217, 1, isactive);
  } else if(var_25f925f48ee1e217 != -1) {
    foreach(squadplayer in level.players) {
      if(squadplayer.sessionsquadid == playersquadindex) {
        squadplayer function_47457b9ec007482e("ui_is_player_at_squad_index_mutant", var_25f925f48ee1e217, 1, isactive);
      }
    }
  }

  var_601e02a7a3cf108f = self.var_601e02a7a3cf108f;

  if(isDefined(var_601e02a7a3cf108f.var_20a634c3d7f708bf)) {
    self[[var_601e02a7a3cf108f.var_20a634c3d7f708bf]]({
      #isactive: isactive
    });
  }
}

#using_animtree("playerasm");

function private function_81fc8ad4da036927() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.var_e39ecdb6e8092826 = 1;
  function_261c3b5b33fbad35(self);
  self setclientomnvar("is_zm_minj", 1);
  function_20a634c3d7f708bf(self, 1);
  val::set("mutant_injection_hide_perks", "show_perks", 0);
  level thread function_414ddb49e4cd2b25();
  val::set("mutant_injection_disallow_grab", "allow_grab", 0);
  gas_grenade::gas_updateplayereffects();
  gas_grenade::gas_clear();

  if(self.health < self.maxhealth) {
    playerhealth::forcehealthregen(self);
  }

  weapon_utility::saveweaponstates();

  if(isDefined(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_5376762b3f28b8f6)) {
    function_cfe6a5fed7778f67(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_5376762b3f28b8f6, 0);
  }

  function_67fb1a947bc1fccb();
  utility::function_32b24db3127bff40("zm_minj_transform_in", "vfx_on");

  if(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_d275b9f0df73d46f) {
    var_10b4c828ad0c4b77 = 0;
  } else {
    var_10b4c828ad0c4b77 = !function_f247f77ac7ba541a(self.var_601e02a7a3cf108f.deployweaponobj);
  }

  if(self.var_d0cbfedfe2b9906b) {
    var_10b4c828ad0c4b77 = 0;
  }

  if(!var_10b4c828ad0c4b77) {
    while(true) {
      hitwater = function_6b881f365c07434c();

      if(self isonground() && !hitwater) {
        break;
      }

      if(hitwater) {
        function_5316ad8325da7f35();
        var_10b4c828ad0c4b77 = 1;
        break;
      }

      waitframe();
    }

    if(!var_10b4c828ad0c4b77) {
      validstance = function_7554b9424397983(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba);

      if(!isDefined(validstance)) {
        function_5316ad8325da7f35();
        var_10b4c828ad0c4b77 = 1;
      }
    }
  }

  if(var_10b4c828ad0c4b77) {
    if(isDefined(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_5376762b3f28b8f6)) {
      function_cfe6a5fed7778f67(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_5376762b3f28b8f6, 1);
    }

    val::reset_all("mutant_injection_disallow_grab");
    function_251f818850fdb794(self);
    self setclientomnvar("is_zm_minj", 0);
    function_20a634c3d7f708bf(self, 0);
    val::reset_all("mutant_injection_hide_perks");
    self.var_e39ecdb6e8092826 = undefined;

    if(!self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_61a38003d8dc8d04) {
      var_7039ccb93e83d1e7 = function_3033707e7b408423();
      namespace_9d8e359c3b1041e5::awardkillstreaksharedfunc(var_7039ccb93e83d1e7, "other", undefined, undefined, undefined, 1);
    }

    if(isDefined(self.var_601e02a7a3cf108f.lastweaponobj)) {
      inventory_utility::_switchtoweaponimmediate(self.var_601e02a7a3cf108f.lastweaponobj);
    }

    function_55199c384a3f84f3();
    utility::function_32b24db3127bff40("zm_minj_transform_in", "off");
    self notify(#"mutant_injection_transform_interrupt");
    return;
  }

  callback::callback(#"hash_5b8b82c2527d7aa2", {
    #streak_name: function_3033707e7b408423()
  });
  function_e214e57b2601c478();
  self freezecontrols(1);
  var_4e696c1264ef4e4a = self getcamerathirdperson();

  if(!var_4e696c1264ef4e4a) {
    self setcamerathirdperson(1);
  }

  mtx_weapon::function_4bafd0f14b064f2a();

  if(self getweaponslistprimaries().size > 1) {
    weaplist = self getweaponslistprimaries();

    foreach(weap in weaplist) {
      item_weapon::function_e570f94856126417(weap);
      item_weapon::function_9e7275fa51ace996(weap, "mutantinjection_starttransformation");
    }

    foreach(weap in weaplist) {
      inventory_utility::_takeweapon(weap);
    }
  }

  var_d7deeefa1afb547b = weapon::buildweapon(self.var_601e02a7a3cf108f.weapon, undefined, undefined, undefined, self.var_601e02a7a3cf108f.weaponvariantid);
  inventory_utility::_giveweapon(var_d7deeefa1afb547b, self.var_601e02a7a3cf108f.weaponvariantid);
  inventory_utility::_switchtoweaponimmediate(var_d7deeefa1afb547b);
  weapon::fixupplayerweapons(self, self.var_601e02a7a3cf108f.weapon);
  self.var_601e02a7a3cf108f.weaponobj = var_d7deeefa1afb547b;
  equipmentinfo = function_a12fa9194f151302();

  if(equipmentinfo.primaryequipment) {
    equipment_mp::giveequipment(equipmentinfo.primaryequipment, "primary");
    equipment_mp::setequipmentammo(equipmentinfo.primaryequipment, equipmentinfo.var_c547153026652d56);
  }

  if(equipmentinfo.secondaryequipment) {
    equipment_mp::giveequipment(equipmentinfo.secondaryequipment, "secondary");
    equipment_mp::setequipmentammo(equipmentinfo.secondaryequipment, equipmentinfo.var_6a168be0e4faa066);
  }

  foreach(perk, unused in self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.perks) {
    perk::giveperk(perk);
  }

  function_cfe6a5fed7778f67(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.allows, 0);
  thread function_2323a0783b6b083();
  operatorinfo = function_eb473d6ac5f83a82();
  function_fc3bb3b83b7479b6(operatorinfo.operator, operatorinfo.skin, operatorinfo.suit, operatorinfo.var_69224c24ef535a12);
  players = getplayersinradius(self.origin, 200);
  utility::player_prestream_assets("mutant_injection", "entity", players, 200, 5);
  killstreak_utility::function_bea4bda17e40ffb0(self);

  if(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.infiniteammo) {
    thread weapon::infiniteammothread(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.infiniteammoupdaterate, [self.var_601e02a7a3cf108f.weapon]);
  }

  if(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_60e112d2e106b00a) {
    self function_60e112d2e106b00a();
  }

  var_1a51232331718d97 = self.var_601e02a7a3cf108f.validstance != self getstance();

  if(var_1a51232331718d97) {
    self setstance(self.var_601e02a7a3cf108f.validstance);
  }

  if(utility::issharedfuncdefined(#"mutant_injection", #"hash_17c91ce4dce6bbaa")) {
    [[utility::getsharedfunc(#"mutant_injection", #"hash_17c91ce4dce6bbaa")]]();
  }

  val::set("mutant_injection_transformation", "fire", 0);
  self.var_f5656ffa22c34a22 = &function_f5656ffa22c34a22;

  while(!function_3b53a4500e5d3c9(%t10_mstr_mangler_wm_trans_02, self)) {
    waitframe();
  }

  utility::function_32b24db3127bff40("zm_minj_transform_in", "off");

  if(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_bf95338539967227) {
    utility::function_32b24db3127bff40("zm_minj_transform_in", "vfx_quick_on");
  } else {
    utility::function_32b24db3127bff40("zm_minj_transform_in", "vfx_on");
  }

  bundle = level.streakglobals.streakbundles[function_3033707e7b408423()];

  if(!bundle.mutantinjectiondata.ismeleeonly) {
    utility::function_32b24db3127bff40("zm_minj_ambient_vfx", "vfx_on");
  }

  if(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_bf95338539967227) {
    waitframe();
  } else {
    self playanimscriptsceneevent("scripted_scene", "t10_mstr_mangler_wm_trans_02", 0);
    var_9f6622d996f47152 = getanimlength(%t10_mstr_mangler_wm_trans_02);
    msg = utility::waittill_any_timeout(var_9f6622d996f47152, "mutant_injecton_instant_exit");
  }

  var_f39828da0b37cec9 = 0;

  if(msg == "mutant_injecton_instant_exit") {
    var_f39828da0b37cec9 = 1;
  }

  self freezecontrols(0);
  val::reset_all("mutant_injection_transformation");

  if(var_f39828da0b37cec9) {
    self notify(#"mutant_injection_transform_interrupt", "mutant_injecton_instant_exit");
    callback::callback(#"hash_347b41546632b85a", {});
  } else {
    function_419ec7c2a362abc0();
  }

  self setclientomnvar("is_zm_minj", 0);
  self.var_946d3fe38a85ecfb = 1;
}

function function_a12fa9194f151302() {
  primaryequipment = equipment_mp::function_fdc4a655fbde0dec(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_58bcf9d6158779a5);
  secondaryequipment = equipment_mp::function_fdc4a655fbde0dec(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_7fad5fc3b9a96735);
  return {
    #var_6a168be0e4faa066: self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_c547153026652d56, #secondaryequipment: secondaryequipment, #var_c547153026652d56: self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_c547153026652d56, #primaryequipment: primaryequipment
  };
}

function function_34faa7c5b07e9eb2(ismeleeonly) {
  var_33df56def59e10f2 = ismeleeonly ? utility::function_d0cb6b33aff40a94(#"mutant_injection_nocannon") : utility::function_d0cb6b33aff40a94(#"mutant_injection_cannon");
  return {
    #primaryweapon: self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_713f9d5e379bc549 ?? var_33df56def59e10f2
  };
}

function function_eb473d6ac5f83a82() {
  return {
    #suit: level.var_75c7b100ae39fcf1 ?? self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.suit ?? self.var_601e02a7a3cf108f.var_c26e357af0d8c2af ?? "t10_mstr_mangler_suit_mp", #skin: self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.operatorskin ?? self.var_601e02a7a3cf108f.var_caa1317bb3a230a7 ?? % "t10_mstr_mangler_skin", #operator: self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.operator ?? self.var_601e02a7a3cf108f.var_7af881f6b70d3122 ?? % "t10_mstr_mangler_skin", #var_69224c24ef535a12: self.var_601e02a7a3cf108f.var_69224c24ef535a12 ?? 0
  };
}

function private function_8c25aa430f650eb5(params) {
  if(params.isactive) {
    self.game_extrainfo |= 67108864;
    return;
  }

  self.game_extrainfo &= ~int(67108864);
}

function private function_419ec7c2a362abc0() {
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hud"][#"teamplayercardsplash"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("used_" + "zm_minj", self);
  }

  if(utility::issharedfuncdefined(#"mutant_injection", #"hash_5047adbf014f5cdb")) {
    self[[utility::getsharedfunc(#"mutant_injection", #"hash_5047adbf014f5cdb")]]();
  }

  thread function_153748775f30c5a5();
  thread function_b65d74d942428161();
  thread function_11e58cee78c4514d();
  thread function_5a74d9bfe1b88fe3();
  thread function_8046a37b225cdb6b();
  thread function_61b9548d6f1916f9();
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"mutant_injection"][#"hash_2f590838fdf8226f"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self thread[[var_32dbca3143d9c4a5]]();
  }

  if(utility::issharedfuncdefined(#"mutant_injection", #"hash_bf45c4f329b9467")) {
    self thread[[utility::getsharedfunc(#"mutant_injection", #"hash_bf45c4f329b9467")]]();
  }

  thread function_598605774ad9dfaf();
  function_615cd3caafe825e7();
  thread function_f9b44ab40cbf5ef9();
  self notify(#"mutantinjection_start");
}

function function_2b562b60a3d69e6f(var_9c59d77c78951729 = 0, var_5db1c89714d236fd = 0) {
  assert(self.var_e39ecdb6e8092826);
  assert(isDefined(self.var_601e02a7a3cf108f));
  level endon(#"game_ended");
  self endon(#"disconnect");
  self.var_e39ecdb6e8092826 = 0;
  self notify(#"mutantinjection_end");
  self setclientomnvar("is_zm_minj", 1);
  killstreak_utility::function_d546aaa588f088c3(function_3033707e7b408423(), "off");

  if(utility::issharedfuncdefined(#"mutant_injection", #"hash_e6ac4e1cf74f15eb")) {
    self[[utility::getsharedfunc(#"mutant_injection", #"hash_e6ac4e1cf74f15eb")]](var_9c59d77c78951729, var_5db1c89714d236fd);
  }

  function_7db02a9d1d7fb324();
  self setclientomnvar("is_zm_minj_sprint", 0);
  utility::function_32b24db3127bff40("sprint_vfx", "off");
  self setclientomnvar("ui_zm_mutant_injection_underwater", 0);
  val::reset_all("mutant_injection_in_water");
  val::set("mutant_injection_transformation", "fire", 0);
  var_601e02a7a3cf108f = self.var_601e02a7a3cf108f;
  var_74cd5ddd2ae148ba = var_601e02a7a3cf108f.var_74cd5ddd2ae148ba;

  if(var_74cd5ddd2ae148ba.infiniteammo) {
    weapon::stopinfiniteammothread();
  }

  val::set("transformation_ignore_me", "ignoreme", 1);
  utility::function_32b24db3127bff40("zm_minj_ambient_vfx", "off");

  if(self.var_bded870341f32d15 || self.var_d6a4e00f6028b307) {
    if(!self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_61a38003d8dc8d04) {
      if(!isDefined(self.var_c6059f9f285eb6f0) || gettime() - self.var_c6059f9f285eb6f0 < 10000) {
        namespace_9d8e359c3b1041e5::awardkillstreaksharedfunc("zm_minj", "other", undefined, undefined, undefined, 1);
      }
    }
  }

  if(!self.var_d6a4e00f6028b307 && !var_5db1c89714d236fd) {
    if(self.var_e8a960b35e9155d5) {
      utility::function_32b24db3127bff40("deep_water_transform_cam", "vfx_on");
      wait 0.1;
      self.var_e8a960b35e9155d5 = undefined;
    } else {
      utility::function_32b24db3127bff40("zm_minj_transform_out", "vfx_on");
      self freezecontrols(1);
      self playanimscriptsceneevent("scripted_scene", "t10_mstr_mangler_3p_transformation_out", 0);
      var_9f6622d996f47152 = getanimlength(%t10_mstr_mangler_3p_transformation_out);
      msg = utility::waittill_any_timeout(var_9f6622d996f47152, "mutant_injecton_instant_exit");
      self freezecontrols(0);
    }
  } else if(self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.var_573b7ef5186ac8c6) {
    utility::function_32b24db3127bff40("zm_minj_transform_out", "off");
    waitframe();
    utility::function_32b24db3127bff40("zm_minj_transform_out", "vfx_quick_on");
    waitframe();
  }

  thread function_e386548b0ab21fb9(3, "transformation_ignore_me");
  val::reset_all("mutant_injection_transformation");
  val::reset_all("mutant_injection_transform_ignore_collision");
  killstreak_utility::function_c463ddccb4054cc2(self);

  if(isalive(self) && !self.inlaststand) {
    weaponinfo = function_34faa7c5b07e9eb2();

    if(isDefined(weaponinfo.primaryweapon)) {
      inventory_utility::_takeweapon(weaponinfo.primaryweapon);
    }

    equipmentinfo = function_a12fa9194f151302();

    if(isDefined(equipmentinfo.primaryequipment)) {
      equipment_mp::takeequipment("primary");
    }

    if(isDefined(equipmentinfo.secondaryequipment)) {
      equipment_mp::takeequipment("secondary");
    }

    if(isDefined(var_601e02a7a3cf108f.var_1dada9372a229a6b)) {
      foreach(var_e6eaf06d3a46fe9a in var_601e02a7a3cf108f.var_1dada9372a229a6b) {
        var_5cf54f29417bb032 = 0;

        if(var_601e02a7a3cf108f.lastweaponobj == var_e6eaf06d3a46fe9a.weaponobj) {
          var_5cf54f29417bb032 = 1;
        }

        inventory_utility::_giveweapon(var_e6eaf06d3a46fe9a.weaponobj, undefined, undefined, 1, var_e6eaf06d3a46fe9a.var_31b84291bf81176d);
        self setweaponammoclip(var_e6eaf06d3a46fe9a.weaponobj, var_e6eaf06d3a46fe9a.clipammo);
        self setweaponammostock(var_e6eaf06d3a46fe9a.weaponobj, var_e6eaf06d3a46fe9a.stockammo);
        item_weapon::function_d6a514964e1e7f2c(var_e6eaf06d3a46fe9a.weaponobj);
        altweapon = var_e6eaf06d3a46fe9a.weaponobj getaltweapon();

        if(!isnullweapon(altweapon)) {
          self setweaponammoclip(altweapon, var_e6eaf06d3a46fe9a.altclipammo);
          self setweaponammostock(altweapon, var_e6eaf06d3a46fe9a.altstockammo);
        }

        if(var_e6eaf06d3a46fe9a.ismeleeoverrideweapon) {
          self assignweaponmeleeslot(var_e6eaf06d3a46fe9a.weaponobj);
        }

        if(var_5cf54f29417bb032) {
          lastweaponobj = weapon_utility::restoreweaponstates(var_e6eaf06d3a46fe9a.weaponobj);
          inventory_utility::_switchtoweaponimmediate(lastweaponobj);
        }

        weapon::fixupplayerweapons(self, var_e6eaf06d3a46fe9a.weaponobj);
      }
    }

    if(self.var_61e46de61996b0b) {
      self.var_61e46de61996b0b = undefined;

      if(utility::issharedfuncdefined(#"mutant_injection", #"give_ammo")) {
        self[[utility::getsharedfunc(#"mutant_injection", #"give_ammo")]]();
      }
    }

    foreach(perk, unused in var_74cd5ddd2ae148ba.perks) {
      perk::removeperk(perk);
    }
  }

  if(!var_601e02a7a3cf108f.var_5828aa3111d7fa78) {
    self setcamerathirdperson(0);
  }

  if(isDefined(var_74cd5ddd2ae148ba.var_5376762b3f28b8f6)) {
    function_cfe6a5fed7778f67(var_74cd5ddd2ae148ba.var_5376762b3f28b8f6, 1);
  }

  function_cfe6a5fed7778f67(var_74cd5ddd2ae148ba.allows, 1);

  if(var_74cd5ddd2ae148ba.var_60e112d2e106b00a) {
    self function_7d73d6786e51ae1f();
  }

  function_fc3bb3b83b7479b6(var_601e02a7a3cf108f.var_a9c6c85962429e1c, var_601e02a7a3cf108f.var_716d2096928c8cab, var_601e02a7a3cf108f.var_ed533e1eca97ee);
  self.var_f5656ffa22c34a22 = undefined;
  function_20a634c3d7f708bf(self, 0);

  if(!self.var_d6a4e00f6028b307 && !var_5db1c89714d236fd) {
    utility::function_32b24db3127bff40("zm_minj_transform_end", "vfx_on");
  }

  function_a684aad5b33bef00();
  function_55199c384a3f84f3();
  mtx_weapon::function_7b8972f2b1aa0a67();
  function_e479e3b1052bdd4a();
  self setclientomnvar("is_zm_minj", 0);
  val::reset_all("mutant_injection_hide_perks");
  self.var_946d3fe38a85ecfb = undefined;
  function_251f818850fdb794(self);
  callback::callback(#"hash_d558db2dac47d5f7", {
    #var_9c59d77c78951729: var_9c59d77c78951729
  });
  val::reset_all("mutant_injection_disallow_grab");

  if(isDefined(level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"])) {
    streakinfo = self.streakinfo;
    self.streakinfo = undefined;
    self[[level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"]]](streakinfo);
  }

  self.var_601e02a7a3cf108f = undefined;
  self notify(#"hash_f4bda8800ef18eb8");
}

function private function_20f3890e6cfc0e4() {
  if(utility::issharedfuncdefined(#"mutant_injection", #"hash_4835b3d8a19d1fd5")) {
    config = [[utility::getsharedfunc(#"mutant_injection", #"hash_4835b3d8a19d1fd5")]]();
  }

  if(!isDefined(config)) {
    config = {};
  }

  config.infiniteammo = 1;
  config.var_60e112d2e106b00a = 1;
  config.infiniteammoupdaterate = 0.5;

  if(!isDefined(config.var_5376762b3f28b8f6)) {
    config.var_5376762b3f28b8f6 = [];
  }

  if(!isDefined(config.var_5376762b3f28b8f6["damage"])) {
    config.var_5376762b3f28b8f6["damage"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["killstreaks"])) {
    config.var_5376762b3f28b8f6["killstreaks"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["crouch"])) {
    config.var_5376762b3f28b8f6["crouch"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["prone"])) {
    config.var_5376762b3f28b8f6["prone"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["swimming_underwater"])) {
    config.var_5376762b3f28b8f6["swimming_underwater"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["equipment_primary"])) {
    config.var_5376762b3f28b8f6["equipment_primary"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["equipment_secondary"])) {
    config.var_5376762b3f28b8f6["equipment_secondary"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["supers"])) {
    config.var_5376762b3f28b8f6["supers"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["weapon_pickup"])) {
    config.var_5376762b3f28b8f6["weapon_pickup"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["offhand_weapons"])) {
    config.var_5376762b3f28b8f6["offhand_weapons"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["offhand_throwback"])) {
    config.var_5376762b3f28b8f6["offhand_throwback"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["weapon_switch"])) {
    config.var_5376762b3f28b8f6["weapon_switch"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["mantle"])) {
    config.var_5376762b3f28b8f6["mantle"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["ascender_use"])) {
    config.var_5376762b3f28b8f6["ascender_use"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["crate_use"])) {
    config.var_5376762b3f28b8f6["crate_use"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["interactions"])) {
    config.var_5376762b3f28b8f6["interactions"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["dtp"])) {
    config.var_5376762b3f28b8f6["dtp"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["ladder"])) {
    config.var_5376762b3f28b8f6["ladder"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["vehicle_use"])) {
    config.var_5376762b3f28b8f6["vehicle_use"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["disallow_loot_but_auto_loot"])) {
    config.var_5376762b3f28b8f6["disallow_loot_but_auto_loot"] = 1;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["allow_toggle_third_person"])) {
    config.var_5376762b3f28b8f6["allow_toggle_third_person"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["allow_scripted_bgb_use"])) {
    config.var_5376762b3f28b8f6["allow_scripted_bgb_use"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["allow_revive_teammate"])) {
    config.var_5376762b3f28b8f6["allow_revive_teammate"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["armor"])) {
    config.var_5376762b3f28b8f6["armor"] = 0;
  }

  if(!isDefined(config.var_5376762b3f28b8f6["allow_emote"])) {
    config.var_5376762b3f28b8f6["allow_emote"] = 0;
  }

  if(parachute::isparachutegametype()) {
    if(!isDefined(config.var_5376762b3f28b8f6["base_jumping"])) {
      config.var_5376762b3f28b8f6["base_jumping"] = 0;
    }
  }

  if(!isDefined(config.allows)) {
    config.allows = [];
  }

  if(!isDefined(config.allows["flashed"])) {
    config.allows["flashed"] = 0;
  }

  if(!isDefined(config.allows["stunned"])) {
    config.allows["stunned"] = 0;
  }

  if(!isDefined(config.allows["shellshock"])) {
    config.allows["shellshock"] = 0;
  }

  if(!isDefined(config.allows["slide"])) {
    config.allows["slide"] = 0;
  }

  if(!isDefined(config.allows["execution_attack"])) {
    config.allows["execution_attack"] = 1;
  }

  if(!isDefined(config.allows["execution_victim"])) {
    config.allows["execution_victim"] = 0;
  }

  if(!isDefined(config.allows["stance_change"])) {
    config.allows["stance_change"] = 0;
  }

  if(!isDefined(config.perks)) {
    config.perks = [];
  }

  if(!isDefined(config.perks["specialty_sharp_focus"])) {
    config.perks["specialty_sharp_focus"] = 1;
  }

  return config;
}

function private function_3033707e7b408423() {
  if(self.var_9d3e2d06ce7e8383) {
    return self.var_9d3e2d06ce7e8383;
  }

  if(self.var_601e02a7a3cf108f.streakinfo.streakname) {
    return self.var_601e02a7a3cf108f.streakinfo.streakname;
  }

  return "zm_minj";
}

function private function_a6884e9623901d81(stanceoverride) {
  curstance = self getstance();

  if(isDefined(stanceoverride)) {
    curstance = stanceoverride;
  }

  switch (curstance) {
    case #"hash_3fed0cbd303639eb":
      top = self.origin + (0, 0, 48);
      break;
    case #"hash_d91940431ed7c605":
      top = self.origin + (0, 0, 20);
      break;
    default:
      top = self.origin + (0, 0, 70);
      break;
  }

  return top;
}

function private function_7554b9424397983(var_74cd5ddd2ae148ba) {
  validstance = undefined;
  curstance = self getstance();

  if(curstance != "stand") {
    var_657e7ffe33b8d4f1 = !isDefined(var_74cd5ddd2ae148ba.var_5376762b3f28b8f6["crouch"]) || var_74cd5ddd2ae148ba.var_5376762b3f28b8f6["crouch"];
    var_b64b12f21408f6b3 = !isDefined(var_74cd5ddd2ae148ba.var_5376762b3f28b8f6["prone"]) || var_74cd5ddd2ae148ba.var_5376762b3f28b8f6["prone"];

    if(!var_657e7ffe33b8d4f1 && !var_b64b12f21408f6b3) {
      canstand = function_3acd94f25a167f42("stand", var_74cd5ddd2ae148ba.var_48388e1c9593fba0);
      validstance = canstand ? "stand" : validstance;
    } else if(curstance == "crouch") {
      if(!var_657e7ffe33b8d4f1) {
        canstand = function_3acd94f25a167f42("stand", var_74cd5ddd2ae148ba.var_48388e1c9593fba0);
        validstance = canstand ? "stand" : validstance;
      } else {
        validstance = "crouch";
      }
    } else if(curstance == "prone") {
      if(!var_b64b12f21408f6b3) {
        if(var_657e7ffe33b8d4f1) {
          cancrouch = function_3acd94f25a167f42("crouch", var_74cd5ddd2ae148ba.var_48388e1c9593fba0);
          validstance = cancrouch ? "crouch" : validstance;
        } else {
          canstand = function_3acd94f25a167f42("stand", var_74cd5ddd2ae148ba.var_48388e1c9593fba0);
          validstance = canstand ? "stand" : validstance;
        }
      } else {
        validstance = "prone";
      }
    }
  } else {
    validstance = curstance;
  }

  return validstance;
}

function private function_3acd94f25a167f42(stance, radius = 15) {
  contentoverride = trace::create_contents(0, 1, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1);
  start_pos = self.origin + (0, 0, 10 + radius);
  top = function_a6884e9623901d81(stance);
  end_pos = top - (0, 0, radius);
  trace = trace::sphere_trace(start_pos, end_pos, radius, [self], contentoverride, 1);

  if(trace["fraction"] < 1 && !isDefined(trace["entity"])) {
    return false;
  }

  return true;
}

function private function_cfe6a5fed7778f67(allows, allowed) {
  if(!allowed) {
    foreach(allow_name, used in allows) {
      allow_name = tolower(allow_name);
      val::set("mutantinjection", allow_name, used);
    }

    if(!level.disablemount) {
      val::set("mutantinjection_mount", "mount_top", 0);
      val::set("mutantinjection_mount", "mount_side", 0);
    }

    return;
  }

  val::reset_all("mutantinjection");

  if(!level.disablemount) {
    val::reset_all("mutantinjection_mount");
  }
}

function private function_fc3bb3b83b7479b6(operator, skin, suitoverride, var_69224c24ef535a12) {
  self function_16332a7775f10aa9();
  self.operatorcustomization.skinref = skin;
  body = operator::function_4e6b11f7340acc24(skin);
  self.operatorcustomization.suit = suitoverride ?? utility::function_f825237e0eda5adf();
  gender = operator::getoperatorgender(operator);
  clothtype = operator::function_b1788ccf1b3c0ae9(skin);
  geartype = operator::function_d633420b529828e8(skin);
  self setoperatorcustomization(operator, skin);
  bodymodelname = var_69224c24ef535a12 ? body : self getcustomizationbody();
  headmodelname = self getcustomizationhead();
  bodymodelname = teams::function_7c810013ad96976(bodymodelname, headmodelname);
  player::_setsuit(self.operatorcustomization.suit);

  if(isDefined(self.headmodel)) {
    self detach(self.headmodel);
  }

  self setModel(bodymodelname);

  if(isDefined(headmodelname)) {
    self attach(headmodelname, "", 1);
    self.headmodel = headmodelname;
  }

  self notify(#"hash_2850830e14552c44");

  if(gender == "1") {
    self setclientgender("female");
    self.operatorcustomization.gender = "female";
  } else {
    self setclientgender("");
    self.operatorcustomization.gender = "male";
  }

  if(!isDefined(clothtype) || clothtype == "") {
    clothtype = "vestlight";
  }

  if(isDefined(self.operatorcustomization.clothtype) && self.operatorcustomization.clothtype != clothtype) {
    self.operatorcustomization.clothtype = clothtype;
    self setclothtype(getxhash(clothtype));
  }

  if(!isDefined(geartype) || geartype == "") {
    geartype = "millghtgr";
  }

  if(isDefined(self.operatorcustomization.geartype) && self.operatorcustomization.geartype != geartype) {
    self.operatorcustomization.geartype = geartype;
    self setgeartype(getxhash(geartype));
  }

  self.operatorcustomization.reactiveoperator = operator::getreactiveoperator(skin);

  if(isDefined(self.operatorcustomization.reactiveoperator) && self.operatorcustomization.reactiveoperator != "") {
    self function_184d7ec010cfaa92(self.operatorcustomization.reactiveoperator);
  }
}

function private function_f5656ffa22c34a22(target_pos) {
  var_c8e9af62eae1a1f = 25;
  var_b220851191ba26fe = 25;
  var_e7b301a2dbadd20f = 10;
  angles = self getplayerangles();
  forward = anglesToForward(angles);
  right = anglestoright(angles);
  start = self getEye() + forward * var_c8e9af62eae1a1f + right * var_b220851191ba26fe + (0, 0, var_e7b301a2dbadd20f);
  var_ee6433c31961982d = vectorNormalize(target_pos - start);

  if(vectordot(forward, var_ee6433c31961982d) < 0.7071) {
    var_ee6433c31961982d = forward;
  }

  return [start, var_ee6433c31961982d];
}

function private function_b65d74d942428161() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");

  while(true) {
    self waittill(#"melee_swipe_start");

    if(!isDefined(self)) {
      return;
    }

    var_eaecc811e8e427d9 = clampint(self function_29ce8f3d1f41fe0f(), 0, 2);

    if(var_eaecc811e8e427d9 != 1) {
      utility::function_32b24db3127bff40("meleeSwipeVfx", "melee_swipe");
    }

    velocity = self getvelocity();
    speed = length(velocity);

    if(speed < 1) {
      var_2954fd3cae940eb8 = [%t10_mstr_mangler_stand_base_idle_melee_01, %t10_mstr_mangler_stand_base_idle_melee_02, %t10_mstr_mangler_stand_base_idle_melee_03];
    }

    if(speed <= 40) {
      var_2954fd3cae940eb8 = [%t10_mstr_mangler_walk_08_melee_01, %t10_mstr_mangler_walk_08_melee_02, %t10_mstr_mangler_walk_08_melee_03];
    } else {
      var_2954fd3cae940eb8 = [%t10_mstr_mangler_run_8_melee_01, %t10_mstr_mangler_run_8_melee_02, %t10_mstr_mangler_run_8_melee_03];
    }

    var_bd06ab6c661e205 = var_2954fd3cae940eb8[var_eaecc811e8e427d9];
    var_58aa1ada640c5fd0 = 0.05;
    wait var_58aa1ada640c5fd0;

    if(!isDefined(self)) {
      return;
    }

    var_a2dbbfba48a0b6c7 = getanimlength(var_bd06ab6c661e205) * 0.7;
    var_86adb39de24293c4 = gettime() + var_a2dbbfba48a0b6c7 * 1000;
    var_91fb80672a95f52e = [];

    while(gettime() < var_86adb39de24293c4) {
      if(self isinexecutionattack()) {
        break;
      }

      view_pos = self getEye();
      v_forward = anglesToForward(self.angles);
      start_pos = self.origin + v_forward * -10;
      var_4c6bd9e09dac787c = view_pos[2] - self.origin[2];
      var_ce15d835a4e62710 = 164;
      var_fdf0beaff9bb72b9 = sqrt(var_4c6bd9e09dac787c * var_4c6bd9e09dac787c + var_ce15d835a4e62710 * var_ce15d835a4e62710);
      potential_targets = function_f52477aade327e95(var_fdf0beaff9bb72b9);
      var_f6b638171a47759a = 1;

      foreach(target in potential_targets) {
        if(!isalive(target)) {
          continue;
        }

        if(!function_9bb8128943589471(target, view_pos, v_forward, start_pos, var_4c6bd9e09dac787c)) {
          continue;
        }

        var_91fb80672a95f52e = function_5713d46873b29625(var_91fb80672a95f52e);

        if(arraycontains(var_91fb80672a95f52e, target)) {
          continue;
        }

        var_91fb80672a95f52e[var_91fb80672a95f52e.size] = target;
        var_82327358fb237f91 = randomfloatrange(-3, 3);
        var_82327258fb237d5e = randomfloatrange(-3, 3);
        var_82327158fb237b2b = randomfloatrange(5, 10);
        var_70f94cee22fb8c5c = vectorNormalize(target.origin - self.origin + (var_82327358fb237f91, var_82327258fb237d5e, var_82327158fb237b2b));
        var_7e5e2d81d7413212 = function_dcaa70b975819942(target, var_70f94cee22fb8c5c, 1);

        if(var_7e5e2d81d7413212 && isDefined(self.var_aa30b3c1291ad18)) {
          self.var_aa30b3c1291ad18.melee_kills++;
        }

        if(var_f6b638171a47759a && var_7e5e2d81d7413212) {
          if(var_eaecc811e8e427d9 != 1) {
            utility::function_32b24db3127bff40("meleeVfx", "melee_kill");
            var_f6b638171a47759a = 0;
          }
        }
      }

      function_31e4db59f180f478();
      waitframe();

      if(!isDefined(self)) {
        return;
      }
    }
  }
}

function private function_9bb8128943589471(target, view_pos, v_forward, start_pos, var_2352700350b063c1) {
  if(!function_a3f71ecb6eb404cc(target)) {
    return false;
  }

  target_pos = target getcentroid();

  if(view_pos[2] - target_pos[2] > var_2352700350b063c1) {
    if(getdvarint(@ "hash_76a471980b295cbc", 0) == 1) {
      line(view_pos, target_pos, (255, 0, 0), 1, 1, 200);
    }

    return false;
  }

  [var_7db6145784bfd3fd] = target getboundshalfsize();
  var_8aa8390ec29af6ac = 64 + var_7db6145784bfd3fd;
  dist_sq = distance2dsquared(view_pos, target_pos);

  if(dist_sq > var_8aa8390ec29af6ac * var_8aa8390ec29af6ac) {
    if(getdvarint(@ "hash_76a471980b295cbc", 0) == 1) {
      line(view_pos, target_pos, (255, 0, 0), 1, 1, 200);
    }

    return false;
  }

  return true;
}

function private function_dcaa70b975819942(var_5ddea964f429e3cf, var_da20088ae67ad678, dismember, var_d08f7f9485419066 = 3, mod) {
  if(utility::issharedfuncdefined(#"mutant_injection", #"hash_9b359784e8530f5")) {
    self[[utility::getsharedfunc(#"mutant_injection", #"hash_9b359784e8530f5")]](var_5ddea964f429e3cf, var_da20088ae67ad678, dismember, var_d08f7f9485419066);
  }

  if(var_5ddea964f429e3cf.aicategory == "normal") {
    if(var_d08f7f9485419066 >= 1) {
      var_5ddea964f429e3cf val::set("mutant_injection_insta_kill", "kill_on_damage", 1);
    }
  }

  n_damage = function_c059fcb8b93ffa03(var_5ddea964f429e3cf, var_d08f7f9485419066);
  weaponobj = self getcurrentweapon();

  if(!weaponobj) {
    weaponobj = self.var_601e02a7a3cf108f.weaponobj;

    if(!weaponobj) {
      weapon_name = self.var_601e02a7a3cf108f.weapon ?? utility::function_d0cb6b33aff40a94(#"mutant_injection_cannon");
      weaponobj = makeweapon(weapon_name);
    }
  }

  if(!isDefined(mod)) {
    mod = "MOD_MELEE";
  }

  var_5ddea964f429e3cf.var_716ff5487345d91 = 1;
  idflags = 65536;
  idflags |= 536870912;
  idflags |= 1073741824;
  var_5ddea964f429e3cf dodamage(n_damage, var_5ddea964f429e3cf.origin + (0, 0, 30), self, self, mod, weaponobj, "torso_upper", undefined, idflags);
  var_5ddea964f429e3cf.var_716ff5487345d91 = 0;
  var_7e5e2d81d7413212 = var_5ddea964f429e3cf.health == 0;
  return var_7e5e2d81d7413212;
}

function function_c059fcb8b93ffa03(target, damagescale) {
  n_damage = 0;

  if(utility::issharedfuncdefined(#"mutant_injection", #"hash_d2f6004b101d75ea")) {
    n_damage = self[[utility::getsharedfunc(#"mutant_injection", #"hash_d2f6004b101d75ea")]](target, damagescale);
  }

  return n_damage;
}

function private function_31e4db59f180f478() {
  forward = anglesToForward(self.angles);
  contents = trace::create_contents(0, 1, 1, 1, 1, 1, 1);
  radius = 30;
  height = 80;
  capsule_height = height - 17;
  startpos = self.origin + (0, 0, 17);
  delta = forward * 25;
  endpos = startpos + delta;
  trace = trace::capsule_trace(startpos, endpos, radius, capsule_height, undefined, [self], contents, 1);

  if(trace["fraction"] < 1) {
    if(isDefined(trace["entity"])) {
      hitent = trace["entity"];

      if(isDefined(level.var_74ce31936c52d68f)) {
        foreach(struct in level.var_74ce31936c52d68f) {
          if(struct.clip == hitent || struct.mdl == hitent) {
            if(isDefined(struct.mdl) && !struct.damaged) {
              struct.damaged = 1;
              hitent.var_ee0ca1e0846829f = 1;
              hitpos = trace["position"] ?? startpos;
              struct.mdl dodamage(1000, hitpos, self, self, "MOD_IMPACT");
              level.var_74ce31936c52d68f = arrayremove(level.var_74ce31936c52d68f, struct);
              level thread function_5b7d0a03eb846e2c(self);
            }

            break;
          }
        }
      }
    }
  }
}

function function_f52477aade327e95(radius) {
  potentialtargets = [];

  if(utility::issharedfuncdefined(#"mutant_injection", #"hash_5eae82035c6d6076")) {
    potentialtargets = self[[utility::getsharedfunc(#"mutant_injection", #"hash_5eae82035c6d6076")]](radius);
  }

  return potentialtargets;
}

function private function_a3f71ecb6eb404cc(target) {
  if(utility::issharedfuncdefined(#"mutant_injection", #"hash_63554db87d064a6b")) {
    return istrue(self[[utility::getsharedfunc(#"mutant_injection", #"hash_63554db87d064a6b")]](target));
  }

  return false;
}

function private function_5da7e225cbfb13ae(target) {
  if(utility::issharedfuncdefined(#"mutant_injection", #"hash_737633f5a317c5cf")) {
    self[[utility::getsharedfunc(#"mutant_injection", #"hash_737633f5a317c5cf")]](target);
  }
}

function private function_11e58cee78c4514d() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");
  bundle = level.streakglobals.streakbundles[function_3033707e7b408423()];
  var_91fb80672a95f52e = [];
  var_57a034184b56f41b = undefined;
  self.var_6a4bb79e1d89e380 = 0;

  while(true) {
    speed = length(self getvelocity());

    if(!self isonground() || !self issprinting() || speed < 190) {
      self.var_6a4bb79e1d89e380 = 0;
      var_48ee71281f56f926 = undefined;
      var_57a034184b56f41b = undefined;
      waitframe();
      continue;
    }

    if(!isDefined(var_57a034184b56f41b)) {
      var_57a034184b56f41b = gettime();
    }

    if(gettime() - var_57a034184b56f41b <= 300) {
      self.var_6a4bb79e1d89e380 = 0;
      var_48ee71281f56f926 = undefined;
      waitframe();
      continue;
    }

    function_31e4db59f180f478();
    function_19dbea8a701ed9cf();

    if(!self.var_6a4bb79e1d89e380) {
      var_91fb80672a95f52e = [];
      self.var_6a4bb79e1d89e380 = 1;
      var_48ee71281f56f926 = gettime();
    }

    if(isDefined(var_48ee71281f56f926) && isDefined(self.var_d0ad45ee045f5167)) {
      var_40ea21c9d03f10b8 = (bundle.mutantinjectiondata.var_2589d19962e454c8 ?? 0) * 0.001;
      var_b6e0371e9738001e = int((gettime() - var_48ee71281f56f926) * var_40ea21c9d03f10b8);
      function_4860a77f84a3ed4d(var_b6e0371e9738001e * -1);
      var_48ee71281f56f926 = gettime();
    }

    currentpos = self.origin;
    forward = anglesToForward(self.angles);
    right = anglestoright(self.angles);
    potential_targets = function_f52477aade327e95(80);
    var_a5d700a05e77292d = 0;

    foreach(target in potential_targets) {
      if(!isalive(target)) {
        continue;
      }

      if(!function_a3f71ecb6eb404cc(target)) {
        continue;
      }

      var_ee6433c31961982d = vectorNormalize(target.origin - currentpos) ?? (0, 0, 0);
      dot = vectordot(forward, var_ee6433c31961982d);

      if(dot <= 0) {
        continue;
      }

      if(arraycontains(var_91fb80672a95f52e, target)) {
        continue;
      }

      var_91fb80672a95f52e[var_91fb80672a95f52e.size] = target;
      var_d08f7f9485419066 = 0.51;

      if(dot > cos(15)) {
        var_d08f7f9485419066 = 1;
      }

      function_dcaa70b975819942(target, var_ee6433c31961982d, 0, var_d08f7f9485419066, "MOD_IMPACT");
      rightstr = vectordot(right, var_ee6433c31961982d) > 0 ? "right" : "left";
      var_f190cd872365f308 = "charge_hit_" + rightstr;
      utility::function_32b24db3127bff40(var_f190cd872365f308, "attack_hit");
      var_a5d700a05e77292d = 1;

      if(isalive(target)) {
        function_5da7e225cbfb13ae(target);
        continue;
      }

      if(isDefined(self.var_aa30b3c1291ad18)) {
        self.var_aa30b3c1291ad18.sprint_kills++;
      }
    }

    if(var_a5d700a05e77292d) {
      level thread function_5b7d0a03eb846e2c(self);
    }

    waitframe();
  }
}

function function_4bce4409afd4c4c6(clip, model) {
  if(!isDefined(level.var_74ce31936c52d68f)) {
    level.var_74ce31936c52d68f = [];
  }

  struct = spawnStruct();
  struct.mdl = model;
  struct.clip = clip;
  level.var_74ce31936c52d68f[level.var_74ce31936c52d68f.size] = struct;
}

function function_7b49c94999eac823(scriptable, var_ac571b146c921e39, on_death) {
  if(!isDefined(level.var_873e14114c1fde81)) {
    level.var_873e14114c1fde81 = [];
  }

  struct = spawnStruct();
  struct.scriptable = scriptable;
  struct.var_ac571b146c921e39 = var_ac571b146c921e39;
  struct.on_death = on_death;
  level.var_873e14114c1fde81[level.var_873e14114c1fde81.size] = struct;
}

function private function_19dbea8a701ed9cf() {
  if(!isDefined(level.var_873e14114c1fde81)) {
    return;
  }

  level.var_873e14114c1fde81 = function_5713d46873b29625(level.var_873e14114c1fde81);

  foreach(index, sbl in level.var_873e14114c1fde81) {
    scriptable = sbl.scriptable;

    if(!isDefined(scriptable)) {
      level.var_873e14114c1fde81[index] = undefined;
      continue;
    }

    if(sbl.var_ac571b146c921e39) {
      should_die = scriptable[[sbl.var_ac571b146c921e39]](self);

      if(should_die) {
        if(sbl.on_death) {
          scriptable[[sbl.on_death]]();
          level.var_873e14114c1fde81[index] = undefined;
        }
      }
    }
  }
}

function private function_5b7d0a03eb846e2c(player) {
  if(!isDefined(player.var_1242add814c91d87) || gettime() > player.var_1242add814c91d87) {
    var_4fdac44e2c8cefd9 = 1;
    player.var_1242add814c91d87 = gettime() + var_4fdac44e2c8cefd9 * 1000;
    player playRumbleOnEntity("damage_heavy");
    player earthquakeforplayer(0.3, var_4fdac44e2c8cefd9, player.origin, 100);
  }
}

function private function_5a74d9bfe1b88fe3() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"mutantinjection_end");
  wassprinting = 0;

  while(true) {
    issprinting = self issprinting() && length(self getvelocity()) >= 190;

    if(issprinting && !wassprinting) {
      self setclientomnvar("is_zm_minj_sprint", 1);
      utility::function_32b24db3127bff40("sprint_vfx", "vfx_on");
      function_828d34ed38962d9e(20, 0.5);
      wassprinting = 1;
    } else if(!issprinting && wassprinting) {
      self setclientomnvar("is_zm_minj_sprint", 0);
      utility::function_32b24db3127bff40("sprint_vfx", "deactivate");
      function_828d34ed38962d9e(undefined, 0.5);
      wassprinting = 0;
    }

    waitframe();
  }
}

function private function_828d34ed38962d9e(var_44db6b5b068daeee, fov_time) {
  if(!isDefined(self.defaultbasefov)) {
    self.defaultbasefov = getdvarfloat(@ "cg_targetbasefov", 65);
  }

  if(!isDefined(var_44db6b5b068daeee)) {
    fov_value = self.defaultbasefov;
  } else if(self ispcplayer()) {
    fov_value = clamp(self.defaultbasefov + var_44db6b5b068daeee, 30, 110);
  } else {
    fov_value = clamp(self.defaultbasefov + var_44db6b5b068daeee, 30, 170);
  }

  if(!isDefined(fov_time)) {
    fov_time = 0;
  }

  self modifybasefov(fov_value, fov_time);
}

function private function_7db02a9d1d7fb324() {
  function_828d34ed38962d9e(undefined, 0.5);
  self.defaultbasefov = undefined;
}

function private function_6b881f365c07434c(var_7331c5c47ee98dfb) {
  if(utility::issharedfuncdefined(#"mutant_injection", #"hash_1fbae8a038b35137")) {
    var_6c9c914a7358024f = utility::callsharedfunc(#"mutant_injection", #"hash_1fbae8a038b35137", self.origin);

    if(var_6c9c914a7358024f) {
      return false;
    }
  }

  if(!isDefined(var_7331c5c47ee98dfb)) {
    var_7331c5c47ee98dfb = 30;
  }

  hitwater = utility::ispointinwater(self.origin + (0, 0, var_7331c5c47ee98dfb));
  return hitwater || self isswimming() || self isswimunderwater();
}

function private function_8046a37b225cdb6b() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"mutantinjection_end");
  var_8b70c093b54025dc = 500;
  var_53c3329955b0781c = 0.2;
  var_76a52e1071a44a99 = 1000;
  var_feaeb51dafb9aea = 0;
  var_f4985e2830d7a22a = 0;
  starttime = gettime();

  while(true) {
    var_94216c8b5d3b6c82 = function_6b881f365c07434c(0);
    self setclientomnvar("ui_zm_mutant_injection_underwater", var_94216c8b5d3b6c82 ? 1 : 0);
    hitwater = function_6b881f365c07434c();
    currenttime = gettime();

    if(hitwater) {
      if(!var_f4985e2830d7a22a) {
        val::set("mutant_injection_in_water", "sprint", 0);
        val::set("mutant_injection_in_water", "move_speed_scale", var_53c3329955b0781c);
        var_feaeb51dafb9aea = currenttime;
        var_f4985e2830d7a22a = 1;
      } else if(var_feaeb51dafb9aea + var_8b70c093b54025dc < currenttime) {
        val::reset_all("mutant_injection_in_water");

        if(var_feaeb51dafb9aea - starttime <= var_76a52e1071a44a99) {
          namespace_9d8e359c3b1041e5::awardkillstreaksharedfunc("zm_minj", "other", undefined, undefined, undefined, 1);
        }

        self.var_e8a960b35e9155d5 = 1;
        self notify(#"mutantinjection_end");
        return;
      }
    } else if(var_f4985e2830d7a22a) {
      val::reset_all("mutant_injection_in_water");
      var_feaeb51dafb9aea = 0;
      var_f4985e2830d7a22a = 0;
    }

    waitframe();
  }
}

function private function_e386548b0ab21fb9(time, str_id) {
  level endon(#"game_ended");
  wait time;

  if(isDefined(self)) {
    val::reset_all(str_id);
  }
}

function private function_61b9548d6f1916f9() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");
  self waittill(#"zmb_max_ammo");
  self.var_61e46de61996b0b = 1;
}

function private function_414ddb49e4cd2b25() {
  self notify(#"hash_41c9373f6179622e");
  self endon(#"hash_41c9373f6179622e");
  level endon(#"game_ended");
  level.var_8f9d6c0a162bd6df = [];

  foreach(player in level.players) {
    if(isbot(player)) {
      continue;
    }

    if(player.sessionstate == "spectator") {
      level.var_8f9d6c0a162bd6df[level.var_8f9d6c0a162bd6df.size] = player;
    }
  }

  level thread function_d72ef63f02f1a122("mi_end_watch_spectator");

  while(true) {
    level.var_8f9d6c0a162bd6df = function_5713d46873b29625(level.var_8f9d6c0a162bd6df);

    foreach(player in level.var_8f9d6c0a162bd6df) {
      var_699a9682593f6296 = 0;

      if(player.sessionstate == "spectator") {
        spectating_player = player getspectatingplayer();

        if(isDefined(spectating_player) && (spectating_player.var_e39ecdb6e8092826 || spectating_player.var_946d3fe38a85ecfb)) {
          var_699a9682593f6296 = 1;
        }
      }

      if(var_699a9682593f6296) {
        if(!player.var_699a9682593f6296) {
          player forcethirdpersonwhenspectating();
          player.var_699a9682593f6296 = 1;
        }

        continue;
      }

      if(player.var_699a9682593f6296) {
        player function_21de5aadd2856aa7();
        player.var_699a9682593f6296 = undefined;
      }
    }

    if(!function_59a4573e60f12459()) {
      level notify(#"mi_end_watch_spectator");
      return;
    }

    waitframe();
  }
}

function private function_d72ef63f02f1a122(end_notify) {
  level endon(#"game_ended");

  if(isDefined(end_notify)) {
    level endon(end_notify);
  }

  if(!isDefined(level.var_8f9d6c0a162bd6df)) {
    level.var_8f9d6c0a162bd6df = [];
  }

  while(true) {
    level waittill(#"joined_spectators", player);

    if(!isDefined(player) || isbot(player)) {
      continue;
    }

    level.var_8f9d6c0a162bd6df[level.var_8f9d6c0a162bd6df.size] = player;
  }
}

function private function_261c3b5b33fbad35(player) {
  if(!isDefined(level.var_8ec1fcfdeaa2fa21)) {
    level.var_8ec1fcfdeaa2fa21 = [];
  }

  level.var_8ec1fcfdeaa2fa21[level.var_8ec1fcfdeaa2fa21.size] = player;
}

function private function_251f818850fdb794(player) {
  assert(isDefined(level.var_8ec1fcfdeaa2fa21));

  if(isDefined(player)) {
    level.var_8ec1fcfdeaa2fa21 = arrayremove(level.var_8ec1fcfdeaa2fa21, player);
  }
}

function private function_59a4573e60f12459() {
  if(isDefined(level.var_8ec1fcfdeaa2fa21)) {
    level.var_8ec1fcfdeaa2fa21 = function_5713d46873b29625(level.var_8ec1fcfdeaa2fa21);
    return (level.var_8ec1fcfdeaa2fa21.size > 0);
  }

  return false;
}

function function_6fa2b0b46d2abcf7(var_ca9707420a823084) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(self.var_d6a4e00f6028b307) {
    return;
  }

  if(!var_ca9707420a823084 && self.var_bded870341f32d15) {
    return;
  }

  if(var_ca9707420a823084) {
    self.var_d6a4e00f6028b307 = 1;
    self.var_bded870341f32d15 = undefined;
    self notify(#"mutant_injecton_instant_exit");
  } else {
    self endon(#"mutant_injecton_instant_exit");
    self.var_bded870341f32d15 = 1;
  }

  if(self.var_e39ecdb6e8092826) {
    if(var_ca9707420a823084) {
      if(self.var_946d3fe38a85ecfb) {
        self notify(#"mutantinjection_end");
      }
    } else {
      if(!self.var_946d3fe38a85ecfb) {
        self waittill(#"mutantinjection_start");
        waitframe();
      }

      self notify(#"mutantinjection_end");
    }
  }

  while(self.var_946d3fe38a85ecfb) {
    waitframe();
  }

  self.var_d6a4e00f6028b307 = undefined;
  self.var_bded870341f32d15 = undefined;
}

function function_d2137a316b39f44a(var_ca9707420a823084) {
  level endon(#"game_ended");
  function_bb71a92eac039a19();

  foreach(player in level.players) {
    player thread function_6fa2b0b46d2abcf7(var_ca9707420a823084);
  }

  while(true) {
    var_f206b962ac6f8986 = 0;

    foreach(player in level.players) {
      if(player.var_e39ecdb6e8092826 || player.var_946d3fe38a85ecfb) {
        var_f206b962ac6f8986 = 1;
        break;
      }
    }

    if(!var_f206b962ac6f8986) {
      level utility::delaythread(level.framedurationseconds, &function_d2cf1a07f095e391);
      return;
    }

    waitframe();
  }
}

function private function_bb71a92eac039a19() {
  level.var_bb71a92eac039a19 = 1;
}

function private function_d2cf1a07f095e391() {
  level.var_bb71a92eac039a19 = undefined;
}

function private function_620f88a1b583b28b() {
  return istrue(level.var_bb71a92eac039a19);
}

function private function_99c9f95e96f25130() {
  self notify(#"hash_8f05f45cd7d31770");
  self endon(#"hash_8f05f45cd7d31770");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_49974990b105362e = "outline_nodepth_zmplayer1";

  if(self.sessionuimemberindex >= 0) {
    var_49974990b105362e = "outline_nodepth_zmplayer" + self.sessionuimemberindex + 1;
  }

  var_a0c710ff20bc3a6f = [];

  while(self.var_e39ecdb6e8092826) {
    allies = teams::getfriendlyplayers(self.team);

    foreach(player in allies) {
      if(player.visibilitymode_outline) {
        continue;
      }

      if(isbot(player)) {
        continue;
      }

      if(!isalive(player)) {
        var_a0c710ff20bc3a6f = function_f59b2562d2124506(player, var_a0c710ff20bc3a6f);
        continue;
      }

      if(self == player) {
        continue;
      }

      var_f01b63fc03fcbd93 = 0;
      var_79c7dac97f5d46b1 = distancesquared(self.origin, player.origin);

      if(var_79c7dac97f5d46b1 >= 10000 && var_79c7dac97f5d46b1 <= 1000000) {
        eye_pos = player getEye();
        angles = player getplayerangles();

        if(utility::within_fov(eye_pos, angles, self getEye(), cos(90))) {
          var_f01b63fc03fcbd93 = 1;
        }
      }

      if(var_f01b63fc03fcbd93) {
        var_a0c710ff20bc3a6f = function_daadd5ffd095fa83(player, var_49974990b105362e, var_a0c710ff20bc3a6f);
        continue;
      }

      var_a0c710ff20bc3a6f = function_f59b2562d2124506(player, var_a0c710ff20bc3a6f);
    }

    wait 0.4;
  }

  var_a0c710ff20bc3a6f = function_5713d46873b29625(var_a0c710ff20bc3a6f);

  if(var_a0c710ff20bc3a6f.size) {
    self hudoutlinedisableforclients(var_a0c710ff20bc3a6f);
  }
}

function private function_daadd5ffd095fa83(other_player, var_49974990b105362e, var_a0c710ff20bc3a6f) {
  var_a0c710ff20bc3a6f = function_5713d46873b29625(var_a0c710ff20bc3a6f);

  if(!var_a0c710ff20bc3a6f.size || !arraycontains(var_a0c710ff20bc3a6f, other_player)) {
    self hudoutlineenableforclient(other_player, var_49974990b105362e);
    var_a0c710ff20bc3a6f[var_a0c710ff20bc3a6f.size] = other_player;
  }

  return var_a0c710ff20bc3a6f;
}

function private function_f59b2562d2124506(other_player, var_a0c710ff20bc3a6f) {
  var_a0c710ff20bc3a6f = function_5713d46873b29625(var_a0c710ff20bc3a6f);

  if(var_a0c710ff20bc3a6f.size && arraycontains(var_a0c710ff20bc3a6f, other_player)) {
    self hudoutlinedisableforclient(other_player);
    var_a0c710ff20bc3a6f = arrayremove(var_a0c710ff20bc3a6f, other_player);
  }

  return var_a0c710ff20bc3a6f;
}

function private function_971088f00ed2508b() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");
  isjumping = 0;
  var_742a326b07556b9f = undefined;

  while(true) {
    if(self isjumping() || !self isonground()) {
      if(!isjumping) {
        isjumping = 1;
        var_742a326b07556b9f = gettime();
      }
    } else if(isjumping) {
      isjumping = 0;
      jumpduration = gettime() - var_742a326b07556b9f;

      if(jumpduration >= 1500) {
        utility::function_32b24db3127bff40("land_vfx", "lrg_vfx_on");
      } else {
        utility::function_32b24db3127bff40("land_vfx", "sml_vfx_on");
      }
    }

    waitframe();
  }
}

function private function_ec0ef4309ab5666c(alias) {
  if(soundexists(alias)) {
    dialogue::say(alias);
  }
}

function private function_153748775f30c5a5() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");
  thread function_ec0ef4309ab5666c("dx_zm_amim_minj_mang_mutantinjectspawnin");

  if(!soundexists("dx_zm_amim_minj_mang_mutantinjectspawnout")) {
    return;
  }

  while(!isDefined(self.var_d0ad45ee045f5167)) {
    waitframe();
  }

  while(true) {
    if(self.var_d0ad45ee045f5167 && self.var_d0ad45ee045f5167 - gettime() <= 10000) {
      thread function_ec0ef4309ab5666c("dx_zm_amim_minj_mang_mutantinjectspawnout");
      return;
    }

    wait 0.1;
  }
}

function private function_2c5f5babb946cfc7() {
  if(isDefined(self.var_6b958148a872a40) && gettime() - self.var_6b958148a872a40 < 3000) {
    return;
  }

  if(randomint(100) <= 10) {
    self.var_6b958148a872a40 = gettime();
    thread function_ec0ef4309ab5666c("dx_zm_amim_minj_mang_mutantinjectkill");
  }
}

function private function_2323a0783b6b083() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");

  if(!val::get("allow_revive_teammate")) {
    self.hiddenreviveents = [];

    while(true) {
      foreach(entnum, ent in level.laststandreviveents) {
        if(!isDefined(self.hiddenreviveents[entnum]) && isDefined(ent)) {
          ent disableplayeruse(self);
          self.hiddenreviveents[entnum] = ent;
        }
      }

      wait 0.1;
    }
  }
}

function private function_a684aad5b33bef00() {
  if(val::get("allow_revive_teammate") && isDefined(self.hiddenreviveents)) {
    foreach(ent in self.hiddenreviveents) {
      if(isDefined(ent)) {
        ent enableplayeruse(self);
      }
    }

    self.hiddenreviveents = undefined;
  }
}

function private function_598605774ad9dfaf() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");
  val::set("mutant_injection_transform_ignore_collision", "unresolved_collisions", 0);
  prev_origin = self.origin;

  while(true) {
    if(distancesquared(prev_origin, self.origin) > 2) {
      val::reset_all("mutant_injection_transform_ignore_collision");
      return;
    }

    wait 0.1;
  }
}

function private function_67fb1a947bc1fccb() {
  foreach(turret in level.turrets) {
    if(isDefined(turret.useownerobj) && turret.owner == self) {
      turret.useownerobj namespace_9d8e359c3b1041e5::disableplayerusesharedfunc(self);
    }
  }
}

function private function_55199c384a3f84f3() {
  foreach(turret in level.turrets) {
    if(isDefined(turret.useownerobj) && turret.owner == self) {
      turret.useownerobj namespace_9d8e359c3b1041e5::enableplayerusesharedfunc(self);
    }
  }
}

function private function_af17ea51d05592a2(params) {
  if(!params.player.var_e39ecdb6e8092826) {
    return;
  }

  player = params.player;

  if(player.var_946d3fe38a85ecfb) {
    player utility::function_32b24db3127bff40("zm_minj_transform_in", "off");
  }
}

function private function_f9b44ab40cbf5ef9() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");
  self endon(#"hash_3d677b7e1c78cd10");

  while(true) {
    if(self.var_601e02a7a3cf108f.weapon) {
      weaponobj = self.var_601e02a7a3cf108f.weaponobj ?? makeweapon(self.var_601e02a7a3cf108f.weapon);

      if(self getcurrentweapon() != weaponobj) {
        if(!self hasweapon(weaponobj)) {
          inventory_utility::_giveweapon(weaponobj, undefined, undefined, 1);
        }

        inventory_utility::_switchtoweaponimmediate(weaponobj);
        wait 1;
        continue;
      }
    }

    wait 0.1;
  }
}

function private on_ai_killed(params) {
  if(isDefined(params.eattacker) && params.eattacker.var_e39ecdb6e8092826) {
    attacker = params.eattacker;

    if(attacker.streakinfo.streakname != "zm_minj") {
      return;
    }

    if(isDefined(params.sweapon) && isDefined(attacker.var_601e02a7a3cf108f.weapon)) {
      weaponobj = attacker.var_601e02a7a3cf108f.weaponobj ?? makeweapon(attacker.var_601e02a7a3cf108f.weapon);

      if(params.sweapon != weaponobj) {
        return;
      }
    }

    if(isDefined(attacker.streakinfo.kills)) {
      attacker.streakinfo.kills++;
    }

    if(isDefined(params.smeansofdeath) && (params.smeansofdeath == "MOD_PROJECTILE" || params.smeansofdeath == "MOD_PROJECTILE_SPLASH")) {
      if(isDefined(attacker.var_aa30b3c1291ad18.cannon_kills)) {
        attacker.var_aa30b3c1291ad18.cannon_kills++;
      }
    }

    attacker thread function_2c5f5babb946cfc7();
  }
}

function private function_615cd3caafe825e7() {
  analytics = {};
  analytics.sprint_kills = 0;
  analytics.melee_kills = 0;
  analytics.cannon_kills = 0;
  self.var_aa30b3c1291ad18 = analytics;
}

function private function_e479e3b1052bdd4a() {
  time = matchdata::gettimefrommatchstart(gettime());
  time = int(clamp(time, 0, 2147483647));
  game_type = game_utility::getgametype();
  map_name = game_utility::getmapname();
  playlist_id = 0;
  playlist_name = "";

  if(game_utility_mp::matchmakinggame()) {
    playlist_id = getplaylistid();
    playlist_name = getplaylistname();
  }

  cannon_kills = self.var_aa30b3c1291ad18.cannon_kills ?? 0;
  melee_kills = self.var_aa30b3c1291ad18.melee_kills ?? 0;
  sprint_kills = self.var_aa30b3c1291ad18.sprint_kills ?? 0;
  self dlog_recordplayerevent("dlog_event_player_zm_minj_end", ["map_name", map_name, "game_type", game_type, "playlist_id", playlist_id, "playlist_name", playlist_name, "matchtime_ms", time, "cannon_kills", cannon_kills, "melee_kills", melee_kills, "sprint_kills", sprint_kills]);
  self.var_aa30b3c1291ad18 = undefined;
}

function private on_item_pickup(params) {
  if(isDefined(params.itembundle) && params.itembundle.ref === "zm_minj") {
    time = matchdata::gettimefrommatchstart(gettime());
    time = int(clamp(time, 0, 2147483647));
    game_type = game_utility::getgametype();
    map_name = game_utility::getmapname();
    playlist_id = 0;
    playlist_name = "";

    if(game_utility_mp::matchmakinggame()) {
      playlist_id = getplaylistid();
      playlist_name = getplaylistname();
    }

    self dlog_recordplayerevent("dlog_event_player_zm_minj_pickup", ["map_name", map_name, "game_type", game_type, "playlist_id", playlist_id, "playlist_name", playlist_name, "matchtime_ms", time, "pos_x", self.origin[0], "pos_y", self.origin[1], "pos_z", self.origin[2]]);
  }
}

function private function_ecdca0c410f5f75a(params) {
  if(isDefined(params.item) && params.item.itemref === "zm_minj") {
    time = matchdata::gettimefrommatchstart(gettime());
    time = int(clamp(time, 0, 2147483647));
    game_type = game_utility::getgametype();
    map_name = game_utility::getmapname();
    playlist_id = 0;
    playlist_name = "";

    if(game_utility_mp::matchmakinggame()) {
      playlist_id = getplaylistid();
      playlist_name = getplaylistname();
    }

    self dlog_recordplayerevent("dlog_event_player_zm_minj_crafted", ["map_name", map_name, "game_type", game_type, "playlist_id", playlist_id, "playlist_name", playlist_name, "matchtime_ms", time, "pos_x", self.origin[0], "pos_y", self.origin[1], "pos_z", self.origin[2]]);
  }
}

function private function_e214e57b2601c478() {
  time = matchdata::gettimefrommatchstart(gettime());
  time = int(clamp(time, 0, 2147483647));
  game_type = game_utility::getgametype();
  map_name = game_utility::getmapname();
  playlist_id = 0;
  playlist_name = "";

  if(game_utility_mp::matchmakinggame()) {
    playlist_id = getplaylistid();
    playlist_name = getplaylistname();
  }

  self dlog_recordplayerevent("dlog_event_player_zm_minj_used", ["map_name", map_name, "game_type", game_type, "playlist_id", playlist_id, "playlist_name", playlist_name, "matchtime_ms", time, "pos_x", self.origin[0], "pos_y", self.origin[1], "pos_z", self.origin[2]]);
}

function function_fe7d53f7d5d0d792(var_ae0304b47d4d08f) {
  if(!isDefined(level.var_94f0c87765712326)) {
    level.var_94f0c87765712326 = [];
  }

  if(!arraycontains(level.var_94f0c87765712326, var_ae0304b47d4d08f)) {
    level.var_94f0c87765712326[level.var_94f0c87765712326.size] = var_ae0304b47d4d08f;
  }
}

function function_50daa7ab3c558bab() {
  var_f225a6c1d4f132f4 = undefined;

  foreach(player in level.players) {
    if(player ishost()) {
      var_f225a6c1d4f132f4 = player;
    }
  }

  if(isDefined(var_f225a6c1d4f132f4) && !var_f225a6c1d4f132f4.var_e39ecdb6e8092826 && !var_f225a6c1d4f132f4.var_d43bbb33841dcc9d) {
    var_f225a6c1d4f132f4.var_d43bbb33841dcc9d = 1;
    var_f225a6c1d4f132f4 namespace_9d8e359c3b1041e5::awardkillstreaksharedfunc("<dev string:xa5>", "<dev string:xad>", undefined, undefined, undefined, 1);
  }
}

function function_663e93cb28525637() {
  devgui::function_3f8a26ec96988e80("<dev string:xb3>", @ "hash_96b98824693e429");
}

function function_f7772824238349df() {
  level thread function_d2137a316b39f44a(0);
}

function function_30d6debfc33678ce() {
  level thread function_d2137a316b39f44a(1);
}

# /