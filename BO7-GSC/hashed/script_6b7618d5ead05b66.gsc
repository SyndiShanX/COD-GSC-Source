/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6b7618d5ead05b66.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\mp\ai_behavior;
#using scripts\mp\ai_fortress;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\gametypes\activity_manager;
#using scripts\mp\gametypes\br_contract_manager;
#using scripts\mp\gametypes\dmz_task_utils;
#using scripts\mp\music_and_dialog;
#using scripts\mp\utility\player;
#using scripts\mp\utility\teams;

#namespace namespace_1ff0dda307309968;

function dmztask_getspawndata(data) {
  level.clearprops = spawnStruct();
  level.clearprops.circleradius = getdvarint(@ "hash_fe6626ef02d8f40c", 300);
  level.clearprops.var_c02f826e26b0d217 = getdvarint(@ "hash_336efda7c2d0eef", 700);
  activity_manager::function_f61a1f535aab4194(data, &function_b3d4c89a13551cfc, function_f233db853fbce92a());
}

function function_746bdfc760ec9b18() {
  return utility::getStructArray("<dev string:x24>", "<dev string:x2d>");
}

function function_b3d4c89a13551cfc(activity, fortress) {
  task = dmz_task_utils::task_create(activity);
  task.funcs["onInit"] = &function_1162e8d707e4519b;
  task.funcs["onTeamStart"] = &function_3a9bc66a7ee1c2f8;
  task.funcs["onTeamAssigned"] = &function_9dcf3a6e858b3bc;
  task.fortress = fortress;
  task.node = fortress;
  task.ref = "dmz_clear_fortress";
  task.refindex = br_contract_manager::getquesttableindex(task.ref);
  return task;
}

function function_1162e8d707e4519b() {
  self.killed = 0;
  circlelocation = dmz_task_utils::function_c7ccd46fc59f189d(self.fortress.origin, level.clearprops.circleradius);
  dmz_task_utils::function_b3476f99a8e21fa2(self.fortress.origin + (0, 0, 750));
  dmz_task_utils::function_13fe84cb824c72a8("Hostage_Dmz", [circlelocation], level.clearprops.circleradius + level.clearprops.var_c02f826e26b0d217);

  if(!self.fortress.spawnedagents) {
    self.fortress waittill(#"spawned_agents");
  }

  self.var_7834991e33c46f05 = function_21731490db22dc16();

  if(!isDefined(self.var_7834991e33c46f05) || self.var_7834991e33c46f05.size == 0) {
    dmz_task_utils::task_ended();
    return;
  }

  self.var_201f4c833bf35ea0 = self.var_7834991e33c46f05.size;
  self.activity.origin = self.fortress.origin;
  thread function_ec575b8de2afe52c();
  self.initialized = 1;
  self notify(#"hash_60a7e621a0f9e841");
}

function function_3a9bc66a7ee1c2f8(teamname) {
  self endon(#"hash_4df484a967840e6");

  if(!self.initialized) {
    self waittill(#"hash_60a7e621a0f9e841");
  }

  utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_200268a4cecd2027", teamname);
}

function function_9dcf3a6e858b3bc(teamname) {
  self endon(#"hash_4df484a967840e6");

  if(!self.initialized) {
    self waittill(#"hash_60a7e621a0f9e841");
  }

  utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_ffe31c121b81b8af", teamname);
  thread function_c01220e3266a3b33(teamname);
  dmz_task_utils::task_showsplashtoteam("dmz_clear_fort_assigned", teamname);
  dmz_task_utils::function_18b83232055b1325(teamname);
  thread dmz_task_utils::function_96037ebc29937337(teamname);
}

function function_65f5c3523949fd65(agent, killer) {
  if(isDefined(killer) && isDefined(killer.team) && arraycontains(self.var_7834991e33c46f05, agent)) {
    function_8dac79ec2df0939();

    if(self.var_7834991e33c46f05.size == 1) {
      thread function_27595d4825e4f51a(killer.team);
    }

    function_fce38740ffcb113f(killer, agent);
  }
}

function function_ec575b8de2afe52c() {
  while(true) {
    ai = utility::charactersnear(self.fortress.origin, 3000, 0);
    var_28654821c71bb1e5 = [];

    foreach(guy in ai) {
      foreach(volume in self.fortress.var_9868c7cc5ff35d7f) {
        if(ispointinvolume(guy.origin, volume)) {
          var_28654821c71bb1e5[var_28654821c71bb1e5.size] = guy;
        }
      }
    }

    if(!var_28654821c71bb1e5.size) {
      function_974b43c2b69b3bc2(self.teams[0]);
      return;
    }

    wait 1;
  }
}

function function_974b43c2b69b3bc2(teamname) {
  self notify(#"hash_4df484a967840e6");
  ai_mp_controller::function_52ec288d11c14408(&function_65f5c3523949fd65, self);
  dmz_task_utils::function_3ff46488beb193c7();
  dmz_task_utils::function_e23cad864e9e2023();

  if(isDefined(teamname)) {
    utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_b79ef50e68d8deea", teamname);
    dmz_task_utils::function_c64a66646904bc1("dmz_clear_fort_complete", "clear", self.activity.cashreward, teamname);
    dmz_task_utils::function_e533421ccebd7d79(teamname);
    thread music_and_dialog::dmz_activity_win(teams::getteamdata(teamname, "players"));
  }

  waitframe();
  dmz_task_utils::task_ended(teamname);
}

function private function_27595d4825e4f51a(teamname) {
  self endon(#"hash_4df484a967840e6");
  wait 15;

  while(true) {
    players = teams::getteamdata(teamname, "players");

    foreach(ai in self.var_7834991e33c46f05) {
      playertotarget = undefined;
      mindist = 1000000000;

      foreach(player in players) {
        distancetoplayer = distance(ai.origin, player.origin);

        if(distancetoplayer < mindist) {
          mindist = distancetoplayer;
          playertotarget = player;
        }
      }

      if(!isDefined(playertotarget)) {
        continue;
      }

      if(!ai cansee(playertotarget) && mindist > 50 && mindist < 500) {
        ai_behavior::behavior_combatRushOrigin(ai, playertotarget.origin);
      }
    }

    wait 1;
  }
}

function private function_f233db853fbce92a() {
  possiblefortresses = ai_fortress::function_227fd362aaa3252c();
  nodes = [];

  if(!isDefined(possiblefortresses)) {
    return nodes;
  }

  foreach(fort in possiblefortresses) {
    if(ai_fortress::function_c4cc2f9a17167e1b(fort)) {
      continue;
    }

    fort.fortress = fort;
    nodes[nodes.size] = fort;
  }

  return nodes;
}

function private function_21731490db22dc16() {
  if(!isDefined(self.fortress)) {
    return;
  }

  allai = level.agentarray;

  if(!isDefined(allai) || allai.size == 0) {
    return;
  }

  validai = [];

  if(self.fortress.var_9868c7cc5ff35d7f.size == 0) {
    return validai;
  }

  foreach(guy in allai) {
    if(!isalive(guy)) {
      continue;
    }

    foreach(volume in self.fortress.var_9868c7cc5ff35d7f) {
      if(ispointinvolume(guy.origin, volume)) {
        validai[validai.size] = guy;
      }
    }
  }

  return validai;
}

function private function_8dac79ec2df0939() {
  numdead = 0;
  deadai = [];

  foreach(ai in self.var_7834991e33c46f05) {
    if(!isalive(ai)) {
      deadai[deadai.size] = ai;
      numdead++;
    }
  }

  foreach(ai in deadai) {
    self.var_7834991e33c46f05 = arrayremove(self.var_7834991e33c46f05, ai);
  }

  self.killed += numdead;
}

function private function_fce38740ffcb113f(killer, agent) {
  if(self.killed >= self.var_201f4c833bf35ea0 || self.var_7834991e33c46f05.size == 0) {
    if(isDefined(agent)) {
      self.mission.objpos = agent.origin;
      self.mission.objangles = agent.angles;
    }

    if(isDefined(killer) && isDefined(killer.team) && activity_manager::function_b0ecdc58de6db204(self.activity, killer.team) == self) {
      function_974b43c2b69b3bc2(killer.team);
      return;
    }

    function_974b43c2b69b3bc2();
  }
}

function private function_c01220e3266a3b33(team) {
  self endon(#"hash_4df484a967840e6");

  while(true) {
    players = teams::getteamdata(team, "players");
    mindistsq = 100000;
    minorigin = (0, 0, 0);

    foreach(player in players) {
      if(!player player::isreallyalive()) {
        continue;
      }

      distsq = distance2dsquared(self.fortress.origin, player.origin);

      if(mindistsq > distsq) {
        mindistsq = distsq;
        minorigin = player.origin;
      }
    }

    foreach(volume in self.fortress.var_9868c7cc5ff35d7f) {
      if(ispointinvolume(minorigin, volume)) {
        utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_6ccf0077633999e2", team);
        return;
      }
    }

    wait 1;
  }
}