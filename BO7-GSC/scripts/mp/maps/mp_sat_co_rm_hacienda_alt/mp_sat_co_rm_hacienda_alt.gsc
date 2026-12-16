/***********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_co_rm_hacienda_alt\mp_sat_co_rm_hacienda_alt.gsc
***********************************************************************************/

#using script_1f0925d68f1e342a;
#using scripts\common\active_env\utility;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\damage;
#using scripts\mp\juggernaut;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_co_rm_hacienda_alt\gen\mp_sat_co_rm_hacienda_alt_art;
#using scripts\mp\maps\mp_sat_co_rm_hacienda_alt\mp_sat_co_rm_hacienda_alt_fx;
#using scripts\mp\maps\mp_sat_co_rm_hacienda_alt\mp_sat_co_rm_hacienda_alt_lighting;

#namespace mp_sat_co_rm_hacienda_alt;

function main() {
  mp_sat_co_rm_hacienda_alt_art::main();
  namespace_70d29dc86a228fc4::main();
  namespace_6a96670091b92cd2::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_co_rm_hacienda_alt");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  setDvar(@ "hash_cb90714127ca8e42", 0);
  level thread function_1da32410e32f9161();
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546();
  level thread function_4400e7193d2c8c62();
}

function private function_1da32410e32f9161() {
  a_e_doors = getEntArray("secret_door", #script_noteworthy);
  [scr_button] = getentitylessscriptablearray("secret_doors_button_in_hallway", #script_noteworthy);
  var_8f02ffaa7cc7316e = getnoentvolumearray("secret_doors_crush_zone", #script_noteworthy);

  foreach(var_2a8e42ed430f1185 in var_8f02ffaa7cc7316e) {
    utility::function_9fc28d50a2652cd7(var_2a8e42ed430f1185);
  }

  var_8bfc5d451ee7404f = getnoentvolumearray("secret_doors_kill_zone", #script_noteworthy);

  if(a_e_doors.size == 0) {
    return;
  }

  level.var_19786019df0155ab = 0;
  var_44caf2e74d046555 = getEntArray("secret_doors_close_trigger", #script_noteworthy);

  foreach(var_75ad01c8720053c0 in var_44caf2e74d046555) {
    var_75ad01c8720053c0 setusableenabled(0);
    var_75ad01c8720053c0 setHintString(&"mp/door_use_close");
    var_75ad01c8720053c0 setusefov(120);
    var_75ad01c8720053c0 setuserange(100);
    var_75ad01c8720053c0 thread function_d2c419502724cd76();
  }

  var_3be62289514e08fa = getmatchrulesdata("commonOption", "dynamicMapElementsDisabled");
  var_a30e908411786051 = getdvarint(@ "hash_f9ea4f196535a5b1", 0);
  var_f24b2fe2f3063e6c = var_3be62289514e08fa || var_a30e908411786051;

  foreach(e_door in a_e_doors) {
    e_door.var_9112310f7fbc1118 = [];
    e_door.var_9112310f7fbc1118["closed"] = e_door.origin;
    var_a85a74be056158fa = utility::getStruct(e_door.targetname + "_passing_pos", "targetname");
    e_door.var_9112310f7fbc1118["passing"] = var_a85a74be056158fa.origin;
    var_c1d1baa5bf62098 = utility::getStruct(e_door.targetname + "_open_pos", "targetname");
    e_door.var_9112310f7fbc1118["open"] = var_c1d1baa5bf62098.origin;
    e_door.var_9e2546ba1240db54 = (var_c1d1baa5bf62098.origin[0], var_c1d1baa5bf62098.origin[1], e_door.origin[2]);

    if(var_f24b2fe2f3063e6c) {
      e_door.origin = e_door.var_9e2546ba1240db54;
      continue;
    }

    e_door makeusable();
    e_door setusableenabled(1);
    e_door setHintString(&"mp/door_use_open");
    e_door setusefov(120);
    e_door setuserange(100);
    e_door.var_ef176bc660259042 = createnavobstaclebyent(e_door);
    e_door thread function_d2c419502724cd76();
  }

  if(var_f24b2fe2f3063e6c) {
    waitframe();
    scr_button setscriptablepartstate("arcwire_transmitter", "activate");
    return;
  }

  scriptable::scriptable_addusedcallbackbypart("arcwire_transmitter", &function_8bc84d5751ab9a72);
  scriptable::scriptable_addnotifycallback("transmitter_damaged", &function_8bc84d5751ab9a72);
  level thread function_5b740d8d80b0a8bb(a_e_doors, scr_button, var_8f02ffaa7cc7316e, var_8bfc5d451ee7404f, var_44caf2e74d046555);
}

function private function_8bc84d5751ab9a72(e_instance, str_part, str_state, e_player, var_a0da730933ebe81a, var_6b931c745ae749b7) {
  level notify(#"hash_56824692720543b5", e_player);
}

function private function_d2c419502724cd76() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger", e_user);
    level notify(#"hash_56824692720543b5", e_user);
  }
}

function private function_5b740d8d80b0a8bb(a_e_doors, scr_button, var_8f02ffaa7cc7316e, var_8bfc5d451ee7404f, var_44caf2e74d046555) {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"hash_56824692720543b5", e_user);
    function_872124658e6ab5dc(a_e_doors, var_44caf2e74d046555, 0);
    n_travel_time = level.var_19786019df0155ab ? 0.8 : 0.5;

    foreach(e_door in a_e_doors) {
      v_dest = e_door.var_9112310f7fbc1118["passing"];
      e_door moveTo(v_dest, n_travel_time);

      if(level.var_19786019df0155ab) {
        e_door playsoundonmovingent("amb_evt_sec_door_close");
        continue;
      }

      e_door playsoundonmovingent("amb_evt_sec_door_open");
    }

    foreach(var_2a8e42ed430f1185 in var_8f02ffaa7cc7316e) {
      var_2a8e42ed430f1185 thread utility::function_5ca354a4734a1bd8();
    }

    if(level.var_19786019df0155ab) {
      foreach(var_1a782f7366b409b2 in var_8bfc5d451ee7404f) {
        var_1a782f7366b409b2 thread function_a48236bebed2a1bd(e_user, 0.2);
      }
    }

    scr_button setscriptablepartstate("arcwire_transmitter", "activate");
    wait n_travel_time;

    if(level.var_19786019df0155ab) {
      foreach(var_1a782f7366b409b2 in var_8bfc5d451ee7404f) {
        var_1a782f7366b409b2 notify(#"stop_monitoring");
      }
    }

    wait 0.2;
    n_travel_time = level.var_19786019df0155ab ? 0.5 : 0.8;

    foreach(e_door in a_e_doors) {
      v_dest = level.var_19786019df0155ab ? e_door.var_9112310f7fbc1118["closed"] : e_door.var_9112310f7fbc1118["open"];
      e_door moveTo(v_dest, n_travel_time);

      if(level.var_19786019df0155ab) {
        e_door.var_ef176bc660259042 = createnavobstaclebyent(e_door);
      }
    }

    wait n_travel_time;
    level.var_19786019df0155ab = !level.var_19786019df0155ab;
    function_872124658e6ab5dc(a_e_doors, var_44caf2e74d046555, 1);

    foreach(var_2a8e42ed430f1185 in var_8f02ffaa7cc7316e) {
      var_2a8e42ed430f1185 thread utility::function_9074f7fdf422f8e5();
    }

    if(level.var_19786019df0155ab) {
      foreach(e_door in a_e_doors) {
        destroynavobstacle(e_door.var_ef176bc660259042);
      }
    }

    scr_button setscriptablepartstate("arcwire_transmitter", "standby");
  }
}

function private function_872124658e6ab5dc(a_e_doors, var_44caf2e74d046555, b_set) {
  if(level.var_19786019df0155ab) {
    foreach(var_75ad01c8720053c0 in var_44caf2e74d046555) {
      var_75ad01c8720053c0 setusableenabled(b_set);
    }

    return;
  }

  foreach(e_door in a_e_doors) {
    e_door setusableenabled(b_set);
  }
}

function private function_a48236bebed2a1bd(e_user, n_delay) {
  level endon(#"game_ended");
  self endon(#"stop_monitoring");
  wait n_delay;

  while(true) {
    self waittill(#"trigger", e_ent);

    if(isPlayer(e_ent)) {
      e_player = e_ent;
      e_attacker = e_user;

      if(!isDefined(e_attacker) || e_player.team == e_attacker.team) {
        e_attacker = e_player;
      }

      e_player.nocorpse = 1;

      if(e_ent.isjuggernaut && e_ent.var_e4dae87a649544c3) {
        damagedata = spawnStruct();
        damagedata.attacker = e_attacker;
        damagedata.instantdeath = 1;
        e_ent juggernaut::jugg_removejuggernaut(damagedata);
      } else {
        damage::addattacker(e_player, e_attacker, undefined, nullweapon(), 0, undefined, undefined, undefined, undefined, "MOD_CRUSH");
        e_player kill(self.origin, e_attacker, self, "MOD_CRUSH");
      }

      continue;
    }

    e_ent dodamage(99999, self.origin, e_attacker, self, "MOD_CRUSH");
  }
}

function function_4400e7193d2c8c62() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  var_61566a34521e32a9 = getscriptablearray("spinning_car_platform", #script_noteworthy);

  foreach(entity in var_61566a34521e32a9) {
    entity setnodeploy(1);
  }
}