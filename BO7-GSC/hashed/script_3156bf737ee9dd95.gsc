/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3156bf737ee9dd95.gsc
**********************************************/

#using script_3f182ddb21e37fd3;
#using scripts\autotests\autotests;

#namespace namespace_ae9579b9309358c4;

function event_handler[testautomation] main() {
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("getfunctionlist", &function_e6cc3390af1141c6, "core");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("getfunctioncategories", &function_3837900a5764a052, "core");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("getfunctionlistbycategory", &function_e80cb53d3b712563, "core");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("getgametype", &function_1b7efe739b5a076d, "core");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("getmapname", &function_f72bf92c2c5952cc, "core");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("getplayerunoid", &function_aee7e0cd19f78c44, "core");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("getplayerposition", &function_c10190ea2b823dd0, "core");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("teleportplayer", &teleport_player, "core");
}

function private function_e6cc3390af1141c6() {
  return level.var_b0d971f557f68ee1.var_cd168e2e3fc27659 ?? [];
}

function private function_3837900a5764a052() {
  categories = [];

  foreach(category in level.var_b0d971f557f68ee1.var_d7e300661ef0dae7) {
    categories = arraycombineunique(categories, [category]);
  }

  return categories;
}

function private function_e80cb53d3b712563(params = undefined) {
  category_name = params.category;

  if(!category_name) {
    return namespace_3637061638c5e37a::function_8ecfff37b1877ba2(13, "RPC category is required. Provide the category parameter.");
  }

  category_key = tolower(category_name);
  functions = [];

  foreach(index, var_cb8a9f5fc1b59d3b in level.var_b0d971f557f68ee1.var_d7e300661ef0dae7) {
    if(var_cb8a9f5fc1b59d3b == category_key) {
      functions[functions.size] = level.var_b0d971f557f68ee1.var_cd168e2e3fc27659[index];
    }
  }

  if(!functions.size) {
    return namespace_3637061638c5e37a::function_8ecfff37b1877ba2(14, "Requested RPC category -->" + category_name + "<-- is not found in the registered list");
  }

  return functions;
}

function private function_f72bf92c2c5952cc() {
  autotests::function_f72bf92c2c5952cc();
}

function private function_1b7efe739b5a076d() {
  autotests::function_1b7efe739b5a076d();
}

function private function_aee7e0cd19f78c44() {
  autotests::function_aee7e0cd19f78c44();
}

function private teleport_player(params) {
  res = spawnStruct();
  res.var_79e0dd89ce7d01e7 = 0;
  player = autotests::get_player();

  if(player) {
    if(isarray(params.origin) && params.origin.size == 3) {
      player setOrigin((params.origin[0], params.origin[1], params.origin[2]));
    } else {
      res.var_79e0dd89ce7d01e7 = 1;
    }

    if(isarray(params.angles) && params.angles.size == 3) {
      player setplayerangles((params.angles[0], params.angles[1], params.angles[2]));
    }
  } else {
    res.var_79e0dd89ce7d01e7 = 2;
  }

  return res;
}

function private function_c10190ea2b823dd0() {
  res = spawnStruct();
  res.var_79e0dd89ce7d01e7 = 0;
  player = autotests::get_player();

  if(player) {
    angles = player getplayerangles();
    res.origin = (player.origin[0], player.origin[1], player.origin[2]);
    res.angles = (angles[0], angles[1], angles[2]);
  } else {
    res.var_79e0dd89ce7d01e7 = 1;
  }

  return res;
}