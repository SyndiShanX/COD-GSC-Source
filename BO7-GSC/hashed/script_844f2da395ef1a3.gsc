/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_844f2da395ef1a3.gsc
*********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using script_486c4bb8f592ed72;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\loot\common_cache.gsc;
#using script_69ea0c12304c130;
#using script_c0066ee0cb9ef55;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\mp\ai_fortress;
#using scripts\mp\gametypes\activity_manager;
#using scripts\mp\hud_message;
#using scripts\mp\locksandkeys;

#namespace namespace_1958d9cb901e3991;

function dmztask_getspawndata(data) {
  level.var_4e6f6a9c9da2afb7 = spawnStruct();
  level.var_4e6f6a9c9da2afb7.circleradius = getdvarint(@ "hash_83519ef779747386", 800);
  level.var_4e6f6a9c9da2afb7.numcaches = getdvarint(@ "hash_6d9ec532c0b1e0ed", 3);
  level.var_4e6f6a9c9da2afb7.mindist = getdvarint(@ "hash_3b18aa46658249fe", 1000);
  level.var_4e6f6a9c9da2afb7.mindistsq = level.var_4e6f6a9c9da2afb7.mindist * level.var_4e6f6a9c9da2afb7.mindist;
  level.var_4e6f6a9c9da2afb7.maxdist = getdvarint(@ "hash_b95a7ef81c8fde90", 6000);
  level.var_4e6f6a9c9da2afb7.maxdistsq = level.var_4e6f6a9c9da2afb7.maxdist * level.var_4e6f6a9c9da2afb7.maxdist;
  level.var_6d200bfa4a4bdd60 = [];
  allnodes = getentitylessscriptablearray("scriptable_dmz_crate_wood", #classname);
  potentialnodes = [];

  foreach(node in allnodes) {
    if(!function_ea4e1febb324038a(node)) {
      potentialnodes[potentialnodes.size] = node;
    }
  }

  potentialnodes = arrayrandomize(potentialnodes);

  foreach(node in potentialnodes) {
    if(node.taken) {
      continue;
    }

    node.taken = 1;
    node.nodes = [];

    for(i = 0; i < level.var_4e6f6a9c9da2afb7.numcaches - 1; i++) {
      foreach(othernode in potentialnodes) {
        if(othernode.taken) {
          continue;
        }

        var_9e1c9a5f3d552868 = arraycombine(node.nodes, [node]);
        withindistance = 1;

        foreach(selectednode in var_9e1c9a5f3d552868) {
          distsq = distance2dsquared(selectednode.origin, othernode.origin);

          if(distsq < level.var_4e6f6a9c9da2afb7.mindistsq || distsq > level.var_4e6f6a9c9da2afb7.maxdistsq) {
            withindistance = 0;
            break;
          }
        }

        if(withindistance) {
          node.nodes[node.nodes.size] = othernode;
          othernode.taken = 1;
          break;
        }
      }
    }

    if(node.nodes.size == level.var_4e6f6a9c9da2afb7.numcaches - 1) {
      level.var_6d200bfa4a4bdd60[level.var_6d200bfa4a4bdd60.size] = node;
      node.var_2a54a0d09c47a115 = 1;

      foreach(othernode in node.nodes) {
        othernode.var_2a54a0d09c47a115 = 1;
      }

      continue;
    }

    node.taken = 0;

    foreach(othernode in node.nodes) {
      othernode.taken = 0;
    }
  }

  activity_manager::function_f61a1f535aab4194(data, &function_f39de77e5bcbb5c8, level.var_6d200bfa4a4bdd60);
}

function function_ea4e1febb324038a(node) {
  return ai_fortress::function_5428359c3c1916ac(node.origin) || locksandkeys::function_9894956c856a7904(node.origin) || node.islockedcache;
}

function function_f39de77e5bcbb5c8(activity, node) {
  task = dmz_task_utils::task_create(activity);
  task.funcs["onInit"] = &function_785be084fef03967;
  task.funcs["onTeamAssigned"] = &function_90e2dd0e0c78ff50;
  task.funcs["onPlayerJoined"] = &function_2ad6fbb1d7455535;
  task.funcs["onPlayerRemoved"] = &function_28b1c92017b7c30;
  task.funcs["onTeamStart"] = &function_7b64cfad87d2fd4;
  task.funcs["onCancel"] = &function_3824a5c5d2221fb7;
  task.node = node;
  task.ref = "dmz_scav";
  task.refindex = br_contract_manager::getquesttableindex(task.ref);
  return task;
}

function function_785be084fef03967() {
  self.nodes = arraycombine(self.node.nodes, [self.node]);

  foreach(node in self.nodes) {
    node.task = self;
    node.var_6e39895e14c70e34 = &function_599e67af30d28d9;
  }

  foreach(node in self.nodes) {
    if(function_ea4e1febb324038a(node)) {
      dmztask_cleanup();
      dmz_task_utils::task_ended();
      return;
    }
  }

  self.itemorder = arrayrandomize(["brloot_plate_carrier_2", "brloot_backpack_medium", "brloot_self_revive"]);
  self.var_d9d807cb2cf6cb53 = arrayrandomize(["brloot_plate_carrier_2_medic", "brloot_plate_carrier_2_comms", "brloot_plate_carrier_2_stealth", "brloot_plate_carrier_3", "brloot_equip_gasmask_scuba", "brloot_equip_gasmask_durable", "brloot_backpack_large", "brloot_battlerage_self_revive", "brloot_super_self_revive_box", "brloot_super_armorbox"]);
  self.activity.origin = self.node.origin;
  dmz_task_utils::function_b3476f99a8e21fa2(self.node.origin + (0, 0, 50));
  self.cachesfound = 0;
}

function function_2ad6fbb1d7455535(player) {
  dmz_task_utils::function_6277bd2a0d5a28b9(player);
  dmz_task_utils::function_dc6a173a36eef985(player);
}

function function_28b1c92017b7c30(player) {
  dmz_task_utils::function_1f01bb1108ba0241(player);
  dmz_task_utils::function_d8d9112f1e68fa2b(player);
}

function function_90e2dd0e0c78ff50(teamname) {
  players = teams::getteamdata(teamname, "players");
  dmz_task_utils::function_18b83232055b1325(teamname);
  utility::callsharedfunc(#"OVERLORD", #"hash_399ec4a29126e3f5", #"hash_588d925aff1cd8fb", teamname, 3);
  self.var_84deb5244c7a5c4d = dmz_task_utils::function_f15515a374b8ebf2(teamname);
  dmz_task_utils::task_showsplashtoteam("dmz_supply_assigned", teamname);
  dmz_audio::function_32ff837bc21a4833(teamname, "dmz_activity_start", 1.5, "dmz_activity_start_classic");
  function_7ad9a140df3e9496();
  function_8e6248bcffe43b04();
}

function function_7b64cfad87d2fd4(teamname) {}

function function_3824a5c5d2221fb7(teamname) {
  players = teams::getteamdata(teamname, "players");
  dmz_audio::function_32ff837bc21a4833(teamname, undefined, undefined);
  dmztask_cleanup();
  dmz_task_utils::task_ended();
}

function dmztask_cleanup() {
  self.taskended = 1;
  dmz_task_utils::function_3ff46488beb193c7();
}

function private function_eb83851aa840e45e(teamname) {
  self notify(#"task_ended");
  dmztask_cleanup();
  utility::callsharedfunc(#"OVERLORD", #"hash_399ec4a29126e3f5", #"hash_3566e26d633bfb3", teamname, 3);
  dmz_audio::function_32ff837bc21a4833(teamname, "dmz_activity_win", 1.5, "dmz_activity_win_classic");
  dmz_task_utils::task_ended(teamname);
}

function private function_599e67af30d28d9(instance, player) {
  if(!(isDefined(player) && isDefined(player.team))) {
    return;
  }

  if(!(isDefined(instance.task) && isDefined(instance.task.teams[0])) || player.team != instance.task.teams[0] || instance.task.taskended) {
    player hud_message::showerrormessage(%"mp_dmz_missions/geiger_search_gc_cache_err");
    return 0;
  }

  if(!isDefined(instance.taskopened)) {
    task = instance.task;
    items = getscriptablelootcachecontents(instance);
    instance.containertype = 3;
    common_cache::function_a09e7cf5bad99b64(instance, items, undefined, player);
    script::demoforcesre("Removed br_lootcache function ensureCashValueInLootContents here.");
    var_72d58899a8793609 = task.itemorder[task.cachesfound];
    itembundlename = common_item_database::function_ca9ca606e66b5911(var_72d58899a8793609);
    common_cache::cache_additem(instance, itembundlename, 1, undefined, player);
    upgradecount = namespace_947907a9df1b18c7::function_f27d28bab3135f68(player.team, 24);

    if(upgradecount) {
      chances = [0.5, 0.75, 0.95];
      chance = chances[upgradecount - 1];

      if(randomfloat(1) < chance) {
        var_af53dfa9cba99889 = task.var_d9d807cb2cf6cb53[task.cachesfound];
        itembundlename = common_item_database::function_ca9ca606e66b5911(var_af53dfa9cba99889);
        common_cache::cache_additem(instance, itembundlename, 1, undefined, player);
      }
    }

    instance.opened = 1;
    instance.taskopened = 1;
    task.cachesfound++;
    task function_8e6248bcffe43b04();

    if(task.cachesfound >= level.var_4e6f6a9c9da2afb7.numcaches) {
      task function_eb83851aa840e45e(player.team);
      task dmz_task_utils::task_showsplashtoteam("dmz_supply_secured", player.team);
      return;
    }

    if(level.var_4e6f6a9c9da2afb7.numcaches == 2) {
      splash = "dmz_supply_1_2";
    } else {
      splash = ["dmz_supply_2_3", "dmz_supply_1_3"][task.cachesfound - 1];
    }

    task dmz_task_utils::task_showsplashtoteam(splash, player.team);
    task function_7ad9a140df3e9496();
    task dmz_task_utils::function_844c661c74b52ce3("dmz_scav");
    utility::callsharedfunc(#"OVERLORD", #"hash_399ec4a29126e3f5", #"hash_9691d64f20ee0962", player.team, 3);
  }
}

function function_7ad9a140df3e9496() {
  if(!isDefined(self.teams[0])) {
    return;
  }

  players = teams::getteamdata(self.teams[0], "players");
  avgpos = (0, 0, 0);
  numplayers = 0;

  foreach(player in players) {
    if(isDefined(player) && isDefined(player.origin)) {
      avgpos += player.origin;
      numplayers++;
    }
  }

  avgpos /= max(numplayers, 1);
  var_d8dee6424c2af23d = 99999999999;
  closestnode = self.node;

  foreach(node in self.nodes) {
    if(node.opened) {
      continue;
    }

    distsq = distancesquared(node.origin, avgpos);

    if(distsq < var_d8dee6424c2af23d) {
      closestnode = node;
      var_d8dee6424c2af23d = distsq;
    }
  }

  dmz_task_utils::function_c74c010e593f5ea5(closestnode.origin + (0, 0, 50));
}

function function_8e6248bcffe43b04() {
  br_contract_manager::function_9fe564137142e8ee(level.var_4e6f6a9c9da2afb7.numcaches - self.cachesfound);
}

function function_9a7498d4c80c1000() {
  while(true) {
    sphere(self.origin, 50, (1, 1, 0), 0, 1);
    waitframe();
  }
}

# /