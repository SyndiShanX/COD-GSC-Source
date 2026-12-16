/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\autotests_utility_player.gsc
**********************************************************/

#using scripts\autotests\autotests;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace autotests_utility_player;

function event_handler[testautomation] main() {}

function get_player() {
  player = function_d23bfa4a73e64d12();
  assert(isDefined(player), "<dev string:x24>");
  return player;
}

function function_d23bfa4a73e64d12() {
  player = level.player;

  if(!isDefined(player) && isDefined(level.players)) {
    foreach(index, level_player in level.players) {
      if(isDefined(level_player) && !level_player.isbot && !isbot(level_player)) {
        println("<dev string:xb7>" + level_player.name + "<dev string:xc6>" + index);
        player = level_player;
        break;
      }
    }
  }

  if(!isDefined(player)) {
    println("<dev string:xd1>");
    player = level.players[0];
  }

  return player;
}

function function_d2bad728e2163c17(player = get_player(), spawndist = 400, collisioncheck = 0) {
  angles = player getplayerangles();
  angles = (0, angles[1], 0);
  fwd = anglesToForward(angles);
  spawnorigin = player.origin + fwd * spawndist;
  spawnangles = (0, angles[1] + 185, 0);

  if(collisioncheck) {
    contents = trace::create_contents(0, 1, 1, 1, 0, 1, 1);
    start = player.origin + (0, 0, 5);
    end = start + fwd * spawndist;
    radius = 15;
    height = 70;
    trace = trace::capsule_trace(start, end, radius, height, (0, 0, 0), player, contents);

    if(trace["hittype"] != "hittype_none") {
      dist = vectordot(trace["position"] - start, fwd);
      spawnorigin = start + fwd * max(dist - radius, 0);
    }
  }

  spawndata = spawnStruct();
  spawndata.origin = spawnorigin;
  spawndata.angles = spawnangles;
  return spawndata;
}

function function_3cb2e3fce066667a(player) {
  if(!player || player.sessionstate != "playing") {
    println("<dev string:x114>");
    return false;
  }

  return true;
}

function function_e3250cd9a466cf07(player, distance) {
  if(!function_3cb2e3fce066667a(player)) {
    return 0;
  }

  angles = player getplayerangles();
  angles = (0, angles[1], 0);
  fwd = anglesToForward(angles);
  origin = player.origin + fwd * distance;
  return player function_c197b96f8b3889c(origin);
}

function function_55d71cfe636bacd8(player_target, distance_to_target, var_e510a6024674b7dc) {
  if(!isDefined(player_target)) {
    assert(0, "<dev string:x15a>");
    return false;
  }

  if(!function_3cb2e3fce066667a(self)) {
    return false;
  }

  if(!isDefined(distance_to_target)) {
    distance_to_target = 300;
  }

  var_8d2a3ad55434d41a = undefined;

  if(isDefined(var_e510a6024674b7dc)) {
    self setOrigin(player_target.origin + var_e510a6024674b7dc * distance_to_target);
    return true;
  }

  playerangles = self getplayerangles();
  var_8d2a3ad55434d41a = anglesToForward(playerangles);
  self setOrigin(player_target.origin - var_8d2a3ad55434d41a * distance_to_target);
  return true;
}

function function_c197b96f8b3889c(origin) {
  if(!function_3cb2e3fce066667a(self)) {
    return 0;
  }

  self setvelocity((0, 0, 0));
  self setOrigin(origin);
  starttime = gettime();

  while(!self isonground()) {
    waitframe();

    if(gettime() - starttime > 3000) {
      autotests::function_d84657f448aaeef6("Teleported player did not land on ground in 3 seconds.", 0, "scripts/autotests/autotests_utility_player.gsc", 149);
      return;
    }
  }

  starttime = gettime();

  while(!(length(self getvelocity()) < 0.1)) {
    waitframe();

    if(gettime() - starttime > 2000) {
      autotests::function_d84657f448aaeef6("Teleported player did not stop moving for 2 seconds.", 0, "scripts/autotests/autotests_utility_player.gsc", 150);
      return;
    }
  }

  wait 0.5;
  return 1;
}

function function_a29ba7836e10842e(aim_target, aim_offset, var_c7ddcad8d85283fe) {
  if(!isDefined(aim_target)) {
    assert(0, "<dev string:x16e>");
    return;
  }

  if(!isDefined(aim_offset)) {
    aim_offset = (0, 0, 0);
  }

  targetorigin = aim_target.origin;

  if(isDefined(var_c7ddcad8d85283fe)) {
    targetorigin = aim_target gettagorigin(var_c7ddcad8d85283fe);
    assert(isDefined(targetorigin), "<dev string:x188>" + var_c7ddcad8d85283fe + "<dev string:x1ae>");
  }

  targetangles = vectortoangles(targetorigin - self.origin + aim_offset);
  self setplayerangles(targetangles);
}

function teleport_player(var_9dfd73c736d32b81, angles = (0, 0, 0)) {
  if(!function_3cb2e3fce066667a(self)) {
    return false;
  }

  self setOrigin(var_9dfd73c736d32b81);
  self setplayerangles(angles);
  return true;
}

function function_30be7535f53dd7a1(var_c50731bb02d7f496, player) {
  if(var_c50731bb02d7f496.var_a8f94423d23cf0c0) {
    var_9ac42d0375872dfd = autotests::function_1539d7ad95693374(var_c50731bb02d7f496.var_a8f94423d23cf0c0);

    if(var_9ac42d0375872dfd) {
      player function_c197b96f8b3889c(var_9ac42d0375872dfd);
      player setplayerangles((0, 0, 0));
      return true;
    }
  }

  return false;
}

function function_4ebb38ff785f0ed6(weapon, range, mindamage, maxdamage) {
  var_da5b5b1bae8f7299 = function_cc6d8e547793427a(weapon);

  for(i = 0; i < var_da5b5b1bae8f7299.size; i++) {
    if(range < var_da5b5b1bae8f7299[i]) {
      if(i == 0) {
        return maxdamage;
      }

      if(i == var_da5b5b1bae8f7299.size - 1) {
        return mindamage;
      }

      return (maxdamage / (i + 1));
    }
  }

  return mindamage;
}

function function_46f72ef9b143f2f1(killer, victim, var_dba31f5a9581b182, var_95523a1c893a5ae8) {
  setDvar(@ "player_sustainammo", 1);
  burstduration = 0.5;

  if(!isDefined(var_dba31f5a9581b182)) {
    curweapon = killer getcurrentweapon();
    firetime = weaponfiretime(curweapon);

    if(firetime <= 0) {
      throw ("Fire time is 0 so gun cannot fire - " + curweapon.basename);
      return 0;
    }

    burstduration = max(burstduration, firetime);
    mindamage = weapongetdamagemin(curweapon);
    maxdamage = weapongetdamagemax(curweapon, 0);

    if(mindamage == 0) {
      var_227a695b51221d22 = distance(killer.origin, victim.origin);
      mindamage = function_4ebb38ff785f0ed6(curweapon, var_227a695b51221d22, mindamage, maxdamage);
    }

    var_20dcb2679f4ce491 = mindamage * floor(burstduration / firetime);
    laststandhealth = victim.laststandhealth ?? level.laststandhealth;
    maxarmorhealth = victim.maxarmorhealth ? victim.maxarmorhealth : 0;
    var_da665bbfd9d870e = victim.maxhealth + maxarmorhealth + laststandhealth;
    var_dba31f5a9581b182 = int(ceil(var_da665bbfd9d870e / var_20dcb2679f4ce491)) + 1;
  }

  victimdied = 0;

  for(i = 0; i < var_dba31f5a9581b182; i++) {
    var_96159654fa5ac343 = killer getEye();
    aimpos = var_95523a1c893a5ae8 ? victim getEye() : victim gettagorigin("j_spine4");
    targetangles = vectortoangles(aimpos - var_96159654fa5ac343);
    killer setplayerangles(targetangles);
    killer startforcedfire();
    res = victim utility::waittill_any_timeout(burstduration, "death", "last_stand_enter");
    killer stopforcedfire();

    if(res == "death") {
      victimdied = 1;
      break;
    } else if(res == "last_stand_enter") {
      wait 1;
    }

    wait 0.5;

    if(!isalive(victim)) {
      victimdied = 1;
      break;
    }
  }

  setDvar(@ "player_sustainammo", 0);
  return victimdied;
}

function function_988b6029b82767d5(killer, victim, var_54b0ba939ea192ff) {
  var_bb34ff63e2455dab = victim.armorhealth && victim.armorhealth > 0 ? victim.armorhealth : 0;
  var_fae34d766362e13b = victim.health + var_bb34ff63e2455dab;
  victim dodamage(var_fae34d766362e13b, victim.origin, killer, killer);

  if(var_54b0ba939ea192ff && victim.inlaststand) {
    wait 1;
    victim dodamage(150, victim.origin, killer, killer);
    wait 0.5;
  }
}

function function_9275480f08b78840(ent) {
  self endon(#"death");
  level endon(#"game_ended");
  level endon(#"hash_25d3074aa8a80d9b");
  self.starting_angles = self.angles;

  while(ent) {
    self setplayerangles(vectortoangles(vectorNormalize(ent.origin - self.origin)));
    waitframe();
  }
}

function function_ce45d131f812afd0() {
  self setplayerangles(self.starting_angles ?? (0, 0, 0));
}

function function_c18463940ac9de4(var_be4f79145d22f069 = 50) {
  player_origin = self.origin;
  forward = anglesToForward(self.angles);
  right = anglestoright(self.angles);
  contents = trace::create_default_contents(1);
  ignore = self;
  locations = [player_origin + forward * var_be4f79145d22f069, player_origin - forward * var_be4f79145d22f069, player_origin + right * var_be4f79145d22f069, player_origin - right * var_be4f79145d22f069, player_origin + 0.707 * (forward + right) * var_be4f79145d22f069, player_origin + 0.707 * (forward - right) * var_be4f79145d22f069, player_origin + 0.707 * (right - forward) * var_be4f79145d22f069, player_origin + 0.707 * (-1 * forward - right) * var_be4f79145d22f069];
  var_4a4f6d5d3718444b = undefined;

  foreach(location in locations) {
    if(trace::ray_trace_passed(player_origin, location, ignore, contents)) {
      line(player_origin, location, (0, 1, 0), 1, 0, 300);
      sphere(location, 10, (0, 1, 0), 0, 300);

      var_4a4f6d5d3718444b = location;
      break;
    }

    waitframe();
  }

  return var_4a4f6d5d3718444b;
}

function function_81ff5eca0d622fb9(position) {
  var_d0001bcf8f86189b = self getEye();
  dir = position - var_d0001bcf8f86189b;
  angles = vectortoangles(dir);
  pitch = angleclamp180(angles[0]);
  var_cb98ddc0628913b1 = clamp(pitch, -85, 85);
  self setplayerangles((var_cb98ddc0628913b1, angles[1], angles[2]));
}

function function_d870458bee177685(dist) {
  var_4b39cfadaa222f1e = 8;
  caststart = self.origin;
  forwardvector = vectornormalize2(anglesToForward(self getplayerangles()));
  castend = caststart + forwardvector * dist;
  return trace::player_trace_passed(caststart, castend, undefined, self, undefined, var_4b39cfadaa222f1e);
}