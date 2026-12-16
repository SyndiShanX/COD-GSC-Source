/****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\equipment\ied.gsc
****************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\damagefeedback;
#using scripts\mp\ent_manager;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\equipment_interact;
#using scripts\mp\perks\perk_equipmentping;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\telemetry_mp;
#using scripts\mp\utility\equipment_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\points;
#using scripts\mp\utility\print;
#using scripts\mp\weapons;

#namespace ied;

function autoexec main() {
  function_60c4ab10b35ca7db();
}

function function_60c4ab10b35ca7db() {
  weapons::registerusedcallback("ied", &ied_used);
  utility::registersharedfunc(#"ied", #"hack", &function_f541c9fcb5762e5);
}

function ied_used(grenade) {
  ref = equipment_mp::function_fdc4a655fbde0dec(grenade.weapon_name);
  grenade.tableinfo = weapon::getequipmenttableinfo(ref);

  if(!isDefined(grenade.tableinfo.bundle)) {
    assertmsg("<dev string:x24>");
  }

  if(isPlayer(self)) {
    self endon(#"disconnect");
  } else {
    self endon(#"death");
  }

  grenade endon(#"death");

  if(utility::issharedfuncdefined(#"jamming_system", #"hash_ca0042e3cac99672")) {
    grenade[[utility::getsharedfunc(#"jamming_system", #"hash_ca0042e3cac99672")]](grenade);
  }

  grenade.bundle = equipment_mp::getequipmentbundlefromweaponname(grenade.weapon_name);

  print::printgameaction("<dev string:x38>", grenade.owner);

  grenade ent_manager::registerspawn(1, &function_fae403fcade6aaae);

  if(!isDefined(self.ieds)) {
    self.ieds = [];
  }

  self.ieds[self.ieds.size] = grenade;
  grenade.var_736c0b69e68cc5a0 = isDefined(self.perks["specialty_rugged_equipment"]);

  if(isDefined(self.perks["specialty_rugged_eqp"])) {
    grenade.hasruggedeqp = 1;
  }

  grenade thread weapons::minedamagemonitor();
  grenade thread function_d5342d8571c9a337();
  grenade thread function_f79788ba9f23273f();
  grenade thread equipment_interact::remoteinteractsetup(&ied_detonate, 1, 1);
  thread weapons::monitordisownedgrenade(self, grenade);
  grenade thread function_75d9e7b243c89032();
  grenade waittill(#"missile_stuck");
  grenade.stucktime = gettime();
  grenade thread function_39029090c62db15d();

  if(grenade.tableinfo.bundle.var_ef25cfaf906824b) {
    grenade thread function_228904be9239685f();
  } else {
    grenade thread function_3f4f2c84dc86e78f();
  }

  grenade setotherent(self);
  grenade setnodeploy(1);
  weapons::onequipmentplanted(grenade, "equip_ied", &ied_delete);
  thread weapons::monitordisownedequipment(self, grenade);
  grenade sentientpoolmanager::registersentient("Lethal_Static", grenade.owner, 1);
  grenade namespace_9d8e359c3b1041e5::function_9b4fb0a03905926d(grenade, &ied_empapplied);

  if(level.var_36218e71baa7e689) {
    grenade.var_c5ccf9dff3b5e393 = &ied_empapplied;
  }

  grenade thread perk_equipmentping::runequipmentping();
  grenade setscriptablepartstate("effects", "plant", 0);
  thread weapons::outlineequipmentforowner(grenade);
  grenade missilethermal();
  grenade missileoutline();
  grenade.headiconid = entityheadicons::setheadicon_equipment(grenade);
  utility::function_969f9f5596dba07a(grenade, &ied_destroy);
}

function private function_75d9e7b243c89032() {
  if(self isscriptable()) {
    wait 0.05;

    if(self) {
      self setscriptablepartstate("visibility", "show", 0);
    }
  }
}

function function_39029090c62db15d() {
  self endon(#"death");
  activationdelay = self.bundle.ied_activationdelay ?? 0.5;
  wait activationdelay;
  wasinwater = utility::ispointinwater(self.origin);
  self.currtrigger = ied_createtrigger(wasinwater);

  while(true) {
    inwater = utility::ispointinwater(self.origin);

    if(wasinwater != inwater) {
      if(isDefined(self.currtrigger)) {
        self.currtrigger unlink();
        self.currtrigger delete();
      }

      self.currtrigger = ied_createtrigger(inwater);
      wasinwater = inwater;
    }

    waitframe();
  }
}

function ied_createtrigger(inwater) {
  self notify(#"hash_4de093734b77621b");

  if(inwater) {
    trigger = spawn("trigger_rotatable_radius", self.origin, 0, self.bundle.var_52100fdd7c5e40a ?? 100, (self.bundle.var_5e6693c13b108c7 ?? 50) * 2);
    trigger enablelinkTo();
    trigger linkTo(self, "tag_origin", (0, 0, -1 * (self.bundle.var_5e6693c13b108c7 ?? 50)), (0, 0, 0));
  } else {
    trigger = spawn("trigger_rotatable_radius", self.origin, 0, self.bundle.ied_triggerradius ?? 100, self.bundle.ied_triggerheight ?? 50);
    trigger enablelinkTo();
    trigger linkTo(self, "tag_origin", (0, 0, 0), (0, 0, 0));
  }

  thread ied_watchtrigger(trigger);
  return trigger;
}

function ied_watchtrigger(trigger) {
  self endon(#"hash_4de093734b77621b");
  self endon(#"death");

  while(true) {
    if(!isDefined(trigger)) {
      return;
    }

    trigger waittill(#"trigger", ent);
    assert(isDefined(ent));
    self notify(#"hash_df766df72e98e866", [ent]);
  }
}

function function_228904be9239685f() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_df766df72e98e866", ents);
    assert(isDefined(ents));

    if(!function_5a5f1beeff362649()) {
      continue;
    }

    foreach(ent in ents) {
      if(isagent(ent) || isPlayer(ent)) {
        if(!player_utility::playersareenemies(self.owner, ent)) {
          continue;
        }

        if(!player::isreallyalive(ent)) {
          continue;
        }

        if(isDefined(ent.perks["specialty_lightfoot"])) {
          continue;
        }

        if(ent.var_ff102e941e8065c) {
          var_6814ea48363b4e56 = equipment_mp::function_84f2f5566ba29655(ent, ent.var_ff102e941e8065c, 100);

          if(var_6814ea48363b4e56) {
            continue;
          }
        }

        victimvelocity = ent getentityvelocity();
        victimstance = "stand";

        if(!isscriptedagent(ent)) {
          victimstance = ent getstance();
        } else if(isDefined(ent.currentpose)) {
          victimstance = ent.currentpose;
        }

        if(victimstance == "stand") {
          if(int(length2dsquared(victimvelocity)) < 16900 && int(abs(victimvelocity[2])) < 95) {
            continue;
          }
        } else if(int(length2dsquared(victimvelocity)) < 32400 && int(abs(victimvelocity[2])) < 95) {
          continue;
        }

        utility::callsharedfunc(#"weapons", #"explosivetrigger", ent, 0);
        thread ied_detonate();
        return;
      }
    }
  }
}

function function_3f4f2c84dc86e78f() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_df766df72e98e866", ents);
    assert(isDefined(ents));

    if(!function_5a5f1beeff362649()) {
      continue;
    }

    foreach(ent in ents) {
      if(isagent(ent) || isPlayer(ent)) {
        if(!player_utility::playersareenemies(self.owner, ent)) {
          continue;
        }

        if(!player::isreallyalive(ent)) {
          continue;
        }

        if(isDefined(ent.perks["specialty_lightfoot"])) {
          continue;
        }

        utility::callsharedfunc(#"weapons", #"explosivetrigger", ent, 0);
        thread ied_detonate();
        return;
      }
    }
  }
}

function function_f79788ba9f23273f() {
  self endon(#"death");
  self waittill(#"hash_e3701ace4b44fe80", attacker);
  thread ied_destroy(attacker, 1);
}

function ied_detonate(attacker) {
  self endon(#"death");
  self.owner endon(#"disconnect");

  if(isDefined(attacker)) {
    attacker endon(#"disconnect");
  } else {
    attacker = self.owner;
  }

  self setscriptablepartstate("danger-icon", "on", 0);
  self setscriptablepartstate("effects", "trigger", 0);
  detonationdelay = self.bundle.ied_detonationdelay ?? 0.5;
  wait detonationdelay;
  thread ied_explode(attacker);
}

function ied_explode(attacker) {
  print::printgameaction("<dev string:x43>", self.owner);

  if(self.owner != attacker && isDefined(self.weapon_object)) {
    self.var_fc45abe6e88f52db = {
      #explode_attacker: attacker
    };
    telemetry_mp::function_80a95f340a7c8f67(attacker, attacker, self.weapon_object, self getentitynumber());
  }

  level notify(#"explosion_extinguish", self.origin, 256, self.owner, self);
  deletiondelay = undefined;
  statename = undefined;
  caststart = self.origin;
  contents = trace::create_contents(0, 1, 1, 0, 1, 1, 0, 0, 0);
  updot = vectordot((0, 0, 1), anglestoup(self.angles));

  if(abs(updot) <= 0.81915) {
    castend = caststart - anglestoup(self.angles) * 5;
    castresults = physics_raycast(caststart, castend, contents, self, 0, "physicsquery_closest", 1);

    if(castresults.size > 0) {
      deletiondelay = 5;
      statename = "explode";
    }
  } else if(updot <= -0.96592) {
    castend = caststart - anglestoup(self.angles) * 5;
    castresults = physics_raycast(caststart, castend, contents, self, 0, "physicsquery_closest", 1);

    if(castresults.size > 0) {
      deletiondelay = 5;
      statename = "explode";
    }
  }

  if(!isDefined(deletiondelay)) {
    castend = caststart - (0, 0, 1) * 20;
    castresults = physics_raycast(caststart, castend, contents, self, 0, "physicsquery_closest", 1);

    if(!isDefined(castresults) || castresults.size <= 0) {
      deletiondelay = 5;
      statename = "explodeAir";
    }
  }

  if(!isDefined(deletiondelay)) {
    deletiondelay = 5;
    statename = "explode";
  }

  thread ied_delete(deletiondelay);
  self setentityowner(attacker);
  self clearscriptabledamageowner();
  self setscriptablepartstate("effects", statename, 0);
  self setscriptablepartstate("danger-icon", "off", 0);
}

function function_fae403fcade6aaae() {
  thread ied_delete();
}

function ied_destroy(attacker, fromdamage) {
  if(fromdamage) {
    thread ied_explode(attacker);
  } else {
    self setscriptablepartstate("effects", "destroy", 0);
    self setscriptablepartstate("hacked", "neutral", 0);
  }

  thread ied_delete(5);
}

function ied_delete(deletiondelay) {
  self notify(#"death");

  if(weapon::function_89d2d0588f2def25()) {
    weapon::deregistermine();
  }

  thread telemetry_mp::function_e097bffa2fd8f2a0(self.var_fc45abe6e88f52db.explode_attacker, self.weapon_object, self getentitynumber(), 0);

  if(self isscriptable()) {
    self setscriptablepartstate(#"hack_usable", #"off", 0);
  }

  self setCanDamage(0);
  ent_manager::deregisterspawn();
  entityheadicons::setheadicon_deleteicon(self.headiconid);
  self.headiconid = undefined;
  self.exploding = 1;

  if(isDefined(self.currtrigger)) {
    self.currtrigger unlink();
    self.currtrigger delete();
  }

  owner = self.owner;

  if(isDefined(owner)) {
    owner weapons::removeequip(self);
  }

  thread function_7d459ee43a873bd5();

  if(utility::issharedfuncdefined(#"jamming_system", #"hash_c33ceb91d0ca7a9d")) {
    self[[utility::getsharedfunc(#"jamming_system", #"hash_c33ceb91d0ca7a9d")]](self);
  }

  if(isDefined(deletiondelay)) {
    wait deletiondelay;
  }

  if(isDefined(owner) && isDefined(owner.ieds)) {
    if(arraycontains(owner.ieds, self)) {
      owner.ieds = arrayremove(owner.ieds, self);
    }
  }

  if(isDefined(self)) {
    self delete();
  }
}

function function_7d459ee43a873bd5() {
  self endon(#"death");
  wait 0.5;
  parent = self getlinkedparent();

  if(isDefined(parent)) {
    parent waittill(#"death");
    self setscriptablepartstate("effects", "neutral", 0);
  }
}

function ied_empapplied(data) {
  attacker = data.attacker;
  self notify(#"hash_59d20f63d8740ef8", attacker);

  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker equipment_mp::function_ada7da3083a6c593(self);
  }

  damagefeedback = "";

  if(self.hasruggedeqp || self.var_736c0b69e68cc5a0) {
    damagefeedback = "hitequip";
  }

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback(damagefeedback);
  }

  thread ied_destroy(attacker);
}

function function_6be1a925f6fdcff1(data) {
  attacker = data.attacker;

  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker equipment_mp::function_ada7da3083a6c593(self);
  }

  damagefeedback = "";

  if(self.hasruggedeqp || self.var_736c0b69e68cc5a0) {
    damagefeedback = "hitequip";
  }

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback(damagefeedback);
  }

  ied_explode(attacker);
}

function ied_disable(attacker) {
  self endon(#"death");
  attacker thread points::doscoreevent(#"disabled_c4");
  self.isdisabled = 1;
  self setscriptablepartstate("emp", "on", 0);
  wait 6;
  self setscriptablepartstate("emp", "off", 0);
  self.isdisabled = 0;
}

function function_d5342d8571c9a337() {
  self endon(#"death");
  level utility::waittill_any("game_ended", "bro_shot_start");
  thread ied_destroy();
}

function function_5a5f1beeff362649() {
  if(self.isdisabled || self.isjammed) {
    return false;
  }

  activationdelay = self.bundle.ied_activationdelay ?? 0.5;
  return isDefined(self.stucktime) && (gettime() - self.stucktime) / 1000 > activationdelay;
}

function function_1bb55cf405c3848d(oldowner) {
  if(self.exploding) {
    return;
  }

  thread ied_destroy();
}

function private function_f541c9fcb5762e5(hackeffect, attacker) {
  self notify(#"hash_38eab76445fb014f");

  if(!hackeffect.var_30e7de3d76d5a085) {
    return;
  }

  self.owner thread equipment_utility::function_364a1a0e0c018518(self.equipmentref, #"stolen_hacked");
  equipment_mp::hackequipment(attacker, hackeffect.var_fe6111ff085b2063);
  self setscriptablepartstate(#"hacked", #"stolen", 0);
}