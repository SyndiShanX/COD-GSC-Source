/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_98605104cf3f67d.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using script_636b34758a0fb434;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace perk_hunter;

function autoexec main() {
  level callback::add(#"register_perk", &perk_register);
}

function perk_register(params) {
  bundle = level.perkbundles["specialty_hunter"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_hunter", &perk_set, &perk_unset, ["specialty_quickdraw", "specialty_fastoffhand", "specialty_quickswap", "specialty_stalker", "specialty_sprintfire", "specialty_fastsprintrecovery", "specialty_sixth_sense"]);
  }
}

function perk_set() {
  self notify(#"hash_8a07231987a2cf13");
  utility::callsharedfunc(#"battlerage", #"suspendvisionsets");

  if(!self.var_204294373302d750) {
    self.var_204294373302d750 = 1;

    if(utility::issharedfuncdefined(#"gametype", #"hash_c33c2e13f88dc633")) {
      thread utility::callsharedfunc(#"gametype", #"hash_c33c2e13f88dc633");
    } else {
      vision_utility::function_89d3efe42060754c("hms_test_zombie", 1);
    }
  }

  if(!isDefined(level.brgametype) || !level.brgametype.var_e1bdd4bbb3dc3e91) {
    self setscriptablepartstate("zombie", "zombie_vision");
  }

  namespace_9d8e359c3b1041e5::giveperksharedfunc("specialty_combat_tracker");
  thread perk_think();
}

function perk_unset() {
  self notify(#"hash_57243602caf8334a");
  thread function_1de45ddcf98192ea();

  if(!isDefined(level.brgametype) || !level.brgametype.var_e1bdd4bbb3dc3e91) {
    self setscriptablepartstate("zombie", "off");
  }

  foreach(mark in self.var_cdde407b656b8600) {
    if(utility::issharedfuncdefined(#"outline", #"outlinedisable")) {
      [[utility::getsharedfunc(#"outline", #"outlinedisable")]](mark.outlineid, mark.ent);
    }
  }

  namespace_9d8e359c3b1041e5::removeperksharedfunc("specialty_combat_tracker");
  self.var_cdde407b656b8600 = undefined;
}

function perk_think() {
  self endon(#"hash_57243602caf8334a");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  bundle = level.perkbundles["specialty_hunter"];
  detectionrange = bundle.var_54ad495c2261bd12;
  var_29600282bf0b05ed = bundle.var_cd2ba0a6d74bc489;
  self.var_cdde407b656b8600 = [];
  assert(utility::issharedfuncdefined(#"outline", #"outlineenableforplayer"), "<dev string:x24>");
  assert(utility::issharedfuncdefined(#"outline", #"outlinedisable"), "<dev string:x72>");

  while(true) {
    entsinrange = getplayersandaiarrayinradius(self.origin, detectionrange);

    foreach(ent in entsinrange) {
      id = ent getentitynumber();

      if(isDefined(self.var_cdde407b656b8600[id])) {
        self.var_cdde407b656b8600[id].lastupdate = gettime();
        continue;
      }

      outline_asset = ent.team == self.team ? "jup_zombie_vision_friendly" : "jup_zombie_vision_enemy";
      self.var_cdde407b656b8600[id] = spawnStruct();
      self.var_cdde407b656b8600[id].ent = ent;
      self.var_cdde407b656b8600[id].outlineid = [[utility::getsharedfunc(#"outline", #"outlineenableforplayer")]](ent, self, outline_asset, "level_script");
      self.var_cdde407b656b8600[id].lastupdate = gettime();
    }

    foreach(index, mark in self.var_cdde407b656b8600) {
      if(mark.lastupdate < gettime() - var_29600282bf0b05ed) {
        [[utility::getsharedfunc(#"outline", #"outlinedisable")]](mark.outlineid, mark.ent);
        self.var_cdde407b656b8600[index] = undefined;
      }
    }

    wait 0.25;
  }
}

function function_1de45ddcf98192ea() {
  self endon(#"hash_8a07231987a2cf13");
  self endon(#"death_or_disconnect");
  wait 1;
  utility::callsharedfunc(#"battlerage", #"resumevisionsets");
  self.var_204294373302d750 = undefined;

  if(utility::issharedfuncdefined(#"gametype", #"hash_beaafbecbd34bbc1")) {
    thread utility::callsharedfunc(#"gametype", #"hash_beaafbecbd34bbc1");
    return;
  }

  vision_utility::function_6cb9d8e0202ee81("hms_test_zombie", 1);
}