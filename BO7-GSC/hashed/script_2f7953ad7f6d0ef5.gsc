/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f7953ad7f6d0ef5.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_16ea1b94f0f381b3;
#using script_2bf5529af94c9a0;
#using script_3c8ea7f78632414c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\armor;
#using scripts\mp\equipment;
#using scripts\mp\hud_message;
#using scripts\mp\laststand;
#using scripts\mp\supers;

#namespace survival_life_drain;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_survival_life_drain");
  assert(bundle, "<dev string:x24>");
  supers_mp::function_48aaa60b2ce7b8a1("super_survival_life_drain", undefined, undefined, &begin_use, &function_42b8ffb39222aa83, undefined, &function_9a52c179a63a2121);
  utility::registersharedfunc(#"super_survival_life_drain", #"hash_e2b8202b1b5db7b0", &function_3e825889d342048f);

  if(bundle.var_328a79747c6764f5) {
    level callback::add(#"player_laststand", &function_1bf279745a381587);
  }
}

function private function_9a52c179a63a2121() {
  thread function_1a8f8a0a1cca3af0();
}

function private function_1a8f8a0a1cca3af0(params) {
  self notify(#"hash_889eb48a3160c54d");
  self endon(#"hash_889eb48a3160c54d");
  self endon(#"death_or_disconnect");

  while(true) {
    childthread function_fb29bdf221d35a78();

    if(!function_a657e71349e9436b()) {
      function_482eeea96efb7057();
      break;
    }

    utility::waittill_any("remove_super", "super_survival_life_drain_used");
  }
}

function private function_a657e71349e9436b() {
  var_12e2707d89474d8a = supers_mp::function_d46fc482bb0d0edd("super_survival_life_drain");
  super_name = supers_mp::getcurrentsuperref(var_12e2707d89474d8a);

  if(var_12e2707d89474d8a == #"tactical") {
    var_793b357a7d753f49 = equipment_mp::getcurrentequipment("secondary");
    var_7d9d3c52270ed058 = equipment_mp::getequipmentammo(var_793b357a7d753f49);
  }

  if(super_name != "super_survival_life_drain" || var_7d9d3c52270ed058 <= 0 || !(var_12e2707d89474d8a != #"default" || supers_mp::issuperready(undefined, #"default"))) {
    return false;
  }

  return true;
}

function private function_fb29bdf221d35a78() {
  self notify(#"hash_a053b0dafc38d682");
  self endon(#"hash_a053b0dafc38d682");
  self endon(#"remove_super");
  self endon(#"super_survival_life_drain_used");

  if(!function_a657e71349e9436b()) {
    function_482eeea96efb7057();
    return;
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_survival_life_drain");

  if(getdvarint(@ "hash_273e9f545d7026c9", 0)) {
    var_150e76ca567f8c26 = bundle.var_f769f899c3e4f8e1;
    childthread function_c16ab21f85281427(var_150e76ca567f8c26);
  }

  function_a4d6547dc721827([self], undefined, bundle);

  if(level.teambased) {
    do {
      var_4fbb8dfc09fb7511 = utility::callsharedfunc("super_survival_life_drain", #"hash_e4efac09d11d4af8");
      var_150e76ca567f8c26 = utility::function_b720276ae54a4d70(bundle.var_f769f899c3e4f8e1, "Survival Life Drain has no value for Radius");
      targets = squad_utility::function_ed1cc36405244cd4(var_150e76ca567f8c26, 0);
      allies = undefined;

      if(var_4fbb8dfc09fb7511) {
        allies = function_f5762c7aecaf6c64(var_4fbb8dfc09fb7511.var_545a3574cac17377);

        if(var_4fbb8dfc09fb7511.var_4d4e7a8d2c222868) {
          foreach(ally in allies) {
            if(!ally.inlaststand) {
              allies = arrayremove(allies, ally);
            }
          }
        }

        if(var_4fbb8dfc09fb7511.var_3faa2d6eba2c8c69 && var_4fbb8dfc09fb7511.var_3faa2d6eba2c8c69 < allies.size) {
          var_4b3f7748f6cf20a5 = function_628bac9faa9d1e86(allies, self.origin);
          allies = utility::array_slice(var_4b3f7748f6cf20a5, 0, var_4fbb8dfc09fb7511.var_3faa2d6eba2c8c69);
        }

        targets = arraycombine(targets, allies);
      }

      function_a4d6547dc721827(targets, allies, bundle);
      wait 0.2;
    }
    while(true);
  }
}

function private function_a4d6547dc721827(targets, var_a64dbe74f2f3f2bd, bundle) {
  self.var_6e220562fddfcf57 = targets;

  if(!targets.size) {
    if(bundle.var_fac8979647696b4e) {
      self setclientomnvar(bundle.var_fac8979647696b4e, 0);
    }

    if(bundle.var_28f50cc5b9dac317) {
      self setclientomnvar(bundle.var_28f50cc5b9dac317, 0);
    }

    return;
  }

  squad_size = squad_utility::getsquadsize(self);

  if(bundle.var_fac8979647696b4e) {
    self setclientomnvar(bundle.var_fac8979647696b4e, squad_size - 1);
  }

  if(bundle.var_28f50cc5b9dac317) {
    if(squad_size == 1 && !var_a64dbe74f2f3f2bd) {
      self setclientomnvar(bundle.var_28f50cc5b9dac317, 0);
    } else {
      self setclientomnvar(bundle.var_28f50cc5b9dac317, targets.size);
    }

    assert(bundle.var_49c91f13abd737b7, "<dev string:x54>");
    var_b11b137c9374a7bc = targets.size - 1;

    if(var_a64dbe74f2f3f2bd) {
      var_b11b137c9374a7bc -= var_a64dbe74f2f3f2bd.size;
    }

    self setclientomnvar(bundle.var_49c91f13abd737b7, var_b11b137c9374a7bc);
  }
}

function private begin_use() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_survival_life_drain");
  assert(isDefined(bundle), "<dev string:xcd>");
  self.var_b71dd0a90750706f = self.var_6e220562fddfcf57;
  self.var_6e220562fddfcf57 = undefined;

  if(bundle.var_6f28d53438514096) {
    success = function_8007af4a400969c3(bundle);
  } else {
    success = function_30fb997b961d62bf(bundle);
  }

  if(success) {
    self notify(#"super_survival_life_drain_used");

    if(!level callback::exists(#"on_ai_killed", &function_8c5e06ee1e60aeb7)) {
      level callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
    }

    if(bundle.var_8b9eade13fbfb044) {
      assert(!callback::exists(#"hash_c01295ba6fceedef", &cancel));
      callback::add(#"hash_c01295ba6fceedef", &cancel);
    }
  } else {
    hud_message::showerrormessage(%"hash_7402b58b8fecef10");
  }

  return success;
}

function private cancel(params) {
  self notify(#"hash_af1a700f46c74830");
  supers_mp::reducesuperusepercent(1);
}

function private function_8007af4a400969c3(bundle) {
  foreach(squadmate in self.var_b71dd0a90750706f) {
    if(squadmate == self) {
      function_eb0e0f130d053987(bundle);
    } else {
      var_cd34803eda35ad4b = bundle.var_c4817e2648ac0d95;

      if(var_cd34803eda35ad4b) {
        function_9b0065d6803f0742(squadmate, var_cd34803eda35ad4b);
      }
    }

    squadmate function_43d23c50209f8d66(self, bundle);
  }

  return true;
}

function private function_30fb997b961d62bf(bundle) {
  if(self.inlaststand) {
    var_97c975153dd5113f = self;
  } else {
    foreach(player in self.var_b71dd0a90750706f) {
      if(player.inlaststand) {
        var_97c975153dd5113f = player;
        break;
      }
    }
  }

  if(var_97c975153dd5113f) {
    self.var_b71dd0a90750706f = [];
    self.var_b71dd0a90750706f[self.var_b71dd0a90750706f.size] = var_97c975153dd5113f;
    var_97c975153dd5113f function_eb0e0f130d053987(bundle);
    var_97c975153dd5113f function_43d23c50209f8d66(self, bundle);
    return true;
  }

  return false;
}

function private function_f5762c7aecaf6c64(radius) {
  assert(radius, "<dev string:x130>");

  if(isbrgamemode()) {
    team = self.team;
  }

  squadmates = squad_utility::getsquadmembers(team, 1);
  var_4ec328e85d3f730d = getplayersinradius(self.origin, radius, radius, 0, squadmates);
  return var_4ec328e85d3f730d;
}

function private function_28f8502218fcf6a9() {
  assert(isPlayer(self));
  self.health = self.maxhealth;
}

function private function_6f69126f4c79357b(state_name) {
  self setscriptablepartstate(#"survival_life_drain_fx", state_name, 0);
}

function private function_3af82068dae9c67(bundle) {
  var_a5fab10f9055a0f1 = bundle.var_8cdf59c0a3fa0f45;
  stun_duration = bundle.var_e4591637f3943da3;
  assert(var_a5fab10f9055a0f1, "<dev string:x15c>");
  assert(stun_duration, "<dev string:x18d>");
  var_fdc5e4472f1e2a76 = getaiarrayinradius(self.origin, var_a5fab10f9055a0f1);

  foreach(current_enemy in var_fdc5e4472f1e2a76) {
    if(current_enemy.team != self.team) {
      current_enemy.var_96527d1d3c7cdb7e = 1;
      current_enemy zombie_stun::stun_ai(stun_duration);

      if(bundle.var_12efb49f9a610737) {
        namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(bundle.var_12efb49f9a610737);
      }

      current_enemy thread function_75f3cf4d8346732b(stun_duration);
    }
  }
}

function private function_75f3cf4d8346732b(duration) {
  self endon(#"death");
  wait duration;
  self.var_96527d1d3c7cdb7e = undefined;
}

function private function_43d23c50209f8d66(owner, bundle) {
  var_bd3177ddb3737a80 = function_fd6c9c5d2826dedd(bundle);
  val::set("survival_life_drain_invulnerability", "damage_protection_pgb_post_fx", var_bd3177ddb3737a80);
  function_6f69126f4c79357b(#"super_fx_on");
  function_d2305a34d0a083e0(1);

  if(self == owner) {
    var_98bd41795dc40ef9 = owner utility::callsharedfunc("super_survival_life_drain", #"hash_c07e6164b9ac6a24");

    if(var_98bd41795dc40ef9) {
      thread function_4b25bc0f4ec97d38(var_98bd41795dc40ef9);
    }
  }

  var_39eae6f17e1b7c5f = function_6ba1d17a5d2e2cb4(owner, bundle);

  if(self.inlaststand) {
    revive_player(owner);
    var_39eae6f17e1b7c5f = function_433075e8e1577e30(owner, bundle);
  }

  self.var_41e03581d6136136 = 1;
  self.var_b5c44a0f2a714640 = owner;

  if(var_39eae6f17e1b7c5f) {
    owner points::doscoreevent(var_39eae6f17e1b7c5f);
  }
}

function private function_4b25bc0f4ec97d38(var_cd5c5caa959ad99b) {
  self endon(#"death_or_disconnect");

  if(self.inlaststand) {
    self waittill(#"last_stand_exit");
    var_b69d933af9ba8d47 = inventory_utility::isanymonitoredweaponswitchinprogress();

    if(var_b69d933af9ba8d47) {
      self waittill(#"weapon_change");
    }
  }

  if(var_cd5c5caa959ad99b.var_e656600881b31dd9) {
    current_weapon = self getcurrentweapon();

    if(!weapon::iskillstreakweapon(current_weapon.basename)) {
      var_add6b3531ca17250 = weaponmaxammo(current_weapon);
      self setweaponammostock(current_weapon, var_add6b3531ca17250);
    }
  }

  if(var_cd5c5caa959ad99b.currentweaponclipammo) {
    current_weapon = self getcurrentweapon();

    if(!weapon::iskillstreakweapon(current_weapon.basename)) {
      max_clip_ammo = weaponclipsize(current_weapon);
      self setweaponammoclip(current_weapon, max_clip_ammo);
    }
  }

  if(var_cd5c5caa959ad99b.var_d923a574ac8311d4) {
    var_7dfa03ff264c8d9f = armor::function_22290101992e4874();
    max_armor = armor::function_db9ebf086f67fe92();

    if(var_7dfa03ff264c8d9f < max_armor) {
      var_cccab8116b89dd24 = max_armor - var_7dfa03ff264c8d9f;
      armor::function_164c824617d7e8d7(var_cccab8116b89dd24);
    }
  }

  if(var_cd5c5caa959ad99b.var_59ccda7ffb366960) {
    var_34c4dd9d4544b3b1 = equipment_mp::getcurrentequipment("primary");

    if(var_34c4dd9d4544b3b1) {
      current_ammo = equipment_mp::getequipmentammo(var_34c4dd9d4544b3b1);
      max_ammo = equipment_mp::getequipmentmaxammo(var_34c4dd9d4544b3b1);

      if(current_ammo < max_ammo) {
        var_661941a7f5882631 = max_ammo - current_ammo;
        equipment_mp::incrementequipmentammo(var_34c4dd9d4544b3b1, var_661941a7f5882631);
      }
    }
  }
}

function private function_6ba1d17a5d2e2cb4(owner, bundle) {
  if(self == owner) {
    return;
  }

  if(squad_utility::function_6a77a8d0f8eb25b5(self, owner)) {
    return bundle.var_c3513bf2be0449fa;
  }

  return bundle.var_278a291521f7979c;
}

function private function_433075e8e1577e30(owner, bundle) {
  if(self == owner) {
    return bundle.var_ea369b996e843b79;
  }

  if(squad_utility::function_6a77a8d0f8eb25b5(self, owner)) {
    return bundle.var_4d16e08195d73d07;
  }

  return bundle.var_cc00adc6b8561e9;
}

function private function_eb0e0f130d053987(bundle) {
  function_28f8502218fcf6a9();

  if(bundle.var_8cdf59c0a3fa0f45) {
    function_3af82068dae9c67(bundle);
  }
}

function private function_d2305a34d0a083e0(should_show) {
  squadmates = squad_utility::getsquadmembers(undefined, 1);

  foreach(player in squadmates) {
    if(should_show) {
      val::set("survival_life_drain_invulnerability", "damage_protection_omnvar", "ui_squadmate_show_damage_protection_" + self.sessionuimemberindex);
      continue;
    }

    val::reset("survival_life_drain_invulnerability", "damage_protection_omnvar");
  }
}

function private revive_player(reviver) {
  if(!isDefined(self.var_606e9b210539cb2)) {
    self.var_606e9b210539cb2 = [];
  }

  self.var_606e9b210539cb2[reviver getguid()] = #"super_survival_life_drain";
  laststand::function_75e6bc3d39e1f2bb(reviver, "last_stand_revived_healing_aura");

  if(utility::issharedfuncdefined(#"zombie", #"hash_f32d27d0e19d136a")) {
    thread utility::callsharedfunc(#"zombie", #"hash_f32d27d0e19d136a", 1);
  }
}

function private function_e0ca5e7e9c49b29d(bundle) {
  var_bd3177ddb3737a80 = function_fd6c9c5d2826dedd(bundle);
  val::reset("survival_life_drain_invulnerability", "damage_protection_pgb_post_fx");
  self.var_41e03581d6136136 = undefined;
  function_d2305a34d0a083e0(0);
  self.var_b5c44a0f2a714640 = undefined;
}

function private function_fd6c9c5d2826dedd(bundle) {
  return bundle.var_812052834ff43b82 ?? % "cer_mp_rallyingcry";
}

function private function_42b8ffb39222aa83(fromdeath, attacker) {
  level callback::remove(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_survival_life_drain");
  function_9b5df2a46cf7e016(bundle);

  if(bundle.var_8b9eade13fbfb044) {
    assert(callback::exists(#"hash_c01295ba6fceedef", &cancel));
    callback::remove(#"hash_c01295ba6fceedef", &cancel);
  }
}

function private function_9b5df2a46cf7e016(bundle) {
  foreach(var_5a73c937b2d7ac77 in self.var_b71dd0a90750706f) {
    var_5a73c937b2d7ac77 function_6f69126f4c79357b(#"super_fx_off");
    var_5a73c937b2d7ac77 function_e0ca5e7e9c49b29d(bundle);
  }

  self.var_b71dd0a90750706f = undefined;
}

function private function_8c5e06ee1e60aeb7(sparams) {
  if(!isPlayer(sparams.eattacker)) {
    return;
  }

  var_d1af3da2bb5ff67c = undefined;
  var_39eae6f17e1b7c5f = undefined;

  if(sparams.eattacker supers_mp::function_d703a675aad9f961("super_survival_life_drain")) {
    var_d1af3da2bb5ff67c = sparams.eattacker;
    var_39eae6f17e1b7c5f = #"hash_e02973e50fcc757c";
  } else if(sparams.eattacker supers_mp::function_fb6534db15e3869c("super_survival_life_drain")) {
    var_d1af3da2bb5ff67c = sparams.eattacker.var_b5c44a0f2a714640;
    var_39eae6f17e1b7c5f = #"hash_cff71c0ce6620e3b";
  }

  if(var_d1af3da2bb5ff67c) {
    var_d1af3da2bb5ff67c points::doscoreevent(var_39eae6f17e1b7c5f);
  }
}

function private function_1bf279745a381587(params) {
  self endon(#"death");
  superref = supers_mp::getcurrentsuperref();

  if(superref && superref == "super_survival_life_drain") {
    childthread supers_mp::beginsuperuse();
  }
}

function private function_3e825889d342048f(params) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_survival_life_drain");
  scriptable_part = bundle.var_cbc3b43e1016ebdc;
  scriptable_state = bundle.var_2d567174c2c84c6e;

  if(scriptable_part && scriptable_state) {
    utility::function_7c10ea82c1e305b8(scriptable_part, scriptable_state);
  }

  var_bde44e01bb0d0136 = bundle.var_a4630911077cf44d;

  if(var_bde44e01bb0d0136) {
    utility::callsharedfunc(#"fullscreenfx", #"hash_382df7654f0561bd", {
      #postfxbundlename: var_bde44e01bb0d0136
    }, 1, 1);
  }

  if(params.idamage && params.victim) {
    if(utility::issharedfuncdefined(#"challenges", #"hash_331a82c13105b9dd")) {
      params.victim[[utility::getsharedfunc(#"challenges", #"hash_331a82c13105b9dd")]]({
        #lootid: bundle.lootid, #idamage: params.idamage
      });
    }
  }
}

function private function_482eeea96efb7057() {
  waitframe();

  if(self) {
    bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_survival_life_drain");

    if(bundle.var_28f50cc5b9dac317) {
      self setclientomnvar(bundle.var_28f50cc5b9dac317, 0);
    }
  }
}

function private function_c16ab21f85281427(radius) {
  self notify(#"hash_a4cf99391e81f02b");
  self endon(#"hash_a4cf99391e81f02b");

  while(true) {
    var_4f7d3420f55cb99d = "<dev string:x1c0>" + string(radius);
    printtoscreen2d(500, 350, var_4f7d3420f55cb99d, (1, 1, 1), 2);
    sphere(self.origin, radius, (0, 1, 0), 1);
    waitframe();
  }
}

# /