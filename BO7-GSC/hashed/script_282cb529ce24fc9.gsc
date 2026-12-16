/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_282cb529ce24fc9.gsc
*********************************************/

#using script_5560f3066718e34c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_762e73cd6088bff;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;

#namespace d_mod_augments;

function private autoexec __init__system__() {
  system::register(#"d_mod_augments", undefined, &function_c2c52a993ccbbf39, undefined);
}

function function_c2c52a993ccbbf39() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  callback::add("zm_perk_obtained", &function_288f120db5b6defb);
  callback::add("zm_perk_lost", &function_9e09844df6bf44c7);
  callback::add(#"hash_474490f7ce8b74d0", &function_2a608bce3de99b7);
  callback::add(#"reload", &function_c200e62eeb0ad0bb);
  level callback::add("on_zombie_ai_killed", &function_9538716dcc9e9a3b);
}

function function_288f120db5b6defb(params) {
  if(isDefined(params) && params.var_ffc1674def575bfa == "specialty_d_mod") {
    var_4faafbe6d7f688f1 = #"d_mod_double_time";
    var_a412cc81d7c270c2 = #"d_mod_double_impact";
    var_c639ad492735092a = #"d_mod_double_jeopardy";
    var_4ff8c637dc9191e9 = #"d_mod_double_standard";
    var_cd9a3c2390a0aea0 = #"d_mod_double_or_nothing";
    lowammo = #"d_mod_low_ammo";
    var_20cde71079daf571 = function_dc9acb15abc61746(var_4faafbe6d7f688f1);
    var_a88e0002b97c094a = function_f53a69c1e09d0839(var_a412cc81d7c270c2);
    var_9e2246be18b53e6e = function_f53a69c1e09d0839(var_c639ad492735092a);
    var_fed5a2678d47388d = function_f53a69c1e09d0839(var_4ff8c637dc9191e9);
    var_fd89bada26bd63ca = function_f53a69c1e09d0839(var_cd9a3c2390a0aea0);
    var_f04b4b225f77a883 = function_f53a69c1e09d0839(lowammo);
    fire_time_scale = 80;

    if(var_20cde71079daf571) {
      perk::giveperk("specialty_fast_rechamber_augment");
      fire_time_scale = getdvarint(@ "hash_e8f497d1da081475", 70);
    } else {
      perk::giveperk("specialty_fast_rechamber");
      fire_time_scale = getdvarint(@ "hash_a99838da0e23cf4e", 80);
    }

    val::set("d_mod_augments", "fire_time_scale", fire_time_scale);

    if(var_a88e0002b97c094a) {
      zombie_utils::function_dfae6a5bd222c586(&function_26d1cc749807023f);
    }

    if(var_9e2246be18b53e6e) {
      zombie_utils::function_dfae6a5bd222c586(&function_270ad91579cb7673);
    }

    if(var_fed5a2678d47388d) {
      zombie_utils::function_dfae6a5bd222c586(&function_7347d093f0298342);
    }

    if(var_fd89bada26bd63ca) {
      zombie_utils::function_dfae6a5bd222c586(&function_7a95aee0007e3b30);
    }

    if(var_f04b4b225f77a883) {
      perk::giveperk("specialty_bulletpenetration");
    }
  }
}

function function_9e09844df6bf44c7(params) {
  if(isDefined(params) && params.var_ffc1674def575bfa == "specialty_d_mod") {
    var_4faafbe6d7f688f1 = #"d_mod_double_time";
    lowammo = #"d_mod_low_ammo";
    var_20cde71079daf571 = function_dc9acb15abc61746(var_4faafbe6d7f688f1);
    var_f04b4b225f77a883 = function_dc9acb15abc61746(lowammo);

    if(var_20cde71079daf571) {
      if(isDefined(self.perks["specialty_fast_rechamber_augment"])) {
        perk::removeperk("specialty_fast_rechamber_augment");
      }
    } else if(isDefined(self.perks["specialty_fast_rechamber"])) {
      perk::removeperk("specialty_fast_rechamber");
    }

    if(var_f04b4b225f77a883) {
      perk::removeperk("specialty_bulletpenetration");
    }

    val::reset_all("d_mod_augments");
    zombie_utils::function_10c0c35c21e3ed9d(&function_26d1cc749807023f);
    zombie_utils::function_10c0c35c21e3ed9d(&function_270ad91579cb7673);
    zombie_utils::function_10c0c35c21e3ed9d(&function_7347d093f0298342);
    zombie_utils::function_10c0c35c21e3ed9d(&function_7a95aee0007e3b30);
  }
}

function function_9538716dcc9e9a3b(params) {
  if(isPlayer(params.eattacker)) {
    var_9a8f0d0833d785e2 = #"d_mod_double_play";
    player = params.eattacker;
    var_93c345afb508d25a = player function_f53a69c1e09d0839(var_9a8f0d0833d785e2);
    var_8b2d9d00752fa142 = utility::isbulletdamage(params.smeansofdeath);

    if(var_93c345afb508d25a && !weapon::iswonderweapon(params.objweapon) && !weapon::iskillstreakweapon(params.objweapon) && var_8b2d9d00752fa142) {
      player function_d21e05cd3badaafa(var_9a8f0d0833d785e2);
    }
  }
}

function function_d21e05cd3badaafa(augmentname) {
  currenttime = gettime();

  if(!isDefined(self.var_ff20bf626a9b2b11)) {
    self.var_ff20bf626a9b2b11 = {
      #numkills: 1, #killtime: currenttime
    };
    return;
  }

  var_d92dc56ad7d91110 = level.zombie_augments[augmentname].var_850d42d79595cc3 * (1000 ?? 1500);

  if(currenttime - self.var_ff20bf626a9b2b11.killtime < var_d92dc56ad7d91110) {
    self.var_ff20bf626a9b2b11.numkills++;

    if(self.var_ff20bf626a9b2b11.numkills >= 2) {
      var_2de7700e7b71e8fc = level.zombie_augments[augmentname].var_4031b464f013037 ?? 25;

      if(randomintrange(0, 100) < var_2de7700e7b71e8fc) {
        if(self.currentweapon.isdualwield) {
          var_7f0694a51f7a6d5b = self getweaponammoclip(self.currentweapon, "left");
          var_e7c73d50dea3e324 = self getweaponammoclip(self.currentweapon, "right");
          var_b11feea92c35d08e = weaponclipsize(self.currentweapon);
          var_5e28f36d83d2f0d0 = 2;
          var_8f6d74a11a40b078 = 0;

          if(var_7f0694a51f7a6d5b < var_b11feea92c35d08e && var_e7c73d50dea3e324 < var_b11feea92c35d08e) {
            var_5e28f36d83d2f0d0 = 1;
          }

          if(var_7f0694a51f7a6d5b < var_b11feea92c35d08e) {
            var_4c93f7230a9917ae = var_7f0694a51f7a6d5b + var_5e28f36d83d2f0d0;
            var_4c93f7230a9917ae = clamp(var_4c93f7230a9917ae, 0, var_b11feea92c35d08e);
            self setweaponammoclip(self.currentweapon, var_4c93f7230a9917ae, "left");
            var_8f6d74a11a40b078 = 1;
          }

          if(var_e7c73d50dea3e324 < var_b11feea92c35d08e) {
            var_4c93f7230a9917ae = var_e7c73d50dea3e324 + var_5e28f36d83d2f0d0;
            var_4c93f7230a9917ae = clamp(var_4c93f7230a9917ae, 0, var_b11feea92c35d08e);
            self setweaponammoclip(self.currentweapon, var_4c93f7230a9917ae, "right");
            var_8f6d74a11a40b078 = 1;
          }

          if(var_8f6d74a11a40b078) {
            self.var_ff20bf626a9b2b11.numkills -= 2;

            if(self.var_ff20bf626a9b2b11.numkills < 0) {
              self.var_ff20bf626a9b2b11.numkills = 0;
            }
          }
        } else {
          var_83e55048826dcd05 = self getweaponammoclip(self.currentweapon);
          var_b11feea92c35d08e = weaponclipsize(self.currentweapon);

          if(var_83e55048826dcd05 < var_b11feea92c35d08e) {
            var_4c93f7230a9917ae = var_83e55048826dcd05 + 2;
            var_4c93f7230a9917ae = clamp(var_4c93f7230a9917ae, 0, var_b11feea92c35d08e);
            self setweaponammoclip(self.currentweapon, var_4c93f7230a9917ae);
            self.var_ff20bf626a9b2b11.numkills -= 2;

            if(self.var_ff20bf626a9b2b11.numkills < 0) {
              self.var_ff20bf626a9b2b11.numkills = 0;
            }
          }
        }
      }
    }

    return;
  }

  self.var_ff20bf626a9b2b11 = {
    #numkills: 1, #killtime: currenttime
  };
}

function private function_26d1cc749807023f(sparams) {
  assert(isPlayer(sparams.eattacker));
  damage = sparams.idamage ?? 0;
  var_8b2d9d00752fa142 = utility::isbulletdamage(sparams.smeansofdeath) && isDefined(sparams.sweapon) && !weapon::iswonderweapon(sparams.sweapon);

  if(var_8b2d9d00752fa142) {
    var_a412cc81d7c270c2 = #"d_mod_double_impact";
    player = sparams.eattacker;
    assert(player function_f53a69c1e09d0839(var_a412cc81d7c270c2));
    damage = function_4b0904a11d2f76ea(player, var_a412cc81d7c270c2, damage);
  }

  return damage;
}

function private function_270ad91579cb7673(sparams) {
  assert(isPlayer(sparams.eattacker));
  damage = sparams.idamage ?? 0;

  if(self.aicategory == "normal" && !weapon::iswonderweapon(sparams.sweapon) && !utility::ismeleedamage(sparams.smeansofdeath) && !weapon_utility::isoffhandweapon(sparams.sweapon)) {
    var_c639ad492735092a = #"d_mod_double_jeopardy";
    player = sparams.eattacker;
    assert(player function_f53a69c1e09d0839(var_c639ad492735092a));
    damage = function_a9f34080ed6320e(player, var_c639ad492735092a, damage);
  }

  return damage;
}

function private function_7347d093f0298342(sparams) {
  assert(isPlayer(sparams.eattacker));
  damage = sparams.idamage ?? 0;

  if(!sparams.biscritical) {
    var_8b2d9d00752fa142 = utility::isbulletdamage(sparams.smeansofdeath) && !weapon::iswonderweapon(sparams.sweapon);

    if(var_8b2d9d00752fa142) {
      var_4ff8c637dc9191e9 = #"d_mod_double_standard";
      player = sparams.eattacker;
      assert(player function_f53a69c1e09d0839(var_4ff8c637dc9191e9));
      damage = function_523ecca33509fc2d(player, var_4ff8c637dc9191e9, damage);
    }
  }

  return damage;
}

function private function_7a95aee0007e3b30(sparams) {
  assert(isPlayer(sparams.eattacker));
  damage = sparams.idamage ?? 0;
  var_8b2d9d00752fa142 = utility::isbulletdamage(sparams.smeansofdeath) && !weapon::iswonderweapon(sparams.sweapon);

  if(var_8b2d9d00752fa142) {
    var_cd9a3c2390a0aea0 = #"d_mod_double_or_nothing";
    player = sparams.eattacker;
    assert(player function_f53a69c1e09d0839(var_cd9a3c2390a0aea0));
    damage = function_7e74938ec38a4ea7(player, var_cd9a3c2390a0aea0, damage);
  }

  return damage;
}

function function_4b0904a11d2f76ea(player, augmentname, damage) {
  time = gettime();

  if(!isDefined(self.var_bc4a968773cb6980)) {
    self.var_bc4a968773cb6980 = [];
  }

  if(!isDefined(self.var_bc4a968773cb6980[player.guid])) {
    self.var_bc4a968773cb6980[player.guid] = time;
  } else if(isDefined(self.last_dmg_struct) && player === self.last_dmg_struct.eattacker) {
    var_914f035412123e84 = self.last_dmg_struct.timehit;
    var_c1db94221da7d294 = level.zombie_augments[augmentname].var_3f2e8e8a9ddbc1b7 * (1000 ?? 3000);

    if(time - var_914f035412123e84 <= var_c1db94221da7d294) {
      var_8efb19460dd2feae = level.zombie_augments[augmentname].var_65766801a3cca6dd / (100 ?? 0.5);
      damage += damage * var_8efb19460dd2feae;
      self.var_bc4a968773cb6980[player.guid] = undefined;
    } else {
      self.var_bc4a968773cb6980[player.guid] = undefined;
    }
  }

  return damage;
}

function function_a9f34080ed6320e(player, augmentname, damage) {
  var_3d944fb243d61f5f = level.zombie_augments[augmentname].var_421064cedd19c1aa / (100 ?? 0.25);

  if(self.health < self.maxhealth * var_3d944fb243d61f5f) {
    var_6d55a41dcfc3bb4d = level.zombie_augments[augmentname].var_1bf3a5b84232fbc4 ?? 50;

    if(randomintrange(0, 100) < var_6d55a41dcfc3bb4d) {
      scoreparams = spawnStruct();
      scoreparams.scoreevent = #"zombie_death_perception_kill";
      player callback::callback("zombie_score_event", scoreparams);
      damage = self.health;
    }
  }

  return damage;
}

function function_523ecca33509fc2d(player, augmentname, damage) {
  damagemultiplier = level.zombie_augments[augmentname].var_78e55afcbe268c50 ?? 2;
  return damage * damagemultiplier;
}

function function_7e74938ec38a4ea7(player, augmentname, damage) {
  var_425ecff48d9f56dd = level.zombie_augments[augmentname].var_8b8f8877b198b62a ?? 15;
  var_9c3eed12281c0d58 = level.zombie_augments[augmentname].var_a067c9db80fb8401 ?? 5;
  randomint = randomintrange(0, 100);

  if(randomint < var_425ecff48d9f56dd) {
    damage *= 2;
  } else if(randomint > 100 - var_9c3eed12281c0d58) {
    damage = 0.01;
  }

  return damage;
}

function function_f53a69c1e09d0839(augmentname) {
  var_a2ab908534c8859c = #"zombie";
  funcname = #"hash_3930894d8d2f0ee6";

  if(utility::issharedfuncdefined(var_a2ab908534c8859c, funcname)) {
    return utility::callsharedfunc(var_a2ab908534c8859c, funcname, "specialty_d_mod", augmentname);
  }

  return 0;
}

function function_dc9acb15abc61746(augmentname) {
  var_a2ab908534c8859c = #"zombie";
  funcname = #"hash_5b5c73998683a47";

  if(utility::issharedfuncdefined(var_a2ab908534c8859c, funcname)) {
    return utility::callsharedfunc(var_a2ab908534c8859c, funcname, augmentname);
  }

  return 0;
}

function private function_9b095950d3a54740(sparams) {
  assert(isPlayer(sparams.eattacker));
  assert(sparams.eattacker function_f53a69c1e09d0839(#"d_mod_low_ammo"));
  damage = sparams.idamage ?? 0;
  player = sparams.eattacker;
  currentweapon = player getcurrentweapon();
  var_1f225afc2f7bfbaa = level.zombie_augments[#"d_mod_low_ammo"].var_86962d667285a853 ?? 0.3;
  var_1dd43bb6c6f7a79f = level.zombie_augments[#"d_mod_low_ammo"].var_a272373cff312f6e ?? 3;
  var_a733c4db6f18a08a = level.zombie_augments[#"d_mod_low_ammo"].var_fd830621a75f0c41 ?? 30;
  var_18ab53d2e9ae94fb = weaponclipsize(currentweapon);

  if(currentweapon.isdualwield) {
    var_18ab53d2e9ae94fb *= 2;
    var_89ec2bf488cbbca5 = int(var_18ab53d2e9ae94fb * var_1f225afc2f7bfbaa);
    var_10f86b4dec32390c = player getweaponammoclip(currentweapon, "left");
    var_7c8419644a8d9d79 = player getweaponammoclip(currentweapon, "right");
    var_4f67136e338de21 = var_10f86b4dec32390c + var_7c8419644a8d9d79;

    if(var_89ec2bf488cbbca5 > var_a733c4db6f18a08a) {
      var_89ec2bf488cbbca5 = var_a733c4db6f18a08a;
    }

    if(var_4f67136e338de21 < var_89ec2bf488cbbca5) {
      damage = var_1dd43bb6c6f7a79f * sparams.idamage;
    }
  } else {
    var_89ec2bf488cbbca5 = int(var_18ab53d2e9ae94fb * var_1f225afc2f7bfbaa);
    var_4f67136e338de21 = player getweaponammoclip(currentweapon);

    if(var_89ec2bf488cbbca5 > var_a733c4db6f18a08a) {
      var_89ec2bf488cbbca5 = var_a733c4db6f18a08a;
    }

    if(var_4f67136e338de21 < var_89ec2bf488cbbca5) {
      damage = var_1dd43bb6c6f7a79f * sparams.idamage;
    }
  }

  return damage;
}

function private function_2a608bce3de99b7(sparams) {
  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_d_mod", #"d_mod_double_dealer")) {
    current_weapon = self getcurrentweapon();
    var_6a2bdc17bea0ffd4 = 0;

    if(!isDefined(self.var_abcd1ec7d2a92572)) {
      self.var_abcd1ec7d2a92572 = 0;
    }

    if(current_weapon.isdualwield) {
      var_4206ef68e7dec53c = self getweaponammoclip(current_weapon, "left");
      var_7de60b15921142e9 = self getweaponammoclip(current_weapon, "right");
      var_6a2bdc17bea0ffd4 = var_4206ef68e7dec53c + var_7de60b15921142e9;
    } else {
      var_6a2bdc17bea0ffd4 = self getweaponammoclip(current_weapon);
    }

    if(var_6a2bdc17bea0ffd4 > 0) {
      self.var_abcd1ec7d2a92572++;

      if(self.var_abcd1ec7d2a92572 >= 4) {
        self.var_abcd1ec7d2a92572 = 0;
      }
    }
  }
}

function private function_c200e62eeb0ad0bb(sparams) {
  if(isDefined(self.var_abcd1ec7d2a92572)) {
    self.var_abcd1ec7d2a92572 = 0;
  }
}