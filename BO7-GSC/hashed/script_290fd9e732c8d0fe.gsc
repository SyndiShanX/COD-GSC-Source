/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_290fd9e732c8d0fe.gsc
**********************************************/

#using script_5560f3066718e34c;
#using script_6802bb17a0c535f3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace namespace_a6c2f49fda86a8d6;

function autoexec register_init() {
  aar_tracking::function_e32d863f90d794a1(#"hash_c4824367eeac11", &function_9e5d91a08899034);
  utility::registersharedfunc(#"deadliestweapon", #"hash_a4f0254e8a3abe2a", &function_e7d37acbb04dea77);
}

function private function_9e5d91a08899034(aar_tracking_ref) {
  if(level.gametypebundle.var_b8748c0cba9a9623 == #"versus_player") {
    if(level.gamemodebundle.var_2fc669d4ccb1f63e) {
      callback::add(#"hash_eb54ccc016130a88", &track_elimination);
    } else {
      callback::add(#"player_death", &function_312d3927e98180ca);
    }

    callback::add(#"player_death", &player_killed);
    callback::add(#"game_ended", &on_game_ended);
    callback::add(#"player_disconnect", &on_player_disconnected);

    if(level.gamemodebundle.var_2fc669d4ccb1f63e) {
      callback::add(#"elimination_assist", &track_elimination);
    }
  }
}

function private player_killed(params) {
  if(flags::gameflagexists("prematch_done") && !flags::gameflag("prematch_done")) {
    return;
  }

  victim = self;
  var_73275236360bd4d1 = victim.pers[#"hash_7d015fca55bb5c7"];

  if(!isDefined(var_73275236360bd4d1)) {
    victim.pers[#"hash_7d015fca55bb5c7"] = {};
    var_73275236360bd4d1 = victim.pers[#"hash_7d015fca55bb5c7"];
  }

  if(!isDefined(var_73275236360bd4d1.weaponstats)) {
    var_73275236360bd4d1.weaponstats = [];
  }

  var_42934f3597b9c261 = victim.lastweaponobj;

  if(level.var_816b62bfa4ae6207[var_42934f3597b9c261.basenamehash ?? #"hash_2db1ec1962f1dc38"] ?? function_43fef757978b336b(var_42934f3597b9c261)) {
    var_23420ae7f1087fd9 = var_73275236360bd4d1.weaponstats[var_42934f3597b9c261.basename];

    if(!isDefined(var_23420ae7f1087fd9)) {
      var_73275236360bd4d1.weaponstats[var_42934f3597b9c261.basename] = {
        #deaths: 1
      };
    } else {
      if(!isDefined(var_23420ae7f1087fd9.deaths)) {
        var_23420ae7f1087fd9.deaths = 0;
      }

      var_23420ae7f1087fd9.deaths++;
    }

    if(getdvarint(@ "hash_b9556075191d1405", 0)) {
      logstring("deadliest_weapon::player_killed - victim (" + victim.name + ") killed while holding " + var_42934f3597b9c261.basename);
    }
  }
}

function private function_43fef757978b336b(weaponobj) {
  if(level.var_816b62bfa4ae6207.size > 300) {
    level.var_816b62bfa4ae6207 = [];
  }

  var_76d695161fa6efcd = function_92f2408881e05645(weaponobj);
  level.var_816b62bfa4ae6207[weaponobj.basenamehash ?? #"hash_2db1ec1962f1dc38"] = var_76d695161fa6efcd;
  return var_76d695161fa6efcd;
}

function private function_92f2408881e05645(weaponobj) {
  if(!isDefined(weaponobj)) {
    return false;
  }

  iskillstreakweaponfunc = level.sharedfuncs[#"killstreak"][#"iskillstreakweapon"];

  if(isDefined(iskillstreakweaponfunc) && self[[iskillstreakweaponfunc]](weaponobj)) {
    return false;
  }

  isbulletweaponfunc = level.sharedfuncs[#"weapons"][#"isbulletweapon"];

  if(isDefined(isbulletweaponfunc) && self[[isbulletweaponfunc]](weaponobj)) {
    return true;
  }

  if(weapon_utility::function_186e07887b6bbeb1(weaponobj)) {
    return true;
  }

  if(weaponobj.ismelee) {
    return true;
  }

  return false;
}

function private function_312d3927e98180ca(params) {
  victim = self;

  if(isPlayer(params.attacker)) {
    params.attacker track_elimination({
      #victim: victim, #attackerweaponobj: params.objweapon
    });
  }
}

function private track_elimination(params) {
  if(flags::gameflagexists("prematch_done") && !flags::gameflag("prematch_done")) {
    return;
  }

  var_68c0794db78b3724 = self.pers[#"hash_7d015fca55bb5c7"];

  if(!isDefined(var_68c0794db78b3724)) {
    self.pers[#"hash_7d015fca55bb5c7"] = {};
    var_68c0794db78b3724 = self.pers[#"hash_7d015fca55bb5c7"];
  }

  if(!isDefined(var_68c0794db78b3724.weaponstats)) {
    var_68c0794db78b3724.weaponstats = [];
  }

  attacker_weapon = params.attackerweaponobj ?? params.objweapon;

  if(level.var_816b62bfa4ae6207[attacker_weapon.basenamehash ?? #"hash_2db1ec1962f1dc38"] ?? function_43fef757978b336b(attacker_weapon)) {
    attacker_weapon_stats = var_68c0794db78b3724.weaponstats[attacker_weapon.basename];

    if(!isDefined(attacker_weapon_stats)) {
      var_68c0794db78b3724.weaponstats[attacker_weapon.basename] = {
        #blueprintid: getweaponvariantindex(attacker_weapon), #elims: 1
      };
    } else {
      if(!isDefined(attacker_weapon_stats.elims)) {
        attacker_weapon_stats.elims = 0;
      }

      attacker_weapon_stats.elims++;
    }

    if(getdvarint(@ "hash_b9556075191d1405", 0)) {
      logstring("deadliest_weapon::track_elimination - eliminator (" + self.name + ") eliminated " + params.victim.name + " with " + attacker_weapon.basename);
    }
  }
}

function private on_game_ended(params) {
  function_1767f163598647b9();
}

function private on_player_disconnected(params) {
  function_618538ddebb077fc(self);
}

function function_e7d37acbb04dea77(player) {
  if(!isDefined(player)) {
    return;
  }

  function_618538ddebb077fc(player);

  if(level.gamemodebundle.var_2fc669d4ccb1f63e) {
    var_7d284148c7e252c1 = {
      #accuracy: player.var_79fdd123b2914535.var_2c69cdd02aa615a ?? 0, #deaths: player.var_79fdd123b2914535.var_cb69513f6b8e544 ?? 0, #eliminations: player.var_79fdd123b2914535.var_5a9f5207843e2015 ?? 0, #name: player.var_79fdd123b2914535.var_a6c2f49fda86a8d6 ?? #"none"};
  }

  return var_7d284148c7e252c1;
}

function private function_1767f163598647b9() {
  var_166078d287b7fbea = level.sharedfuncs[#"script"][#"hash_ef833ca514caad4b"];

  if(isDefined(var_166078d287b7fbea)) {
    while([[var_166078d287b7fbea]]() < 0.1) {
      wait 0.1;
    }
  }

  foreach(player in level.players) {
    function_618538ddebb077fc(player);
  }
}

function private function_618538ddebb077fc(player) {
  if(level.gamemodebundle.var_2fc669d4ccb1f63e) {
    function_31421a9cf460d8(player);
  }
}

function private function_31421a9cf460d8(player) {
  if(!isDefined(player)) {
    return;
  }

  if(player.var_a69253abe3176935) {
    return;
  }

  player.var_a69253abe3176935 = 1;
  var_6f9b00680ed002d8 = level.var_6f9b00680ed002d8;
  var_a6c2f49fda86a8d6 = #"none";
  var_5a9f5207843e2015 = 0;
  var_cb69513f6b8e544 = 0;
  var_2c69cdd02aa615a = 0;
  var_992769da1fcb6f42 = player.pers[#"hash_7d015fca55bb5c7"].weaponstats;

  if(isDefined(var_992769da1fcb6f42)) {
    foreach(weaponname, weaponstats in var_992769da1fcb6f42) {
      if(!isDefined(weaponstats.elims)) {
        continue;
      }

      if(!isDefined(weaponstats.deaths)) {
        weaponstats.deaths = 0;
      }

      if(!isDefined(var_a6c2f49fda86a8d6) || weaponstats.elims > var_5a9f5207843e2015 || weaponstats.elims == var_5a9f5207843e2015 && var_cb69513f6b8e544 < weaponstats.deaths) {
        var_a6c2f49fda86a8d6 = weaponname;
        var_5a9f5207843e2015 = weaponstats.elims;
        var_cb69513f6b8e544 = weaponstats.deaths;
        var_2c69cdd02aa615a = player.pers["weap_accuracy"][weaponname] ?? 0;
        var_fa3bcdf51e8bd366 = weaponstats.blueprintid ?? 0;
      }
    }
  }

  var_a6c2f49fda86a8d6 = getxhash(var_a6c2f49fda86a8d6);
  player.var_79fdd123b2914535 = {
    #var_2c69cdd02aa615a: var_2c69cdd02aa615a, #var_cb69513f6b8e544: var_cb69513f6b8e544, #var_5a9f5207843e2015: var_5a9f5207843e2015, #var_a6c2f49fda86a8d6: var_a6c2f49fda86a8d6
  };

  if(!player hasplayerdata()) {
    return;
  }

  player setplayerdata(var_6f9b00680ed002d8, #"aardata", #"deadliestweapondata", #"eliminations", var_5a9f5207843e2015);
  player setplayerdata(var_6f9b00680ed002d8, #"aardata", #"deadliestweapondata", #"deaths", var_cb69513f6b8e544);
  player setplayerdata(var_6f9b00680ed002d8, #"aardata", #"deadliestweapondata", #"ref", var_a6c2f49fda86a8d6);
  player setplayerdata(var_6f9b00680ed002d8, #"aardata", #"deadliestweapondata", #"blueprintid", var_fa3bcdf51e8bd366 ?? 0);
}