/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1d6780dc9a6d24b4.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_5560f3066718e34c;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace namespace_cead1df19ca89f69;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"quick_rounds_back", &init);
}

function init() {
  utility::registersharedfunc(#"quick_rounds_back", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"quick_rounds_back", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  callback::add(#"on_ai_killed", &function_27e23881e5a37b5c);
  callback::add(#"player_death", &function_27e23881e5a37b5c);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_6a53e73c69aa08cc = {
    #var_771bfe6acfb7ecf2: [], #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_27e23881e5a37b5c(params) {
  current_weapon = params.sweapon ?? params.objweapon;

  if(!isweapon(current_weapon)) {
    return;
  }

  attacker = params.attacker ?? params.eattacker;
  var_8518bc70490b1044 = attacker.var_6a53e73c69aa08cc;

  if(!var_8518bc70490b1044) {
    return;
  }

  var_ccbf218869d99192 = var_8518bc70490b1044.bundle;

  if(var_ccbf218869d99192.var_c1b5896ab0230f04 && function_3570a8eeb582562c(attacker, current_weapon)) {
    current_time = gettime();
    duration = var_ccbf218869d99192.var_c1b5896ab0230f04;
    attacker function_ca2e5f490ad5fa48(var_8518bc70490b1044, current_time, duration);
    attacker function_c563a32a0faeb144(var_8518bc70490b1044, current_time);

    if(attacker function_15d936e87b8255bd(var_8518bc70490b1044, var_ccbf218869d99192)) {
      var_a5fca900d7d33d60 = var_ccbf218869d99192.var_d6ad21af0a77e4c8;
      random_value = randomint(100);

      if(random_value < var_a5fca900d7d33d60) {
        var_58da65984ec56b0a = var_ccbf218869d99192.var_57579505fd474827;
        var_b22e3b73bc8da820 = var_58da65984ec56b0a && function_7b564354201b30ca(current_weapon);

        if(var_b22e3b73bc8da820) {
          current_ammo = attacker getweaponammoclip(current_weapon);
        } else {
          current_ammo = attacker getweaponammostock(current_weapon);
        }

        var_95c8dd0af5394485 = var_ccbf218869d99192.var_1e810d31eabcd9d2;
        var_17288c980ed90bb1 = current_ammo + var_95c8dd0af5394485;

        if(var_b22e3b73bc8da820) {
          attacker setweaponammoclip(current_weapon, var_17288c980ed90bb1);
        } else {
          attacker setweaponammostock(current_weapon, var_17288c980ed90bb1, 1);
        }

        if(var_ccbf218869d99192.var_ad379bd56878cf4d) {
          attacker playlocalsound(var_ccbf218869d99192.var_ad379bd56878cf4d);
        }
      }
    }
  }
}

function private function_7b564354201b30ca(weapon) {
  isprojectile = weapon_utility::function_186e07887b6bbeb1(weapon);
  isknife = weapon_utility::isknifeonly(weapon);

  if(isprojectile && isknife) {
    return false;
  }

  return true;
}

function private function_3570a8eeb582562c(eattacker, current_weapon) {
  var_986e11544cc674e6 = weapon::iskillstreakweapon(current_weapon);
  var_2c9f9fc75dbcc38 = weapon_utility::isgrenadeweapon(current_weapon);
  var_be900a124a8a02c6 = eattacker getcurrentweapon() == current_weapon;
  var_5418253ed5dabd77 = !current_weapon.reloaddisabled && !var_986e11544cc674e6 && !var_2c9f9fc75dbcc38 && var_be900a124a8a02c6;
  return var_5418253ed5dabd77;
}

function private function_ca2e5f490ad5fa48(var_da55798eb12048a0, current_time, var_e32f2ca99d8414e3) {
  var_7e4a8fa5e67bd230 = var_da55798eb12048a0.var_771bfe6acfb7ecf2;
  var_6d766cb6036f1456 = [];

  foreach(time in var_7e4a8fa5e67bd230) {
    if(time + var_e32f2ca99d8414e3 > current_time) {
      var_6d766cb6036f1456[var_6d766cb6036f1456.size] = time;
    }
  }

  var_da55798eb12048a0.var_771bfe6acfb7ecf2 = var_6d766cb6036f1456;
}

function private function_c563a32a0faeb144(var_da55798eb12048a0, current_time) {
  var_da55798eb12048a0.var_771bfe6acfb7ecf2[var_da55798eb12048a0.var_771bfe6acfb7ecf2.size] = current_time;
}

function private function_15d936e87b8255bd(var_da55798eb12048a0, bundle) {
  var_17cc3bfddf9ef718 = bundle.var_ca61406eeba8ca76;
  return var_da55798eb12048a0.var_771bfe6acfb7ecf2.size >= var_17cc3bfddf9ef718;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_6a53e73c69aa08cc = undefined;
}