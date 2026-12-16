/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\emp.gsc
******************************************/

#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\team_utility;

#namespace emp;

function init() {
  killstreaks::registerkillstreak("emp", &tryuseempfromstruct);
}

function tryuseemp() {
  streakinfo = killstreak_utility::createstreakinfo("emp", self);
  return tryuseempfromstruct(streakinfo);
}

function tryuseempfromstruct(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  deployresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, makeweapon("ks_gesture_generic_mp"));

  if(!deployresult) {
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  thread startemp();
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: self.streakinfo
  });
  return true;
}

function startemp() {
  level endon(#"game_ended");
  heightent = killstreak_utility::getkillstreakairstrikeheightent();
  heightoffset = 3000;

  if(isDefined(heightent)) {
    heightoffset = heightent.origin[2] + 500;
  }

  fxspawnpos = level.mapcenter * (1, 1, 0) + (0, 0, heightoffset);
  playFX(utility::getfx("emp_shockwave"), fxspawnpos);
  self playSound("jammer_drone_shockwave");

  foreach(player in level.players) {
    if(!player::isreallyalive(player)) {
      continue;
    }

    player thread applyempshellshock();
  }

  enemyteams = team_utility::getenemyteams(self.owner.team);

  foreach(entry in enemyteams) {
    destroyactiveobjects(entry, self);
  }
}

function applyempshellshock() {
  self setscriptablepartstate("emped", "active", 0);
  self playLoopSound("emp_nade_lp");
  thread applyempshellshockvisionset();
  wait 0.5;
  self setscriptablepartstate("emped", "neutral", 0);
  self playSound("emp_nade_lp_end");
  self stoploopsound("emp_nade_lp");
}

function applyempshellshockvisionset() {
  visionsetnaked("coup_sunblind", 0.05);
  waitframe();
  visionsetnaked("coup_sunblind", 0);
  visionsetnaked("", 0.5);
}

function destroyactiveobjects(team, owner) {
  weapon = "nuke_mp";
  killstreakarray = level.activekillstreaks;
  equipmentarray = [[level.getactiveequipmentarray]]();
  activeobjects = undefined;

  if(isDefined(killstreakarray) && isDefined(equipmentarray)) {
    activeobjects = arraycombineunique(killstreakarray, equipmentarray);
  } else if(isDefined(killstreakarray)) {
    activeobjects = killstreakarray;
  } else if(isDefined(equipmentarray)) {
    activeobjects = equipmentarray;
  }

  if(isDefined(activeobjects)) {
    foreach(object in activeobjects) {
      if(isDefined(object)) {
        object killstreak::dodamagetokillstreak(10000, owner, owner, team, object.origin, "MOD_EXPLOSIVE", weapon);
      }
    }
  }
}