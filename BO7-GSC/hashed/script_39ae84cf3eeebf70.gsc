/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_39ae84cf3eeebf70.gsc
**********************************************/

#using script_353e34c229ca1589;
#using scripts\common\trace;
#using scripts\mp\gametypes\escort_horde_abilities;
#using scripts\mp\hud_util;

#namespace namespace_168457380d58ba54;

function function_df64aacc56a216e9() {
  escort_horde_abilities::addpowerbutton(level.var_4479e9972597d33.zombie, "jump", ["+speed_throw", "+toggleads_throw", "+ads_akimbo_accessible"], &playerzombiejump, 0, undefined, &playerzombiejumpcleanup, undefined, &"mp_zxp/charged_jump", undefined, 6, "jumpStatus", "jumpProgress");
  escort_horde_abilities::addpowerbutton(level.var_4479e9972597d33.zombie, "jumpStop", ["-speed_throw", "-toggleads_throw", "-ads_akimbo_accessible"], &playerzombiejumpstop, 0);
}

function playerzombiejump(powerstruct, powerref) {
  if(!isDefined(self)) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"zombie_unset");
  self endon(#"hash_b05e9bc67fd87802");
  var_c94e8329c2d87e2c = -1;
  self.var_48eff98c29fa8dc7 = undefined;
  var_3dee97d313b257a2 = getdvarfloat(@ "hash_2fc6c2dc7f9c722a", 1);
  var_d6176c3e286314b5 = getdvarfloat(@ "hash_f3adfe2ba0c4e72e", 0.25);
  var_2f81976b1022304c = getdvarint(@ "hash_69111e35067f9d8f", var_c94e8329c2d87e2c);
  var_c1cdd62e11b7d616 = var_3dee97d313b257a2 * level.framedurationseconds;
  self.jumpfraction = 0;
  self allowmelee(0);
  self disableoffhandweapons();
  var_99f0d49aff00fc07 = undefined;
  progress = 0;

  if(!isDefined(self.var_4026b2b0e0c125b3) || gettime() > self.var_4026b2b0e0c125b3) {
    self.var_4026b2b0e0c125b3 = gettime() + 500;
  }

  if(isDefined(powerstruct.powers[powerref].statusupdate)) {
    escort_horde_abilities::function_d4df5ef344368edd(powerstruct.powers[powerref].statusupdate, 0);
  }

  while(!function_527862dcf2382913()) {
    if(level.var_4479e9972597d33.hudserver) {
      self.powershud[powerref].barelem hud_util::updatebar(self.jumpfraction, 0);
    } else {
      self.powershud[powerref].frac = self.jumpfraction;
    }

    prevfrac = self.jumpfraction;
    self.jumpfraction += var_c1cdd62e11b7d616;

    if(self.jumpfraction >= 1) {
      self.jumpfraction = 1;

      if(var_2f81976b1022304c >= 0) {
        if(!isDefined(var_99f0d49aff00fc07)) {
          var_99f0d49aff00fc07 = gettime() + var_2f81976b1022304c * 1000;
        }

        if(gettime() >= var_99f0d49aff00fc07) {
          break;
        }
      }
    }

    if(level.var_4479e9972597d33.hudserver && prevfrac < var_d6176c3e286314b5 && self.jumpfraction >= var_d6176c3e286314b5) {
      self.powershud[powerref].barelem.bar.color = (0, 1, 0);
    }

    if(prevfrac < 1 && self.jumpfraction >= 1) {}

    if(isDefined(powerstruct.powers[powerref].progressupdate)) {
      progress = maxint(int(self.jumpfraction * 100), 0);
      escort_horde_abilities::function_d4df5ef344368edd(powerstruct.powers[powerref].progressupdate, progress);
    }

    waitframe();
  }

  thread function_ec2d67cad8fca82(powerstruct, powerref);
}

function playerzombiejumpcleanup(powerstruct, powerref, docooldown) {
  if(docooldown) {
    thread escort_horde_abilities::playerpowerstartcooldown(powerstruct, powerref);
  }

  self.var_6b2acdf404a4c7c2 = undefined;
  self.jumpfraction = undefined;
}

function function_527862dcf2382913() {
  zombie = self;

  if(!isDefined(zombie) || !zombie game_utility_mp::ismutationgamemodezombie()) {
    return true;
  }

  if(zombie meleeButtonPressed() || zombie attackButtonPressed()) {
    zombie.var_6b2acdf404a4c7c2 = 1;
    return true;
  }

  if(zombie getstance() == "prone") {
    zombie.var_48eff98c29fa8dc7 = "MP_BR_INGAME/ZMB_CHARGED_JUMP_ERROR_PRONE";
    return true;
  }

  if(zombie isswimunderwater()) {
    zombie.var_48eff98c29fa8dc7 = "MP_BR_INGAME/ZMB_CHARGED_JUMP_ERROR_UNDERWATER";
    return true;
  }

  if(zombie ishanging()) {
    zombie.var_48eff98c29fa8dc7 = "MP_BR_INGAME/ZMB_CHARGED_JUMP_ERROR_HANGING";
    return true;
  }

  return false;
}

function function_a25bd3f73acabb1e() {
  if(level.var_4479e9972597d33.var_ce078b9803c2e17c != 0) {
    end = self.origin + (0, 0, level.var_4479e9972597d33.var_ce078b9803c2e17c);
    result = playerphysicstrace(self.origin, end);

    if(result != end) {
      return false;
    }
  }

  if(level.var_4479e9972597d33.var_ce078e9803c2e815 != 0) {
    start = self getEye();
    end = start + (0, 0, level.var_4479e9972597d33.var_ce078e9803c2e815);
    radius = 10;
    height = 20;
    contents = trace::create_contents(0, 1, 0, 1, 0, 0, 1);
    result = trace::capsule_trace(start, end, radius, height, (0, 0, 0), self, contents);

    if(result["fraction"] != 1) {
      return false;
    }
  }

  return true;
}

function function_e2c3d5fb10eafa33() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self allowjump(0);
  self setscriptablepartstate("skydiveVfx", "enabled_zombie", 0);
  wait 0.2;
  self enableoffhandweapons();
  self notify(#"hash_dc912c839c40e708");

  while(!function_ee4ddb054cefb82()) {
    waitframe();
  }

  self notify(#"hash_e2935a0fa79b9336");
  self setscriptablepartstate("skydiveVfx", "default", 0);
  self playsoundtoplayer("zxp_splat_plr", self, self);
  self playSound("zmb_npc_breath_land_hi", self, self);
  self playSound("zxp_splat_npc", self, self);
  wait 0.2;
  self allowmelee(1);
  self allowjump(1);
}

function function_86a4497ad6c126f7() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"zombie_unset");
  var_6270bf80abebca4b = getdvarfloat(@ "hash_1df491267fcc6307", 400);

  if(var_6270bf80abebca4b <= 0) {
    return;
  }

  maxspeed = getdvarfloat(@ "hash_a60f6bc28d9bc0c6", 1400);
  wait 0.2;

  while(!function_ee4ddb054cefb82()) {
    movementinput = self getnormalizedmovement();

    if(length(movementinput) > 0) {
      worlddir = rotatevector((movementinput[0], -1 * movementinput[1], 0), self.angles);
      velocity = self getvelocity();
      speed = length(velocity);
      var_24b974ad4db020a6 = worlddir * var_6270bf80abebca4b * level.framedurationseconds;
      newvel = velocity + var_24b974ad4db020a6;
      newspeed = length(newvel);

      if(newspeed <= maxspeed) {
        self setvelocity(newvel);
      } else if(speed < maxspeed) {
        newvel = vectorNormalize(newvel) * maxspeed;
        self setvelocity(newvel);
      }
    }

    waitframe();
  }
}

function function_ee4ddb054cefb82() {
  return self isonground() || self isonladder() || self ismantling() || self isswimming();
}

function playerapplyjumpvelocity(angledir, maxjumpvelocity, fraction, startoffset) {
  var_bec4d8001ab9cc86 = 1;
  start_origin_offset = (0, 0, 20);

  if(!isDefined(startoffset)) {
    startoffset = start_origin_offset;
  }

  player_angles = angledir;
  ground_normal = (0, 0, 1);
  fwd = (1, 0, 0);

  if(getdvarint(@ "hash_ce6d7d66848cdbcc", var_bec4d8001ab9cc86)) {
    if(level.var_4479e9972597d33.var_47e0aeae104c21b9) {
      ground_normal = get_ground_normal();

      if(!isDefined(ground_normal)) {
        ground_normal = (0, 0, 1);
      }
    }

    yawangles = (0, player_angles[1], 0);
    right = anglestoright(yawangles);
    fwd = vectorcross(ground_normal, right);
    fwd_angles = vectortoangles(fwd);
    ground_pitch = angleclamp180(fwd_angles[0]);
    min_pitch = -85;
    max_pitch = ground_pitch;
    player_pitch = player_angles[0];

    if(player_pitch > ground_pitch) {
      player_pitch = ground_pitch;
    }

    var_d01e318b66fb6024 = getdvarfloat(@ "hash_9ec479015407c245", -45);
    var_cffb3f8b66d53736 = getdvarfloat(@ "hash_9ee78301542e1ffb", 0);
    frac = (player_pitch - min_pitch) / (max_pitch - min_pitch);
    var_b9a59b24d2735ebd = var_cffb3f8b66d53736 + frac * (var_d01e318b66fb6024 - var_cffb3f8b66d53736);
    player_angles = (player_pitch + var_b9a59b24d2735ebd, player_angles[1], player_angles[2]);
  }

  pitch_add = getdvarfloat(@ "hash_cf56037c34ea141f", 0);

  if(pitch_add != 0) {
    player_angles = (player_angles[0] + pitch_add, player_angles[1], player_angles[2]);
  }

  dir = anglesToForward(player_angles);
  velocity = dir * fraction * maxjumpvelocity;
  velocity = (velocity[0], velocity[1], 450);
  startorg = self.origin + startoffset;
  self setOrigin(startorg, 0);
  self setvelocity(velocity);
  glassradiusdamage(self.origin + (0, 0, 30), 30, 50, 51);
  fwddir = anglesToForward(self.angles);
  radorg = self.origin + (0, 0, 30) + fwddir * 15;
  radiusdamage(radorg, 100, 1, 1);
}

function get_ground_normal(traceignore, debug) {
  if(!isDefined(traceignore)) {
    ignore = self;
  } else {
    ignore = traceignore;
  }

  if(!isDefined(debug)) {
    debug = 0;
  }

  ignorelist = [ignore];
  tracepoints = [self.origin];
  i = -1;

  while(i <= 1) {
    j = -1;

    while(j <= 1) {
      corner = ignore getpointinbounds(i, j, 0);
      corner = (corner[0], corner[1], self.origin[2]);
      tracepoints[tracepoints.size] = corner;
      j += 2;
    }

    i += 2;
  }

  avgnormal = (0, 0, 0);
  tracehitcount = 0;

  foreach(point in tracepoints) {
    trace = trace::_bullet_trace(point + (0, 0, 4), point + (0, 0, -16), 0, ignorelist);
    tracehit = trace["fraction"] > 0 && trace["fraction"] < 1;

    if(tracehit) {
      avgnormal += trace["normal"];
      tracehitcount++;
    }

    if(debug) {
      if(tracehit) {
        line(point, point + trace["<dev string:x24>"] * 30, (0, 1, 0));
        continue;
      }

      sphere(point, 3, (1, 0, 0));
    }
  }

  if(tracehitcount > 0) {
    avgnormal /= tracehitcount;

    if(debug) {
      line(self.origin, self.origin + avgnormal * 20, (1, 1, 1));
    }

    return avgnormal;
  }

  if(debug) {
    sphere(self.origin, 5, (1, 0, 0));
  }

  return;
}

function playerzombiejumpstop(powerstruct, powerref) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  waittillframeend();

  if(isDefined(self.jumpfraction)) {
    function_ec2d67cad8fca82(powerstruct, "jump");
    return;
  }

  self notify(#"hash_b05e9bc67fd87802");
}

function function_ec2d67cad8fca82(powerstruct, powerref) {
  self notify(#"hash_981fd44de1563927");
  self notify(#"hash_b05e9bc67fd87802");
  var_d6176c3e286314b5 = getdvarfloat(@ "hash_f3adfe2ba0c4e72e", 0.25);
  var_c4f2c4e3a29aab48 = getdvarint(@ "hash_2a5201ccbcd3b1a1", 1);
  var_45a7b02b25a7d1db = 1;

  if(self.jumpfraction >= var_d6176c3e286314b5 && !function_527862dcf2382913() && function_a25bd3f73acabb1e() && !self ismantling()) {
    self playsoundtoplayer("zxp_superjump_vo", self, self);
    self playSound("zxp_superjump_sfx_npc", self, self);
    maxjumpvelocity = getdvarfloat(@ "hash_fd6822a1c2607510", 1300);
    player_angles = self getplayerangles();
    thread function_e2c3d5fb10eafa33();
    playerapplyjumpvelocity(player_angles, maxjumpvelocity, self.jumpfraction);
    thread function_86a4497ad6c126f7();
    self.var_4b87dfb47bc432cc = undefined;
    self.var_4026b2b0e0c125b3 = undefined;
  } else {
    if(var_c4f2c4e3a29aab48) {
      if(level.var_4479e9972597d33.hudserver) {
        self.powershud[powerref].barelem.bar.frac = 0;
      } else {
        self.powershud[powerref].frac = 0;
      }

      escort_horde_abilities::function_d4df5ef344368edd(powerstruct.powers[powerref].progressupdate, 0);
      self enableoffhandweapons();
      self allowmelee(1);
      self notify(#"hash_dc912c839c40e708");
    }

    escort_horde_abilities::function_22b061104142a21e();
    thread escort_horde_abilities::function_689938e798c377b5(powerstruct, powerref);

    if(self.var_6b2acdf404a4c7c2) {
      escort_horde_abilities::function_d4df5ef344368edd(powerstruct.powers[powerref].progressupdate, 100);
      var_45a7b02b25a7d1db = 0;
    }
  }

  playerzombiejumpcleanup(powerstruct, powerref, var_45a7b02b25a7d1db);
}