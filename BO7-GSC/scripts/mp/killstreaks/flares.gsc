/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\flares.gsc
*********************************************/

#using scripts\mp\utility\weapon_utility;

#namespace flares;

function flares_monitor(flarecount) {
  self.flaresreservecount = flarecount;
  self.flareslive = [];
  thread ks_laserguidedmissile_handleincoming();
}

function flares_playFX(fxoverride, fxtagoverride, var_d9182dc9639f4c61) {
  flarestag = "tag_origin";

  if(!isDefined(fxoverride)) {
    fxoverride = "vehicle_flares";
  }

  if(isDefined(fxtagoverride)) {
    flarestag = fxtagoverride;
  }

  if(!isDefined(var_d9182dc9639f4c61)) {
    var_d9182dc9639f4c61 = "ks_apache_flares";
  }

  playsoundatpos(self gettagorigin(flarestag), var_d9182dc9639f4c61);
  playFXOnTag(level._effect[fxoverride], self, flarestag);
}

function flares_deploy() {
  flare = spawn("script_origin", self.origin + (0, 0, -256));
  flare.targetname = "flares_deploy";
  flare.angles = self.angles;
  flare movegravity((0, 0, -1), 5);
  self.flareslive[self.flareslive.size] = flare;
  flare thread flares_deleteaftertime(5, 2, self);
  return flare;
}

function flares_deleteaftertime(delaydelete, var_5c673c6f213e79d0, vehicle) {
  assert(!isDefined(var_5c673c6f213e79d0) || var_5c673c6f213e79d0 < delaydelete, "<dev string:x24>");

  if(isDefined(var_5c673c6f213e79d0) && isDefined(vehicle)) {
    delaydelete -= var_5c673c6f213e79d0;
    wait var_5c673c6f213e79d0;

    if(isDefined(vehicle)) {
      vehicle.flareslive = arrayremove(vehicle.flareslive, self);
    }
  }

  wait delaydelete;
  self delete();
}

function flares_getnumleft(vehicle) {
  return vehicle.flaresreservecount;
}

function flares_areavailable(vehicle) {
  flares_cleanflareslivearray(vehicle);
  return vehicle.flaresreservecount > 0 || vehicle.flareslive.size > 0;
}

function flares_getflarereserve(vehicle) {
  assert(vehicle.flaresreservecount > 0, "<dev string:x79>");
  flares_reducereserves(vehicle);
  vehicle thread flares_playFX();
  flare = vehicle flares_deploy();
  return flare;
}

function flares_cleanflareslivearray(vehicle) {
  vehicle.flareslive = function_5713d46873b29625(vehicle.flareslive);
}

function flares_getflarelive(vehicle) {
  flares_cleanflareslivearray(vehicle);
  flare = undefined;

  if(vehicle.flareslive.size > 0) {
    flare = vehicle.flareslive[vehicle.flareslive.size - 1];
  }

  return flare;
}

function ks_laserguidedmissile_handleincoming() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  self endon(#"hash_ea03bb97ff12ccc9");

  while(flares_areavailable(self)) {
    level waittill(#"laserguidedmissiles_incoming", player, missiles, target);

    if(target != self) {
      continue;
    }

    if(!isarray(missiles)) {
      missiles = [missiles];
    }

    foreach(missile in missiles) {
      if(isvalidmissile(missile)) {
        level thread ks_laserguidedmissile_monitorproximity(missile, player, player.team, target);
      }
    }
  }
}

function ks_laserguidedmissile_monitorproximity(missile, player, team, target) {
  target endon(#"death");
  missile endon(#"death");
  missile endon(#"hash_dc42d56814fb9c83");

  while(flares_areavailable(target)) {
    if(!isDefined(target) || !isvalidmissile(missile)) {
      break;
    }

    center = target getpointinbounds(0, 0, 0);

    if(distancesquared(missile.origin, center) < 4000000) {
      flare = flares_getflarelive(target);

      if(!isDefined(flare)) {
        flare = flares_getflarereserve(target);
      }

      weapon_utility::clearprojectilelockedon(missile);
      missile missile_settargetEnt(flare);
      missile notify(#"missile_pairedwithflare");
      break;
    }

    waitframe();
  }
}

function flares_handleincomingsam(functionoverride) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  self endon(#"hash_ea03bb97ff12ccc9");

  for(;;) {
    level waittill(#"sam_fired", player, missilegroup, locktarget);

    if(locktarget != self) {
      continue;
    }

    if(isDefined(functionoverride)) {
      level thread[[functionoverride]](player, player.team, locktarget, missilegroup);
      continue;
    }

    level thread flares_watchsamproximity(player, player.team, locktarget, missilegroup);
  }
}

function flares_watchsamproximity(player, missileteam, missiletarget, missilegroup) {
  level endon(#"game_ended");
  missiletarget endon(#"death");

  while(true) {
    center = missiletarget getpointinbounds(0, 0, 0);
    curdist = [];

    for(i = 0; i < missilegroup.size; i++) {
      if(isDefined(missilegroup[i])) {
        curdist[i] = distance(missilegroup[i].origin, center);
      }
    }

    for(i = 0; i < curdist.size; i++) {
      if(isDefined(curdist[i])) {
        if(curdist[i] < 4000 && missiletarget.flaresreservecount > 0) {
          flares_reducereserves(missiletarget);
          missiletarget thread flares_playFX();
          newtarget = missiletarget flares_deploy();

          for(j = 0; j < missilegroup.size; j++) {
            if(isDefined(missilegroup[j])) {
              weapon_utility::clearprojectilelockedon(missilegroup[j]);
              missilegroup[j] missile_settargetEnt(newtarget);
              missilegroup[j] notify(#"missile_pairedwithflare");
            }
          }

          return;
        }
      }
    }

    waitframe();
  }
}

function flares_handleincomingstinger(functionoverride, fxlocoverride) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  self endon(#"hash_ea03bb97ff12ccc9");

  if(!isDefined(self.flareslive)) {
    self.flareslive = [];
  }

  for(;;) {
    level waittill(#"hash_ce76d1b9712b5276", player, missile, locktarget);

    if(locktarget != self) {
      continue;
    }

    if(isDefined(functionoverride)) {
      missile thread[[functionoverride]](player, player.team, locktarget, fxlocoverride);
      continue;
    }

    missile thread flares_watchstingerproximity(player, player.team, locktarget, fxlocoverride);
  }
}

function flares_watchstingerproximity(player, missileteam, missiletarget, fxtagoverride) {
  self endon(#"death");

  while(true) {
    if(!isDefined(missiletarget)) {
      break;
    }

    center = missiletarget getpointinbounds(0, 0, 0);
    curdist = distance(self.origin, center);

    if(curdist < 4000 && missiletarget.flaresreservecount > 0) {
      flares_reducereserves(missiletarget);
      missiletarget thread flares_playFX(undefined, fxtagoverride);
      newtarget = missiletarget flares_deploy();
      weapon_utility::clearprojectilelockedon(self);
      self missile_settargetEnt(newtarget);
      self notify(#"missile_pairedwithflare");
      return;
    }

    waitframe();
  }
}

function flares_reducereserves(flaresholder) {
  flaresholder.flaresreservecount--;

  if(isPlayer(flaresholder.owner)) {
    flaresholder.owner setclientomnvar("ui_killstreak_flares", flaresholder.flaresreservecount);
  }
}

function ks_setup_manual_flares(num_flares, button_action, var_5b08cff65da8e577, var_767f35e3381cae66) {
  self.flaresreservecount = num_flares;
  self.flareslive = [];

  if(isDefined(var_5b08cff65da8e577)) {
    self.owner setclientomnvar(var_5b08cff65da8e577, num_flares);
  }

  thread ks_manualflares_watchuse(button_action, var_5b08cff65da8e577);
  thread ks_manualflares_handleincoming(var_767f35e3381cae66);
}

function ks_manualflares_watchuse(button_action, omnvar_name) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  self endon(#"hash_ea03bb97ff12ccc9");

  if(!isai(self.owner)) {
    self.owner notifyonplayercommand("manual_flare_popped", button_action);
  }

  while(flares_getnumleft(self)) {
    self.owner waittill(#"manual_flare_popped");
    flare = flares_getflarereserve(self);

    if(isDefined(flare) && isDefined(self.owner) && !isai(self.owner)) {
      self.owner playlocalsound("ks_ac130_flares");

      if(isDefined(omnvar_name)) {
        self.owner setclientomnvar(omnvar_name, flares_getnumleft(self));
      }
    }
  }
}

function ks_manualflares_handleincoming(omnvar_name) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  self endon(#"hash_ea03bb97ff12ccc9");

  while(flares_areavailable(self)) {
    self waittill(#"hash_f25d2c528d26cba3", missiles);

    if(!isDefined(missiles)) {
      continue;
    }

    self.owner thread ks_watch_death_stop_sound(self, "missile_incoming");

    if(isDefined(omnvar_name)) {
      var_b6f761bcc4f8dde4 = vectorNormalize(missiles[0].origin - self.origin);
      var_5d91234c48766529 = vectorNormalize(anglestoright(self.angles));
      vec_dot = vectordot(var_b6f761bcc4f8dde4, var_5d91234c48766529);
      dir_index = 1;

      if(vec_dot > 0) {
        dir_index = 2;
      } else if(vec_dot < 0) {
        dir_index = 3;
      }

      self.owner setclientomnvar(omnvar_name, dir_index);
    }

    foreach(missile in missiles) {
      if(isvalidmissile(missile)) {
        thread ks_manualflares_monitorproximity(missile);
      }
    }
  }
}

function ks_manualflares_monitorproximity(missile) {
  self endon(#"death");
  missile endon(#"death");

  while(true) {
    if(!isDefined(self) || !isvalidmissile(missile)) {
      break;
    }

    center = self getpointinbounds(0, 0, 0);

    if(distancesquared(missile.origin, center) < 4000000) {
      flare = flares_getflarelive(self);

      if(isDefined(flare)) {
        weapon_utility::clearprojectilelockedon(missile);
        missile missile_settargetEnt(flare);
        missile notify(#"missile_pairedwithflare");
        self.owner stoplocalsound("missile_incoming");
        break;
      }
    }

    waitframe();
  }
}

function ks_watch_death_stop_sound(vehicle, sound) {
  self endon(#"disconnect");
  vehicle waittill(#"death");
  self stoplocalsound(sound);
}