/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\remotetank.gsc
*************************************************/

#using script_13865ca76df87ea;
#using scripts\mp\chaff_debuff.gsc;
#using scripts\mp\equipment\haywire.gsc;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_omnvar_utility;
#using scripts\mp\emp_debuff;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player;

#namespace remotetank;

function function_8071e6a7afd3150(tanktype) {
  bundle = killstreak_utility::function_f943c0602acdc2af(tanktype);
  utility::flag_wait("vehicle_init_done");

  if(bundle.deployedvehiclebundle && vehicle::has_data(bundle.deployedvehiclebundle)) {
    killstreaks::registerkillstreakdamagedealingweapon(bundle.killstreakref, vehicle_damage::get_weapon_string(bundle.deployedvehiclebundle), #"low");
  } else if(bundle.deployedvehicle && vehicle::has_data(getxhashasset(bundle.deployedvehicle))) {
    killstreaks::registerkillstreakdamagedealingweapon(bundle.killstreakref, vehicle_damage::get_weapon_string(getxhashasset(bundle.deployedvehicle)), #"low");
  }

  if(bundle.var_c56b0231474b9c98) {
    utility::registersharedfunc(bundle.killstreakref, #"interactswithoobtrigger", &function_fb6e7f2054bb919b);
  }
}

function private function_ec1cc0b8aad2a111(bundle, blueprintindex) {
  genericblueprintname = undefined;

  if(bundle.genericblueprintlist.blueprints.size > 0 && blueprintindex > 0) {
    genericblueprintname = bundle.genericblueprintlist.blueprints[blueprintindex - 1].genericblueprint;
  } else if(isDefined(bundle.genericblueprintlist.blueprint_default)) {
    genericblueprintname = bundle.genericblueprintlist.blueprint_default;
  }

  compositemodel = bundle.var_b10905350747afcc;

  if(isDefined(genericblueprintname)) {
    compositemodel = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(genericblueprintname, #"xmodel", #"xcompositemodel");
  }

  bundle.modelbase = compositemodel;
  return bundle;
}

function function_4176973a847e0899(tanktype, omnvarstate, omnvarvalue) {
  killstreak_utility::registervisibilityomnvarforkillstreak(tanktype, omnvarstate, omnvarvalue);
}

function private function_fb6e7f2054bb919b(trigger, vehicle) {
  return ispointinvolume(vehicle.origin, trigger) && vehicle.isactive;
}

function function_ebd6ea0b4450e82e(owner, streakinfo, spawnloc, spawnangles, var_a213b0eb2076a1e7, var_65354c0b7473812, deathfunc, var_10215d5906f4fc28) {
  tank = killstreak_utility::function_802f695dcbbeb824(owner, streakinfo, spawnloc, spawnangles, var_a213b0eb2076a1e7, var_65354c0b7473812, deathfunc, &function_461c68e33a603e3e);
  function_8ec792dde497ecf5(tank);
  function_8ec792dde497ecf5(tank, 1);
  function_e0afb378d63fad75(tank);
  function_6c4e24382ee4f650(tank);

  if(!var_10215d5906f4fc28) {
    tank thread function_39b4679376930f19();
    tank thread function_689b30c0edbcdbf();
    tank vehicle_turnengineon();
  }

  lightstate = "daytime";

  if(level.mapname == "mp_jup_grandprix_pm_2" || utility::isnightmap()) {
    lightstate = "nighttime";
  }

  tank setscriptablepartstate("lights", lightstate, 0);
  tank killstreak::addtoactivekillstreaklist(streakinfo.streakname, "Killstreak_Ground", tank.owner, 0, 1, 60);
  level notify(#"hash_8d70ef356062d0de", tank);

  if(!isDefined(level.var_4f0fd2ebe1215d76)) {
    level.var_4f0fd2ebe1215d76 = [];
  }

  level.var_4f0fd2ebe1215d76[level.var_4f0fd2ebe1215d76.size] = tank;
  return tank;
}

function function_461c68e33a603e3e(tank) {
  level.var_4f0fd2ebe1215d76 = arrayremove(level.var_4f0fd2ebe1215d76, tank);
}

function private function_39b4679376930f19() {
  self endon(#"death");
  dustactive = 0;

  while(true) {
    currentvehiclespeed = self vehicle_getspeed();
    var_5d88c6a0cf76b5c9 = currentvehiclespeed * 1.60934;

    if(currentvehiclespeed > 1 && !dustactive) {
      dustactive = 1;

      if(self getscriptablehaspart("dust")) {
        self setscriptablepartstate("dust", "on");
      }
    } else if(currentvehiclespeed <= 1 && dustactive) {
      dustactive = 0;

      if(self getscriptablehaspart("dust")) {
        self setscriptablepartstate("dust", "off");
      }
    }

    self.owner setclientomnvar("ui_pac_sentry_speed", int(var_5d88c6a0cf76b5c9));
    waitframe();
  }
}

function private function_689b30c0edbcdbf() {
  self endon(#"death");
  level endon(#"game_ended");
  thread function_32c47beeda5a15dd();

  while(true) {
    if(function_5cdfe27f3e8ee406(self)) {
      waitframe();
      continue;
    }

    driver = self.owner;

    if(isDefined(driver)) {
      movementinput = driver getnormalizedmovement();
      var_9c3923d8345f310b = abs(movementinput[0]);

      if(var_9c3923d8345f310b >= 0.15) {
        function_c8894ca7ef6b5642();
      } else {
        function_7defc80750ce3dc2();
      }
    } else {
      function_7defc80750ce3dc2();
    }

    waitframe();
  }
}

function function_c8894ca7ef6b5642() {
  self endon(#"death");
  self endon(#"hash_9bf59ddbf7a5e770");
  level endon(#"game_ended");

  if(self.engine_audio_active) {
    return;
  }

  self.engine_audio_active = 1;
  self playsoundonmovingent("veh_wheelson_engine_start");
  wait 0.5;
  self playLoopSound("veh_wheelson_engine_lp");
}

function function_7defc80750ce3dc2(fromdeath) {
  if(fromdeath) {
    self notify(#"hash_9bf59ddbf7a5e770");
    self.engine_audio_active = undefined;
    self stoploopsound("veh_wheelson_engine_lp");
    return;
  }

  if(self.engine_audio_active) {
    self notify(#"hash_9bf59ddbf7a5e770");
    self endon(#"hash_9bf59ddbf7a5e770");
    self.engine_audio_active = undefined;
    self playsoundonmovingent("veh_wheelson_engine_stop");
    wait 0.5;

    if(isDefined(self)) {
      self stoploopsound("veh_wheelson_engine_lp");
    }
  }
}

function private function_32c47beeda5a15dd() {
  self endon(#"death");
  level waittill(#"game_ended");
  thread function_7defc80750ce3dc2();
}

function function_51d427f6f87f1b46(tanktype, var_c63ebdc4f116b251) {
  if(isDefined(tanktype) && isDefined(var_c63ebdc4f116b251)) {
    vehicle_damage::set_vehicle_hit_damage_data(tanktype, var_c63ebdc4f116b251);
  }
}

function function_97ff0a36e51334d2(tanktype, weaponname, weaponhitsperattack, var_ffcfe5819a7a67f1) {
  if(isDefined(tanktype) && isDefined(weaponname) && isDefined(weaponhitsperattack) && isDefined(var_ffcfe5819a7a67f1)) {
    utility::callsharedfunc(#"vehicle_damage", #"vehicle_setuphitdamageoverrideforweapon", weaponname, weaponhitsperattack, var_ffcfe5819a7a67f1, tanktype);
  }
}

function function_8ec792dde497ecf5(tank, var_9b55f122c8a2773a, var_7e8e0e949db4b387, var_6b2142490d56edba) {
  if(var_9b55f122c8a2773a) {
    var_7e8e0e949db4b387 = var_7e8e0e949db4b387 ?? &function_9b203b2e4b9f4c8b;
    var_6b2142490d56edba = var_6b2142490d56edba ?? &function_8182f7315aececaa;

    if(level.killstreak_emp_initialized) {
      tank.ksempapplycallback = var_7e8e0e949db4b387;
    }

    if(level.killstreak_emp_initialized) {
      tank.ksempclearcallback = var_6b2142490d56edba;
    }

    return;
  }

  var_7e8e0e949db4b387 = var_7e8e0e949db4b387 ?? &function_d86bb2c348e0b2dd;
  var_6b2142490d56edba = var_6b2142490d56edba ?? &function_912097591a105b04;
  tank emp_debuff::set_start_emp_callback(var_7e8e0e949db4b387);
  tank emp_debuff::set_clear_emp_callback(var_6b2142490d56edba);
}

function function_e0afb378d63fad75(tank, var_c7162a234b4bdf, var_231d00ef6afb7e42) {
  var_c7162a234b4bdf = var_c7162a234b4bdf ?? &function_c1ee2ba611df36b9;
  var_231d00ef6afb7e42 = var_231d00ef6afb7e42 ?? &function_1134868176b9db20;
  tank chaff_debuff::function_4118b0299dc40ea(var_c7162a234b4bdf);
  tank chaff_debuff::function_324dd42a2703bc25(var_231d00ef6afb7e42);
}

function function_6c4e24382ee4f650(tank, var_ce1639a4c97f4ecd, var_38f7e81e0feb0e09) {
  var_ce1639a4c97f4ecd = var_ce1639a4c97f4ecd ?? &function_b197cd576851910e;
  var_38f7e81e0feb0e09 = var_38f7e81e0feb0e09 ?? &function_af829e4321ea2fdf;
  tank haywire::function_7f69a1eb3d590f76(var_ce1639a4c97f4ecd);
  tank haywire::function_d7496c23fe4085d4(var_38f7e81e0feb0e09);
}

function function_d86bb2c348e0b2dd(data) {
  if(!isDefined(self.owner)) {
    return;
  }

  function_e36d934d3670a1f2(1);
  self vehicle_turnengineoff();
}

function function_9b203b2e4b9f4c8b(data) {
  function_d86bb2c348e0b2dd(data);
}

function function_912097591a105b04(isdeath) {
  if(!isDefined(self.owner)) {
    return;
  }

  self vehicle_turnengineon();

  if(!isdeath) {
    function_e36d934d3670a1f2(0);
  }

  self.owner thread emp_debuff::stop_emp_scramble(5);
}

function function_8182f7315aececaa(data) {
  function_912097591a105b04();
}

function function_c1ee2ba611df36b9(data) {
  if(!isDefined(self.owner)) {
    return;
  }

  function_e36d934d3670a1f2(1);
  self vehicle_turnengineoff();

  if(isPlayer(self.owner)) {
    self.owner thread chaff_debuff::function_f966e23bd8f1adb5(5);
  }
}

function function_1134868176b9db20(isdeath) {
  if(!isDefined(self.owner)) {
    return;
  }

  self vehicle_turnengineon();

  if(!isdeath) {
    function_e36d934d3670a1f2(0);
  }

  self.owner thread chaff_debuff::function_c1fa63136ba5a433(5);
}

function function_b197cd576851910e(data) {
  remotetank = data.victim;

  if(!isDefined(remotetank.owner) || remotetank.ishaywire) {
    return;
  }

  var_deb596d315f498c8 = self hascomponent("p2p");

  if(!var_deb596d315f498c8) {
    vehicle_omnvar::show_warning("shockStickAttached", remotetank.owner, remotetank vehicle::get_ref());
  }

  remotetank.ishaywire = 1;
}

function function_af829e4321ea2fdf(data) {
  remotetank = data.victim;

  if(!isDefined(remotetank.owner)) {
    return;
  }

  var_deb596d315f498c8 = self hascomponent("p2p");

  if(!var_deb596d315f498c8) {
    vehicle_omnvar::hide_warning("shockStickAttached", remotetank.owner, remotetank vehicle::get_ref());
  }

  remotetank.ishaywire = 0;
}

function function_e36d934d3670a1f2(isenabled) {
  var_deb596d315f498c8 = self hascomponent("p2p");

  if(!var_deb596d315f498c8) {
    self.owner player::_freezelookcontrols(isenabled);
    self.owner player::_freezecontrols(isenabled);
  }

  function_88c76d348551059f(isenabled, var_deb596d315f498c8);
}

function function_88c76d348551059f(isenabled, var_deb596d315f498c8) {
  if(!isenabled) {
    if(var_deb596d315f498c8) {
      self setconfigvalue("p2p", "pause", 1);
    } else {
      vehicle_omnvar::show_warning("movementDisabled", self.owner, vehicle::get_ref());
      self function_92e333ef50ff2c83(1);
      self.veh_throttle = 0;
    }

    return;
  }

  if(var_deb596d315f498c8) {
    self setconfigvalue("p2p", "resume", 1);
    return;
  }

  vehicle_omnvar::hide_warning("movementDisabled", self.owner, vehicle::get_ref());
  self function_92e333ef50ff2c83(0);
}

function function_7bd25a0153736d16(tanktype) {
  if(!isDefined(tanktype)) {
    return;
  }

  return killstreak_utility::function_f943c0602acdc2af(tanktype);
}

function function_bc0ca08e83bd890(tank) {
  bundle = killstreak_utility::function_f943c0602acdc2af(tank.tanktype);
  var_7e129d737561c8de = killstreak_utility::function_b5d94c2d60f51b9d(tank.tanktype);
  config = spawnStruct();
  config.weaponinfo = var_7e129d737561c8de[0].weaponname ?? "pac_sentry_turret_mp";
  config.burstmin = bundle.var_c76c192ff454508c;
  config.burstmax = bundle.var_c749272ff42e279e;
  config.pausemin = bundle.var_af3c7d85d7740450;
  config.pausemax = bundle.var_af197385d74da69a;
  config.lockstrength = bundle.var_af702617126e0f10;
  config.spinuptime = bundle.var_a48db9dae3008efe;
  config.overheattime = bundle.var_356b23049c8bb6ab;
  config.cooldowntime = bundle.var_92c4d72b2366efb2;
  return config;
}

function function_77f58ab9fe555946(tank) {
  if(!isDefined(tank)) {
    return;
  }

  tank.var_4681f4ad2956feaa = 1;
  tank function_7defc80750ce3dc2();
}

function function_af02905dc24acceb(tank) {
  if(!isDefined(tank)) {
    return;
  }

  tank.var_4681f4ad2956feaa = 0;
}

function function_5cdfe27f3e8ee406(tank) {
  return istrue(tank.var_4681f4ad2956feaa);
}

function function_ccfffc7e0faaaaec(tank) {
  tank.isactive = 1;
  tank vehicle_turnengineon();
}

function private function_73ffe70ddf3170be(var_f518fe9aba9af002) {
  var_822ee5de03b7b5e = undefined;
  var_392972dd4d85c2d8 = strtok(var_f518fe9aba9af002, "_");

  foreach(token in var_392972dd4d85c2d8) {
    if(token == "mp") {
      break;
    }

    if(isDefined(var_822ee5de03b7b5e)) {
      var_822ee5de03b7b5e = var_822ee5de03b7b5e + "_" + token;
      continue;
    }

    var_822ee5de03b7b5e = token;
  }

  return var_822ee5de03b7b5e;
}