/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_37d8b0e4df36cd3f.gsc
**********************************************/

#using script_11083f13727030d8;
#using script_2301d27669c5a079;
#using script_629fd7d4479d556d;
#using scripts\common\callbacks;
#using scripts\common\status_effects\status_effects;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\rank;

#namespace events;

function init() {
  level.var_77a4f74d2e0f92b9 = int(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", 0, 0)) ?? 0;
  level.var_536e537c16b0dbe3 = int(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", 0, 1)) ?? 375;
  level.var_b33c429cd4c20868 = int(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", 0, 2)) ?? 1;
  level.var_b944b5394f202d3e = [];
  level.var_b944b5394f202d3e["default"] = 0;
  level.var_bd91396632e13224 = 1;

  if(getdvarint(@ "hash_827c38f8b953c541", 0) == 1) {
    level.var_110f2535c830f34d = &function_edbd362bd835a286;
  }

  level thread onplayerconnect();
  level.var_2365b76f19ea37ea = &function_92b70ecfc2f8e086;
  level callback::add(#"on_ai_killed", &function_d05be27bd12c0d11);
  level callback::add("zombie_score_event", &function_4c4e34f35134f8dd);
  level callback::add("on_round_start", &on_round_start);
  level callback::add("on_round_end", &on_round_end);
  level callback::add("zm_exfil_success", &function_e56b816cb993cd62);
  level callback::add("on_ai_acquire_attractor", &on_ai_acquire_attractor);
  function_52ee8d0788e2dfcb("default", 1);
}

function on_round_start(params) {
  var_c34f5bcaf57ca322 = level.var_6781718da4f78d1c.roundnumber ?? 1;
  function_52ee8d0788e2dfcb("default", var_c34f5bcaf57ca322);
}

function on_round_end(params) {
  var_c34f5bcaf57ca322 = level.var_6781718da4f78d1c.roundnumber ?? 1;

  if(!isDefined(level.var_b2c142ad062b47ec)) {
    level.var_b2c142ad062b47ec = 0;
  }

  if(var_c34f5bcaf57ca322 > level.var_b2c142ad062b47ec) {
    level.var_b2c142ad062b47ec = var_c34f5bcaf57ca322;
  } else {
    return;
  }

  if(var_c34f5bcaf57ca322 % 5 == 0) {
    foreach(player in level.players) {
      if(!isPlayer(player)) {
        continue;
      }

      if(var_c34f5bcaf57ca322 > 20) {
        player points::function_2cbc93cdcd4c0557(#"hash_a6b665a4cef7cada");
        continue;
      }

      if(var_c34f5bcaf57ca322 > 15) {
        player points::function_2cbc93cdcd4c0557(#"hash_5475b90e9ac026d9");
        continue;
      }

      if(var_c34f5bcaf57ca322 > 10) {
        player points::function_2cbc93cdcd4c0557(#"hash_54793c0e9ac33b49");
        continue;
      }

      if(var_c34f5bcaf57ca322 > 5) {
        player points::function_2cbc93cdcd4c0557(#"hash_54793f0e9ac34062");
        continue;
      }

      player points::function_2cbc93cdcd4c0557(#"hash_edae8208dc74fff2");
    }
  }
}

function function_e56b816cb993cd62(params) {
  var_c34f5bcaf57ca322 = level.var_6781718da4f78d1c.roundnumber ?? 1;
  var_957e9d25e3f9e03 = params.var_957e9d25e3f9e03 ?? level.players;

  foreach(player in var_957e9d25e3f9e03) {
    if(!isPlayer(player)) {
      continue;
    }

    if(var_c34f5bcaf57ca322 > 20) {
      player points::function_2cbc93cdcd4c0557(#"hash_192c314ff5fda9fe");
      continue;
    }

    if(var_c34f5bcaf57ca322 == 20) {
      player points::function_2cbc93cdcd4c0557(#"hash_188ab6b725d38f25");
      continue;
    }

    if(var_c34f5bcaf57ca322 >= 15) {
      player points::function_2cbc93cdcd4c0557(#"hash_188e41b725d6b12d");
      continue;
    }

    if(var_c34f5bcaf57ca322 >= 10) {
      player points::function_2cbc93cdcd4c0557(#"hash_188e3cb725d6a8ae");
    }
  }
}

function on_ai_acquire_attractor(params) {
  if(params.target_attractor.var_9bc09bc79f28a18e && isPlayer(params.target_attractor.source.owner)) {
    params.target_attractor.source.owner points::function_2cbc93cdcd4c0557(#"distracted");
  }
}

function function_52ee8d0788e2dfcb(objective, round) {
  if(round > level.var_77a4f74d2e0f92b9) {
    round = level.var_77a4f74d2e0f92b9;
  }

  row = level.var_b944b5394f202d3e[objective] * level.var_77a4f74d2e0f92b9 + round;
  parameters = spawnStruct();
  parameters.objective = tablelookupbyrow("zm/scoreinfo/perroundxp.csv", row, 0);
  parameters.round = tablelookupbyrow("zm/scoreinfo/perroundxp.csv", row, 1);

  if(parameters.objective == objective && int(parameters.round) == round) {
    var_cda8327f0b3e6cbf = float(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", row, 2));
    var_cda8337f0b3e6ef2 = float(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", row, 3));
    var_cda8347f0b3e7125 = float(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", row, 4));
    var_cda82d7f0b3e61c0 = float(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", row, 5));
    var_9707f3b283717725 = float(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", row, 6));
    var_9707f0b28371708c = float(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", row, 7));
    var_9707f1b2837172bf = float(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", row, 8));
    var_9707eeb283716c26 = float(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", row, 9));
    var_aa99cdb0f41ffd4e = int(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", row, 10));
    var_aa99ccb0f41ffb1b = int(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", row, 11));
    var_aa99cbb0f41ff8e8 = int(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", row, 12));
    var_aa99d2b0f420084d = int(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", row, 13));
    var_53ceaba0d7ed9aa6 = float(tablelookupbyrow("zm/scoreinfo/perroundxp.csv", row, 14));
    parameters.scoreevent = [var_cda8327f0b3e6cbf, var_cda8337f0b3e6ef2, var_cda8347f0b3e7125, var_cda82d7f0b3e61c0];
    parameters.weaponxp = [var_9707f3b283717725, var_9707f0b28371708c, var_9707f1b2837172bf, var_9707eeb283716c26];
    parameters.var_f01b6bea089e4b4b = [var_aa99cdb0f41ffd4e, var_aa99ccb0f41ffb1b, var_aa99cbb0f41ff8e8, var_aa99d2b0f420084d];
    parameters.var_53ceaba0d7ed9aa6 = var_53ceaba0d7ed9aa6;
    level.var_caeb00173dfb20f1 = parameters;
  }

  foreach(player in level.players) {
    player.var_8379371012c369d9 = 0;
  }
}

function onplayerconnect() {
  for(;;) {
    level waittill(#"connected", player);
    player.var_8379371012c369d9 = 0;
  }
}

function function_edbd362bd835a286(eventstring) {
  weapon_xp = rank::getscoreinfocategory(eventstring, #"hash_41e5e5c93056da41");

  if(!isDefined(weapon_xp)) {
    return 0;
  }

  var_bd6e26335200f91b = self.var_8379371012c369d9 / level.var_caeb00173dfb20f1.var_f01b6bea089e4b4b[level.players.size - 1];
  var_f5c9d1729859a3bd = 1;

  if(var_bd6e26335200f91b > 1) {
    if(var_bd6e26335200f91b < 1.25) {
      var_f5c9d1729859a3bd *= 0.5;
    } else if(var_bd6e26335200f91b < 1.5) {
      var_f5c9d1729859a3bd *= 0.25;
    } else {
      var_f5c9d1729859a3bd *= 0.1;
    }
  }

  weapon_xp *= level.var_caeb00173dfb20f1.weaponxp[level.players.size - 1];
  weapon_xp *= var_f5c9d1729859a3bd;
  return int(weapon_xp);
}

function private function_7ffc2d7d3ac8440d(var_ee8824f866900fc1) {
  return level.var_399a49f01414bc69[var_ee8824f866900fc1];
}

function function_47dc9b24caa6ae1f(var_5637108e39544d53, var_9b672797eb3d6743) {
  if(!isDefined(var_5637108e39544d53)) {
    if(isagent(self) && self.subclass) {
      assertmsg("<dev string:x24>" + self.subclass + "<dev string:x46>");
    } else {
      assertmsg("<dev string:x56>");
    }

    var_5637108e39544d53 = #"zombie_kia";
  }

  if(var_5637108e39544d53 == #"zombie_kia") {
    var_afdd7c74e32f8475 = hashcat(#"zombie_kia", var_9b672797eb3d6743);
  } else if(var_5637108e39544d53 == #"zombie_kia_special") {
    var_afdd7c74e32f8475 = hashcat(#"zombie_kia_special", var_9b672797eb3d6743);
  } else if(var_5637108e39544d53 == #"zombie_kia_elite") {
    var_afdd7c74e32f8475 = hashcat(#"zombie_kia_elite", var_9b672797eb3d6743);
  } else if(var_5637108e39544d53 == #"hellhound_kia") {
    var_afdd7c74e32f8475 = hashcat(#"hellhound_kia", var_9b672797eb3d6743);
  } else if(var_5637108e39544d53 == #"soldier_kia") {
    var_afdd7c74e32f8475 = hashcat(#"soldier_kia", var_9b672797eb3d6743);
  } else if(var_5637108e39544d53 == #"hash_a7dd56a700330c54") {
    var_afdd7c74e32f8475 = hashcat(#"hash_a7dd56a700330c54", var_9b672797eb3d6743);
  } else if(var_5637108e39544d53 == #"hash_2a7922a73e6eb69") {
    var_afdd7c74e32f8475 = hashcat(#"hash_2a7922a73e6eb69", var_9b672797eb3d6743);
  } else if(var_5637108e39544d53 == #"zombie_kia_mission_kill" || var_5637108e39544d53 == #"zombie_kia_mission_kill_special" || var_5637108e39544d53 == #"zombie_kia_mission_kill_elite") {
    var_afdd7c74e32f8475 = hashcat(var_5637108e39544d53, var_9b672797eb3d6743);
  } else if(var_5637108e39544d53 == #"zombie_kia_melee") {
    var_afdd7c74e32f8475 = hashcat(var_5637108e39544d53, var_9b672797eb3d6743);
  } else if(var_5637108e39544d53 == #"zombie_kia_special_melee") {
    var_afdd7c74e32f8475 = hashcat(var_5637108e39544d53, var_9b672797eb3d6743);
  } else if(var_5637108e39544d53 == #"zombie_kia_elite_melee") {
    var_afdd7c74e32f8475 = hashcat(var_5637108e39544d53, var_9b672797eb3d6743);
  } else if(var_5637108e39544d53 == #"hash_dceb96d9beebf4a") {
    var_afdd7c74e32f8475 = hashcat(var_5637108e39544d53, var_9b672797eb3d6743);
  } else {
    var_afdd7c74e32f8475 = var_5637108e39544d53;
  }

  var_afdd7c74e32f8475 = getxhash(var_afdd7c74e32f8475);

  if(!isDefined(level.scoreinfo[var_afdd7c74e32f8475])) {
    var_afdd7c74e32f8475 = var_5637108e39544d53;
  }

  return var_afdd7c74e32f8475;
}

function private function_84f30ea0dfcb027d(player) {
  if(isPlayer(player)) {
    playerid = player getentitynumber();

    if(isDefined(self.var_d4b7ed447e2bf50c[playerid])) {
      return self.var_d4b7ed447e2bf50c[playerid];
    }
  }

  return level.weaponnone;
}

function function_92b70ecfc2f8e086(victim, eattacker, einflictor, smeansofdeath, sweapon, shitloc, typestring, kiastring) {
  if(!val::get("allow_give_point")) {
    return;
  }

  if(self.var_698cf8d8d4a8cbb9) {
    return;
  }

  if(isDefined(self.last_dmg_struct) && isPlayer(self.last_dmg_struct.var_bd22ba6c600a23a3) || isPlayer(self.var_bd22ba6c600a23a3)) {
    return;
  }

  if(eattacker.var_74828b8c6990f0b2 && isPlayer(eattacker.owner)) {
    eattacker = eattacker.owner;
  }

  if(!isPlayer(eattacker) && isPlayer(eattacker.var_bd22ba6c600a23a3)) {
    return;
  }

  var_8bcb4a2be0e18c36 = 0;

  if(kiastring == #"hash_a7dd56a700330c54" || kiastring == #"hash_2a7922a73e6eb69") {
    var_8bcb4a2be0e18c36 = 1;
  }

  var_7912b7fee009f972 = kiastring;
  var_b731155ec1b5e49b = function_7ffc2d7d3ac8440d(sweapon.basenamehash);

  if(isDefined(victim.var_e797f68de73ece4e)) {
    kiastring = function_47dc9b24caa6ae1f(kiastring, victim.var_e797f68de73ece4e);
  } else if(isDefined(var_b731155ec1b5e49b)) {
    kiastring = function_47dc9b24caa6ae1f(kiastring, var_b731155ec1b5e49b);
  } else {
    if(isDefined(victim.var_bb4d607514eb37ce)) {
      kiastring = function_47dc9b24caa6ae1f(kiastring, victim.var_bb4d607514eb37ce);
    }

    binvehicle = 0;

    if(isDefined(einflictor.vehicletype)) {
      if(einflictor.streakname == "rcxd") {
        kiastring = function_47dc9b24caa6ae1f(kiastring, "_rcxd");
      }

      if(einflictor.streakname == "ground_drone_unit") {
        kiastring = function_47dc9b24caa6ae1f(kiastring, "_gdu");
      } else {
        kiastring = function_47dc9b24caa6ae1f(kiastring, "_vehicle");
      }
    }

    if(self.last_dmg_struct.biscritical || self.var_1480bf6f03b7e0be.biscritical) {
      if(self.last_dmg_struct.smeansofdeath == "MOD_MELEE" || self.var_1480bf6f03b7e0be.smeansofdeath == "MOD_MELEE") {
        kiastring = function_47dc9b24caa6ae1f(kiastring, "_melee");
      }

      if(self.last_dmg_struct.eattacker == eattacker || self.var_1480bf6f03b7e0be.eattacker == eattacker) {
        kiastring = function_47dc9b24caa6ae1f(kiastring, "_critical");
        eattacker stats::setextrascore2(eattacker.pers["extrascore2"] + 1);
      }
    } else if(smeansofdeath == "MOD_MELEE" && !isDefined(self.var_1480bf6f03b7e0be)) {
      kiastring = function_47dc9b24caa6ae1f(kiastring, "_melee");
    }
  }

  var_3edd9547c2f1faad = 0;

  if(einflictor.var_2364be08b6facb67 || self.var_2364be08b6facb67) {
    var_3edd9547c2f1faad = 1;
  }

  if(isDefined(self.var_5d3022108c155ed4)) {
    kiastring = self.var_5d3022108c155ed4;
  }

  var_9d1684eeabdc4400 = 0;

  if(self.var_e797f68de73ece4e == "_fog") {
    var_9d1684eeabdc4400 = 1;
  }

  var_16a03dbff90f7ba3 = spawnStruct();
  var_16a03dbff90f7ba3.smeansofdeath = smeansofdeath;
  var_16a03dbff90f7ba3.shitloc = shitloc;
  var_16a03dbff90f7ba3.victim = victim;
  var_16a03dbff90f7ba3.aicategory = victim.aicategory;
  var_16a03dbff90f7ba3.var_8bcb4a2be0e18c36 = var_8bcb4a2be0e18c36;
  var_16a03dbff90f7ba3.var_9d1684eeabdc4400 = var_9d1684eeabdc4400;
  var_16a03dbff90f7ba3.var_3edd9547c2f1faad = var_3edd9547c2f1faad;

  if(self.last_dmg_struct.biscritical) {
    var_16a03dbff90f7ba3.biscritical = 1;
  }

  eattacker points::function_2cbc93cdcd4c0557(kiastring, sweapon, undefined, undefined, victim, undefined, undefined, undefined, undefined, undefined, var_16a03dbff90f7ba3);
  eattacker.var_8379371012c369d9++;

  if(isDefined(self.var_57700436ec65d38c)) {
    if(self.var_57700436ec65d38c.size > 0) {
      foreach(player in self.var_57700436ec65d38c) {
        if(eattacker == player) {
          continue;
        }

        if(isPlayer(player)) {
          if(self.var_1480bf6f03b7e0be.biscritical) {
            if(smeansofdeath == "MOD_MELEE" || self.var_1480bf6f03b7e0be.smeansofdeath == "MOD_MELEE") {
              kiastring = function_47dc9b24caa6ae1f(kiastring, "_melee");
            }

            if(self.var_1480bf6f03b7e0be.eattacker == player) {
              var_7912b7fee009f972 = function_47dc9b24caa6ae1f(var_7912b7fee009f972, "_critical");
              player stats::setextrascore2(player.pers["extrascore2"] + 1);
            }
          }

          var_af019b261d1e4ac3 = function_84f30ea0dfcb027d(player);
          player points::function_2cbc93cdcd4c0557(var_7912b7fee009f972, var_af019b261d1e4ac3);
          player.var_8379371012c369d9++;

          if(player.pers["assists"] < 999) {
            if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
              if(isDefined(player.leaderboarddata["assists"])) {
                player.leaderboarddata["assists"] = player.leaderboarddata["assists"] + 1;
              }

              if(isDefined(level.leaderboardfunc["assists"])) {
                [[level.leaderboardfunc["assists"]]](player, 1);
              }

              assert(isint(1) || isfloat(1), "<dev string:x81>");

              if(isDefined(player.pers["assists"])) {
                player.pers["assists"] = player.pers["assists"] + 1;
              }
            }

            player.assists = player.pers["assists"];
          }
        }
      }
    }
  }

  function_1fb5abe74d31c58c(victim, eattacker, einflictor, smeansofdeath, sweapon, shitloc, typestring, kiastring);

  if(isDefined(level.var_a3797ac7329f1d8d)) {
    eattacker[[level.var_a3797ac7329f1d8d]](victim, einflictor, smeansofdeath, sweapon);
  }
}

function private function_1fb5abe74d31c58c(victim, eattacker, einflictor, smeansofdeath, sweapon, shitloc, typestring, kiastring) {
  if(isPlayer(eattacker)) {
    if(!isDefined(eattacker.rapidkill_data)) {
      eattacker.rapidkill_data = [];
    }

    eattacker points::function_87a12dac23c58910("general");

    if(isDefined(smeansofdeath)) {
      eattacker points::function_87a12dac23c58910(smeansofdeath, sweapon, victim);
    }

    if(isDefined(sweapon) && isDefined(smeansofdeath) && sweapon.classname != "turret" && (sweapon.inventorytype == "primary" || sweapon.inventorytype == "altmode") && smeansofdeath != "MOD_MELEE" && !points::function_c743e3e3e524fc08(sweapon)) {
      eattacker points::function_87a12dac23c58910("primary", sweapon, victim);

      if(isDefined(victim.last_dmg_struct) && victim.last_dmg_struct.biscritical) {
        eattacker points::function_87a12dac23c58910("critical", sweapon, victim);
      }
    }

    if(isDefined(smeansofdeath) && !points::function_84b164d87263af(sweapon) && !points::function_c743e3e3e524fc08(sweapon) && smeansofdeath == "MOD_EXPLOSIVE" || smeansofdeath == "MOD_PROJECTILE" || smeansofdeath == "MOD_PROJECTILE_SPLASH" || smeansofdeath == "MOD_GRENADE_SPLASH") {
      eattacker points::function_87a12dac23c58910("single_explosive_kill", sweapon, victim);
    }

    if(isDefined(eattacker.vehicle)) {
      if(utility::isvehiclecrushdamage(einflictor, smeansofdeath)) {
        if(utility::issharedfuncdefined(#"sound", #"hash_4892dcefc1105c7c", 0)) {
          utility::callsharedfunc(#"sound", #"hash_4892dcefc1105c7c", eattacker, #"bc_scoreevent_zm_vehilcekill");
        }

        eattacker points::function_87a12dac23c58910("vehicle_crush_or_kill", undefined, victim);
        var_4b227d8dcfcfcd76 = 1;
      } else if(eattacker.currentweapon.classname == "turret") {
        eattacker points::function_87a12dac23c58910("vehicle_crush_or_kill", undefined, victim);
        var_4b227d8dcfcfcd76 = 1;
      }
    }

    if(eattacker killstreak::isjuggernaut() || points::function_84b164d87263af(sweapon)) {
      eattacker points::function_87a12dac23c58910("killstreak_kill", undefined, victim);
    }

    if(isDefined(victim.target_attractor)) {
      if(victim.target_attractor.source.weapon_name === points::function_2f5082d7ee39b1dc("equip_decoy") && eattacker === victim.target_attractor.source.owner) {
        victim.var_61902caaf7e51ea = 1;
        eattacker points::function_87a12dac23c58910("decoy_grenade", undefined, victim);
      }
    }

    if(sweapon.classname == "throwingknife") {
      if(sweapon.basename === points::function_2f5082d7ee39b1dc("equip_combataxe")) {
        victim.var_14d3b0ff6745363c = 1;
        eattacker points::function_87a12dac23c58910("combataxe", undefined, victim);
        eattacker points::function_87a12dac23c58910("combataxe_single_throw", sweapon, victim);
      }
    }

    if(eattacker utility::function_1fe82b95e465ee6c(#"hash_29a97a3a45b445e4") || isDefined(eattacker.rapidkill_data["adrenaline_or_self_revive"]) && eattacker.rapidkill_data["adrenaline_or_self_revive"].rapidkill_count > 0) {
      eattacker points::function_87a12dac23c58910("adrenaline_or_self_revive", undefined, victim);
    }

    if(!isDefined(eattacker.var_26eefbe9f275b844)) {
      eattacker.var_26eefbe9f275b844 = 0;
    }

    if(!var_4b227d8dcfcfcd76) {
      eattacker.var_26eefbe9f275b844++;
    }

    if(isDefined(sweapon) && isDefined(smeansofdeath)) {
      var_5e5a2456deacd236 = points::function_d5196f9e5996c82e(sweapon, eattacker, smeansofdeath);
      var_12f86adcdc0f31a4 = "none";

      if(var_5e5a2456deacd236 == "fire" || smeansofdeath == "MOD_ELEMENTAL_FIRE") {
        if(!isDefined(einflictor) || einflictor.weapon_name != "hellhound_molotov") {
          eattacker points::function_87a12dac23c58910("elemental_kill_fire", sweapon, victim);
          var_12f86adcdc0f31a4 = #"fire_damage_weakness_kill";
        }
      } else if(var_5e5a2456deacd236 == "cold" || smeansofdeath == "MOD_ELEMENTAL_COLD") {
        eattacker points::function_87a12dac23c58910("elemental_kill_cold", sweapon, victim);
        var_12f86adcdc0f31a4 = #"cold_damage_weakness_kill";
      } else if(var_5e5a2456deacd236 == "electrical" || smeansofdeath == "MOD_ELEMENTAL_ELEC") {
        eattacker points::function_87a12dac23c58910("elemental_kill_electrical", sweapon, victim);
        var_12f86adcdc0f31a4 = #"electric_damage_weakness_kill";
      } else if(var_5e5a2456deacd236 == "toxic" || smeansofdeath == "MOD_ELEMENTAL_TOXIC") {
        eattacker points::function_87a12dac23c58910("elemental_kill_toxic", sweapon, victim);
        var_12f86adcdc0f31a4 = #"toxic_damage_weakness_kill";
      }

      if(isarray(self.elementalweakness) && self.elementalweakness[var_5e5a2456deacd236] && var_12f86adcdc0f31a4 != "none") {
        eattacker points::function_2cbc93cdcd4c0557(var_12f86adcdc0f31a4);
      }
    }

    var_138121e726290b4 = 0;

    if(status_effects::function_e947cf9a9f176b2e("burn", "fire")) {
      eattacker points::function_87a12dac23c58910("burn_kill", sweapon, victim);
      var_138121e726290b4++;
    }

    if(status_effects::function_e947cf9a9f176b2e("slow", "cold")) {
      eattacker points::function_87a12dac23c58910("freeze_kill", sweapon, victim);
      var_138121e726290b4++;
    }

    if(status_effects::function_e947cf9a9f176b2e("stun", "electrical")) {
      eattacker points::function_87a12dac23c58910("electrocuted_kill", sweapon, victim);
      var_138121e726290b4++;
    }

    if(var_138121e726290b4 > 1) {
      eattacker points::function_87a12dac23c58910("multielement_kill", sweapon, victim);
    }
  }
}

function function_4c4e34f35134f8dd(sparams) {
  if(isPlayer(self) && isDefined(sparams.scoreevent)) {
    scoreevent = sparams.scoreevent;

    if(sparams.var_46993e9f6a989d94) {
      eventinfo = {
        #var_46993e9f6a989d94: sparams.var_46993e9f6a989d94
      };
    }

    points::function_2cbc93cdcd4c0557(scoreevent, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, eventinfo);
  }
}

function function_d05be27bd12c0d11(sparams) {
  if(!val::get("allow_give_point")) {
    return;
  }

  if(isDefined(sparams.eattacker) && isPlayer(sparams.eattacker.var_bd22ba6c600a23a3)) {
    if(utility::issharedfuncdefined(#"hash_86f4e49ae129fde9", #"hash_7467f5003c091d84", 0) && sparams.eattacker.var_c6e8f7a48520dc46) {
      utility::callsharedfunc(#"hash_86f4e49ae129fde9", #"hash_7467f5003c091d84");
      var_8930b281aa93a31b = function_47dc9b24caa6ae1f(self.kiastring, self.var_e797f68de73ece4e);
    } else if(sparams.eattacker.var_b7d346480d1fc488) {
      var_8930b281aa93a31b = function_47dc9b24caa6ae1f(self.kiastring, "_hatchling");
    } else if(sparams.eattacker.var_8784eb75b9be9390) {
      var_8930b281aa93a31b = function_47dc9b24caa6ae1f(self.kiastring, "_hellping_hound");
    } else {
      var_8930b281aa93a31b = function_47dc9b24caa6ae1f(self.kiastring, "_brot");
    }

    player = sparams.eattacker.var_bd22ba6c600a23a3;
    victim = sparams.eattacker;
    player points::function_2cbc93cdcd4c0557(var_8930b281aa93a31b, undefined, undefined, undefined, victim);
  }

  var_3ef9e08869fe49bc = 0;

  if(isPlayer(self.var_bd22ba6c600a23a3)) {
    if(utility::issharedfuncdefined(#"hash_86f4e49ae129fde9", #"hash_7467f5003c091d84", 0) && self.var_c6e8f7a48520dc46) {
      utility::callsharedfunc(#"hash_86f4e49ae129fde9", #"hash_7467f5003c091d84");
      var_8930b281aa93a31b = function_47dc9b24caa6ae1f(self.kiastring, self.var_e797f68de73ece4e);
    } else if(self.var_b7d346480d1fc488) {
      var_3ef9e08869fe49bc = 1;
    } else {
      var_8930b281aa93a31b = function_47dc9b24caa6ae1f(self.kiastring, "_brot");
    }

    if(!var_3ef9e08869fe49bc) {
      victim = self;
      self.var_bd22ba6c600a23a3 points::function_2cbc93cdcd4c0557(var_8930b281aa93a31b, undefined, undefined, undefined, victim);
    }
  }

  if(isDefined(sparams.eattacker) && isPlayer(sparams.eattacker.owner) && !var_3ef9e08869fe49bc) {
    if(!isDefined(sparams.eattacker.owner.rapidkill_data)) {
      sparams.eattacker.owner.rapidkill_data = [];
    }

    if(sparams.eattacker.streakname == "sentry_turret") {
      sparams.eattacker.owner points::function_87a12dac23c58910("killstreak_kill", undefined, victim);
    }

    if(sparams.eattacker.classname == "script_vehicle") {
      sparams.eattacker.owner points::function_87a12dac23c58910("vehicle_crush_or_kill", undefined, victim);
    }
  }

  if(isPlayer(sparams.eattacker) && isDefined(sparams.einflictor) && sparams.einflictor.weapon_name == "hellhound_molotov") {
    einflictor = sparams.einflictor;

    if(isDefined(einflictor.var_d7594a5edcf54e30)) {
      einflictor[[einflictor.var_d7594a5edcf54e30]]();
    }
  }

  if(isDefined(self) && isDefined(sparams.eattacker.var_7aec9808165fa725) && isDefined(level.var_655315530ac9b6a1) && !var_3ef9e08869fe49bc) {
    sparams.eattacker[[level.var_655315530ac9b6a1]](self, sparams.eattacker);
    return;
  }

  if(isDefined(self) && isDefined(sparams.einflictor.var_7aec9808165fa725) && isDefined(level.var_655315530ac9b6a1) && !var_3ef9e08869fe49bc) {
    sparams.einflictor[[level.var_655315530ac9b6a1]](self, sparams.einflictor);
  }
}