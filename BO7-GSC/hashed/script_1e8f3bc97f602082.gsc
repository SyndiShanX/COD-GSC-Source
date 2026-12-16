/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1e8f3bc97f602082.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\utility;

#namespace dragonsbreath;

function autoexec function_e4c96c965ca6cdca() {
  var_629977ff096f91d4 = istrue(level.gametypebundle.var_9fe335fefd960436);
  level.var_7a54d5ee7d82f7b0 = {
    #firedamageweapon: var_629977ff096f91d4 ? level.gametypebundle.dragonsbreathoverrides.firedamageweapon : "dragonsbreath_mp", #var_c2acefbae901858: var_629977ff096f91d4 ? level.gametypebundle.dragonsbreathoverrides.var_c2acefbae901858 : 3, #var_8843469331569751: var_629977ff096f91d4 ? level.gametypebundle.dragonsbreathoverrides.var_5d9456581fc9be99 : 4, #var_58521575e5f9ccdb: var_629977ff096f91d4 ? level.gametypebundle.dragonsbreathoverrides.var_58521575e5f9ccdb : 10, #var_6bb9b27a3aad49b6: var_629977ff096f91d4 ? level.gametypebundle.dragonsbreathoverrides.var_6bb9b27a3aad49b6 : 0.25, #var_8a85c6aea27a2f08: var_629977ff096f91d4 ? level.gametypebundle.dragonsbreathoverrides.var_8a85c6aea27a2f08 : 1, #burntimecap: var_629977ff096f91d4 ? level.gametypebundle.dragonsbreathoverrides.burntimecap : 4, #burntime: var_629977ff096f91d4 ? level.gametypebundle.dragonsbreathoverrides.burntime : 0.5
  };
  utility::registersharedfunc(#"dragonsbreath", #"hash_b3b9e769b19108fd", &isdragonsbreathweapon);
  callback::add(#"hash_566efdfdef29a72", &function_122a80904195ee86);
}

function function_9829423140f8ffeb() {
  dragonsbreathdamage = spawnStruct();
  dragonsbreathdamage.newhitlocs = [];
  dragonsbreathdamage.hitslocs = [];
  dragonsbreathdamage.burningstate = "neutral";
  return dragonsbreathdamage;
}

function function_6e45d22ffdfaeade(newhitlocs, attacker, objweapon) {
  foreach(part in newhitlocs) {
    if(isshield(part)) {
      newhitlocs = arrayremove(newhitlocs, part);
    }
  }

  if(newhitlocs.size == 0) {
    return;
  }

  thread function_a5196650e2f7ad1d(newhitlocs, attacker, objweapon);
}

function function_9db00fb5b6541561(objweapon) {
  corpsetable = self getcorpseentity();

  if(!isDefined(corpsetable)) {
    return;
  }

  function_ae48408627975c7a(objweapon);
  corpsetable setscriptablepartstate(self.dragonsbreathdamage.scriptablepart, "flareUp", 0);
}

function function_f4b267b485217e63() {
  self notify(#"hash_a91ea20949c36b49");
  self.dragonsbreathdamage = function_9829423140f8ffeb();
}

function function_a5196650e2f7ad1d(newburningparts, attacker, objweapon) {
  self notify(#"hash_c07e15c5e76e8396");
  self endon(#"disconnect");
  self endon(#"hash_c07e15c5e76e8396");
  self endon(#"hash_a91ea20949c36b49");
  newburningparts = arrayremoveduplicates(newburningparts);

  foreach(part in newburningparts) {
    if(isDefined(self.dragonsbreathdamage.hitslocs[part])) {
      self.dragonsbreathdamage.hitslocs[part] += level.var_7a54d5ee7d82f7b0.burntime;

      if(getweaponhasperk(objweapon, "specialty_ub_flamethrower")) {
        self.dragonsbreathdamage.hitslocs[part] = min(self.dragonsbreathdamage.hitslocs[part], level.var_7a54d5ee7d82f7b0.var_8a85c6aea27a2f08);
      } else {
        self.dragonsbreathdamage.hitslocs[part] = min(self.dragonsbreathdamage.hitslocs[part], level.var_7a54d5ee7d82f7b0.burntimecap);
      }

      continue;
    }

    self.dragonsbreathdamage.hitslocs[part] = level.var_7a54d5ee7d82f7b0.burntime;
  }

  function_ae48408627975c7a(objweapon);
  function_da92183026c23d34();

  while(true) {
    wait level.var_7a54d5ee7d82f7b0.var_6bb9b27a3aad49b6;

    if(!player::isreallyalive(self) || self.dragonsbreathdamage.hitslocs.size == 0) {
      break;
    }

    statechange = 0;
    function_403744f8f3646e3f(attacker, objweapon);

    foreach(key, hitsloc in self.dragonsbreathdamage.hitslocs) {
      self.dragonsbreathdamage.hitslocs[key] -= level.var_7a54d5ee7d82f7b0.var_6bb9b27a3aad49b6;

      if(self.dragonsbreathdamage.hitslocs[key] <= 0) {
        self.dragonsbreathdamage.hitslocs[key] = undefined;
        statechange = 1;
      }
    }

    if(statechange) {
      function_ae48408627975c7a(objweapon);
      function_da92183026c23d34();
    }
  }
}

function function_403744f8f3646e3f(attacker, objweapon) {
  if(isalive(attacker)) {
    attacker endon(#"death");
    db_weapon = makeweapon(level.var_7a54d5ee7d82f7b0.firedamageweapon);
    attacker weapon_utility::function_502496613f00eb2a(db_weapon, objweapon);
    var_ee65d132406fafe6 = level.var_7a54d5ee7d82f7b0.var_58521575e5f9ccdb * level.var_7a54d5ee7d82f7b0.var_6bb9b27a3aad49b6 / level.var_7a54d5ee7d82f7b0.burntime;
    numevents = min(self.dragonsbreathdamage.hitslocs.size, level.var_7a54d5ee7d82f7b0.var_c2acefbae901858);
    var_cd3c16cf48d2d22f = int(var_ee65d132406fafe6 * numevents);

    if(getweaponhasperk(objweapon, "specialty_ub_flamethrower")) {
      var_ee65d132406fafe6 = level.var_7a54d5ee7d82f7b0.var_8843469331569751 * level.var_7a54d5ee7d82f7b0.var_6bb9b27a3aad49b6 / level.var_7a54d5ee7d82f7b0.burntime;
      var_cd3c16cf48d2d22f = int(var_ee65d132406fafe6 * numevents);
    }

    if(var_cd3c16cf48d2d22f > 0) {
      self dodamage(var_cd3c16cf48d2d22f, attacker.origin, attacker, attacker, "MOD_FIRE", db_weapon, "torso_upper");
    }
  }
}

function function_ae48408627975c7a(objweapon) {
  self.dragonsbreathdamage.scriptablepart = "burning";

  if(objweapon.underbarrel == "jup_ub_flame_01" && objweapon.underbarrelvarindex == 5) {
    self.dragonsbreathdamage.scriptablepart = "virus";
  }

  if(!self getscriptablehaspart(self.dragonsbreathdamage.scriptablepart)) {
    self.dragonsbreathdamage.scriptablepart = "burning";
  }
}

function function_da92183026c23d34() {
  burningstate = "";
  points = [];
  points["al_"] = 0;
  points["to_"] = 0;
  points["ar_"] = 0;
  points["ll_"] = 0;
  points["lr"] = 0;

  if(!isDefined(self.dragonsbreathdamage)) {
    return;
  }

  hitlocs = self.dragonsbreathdamage.hitslocs;

  if(isDefined(self.var_3409becd9d39cca9)) {
    foreach(damagestruct in self.var_3409becd9d39cca9) {
      if(!isDefined(hitlocs[damagestruct.hitloc])) {
        hitlocs[damagestruct.hitloc] = 1;
        continue;
      }

      hitlocs[damagestruct.hitloc] += 1;
    }
  }

  if(isDefined(self.dragonsbreathdamage.var_ade0789cb6b9323d)) {
    foreach(burningparts in self.dragonsbreathdamage.var_ade0789cb6b9323d) {
      if(!isDefined(hitlocs[burningparts])) {
        hitlocs[burningparts] = 2;
        continue;
      }

      hitlocs[burningparts] += 1;
    }
  }

  foreach(hitlocname, hitlocvalue in hitlocs) {
    burningpart = function_3542513c121ddbdd(hitlocname);

    if(isDefined(burningpart)) {
      points[burningpart] += hitlocvalue;
    }

    if(!isDefined(burningpart)) {
      assertmsg("<dev string:x24>");
    }
  }

  if(points["al_"] > 0 || points["to_"] >= 2) {
    burningstate += "al_";
  }

  if(points["to_"] > 0 || points["al_"] >= 2 || points["ar_"] >= 2) {
    burningstate += "to_";
  }

  if(points["ar_"] > 0 || points["to_"] >= 2) {
    burningstate += "ar_";
  }

  if(points["ll_"] > 0 || points["lr"] >= 2) {
    burningstate += "ll_";
  }

  if(points["lr"] > 0 || points["ll_"] >= 2) {
    burningstate += "lr";
  }

  if(burningstate == "al_to_ar_ll_" || burningstate == "al_to_ar_lr" || burningstate == "al_to_ll_lr" || burningstate == "al_ar_ll_lr" || burningstate == "to_ar_ll_lr" || burningstate == "al_to_ar_ll_lr") {
    burningstate = "all_parts";
  } else if(burningstate == "") {
    burningstate = "neutral";
  }

  if(burningstate != self.dragonsbreathdamage.burningstate) {
    if(burningstate == "neutral") {
      damage_effects::disableburnfx(1, self.dragonsbreathdamage.burningstate, self.dragonsbreathdamage.scriptablepart);
    } else {
      damage_effects::enableburnfx(1, burningstate, self.dragonsbreathdamage.scriptablepart);
    }

    self.dragonsbreathdamage.burningstate = burningstate;
  }
}

function function_3542513c121ddbdd(hitloc) {
  switch (hitloc) {
    case #"hash_8a1772f5f912c880":
      return "to_";
    case #"hash_b107b5547c755d23":
      return "to_";
    case #"hash_92bbfe494d03d772":
      return "to_";
    case #"hash_b275b50677dcf6cb":
      return "to_";
    case #"hash_fbb61fc356f3c75e":
      return "to_";
    case #"hash_d42e71cd9f1e822f":
      return "ar_";
    case #"hash_51d5d0b9add9cc5a":
      return "al_";
    case #"hash_5d5aac570f6fd382":
      return "ar_";
    case #"hash_a7980c387477e7bb":
      return "al_";
    case #"hash_da2f35145aa58933":
      return "ar_";
    case #"hash_da51cc36a471058":
      return "al_";
    case #"hash_1cbc508a2fe01b79":
      return "lr";
    case #"hash_810a7426c8bac3ac":
      return "ll_";
    case #"hash_a638fec9040cfcf4":
      return "lr";
    case #"hash_7b36142458a6c2d5":
      return "ll_";
    case #"hash_9536712388e65bce":
      return "lr";
    case #"hash_168c74e879f0ba11":
      return "ll_";
    case #"hash_fb5b5e6c07253005":
      return "ar_";
    case #"hash_25789111b74943b4":
    case #"hash_b2116949ba13eb10":
    case #"hash_df21ff8a0b282215":
      return "to_";
    default:
      return "to_";
  }
}

function isdragonsbreathweapon(objweapon) {
  if(objweapon.isalternate) {
    if(getweaponhasperk(objweapon, "specialty_incendiary_alt")) {
      return true;
    }

    if(getweaponhasperk(objweapon, "specialty_ub_flamethrower")) {
      return true;
    }
  } else if(getweaponhasperk(objweapon, "specialty_incendiary")) {
    return true;
  }

  return false;
}

function function_527608d84b46e115(victim) {
  if(isDefined(victim.perks["specialty_one_shot_protection"])) {
    return true;
  }

  return false;
}

function function_7feebca326ca7376(objweapon) {
  if(!objweapon.isalternate) {
    if(objweapon.basename == level.var_7a54d5ee7d82f7b0.firedamageweapon) {
      return true;
    }
  }

  return false;
}

function isshield(hitloc) {
  if(hitloc == "shield") {
    return 1;
  }

  return 0;
}

function function_86551e1f9bf5f185(idamage, attacker, objweapon, hitloc) {
  if(!isDefined(self.var_3409becd9d39cca9)) {
    self.var_3409becd9d39cca9 = [];
  }

  if(!isDefined(self.dragonsbreathdamage)) {
    self.dragonsbreathdamage = function_9829423140f8ffeb();
  }

  basedamage = idamage * getdvarfloat(@ "hash_ba97c3be3b58a828", 0.2);
  ticksleft = getdvarint(@ "hash_632c2d7b6b4c3771", 2);
  damagetime = getdvarfloat(@ "hash_a55cc107911a0ce0", 0.75);
  var_5b3a502d41e6bf57 = damagetime / ticksleft;
  damagestruct = spawnStruct();
  damagestruct.ticksleft = ticksleft;
  damagestruct.var_cd3c16cf48d2d22f = round(basedamage / damagestruct.ticksleft);
  damagestruct.attacker = attacker;
  damagestruct.objweapon = objweapon;
  damagestruct.hitloc = hitloc;
  self.var_3409becd9d39cca9[self.var_3409becd9d39cca9.size] = damagestruct;
  thread function_bc9ec04f5877d101(attacker, var_5b3a502d41e6bf57);
}

function function_bc9ec04f5877d101(attacker, var_5b3a502d41e6bf57) {
  self notify(#"hash_b8d79ceb4a0ee445");
  self endon(#"hash_b8d79ceb4a0ee445");
  self endon(#"death_or_disconnect");
  self.var_d70dae05b0831219 = 1;
  function_da92183026c23d34();
  db_weapon = makeweapon(level.var_7a54d5ee7d82f7b0.firedamageweapon);
  initialwait = getdvarfloat(@ "hash_de9e421a9bb5c99a", 0.3);
  wait initialwait;

  while(self.var_3409becd9d39cca9.size > 0) {
    var_4c40acc5b3880a70 = self.var_3409becd9d39cca9[0];

    while(var_4c40acc5b3880a70.ticksleft > 0 && isDefined(var_4c40acc5b3880a70.attacker)) {
      wait var_5b3a502d41e6bf57;
      damage = 0;

      for(i = 0; i < self.var_3409becd9d39cca9.size; i++) {
        attacker = self.var_3409becd9d39cca9[i].attacker;
        objweapon = self.var_3409becd9d39cca9[i].objweapon;
        hitloc = self.var_3409becd9d39cca9[i].hitloc;

        if(isDefined(attacker)) {
          attacker weapon_utility::function_502496613f00eb2a(db_weapon, objweapon);
          damage = self.var_3409becd9d39cca9[i].var_cd3c16cf48d2d22f;
          self dodamage(damage, attacker.origin, attacker, attacker, "MOD_FIRE", db_weapon, "torso_lower");
          self.var_3409becd9d39cca9[i].ticksleft--;
        }
      }
    }

    self.var_3409becd9d39cca9 = arrayremove(self.var_3409becd9d39cca9, var_4c40acc5b3880a70);
    function_da92183026c23d34();
    waitframe();
  }

  function_901919a685d3348b();
  function_da92183026c23d34();
}

function function_6a26482545c51285() {
  self notify(#"hash_b8d79ceb4a0ee445");
  function_901919a685d3348b();
}

function function_901919a685d3348b() {
  self.var_3409becd9d39cca9 = undefined;
  self.var_d70dae05b0831219 = undefined;
  self.dragonsbreathdamage.hitslocs = undefined;
}

function function_339797d4003778a7(hitloc, burningtime) {
  if(!isPlayer(self)) {
    return;
  }

  note = "crossbowBurning" + hitloc;
  self notify(note);
  self endon(note);
  self endon(#"death_or_disconnect");
  self endon(#"hash_a91ea20949c36b49");

  if(!isDefined(self.dragonsbreathdamage)) {
    self.dragonsbreathdamage = function_9829423140f8ffeb();
  }

  if(!isDefined(self.dragonsbreathdamage.var_ade0789cb6b9323d)) {
    self.dragonsbreathdamage.var_ade0789cb6b9323d = [];
  }

  self.dragonsbreathdamage.var_ade0789cb6b9323d[self.dragonsbreathdamage.var_ade0789cb6b9323d.size] = hitloc;
  function_da92183026c23d34();
  wait burningtime;

  if(isDefined(self) && isDefined(self.dragonsbreathdamage) && isDefined(self.dragonsbreathdamage.var_ade0789cb6b9323d)) {
    self.dragonsbreathdamage.var_ade0789cb6b9323d = arrayremove(self.dragonsbreathdamage.var_ade0789cb6b9323d, hitloc);
  }

  function_da92183026c23d34();
}

function function_122a80904195ee86(params) {
  function_f4b267b485217e63();
  function_6a26482545c51285();
}