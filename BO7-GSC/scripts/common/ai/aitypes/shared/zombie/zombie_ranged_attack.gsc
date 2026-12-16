/****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_ranged_attack.gsc
****************************************************************************/

#using script_359b0b3edb7487ee;

#namespace namespace_96f746e657c877bf;

function function_db81cd93849689a8() {
  if(!self.var_d6894f01a36b4ff3.var_61f7cb9d1effbf0a) {
    return;
  }

  thread function_c1583b59d9b9ef64();
  self._blackboard.var_3c7d7ae944556d92 = int(self.var_d6894f01a36b4ff3.var_26c04115883926d8 * 1000);
  self._blackboard.var_3c5a84e9442f3bd8 = int(self.var_d6894f01a36b4ff3.var_26e35715885f9ef2 * 1000);
  self._blackboard.var_d751dec818290f98 = self.var_d6894f01a36b4ff3.var_9d909c03fc59c1b1;
  self.var_7f8ab9bb9f4957fc = &function_2408adb3cab0c16c;
}

function function_47b45e3466edfdf7() {
  return istrue(self._blackboard.zombieunreachableisattacking);
}

function function_682e338a9aead066() {
  self._blackboard.zombieunreachableisattacking = 1;
  self._blackboard.var_7ba1c73f07fdd7ae = randomint(2) == 0;
  self notify(#"ranged_attack_enemy_start");
}

function private function_c1583b59d9b9ef64() {
  self endon(#"death");

  while(true) {
    self waittill(#"ranged_attack_enemy_start");
    namespace_f9f4f8315bc0e2b7::function_8b1372bc3a2d158e(self.enemy);
  }
}

function private function_2408adb3cab0c16c(idamage, eattacker, objweapon, smeansofdeath, vpoint) {
  if(eattacker.grenadeweapon && objweapon == eattacker.grenadeweapon) {
    if(eattacker.var_d6894f01a36b4ff3.var_794ee7b60b0d8ed5 && isDefined(eattacker.var_ced508e717e4c5d7)) {
      idamage = int(ceil(idamage * eattacker.var_ced508e717e4c5d7));

      if(eattacker.var_7977644af14eab4e) {
        idamage = minint(idamage, eattacker.maxdamagecap);
      }
    } else if(isDefined(eattacker.var_ed7e32b499cce4e0)) {
      idamage = eattacker.var_ed7e32b499cce4e0;
    }
  }

  return idamage;
}