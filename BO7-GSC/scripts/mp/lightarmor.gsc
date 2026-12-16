/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\lightarmor.gsc
**************************************/

#using script_734dce84c468439b;
#using scripts\mp\heavyarmor;

#namespace lightarmor;

function haslightarmor(player) {
  return getlightarmorvalue(player) > 0;
}

function getlightarmorvalue(player) {
  return player.lightarmorhp ?? 0;
}

function setlightarmorvalue(player, value, overridegreater = 1, playvfx = 1) {
  if(lightarmor_lightarmor_disabled(player)) {
    value = 0;
    overridegreater = 1;
  }

  oldvalue = getlightarmorvalue(player);

  if(!overridegreater && oldvalue > value) {
    value = oldvalue;
  }

  if(oldvalue <= 0 && value > 0) {
    lightarmor_set(player, value, playvfx);
    return;
  }

  if(oldvalue > 0 && value <= 0) {
    lightarmor_unset(player);
    return;
  }

  player.lightarmorhp = value;

  if(isPlayer(player) && oldvalue <= value && value > 0 && playvfx == 1) {
    thread lightarmor_setfx(player);
  }

  if(isPlayer(player)) {
    lightarmor_updatehud(player);
  }
}

function init() {}

function lightarmor_set(player, value, playvfx) {
  assert(isDefined(value), "<dev string:x24>");
  player notify(#"hash_cf9915148a054109");
  player.lightarmorhp = value;
  lightarmor_updatehud(player);
  thread lightarmor_monitordeath(player);

  if(isPlayer(player) && playvfx == 1) {
    thread lightarmor_setfx(player);
  }
}

function lightarmor_unset(player) {
  player notify(#"hash_544da6834aa65dc4");
  player.lightarmorhp = undefined;
  lightarmor_updatehud(player);

  if(isPlayer(player)) {}

  player notify(#"remove_light_armor");
}

function lightarmor_modifydamage(victim, attacker, damage, damageadd, smeansofdeath, sweapon, impactpoint, impactdir, shitloc, inflictor, query) {
  var_4ecfa313ab38def7 = 0;
  damageblocked = 0;
  lightarmorhpmodified = victim.lightarmorhp;

  if(!isDefined(query)) {
    query = 1;
  }

  if(!var_4ecfa313ab38def7) {
    if(smeansofdeath == "MOD_FALLING" || smeansofdeath == "MOD_BUMP") {
      var_4ecfa313ab38def7 = 1;
    }
  }

  if(!var_4ecfa313ab38def7) {
    if(isexplosivedamagemod(smeansofdeath)) {
      if(isDefined(inflictor) && inflictor.stuckenemyentity == victim) {
        var_4ecfa313ab38def7 = 1;
      }
    }
  }

  if(!var_4ecfa313ab38def7) {
    if(weapon::issuperdamagesource(sweapon)) {
      var_4ecfa313ab38def7 = 1;
    }
  }

  if(!var_4ecfa313ab38def7) {
    damageblocked = min(damage + damageadd, victim.lightarmorhp);
    lightarmorhpmodified -= damage + damageadd;

    if(!query) {
      victim.lightarmorhp -= damage + damageadd;
    }

    damage = 0;
    damageadd = 0;

    if(lightarmorhpmodified <= 0) {
      damage = abs(lightarmorhpmodified);
      damageadd = 0;

      if(!query) {
        lightarmor_unset(victim);
      }
    }
  }

  if(!query) {
    lightarmor_updatehud(self);
  }

  if(damageblocked > 0 && damage == 0) {
    damage = 1;
  }

  return [damageblocked, damage, damageadd];
}

function lightarmor_lightarmor_disabled(player) {
  if(player heavyarmor::hasheavyarmor()) {
    return true;
  }

  return false;
}

function lightarmor_monitordeath(player) {
  player endon(#"disconnect");
  player endon(#"hash_cf9915148a054109");
  player endon(#"hash_544da6834aa65dc4");
  player waittill(#"death");
  thread lightarmor_unset(player);
}

function lightarmor_updatehud(player) {
  if(!isPlayer(player)) {
    return;
  }
}

function lightarmor_setfx(player) {}