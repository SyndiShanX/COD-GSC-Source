/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2e54049e99139489.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_2a6c4ff2bdc19645;

function execute(params) {
  scriptable = params.scriptable;
  var_985da84c1a3a2aa0 = anglestoright(self.angles) * params.spawndirection.x;
  var_e3eb0afdf490177f = anglesToForward(self.angles) * params.spawndirection.y;
  var_980aaf00e75507bf = anglestoup(self.angles) * params.spawndirection.z;
  spawn_vector = var_985da84c1a3a2aa0 + var_e3eb0afdf490177f + var_980aaf00e75507bf;
  var_4d43cdb89a84569b = utility::drop_to_ground(self.origin + spawn_vector, 1);
  var_4d43cdb89a84569b = getclosestpointonnavmesh(var_4d43cdb89a84569b);
  var_ecf37e1fb335f3cc = params.payload ?? calcscriptablepayloadgravityarc(self.origin, var_4d43cdb89a84569b);
  spawnscriptable(scriptable, var_4d43cdb89a84569b, self.angles, undefined, var_ecf37e1fb335f3cc);
}