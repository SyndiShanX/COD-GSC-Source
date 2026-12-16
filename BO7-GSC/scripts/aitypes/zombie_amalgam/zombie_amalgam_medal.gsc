/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_amalgam\zombie_amalgam_medal.gsc
*******************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\utility;

#namespace namespace_35a15686b39cfad9;

function function_3e2ebd0315b2a350() {
  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", self.animsetname, &on_killed_medal);
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_exorcised");

  if(victim.var_1e965f25e58fcda6 >= 5) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_amputator");
  }

  if(!victim.var_19c07e250767547) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_malpractice");
  }
}