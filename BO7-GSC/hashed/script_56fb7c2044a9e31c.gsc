/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_56fb7c2044a9e31c.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\utility;

#namespace namespace_364f9c151dd9d9e8;

function function_b19f39e07ee0d40d() {
  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", self.animsetname, &on_killed_medal);
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(!istrue(victim.var_865aafa52f1e6798)) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_589f5b377222d282");
    return;
  }

  namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_35829f0b13d93fb9");
}