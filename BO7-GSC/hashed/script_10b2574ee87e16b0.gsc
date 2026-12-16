/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_10b2574ee87e16b0.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_leap_attack.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_f8bc17e1ba411e57;

function function_1f3fb977dca576aa() {
  namespace_f0563419ebc8af00::function_a546b564e51125f();
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_abb30dd52666fa44);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_893bd0412b7bf147);
  callback::get_template(self.animsetname) callback::add("zombie_melee", &function_cc0afc8608802523);
  callback::get_template(self.animsetname) callback::add("on_zombie_leap_hit", &function_cc0afc8608802523);
}

function function_9af3c36e27d05704() {
  self.var_38d233852f7395bb = "leap_attack_in";

  if(!isDefined(self.var_577dec43cf1caedf)) {
    self.var_577dec43cf1caedf = 1;
  }

  self function_786bb6aa1b76c7ee("leap_max_target_count", self.var_577dec43cf1caedf);
  namespace_f0563419ebc8af00::function_6d2fd2ce4f250de7();
  thread function_ac8b654690a4ef25();
  thread function_7bb3fd556ad2d73c();
}

function private function_ac8b654690a4ef25() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_ae62ee347dfb1207");

    if(isPlayer(self.enemy)) {
      self.var_43acac8796301e81 = self.enemy;
      self.var_43acac8796301e81 function_a58e1bd7ca9f6222("leap_attack");
      callback::callback(#"hash_bff79b6f9fd68943", {
        #target: self.var_43acac8796301e81
      });
    }

    self.var_542134bab16723fb = self.var_a13bed1ac47e1b2c;
    self.var_a13bed1ac47e1b2c = 1;
  }
}

function private function_7bb3fd556ad2d73c() {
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

function private function_abb30dd52666fa44(params) {
  if(isDefined(self.var_43acac8796301e81)) {
    self.var_43acac8796301e81 function_31d0b50675d9d6e("leap_attack");
  }
}

function private function_893bd0412b7bf147(params) {
  namespace_f0563419ebc8af00::function_ce26f025818b5726(0);
}

function private function_cc0afc8608802523(params) {
  if(isDefined(params.var_2d2aab21299551f8) || isDefined(params.var_c146e72268eb8492)) {
    thread function_c97277d9dc4a067d();
  }
}

function private function_c97277d9dc4a067d() {
  self endon(#"death");
  utility::function_32b24db3127bff40("bite", "bite");
  wait 0.5;

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("bite", "off");
  }
}