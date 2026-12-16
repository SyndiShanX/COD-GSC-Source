/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\thermite.gsc
****************************************************/

#using script_2b51dca51198db31;
#using scripts\mp\common\weapons\underbarrel.gsc;
#using scripts\mp\scripted_weapons.gsc;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_734dce84c468439b;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\flags;
#using scripts\mp\shellshock;
#using scripts\mp\spawnlogic;
#using scripts\mp\weapons;

#namespace thermite;

function autoexec main() {
  utility::flag_wait("equipment_initialized");
  utility::registersharedfunc(#"thermite", #"thermite_used", &thermite_used);
  thermite_init();
}

function thermite_init() {
  weapons::registerusedcallback("thermite", &thermite_used);
  equipment_mp::registercallback("equip_thermite", "onPlayerDamaged", &thermite_onplayerdamaged);
  underbarrel::function_ad8d55243cf37b5b("specialty_ub_db", &thermite_used);
  level thread function_12b997f0a87c98d();
}

function function_12b997f0a87c98d() {
  level endon(#"game_ended");
  utility::flag_wait("loadEquipmentBundles_finished");
  bundle = equipment_mp::function_c90a9aa89b223dd7("equip_thermite");
  level.equipment_thermite = spawnStruct();
  level.equipment_thermite.bundle = bundle;
  level.equipment_thermite.equipref = "equip_thermite";
  level.equipment_thermite.weaponname = bundle.useweapon ?? "thermite_mp";
  damageweaponname = scripted_weapons::function_caecacdee1ff27f4(#"thermite_av").basenamehash;
  equipment_mp::function_e08050aec5516278("equip_thermite", damageweaponname);
}

function thermite_used(grenade, isgl, objweapon) {
  if(isDefined(isgl)) {
    grenade thread shellshock::grenade_earthquake();
    glgrenade = grenade;
    grenade = weapon::_launchgrenade(grenade.bundle.useweapon, glgrenade.origin, (0, 0, 0));
    weapons::grenadeinitialize(grenade, makeweapon(grenade.bundle.useweapon));
    grenade.glgrenade = glgrenade;
    grenade.angles = glgrenade.angles;
    grenade.glgrenadeparent = objweapon;
    grenade linkTo(glgrenade);
    grenade.exploding = 1;
    grenade setscriptablepartstate("visibility", "hide", 0);
  }

  grenade thread thermite_watchdisowned();
  grenade thread thermite_watchstuck(isgl);
}

function function_537d1d3207fa18bc() {
  self endon(#"entitydeleted");
  flags::gameflagwait("prematch_done");
  thermite_destroy(1);
}

function thermite_watchwater(grenade) {
  grenade endon(#"missile_stuck");
  thrownunderwater = 0;

  if(player_utility::isswimmingunderwater()) {
    thrownunderwater = 1;
  }

  grenade waittill(#"missile_water_impact");

  if(!thrownunderwater) {
    grenade notify(#"missile_stuck");
  }
}

function thermite_watchstuck(isgl) {
  self endon(#"death");
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");
  self.owner endon(#"joined_spectators");
  stuckto = undefined;

  if(isgl) {
    glstuck = thermite_watchglstuck();

    if(!glstuck) {
      thread thermite_delete();
      return;
    }

    if(isDefined(self.glgrenade)) {
      self.glgrenade delete();
    }
  } else {
    self.owner thread thermite_watchwater(self);
    self waittill(#"missile_stuck", stuckto);
  }

  if(!isgl) {
    if(isDefined(stuckto)) {
      if(isPlayer(stuckto) || isagent(stuckto)) {
        self.owner weapons::grenadestuckto(self, stuckto);
      } else {
        thread equipment_mp::function_2c8f51009c3dd68f(stuckto, &thermite_destroy, 0);
      }

      callbackparams = {
        #stuckto: stuckto, #equipmentref: "equip_thermite", #attacker: self.owner
      };
      callback::callback(#"equipment_stuck", callbackparams);
    }
  }

  weaponobj = self.weapon_object;

  if(isDefined(self.glgrenadeparent)) {
    self.owner weapon_utility::function_502496613f00eb2a(weaponobj, self.glgrenadeparent);
  }

  thread thermite_watchstucktoterrain();

  if(isDefined(self.weapon_object.attachmentblueprints["jup_equip_thermite_rec"]) && self.weapon_object.attachmentblueprints["jup_equip_thermite_rec"].attachmentdata == "jup_equip_rec_thermite_v2083") {
    self setscriptablepartstate("effects", "impact_v1", 0);
  } else {
    self setscriptablepartstate("effects", "impact", 0);
  }

  thermite_doradiusdamage(weaponobj);

  if(!level.dangerzoneskipequipment && isDefined(self.owner.team)) {
    self.dangerzoneid = spawnlogic::addspawninfluencer(#"equipment_thermite", self.origin, self.owner.team, self.owner);
  }

  wait self.bundle.thermite_tickinterval;
  var_1c62cef96fbdafca = scripted_weapons::function_caecacdee1ff27f4(#"thermite_ap");
  var_1c62c8f96fbda298 = scripted_weapons::function_caecacdee1ff27f4(#"thermite_av");

  if(isDefined(self.glgrenadeparent)) {
    self.owner weapon_utility::function_502496613f00eb2a(var_1c62c8f96fbda298, self.glgrenadeparent);
    self.owner weapon_utility::function_502496613f00eb2a(var_1c62cef96fbdafca, self.glgrenadeparent);
  }

  ticks = 1;

  while(ticks <= self.bundle.thermite_tickcount) {
    curtick = ticks + 1;

    if(curtick % 2 > 0) {
      thermite_doradiusdamage(var_1c62c8f96fbda298);
    } else {
      thermite_doradiusdamage(var_1c62cef96fbdafca);
    }

    ticks = curtick;
    wait self.bundle.thermite_tickinterval;
  }

  thread thermite_destroy();
}

function thermite_watchglstuck() {
  self.glgrenade endon(#"death");
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");
  self.owner endon(#"joined_spectators");
  self.glgrenade waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, velocity, position, normal);

  if(isDefined(stuckto)) {
    if(isPlayer(stuckto) || isagent(stuckto)) {
      if(stuckto player::isreallyalive()) {
        if(isPlayer(stuckto)) {
          self.owner weapons::grenadestuckto(self, stuckto);
        }

        if(isDefined(stuckpart)) {
          self linkTo(stuckto);
        } else {
          self linkTo(stuckto, "j_spine4", (0, 0, 0));
        }
      }
    } else if(isDefined(stuckpart)) {
      self linkTo(stuckto, stuckpart);
    } else {
      self linkTo(stuckto);
    }
  }

  return true;
}

function thermite_watchstucktoterrain() {
  self endon(#"death");
  stuckto = self getlinkedparent();

  while(isDefined(stuckto)) {
    self waittill(#"missile_stuck", stuckto);
  }

  if(isDefined(level.var_3d90777bfb7fc504)) {
    self.badplace = function_30c25bea1909556f(self.origin, (self.bundle.var_ffc4631ebc69340c, self.bundle.var_ffc4631ebc69340c, self.bundle.var_ffc4631ebc69340c), (0, 0, 0), level.var_3d90777bfb7fc504);
    return;
  }

  self.badplace = createnavbadplacebybounds(self.origin, (self.bundle.var_ffc4631ebc69340c, self.bundle.var_ffc4631ebc69340c, self.bundle.var_ffc4631ebc69340c), (0, 0, 0));
}

function thermite_doradiusdamage(weaponobj) {
  radius = self.bundle.var_ef4ffe68016798bb;
  innerdamage = self.bundle.var_8bb0a75423d5f1dd;
  outerdamage = self.bundle.var_afb09c2983880dd6;
  meansofdeath = "MOD_FIRE";

  if(weaponobj.basename == self.bundle.useweapon) {
    radius = self.bundle.var_ffc4631ebc69340c;
    innerdamage = self.bundle.var_7b577d06db7cd2b4;
    outerdamage = self.bundle.var_565ef47cbce7d057;
  }

  stuckto = self.stuckenemyentity;

  if(isDefined(stuckto)) {
    if(isPlayer(stuckto) && player::isreallyalive(stuckto)) {
      stuckto dodamage(innerdamage, self.origin, self.owner, self, meansofdeath, weaponobj, "torso_upper");
      stuckto damage_utility::adddamagemodifier("thermiteStuck", 0, 0, &thermite_damagemodifierignorefunc);
    } else {
      stuckto = undefined;
    }
  }

  self radiusdamage(self.origin, radius, innerdamage, outerdamage, self.owner, meansofdeath, weaponobj);

  if(isDefined(stuckto)) {
    stuckto damage_utility::removedamagemodifier("thermiteStuck", 0);
  }
}

function thermite_damagemodifierignorefunc(inflictor, attacker, victim, damage, meansofdeath, objweapon, hitloc) {
  if(!isDefined(inflictor)) {
    return true;
  }

  if(inflictor.weapon_name != level.equipment_thermite.weaponname) {
    return true;
  }

  if(inflictor.stuckenemyentity != victim) {
    return true;
  }

  return false;
}

function thermite_watchdisowned() {
  self endon(#"death");
  self.owner utility::waittill_any("joined_team", "joined_spectators", "disconnect");
  thread thermite_destroy();
}

function thermite_destroy(isimmediate) {
  time = 5;

  if(isimmediate) {
    time = undefined;
  }

  self setscriptablepartstate("effects", "burnEnd", 0);
  thread thermite_delete(time);
}

function thermite_delete(deletiondelay) {
  self notify(#"death");
  self.exploding = 1;

  if(isDefined(self.dangerzoneid)) {
    spawnlogic::removespawninfluencer(self.dangerzoneid);
    self.dangerzoneid = undefined;
  }

  if(isDefined(self.badplace)) {
    destroynavobstacle(self.badplace);
    self.badplace = undefined;
  }

  self forcehidegrenadehudwarning(1);

  if(isDefined(deletiondelay)) {
    wait deletiondelay;
  }

  if(isDefined(self)) {
    self delete();
  }
}

function thermite_onplayerdamaged(data) {
  if(data.meansofdeath == "MOD_IMPACT") {
    return true;
  }

  data.victim.lastburntime = gettime();
  data.victim thread damage_effects::enableburnfxfortime(0.6);
  data.victim player::codcastersetplayerstatuseffect("fire", 0.6);
  return true;
}