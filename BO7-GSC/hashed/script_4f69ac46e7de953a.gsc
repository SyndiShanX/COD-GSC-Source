/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4f69ac46e7de953a.gsc
**********************************************/

#using script_124cc8e9fbd972b9;
#using scripts\common\weapon;

#namespace namespace_9f83e1fc3fb8a496;

function function_a2ca0c0d5139a904() {
  self endon(#"disconnect");
  level.var_80179eab175b88f7 = [];

  if(isPlayer(self)) {
    if(isbrgamemode()) {
      function_d0e460a163b93ca9();
    } else if(level.gamemodebundle.aegamemode == "ZM") {
      function_bb92c5e0a133a684();
    } else if(level.gamemodebundle.aegamemode == "OB" || level.gamemodebundle.aegamemode == "WC") {
      function_f5d5c4fc49c12aa8();
    } else {
      function_de679de2e29c43e4();
    }

    function_b27eb5b31365c0c9();
    waitframe();
    function_3e91d2222fa2419f();
  }
}

function private function_b27eb5b31365c0c9() {
  namespace_9d055687ffe7a8f4::function_138547b76fca2153("shotAccuracy");
  self.damagedealt = isDefined(self.pers["damageDealt"]) ? self.pers["damageDealt"] : 0;

  if(!isDefined(self.pers["shotsBulletHit"])) {
    self.pers["shotsBulletHit"] = 0;
  }

  if(!isDefined(self.pers["shotsFired"])) {
    self.pers["shotsFired"] = 0;
  }

  if(!isDefined(self.pers["weap_kills"])) {
    self.pers["weap_kills"] = [];
  }

  if(!isDefined(self.pers["weap_shotFired"])) {
    self.pers["weap_shotFired"] = [];
  }

  if(!isDefined(self.pers["weap_shotHit"])) {
    self.pers["weap_shotHit"] = [];
  }

  if(!isDefined(self.pers["weap_accuracy"])) {
    self.pers["weap_accuracy"] = [];
  }

  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_kills";
  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_accuracy";
}

function private function_de679de2e29c43e4() {
  level.var_bd8514fd3f70e2f1 = 1;
  childthread function_254087da70362771();
  namespace_9d055687ffe7a8f4::function_138547b76fca2153("operatorKills");
  namespace_9d055687ffe7a8f4::function_138547b76fca2153("operatorKD");
  namespace_9d055687ffe7a8f4::function_138547b76fca2153("operatorDeaths");

  if(!isDefined(self.pers["weap_deaths"])) {
    self.pers["weap_deaths"] = [];
  }

  if(!isDefined(self.pers["weap_kdratio"])) {
    self.pers["weap_kdratio"] = [];
  }

  if(!isDefined(self.pers["weap_headShot_count"])) {
    self.pers["weap_headShot_count"] = [];
  }

  if(!isDefined(self.pers["weap_headShot_accuracy"])) {
    self.pers["weap_headShot_accuracy"] = [];
  }

  if(!isDefined(self.pers["weap_damagedealt"])) {
    self.pers["weap_damagedealt"] = [];
  }

  if(!isDefined(self.pers["weap_destruction"])) {
    self.pers["weap_destruction"] = [];
  }

  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_kdratio";
  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_headshot_count";
  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_headshot_accuracy";
  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_damagedealt";
  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_destruction";
}

function private function_d0e460a163b93ca9() {
  level.var_bd8514fd3f70e2f1 = 2;
  namespace_9d055687ffe7a8f4::function_138547b76fca2153("operatorKills");
  namespace_9d055687ffe7a8f4::function_138547b76fca2153("operatorKD");
  namespace_9d055687ffe7a8f4::function_138547b76fca2153("operatorDowns");
  namespace_9d055687ffe7a8f4::function_138547b76fca2153("teamRevive");
  namespace_9d055687ffe7a8f4::function_138547b76fca2153("teamWipe");

  if(!isDefined(self.pers["weap_downs"])) {
    self.pers["weap_downs"] = [];
  }

  if(!isDefined(self.pers["weap_dist"])) {
    self.pers["weap_dist"] = [];
  }

  if(!isDefined(self.pers["weap_longest_dist"])) {
    self.pers["weap_longest_dist"] = [];
  }

  if(!isDefined(self.pers["weap_damagedealt"])) {
    self.pers["weap_damagedealt"] = [];
  }

  if(!isDefined(self.pers["weap_destruction"])) {
    self.pers["weap_destruction"] = [];
  }

  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_downs";
  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_dist";
  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_longest_dist";
  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_damagedealt";
  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_destruction";
}

function private function_bb92c5e0a133a684() {
  level.var_bd8514fd3f70e2f1 = 4;

  if(!isDefined(self.pers["weap_critical_kills"])) {
    self.pers["weap_critical_kills"] = [];
  }

  if(!isDefined(self.pers["weap_critical_accuracy"])) {
    self.pers["weap_critical_accuracy"] = [];
  }

  if(!isDefined(self.pers["weap_special_kills"])) {
    self.pers["weap_special_kills"] = [];
  }

  if(!isDefined(self.pers["weap_ammo_mod_triggered"])) {
    self.pers["weap_ammo_mod_triggered"] = [];
  }

  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_critical_kills";
  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_critical_accuracy";
  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_special_kills";
  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_ammo_mod_triggered";
}

function private function_f5d5c4fc49c12aa8() {
  level.var_bd8514fd3f70e2f1 = 8;

  if(!isDefined(self.pers["weap_special_kills"])) {
    self.pers["weap_special_kills"] = [];
  }

  if(!isDefined(self.pers["weap_critical_kills"])) {
    self.pers["weap_critical_kills"] = [];
  }

  if(!isDefined(self.pers["weap_critical_accuracy"])) {
    self.pers["weap_critical_accuracy"] = [];
  }

  if(!isDefined(self.pers["weap_damagedealt"])) {
    self.pers["weap_damagedealt"] = [];
  }

  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_critical_kills";
  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_critical_accuracy";
  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_special_kills";
  level.var_80179eab175b88f7[level.var_80179eab175b88f7.size] = "weap_damagedealt";
}

function function_383cde919fd850c4(var_3291c43e227488dc, gamemodelist, value = 1, var_324483225be141bb = 1) {
  self endon(#"disconnect");

  if(namespace_9d055687ffe7a8f4::function_ab5801f54c55eee8(gamemodelist)) {
    namespace_9d055687ffe7a8f4::function_c7f73c82e4054e10(var_3291c43e227488dc, "ui_gameplay_telemetry_" + var_3291c43e227488dc, value, var_324483225be141bb);
  }
}

function function_f98fbe3bbb2ed9f1(var_3291c43e227488dc, gamemodelist, value, var_324483225be141bb = 1) {
  self endon(#"disconnect");

  if(namespace_9d055687ffe7a8f4::function_ab5801f54c55eee8(gamemodelist)) {
    namespace_9d055687ffe7a8f4::function_46061476250367dd(var_3291c43e227488dc, "ui_gameplay_telemetry_" + var_3291c43e227488dc, value, var_324483225be141bb);
  }
}

function function_3b8d40426c725ea0(var_3291c43e227488dc, weaponname, gamemodelist, value = 1, var_324483225be141bb = 1) {
  if(namespace_9d055687ffe7a8f4::function_ab5801f54c55eee8(gamemodelist)) {
    var_b976c5a3d69d66ee = namespace_9d055687ffe7a8f4::function_8437da42a22966b4(weaponname);

    if(var_b976c5a3d69d66ee) {
      namespace_9d055687ffe7a8f4::function_272e03c2ab47fa34(var_3291c43e227488dc, weaponname, var_b976c5a3d69d66ee + var_3291c43e227488dc, value, var_324483225be141bb);
    }
  }
}

function function_83a6a8db9fcbb065(var_3291c43e227488dc, weaponname, gamemodelist, value, var_324483225be141bb = 1) {
  if(namespace_9d055687ffe7a8f4::function_ab5801f54c55eee8(gamemodelist)) {
    var_b976c5a3d69d66ee = namespace_9d055687ffe7a8f4::function_8437da42a22966b4(weaponname);

    if(var_b976c5a3d69d66ee) {
      namespace_9d055687ffe7a8f4::function_aa2d78134e623dd9(var_3291c43e227488dc, weaponname, var_b976c5a3d69d66ee + var_3291c43e227488dc, value, var_324483225be141bb);
    }
  }
}

function function_42040e5fa41218b3(var_7e2e012bec81f493, weaponname = undefined) {
  self endon(#"disconnect");
  substrings = strtok(var_7e2e012bec81f493, "_");

  if(substrings[0] == "weap") {
    return (self.pers[var_7e2e012bec81f493][weaponname] ?? 0);
  }

  return self.pers[var_7e2e012bec81f493] ?? 0;
}

function private function_254087da70362771() {
  self notify(#"hash_b56479236d7f8cd");
  self endon(#"hash_b56479236d7f8cd");
  level endon(#"game_ended");

  if(!namespace_9d055687ffe7a8f4::function_ab5801f54c55eee8(1)) {
    return;
  }

  while(true) {
    spm = namespace_9d055687ffe7a8f4::function_8f71c8ffb480ebc3();
    function_f98fbe3bbb2ed9f1("inStatSPM", 1, spm);
    wait 1;
  }
}

function function_10952c3c9a272c6d(current_weapon, gamemodes) {
  if(!namespace_9d055687ffe7a8f4::function_ab5801f54c55eee8(gamemodes)) {
    return;
  }

  if(!isDefined(self.var_ee97b24db8ffccaa)) {
    self.var_ee97b24db8ffccaa = 0;
  }

  var_dfcb452d77391058 = self.var_6383d93366491c31 ?? undefined;
  weapon_index = getweaponindex(current_weapon);
  weaponname = current_weapon.basename;
  var_66f3995da505944e = self.pers["weap_kills"][weaponname] ?? 0;

  if(var_dfcb452d77391058 == weapon_index) {
    self.var_ee97b24db8ffccaa = var_66f3995da505944e;
  } else if(self.var_ee97b24db8ffccaa < var_66f3995da505944e) {
    self.var_ee97b24db8ffccaa = var_66f3995da505944e;
    self.var_6f07c4187e8e3a06 = current_weapon;
    self.var_74281cfd6d423260 = weapon::getweaponlootid(current_weapon);
  } else {
    return;
  }

  self setclientomnvar("ui_gameplay_telemetry_weap_most_kills", self.var_74281cfd6d423260);
}

function function_318b3726867c0e81(current_weapon, gamemodes) {
  if(!namespace_9d055687ffe7a8f4::function_ab5801f54c55eee8(gamemodes)) {
    return;
  }

  if(!isDefined(self.var_152ae313ad2ff742)) {
    self.var_152ae313ad2ff742 = 0;
  }

  var_dfcb452d77391058 = self.var_fdcf6fb7ad71b079 ?? undefined;
  weapon_index = getweaponindex(current_weapon);
  weaponname = current_weapon.basename;
  var_8f5861ce07bed455 = self.pers["weap_damagedealt"][weaponname] ?? 0;

  if(var_dfcb452d77391058 == weapon_index) {
    self.var_152ae313ad2ff742 = var_8f5861ce07bed455;
  } else if(var_8f5861ce07bed455 > self.var_152ae313ad2ff742) {
    self.var_152ae313ad2ff742 = var_8f5861ce07bed455;
    self.var_cdc77dd39cc1462e = current_weapon;
    self.var_f140eb6184081808 = weapon::getweaponlootid(current_weapon);
  } else {
    return;
  }

  self setclientomnvar("ui_gameplay_telemetry_weapon_most_damage", self.var_f140eb6184081808);
}

function function_3e91d2222fa2419f(isendgame = 0, var_ee77eec8c032a41f) {
  if(!namespace_9d055687ffe7a8f4::function_f78eef1203724422()) {
    return;
  }

  if(!var_ee77eec8c032a41f) {
    namespace_9d055687ffe7a8f4::function_36707ddf39464a70();
  }

  var_d1ff7666896ef426 = namespace_9d055687ffe7a8f4::function_7e422cf7672bb058(isendgame);

  foreach(var_d82fed4d9105376 in level.var_80179eab175b88f7) {
    namespace_9d055687ffe7a8f4::function_393d5636f0bd5c27(var_d82fed4d9105376, var_d1ff7666896ef426);
  }
}