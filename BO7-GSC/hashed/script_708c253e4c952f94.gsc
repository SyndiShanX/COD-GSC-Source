/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_708c253e4c952f94.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\utility\weapon_utility;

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

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"quick_rounds_back"][rarity];
  self.var_6278592a3c19b116 = var_337abaf6a67108d0.var_c1b5896ab0230f04;
  self.var_47e615176bab17f6 = var_337abaf6a67108d0.var_d6ad21af0a77e4c8;
  self.var_2165c6047733ca60 = var_337abaf6a67108d0.var_1e810d31eabcd9d2;
  self.var_8d8f3ba97cbdb39e = var_337abaf6a67108d0.var_ca61406eeba8ca76;
  self.var_51f7554051e51c4c = var_337abaf6a67108d0.var_57579505fd474827;
  self.var_77b2a06152134de2 = var_337abaf6a67108d0.var_ad379bd56878cf4d;
  return true;
}

function private function_27e23881e5a37b5c(params) {
  attacker = params.attacker ?? params.eattacker;
  current_weapon = params.sweapon ?? params.objweapon;

  if(isweapon(current_weapon) && attacker.var_6278592a3c19b116 && function_3570a8eeb582562c(attacker, current_weapon)) {
    current_time = gettime();
    duration = attacker.var_6278592a3c19b116;
    attacker function_ca2e5f490ad5fa48(current_time, duration);
    attacker function_c563a32a0faeb144(current_time);

    if(attacker function_15d936e87b8255bd()) {
      var_a5fca900d7d33d60 = attacker.var_47e615176bab17f6;
      random_value = randomint(100);

      if(random_value < var_a5fca900d7d33d60) {
        var_58da65984ec56b0a = attacker.var_51f7554051e51c4c;

        if(var_58da65984ec56b0a) {
          current_ammo = attacker getweaponammoclip(current_weapon);
        } else {
          current_ammo = attacker getweaponammostock(current_weapon);
        }

        var_190894ce0c721ef8 = attacker.var_2165c6047733ca60;
        var_17288c980ed90bb1 = current_ammo + var_190894ce0c721ef8;

        if(var_58da65984ec56b0a) {
          attacker setweaponammoclip(current_weapon, var_17288c980ed90bb1);
        } else {
          attacker setweaponammostock(current_weapon, var_17288c980ed90bb1, 1);
        }

        if(attacker.var_77b2a06152134de2) {
          attacker playlocalsound(attacker.var_77b2a06152134de2);
        }
      }
    }
  }
}

function private function_3570a8eeb582562c(eattacker, current_weapon) {
  var_986e11544cc674e6 = weapon::iskillstreakweapon(current_weapon);
  var_2c9f9fc75dbcc38 = weapon_utility::isgrenadeweapon(current_weapon);
  var_be900a124a8a02c6 = eattacker getcurrentweapon() == current_weapon;
  var_5418253ed5dabd77 = !current_weapon.reloaddisabled && !var_986e11544cc674e6 && !var_2c9f9fc75dbcc38 && var_be900a124a8a02c6;
  return var_5418253ed5dabd77;
}

function private function_ca2e5f490ad5fa48(current_time, var_e32f2ca99d8414e3) {
  var_7e4a8fa5e67bd230 = self.var_17a276e080a751ca ?? [];
  var_6d766cb6036f1456 = [];

  foreach(time in var_7e4a8fa5e67bd230) {
    if(time + var_e32f2ca99d8414e3 > current_time) {
      var_6d766cb6036f1456[var_6d766cb6036f1456.size] = time;
    }
  }

  self.var_17a276e080a751ca = var_6d766cb6036f1456;
}

function private function_c563a32a0faeb144(current_time) {
  self.var_17a276e080a751ca[self.var_17a276e080a751ca.size] = current_time;
}

function private function_15d936e87b8255bd() {
  var_17cc3bfddf9ef718 = self.var_8d8f3ba97cbdb39e;
  return self.var_17a276e080a751ca.size >= var_17cc3bfddf9ef718;
}

function private function_c51f1692ecb73bfe() {
  self.var_6278592a3c19b116 = undefined;
  self.var_47e615176bab17f6 = undefined;
  self.var_2165c6047733ca60 = undefined;
  self.var_8d8f3ba97cbdb39e = undefined;
  self.var_51f7554051e51c4c = undefined;
  self.var_77b2a06152134de2 = undefined;
}