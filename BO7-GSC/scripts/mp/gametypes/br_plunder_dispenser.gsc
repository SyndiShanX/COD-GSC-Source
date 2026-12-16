/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_plunder_dispenser.gsc
*********************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\structspawnconfig.gsc;
#using scripts\common\scriptable;
#using scripts\mp\gametypes\br_functional_poi;

#namespace br_plunder_dispenser;

function init() {
  if(!isenabled()) {
    return;
  }

  level.var_cef046b41cf46986 = spawnStruct();
  level.var_cef046b41cf46986.var_571e98fa039855d4 = [];
  level.var_cef046b41cf46986.var_840792d128648afc = [];
  level.var_cef046b41cf46986.var_1c11741b922d1ec0 = [];
  level.var_cef046b41cf46986.var_cd967cf3967ff951 = 0;
  level.var_cef046b41cf46986.var_bdeb90c91a0732a6 = getdvarint(@ "hash_541a5f0187a7c428", 0);
  level.var_cef046b41cf46986.var_fc572bbd3d83fa2c = getdvarint(@ "hash_f245a26cc1fc582", 0);
  level.var_cef046b41cf46986.var_5cfc668b9546f6b2 = getdvarint(@ "hash_36e4b28f99c3d64c", 0);
  level.var_cef046b41cf46986.var_2a675a93b055954f = getdvarfloat(@ "hash_423367c04ee7dd39", 1);
  level.var_cef046b41cf46986.var_4777e26f1a6d14c5 = getdvarint(@ "hash_779153d042fa9de7", 360);
  level.var_cef046b41cf46986.on_prematch_done = &onprematchdone;

  level.var_cef046b41cf46986.debug_spawn = &function_6e130e494c96a1a1;

  scriptable::scriptable_addusedcallback(&scriptable_used);
  scriptable::scriptable_addautousecallback(&scriptable_used);

  if(getdvarint(@ "hash_8823e2f4a428cfc1", 0) && getdvarint(@ "scr_ssc_enabled", 1)) {
    structspawnconfig::function_7418a260adaec05("broken_atm", &function_139d58d75da4222);
    structspawnconfig::function_8c0a09968efe9138("broken_atm", &function_d037b207eea52682);
  }

  level.var_cef046b41cf46986.conf_fx["sparks"] = loadfxasset("vfx_iw8_br_gameplay_sparks_atm");
}

function isenabled() {
  if(getdvarint(@ "hash_a6b7002b1a7fef73", 0) == 0) {
    return false;
  }

  if(!level.br_plunder_enabled) {
    return false;
  }

  return true;
}

function function_d037b207eea52682(structname, var_ceb68d7eaa463a40) {
  var_ceb68d7eaa463a40.var_bf6427ead6247360 = level.var_cef046b41cf46986.var_cd967cf3967ff951;
  level.var_cef046b41cf46986.var_cd967cf3967ff951++;
  level.var_cef046b41cf46986.var_571e98fa039855d4[var_ceb68d7eaa463a40.var_bf6427ead6247360] = [];

  if(!isDefined(level.var_cef046b41cf46986.var_d79809e522a2ec22)) {
    level.var_cef046b41cf46986.var_d79809e522a2ec22 = [];
  }

  level.var_cef046b41cf46986.var_d79809e522a2ec22[var_ceb68d7eaa463a40.var_bf6427ead6247360] = var_ceb68d7eaa463a40;
  return var_ceb68d7eaa463a40;
}

function function_2540170a81d91fb3(interval, limit) {
  self setscriptablepartstate("broken_atm", "disabled");
  thread function_4c9457b08c7c2cec(interval, limit);
}

function function_1e386fde8797dc39(var_ebc33e77c73c7c5, interval, limit) {
  function_d037b207eea52682("broken_atm", var_ebc33e77c73c7c5);
  var_ebc33e77c73c7c5 function_2540170a81d91fb3(interval, limit);
}

function function_139d58d75da4222(structname) {
  allinstances = getentitylessscriptablearray(structname, #classname);
  return allinstances;
}

function onprematchdone() {
  if(!isenabled()) {
    return;
  }

  interval = getdvarfloat(@ "hash_28e4c03ec51ad158", 5);
  limit = getdvarint(@ "hash_76f1fd6cd7e4d0a7", 3);

  if(getdvarint(@ "hash_8823e2f4a428cfc1", 0) && getdvarint(@ "scr_ssc_enabled", 1)) {
    foreach(var_ebc33e77c73c7c5 in level.var_cef046b41cf46986.var_d79809e522a2ec22) {
      if(!isDefined(var_ebc33e77c73c7c5)) {
        continue;
      }

      var_ebc33e77c73c7c5 function_2540170a81d91fb3(interval, limit);
    }

    return;
  }

  atms = function_139d58d75da4222();
  var_5de28e75ca8b2bd5 = int(ceil(atms.size * level.var_cef046b41cf46986.var_2a675a93b055954f));
  level.var_cef046b41cf46986.var_d79809e522a2ec22 = br_functional_poi::_getrandomlocations(atms, var_5de28e75ca8b2bd5);

  foreach(var_ebc33e77c73c7c5 in level.var_cef046b41cf46986.var_d79809e522a2ec22) {
    if(!isDefined(var_ebc33e77c73c7c5)) {
      continue;
    }

    function_1e386fde8797dc39(var_ebc33e77c73c7c5, interval, limit);
  }
}

function function_a00d88e93ae9e04a(pos, angles, interval, limit) {
  if(!isenabled()) {
    return;
  }

  assert(limit > 0);
  assert(interval > 0);
  var_ebc33e77c73c7c5 = spawnscriptable("broken_atm_scriptable", pos, angles);
  function_1e386fde8797dc39(var_ebc33e77c73c7c5, interval, limit);
  return var_ebc33e77c73c7c5;
}

function function_4c9457b08c7c2cec(interval, limit) {
  level endon(#"game_ended");
  level endon(#"force_end");
  var_6d7f8890306ac076 = getdvarfloat(@ "hash_acea47f92cfde4e", 0);

  if(var_6d7f8890306ac076 > 0) {
    wait var_6d7f8890306ac076;
  }

  self setscriptablepartstate("broken_atm", "visible");
  var_fca94c80f9eb09c5 = self.angles[1];
  var_ed373468bfc423c8 = level.var_cef046b41cf46986.var_4777e26f1a6d14c5;
  var_6015feef512d9511 = var_ed373468bfc423c8 / limit;
  var_fca94c80f9eb09c5 -= var_ed373468bfc423c8 / 2;
  level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360] = [];

  if(limit > 1) {
    currentyaw = var_fca94c80f9eb09c5;
    currentyaw -= var_6015feef512d9511 / 2;

    if(currentyaw < 0) {
      currentyaw += 360;
    }

    level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360][0] = currentyaw;

    for(i = 0; i < limit; i++) {
      var_9c3e5f01815e7a47 = currentyaw + var_6015feef512d9511;
      currentyaw = var_9c3e5f01815e7a47 > 360 ? var_9c3e5f01815e7a47 - 360 : var_9c3e5f01815e7a47;
      level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360][level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360].size] = currentyaw;
    }
  }

  if(function_ac1f6fbf395fda7f() && level.plundermultipliers.moneysiphon.var_9bec47131080388d) {
    level.var_cef046b41cf46986.var_1c11741b922d1ec0[self.var_bf6427ead6247360] = [];
    currentyaw = var_fca94c80f9eb09c5;
    currentyaw -= var_6015feef512d9511;

    if(currentyaw < 0) {
      currentyaw += 360;
    }

    for(i = 0; i < limit; i++) {
      var_9c3e5f01815e7a47 = currentyaw + var_6015feef512d9511;
      currentyaw = var_9c3e5f01815e7a47 > 360 ? var_9c3e5f01815e7a47 - 360 : var_9c3e5f01815e7a47;
      level.var_cef046b41cf46986.var_1c11741b922d1ec0[self.var_bf6427ead6247360][level.var_cef046b41cf46986.var_1c11741b922d1ec0[self.var_bf6427ead6247360].size] = currentyaw;
    }
  }

  enabled = 1;
  var_96e426ccc3527610 = 0;
  var_befab13de8d1cd96 = 0;

  while(true) {
    var_6bda90d648a5de03 = interval;
    var_23189c843d5f3345 = function_955f9ffc40959dc5();

    if(var_23189c843d5f3345 && level.plundermultipliers.moneysiphon.depositinterval != 0) {
      var_6bda90d648a5de03 = level.plundermultipliers.moneysiphon.depositinterval;
    }

    wait var_6bda90d648a5de03;
    var_71cb610ef724a889 = function_955f9ffc40959dc5();
    var_9708f74ed2cbddf6 = level.var_cef046b41cf46986.var_571e98fa039855d4[self.var_bf6427ead6247360].size;

    if(var_71cb610ef724a889 && !var_23189c843d5f3345) {
      if(!enabled) {
        enabled = 1;
      }

      self setscriptablepartstate("broken_atm", "visible_event");

      if(level.plundermultipliers.moneysiphon.var_9bec47131080388d) {
        level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360] = arraycombine(level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360], level.var_cef046b41cf46986.var_1c11741b922d1ec0[self.var_bf6427ead6247360]);
      }
    }

    if(!var_71cb610ef724a889 && var_23189c843d5f3345) {
      if(level.plundermultipliers.moneysiphon.var_9bec47131080388d) {
        foreach(var_415ab898442142f0 in level.var_cef046b41cf46986.var_1c11741b922d1ec0[self.var_bf6427ead6247360]) {
          level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360] = arrayremove(level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360], var_415ab898442142f0);
        }
      }

      enabled = 0;
      self setscriptablepartstate("broken_atm", "disabled");
      var_befab13de8d1cd96 = gettime() + level.plundermultipliers.moneysiphon.var_2c0dad2aacac792f * 1000;
      var_96e426ccc3527610 = level.var_cef046b41cf46986.var_bdeb90c91a0732a6;
      continue;
    }

    if(var_9708f74ed2cbddf6 >= (var_71cb610ef724a889 && level.plundermultipliers.moneysiphon.var_9bec47131080388d ? limit * 2 : limit)) {
      continue;
    }

    if(!var_71cb610ef724a889 && level.var_cef046b41cf46986.var_bdeb90c91a0732a6 > 0 && var_96e426ccc3527610 >= level.var_cef046b41cf46986.var_bdeb90c91a0732a6) {
      if(level.var_cef046b41cf46986.var_fc572bbd3d83fa2c > 0 || level.var_cef046b41cf46986.var_5cfc668b9546f6b2 > 0) {
        if(var_befab13de8d1cd96 == 0) {
          randomdelay = randomintrange(level.var_cef046b41cf46986.var_fc572bbd3d83fa2c, level.var_cef046b41cf46986.var_5cfc668b9546f6b2);
          var_befab13de8d1cd96 = gettime() + randomdelay * 1000;
          continue;
        } else if(var_befab13de8d1cd96 < gettime()) {
          var_befab13de8d1cd96 = 0;
          var_96e426ccc3527610 = 0;
          enabled = 1;
          self setscriptablepartstate("broken_atm", "visible");
        } else {
          continue;
        }
      } else {
        return;
      }
    }

    var_a40898dee7f1864a = isDefined(level.br_plunder) && isDefined(level.br_plunder.quantity) && level.br_plunder.quantity.size > 0;

    if(!var_a40898dee7f1864a) {
      continue;
    }

    var_9b6bcc07d8cd1548 = level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360][level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360].size - 1];
    level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360][level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360].size - 1] = undefined;

    if(function_ac1f6fbf395fda7f()) {
      var_79616c3a40093ad0 = var_71cb610ef724a889 ? level.plundermultipliers.moneysiphon.var_83940e898da93a07 : getdvarint(@ "hash_4483c0761071ff04", 1);
      var_79616c3a40093ad0 = int(clamp(var_79616c3a40093ad0, 0, level.br_plunder.quantity.size - 1));
      var_b4031a17d01c2a38 = var_71cb610ef724a889 ? level.plundermultipliers.moneysiphon.var_b4031a17d01c2a38 : getdvarint(@ "hash_c27965972eaeb818", 50);
    } else {
      var_79616c3a40093ad0 = int(clamp(getdvarint(@ "hash_4483c0761071ff04", 1), 0, level.br_plunder.quantity.size - 1));
      var_b4031a17d01c2a38 = getdvarint(@ "hash_c27965972eaeb818", 50);
    }

    if(level.bmoovertime && isDefined(level.overtimecashmultiplier)) {
      var_b4031a17d01c2a38 = int(var_b4031a17d01c2a38 * level.overtimecashmultiplier);
    }

    spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(self.origin, self.angles);
    pickupent = namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc(level.br_plunder.names[var_79616c3a40093ad0], var_b4031a17d01c2a38, spawnoptions);
    var_bb4a9e04a25e0b98 = "br_plunder_broken_atm_";
    currencytype = "cash";
    playsoundatpos(self.origin + (0, 0, 40), var_bb4a9e04a25e0b98 + currencytype);

    if(isDefined(pickupent)) {
      pickupent.var_bf6427ead6247360 = self.var_bf6427ead6247360;
      pickupent.var_9b6bcc07d8cd1548 = var_9b6bcc07d8cd1548;
      level.var_cef046b41cf46986.var_571e98fa039855d4[self.var_bf6427ead6247360][level.var_cef046b41cf46986.var_571e98fa039855d4[self.var_bf6427ead6247360].size] = pickupent;
      var_96e426ccc3527610++;
    }

    if(!var_71cb610ef724a889 && level.var_cef046b41cf46986.var_bdeb90c91a0732a6 > 0 && var_96e426ccc3527610 >= level.var_cef046b41cf46986.var_bdeb90c91a0732a6 && enabled) {
      enabled = 0;
      self setscriptablepartstate("broken_atm", "disabled");
    }
  }
}

function scriptable_used(instance, part, state, player, bautouse, usestring) {
  if(isDefined(instance.var_bf6427ead6247360)) {
    if(isDefined(level.br_plunder) && isDefined(player) && player.plundercount >= level.br_plunder.plunderlimit) {
      return;
    }

    instance function_b7d71facc2a75489();
  }
}

function function_75d13255f50f35b7() {
  if(isDefined(self.var_bf6427ead6247360)) {
    function_b7d71facc2a75489();
  }
}

function function_b7d71facc2a75489() {
  if(isDefined(self.var_bf6427ead6247360)) {
    if(isDefined(self.var_9b6bcc07d8cd1548)) {
      if(!arraycontains(level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360], self.var_9b6bcc07d8cd1548)) {
        if(!isDefined(level.var_cef046b41cf46986.var_1c11741b922d1ec0[self.var_bf6427ead6247360]) || function_955f9ffc40959dc5() || !arraycontains(level.var_cef046b41cf46986.var_1c11741b922d1ec0[self.var_bf6427ead6247360], self.var_9b6bcc07d8cd1548)) {
          if(!isDefined(level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360])) {
            level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360] = [];
          }
        }

        level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360][level.var_cef046b41cf46986.var_840792d128648afc[self.var_bf6427ead6247360].size] = self.var_9b6bcc07d8cd1548;
      }
    } else {
      assertmsg("<dev string:x24>");
    }

    level.var_cef046b41cf46986.var_571e98fa039855d4[self.var_bf6427ead6247360] = arrayremove(level.var_cef046b41cf46986.var_571e98fa039855d4[self.var_bf6427ead6247360], self);
    return;
  }

  assertmsg("<dev string:x7f>");
}

function function_955f9ffc40959dc5() {
  return function_ac1f6fbf395fda7f() && level.plundermultipliers.moneysiphon.active;
}

function function_ac1f6fbf395fda7f() {
  return isDefined(level.plundermultipliers) && isDefined(level.plundermultipliers.moneysiphon);
}

function function_6e130e494c96a1a1() {
  foreach(player in level.players) {
    if(!isbot(player) && isalive(player)) {
      spawnpos = player.origin + anglesToForward(player.angles) * 150 + (0, 0, getdvarfloat(@ "hash_a34d9d1a7a237bb0", 5));
      interval = getdvarfloat(@ "hash_28e4c03ec51ad158", 5);
      limit = getdvarint(@ "hash_76f1fd6cd7e4d0a7", 3);
      function_a00d88e93ae9e04a(spawnpos, (0, 0, 0), interval, limit);
    }
  }
}

# /