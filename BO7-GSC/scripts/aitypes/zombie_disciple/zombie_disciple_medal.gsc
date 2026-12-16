/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_disciple\zombie_disciple_medal.gsc
*********************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\utility;

#namespace namespace_95013f04ec31db82;

function function_1608872af183cf53() {
  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", self.animsetname, &on_killed_medal);
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(victim.var_10f573f354866b22.size >= 5) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_disciplined");

    if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
      utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_disciplined");
    }
  }
}