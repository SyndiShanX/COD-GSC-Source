/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_20ab8c7411323c23.gsc
**********************************************/

#using script_54f248188f40e932;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_omnvar_utility;
#using scripts\mp\utility\weapon_utility;

#namespace namespace_5c5693ad2aa8afa3;

function private autoexec main() {
  vehicle::register_vehicle_init(%"hash_4becdb85107b4693", &function_f1b9ff7dbff7531);
  vehicle::register_vehicle_init(%"hash_6ecc4b72654c75a5", &function_8bbf7a8110556334);
  vehicle::register_vehicle_init(%"hash_6fa038e9a9e269bd", &function_66f2d652a5107690);
}

function private function_f1b9ff7dbff7531() {
  if(!vehicle::should_init(%"hash_4becdb85107b4693")) {
    return;
  }

  function_a910cb8b6fe327a9(%"hash_4becdb85107b4693");
  utility::registersharedfunc(%"hash_4becdb85107b4693", #"spawn", &function_ae497706c8a49842);
}

function private function_8bbf7a8110556334() {
  if(!vehicle::should_init(%"hash_6ecc4b72654c75a5")) {
    return;
  }

  function_a910cb8b6fe327a9(%"hash_6ecc4b72654c75a5");
  utility::registersharedfunc(%"hash_6ecc4b72654c75a5", #"spawn", &function_c4cdae5dd7fdb06d);
}

function private function_a910cb8b6fe327a9(var_f2247e4ad4a341e5) {
  callbacks[#"enterend"] = &function_88ac806511c5179d;
  vehicle::generic_init(var_f2247e4ad4a341e5, callbacks);
  leveldataforvehicle = vehicle_omnvar::get_data(var_f2247e4ad4a341e5, 1);
  leveldataforvehicle.ammoids["flares"] = 1;
}

function private function_ae497706c8a49842(spawndata, faildata) {
  if(self.classname == "script_vehicle") {
    vehicle = vehicle::function_66838ba16389a6cd(%"hash_4becdb85107b4693", spawndata, self);
  } else {
    vehicle = vehicle::default_spawn(%"hash_4becdb85107b4693", spawndata, faildata);
  }

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle.var_eb113c64ffd5b42b = % "hash_4becdb85107b4693";
  vehicle function_f69e0ef626ddf321();
  bundle = getscriptbundle(getxhashasset(%"hash_4becdb85107b4693"));
  vehicle.borntime = gettime();
  vehicle.var_bceeb379e0985296 = 1;
  vehicle thread function_83af8c95e95c5466();
  vehicle thread collision_damage_watcher(bundle);
  vehicle thread function_b051560c705fc65e(bundle);
  return vehicle;
}

function private function_c4cdae5dd7fdb06d(spawndata, faildata) {
  if(self.classname == "script_vehicle") {
    vehicle = vehicle::function_66838ba16389a6cd(%"hash_6ecc4b72654c75a5", spawndata, self);
  } else {
    vehicle = vehicle::default_spawn(%"hash_6ecc4b72654c75a5", spawndata, faildata);
  }

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle.var_eb113c64ffd5b42b = % "hash_6ecc4b72654c75a5";
  vehicle function_f69e0ef626ddf321();
  bundle = getscriptbundle(getxhashasset(%"hash_6ecc4b72654c75a5"));
  vehicle.borntime = gettime();
  vehicle thread collision_damage_watcher(bundle);
  vehicle thread function_b051560c705fc65e(bundle);
  return vehicle;
}

function private function_f69e0ef626ddf321() {
  self.flareslive = [];
  self.flareready = 1;
  self.flarecooldown = 10;
  thread function_caa36470087a7769();
}

function private function_88ac806511c5179d(vehicle, seatid, oldseatid, player, data) {
  if(data.success) {
    if(seatid == "driver") {
      vehicle thread function_36f12eef283e0260(player);
    }

    vehicle_omnvar::function_e0aa0be8e3297e0d(vehicle, oldseatid, seatid, player);
  }
}

function private function_caa36470087a7769() {
  self endon(#"death");

  while(true) {
    driver = vehicle_occupancy::get_driver(self);

    if(self.flareready) {
      if(isDefined(driver)) {
        if(driver getclientomnvar("ui_veh_flares_charge_perc") < 1.05) {
          driver setclientomnvar("ui_veh_flares_charge_perc", 1.05);
          vehicle_omnvar::set_ammo(self.var_eb113c64ffd5b42b, "flares", 1, driver);
        }
      }
    } else {
      var_710639f51fd10596 = 0;

      while(var_710639f51fd10596 < self.flarecooldown) {
        wait 0.05;
        var_710639f51fd10596 += 0.05;
        var_31006d7f42fd5ac = var_710639f51fd10596 / self.flarecooldown;
        driver = vehicle_occupancy::get_driver(self);

        if(isDefined(driver)) {
          driver setclientomnvar("ui_veh_flares_charge_perc", var_31006d7f42fd5ac);
        }
      }

      self.flareready = 1;
    }

    waitframe();
  }
}

function private function_36f12eef283e0260(player) {
  self endon(#"death");
  player endon(#"death_or_disconnect");
  player endon(#"vehicle_exit");
  player endon(#"vehicle_change_seat");
  player notifyonplayercommand("shoot_flare", "+attack");
  vehicle_omnvar::set_ammo(self.var_eb113c64ffd5b42b, "flares", self.flareready ? 1 : 0, player);

  while(true) {
    player waittill(#"shoot_flare");

    if(!self.flareready) {
      self playsoundtoplayer(#"lbravo_noflares_warning", player);
      continue;
    }

    if(utility::issharedfuncdefined(#"flares", #"playfx")) {
      self thread[[utility::getsharedfunc(#"flares", #"playfx")]](undefined, "tag_deathfx", #"hash_bfccbf5f580db7f2");
    }

    newtarget = undefined;

    if(utility::issharedfuncdefined(#"flares", #"deploy")) {
      newtarget = self[[utility::getsharedfunc(#"flares", #"deploy")]]();
    }

    if(isDefined(level.missiles)) {
      foreach(missile in level.missiles) {
        if(!isDefined(missile.origin) || !isDefined(missile.lockontarget) || missile.lockontarget != self) {
          continue;
        }

        curdist = distance(self.origin, missile.origin);

        if(curdist < 4000) {
          if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
            player thread[[utility::getsharedfunc(#"player", #"doscoreevent")]]("manual_flare_missile_redirect");
          }

          weapon_utility::clearprojectilelockedon(missile);
          missile missile_settargetEnt(newtarget);
          missile notify(#"missile_pairedwithflare");
        }
      }
    }

    self.flareready = 0;
    vehicle_omnvar::set_ammo(self.var_eb113c64ffd5b42b, "flares", 0, player);
    vehicle_occupancy::fade_out_controls(player);
  }
}

function private function_83af8c95e95c5466() {
  self endon(#"death");
  vehicle = self;

  while(true) {
    if(vehicle function_85524e337a7f4241(300)) {
      vehicle utility::function_7c10ea82c1e305b8("landingGear", "down");
    } else {
      vehicle utility::function_7c10ea82c1e305b8("landingGear", "up");
    }

    wait 1;
  }
}

function private function_85524e337a7f4241(var_2ae43e18fd148bdc) {
  vertical_offset = (0, 0, var_2ae43e18fd148bdc * 1.5);
  solid_ai_contents = trace::create_solid_ai_contents(1);
  ray_trace = trace::ray_trace(self.origin, self.origin - vertical_offset, undefined, solid_ai_contents);
  ground_pos = ray_trace["hittype"] != "hittype_none" ? ray_trace["position"] : self.origin;

  return ray_trace["hittype"] != "hittype_none";
}

function private function_bc5682fdfbd1a53b(damageinfo, damagefactor) {
  if(!isDefined(damageinfo.damagefactor)) {
    damageinfo.damagefactor = damagefactor;

    damageinfo.debugstring = "<dev string:x24>";
  } else {
    damageinfo.damagefactor *= damagefactor;

    damageinfo.debugstring += "<dev string:x25>";
  }

  damageinfo.debugstring += damagefactor;
}

function private function_7b705bd866007c68(damageinfo, damagefactor) {
  if(!isDefined(damageinfo.damagefactor)) {
    damageinfo.damagefactor = damagefactor;

    damageinfo.debugstring = "<dev string:x24>";
  } else {
    damageinfo.damagefactor += damagefactor;

    damageinfo.debugstring += "<dev string:x27>";
  }

  damageinfo.debugstring += damagefactor;
}

function private collision_damage_watcher(bundle) {
  if(!isDefined(bundle)) {
    return;
  }

  self endon(#"death");
  self vehphys_enablecollisioncallback(1);
  self vehicle_allowplayerstandon(0);

  while(true) {
    self waittill(#"collision", body0, body1, flag0, flag1, position, normal, normalspeed, ent, partenum);

    if(gettime() - self.borntime < 5000) {
      continue;
    }

    if(isDefined(ent) && ent.iscrossbowbolt) {
      continue;
    }

    if(isDefined(ent) && ent.helperdronetype == "radar_drone_recon") {
      continue;
    }

    if(self.var_4401c1e14c1111fe) {
      continue;
    }

    var_801d8340ee3be777 = vectordot(normal * -1, self vehicle_getvelocity()) * 0.0568182 / self vehicle_gettopspeedforward();
    damageinfo = spawnStruct();
    function_bc5682fdfbd1a53b(damageinfo, var_801d8340ee3be777);
    driver = vehicle_occupancy::get_driver(self);

    if(!isDefined(driver)) {
      function_bc5682fdfbd1a53b(damageinfo, bundle.damage.var_6a25913f7904e611);
    }

    pitch = self.angles[0];

    if(pitch > 180) {
      pitch -= 360;
    }

    if(abs(pitch) > bundle.damage.var_af36bc914d8bf94e) {
      function_bc5682fdfbd1a53b(damageinfo, bundle.damage.var_945abf22c89f5ff5);
    }

    roll = self.angles[2];

    if(roll > 180) {
      roll -= 360;
    }

    if(abs(roll) > bundle.damage.var_77d9a7d02100c5fb) {
      function_bc5682fdfbd1a53b(damageinfo, bundle.damage.var_ad602bc6bbdfe1da);
    }

    down = anglestoup(self.angles) * -1;
    toposition = vectorNormalize(position - self.origin);

    if(vectordot(toposition, down) > bundle.damage.var_89b49f9b3f108f02 && var_801d8340ee3be777 <= bundle.damage.var_d56ea4bb15e41b9a) {
      function_bc5682fdfbd1a53b(damageinfo, bundle.damage.var_42b2ee361864a2b0);
    }

    var_39fecf5c14020584 = coordtransformtranspose(position, self.origin, self.angles);

    if(var_39fecf5c14020584[2] > bundle.damage.var_ce5bc1e61b41099b) {
      function_7b705bd866007c68(damageinfo, bundle.damage.var_5254b9916c90d7b1);
    }

    dmgval = 0;
    damagefactor = damageinfo.damagefactor;

    if(damagefactor > bundle.damage.var_25ebd0140787bffc || self function_b5117472398445f6()) {
      dmgval = self.maxhealth;
    } else if(damagefactor > bundle.damage.var_1b02007c36f7701e) {
      range = bundle.damage.var_25ebd0140787bffc - bundle.damage.var_1b02007c36f7701e;
      factorscale = (damagefactor - bundle.damage.var_1b02007c36f7701e) / range;
      mindmg = self.maxhealth * bundle.damage.var_f6c04b91087b481a;
      maxdmg = self.maxhealth * bundle.damage.var_11d8ddc514740b08;
      dmgval = math::lerp(mindmg, maxdmg, factorscale);
    } else if(damagefactor > bundle.damage.var_fdc8e808c3b0a55e) {
      dmgval = self.maxhealth * bundle.damage.var_68716a6eeae524a0;
    }

    if(var_39fecf5c14020584[2] > bundle.damage.var_ce5bc1e61b41099b) {
      dmgval *= bundle.damage.var_af8ae3f7d8956fe;
    }

    if(dmgval > 0) {
      if(isDefined(driver) && flag1 == 11534336) {
        dmgval *= 0.6;
      }

      vehicle_damage::function_658976b407a5b2e1(1);
      self dodamage(dmgval, position, undefined, undefined, "MOD_CRUSH");
      vehicle_damage::function_658976b407a5b2e1(0);
      println("<dev string:x29>" + dmgval);
      wait 1.5;
    }
  }
}

function private function_b051560c705fc65e(bundle) {
  if(!isDefined(bundle)) {
    return;
  }

  self endon(#"death");
  self vehphys_enablecollisioncallback(1);

  while(true) {
    self waittill(#"collision", body0, body1, flag0, flag1, position, normal, normalspeed, ent, partenum);

    if(ent && ent getentitynumber() && ent vehicle::is_vehicle()) {
      var_3467ca76f7bbf47f = normal[2] > 0.9;
      var_71ff37b47bc9eed6 = self function_9cbba1ae667c3483() > ent function_9cbba1ae667c3483();

      if(var_3467ca76f7bbf47f && var_71ff37b47bc9eed6) {
        thread function_cd1dbdba0181ed25(ent, position);
      }
    }
  }
}

function private function_cd1dbdba0181ed25(other, position) {
  bundle = self.veh_scriptbundlesettings;

  if(!isDefined(bundle)) {
    return;
  }

  self notify("crush" + other getentitynumber());
  self endon(#"death");
  self endon("crush" + other getentitynumber());
  other endon(#"death");

  while(true) {
    wait bundle.damage.var_958f909d4b6330ea;

    if(!self istouching(other)) {
      break;
    }

    other dodamage(bundle.damage.var_355567a737d64f72, position, vehicle_occupancy::get_driver(self), self, "MOD_CRUSH", self.objweapon);
  }
}

function private function_587f949245fa4edf() {
  return getscriptbundlefieldvalue(%"hash_6fa038e9a9e269bd", #"upgrades").var_ef90568e6118ac66;
}

function function_66f2d652a5107690() {
  if(!vehicle::should_init(%"hash_6fa038e9a9e269bd")) {
    return;
  }

  function_a910cb8b6fe327a9(%"hash_6fa038e9a9e269bd");
  utility::registersharedfunc(%"hash_6fa038e9a9e269bd", #"spawn", &function_ddd11cf2d9506481);
  utility::registersharedfunc(%"hash_6fa038e9a9e269bd", #"enterend", &function_6272d934db10fa6c);
  utility::registersharedfunc(%"hash_6fa038e9a9e269bd", #"exitend", &function_2692bd6e6bf1a4f2);
}

function function_ddd11cf2d9506481(spawndata, faildata) {
  if(self.classname == "script_vehicle") {
    vehicle = vehicle::function_66838ba16389a6cd(%"hash_6fa038e9a9e269bd", spawndata, self);
  } else {
    vehicle = vehicle::default_spawn(%"hash_6fa038e9a9e269bd", spawndata, faildata);
  }

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle.var_eb113c64ffd5b42b = % "hash_6fa038e9a9e269bd";
  vehicle function_f69e0ef626ddf321();
  bundle = getscriptbundle(getxhashasset(%"hash_6fa038e9a9e269bd"));
  vehicle.borntime = gettime();
  vehicle thread collision_damage_watcher(bundle);
  vehicle thread function_b051560c705fc65e(bundle);

  if(function_587f949245fa4edf()) {
    namespace_420aa748eae8298a::function_a75effce48bd3db6(vehicle, %"hash_6fa038e9a9e269bd");
  }

  return vehicle;
}

function function_6272d934db10fa6c(vehicle, seatid, oldseatid, player, data) {
  if(data.success) {
    if(seatid == "driver") {
      vehicle thread function_36f12eef283e0260(player);
    }

    vehicle_omnvar::function_e0aa0be8e3297e0d(vehicle, oldseatid, seatid, player);
  }

  if(function_587f949245fa4edf()) {
    namespace_420aa748eae8298a::function_bdb6a09e3eee477d(vehicle, seatid, oldseatid, player, data);
  }
}

function function_2692bd6e6bf1a4f2(vehicle, oldseatid, seatid, player, data) {
  if(function_587f949245fa4edf()) {
    namespace_420aa748eae8298a::function_302997383375f355(vehicle, oldseatid, seatid, player, data);
  }
}