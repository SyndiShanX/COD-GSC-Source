/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_9fe4c5c4177b214.gsc
*********************************************/

#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_upgrade;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\utility\perk;

#namespace namespace_31dffa411ccfa7f4;

function private autoexec main() {
  if(isbrgamemode()) {
    vehicle::register_vehicle_init(%"hash_546db1583dbeae87", &function_c5fe72028c685812);
    vehicle::register_vehicle_init(%"hash_20eff49adffb0ed2", &function_3eac77c5647cf32a);
    level._effect["vfx_sat_wz_gameplay_safecracker_beam_loop"] = utility::load_fx("vfx_sat_wz_gameplay_safecracker_beam_loop");
  }
}

function function_3eac77c5647cf32a() {
  if(!vehicle::should_init(%"hash_20eff49adffb0ed2")) {
    return;
  }

  callbacks[#"spawn"] = &function_1eac9460912127e7;
  callbacks[#"enterend"] = &function_764d436313c87a8f;
  callbacks[#"exitend"] = &function_757c2c1fb6e4bfab;
  vehicle::generic_init(%"hash_20eff49adffb0ed2", callbacks);
}

function function_c5fe72028c685812() {
  if(!vehicle::should_init(%"hash_546db1583dbeae87")) {
    return;
  }

  callbacks[#"spawn"] = &function_370b310935ca83bf;
  callbacks[#"enterend"] = &function_764d436313c87a8f;
  callbacks[#"exitend"] = &function_757c2c1fb6e4bfab;
  vehicle::generic_init(%"hash_546db1583dbeae87", callbacks);
}

function function_1ceb3b8361e67e82(spawndata, faildata, bundleref) {
  vehicle = vehicle::default_spawn(bundleref, spawndata, faildata);

  if(!isDefined(vehicle)) {
    return;
  }

  function_603012918597380a(vehicle);
  vehicle enableplayermarks(#"killstreak");
  return vehicle;
}

function function_1eac9460912127e7(spawndata, faildata) {
  return function_1ceb3b8361e67e82(spawndata, faildata, %"hash_20eff49adffb0ed2");
}

function function_370b310935ca83bf(spawndata, faildata) {
  return function_1ceb3b8361e67e82(spawndata, faildata, %"hash_546db1583dbeae87");
}

function private function_603012918597380a(vehicle) {
  vehicle thread vehicle_upgrade::function_a8bc38dd8ee1c269(#"hash_61d43ca2b136d4ed");
  vehicle thread vehicle_upgrade::function_a8bc38dd8ee1c269(#"hash_bd5fa758a67e4379");
  vehicle thread function_7c525e156fd0b2fa();
  vehicle thread function_79a4898d723bce4f();
  vehicle thread function_b1aee5ce904f88a8();

  vehicle thread function_e7a96186d95b8990();
}

function private function_764d436313c87a8f(vehicle, seatid, oldseatid, player, data) {
  vehicle_occupancy::function_cd55d6fab4e1e132(vehicle, seatid, oldseatid, player, data);

  if(!player || !vehicle) {
    return;
  }

  if(!oldseatid) {
    if(getdvarint(@ "hash_c1acab717a43933a", 0) == 1) {
      if(isDefined(player.var_be180c73a1b73b0a)) {
        player calloutmarkerping::function_7c0ee9d4b604e6d6(player.var_be180c73a1b73b0a);
      }
    }

    player notify(#"hash_19180b2525a035ba");
    player setclientomnvar("ui_veh_occupant_faction", 1);

    if(getdvarint(@ "hash_14c83744226430ce", 1) == 1) {
      player thread function_fc79ab17bf23ed5a();
    }

    if(seatid == "driver") {
      player setclientomnvar("ui_veh_show_boost", 1);
    }
  }

  if(!player.var_67802b153747d6a5) {
    player.var_a9becf01d9e8a7f7 = vehicle;

    if(vehicle.var_83ce8ff93b587ecb == "active") {
      if(utility::issharedfuncdefined(#"player", #"hash_104a5cd5cbb639b6")) {
        player thread utility::callsharedfunc(#"player", #"hash_104a5cd5cbb639b6");
      }
    }
  }

  player perk::giveperk("specialty_paranoia");
  thread function_cb4ce517c987aa16(player);
}

function private function_cb4ce517c987aa16(player) {
  if(!player.var_4cc37186931fec42) {
    wait 2.5;
    player playsoundtoplayer(#"hash_f81ce19fca81c60f", player);
    player.var_4cc37186931fec42 = 1;
  }
}

function private function_757c2c1fb6e4bfab(vehicle, oldseatid, seatid, player, data) {
  vehicle_occupancy::function_3a81035d298258ac(vehicle, oldseatid, seatid, player, data);

  if(!player) {
    return;
  }

  if(!seatid) {
    player notify(#"hash_44686d63cd4687e2");

    if(getdvarint(@ "hash_e8521ca539dea99e", 1) == 1) {
      player thread function_7aacf54570b4995f();
    } else {
      player setclientomnvar("ui_veh_occupant_faction", 0);
    }

    if(getdvarint(@ "hash_14c83744226430ce", 1) == 1) {
      player thread function_27b147021f74bb97();
    }

    if(oldseatid == "driver") {
      player setclientomnvar("ui_veh_show_boost", 0);
    }

    if(getdvarint(@ "hash_c1acab717a43933a", 0) == 1) {
      player.var_be180c73a1b73b0a = undefined;

      if(vehicle) {
        player.var_be180c73a1b73b0a = player calloutmarkerping::function_81aa43aad6e47820(vehicle getentitynumber());
      }
    }
  }

  if(player.var_67802b153747d6a5) {
    if(utility::issharedfuncdefined(#"player", #"hash_64b07f4926bae8f8")) {
      player thread utility::callsharedfunc(#"player", #"hash_64b07f4926bae8f8");
    }
  }

  player perk::removeperk("specialty_paranoia");
}

function private function_7aacf54570b4995f() {
  self notify("4b8d884568e80172");
  self endon("4b8d884568e80172");
  self endon(#"hash_19180b2525a035ba");
  level endon(#"game_ended");

  if(!isalive(self)) {
    self setclientomnvar("ui_veh_occupant_faction", 0);
    return;
  }

  utility::waittill_notify_or_timeout("death", getdvarint(@ "hash_727f49513f55f9aa", 10));
  self setclientomnvar("ui_veh_occupant_faction", 0);
}

function private function_7c525e156fd0b2fa() {
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    if(self.owner) {
      if(self function_b7849eea71b4a5ef() > 0) {
        self.owner setclientomnvar("ui_killstreak_boost_recharge_percentage", self function_8219169c22f3c66d());
        self.owner setclientomnvar("ui_killstreak_boost_active", self function_78fd833e3178e9b6());
        println("<dev string:x24>" + self function_8219169c22f3c66d() + "<dev string:x37>" + self function_78fd833e3178e9b6());
      } else {
        var_83ce8ff93b587ecb = self.var_c1ccc445c80a83c0["Active_Camo"];
        currenttime = gettime();
        cooldownduration = var_83ce8ff93b587ecb.cooldown;
        timeremaining = max(0, (var_83ce8ff93b587ecb.var_e3691fb85dcc5b20 ?? currenttime + cooldownduration) - currenttime);
        elapsedtime = cooldownduration - timeremaining;
        percentcomplete = 1 + elapsedtime / cooldownduration / 1000;

        if(var_83ce8ff93b587ecb.active) {
          percentcomplete = 0;
        }

        self.owner setclientomnvar("ui_killstreak_boost_recharge_percentage", percentcomplete);
        self.owner setclientomnvar("ui_killstreak_boost_active", var_83ce8ff93b587ecb.active ?? 0);
      }
    }

    waitframe();
  }
}

function private function_fc79ab17bf23ed5a() {
  self endon(#"death");
  self endon(#"exit_vehicle");
  level endon(#"game_ended");
  wait 1;

  if(!isDefined(self.safes)) {
    self.safes = [];
  }

  while(true) {
    var_6288eba2ba652098 = getdvarfloat(@ "hash_4cc294fe6a9cfd8c", 15000);

    foreach(safe in level.safes) {
      if(!safe.unlocked && distance2dsquared(safe.origin, self.origin) <= var_6288eba2ba652098 * var_6288eba2ba652098) {
        function_4df03c4205ddd701(safe);
        self.safes[self.safes.size] = safe;
        continue;
      }

      function_34acfac0d219ba55(safe);
      self.safes = arrayremove(self.safes, safe);
    }

    wait 1;
  }
}

function private function_27b147021f74bb97() {
  foreach(safe in self.safes) {
    function_34acfac0d219ba55(safe);
  }

  self.safes = [];
}

function private function_4df03c4205ddd701(safe) {
  self endon(#"death");
  self endon(#"exit_vehicle");
  level endon(#"game_ended");
  safe setscriptablepartstate(#"icon", #"hash_b6df5e5a96176efc");

  if(!safe.Beam && getdvarint(@ "hash_90f0e1e7c77f12a6", 0) == 1) {
    safe.Beam = utility::spawn_model("tag_origin", safe.origin, safe.angles);
    safe.Beam.fx = [];
    safe.Beam forcenetfieldhighlod(0);
    waitframe();
  }

  if(safe.Beam) {
    if(!safe.Beam.fx[self getentitynumber()]) {
      safe.Beam.fx[self getentitynumber()] = 1;
      playfxontagforclients(level._effect["vfx_sat_wz_gameplay_safecracker_beam_loop"], safe.Beam, "tag_origin", self);
      wait 0.1;
    }
  }
}

function private function_34acfac0d219ba55(safe) {
  self endon(#"death");
  self endon(#"exit_vehicle");
  level endon(#"game_ended");

  if(safe.Beam) {
    if(safe.Beam.fx[self getentitynumber()]) {
      stopfxontagforclients(level._effect["vfx_sat_wz_gameplay_safecracker_beam_loop"], safe.Beam, "tag_origin", self);
      safe.Beam.fx[self getentitynumber()] = undefined;
      wait 0.1;

      if(safe.Beam.fx.size == 0) {
        safe.Beam delete();
        safe.Beam = undefined;
      }
    }
  }
}

function private function_79a4898d723bce4f() {
  level endon(#"game_ended");
  vehicle = self;
  vehicle waittill(#"death");

  if(!vehicle.currentlevel) {
    return;
  }

  vehicle vehicle_upgrade::function_dff68430fce18542();
}

function private function_b1aee5ce904f88a8() {
  vehicle = self;
  vehicle endon(#"death");

  while(true) {
    occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(vehicle, 0);

    if(occupants.size <= 0 || vehicle vehicle_getspeed() < 2.5 || vehicle.activecamostate == "active") {
      vehicle utility::function_32b24db3127bff40("robber_trail", "off");
    } else if(vehicle isboosting()) {
      vehicle utility::function_32b24db3127bff40("robber_trail", "high");
    } else {
      vehicle utility::function_32b24db3127bff40("robber_trail", "on");
    }

    waitframe();
  }
}

function private function_e7a96186d95b8990() {
  vehicle = self;
  vehicle endon(#"death");
  devgui::function_9082edeb5db93280("<dev string:x43>");
  devgui::add_devgui_command("<dev string:x5f>", "<dev string:x7c>");
  devgui::function_77df7fe7dd273e10();

  while(true) {
    waitframe();

    if(!vehicle.occupants["<dev string:x97>"]) {
      wait 0.1;
      continue;
    }

    switch (getdvarint(@ "hash_6c92c727cc8b130e", 99)) {
      case 0:
        vehicle vehicle_upgrade::function_9ee1ba274963a183("<dev string:x9e>");
        break;
      case 1:
        vehicle vehicle_upgrade::function_9ee1ba274963a183("<dev string:xaa>");
        break;
      case 2:
        vehicle vehicle_upgrade::function_9ee1ba274963a183("<dev string:xb6>");
        break;
      case 3:
        vehicle vehicle_upgrade::function_9ee1ba274963a183("<dev string:xc4>");
        break;
      case 4:
        vehicle vehicle_upgrade::function_9ee1ba274963a183("<dev string:xd0>");
        break;
    }

    setDvar(@ "hash_6c92c727cc8b130e", 99);

    if(getdvarint(@ "hash_b92910577a5bd891") == 1) {
      var_de2ade27457f2e99 = vehicle vehicle_upgrade::function_1feb0e98401e3a16(vehicle.currentlevel ?? 0);
      vehicle vehicle_upgrade::function_9ee1ba274963a183(var_de2ade27457f2e99.type);
      vehicle.currentlevel = (vehicle.currentlevel ?? 0) + 1;

      if(!isDefined(vehicle.var_32ec4ae63b9c728d)) {
        vehicle.var_32ec4ae63b9c728d = [];
      }

      vehicle.var_32ec4ae63b9c728d[vehicle.var_32ec4ae63b9c728d.size] = var_de2ade27457f2e99;
      setDvar(@ "hash_b92910577a5bd891", 0);
    }
  }
}

# /