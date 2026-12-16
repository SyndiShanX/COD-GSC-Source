/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_27f25067f25f18e3.gsc
**********************************************/

#using script_1d517e4b72132535;
#using script_260830c4068c44eb;
#using script_7b86b7ae0a3ab923;
#using script_cb233a7d6343014;
#using scripts\anim\battlechatter;
#using scripts\common\utility;

#namespace stealth_manager_cpmp;

function main() {
  stealth_manager::main();
  assert(isDefined(level.stealth), "<dev string:x24>");
  level.stealth.fnaddeventplaybcs = &battlechatter::addeventplaybcs;
  level.fngetcorpsearrayfunc = &get_corpse_array;
  level.stealth.fngetplayerdrone = &get_player_drone;
  level.var_d2acb1f87b1cb3ad = &function_d2acb1f87b1cb3ad;
  level.var_5e2fb909eaff2aac = &function_7740b66d6d42e29;
  level thread function_11d5fb4e16a98798();
  set_detect_ranges();
  set_corpse_detect_ranges();
  level thread threat_sight::threat_sight_set_enabled(1);
  level thread manager_thread();
  level thread update_stealth_spotted_thread();

  if(utility::issharedfuncdefined(#"stealth", #"init")) {
    [[utility::getsharedfunc(#"stealth", #"init")]]();
  }
}

function function_d2acb1f87b1cb3ad() {
  if(utility::issharedfuncdefined(#"stealth_enemy", #"init")) {
    self[[utility::getsharedfunc(#"stealth_enemy", #"init")]]();
  }
}

function function_7740b66d6d42e29(bspotted) {
  if(utility::issharedfuncdefined(#"stealth", #"spotted_event_handler")) {
    self[[utility::getsharedfunc(#"stealth", #"spotted_event_handler")]](bspotted);
  }
}

function empty(param_1, param_2, param_3, param_4, param_5, param_6, param_7, param_8, param_9, param_10) {}

function set_detect_ranges() {}

function set_corpse_detect_ranges() {
  array["sight_dist"] = 512;
  array["detect_dist"] = 256;
  array["found_dist"] = 128;
  corpse::set_corpse_ranges(array);
}

function function_11d5fb4e16a98798() {
  while(!isDefined(level.stealth)) {
    waitframe();
  }

  hiddenranges["prone"] = 1000;
  hiddenranges["crouch"] = 2000;
  hiddenranges["stand"] = getdvarint(@ "hash_113e6612d6e3bb87", 2750);
  var_cd13efba31ed7919["prone"] = 150;
  var_cd13efba31ed7919["crouch"] = 350;
  var_cd13efba31ed7919["stand"] = 600;
  hiddenranges["shadow_prone"] = 0.05;
  hiddenranges["shadow_crouch"] = 0.05;
  hiddenranges["shadow_stand"] = 0.3;
  spottedranges["prone"] = 1500;
  spottedranges["crouch"] = 2500;
  spottedranges["stand"] = getdvarint(@ "hash_4689de43493d4968", 3250);
  var_961e1ea3c0e00f2e["prone"] = 250;
  var_961e1ea3c0e00f2e["crouch"] = 1000;
  var_961e1ea3c0e00f2e["stand"] = 1800;
  spottedranges["shadow_prone"] = 0.01;
  spottedranges["shadow_crouch"] = 0.02;
  spottedranges["shadow_stand"] = 0.38;
  var_539b732c92b1a610["prone"] = 0;
  var_539b732c92b1a610["crouch"] = 0;
  var_539b732c92b1a610["stand"] = 0;
  var_fb7f8ee8f9e0bc4d["prone"] = 0;
  var_fb7f8ee8f9e0bc4d["crouch"] = 0;
  var_fb7f8ee8f9e0bc4d["stand"] = 0;
  utility::set_detect_ranges(hiddenranges, spottedranges);
  utility::set_min_detect_range_darkness(var_cd13efba31ed7919, var_961e1ea3c0e00f2e);
  utility::function_b8f117b8ee39614c(var_539b732c92b1a610, var_fb7f8ee8f9e0bc4d);

  if(isDefined(level.var_73c29b24b6b8b961)) {
    [[level.var_73c29b24b6b8b961]]();
  }
}

function manager_thread() {
  while(true) {
    utility::flag_wait("stealth_enabled");
    threat_sight_set_dvar(1);
    utility::flag_wait("stealth_spotted");

    if(!utility::flag("stealth_enabled")) {
      continue;
    }

    stealth_manager::event_change("spotted");
    utility::flag_waitopen("stealth_spotted");

    if(!utility::flag("stealth_enabled")) {
      continue;
    }

    stealth_manager::event_change("hidden");
    waittillframeend();
  }
}

function threat_sight_set_dvar(enabled) {
  if(enabled && !getstealththreatsightenabled()) {
    return;
  }

  setDvar(@ "ai_threatsight", enabled);
}

function update_stealth_spotted_thread() {
  waitframe();
  wasspotted = 0;

  while(true) {
    bspotted = stealth_manager::anyone_in_combat();

    if(bspotted) {
      if(!wasspotted && isDefined(level.stealth.stealth_spotted_delay) && level.stealth.stealth_spotted_delay > 0) {
        wait level.stealth.stealth_spotted_delay;

        if(!stealth_manager::anyone_in_combat()) {
          waitframe();
          continue;
        }
      }

      if(!utility::flag("stealth_spotted")) {
        utility::flag_set("stealth_spotted");

        foreach(player in level.players) {
          if(isDefined(player.stealth)) {
            if(isDefined(level.var_5e2fb909eaff2aac)) {
              player[[level.var_5e2fb909eaff2aac]](1);
            }

            mygroupflagname = player utility::get_group_flagname("stealth_spotted");
            utility::flag_set(mygroupflagname);
          }
        }
      }
    } else if(utility::flag("stealth_spotted")) {
      utility::flag_clear("stealth_spotted");

      foreach(player in level.players) {
        if(isDefined(player.stealth)) {
          if(isDefined(level.var_5e2fb909eaff2aac)) {
            player[[level.var_5e2fb909eaff2aac]](0);
          }

          mygroupflagname = player utility::get_group_flagname("stealth_spotted");
          utility::flag_clear(mygroupflagname);
        }
      }
    }

    wasspotted = bspotted;
    waitframe();
  }
}

function get_corpse_array() {
  if(!isDefined(level.stealth.corpses)) {
    return [];
  }

  foreach(i, v in level.stealth.corpses) {
    if(!isDefined(level.stealth.corpses[i])) {
      level.stealth.corpses[i] = undefined;
    }
  }

  return level.stealth.corpses;
}

function monitor_death_thread(rangeauto = 480, rangesight = 1200, rangeperipheral = 1500) {
  other = undefined;
  team = self.team;
  self waittill(#"death");

  if(isDefined(self.stealth.override_damage_auto_range)) {
    rangeauto = self.stealth.override_damage_auto_range;
  } else if(isDefined(level.stealth.override_damage_auto_range)) {
    rangeauto = level.stealth.override_damage_auto_range;
  }

  if(isDefined(self.stealth.override_damage_sight_range)) {
    rangesight = self.stealth.override_damage_sight_range;
  } else if(isDefined(level.stealth.override_damage_sight_range)) {
    rangesight = level.stealth.override_damage_sight_range;
  }

  if(isDefined(self.stealth.var_cb5942db012d8899)) {
    rangeperipheral = self.stealth.var_cb5942db012d8899;
  } else if(isDefined(level.stealth.var_cb5942db012d8899)) {
    rangeperipheral = level.stealth.var_cb5942db012d8899;
  }

  body = self getcorpseentity();

  if(isDefined(body)) {
    level.stealth.corpses[body getentitynumber()] = body;
  }

  if(!isDefined(self.lastattacker)) {
    return;
  }

  other = self.lastattacker;

  if(!isPlayer(other) && !isPlayer(other.owner)) {
    return;
  }

  if(isDefined(other.owner)) {
    other = other.owner;
  }

  if(!isDefined(other.team) || other.team == team) {
    return;
  }

  if(function_db0bfa4e0a29d123(self.damagemod)) {
    stealtheventbroadcast("ally_hurt_peripheral", self, other, rangeauto, rangeperipheral, self.damagemod);
    stealtheventbroadcast("ally_killed", self, other, rangeauto, rangesight, self.damagemod);
  }
}

function get_player_drone(player) {
  var_7237854e3be197ca = player.scout_drone;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  var_7237854e3be197ca = player.emp_drone;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }
}