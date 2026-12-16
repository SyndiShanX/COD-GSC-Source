/*********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_vermin\zombie_vermin_leap_attack.gsc
*********************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_leap_attack.gsc;
#using scripts\common\callbacks;

#namespace namespace_4dc06653e23a2c4e;

function function_e048cfb0a8e71467() {
  namespace_f0563419ebc8af00::function_a546b564e51125f();
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_b7dd02b2f0d6a2c1);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_a4944ca11f0ecb0e);
}

function function_1f500bb4115a98bf() {
  self.var_38d233852f7395bb = "leap_attack_in";

  if(!isDefined(self.var_577dec43cf1caedf)) {
    self.var_577dec43cf1caedf = 1;
  }

  self function_786bb6aa1b76c7ee("leap_max_target_count", self.var_577dec43cf1caedf);
  namespace_f0563419ebc8af00::function_6d2fd2ce4f250de7();
  thread function_a20e9207db32b2be();
  thread function_c90fbb7c1378982b();
}

function private function_a20e9207db32b2be() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_ae62ee347dfb1207");

    if(isPlayer(self.enemy)) {
      self.var_43acac8796301e81 = self.enemy;
      self.var_43acac8796301e81 function_a58e1bd7ca9f6222("leap_attack");
    }

    self.var_542134bab16723fb = self.var_a13bed1ac47e1b2c;
    self.var_a13bed1ac47e1b2c = 1;
  }
}

function private function_c90fbb7c1378982b() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_6646263156589082");

    if(isalive(self.var_43acac8796301e81)) {
      self.var_43acac8796301e81 function_31d0b50675d9d6e("leap_attack");
      self.var_43acac8796301e81 = undefined;
    }

    self.var_a13bed1ac47e1b2c = self.var_542134bab16723fb;
    self.var_542134bab16723fb = undefined;
  }
}

function private function_b7dd02b2f0d6a2c1(params) {
  if(isDefined(self.var_43acac8796301e81)) {
    self.var_43acac8796301e81 function_31d0b50675d9d6e("leap_attack");
  }
}

function private function_a4944ca11f0ecb0e(params) {
  namespace_f0563419ebc8af00::function_ce26f025818b5726(0);
}