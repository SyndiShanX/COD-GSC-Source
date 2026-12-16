/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_c8989eecda77f6a.gsc
*********************************************/

#namespace namespace_869bc08690080498;

function function_10fbebbd3b84aa3e(taskid) {
  self.var_7e46b2ec66222b8e = function_46f9072493651dc9(self.var_7e46b2ec66222b8e);

  if(self.var_7e46b2ec66222b8e.size > 0) {
    return anim.success;
  }

  return anim.failure;
}

function function_4bf7c598a5bc40f7(taskid) {
  var_55e80e417473adfe = self.var_c6cd6511556ae4e4 ?? 1;
  var_7df6a590dfd9d111 = self.health / self.maxhealth;

  if(var_55e80e417473adfe - var_7df6a590dfd9d111 >= 0.2) {
    return anim.success;
  }

  return anim.failure;
}