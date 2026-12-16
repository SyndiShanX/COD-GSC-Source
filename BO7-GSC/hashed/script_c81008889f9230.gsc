/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_c81008889f9230.gsc
********************************************/

#using script_260830c4068c44eb;
#using script_4f9ce8d249a99f4a;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace utility;

function function_3fb3fc187440a507(debug_string) {
  if(!function_bf8f616168e5c57()) {
    return;
  }

  iprintln(debug_string);
}

function function_bf8f616168e5c57() {
  return getdvarint(@ "hash_6d78d3cf7d56cdd5", 0) != 0;
}

function setattackeraccuracy(val) {
  if(isPlayer(self)) {
    function_6f8a0dfa37023879(val);
    return;
  }

  self.attackeraccuracy = val;
}

function function_6f8a0dfa37023879(val) {
  self.scriptedattackeraccuracy = val;

  if(issharedfuncdefined(#"gameskill", #"updateplayerattackeraccuracy")) {
    self[[getsharedfunc(#"gameskill", #"updateplayerattackeraccuracy")]]();
  }
}

function function_554676ed08afdaaa() {
  return "bad_guys";
}

function function_f7fc636d9968f25f() {
  var_4e984481f1c48433 = 1;

  if(getdvarint(@ "hash_4096753656b86302", 0)) {
    var_4e984481f1c48433 = 0;
  }

  if(flag("stealth_spotted") && var_4e984481f1c48433) {
    foreach(guy in level.players) {
      guy setclientomnvar("ui_ai_stealth_edge_glow", 0);
    }

    return;
  }

  sixthsensedebug = getdvarint(@ "hash_3a87475a75de0350") == 1;

  tootherplayer = undefined;

  foreach(num, player in level.var_c01850191d497017) {
    if(!isDefined(player)) {
      level.var_c01850191d497017[num] = undefined;
      break;
    }

    if(player.ignoreme || player.notarget) {
      continue;
    }

    player.process = 0;
    sightmask = 0;
    spottedmask = 0;
    playerpos = player getEye();
    playerteam = player.team;
    playeraim = anglesToForward(player getplayerangles());

    foreach(otherplayer in getaiarray(function_554676ed08afdaaa())) {
      if(player.process >= 25) {
        player.process = 0;
        waitframe();
      }

      if(!isDefined(player)) {
        level.var_c01850191d497017[num] = undefined;
        break;
      }

      if(!isDefined(player.perks["specialty_sixth_sense"]) && !isDefined(player.perks["specialty_ai_stealth_sixth_sense"])) {
        continue;
      }

      if(player.ignoreme || player.notarget) {
        continue;
      }

      if(!player player::isreallyalive()) {
        continue;
      }

      if(!isDefined(otherplayer)) {
        continue;
      }

      if(!isDefined(otherplayer.stealth)) {
        continue;
      }

      if(!otherplayer player::isreallyalive()) {
        continue;
      }

      if(otherplayer.ignoreall) {
        continue;
      }

      if(otherplayer.team == playerteam) {
        continue;
      }

      if(distancesquared(otherplayer.origin, playerpos) > 16000000) {
        continue;
      }

      if(!otherplayer function_16600b0c0a09e263(player)) {
        continue;
      }

      player.process++;

      if(!otherplayer cansee(player)) {
        continue;
      }

      otherplayerpos = otherplayer getEye();
      fromotherplayer = playerpos - otherplayerpos;
      tootherplayer = otherplayerpos - playerpos;
      player.process += 2;
      sightmask |= player function_74b245f6bb518407(otherplayer);

      if(otherplayer function_4d40994d0dcca395() && !isDefined(otherplayer.forcesixthsense)) {
        spottedmask |= player function_74b245f6bb518407(otherplayer);

        if(spottedmask > 0) {
          if(!isDefined(player.var_b34bc39c76afb8d1)) {
            player.var_b34bc39c76afb8d1 = gettime();
          }

          if(gettime() >= player.var_b34bc39c76afb8d1) {
            player.var_b34bc39c76afb8d1 = gettime() + 5000;
          }
        }

        continue;
      }

      if(isDefined(level.var_d9d6499446fa3c56)) {
        dirs = ["left", "right", "lower", "upper"];

        foreach(dir in dirs) {
          active = function_931d96930c6dabc6(dir, sightmask);
          spotted = function_931d96930c6dabc6(dir, spottedmask);
          player function_d6a2b60ad3613a93(dir, active, spotted, sightmask, spottedmask);
          player thread[[level.var_d9d6499446fa3c56]](dir, active, spotted);
        }
      }

      break;
    }

    if(var_4e984481f1c48433) {
      player function_4f4818b82208e469(sightmask);
    }
  }
}

function function_d6a2b60ad3613a93(dir, active, spotted, sightmask, spottedmask) {
  if(sightmask > 0) {
    if(spottedmask == 0 && getstealthdetectstate() != "spotted") {
      if(!isDefined(self.var_cdacaff016f9459f)) {
        self.var_cdacaff016f9459f = gettime();
      }

      if(gettime() >= self.var_cdacaff016f9459f) {
        self.var_cdacaff016f9459f = gettime() + 5000;
        self playlocalsound("ui_stealth_threat_hud_periph_vision");
      }
    }
  }

  if(spottedmask > 0 || spotted || getstealthdetectstate() == "spotted") {
    if(!isDefined(self.var_b34bc39c76afb8d1)) {
      self.var_b34bc39c76afb8d1 = gettime();
    }

    if(gettime() >= self.var_b34bc39c76afb8d1) {
      self.var_b34bc39c76afb8d1 = gettime() + 5000;
    }
  }
}

function function_931d96930c6dabc6(dir, mask) {
  consts = [];

  switch (dir) {
    case #"hash_c9b3133a17a3b2d0":
      consts = [128, 32];
      break;
    case #"hash_96815ce4f2a3dbc5":
      consts = [64, 8];
      break;
    case #"hash_1e6b44ab584b8527":
      consts = [4, 2, 1];
      break;
    case #"hash_c325f7340a63499a":
      consts = [16];
      break;
    default:
      assertmsg("<dev string:x24>" + dir);
      break;
  }

  foreach(constvalue in consts) {
    if(mask &constvalue) {
      return true;
    }
  }

  return false;
}

function _getweapongroup(weapon) {
  if(isweapon(weapon) && isnullweapon(weapon)) {
    return "other";
  }

  if(isstring(weapon) && (weapon == "none" || weapon == "alt_none")) {
    return "other";
  }

  rootname = weapon::getweaponrootname(weapon);
  group = weapon::weapongroupmap(rootname);

  if(!isDefined(group)) {
    if(weapon::iskillstreakweapon(weapon)) {
      group = "killstreak";
    } else {
      group = "other";
    }
  }

  return group;
}

function function_16600b0c0a09e263(player) {
  if(self.juggernaut) {
    return true;
  }

  if(self.unittype == "suicidebomber") {
    return true;
  }

  objweapon = self.weapon;
  weapongroup = _getweapongroup(objweapon);

  switch (weapongroup) {
    case #"hash_bef5ec0b3e197ae":
    case #"hash_47368bc0d2ef1565":
    case #"hash_8af0086b038622b5":
    case #"hash_9d18adab1b65a661":
    case #"hash_ab10f9c080fe4faf":
    case #"hash_c095d67337b1f5a1":
    case #"hash_dd616da0b395a0b0":
      return true;
    case #"hash_16cf6289ab06bd30":
      if(distancesquared(self.origin, player.origin) > 160000) {
        return true;
      }

      break;
  }

  return false;
}

function function_717a96a623c01779() {
  level.var_c01850191d497017 = [];

  while(true) {
    waitframe();
    function_f7fc636d9968f25f();
  }
}

function function_eb7bf654aceb23c5() {
  self.var_d68d3b6a45e6c4d2 = 0;
  self.var_4b5da9b8b957b936 = 0;
  function_4f4818b82208e469(0);
  playernum = self getentitynumber();
  level.var_c01850191d497017[playernum] = self;
}

function function_f63fbae3ac4450a0() {
  function_4f4818b82208e469(0);
  self.var_d68d3b6a45e6c4d2 = undefined;
  self.var_4b5da9b8b957b936 = undefined;
  self.var_c02da463ef0a0358 = undefined;
  self notify(#"removesixthsense");
  playernum = self getentitynumber();
  level.var_c01850191d497017[playernum] = undefined;
}

function function_4f4818b82208e469(sightmask) {
  self setclientomnvar("ui_ai_stealth_edge_glow", sightmask);
}

function function_74b245f6bb518407(enemy) {
  forward = anglesToForward(self getplayerangles());
  forward2d = (forward[0], forward[1], forward[2]);
  forward2d = vectorNormalize(forward2d);
  toenemy = enemy.origin - self.origin;
  toenemy2d = (toenemy[0], toenemy[1], toenemy[2]);
  toenemy2d = vectorNormalize(toenemy2d);
  dot = vectordot(forward2d, toenemy2d);

  if(dot >= 0.92388) {
    return 2;
  }

  if(dot >= 0.5) {
    return (isleft2d(self.origin, forward2d, enemy.origin) ? 4 : 1);
  }

  if(dot >= 0.5) {
    return (isleft2d(self.origin, forward2d, enemy.origin) ? 128 : 64);
  }

  if(dot >= -0.707107) {
    return (isleft2d(self.origin, forward2d, enemy.origin) ? 32 : 8);
  }

  return 16;
}