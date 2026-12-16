/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_188aaf02f58afde0.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\hud_message;
#using scripts\mp\perks\perks;
#using scripts\mp\utility\player;

#namespace namespace_e448102e20cd1bad;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_6f273c0a8836f1ce);
}

function private function_6f273c0a8836f1ce(params) {
  bundle = level.perkbundles["specialty_perkstreaks"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_perkstreaks", &function_b784a4e24a2b0f09, &function_a1eca618e19abf06, [], &function_8be2415c886fc99f);
  }

  level callback::add(#"hash_bc53f926031ea3f6", &function_5cc1f88469699f3d);
}

function private function_8be2415c886fc99f() {
  bundle = level.perkbundles["specialty_perkstreaks"];
  level.var_1031594445c3f405 = {};
  level.var_1031594445c3f405.var_aab4b2f95c49b7df[0] = {
    #score: bundle.var_be657902c2c7f327 ?? 200
  };
  level.var_1031594445c3f405.var_aab4b2f95c49b7df[1] = {
    #score: bundle.var_ba7b5513d585d15e ?? 400
  };
  level.var_1031594445c3f405.var_aab4b2f95c49b7df[2] = {
    #score: bundle.var_e3a7c40601dce6d ?? 600
  };
  level.var_1031594445c3f405.var_aab4b2f95c49b7df[3] = {
    #score: bundle.var_18efca2709d97b2a ?? 1200
  };
  level.var_1031594445c3f405.slotomnvars = [];
  level.var_1031594445c3f405.slotomnvars[0] = "ui_perk_streak_index_0";
  level.var_1031594445c3f405.slotomnvars[1] = "ui_perk_streak_index_1";
  level.var_1031594445c3f405.slotomnvars[2] = "ui_perk_streak_index_2";
  level.var_1031594445c3f405.slotomnvars[3] = "ui_perk_streak_index_3";
  level.var_1031594445c3f405.costomnvars = [];
  level.var_1031594445c3f405.costomnvars[0] = "ui_perk_streak_cost_0";
  level.var_1031594445c3f405.costomnvars[1] = "ui_perk_streak_cost_1";
  level.var_1031594445c3f405.costomnvars[2] = "ui_perk_streak_cost_2";
  level.var_1031594445c3f405.costomnvars[3] = "ui_perk_streak_cost_3";
}

function private function_b784a4e24a2b0f09() {
  for(i = 0; i <= 3; i++) {
    self setclientomnvar(level.var_1031594445c3f405.costomnvars[i], level.var_1031594445c3f405.var_aab4b2f95c49b7df[i].score);
  }

  callback::add(#"hash_62785a5e7e758499", &function_3f8ef14f42bdb62f);
  callback::add(#"player_death", &ondeath);

  if(!isDefined(self.pers["perkPoints"])) {
    self.pers["perkPoints"] = 0;
  }

  if(class::haschangedclass()) {
    self.pers["perkPoints"] = 0;
  }

  self setclientomnvar("ui_perk_streak_progress", self.pers["perkPoints"]);
  function_f9ce68bc165a1114(self.var_1f413049f174b931);
  function_767a323fd4ff9f52(self.pers["perkPoints"]);
}

function private function_a1eca618e19abf06() {
  callback::remove(#"hash_62785a5e7e758499", &function_3f8ef14f42bdb62f);
  callback::remove(#"player_death", &ondeath);
}

function private function_3f8ef14f42bdb62f(params) {
  function_12bca2b73724bdb2(params.scorepoints);
}

function function_5cc1f88469699f3d(params) {
  if(!params.struct.loadoutusingspecialist) {
    return;
  }

  function_f9ce68bc165a1114(params.struct.loadoutPerkStreaks);
}

function function_767a323fd4ff9f52(points) {
  for(i = 0; i < 3; i++) {
    if(self.pers["perkPoints"] < level.var_1031594445c3f405.var_aab4b2f95c49b7df[i].score) {
      continue;
    }

    if(self.var_1f413049f174b931[i]) {
      class::loadout_giveperk(self.var_1f413049f174b931[i]);

      if(i == self.var_1f413049f174b931.size - 1) {
        self.var_9b8c24cccee1a519 = 1;
      }
    }
  }

  var_eedcf14a8d569be1 = level.var_1031594445c3f405.var_aab4b2f95c49b7df[3];

  if(var_eedcf14a8d569be1 && points >= var_eedcf14a8d569be1.score) {
    function_411c641304808fe7();
  }
}

function private function_12bca2b73724bdb2(points) {
  var_eedcf14a8d569be1 = level.var_1031594445c3f405.var_aab4b2f95c49b7df[3];

  if(self.pers["perkPoints"] >= var_eedcf14a8d569be1.score) {
    self.var_9b8c24cccee1a519 = 1;
    callback::remove(#"hash_62785a5e7e758499", &function_3f8ef14f42bdb62f);
    return;
  }

  newpoints = max(self.pers["perkPoints"] + points, 0);

  for(i = 0; i < 3; i++) {
    if(self.pers["perkPoints"] >= level.var_1031594445c3f405.var_aab4b2f95c49b7df[i].score) {
      continue;
    }

    if(newpoints < level.var_1031594445c3f405.var_aab4b2f95c49b7df[i].score) {
      continue;
    }

    if(self.var_1f413049f174b931[i] == "specialty_null") {
      continue;
    }

    if(self.var_1f413049f174b931[i]) {
      challenges::function_4330c4e0266b0055();
      thread class::loadout_giveperk(self.var_1f413049f174b931[i]);
      self setclientomnvar("ui_spawn_perk_" + i + 3, self.var_1f413049f174b931[i]);
      self setclientomnvar("ui_spawn_perks_updated", gettime());
    }
  }

  if(var_eedcf14a8d569be1 && newpoints >= var_eedcf14a8d569be1.score) {
    challenges::function_4330c4e0266b0055();
    function_411c641304808fe7();
  }

  self.pers["perkPoints"] = newpoints;
  self setclientomnvar("ui_perk_streak_progress", self.pers["perkPoints"]);
}

function function_411c641304808fe7() {
  var_fe70c602efa09fe7 = perks::function_73c2b12682fac654();
  var_fe70c602efa09fe7 = arrayremove(var_fe70c602efa09fe7, "specialty_supersprint");
  var_222e15f0ab6a381c = arraycombine(self.pers["loadoutPerks"], self.var_1f413049f174b931);

  foreach(perk in var_222e15f0ab6a381c) {
    var_fe70c602efa09fe7 = arrayremove(var_fe70c602efa09fe7, perk);
  }

  foreach(perkref in var_fe70c602efa09fe7) {
    class::loadout_giveperk(perkref);
  }

  thread hud_message::showsplash(#"hash_bd8abae3b7c0825e", undefined, undefined, undefined, 1, %"hash_27779808ae60cdd4");
}

function function_2bf249fa10fcb0a7(params) {
  perks = ["<dev string:x24>", "<dev string:x37>", "<dev string:x48>", "<dev string:x65>", "<dev string:x7a>", "<dev string:x92>"];
  var_43f2cd29ba5fa512 = ["<dev string:xad>"];
  params.struct.loadoutPerkStreaks = {
    #var_43f2cd29ba5fa512: var_43f2cd29ba5fa512, #perks: perks
  };
}

function function_8bb1928c3e0867ea() {
  var_d1826cb19f27d502 = [];

  for(slotnumber = 0; slotnumber <= 3; slotnumber++) {
    var_d1826cb19f27d502[var_d1826cb19f27d502.size] = slotnumber;
  }

  params = {
    #var_d1826cb19f27d502: var_d1826cb19f27d502
  };
  return params.var_d1826cb19f27d502;
}

function function_f9ce68bc165a1114(var_1f413049f174b931) {
  if(!player::isreallyalive(self)) {
    return;
  }

  if(!isDefined(self.var_a73c024444a7c5b0)) {
    self.var_a73c024444a7c5b0 = function_8bb1928c3e0867ea();
  }

  foreach(var_2ba9aa3565c20024 in self.var_a73c024444a7c5b0) {
    function_50553a90ee4e5eef(var_1f413049f174b931, var_2ba9aa3565c20024);
  }
}

function function_50553a90ee4e5eef(perks, slotnumber) {
  var_692e01ab960398c1 = level.var_1031594445c3f405;

  if(!var_692e01ab960398c1) {
    return;
  }

  var_a6097fbcc3e1e0a7 = perks[slotnumber];

  if(!isDefined(var_a6097fbcc3e1e0a7) || var_a6097fbcc3e1e0a7 == "specialty_null") {
    return;
  }

  index = undefined;

  if(isDefined(var_a6097fbcc3e1e0a7)) {
    index = perks::getperkid(var_a6097fbcc3e1e0a7);
  }

  if(index > -1) {
    self setclientomnvar(var_692e01ab960398c1.slotomnvars[slotnumber], index);
    return;
  }

  if(self function_5c766d1d0140b86(var_692e01ab960398c1.slotomnvars[slotnumber] ?? "")) {
    self setclientomnvar(var_692e01ab960398c1.slotomnvars[slotnumber], 0);
  }
}

function ondeath(params) {
  self.pers["perkPoints"] = 0;
}