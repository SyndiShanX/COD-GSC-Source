/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4634d31ea8f0ac5b.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\snapshot;
#using scripts\common\utility;
#using scripts\mp\entityheadicons;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\utility\outline;
#using scripts\mp\utility\squad_utility;

#namespace specialty_combat_scout;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_38dbbf533392edb3);
}

function private function_38dbbf533392edb3(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_combat_scout", &function_8cd1605bb1d4b2fc, &function_53541c8de0aec39f, [], &function_1c08609ed7c0f112);
  }
}

function private function_1c08609ed7c0f112() {
  callback::add(#"player_damaged", &function_9645edf92ca4843b);
}

function private function_8cd1605bb1d4b2fc() {
  self.var_ac5525151377528 = self.var_9842326056fd7207;
}

function private function_53541c8de0aec39f() {
  self.var_ac5525151377528 = undefined;
}

function private function_9645edf92ca4843b(params) {
  if(!params.bisbulletdamage) {
    return;
  }

  victim = params.victim;
  eattacker = params.eattacker;

  if(!isPlayer(victim) || !isPlayer(eattacker)) {
    return;
  }

  if(isDefined(eattacker.perks["specialty_combat_scout"])) {
    attackerdamage = params.idamage > 0 || params.lightarmordamage > 0 || params.heavyarmordamage > 0;
    victim thread function_469375ca1d21c79f(eattacker, attackerdamage, params.objweapon);
  }
}

function function_469375ca1d21c79f(attacker, attackerdamage, attackerweapon) {
  victim = self;

  if(!attackerdamage) {
    return;
  }

  if(![[utility::getsharedfunc(#"player", #"isreallyalive")]](victim)) {
    return;
  }

  if(victim br_public::isplayeringulag()) {
    return;
  }

  attackerteam = namespace_9d8e359c3b1041e5::getteamdatasharedfunc(attacker.team, "alivePlayers");

  if(!isDefined(attackerteam)) {
    return;
  }

  if(isDefined(victim.perks["specialty_outline_immunity"])) {
    attacker thread function_af7483187d02f87f(2);
    return;
  }

  if(!isDefined(attacker.var_b82dbf93c67c499b)) {
    attacker.var_b82dbf93c67c499b = 0;
  }

  if(attacker.var_2b1da8e751004e9d == victim) {
    return;
  }

  if(isDefined(attacker.var_2b1da8e751004e9d) && attacker.var_b82dbf93c67c499b <= getdvarint(@ "hash_af7d311711d8db9c", 5)) {
    attacker notify(#"combatScout_targetSwitch");
    attacker.var_2b1da8e751004e9d = victim;
    attacker function_60c39f3c982bd277(victim);

    if(isDefined(attacker.perks["specialty_combat_tracker"])) {
      attacker namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_combat_tracker");
    }

    currenttime = gettime();

    if(!isDefined(attacker.var_e906aba59643cfbc) || currenttime > attacker.var_e906aba59643cfbc + 1500) {
      attacker playlocalsound("recon_drone_marked_owner");
      attacker.var_e906aba59643cfbc = gettime();
    }

    return;
  }

  if(attacker.var_b82dbf93c67c499b <= getdvarint(@ "hash_af7d311711d8db9c", 5)) {
    foreach(player in attackerteam) {
      if(player == attacker) {
        continue;
      }

      if(player.var_2b1da8e751004e9d == victim) {
        return;
      }
    }

    attacker.var_2b1da8e751004e9d = victim;
    attacker function_60c39f3c982bd277(victim);

    if(isDefined(attacker.perks["specialty_combat_tracker"])) {
      attacker namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_combat_tracker");
    }
  }
}

function private function_60c39f3c982bd277(victim, marktype, perkbundle) {
  attacker = self;

  if(isDefined(self.var_ac5525151377528)) {
    perkbundle = self.var_ac5525151377528;
  } else {
    perkbundle = level.perkbundles["specialty_combat_tracker"];
  }

  checks = function_145e3bdcdffb023(attacker.origin, victim.origin, perkbundle);
  pingtime = checks[0];
  var_47e2be2a86febe11 = checks[1];
  currenttime = gettime();

  if(!isDefined(victim.var_1df751ef4d218e4f) || currenttime > victim.var_1df751ef4d218e4f + 1500) {
    victim snapshot::function_c802f1ac50040a2c();
    victim playlocalsound("recon_drone_spotted_plr");
    victim.var_1df751ef4d218e4f = gettime();
  }

  victim.var_96ea52dc3dbcbb6e[attacker.team] = currenttime;
  victim thread function_67d99b441f000de2(attacker, perkbundle, pingtime, var_47e2be2a86febe11);
}

function private function_145e3bdcdffb023(attackerloc, victimloc, perkbundle) {
  pingtime = perkbundle.var_8f980b77762d5921;
  var_47e2be2a86febe11 = pingtime * 1000;
  dist = distance2d(attackerloc, victimloc);

  if(dist >= 0 && dist <= (perkbundle.var_794e40de62d0185d ?? 2000)) {
    marktype = 1;
  } else if(dist > (perkbundle.var_794e40de62d0185d ?? 2000) && dist <= (perkbundle.var_794e3dde62d011c4 ?? 4000)) {
    marktype = 2;
  } else if(dist > (perkbundle.var_794e40de62d0185d ?? 4000)) {
    marktype = 3;
  }

  if(isDefined(marktype)) {
    returnarr = [];

    switch (marktype) {
      case 3:
        pingtime = int(pingtime * (perkbundle.var_e4db1a6e646cb5b7 ?? 1.6));
        var_47e2be2a86febe11 = int(var_47e2be2a86febe11 * (perkbundle.var_e4db1a6e646cb5b7 ?? 1.6));
        break;
      case 2:
        pingtime = int(pingtime * (perkbundle.var_a136ef8df81db571 ?? 1));
        var_47e2be2a86febe11 = int(var_47e2be2a86febe11 * (perkbundle.var_a136ef8df81db571 ?? 1));
        break;
      case 1:
      default:
        pingtime = int(pingtime * (perkbundle.var_fe8cff37c71baca5 ?? 0.75));
        var_47e2be2a86febe11 = int(var_47e2be2a86febe11 * (perkbundle.var_fe8cff37c71baca5 ?? 0.75));
        break;
    }

    returnarr[0] = pingtime;
    returnarr[1] = var_47e2be2a86febe11;
    return returnarr;
  }

  assert("<dev string:x24>");
}

function private function_af7483187d02f87f(time) {
  attacker = self;
  level endon(#"game_ended");
  attacker endon(#"disconnect");

  if(isDefined(attacker.var_ed92b61b0a8017a)) {
    return;
  }

  if(!isDefined(time)) {
    time = 1;
  }

  attacker.var_ed92b61b0a8017a = 1;
  attacker iprintlnbold(&"killstreaks_hints/recon_no_mark");
  self playlocalsound("uin_jup_br_perk_combat_scout_marking_resist", self);
  wait time;
  attacker.var_ed92b61b0a8017a = undefined;
}

function private function_67d99b441f000de2(attacker, perkbundle, waittime, waittimemilliseconds) {
  victim = self;
  level endon(#"game_ended");
  attacker.var_b82dbf93c67c499b++;

  if(perkbundle.var_c22cd60d6da64870) {
    icon = victim entityheadicons::setheadicon_singleimage(attacker.team, "hud_icon_new_marked", 8, 1, 5000, 500, undefined, 1, 1);
  }

  if(perkbundle.var_260fae6a308366cb) {
    if(!isDefined(victim.var_e273e63c335a388f)) {
      if(squad_utility::shouldmodesetsquads()) {
        victim.var_e273e63c335a388f = outline::outlineenableforsquad(victim, attacker.team, attacker.sessionsquadid, perkbundle.var_b50bb7426670707f, "perk_lesser");
      } else {
        victim.var_e273e63c335a388f = outline::outlineenableforteam(victim, attacker.team, perkbundle.var_b50bb7426670707f, "perk_lesser");
      }
    }
  }

  if(perkbundle.var_7d9f8d5029cbae32) {
    triggerportableradarpingteam(victim.origin, attacker.team, 40, waittimemilliseconds);
  }

  if((perkbundle.var_7a90f9b2eeda0d63 ?? getdvarint(@ "hash_b88b8687aadb27bd", 0)) == 1) {
    utility::waittill_any_ents_or_timeout_return(waittime, victim, "death", attacker, "combatScout_targetSwitch");
  } else {
    utility::waittill_any_ents_or_timeout_return(waittime, victim, "death");
  }

  if(perkbundle.var_c22cd60d6da64870) {
    entityheadicons::setheadicon_deleteicon(icon);
  }

  if(perkbundle.var_260fae6a308366cb) {
    if(isDefined(victim.var_e273e63c335a388f)) {
      outline::outlinedisable(victim.var_e273e63c335a388f, victim);
      victim.var_e273e63c335a388f = undefined;
    }
  }

  if(isDefined(attacker) && victim == attacker.var_2b1da8e751004e9d) {
    attacker.var_2b1da8e751004e9d = undefined;
  }

  if(isDefined(attacker)) {
    attacker.var_b82dbf93c67c499b--;
  }
}