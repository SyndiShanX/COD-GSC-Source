/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_76c2201325c4a523.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_spawn;

#namespace namespace_bd84f01aeefe9bd9;

function init_vehicles() {
  if(utility::flag("sat_init_vehicles")) {
    return;
  }

  utility::flag_set("sat_init_vehicles");
}

function function_9e9164d9466ec5be(var_da54647c3bae40b4) {
  level utility::flag_wait("vehicle_init_done");
  var_1a71da8565d18818 = [];

  foreach(var_9b8e26f2bba8cfcb in var_da54647c3bae40b4) {
    foreach(refname in vehicle::function_75acd2d48a8f3605(1)) {
      if(!vehicle_spawn::can_spawn_vehicle(refname)) {
        continue;
      }

      var_6f19b0926e6109e5 = vehicle_spawn::function_8edce56318b85be7(refname);

      foreach(s_spawn in var_6f19b0926e6109e5) {
        if(isDefined(s_spawn.script_string) && isDefined(var_9b8e26f2bba8cfcb.script_string) && s_spawn.script_string == var_9b8e26f2bba8cfcb.script_string) {
          s_spawn.refname = refname;
          var_1a71da8565d18818[var_1a71da8565d18818.size] = s_spawn;
        }
      }
    }
  }

  return var_1a71da8565d18818;
}

function function_afb3d1d504450ff2() {
  var_a395317a31d832e4 = getdvarint(@ "hash_e70605bdd7aa1e98", 0);
  var_9dfceed9cdc01a6 = getdvarint(@ "hash_771650cbeeca1ab2", 0);

  if(var_a395317a31d832e4 > var_9dfceed9cdc01a6) {
    var_a395317a31d832e4 = var_9dfceed9cdc01a6;
  }

  if(var_a395317a31d832e4 >= 0 && var_9dfceed9cdc01a6 > 0 && var_a395317a31d832e4 < var_9dfceed9cdc01a6) {
    var_9dfceed9cdc01a6 = randomintrange(var_a395317a31d832e4, var_9dfceed9cdc01a6 + 1);
  }

  var_d1432126ea82e59a = 0;
  level utility::flag_wait("vehicle_init_done");
  var_1a71da8565d18818 = [];
  var_f5de2b1206eb8f75 = [];
  var_6001d6a846b7a7ab = [];

  foreach(refname in vehicle::function_75acd2d48a8f3605(1)) {
    if(!vehicle_spawn::can_spawn_vehicle(refname)) {
      continue;
    }

    var_6f19b0926e6109e5 = vehicle_spawn::function_8edce56318b85be7(refname);

    foreach(s_spawn in var_6f19b0926e6109e5) {
      s_spawn.refname = refname;
    }

    if(refname == % "hash_1b24b36c27a04014") {
      var_f5de2b1206eb8f75 = arrayrandomize(var_6f19b0926e6109e5);

      if(var_f5de2b1206eb8f75.size >= var_9dfceed9cdc01a6) {
        for(i = 0; i < var_9dfceed9cdc01a6; i++) {
          var_6001d6a846b7a7ab[i] = var_f5de2b1206eb8f75[i];
        }
      }

      var_1a71da8565d18818 = arraycombine(var_1a71da8565d18818, var_6001d6a846b7a7ab);
      continue;
    }

    var_1a71da8565d18818 = arraycombine(var_1a71da8565d18818, var_6f19b0926e6109e5);
  }

  return arrayrandomize(var_1a71da8565d18818);
}

function spawn_vehicle(s_spawn) {
  vehicle::spawn(s_spawn.refname, s_spawn);
  s_spawn.refname = undefined;
}

function function_682023b59fdb24cf(var_da54647c3bae40b4) {
  if(getdvarint(@ "hash_a6e925b5c1930590", 0)) {
    return;
  }

  level utility::flag_wait("vehicle_init_done");

  foreach(var_9b8e26f2bba8cfcb in var_da54647c3bae40b4) {
    var_9b8e26f2bba8cfcb.var_239ddca6ca7e56e7 = [];

    foreach(refname in vehicle::function_75acd2d48a8f3605(1)) {
      var_6f19b0926e6109e5 = vehicle_spawn::function_8edce56318b85be7(refname);

      foreach(s_spawn in var_6f19b0926e6109e5) {
        if(isDefined(s_spawn.script_string) && isDefined(var_9b8e26f2bba8cfcb.script_string) && s_spawn.script_string == var_9b8e26f2bba8cfcb.script_string) {
          var_9b8e26f2bba8cfcb.var_239ddca6ca7e56e7[var_9b8e26f2bba8cfcb.var_239ddca6ca7e56e7.size] = s_spawn;
          var_9b8e26f2bba8cfcb.var_239ddca6ca7e56e7[var_9b8e26f2bba8cfcb.var_239ddca6ca7e56e7.size - 1].refname = refname;
        }
      }
    }
  }

  foreach(var_9b8e26f2bba8cfcb in var_da54647c3bae40b4) {
    var_dae2a7b04cda9e15 = arrayrandomize(var_9b8e26f2bba8cfcb.var_239ddca6ca7e56e7);

    if(isDefined(var_dae2a7b04cda9e15[0])) {
      var_bb13be486cc64a57 = vehicle::spawn(var_dae2a7b04cda9e15[0].refname, var_dae2a7b04cda9e15[0]);

      if(var_dae2a7b04cda9e15[0].refname == % "hash_21df6558fa3c728b") {
        for(i = 1; i < var_dae2a7b04cda9e15.size - 1; i++) {
          if(var_dae2a7b04cda9e15[i].refname == % "hash_21df6558fa3c728b") {
            var_5d5d427554c04086 = vehicle::spawn(var_dae2a7b04cda9e15[i].refname, var_dae2a7b04cda9e15[i]);
          }
        }
      }
    }
  }
}