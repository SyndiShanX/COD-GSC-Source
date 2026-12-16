/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\nuke_mp.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\utility;
#using scripts\mp\damage;
#using scripts\mp\gamelogic;
#using scripts\mp\hostmigration;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\killstreaks\nuke;
#using scripts\mp\rank;

#namespace nuke_mp;

function init() {
  killstreaks::registerkillstreak("nuke", &nuke::tryusenukefromstruct);
  killstreaks::registerkillstreak("nuke_select_location", &nuke::tryusenukefromstruct);
  killstreaks::registerkillstreak("nuke_multi", &nuke::tryusenukefromstruct);
  utility::registersharedfunc(#"nuke", #"hash_f4ef4debbc3f9f35", &nuke_hostmigration_waitlongdurationwithpause);
  utility::registersharedfunc(#"nuke", #"hash_606343dbc5c2ee8a", &nuke_hostmigration_waittillhostmigrationdone);
  utility::registersharedfunc(#"nuke", #"hash_b36915d5ce7f082f", &nuke_delayendgame);
  utility::registersharedfunc(#"nuke", #"hash_f15ae3904539c3ac", &nuke_addteamrankxpmultiplier);
  utility::registersharedfunc(#"nuke", #"hash_d4b1369f0cfd7339", &nuke_cankill);
  utility::registersharedfunc(#"nuke", #"killplayer", &nuke_killplayer);
  utility::registersharedfunc(#"nuke", #"hash_cabc3695414a4caf", &nuke_killplayerwithattacker);
  utility::registersharedfunc(#"nuke", #"destroyactiveobjects", &nuke_destroyactiveobjects);
  utility::registersharedfunc(#"nuke", #"hash_baaa0175ab0975dc", &nuke_isplayerinradzone);
  utility::registersharedfunc(#"nuke", #"hash_5248704927e775a", &nuke_stoptheclock);
  weaponname = utility::function_d0cb6b33aff40a94(#"nuke_multi");

  if(isDefined(weaponname)) {
    namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("nuke_multi", weaponname, #"donotregister");
  }
}

function nuke_hostmigration_waitlongdurationwithpause(delay) {
  hostmigration::waitlongdurationwithhostmigrationpause(delay);
}

function nuke_hostmigration_waittillhostmigrationdone() {
  return hostmigration::waittillhostmigrationdone();
}

function nuke_delayendgame(delaytime, winner) {
  hostmigration::function_e4966571d4968fe9(delaytime);

  if(level.mercywintriggered) {
    level thread gamelogic_mp::endgame(winner, game["end_reason"]["mercy_win"], game["end_reason"]["mercy_loss"], 1, 1);
    return;
  }

  level thread gamelogic_mp::endgame(winner, game["end_reason"]["nuke_end"], undefined, 1);
}

function nuke_addteamrankxpmultiplier(multiplier, team, ref) {
  rank::addteamrankxpmultiplier(multiplier, team, ref);
}

function nuke_cankill(character, var_a75c483bd9b64c5d) {
  if(level.blocknukekills) {
    return false;
  }

  if(!isDefined(level.nukeinfo)) {
    return false;
  }

  if(var_a75c483bd9b64c5d) {
    return true;
  }

  if(level.teambased) {
    if(character.team == level.nukeinfo.team) {
      return false;
    }
  } else {
    iskillstreakplayer = character == level.nukeinfo.player;
    ownerisplayer = isDefined(level.nukeinfo.player) && isDefined(character.owner) && character.owner == level.nukeinfo.player;

    if(iskillstreakplayer || ownerisplayer) {
      return false;
    }
  }

  return true;
}

function nuke_destroyactiveobjects(team) {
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
        if(utility::issharedfuncdefined(#"killstreak", #"hash_a32facf8aac952e6")) {
          object[[utility::getsharedfunc(#"killstreak", #"hash_a32facf8aac952e6")]](10000, level.nukeinfo.player, level.nukeinfo.player, team, object.origin, "MOD_EXPLOSIVE", level.nukeinfo.weapon);
        }
      }
    }
  }
}

function nuke_isplayerinradzone(player, zoneorigin, zonesize) {
  var_6eeb0b96697ddd94 = distance2dsquared(zoneorigin, player.origin);
  return var_6eeb0b96697ddd94 < zonesize;
}

function nuke_killplayer(character) {
  if(isPlayer(character)) {
    objweapon = makeweapon(level.nukeinfo.weapon);
    damage::addattacker(character, level.nukeinfo.player, undefined, objweapon, 0, undefined, undefined, undefined, undefined, "MOD_UNKNOWN");
    damagedirection = vectorNormalize(character.origin + (0, 0, 1000) - level.nukeinfo.inflictor.origin);
    character thread damage::finishplayerdamagewrapper(level.nukeinfo.inflictor, level.nukeinfo.player, 999999, 0, "MOD_EXPLOSIVE", objweapon, character.origin, damagedirection, "none", 0, 0, undefined, undefined);
  }
}

function nuke_killplayerwithattacker(character) {
  nukeattacker = level.nukeinfo.player;

  if(level.teambased && character.team == nukeattacker.team) {
    nukeattacker = character;
  }

  objweapon = makeweapon(level.nukeinfo.weapon);
  character dodamage(999999, level.nukeinfo.inflictor.origin, nukeattacker, level.nukeinfo.inflictor, "MOD_EXPLOSIVE", objweapon, "none");
}

function nuke_stoptheclock(gametype) {
  level.timelimit = 0;
  level.extratime = 0;
  return false;
}