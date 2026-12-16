/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4a772174526029cf.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_25ed1b468c0f1105;

function function_3f56867e574958e9(taskid, params) {
  if(!utility::ent_flag("in_pain")) {
    return anim.failure;
  }

  return anim.success;
}