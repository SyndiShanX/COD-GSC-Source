/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6f0f2451a4e38c15.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_3ceee332bf1eaf4b;
#using script_53d999e26576a580;
#using scripts\common\callbacks;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;

#namespace namespace_44f3cc5922e3a432;

function private init() {
  if(!isDefined(level.var_87cea907baa23af3)) {
    level.var_87cea907baa23af3 = {};
  }

  if(!isDefined(level.var_87cea907baa23af3.var_ea2d0505143913fa)) {
    level.var_87cea907baa23af3.var_ea2d0505143913fa = [];
  }

  if(!isDefined(level.var_87cea907baa23af3.var_a7cc9a6af28db7bb)) {
    level.var_87cea907baa23af3.var_a7cc9a6af28db7bb = [];
  }

  level.var_87cea907baa23af3.var_b4952d784a370e6e = getdvarint(@ "hash_def7ed82b9925c7", 1);
  level callback::add(#"player_item_pickup", &function_7abef16cb7d2bfe6, level.var_87cea907baa23af3.var_a7cc9a6af28db7bb);
  level callback::add(#"player_item_drop", &function_1ffd0d9c5b0f26ac, level.var_87cea907baa23af3.var_a7cc9a6af28db7bb);
  level callback::add(#"hash_6be17d27fe58c7b1", &function_7effb3f0fcd4fce6, level.var_87cea907baa23af3.var_a7cc9a6af28db7bb);
}

function function_39c5432728e178d7(activity_instance, var_1e5c8d5c74335501, var_d453b4afe55fdaa3, optional_params = spawnStruct()) {
  if(!isDefined(optional_params.var_1c669d7332ae2d99)) {
    optional_params.var_1c669d7332ae2d99 = "icon_medium";
  }

  if(!isDefined(optional_params.var_16f3da4dcf95fe96)) {
    optional_params.var_16f3da4dcf95fe96 = 0;
  }

  if(!isDefined(optional_params.var_4100174862647f2d)) {
    optional_params.var_4100174862647f2d = 1;
  }

  if(!isDefined(optional_params.var_4fced433ba939d58)) {
    optional_params.var_4fced433ba939d58 = undefined;
  }

  if(!isDefined(optional_params.var_48321f15e7322335)) {
    optional_params.var_48321f15e7322335 = undefined;
  }

  if(!level.var_87cea907baa23af3) {
    init();
  }

  if(!arraycontains(level.var_87cea907baa23af3.var_ea2d0505143913fa, var_1e5c8d5c74335501)) {
    level.var_87cea907baa23af3.var_ea2d0505143913fa[level.var_87cea907baa23af3.var_ea2d0505143913fa.size] = var_1e5c8d5c74335501;
  } else {
    return;
  }

  if(!isDefined(activity_instance.markers)) {
    activity_instance.markers = [];
  }

  if(!isDefined(activity_instance.markers[var_1e5c8d5c74335501])) {
    activity_instance.markers[var_1e5c8d5c74335501] = optional_params;
  }

  activity_instance.markers[var_1e5c8d5c74335501].var_d453b4afe55fdaa3 = var_d453b4afe55fdaa3;

  if(!level.var_87cea907baa23af3.var_a7cc9a6af28db7bb[activity_instance.id]) {
    level.var_87cea907baa23af3.var_a7cc9a6af28db7bb[activity_instance.id] = activity_instance;
  }

  foreach(player in activity_instance.playerparticipants) {
    function_151ac7767e230a26(player);
  }
}

function private function_151ac7767e230a26(player) {
  foreach(item in level.var_87cea907baa23af3.var_ea2d0505143913fa) {
    item_type = common_item::function_3cba34a99d02cd9(item);
    var_27901188891ca325 = player common_item::function_c4c43ebb7aa636dc(item_type);

    if(var_27901188891ca325.name && var_27901188891ca325.name == item) {
      params = {
        #player: player, #itembundlename: item
      };
      function_7abef16cb7d2bfe6(params, level.var_87cea907baa23af3.var_a7cc9a6af28db7bb);
    }
  }
}

function private function_7effb3f0fcd4fce6(params, var_d5d72c41df65b519) {
  if(!arraycontains(level.var_87cea907baa23af3.var_ea2d0505143913fa, params.itembundlename)) {
    return;
  }

  foreach(activity_instance in var_d5d72c41df65b519) {
    if(activity_instance.markers[params.itembundlename]) {
      var_d7e71a5f32a14e52 = activity_instance.markers[params.itembundlename];
      activity_instance function_77c5b8a4499a4958(var_d7e71a5f32a14e52);
    }
  }
}

function private function_7abef16cb7d2bfe6(params, var_d5d72c41df65b519) {
  if(!arraycontains(level.var_87cea907baa23af3.var_ea2d0505143913fa, params.itembundlename)) {
    return;
  }

  foreach(activity_instance in var_d5d72c41df65b519) {
    if(activity_instance.markers[params.itembundlename]) {
      var_d7e71a5f32a14e52 = activity_instance.markers[params.itembundlename];
      function_3c0ae9888d84e95b(var_d7e71a5f32a14e52);
      activity_instance function_d991d65f155a905f(params.player, var_d7e71a5f32a14e52, params.itembundlename);
    }
  }
}

function private function_1ffd0d9c5b0f26ac(params, var_d5d72c41df65b519) {
  if(!arraycontains(level.var_87cea907baa23af3.var_ea2d0505143913fa, params.itembundlename)) {
    return;
  }

  if(!isDefined(params.item)) {
    return;
  }

  if(level.var_87cea907baa23af3.var_b4952d784a370e6e) {
    var_26dae14f0efb1862 = function_bb9ca1293ab9ff57(params.item, params.itembundlename);

    if(var_26dae14f0efb1862) {
      params.item = var_26dae14f0efb1862;
    }
  }

  foreach(activity_instance in var_d5d72c41df65b519) {
    if(activity_instance.markers[params.itembundlename]) {
      var_d7e71a5f32a14e52 = activity_instance.markers[params.itembundlename];
      activity_instance function_77c5b8a4499a4958(var_d7e71a5f32a14e52);
      function_eea4d842da79ad12(params, var_d7e71a5f32a14e52);
    }
  }
}

function function_79a4606fc3858ae5(player, var_7e03606c14a6558a, var_3da8e2ff1a4a09da) {
  var_d5d72c41df65b519 = level.var_87cea907baa23af3.var_a7cc9a6af28db7bb;

  foreach(activity_instance in var_d5d72c41df65b519) {
    if(activity_instance.markers[var_3da8e2ff1a4a09da]) {
      var_d7e71a5f32a14e52 = activity_instance.markers[var_3da8e2ff1a4a09da];
      activity_instance function_77c5b8a4499a4958(var_d7e71a5f32a14e52);
      function_eea4d842da79ad12({
        #item: var_7e03606c14a6558a, #itembundlename: var_3da8e2ff1a4a09da
      }, var_d7e71a5f32a14e52);
    }
  }
}

function private function_bb9ca1293ab9ff57(item, item_bundle) {
  if(outofbounds::ispointinoutofbounds(item.origin)) {
    waitframe();

    if(!item) {
      return;
    }

    new_origin = getclosestpointonnavmesh(item.origin);
    map_center = level.br_level.br_mapcenter ?? (0, 0, 0);
    direction = vectorNormalize(map_center - new_origin);
    var_54adc759dff49774 = getdvarint(@ "hash_ec25468772cfdd0e", 36);
    new_origin = getclosestpointonnavmesh(new_origin + direction * var_54adc759dff49774);
    ground_offset = getdvarint(@ "hash_6616b12ed778fb40", 16);
    spawn_offset = (0, 0, ground_offset);
    spawn_origin = new_origin + spawn_offset;
    spawn_options = common_item::function_bc5ff2958b71a708(spawn_origin);
    var_26dae14f0efb1862 = common_item::function_61c2c0251e742ffd(item_bundle, 1, spawn_options);
    var_26dae14f0efb1862 setscriptablepartstate(var_26dae14f0efb1862.type, "visible");
    item pickups::deletescriptableinstance(1);
    return var_26dae14f0efb1862;
  }
}

function private function_d991d65f155a905f(player, var_d7e71a5f32a14e52, marker_type) {
  function_77c5b8a4499a4958(var_d7e71a5f32a14e52);

  if(player.team == var_d7e71a5f32a14e52.var_48321f15e7322335) {
    return;
  }

  if(var_d7e71a5f32a14e52.var_4fced433ba939d58) {
    var_8a93bc29df6baddb = [[var_d7e71a5f32a14e52.var_4fced433ba939d58]](self);

    if(!isarray(var_8a93bc29df6baddb)) {
      var_8a93bc29df6baddb = [var_8a93bc29df6baddb];
    }
  }

  if(var_d7e71a5f32a14e52.var_16f3da4dcf95fe96) {
    function_4313b12b8cc4e546(var_d7e71a5f32a14e52, player, var_8a93bc29df6baddb);
  }

  var_4bd1914abe999830 = objidpoolmanager::requestobjectiveid();
  objidpoolmanager::objective_add_objective(var_4bd1914abe999830, "current", player.origin, var_d7e71a5f32a14e52.var_d453b4afe55fdaa3, var_d7e71a5f32a14e52.var_1c669d7332ae2d99);
  objidpoolmanager::update_objective_onentity(var_4bd1914abe999830, player);
  function_38b84cb3d4357dd7(var_4bd1914abe999830);
  var_d7e71a5f32a14e52.var_4bd1914abe999830 = var_4bd1914abe999830;
  var_d7e71a5f32a14e52.var_1fa903be8e70291c = player;
  namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(self, "Creating carrier marker " + var_d7e71a5f32a14e52.var_4bd1914abe999830 + " for " + var_d7e71a5f32a14e52.var_d453b4afe55fdaa3);

  if(var_8a93bc29df6baddb) {
    var_d7e71a5f32a14e52.var_b59f4c875568c65 = [];

    foreach(var_1614048d7cfc8dca in var_8a93bc29df6baddb) {
      players = teams::getfriendlyplayers(var_1614048d7cfc8dca);

      foreach(player in players) {
        objective_addclienttomask(var_4bd1914abe999830, player);
      }

      var_d7e71a5f32a14e52.var_b59f4c875568c65[var_d7e71a5f32a14e52.var_b59f4c875568c65.size] = var_1614048d7cfc8dca;
    }

    objective_showtoplayersinmask(var_4bd1914abe999830);
    return;
  }

  if(!var_d7e71a5f32a14e52.var_16f3da4dcf95fe96) {
    function_fd9ed552c76d6299(var_4bd1914abe999830);

    if(!isDefined(var_d7e71a5f32a14e52.var_b59f4c875568c65)) {
      var_d7e71a5f32a14e52.var_b59f4c875568c65 = [];
    }

    foreach(team in level.teamswithplayers) {
      var_d7e71a5f32a14e52.var_b59f4c875568c65[var_d7e71a5f32a14e52.var_b59f4c875568c65.size] = team;
    }
  }

  objective_showtoplayersinmask(var_4bd1914abe999830);
}

function private function_4313b12b8cc4e546(var_d7e71a5f32a14e52, var_73e2b2a19655624e, var_6bd1bb82d9c1510e = undefined) {
  var_d7e71a5f32a14e52.var_556e3df5a7e58545 = objidpoolmanager::requestobjectiveid();

  if(var_d7e71a5f32a14e52.var_556e3df5a7e58545 == -1) {
    var_d7e71a5f32a14e52.var_556e3df5a7e58545 = undefined;
    return;
  }

  namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(self, "Creating most wanted marker " + var_d7e71a5f32a14e52.var_556e3df5a7e58545 + " for " + var_d7e71a5f32a14e52.var_d453b4afe55fdaa3);
  objidpoolmanager::objective_add_objective(var_d7e71a5f32a14e52.var_556e3df5a7e58545, "active", var_73e2b2a19655624e.origin, var_d7e71a5f32a14e52.var_d453b4afe55fdaa3, var_d7e71a5f32a14e52.var_1c669d7332ae2d99);
  objidpoolmanager::objective_set_play_intro(var_d7e71a5f32a14e52.var_556e3df5a7e58545, 1);
  objective_disableping(var_d7e71a5f32a14e52.var_556e3df5a7e58545, 1);
  function_fd9ed552c76d6299(var_d7e71a5f32a14e52.var_556e3df5a7e58545);

  foreach(player in teams::getfriendlyplayers(var_73e2b2a19655624e.team)) {
    objective_removeclientfrommask(var_d7e71a5f32a14e52.var_556e3df5a7e58545, player);
  }

  var_d7e71a5f32a14e52.var_d853fb78ef3dc0fd = [var_73e2b2a19655624e.team];

  if(var_6bd1bb82d9c1510e) {
    foreach(var_e344f2dcb7225b3a in var_6bd1bb82d9c1510e) {
      foreach(player in teams::getfriendlyplayers(var_e344f2dcb7225b3a)) {
        objective_removeclientfrommask(var_d7e71a5f32a14e52.var_556e3df5a7e58545, player);
      }

      var_d7e71a5f32a14e52.var_d853fb78ef3dc0fd[var_d7e71a5f32a14e52.var_d853fb78ef3dc0fd.size] = var_e344f2dcb7225b3a;
    }
  }

  objective_showtoplayersinmask(var_d7e71a5f32a14e52.var_556e3df5a7e58545);
  thread function_be26bfa1425e1d65(var_d7e71a5f32a14e52, var_73e2b2a19655624e);
}

function private function_be26bfa1425e1d65(var_d7e71a5f32a14e52, player) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  player endon(#"death_or_disconnect");
  self endon(var_d7e71a5f32a14e52.var_d453b4afe55fdaa3);

  while(true) {
    objidpoolmanager::update_objective_position(var_d7e71a5f32a14e52.var_556e3df5a7e58545, player.origin);
    wait var_d7e71a5f32a14e52.var_4100174862647f2d;
  }
}

function private function_8f50e54c69239d99(var_d7e71a5f32a14e52) {
  if(isDefined(var_d7e71a5f32a14e52.var_556e3df5a7e58545)) {
    namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(self, "Destroying most wanted marker " + var_d7e71a5f32a14e52.var_556e3df5a7e58545 + " for " + var_d7e71a5f32a14e52.var_d453b4afe55fdaa3);
    objidpoolmanager::returnobjectiveid(var_d7e71a5f32a14e52.var_556e3df5a7e58545);
    var_d7e71a5f32a14e52.var_556e3df5a7e58545 = undefined;
    self notify(var_d7e71a5f32a14e52.var_d453b4afe55fdaa3);
  }
}

function private function_77c5b8a4499a4958(var_d7e71a5f32a14e52) {
  if(isDefined(var_d7e71a5f32a14e52.var_4bd1914abe999830)) {
    namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(self, "Destroying carrier marker " + var_d7e71a5f32a14e52.var_4bd1914abe999830 + " for " + var_d7e71a5f32a14e52.var_d453b4afe55fdaa3);
    objidpoolmanager::returnobjectiveid(var_d7e71a5f32a14e52.var_4bd1914abe999830);
    var_d7e71a5f32a14e52.var_4bd1914abe999830 = undefined;
    var_d7e71a5f32a14e52.var_1fa903be8e70291c = undefined;
  }

  function_8f50e54c69239d99(var_d7e71a5f32a14e52);
}

function private function_eea4d842da79ad12(params, var_d7e71a5f32a14e52) {
  function_3c0ae9888d84e95b(var_d7e71a5f32a14e52);

  if(params.item getscriptablehaspart("objective")) {
    params.item setscriptablepartstate("objective", "active");
  } else {
    var_d7e71a5f32a14e52.var_344c73fe734eb6c5 = objidpoolmanager::requestobjectiveid();
    thread function_a397b89531018247(params, var_d7e71a5f32a14e52);
  }

  var_d7e71a5f32a14e52.item = params.item;
}

function private function_a397b89531018247(params, var_d7e71a5f32a14e52) {
  var_30f37d57a23dc69f = params.item;

  for(prev_origin = var_30f37d57a23dc69f.origin; var_30f37d57a23dc69f; prev_origin = var_30f37d57a23dc69f.origin) {
    wait 0.1;

    if(var_30f37d57a23dc69f.linkedparent || distancesquared(var_30f37d57a23dc69f.origin, prev_origin) < 1) {
      break;
    }
  }

  if(!var_30f37d57a23dc69f || !var_d7e71a5f32a14e52) {
    return;
  }

  objidpoolmanager::objective_add_objective(var_d7e71a5f32a14e52.var_344c73fe734eb6c5, "current", var_d7e71a5f32a14e52.var_16143b07c5faf25b.origin, var_d7e71a5f32a14e52.var_d453b4afe55fdaa3, var_d7e71a5f32a14e52.var_1c669d7332ae2d99);
  namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(self, "Creating ground marker " + var_d7e71a5f32a14e52.var_344c73fe734eb6c5 + " for " + var_d7e71a5f32a14e52.var_d453b4afe55fdaa3);

  if(var_30f37d57a23dc69f.linkedparent) {
    wait 0.5;
    var_d7e71a5f32a14e52.var_16143b07c5faf25b = spawn("script_model", var_30f37d57a23dc69f.origin);
    var_d7e71a5f32a14e52.var_16143b07c5faf25b setModel("tag_origin");
    var_d7e71a5f32a14e52.var_16143b07c5faf25b linkTo(var_30f37d57a23dc69f.linkedparent);
    objidpoolmanager::update_objective_onentity(var_d7e71a5f32a14e52.var_344c73fe734eb6c5, var_d7e71a5f32a14e52.var_16143b07c5faf25b);
  }

  function_fd9ed552c76d6299(var_d7e71a5f32a14e52.var_344c73fe734eb6c5);
  objective_showtoplayersinmask(var_d7e71a5f32a14e52.var_344c73fe734eb6c5);
}

function private function_3c0ae9888d84e95b(var_d7e71a5f32a14e52) {
  var_d7e71a5f32a14e52.item = undefined;

  if(!isDefined(var_d7e71a5f32a14e52.var_344c73fe734eb6c5)) {
    return;
  }

  namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(self, "Destroying ground marker " + var_d7e71a5f32a14e52.var_344c73fe734eb6c5 + " for " + var_d7e71a5f32a14e52.var_d453b4afe55fdaa3);
  objidpoolmanager::returnobjectiveid(var_d7e71a5f32a14e52.var_344c73fe734eb6c5);
  var_d7e71a5f32a14e52.var_344c73fe734eb6c5 = undefined;

  if(isDefined(var_d7e71a5f32a14e52.var_16143b07c5faf25b)) {
    var_d7e71a5f32a14e52.var_16143b07c5faf25b delete();
    var_d7e71a5f32a14e52.var_16143b07c5faf25b = undefined;
  }
}

function function_c5b6e44b42ff4493(player) {
  foreach(activity_instance in level.var_87cea907baa23af3.var_a7cc9a6af28db7bb) {
    foreach(var_d7e71a5f32a14e52 in activity_instance.markers) {
      if(var_d7e71a5f32a14e52.var_4bd1914abe999830) {
        foreach(team in var_d7e71a5f32a14e52.var_b59f4c875568c65) {
          if(team == player.team) {
            namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(activity_instance, "Showing carrier marker " + var_d7e71a5f32a14e52.var_4bd1914abe999830 + " for " + var_d7e71a5f32a14e52.var_d453b4afe55fdaa3 + " to " + player.name);
            objective_addclienttomask(var_d7e71a5f32a14e52.var_4bd1914abe999830, player);
            break;
          }
        }

        objective_showtoplayersinmask(var_d7e71a5f32a14e52.var_4bd1914abe999830);
      }

      if(var_d7e71a5f32a14e52.var_344c73fe734eb6c5) {
        namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(activity_instance, "Showing ground marker " + var_d7e71a5f32a14e52.var_344c73fe734eb6c5 + " for " + var_d7e71a5f32a14e52.var_d453b4afe55fdaa3 + " to " + player.name);
        objective_addclienttomask(var_d7e71a5f32a14e52.var_344c73fe734eb6c5, player);
        objective_showtoplayersinmask(var_d7e71a5f32a14e52.var_344c73fe734eb6c5);
      }

      if(var_d7e71a5f32a14e52.var_556e3df5a7e58545) {
        foreach(team in var_d7e71a5f32a14e52.var_d853fb78ef3dc0fd) {
          if(team == player.team) {
            namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(activity_instance, "Showing most wanted marker " + var_d7e71a5f32a14e52.var_556e3df5a7e58545 + " for " + var_d7e71a5f32a14e52.var_d453b4afe55fdaa3 + " to " + player.name);
            objective_removeclientfrommask(var_d7e71a5f32a14e52.var_556e3df5a7e58545, player);
            break;
          }
        }

        objective_showtoplayersinmask(var_d7e71a5f32a14e52.var_556e3df5a7e58545);
      }
    }
  }
}

function function_d89c3e886fc93c4d(player) {
  foreach(activity_instance in level.var_87cea907baa23af3.var_a7cc9a6af28db7bb) {
    foreach(var_d7e71a5f32a14e52 in activity_instance.markers) {
      if(var_d7e71a5f32a14e52.var_4bd1914abe999830) {
        namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(activity_instance, "Hiding carrier marker " + var_d7e71a5f32a14e52.var_4bd1914abe999830 + " for " + var_d7e71a5f32a14e52.var_d453b4afe55fdaa3 + " from " + player.name);
        objective_removeclientfrommask(var_d7e71a5f32a14e52.var_4bd1914abe999830, player);
        objective_showtoplayersinmask(var_d7e71a5f32a14e52.var_4bd1914abe999830);
      }

      if(var_d7e71a5f32a14e52.var_344c73fe734eb6c5) {
        namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(activity_instance, "Hiding ground marker " + var_d7e71a5f32a14e52.var_344c73fe734eb6c5 + " for " + var_d7e71a5f32a14e52.var_d453b4afe55fdaa3 + " from " + player.name);
        objective_removeclientfrommask(var_d7e71a5f32a14e52.var_344c73fe734eb6c5, player);
        objective_showtoplayersinmask(var_d7e71a5f32a14e52.var_344c73fe734eb6c5);
      }

      if(var_d7e71a5f32a14e52.var_556e3df5a7e58545) {
        namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(activity_instance, "Hiding most wanted marker " + var_d7e71a5f32a14e52.var_556e3df5a7e58545 + " for " + var_d7e71a5f32a14e52.var_d453b4afe55fdaa3 + " from " + player.name);
        objective_addclienttomask(var_d7e71a5f32a14e52.var_556e3df5a7e58545, player);
        objective_showtoplayersinmask(var_d7e71a5f32a14e52.var_556e3df5a7e58545);
      }
    }
  }
}

function private function_d50c78c62154a258(activity_instance) {
  markers = level.var_87cea907baa23af3.var_a7cc9a6af28db7bb[activity_instance.id].markers;
  return getarraykeys(markers ?? []);
}

function function_b4ee684c9767e80e(activity_instance) {
  var_9f045b2e1a3e3fdb = activity_instance.markers;
  namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(activity_instance, "Cleaning up all markers");

  foreach(marker in var_9f045b2e1a3e3fdb) {
    objidpoolmanager::returnobjectiveid(marker.var_4bd1914abe999830);
    objidpoolmanager::returnobjectiveid(marker.var_344c73fe734eb6c5);
    objidpoolmanager::returnobjectiveid(marker.var_556e3df5a7e58545);
    marker.var_4bd1914abe999830 = undefined;
    marker.var_344c73fe734eb6c5 = undefined;
    marker.var_556e3df5a7e58545 = undefined;

    if(isDefined(marker.var_16143b07c5faf25b)) {
      marker.var_16143b07c5faf25b delete();
      marker.var_16143b07c5faf25b = undefined;
    }
  }

  var_cadffa89f9925abb = function_d50c78c62154a258(activity_instance);
  level.var_87cea907baa23af3.var_ea2d0505143913fa = function_a5c1175d3ea3c25a(level.var_87cea907baa23af3.var_ea2d0505143913fa, var_cadffa89f9925abb);
  var_9f045b2e1a3e3fdb = undefined;
  level.var_87cea907baa23af3.var_a7cc9a6af28db7bb[activity_instance.id] = undefined;
}

function function_68634b94a4398f81(activity_instance, item_bundle_name) {
  if(!activity_instance.id || !item_bundle_name || !level.var_87cea907baa23af3.var_a7cc9a6af28db7bb[activity_instance.id]) {
    return;
  }

  markers = level.var_87cea907baa23af3.var_a7cc9a6af28db7bb[activity_instance.id].markers;

  if(!markers) {
    return;
  }

  marker = markers[item_bundle_name];

  if(!marker) {
    return;
  }

  if(marker.var_1fa903be8e70291c) {
    return marker.var_1fa903be8e70291c.origin;
  }

  if(marker.item) {
    return marker.item.origin;
  }
}