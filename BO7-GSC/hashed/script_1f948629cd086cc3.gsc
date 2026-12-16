/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1f948629cd086cc3.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace namespace_e76dd730404245e1;

function init(bundle, equipmentname, mine, var_e5a3283424815494, explodefunc) {
  if(!bundle.hasdetonator) {
    return;
  }

  if(!isDefined(bundle.equipmentref)) {
    bundle.equipmentref = equipmentname;
  }

  function_4a0836279bc3967c(equipmentname, mine.owner, mine);
  function_5149e5089db322ec(bundle, 0);
  function_43043de6eb9207a1(bundle, explodefunc);
  thread watchForDetonation(bundle, mine, equipmentname, var_e5a3283424815494);
  mine thread function_ef527cf42c085e0f();
}

function watchForDetonation(bundle, mine, equipmentname, var_e5a3283424815494) {
  self endon(#"death_or_disconnect");
  var_ce86bbddf98563d2 = 0;

  if(utility::issharedfuncdefined(#"game", #"iscommonitemenabled")) {
    var_ce86bbddf98563d2 = [[utility::getsharedfunc(#"game", #"iscommonitemenabled")]]();
  }

  if(isDefined(level.itemsisenabled)) {
    var_ce86bbddf98563d2 = [[level.itemsisenabled]]();
  }

  self notify(hashcat(#"watchfordetonation", equipmentname));
  var_ac41aa783740250c = var_e5a3283424815494 ?? function_c0263ea762998698(equipmentname);
  thread function_664d0527ed7f3430(bundle, equipmentname, var_ac41aa783740250c, var_ce86bbddf98563d2);
  function_96e231e5e5c8d68(bundle, equipmentname, var_ce86bbddf98563d2);
  thread function_326239f3503e7e6e(bundle);
}

function function_c0263ea762998698(equipmentname) {
  if(level.var_b8686b90947d6097) {
    slot = utility::callsharedfunc(#"equipment", #"findequipmentslot", equipmentname);

    switch (slot) {
      case #"hash_325cb2e66f67d5b9":
        return "+frag";
      case #"hash_511d3c24fcedcdb1":
        return "+smoke";
      case #"hash_a7832978dd2b6523":
        return "+special";
      default:
        assertmsg("<dev string:x24>" + slot + "<dev string:x35>" + equipmentname);
        break;
    }
  }

  if(weapon::isequipmentprimary(equipmentname)) {
    return "+frag";
  }

  return "+smoke";
}

function function_664d0527ed7f3430(bundle, equipmentname, var_ac41aa783740250c, var_ce86bbddf98563d2) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self endon("watchForDetonation" + equipmentname);

  if(!var_ce86bbddf98563d2) {
    self endon("equipment_taken_" + equipmentname);
  }

  var_64e528f2ebeb492d = hashcat(#"hash_6bb9ebff6968f9f9", equipmentname, "_detonator");

  while(true) {
    if(var_ac41aa783740250c == "+special") {
      childthread utility::callsharedfunc(#"supers", #"hash_7539ea2b0ba9b967");
      childthread utility::callsharedfunc(#"supers", #"hash_5f9f3719cc732dd9");
      childthread utility::callsharedfunc(#"supers", #"hash_eb21ce00d0d2a9ba");
      self waittill(#"hash_5094f25fe1ca906a", msg);
      currentammo = utility::callsharedfunc(#"equipment", #"getequipmentammo", equipmentname);

      if(function_6ddfc72e739bbaa() && !self isgestureplaying() && currentammo == 0) {
        result = function_738c85af66c1aa23(bundle, equipmentname, bundle.var_3919cb6ba09d0e0b);

        if(result) {
          thread utility::callsharedfunc(#"supers", #"hash_9ab85ffac4b7745d");
        }
      }

      continue;
    }

    self notifyonplayercommand(var_64e528f2ebeb492d, var_ac41aa783740250c);
    self waittill(var_64e528f2ebeb492d);
    currentammo = utility::callsharedfunc(#"equipment", #"getequipmentammo", equipmentname);

    if(function_6ddfc72e739bbaa() && !self isgestureplaying() && currentammo == 0) {
      result = function_738c85af66c1aa23(bundle, equipmentname, bundle.var_3919cb6ba09d0e0b);

      if(result) {
        self notifyonplayercommandremove(var_64e528f2ebeb492d, var_ac41aa783740250c);
      }
    }
  }
}

function function_96e231e5e5c8d68(bundle, equipmentname, var_ce86bbddf98563d2) {
  if(!isDefined(self.var_4373fe41dbc0ba05)) {
    self.var_4373fe41dbc0ba05 = [];
  }

  self.var_4373fe41dbc0ba05[equipmentname] = spawnStruct();
  self.var_4373fe41dbc0ba05[equipmentname].bundle = bundle;
  self.var_4373fe41dbc0ba05[equipmentname].var_ce86bbddf98563d2 = var_ce86bbddf98563d2;
  self.var_4373fe41dbc0ba05[equipmentname].var_433a0585b11c3d96 = bundle.var_1ea3eafb58d1abb6 ?? #"use_button";
  self.var_4373fe41dbc0ba05[equipmentname].var_48c62b5bfef89fd6 = bundle.var_beeb7ee5ca692515 ?? #"detonate_all";
}

function function_326239f3503e7e6e(bundle) {
  self notify(#"hash_e79e30d82fb33158");
  self endon(#"hash_e79e30d82fb33158");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(self useButtonPressed()) {
    waitframe();
  }

  while(true) {
    if(!function_ea10eada926d1f92()) {
      waitframe();
      continue;
    }

    var_433a0585b11c3d96 = #"use_button";
    var_d565b40120cea137 = [];

    foreach(equipname, data in self.var_4373fe41dbc0ba05) {
      if(data.var_433a0585b11c3d96 == var_433a0585b11c3d96) {
        var_d565b40120cea137 = arraycombineunique(var_d565b40120cea137, function_c330504fd4a3f502(data.var_48c62b5bfef89fd6, equipname));
      }
    }

    if(function_6ddfc72e739bbaa() && !self isgestureplaying()) {
      function_738c85af66c1aa23(bundle, undefined, undefined, var_d565b40120cea137);
    }

    waitframe();
  }
}

function function_ea10eada926d1f92() {
  buttontime = 0;
  updaterate = level.framedurationseconds;

  if(!self useButtonPressed()) {
    return false;
  }

  buttontime = 0;

  while(self useButtonPressed()) {
    buttontime += updaterate;
    wait updaterate;
  }

  if(buttontime >= 0.5) {
    return false;
  }

  buttontime = 0;

  while(!self useButtonPressed() && buttontime < 0.25) {
    buttontime += updaterate;
    wait updaterate;
  }

  if(buttontime >= 0.25) {
    return false;
  }

  return true;
}

function function_738c85af66c1aa23(bundle, equipmentname, var_ac8426081071840d, var_17583017df778800 = function_c330504fd4a3f502(var_ac8426081071840d, equipmentname)) {
  if(var_17583017df778800.size == 0) {
    return 0;
  }

  if(function_77a3013ce8d7e185(var_17583017df778800)) {
    foreach(mine in var_17583017df778800) {
      if(!mine.bundle.var_f1d2779c04693715) {
        break;
      }
    }

    return 0;
  }

  var_a67a1795f0b78911 = weapon::giveandfireoffhandreliable(bundle.var_2116271ddc93a1fc);

  if(var_a67a1795f0b78911) {
    params = spawnStruct();
    params.mines = var_17583017df778800;
    callback::callback(#"detonate_mines", params);
  }

  return var_a67a1795f0b78911;
}

function function_c330504fd4a3f502(var_ac8426081071840d, equipmentname) {
  if(!equipmentname) {
    return [];
  }

  switch (var_ac8426081071840d) {
    case #"detonate_all":
      var_17583017df778800 = self.mines[equipmentname];
      break;
    case #"detonate_last":
      var_17583017df778800[0] = utility::function_f1933af772476229(self.mines[equipmentname]);
      break;
    case #"hash_60c25cb1568c6fb0":
      var_17583017df778800[0] = utility::array_get_first_item(self.mines[equipmentname]);
      break;
    default:
      assertmsg("<dev string:x45>" + var_ac8426081071840d);
      break;
  }

  return var_17583017df778800;
}

function function_77a3013ce8d7e185(mines) {
  foreach(mine in mines) {
    if(mine candetonate()) {
      return false;
    }
  }

  return true;
}

function function_5149e5089db322ec(bundle, var_8984ca9253585236) {
  params = spawnStruct();
  params.bundle = bundle;
  params.var_8984ca9253585236 = var_8984ca9253585236;
  callback::add(#"detonate_mines", &function_1e81bdf9cf185d1e, params);
}

function function_1e81bdf9cf185d1e(callbackparams, initparams) {
  bundle = initparams.bundle;
  var_8984ca9253585236 = initparams.var_8984ca9253585236;
  mines = callbackparams.mines;
  detonated = 0;

  if(isDefined(mines)) {
    foreach(mine in mines) {
      if(mine candetonate()) {
        detonated = 1;
        mine thread detonate(undefined, undefined, var_8984ca9253585236);
      }
    }
  }

  animDetonateCleanup(bundle);
  function_e70cef93d47168b3(bundle, detonated);
}

function detonate(attacker, delayoverride, var_8984ca9253585236) {
  self endon(#"death");
  self.owner endon(#"disconnect");
  self notify(#"pre_detonate");

  if(isDefined(attacker)) {
    attacker endon(#"disconnect");
  } else {
    attacker = self.owner;
  }

  if(self.var_a34befff385dfe0e) {
    return;
  }

  self.var_a34befff385dfe0e = 1;

  if(self.bundle.var_8e7e56516e13963e) {
    self setscriptablepartstate("effects", "warningTrigger", 0);
  }

  detonation_delay = self.bundle.var_96303129a82f1c99 ?? 0.1;
  detonation_delay = delayoverride ?? detonation_delay;
  wait detonation_delay;
  params = spawnStruct();
  params.attacker = attacker;
  params.mine = self;
  var_43f55f73fa67bf83 = function_dffb3832274304ad(self.bundle);

  if(var_8984ca9253585236) {
    self.owner thread callback::callback(var_43f55f73fa67bf83, params);
    return;
  }

  self.owner callback::callback(var_43f55f73fa67bf83, params);
}

function function_dffb3832274304ad(bundle) {
  return "explode_" + bundle.useweapon;
}

function function_43043de6eb9207a1(bundle, explodefunc) {
  params = spawnStruct();
  params.bundle = bundle;
  params.explodefunc = explodefunc;
  var_43f55f73fa67bf83 = function_dffb3832274304ad(params.bundle);

  if(!callback::exists(var_43f55f73fa67bf83, &function_1b8d29b4b85119f, undefined, 1)) {
    callback::add(var_43f55f73fa67bf83, &function_1b8d29b4b85119f, params);
  }
}

function function_1b8d29b4b85119f(callbackparams, initparams) {
  mine = callbackparams.mine;
  explodefunc = initparams.explodefunc;
  attacker = callbackparams.attacker;

  if(isDefined(explodefunc)) {
    mine[[explodefunc]](attacker);
  }
}

function candetonate() {
  if(self.isdisabled || self.isjammed || self.chaffstunned) {
    return false;
  }

  armtime = self.bundle.var_7d42d41b473994d2 ?? 0;

  if(isDefined(self.stucktime) && self.stucktime + armtime > gettime()) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self.owner[[utility::getsharedfunc(#"hud", #"showerrormessage")]](self.bundle.var_198d82ef4e343b4c);
    }

    return false;
  }

  if((gettime() - self.throwtime) / 1000 <= self.bundle.var_d19a6b82a41af809) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self.owner[[utility::getsharedfunc(#"hud", #"showerrormessage")]](self.bundle.var_198d82ef4e343b4c);
    }

    return false;
  }

  return true;
}

function function_6ddfc72e739bbaa() {
  if(!utility::callsharedfunc(#"player", #"playerisalive")) {
    return false;
  }

  if(utility::isusingremote()) {
    return false;
  }

  if(!isDefined(self.mines) || self.mines.size <= 0) {
    return false;
  }

  return true;
}

function animDetonateCleanup(bundle, notify_name) {
  self endon(#"death_or_disconnect");
  self notify(hashcat(getxhash(bundle.equipmentref), "animDetonateCleanup"));
  self endon(hashcat(getxhash(bundle.equipmentref), "animDetonateCleanup"));
  var_7daaa868d5ef8034 = bundle.useweapon;
  objweapon = makeweapon(var_7daaa868d5ef8034);
  wait 1;

  if(self hasweapon(objweapon)) {
    self takeweapon(objweapon);
  }
}

function function_ef527cf42c085e0f() {
  self endon(#"death");
  level endon(#"game_ended");
  self waittill(#"hash_e3701ace4b44fe80", attacker);
  params = spawnStruct();
  params.mine = self;
  var_43f55f73fa67bf83 = function_dffb3832274304ad(self.bundle);

  if(isDefined(attacker)) {
    params.attacker = attacker;
    self.owner thread callback::callback(var_43f55f73fa67bf83, params);
    return;
  }

  params.attacker = self.owner;
  self.owner thread callback::callback(var_43f55f73fa67bf83, params);
}

function private function_e70cef93d47168b3(bundle, detonated) {
  if(detonated) {
    if(isDefined(bundle.var_a69aa725f60fb779)) {
      self playlocalsound(bundle.var_a69aa725f60fb779);
    }

    if(isDefined(bundle.var_a6a3b325f619f08b)) {
      self playSound(bundle.var_a6a3b325f619f08b, self);
    }

    level thread namespace_9d8e359c3b1041e5::trysaylocalsoundsharedfunc(self, bundle.var_7d1ec174c6f35ac3);
    return;
  }

  if(isDefined(bundle.var_8934383a463f6274)) {
    self playlocalsound(bundle.var_8934383a463f6274);
  }

  if(isDefined(bundle.var_893d243a46495526)) {
    self playSound(bundle.var_893d243a46495526, self);
  }
}

function function_4a0836279bc3967c(equipmentname, owner, mine) {
  if(!isDefined(owner.mines)) {
    owner.mines = [];
  }

  if(!isDefined(owner.mines[equipmentname])) {
    owner.mines[equipmentname] = [];
  }

  entnum = mine getentitynumber();
  owner.mines[equipmentname][entnum] = mine;
  thread function_41018ebfa95803ab(equipmentname, owner, mine, entnum);
}

function function_365301109dae262e(equipmentname, owner, mine, entnum) {
  if(isDefined(mine)) {
    mine notify(hashcat(getxhash(equipmentname), "removeFromArray"));
  }

  if(isDefined(owner) && isDefined(owner.mines[equipmentname])) {
    owner.mines[equipmentname][entnum] = undefined;
  }

  if(owner.mines[equipmentname].size == 0) {
    owner notify(hashcat(#"watchfordetonation", equipmentname));
  }
}

function function_41018ebfa95803ab(equipmentname, owner, mine, entnum) {
  mine endon(hashcat(getxhash(equipmentname), "removeFromArray"));
  owner endon(#"disconnect");
  mine waittill(#"death");
  thread function_365301109dae262e(equipmentname, owner, mine, entnum);
}