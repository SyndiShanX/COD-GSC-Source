/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_536192092a8b8825.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\values;
#using scripts\common\weapon;

#namespace specialty_melee_without_swap;

function autoexec main() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  bundle = level.perkbundles["specialty_melee_without_swap"];

  if(!isDefined(bundle)) {
    return;
  }

  specialties = [];

  foreach(specialty in bundle.specialties) {
    specialties[specialties.size] = specialty.bundle;
  }

  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_melee_without_swap", &function_97ff12cdb830f579, &function_fea7d15986542ea0, ["specialty_hand_to_hand"]);
  }
}

function function_b767ad1975b3f2fb() {
  bundle = level.perkbundles["specialty_melee_without_swap"];
}

function private function_97ff12cdb830f579() {
  thread function_9a7642863ee4d60e();
}

function private function_fea7d15986542ea0() {
  self notify(#"hash_11453263d2e9457c");
  self.meleewithoutswap = undefined;
  val::set("meleewithoutswap", "weapon_switch", 1);
}

function private function_9a7642863ee4d60e() {
  self notify(#"hash_76ce082c5a448503");
  self endon(#"hash_76ce082c5a448503");
  self endon(#"death_or_disconnect");
  self endon(#"hash_11453263d2e9457c");

  while(true) {
    self waittill(#"weapon_change", newweapon);

    if(weapon::function_597e1c0b6df2fada(newweapon.basename)) {
      thread function_81f1f04abfd0180(newweapon);
    }
  }
}

function private function_81f1f04abfd0180(var_11a4e37204810f49) {
  self notify(#"hash_b0751a785e83e2dd");
  self endon(#"hash_b0751a785e83e2dd");
  self endon(#"death_or_disconnect");
  self endon(#"hash_11453263d2e9457c");
  self endon(#"weapon_change");

  while(!self meleeButtonPressed()) {
    waitframe();
  }

  var_7634e6877c7e7f5f = self function_ca1904a5dd87fd53();

  if(var_7634e6877c7e7f5f && var_7634e6877c7e7f5f != var_11a4e37204810f49) {
    return;
  }

  val::set("meleewithoutswap", "weapon_switch", 0);
  self.meleewithoutswap = 1;
  thread function_2c37ba348b355142(var_11a4e37204810f49);
}

function private function_2c37ba348b355142(var_11a4e37204810f49) {
  self notify(#"hash_aa7638cbe155aa62");
  self endon(#"hash_aa7638cbe155aa62");
  self endon(#"death_or_disconnect");
  self endon(#"hash_11453263d2e9457c");

  while(true) {
    self waittill(#"weapon_change", newweapon);

    if(newweapon == var_11a4e37204810f49) {
      self.meleewithoutswap = undefined;
      val::set("meleewithoutswap", "weapon_switch", 1);
      return;
    }
  }
}