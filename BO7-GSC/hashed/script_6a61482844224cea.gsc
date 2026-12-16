/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6a61482844224cea.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_762e73cd6088bff;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace namespace_ca659cf8fc3fcf95;

function private autoexec __init__system__() {
  system::register(#"hash_52506464efba8668", undefined, &function_6cd6373608d69bd0, undefined);
}

function function_6cd6373608d69bd0() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  callback::add("zm_perk_obtained", &function_288f120db5b6defb);
  callback::add("zm_perk_lost", &function_9e09844df6bf44c7);
  callback::add(#"on_ai_killed", &on_ai_killed);
  callback::add("on_player_augment_given", &function_a7e9de41b8fb5ec9);
  callback::add("on_player_augment_taken", &function_80f707ccc57dbad3);
}

function function_288f120db5b6defb(params) {
  if(params.var_ffc1674def575bfa == "specialty_deadshot") {
    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadshot_piercing_rounds")) {
      self.var_8fbd699dbed14e85[#"deadshot_piercing_rounds"] = 1;
    }

    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadshot_steady")) {
      perk::giveperk("specialty_gungho");
      perk::giveperk("specialty_jump_aim_scale");
      perk::giveperk("specialty_fastsprintout");
      perk::giveperk("specialty_dexterity");
    }

    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadshot_gunslinger")) {
      perk::giveperk("specialty_bulletaccuracy");
    }

    var_41a6a8aa83ea6d2 = #"deadshot_first_strike";
    var_22ce4c4d313d834a = #"deadshot_critical_efficiency";
    var_8b6ef4a3e1b58c48 = #"deadshot_fmj";
    var_e7f28d2ecb6c2ff1 = #"hash_77edf3a400766200";
    var_f21e11ebcd3fb759 = function_f27a2bfb4902ca5e(var_41a6a8aa83ea6d2);
    var_b2eb7d4c3ef3b7bf = function_f27a2bfb4902ca5e(var_22ce4c4d313d834a);
    var_cf985ceb6eaecae5 = function_f27a2bfb4902ca5e(var_8b6ef4a3e1b58c48);
    var_dcc83386dbe56838 = function_f27a2bfb4902ca5e(var_e7f28d2ecb6c2ff1);

    if(var_f21e11ebcd3fb759) {
      zombie_utils::function_dfae6a5bd222c586(&function_118a750cc1c2ff3d);
    }

    if(var_b2eb7d4c3ef3b7bf) {
      thread function_f3f07902c4598c75();
      zombie_utils::function_dfae6a5bd222c586(&function_7653f5f9d17269d5);
    }

    if(var_cf985ceb6eaecae5) {
      zombie_utils::function_dfae6a5bd222c586(&function_276c23cb35b55493);
    }

    if(var_dcc83386dbe56838) {
      zombie_utils::function_dfae6a5bd222c586(&function_71bb946e6640a456);
    }
  }
}

function function_9e09844df6bf44c7(params) {
  if(params.var_ffc1674def575bfa == "specialty_deadshot") {
    if(self.var_8fbd699dbed14e85[#"deadshot_piercing_rounds"]) {
      self.var_8fbd699dbed14e85[#"deadshot_piercing_rounds"] = undefined;
    }

    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadshot_steady")) {
      perk::removeperk("specialty_gungho");
      perk::removeperk("specialty_jump_aim_scale");
      perk::removeperk("specialty_fastsprintout");
      perk::removeperk("specialty_dexterity");
    }

    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadshot_gunslinger")) {
      perk::removeperk("specialty_bulletaccuracy");
    }

    self notify(#"hash_d5e050b582b3e10e");
    zombie_utils::function_10c0c35c21e3ed9d(&function_118a750cc1c2ff3d);
    zombie_utils::function_10c0c35c21e3ed9d(&function_7653f5f9d17269d5);
    zombie_utils::function_10c0c35c21e3ed9d(&function_276c23cb35b55493);
    zombie_utils::function_10c0c35c21e3ed9d(&function_71bb946e6640a456);
  }
}

function private function_a7e9de41b8fb5ec9(params) {
  if(params.augmenttype == #"deadshot" && utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_deadshot")) {
    function_76b043172d9b24af(params.augmentname);
  }
}

function private function_80f707ccc57dbad3(params) {
  if(params.augmenttype == #"deadshot" && utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_deadshot")) {
    if(!function_f27a2bfb4902ca5e(params.augmentname)) {
      function_724bf64490df4454(params.augmentname);
    }

    if(params.Augment) {
      foreach(Aug in params.Augment.var_cafcc8be001cb0de) {
        if(!function_f27a2bfb4902ca5e(Aug)) {
          function_724bf64490df4454(Aug);
        }
      }

      foreach(Aug in params.Augment.var_41a892151199064a) {
        if(!function_f27a2bfb4902ca5e(Aug)) {
          function_724bf64490df4454(Aug);
        }
      }
    }
  }
}

function private function_76b043172d9b24af(var_f8b3e4f092263429) {
  function_724bf64490df4454(var_f8b3e4f092263429);

  if(var_f8b3e4f092263429 == #"deadshot_first_strike") {
    zombie_utils::function_dfae6a5bd222c586(&function_118a750cc1c2ff3d);
    return;
  }

  if(var_f8b3e4f092263429 == #"deadshot_critical_efficiency") {
    thread function_f3f07902c4598c75();
    zombie_utils::function_dfae6a5bd222c586(&function_7653f5f9d17269d5);
    return;
  }

  if(var_f8b3e4f092263429 == #"deadshot_fmj") {
    zombie_utils::function_dfae6a5bd222c586(&function_276c23cb35b55493);
    return;
  }

  if(var_f8b3e4f092263429 == #"hash_77edf3a400766200") {
    zombie_utils::function_dfae6a5bd222c586(&function_71bb946e6640a456);
  }
}

function private function_724bf64490df4454(var_f8b3e4f092263429) {
  if(var_f8b3e4f092263429 == #"deadshot_first_strike") {
    zombie_utils::function_10c0c35c21e3ed9d(&function_118a750cc1c2ff3d);
    return;
  }

  if(var_f8b3e4f092263429 == #"deadshot_critical_efficiency") {
    self notify(#"hash_d5e050b582b3e10e");
    zombie_utils::function_10c0c35c21e3ed9d(&function_7653f5f9d17269d5);
    return;
  }

  if(var_f8b3e4f092263429 == #"deadshot_fmj") {
    zombie_utils::function_10c0c35c21e3ed9d(&function_276c23cb35b55493);
    return;
  }

  if(var_f8b3e4f092263429 == #"hash_77edf3a400766200") {
    zombie_utils::function_10c0c35c21e3ed9d(&function_71bb946e6640a456);
  }
}

function function_f27a2bfb4902ca5e(augmentname) {
  var_a2ab908534c8859c = #"zombie";
  funcname = #"hash_3930894d8d2f0ee6";

  if(utility::issharedfuncdefined(var_a2ab908534c8859c, funcname)) {
    return utility::callsharedfunc(var_a2ab908534c8859c, funcname, "specialty_deadshot", augmentname);
  }

  return 0;
}

function private function_118a750cc1c2ff3d(sparams) {
  assert(isPlayer(sparams.eattacker));
  assert(sparams.eattacker function_f27a2bfb4902ca5e(#"deadshot_first_strike"));
  damage = sparams.idamage ?? 0;

  if(!sparams.sweapon.ismelee && sparams.smeansofdeath != "MOD_MELEE" && sparams.biscritical && self.health == self.maxhealth) {
    var_2b5d1dc7ccc7c88 = level.zombie_augments[#"deadshot_first_strike"].var_883197ffe5ffe739 ?? 1;
    damage += damage * var_2b5d1dc7ccc7c88;
  }

  return damage;
}

function private function_f3f07902c4598c75() {
  self notify(#"hash_b7930b774aecab60");
  self endon(#"hash_b7930b774aecab60");
  self endon(#"death_or_disconnect");
  self endon(#"hash_d5e050b582b3e10e");

  while(true) {
    self waittill(#"weapon_fired");
    self.var_23d222901fd86844 = function_d6398ca4a183ff95();
    wait 0.05;
  }
}

function private function_d6398ca4a183ff95() {
  var_72a3a898934945d4 = level.zombie_augments[#"deadshot_critical_efficiency"].var_572a2ba4c713871 ?? 0.25;
  var_72a3a898934945d4 *= 100;

  if(utility::percent_chance(var_72a3a898934945d4)) {
    return true;
  }

  return false;
}

function private function_7653f5f9d17269d5(sparams) {
  assert(isPlayer(sparams.eattacker));
  assert(sparams.eattacker function_f27a2bfb4902ca5e(#"deadshot_critical_efficiency"));
  damage = sparams.idamage ?? 0;

  if(sparams.biscritical) {
    player = sparams.eattacker;
    currentweapon = player getcurrentweapon();

    if(!currentweapon.ismelee) {
      if(player.var_23d222901fd86844) {
        player.var_23d222901fd86844 = undefined;

        if(currentweapon.isdualwield) {
          var_7f0694a51f7a6d5b = player getweaponammoclip(currentweapon, "left");
          var_e7c73d50dea3e324 = player getweaponammoclip(currentweapon, "right");
          var_b11feea92c35d08e = weaponclipsize(currentweapon);

          if(var_7f0694a51f7a6d5b < var_b11feea92c35d08e) {
            var_7f0694a51f7a6d5b += 1;
            player setweaponammoclip(currentweapon, var_7f0694a51f7a6d5b, "left");
          }

          if(var_e7c73d50dea3e324 < var_b11feea92c35d08e) {
            var_e7c73d50dea3e324 += 1;
            player setweaponammoclip(currentweapon, var_e7c73d50dea3e324, "right");
          }
        } else {
          clipcount = player getweaponammoclip(currentweapon);
          var_f539963d96f7d4f6 = weaponclipsize(currentweapon);

          if(clipcount < var_f539963d96f7d4f6) {
            clipcount++;
            player setweaponammoclip(currentweapon, clipcount);
            player playlocalsound("uin_perk_aug_deadshot_criteff");
          }
        }
      }
    }
  }

  return damage;
}

function private function_276c23cb35b55493(sparams) {
  assert(isPlayer(sparams.eattacker));
  assert(sparams.eattacker function_f27a2bfb4902ca5e(#"deadshot_fmj"));
  damage = sparams.idamage ?? 0;

  if(sparams.biscritical) {
    var_2b5d1dc7ccc7c88 = level.zombie_augments[#"deadshot_fmj"].var_3b1cf687f89667a6 ?? 0.05;
    damage += damage * var_2b5d1dc7ccc7c88;
  }

  return damage;
}

function private function_71bb946e6640a456(sparams) {
  assert(isPlayer(sparams.eattacker));
  assert(sparams.eattacker function_f27a2bfb4902ca5e(#"hash_77edf3a400766200"));
  damage = sparams.idamage ?? 0;
  player = sparams.eattacker;

  if(!isDefined(player.var_7e58da4ba1db7867)) {
    player.var_7e58da4ba1db7867 = self;
  }

  if(player.var_7e58da4ba1db7867 == self) {
    if(isDefined(self.last_dmg_struct) && player === self.last_dmg_struct.eattacker) {
      time = gettime();
      var_914f035412123e84 = self.last_dmg_struct.timehit;

      if(time - var_914f035412123e84 <= 3000) {
        if(!isDefined(self.var_75a1365fb1f7bfec)) {
          self.var_75a1365fb1f7bfec = 0;
        }

        self.var_75a1365fb1f7bfec++;
        var_2b5d1dc7ccc7c88 = level.zombie_augments[#"hash_77edf3a400766200"].var_875eed6900842e11 ?? 0.02;
        var_bc302a7745c697c0 = level.zombie_augments[#"hash_77edf3a400766200"].var_ba79e88780fa6479 ?? 0.2;
        var_2b5d1dc7ccc7c88 *= self.var_75a1365fb1f7bfec;

        if(var_2b5d1dc7ccc7c88 > var_bc302a7745c697c0) {
          var_2b5d1dc7ccc7c88 = var_bc302a7745c697c0;
        }

        damage += damage * var_2b5d1dc7ccc7c88;
      } else {
        self.var_75a1365fb1f7bfec = 0;
      }
    }
  } else {
    player.var_7e58da4ba1db7867 = self;
  }

  return damage;
}

function on_ai_killed(sparams) {
  if(isPlayer(sparams.eattacker)) {
    if(sparams.eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_deadshot", #"deadshot_dead_heat")) {
      distance = distance2dsquared(sparams.eattacker.origin, self.origin);
      var_919311023721c88 = level.zombie_augments[#"deadshot_dead_heat"].var_7d46474d7abc5b31 ?? 45;
      var_919311023721c88 *= var_919311023721c88;

      if(distance <= var_919311023721c88) {
        duration = level.zombie_augments[#"deadshot_dead_heat"].duration ?? 5;
        speedup = level.zombie_augments[#"deadshot_dead_heat"].var_f6160cc5a29861b2 ?? 0.05;

        if(!sparams.eattacker common::function_8ff835bf23198a0("deadshot_dead_heat")) {
          sparams.eattacker weapons::addextramovespeed("deadshot_dead_heat", speedup);
          sparams.eattacker common::function_ac4bf3256b2545e3("deadshot_dead_heat", speedup);
          sparams.eattacker weapons::updatemovespeedscale();
          sparams.eattacker playlocalsound(#"hash_11fb3861267ea078");
        }

        sparams.eattacker thread function_4bd149adf9431ff0(duration);
      }
    }
  }
}

function function_4bd149adf9431ff0(duration) {
  self notify(#"hash_95a5bdb9d24645c5");
  self endon(#"hash_95a5bdb9d24645c5");
  self endon(#"disconnect");
  wait duration;

  if(common::function_8ff835bf23198a0("deadshot_dead_heat")) {
    weapons::removeextramovespeed("deadshot_dead_heat");
    common::function_d85a92c557ea5a52("deadshot_dead_heat");
    weapons::updatemovespeedscale();
    self.var_58b35c5c77c81be7 = 0;
  }

  waitframe();
}