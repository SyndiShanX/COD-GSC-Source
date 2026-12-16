/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\emp_debuff.gsc
**************************************/

#using script_4f9ce8d249a99f4a;
#using script_70843a09189799b6;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;

#namespace emp_debuff;

function emp_debuff_init() {
  if(utility::issharedfuncdefined(#"emp", #"init")) {
    [[utility::getsharedfunc(#"emp", #"init")]]();
  }

  utility::registersharedfunc(#"emp", #"hash_71bd51894f6f9085", &function_8e7eab19cbf5630c);
  utility::registersharedfunc(#"emp", #"hash_eaae99751be55dfa", &empdebuff_get_emp_ents);
  utility::registersharedfunc(#"emp", #"hash_106f69968890541b", &can_be_empd);
  utility::registersharedfunc(#"emp", #"hash_5bc4b139d38210ad", &apply_emp_struct);
  utility::registersharedfunc(#"emp", #"hash_c22686576f84955f", &play_emp_scramble);
  utility::registersharedfunc(#"emp", #"hash_fb0ad9860238a077", &stop_emp_scramble);
  utility::registersharedfunc(#"emp", #"hash_9330c9a73c217db8", &remove_emp);
}

function function_1fdeda386a85c7c7(data, time, var_6dc1a273e8093071) {
  if(level.gameended) {
    return;
  }

  if(!isDefined(time) || time <= 0) {
    time = 6;
  }

  var_d025772c6532022e = 0;

  if(var_6dc1a273e8093071 && data.victim vehicle::is_vehicle() && data.victim function_3a7131767e718c6f()) {
    var_d025772c6532022e = 1;
  }

  if(var_d025772c6532022e) {
    function_a525b0717db39dbc(data);
  }

  apply_emp_struct(data);
  function_68ebbeb6a8cb271e(data, time);

  if(isDefined(data.victim)) {
    if(var_d025772c6532022e) {
      function_676975e440db5ff9(data);
    } else {
      data.victim remove_emp();
    }

    return;
  }

  if(isDefined(data.var_7b73c6ca5484bd94)) {
    function_9632b1f633b1ee9f(data);
  }
}

function function_3a7131767e718c6f() {
  if(vehicle::is_killstreak()) {
    if(self.vehiclename == "pac_sentry" || self.vehiclename == "radar_drone_recon" || self.vehiclename == "assault_drone") {
      return 1;
    } else {
      return 0;
    }

    return;
  }

  return 1;
}

function function_676975e440db5ff9(data) {
  driver = data.var_7b73c6ca5484bd94;
  empcount = data.victim _get_emp_count();

  if(data.var_8c8d23ed7561af15 || empcount <= 1 || data.victim.isdestroyed) {
    data.victim clear_emp();

    if(isDefined(driver)) {
      function_9632b1f633b1ee9f(data);
    }

    return;
  }

  data.victim remove_emp();
}

function function_9632b1f633b1ee9f(data) {
  data.var_7b73c6ca5484bd94 setclientomnvar("ui_emp_button_combo_show", 0);
  data.var_7b73c6ca5484bd94 = undefined;
}

function function_a525b0717db39dbc(data) {
  vehicle = data.victim;
  notifylist = ["death", "buttonComboSuccess", "buttonComboReplaced", "buttonComboEarlyExit"];

  if(data.victim is_empd()) {
    function_ccb375d36091d5d6(data);
  }

  if(isDefined(vehicle.helperdronetype)) {
    notifylist[notifylist.size] = "drone_exit";
  } else if(vehicle vehicle::is_killstreak() && vehicle.vehiclename == "pac_sentry") {
    notifylist[notifylist.size] = "leaving_control";
  } else {
    notifylist = utility::array_insert_array(notifylist, ["vehicle_owner_update", "driver_exit"], 0);
    data.var_2d20fe25f7bff212 = 1;
  }

  data thread function_128a23fa6602ee93(notifylist);
}

function function_ccb375d36091d5d6(data) {
  level endon(#"game_ended");
  data.victim endon(#"death");
  data.victim notify(#"buttonComboReplaced");
  waitframe();
}

function function_128a23fa6602ee93(notifylist) {
  self.victim endon(#"emp_cleared");
  self.victim notify(#"hash_d686e1f93c901e46");
  self.victim endon(#"hash_d686e1f93c901e46");
  driver = undefined;

  if(!self.var_2d20fe25f7bff212) {
    driver = self.victim.owner;
    driver endon(#"disconnect");
  }

  childthread function_3f158a07ed37b030();

  while(true) {
    if(!isDefined(self)) {
      break;
    }

    if(!isDefined(self.victim)) {
      break;
    }

    if(self.var_2d20fe25f7bff212 || self.victim.ispiloted) {
      if(self.var_2d20fe25f7bff212) {
        driver = vehicle_occupancy::get_driver(self.victim);

        if(isDefined(driver)) {
          childthread function_9084e811c4d63c10(self.victim, driver);
        }
      }

      if(isDefined(driver)) {
        shouldcontinue = function_218d982b531e00(driver, notifylist);

        if(!shouldcontinue) {
          break;
        }
      } else {
        waitframe();
      }

      continue;
    }

    wait 0.1;
  }
}

function function_218d982b531e00(driver, notifylist) {
  self.var_7b73c6ca5484bd94 = driver;
  self.var_7b73c6ca5484bd94 setclientomnvar("ui_emp_button_combo_show", 1);
  childthread function_d183c4fdb1a98cbc();
  childthread function_f05d5d7fa5c2de87(self.var_7b73c6ca5484bd94);
  childthread function_3e4ae1cf64f66600();
  msg = self.victim utility::waittill_any_in_array_return_no_endon_death(notifylist);

  if(isDefined(self.var_7b73c6ca5484bd94)) {
    function_9632b1f633b1ee9f(self);
  }

  if(msg == "death" || msg == "buttonComboSuccess" || msg == "buttonComboReplaced" || msg == "buttonComboEarlyExit") {
    return 0;
  }

  return 1;
}

function function_3e4ae1cf64f66600() {
  level utility::waittill_any("game_ended", "round_end_finished", "start_game_ended");
  self.victim notify(#"buttonComboEarlyExit");
}

function function_d183c4fdb1a98cbc() {
  maxduration = self.empdurationremaining;

  while(true) {
    percentageleft = self.empdurationremaining / 6;

    if(isDefined(self.var_7b73c6ca5484bd94)) {
      self.var_7b73c6ca5484bd94 setclientomnvar("ui_emp_button_combo_duration", percentageleft);
    }

    waitframe();
  }
}

function function_3f158a07ed37b030() {
  self.empdurationremaining = 6;

  while(self.empdurationremaining > 0) {
    self.empdurationremaining -= level.framedurationseconds;
    waitframe();
  }
}

function function_9084e811c4d63c10(vehicle, driver) {
  driver endon(#"disconnect");
  vehicle endon(#"death");
  driver utility::waittill_any("vehicle_seat_exit", "death", "killed_player");
  vehicle notify(#"driver_exit");
}

function function_68ebbeb6a8cb271e(data, time) {
  data.victim endon(#"death_or_disconnect");
  level endon(#"game_ended");
  data.victim utility::waittill_any_timeout(time, "emp_cleared", "buttonComboSuccess", "death", "player_killed_no_faux_death");
}

function function_f05d5d7fa5c2de87(driver) {
  self.victim notify(#"hash_1fb7f27da123c3dd");
  self.victim endon(#"hash_1fb7f27da123c3dd");
  driver endon(#"disconnect");

  while(true) {
    driver waittill(#"luinotifyserver", message, value);

    if(message == "button_combo_success" && value == 1) {
      self.victim notify(#"buttonComboSuccess");
      driver notify(#"ddos_ended_early");
      self.var_8c8d23ed7561af15 = 1;
    }

    waitframe();
  }
}

function apply_emp_struct(data, disablehud, var_24a10e3655301a95, var_91428b466152d050) {
  assert(isDefined(data), "<dev string:x24>");
  assert(isDefined(data.attacker), "<dev string:x45>");
  assert(isDefined(data.victim), "<dev string:x71>");

  if(isDefined(data.victim.perks["specialty_emp_immunity"])) {
    return;
  }

  assert(isDefined(data.objweapon), "<dev string:x9b>");
  assert(isweapon(data.objweapon), "<dev string:xc8>");
  var_c181611e37403668 = undefined;

  if(data.objweapon.var_25b0062cbe4d9c99 == #"emp_pulse") {
    var_c181611e37403668 = {};

    if(!isDefined(var_c181611e37403668.challengedata)) {
      var_c181611e37403668.challengedata = {};
    }

    var_c181611e37403668.challengedata.var_6a4ef82c9fb1fcf9 = [];
    var_c181611e37403668.superref = "super_emp_pulse";
    var_c181611e37403668.challengedata.var_6a4ef82c9fb1fcf9[var_c181611e37403668.challengedata.var_6a4ef82c9fb1fcf9.size] = #"hash_3b08d1916ccd4cda";
    data.inflictor = var_c181611e37403668;
  }

  if(!isDefined(data.damage)) {
    data.damage = 1;
  }

  if(!isDefined(data.meansofdeath)) {
    data.meansofdeath = "MOD_EXPLOSIVE";
  }

  if(!isDefined(data.point)) {
    data.point = (0, 0, 0);
  }

  if(!isDefined(data.direction_vec)) {
    data.direction_vec = (0, 0, 0);
  }

  if(!isDefined(data.modelname)) {
    data.modelname = 0;
  }

  if(!isDefined(data.partname)) {
    data.partname = "";
  }

  if(!isDefined(data.tagname)) {
    data.tagname = 0;
  }

  if(!isDefined(data.damageflags)) {
    data.damageflags = 0;
  }

  if(!isDefined(data.hitloc)) {
    data.hitloc = "none";
  }

  if(!isDefined(data.timeoffset)) {
    data.timeoffset = 0;
  }

  if(!isDefined(data.victim.empcount)) {
    data.victim.empcount = 0;
  }

  if(!isDefined(data.reason)) {
    data.reason = "DDOS";
  }

  data.victim.empcount++;
  data.victim notify(#"emp_started", data);

  if(isent(data.victim) && isPlayer(data.victim)) {
    data.victim thread function_affa5f8b70eecf8f(data, disablehud, var_24a10e3655301a95, var_91428b466152d050);
  }

  empstartcallback = function_8b41dd5fdf0e0f7a(data.victim);

  if(empstartcallback && data.reason == "DDOS") {
    data.victim thread[[empstartcallback]](data);
  }

  if(isDefined(data.victim.empapplycallback)) {
    data.victim thread[[data.victim.empapplycallback]](data);
  }

  var_524da505a73a6a91 = function_d1154318fbceb76d(data.victim);

  if(var_524da505a73a6a91 && data.reason == "AKILO_APEX_EMP") {
    data.victim thread[[var_524da505a73a6a91]](data);
  }

  if(isDefined(data.victim.ksempapplycallback)) {
    data.victim thread[[data.victim.ksempapplycallback]](data);
  }

  if(data.inflictor.var_7563c9e8d353ca9a) {
    data.attacker thread[[data.inflictor.var_7563c9e8d353ca9a]](data);
  }

  if(var_c181611e37403668) {
    if(isPlayer(data.victim)) {
      return;
    }

    var_d688e00f6cfaa9e5 = {
      #var_5d07cd20f83ad137: "super_emp_pulse", #var_36b1322197cbf723: var_c181611e37403668, #victim: data.victim, #attacker: data.attacker
    };
    callback::callback(#"hash_bc9881286e7ea276", var_d688e00f6cfaa9e5);
  }

  data.victim notify(#"emp_applied", data);
}

function remove_emp() {
  if(!isDefined(self.empcount)) {
    return;
  }

  self.empcount--;
  empremovecallback = function_70eff82dee3f66ec(self);

  if(empremovecallback) {
    self thread[[empremovecallback]]();
  }

  self notify(#"emp_removed");

  if(self.empcount == 0) {
    clear_emp(0);
  }
}

function clear_emp(fromdeath) {
  if(isDefined(self.empcount)) {
    self.empcount = undefined;

    if(isent(self) && isPlayer(self)) {
      thread function_ce8a6316af0250fd(istrue(fromdeath));
    } else if(isDefined(self.empclearcallback)) {
      self thread[[self.empclearcallback]](istrue(fromdeath));
    }

    self notify(#"emp_cleared");
  }
}

function allow_emp(status) {
  if(isPlayer(self)) {
    function_477e81408f2cabeb(status);
    return;
  }

  if(!isDefined(self.empnotallowed)) {
    self.empnotallowed = 0;
  }

  if(status) {
    assert(self.empnotallowed > 0, "<dev string:xfb>");
    self.empnotallowed--;
    return;
  }

  self.empnotallowed++;
}

function function_2270caa3506a92b3() {
  if(self.exploding) {
    return false;
  } else if(self.empnotallowed) {
    return false;
  }

  return true;
}

function can_be_empd() {
  if(isPlayer(self)) {
    return function_eefa2335318c809e();
  } else if(isagent(self)) {
    return function_ea32aecc2925fb09();
  } else if(self.exploding) {
    return 0;
  } else if(self.empnotallowed) {
    return 0;
  }

  return 1;
}

function is_empd() {
  return self.empcount > 0;
}

function emp_debuff_get_emp_count() {
  if(isDefined(self.empcount)) {
    return self.empcount;
  }

  return 0;
}

function set_apply_emp_callback(applycallback) {
  self.empapplycallback = applycallback;
}

function function_6e0986f750cd4259(applycallback) {
  self.var_524da505a73a6a91 = applycallback;
}

function function_d1154318fbceb76d(entity) {
  var_7237854e3be197ca = entity.var_524da505a73a6a91;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(entity && entity vehicle::is_vehicle() && !entity vehicle::is_husk()) {
    return &namespace_7482da0ef97c9b6::function_9bbdc002b60edf61;
  }
}

function set_start_emp_callback(startcallback) {
  self.empstartcallback = startcallback;
}

function function_8b41dd5fdf0e0f7a(entity) {
  var_7237854e3be197ca = entity.empstartcallback;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(entity && entity vehicle::is_vehicle() && !entity vehicle::is_husk()) {
    return &namespace_7482da0ef97c9b6::function_db08eeaa2751554b;
  }
}

function function_9d033e783cc3378(clearcallback) {
  self.empremovecallback = clearcallback;
}

function function_70eff82dee3f66ec(entity) {
  var_7237854e3be197ca = entity.empremovecallback;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(entity && entity vehicle::is_vehicle() && !entity vehicle::is_husk()) {
    return &namespace_7482da0ef97c9b6::function_32d24e4014fe2829;
  }
}

function set_clear_emp_callback(clearcallback) {
  self.empclearcallback = clearcallback;
}

function add_emp_ent(ent) {
  data = function_6c767178b34a28c2();
  id = ent getentitynumber();
  data.ents[id] = ent;
  return id;
}

function play_scramble(scramblelevel, isjammer) {
  if(isjammer) {
    function_23339a8a84d1fbd5(scramblelevel);
    return;
  }

  play_emp_scramble(scramblelevel);
}

function stop_scramble(scramblelevel, isjammer) {
  if(isjammer) {
    function_5fe901df82a4dc8b(scramblelevel);
    return;
  }

  stop_emp_scramble(scramblelevel);
}

function function_67d03d9afb12016d(scramblelevel, var_fddfd3341b09e1e9) {
  if(var_fddfd3341b09e1e9) {
    return (isDefined(self.var_91b62dd5b67835ca) && isDefined(self.var_91b62dd5b67835ca[scramblelevel]));
  }

  return isDefined(self.empscramblelevels) && isDefined(self.empscramblelevels[scramblelevel]);
}

function play_emp_scramble(scramblelevel, var_e3060be073913045) {
  if(scramblelevel == 0) {
    return;
  }

  if(!isDefined(self.empscramblelevels)) {
    self.empscramblelevels = [];
  }

  var_cdf1652d61c7ff64 = self.empscramblelevels[scramblelevel];

  if(!isDefined(var_cdf1652d61c7ff64)) {
    var_cdf1652d61c7ff64 = 0;
  }

  self.empscramblelevels[scramblelevel] = var_cdf1652d61c7ff64 + 1;
  _update_emp_scramble();

  if(var_e3060be073913045) {
    player::function_509b2945fa3a9b48(1, 1);
  }
}

function stop_emp_scramble(scramblelevel, var_4a8314a653e6e08) {
  if(scramblelevel == 0) {
    return;
  }

  if(!self.empscramblelevels[scramblelevel]) {
    return;
  }

  self.empscramblelevels[scramblelevel] -= 1;

  if(self.empscramblelevels[scramblelevel] == 0) {
    self.empscramblelevels[scramblelevel] = undefined;
  }

  _update_emp_scramble();

  if(var_4a8314a653e6e08) {
    player::function_509b2945fa3a9b48(0);
  }
}

function clear_emp_scramble() {
  self.empscramblelevels = [];
  _update_emp_scramble();

  if(isDefined(self.empclearcallback)) {
    self thread[[self.empclearcallback]](0);
  }

  self notify(#"hash_b9aa406df4ebc333");

  if(self.var_b0ba2077de866a7c) {
    self.var_b0ba2077de866a7c = 0;
    player::function_509b2945fa3a9b48(0);
  }
}

function private _update_emp_scramble() {
  highestlevel = 0;

  foreach(scramblelevel, _ in self.empscramblelevels) {
    if(scramblelevel > highestlevel) {
      highestlevel = scramblelevel;
    }
  }

  if(isPlayer(self)) {
    self setclientomnvar("ui_scrambler_strength", highestlevel);
  }
}

function private function_30ddcad19b4f39d7() {
  highestlevel = 0;

  foreach(scramblelevel, _ in self.var_91b62dd5b67835ca) {
    if(scramblelevel > highestlevel) {
      highestlevel = scramblelevel;
    }
  }

  self setclientomnvar("ui_jammer_strength", highestlevel);
}

function function_23339a8a84d1fbd5(scramblelevel) {
  if(scramblelevel == 0) {
    return;
  }

  if(!isDefined(self.var_91b62dd5b67835ca)) {
    self.var_91b62dd5b67835ca = [];
  }

  var_718caaba1a64a76b = self.var_91b62dd5b67835ca[scramblelevel];

  if(!isDefined(var_718caaba1a64a76b)) {
    var_718caaba1a64a76b = 0;
  }

  self.var_91b62dd5b67835ca[scramblelevel] = var_718caaba1a64a76b + 1;
  function_30ddcad19b4f39d7();
}

function function_5fe901df82a4dc8b(scramblelevel) {
  if(scramblelevel == 0) {
    return;
  }

  assert(isDefined(self.var_91b62dd5b67835ca), "<dev string:x130>");
  assert(isDefined(self.var_91b62dd5b67835ca[scramblelevel]), "<dev string:x162>");
  self.var_91b62dd5b67835ca[scramblelevel] -= 1;

  if(self.var_91b62dd5b67835ca[scramblelevel] == 0) {
    self.var_91b62dd5b67835ca[scramblelevel] = undefined;
  }

  function_30ddcad19b4f39d7();
}

function play_scramble_for_player_until_cleared(player, scramblelevel) {
  player play_emp_scramble(scramblelevel);
  utility::waittill_any("emp_cleared", "death");

  if(isDefined(player)) {
    player stop_emp_scramble(scramblelevel);
  }
}

function function_2eb2a0b9290e24a7(player, scramblelevel) {
  player play_emp_scramble(scramblelevel);
  utility::waittill_any("dronegun_emp_cleared", "death");

  if(isDefined(player)) {
    player stop_emp_scramble(scramblelevel);
  }
}

function private function_477e81408f2cabeb(status) {
  if(utility::issharedfuncdefined(#"emp", #"hash_24292c1f5df2e9dd")) {
    self[[utility::getsharedfunc(#"emp", #"hash_24292c1f5df2e9dd")]](status);
  }
}

function private _get_emp_count() {
  if(!isDefined(self.empcount)) {
    return 0;
  }

  return self.empcount;
}

function private function_eefa2335318c809e() {
  if(!player::isreallyalive()) {
    return false;
  }

  return !isDefined(self.perks["specialty_empimmune"]) && !isDefined(self.perks["specialty_emp_immunity"]);
}

function private function_ea32aecc2925fb09() {
  return player::isreallyalive();
}

function private function_affa5f8b70eecf8f(data, disablehud, var_24a10e3655301a95, var_91428b466152d050) {
  if(utility::issharedfuncdefined(#"emp", #"hash_1ffae9c7bf3f1bac")) {
    self[[utility::getsharedfunc(#"emp", #"hash_1ffae9c7bf3f1bac")]](data);
  }

  if(disablehud) {
    self setempjammed(1);
  } else if(var_91428b466152d050) {
    self setempjammed(0, 1);
  }

  self setscriptablepartstate(#"playeremp", #"on", 0);

  if(var_24a10e3655301a95) {
    val::set("emp", "killstreaks", 0);
    val::set("emp", "supers", 0);
  }
}

function private function_ce8a6316af0250fd(fromdeath) {
  self setempjammed(0);
  self setscriptablepartstate(#"playeremp", #"off", 0);

  if(!fromdeath) {
    val::reset_all("emp");
  }
}

function private function_d70dce8fc1b91b9a() {
  data = spawnStruct();
  level.emp = data;
  level.emp.ents = [];
}

function private function_6c767178b34a28c2() {
  if(!isDefined(level.emp)) {
    function_d70dce8fc1b91b9a();
  }

  return level.emp;
}

function emp_debuff_register(entity, applycallback, startcallback, clearcallback) {
  if(isDefined(applycallback)) {
    entity set_apply_emp_callback(applycallback);
  }

  if(isDefined(startcallback)) {
    entity set_start_emp_callback(startcallback);
  }

  if(isDefined(clearcallback)) {
    entity set_clear_emp_callback(clearcallback);
  }

  if(!isDefined(level.var_49399f27bf890a57)) {
    level.var_49399f27bf890a57 = [];
  }

  if(isDefined(entity)) {
    level.var_49399f27bf890a57[entity getentitynumber()] = entity;
  }
}

function emp_debuff_deregister(entity) {
  if(!isDefined(level.var_49399f27bf890a57)) {
    return;
  }

  if(!isDefined(entity)) {
    return;
  }

  entity set_apply_emp_callback(undefined);
  entity set_start_emp_callback(undefined);
  entity set_clear_emp_callback(undefined);
  entitynumber = entity getentitynumber();

  if(!isDefined(level.var_49399f27bf890a57[entitynumber])) {
    return;
  }

  level.var_49399f27bf890a57[entitynumber] = undefined;
}

function private function_6f38be1550255478(ents, optionalorigin, var_1f592e6215a3dc4d) {
  if(isDefined(optionalorigin)) {
    if(distancesquared(self.origin, optionalorigin) > var_1f592e6215a3dc4d) {
      return false;
    }
  }

  if(arraycontains(ents, self)) {
    return false;
  }

  return true;
}

function empdebuff_get_emp_ents(optionalorigin, optionalradius) {
  data = function_6c767178b34a28c2();
  radiussquared = undefined;

  if(isDefined(optionalradius)) {
    radiussquared = optionalradius * optionalradius;
  }

  ents = [];

  foreach(ent in data.ents) {
    if(isDefined(ent) && ent can_be_empd() && ent function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
      ents[ents.size] = ent;
    }
  }

  var_67c907dcd9d8feab = weapon::function_3aafcaf7ff6dea9e();

  foreach(mine in var_67c907dcd9d8feab) {
    if(isDefined(mine) && mine function_2270caa3506a92b3() && mine function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
      ents[ents.size] = mine;
    }
  }

  turrets = getEntArray("misc_turret", #classname);

  foreach(turret in turrets) {
    if(isDefined(turret) && turret function_2270caa3506a92b3() && turret function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
      ents[ents.size] = turret;
    }
  }

  if(isDefined(level.activekillstreaks)) {
    foreach(streak in level.activekillstreaks) {
      if(isDefined(streak) && streak function_2270caa3506a92b3() && streak function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = streak;
      }
    }
  }

  if(isDefined(level.vehicle)) {
    foreach(vehicles in level.vehicle.instances) {
      foreach(vehicle in vehicles) {
        if(isDefined(vehicle) && vehicle function_2270caa3506a92b3() && vehicle function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
          ents[ents.size] = vehicle;
        }
      }
    }
  }

  if(isDefined(level.trackers)) {
    foreach(tracker in level.trackers) {
      if(isDefined(tracker) && tracker function_2270caa3506a92b3() && tracker function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = tracker;
      }
    }
  }

  if(isDefined(level.var_49399f27bf890a57)) {
    foreach(equipment in level.var_49399f27bf890a57) {
      if(isDefined(equipment) && equipment function_2270caa3506a92b3() && equipment function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = equipment;
      }
    }
  }

  if(isDefined(level.var_47db1c47e5f5c1e3)) {
    foreach(drone in level.var_47db1c47e5f5c1e3) {
      if(isDefined(drone) && !drone.isdestroyed && drone function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = drone;
      }
    }
  }

  if(isDefined(level.var_ccf919fdf6fa4c06)) {
    foreach(object in level.var_ccf919fdf6fa4c06) {
      if(object function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = object;
      }
    }
  }

  if(isDefined(level.holdprop) && isDefined(level.var_df22daa69acc2d5) && isDefined(level.var_df22daa69acc2d5.chosenfortresses) && level.holdprop.canemp) {
    foreach(stronghold in level.var_df22daa69acc2d5.chosenfortresses) {
      if(isDefined(stronghold) && isDefined(stronghold.task) && isDefined(stronghold.task.holdpoint) && isDefined(stronghold.task.holdpoint.trigger) && stronghold.task.holdpoint.trigger function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = stronghold.task.holdpoint.trigger;
      }
    }
  }

  if(isDefined(level.agentarray)) {
    foreach(agent in level.agentarray) {
      if(isDefined(agent) && agent can_be_empd() && agent function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = agent;
      }
    }
  }

  if(level.var_5ee9a89b9f9b984b) {
    foreach(towerstruct in level.uavtowers) {
      if(isDefined(towerstruct) && isDefined(towerstruct.uav_station) && towerstruct.uav_station function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = towerstruct.uav_station;
      }
    }
  }

  if(level.var_c7c34c7053a29846 && isDefined(level.var_cbf6d7a94b0fdd62)) {
    if(isDefined(level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd)) {
      foreach(var_42f483d6f33f4bb7 in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
        if(!var_42f483d6f33f4bb7.b_occupied) {
          continue;
        }

        if(var_42f483d6f33f4bb7 function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
          ents[ents.size] = var_42f483d6f33f4bb7;
        }
      }
    }

    if(isDefined(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b)) {
      foreach(droneent in level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b) {
        if(droneent function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
          ents[ents.size] = droneent;
        }
      }
    }
  }

  if(level.var_c7c34c7053a29846 && utility::issharedfuncdefined(#"superredeploydronebeacon", #"hash_3dd4fa0f710a2eff")) {
    drones = [[utility::getsharedfunc(#"superredeploydronebeacon", #"hash_3dd4fa0f710a2eff")]]();
    assert(isDefined(drones));

    foreach(var_42f483d6f33f4bb7 in drones) {
      if(!isDefined(var_42f483d6f33f4bb7)) {
        continue;
      }

      if(!var_42f483d6f33f4bb7.b_occupied) {
        continue;
      }

      if(var_42f483d6f33f4bb7 function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = var_42f483d6f33f4bb7;
      }
    }
  }

  foreach(drone in level.package_airdrop.var_a98dfcb2ca5e95bf) {
    if(drone.var_92c7f6e9874d8adc && drone function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
      ents[ents.size] = drone;
    }
  }

  if(level.deployablekiosks.var_e253c9f921155d75) {
    foreach(buystation in level.deployablekiosks.buystations) {
      if(buystation function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = buystation;
      }
    }
  }

  if(level.var_2bf7293aea305a40) {
    foreach(drone in level.var_2bf7293aea305a40) {
      if(drone function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = drone;
      }
    }
  }

  if(isDefined(level.var_6b418d39b261a2dd)) {
    foreach(door in level.var_6b418d39b261a2dd) {
      if(door function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = door;
      }
    }
  }

  if(isDefined(level.var_9e705b380f86329)) {
    foreach(door in level.var_9e705b380f86329) {
      if(door function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = door;
      }
    }
  }

  if(isDefined(level.var_23141adfd483bfa9)) {
    foreach(object in level.var_23141adfd483bfa9) {
      if(object function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = object;
      }
    }
  }

  foreach(player in level.players) {
    if(!isPlayer(player) && player can_be_empd() && player function_6f38be1550255478(ents, optionalorigin, radiussquared)) {
      ents[ents.size] = player;
    }
  }

  return ents;
}

function function_8e7eab19cbf5630c(entity, empcallback, var_b113bf1e81d2c277) {
  entity set_apply_emp_callback(empcallback);
  entity set_clear_emp_callback(var_b113bf1e81d2c277);
  entity.var_94dbe7695ac27ed7 = 1;

  if(!isDefined(level.var_ccf919fdf6fa4c06)) {
    level.var_ccf919fdf6fa4c06 = [];
  }

  level.var_ccf919fdf6fa4c06[level.var_ccf919fdf6fa4c06.size] = entity;
}