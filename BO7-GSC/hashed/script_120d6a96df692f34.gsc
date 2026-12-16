/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_120d6a96df692f34.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_tracking;

#namespace namespace_251f60dfc1779177;

function function_48a0bf7069c2fe8d() {
  level.vehiclecount = 0;
  level.maxvehiclecount = 2;
  var_d76054cc0e38191c = getEnt("periscope_trigger", #script_noteworthy);
  var_db688516f41eacea = {
    #angles: (0, -90, 0), #origin: (0, -176, 375)
  };
  var_871f757264eca6d5 = {
    #angles: (0, 90, 0), #origin: (0, 226, 375)
  };
  var_e7bca9a56155c5bf = {
    #var_d4238a09ea3a0e5b: undefined, #var_45574d26f574faeb: undefined, #var_10fa5a526e665eca: undefined, #var_86e21b7c3ea7b7f: 0, #b_in_use: 0, #var_a4bebdec17e6e27e: [var_db688516f41eacea, var_871f757264eca6d5]
  };
  utility::flag_wait("scriptables_ready");

  foreach(var_929cb74f006e2096 in var_e7bca9a56155c5bf.var_a4bebdec17e6e27e) {
    function_282d4824b009d356(var_929cb74f006e2096);
  }

  var_d76054cc0e38191c function_b066c6708727eaf8(var_e7bca9a56155c5bf);
}

function private function_282d4824b009d356(var_d951ae46b3b561be) {
  var_ea9e771e2ffa5200 = {
    #owner: undefined, #targetname: "veh_sat_remote_periscope", #vehicletype: "veh_remote_periscope", #angles: var_d951ae46b3b561be.angles, #origin: var_d951ae46b3b561be.origin
  };
  var_23a4eb2abfe738d9 = spawnStruct();
  var_640d708a2e518fd8 = vehicle_tracking::spawn_vehicle(var_ea9e771e2ffa5200, var_23a4eb2abfe738d9);

  if(!var_640d708a2e518fd8) {
    assertmsg("<dev string:x24>");
    return;
  }

  function_18832d7a758f7b1(var_640d708a2e518fd8, var_d951ae46b3b561be);
  vehicle_tracking::register_instance(var_640d708a2e518fd8);
  vehicle_occupancy::register_instance(var_640d708a2e518fd8);
  var_d951ae46b3b561be.var_640d708a2e518fd8 = var_640d708a2e518fd8;
}

function private function_18832d7a758f7b1(var_640d708a2e518fd8, var_d951ae46b3b561be) {
  var_640d708a2e518fd8 notsolid();
  var_640d708a2e518fd8 dontinterpolate();
  var_640d708a2e518fd8 vehicle_teleport(var_d951ae46b3b561be.origin, var_d951ae46b3b561be.angles, 0);
}

function private function_b066c6708727eaf8(var_e7bca9a56155c5bf) {
  var_e7bca9a56155c5bf.var_45574d26f574faeb = 1;
  val::group_register("remotePeriscopeUse", ["allow_movement", "usability", "killstreaks", "supers", "reload", "offhand_weapons", "melee"]);
  function_96b85365e21c4ab7(var_e7bca9a56155c5bf);
  thread function_18923b18a840d619(var_e7bca9a56155c5bf, 95);
  thread function_7a9a8e06c05bd61c(var_e7bca9a56155c5bf);
}

function private function_18923b18a840d619(var_e7bca9a56155c5bf, var_8815e5b4aa038ff1) {
  level endon(#"game_ended");
  self setuserange(var_8815e5b4aa038ff1 ?? 100);
  self sethintdisplayrange(var_8815e5b4aa038ff1 ?? 100);
  self sethintdisplayfov(60);
  self setusefov(60);

  while(true) {
    if(var_e7bca9a56155c5bf.b_in_use) {
      self setusableenabled(0);
      self sethintinoperable(1);
    } else {
      self setusableenabled(1);
      self setHintString(&"mp/use_periscope");
      self setCursorHint("HINT_BUTTON");
      self sethintinoperable(0);
    }

    waitframe();
  }
}

function private function_7a9a8e06c05bd61c(var_e7bca9a56155c5bf) {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger", e_player);

    if(isPlayer(e_player) && var_e7bca9a56155c5bf.var_d4238a09ea3a0e5b != e_player) {
      e_player function_f63c1b6bb98ab439(var_e7bca9a56155c5bf, var_e7bca9a56155c5bf.var_45574d26f574faeb);
    }
  }
}

function private function_f63c1b6bb98ab439(var_e7bca9a56155c5bf, var_f86051884e71f22e) {
  function_618fbd53a3c28b0f(var_e7bca9a56155c5bf.var_a4bebdec17e6e27e[var_f86051884e71f22e].var_640d708a2e518fd8);
  self waittill(#"hash_b9e3a624b5665035");

  if(!player::isreallyalive(self) || player::isinlaststand(self)) {
    self setclientomnvar(o "ui_using_killstreak_remote", 0);
    return;
  }

  function_cc4115e7079b690c(var_e7bca9a56155c5bf, var_f86051884e71f22e);
}

function private function_618fbd53a3c28b0f(var_640d708a2e518fd8) {
  var_640d708a2e518fd8.var_6cc44685df85d63a = 1;
  val::group_set("remotePeriscopeUse", 0);
  self setclientomnvar(o "ui_using_killstreak_remote", 1);
  thread function_c5d11d3e13cca60();
  self notify(#"using_remote");
}

function private function_cc4115e7079b690c(var_e7bca9a56155c5bf, var_f86051884e71f22e) {
  self.restoreangles = self getplayerangles();
  self setclientomnvar("ui_veh_vehicle", 42);
  var_e7bca9a56155c5bf.var_a4bebdec17e6e27e[var_f86051884e71f22e].var_640d708a2e518fd8 setturretscriptcontrolled(0, 0);
  self usevehicle(var_e7bca9a56155c5bf.var_a4bebdec17e6e27e[var_f86051884e71f22e].var_640d708a2e518fd8, 0, 0);
  var_e7bca9a56155c5bf.var_d4238a09ea3a0e5b = self;
  var_e7bca9a56155c5bf.b_in_use = 1;
  thread function_ee970a2ad6067ce9(var_e7bca9a56155c5bf);
}

function private function_ee970a2ad6067ce9(var_e7bca9a56155c5bf) {
  self endon(#"disconnect");
  self endon(#"hash_b4baee5d829f56e6");
  thread function_9e19e79f34d003ad(var_e7bca9a56155c5bf);
  thread function_ac3a9fd9c761a17(var_e7bca9a56155c5bf, 0.75);
  thread function_ccc2d458e4358(var_e7bca9a56155c5bf);
  thread function_61995c5a0fece022(var_e7bca9a56155c5bf);
  self waittill(#"hash_597999d7b5a801e2");
  function_1cabc44c2f94259b(var_e7bca9a56155c5bf);
}

function private function_1cabc44c2f94259b(var_e7bca9a56155c5bf) {
  self setclientomnvar("ui_veh_vehicle", -1);
  thread function_c5d11d3e13cca60();
  self waittill(#"hash_b9e3a624b5665035");
  self setclientomnvar(o "ui_using_killstreak_remote", 0);
  val::group_reset("remotePeriscopeUse");

  if(self.restoreangles) {
    self setplayerangles(self.restoreangles);
  }

  if(self isvehicleactive()) {
    self leavevehicle(0, 1);
  }

  var_e7bca9a56155c5bf.var_d4238a09ea3a0e5b = undefined;
  var_e7bca9a56155c5bf.b_in_use = 0;
  function_96b85365e21c4ab7(var_e7bca9a56155c5bf);
  self notify(#"hash_b4baee5d829f56e6");
}

function private function_9e19e79f34d003ad(var_e7bca9a56155c5bf) {
  if(!(isDefined(self) && isDefined(var_e7bca9a56155c5bf))) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"end_remote");
  self endon(#"hash_b4baee5d829f56e6");
  var_cf359a0daa47f00a = 0;
  var_e7bca9a56155c5bf.var_86e21b7c3ea7b7f = 0;

  while(true) {
    var_881e2eeb7b4a8c9b = self weaponswitchbuttonPressed();
    var_6fcef49c75e83359 = var_881e2eeb7b4a8c9b && !var_cf359a0daa47f00a;

    if(var_6fcef49c75e83359 && !var_e7bca9a56155c5bf.var_86e21b7c3ea7b7f) {
      var_e7bca9a56155c5bf.var_86e21b7c3ea7b7f = 1;
      self setclientomnvar("ui_veh_vehicle", -1);
      thread function_c5d11d3e13cca60();
      self waittill(#"hash_b9e3a624b5665035");

      if(var_e7bca9a56155c5bf.var_45574d26f574faeb == 0) {
        function_8fc09081cf2e3657(var_e7bca9a56155c5bf, 1);
      } else {
        function_8fc09081cf2e3657(var_e7bca9a56155c5bf, 0);
      }

      var_e7bca9a56155c5bf.var_86e21b7c3ea7b7f = 0;
    }

    var_cf359a0daa47f00a = var_881e2eeb7b4a8c9b;
    waitframe();
  }
}

function private function_ac3a9fd9c761a17(var_e7bca9a56155c5bf, var_83cebc8cbb76e120) {
  if(!(isDefined(self) && isDefined(var_e7bca9a56155c5bf))) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"end_remote");
  self endon(#"hash_b4baee5d829f56e6");

  while(self useButtonPressed()) {
    waitframe();
  }

  var_2234fbbefd7ea230 = level.framedurationseconds;
  var_a1b84707893d6e4d = 1;

  while(true) {
    var_b1de1394ebecc010 = 0;

    if(var_a1b84707893d6e4d == 1) {
      self setclientomnvar("ui_exit_progress", 0);
      var_a1b84707893d6e4d = 0;
    }

    while(self useButtonPressed()) {
      if(!self usinggamepad() && !self getuseholdkbmprofile()) {
        self notify(#"hash_597999d7b5a801e2");
        return;
      }

      var_b1de1394ebecc010 += var_2234fbbefd7ea230;
      var_a1b84707893d6e4d = 1;
      self setclientomnvar("ui_exit_progress", var_b1de1394ebecc010 / var_83cebc8cbb76e120);

      if(var_b1de1394ebecc010 > var_83cebc8cbb76e120) {
        self notify(#"hash_597999d7b5a801e2");
        return;
      }

      wait var_2234fbbefd7ea230;
    }

    wait var_2234fbbefd7ea230;
  }
}

function private function_ccc2d458e4358(var_e7bca9a56155c5bf) {
  level endon(#"game_ended");
  self endon(#"end_remote");
  self endon(#"hash_b4baee5d829f56e6");
  utility::waittill_any("death", "meatshield_victim_start");

  if(var_e7bca9a56155c5bf.var_d4238a09ea3a0e5b == self) {
    self notify(#"hash_597999d7b5a801e2");
  }
}

function private function_8fc09081cf2e3657(var_e7bca9a56155c5bf, var_dfeecc9fb2613d0f) {
  if(self isvehicleactive()) {
    self leavevehicle(0, 1);
    waitframe();
  }

  if(self) {
    self setclientomnvar("ui_veh_vehicle", 42);
    var_e7bca9a56155c5bf.var_a4bebdec17e6e27e[var_dfeecc9fb2613d0f].var_640d708a2e518fd8 setturretscriptcontrolled(0, 0);
    self usevehicle(var_e7bca9a56155c5bf.var_a4bebdec17e6e27e[var_dfeecc9fb2613d0f].var_640d708a2e518fd8, 0, 0);
    var_e7bca9a56155c5bf.var_45574d26f574faeb = var_dfeecc9fb2613d0f;
  }
}

function private function_c5d11d3e13cca60() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  var_a87be348174e54d = {
    #postfxbundlename: "sat_remote_periscope_transition"};
  self[[level.sharedfuncs[#"fullscreenfx"][#"hash_d6d2b1e7868b8f30"]]](var_a87be348174e54d);
  wait 0.2;
  self notify(#"hash_b9e3a624b5665035");
}

function private function_96b85365e21c4ab7(var_e7bca9a56155c5bf) {
  if(true) {
    foreach(var_d951ae46b3b561be in var_e7bca9a56155c5bf.var_a4bebdec17e6e27e) {
      var_d951ae46b3b561be.var_640d708a2e518fd8 setturrettargetlocalangles((10, 0, 0), 0, 1);
    }
  }
}

function private function_61995c5a0fece022(var_e7bca9a56155c5bf) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"hash_b4baee5d829f56e6");
  self endon(#"end_remote");
  currentfov = self playerads();
  var_4d9eee75dfab990e = 0;
  self setclientomnvar("ui_killstreak_zoom_percentage", currentfov);
  self setclientomnvar("ui_altimeter_vertical_movement_state", 0);

  while(true) {
    turret = var_e7bca9a56155c5bf.var_a4bebdec17e6e27e[var_e7bca9a56155c5bf.var_45574d26f574faeb].var_640d708a2e518fd8;

    if(!isDefined(turret)) {
      waitframe();
      continue;
    }

    var_d4308d937b7d8c4e = turret getturretworldangles()[0] * -1;

    if(var_d4308d937b7d8c4e < 0.1 && var_d4308d937b7d8c4e > -0.1) {
      var_d4308d937b7d8c4e = 0;
    }

    if(self playerads() != currentfov) {
      currentfov = self playerads();
      self setclientomnvar("ui_killstreak_zoom_percentage", currentfov);
    }

    if(var_d4308d937b7d8c4e > 0) {
      self setclientomnvar("ui_altimeter_vertical_movement_state", 1);
    } else if(var_d4308d937b7d8c4e < 0) {
      self setclientomnvar("ui_altimeter_vertical_movement_state", 2);
    } else {
      self setclientomnvar("ui_altimeter_vertical_movement_state", 0);
    }

    if(var_d4308d937b7d8c4e != var_4d9eee75dfab990e) {
      var_4d9eee75dfab990e = var_d4308d937b7d8c4e;
      self setclientomnvar("ui_altimeter_altitude_hiprecise_m", var_4d9eee75dfab990e);
    }

    waitframe();
  }
}