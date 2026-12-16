/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\quaked\script_struct_cer_t10_heli_handler.gsc
*****************************************************************/

#using script_5560f3066718e34c;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_omnvar_utility;

#namespace namespace_c8ce47108e8ca05a;

function private autoexec main() {
  vehicle::register_vehicle_init(%"hash_873d4f44f8688af", &function_4c1bf05c73dcf586);
  vehicle::register_vehicle_init(%"hash_75f332a3f5f94027", &function_8bbf7a8110556334);
  vehicle::register_vehicle_init(%"hash_200f29150357b3c6", &function_91577947e58a8ce);
}

function private function_4c1bf05c73dcf586() {
  if(!vehicle::should_init(%"hash_873d4f44f8688af")) {
    return;
  }

  function_a910cb8b6fe327a9(%"hash_873d4f44f8688af");
  utility::registersharedfunc(%"hash_873d4f44f8688af", #"spawn", &function_d503e020f456ed9b);
}

function private function_8bbf7a8110556334() {
  if(!vehicle::should_init(%"hash_75f332a3f5f94027")) {
    return;
  }

  function_a910cb8b6fe327a9(%"hash_75f332a3f5f94027");
  utility::registersharedfunc(%"hash_75f332a3f5f94027", #"spawn", &function_c4cdae5dd7fdb06d);
}

function private function_91577947e58a8ce() {
  if(!vehicle::should_init(%"hash_200f29150357b3c6")) {
    return;
  }

  function_a910cb8b6fe327a9(%"hash_200f29150357b3c6");
  utility::registersharedfunc(%"hash_200f29150357b3c6", #"spawn", &function_f998f702850d49f3);
}

function private function_a910cb8b6fe327a9(var_f2247e4ad4a341e5) {
  callbacks[#"enterend"] = &function_88ac806511c5179d;
  vehicle::generic_init(var_f2247e4ad4a341e5, callbacks);
  leveldataforvehicle = vehicle_omnvar::get_data(var_f2247e4ad4a341e5, 1);
  leveldataforvehicle.ammoids["flares"] = 1;
}

function private function_d503e020f456ed9b(spawndata, faildata) {
  if(self.classname == "script_vehicle") {
    vehicle = vehicle::function_66838ba16389a6cd(%"hash_873d4f44f8688af", spawndata, self);
  } else {
    vehicle = vehicle::default_spawn(%"hash_873d4f44f8688af", spawndata, faildata);
  }

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle.var_eb113c64ffd5b42b = % "hash_873d4f44f8688af";
  vehicle function_f69e0ef626ddf321();
  bundle = getscriptbundle(getxhashasset(%"hash_873d4f44f8688af"));
  vehicle.borntime = gettime();
  vehicle thread collision_damage_watcher(bundle);
  vehicle thread function_b051560c705fc65e(bundle);
  return vehicle;
}

function private function_c4cdae5dd7fdb06d(spawndata, faildata) {
  if(self.classname == "script_vehicle") {
    vehicle = vehicle::function_66838ba16389a6cd(%"hash_75f332a3f5f94027", spawndata, self);
  } else {
    vehicle = vehicle::default_spawn(%"hash_75f332a3f5f94027", spawndata, faildata);
  }

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle.var_eb113c64ffd5b42b = % "hash_75f332a3f5f94027";
  vehicle function_f69e0ef626ddf321();
  bundle = getscriptbundle(getxhashasset(%"hash_75f332a3f5f94027"));
  vehicle.borntime = gettime();
  vehicle thread collision_damage_watcher(bundle);
  vehicle thread function_b051560c705fc65e(bundle);
  return vehicle;
}

function private function_f998f702850d49f3(spawndata, faildata) {
  if(self.classname == "script_vehicle") {
    vehicle = vehicle::function_66838ba16389a6cd(%"hash_200f29150357b3c6", spawndata, self);
  } else {
    vehicle = vehicle::default_spawn(%"hash_200f29150357b3c6", spawndata, faildata);
  }

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle.var_eb113c64ffd5b42b = % "hash_200f29150357b3c6";
  vehicle function_f69e0ef626ddf321();
  bundle = getscriptbundle(getxhashasset(%"hash_200f29150357b3c6"));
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
  var_bb3f0d721c8b638c = level.gametypebundle.var_bb3f0d721c8b638c ?? 4000;

  while(true) {
    player waittill(#"shoot_flare");

    if(!self.flareready) {
      self playsoundtoplayer(#"lbravo_noflares_warning", player);
      continue;
    }

    if(utility::issharedfuncdefined(#"flares", #"playfx")) {
      if(self.var_eb113c64ffd5b42b == % "hash_200f29150357b3c6") {
        self thread[[utility::getsharedfunc(#"flares", #"playfx")]](undefined, "tag_origin", #"hash_edce72773a9f424b");
      } else {
        self thread[[utility::getsharedfunc(#"flares", #"playfx")]](undefined, "tag_deathfx", #"hash_bfccbf5f580db7f2");
      }
    }

    newtarget = undefined;

    if(utility::issharedfuncdefined(#"flares", #"deploy")) {
      newtarget = self[[utility::getsharedfunc(#"flares", #"deploy")]]();
    }

    self.flareready = 0;
    vehicle_omnvar::set_ammo(self.var_eb113c64ffd5b42b, "flares", 0, player);
    vehicle_occupancy::fade_out_controls(player);
    var_8e9a311cb1af0ef3 = 1;

    while(var_8e9a311cb1af0ef3 > 0) {
      if(isDefined(level.missiles)) {
        foreach(missile in level.missiles) {
          if(!isDefined(missile.origin) || !isDefined(missile.lockontarget) || missile.lockontarget != self) {
            continue;
          }

          curdist = distance(self.origin, missile.origin);

          if(curdist < var_bb3f0d721c8b638c) {
            if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
              player thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](#"manual_flare_missile_redirect");
            }

            weapon_utility::clearprojectilelockedon(missile);
            missile missile_settargetEnt(newtarget);
            missile notify(#"missile_pairedwithflare");
          }
        }
      }

      var_8e9a311cb1af0ef3 -= 0.1;
      wait 0.1;
    }
  }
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
        thread function_cd1dbdba0181ed25(ent, position, bundle);
      }
    }
  }
}

function private function_cd1dbdba0181ed25(other, position, bundle) {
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

function private little_bird_onenterheavydamagestate(oldstateref, data) {
  vehicle_damage::function_f4c9964d3c4ddd44(oldstateref, data);
}

function private little_bird_onexitheavydamagestate(oldstateref, data) {
  vehicle_damage::function_7e728a3ed58dd4e6(oldstateref, data);
}