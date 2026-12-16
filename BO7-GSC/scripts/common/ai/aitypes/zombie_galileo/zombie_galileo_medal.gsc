/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_galileo\zombie_galileo_medal.gsc
*****************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\utility;

#namespace namespace_5096037c056be12a;

function function_6a00ce83890d953b() {
  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", self.animsetname, &on_killed_medal);
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_drivefailure");

  if(victim.combatstarttime && gettime() - victim.combatstarttime <= 10000) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_maxefficiency");
  }
}