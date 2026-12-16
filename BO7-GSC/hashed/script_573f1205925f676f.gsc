/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_573f1205925f676f.gsc
**********************************************/

#using scripts\common\ai\aitypes\combat.gsc;
#using scripts\anim\utility_common;
#using scripts\asm\asm_bb;

#namespace weapon;

function initweaponarray() {
  self.weapons = [];

  if(!isnullweapon(self.primaryweapon)) {
    self.weapons[self.weapons.size] = self.primaryweapon;
  }

  if(!isnullweapon(self.secondaryweapon)) {
    self.weapons[self.weapons.size] = self.secondaryweapon;
  }

  if(!isnullweapon(self.sidearm)) {
    self.weapons[self.weapons.size] = self.sidearm;
  }
}

function choosebestweapon() {
  if(self.forcesidearm) {
    return "pistol";
  }

  if(self._blackboard.droppedlmg) {
    return "pistol";
  }

  bestscore = 0;
  bestweaponclass = undefined;

  foreach(weapon in self.weapons) {
    weapclass = weaponclass(weapon);
    score = evalweaponscore(weapclass, weapon);

    if(score > bestscore) {
      bestscore = score;
      bestweaponclass = weapclass;
    }
  }

  return bestweaponclass;
}

function getsidearmdist() {
  var_c6c89cf83a78b267 = utility_common::isusingsidearm();
  sidearmdist = 409;
  bsniper = self aiissniper(0);

  if(bsniper) {
    sidearmdist = 512;
  }

  if(var_c6c89cf83a78b267) {
    sidearmdist += 36;
  }

  return sidearmdist;
}

function withinswitchtopistoldist() {
  if(isDefined(self.enemy) && isDefined(self.sidearm) && !isnullweapon(self.sidearm) && !self.disablepistol) {
    sidearmdist = getsidearmdist();
    disttoenemysq = distancesquared(self.origin, self.enemy.origin);
    return (disttoenemysq < sidearmdist * sidearmdist);
  }

  return false;
}

function evalweaponscore(weapclass, weapon) {
  if(weapclass == "pistol") {
    if(weaponclass(self.weapon) == "rocketlauncher" && self.rocketammo <= 0) {
      return 1000;
    }

    if(canswitchtosidearm(undefined) != anim.success) {
      return 0;
    }

    covernode = asm_bb::bb_getcovernode();

    if(utility_common::usingmg() && isDefined(covernode) && !self iscovervalidagainstenemy(covernode)) {
      return 1000;
    }

    if(checkcoverforsidearm(undefined) != anim.success) {
      return 0;
    }

    withindist = withinswitchtopistoldist();
    bsniper = self aiissniper(0);

    if(withindist) {
      assert(isDefined(self.enemy));
      disttoenemysq = distancesquared(self.origin, self.enemy.origin);

      if(bsniper) {
        return 1000;
      }

      if(utility_common::usingmg() && disttoenemysq < 16384) {
        return 1000;
      }

      if(utility_common::isusingprimary() && combat::hasatleastammo(0.1)) {
        return 10;
      }

      return 1000;
    }

    return 0;
  } else if(weapclass == "rocketlauncher") {
    if(self.rocketammo <= 0) {
      return 0;
    }

    return 100;
  } else {
    return 100;
  }

  return 100;
}

function issniper(task) {
  if(self aiissniper()) {
    return anim.success;
  }

  return anim.failure;
}

function usingsidearm(task) {
  if(self.weapon == self.sidearm && !isnullweapon(self.weapon)) {
    return anim.success;
  }

  return anim.failure;
}

function shouldswitchtosidearm(task) {
  if(usingsidearm(task) == anim.success) {
    return anim.failure;
  }

  if(self.forcesidearm) {
    return anim.success;
  }

  if(canswitchtosidearm(task) != anim.success) {
    return anim.failure;
  }

  if(checkcoverforsidearm(task) != anim.success) {
    return anim.failure;
  }

  return anim.success;
}

function canswitchtosidearm(task) {
  if(self.disablepistol) {
    return anim.failure;
  }

  if(asm_bb::bb_moverequested() && isDefined(self.pathgoalpos) && length2dsquared(self.velocity) > 1) {
    return anim.failure;
  }

  if(self.in_melee) {
    return anim.failure;
  }

  return anim.success;
}

function checkcoverforsidearm(task) {
  covernode = asm_bb::bb_getcovernode();

  if(isDefined(covernode) && distance(self.origin, covernode.origin) < 16) {
    return anim.failure;
  }

  return anim.success;
}