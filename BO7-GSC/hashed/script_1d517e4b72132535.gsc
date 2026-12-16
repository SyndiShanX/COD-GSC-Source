/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1d517e4b72132535.gsc
**********************************************/

#using scripts\common\utility;

#namespace threat_sight;

function threat_sight_set_enabled(enabled) {
  assert(isDefined(level.stealth));
  wasenabled = getstealththreatsightenabled();
  setstealththreatsightenabled(enabled);
  threat_sight_set_dvar(enabled);

  if(enabled) {
    foreach(player in level.players) {
      if(player function_5c766d1d0140b86("ui_stealth_system_enabled")) {
        player setclientomnvar("ui_stealth_system_enabled", 1);
      }
    }
  }

  if(!enabled && wasenabled) {
    level notify(#"threat_sight_disabled");

    foreach(player in level.players) {
      player setclientomnvar("ui_stealth_system_enabled", 0);
      player thread threat_sight_player_sight_audio_cleanup();
      player thread function_20918bc0487a3915();
    }
  } else if(enabled && !wasenabled) {
    level notify(#"threat_sight_enabled");
  }

  allai = getaiarray();

  foreach(guy in allai) {
    if(isalive(guy) && isDefined(guy.threatsightstate)) {
      guy setthreatsightstate(guy.threatsightstate);
    }
  }

  if(enabled && !wasenabled) {
    level thread threat_sight_player_sight_audio_thread();
    level thread function_5ff82d249c936b0b();
  }
}

function threat_sight_set_dvar(enabled) {
  if(enabled && !getstealththreatsightenabled()) {
    return;
  }

  setsaveddvar(@ "ai_threatsight", enabled);
  level thread threat_sight_set_dvar_display(enabled);
}

function threat_sight_set_dvar_display(enabled) {
  self notify(#"threat_sight_set_dvar_display");
  self endon(#"threat_sight_set_dvar_display");

  if(!enabled) {
    wait 1;
  }

  if(getdvarint(@ "ai_threatusedisplay", 0)) {
    setsaveddvar(@ "ai_threatsightdisplay", enabled);
  }

  setDvar(@ "hash_21b72d8c9ff7a1b3", enabled);
}

function threat_sight_enabled() {
  if(!getdvarint(@ "ai_threatsight")) {
    return 0;
  }

  if(self == level) {
    return getstealththreatsightenabled();
  }

  return 1;
}

function threat_sight_player_entity_state_set(ai, statename) {
  if(!isDefined(self.stealth)) {
    return;
  }

  switch (statename) {
    case #"hash_9a31640cc41d3ff3":
      ai setthreatsight(self, 0);
      break;
    case #"hash_e21b072df2b47f94":
      if(isDefined(ai.enemy) && ai.enemy == self) {
        ai setthreatsight(self, 1);
      }

      break;
    case #"hash_e8bc3da4af287c2d":
      ai setthreatsight(self, 0);
      break;
  }
}

function threat_sight_force_visible(othersentient, durationseconds) {
  self function_4925679368869b06(othersentient, durationseconds);
  end = gettime() + int(1000 * durationseconds);
  entnum = othersentient getentitynumber();

  if(!isDefined(self.stealth.force_visible)) {
    self.stealth.force_visible = [];
  }

  if(isDefined(self.stealth.force_visible[entnum])) {
    self.stealth.force_visible[entnum].end = max(self.stealth.force_visible[entnum].end, end);
  } else {
    self.stealth.force_visible[entnum] = spawnStruct();
    self.stealth.force_visible[entnum].end = end;
  }

  self.stealth.force_visible[entnum].ent = othersentient;
  thread threat_sight_force_visible_thread();
}

function threat_sight_force_visible_thread() {
  if(self.stealth.force_visible_thread) {
    return;
  }

  self notify(#"threat_sight_force_visible_thread");
  self endon(#"threat_sight_force_visible_thread");
  self endon(#"death");
  self.stealth.force_visible_thread = 1;
  waittime = 0.05;

  while(self.stealth.force_visible.size > 0) {
    now = gettime();
    remove = [];

    foreach(key, forcedvis in self.stealth.force_visible) {
      if(now < forcedvis.end && issentient(forcedvis.ent) && !self cansee(forcedvis.ent)) {
        if(isPlayer(forcedvis.ent)) {
          newthreat = self getthreatsight(forcedvis.ent);
          stealthmaxthreat = getstealthmaxthreat(forcedvis.ent);
          forcedvis.ent thread threat_sight_player_sight_audio(1, max(stealthmaxthreat, newthreat));
        }

        continue;
      }

      remove[remove.size] = key;
    }

    foreach(key in remove) {
      self.stealth.force_visible[key] = undefined;
    }

    wait waittime;
  }

  self.stealth.force_visible = undefined;
  self.stealth.force_visible_thread = undefined;
}

function threat_sight_player_sight_audio_thread() {
  level endon(#"threat_sight_disabled");

  if(!isDefined(level.stealth.fnthreatsightplayersightaudio)) {
    level utility::flag_wait("threat_sight_audio_enabled");
    assert(isDefined(level.stealth.fnthreatsightplayersightaudio));
  }

  while(!isDefined(level.players)) {
    waitframe();
  }

  while(true) {
    if(getdvarfloat(@ "ai_threatsightfakethreat") <= 0) {
      foreach(player in level.players) {
        if(!isalive(player) || !isDefined(player.stealth)) {
          continue;
        }

        player thread threat_sight_player_sight_audio(getstealththreatsightanycansee(player), getstealthmaxthreat(player));
      }
    }

    waitframe();
  }
}

function function_5ff82d249c936b0b() {
  level endon(#"threat_sight_disabled");

  if(!isDefined(level.stealth.var_ae213a088f33e772)) {
    level utility::flag_wait("threat_sight_rumble_enabled");
    assert(isDefined(level.stealth.var_ae213a088f33e772));
  }

  while(!isDefined(level.players)) {
    waitframe();
  }

  while(true) {
    if(getdvarfloat(@ "ai_threatsightfakethreat") <= 0) {
      foreach(player in level.players) {
        if(!isalive(player) || !isDefined(player.stealth)) {
          continue;
        }

        player thread function_ac84650e3338e58e(getstealththreatsightanycansee(player), getstealthmaxthreat(player));
      }
    }

    waitframe();
  }
}

function threat_sight_fake(origin, amount) {
  self notify(#"threat_sight_fake");
  self endon(#"threat_sight_fake");
  setsaveddvar(@ "ai_threatsightfakethreat", amount);
  setsaveddvar(@ "ai_threatsightfakex", origin[0]);
  setsaveddvar(@ "ai_threatsightfakey", origin[1]);
  setsaveddvar(@ "ai_threatsightfakez", origin[2]);
  stealthmaxthreat = getstealthmaxthreat(self);

  while(amount > 0) {
    thread threat_sight_player_sight_audio(1, max(stealthmaxthreat, amount));
    wait 0.15;
  }

  thread threat_sight_player_sight_audio(0, max(stealthmaxthreat, amount));
}

function threat_sight_player_sight_audio(anycansee, maxthreat, willdebugprint) {
  if(isDefined(level.stealth) && isDefined(level.stealth.fnthreatsightplayersightaudio)) {
    self thread[[level.stealth.fnthreatsightplayersightaudio]](anycansee, maxthreat, willdebugprint);
  }
}

function threat_sight_player_sight_audio_cleanup() {
  if(isDefined(level.stealth) && isDefined(level.stealth.fnthreatsightplayersightaudiocleanup)) {
    self thread[[level.stealth.fnthreatsightplayersightaudiocleanup]]();
  }
}

function function_ac84650e3338e58e(anycansee, maxthreat) {
  if(isDefined(level.stealth) && isDefined(level.stealth.var_ae213a088f33e772)) {
    self thread[[level.stealth.var_ae213a088f33e772]](anycansee, maxthreat);
  }
}

function function_20918bc0487a3915() {
  if(isDefined(level.stealth) && isDefined(level.stealth.var_808af9e51b9c548a)) {
    self thread[[level.stealth.var_808af9e51b9c548a]]();
  }
}