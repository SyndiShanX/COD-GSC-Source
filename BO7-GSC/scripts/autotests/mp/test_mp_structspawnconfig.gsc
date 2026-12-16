/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_structspawnconfig.gsc
**************************************************************/

#using scripts\mp\structspawnconfig.gsc;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\vehicle;
#using scripts\common\vehicle_spawn;

#namespace test_mp_structspawnconfig;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_structspawnconfig.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  autotests::function_4ddb63d6ba60493b("Prematch completed");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 30);
  autotests::function_6bea76bb2060a98a("Prematch completed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Minimum distance SSC spawn logic ran successfully?");
  var_e0643153a905428 = function_b8a5185989aa6ec6() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Minimum distance SSC spawn logic ran successfully?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 32);
  autotests::function_6bea76bb2060a98a("Minimum distance SSC spawn logic ran successfully?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Minimum distance SSC spawn logic ran poorly successfully?");
  var_e0643153a905428 = function_785f00b9e2d26aca() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Minimum distance SSC spawn logic ran poorly successfully?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 33);
  autotests::function_6bea76bb2060a98a("Minimum distance SSC spawn logic ran poorly successfully?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Maximum distance SSC spawn logic ran successfully??");
  var_e0643153a905428 = function_6b6ef728efb38efc() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Maximum distance SSC spawn logic ran successfully??", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 34);
  autotests::function_6bea76bb2060a98a("Maximum distance SSC spawn logic ran successfully??");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Spawn count SSC spawn logic ran meh successfully?");
  var_e0643153a905428 = function_7a75ab42887f31ee() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Spawn count SSC spawn logic ran meh successfully?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 35);
  autotests::function_6bea76bb2060a98a("Spawn count SSC spawn logic ran meh successfully?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Spawn count SSC spawn logic ran successfully?");
  var_e0643153a905428 = function_d726463c8509a841() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Spawn count SSC spawn logic ran successfully?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 36);
  autotests::function_6bea76bb2060a98a("Spawn count SSC spawn logic ran successfully?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Spawn count only maximum SSC spawn logic ran successfully?");
  var_e0643153a905428 = function_46bf48a4edec5d49() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Spawn count only maximum SSC spawn logic ran successfully?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 37);
  autotests::function_6bea76bb2060a98a("Spawn count only maximum SSC spawn logic ran successfully?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Spawn count force min SSC spawn logic ran successfully?");
  var_e0643153a905428 = function_76e74f443e34956c() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Spawn count force min SSC spawn logic ran successfully?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 38);
  autotests::function_6bea76bb2060a98a("Spawn count force min SSC spawn logic ran successfully?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Force spawns spawn logic ran successfully?");
  var_e0643153a905428 = function_33d3d2fff6b7fac7() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Force spawns spawn logic ran successfully?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 39);
  autotests::function_6bea76bb2060a98a("Force spawns spawn logic ran successfully?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Force blocks spawn logic ran successfully?");
  var_e0643153a905428 = function_af3fea9861b53655() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Force blocks spawn logic ran successfully?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 40);
  autotests::function_6bea76bb2060a98a("Force blocks spawn logic ran successfully?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Spawn all spawn logic successfully?");
  var_e0643153a905428 = function_a97d44d9d4ded2b6() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Spawn all spawn logic successfully?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 41);
  autotests::function_6bea76bb2060a98a("Spawn all spawn logic successfully?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Multiple ssc parameters spawn logic ran poorly successfully?");
  var_e0643153a905428 = function_775ec980f9b5524c() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Multiple ssc parameters spawn logic ran poorly successfully?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 42);
  autotests::function_6bea76bb2060a98a("Multiple ssc parameters spawn logic ran poorly successfully?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Spawn flags logic ran successfully?");
  var_e0643153a905428 = function_9be25228870f77da() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Spawn flags logic ran successfully?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 43);
  autotests::function_6bea76bb2060a98a("Spawn flags logic ran successfully?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}

function private setup() {
  autotests_utility::setup();
  autotests::function_5c8c87763724c132();
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Player found?", player, "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 54);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  vehicleref = level.projectbundle.var_53c4124af039142e ? getxhashasset(self.bundle.var_5b4a532ed07e3678) : vehicle::function_451bd53633bae879(self.bundle.var_5b4a532ed07e3678);
  level.autotests.var_2d8db9854390eecd.vehicleref = vehicleref;
  vehicletype = vehicle_spawn::get_vehicle_asset(vehicleref);
  vehiclehash = getxhashasset(vehicletype);
  level.autotests.var_2d8db9854390eecd.vehiclehash = vehiclehash;
  level.autotests.var_2d8db9854390eecd.var_1203f9795300b943 = level.ssc.var_1203f9795300b943[vehicleref];
  level.autotests.var_2d8db9854390eecd.var_2baf370af79db528 = level.ssc.var_2baf370af79db528[vehicleref];
  level.autotests.var_2d8db9854390eecd.funcgetlocations = level.ssc.funcgetlocations[vehicleref];
  structspawnconfig::function_8c0a09968efe9138(vehicleref, &function_c79707a71bdd5f74);
  structspawnconfig::function_36050499b5f48983(vehicleref, &function_bc5ed7346615c69f);
  structspawnconfig::function_7418a260adaec05(vehicleref, &function_71669e8b4a520201);
  return 1;
}

function private cleanup() {
  autotests_utility::cleanup();
  function_c4781504391f61db();
  vehicleref = level.autotests.var_2d8db9854390eecd.vehicleref;
  structspawnconfig::function_8c0a09968efe9138(vehicleref, level.autotests.var_2d8db9854390eecd.var_1203f9795300b943);
  structspawnconfig::function_36050499b5f48983(vehicleref, level.autotests.var_2d8db9854390eecd.var_2baf370af79db528);
  structspawnconfig::function_7418a260adaec05(vehicleref, level.autotests.var_2d8db9854390eecd.funcgetlocations);
  level.autotests.var_2d8db9854390eecd.vehicleref = undefined;
  level.autotests.var_2d8db9854390eecd.var_1203f9795300b943 = undefined;
  level.autotests.var_2d8db9854390eecd.var_2baf370af79db528 = undefined;
  level.autotests.var_2d8db9854390eecd.funcgetlocations = undefined;
  level.autotests.var_2d8db9854390eecd.vehicleref = undefined;
  level.autotests.var_2d8db9854390eecd.vehiclehash = undefined;
}

function private function_b8a5185989aa6ec6() {
  config = function_c6e0b52ac763a109();
  config.var_b32905ce7447fd = 1000;
  config.var_6cd2597c1e9eb3b3 = 5;
  function_e1a2f3f82477c94e((0, 1000, 0));
  function_e1a2f3f82477c94e((0, 2000, 0));
  function_e1a2f3f82477c94e((0, 2800, 0));
  function_e1a2f3f82477c94e((0, 3600, 0));
  function_e1a2f3f82477c94e((0, 4000, 0));
  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(3);
  function_c4781504391f61db();
}

function private function_785f00b9e2d26aca() {
  config = function_c6e0b52ac763a109();
  config.var_b32905ce7447fd = 1000;
  config.var_6cd2597c1e9eb3b3 = 5;
  function_e1a2f3f82477c94e((0, 1000, 0));
  function_e1a2f3f82477c94e((0, 2000, 0));
  function_e1a2f3f82477c94e((0, 2600, 0));
  function_e1a2f3f82477c94e((0, 3600, 0));
  function_e1a2f3f82477c94e((0, 4000, 0));
  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(1);
  function_c4781504391f61db();
}

function private function_6b6ef728efb38efc() {
  config = function_c6e0b52ac763a109();
  config.var_715b2669956e715b = 999;
  config.var_6cd2597c1e9eb3b3 = 5;
  function_e1a2f3f82477c94e((0, 1000, 0));
  function_e1a2f3f82477c94e((0, 1500, 0));
  function_e1a2f3f82477c94e((0, 2500, 0));
  function_e1a2f3f82477c94e((0, 3500, 0));
  function_e1a2f3f82477c94e((0, 4500, 0));
  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(2);
  function_c4781504391f61db();
}

function private function_7a75ab42887f31ee() {
  config = function_c6e0b52ac763a109();
  config.var_b32905ce7447fd = 1000;
  config.var_6cd2597c1e9eb3b3 = 3;
  config.var_e5ec4086fe7f1be5 = 5;

  for(index = 0; index < config.var_e5ec4086fe7f1be5 + 3; index++) {
    function_e1a2f3f82477c94e((0, config.var_b32905ce7447fd * index, 0));
  }

  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(config.var_6cd2597c1e9eb3b3);
  function_c4781504391f61db();
}

function private function_d726463c8509a841() {
  config = function_c6e0b52ac763a109();
  config.var_b32905ce7447fd = 1000;
  config.var_6cd2597c1e9eb3b3 = 5;

  for(index = 0; index < config.var_6cd2597c1e9eb3b3 + 3; index++) {
    function_e1a2f3f82477c94e((0, config.var_b32905ce7447fd * index, 0));
  }

  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(config.var_6cd2597c1e9eb3b3);
  function_c4781504391f61db();
}

function private function_46bf48a4edec5d49() {
  config = function_c6e0b52ac763a109();
  config.var_b32905ce7447fd = 1000;
  config.var_e5ec4086fe7f1be5 = 5;

  for(index = 0; index < config.var_e5ec4086fe7f1be5 + 3; index++) {
    function_e1a2f3f82477c94e((0, config.var_b32905ce7447fd * index, 0));
  }

  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(0);
  function_c4781504391f61db();
}

function private function_76e74f443e34956c() {
  config = function_c6e0b52ac763a109();
  config.var_b32905ce7447fd = 1000;
  config.var_6cd2597c1e9eb3b3 = 5;
  config.var_5dce8d5b724a09ce = 1;
  function_e1a2f3f82477c94e((0, 1000, 0));
  function_e1a2f3f82477c94e((0, 1500, 0));
  function_e1a2f3f82477c94e((0, 2000, 0));
  function_e1a2f3f82477c94e((0, 3500, 0));
  function_e1a2f3f82477c94e((0, 4500, 0));
  function_e1a2f3f82477c94e((0, 5500, 0));
  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(config.var_6cd2597c1e9eb3b3);
  function_c4781504391f61db();
}

function private function_33d3d2fff6b7fac7() {
  config = function_c6e0b52ac763a109();
  config.var_b32905ce7447fd = 1000;
  config.var_715b2669956e715b = 1001;
  config.var_6cd2597c1e9eb3b3 = 0;
  config.var_e5ec4086fe7f1be5 = 0;
  function_e1a2f3f82477c94e((0, 1000, 0));
  function_e1a2f3f82477c94e((0, 1500, 0));
  function_e1a2f3f82477c94e((0, 2000, 0));
  function_e1a2f3f82477c94e((0, 2500, 0));
  function_e1a2f3f82477c94e((0, 3000, 0));
  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(0);
  autotests_utility::flag_clear("spawnComplete");
  config.force_spawn_list = [{
    #spawn_number: 2
  }, {
    #spawn_number: 5
  }];
  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(config.force_spawn_list.size);
  function_c4781504391f61db();
}

function private function_af3fea9861b53655() {
  config = function_c6e0b52ac763a109();
  config.var_6cd2597c1e9eb3b3 = 5;
  config.var_e5ec4086fe7f1be5 = 5;
  function_e1a2f3f82477c94e((0, 1000, 0));
  function_e1a2f3f82477c94e((0, 1500, 0));
  function_e1a2f3f82477c94e((0, 2000, 0));
  function_e1a2f3f82477c94e((0, 2500, 0));
  function_e1a2f3f82477c94e((0, 3000, 0));
  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(5);
  autotests_utility::flag_clear("spawnComplete");
  level.autotests.var_2d8db9854390eecd.var_c62761825cbe7582 = undefined;
  config.force_block_list = [{
    #spawn_number: 1
  }, {
    #spawn_number: 2
  }, {
    #spawn_number: 3
  }, {
    #spawn_number: 5
  }];
  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(1);
  function_c4781504391f61db();
}

function private function_a97d44d9d4ded2b6() {
  config = function_c6e0b52ac763a109();
  function_e1a2f3f82477c94e((0, 1000, 0));
  function_e1a2f3f82477c94e((0, 1500, 0));
  function_e1a2f3f82477c94e((0, 2000, 0));
  function_e1a2f3f82477c94e((0, 2500, 0));
  function_e1a2f3f82477c94e((0, 3000, 0));
  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(0);
  autotests_utility::flag_clear("spawnComplete");
  config.spawn_all = 1;
  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(5);
  function_c4781504391f61db();
}

function private function_775ec980f9b5524c() {
  config = function_c6e0b52ac763a109();
  config.var_6cd2597c1e9eb3b3 = 3;
  config.var_e5ec4086fe7f1be5 = 4;
  config.var_b32905ce7447fd = 500;
  config.var_715b2669956e715b = 1000;
  config.force_spawn_list = [{
    #spawn_number: 6
  }, {
    #spawn_number: 7
  }];
  config.force_block_list = [{
    #spawn_number: 1
  }];
  function_e1a2f3f82477c94e((0, 1000, 0));
  function_e1a2f3f82477c94e((0, 1500, 0));
  function_e1a2f3f82477c94e((0, 2000, 0));
  function_e1a2f3f82477c94e((0, 2500, 0));
  function_e1a2f3f82477c94e((0, 3000, 0));
  function_e1a2f3f82477c94e((0, 50000, 0));
  function_e1a2f3f82477c94e((0, 125000, 0));
  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(config.var_6cd2597c1e9eb3b3 + config.force_spawn_list.size);
  function_c4781504391f61db();
}

function private function_9be25228870f77da() {
  config = function_c6e0b52ac763a109();
  config.spawn_all = 1;
  function_e1a2f3f82477c94e((0, 1000, 0));
  function_e1a2f3f82477c94e((0, 1500, 0));
  function_e1a2f3f82477c94e((0, 2000, 0));
  function_e1a2f3f82477c94e((0, 2500, 0));
  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(4);
  autotests_utility::flag_clear("spawnComplete");
  level.autotests.var_2d8db9854390eecd.var_c62761825cbe7582 = undefined;
  structs = level.struct_class_names["vehicletype"][level.autotests.var_2d8db9854390eecd.vehiclehash];
  structs[0] vehicle_spawn::set_flag(1, 1);
  structs[2] vehicle_spawn::set_flag(1, 1);
  structspawnconfig::function_c23b46dea4f3bf15(config);
  function_741a8597f0a6af76(2);
}

function private function_741a8597f0a6af76(var_b8608fb692fe910a) {
  msg = autotests_utility::flag_wait_or_timeout("spawnComplete", 10);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Spawning completed?", msg != "timeout", "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 383);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  vehicleref = level.autotests.var_2d8db9854390eecd.vehicleref;
  vehiclehash = level.autotests.var_2d8db9854390eecd.vehiclehash;
  var_3aa6d656910f3df7 = level.struct_class_names["vehicletype"][vehiclehash];
  var_c62761825cbe7582 = level.autotests.var_2d8db9854390eecd.var_c62761825cbe7582[vehicleref];
  spawnedcount = 0;

  foreach(var_8036484312cec605 in var_c62761825cbe7582) {
    foreach(structspawn in var_3aa6d656910f3df7) {
      if(structspawn.origin == var_8036484312cec605.origin && structspawn.vehicletype == var_8036484312cec605.vehicletype) {
        spawnedcount++;
        break;
      }
    }
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Correct number of spawns: " + var_b8608fb692fe910a, var_b8608fb692fe910a, spawnedcount, "scripts/autotests/mp/test_mp_structspawnconfig.gsc", 403);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_e1a2f3f82477c94e(position) {
  if(!isDefined(level.struct_class_names)) {
    level.struct_class_names = [];
  }

  vehicleref = level.autotests.var_2d8db9854390eecd.vehicleref;
  vehicle_spawn::add_spawn_struct(vehicleref, position);
}

function private function_c4781504391f61db() {
  function_2b4e9bd022f3d6e();
  autotests_utility::flag_clear("spawnComplete");
}

function private function_2b4e9bd022f3d6e() {
  vehicleref = level.autotests.var_2d8db9854390eecd.vehicleref;
  vehiclehash = level.autotests.var_2d8db9854390eecd.vehiclehash;
  level.vehicle_spawns[vehicleref] = undefined;
  level.struct_class_names["script_vehiclebundle"][vehicleref] = undefined;
  level.struct_class_names["script_vehicleref"][vehicleref] = undefined;
  level.struct_class_names["vehicletype"][vehiclehash] = undefined;
  level.autotests.var_2d8db9854390eecd.var_c62761825cbe7582 = undefined;
}

function private function_c6e0b52ac763a109() {
  return {
    #debug_icon: "hud_icon_vehicle_atv", #debug_color: (234, 219, 55), #script_struct: level.autotests.var_2d8db9854390eecd.vehicleref
  };
}

function private function_c79707a71bdd5f74(scriptstruct, mapstruct) {
  var_c62761825cbe7582 = level.autotests.var_2d8db9854390eecd.var_c62761825cbe7582[scriptstruct] ?? [];
  var_c62761825cbe7582[var_c62761825cbe7582.size] = mapstruct;
  level.autotests.var_2d8db9854390eecd.var_c62761825cbe7582[scriptstruct] = var_c62761825cbe7582;
  return {};
}

function private function_bc5ed7346615c69f(scriptstruct) {
  autotests_utility::flag_set("spawnComplete");
}

function private function_71669e8b4a520201(scriptstruct) {
  return vehicle_spawn::function_8edce56318b85be7(scriptstruct, undefined, undefined, 0);
}