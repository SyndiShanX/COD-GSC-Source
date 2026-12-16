/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_57ac6bb18662ff27.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_5560f3066718e34c;
#using script_6802bb17a0c535f3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_bd3883c2429739f5;

function autoexec register_init() {
  aar_tracking::function_e32d863f90d794a1(#"hash_f2856e33eedc6428", &function_9e5d91a08899034);
  utility::registersharedfunc(#"hash_f2856e33eedc6428", #"hash_5857fd52a524d715", &function_e3849c13db42e92a);
}

function private function_9e5d91a08899034(aar_tracking_ref) {
  if(level.gametypebundle.var_b8748c0cba9a9623 == #"versus_ai") {
    callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
    callback::add(#"game_ended", &on_game_ended);
  }
}

function private function_e3849c13db42e92a(var_eadb663a1292c9e8, var_d353b11a6282b0d8 = 1) {
  if(!isDefined(level.var_a4dd5273b76df16d)) {
    level.var_a4dd5273b76df16d = [];
  }

  level.var_a4dd5273b76df16d[var_eadb663a1292c9e8] = var_d353b11a6282b0d8;
}

function private function_8c5e06ee1e60aeb7(params) {
  if(isPlayer(params.eattacker)) {
    params.eattacker track_elimination(params.sweapon, istrue(self.last_dmg_struct.biscritical));
  }
}

function private function_43fef757978b336b(weaponobj) {
  if(!isDefined(weaponobj)) {
    return 0;
  }

  if(weaponobj.basenamehash && isDefined(level.var_a4dd5273b76df16d[weaponobj.basenamehash])) {
    return level.var_a4dd5273b76df16d[weaponobj.basenamehash];
  }

  iskillstreakweaponfunc = level.sharedfuncs[#"killstreak"][#"iskillstreakweapon"];

  if(isDefined(iskillstreakweaponfunc) && self[[iskillstreakweaponfunc]](weaponobj.basename)) {
    return 0;
  }

  isbulletweaponfunc = level.sharedfuncs[#"weapons"][#"isbulletweapon"];

  if(isDefined(isbulletweaponfunc) && self[[isbulletweaponfunc]](weaponobj)) {
    return 1;
  }

  if(weapon_utility::function_186e07887b6bbeb1(weaponobj)) {
    return 1;
  }

  if(weaponobj.ismelee) {
    return 1;
  }

  return 0;
}

function private track_elimination(weaponobj, iscritical) {
  var_68c0794db78b3724 = self.pers[#"hash_7d015fca55bb5c7"];

  if(!isDefined(var_68c0794db78b3724)) {
    self.pers[#"hash_7d015fca55bb5c7"] = spawnStruct();
    var_68c0794db78b3724 = self.pers[#"hash_7d015fca55bb5c7"];
  }

  if(!isDefined(var_68c0794db78b3724.weaponstats)) {
    var_68c0794db78b3724.weaponstats = [];
  }

  if(function_43fef757978b336b(weaponobj)) {
    attacker_weapon_stats = var_68c0794db78b3724.weaponstats[weaponobj.basename];

    if(!isDefined(attacker_weapon_stats)) {
      var_68c0794db78b3724.weaponstats[weaponobj.basename] = {
        #blueprintid: getweaponvariantindex(weaponobj), #rarity: 0, #PAPlvl: 0, #var_2b26ae69b9f6c39b: 0, #var_ef4475d810a1ca18: 0, #elims: 1
      };
      attacker_weapon_stats = var_68c0794db78b3724.weaponstats[weaponobj.basename];
    } else {
      attacker_weapon_stats.elims++;
    }

    var_951c89546ec50477 = namespace_9d8e359c3b1041e5::function_1d4087075103b248(weaponobj);

    if(var_951c89546ec50477) {
      attacker_weapon_stats.var_2b26ae69b9f6c39b++;

      if(var_951c89546ec50477 > attacker_weapon_stats.PAPlvl) {
        attacker_weapon_stats.PAPlvl = var_951c89546ec50477;
      }
    }

    if(iscritical) {
      attacker_weapon_stats.var_ef4475d810a1ca18++;
    }

    rarity = namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(weaponobj);

    if(rarity > attacker_weapon_stats.rarity) {
      attacker_weapon_stats.rarity = rarity;
    }
  }
}

function function_c588b98a77b1e36a(player, var_6f9b00680ed002d8) {
  if(!isDefined(player)) {
    return;
  }

  var_a6c2f49fda86a8d6 = "none";
  var_2b3dc51ef312a65e = 0;
  var_5a9f5207843e2015 = 0;
  var_70a41f09fefc93 = 0;
  var_33dd1720a5eb54bb = 0;
  var_992769da1fcb6f42 = player.pers[#"hash_7d015fca55bb5c7"].weaponstats;

  if(isDefined(var_992769da1fcb6f42)) {
    foreach(weaponname, weaponstats in var_992769da1fcb6f42) {
      if(!(isDefined(weaponstats.elims) && isDefined(weaponstats.var_ef4475d810a1ca18))) {
        continue;
      }

      if(!isDefined(var_a6c2f49fda86a8d6) || weaponstats.elims > var_5a9f5207843e2015 || weaponstats.elims == var_5a9f5207843e2015 && var_33dd1720a5eb54bb < weaponstats.var_ef4475d810a1ca18) {
        var_a6c2f49fda86a8d6 = weaponname;
        var_2b3dc51ef312a65e = weaponstats.PAPlvl ?? 0;
        var_5a9f5207843e2015 = weaponstats.elims ?? 0;
        var_70a41f09fefc93 = weaponstats.var_2b26ae69b9f6c39b ?? 0;
        var_33dd1720a5eb54bb = weaponstats.var_ef4475d810a1ca18 ?? 0;
        var_fa3bcdf51e8bd366 = weaponstats.blueprintid ?? 0;
      }
    }
  }

  player setplayerdata(var_6f9b00680ed002d8, "aarData", "deadliestWeaponData", "eliminations", var_5a9f5207843e2015 ?? 0);
  player setplayerdata(var_6f9b00680ed002d8, "aarData", "deadliestWeaponData", "eliminationsPAP", var_70a41f09fefc93 ?? 0);
  player setplayerdata(var_6f9b00680ed002d8, "aarData", "deadliestWeaponData", "criticalKills", var_33dd1720a5eb54bb ?? 0);
  player setplayerdata(var_6f9b00680ed002d8, "aarData", "deadliestWeaponData", "PAPlvl", var_2b3dc51ef312a65e ?? 0);
  player setplayerdata(var_6f9b00680ed002d8, "aarData", "deadliestWeaponData", "ref", getxhash(var_a6c2f49fda86a8d6 ?? "none"));
  player setplayerdata(var_6f9b00680ed002d8, "aarData", "deadliestWeaponData", "blueprintID", var_fa3bcdf51e8bd366 ?? 0);
}

function private on_game_ended(params) {
  var_6f9b00680ed002d8 = level.var_6f9b00680ed002d8;

  foreach(player in level.players) {
    function_c588b98a77b1e36a(player, var_6f9b00680ed002d8);
  }
}