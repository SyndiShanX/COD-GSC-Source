/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\active_env\portals.gsc
*************************************************/

#using script_208a12cbcccbfa63;
#using scripts\common\active_env\utility;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace portals;

function function_4ff68ca81365cfbc() {
  level.var_eb26bc1937ca083f = ["veh_drone_launcher_bomb_mp", "veh_ground_drone_unit", "veh_ground_drone_unit_guild", %"hash_149e5b4ae609aede", "veh_sat_dart_mark_zero_controlled", "veh_t10_valkyrie_rocket"];

  if(!level callback::exists(#"grenade_fire", &function_53c7d7c6d68a5fc7)) {
    level callback::add(#"grenade_fire", &function_53c7d7c6d68a5fc7);
  }

  if(!level callback::exists(#"missile_fire", &function_e950ffa2685fae01)) {
    level callback::add(#"missile_fire", &function_e950ffa2685fae01);
  }

  if(!level callback::exists(#"vehicle_spawn", &function_4dae306200d8b818)) {
    level callback::add(#"vehicle_spawn", &function_4dae306200d8b818);
  }

  var_391b152193c736c3 = getEntArray("portal_forward", #script_noteworthy);
  var_3ad8001cd7c748eb = getEntArray("portal_backward", #script_noteworthy);
  level.var_d9b64c8c2369f915 = arraycombine(var_391b152193c736c3, var_3ad8001cd7c748eb);
  level.var_85b6ad765e4e6748 = squared(90);

  foreach(var_1ee5c708ea46e6ec in level.var_d9b64c8c2369f915) {
    var_1ee5c708ea46e6ec.var_4e3b2b81eae2b045 = var_1ee5c708ea46e6ec.script_noteworthy == "portal_backward";
    var_5a9a7b799f0865e9 = var_1ee5c708ea46e6ec getboundscorners();

    if(isDefined(var_5a9a7b799f0865e9)) {
      var_1ee5c708ea46e6ec.var_d989bdd2f7142386 = (var_5a9a7b799f0865e9[0] + var_5a9a7b799f0865e9[1]) / 2;
    }

    var_1ee5c708ea46e6ec.var_843c6c39b36a7fa6 = undefined;

    foreach(var_52b7ee343df53d1c in level.var_d9b64c8c2369f915) {
      if(var_1ee5c708ea46e6ec.target === var_52b7ee343df53d1c.targetname) {
        var_1ee5c708ea46e6ec.var_843c6c39b36a7fa6 = var_52b7ee343df53d1c;
        var_1ee5c708ea46e6ec.var_7568471ee00ffbec = var_1ee5c708ea46e6ec.var_843c6c39b36a7fa6.angles - var_1ee5c708ea46e6ec.angles;
        var_1ee5c708ea46e6ec.var_98b525faf6361e54 = var_1ee5c708ea46e6ec getboundshalfsize();
        var_1ee5c708ea46e6ec.var_843c6c39b36a7fa6.var_98b525faf6361e54 = var_1ee5c708ea46e6ec.var_843c6c39b36a7fa6 getboundshalfsize();
        var_1ee5c708ea46e6ec.var_3a87370b07a6c406 = var_1ee5c708ea46e6ec.var_843c6c39b36a7fa6.var_98b525faf6361e54 / var_1ee5c708ea46e6ec.var_98b525faf6361e54;
        break;
      }
    }

    if(!isDefined(var_1ee5c708ea46e6ec.var_843c6c39b36a7fa6)) {
      logstring("portal_init(): Couldn't find end portal for portal " + var_1ee5c708ea46e6ec.targetname);
      continue;
    }

    var_6ea2cc156ecd65d4 = getEntArray("portal_grenade_catcher", #script_noteworthy);

    foreach(var_18232a00fbc8d0fe in var_6ea2cc156ecd65d4) {
      if(var_1ee5c708ea46e6ec.targetname === var_18232a00fbc8d0fe.target) {
        var_1ee5c708ea46e6ec.var_f722c8cac43d96f = var_18232a00fbc8d0fe;
        var_18232a00fbc8d0fe.var_8f98403afc1791b1 = var_1ee5c708ea46e6ec;
        var_1ee5c708ea46e6ec.var_f722c8cac43d96f thread function_9b114fd07a904844();
        break;
      }
    }

    if(isDefined(var_1ee5c708ea46e6ec.script_speed_scale)) {
      var_1ee5c708ea46e6ec.var_24fc9c98b7363929 = float(var_1ee5c708ea46e6ec.script_speed_scale);
    }

    var_1ee5c708ea46e6ec.var_ba6c19a8ac426aff = issubstr(var_1ee5c708ea46e6ec.script_parameters, "exit_matching_forward");
    var_1ee5c708ea46e6ec.var_c8c69c9965ffb891 = issubstr(var_1ee5c708ea46e6ec.script_parameters, "exit_from_center");
    var_1ee5c708ea46e6ec thread function_da96973c1878fdca();
    trigger::makeenterexittrigger(var_1ee5c708ea46e6ec, &function_d7da72caccb09659, &function_9c13091b818910b9);
  }
}

function private function_7f3b987936c7714f(var_887f6781de1dc6fa, trigger) {
  if(trigger.var_843c6c39b36a7fa6.var_ba6c19a8ac426aff) {
    var_61fbd8cc0d14a973 = trigger.var_843c6c39b36a7fa6.angles;

    if(!trigger.var_843c6c39b36a7fa6.var_4e3b2b81eae2b045) {
      var_61fbd8cc0d14a973 += (0, 180, 0);
    }

    return (var_887f6781de1dc6fa[0], var_61fbd8cc0d14a973[1], var_887f6781de1dc6fa[2]);
  }

  if(isDefined(trigger.var_843c6c39b36a7fa6.script_rotation_amount)) {
    return trigger.var_843c6c39b36a7fa6.script_rotation_amount;
  }

  return (var_887f6781de1dc6fa[0], var_887f6781de1dc6fa[1] + trigger.var_7568471ee00ffbec[1], var_887f6781de1dc6fa[2]);
}

function function_c2784dc7bd1c4dba(portal, part, state) {
  portal.var_dda180a08dea7a7a = part;
  portal.var_4118ba7b49bef668 = state;
}

function private function_9eeea91c9816ce7f(portal, e_player) {
  playerpart = portal.var_dda180a08dea7a7a ?? "playerTeleport";
  playerstate = portal.var_4118ba7b49bef668 ?? "on";
  e_player setscriptablepartstate(playerpart, playerstate, 0);
}

function private function_60a30c7aa21c4587(var_4cf6bb3de7021811, var_1e74cadce9bae5ba, var_ec285c40cae2723) {
  var_a5fea4b5b174628 = utility::function_136bd9aeb8121a6b(var_4cf6bb3de7021811, var_1e74cadce9bae5ba);
  var_5da0e93623194c38 = anglestoright(var_ec285c40cae2723) * var_a5fea4b5b174628[0] + anglestoup(var_ec285c40cae2723) * var_a5fea4b5b174628[1] + anglesToForward(var_ec285c40cae2723) * var_a5fea4b5b174628[2];
  return var_5da0e93623194c38;
}

function private function_4ef03da65b0ecbfc(var_1ac5aa9d55bd6513, trigger) {
  if(trigger.var_843c6c39b36a7fa6.var_ba6c19a8ac426aff) {
    var_d1f605a42e48e93b = anglesToForward(trigger.var_843c6c39b36a7fa6.angles);

    if(!trigger.var_843c6c39b36a7fa6.var_4e3b2b81eae2b045) {
      var_d1f605a42e48e93b *= -1;
    }

    var_76d9d358545ef74 = length(var_1ac5aa9d55bd6513) * var_d1f605a42e48e93b;
  } else {
    var_76d9d358545ef74 = function_60a30c7aa21c4587(var_1ac5aa9d55bd6513, trigger.angles, trigger.var_843c6c39b36a7fa6.angles);
  }

  var_76d9d358545ef74 *= trigger.var_843c6c39b36a7fa6.var_24fc9c98b7363929 ?? 1;
  return var_76d9d358545ef74;
}

function private function_f470b8bb4fc3a248(gameobject) {
  var_798e62c5664f570f = 400;
  var_798e61c5664f54dc = 400;
  var_7525734f0aabb4b9 = ["<dev string:x24>", "<dev string:x4c>", "<dev string:x7d>" + (gameobject.code_classname ? gameobject.code_classname : "<dev string:x8e>"), "<dev string:x98>" + gameobject getentitynumber()];
  color = (1, 1, 1);
  scale = 1.5;
  duration = 180;

  foreach(line in var_7525734f0aabb4b9) {
    printtoscreen2d(var_798e62c5664f570f, var_798e61c5664f54dc, line, color, scale, duration);
    println(line);
    var_798e61c5664f54dc += 16 * scale;
  }
}

function private function_a2da9cb21d254e6(trigger) {
  level endon(#"game_ended");
  self endon(#"death");

  if(self.var_6ed5e4d8e31f97d) {
    return;
  }

  self.var_6ed5e4d8e31f97d = 1;
  var_694419cc60025f14 = trigger;

  while(self.var_6ed5e4d8e31f97d) {
    var_c21abe997a5dce41 = anglesToForward(self.angles);
    var_c21abb997a5dc7a8 = anglesToForward(var_694419cc60025f14.angles);
    var_4df7db8d01e4372c = vectordot(var_c21abe997a5dce41, var_c21abb997a5dc7a8);

    if(var_694419cc60025f14.var_4e3b2b81eae2b045) {
      var_4df7db8d01e4372c *= -1;
    }

    if(var_4df7db8d01e4372c >= 0) {
      function_9c13091b818910b9(self, var_694419cc60025f14, 1);

      if(isDefined(trigger.var_843c6c39b36a7fa6)) {
        var_694419cc60025f14 = trigger.var_843c6c39b36a7fa6;
        waitframe();
      }
    }

    if(self istouching(var_694419cc60025f14) === 0) {
      self.var_6ed5e4d8e31f97d = 0;
    }

    waitframe();
  }
}

function function_6aec72d73e6bfc47(trigger) {
  trigger.var_91fcb25e477b80f9 = 1;
}

function function_ea493e045bd040a2(trigger) {
  trigger.var_91fcb25e477b80f9 = 0;
}

function private function_d7da72caccb09659(var_fd3a9f9e9a2a06c2, trigger) {
  if(trigger.var_91fcb25e477b80f9) {
    return;
  }

  if(var_fd3a9f9e9a2a06c2.var_670c0bc02418cdc3) {
    var_fd3a9f9e9a2a06c2 thread[[var_fd3a9f9e9a2a06c2.var_670c0bc02418cdc3]](trigger);
  }

  if(trigger.var_670c0bc02418cdc3) {
    trigger thread[[trigger.var_670c0bc02418cdc3]](var_fd3a9f9e9a2a06c2);
  }

  if(var_fd3a9f9e9a2a06c2.vehiclename === "veh_sniper_drone_mp") {
    var_fd3a9f9e9a2a06c2 thread function_a2da9cb21d254e6(trigger);
  }
}

function private function_9c13091b818910b9(var_fd3a9f9e9a2a06c2, trigger, var_ee0397e52bee4ac3 = 0) {
  if(trigger.var_91fcb25e477b80f9 || trigger.var_2758a512189db7aa) {
    return;
  }

  var_8293dcbfaa9d666e = var_fd3a9f9e9a2a06c2 getlinkedparent();

  if(var_8293dcbfaa9d666e) {
    return;
  }

  if(trigger.var_843c6c39b36a7fa6.var_c8c69c9965ffb891) {
    var_363abe40bb74d86 = trigger.var_843c6c39b36a7fa6.var_d989bdd2f7142386;
  } else {
    if(trigger.var_3a87370b07a6c406 === (1, 1, 1)) {
      var_363abe40bb74d86 = var_fd3a9f9e9a2a06c2.origin + trigger.var_843c6c39b36a7fa6.var_d989bdd2f7142386 - trigger.var_d989bdd2f7142386;
    } else {
      var_e30d6120c156005c = var_fd3a9f9e9a2a06c2.origin - trigger.var_d989bdd2f7142386;
      var_e30d6120c156005c = utility::function_6b6c127afa12d17((0, 0, 0), var_e30d6120c156005c, trigger.angles * -1);
      var_e30d6120c156005c = (clamp(var_e30d6120c156005c[0], trigger.var_98b525faf6361e54[0] * -1, trigger.var_98b525faf6361e54[0]), clamp(var_e30d6120c156005c[1], trigger.var_98b525faf6361e54[1] * -1, trigger.var_98b525faf6361e54[1]), clamp(var_e30d6120c156005c[2], trigger.var_98b525faf6361e54[2] * -1, trigger.var_98b525faf6361e54[2]));
      var_d0578d07d14a547 = var_e30d6120c156005c * trigger.var_3a87370b07a6c406;
      var_d0578d07d14a547 = utility::function_6b6c127afa12d17((0, 0, 0), var_d0578d07d14a547, trigger.angles);
      var_363abe40bb74d86 = trigger.var_843c6c39b36a7fa6.var_d989bdd2f7142386 + var_d0578d07d14a547;
    }

    var_363abe40bb74d86 = utility::function_6b6c127afa12d17(trigger.var_843c6c39b36a7fa6.var_d989bdd2f7142386, var_363abe40bb74d86, trigger.var_7568471ee00ffbec);
  }

  if(var_fd3a9f9e9a2a06c2.targetname == "player_corpse") {
    var_fd3a9f9e9a2a06c2 show();

    if(isDefined(trigger.var_843c6c39b36a7fa6.script_rotation_amount)) {
      var_229de8f72718880b = trigger.var_843c6c39b36a7fa6.script_rotation_amount;
    } else {
      var_1e5fd95e5c830b24 = var_fd3a9f9e9a2a06c2.angles;
      var_229de8f72718880b = (var_1e5fd95e5c830b24[0], var_1e5fd95e5c830b24[1] + trigger.var_7568471ee00ffbec[1], var_1e5fd95e5c830b24[2]);
    }

    var_8c04fa0af1c9355c = function_4ef03da65b0ecbfc(var_fd3a9f9e9a2a06c2 getentityvelocity(), trigger);
    var_fd3a9f9e9a2a06c2 function_dbdb45ae04d252b6(var_363abe40bb74d86, var_229de8f72718880b, var_8c04fa0af1c9355c);
    trigger function_de4d46dd754dc77a();
  } else if(isPlayer(var_fd3a9f9e9a2a06c2)) {
    e_player = var_fd3a9f9e9a2a06c2;

    if(!var_ee0397e52bee4ac3) {
      if(!function_3d92f463028dabb7(var_fd3a9f9e9a2a06c2.origin, trigger)) {
        return;
      }
    }

    if(!isalive(e_player)) {
      return;
    }

    if(e_player.var_91fcb25e477b80f9) {
      return;
    }

    var_229de8f72718880b = function_7f3b987936c7714f(e_player getplayerangles(), trigger);
    var_8c04fa0af1c9355c = function_4ef03da65b0ecbfc(e_player getvelocity(), trigger);
    e_player setOrigin(var_363abe40bb74d86);
    e_player setplayerangles(var_229de8f72718880b);
    e_player setvelocity(var_8c04fa0af1c9355c);
    var_a99e9591d3290aa3 = e_player function_45d2d1c66809e8b9();
    e_player function_fe1d70a07d74725(var_a99e9591d3290aa3 + trigger.var_7568471ee00ffbec[1]);
    function_9eeea91c9816ce7f(trigger, e_player);
    trigger function_de4d46dd754dc77a("trigger_player");
  } else if(var_fd3a9f9e9a2a06c2 vehicle::is_vehicle()) {
    var_dc051370c4f0d482 = var_fd3a9f9e9a2a06c2;

    if(!var_ee0397e52bee4ac3) {
      if(!function_3d92f463028dabb7(var_fd3a9f9e9a2a06c2.origin, trigger)) {
        return;
      }
    }

    var_e8b3880d0b418bf2 = function_7f3b987936c7714f(var_dc051370c4f0d482.angles, trigger);
    var_a5138e4eb36411ef = function_4ef03da65b0ecbfc(var_dc051370c4f0d482 vehicle_getvelocity(), trigger);

    if(var_dc051370c4f0d482.vehiclename == "veh_sat_dart_mark_zero_controlled" || var_dc051370c4f0d482.vehiclename == "veh_t10_valkyrie_rocket") {
      if(var_dc051370c4f0d482.var_16ff65dd29403b42) {
        return;
      }

      var_dc051370c4f0d482.var_16ff65dd29403b42 = 1;
      var_dc051370c4f0d482 thread function_ed4215fc01e15b32();
      var_dc051370c4f0d482 vehicle_teleport(var_363abe40bb74d86, var_e8b3880d0b418bf2);
    } else {
      if(var_dc051370c4f0d482.var_16ff65dd29403b42) {
        return;
      }

      var_dc051370c4f0d482.var_16ff65dd29403b42 = 1;
      var_dc051370c4f0d482 thread function_ed4215fc01e15b32();
      var_dc051370c4f0d482 function_3054541584df8ab4(1);
      var_dc051370c4f0d482 thread function_d2ae2f55a056f821();
      var_dc051370c4f0d482 vehicle_teleport(var_363abe40bb74d86, var_e8b3880d0b418bf2);
      var_dc051370c4f0d482 vehicle_setvelocity(var_a5138e4eb36411ef);
      var_fd242002f8d93fa0 = var_dc051370c4f0d482 getvehicleowner();

      if(isDefined(var_fd242002f8d93fa0)) {
        var_fd242002f8d93fa0 setplayerangles(var_e8b3880d0b418bf2);
      }
    }

    trigger function_de4d46dd754dc77a();
  } else if(isagent(var_fd3a9f9e9a2a06c2) || isactor(var_fd3a9f9e9a2a06c2)) {
    var_b2323b9ca986ad2b = var_fd3a9f9e9a2a06c2;

    if(!var_ee0397e52bee4ac3) {
      if(!function_3d92f463028dabb7(var_fd3a9f9e9a2a06c2.origin, trigger)) {
        return;
      }
    }

    var_975539d8dc62c4e3 = function_7f3b987936c7714f(var_b2323b9ca986ad2b.angles, trigger);
    var_76d9d358545ef74 = function_4ef03da65b0ecbfc(var_b2323b9ca986ad2b getvelocity(), trigger);
    var_b2323b9ca986ad2b forceteleport(var_363abe40bb74d86, var_975539d8dc62c4e3);
    var_b2323b9ca986ad2b setvelocity(var_76d9d358545ef74);
    trigger function_de4d46dd754dc77a();
  } else if(var_fd3a9f9e9a2a06c2.code_classname == "script_model") {
    var_5acd2f6fd6c4c28b = var_fd3a9f9e9a2a06c2;
    var_5acd2f6fd6c4c28b show();

    if(var_5acd2f6fd6c4c28b.weapon_name == "sat_smart_seeker_mp") {
      if(var_5acd2f6fd6c4c28b.var_16ff65dd29403b42) {
        return;
      }

      var_5acd2f6fd6c4c28b.var_16ff65dd29403b42 = 1;

      if(utility::issharedfuncdefined(#"smart_seeker", #"hash_e9cee9ea1d2c1ad9")) {
        var_569c40882e35d266 = utility::getsharedfunc(#"smart_seeker", #"hash_e9cee9ea1d2c1ad9");
        var_5acd2f6fd6c4c28b[[var_569c40882e35d266]](var_363abe40bb74d86, trigger.var_7568471ee00ffbec);
      }

      trigger function_de4d46dd754dc77a();
    } else {
      function_f470b8bb4fc3a248(var_fd3a9f9e9a2a06c2);

      return;
    }
  } else if(isvalidmissile(var_fd3a9f9e9a2a06c2)) {
    var_518725434c3f28ea = var_fd3a9f9e9a2a06c2;
    var_518725434c3f28ea show();

    if(var_518725434c3f28ea.equipmentref == "equip_dart_mark_zero") {
      if(utility::issharedfuncdefined(#"dart_mark_zero", #"hash_5af6280fe208d22d")) {
        var_ee2df06fbc95c651 = utility::getsharedfunc(#"dart_mark_zero", #"hash_5af6280fe208d22d");
        var_518725434c3f28ea[[var_ee2df06fbc95c651]](var_363abe40bb74d86, trigger.var_7568471ee00ffbec);
      }
    } else {
      var_975539d8dc62c4e3 = function_7f3b987936c7714f(var_518725434c3f28ea.angles, trigger);
      var_807b6350888288f6 = function_4ef03da65b0ecbfc(var_518725434c3f28ea getentityvelocity(), trigger);
      var_518725434c3f28ea function_dbdb45ae04d252b6(var_363abe40bb74d86, var_975539d8dc62c4e3, var_807b6350888288f6);
    }

    trigger function_de4d46dd754dc77a();
  } else {
    function_f470b8bb4fc3a248(var_fd3a9f9e9a2a06c2);

    return;
  }

  if(var_fd3a9f9e9a2a06c2.var_485899a46494a80f) {
    var_fd3a9f9e9a2a06c2 thread[[var_fd3a9f9e9a2a06c2.var_485899a46494a80f]](trigger);
  }
}

function private function_3d92f463028dabb7(var_d0390b7c9fe91b6c, e_trigger) {
  var_95c36de452225ba3 = var_d0390b7c9fe91b6c - e_trigger.var_d989bdd2f7142386;
  var_cd59f3dbef8670ac = vectordot(var_95c36de452225ba3, anglesToForward(e_trigger.angles));

  if(e_trigger.var_4e3b2b81eae2b045) {
    var_cd59f3dbef8670ac *= -1;
  }

  return var_cd59f3dbef8670ac > 0;
}

function private function_ed4215fc01e15b32() {
  level endon(#"game_ended");
  self endon(#"death");
  wait 0.5;
  self.var_16ff65dd29403b42 = 0;
}

function private function_d2ae2f55a056f821() {
  level endon(#"game_ended");
  self endon(#"death");
  wait 0.1;
  self function_3054541584df8ab4(0);
}

function private function_da96973c1878fdca() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  scriptables = getscriptablearray(self.targetname, #script_noteworthy);

  if(isDefined(scriptables[0])) {
    self.var_68cbf87d1d84490b = scriptables[0];
  }
}

function private function_de4d46dd754dc77a(var_5d1557690cb3bf12 = "trigger_nonplayer") {
  if(isDefined(self.var_68cbf87d1d84490b)) {
    self.var_68cbf87d1d84490b setscriptablepartstate("portal_anim", var_5d1557690cb3bf12);
  }

  if(isDefined(self.var_843c6c39b36a7fa6.var_68cbf87d1d84490b)) {
    self.var_843c6c39b36a7fa6.var_68cbf87d1d84490b setscriptablepartstate("portal_anim", var_5d1557690cb3bf12);
  }
}

function private function_53c7d7c6d68a5fc7(params) {
  level thread function_6ad4b6f3b8e7c345(params.grenade);
}

function private function_e950ffa2685fae01(params) {
  level thread function_6ad4b6f3b8e7c345(params.missile);
}

function private function_4dae306200d8b818(params) {
  level thread function_6ad4b6f3b8e7c345(params.vehicle);
}

function private function_6ad4b6f3b8e7c345(e_ent) {
  level endon(#"game_ended");
  e_ent endon(#"death");

  while(e_ent) {
    switch (e_ent.code_classname) {
      case #"hash_8b48887639da2db5":
      case #"hash_e224d0b635d0dadd":
        if(e_ent.var_16ff65dd29403b42 != 1) {
          foreach(var_1ee5c708ea46e6ec in level.var_d9b64c8c2369f915) {
            if(isDefined(var_1ee5c708ea46e6ec.var_f722c8cac43d96f)) {
              if(var_1ee5c708ea46e6ec.var_f722c8cac43d96f istouchingpoint(e_ent.origin)) {
                e_ent.var_16ff65dd29403b42 = 1;
                e_ent thread function_f50d8c3306506550(var_1ee5c708ea46e6ec);
              }
            }
          }
        }

        break;
      case #"hash_4af55147c6098215":
        if(!arraycontains(level.var_eb26bc1937ca083f, e_ent.vehiclename)) {
          return;
        }

        if(e_ent.var_cc53278fbd5b9af8 != 1) {
          foreach(var_1ee5c708ea46e6ec in level.var_d9b64c8c2369f915) {
            if(var_1ee5c708ea46e6ec istouchingpoint(e_ent.origin)) {
              e_ent.var_cc53278fbd5b9af8 = 1;
              e_ent.var_c0ed8d2ec47260c1 = var_1ee5c708ea46e6ec;
              break;
            }
          }
        } else if(!e_ent.var_c0ed8d2ec47260c1 istouchingpoint(e_ent.origin)) {
          e_ent.var_cc53278fbd5b9af8 = 0;
          function_9c13091b818910b9(e_ent, e_ent.var_c0ed8d2ec47260c1);
        }

        break;
      default:
        return;
    }

    waitframe();
  }
}

function private function_9b114fd07a904844() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"portal", e_ent);
    e_ent thread function_f50d8c3306506550(self.var_8f98403afc1791b1);
  }
}

function private function_f50d8c3306506550(var_1ee5c708ea46e6ec) {
  level endon(#"game_ended");
  self hide();
  waitframe();

  if(self) {
    function_9c13091b818910b9(self, var_1ee5c708ea46e6ec);
  }
}