/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\proxyagent.gsc
*************************************************/

#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\utility;
#using scripts\mp\archetypes\archassault;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\hud_util;
#using scripts\mp\utility\dialog;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\points;

#namespace proxyagent;

function controlproxyagent(agent, streakinfo, endnotifymsg, playerkillstreaktimeout, var_540f150f459d248d, visionset) {
  self.proxydisableweapon = undefined;

  if(playerkillstreaktimeout < 3) {
    return false;
  }

  result = killstreakdeploy::streakdeploy_doweapontabletdeploy(streakinfo);

  if(!result) {
    return false;
  }

  thread watchplayerkillstreakend(endnotifymsg);
  thread watchgameend();

  if(!var_540f150f459d248d) {
    thread watchplayerkillstreakearlyexit(endnotifymsg);
  }

  if(isalive(agent) && !agent.dying) {
    startcontrol(agent, streakinfo.streakname, endnotifymsg, visionset);
  } else {
    self notify(endnotifymsg);
    return false;
  }

  return true;
}

function watchplayerkillstreakdeath(endnotifymsg, streakname) {
  self endon(#"disconnect");
  self endon(endnotifymsg);

  while(true) {
    self waittill(#"hash_a2f0786fdb647ea2", einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon);

    if(eattacker != self && isPlayer(eattacker)) {
      eattacker thread points::doscoreevent(hashcat(#"destroyed_", streakname));
      thread hud_util::teamplayercardsplash("callout_destroyed_" + streakname, eattacker);
      objweapon = makeweaponfromstring(sweapon);
      thread challenges::killstreakkilled(self, streakname, self, eattacker, idamage, smeansofdeath, objweapon);
      thread dialog::leaderdialogonplayer(streakname + "_destroyed", undefined, undefined, self.origin);
    }

    self notify(endnotifymsg, 1);
  }
}

function watchplayerkillstreakdisconnect(endnotifymsg) {
  self endon(endnotifymsg);
  self waittill(#"disconnect");
  self notify(endnotifymsg, 1);
}

function watchplayerkillstreakswitchteam(endnotifymsg) {
  self endon(endnotifymsg);
  self waittill(#"joined_team");
  self notify(endnotifymsg, 1);
}

function watchplayerkillstreakearlyexit(endnotifymsg) {
  self endon(#"disconnect");
  self endon(endnotifymsg);
  updaterate = level.framedurationseconds;

  while(true) {
    timeused = 0;

    while(self useButtonPressed()) {
      timeused += updaterate;

      if(timeused > 0.75) {
        self.playerkillstreakearlyexitlocation = self.origin;
        self notify(endnotifymsg);
        return;
      }

      wait updaterate;
    }

    waitframe();
  }
}

function watchplayerkillstreaktimeout(endnotifymsg, timeoutamount) {
  self endon(#"disconnect");
  self endon(endnotifymsg);
  wait timeoutamount;
  self notify(endnotifymsg, 1);
}

function watchplayerkillstreakemp(endnotifymsg) {
  self endon(#"disconnect");
  self endon(endnotifymsg);

  while(true) {
    self waittill(#"emp_damage", attacker, duration);
  }
}

function watchplayerkillstreakend(endnotifymsg) {
  utility::waittill_any(endnotifymsg, "level_game_ended");
  stopcontrol();
}

function watchgameend() {
  level waittill(#"game_ended");
  self notify(#"level_game_ended");
}

function startcontrol(agent, streakname, endnotifymsg, visionset) {
  if(isDefined(self) && isalive(agent)) {
    self controlagent(agent);

    if(isDefined(visionset)) {
      self visionsetnakedforplayer(visionset, 0);
    }

    self.playerproxyagent = agent;
  }
}

function stopcontrol() {
  if(isDefined(self)) {
    if(killstreak::iscontrollingproxyagent()) {
      self restorecontrolagent();
      self visionsetnakedforplayer("", 0);
    }

    assertmsg("<dev string:x24>");
    self.streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    self.playerproxyagent = undefined;
  }
}

function cleararchetype(classstruct) {
  class::loadout_clearperks();
}

function reapplyarchetype(classstruct) {
  funcapply = undefined;

  switch (classstruct.loadoutarchetype) {
    case #"hash_98ff6f21872f18e0":
      funcapply = &archassault::applyarchetype;
      break;
  }

  class::loadout_updateplayerperks(classstruct);

  if(isDefined(funcapply)) {
    self[[funcapply]]();
  }
}

function killproxy(keepcorpse) {}