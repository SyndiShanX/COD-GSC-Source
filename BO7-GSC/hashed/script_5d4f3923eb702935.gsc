/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5d4f3923eb702935.gsc
**********************************************/

#using script_3f182ddb21e37fd3;
#using scripts\autotests\autotests_utility_bot;

#namespace namespace_3637061638c5e37a;

function event_handler[testautomation] main() {
  function_6b8b68fa6ee6a023("spawnbot", &function_78bf9bfabcac6102, "core");
  function_6b8b68fa6ee6a023("kickallbots", &function_62fd8dc6be0c8817, "core");
}

function private function_78bf9bfabcac6102(params) {
  res = spawnStruct();
  res.var_79e0dd89ce7d01e7 = 0;
  spawndata = spawnStruct();

  if(isarray(params.origin) && params.origin.size == 3) {
    spawndata.origin = (params.origin[0], params.origin[1], params.origin[2]);

    if(isarray(params.angles) && params.angles.size == 3) {
      spawndata.angles = (params.angles[0], params.angles[1], params.angles[2]);
    } else {
      spawndata.angles = (0, 0, 0);
    }

    bot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(undefined, spawndata);

    if(bot) {
      bot namespace_7f6baf0172616aef::disable_movement();
    } else {
      res.var_79e0dd89ce7d01e7 = 2;
    }
  } else {
    res.var_79e0dd89ce7d01e7 = 1;
  }

  return res;
}

function private function_62fd8dc6be0c8817() {
  namespace_7f6baf0172616aef::kick_all_bots();
}