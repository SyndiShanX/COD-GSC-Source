/***************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_vermin\zombie_vermin_medal.gsc
***************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\utility;

#namespace namespace_cb76c35e210b080e;

function function_5b9d1100ed8bd937() {
  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", self.animsetname, &on_killed_medal);
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(!isDefined(self.var_93d77cde2f2272f6)) {
    self.var_93d77cde2f2272f6 = 0;
  }

  if(self.var_93d77cde2f2272f6 == 0) {
    thread function_1ffa4f4a646a34f1();
  }

  self.var_93d77cde2f2272f6++;

  if(self.var_93d77cde2f2272f6 % 3 == 0) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_pesticide");
  }
}

function private function_1ffa4f4a646a34f1() {
  wait 0.1;

  if(isDefined(self)) {
    self.var_93d77cde2f2272f6 = 0;
  }
}