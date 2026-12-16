/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_140ac362d2879191.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_supply_drops_common.gsc;
#using script_486c4bb8f592ed72;
#using scripts\mp\loot\common_cache.gsc;
#using script_c0066ee0cb9ef55;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\mp\gametypes\activity_manager;

#namespace namespace_7101146850c37273;

function dmztask_getspawndata(data) {
  level.supplyprops = spawnStruct();
  level.supplyprops.circleradius = getdvarint(@ "hash_6d7d606a7067c098", 800);
  level.supplyprops.numcaches = getdvarint(@ "hash_8feb68c00da2144f", 3);
  level.supplyprops.mindist = getdvarint(@ "hash_daad8bc735aa6c40", 1000);
  level.supplyprops.mindistsq = level.supplyprops.mindist * level.supplyprops.mindist;
  level.supplyprops.maxdist = getdvarint(@ "hash_7f634531ec47f4ae", 6000);
  level.supplyprops.maxdistsq = level.supplyprops.maxdist * level.supplyprops.maxdist;
  level.var_a7ffb4f832eeaf76 = [];
  potentialnodes = [];

  for(i = 0; i < 60; i++) {
    pos = (randomfloatrange(-40000, 40000), randomfloatrange(-40000, 40000), 0);
    z = getclosestpointonnavmesh(getgroundposition(pos, 15, 10000, 10000));
    struct = spawnStruct();
    struct.origin = z;
    struct.angles = (0, 0, 0);
    potentialnodes[potentialnodes.size] = struct;
  }

  foreach(node in potentialnodes) {
    if(node.taken) {
      continue;
    }

    node.taken = 1;
    node.nodes = [];

    for(i = 0; i < level.supplyprops.numcaches - 1; i++) {
      foreach(othernode in potentialnodes) {
        if(othernode.taken) {
          continue;
        }

        distsq = distance2dsquared(node.origin, othernode.origin);

        if(distsq > level.supplyprops.mindistsq && distsq < level.supplyprops.maxdistsq) {
          node.nodes[node.nodes.size] = othernode;
          othernode.taken = 1;
          break;
        }
      }
    }

    if(node.nodes.size == level.supplyprops.numcaches - 1) {
      level.var_a7ffb4f832eeaf76[level.var_a7ffb4f832eeaf76.size] = node;
      continue;
    }

    node.taken = 0;

    foreach(othernode in node.nodes) {
      othernode.taken = 0;
    }
  }

  scriptable::scriptable_addusedcallbackbypart("dmz_flare_site_use", &function_24e4e7b3efee9fda);
  level.supplydroptypes["dmz_supply_drop"].onopenfunc = &function_599e67af30d28d9;
  activity_manager::function_f61a1f535aab4194(data, &function_1fc837d6bc695936, level.var_a7ffb4f832eeaf76);
}

function function_1fc837d6bc695936(activity, node) {
  task = dmz_task_utils::task_create(activity);
  task.funcs["onInit"] = &function_920398dec18e49e1;
  task.funcs["onTeamAssigned"] = &function_1e8d88e3916d96ae;
  task.funcs["onPlayerJoined"] = &function_8f492b6dd2ca9053;
  task.funcs["onPlayerRemoved"] = &function_160ecede48b8f362;
  task.funcs["onTeamStart"] = &function_8d3f4602182527a6;
  task.funcs["onCancel"] = &function_c43ec1d08c5e1db1;
  task.node = node;
  task.ref = "dmz_supply_explore";
  task.refindex = br_contract_manager::getquesttableindex(task.ref);
  return task;
}

function function_920398dec18e49e1() {
  self.nodes = arraycombine(self.node.nodes, [self.node]);

  foreach(node in self.nodes) {
    node.site = spawnscriptable("dmz_flare_site", node.origin, node.angles);
    node.site.task = self;
    node.site.node = node;

    foreach(player in level.players) {
      node.site disablescriptableplayeruse(player);
    }
  }

  self.activity.origin = self.node.origin;
  dmz_task_utils::function_b3476f99a8e21fa2(self.node.origin + (0, 0, 50));
  self.cachesfound = 0;
}

function function_8f492b6dd2ca9053(player) {}

function function_160ecede48b8f362(player) {
  dmz_task_utils::function_1f01bb1108ba0241(player);
  dmz_task_utils::function_d8d9112f1e68fa2b(player);
}

function function_1e8d88e3916d96ae(teamname) {
  players = teams::getteamdata(teamname, "players");
  dmz_task_utils::function_18b83232055b1325(teamname);
  self.var_84deb5244c7a5c4d = players.size * self.activity.cashreward;
  dmz_task_utils::task_showsplashtoteam("dmz_supply_assigned", teamname);
  dmz_audio::function_32ff837bc21a4833(teamname, "dmz_activity_start", 1.5, "dmz_activity_start_classic");

  foreach(node in self.nodes) {
    foreach(player in players) {
      node.site enablescriptableplayeruse(player);
    }
  }

  function_7ad9a140df3e9496();
}

function function_8d3f4602182527a6(teamname) {}

function function_c43ec1d08c5e1db1(teamname) {
  players = teams::getteamdata(teamname, "players");
  dmz_audio::function_32ff837bc21a4833(teamname, undefined, undefined);
  dmztask_cleanup();
  dmz_task_utils::task_ended();
}

function dmztask_cleanup() {
  self.taskended = 1;
  dmz_task_utils::function_3ff46488beb193c7();
}

function private function_638bede66de9a524(teamname) {
  self notify(#"task_ended");
  dmztask_cleanup();
  dmz_audio::function_32ff837bc21a4833(teamname, "dmz_activity_win", 1.5, "dmz_activity_win_classic");
  dmz_task_utils::task_ended(teamname);
}

function function_24e4e7b3efee9fda(instance, part, state, player, bautouse, usestring) {
  instance setscriptablepartstate("dmz_flare_site_use", "unusable");
  instance setscriptablepartstate("dmz_flare_site", "dissipate");
  br_contract_manager::utilflare_shootflare(instance.origin, "dom");
  instance.task dmz_task_utils::function_844c661c74b52ce3("dmz_supply_loot");

  if(isDefined(player.team)) {
    instance.task dmz_task_utils::task_showsplashtoteam("dmz_supply_fired", player.team);
  }

  crate = br_supply_drops_common::function_85cc64e2a6e80987(instance.origin, level.supplydroptypes["dmz_supply_drop"]);

  if(isDefined(crate)) {
    crate.task = instance.task;
    crate.site = instance;
    crate unlink();
    crate physicslaunchserver(crate.origin, (0, 0, 0));
    bodyid = crate physics_getbodyid(0);
    physics_setbodycenterofmassnormal(bodyid, (0, 0, 0));
    crate.physicsactivated = 1;
    crate.usetime = 10;
    crate setscriptablepartstate("dmz_supply_drop", "usable");
  }
}

function private function_599e67af30d28d9(instance, player) {
  if(!(isDefined(player) && isDefined(player.team))) {
    return;
  }

  if(!isDefined(instance.contents)) {
    task = instance.entity.task;
    items = getscriptablelootcachecontents(instance);
    instance.containertype = 3;
    common_cache::function_a09e7cf5bad99b64(instance, items, undefined, player);
    script::demoforcesre("Removed br_lootcache function ensureCashValueInLootContents here.");
    instance.entity.site.node.opened = 1;

    if(player.team != task.teams[0]) {
      return;
    }

    task.cachesfound++;

    if(task.cachesfound >= level.supplyprops.numcaches) {
      task function_638bede66de9a524(player.team);
      task dmz_task_utils::task_showsplashtoteam("dmz_supply_secured", player.team);
      return;
    }

    if(level.supplyprops.numcaches == 2) {
      splash = "dmz_supply_1_2";
    } else {
      splash = ["dmz_supply_1_3", "dmz_supply_2_3"][task.cachesfound - 1];
    }

    task dmz_task_utils::task_showsplashtoteam(splash, player.team);
    task function_7ad9a140df3e9496();
    task dmz_task_utils::function_844c661c74b52ce3("dmz_supply_explore");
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

function function_9a7498d4c80c1000() {
  while(true) {
    sphere(self.origin, 50, (1, 1, 0), 0, 1);
    waitframe();
  }
}

# /