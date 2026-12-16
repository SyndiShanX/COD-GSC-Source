/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14ab44fecbcc3273.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\utility;

#namespace perceptive;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_3c26e63df0ff0308);

  if(!isDefined(level.sharedfuncs[#"perceptive"][#"incrementcount"])) {
    utility::registersharedfunc(#"perceptive", #"incrementcount", &function_42bca1267728522d);
  }

  if(!isDefined(level.sharedfuncs[#"perceptive"][#"decrementcount"])) {
    utility::registersharedfunc(#"perceptive", #"decrementcount", &function_13b9243f3f43b0e9);
  }
}

function function_3c26e63df0ff0308(params) {
  bundle = level.perkbundles["specialty_perceptive"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isfunction(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_spykitimmune");
    level[[params.var_a2358848c4408242]]("specialty_enemyradar");
  }

  if(isfunction(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_perceptive", &setperceptive, &unsetperceptive, ["specialty_spykitimmune", "specialty_enemyradar"]);
  }
}

function setperceptive() {
  self setclientomnvar(o "ui_perceptive", 0);
  self setclientomnvar(o "ui_perceptive_indicator", 0);
  thread function_be8ee01e0f29f957();
  self notify(#"perceptive_count_update");
  level notify(#"uav_update");
}

function unsetperceptive() {
  self notify(#"hash_8bd3d4ceb9f50b90");
  self setclientomnvar(o "ui_perceptive", 0);
  self setclientomnvar(o "ui_perceptive_indicator", 0);
  level notify(#"uav_update");
}

function function_42bca1267728522d(entnum) {
  if(!isnumber(entnum)) {
    script::demoforcesre("EntNum is not a number.");
    return;
  }

  if(!isDefined(self.var_e05c483acdc9f920)) {
    self.var_e05c483acdc9f920 = [];
  }

  self.var_e05c483acdc9f920[entnum] = 1;
  self notify(#"perceptive_count_update");
}

function function_13b9243f3f43b0e9(entnum) {
  if(!isnumber(entnum)) {
    script::demoforcesre("EntNum is not a number.");
    return;
  }

  self.var_e05c483acdc9f920[entnum] = undefined;
  self notify(#"perceptive_count_update");
}

function function_be8ee01e0f29f957() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_8bd3d4ceb9f50b90");

  while(true) {
    message = utility::waittill_any_ents_return(self, "perceptive_count_update", self, "spotted_by_enemy_radar", self, "unspotted_by_enemy_radar", level, "uav_update", self, "weapon_fired");
    thread function_7e790850c62da1ed(message);
  }
}

function function_ed771d0ba08e754b() {
  return self.var_e05c483acdc9f920.size > 0;
}

function function_7e790850c62da1ed(message) {
  self notify(#"hash_422110f6b813bb45");
  self endon(#"hash_422110f6b813bb45");

  if(!isPlayer(self) || !isalive(self)) {
    return;
  }

  self endon(#"disconnect");
  waittillframeend();

  if(!isPlayer(self) || !isalive(self)) {
    return;
  }

  if(message == "weapon_fired" && gettime() - (self.var_5a4003bfe509b071 ?? 0) <= 100) {
    function_721efc2ed2c55396();
    thread function_cdb052273a331d5d(level.perkbundles["specialty_perceptive"].var_9c3c75f868103ee2 ?? 0.1);
    return;
  }

  if(function_ed771d0ba08e754b() || !function_ba821a96d0af754d(self) && self spottedbyenemyradar()) {
    function_721efc2ed2c55396();
    return;
  }

  thread function_4abe49a4ee09ce28(0.1);
}

function private function_721efc2ed2c55396() {
  profilestart();
  self notify(#"perceptiveactivated");

  if(!self getclientomnvar(o "ui_perceptive")) {
    self setclientomnvar(o "ui_perceptive", 1);
    self setclientomnvar(o "ui_perceptive_indicator", 1);
  }

  profilestop();
}

function private function_4abe49a4ee09ce28(delay) {
  self notify(#"hash_8d33e728ef6bb8d1");
  self endon(#"hash_8d33e728ef6bb8d1");

  if(gettime() < self.var_e20931fece069409) {
    return;
  }

  if(delay) {
    self endon(#"death_or_disconnect", #"hash_8bd3d4ceb9f50b90", #"perceptiveactivated");
    wait delay;
  }

  self setclientomnvar(o "ui_perceptive", 0);
  self setclientomnvar(o "ui_perceptive_indicator", 0);
}

function private function_cdb052273a331d5d(delay) {
  self notify(#"hash_1e5e6517a3f47948");
  self endon(#"hash_1e5e6517a3f47948");
  self.var_e20931fece069409 = self.var_5a4003bfe509b071 + delay * 1000;

  if(delay) {
    self endon(#"death_or_disconnect", #"hash_8bd3d4ceb9f50b90", #"perceptiveactivated");
    wait delay;
  }

  self setclientomnvar(o "ui_perceptive", 0);
  self setclientomnvar(o "ui_perceptive_indicator", 0);
}