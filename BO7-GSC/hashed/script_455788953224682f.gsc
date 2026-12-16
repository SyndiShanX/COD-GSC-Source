/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_455788953224682f.gsc
**********************************************/

#using script_1187904f70bad0ea;

#namespace namespace_6698c489bf4d184b;

function function_284eac25f3c3cc2(taskid) {
  target = self.enemy;

  if(!isalive(target)) {
    return anim.failure;
  }

  if(abs(target.origin[2] - self.origin[2]) > 100) {
    return anim.failure;
  }

  if(!self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_427eba39f3528f32) {
    return anim.failure;
  }

  closest_tacpoint = findclosesttacpoint(target.origin);

  if(isDefined(closest_tacpoint)) {
    var_60aa9b3c1e06d816 = function_f1f8a8f5f26409b5(closest_tacpoint);

    if(var_60aa9b3c1e06d816 < 1000) {
      return anim.failure;
    }
  }

  if(zombie_deathworm::function_c1592b3e647c3368(target.origin)) {
    return anim.failure;
  }

  return anim.success;
}