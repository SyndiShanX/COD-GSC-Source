/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2dfa5ec484fda770.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\utility;

#namespace namespace_44afd8038744623;

function function_4c300e7d7d59919e() {
  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", self.animsetname, &on_killed_medal);
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(!isDefined(self.var_99f32c6cceea7b6b)) {
    self.var_99f32c6cceea7b6b = 0;
  }

  if(self.var_99f32c6cceea7b6b == 0) {
    thread function_39c519ee3ad4e95c();
  }

  self.var_99f32c6cceea7b6b++;

  if(self.var_99f32c6cceea7b6b % 3 == 0) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_eafde3ec31b0b65c");
  }
}

function private function_39c519ee3ad4e95c() {
  wait 0.1;

  if(isDefined(self)) {
    self.var_99f32c6cceea7b6b = 0;
  }
}