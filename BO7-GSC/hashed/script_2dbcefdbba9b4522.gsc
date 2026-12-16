/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2dbcefdbba9b4522.gsc
**********************************************/

#using script_1187904f70bad0ea;

#namespace namespace_636cb8a8ba015294;

function function_91b640605bc9d0dd(taskid) {
  target = self.enemy;

  if(!isalive(target)) {
    return anim.failure;
  }

  if(zombie_deathworm::function_c1592b3e647c3368(target.origin)) {
    return anim.failure;
  }

  return anim.success;
}