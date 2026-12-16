/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7ea6a500235b9e44.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\utility;

#namespace namespace_4505b2cf75d7d256;

function function_17a7f10d4c86dd8f() {
  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", self.animsetname, &on_killed_medal);
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(!victim.var_767be00663f05e7c) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_prophetic");

    if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
      utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_prophetic");
    }
  }
}