/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31745f90afc66988.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_398a4aa1ed16f280;

function execute(params) {
  spawn_list = params.itemspawnlist;

  if(getgametypenamekey() == "zm_rb" && isarray(params.var_f8e0a540d478b98b)) {
    round_number = [[level.var_3e1f2c9181cb3691]]() ?? 1;

    for(i = 0; i < params.var_f8e0a540d478b98b.size; i++) {
      if(round_number >= params.var_f8e0a540d478b98b[i].var_3b5d875b39c01c3e) {
        spawn_list = params.var_f8e0a540d478b98b[i].itemspawnlist;
      }
    }
  }

  var_985da84c1a3a2aa0 = anglestoright(self.angles) * params.spawndirection.x;
  var_e3eb0afdf490177f = anglesToForward(self.angles) * params.spawndirection.y;
  var_980aaf00e75507bf = anglestoup(self.angles) * params.spawndirection.z;
  spawn_vector = var_985da84c1a3a2aa0 + var_e3eb0afdf490177f + var_980aaf00e75507bf;
  var_4d43cdb89a84569b = utility::drop_to_ground(self.origin + spawn_vector, 1);
  var_4d43cdb89a84569b = getclosestpointonnavmesh(var_4d43cdb89a84569b);
  spawn_options = common_item::function_b94327aa4c1b718b(var_4d43cdb89a84569b, self);

  if(params.var_c580c0e8b49f1fcc) {
    nearbyplayers = getplayersinradius(self.origin, params.var_8ec0c623ded38805);

    foreach(player in nearbyplayers) {
      if(!isDefined(spawn_options.var_4a4b419f66681601)) {
        spawn_options.var_4a4b419f66681601 = [];
      }

      spawn_options.var_4a4b419f66681601[spawn_options.var_4a4b419f66681601.size] = player;
    }
  }

  level common_item::function_38cde6a6acb68ea6(spawn_list, params.itemcount, spawn_options);
}