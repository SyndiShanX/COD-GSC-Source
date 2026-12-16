/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\killstreaks\ims.gsc
***************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\equipment\haywire.gsc;
#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\functionals_utility.gsc;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_mines;
#using scripts\common\weapon;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\emp_debuff;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\weapon_utility;

#namespace ims;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("ims"), &init);
}

function private init() {
  if(utility::issharedfuncdefined(#"killstreak", #"registerkillstreak")) {
    [[utility::getsharedfunc(#"killstreak", #"registerkillstreak")]]("ims", &function_5428c2f0ee345f01);
  }

  utility::registersharedfunc(#"ims", #"tryusekillstreak", &function_5428c2f0ee345f01);
  utility::registersharedfunc(#"ims", #"ims_onhacked", &ims_onhacked);
  bundle = level.streakglobals.streakbundles["ims"];

  if(isDefined(bundle) && isDefined(bundle.var_cabe3683de629f75)) {
    namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("ims", bundle.deployweapon, #"donotregister");
    namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("ims", bundle.spawnweapon, #"donotregister");
    namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("ims", bundle.var_cabe3683de629f75, #"donotregister");
    namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("ims", bundle.var_c3ab71132da0bbac, #"large");
  }
}

function function_5428c2f0ee345f01(streakinfo = killstreak_utility::createstreakinfo("ims", self)) {
  bundle = level.streakglobals.streakbundles["ims"];

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  var_c9b7f732ee5b50d5 = ims_deploy(streakinfo, bundle);

  if(!isDefined(var_c9b7f732ee5b50d5)) {
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  var_c9b7f732ee5b50d5 weapon::registermine();
  var_c9b7f732ee5b50d5 function_d4a2fbc629e96c5(streakinfo);
  var_c9b7f732ee5b50d5 thread killstreak_utility::killstreak_watchpickup(streakinfo, &ims_onpickup);
  var_c9b7f732ee5b50d5 thread ims_watchtrigger(streakinfo);
  var_c9b7f732ee5b50d5 haywire::function_7f69a1eb3d590f76(&function_36d902c1a28bddf2);
  var_c9b7f732ee5b50d5 haywire::function_d7496c23fe4085d4(&function_16fe04641947376b);
  var_c9b7f732ee5b50d5 emp_debuff::set_apply_emp_callback(&ims_empapplied);

  if(level.killstreak_emp_initialized) {
    var_c9b7f732ee5b50d5.ksempapplycallback = &ims_empapplied;
  }

  var_c9b7f732ee5b50d5 emp_debuff::set_clear_emp_callback(&ims_empcleared);

  if(level.killstreak_emp_initialized) {
    var_c9b7f732ee5b50d5.ksempclearcallback = &ims_empcleared;
  }

  self notify(#"munitions_used", "ims");
  return true;
}

function ims_deploy(streakinfo, bundle) {
  self endon(#"death");
  self endon(#"disconnect");
  deployweapon = makeweapon(bundle.deployweapon);
  deployresult = killstreakdeploy::streakdeploy_doweaponswitchdeploy(streakinfo, deployweapon, 1, undefined, undefined, &killstreak_utility::function_3b33dde6cf9d04b7);

  if(!deployresult) {
    return;
  }

  function_1735b5b0da582f57(1);
  placedgrenade = ims_place(streakinfo, bundle);
  function_1735b5b0da582f57(0);
  return placedgrenade;
}

function function_1735b5b0da582f57(disableactions) {
  if(player::isreallyalive()) {
    if(disableactions) {
      val::set_array("lrad_placement", ["sprint", "weapon_switch", "offhand_weapons", "melee", "execution_attack", "ladder_placement"], 0);
      return;
    }

    val::reset_all("lrad_placement");
  }
}

function ims_place(streakinfo, bundle) {
  marker = killstreak_utility::function_8ac1515799ff58a5(streakinfo, bundle.deployweapon, 0, 1, 0.25, 0.8, &function_39ece940bc4966a2);
  placedgrenade = undefined;

  if(isDefined(marker)) {
    placedgrenade = function_d7458a6bc568b681(marker, bundle);

    if(utility::issharedfuncdefined(#"sound", #"playkillstreakdeploydialog")) {
      placedgrenade.owner[[utility::getsharedfunc(#"sound", #"playkillstreakdeploydialog")]](streakinfo.streakname);
    }
  }

  return placedgrenade;
}

function function_39ece940bc4966a2(markerinfo) {
  bundle = level.streakglobals.streakbundles["ims"];
  verticaloffset = getdvarfloat(@ "hash_f4da9af39e4b013e", 30);
  markerpos = markerinfo.location + (0, 0, verticaloffset);
  maxheight = getdvarfloat(@ "hash_c4ea2188934a7074", bundle.var_fbbe99ffc8710338) - verticaloffset;
  minheight = getdvarfloat(@ "hash_4f29060321502b96", bundle.var_54cf47868645c2b6) - verticaloffset;
  radius = getdvarfloat(@ "hash_26d52d1f90cea54c", 15);
  ishit = 0;

  for(i = 0; i < 3; i++) {
    lerpval = (2 - i) / 2;
    height = math::lerp(minheight, maxheight, lerpval);
    ishit = physics_spherecast(markerpos, markerpos + (0, 0, height), radius, function_e58c56b734c5bda8(), [self], "physicsquery_any");

    if(!ishit) {
      markerinfo.var_fd2426853dcfdfca = markerpos[2] + height - getdvarfloat(@ "hash_46238b5b95d2b806", 10);
      break;
    }
  }

  if(ishit && utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
    self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/cannot_be_placed_vertical");
  }

  return ishit;
}

function function_d7458a6bc568b681(marker, bundle, placedgrenade) {
  if(!isDefined(placedgrenade)) {
    placedgrenade = self launchgrenade(bundle.spawnweapon, marker.location + (0, 0, 5), (0, 0, 0));
  } else {
    placedgrenade.origin = marker.location + (0, 0, 5);
  }

  placedgrenade.angles = self.angles;
  placedgrenade.team = self.team;
  placedgrenade.owner = self;
  placedgrenade.bundle = bundle;
  placedgrenade.var_fd2426853dcfdfca = marker.var_fd2426853dcfdfca;
  placedgrenade setentityhudoutlinedata(3, placedgrenade.team);
  placedgrenade setscriptablepartstate("main", "active");

  if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
    placedgrenade[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]]("ims", "Killstreak_Ground", self, 0, 1, 20, "picked_up");
  }

  placedgrenade killstreak_utility::function_7aef34478569525d(self, "tag_fx", &"killstreaks_hints/ims_use");

  if(utility::issharedfuncdefined(#"game", #"createobjective")) {
    placedgrenade.minimapid = placedgrenade[[utility::getsharedfunc(#"game", #"createobjective")]]("hud_icon_minimap_killstreak_sentry", placedgrenade.team, 1, 1, 1);
  }

  placedgrenade killstreak_utility::function_e6fc48237c0a5166(#"hash_eafb9a6b88def4ca", placedgrenade.origin, placedgrenade.team, placedgrenade.owner);
  placedgrenade.var_630d803dd7b94a73 = 1;
  return placedgrenade;
}

function ims_onpickup(var_c9b7f732ee5b50d5, streakinfo) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_c9b7f732ee5b50d5 functionals_utility::clearminimapid();
  var_c9b7f732ee5b50d5 setscriptablepartstate("main", "picked_up");
  var_c9b7f732ee5b50d5.var_630d803dd7b94a73 = 0;
  var_c9b7f732ee5b50d5 notify(#"picked_up");
  var_c9b7f732ee5b50d5 killstreak_utility::function_43ef8750f44fafce();
  weapon_utility::saveweaponstates();
  inventory_utility::_giveweapon(var_c9b7f732ee5b50d5.bundle.deployweapon);
  inventory_utility::_switchtoweapon(var_c9b7f732ee5b50d5.bundle.deployweapon);
  function_1735b5b0da582f57(1);
  marker = killstreak_utility::function_8ac1515799ff58a5(streakinfo, var_c9b7f732ee5b50d5.bundle.deployweapon, 1, 1, 0.25, 0.8, &function_39ece940bc4966a2);
  function_1735b5b0da582f57(0);

  if(!isDefined(marker)) {
    return 0;
  }

  function_d7458a6bc568b681(marker, var_c9b7f732ee5b50d5.bundle, var_c9b7f732ee5b50d5);
}

function function_d4a2fbc629e96c5(streakinfo) {
  if(utility::issharedfuncdefined(#"damage", #"onkillstreakkilled")) {
    functionals_utility::function_581632a552d7d7d6("ims", "destroyed_ims", "destroyed_ims", "callout_destroyed_ims");
  }

  if(utility::issharedfuncdefined(#"damage", #"monitordamage")) {
    maxhealth = getdvarfloat(@ "hash_b222a9d8ac2c3cca", self.bundle.maxhealth);
    self thread[[utility::getsharedfunc(#"damage", #"monitordamage")]](maxhealth, "hitequip", &functionals_utility::function_ad25ac41d09f37d6, &function_a223378ab0cfde71, 0);
  }

  functionals_utility::function_f9c3bc385df6f245(streakinfo, &function_66ca0252390f03e3, &ims_destroy);
}

function function_a223378ab0cfde71(data) {
  if(isDefined(data.objweapon) && data.objweapon.basename == self.bundle.var_c3ab71132da0bbac) {
    return 0;
  }

  modifieddamage = functionals_utility::function_898d3f72878ce082(data);
  newhealth = self.health - modifieddamage;
  percentage = newhealth / self.maxhealth;

  if(percentage <= 0.5 && self getscriptablepartstate("damaged") == "not_damaged") {
    self setscriptablepartstate("damaged", "damaged");
  }

  return modifieddamage;
}

function function_66ca0252390f03e3(callbackparams) {
  meansofdeath = callbackparams.meansofdeath;

  if(isDefined(self.useownerobj)) {
    self.useownerobj setusableenabled(0);
  }

  if(self.chargesleft == 0) {
    self setscriptablepartstate("explode", "regular");
  } else {
    self setscriptablepartstate("explode", "violent");
  }

  wait 0.2;
}

function ims_destroy(delaytime) {
  if(isDefined(delaytime)) {
    wait delaytime;
  }

  weapon::deregistermine();

  if(isDefined(self.useownerobj)) {
    self.useownerobj delete();
  }

  if(isDefined(self)) {
    self delete();
  }
}

function private function_e58c56b734c5bda8(var_4ee95128482b19fd) {
  resultarray = ["physicscontents_missileclip", "physicscontents_clipshot", "physicscontents_glass"];

  if(var_4ee95128482b19fd) {
    resultarray[resultarray.size] = "physicscontents_characterproxy";
  }

  return physics_createcontents(resultarray);
}

function ims_watchtrigger(streakinfo) {
  self endon(#"death");
  level endon(#"game_ended");
  var_b1b9d5f130378e22 = ["j_disc_01", "j_disc_02", "j_disc_03", "j_disc_04"];
  self.chargesleft = 4;
  self.var_215d108ff35d2792 = [];
  var_2943efbe5ce33a02 = 0;

  var_2943efbe5ce33a02 = getdvarint(@ "hash_9fbc814198194d10", 0) == 1;

  var_23a82edf24269a34 = isDefined(level.gametypebundle) && level.gametypebundle.var_23a82edf24269a34;

  while(self.chargesleft > 0 || var_2943efbe5ce33a02) {
    self waittill(#"trigger_grenade", entarr);

    if(!self.var_630d803dd7b94a73) {
      continue;
    }

    assert(isDefined(entarr));

    foreach(ent in entarr) {
      entitynumber = ent getentitynumber();

      if(ent.classname == "script_vehicle") {
        if(ent function_3326343345cb8f28(self)) {
          continue;
        }
      }

      if((isagent(ent) || isPlayer(ent)) && !arraycontains(self.var_215d108ff35d2792, entitynumber)) {
        if(ent function_2c88e83c4f114c95()) {
          continue;
        }

        if(var_23a82edf24269a34 && ent.spawnprotection) {
          continue;
        }

        chargeindex = (4 - self.chargesleft) % 4;
        up = (0, 0, 1);
        chargestartpos = self gettagorigin(var_b1b9d5f130378e22[chargeindex]) + up * 10;
        targetpos = ent.origin + (0, 0, getdvarfloat(@ "hash_e08464464d929411", self.bundle.var_72e9f2058be2a9bd));
        var_20be66b1f2399abd = (chargestartpos[0], chargestartpos[1], self.var_fd2426853dcfdfca);
        castresults = physics_raycast(var_20be66b1f2399abd, targetpos, function_e58c56b734c5bda8(), [], 0, "physicsquery_closest", 1);

        if(isDefined(castresults) && castresults.size > 0) {
          continue;
        }

        self.var_215d108ff35d2792[self.var_215d108ff35d2792.size] = entitynumber;
        self.chargesleft--;
        thread function_8ba97e6d23a765dd(streakinfo, ent, 1, chargeindex, chargestartpos, var_20be66b1f2399abd);

        if(self.chargesleft == 0 && !var_2943efbe5ce33a02) {
          function_104ce6a2849f8c56();
        }

        break;
      }
    }
  }
}

function function_104ce6a2849f8c56() {
  self.selfdestructing = 1;

  if(isDefined(self.useownerobj)) {
    self.useownerobj setusableenabled(0);
  }

  wait 3;
  callback::callback(#"on_functional_death");
}

function function_3326343345cb8f28(grenade) {
  if(vehicle_mines::function_56d954c642e8acea(grenade)) {
    return true;
  }

  if(!vehicle_mines::function_60d53a1a3bd504cd(self, grenade)) {
    return true;
  }

  return false;
}

function function_2c88e83c4f114c95() {
  if(!isPlayer(self) && !isagent(self)) {
    return true;
  }

  if(isDefined(self.vehicle)) {
    return true;
  }

  if(!player::isreallyalive(self)) {
    return true;
  }

  if(isDefined(self.perks["specialty_blindeye"])) {
    return true;
  }

  return false;
}

function function_8ba97e6d23a765dd(streakinfo, target, targetisplayer, chargeindex, chargestartpos, var_20be66b1f2399abd) {
  level endon(#"game_ended");
  bundle = self.bundle;
  owner = self.owner;
  targetstruct = target function_2f41dcdf33f10e4a(bundle);

  if(isDefined(target) && targetisplayer && isDefined(target.perks["specialty_delaymine"])) {
    wait level.delayminetime;
  }

  self setscriptablepartstate("charge_" + chargeindex, "used");
  assert(isDefined(bundle.var_cabe3683de629f75));
  var_c3b7c48f614f6ed8 = getdvarfloat(@ "hash_d2d758f71d991a51", bundle.var_c281b19b3429316b);
  gravity = (0, 0, getdvarfloat(@ "hash_a55083bd04392924", bundle.var_a80387d534252fab));
  charge = owner launchgrenade(bundle.var_cabe3683de629f75, chargestartpos, (0, 0, 0), var_c3b7c48f614f6ed8);
  charge.streakinfo = streakinfo;
  charge thread function_7172fa0fa7616441(owner, chargestartpos, var_20be66b1f2399abd, var_c3b7c48f614f6ed8, gravity);
  charge waittill(#"explode", explodepos);
  timetotarget = getdvarfloat(@ "hash_db9763666846c7b2", bundle.var_84724c65d88fc6f8);
  gravity = (0, 0, getdvarfloat(@ "bg_gravity") * -1);
  velocity = trajectorycalculateinitialvelocity(explodepos, targetstruct function_a88e45ccb3579780(), gravity, timetotarget);
  explosive = owner launchgrenade(bundle.var_c3ab71132da0bbac, explodepos, velocity, timetotarget);
  explosive thread function_1b599c61d5e6b9df(bundle, owner, targetstruct);
  explosive thread function_c5106a34f662ba66(self, targetstruct, chargeindex);
}

function function_7172fa0fa7616441(owner, startpos, endpos, timetotarget, gravity) {
  level endon(#"game_ended");
  self endon(#"explode");
  velocity = trajectorycalculateinitialvelocity(startpos, endpos, gravity, timetotarget);
  newposition = startpos;
  previoustime = gettime();
  collisioncontents = function_e58c56b734c5bda8(1);

  while(true) {
    owner waittill(#"hash_84b9f107587ac518", throwngrenade);

    if(throwngrenade == self) {
      break;
    }
  }

  while(true) {
    deltatime = (gettime() - previoustime) / 1000;
    previoustime = gettime();
    velocity += gravity * deltatime;
    newposition += velocity * deltatime;
    self.origin = newposition;
    var_c47600544f4dac3c = getdvarfloat(@ "hash_bbe98d05a761d42", 20);
    raycastend = newposition + var_c47600544f4dac3c * (0, 0, 1);
    ishit = physics_raycast(newposition, raycastend, collisioncontents, [], 0, "physicsquery_any");

    if(ishit) {
      self detonate();
      break;
    }

    waitframe();
  }
}

function function_2f41dcdf33f10e4a(bundle) {
  targetstruct = spawnStruct();
  targetstruct.entity = self;
  targetstruct.originalpos = self.origin;
  targetstruct.entitynumber = self getentitynumber();
  targetstruct.targetverticaloffset = (0, 0, getdvarfloat(@ "hash_e08464464d929411", bundle.var_72e9f2058be2a9bd));
  targetstruct childthread function_bb6131cedbf408aa();
  return targetstruct;
}

function function_bb6131cedbf408aa() {
  self endon(#"hash_da7123d4dedff2b3");

  if(self.entity.classname == "script_vehicle") {
    self.entity waittill(#"death");
  } else {
    self.entity waittill(#"death_or_disconnect");
  }

  self.entity = undefined;
}

function function_a88e45ccb3579780() {
  if(isDefined(self.entity)) {
    targetorigin = self.entity.origin;
  } else {
    targetorigin = self.originalpos;
  }

  return targetorigin + self.targetverticaloffset;
}

function function_1b599c61d5e6b9df(bundle, owner, targetstruct) {
  level endon(#"game_ended");
  self endon(#"explode");

  while(true) {
    owner waittill(#"hash_84b9f107587ac518", throwngrenade);

    if(throwngrenade == self) {
      break;
    }
  }

  maxdistancesquared = squared(getdvarfloat(@ "hash_ce278dab5476cc61", bundle.var_8d74c32bb73ae5e0));

  while(true) {
    targetposition = targetstruct function_a88e45ccb3579780();
    distancesquared = distancesquared(self.origin, targetposition);

    if(distancesquared <= maxdistancesquared) {
      break;
    }

    waitframe();
  }

  self detonate(owner);
}

function function_c5106a34f662ba66(var_c9b7f732ee5b50d5, targetstruct, chargeindex) {
  level endon(#"game_ended");
  self waittill(#"explode", org);

  if(isDefined(var_c9b7f732ee5b50d5)) {
    var_c9b7f732ee5b50d5.var_215d108ff35d2792 = arrayremove(var_c9b7f732ee5b50d5.var_215d108ff35d2792, targetstruct.entitynumber);
    targetstruct notify(#"hash_da7123d4dedff2b3");

    if(getdvarint(@ "hash_9fbc814198194d10", 0) == 1) {
      var_c9b7f732ee5b50d5 setscriptablepartstate("<dev string:x24>" + chargeindex, "<dev string:x2c>");
    }
  }
}

function function_656446aca7660a78(isactive, var_d6fa7af779ba27cd) {
  if(self.var_630d803dd7b94a73 == isactive) {
    return;
  }

  self.var_630d803dd7b94a73 = isactive;

  if(isactive) {
    scriptablestate = "active";
  } else {
    scriptablestate = "inactive";

    if(isDefined(var_d6fa7af779ba27cd) && utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      var_d6fa7af779ba27cd thread[[utility::getsharedfunc(#"player", #"doscoreevent")]]("disabled_ims");
    }
  }

  self setscriptablepartstate("main", scriptablestate, 1);
}

function function_36d902c1a28bddf2(data) {
  function_656446aca7660a78(0, data.attacker);
}

function function_16fe04641947376b(data) {
  function_656446aca7660a78(1);
}

function ims_empapplied(data) {
  function_656446aca7660a78(0, data.attacker);
}

function ims_empcleared(data) {
  function_656446aca7660a78(1);
}

function ims_onhacked(newowner, oldowner) {
  killstreak_utility::function_7aef34478569525d(newowner, "tag_fx", &"killstreaks_hints/ims_use");
  functionals_utility::clearminimapid();

  if(utility::issharedfuncdefined(#"game", #"createobjective")) {
    self.minimapid = self[[utility::getsharedfunc(#"game", #"createobjective")]]("hud_icon_minimap_killstreak_sentry", newowner.team, 1, 1, 1);
  }
}