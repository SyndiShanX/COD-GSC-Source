/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\agents\agent_juggernaut.gsc
**************************************************/

#using script_1069786fefca321e;
#using script_2b51dca51198db31;

#namespace agent_juggernaut;

function function_6d9c127281e3a16b() {
  level.var_9790db6f259ff42c = getdvarint(@ "hash_86c85cfc843c0b68", 1);
  level.var_2a6012bfba95f75b = getdvarint(@ "hash_a433661e4f79e427", 100);
}

function function_c997dc026d42c7df() {
  juggcontext = spawnStruct();
  juggcontext.partshealth = [];
  juggcontext.partshealth["head_health"] = 100;
  juggcontext.partshealth["damaged_helmet_health"] = 100;
  juggcontext.partshealth["torso_upper_health"] = 100;
  juggcontext.partshealth["torso_lower_health"] = 100;
  juggcontext.partshealth["right_upper_arm_health"] = 100;
  juggcontext.partshealth["right_lower_arm_health"] = 100;
  juggcontext.partshealth["left_upper_arm_health"] = 100;
  juggcontext.partshealth["left_lower_arm_health"] = 100;
  juggcontext.partshealth["right_leg_health"] = 100;
  juggcontext.partshealth["left_leg_health"] = 100;
  juggcontext.var_5bd2193fb4972677 = &function_2d5ead52036d6b38;
  juggcontext.lastpaintime = 0;
  juggcontext.paindamage = 0;
  juggcontext.var_17d6bfdbfca7e7bd = 1000;
  juggcontext.paincooldown = 5000;
  juggcontext.paindecay = 10;
  juggcontext.paindecaytime = 0.1;
  juggcontext.lastdamagedtime = 0;
  juggcontext.var_84756ab51a4bf8f = 1000;
  self.juggcontext = juggcontext;
}

function function_2d5ead52036d6b38(part, damage) {
  if(part == "head_health" && !isDefined(self.juggcontext.partshealth[part])) {
    if(isDefined(self.juggcontext.partshealth["damaged_helmet_health"])) {
      self.juggcontext.partshealth["damaged_helmet_health"] = self.juggcontext.partshealth["damaged_helmet_health"] - damage;

      if(self.juggcontext.partshealth["damaged_helmet_health"] <= 0) {
        self.juggcontext.partshealth["damaged_helmet_health"] = undefined;
        function_17baa7ab5b8fc432("head_health", "destroyed");
      }
    }
  }
}

function function_17baa7ab5b8fc432(parts, state) {
  if(self.var_d27be7cccf1f7c74) {
    return;
  }

  if(!isDefined(state)) {
    assertmsg("<dev string:x24>");
    return;
  }

  partstoset = [];

  if(isarray(parts)) {
    partstoset = arraycombine(partstoset, parts);
  } else {
    partstoset[partstoset.size] = parts;
  }

  foreach(part in partstoset) {
    self setscriptablepartstate(part, state, 0);

    iprintln("<dev string:x49>" + part + "<dev string:x52>" + state + "<dev string:x5e>");
  }
}

function function_f8400804ad5435ab(subtype) {
  weapon = undefined;
  function_c997dc026d42c7df();
  thread function_ed78eb9bbd875ae();

  if(!isDefined(level.var_c136dbcee5b9ac85)) {
    level.var_c136dbcee5b9ac85 = ["pristine", "damaged"];
  }

  if(!isDefined(level.var_f3f8f12f590587b7)) {
    level.var_f3f8f12f590587b7 = ["helmet", "neckguard", "backpack", "shoulderpad_l", "shoulderpad_r", "forearmpad_l", "forearmpad_r", "qamis", "thighpad_l", "thighpad_r"];
  }

  if(subtype == "merc") {
    partslist = ["neckguard", "backpack", "shoulderpad_l", "shoulderpad_r", "forearmpad_l", "forearmpad_r", "qamis", "thighpad_l", "thighpad_r"];
  } else {
    partslist = level.var_f3f8f12f590587b7;
  }

  function_17baa7ab5b8fc432(partslist, "pristine");
  self setperk("specialty_melee_invulnerable", 1);
}

function function_627f8022f4c1c67b(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  if(isDefined(level.var_2a6012bfba95f75b)) {
    if(level.var_9790db6f259ff42c == 1) {
      overflow = idamage - level.var_2a6012bfba95f75b;

      if(overflow > 0) {
        idamage = int(level.var_2a6012bfba95f75b + sqrt(overflow));
      }
    } else {
      idamage = int(min(idamage, level.var_2a6012bfba95f75b));
    }
  }

  var_42ec34a6d1ee78f6 = idamage;

  if(isDefined(self.var_e404556cbd0d36fd)) {
    idamage = self[[self.var_e404556cbd0d36fd]](einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf);
  }

  if(!idamage) {
    idamage = var_42ec34a6d1ee78f6;
  }

  remaininghealth = self.health - idamage;

  if(remaininghealth <= 0) {
    if(isDefined(self.var_4dc6e2279b8c85a4)) {
      self notify(self.var_4dc6e2279b8c85a4);
    }
  }

  if(isDefined(self.juggcontext) && !self.juggcontext.ignorepain) {
    self.juggcontext.lastdamagedtime = gettime();

    if(self.juggcontext.lastpaintime < gettime()) {
      if(self.allowpain == 0) {
        self.allowpain = 1;
      }

      self.juggcontext.paindamage += idamage;
    }

    if(self.juggcontext.paindamage > self.juggcontext.var_17d6bfdbfca7e7bd) {
      self.juggcontext.lastpaintime = gettime() + self.juggcontext.paincooldown;
      self.juggcontext.paindamage = 0;
      self asmevalpaintransition(self.asmname);
      self.allowpain = 0;
    }

    function_ba72653d8e686a8d(idamage, shitloc, smeansofdeath, eattacker);
  }

  namespace_3d78262d89dbe647::common_callbacksoldieragentdamaged(einflictor, eattacker, int(idamage), idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf);
}

function function_ed78eb9bbd875ae() {
  self endon(#"death");

  while(true) {
    if(gettime() - self.juggcontext.lastdamagedtime > self.juggcontext.var_84756ab51a4bf8f) {
      self.juggcontext.paindamage = max(self.juggcontext.paindamage - self.juggcontext.paindecay, 0);
    }

    wait self.juggcontext.paindecaytime;
  }
}

function function_ba72653d8e686a8d(damage, shitloc, smeansofdeath, attacker) {
  var_e628984c7b8aa67f = function_8c0aff960ae4974b(shitloc, smeansofdeath, attacker);

  if(!isDefined(var_e628984c7b8aa67f)) {
    if(isDefined(shitloc) && isPlayer(attacker)) {
      attacker iprintln("<dev string:x60>" + shitloc);
    }

    return;
  }

  function_846ded033d4c17a1(var_e628984c7b8aa67f, damage);
}

function function_8c0aff960ae4974b(shitloc, smeansofdeath, attacker) {
  var_e628984c7b8aa67f = undefined;

  if(damage_utility::isheadshot(shitloc, smeansofdeath, attacker)) {
    var_e628984c7b8aa67f = "head_health";
  } else if(damage_utility::istorsouppershot(shitloc, smeansofdeath, attacker)) {
    var_e628984c7b8aa67f = "torso_upper_health";
  } else if(damage_utility::function_fa01c95c6c80017a(shitloc, smeansofdeath, attacker)) {
    var_e628984c7b8aa67f = "torso_lower_health";
  } else if(damage_utility::function_b44f28c3d528a4a(shitloc, smeansofdeath, attacker)) {
    var_e628984c7b8aa67f = "right_upper_arm_health";
  } else if(damage_utility::function_462b5d72062e80c1(shitloc, smeansofdeath, attacker)) {
    var_e628984c7b8aa67f = "right_lower_arm_health";
  } else if(damage_utility::function_389f8e73c452ef7d(shitloc, smeansofdeath, attacker)) {
    var_e628984c7b8aa67f = "left_upper_arm_health";
  } else if(damage_utility::function_b00a5e646e1b246a(shitloc, smeansofdeath, attacker)) {
    var_e628984c7b8aa67f = "left_lower_arm_health";
  } else if(damage_utility::isrightlegshot(shitloc, smeansofdeath, attacker)) {
    var_e628984c7b8aa67f = "right_leg_health";
  } else if(damage_utility::isleftlegshot(shitloc, smeansofdeath, attacker)) {
    var_e628984c7b8aa67f = "left_leg_health";
  }

  if(0 && isDefined(shitloc) && isPlayer(attacker)) {
    attacker iprintlnbold("<dev string:xa6>" + shitloc);
  }

  return var_e628984c7b8aa67f;
}

function function_846ded033d4c17a1(part, damage) {
  if(isDefined(self.juggcontext.var_5bd2193fb4972677)) {
    self[[self.juggcontext.var_5bd2193fb4972677]](part, damage);
  }

  if(isDefined(self.juggcontext.partshealth[part])) {
    if(part == "head_health") {
      if(isDefined(self.helmethealth) && self.var_b4f0389b47375993 > 0) {
        self.juggcontext.partshealth[part] = self.helmethealth / self.var_b4f0389b47375993 * 10;
      } else {
        self.juggcontext.partshealth[part] -= damage;
      }

      if(self.juggcontext.partshealth[part] <= 0) {
        self.juggcontext.partshealth[part] = undefined;

        if(issubstr(self.agent_type, "merc")) {
          namespace_3d78262d89dbe647::function_3384dd53b83c8bf(self);
        } else {
          function_17baa7ab5b8fc432(part, "destroyed");
        }
      } else if(self.juggcontext.partshealth[part] <= 50) {
        if(issubstr(self.agent_type, "merc")) {} else {
          function_17baa7ab5b8fc432(part, "damaged");
        }
      }

      return;
    }

    self.juggcontext.partshealth[part] -= damage;

    if(self.juggcontext.partshealth[part] <= 0) {
      self.juggcontext.partshealth[part] = undefined;

      if(issubstr(self.agent_type, "merc")) {
        return;
      }

      function_17baa7ab5b8fc432(part, "damaged");
    }
  }
}