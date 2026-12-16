/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_abom\zombie_abom_medal.gsc
***********************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\utility;

#namespace namespace_117dd5f91d46b96e;

function function_69609f334e1c25a7() {
  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", self.animsetname, &on_killed_medal);
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_decapitated");

  if(victim.last_dmg_struct.var_64c8bb12f016e6ac) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_opportunist");
  }
}