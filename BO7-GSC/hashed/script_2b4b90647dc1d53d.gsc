/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2b4b90647dc1d53d.gsc
**********************************************/

#using script_208a12cbcccbfa63;
#using scripts\common\active_env\active_env;
#using scripts\common\active_env\utility;
#using scripts\mp\damage;
#using scripts\mp\juggernaut;

#namespace active_env_penthouse;

function function_cc1465ffabb9b2df() {
  var_ffc040ee963cb55b = self;
  var_c500d4ea6f809688 = getEnt(self.target, #targetname);
  a_e_lights = getEntArray("security_light", #targetname);
  var_87bf59d6dfb5fd8f = getentitylessscriptablearray("penthouse_security_roller_screen", #script_noteworthy);

  if(isDefined(var_87bf59d6dfb5fd8f)) {
    foreach(var_c235bf68af5ba36a in var_87bf59d6dfb5fd8f) {
      if(var_c235bf68af5ba36a.classname == "scriptable_t10_ava_window_roller_screen_security_01_triple") {
        var_53597b1475eb8cf7 = "security_crush_zone_triple";
      } else {
        var_53597b1475eb8cf7 = "security_crush_zone_single";
      }

      var_c235bf68af5ba36a.var_2a8e42ed430f1185 = getnoentvolumearray(var_53597b1475eb8cf7, #targetname)[0];
      utility::function_9fc28d50a2652cd7(var_c235bf68af5ba36a.var_2a8e42ed430f1185);
    }
  }

  var_8bfc5d451ee7404f = getnoentvolumearray("security_kill_zone", #script_noteworthy);
  function_c13f2930bc2d6f0b(a_e_lights, 0);
  function_12944cbf13edf6ec(var_87bf59d6dfb5fd8f);
  function_6fedfeff1ae623a8();
  var_e357b32023797f45 = getmatchrulesdata("commonOption", "dynamicMapElementsDisabled");

  if(var_e357b32023797f45 || getdvarint(@ "hash_f9ea4f196535a5b1", 0)) {
    return;
  }

  var_452bae1464fdabfa = spawnStruct();
  var_452bae1464fdabfa.var_ffc040ee963cb55b = var_ffc040ee963cb55b;
  var_452bae1464fdabfa.var_c500d4ea6f809688 = var_c500d4ea6f809688;
  var_452bae1464fdabfa.a_e_lights = a_e_lights;
  var_452bae1464fdabfa.var_87bf59d6dfb5fd8f = var_87bf59d6dfb5fd8f;
  var_452bae1464fdabfa.var_8bfc5d451ee7404f = var_8bfc5d451ee7404f;

  if(isDefined(var_ffc040ee963cb55b) && isDefined(var_c500d4ea6f809688)) {
    var_ffc040ee963cb55b setusefov(60);
    var_c500d4ea6f809688 setusefov(160);
    var_c500d4ea6f809688 setuserange(60);
    var_452bae1464fdabfa function_2cc47dbe37e6d3ad();
  }
}

function function_b8715765dab95575() {
  active_env::function_d9f741be3d50fcaa("security_activate", &function_cc1465ffabb9b2df);
  sliding_bookshelf_init();
  function_b1b1d46d0de01a8b();
}

function function_2292d772c07d040d(var_6958946f47175852) {
  switch (var_6958946f47175852) {
    case #"hash_24337a349f9057f5":
      self setusableenabled(1);
      self setHintString(&"mp/security_activate");
      self setCursorHint("HINT_BUTTON");
      self sethintinoperable(0);
      break;
    case #"hash_e867cf0bf08fa2b0":
      self setusableenabled(1);
      self setHintString(&"mp/security_rebooting");
      self setCursorHint("HINT_NOBUTTON");
      self sethintinoperable(1);
      break;
    case #"hash_d9a7b65f9477385c":
      self setusableenabled(1);
      self setHintString(&"mp/security_deactivate");
      self setCursorHint("HINT_BUTTON");
      self sethintinoperable(0);
      break;
    case #"hash_35bb36c485686365":
      self setusableenabled(1);
      self setHintString(&"mp/security_disabled");
      self setCursorHint("HINT_NOBUTTON");
      self sethintinoperable(1);
      break;
    default:
      break;
  }
}

function function_2cc47dbe37e6d3ad() {
  level endon(#"game_ended");
  level.var_d4f797840d571ca1 = 0;
  e_alarm = spawn("script_model", self.var_ffc040ee963cb55b.origin);

  while(true) {
    self.var_ffc040ee963cb55b function_2292d772c07d040d("deactivated");
    self.var_c500d4ea6f809688 function_2292d772c07d040d("deactivated");
    self.var_ffc040ee963cb55b thread monitor_activate();
    self.var_c500d4ea6f809688 thread monitor_activate();
    level waittill(#"hash_2fcc6a472c6e2dcb", e_user);
    level.var_d4f797840d571ca1 = 1;
    self.var_ffc040ee963cb55b function_2292d772c07d040d("rebooting");
    self.var_c500d4ea6f809688 function_2292d772c07d040d("rebooting");
    e_alarm playLoopSound("evt_pent_shutter_alarm_loop");
    function_c13f2930bc2d6f0b(self.a_e_lights, 1);
    thread function_299073dfef15ce81();

    if(isDefined(self.var_8bfc5d451ee7404f)) {
      foreach(var_1a782f7366b409b2 in self.var_8bfc5d451ee7404f) {
        var_1a782f7366b409b2 thread function_a48236bebed2a1bd(e_user, 7, 1);
      }
    }

    function_110a5fe364d486ab(self.var_87bf59d6dfb5fd8f);

    if(isDefined(self.var_8bfc5d451ee7404f)) {
      foreach(var_1a782f7366b409b2 in self.var_8bfc5d451ee7404f) {
        var_1a782f7366b409b2 notify(#"stop_monitoring");
      }
    }

    function_49b9400ddfbf68b2();
    wait max(2, 5);
    e_alarm stoploopsound();
    self.var_ffc040ee963cb55b function_2292d772c07d040d("activated");
    self.var_ffc040ee963cb55b thread monitor_deactivate();
    self.var_c500d4ea6f809688 function_2292d772c07d040d("activated");
    self.var_c500d4ea6f809688 thread monitor_deactivate();
    self.var_c500d4ea6f809688 thread auto_off();
    level waittill(#"hash_424e08bd54471302");
    level.var_d4f797840d571ca1 = 0;
    thread function_299073dfef15ce81();
    self.var_ffc040ee963cb55b function_2292d772c07d040d("rebooting");
    self.var_c500d4ea6f809688 function_2292d772c07d040d("rebooting");
    function_c13f2930bc2d6f0b(self.a_e_lights, 0);
    function_12944cbf13edf6ec(self.var_87bf59d6dfb5fd8f);
    function_49b9400ddfbf68b2();
    wait max(2, 10);
  }
}

function private function_a48236bebed2a1bd(e_user, n_delay, var_5cb4f8bc8ebba77 = undefined) {
  level endon(#"game_ended");
  self endon(#"stop_monitoring");
  wait n_delay;

  while(true) {
    self waittill(#"trigger", e_ent);

    if(isPlayer(e_ent)) {
      if(!ispointinvolume(e_ent.origin, self, 1)) {
        continue;
      }

      e_player = e_ent;
      e_attacker = e_user;

      if(!isDefined(e_attacker) || e_player.team == e_attacker.team) {
        e_attacker = e_player;
      }

      e_player.nocorpse = var_5cb4f8bc8ebba77;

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

    if(e_ent getcandamage()) {
      e_ent dodamage(99999, self.origin, e_user, self, "MOD_CRUSH");
    }
  }
}

function private function_cc14489bb4db731b(e_bookshelf, e_user) {
  level endon(#"game_ended");
  self endon(#"stop_monitoring");

  while(true) {
    self waittill(#"trigger", e_ent);

    if(isagent(e_ent) && e_ent istouching(e_bookshelf)) {
      e_ent kill(self.origin, e_user, e_bookshelf, "MOD_CRUSH");
    }
  }
}

function private function_299073dfef15ce81() {
  level endon(#"game_ended");
  self endon(#"hash_316019751c651d01");

  while(true) {
    foreach(var_c235bf68af5ba36a in self.var_87bf59d6dfb5fd8f) {
      if(isDefined(var_c235bf68af5ba36a.var_2a8e42ed430f1185.var_d1a9e2ca4ba96c64)) {
        utility::function_3fcc72db54ef9ce(var_c235bf68af5ba36a.var_2a8e42ed430f1185);
      }
    }

    waitframe();
  }
}

function private function_49b9400ddfbf68b2() {
  self notify(#"hash_316019751c651d01");
}

function function_12944cbf13edf6ec(var_87bf59d6dfb5fd8f) {
  foreach(var_c235bf68af5ba36a in var_87bf59d6dfb5fd8f) {
    var_c235bf68af5ba36a setscriptablepartstate("base", "open");
  }

  wait 11;

  foreach(var_c235bf68af5ba36a in var_87bf59d6dfb5fd8f) {
    if(isDefined(var_c235bf68af5ba36a.var_ef176bc660259042)) {
      destroynavobstacle(var_c235bf68af5ba36a.var_ef176bc660259042);
    }
  }
}

function function_110a5fe364d486ab(var_87bf59d6dfb5fd8f) {
  foreach(var_c235bf68af5ba36a in var_87bf59d6dfb5fd8f) {
    var_c235bf68af5ba36a setscriptablepartstate("base", "close");
    var_ea0c5f90ae720168 = createnavobstaclebybounds(var_c235bf68af5ba36a.origin, (4, 192, 80), var_c235bf68af5ba36a.angles);
    var_c235bf68af5ba36a.var_ef176bc660259042 = var_ea0c5f90ae720168;
  }

  wait 11;
}

function function_c13f2930bc2d6f0b(a_e_lights, b_turn_on) {
  foreach(e_light in a_e_lights) {
    if(b_turn_on) {
      e_light setlightintensity(0.6);
      continue;
    }

    e_light setlightintensity(0);
  }
}

function monitor_activate() {
  level endon(#"hash_2fcc6a472c6e2dcb");
  self waittill(#"trigger", e_player);

  if(isPlayer(e_player)) {
    level notify(#"hash_2fcc6a472c6e2dcb", e_player);
  }
}

function monitor_deactivate() {
  level endon(#"hash_424e08bd54471302");
  self waittill(#"trigger", e_player);

  if(isPlayer(e_player)) {
    level notify(#"hash_424e08bd54471302");
  }
}

function auto_off() {
  level endon(#"hash_424e08bd54471302");
  wait 30;
  level notify(#"hash_424e08bd54471302");
}

function sliding_bookshelf_init() {
  var_d00697f4f58163b5 = getEntArray("sliding_bookshelf_trig", #script_noteworthy);
  e_bookshelf = getEnt("sliding_bookshelf", #script_noteworthy);

  if(isDefined(var_d00697f4f58163b5) && isDefined(e_bookshelf)) {
    foreach(var_bca4465989c7c639 in var_d00697f4f58163b5) {
      var_bca4465989c7c639 setHintString(&"mp/door_use_open");
      var_bca4465989c7c639 setCursorHint("HINT_BUTTON");

      if(var_bca4465989c7c639.targetname == "inside_prompt") {
        var_bca4465989c7c639 setuserange(120);
        var_bca4465989c7c639 setusefov(240);
      } else {
        var_bca4465989c7c639 setuserange(100);
        var_bca4465989c7c639 setusefov(50);
      }

      if(isDefined(var_bca4465989c7c639.targetname)) {
        var_d00697f4f58163b5[var_bca4465989c7c639.targetname] = var_bca4465989c7c639;
      }
    }

    if(isDefined(e_bookshelf.target)) {
      var_8941452d9771b748 = getEnt(e_bookshelf.target, #targetname);
      e_bookshelf.var_aa51443487c71c68 = var_8941452d9771b748;
      var_8941452d9771b748 linkTo(e_bookshelf);
      e_bookshelf.var_ef176bc660259042 = createnavobstaclebyent(var_8941452d9771b748);
    }

    if(isDefined(var_8941452d9771b748.target)) {
      var_2a8e42ed430f1185 = getnoentvolumearray(var_8941452d9771b748.target, #targetname)[0];
      e_bookshelf.var_2a8e42ed430f1185 = var_2a8e42ed430f1185;
      utility::function_9fc28d50a2652cd7(e_bookshelf.var_2a8e42ed430f1185);
    }

    var_8bfc5d451ee7404f = getnoentvolumearray("bookshelf_kill_zone", #script_noteworthy);

    if(var_8bfc5d451ee7404f.size > 0) {
      var_1a782f7366b409b2 = var_8bfc5d451ee7404f[0];
      e_bookshelf.var_1a782f7366b409b2 = var_1a782f7366b409b2;
    }

    var_e357b32023797f45 = getmatchrulesdata("commonOption", "dynamicMapElementsDisabled");

    if(getdvarint(@ "hash_f9ea4f196535a5b1", 0) || var_e357b32023797f45) {
      e_bookshelf.origin += (100, 0, 0);
      e_bookshelf thread function_703933144dcce6d3(var_d00697f4f58163b5);
      return;
    }

    e_bookshelf.is_closed = 1;
    e_bookshelf thread sliding_bookshelf_logic(var_d00697f4f58163b5);
  }
}

function function_703933144dcce6d3(var_d00697f4f58163b5) {
  self endon(#"game_ended");

  foreach(var_bca4465989c7c639 in var_d00697f4f58163b5) {
    var_bca4465989c7c639 triggerdisable();
    var_bca4465989c7c639 setusableenabled(0);
  }

  waitframe();
  destroynavobstacle(self.var_ef176bc660259042);
  self.var_ef176bc660259042 = createnavobstaclebyent(self.var_aa51443487c71c68);
}

function sliding_bookshelf_logic(var_d00697f4f58163b5) {
  level endon(#"game_ended");

  while(true) {
    foreach(var_bca4465989c7c639 in var_d00697f4f58163b5) {
      str_hint_string = self.is_closed ? &"mp/door_use_open" : &"mp/door_use_close";
      var_bca4465989c7c639 setHintString(str_hint_string);
      var_bca4465989c7c639 setusableenabled(1);
      var_bca4465989c7c639 thread function_583cb3bc3e7cf175(self);

      if(self.is_closed) {
        var_d00697f4f58163b5["open_prompt"] triggerdisable();
        var_d00697f4f58163b5["open_prompt"] setusableenabled(0);
        var_d00697f4f58163b5["closed_prompt"] triggerenable();
        var_d00697f4f58163b5["closed_prompt"] setusableenabled(1);
        continue;
      }

      var_d00697f4f58163b5["open_prompt"] triggerenable();
      var_d00697f4f58163b5["open_prompt"] setusableenabled(1);
      var_d00697f4f58163b5["closed_prompt"] triggerdisable();
      var_d00697f4f58163b5["closed_prompt"] setusableenabled(0);
    }

    self waittill(#"hash_35cb022cc0c7254c", e_user);

    foreach(var_bca4465989c7c639 in var_d00697f4f58163b5) {
      var_bca4465989c7c639 setusableenabled(0);
    }

    var_b4ea30d31a5f63fc = -1 + self.is_closed * 2;

    if(var_b4ea30d31a5f63fc > 0) {
      self playsoundonmovingent("amb_evt_bookshelf_open");
    } else {
      self playsoundonmovingent("amb_evt_bookshelf_close");
    }

    self movex(var_b4ea30d31a5f63fc * 100, 1);
    self.is_closed = !self.is_closed;
    self.var_2a8e42ed430f1185 thread utility::function_5ca354a4734a1bd8();

    if(var_b4ea30d31a5f63fc < 0) {
      self.var_1a782f7366b409b2 thread function_a48236bebed2a1bd(e_user, 0.8);
      self.var_2a8e42ed430f1185 thread function_cc14489bb4db731b(self, e_user);
    }

    wait 1;
    self.var_1a782f7366b409b2 notify(#"stop_monitoring");
    self.var_2a8e42ed430f1185 notify(#"stop_monitoring");
    destroynavobstacle(self.var_ef176bc660259042);
    self.var_ef176bc660259042 = createnavobstaclebyent(self.var_aa51443487c71c68);
    self.var_2a8e42ed430f1185 thread utility::function_9074f7fdf422f8e5();
  }
}

function function_583cb3bc3e7cf175(e_bookshelf) {
  level endon(#"game_ended");
  e_bookshelf endon(#"hash_35cb022cc0c7254c");
  self waittill(#"trigger", e_player);
  e_bookshelf notify(#"hash_35cb022cc0c7254c", e_player);
}

function function_b1b1d46d0de01a8b() {
  var_f39d665a82af1c8d = getnoentvolumearray("no_prone_trigger", #script_noteworthy);

  foreach(var_78d1b7e63c2a3590 in var_f39d665a82af1c8d) {
    trigger::makeenterexittrigger(var_78d1b7e63c2a3590, &function_9c1ba6e1f6f5609d, &function_6fd4d0ced44a61f5);
  }
}

function private function_9c1ba6e1f6f5609d(e_player, trigger) {
  e_player allowprone(0);
}

function private function_6fd4d0ced44a61f5(e_player, trigger) {
  e_player allowprone(1);
}

function private function_6fedfeff1ae623a8() {
  var_c83b3ac7a0baf6dc = getnoentvolumearray("metalalarm_penthouse", #script_noteworthy);

  foreach(var_b0f4270e0b5e5b2b in var_c83b3ac7a0baf6dc) {
    var_b0f4270e0b5e5b2b.var_184fca4e759239c5 = function_1eaa2727c1ad25b5(var_b0f4270e0b5e5b2b.target);

    if(isDefined(var_b0f4270e0b5e5b2b.var_184fca4e759239c5)) {
      var_b0f4270e0b5e5b2b thread watch_trigger();
    }
  }
}

function private watch_trigger() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger");

    if(level.var_d4f797840d571ca1) {
      start_alarm();
    }
  }
}

function private function_1eaa2727c1ad25b5(str_targetname) {
  return getentitylessscriptablearray(str_targetname, #targetname)[0];
}

function private start_alarm() {
  level endon(#"game_ended");

  if(!isDefined(self.var_184fca4e759239c5)) {
    return;
  }

  self.var_184fca4e759239c5 setscriptablepartstate("root", "on", 1);
  wait 5;
  self.var_184fca4e759239c5 setscriptablepartstate("root", "off", 1);
}