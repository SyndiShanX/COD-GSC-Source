/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\playerhealth.gsc
***************************************/

#using script_10935834bdfafc78;
#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_26f5997b01261edd;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\analyticslog;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\damage;
#using scripts\mp\operator;
#using scripts\mp\playerhealth;

#namespace playerhealth;

function gethealthperframe() {
  var_f5df6bbd89fe1a2c = level.sharedfuncs[#"player"][#"getgametypehealthperframe"];

  if(isDefined(var_f5df6bbd89fe1a2c)) {
    healthperframe = self[[var_f5df6bbd89fe1a2c]]();
  } else if(isDefined(self.perks["specialty_regenfaster"]) && isDefined(level.regenfasterhealthmod)) {
    healthperframe *= level.regenfasterhealthmod;
  } else if(isDefined(level.regenhealthaddfunc)) {
    healthperframe = [[level.regenhealthaddfunc]](healthperframe);
  } else {
    healthperframe = level.var_6c2d489f9cc9f171;
  }

  if(isDefined(self.callbacks[#"hash_6a8a551945faab9"]) || isDefined(level.callbacks[#"hash_6a8a551945faab9"])) {
    callbackparams = {
      #var_2b32a8de075bfd54: 1
    };
    callback::callback(#"hash_6a8a551945faab9", callbackparams);
    healthperframe *= callbackparams.var_2b32a8de075bfd54;
  }

  foreach(func in level.var_193330891de44648) {
    var_179405d3d055edbb = self[[func]](healthperframe);

    if(isDefined(var_179405d3d055edbb)) {
      healthperframe *= var_179405d3d055edbb;
    }
  }

  assert(level.var_6a872024f536a219 * 0.05 == level.var_6c2d489f9cc9f171, "<dev string:x24>");
  var_5f8f0145ec31566b = getdvarint(@ "hash_9e41eb34980a2301", 0);

  if(var_5f8f0145ec31566b) {
    print(gettime() + "<dev string:x7e>" + self getentitynumber() + "<dev string:x7e>" + self.name + "<dev string:x80>" + healthperframe);
  }

  return healthperframe;
}

function function_dad947b5395370a9(var_e670ea7ee3e2c5b3) {
  var_fa68c3662d6e7eb6 = function_b2900ab8be3b86ba(var_e670ea7ee3e2c5b3.naturalheal);

  if(var_fa68c3662d6e7eb6 < 1) {
    var_6abcbf9c7f325c85 = minint(self.maxhealth, int(function_818fe7b2394cad59() * var_fa68c3662d6e7eb6));
  } else {
    var_6abcbf9c7f325c85 = self.maxhealth;
  }

  if(isDefined(var_e670ea7ee3e2c5b3.options.amount)) {
    var_6abcbf9c7f325c85 = minint(var_6abcbf9c7f325c85, self.health + var_e670ea7ee3e2c5b3.options.amount - var_e670ea7ee3e2c5b3.amounthealed);
  }

  return var_6abcbf9c7f325c85;
}

function function_b2900ab8be3b86ba(naturalheal) {
  if(naturalheal) {
    return (self.var_fa68c3662d6e7eb6 ?? level.var_95f549187374781d ?? 1);
  }

  return true;
}

function function_b1147c0ebe8a1da4() {
  result = self.health;

  foreach(var_e670ea7ee3e2c5b3 in self.playerhealth.var_131871ccafb08a3e) {
    var_5fc006a5e7de01d9 = function_dad947b5395370a9(var_e670ea7ee3e2c5b3) - self.health;
    result += var_5fc006a5e7de01d9;
  }

  return result;
}

function private function_8e01852aacc4a944() {
  assert(isPlayer(self));
  var_df19a43f18b9ce5c = 0;

  if(!isDefined(self.var_20856856a4b63054)) {
    return var_df19a43f18b9ce5c;
  }

  if(level.gamemodebundle.var_299489b0e05c5de1) {
    buff = 0;
    var_b0b221386201af00 = 0;

    foreach(mod in self.var_20856856a4b63054) {
      if(mod > buff) {
        buff = mod;
        continue;
      }

      if(mod < var_b0b221386201af00) {
        var_b0b221386201af00 = mod;
      }
    }

    var_df19a43f18b9ce5c = buff + var_b0b221386201af00;
  } else {
    foreach(mod in self.var_20856856a4b63054) {
      var_df19a43f18b9ce5c += mod;
    }

    var_5f8f0145ec31566b = getdvarint(@ "hash_9e41eb34980a2301", 0);

    if(var_5f8f0145ec31566b) {
      print(gettime() + "<dev string:x7e>" + self getentitynumber() + "<dev string:x7e>" + self.name + "<dev string:xb6>" + var_df19a43f18b9ce5c);
    }
  }

  return var_df19a43f18b9ce5c;
}

function function_77704251ecdece64(var_50d23e5838bd6be8) {
  var_48243cfe0bb2061e = level.var_ba41819faeaed85c ?? 5000;
  var_2fb3f07a31e3c9dc = function_97e22750fdd64dee(var_48243cfe0bb2061e);
  var_a707c89155190f49 = function_5a3fa7a8e145d81();
  var_2fb3f07a31e3c9dc += var_a707c89155190f49 * 1000;

  if(isDefined(var_50d23e5838bd6be8)) {
    var_10e9e1fdbbd10ab0 = gettime();
    var_10e9e1fdbbd10ab0 -= var_50d23e5838bd6be8;
    var_2fb3f07a31e3c9dc -= var_10e9e1fdbbd10ab0;
  }

  var_5f8f0145ec31566b = getdvarint(@ "hash_9e41eb34980a2301", 0);

  if(var_5f8f0145ec31566b) {
    print(gettime() + "<dev string:x7e>" + self getentitynumber() + "<dev string:x7e>" + self.name + "<dev string:xe4>" + var_2fb3f07a31e3c9dc);
  }

  return max(var_2fb3f07a31e3c9dc, 0);
}

function private function_5a3fa7a8e145d81() {
  assert(isPlayer(self));

  if(!isDefined(self.var_20700df5a59aee1)) {
    return 0;
  }

  var_458586d8905cc7b6 = 0;

  foreach(delay in self.var_20700df5a59aee1) {
    var_458586d8905cc7b6 += delay;
  }

  return var_458586d8905cc7b6;
}

function private function_b42dc3fb4bfbeb97() {
  self endon(#"death_or_disconnect", #"enter_live_ragdoll");

  while(true) {
    self waittill(#"damage", idamage, eattacker, vhitdir, vpoint, smeansofdeath);

    if(isDefined(level.var_b63e67e000417e97) && !self[[level.var_b63e67e000417e97]](idamage, eattacker, vhitdir, vpoint, smeansofdeath)) {
      continue;
    }

    if(isDefined(level.var_a7ab4a7d847b718a) && (!isbrgamemode() || idamage > 1)) {
      self notify(level.var_a7ab4a7d847b718a);
    }

    var_5f8f0145ec31566b = getdvarint(@ "hash_9e41eb34980a2301", 0);

    if(var_5f8f0145ec31566b) {
      if(isDefined(idamage)) {
        print(gettime() + "<dev string:x7e>" + self getentitynumber() + "<dev string:x7e>" + self.name + "<dev string:x108>" + idamage);
      }
    }

    thread naturalhealthregen(smeansofdeath);
  }
}

function private healovertime(var_c9665e209413ca28, forcedregen = 0, naturalheal = 1, var_ac2192c213bb9582 = 1, options) {
  if(!player::isreallyalive() || self.var_f180f5a67f79ba56) {
    return;
  }

  naturalheal = naturalheal && !self.var_6dbd23fe2dd5b33b && !self.laststandhealisactive;

  if(naturalheal && function_3fa16e4cf5dd0028()) {
    return;
  }

  var_5f8f0145ec31566b = getdvarint(@ "hash_9e41eb34980a2301", 0);

  if(var_5f8f0145ec31566b) {
    print(gettime() + "<dev string:x7e>" + self getentitynumber() + "<dev string:x7e>" + self.name + "<dev string:x12a>");
  }

  if(isDefined(self.perks["specialty_survivor"]) && !self.healthregendisabled) {
    namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_survivor");
  }

  if(!isDefined(self.playerhealth)) {
    self.playerhealth = {};
  }

  if(!isDefined(self.playerhealth.var_131871ccafb08a3e)) {
    self.playerhealth.var_131871ccafb08a3e = [];
  }

  healing = {
    #options: options, #var_ac2192c213bb9582: var_ac2192c213bb9582, #naturalheal: naturalheal, #forcedregen: forcedregen, #var_c9665e209413ca28: var_c9665e209413ca28, #amounthealed: 0, #starttime: gettime()
  };
  self.playerhealth.var_131871ccafb08a3e[self.playerhealth.var_131871ccafb08a3e.size] = healing;

  if(options.var_a979d89e08fec370) {
    self setclientomnvar("ui_perk_sprint_health_regen_state", 2);
  }

  var_88538c6812fb6832 = istrue(self.adrenalinepoweractive);
  starthealth = self.health;

  if(level.gamemodebundle.var_e60b353ab6286751) {
    thread damage_effects::function_7f61c7c682c86d02(gethealthperframe(), 1, 1);
  }

  function_31abb52ed9183752(healing, var_c9665e209413ca28, forcedregen, naturalheal, var_ac2192c213bb9582, options);

  if(!self) {
    return;
  }

  self.playerhealth.var_131871ccafb08a3e = arrayremove(self.playerhealth.var_131871ccafb08a3e, healing);

  if(self.playerhealth.var_131871ccafb08a3e.size == 0) {
    self.playerhealth.var_131871ccafb08a3e = undefined;
  }

  if(isDefined(self.var_2fa0b0aec130a5f1)) {
    self thread[[level.sharedfuncs[#"super_med_box"][#"hash_99bbb77633bdc9e1"]]]();
  }

  if(options.var_a979d89e08fec370) {
    self setclientomnvar("ui_perk_sprint_health_regen_state", 1);
  }

  if(self.health >= self.maxhealth) {
    onfullhealth(starthealth, naturalheal, var_88538c6812fb6832, options);
    function_7d6457fb2e45f88c();
    function_422b3e88b85c7745();
  }
}

function private function_31abb52ed9183752(var_e670ea7ee3e2c5b3, var_c9665e209413ca28, forcedregen, naturalheal, var_ac2192c213bb9582, options) {
  if(var_c9665e209413ca28) {
    self notify(hashcat(var_c9665e209413ca28, "_healOverTimeThink"));
    self endon(hashcat(var_c9665e209413ca28, "_healOverTimeThink"));
  }

  self endon(#"death_or_disconnect", #"enter_live_ragdoll");
  var_f863ff75e2b4ee91 = level.var_a7ab4a7d847b718a ?? #"damage";
  self endon(var_f863ff75e2b4ee91);
  level endon(#"game_ended");
  var_439ca48303e61b5f = 0;

  if(isDefined(level.sharedfuncs[#"bodysize"][#"hash_72910efb9e693a00"])) {
    var_ac2192c213bb9582 *= self[[level.sharedfuncs[#"bodysize"][#"hash_72910efb9e693a00"]]]().var_bb5d9d1ec973934f;
  }

  if(!isDefined(self.var_e6a8138052022574)) {
    self.var_e6a8138052022574 = 1;
  }

  var_6abcbf9c7f325c85 = function_dad947b5395370a9(var_e670ea7ee3e2c5b3);
  var_d5a27e324027f015 = function_d5a27e324027f015(var_6abcbf9c7f325c85, naturalheal);
  var_57d7450ef7a9c202 = isDefined(level.sharedfuncs[#"hash_f7be48f2e58d126d"][#"hash_bc96117656a280bf"]) && self[[level.sharedfuncs[#"hash_f7be48f2e58d126d"][#"hash_bc96117656a280bf"]]]();

  if(var_d5a27e324027f015 && !var_57d7450ef7a9c202) {
    damage_effects::function_c0599ac395bb08c4();
  }

  while(var_d5a27e324027f015) {
    function_3331e0ef96880808(forcedregen);
    var_439ca48303e61b5f += gethealthperframe() * var_ac2192c213bb9582 * self.var_e6a8138052022574;
    self.maxhealth = self.maxhealth;
    newhealth = int(clamp(var_439ca48303e61b5f + self.health, 0, var_6abcbf9c7f325c85));
    var_508b5c18a024d = newhealth - self.health;

    if(var_508b5c18a024d > 0) {
      self.health = newhealth;
      var_e670ea7ee3e2c5b3.amounthealed += var_508b5c18a024d;
    }

    if(getdvarint(@ "hash_f09f3ba5747529dc", 0)) {
      iprintln(self.name + "<dev string:x147>" + self.health);
    }

    function_a07d939efcfb8cf3(var_508b5c18a024d);
    var_439ca48303e61b5f %= 1;

    if(!var_57d7450ef7a9c202) {
      function_7d6457fb2e45f88c();
      function_422b3e88b85c7745();
    }

    wait 0.05;
    var_6abcbf9c7f325c85 = function_dad947b5395370a9(var_e670ea7ee3e2c5b3);
    var_d5a27e324027f015 = function_d5a27e324027f015(var_6abcbf9c7f325c85, naturalheal);
  }
}

function init() {
  level.var_ba41819faeaed85c = getmatchrulesdata("commonOption", "healthRegen") * getmatchrulesdata("commonOption", "healthRegenMultiplier") * 1000;
  level.healthregendisabled = level.var_ba41819faeaed85c <= 0;
  level.playerhealth_regularregendelay = level.var_ba41819faeaed85c;

  if(!isDefined(level.var_95f549187374781d)) {
    level.var_95f549187374781d = level.gametypebundle.var_1a4d63fee7069f3d;
  }

  if(isusingmatchrulesdata()) {
    level.var_df984a778b312c7f = getmatchrulesdata("commonOption", "deathsDoorEnterPct");
    level.var_b487d47112fa93d = getmatchrulesdata("commonOption", "deathsDoorExitPct");
  } else {
    level.var_df984a778b312c7f = dvars::getoverridedvarfloatexceptmatchrulesvalues(dvars::function_1165fde71640a2d1("deathsDoorEnterPct"), @ "hash_e4f93d764d11874d");
    level.var_b487d47112fa93d = dvars::getoverridedvarfloatexceptmatchrulesvalues(dvars::function_1165fde71640a2d1("deathsDoorExitPct"), @ "hash_b84edc242cc61abf");
  }

  if(!isDefined(level.var_6a872024f536a219)) {
    function_c3d7b8dc910dfe1a(40);
  }

  callback::add(#"player_spawned", &onplayerspawned);
  namespace_6a2c362dcd1562bc::init();
}

function init_playerhealth() {
  if(!isDefined(level.var_6a872024f536a219)) {
    function_c3d7b8dc910dfe1a(40);
  }

  setdevdvarifuninitialized(@ "hash_9e41eb34980a2301", 0);
}

function private function_a07d939efcfb8cf3(var_508b5c18a024d) {
  foreach(callback in self.var_5a3853b4d19d0ad9) {
    self[[callback]](var_508b5c18a024d);
  }
}

function private onplayerspawned(params) {
  thread manageplayerregen();
  self visionsetthermalforplayer(game["thermal_vision"]);
  namespace_6a2c362dcd1562bc::function_fc7e72915acaa801();
  damage_effects::function_a9ae7b1d997859e9();

  if(isbrgamemode()) {
    foreach(squadmate in teams::getteamdata(self.team, "players")) {
      if(squadmate != self) {
        function_5db69f9bfcfb4989(squadmate);
      }
    }
  }
}

function private function_5db69f9bfcfb4989(squadmate) {
  function_8b3862fe2f0a24e1(squadmate, squadmate.var_dc25f38845adc28a ?? 0);
}

function private function_cfa438ee37420701() {
  thread function_69c47baa4505986();
}

function private function_a739e1b00a171073() {
  if(isDefined(self.var_feac7068b038689e)) {
    self[[self.var_feac7068b038689e]]();
  }
}

function private function_3331e0ef96880808(forcedregen) {
  if(isDefined(self.var_1df4cb162da5b972)) {
    self[[self.var_1df4cb162da5b972]]();
  }

  if(isDefined(self.var_a5d6f4ed935e5707) && !forcedregen && self.health != self.maxhealth) {
    self[[self.var_a5d6f4ed935e5707]]();
  }
}

function player_health_debug() {
  if(getdvarint(@ "nodebug", 0) >= 1) {
    return;
  }

  self endon(#"disconnect");
  self.debughealthhud = {
    #active: 0, #var_6b3b2438ea4b7672: []
  };

  while(isDefined(self)) {
    if(getdvarint(@ "player_debughealth") && !self.debughealthhud.active) {
      thread function_cf07a7845ceae069();
      self.debughealthhud.active = 1;
    }

    if(!getdvarint(@ "player_debughealth") && self.debughealthhud.active) {
      self notify(#"hash_ab96dcf28a4c5ec8");

      foreach(hudelm in self.debughealthhud.var_6b3b2438ea4b7672) {
        self.debughealthhud.var_6b3b2438ea4b7672 = arrayremove(self.debughealthhud.var_6b3b2438ea4b7672, hudelm);
        hudelm destroy();
      }

      self.debughealthhud.active = 0;
    }

    waitframe();
  }
}

function function_cf07a7845ceae069() {
  self endon(#"hash_ab96dcf28a4c5ec8");
  function_721cef0ad966605d("<dev string:x150>");
  function_721cef0ad966605d("<dev string:x157>");
  function_721cef0ad966605d("<dev string:x15d>");

  while(true) {
    waittillframeend();

    if(utility::damageflag(2)) {
      color = (1, 0, 0);
    } else {
      color = (0, 1, 0);
    }

    self.debughealthhud.var_6b3b2438ea4b7672["<dev string:x150>"] setvalue(self.health);
    self.debughealthhud.var_6b3b2438ea4b7672["<dev string:x150>"].color = color;
    self.debughealthhud.var_6b3b2438ea4b7672["<dev string:x157>"] setvalue(self.poise);
    self.debughealthhud.var_6b3b2438ea4b7672["<dev string:x157>"].color = (0, 0, 1);

    if(isalive(self)) {
      if(utility::damageflag(2)) {
        if(utility::damageflag(1)) {
          deathshieldtime = getdeathsshieldduration();
          self.debughealthhud.var_6b3b2438ea4b7672["<dev string:x15d>"] setdevtext("<dev string:x168>" + string(deathshieldtime) + "<dev string:x189>");
          self.debughealthhud.var_6b3b2438ea4b7672["<dev string:x15d>"].color = (0, 1, 0);
        } else {
          deathsdoortime = getdeathsdoorduration();
          self.debughealthhud.var_6b3b2438ea4b7672["<dev string:x15d>"] setdevtext("<dev string:x192>" + string(deathsdoortime) + "<dev string:x189>");
          self.debughealthhud.var_6b3b2438ea4b7672["<dev string:x15d>"].color = (1, 0, 0);
        }
      } else {
        self.debughealthhud.var_6b3b2438ea4b7672["<dev string:x15d>"] setdevtext("<dev string:x1af>");
      }
    } else {
      self.debughealthhud.var_6b3b2438ea4b7672["<dev string:x15d>"] setdevtext("<dev string:x1af>");
    }

    waitframe();
  }
}

function function_721cef0ad966605d(id) {
  ybase = 10;
  rowspacing = 15;
  yoffset = self.debughealthhud.var_6b3b2438ea4b7672.size * rowspacing;
  hudelm = newclienthudelem(self);
  hudelm.sort = 10;
  hudelm.x = 85;
  hudelm.y = ybase + yoffset * self.debughealthhud.var_6b3b2438ea4b7672.size;
  hudelm.fontscale = 1;
  hudelm.alignx = "<dev string:x1b0>";
  hudelm.aligny = "<dev string:x1b5>";
  hudelm.horzalign = "<dev string:x1b9>";
  hudelm.vertalign = "<dev string:x1b9>";
  hudelm.sort = 1;
  self.debughealthhud.var_6b3b2438ea4b7672[id] = hudelm;
}

function private function_912c894c9ada9991(var_6847c7313f966b3f, var_51a1aac9691a80d7) {
  level endon(#"game_ended");
  self notify(hashcat(var_6847c7313f966b3f, "_regenDelayTimeoutThread"));
  self endon(hashcat(var_6847c7313f966b3f, "_regenDelayTimeoutThread"));
  utility::waittill_any_timeout(var_51a1aac9691a80d7 * 0.001, "death_or_disconnect");
  function_c690215778ca5c25(var_6847c7313f966b3f);
}

function function_e32a83bf4c298600(var_c9665e209413ca28, var_ac2192c213bb9582, options) {
  self notify(#"force_regeneration");
  thread healovertime(var_c9665e209413ca28, 1, 0, var_ac2192c213bb9582, options);
}

function private regenmodifiertimeoutthread(var_6847c7313f966b3f, var_51a1aac9691a80d7) {
  level endon(#"game_ended");
  self notify(hashcat(var_6847c7313f966b3f, "_regenModifierTimeoutThread"));
  self endon(hashcat(var_6847c7313f966b3f, "_regenModifierTimeoutThread"));
  utility::waittill_any_timeout(var_51a1aac9691a80d7 * 0.001, "death_or_disconnect");
  function_b1fb4d148779580e(var_6847c7313f966b3f);
}

function function_d7d82c8b22e0a4fe(var_3605f07a4a862405) {
  assert(isDefined(var_3605f07a4a862405), "<dev string:x1c4>");

  if(!isDefined(level.var_193330891de44648)) {
    level.var_193330891de44648 = [];
  }

  level.var_193330891de44648[level.var_193330891de44648.size] = var_3605f07a4a862405;
}

function function_bdfdee3e2bcb10d8(callbackfunc) {
  if(!isDefined(self.var_5a3853b4d19d0ad9)) {
    self.var_5a3853b4d19d0ad9 = [];
  }

  if(!arraycontains(self.var_5a3853b4d19d0ad9, callbackfunc)) {
    if(!isDefined(self.var_5a3853b4d19d0ad9)) {
      self.var_5a3853b4d19d0ad9 = [];
    }

    self.var_5a3853b4d19d0ad9[self.var_5a3853b4d19d0ad9.size] = callbackfunc;
  }
}

function function_10c1119ceda4e777(var_3605f07a4a862405) {
  assert(isDefined(var_3605f07a4a862405), "<dev string:x1c4>");

  if(!isDefined(level.var_193330891de44648)) {
    level.var_193330891de44648 = [];
  }

  foreach(func in level.var_193330891de44648) {
    if(func == var_3605f07a4a862405) {
      level.var_193330891de44648 = arrayremove(level.var_193330891de44648, var_3605f07a4a862405);
    }
  }
}

function function_bb4ad93e7c8b503(callbackfunc) {
  var_30c7395425e5489 = function_f02c63b99c9614c9(self.var_5a3853b4d19d0ad9 ?? [], callbackfunc);

  if(isDefined(var_30c7395425e5489)) {
    self.var_5a3853b4d19d0ad9[var_30c7395425e5489] = undefined;
  }
}

function function_97e22750fdd64dee(var_b9d2b1b4bad64970) {
  if(utility::issharedfuncdefined(#"bodysize", #"hash_72910efb9e693a00")) {
    config = utility::callsharedfunc(#"bodysize", #"hash_72910efb9e693a00");
    var_b9d2b1b4bad64970 = int(ceil(var_b9d2b1b4bad64970 * config.var_6d321de612251a12));
  }

  var_9324e0a9dd513ad3 = var_b9d2b1b4bad64970;

  if(!isDefined(self.regendelayspeed)) {
    self.regendelayspeed = 1;
  }

  if(isDefined(level.regendelayspeedfunc)) {
    self.regendelayspeed = [[level.regendelayspeedfunc]](self.regendelayspeed);

    var_5f8f0145ec31566b = getdvarint(@ "hash_9e41eb34980a2301", 0);

    if(var_5f8f0145ec31566b) {
      print(gettime() + "<dev string:x7e>" + self getentitynumber() + "<dev string:x7e>" + self.name + "<dev string:x21e>" + self.regendelayspeed);
    }
  }

  if(isDefined(self.var_dd77805de9dcde7d)) {
    var_b9d2b1b4bad64970 = self.var_dd77805de9dcde7d * 1000;
    var_c11c01e620a7eebb = level.gamemodebundle.var_a3629526fb6c00e1 ?? 0;
    regenscalar = max(2 - function_8e01852aacc4a944() - self.regendelayspeed, var_c11c01e620a7eebb);
    var_b9d2b1b4bad64970 *= regenscalar;
  } else if(isDefined(self.var_2fa0b0aec130a5f1)) {
    var_b9d2b1b4bad64970 = ceil(var_9324e0a9dd513ad3 * self.var_2fa0b0aec130a5f1);
  } else if(isDefined(self.var_6766e63f66e2b11c)) {
    var_b9d2b1b4bad64970 = ceil(var_9324e0a9dd513ad3 * self.var_6766e63f66e2b11c);
  } else if(isDefined(self.var_25bf7beec81510cb)) {
    var_b9d2b1b4bad64970 = ceil(var_9324e0a9dd513ad3 * self.var_25bf7beec81510cb);
  } else {
    var_c11c01e620a7eebb = level.gamemodebundle.var_a3629526fb6c00e1 ?? 0;
    regenscalar = max(2 - function_8e01852aacc4a944() - self.regendelayspeed, var_c11c01e620a7eebb);

    if(isDefined(level.var_845b45f01d427c37) && isDefined(self.perks["specialty_elasomer_pads"])) {
      regenscalar *= level.var_845b45f01d427c37;
    }

    if(isDefined(level.var_ba41819faeaed85c)) {
      var_b9d2b1b4bad64970 = ceil(level.var_ba41819faeaed85c * regenscalar);
    } else if(isDefined(self.gs.healthregendelay)) {
      var_b9d2b1b4bad64970 = self.gs.healthregendelay * 1000 * regenscalar;
    } else {
      var_b9d2b1b4bad64970 = ceil(5000 * regenscalar);
    }

    if(getdvarint(@ "scr_override_health_regen_delay_ms", -1) > 0) {
      regendelayoverride = getdvarint(@ "scr_override_health_regen_delay_ms", -1);
      var_b9d2b1b4bad64970 = ceil(regendelayoverride * regenscalar);
    }

    if(!isDefined(self.var_6e8d4ecf936120c)) {
      self.var_6e8d4ecf936120c = 1;
    }

    var_b9d2b1b4bad64970 *= self.var_6e8d4ecf936120c;

    if(isDefined(self.var_2dee1a7166e0cdae)) {
      var_b9d2b1b4bad64970 *= self.var_2dee1a7166e0cdae;
    }
  }

  return var_b9d2b1b4bad64970;
}

function function_c3d7b8dc910dfe1a(var_6a872024f536a219) {
  level.var_6a872024f536a219 = var_6a872024f536a219;
  level.var_6c2d489f9cc9f171 = var_6a872024f536a219 * 0.05;
}

function private function_6138636f20e23f2e() {
  if(isDefined(self.var_2fa0b0aec130a5f1)) {
    if(!self.var_34ef1f0b170c89ce) {
      self thread[[level.sharedfuncs[#"super_med_box"][#"hash_99bbb77633bdc9e1"]]]();
      self thread[[level.sharedfuncs[#"super_med_box"][#"hash_215504b71852c2e7"]]]();
    } else {
      self thread[[level.sharedfuncs[#"super_med_box"][#"hash_215504b71852c2e7"]]]();
    }
  } else if(isDefined(self.medboxhealed)) {
    self thread[[level.sharedfuncs[#"super_med_box"][#"hash_99bbb77633bdc9e1"]]]();
  }

  var_5f8f0145ec31566b = getdvarint(@ "hash_9e41eb34980a2301", 0);

  if(var_5f8f0145ec31566b) {
    print(gettime() + "<dev string:x7e>" + self getentitynumber() + "<dev string:x7e>" + self.name + "<dev string:x25e>");
  }

  while(self.healthregendisabled || !val::get("health_regen") || self.var_d70dae05b0831219) {
    waitframe();
  }

  self.var_ff0ca47e67c7854b = gettime();
  thread function_69c47baa4505986();
}

function private function_8b3862fe2f0a24e1(player, var_dc25f38845adc28a) {
  if(!isDefined(player) || !isDefined(var_dc25f38845adc28a)) {
    return;
  }

  squadindex = player.sessionuimemberindex;

  if(squadindex == -1) {
    squadindex = player.var_64f4581741c21af7;
  }

  if(!isDefined(squadindex)) {
    return;
  }

  defaultmaxhealth = level.var_c5f79b69dee05dec;

  if(!isDefined(defaultmaxhealth) || abs(defaultmaxhealth) < 0.0001) {
    defaultmaxhealth = 1;
  }

  var_b803e97722b6ed19 = clamp(var_dc25f38845adc28a / defaultmaxhealth, 0, 1);
  teammates = teams::getteamdata(player.team, "players");

  foreach(teammate in teammates) {
    teammate setclientomnvar("ui_temp_health_ratio_squad_index_" + squadindex, var_b803e97722b6ed19);
  }
}

function function_ed81022bf9702b0a(player, var_dc25f38845adc28a) {
  if(!getdvarint(@ "hash_dc32c11f3de5ca09", 1)) {
    return;
  }

  if(var_dc25f38845adc28a <= 0) {
    return;
  }

  if(!level.var_c5f79b69dee05dec) {
    damage::function_e91c31c1d200656d(&function_258a7fdb81b318ba);
    damage::function_6d459163ecf4555d(&function_fa70864c4a05297a);
  }

  if(!isDefined(level.var_c5f79b69dee05dec)) {
    level.var_c5f79b69dee05dec = player.maxhealth;
  }

  if(player.var_dc25f38845adc28a >= var_dc25f38845adc28a) {
    return;
  }

  if(!player.var_dc25f38845adc28a) {
    player callback::add(#"player_damaged", &function_de998ef7ce15542);
  }

  player.maxhealth = level.var_c5f79b69dee05dec + var_dc25f38845adc28a;
  player.var_dc25f38845adc28a = var_dc25f38845adc28a;
  player setclientomnvar("ui_br_player_temp_health", int(floor(var_dc25f38845adc28a)));
  player setclientomnvar("ui_br_player_max_temp_health", int(floor(var_dc25f38845adc28a)));

  if(isbrgamemode()) {
    function_8b3862fe2f0a24e1(player, var_dc25f38845adc28a);
  }
}

function private function_fa70864c4a05297a(params) {
  if(!params.victim.var_dc25f38845adc28a) {
    return params.idflags;
  }

  return params.idflags | 134217728;
}

function private function_258a7fdb81b318ba(hittype, params) {
  if(hittype != "standard") {
    return;
  }

  if(!params.victim.var_dc25f38845adc28a) {
    return;
  }

  return "hittemphealth";
}

function function_de998ef7ce15542(params) {
  self.var_dc25f38845adc28a -= params.idamage;
  self setclientomnvar("ui_br_player_temp_health", int(floor(max(self.var_dc25f38845adc28a, 0))));

  if(isbrgamemode()) {
    function_8b3862fe2f0a24e1(self, self.var_dc25f38845adc28a);
  }

  if(self.var_dc25f38845adc28a <= 0) {
    self.var_dc25f38845adc28a = undefined;
    self.maxhealth = level.var_c5f79b69dee05dec;
    callback::remove(#"player_damaged", &function_de998ef7ce15542);
    self setclientomnvar("ui_br_player_max_temp_health", 0);
    return;
  }

  self.maxhealth -= min(self.maxhealth - 1, params.idamage);
}

function function_2e811cdf4da0ed04(var_6847c7313f966b3f, var_c636c7b82f91692e, var_90a4457ecdccb37) {
  var_6847c7313f966b3f = getxhash(var_6847c7313f966b3f);
  result = function_de992c905ef699ed(var_6847c7313f966b3f, var_c636c7b82f91692e);

  if(isDefined(var_90a4457ecdccb37)) {
    thread function_912c894c9ada9991(var_6847c7313f966b3f, var_90a4457ecdccb37);
  }

  return result;
}

function private function_de992c905ef699ed(var_6847c7313f966b3f, var_c636c7b82f91692e) {
  assert(isDefined(var_6847c7313f966b3f));
  assert(isfloat(var_c636c7b82f91692e));
  assert(isPlayer(self));

  if(!isDefined(self.var_20700df5a59aee1)) {
    self.var_20700df5a59aee1 = [];
  }

  if(isDefined(self.var_20700df5a59aee1[var_6847c7313f966b3f])) {
    return false;
  }

  self.var_20700df5a59aee1[var_6847c7313f966b3f] = var_c636c7b82f91692e;
  function_cfa438ee37420701();
  return true;
}

function function_fd91e6d94cab77e7(var_6847c7313f966b3f, var_3fb8036bd24c0c51, var_90a4457ecdccb37) {
  var_6847c7313f966b3f = getxhash(var_6847c7313f966b3f);
  result = function_1c09d41102918c3e(var_6847c7313f966b3f, var_3fb8036bd24c0c51);

  if(isDefined(var_90a4457ecdccb37)) {
    thread regenmodifiertimeoutthread(var_6847c7313f966b3f, var_90a4457ecdccb37);
  }

  return result;
}

function private function_1c09d41102918c3e(var_6847c7313f966b3f, var_3fb8036bd24c0c51) {
  assert(isDefined(var_6847c7313f966b3f));
  assert(isfloat(var_3fb8036bd24c0c51));
  assert(isPlayer(self));

  if(!isDefined(self.var_20856856a4b63054)) {
    self.var_20856856a4b63054 = [];
  }

  if(isDefined(self.var_20856856a4b63054[var_6847c7313f966b3f])) {
    return false;
  } else {
    self.var_20856856a4b63054[var_6847c7313f966b3f] = var_3fb8036bd24c0c51;

    var_5f8f0145ec31566b = getdvarint(@ "hash_9e41eb34980a2301", 0);

    if(var_5f8f0145ec31566b) {
      print(gettime() + "<dev string:x7e>" + self getentitynumber() + "<dev string:x7e>" + self.name + "<dev string:x286>" + (isxhash(var_6847c7313f966b3f) ? getxhashsourcename(var_6847c7313f966b3f) : var_6847c7313f966b3f));
    }

    function_cfa438ee37420701();
    return true;
  }

  return false;
}

function function_3b68d99b4a5f15e3() {
  if(isDefined(self.var_ff0ca47e67c7854b)) {
    return function_77704251ecdece64(self.var_ff0ca47e67c7854b);
  }

  return;
}

function function_c690215778ca5c25(var_6847c7313f966b3f) {
  assert(isDefined(var_6847c7313f966b3f));
  assert(isPlayer(self));
  var_6847c7313f966b3f = getxhash(var_6847c7313f966b3f);

  if(!(isDefined(self) && isDefined(self.var_20700df5a59aee1[var_6847c7313f966b3f]))) {
    return false;
  }

  self.var_20700df5a59aee1[var_6847c7313f966b3f] = undefined;
  function_cfa438ee37420701();
  return true;
}

function function_b1fb4d148779580e(var_6847c7313f966b3f) {
  assert(isDefined(var_6847c7313f966b3f));
  assert(isPlayer(self));

  if(!(isDefined(self) && isDefined(self.var_20856856a4b63054))) {
    return false;
  }

  var_6847c7313f966b3f = getxhash(var_6847c7313f966b3f);

  if(isDefined(self.var_20856856a4b63054[var_6847c7313f966b3f])) {
    self.var_20856856a4b63054[var_6847c7313f966b3f] = undefined;

    var_5f8f0145ec31566b = getdvarint(@ "hash_9e41eb34980a2301", 0);

    if(var_5f8f0145ec31566b) {
      print(gettime() + "<dev string:x7e>" + self getentitynumber() + "<dev string:x7e>" + self.name + "<dev string:x2b1>" + (isxhash(var_6847c7313f966b3f) ? getxhashsourcename(var_6847c7313f966b3f) : var_6847c7313f966b3f));
    }

    self notify(hashcat(var_6847c7313f966b3f, "_end"));
    function_cfa438ee37420701();
    return true;
  }

  return false;
}

function function_7d6457fb2e45f88c(smeansofdeath) {
  healthratio = self.health / self.maxhealth;

  if(healthratio > self.var_b487d47112fa93d && !self.inlaststand) {
    damage_effects::onexitdeathsdoor(1);
  }

  if((healthratio <= self.var_df984a778b312c7f || self.inlaststand) && !utility::isusingremote() && !self.ignoredeathsdoor && !function_3fa16e4cf5dd0028()) {
    damage_effects::onenterdeathsdoor(smeansofdeath);
  }
}

function function_422b3e88b85c7745() {
  if(self.health < self.maxhealth && !function_3fa16e4cf5dd0028() && !damage_effects::isdeathsdoor() && !self.damage.var_afe3644f2b88911) {
    damage_effects::function_ab7f2385c14d2139(1);
    return;
  }

  damage_effects::function_a19591252686e9dd();
}

function private function_69c47baa4505986() {
  self notify(#"hash_268ac2b84c917985");
  self endon(#"hash_268ac2b84c917985");

  if(!isDefined(self.var_ff0ca47e67c7854b)) {
    return;
  }

  self endon(#"death_or_disconnect", #"enter_live_ragdoll");
  self.var_264be95670df90e3 = function_77704251ecdece64(self.var_ff0ca47e67c7854b);
  wait self.var_264be95670df90e3 * 0.001;

  if(level.gametype == "dungeons") {
    while(utility::damageflag(2)) {
      waitframe();
    }
  }

  var_5f8f0145ec31566b = getdvarint(@ "hash_9e41eb34980a2301", 0);

  if(var_5f8f0145ec31566b) {
    print(gettime() + "<dev string:x7e>" + self getentitynumber() + "<dev string:x7e>" + self.name + "<dev string:x2d7>");
  }

  self.var_264be95670df90e3 = undefined;
  self.var_ff0ca47e67c7854b = undefined;

  if(self.health < self.maxhealth) {
    thread healovertime(#"Regeneration");
  }
}

function function_284cd76924b8c5ae(player) {
  if(!isDefined(player)) {
    return;
  }

  var_8160520954a8b516 = level.var_a7ab4a7d847b718a ?? #"damage";
  player utility::waittill_any(#"death", var_8160520954a8b516, #"force_regeneration", #"removeadrenaline", #"healed", #"hash_77df08061dd31635", #"vampirism", #"spawned_player");
}

function function_3fa16e4cf5dd0028() {
  return self.playerhealth.var_131871ccafb08a3e.size > 0;
}

function manageplayerregen() {
  self.deathsdoor = 0;
  self.deathsdoorsfx = 0;
  self.hasdonepainbreathloopthislife = 0;
  self.var_1c3a958740297e14 = 0;
  self.var_b487d47112fa93d = level.var_b487d47112fa93d;
  self.var_df984a778b312c7f = level.var_df984a778b312c7f;
  self stoplocalsound(#"deaths_door_out");
  self stoplocalsound(#"deaths_door_in");
  thread damage_effects::function_e8cba6f10a4635e9();
  thread function_b42dc3fb4bfbeb97();
  utility::callsharedfunc(#"hash_743f963544fab8f7", #"hash_44bd8927cbac7543");

  thread player_health_debug();
}

function private naturalhealthregen(smeansofdeath) {
  var_5f8f0145ec31566b = getdvarint(@ "hash_9e41eb34980a2301", 0);

  if(var_5f8f0145ec31566b) {
    print(gettime() + "<dev string:x7e>" + self getentitynumber() + "<dev string:x7e>" + self.name + "<dev string:x2fd>");
  }

  if(!player::isreallyalive(self)) {
    return;
  }

  if(level.healthregendisabled) {
    return;
  }

  self.var_ff0ca47e67c7854b = undefined;
  self.var_264be95670df90e3 = undefined;
  self notify(#"hash_77df08061dd31635");
  self endon(#"hash_77df08061dd31635", #"death_or_disconnect", #"enter_live_ragdoll");
  level endon(#"game_ended");

  while(level.healthregendisabled && utility::isusingremote()) {
    waitframe();
  }

  function_7d6457fb2e45f88c(smeansofdeath);
  function_422b3e88b85c7745();

  if(self.var_38b344e3fc6d41d3) {
    utility::waittill_notify_or_timeout("end_explosiveRegenHalt", self.var_1bf40eeb0eeec0f4);
    self notify(#"end_explosiveRegenHalt");
  }

  function_6138636f20e23f2e();
}

function onfullhealth(starthealth, var_f0a7eb31a76581b3, var_88538c6812fb6832, options) {
  function_a739e1b00a171073();
  self notify(#"healed");
  level notify(#"healed", self);
  amounthealed = self.health - starthealth;

  if(var_88538c6812fb6832) {
    damage::combatrecordtacticalstat("equip_adrenaline", amounthealed);

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
      if(isDefined(self.leaderboarddata["stimDamageHealed"])) {
        self.leaderboarddata["stimDamageHealed"] = self.leaderboarddata["stimDamageHealed"] + amounthealed;
      }

      if(isDefined(level.leaderboardfunc["stimDamageHealed"])) {
        [[level.leaderboardfunc["stimDamageHealed"]]](self, amounthealed);
      }

      assert(isint(amounthealed) || isfloat(amounthealed), "<dev string:x320>");

      if(isDefined(self.pers["stimDamageHealed"])) {
        self.pers["stimDamageHealed"] = self.pers["stimDamageHealed"] + amounthealed;
      }
    }

    analyticslog::logevent_playerhealed(self, amounthealed, self);
    callback::callback("on_heal_done", {
      #amounthealed: amounthealed, #player: self
    });
  }

  if(isDefined(self.pers["damageHealed"])) {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
      if(isDefined(self.leaderboarddata["damageHealed"])) {
        self.leaderboarddata["damageHealed"] = self.leaderboarddata["damageHealed"] + amounthealed;
      }

      if(isDefined(level.leaderboardfunc["damageHealed"])) {
        [[level.leaderboardfunc["damageHealed"]]](self, amounthealed);
      }

      assert(isint(amounthealed) || isfloat(amounthealed), "<dev string:x320>");

      if(isDefined(self.pers["damageHealed"])) {
        self.pers["damageHealed"] = self.pers["damageHealed"] + amounthealed;
      }
    }
  }

  if(var_f0a7eb31a76581b3 && !options.var_97c708515ebd0b28) {
    level thread battlechatter_mp::trysaylocalsound(self, #"bc_status_player_recover");
  }

  if(options.var_a979d89e08fec370) {
    self setclientomnvar("ui_perk_sprint_health_regen_state", 0);
  }

  if(isDefined(self.callbacks[#"hash_42a51c712c475d6"]) || isDefined(level.callbacks[#"hash_42a51c712c475d6"])) {
    params = {
      #maxhealth: self.health, #var_f0a7eb31a76581b3: var_f0a7eb31a76581b3, #weaponobj: self getcurrentprimaryweapon()
    };
    callback::callback(#"hash_42a51c712c475d6", params);
  }

  if(level.gamemodebundle.var_7bd25e2787349232) {
    if(!self.inlaststand && !self ismeatshieldvictim() && !self isinexecutionvictim()) {
      damage_effects::function_a9ae7b1d997859e9();
    }
  } else {
    thread damage_effects::removeoldattackersovertime();
  }

  if(!level.gameended && !utility::isusingremote()) {
    if(level.gamemodebundle.var_9fca605755fb380a == #"hash_6b808ce6a5a4ce47") {
      if(amounthealed > 30) {
        self playlocalsound(operator::isfemale() ? #"Fem_breathing_better" : #"breathing_better");
      } else if(amounthealed > 5) {
        self playlocalsound(operator::isfemale() ? #"hash_dc2855cec80f9846" : #"hash_addac73f61287ec3");
      }
    } else {
      self playlocalsound(operator::isfemale() ? #"Fem_breathing_better" : #"breathing_better");
    }
  }

  utility::callsharedfunc(#"helmet", #"hash_d62d9d829b13dfb0", self);

  var_5f8f0145ec31566b = getdvarint(@ "hash_9e41eb34980a2301", 0);

  if(var_5f8f0145ec31566b) {
    print(gettime() + "<dev string:x7e>" + self getentitynumber() + "<dev string:x7e>" + self.name + "<dev string:x346>" + amounthealed);
  }
}

function private function_d5a27e324027f015(var_6abcbf9c7f325c85, naturalheal) {
  return self.health < var_6abcbf9c7f325c85 && !self isspectatinganyone() && val::get("health_regen") && (!self.healthregendisabled || !naturalheal);
}

function function_5be24c25b7e649ba(disabled = 1) {
  self.damage.var_afe3644f2b88911 = disabled;
  function_422b3e88b85c7745();
}

function forcehealthregen(player, naturalheal = 0, var_ac2192c213bb9582, options) {
  if(!isDefined(player)) {
    return;
  }

  player notify(#"force_regeneration");
  player thread healovertime(#"Regeneration", 1, naturalheal, var_ac2192c213bb9582, options);
}

function function_1d5af83d27328bf7(player, naturalheal = 0, time = 1, var_ac2192c213bb9582, options) {
  if(!isDefined(player)) {
    return;
  }

  player endon(#"death_or_disconnect", #"enter_live_ragdoll", #"hash_8f926f7ada623328");
  wait time;
  player notify(#"force_regeneration");
  player thread healovertime(#"Regeneration", 1, naturalheal, var_ac2192c213bb9582, options);
}

function getdeathsdoorduration() {
  return self.gs.deathsdoorduration;
}

function getdeathsshieldduration() {
  return self.gs.invultime_deathshieldduration * self.gs.scripteddeathshielddurationscale;
}

function function_818fe7b2394cad59() {
  return level.var_c5f79b69dee05dec ?? self.maxhealth;
}

function getgametypehealthperframe() {
  var_323216367db74545 = getdvarint(@ "scr_override_health_regen_per_sec", 0);

  if(var_323216367db74545 > 0) {
    healthperframe = var_323216367db74545 * 0.05;
  } else {
    healthperframe = level.var_6c2d489f9cc9f171;
  }

  if(self.var_6dbd23fe2dd5b33b && getdvarint(@ "hash_dc1416e8c8672f24", 0)) {
    if(isDefined(level.sharedfuncs[#"battlerage"][#"gethealthpersec"])) {
      var_8ef9d8b1e5be9bea = [[level.sharedfuncs[#"battlerage"][#"gethealthpersec"]]]() * 0.05;
    }

    healthperframe = max(var_8ef9d8b1e5be9bea ?? 0, healthperframe);
  }

  if(self.adrenalinepoweractive) {
    if(isDefined(level.sharedfuncs[#"adrenaline"][#"gethealthpersec"])) {
      var_8ef9d8b1e5be9bea = [[level.sharedfuncs[#"adrenaline"][#"gethealthpersec"]]]() * 0.05;
    }

    healthperframe = max(var_8ef9d8b1e5be9bea ?? 0, healthperframe);
  } else if(isDefined(self.perks["specialty_regenfaster"])) {
    healthperframe *= level.regenfasterhealthmod;
  }

  if(isDefined(level.sharedfuncs[#"gametype"][#"hash_600fd2dcca71f7b3"])) {
    healthperframe = [[level.sharedfuncs[#"gametype"][#"hash_600fd2dcca71f7b3"]]](healthperframe);
  }

  return healthperframe;
}