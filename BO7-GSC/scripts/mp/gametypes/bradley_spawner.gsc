/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\bradley_spawner.gsc
****************************************************/

#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using scripts\common\utility;
#using scripts\common\vehicle_tracking;
#using scripts\mp\gametypes\dom;

#namespace bradley_spawner;

function monitoradd(tank, timeout) {
  tank.script_timeout = timeout;
  level.tanktimeoutlist[level.tanktimeoutlist.size] = tank;
}

function spawntanks(tankstructs, team) {
  level endon(#"game_ended");
  wait 0.05;

  foreach(tankspawn in tankstructs) {
    if(!isDefined(tankspawn.angles)) {
      tankspawn.angles = (0, 0, 0);
    }

    refill = tankspawn.script_force_count ?? 0;
    timeout = tankspawn.script_timeout ?? 0;
    level thread spawntankandmonitor(tankspawn.origin, tankspawn.angles, team, refill, timeout);
  }
}

function spawntankandmonitor(origin, angles, team, refill, timeout) {
  level endon(#"game_ended");
  tank = spawntank(origin, angles, team, timeout, 0);

  if(refill) {
    while(true) {
      tank waittill(#"death");
      wait 3;
      tank = spawntank(origin, angles, team, timeout, 1);
    }
  }
}

function spawntank(origin, angles, team, timeout, infil) {
  assert(utility::issharedfuncdefined(%"hash_511d52fb0fdd07c7", #"initspawndata"), "<dev string:x24>");

  if(!utility::issharedfuncdefined(%"hash_511d52fb0fdd07c7", #"initspawndata")) {
    return;
  }

  spawndata = spawnStruct();
  [[utility::getsharedfunc(%"hash_511d52fb0fdd07c7", #"initspawndata")]](spawndata);
  spawndata.cantimeout = 0;
  spawndata.spawnmethod = infil ? "airdrop_at_position_unsafe" : "place_at_position_unsafe";
  spawndata.origin = origin;
  spawndata.angles = angles;
  spawndata.team = team;
  tank = [[utility::getsharedfunc(%"hash_511d52fb0fdd07c7", #"hash_872110efb4d498e4")]](spawndata);

  if(timeout > 0) {
    monitoradd(tank, timeout);
  }

  return tank;
}

function inittankspawns() {
  if(getdvarint(@ "scr_bradley_spawner", 0) == 0) {
    return;
  }

  gametypes = ["cmd", "dom", "war", "arm", "conflict"];
  gameindex = function_f02c63b99c9614c9(gametypes, game_utility::getgametype());

  if(!isDefined(gameindex)) {
    return;
  }

  level.tankstartspawnallies = utility::getStructArray("tdm_bradley_allies", "targetname");
  level.tankstartspawnaxis = utility::getStructArray("tdm_bradley_axis", "targetname");
  level.tankstartspawnneutral = utility::getStructArray("tdm_bradley_neutral", "targetname");
  level.tankstartspawnalliesdom = utility::getStructArray("dom_bradley_allies", "targetname");
  level.tankstartspawnaxisdom = utility::getStructArray("dom_bradley_axis", "targetname");
  level.tankspawndom_a = utility::getStructArray("dom_bradley_a", "targetname");
  level.tankspawndom_b = utility::getStructArray("dom_bradley_b", "targetname");
  level.tankspawndom_c = utility::getStructArray("dom_bradley_c", "targetname");
  level.tankstartspawnalliescmd = utility::getStructArray("cmd_bradley_allies", "targetname");
  level.tankstartspawnaxiscmd = utility::getStructArray("cmd_bradley_axis", "targetname");
  level.tankspawncmd_2 = utility::getStructArray("cmd_bradley_2", "targetname");
  level.tankspawncmd_3 = utility::getStructArray("cmd_bradley_3", "targetname");
  level.tankspawncmd_1 = utility::getStructArray("cmd_bradley_1", "targetname");

  for(i = gameindex; i < gametypes.size; i++) {
    testgametype = gametypes[i];

    if(testgametype == "war") {
      if(level.tankstartspawnallies.size != 0 || level.tankstartspawnaxis.size != 0 || level.tankstartspawnneutral.size != 0) {
        spawnstartingbradleystdm();

        if(level.tankstartspawnneutral.size != 0) {
          thread kickoffneutralbradleyspawnstdm();
        }

        break;
      }

      continue;
    }

    if(testgametype == "dom") {
      if(level.tankstartspawnalliesdom.size != 0 || level.tankstartspawnaxisdom.size != 0 || level.tankspawndom_a.size != 0 || level.tankspawndom_b.size != 0 || level.tankspawndom_c.size != 0) {
        thread kickoffneutralbradleyspawnsdom();
        break;
      }

      continue;
    }

    if(testgametype == "cmd") {
      if(level.tankstartspawnalliescmd.size != 0 || level.tankstartspawnaxiscmd.size != 0 || level.tankspawncmd_1.size != 0 || level.tankspawncmd_2.size != 0 || level.tankspawncmd_3.size != 0) {
        spawnstartingbradleyscmd();
        break;
      }
    }
  }
}

function spawnstartingbradleystdm() {
  if(level.tankstartspawnallies.size != 0 && level.tankstartspawnaxis.size != 0) {
    angles = (0, 0, 0);

    if(isDefined(level.tankstartspawnallies[0].angles)) {
      angles = level.tankstartspawnallies[0].angles;
    }

    println("<dev string:x90>" + level.tankstartspawnallies[0].origin);
    println("<dev string:xbe>" + angles);

    thread spawnbradleynoduration(level.tankstartspawnallies[0].origin, angles, "allies");
    angles = (0, 0, 0);

    if(isDefined(level.tankstartspawnaxis[0].angles)) {
      angles = level.tankstartspawnaxis[0].angles;
    }

    println("<dev string:xec>" + level.tankstartspawnaxis[0].origin);
    println("<dev string:x118>" + angles);

    thread spawnbradleynoduration(level.tankstartspawnaxis[0].origin, angles, "axis");
  }
}

function spawnstartingbradleysdom() {
  if(level.tankstartspawnalliesdom.size != 0 && level.tankstartspawnaxisdom.size != 0) {
    allyangles = (0, 0, 0);
    allyorigin = (0, 0, 0);
    axisangles = (0, 0, 0);
    axisorigin = (0, 0, 0);

    if(isDefined(level.tankstartspawnalliesdom[0].angles)) {
      allyangles = level.tankstartspawnalliesdom[0].angles;
    }

    allyorigin = level.tankstartspawnalliesdom[0].origin;
    println("<dev string:x144>" + level.tankstartspawnalliesdom[0].origin);

    if(isDefined(level.tankstartspawnaxisdom[0].angles)) {
      axisangles = level.tankstartspawnaxisdom[0].angles;
    }

    axisorigin = level.tankstartspawnaxisdom[0].origin;
    println("<dev string:x175>" + level.tankstartspawnaxisdom[0].origin);

    if(game["switchedsides"]) {
      thread spawnbradleynoduration(axisorigin, axisangles, "allies");
      thread spawnbradleynoduration(allyorigin, allyangles, "axis");
      return;
    }

    thread spawnbradleynoduration(axisorigin, axisangles, "axis");
    thread spawnbradleynoduration(allyorigin, allyangles, "allies");
  }
}

function spawnstartingbradleyscmd() {
  if(level.tankstartspawnalliescmd.size != 0 && level.tankstartspawnaxiscmd.size != 0) {
    angles = (0, 0, 0);

    if(isDefined(level.tankstartspawnalliescmd[0].angles)) {
      angles = level.tankstartspawnalliescmd[0].angles;
    }

    println("<dev string:x1a4>" + level.tankstartspawnalliescmd[0].origin);
    println("<dev string:x1d5>" + angles);

    thread spawnbradleynoduration(level.tankstartspawnalliescmd[0].origin, angles, "allies");
    angles = (0, 0, 0);

    if(isDefined(level.tankstartspawnaxiscmd[0].angles)) {
      angles = level.tankstartspawnaxiscmd[0].angles;
    }

    println("<dev string:x206>" + level.tankstartspawnaxiscmd[0].origin);
    println("<dev string:x235>" + angles);

    thread spawnbradleynoduration(level.tankstartspawnaxiscmd[0].origin, angles, "axis");
  }
}

function kickoffneutralbradleyspawnstdm() {
  level endon(#"game_ended");
  wait 12;
  tankspawn = utility::array_random(level.tankstartspawnneutral);
  angles = (0, 0, 0);

  if(isDefined(tankspawn.angles)) {
    angles = tankspawn.angles;
  }

  println("<dev string:x264>" + tankspawn.origin);
  println("<dev string:x280>" + angles);

  thread spawnbradleynoduration(tankspawn.origin, angles);
  timelimit = game_utility_mp::gettimelimit();
  timelimitmin = timelimit / 3;
  spawntime = max(timelimitmin, 180);
  spawntime = min(spawntime, 240);

  while(true) {
    wait spawntime;

    if(vehicle_tracking::function_ff2863e4171248be("light_tank").size < 2) {
      tankspawn = selectneutralspawn();
      thread spawnbradleynoduration(tankspawn.origin, tankspawn.angles);
    }
  }
}

function kickoffneutralbradleyspawnsdom() {
  level endon(#"game_ended");
  wait 60;
  timelimit = game_utility_mp::gettimelimit();
  timelimitmin = timelimit / 3;
  spawntime = max(timelimitmin, 180);
  spawntime = min(spawntime, 240);

  while(true) {
    wait spawntime;

    if(vehicle_tracking::function_ff2863e4171248be("light_tank").size < 2) {
      dompt = selectdomspawn();

      if(!isDefined(dompt)) {
        dompt = delayspawnuntilpointcap();
      }

      spawndombradley(dompt);
    }
  }
}

function spawndombradley(dompt) {
  if(dompt.objectivekey == "_a") {
    tankspawn = utility::array_random(level.tankspawndom_a);
  } else if(dompt.objectivekey == "_b") {
    tankspawn = utility::array_random(level.tankspawndom_b);
  } else {
    tankspawn = utility::array_random(level.tankspawndom_c);
  }

  if(isDefined(tankspawn)) {
    angles = (0, 0, 0);

    if(isDefined(tankspawn.angles)) {
      angles = tankspawn.angles;
    }

    thread spawnbradleynoduration(tankspawn.origin, angles);
  }
}

function tryspawnneutralbradleycmd(point) {
  if(vehicle_tracking::function_ff2863e4171248be("light_tank").size < 2) {
    if(point == 1) {
      if(level.tankspawncmd_1.size != 0) {
        angles = (0, 0, 0);
        tankspawn = utility::array_random(level.tankspawncmd_1);

        if(isDefined(tankspawn.angles)) {
          angles = tankspawn.angles;
        }

        thread spawnbradleynoduration(tankspawn.origin, angles, "allies");
      }

      return;
    }

    if(point == 2) {
      if(level.tankspawncmd_2.size != 0) {
        angles = (0, 0, 0);
        tankspawn = utility::array_random(level.tankspawncmd_2);

        if(isDefined(tankspawn.angles)) {
          angles = tankspawn.angles;
        }

        thread spawnbradleynoduration(tankspawn.origin, angles, "allies");
      }

      return;
    }

    if(point == 3) {
      if(level.tankspawncmd_3.size != 0) {
        angles = (0, 0, 0);
        tankspawn = utility::array_random(level.tankspawncmd_3);

        if(isDefined(tankspawn.angles)) {
          angles = tankspawn.angles;
        }

        thread spawnbradleynoduration(tankspawn.origin, angles, "allies");
      }
    }
  }
}

function delayspawnuntilpointcap() {
  level endon(#"game_ended");

  while(true) {
    wait 3;
    dompt = selectdomspawn();

    if(isDefined(dompt)) {
      return dompt;
    }
  }
}

function selectneutralspawn() {
  tankspawn = utility::array_random(level.tankstartspawnneutral);
  return tankspawn;
}

function selectdomspawn() {
  allypoints = dom::getteamdompoints("allies");
  axispoints = dom::getteamdompoints("axis");
  neutralpoints = dom::getteamdompoints("neutral");

  if(allypoints.size == 3 || axispoints.size == 3) {
    return;
  }

  if(allypoints.size < axispoints.size) {
    if(allypoints.size == 0) {
      return neutralpoints[0];
    }

    return allypoints[0];
  }

  if(allypoints.size > axispoints.size) {
    if(axispoints.size == 0) {
      return neutralpoints[0];
    }

    return axispoints[0];
  }
}

function spawnbradleynoduration(position, angles, team) {
  assert(utility::issharedfuncdefined(%"hash_511d52fb0fdd07c7", #"initspawndata"), "<dev string:x24>");

  if(!utility::issharedfuncdefined(%"hash_511d52fb0fdd07c7", #"initspawndata")) {
    return;
  }

  spawndata = spawnStruct();
  [[utility::getsharedfunc(%"hash_511d52fb0fdd07c7", #"initspawndata")]](spawndata);
  spawndata.cantimeout = 0;
  spawndata.spawnmethod = "airdrop_at_position";
  spawndata.origin = position;
  spawndata.angles = angles;
  spawndata.team = team;
  tank = [[utility::getsharedfunc(%"hash_511d52fb0fdd07c7", #"hash_872110efb4d498e4")]](spawndata);
}