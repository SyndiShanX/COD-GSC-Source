/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_783d13cb62dffc8e.gsc
**********************************************/

#using scripts\common\ai\ai_spawn_director;
#using scripts\common\utility;

#namespace namespace_3942eebf980e46e1;

function precache(classname, aitypescriptbundle) {
  if(level.var_8b41e813c943b14f) {
    return;
  }

  level.var_8b41e813c943b14f = 1;
  utility::registersharedfunc(#"zombie_viper", #"hash_92c23ca347488bd8", &function_56e72d0c65bf972b);
}

function private function_56e72d0c65bf972b(aitype, origin, angle, team) {
  user_data = {};
  group_id = ai_spawn_director::function_e19f6a00c4bb7490("zombie_viper_eject", 0, 1, 1, 1);
  function_64ac8c4e752f4dca(group_id, 0);
  ai_spawn_director::function_35aa3b1d92cd8207("OnSpawned", group_id, &function_e835375bcabb9b49, user_data);
  ai_spawn_director::function_9893a28f1d682a28(group_id, aitype, origin, angle, undefined, undefined, undefined, team);
  user_data waittill(#"hash_f3e7067470da7bc4", agent);
  return agent;
}

function private function_e835375bcabb9b49(groupid, userdata, agent, var_6d63bc1fea0a37c2) {
  userdata notify(#"hash_f3e7067470da7bc4", agent);
}