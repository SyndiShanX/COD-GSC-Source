/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\stealth\player.gsc
**************************************/

#using scripts\common\utility;
#using scripts\stealth\debug;
#using scripts\stealth\manager;
#using scripts\stealth\utility;

#namespace player;

function main() {
  if(isDefined(self.stealth)) {
    return;
  }

  self endon(#"death");
  self endon(#"stealth_disabled");
  self.stealth = spawnStruct();
  utility::group_flag_init("stealth_spotted");
  utility::ent_flag_init("stealth_enabled");
  setplayervisibilityflag("stealth_enabled");
  utility::ent_flag_init("stealth_in_shadow");
  utility::ent_flag_init("stealth_use_real_lighting");
  utility::ent_flag_init("stealth_use_player_camera_movement");
  utility::group_add();

  if(utility::issp()) {
    thread stealthhints_thread();

    if(isDefined(level.stealth.fnsixthsense)) {
      [[level.stealth.fnsixthsense]]();
    }
  } else {
    thread stealth_manager::player_grenade_check();

    if(isDefined(level.var_24752081377d1fb5)) {
      self thread[[level.var_24752081377d1fb5]]();
    }
  }

  childthread debug::debug_player();
}

function setplayervisibilityflag(message) {
  stealthsetplayervisibilityflag(self, message, 1);
  utility::ent_flag_set(message);
}

function function_dc59df84a8dcb0e0(message) {
  stealthsetplayervisibilityflag(self, message, 0);
  utility::ent_flag_clear(message);
}

function combatstate_thread(enabled = 1) {
  if(!enabled) {
    self notify(#"stop_player_combat_state_thread");
    self.stealth.combatstate = undefined;
    return;
  } else if(isDefined(self.stealth.combatstate)) {
    return;
  }

  self endon(#"death");
  self endon(#"stealth_disabled");
  self endon(#"stop_player_combat_state_thread");
  self endon(#"disconnect");
  childthread playerattackedmonitor();
  childthread combatstate_updatethread();
  self.stealth.combatstate = spawnStruct();
  self.stealth.combatstate.name = "stealth";
  self.stealth.combatstate.type = "idle";
  self.stealth.combatstate.updatefuncs = [];
  oldcombatenemies = [];
  oldhuntenemies = [];

  while(true) {
    utility::ent_flag_wait("stealth_enabled");
    oldcombatenemies = function_5713d46873b29625(oldcombatenemies);
    oldcombatenemies = function_46f9072493651dc9(oldcombatenemies);
    oldhuntenemies = function_5713d46873b29625(oldhuntenemies);
    oldhuntenemies = function_46f9072493651dc9(oldhuntenemies);
    combatenemies = [];
    huntenemies = [];
    var_3d1005faa0dbf338 = 0;

    if(isDefined(self.lastattackedtime) && !utility::time_has_passed(self.lastattackedtime, 10)) {
      var_3d1005faa0dbf338 = 1;
    }

    investigating = 0;

    foreach(enemy in getaiarray("axis")) {
      if(!isalive(enemy)) {
        continue;
      }

      if(!arraycontains(oldcombatenemies, enemy)) {
        if(enemy utility::doinglongdeath()) {
          continue;
        }

        if(enemy.script == "pain") {
          continue;
        }
      }

      if(enemy[[enemy.fnisinstealthcombat]]()) {
        if(isDefined(self.stealth.combatstate.maxcombatdist)) {
          dist = self.stealth.combatstate.maxcombatdist;

          if(distancesquared(self.origin, enemy.origin) > squared(dist)) {
            huntenemies[huntenemies.size] = enemy;
            continue;
          }
        }

        combatenemies[combatenemies.size] = enemy;

        if(var_3d1005faa0dbf338) {
          continue;
        }

        if(enemy.enemy != self) {
          continue;
        }

        if(enemy cansee(self)) {
          var_3d1005faa0dbf338 = 1;
        }
      } else if(enemy[[enemy.fnisinstealthhunt]]()) {
        huntenemies[huntenemies.size] = enemy;
      }

      if(enemy[[enemy.fnisinstealthinvestigate]]()) {
        investigating = 1;
      }
    }

    lastname = self.stealth.combatstate.name;
    lasttype = self.stealth.combatstate.type;
    name = lastname;
    type = undefined;

    if(name == "stealth" && investigating) {
      type = "investigate";
    }

    if(lastname == "combat") {
      if(combatenemies.size == 0) {
        name = "stealth";

        if(arrayintersection(oldcombatenemies, huntenemies).size > 0) {
          type = "hunt";
        } else if(huntenemies.size == 0) {
          type = "all_clear";
        } else {
          type = "combat_clear";
        }
      } else if(lasttype == "unaware" && var_3d1005faa0dbf338) {
        type = "aware";
      }
    } else if(combatenemies.size > 0) {
      name = "combat";

      if(var_3d1005faa0dbf338) {
        type = "aware";
      } else {
        type = "unaware";
      }
    } else if(lasttype == "hunt" && huntenemies.size == 0) {
      type = "all_clear";
    }

    if(name == "stealth" && !isDefined(type) && lasttype == "investigate") {
      type = "idle";
    }

    if(name != lastname || isDefined(type) && type != lasttype) {
      self.stealth.combatstate.name = name;
      self.stealth.combatstate.type = type;
      self notify(#"player_combat_state_updated", name, type);
    }

    oldcombatenemies = combatenemies;
    oldhuntenemies = huntenemies;
    waitframe();
  }
}

function combatstate_updatethread() {
  while(true) {
    self waittill(#"player_combat_state_updated", name, type);

    foreach(func in self.stealth.combatstate.updatefuncs) {
      self thread[[func]](name, type);
    }
  }
}

function combatstate_addupdatefunc(key, func) {
  assert(isPlayer(self));
  assert(isDefined(self.stealth));
  assert(isDefined(self.stealth.combatstate));
  assert(isDefined(key), "<dev string:x24>");
  assert(!isDefined(self.stealth.combatstate.updatefuncs[key]), "<dev string:x4e>" + key + "<dev string:x6f>");
  self.stealth.combatstate.updatefuncs[key] = func;
}

function combatstate_removeupdatefunc(key) {
  assert(isPlayer(self));
  assert(isDefined(self.stealth));
  assert(isDefined(self.stealth.combatstate));
  assert(isDefined(key), "<dev string:x24>");
  assert(isDefined(self.stealth.combatstate.updatefuncs[key]), "<dev string:x4e>" + key + "<dev string:x80>");
  self.stealth.combatstate.updatefuncs[key] = undefined;
}

function playerattackedmonitor() {
  while(true) {
    level utility::waittill_any("an_enemy_shot", "enemy_grenade_fire");
    self.lastattackedtime = gettime();
  }
}

function function_27dd5d2c74369543(var_986744a992e6147f) {
  if(isDefined(level.var_b653857f5e010681)) {
    return level.var_b653857f5e010681[var_986744a992e6147f];
  }

  return -1;
}

function stealthhints_thread() {
  self endon(#"stealth_disabled");
  self.stealth.hints = spawnStruct();
  self.stealth.hints.causeofdeath = undefined;
  self.stealth.hints.investigators = [];
  self.stealth.hints.deathhints["footstep_sprint"] = function_27dd5d2c74369543(%"hash_4440006f6dd71854");
  self.stealth.hints.deathhints["gunshot_suppressed"] = function_27dd5d2c74369543(%"hash_6edba37d6ef71d47");
  self.stealth.hints.deathhints["proximity_speed"] = function_27dd5d2c74369543(%"hash_60c0af92f2c2f9cb");
  self.stealth.hints.deathhints["sight_standing"] = function_27dd5d2c74369543(%"hash_4e3b484fc8be701a");
  self.stealth.hints.deathhints["gunshot"] = function_27dd5d2c74369543(%"hash_1747bc9a7c8035f6");
  self.stealth.hints.deathhints["footstep_walk"] = function_27dd5d2c74369543(%"hash_2407b15141d19bb0");
  childthread stealthhints_eventmonitor();
  childthread stealthhints_deathmonitor();
  childthread stealthhints_combatmonitor();
}

function stealthhints_eventmonitor() {
  self endon(#"death");

  while(isalive(self)) {
    utility::ent_flag_wait("stealth_enabled");
    level waittill(#"stealth_event", event, receiver);

    if(!isalive(receiver)) {
      continue;
    }

    if(event.entity != level.player) {
      continue;
    }

    if(!utility::ent_flag("stealth_enabled")) {
      self.stealth.hints.causeofdeath = undefined;
      self.stealth.hints.investigators = [];
      continue;
    }

    if(utility::any_groups_in_combat()) {
      if(event.type != "combat") {
        continue;
      }

      var_41ca80c0a8279852 = 0;

      foreach(guy in getaiarray(receiver.team)) {
        if(guy == receiver) {
          continue;
        }

        if(guy[[guy.fnisinstealthcombat]]()) {
          var_41ca80c0a8279852 = 1;
          break;
        }
      }

      if(var_41ca80c0a8279852) {
        continue;
      }
    }

    eventtype = event.typeorig;

    if(eventtype == "gunshot" && level.hassuppressedweapons) {
      eventtype = "gunshot_suppressed";
    } else if((eventtype == "sight" || eventtype == "proximity") && self issprinting()) {
      eventtype = "footstep_sprint";
    } else if(eventtype == "proximity" && length2dsquared(level.player getvelocity()) > 11025) {
      eventtype = "proximity_speed";
    } else if(eventtype == "sight" && self getstance() == "stand") {
      eventtype = "sight_standing";
    }

    if(!isDefined(self.stealth.hints.deathhints[eventtype])) {
      continue;
    }

    if(arraycontains(self.stealth.hints.investigators, receiver)) {
      continue;
    }

    childthread stealthhints_aimonitor(receiver, eventtype);
  }
}

function stealthhints_aimonitor(ai, eventtype) {
  self endon(#"combat_started");
  self endon(#"stealth_enabled");
  self.stealth.hints.investigators[self.stealth.hints.investigators.size] = ai;

  if(ai[[ai.fnisinstealthhunt]]()) {
    ai utility::delaythread(10, &utility::send_notify, "stealthHints_timeout");
    ai utility::waittill_any("stealth_combat", "death", "stealthHints_timeout");
  } else if(ai[[ai.fnisinstealthinvestigate]]()) {
    ai utility::waittill_any("stealth_idle", "stealth_combat", "death");
  }

  self.stealth.hints.investigators = arrayremove(self.stealth.hints.investigators, ai);

  if(!isalive(ai) || !ai[[ai.fnisinstealthcombat]]()) {
    return;
  }

  self.stealth.hints.causeofdeath = eventtype;
  self.stealth.hints.investigators = [];
  self notify(#"combat_started");
}

function stealthhints_deathmonitor() {
  self waittill(#"death");

  if(!utility::ent_flag("stealth_enabled")) {
    return;
  }

  if(isDefined(level.custom_death_quote)) {
    return;
  }

  if(!isDefined(self.stealth.hints.causeofdeath)) {
    return;
  }

  if(level.var_81b1b261c9146d1) {
    return;
  }

  level.custom_death_quote = self.stealth.hints.deathhints[self.stealth.hints.causeofdeath];
}

function stealthhints_combatmonitor() {
  self endon(#"death");

  while(true) {
    if(level.laststandentered) {
      self waittill(#"last_stand_exit");
    } else {
      utility::ent_flag_wait("stealth_enabled");
    }

    while(!isDefined(self.stealth.hints.causeofdeath)) {
      waitframe();
    }

    while(utility::any_groups_in_combat()) {
      waitframe();
    }

    self.stealth.hints.causeofdeath = undefined;
  }
}