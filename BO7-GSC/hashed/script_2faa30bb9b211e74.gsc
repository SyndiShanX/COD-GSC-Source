/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2faa30bb9b211e74.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\utility;

#namespace namespace_d8848f4bfd5eba87;

function function_837d19342ee3d28a() {
  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", self.animsetname, &on_killed_medal);
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(victim.var_230f67028bfbd124 && victim.var_fd553a3e336c17f7 < gettime() && victim.last_dmg_struct.biscritical) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_eda2670de6cc9568");
  }
}