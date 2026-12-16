/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_41ca196ee82fad4.gsc
*********************************************/

#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace sat_achievements;

function autoexec preinit() {
  if(level.gamemodebundle.achievementcontext == #"hash_7d59253a5aa3a366") {
    function_e76eb29b5e689479();
  }

  level.var_69fd3ca03eb4781e = throttle::throttle_initialize("sat_achievements", 2);
}

function function_e76eb29b5e689479() {
  callback::add(#"hash_6c71d319dc089c27", &function_4097242dc269636e);
}

function function_e3b9dbbabcedac0a() {
  callback::remove(#"hash_6c71d319dc089c27", &function_4097242dc269636e);
}

function private function_4097242dc269636e(params) {
  event = params.event;

  switch (event) {
    case #"hash_44cee0689be43248":
      onelimination(params);
      break;
    case #"hash_1f36538689dd6873":
      onkill(params);
      break;
    case #"hash_f4d99b390951bb60":
      function_b5ebf85e0f8deb3d(params);
      break;
    case #"hash_b27ed98fe637ac9b":
      ongameendmp(params);
      break;
    case #"hash_cda961d5172beeff":
      function_6c412555494241f(params);
      break;
    case #"hash_6384fbdc954622f3":
      function_770a3245106180a8(params);
      break;
    case #"hash_5e8d5a51375fafdb":
      function_f56cc326196bc3b8(params);
      break;
    case #"hash_1715046d02dc7713":
      onkillstreakdestroyed(params);
      break;
    case #"hash_47ff65c901bd4d04":
      function_262a4cda88e17e71(params);
      break;
    case #"on_ai_killed":
      function_56654cd020a2788f(params);
      break;
    case #"hash_26b81ca74d58f961":
      function_5045ac60c067cd2d(params);
      break;
    case #"zm_mq_quest_complete":
      function_72596495ce0cf3b6(params);
      break;
    case #"zm_sq_quest_complete":
      function_6cadbc193a63e700(params);
      break;
    case #"hash_21ab6a527074440":
      function_32f61203212db625(params);
      break;
    case #"hash_de82c9f3af2aef6e":
      function_89dedee6aef63ffd(params);
      break;
    case #"hash_8202d0016fc358bc":
      function_2cc0248bd9302971(params);
      break;
    case #"hash_8b56ff2486a9569f":
      function_8011a799f03be048(params);
      break;
    case #"hash_338b25337d7e0281":
      function_32a4c646b5b6512e(params);
      break;
    case #"hash_99edec2fa59480a2":
      function_481f3bcefb448335(params);
      break;
    case #"hash_5a10347d25f1082c":
      function_b9d8de7fe45b87e6(params);
      break;
    case #"hash_f806b55b771c5da0":
      function_bc933051d1b6fb95(params);
      break;
    case #"hash_57a7e5817efb1d97":
      function_1078adcc99249e6f(params);
      break;
    default:
      break;
  }
}

function private onkill(params) {
  player = params.attacker;

  if(level.gamemodebundle.aegamemode == "ZM") {
    return;
  }

  if(!function_d105e100bc8affcf(player)) {
    return;
  }

  if(player.var_c36e159445e2a48b == 3) {
    player function_1105733d932ce839("sat_mp_legitimatestrategy", 1);
  }

  if(params.var_6c2c150894af98a9.var_b65dc803e336d8b6 && params.isprimary) {
    player function_1105733d932ce839("sat_mp_freshmoves", 1);
  }

  if(params.objweapon.basenamehash == % "sat_ks_sniper_briefcase_mp" && player.var_e64aa564a427a800 == 3) {
    player function_1105733d932ce839("sat_mp_farsight", 1);
  }

  onelimination(params);
}

function private function_b5ebf85e0f8deb3d(params) {
  player = params.attacker;

  if(!function_d105e100bc8affcf(player)) {
    return;
  }

  progress = player function_8ede130f867b0ec4(#"achievements", #"archenemy", 1);
  player function_1105733d932ce839("sat_mp_archenemy", progress);
}

function private onelimination(params) {
  player = params.attacker;

  if(!function_d105e100bc8affcf(player)) {
    return;
  }

  if(player.var_c7f9996ef2343f2a) {
    progress = player function_8ede130f867b0ec4(#"achievements", #"perfected", 1);
    player function_1105733d932ce839("sat_mp_perfected", progress);
  }

  progress = player function_8ede130f867b0ec4(#"achievements", #"destroyer", 1);
  player function_1105733d932ce839("sat_mp_destroyer", progress);
}

function private ongameendmp(params) {
  winner = params.winner;

  if(!isDefined(winner)) {
    return;
  }

  if(!level.teambased) {
    if(isarray(winner)) {
      foreach(win in winner) {
        if(function_d105e100bc8affcf(win)) {
          progress = win function_8ede130f867b0ec4(#"achievements", #"frontlineoffensive", 1);
          win function_1105733d932ce839("sat_mp_frontlineoffensive", progress);
        }
      }
    } else if(function_d105e100bc8affcf(winner)) {
      progress = winner function_8ede130f867b0ec4(#"achievements", #"frontlineoffensive", 1);
      winner function_1105733d932ce839("sat_mp_frontlineoffensive", progress);
    }

    return;
  }

  for(i = 0; i < level.players.size; i++) {
    player = level.players[i];

    if(!function_d105e100bc8affcf(player)) {
      continue;
    }

    if(player.pers["team"] == winner) {
      progress = player function_8ede130f867b0ec4(#"achievements", #"frontlineoffensive", 1);
      player function_1105733d932ce839("sat_mp_frontlineoffensive", progress);
    }
  }
}

function private function_6c412555494241f(params) {
  potgscene = params.potgscene;

  if(function_d105e100bc8affcf(potgscene.primaryentity)) {
    player = potgscene.primaryentity;
    progress = player function_8ede130f867b0ec4(#"achievements", #"glamorshot", 1);
    player function_1105733d932ce839("sat_mp_glamorshot", progress);
  }
}

function private function_770a3245106180a8(params) {
  if(level.gamemodebundle.aegamemode == "ZM" || level.gamemodebundle.aegamemode == "WC") {
    return;
  }

  player = params.player;

  if(function_d105e100bc8affcf(player)) {
    progress = player function_8ede130f867b0ec4(#"achievements", #"callingforbackup", 1);
    player function_1105733d932ce839("sat_mp_callingforbackup", progress);
  }
}

function private onkillstreakdestroyed(params) {
  player = params.player;

  if(!function_d105e100bc8affcf(player)) {
    return;
  }

  weapon = params.weapon;

  if(weapon.basenamehash == % "sat_smart_seeker_projectile" || weapon.basenamehash == % "sat_smart_seeker_projectile_distant_targets") {
    function_1e635a79ab115680(player);
  }
}

function private function_f56cc326196bc3b8(params) {
  player = params.player;

  if(!function_d105e100bc8affcf(player)) {
    return;
  }

  inflictor = params.inflictor;

  if(inflictor.weapon_object.basenamehash == % "sat_smart_seeker_projectile" || inflictor.weapon_object.basenamehash == % "sat_smart_seeker_projectile_distant_targets") {
    function_1e635a79ab115680(player);
  }
}

function private function_262a4cda88e17e71(params) {
  attacker = params.attacker;
  victim = params.victim;
  equipment = params.equipment;

  if(equipment && equipment.equipmentref == "equip_dart_mark_zero" && equipment.var_ec2a7a632e045ea6) {
    if(distancesquared(attacker.origin, victim.origin) >= 1395000) {
      attacker function_1105733d932ce839("sat_mp_pathfinder", 1);
    }
  }
}

function private function_8011a799f03be048(params) {
  assert(isstring(params.var_b321eb6cdb8168ba));
  assert(isPlayer(params.player));
  params.player giveachievement(params.var_b321eb6cdb8168ba);
}

function private function_72596495ce0cf3b6(params) {
  a_players = params.var_be82617e5e8087bd ?? level.players;

  foreach(player in a_players) {
    if(!function_d105e100bc8affcf(player)) {
      continue;
    }

    if(params.questname == #"zm_sat_firefly_mq") {
      player function_1105733d932ce839("sat_zm_dusttodust", 1);
      logstring("====SAT ACHIEVEMENT " + "sat_zm_dusttodust" + " PROGRESS FOR " + player.name + ": " + 1);
    }
  }
}

function private function_6cadbc193a63e700(params) {
  a_players = params.var_be82617e5e8087bd ?? level.players;

  foreach(player in a_players) {
    if(!function_d105e100bc8affcf(player)) {
      continue;
    }

    if(params.questname == #"zm_sat_firefly_dmps_ee") {
      player function_1105733d932ce839("sat_zm_goodsoldiers", 1);
      logstring("====SAT ACHIEVEMENT " + "sat_zm_goodsoldiers" + " PROGRESS FOR " + player.name + ": " + 1);
      continue;
    }

    if(params.questname == #"zm_sat_firefly_slorpy_quest" && isDefined(params.perk)) {
      var_3855921db69dece1 = level.sharedfuncs[#"player"][#"getplayerdata"];
      var_36678a5af3ec5595 = level.sharedfuncs[#"player"][#"setplayerdata"];
      var_d910b25f9454e612 = 0;
      var_c273d80297afa9b6 = undefined;

      switch (params.perk) {
        case #"hash_4485ea5afc8ef4ec":
          var_c273d80297afa9b6 = #"hash_6dcfb8613be32e82";
          break;
        case #"hash_5b88c6956390309e":
          var_c273d80297afa9b6 = #"hash_50091e34fcd341fc";
          break;
        case #"hash_8ce81fd37af3e66b":
          var_c273d80297afa9b6 = #"hash_7a67e99930866e59";
          break;
        case #"hash_47874f94af82bbae":
          var_c273d80297afa9b6 = #"hash_7c5e19efee6247a7";
          break;
      }

      player builtin[[var_36678a5af3ec5595]](level.var_cd0f81c4b3df62f7, #"achievements", var_c273d80297afa9b6, 1);

      if(player builtin[[var_3855921db69dece1]](level.var_cd0f81c4b3df62f7, #"achievements", #"hash_6dcfb8613be32e82")) {
        var_d910b25f9454e612++;
      }

      if(player builtin[[var_3855921db69dece1]](level.var_cd0f81c4b3df62f7, #"achievements", #"hash_50091e34fcd341fc")) {
        var_d910b25f9454e612++;
      }

      if(player builtin[[var_3855921db69dece1]](level.var_cd0f81c4b3df62f7, #"achievements", #"hash_7a67e99930866e59")) {
        var_d910b25f9454e612++;
      }

      if(player builtin[[var_3855921db69dece1]](level.var_cd0f81c4b3df62f7, #"achievements", #"hash_7c5e19efee6247a7")) {
        var_d910b25f9454e612++;
      }

      player function_1105733d932ce839("sat_zm_mixologist", var_d910b25f9454e612);
      logstring("====SAT ACHIEVEMENT " + "sat_zm_mixologist" + " PROGRESS FOR " + player.name + ": " + var_d910b25f9454e612);
    }
  }
}

function private function_32f61203212db625(params) {
  if(getxhash(level.gametype) == #"zm_rb_survival" || getxhash(level.gametype) == #"zm_rb_r_mod_survival") {
    if(params.roundnumber <= 2 || utility::callsharedfunc(#"zombie", #"hash_8b52dcc4e869e5e5")) {
      foreach(player in level.players) {
        player.var_ca89751c44ed34b0 = 1;
      }
    }

    if(params.roundnumber >= 30) {
      foreach(player in level.players) {
        if(!function_d105e100bc8affcf(player) || !player.var_ca89751c44ed34b0) {
          continue;
        }

        player function_1105733d932ce839("sat_zm_survivalfittest", 1);
        logstring("====SAT ACHIEVEMENT " + "sat_zm_survivalfittest" + " PROGRESS FOR " + player.name + ": " + 1);
      }
    }
  }
}

function function_89dedee6aef63ffd(params) {
  player = self;

  if(!function_d105e100bc8affcf(player)) {
    return;
  }

  if(!isDefined(player.var_421d73548796d387)) {
    player.var_421d73548796d387 = 0;
  }

  player.var_421d73548796d387++;
  player function_1105733d932ce839("sat_zm_chewonthis", player.var_421d73548796d387);
  logstring("====SAT ACHIEVEMENT " + "sat_zm_chewonthis" + " PROGRESS FOR " + player.name + ": " + player.var_421d73548796d387);
}

function private function_2cc0248bd9302971(params) {
  if(params.var_a25e386bdb2778a >= 4 && !level.var_af6ac0182161b54e) {
    foreach(player in level.players) {
      if(!function_d105e100bc8affcf(player)) {
        continue;
      }

      player function_1105733d932ce839("sat_zm_youlikeupgrades", 1);
      logstring("====SAT ACHIEVEMENT " + "sat_zm_youlikeupgrades" + " PROGRESS FOR " + player.name + ": " + 1);
    }
  }
}

function private function_bc933051d1b6fb95(params) {
  player = params.player;

  if(!function_d105e100bc8affcf(player)) {
    return;
  }

  powertier = params.powertier;

  if(!powertier || powertier < 61) {
    return;
  }

  player function_1105733d932ce839("sat_wc_turbocharged", 1);
  logstring("====SAT ACHIEVEMENT " + "sat_wc_turbocharged" + " PROGRESS FOR " + player.name + ": " + 1);
}

function private function_1078adcc99249e6f(params) {
  player = params.player;

  if(!function_d105e100bc8affcf(player)) {
    return;
  }

  regiondifficulty = params.regiondifficulty;

  if(regiondifficulty != "difficulty_darkaether") {
    return;
  }

  progress = player function_8ede130f867b0ec4(#"achievements", #"hash_568db61cc7e1ab66", 1);
  player function_1105733d932ce839("sat_wc_complete10assignments", progress);
  logstring("====SAT ACHIEVEMENT " + "sat_wc_complete10assignments" + " PROGRESS FOR " + player.name + ": " + progress);
}

function private function_b9d8de7fe45b87e6(params) {
  player = params.player;

  if(!function_d105e100bc8affcf(player)) {
    return;
  }

  distancemeter = params.distancemeter;

  if(distancemeter < 800) {
    return;
  }

  player function_1105733d932ce839("sat_wc_glide800m", 1);
  logstring("====SAT ACHIEVEMENT " + "sat_wc_glide800m" + " PROGRESS FOR " + player.name + ": " + 1);
}

function private function_481f3bcefb448335(params) {
  player = params.player;

  if(!function_d105e100bc8affcf(player)) {
    return;
  }

  progress = params.var_ffc5536b7d66d3b3;
  player function_1105733d932ce839("sat_wc_loremaster", progress);
  logstring("====SAT ACHIEVEMENT " + "sat_wc_loremaster" + " PROGRESS FOR " + player.name + ": " + progress);
}

function private function_56654cd020a2788f(params) {
  if(isPlayer(params.eattacker.var_bd22ba6c600a23a3)) {
    player = params.eattacker.var_bd22ba6c600a23a3;
  } else if(isPlayer(params.eattacker.owner)) {
    player = params.eattacker.owner;
  } else if(isPlayer(params.eattacker)) {
    player = params.eattacker;
  }

  if(!isPlayer(player)) {
    return;
  }

  if(!isagent(self)) {
    return;
  }

  if(!function_d105e100bc8affcf(player)) {
    logstring("====SAT ACHIEVEMENT Achievements are somehow disabled for player " + player.name + " so no agent kill-based achievements are being tracked");
    return;
  }

  if(level.gamemodebundle.aegamemode == "ZM") {
    if(player.var_e39ecdb6e8092826 && isDefined(player.var_ffc19da7b9004b02) && arraycontains(player.var_ffc19da7b9004b02, self)) {
      player thread function_c49f19cd02ca79fa("sat_zm_yoursoulismine", 1, #"hash_b3af697bc851af83");
    }

    if(isarray(self.var_57700436ec65d38c)) {
      foreach(assistplayer in self.var_57700436ec65d38c) {
        if(!isPlayer(assistplayer) || assistplayer == player) {
          continue;
        }

        player thread function_c49f19cd02ca79fa("sat_zm_corpseaplenty", 1, #"zm_eliminations");
      }
    }

    player thread function_c49f19cd02ca79fa("sat_zm_corpseaplenty", 1, #"zm_eliminations");

    if(self.aicategory == "elite" && self.var_dd22e69947766504) {
      player thread function_c49f19cd02ca79fa("sat_zm_intesitea", 1);
    }

    if((self.var_2259f0a89be4759f || self.var_282c85074c0691df) && self.last_dmg_struct.biscritical) {
      player thread function_c49f19cd02ca79fa("sat_zm_poisonparadise", 1, #"hash_43e26bdf8be2fcc1");
    }

    if(utility::ent_flag("fw_damage")) {
      player thread function_c49f19cd02ca79fa("sat_zm_enforcedfreedom", 1, #"hash_d93e9bc38723ced4");
    }
  }

  if(level.gamemodebundle.aegamemode == "WC") {
    weapon = params.sweapon;

    if(weapon::function_52f1736c4c1b06d4(weapon)) {
      player thread function_c49f19cd02ca79fa("sat_wc_purveyoroffinegoods", 1, #"hash_c033429ea1310766");
    }
  }
}

function private function_c49f19cd02ca79fa(var_7fbb1b6fdc3285a1, var_f208f4f1a3745e92 = 1, var_ac4e1047711ec2d0) {
  self endon(#"disconnect");
  throttle::throttle_wait_in_queue(level.var_69fd3ca03eb4781e, self);

  if(isDefined(var_ac4e1047711ec2d0)) {
    progress = function_8ede130f867b0ec4(#"achievements", var_ac4e1047711ec2d0, var_f208f4f1a3745e92);
  } else {
    progress = 1;
  }

  self function_1105733d932ce839(var_7fbb1b6fdc3285a1, progress);
  logstring("====SAT ACHIEVEMENT " + var_7fbb1b6fdc3285a1 + " PROGRESS FOR " + self.name + ": " + progress);
}

function private function_5045ac60c067cd2d(params) {
  player = params.player;

  if(function_d105e100bc8affcf(player)) {
    progress = player function_8ede130f867b0ec4(#"achievements", #"decoratedveteran", 1);
    player function_1105733d932ce839("sat_global_decoratedveteran", progress);
  }
}

function private function_1e635a79ab115680(player) {
  if(!isDefined(player.var_dc672a5d2ddc186c)) {
    player.var_dc672a5d2ddc186c = 0;
  }

  player.var_dc672a5d2ddc186c++;

  if(player.var_dc672a5d2ddc186c == 5) {
    player function_1105733d932ce839("sat_mp_notinmyhouse", 1);
  }
}

function function_d105e100bc8affcf(player) {
  if(!isPlayer(player)) {
    return 0;
  }

  if(level.var_1ca6e1d1e2be7825) {
    return 0;
  }

  if(!isDefined(player.var_d105e100bc8affcf)) {
    var_d105e100bc8affcf = level.sharedfuncs[#"player"][#"hash_d65b880897cec134"];

    if(isPlayer(player)) {
      if(isDefined(var_d105e100bc8affcf)) {
        player.var_d105e100bc8affcf = player[[var_d105e100bc8affcf]]();
      } else {
        player.var_d105e100bc8affcf = 0;
      }
    } else {
      return 0;
    }
  }

  return player.var_d105e100bc8affcf;
}

function function_8ede130f867b0ec4(var_e5722437d6d6b780, name, count) {
  currentprogress = 0;
  var_3855921db69dece1 = level.sharedfuncs[#"player"][#"getplayerdata"];
  var_36678a5af3ec5595 = level.sharedfuncs[#"player"][#"setplayerdata"];

  if(isbuiltinmethod(var_3855921db69dece1) && isbuiltinmethod(var_36678a5af3ec5595)) {
    currentprogress = self builtin[[var_3855921db69dece1]](level.var_cd0f81c4b3df62f7, var_e5722437d6d6b780, name);
    currentprogress += count;
    self builtin[[var_36678a5af3ec5595]](level.var_cd0f81c4b3df62f7, var_e5722437d6d6b780, name, currentprogress);
  }

  return currentprogress;
}

function private function_32a4c646b5b6512e(params) {
  player = params.player;
  player function_1105733d932ce839("sat_mp_readyforaction", 1);
}