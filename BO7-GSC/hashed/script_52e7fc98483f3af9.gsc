/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_52e7fc98483f3af9.gsc
**********************************************/

#using script_3758d933d1f9f2a4;
#using script_48223b96171804c0;
#using script_4b94ecf8923b8f55;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\equipment\shock_stick;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\damage_utility;
#using scripts\mp\utility\dialog;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\team_utility;

#namespace namespace_634a7c442521f555;

function autoexec main() {
  utility::registersharedfunc(#"zm_dinj", #"init", &init);
}

function private init() {
  utility::registersharedfunc(#"zm_dinj", #"hash_4835b3d8a19d1fd5", &function_20f3890e6cfc0e4);
  utility::registersharedfunc(#"zm_dinj", #"hash_f752c690ca79f0ea", &function_5146ce3fa9d3d5c1);
  utility::registersharedfunc(#"zm_dinj", #"hash_17c91ce4dce6bbaa", &function_81fc8ad4da036927);
  utility::registersharedfunc(#"zm_dinj", #"hash_5eae82035c6d6076", &function_f52477aade327e95);
  utility::registersharedfunc(#"zm_dinj", #"hash_63554db87d064a6b", &function_a3f71ecb6eb404cc);
  utility::registersharedfunc(#"zm_dinj", #"hash_737633f5a317c5cf", &function_5da7e225cbfb13ae);
  utility::registersharedfunc(#"zm_dinj", #"hash_5047adbf014f5cdb", &function_419ec7c2a362abc0);
  utility::registersharedfunc(#"zm_dinj", #"hash_e6ac4e1cf74f15eb", &function_a0db5a69b95b2fa6);
  utility::registersharedfunc(#"zm_dinj", #"hash_2f590838fdf8226f", &function_99c9f95e96f25130);
  utility::registersharedfunc(#"zm_dinj", #"hash_9b359784e8530f5", &function_ba3d79cb556f9f5a);
  utility::registersharedfunc(#"zm_dinj", #"hash_d2f6004b101d75ea", &function_c059fcb8b93ffa03);
  utility::registersharedfunc(#"zm_dinj", #"give_ammo", &full_ammo::function_cf46f312587658ee);
  utility::registersharedfunc(#"zm_dinj", #"hash_828e82c992ab103b", &function_604d404203181323);
  utility::registersharedfunc(#"zm_dinj", #"hash_25813f7a5a02ae90", &function_c700123edd4ca05f);
  utility::registersharedfunc(#"zm_dinj", #"scream", &function_ba1287ece709a0eb);
  utility::registersharedfunc(#"zm_dinj", #"hash_73388df4a8875c87", &function_8f9f9a1061809b7a);
  utility::registersharedfunc(#"zm_dinj", #"hash_dfab93a6c53cf329", &function_ecc9b1d7fb6089b6);
  utility::registersharedfunc(#"zm_dinj", #"cangrabzombie", &function_2b0a975a1895015c);
  utility::registersharedfunc(#"zm_dinj", #"hash_630da97e3b3ba2d6", &function_a16be694f3cc5c4d);
  level._effect["mutant_injection_zombie_annihilate"] = loadfxasset("vfx_t10_gameplay_zm_weapons_weap_mangler_zombie_annihilate_1");
  utility::add_fx("minj_disciple_lifedrain_beam_fx", "vfx_sat_gameplay_zm_weapons_dinj_drain_beam");

  if(utility::issharedfuncdefined(#"zombie_utils", #"registerdamagecallback")) {
    utility::callsharedfunc(#"zombie_utils", #"registerdamagecallback", &namespace_a2ac018b5e2d48d3::function_65b40f31d56d5b2c);
  }

  function_747263780094d57();
}

function private function_20f3890e6cfc0e4() {
  bundle = level.streakglobals.streakbundles["zm_dinj"];
  config = {};
  config.maxhealth = bundle.mutantinjectiondata.manglerhealth ?? 800;
  config.startinghealth = config.maxhealth;
  config.var_bf95338539967227 = 1;
  config.var_573b7ef5186ac8c6 = 1;
  return config;
}

function private function_5146ce3fa9d3d5c1(config, streakinfo) {
  namespace_a2ac018b5e2d48d3::function_5146ce3fa9d3d5c1(config, streakinfo);

  if(self.var_601e02a7a3cf108f) {
    bundle = self.var_601e02a7a3cf108f.bundle;

    if(bundle.mutantinjectiondata.var_a788fb2aed1e877e) {
      self.var_601e02a7a3cf108f.removeondeath = 1;
    }

    self.var_601e02a7a3cf108f.prevhealth = self.health;
    self.var_601e02a7a3cf108f.prevmaxhealth = self.maxhealth;
    self.var_601e02a7a3cf108f.var_20b536a9378bf072 = 1;
    self.var_601e02a7a3cf108f.var_351060baffe07228 = 1;
  }
}

function private function_81fc8ad4da036927() {
  namespace_a2ac018b5e2d48d3::function_81fc8ad4da036927();
  self sethidenameplate(1);
  function_c2c48a3d0f7f1af3("sat_ui_waypoint_disciple_target");

  if(self.var_601e02a7a3cf108f.removeondeath) {
    self.var_53fc5e1e26ae990f = &namespace_543b7a436c37c5c8::function_2b562b60a3d69e6f;
  }
}

function private function_419ec7c2a362abc0() {
  self.maxhealth = self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.maxhealth;
  self.health = self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.startinghealth;
  self function_ec04263fa4f47f78(1);
  self setCanDamage(1);
  dialog::statusdialog("disciple_friendly", self.team, "survivorWarning", [self]);
  dialog::statusdialog("disciple_enemy", team_utility::getotherteam(self.team));
  thread watchforgameend();
  thread function_ec0cd0893c714743();
}

function private function_f52477aade327e95(radius) {
  return namespace_a2ac018b5e2d48d3::function_f52477aade327e95(radius);
}

function private function_a3f71ecb6eb404cc(target) {
  if(isPlayer(target) && player_utility::isenemy(target)) {
    return true;
  }

  if(isagent(target)) {
    return true;
  }

  return false;
}

function private function_b471db09ad68ec2e() {
  if(!isDefined(self)) {
    return;
  }

  self.maxhealth = self.var_601e02a7a3cf108f.prevmaxhealth;
  self.health = self.var_601e02a7a3cf108f.prevhealth;
}

function private watchforgameend() {
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");
  level waittill(#"game_ended");

  if(isDefined(self.var_601e02a7a3cf108f)) {
    thread namespace_543b7a436c37c5c8::function_2b562b60a3d69e6f(0, 1);
  }
}

function private function_ec0cd0893c714743() {
  level endon(#"game_ended");
  self endon(#"mutantinjection_end");
  self waittill(#"death_or_disconnect");

  if(isDefined(self.var_601e02a7a3cf108f)) {
    level callback::callback(#"killstreak_finish_use", {
      #streakinfo: self.var_601e02a7a3cf108f.streakinfo
    });
    thread namespace_543b7a436c37c5c8::function_2b562b60a3d69e6f(0, 1);
  }
}

function private function_5da7e225cbfb13ae(target) {
  return namespace_a2ac018b5e2d48d3::function_5da7e225cbfb13ae(target);
}

function private function_a0db5a69b95b2fa6(var_9c59d77c78951729 = 0, var_5db1c89714d236fd = 0) {
  namespace_a2ac018b5e2d48d3::function_a0db5a69b95b2fa6(var_9c59d77c78951729, var_5db1c89714d236fd);
  self function_ec04263fa4f47f78(0);
  self sethidenameplate(0);
  function_816eb5306753e48c();
  self.var_9eeaac8d4724dcd0 = undefined;

  if(self.var_601e02a7a3cf108f.removeondeath) {
    self.var_601e02a7a3cf108f.removeondeath = undefined;
  }

  if(self.var_601e02a7a3cf108f.var_53fc5e1e26ae990f) {
    self.var_601e02a7a3cf108f.var_53fc5e1e26ae990f = undefined;
  }

  if(player::isreallyalive(self)) {
    function_b471db09ad68ec2e();
  }
}

function private function_ba3d79cb556f9f5a(target, vectortotarget, dismember, damagescale) {
  namespace_a2ac018b5e2d48d3::function_ba3d79cb556f9f5a(target, vectortotarget, dismember, damagescale);
}

function private function_c059fcb8b93ffa03(target, damagescale) {
  return namespace_a2ac018b5e2d48d3::function_c059fcb8b93ffa03(target, damagescale);
}

function private function_604d404203181323() {
  thread namespace_a2ac018b5e2d48d3::function_604d404203181323();
}

function private function_c700123edd4ca05f() {
  thread namespace_a2ac018b5e2d48d3::function_c700123edd4ca05f();
}

function private function_ba1287ece709a0eb() {
  thread namespace_a2ac018b5e2d48d3::function_ba1287ece709a0eb();
}

function private function_a16be694f3cc5c4d(victim) {
  level endon(#"game_ended");
  victim endon(#"disconnect");
  victim notify(#"hash_e575f8f569474a8");
  victim endon(#"hash_e575f8f569474a8");
  bundle = level.streakglobals.streakbundles["zm_dinj"];
  weapon = namespace_a2ac018b5e2d48d3::function_eec781547b670f5();
  data = damage_utility::packdamagedata(self, victim, 0, weapon, "MOD_EXPLOSIVE", self, self.origin);
  shock_stick::function_d030392726991e97(data);
  shock_stick::function_91912910551a1283(data, bundle.mutantinjectiondata.var_6de553651e492660);
  shock_stick::function_396a585ccd7071f5(data, 0);
}

function private function_8f9f9a1061809b7a(params) {
  if(isPlayer(params.eattacker)) {
    if(utility::issharedfuncdefined(#"damage", #"updatedamagefeedback")) {
      params.eattacker[[utility::getsharedfunc(#"damage", #"updatedamagefeedback")]]("standard", 0, 0, undefined);
    }
  }
}

function private function_ecc9b1d7fb6089b6(target) {
  if(!isalive(target)) {
    return false;
  }

  if(isPlayer(target) && !player_utility::isenemy(target)) {
    return false;
  }

  if(target.aicategory == "boss") {
    return false;
  }

  if(!target isscriptable()) {
    return false;
  }

  return true;
}

function private function_2b0a975a1895015c(target) {
  if(!isalive(target)) {
    return false;
  }

  if(isPlayer(target)) {
    return false;
  }

  if(target.var_11af7ad9ab49375a) {
    return false;
  }

  if(target.magic_bullet_shield || target.damageshield) {
    return false;
  }

  if(isanimScripted(target)) {
    return false;
  }

  return target.subclass == "zombie_base" || target.subclass == "zombie_base_armored_light" || target.subclass == "zombie_base_armored_heavy" || target.subclass == "zombie_shade" || target.subclass == "zombie_methone";
}

function function_c2c48a3d0f7f1af3(objicon) {
  objid = objidpoolmanager::requestobjectiveid(1);

  if(objid < 0) {
    return;
  }

  self.var_601e02a7a3cf108f.objidnum = objid;
  objective_icon(objid, objicon);
  objective_setbackground(objid, 0);
  objective_state(objid, "current");
  objective_setplayintro(objid, 0);
  objective_setownerteam(objid, self.team);
  function_2b8e3d3ae2a6414a(objid, 1);
  objective_removeallfrommask(objid);

  foreach(p in level.players) {
    if(player_utility::isenemy(p)) {
      objective_addclienttomask(objid, p);
    }
  }

  objective_showtoplayersinmask(objid);
  objective_onentity(objid, self);
  objective_setzoffset(objid, 90);
}

function function_816eb5306753e48c() {
  if(self.var_601e02a7a3cf108f.objidnum) {
    objidpoolmanager::returnobjectiveid(self.var_601e02a7a3cf108f.objidnum);
    self.var_601e02a7a3cf108f.objidnum = undefined;
  }
}

function function_99c9f95e96f25130() {}

function private function_747263780094d57() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x39>", "<dev string:x52>" + "<dev string:x75>", &namespace_543b7a436c37c5c8::function_50daa7ab3c558bab);
  devgui::function_77df7fe7dd273e10();
}

# /