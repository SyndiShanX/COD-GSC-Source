/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_79fbd4500c9b77a3.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\conditional_container;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace namespace_d0da5e16db9bad04;

function private autoexec __init__system__() {
  system::register(#"hash_20b817cb976e5b11", [#"hash_df54e8756799f66b", #"activity_common"], &init, &postmain);
}

function private init() {
  thread function_d0e4c14bc9d19e4a();
  thread function_cfc60147263c112c();

  function_36af8268d0b9190b();
}

function private postmain() {
  utility::flag_set("scheduler_post_main");
}

function private function_36af8268d0b9190b() {
  self notify(#"hash_a2219b01f2f5c04f");
  self endon(#"hash_a2219b01f2f5c04f");

  function_a82a0333642e5c7a();
  devgui::function_d8125b61a464a741("<dev string:x24>");

  var_68f543069583585c = function_586a0dc14d19b930();

  if(!var_68f543069583585c) {
    function_aaeacb1b499e9ce5("Activity Scheduler Skipping init because no schedule was found.");
    return;
  }

  var_c3b4e63bcb84242d = level.var_a927e71b58c1041c.var_d372793050f9c238;
  level.var_a927e71b58c1041c = {
    #spawnpoints: [], #var_4b95f74665795a46: [], #var_8b20f0333f735647: [], #var_d372793050f9c238: var_c3b4e63bcb84242d ?? [], #var_243f162dc6e624e1: [], #var_1a1f1cd42b9efe54: [], #var_b6653e90285a9eb2: [], #var_8643c71f53626b60: [], #var_4837208fea8dac3d: ["CircleBeginClose": [], "CircleClosed": [], "CircleSet": []], #var_da8376c609ab3c58: [], #resources: []
  };
  function_a3953142620f315b(var_68f543069583585c);
  function_bbb7178ac51f67f5(var_68f543069583585c);
  function_f669ddc346cab4f8(var_68f543069583585c);
  function_7b6f96c471756d7e(var_68f543069583585c);

  function_11f5dca33e3446ad();

  function_aaeacb1b499e9ce5("Activity Scheduler Initialized from asset: " + var_68f543069583585c.name);
  level thread function_faee9e8392928da3();
}

function private function_fe23b992883c5473() {
  var_b4a492fe405bbe9 = getDvar(@ "hash_d60e64936fb14ff8");

  if(var_b4a492fe405bbe9) {
    bundlename = hashcat(%"hash_184dbffc708406a0", var_b4a492fe405bbe9);
  } else {
    bundlename = level.gametypebundle.var_41729606a9fcbc3a;
  }

  return bundlename;
}

function private function_586a0dc14d19b930() {
  bundlename = function_fe23b992883c5473();

  if(!isDefined(bundlename)) {
    return;
  }

  var_68f543069583585c = getscriptbundle(bundlename);

  if(!var_68f543069583585c) {
    function_aaeacb1b499e9ce5("Failed to retrieve scriptbundle for schedule: " + bundlename);
  }

  return var_68f543069583585c;
}

function private function_a82a0333642e5c7a() {
  self notify(#"hash_71e35700a4b796d1");
  self endon(#"hash_71e35700a4b796d1");

  if(getdvarint(@ "hash_684e4cd9ea43ba8d", 0)) {
    return;
  }

  foreach(schedule in level.var_a927e71b58c1041c.var_da8376c609ab3c58) {
    foreach(activityinstance in schedule.var_34683e7f9fceb34f) {
      activity_instance_common::function_9aeeabe50fc9cc3e(activityinstance);
    }
  }
}

function private function_d0e4c14bc9d19e4a() {
  self notify(#"hash_e6a9867090641fa9");
  self endon(#"hash_e6a9867090641fa9");

  while(true) {
    level waittill(#"hash_7e967560bc92fa01", var_facf97ba9e42d82d);

    if(var_facf97ba9e42d82d.var_b14be9c9b6c6ccbb != "<dev string:x3a>") {
      continue;
    }

    if(var_facf97ba9e42d82d.asset_name != function_fe23b992883c5473()) {
      continue;
    }

    function_aaeacb1b499e9ce5("<dev string:x4d>" + var_facf97ba9e42d82d.asset_name + "<dev string:x67>");
    level notify(#"hash_61e935b878210dac");
    function_36af8268d0b9190b();
  }
}

function private function_cfc60147263c112c() {
  self notify(#"hash_8f0623900538014e");
  self endon(#"hash_8f0623900538014e");
  lastvalue = getDvar(@ "hash_d60e64936fb14ff8");

  while(true) {
    wait 1;
    currentvalue = getDvar(@ "hash_d60e64936fb14ff8");

    if(currentvalue == lastvalue) {
      continue;
    }

    lastvalue = currentvalue;
    function_aaeacb1b499e9ce5("<dev string:x83>" + currentvalue + "<dev string:xa7>");
    level notify(#"hash_61e935b878210dac");
    function_36af8268d0b9190b();
  }
}

function private function_a3953142620f315b(var_68f543069583585c) {
  foreach(pool in var_68f543069583585c.resourcepools) {
    if(level.var_a927e71b58c1041c.resources[pool.name]) {
      assertmsg("<dev string:xc4>" + pool.name + "<dev string:xf6>" + level.gametypebundle.var_41729606a9fcbc3a);
      continue;
    }

    level.var_a927e71b58c1041c.resources[pool.name] = spawnStruct();
    level.var_a927e71b58c1041c.resources[pool.name].capacity = pool.capacity;
    level.var_a927e71b58c1041c.resources[pool.name].var_5f373363df1057ed = [];
  }

  callback::add(#"hash_464a5dd8bb5fc1e9", &function_391b5630c715e7a6);
}

function private function_1ceec207314829f(name) {
  if(!level.var_a927e71b58c1041c.resources[name]) {
    return;
  }

  var_89e8291d4785c4e7 = 0;

  foreach(var_d0a63f543b15d2c in level.var_a927e71b58c1041c.resources[name].var_5f373363df1057ed) {
    var_89e8291d4785c4e7 += var_d0a63f543b15d2c.count;
  }

  return var_89e8291d4785c4e7;
}

function private function_186472a355d5dd7a(name, count) {
  pool = level.var_a927e71b58c1041c.resources[name];

  if(!isDefined(pool)) {
    return false;
  }

  if(count + function_1ceec207314829f(name) > pool.capacity) {
    return false;
  }

  return true;
}

function private function_5e13d492785dd2d7(var_9ceaaacedd69de93, activityinstance) {
  foreach(cost in var_9ceaaacedd69de93) {
    level.var_a927e71b58c1041c.resources[cost.pool].var_5f373363df1057ed[level.var_a927e71b58c1041c.resources[cost.pool].var_5f373363df1057ed.size] = {
      #count: cost.count, #activityinstanceid: activityinstance.id
    };
  }

  return true;
}

function private function_391b5630c715e7a6(params) {
  activityinstance = params.activityinstance;

  if(activityinstance.successfullycompleted && activityinstance.var_86737cbe11bf496e && activityinstance.var_86737cbe11bf496e.size > 0 && !activityinstance.var_9699265805219bc9) {
    if(utility::issharedfuncdefined(#"gametype", #"hash_4d30403ee025b771")) {
      utility::callsharedfunc(#"gametype", #"hash_4d30403ee025b771", params);
    }
  }

  foreach(name, pool in level.var_a927e71b58c1041c.resources) {
    foreach(var_d0a63f543b15d2c in pool.var_5f373363df1057ed) {
      if(var_d0a63f543b15d2c.activityinstanceid == activityinstance.id) {
        function_aaeacb1b499e9ce5("Returned " + var_d0a63f543b15d2c.count + " " + name + " resources from activity ID " + activityinstance.id);
        pool.var_5f373363df1057ed = arrayremove(pool.var_5f373363df1057ed, var_d0a63f543b15d2c);
        break;
      }
    }
  }
}

function private function_f857607443561e10(var_90ea7cee64ab71ca) {
  var_b99336ee1ed60634 = [];

  foreach(var_6b8a676799cb122 in var_90ea7cee64ab71ca.excludeconditions) {
    condition = var_6b8a676799cb122.variant_object;

    if(condition.exclusiontype == "RESOURCE_POOL") {
      var_b99336ee1ed60634[var_b99336ee1ed60634.size] = {
        #count: condition.var_67ce98147af682fd, #pool: condition.name
      };
    }
  }

  return var_b99336ee1ed60634;
}

function private function_f669ddc346cab4f8(var_68f543069583585c) {
  foreach(entry in var_68f543069583585c.var_4b95f74665795a46) {
    level.var_a927e71b58c1041c.var_4b95f74665795a46[entry.variant] = 1;
    function_aaeacb1b499e9ce5("Blacklisted variant " + entry.variant + " from schedule " + var_68f543069583585c.name);
  }
}

function private function_7b6f96c471756d7e(var_68f543069583585c) {
  level.var_a927e71b58c1041c.var_c58cd6761344263f = var_68f543069583585c.var_c58cd6761344263f;
  level.var_a927e71b58c1041c.var_cdcb86918ef004a4 = var_68f543069583585c.var_cdcb86918ef004a4;
  level.var_a927e71b58c1041c.var_4c6746e6c928a5d5 = var_68f543069583585c.var_4c6746e6c928a5d5;
  level.var_a927e71b58c1041c.var_af31955b6c9dfb64 = var_68f543069583585c.var_af31955b6c9dfb64;
  level.var_a927e71b58c1041c.var_6ecb985cf0efb404 = var_68f543069583585c.var_6ecb985cf0efb404;
  level.var_a927e71b58c1041c.var_c8113077425d5dc3 = throttle::throttle_initialize_gate("schedule", var_68f543069583585c.var_c58cd6761344263f);
  level.var_a927e71b58c1041c.var_d696f34356a799b3 = throttle::throttle_initialize_gate("spawn_point_filtering", level.var_a927e71b58c1041c.var_6ecb985cf0efb404);
}

function private function_bbb7178ac51f67f5(var_68f543069583585c) {
  foreach(schedule in var_68f543069583585c.var_a927e81b58c1064f) {
    var_86ea1d1b11d205a7 = hashcat(@ "hash_3391fc87273dad01", schedule.label);

    if(schedule.disable && !isdvardefined(var_86ea1d1b11d205a7)) {
      function_aaeacb1b499e9ce5("Killswitched schedule " + schedule.label + " from GDT");
      continue;
    }

    if(getdvarint(var_86ea1d1b11d205a7, 0) == 1) {
      function_aaeacb1b499e9ce5("Killswitched schedule " + schedule.label + " from DVar");
      continue;
    }

    level.var_a927e71b58c1041c.var_da8376c609ab3c58[schedule.label] = {
      #var_34683e7f9fceb34f: [], #var_bca85c4d3968d00a: ["LeavesCircleGas": [], "EntersCircleGas": [], "LeavesGas": [], "EntersGas": []], #schedule: schedule
    };
    function_361df7f343fbd1(schedule);
    function_1c9f8134b1457a3d(schedule);
  }
}

function private function_361df7f343fbd1(schedule) {
  foreach(entry in schedule.var_a9dfc10a29865ad2) {
    options = function_9546e862ccc51c79(entry);

    switch (options.var_6cb90bd34d18aa5b) {
      case #"hash_f0d5082e93ba704":
        thread function_82472449c29d764c(options.name, options.type, entry.activitydefinition, options.var_1c36d1d2faf84805);
        namespace_9085ae059032a84f::function_74af1ab4059e3c06(entry.activitydefinition, entry.activitydefinition);
        break;
      case #"hash_549704383f4d33fe":
      case #"hash_baed159411ca4d8f":
      case #"hash_c716670ef2f90539":
        namespace_9085ae059032a84f::function_74af1ab4059e3c06(entry.activitydefinition, entry.activitydefinition);
        break;
      default:
        namespace_9085ae059032a84f::function_74af1ab4059e3c06(entry.activitydefinition, entry.activitydefinition);
        break;
    }
  }
}

function private function_1c9f8134b1457a3d(schedule) {
  foreach(triggerstruct in schedule.triggers) {
    trigger = triggerstruct.variant_object;
    destinations = [];

    switch (trigger.triggertype) {
      case #"hash_24cd68a821648661":
        destinations[destinations.size] = level.var_a927e71b58c1041c.var_8643c71f53626b60;
        break;
      case #"hash_34866217e7bb861":
        var_67ae62bb3cee8026 = trigger.circle - 1 + "";

        if(!isDefined(level.var_a927e71b58c1041c.var_4837208fea8dac3d[trigger.circleevent][var_67ae62bb3cee8026])) {
          level.var_a927e71b58c1041c.var_4837208fea8dac3d[trigger.circleevent][var_67ae62bb3cee8026] = [];
        }

        destinations[destinations.size] = level.var_a927e71b58c1041c.var_4837208fea8dac3d[trigger.circleevent][var_67ae62bb3cee8026];
        break;
      case #"hash_dd2ed33873eebae1":
        for(i = trigger.mincircle; i <= trigger.maxcircle; i++) {
          var_67ae62bb3cee8026 = i - 1 + "";

          if(!isDefined(level.var_a927e71b58c1041c.var_4837208fea8dac3d[trigger.circleevent][var_67ae62bb3cee8026])) {
            level.var_a927e71b58c1041c.var_4837208fea8dac3d[trigger.circleevent][var_67ae62bb3cee8026] = [];
          }

          destinations[destinations.size] = level.var_a927e71b58c1041c.var_4837208fea8dac3d[trigger.circleevent][var_67ae62bb3cee8026];
        }

        break;
      case #"hash_2faced055f1bf462":
        if(!isDefined(level.var_a927e71b58c1041c.var_b6653e90285a9eb2[trigger.var_fe2be708da1f1c38])) {
          level.var_a927e71b58c1041c.var_b6653e90285a9eb2[trigger.var_fe2be708da1f1c38] = [];
        }

        if(!isDefined(level.var_a927e71b58c1041c.var_b6653e90285a9eb2[trigger.var_fe2be708da1f1c38]["" + trigger.delay])) {
          level.var_a927e71b58c1041c.var_b6653e90285a9eb2[trigger.var_fe2be708da1f1c38]["" + trigger.delay] = [];
        }

        destinations[destinations.size] = level.var_a927e71b58c1041c.var_b6653e90285a9eb2[trigger.var_fe2be708da1f1c38]["" + trigger.delay];
        break;
      case #"hash_40ab4431cee8f9db":
        if(!isDefined(level.var_a927e71b58c1041c.var_eecf949008de61ba[trigger.notifyname])) {
          level.var_a927e71b58c1041c.var_eecf949008de61ba[trigger.notifyname] = [];
        }

        destinations[destinations.size] = level.var_a927e71b58c1041c.var_eecf949008de61ba[trigger.notifyname];
        break;
      case #"hash_e633152f9c5ec1fa":
        if(!isDefined(level.var_a927e71b58c1041c.var_da8376c609ab3c58[schedule.label].var_bca85c4d3968d00a[trigger.gasbehavior])) {
          level.var_a927e71b58c1041c.var_da8376c609ab3c58[schedule.label].var_bca85c4d3968d00a[trigger.gasbehavior] = [];
        }

        destinations[destinations.size] = level.var_a927e71b58c1041c.var_da8376c609ab3c58[schedule.label].var_bca85c4d3968d00a[trigger.gasbehavior];
        break;
      default:
        assertmsg("<dev string:x105>" + trigger.triggertype + "<dev string:x116>" + schedule.label);
        break;
    }

    foreach(var_50418bacef1ca031 in trigger.actions) {
      var_b79ff6f256f09c99 = var_50418bacef1ca031.variant_object;
      action = {
        #params: {
          #delay: var_b79ff6f256f09c99.delay
        }
      };

      action.var_5868d186373af428 = schedule.label;

      switch (var_b79ff6f256f09c99.actiontype) {
        case #"hash_7eb134a2634323ec":
          action.function = &function_16dc71100da28044;
          action.params.schedule = schedule;
          action.params.spawnchance = var_b79ff6f256f09c99.spawnchance;
          action.params.spawncount = var_b79ff6f256f09c99.spawncount;
          action.params.var_6bfa3cd2a96e7771 = var_b79ff6f256f09c99.var_6bfa3cd2a96e7771;
          action.params.var_91c4f45e9676ec0b = var_b79ff6f256f09c99.var_91c4f45e9676ec0b;

          action.debugname = "<dev string:x13e>";

          break;
        case #"hash_eaea04e20d0e727e":
          action.function = &function_b7e99426cd1629f3;
          action.params.schedule = schedule;
          action.params.notifyname = var_b79ff6f256f09c99.notifyname;

          action.debugname = "<dev string:x14f>" + var_b79ff6f256f09c99.notifyname + "<dev string:x163>";

          break;
        case #"hash_26e1d2babccf7ae1":
          action.function = &function_8438aa7c5011b57f;
          action.params.notifyname = var_b79ff6f256f09c99.notifyname;
          action.params.activitytype = var_b79ff6f256f09c99.activitytype;

          action.debugname = "<dev string:x165>" + var_b79ff6f256f09c99.activitytype + "<dev string:x172>" + var_b79ff6f256f09c99.notifyname + "<dev string:x163>";

          break;
        case #"hash_3628a5626a3d30c8":
          action.function = &function_75738fc8ac6c52a3;
          action.params.schedule = schedule;
          action.params.mincount = var_b79ff6f256f09c99.mincount;

          action.debugname = "<dev string:x175>";

          break;
        case #"hash_3f1a21e8641a2ce8":
          action.function = &function_2eb18c4f5c9fc19;
          action.params.notifyname = var_b79ff6f256f09c99.notifyname;
          break;
        case #"hash_a87c3c4a8929610e":
          action.function = &function_dcfb24ab41438f09;
          break;
        default:
          assertmsg("<dev string:x184>" + var_b79ff6f256f09c99.actiontype + "<dev string:x116>" + schedule.label);
          break;
      }

      if(!action) {
        assertmsg("<dev string:x199>");
        return;
      }

      foreach(destination in destinations) {
        destination[destination.size] = action;
        function_aaeacb1b499e9ce5("Scheduled " + trigger.triggertype + "|" + var_b79ff6f256f09c99.actiontype + " for " + schedule.label);
      }
    }
  }
}

function private function_82472449c29d764c(name, type, activitydefinition, var_1c36d1d2faf84805) {
  if(level.var_a927e71b58c1041c.var_d372793050f9c238[type][name]) {
    return;
  }

  game_utility::function_c4ff84a7288ed707();
  utility::flag_wait("scheduler_post_main");
  function_ab14cbc15a4c34ac(name, type, activitydefinition, var_1c36d1d2faf84805);
  game_utility::function_48cf7b776b9642d3();
}

function private function_ab14cbc15a4c34ac(name, type, activitydefinition, var_1c36d1d2faf84805) {
  if(!isDefined(level.var_a927e71b58c1041c.var_d372793050f9c238[type])) {
    level.var_a927e71b58c1041c.var_d372793050f9c238[type] = [];
  }

  level.var_a927e71b58c1041c.var_d372793050f9c238[type][name] = [];
  var_cc9e060503fb3697 = utility::getStructArray(name, type);

  if(var_1c36d1d2faf84805) {
    foreach(struct in var_cc9e060503fb3697) {
      if(!isDefined(struct.var_d0f995bbe1c0c967)) {
        assertmsg("<dev string:x1ae>");
        return;
      }

      variantname = activitydefinition + "_" + struct.var_d0f995bbe1c0c967;
      namespace_9085ae059032a84f::function_74af1ab4059e3c06(activitydefinition, variantname);
      var_ca3f65fdba0a9ed2 = level.activities;
      variantscriptstructinfo = {
        #linkedstructs: [struct], #variantstruct: struct
      };
      var_ca3f65fdba0a9ed2.var_dd80223f1900e086[variantname] = variantscriptstructinfo;
      activitytype = function_ccc4c48350d921bd(activitydefinition);

      if(!isDefined(var_ca3f65fdba0a9ed2.var_ba2ff13ee5b3ab5[activitytype])) {
        var_ca3f65fdba0a9ed2.var_ba2ff13ee5b3ab5[activitytype] = [];
      }

      var_ca3f65fdba0a9ed2.var_ba2ff13ee5b3ab5[activitytype][var_ca3f65fdba0a9ed2.var_ba2ff13ee5b3ab5[activitytype].size] = variantscriptstructinfo;
      function_aaeacb1b499e9ce5("Registered activity variant: " + variantname);
    }
  }

  level.var_a927e71b58c1041c.var_d372793050f9c238[type][name] = arraycombine(level.var_a927e71b58c1041c.var_d372793050f9c238[type][name], var_cc9e060503fb3697);
  function_aaeacb1b499e9ce5("Cached " + level.var_a927e71b58c1041c.var_d372793050f9c238[type][name].size + " Map Structs: " + name + "|" + type);
}

function function_db53d4a97454fe14(name, type) {
  return level.var_a927e71b58c1041c.var_d372793050f9c238[type][name];
}

function private function_d40b3aa8f34f046b(var_90ea7cee64ab71ca) {
  foreach(var_9e8f6807c04755fc in var_90ea7cee64ab71ca.excludeconditions) {
    var_4eb2988427b0f359 = var_9e8f6807c04755fc.variant_object;

    switch (var_4eb2988427b0f359.exclusiontype) {
      case #"hash_94e4b25ee79d3554":
        if(!function_186472a355d5dd7a(var_4eb2988427b0f359.name, var_4eb2988427b0f359.var_67ce98147af682fd)) {
          function_aaeacb1b499e9ce5("Exclude condition met: " + var_4eb2988427b0f359.exclusiontype);
          function_e305524af521b5f8();
          return true;
        }

        break;
      case #"hash_be49cc5f726052ec":
        var_d767078c752dc812 = function_5f16efcabe07e545(var_90ea7cee64ab71ca.activitydefinition);

        if(var_d767078c752dc812 >= var_4eb2988427b0f359.count) {
          function_aaeacb1b499e9ce5("Exclude condition met: " + var_4eb2988427b0f359.exclusiontype);
          return true;
        }

        break;
      case #"hash_bb79fc5ad8a2b6d7":
        var_d767078c752dc812 = function_5f16efcabe07e545(var_90ea7cee64ab71ca.activitydefinition);

        if(var_d767078c752dc812 >= var_4eb2988427b0f359.counts[level.br_circle.circleindex].count) {
          function_aaeacb1b499e9ce5("Exclude condition met: " + var_4eb2988427b0f359.exclusiontype);
          return true;
        }

        break;
      case #"hash_bc50f4ee263c9ae8":
        type = function_ccc4c48350d921bd(var_90ea7cee64ab71ca.activitydefinition);

        if(level.var_a927e71b58c1041c.var_243f162dc6e624e1[type] > var_4eb2988427b0f359.count) {
          return true;
        }

        break;
      default:
        assertmsg("<dev string:x262>" + var_4eb2988427b0f359.exclusiontype);
        break;
    }
  }

  return false;
}

function private function_5f16efcabe07e545(var_1092765291efb544) {
  type = function_ccc4c48350d921bd(var_1092765291efb544);
  var_d767078c752dc812 = 0;

  foreach(activity in level.activities.instances) {
    if(activity_instance_common::getactivitytype(activity) == type) {
      var_d767078c752dc812++;
    }
  }

  return var_d767078c752dc812;
}

function private function_b5b149bf81dc33a1(activitydefinition) {
  if(!isDefined(level.var_a927e71b58c1041c.var_8b20f0333f735647[activitydefinition].category)) {
    if(!isDefined(level.var_a927e71b58c1041c.var_8b20f0333f735647[activitydefinition])) {
      level.var_a927e71b58c1041c.var_8b20f0333f735647[activitydefinition] = {};
    }

    var_221d9b8619091f18 = getscriptbundle(hashcat(%"activitydefinition:", activitydefinition));
    level.var_a927e71b58c1041c.var_8b20f0333f735647[activitydefinition].category = namespace_9085ae059032a84f::function_897014a17bf1cbdc(var_221d9b8619091f18);
  }

  return level.var_a927e71b58c1041c.var_8b20f0333f735647[activitydefinition].category;
}

function private function_ccc4c48350d921bd(activitydefinition) {
  if(!isDefined(level.var_a927e71b58c1041c.var_8b20f0333f735647[activitydefinition].type)) {
    if(!isDefined(level.var_a927e71b58c1041c.var_8b20f0333f735647[activitydefinition])) {
      level.var_a927e71b58c1041c.var_8b20f0333f735647[activitydefinition] = {};
    }

    var_221d9b8619091f18 = getscriptbundle(hashcat(%"activitydefinition:", activitydefinition));
    var_6c4dc8b49bb673fe = namespace_9085ae059032a84f::function_9129cd8075c85c09(var_221d9b8619091f18);
    level.var_a927e71b58c1041c.var_8b20f0333f735647[activitydefinition].type = var_6c4dc8b49bb673fe.activitytype;
  }

  return level.var_a927e71b58c1041c.var_8b20f0333f735647[activitydefinition].type;
}

function private function_9546e862ccc51c79(var_90ea7cee64ab71ca) {
  return var_90ea7cee64ab71ca.var_7e78cbe393b664f7[0].variant_object;
}

function private function_df5dfb8dc4edbfd8(var_90ea7cee64ab71ca, label) {
  spawnoptions = function_9546e862ccc51c79(var_90ea7cee64ab71ca);
  spawnpoints = [];

  if(isDefined(level.var_a927e71b58c1041c.spawnpoints[label])) {
    return level.var_a927e71b58c1041c.spawnpoints[label];
  }

  switch (spawnoptions.var_6cb90bd34d18aa5b) {
    case #"hash_f0d5082e93ba704":
    case #"hash_a35e4aac149ed3ba":
      activitytype = function_ccc4c48350d921bd(var_90ea7cee64ab71ca.activitydefinition);

      if(getdvarint(@ "hash_77028468edaceec6", 0) == 1) {
        var_203e1c1d112b41f3 = namespace_9085ae059032a84f::function_326a5e04c9b438f5(activitytype);

        foreach(variant, struct in var_203e1c1d112b41f3) {
          if("activitydefinition:" + var_90ea7cee64ab71ca.activitydefinition != struct.associatedscriptbundlename && "activitydefinition:" + spawnoptions.var_f2a237f6bc2df5d2 != struct.associatedscriptbundlename) {
            continue;
          }

          if(level.var_a927e71b58c1041c.var_4b95f74665795a46[variant]) {
            continue;
          }

          info = activity_common::function_d54f02a6971bb9ab(variant);

          if(!info) {
            if(struct.var_49b766acb5226cde) {
              spawndata = {
                #origin: [[struct.var_49b766acb5226cde]]()[variant].scriptstructorigin, #variant: variant
              };
              spawnpoints[spawnpoints.size] = spawndata;
            } else {
              continue;
            }

            continue;
          }

          spawndata = {
            #origin: info.variantstruct.origin, #variant: variant
          };
          spawnpoints[spawnpoints.size] = spawndata;
        }

        break;
      }

      utility::flag_wait("activity_map_data_cached");
      var_10e048cd277c023f = activity_common::function_98ded9c70478e2bf(activitytype) ?? [];

      foreach(info in var_10e048cd277c023f) {
        var_34bb6763f902e86c = info.variantstruct.activity_bundle;

        if(var_90ea7cee64ab71ca.activitydefinition != var_34bb6763f902e86c && spawnoptions.var_f2a237f6bc2df5d2 != var_34bb6763f902e86c) {
          continue;
        }

        variant = info.variantstruct.name;

        if(level.var_a927e71b58c1041c.var_4b95f74665795a46[variant]) {
          continue;
        }

        spawndata = {
          #origin: info.variantstruct.origin, #variant: variant
        };
        spawnpoints[spawnpoints.size] = spawndata;
      }

      break;
    case #"hash_549704383f4d33fe":
      for(i = 0; i < spawnoptions.var_7b5c2e4fe225b9a3; i++) {
        spawndata = {
          #origin: br_circle::getrandompointinsafecircle(), #variant: var_90ea7cee64ab71ca.activitydefinition
        };
        spawnpoints[spawnpoints.size] = spawndata;
      }

      break;
    case #"hash_baed159411ca4d8f":
      spawndata = {
        #origin: (0, 0, 0), #variant: var_90ea7cee64ab71ca.activitydefinition
      };
      spawnpoints[spawnpoints.size] = spawndata;
      break;
    case #"hash_c716670ef2f90539":
      foreach(var_1d994f9239dffb24 in spawnoptions.var_45b0cc6818941038) {
        if(level.mapname == var_1d994f9239dffb24.mapname) {
          foreach(point in var_1d994f9239dffb24.spawnpoints) {
            spawndata = {
              #origin: (point.x, point.y, point.z), #variant: var_90ea7cee64ab71ca.activitydefinition
            };
            spawnpoints[spawnpoints.size] = spawndata;
          }

          break;
        }
      }

      break;
    default:
      assertmsg("<dev string:x282>");
      break;
  }

  level.var_a927e71b58c1041c.spawnpoints[label] = spawnpoints;
  return level.var_a927e71b58c1041c.spawnpoints[label];
}

function private function_a8e5d27512ee04d8(points, var_90ea7cee64ab71ca) {
  var_b87198c2dd7ccf8b = [];

  foreach(spawndata in points) {
    point = spawndata.origin;
    var_712289f34051dcc2 = 1;

    foreach(var_f00874caec9493e0 in var_90ea7cee64ab71ca.spawnpointconstraints) {
      throttle::function_793863e476bf1524(level.var_a927e71b58c1041c.var_d696f34356a799b3);
      constraint = var_f00874caec9493e0.variant_object;

      switch (constraint.var_61923655c4aeef2) {
        case #"hash_75aec332f90089a8":
          var_6cfbf3440852b83f = function_d8b2088f0e9d8c03(point, constraint.var_14b8c08b89dfa263, var_90ea7cee64ab71ca.activitydefinition);

          if(!var_6cfbf3440852b83f) {
            break;
          }

          origin = activity_instance_common::function_776ee11e7acc64a5(var_6cfbf3440852b83f);
          function_8d2a17daae98575f("Comparing " + point + "(" + spawndata.variant + ") to " + origin + " (" + var_6cfbf3440852b83f.varianttag + ") Distance Squared: " + distance2dsquared(point, origin));
          withinradius = distance2dsquared(point, origin) < constraint.radius * constraint.radius;

          if(withinradius) {
            var_712289f34051dcc2 = 0;
            function_8d2a17daae98575f("Rejecting Spawn point because it's within " + constraint.radius + " of an activity of the same " + constraint.var_14b8c08b89dfa263);
          }

          break;
        case #"hash_77654e48abe45e6":
          var_6cfbf3440852b83f = function_ca062399c8c075ba(point, "Type", constraint.activitytype);

          if(!var_6cfbf3440852b83f) {
            break;
          }

          origin = activity_instance_common::function_776ee11e7acc64a5(var_6cfbf3440852b83f);
          withinradius = distance2dsquared(point, origin) < constraint.radius * constraint.radius;

          if(withinradius != constraint.behavior == "Within") {
            var_712289f34051dcc2 = 0;
            function_8d2a17daae98575f("Rejecting Spawn point because it's not " + constraint.behavior + " " + constraint.radius + " of an activity of type " + constraint.activitytype);
          }

          break;
        case #"hash_e982696c842e4362":
          var_171501653d192328 = br_circle::function_6bf5d4e680297398(point) || br_circle_util::function_4c6afbf2b757376a(point, 1);

          if(var_171501653d192328 != constraint.gasbehavior == "Within") {
            var_712289f34051dcc2 = 0;
            function_8d2a17daae98575f("Rejecting Spawn point because it's " + constraint.behavior + " gas");
          }

          break;
        case #"hash_bbf9b1bee5b517a9":
          var_58c6f769655e8f23 = constraint.var_6b5aa87b06572bdf ? level.br_circle.circleindex + 1 : constraint.var_58c6f769655e8f23;

          if(var_58c6f769655e8f23 >= level.br_level.br_circlecenters.size) {
            var_712289f34051dcc2 = 0;
            function_8d2a17daae98575f("Rejecting Spawn point because there isn't a circle " + constraint.var_58c6f769655e8f23);
            break;
          }

          circleorigin = level.br_level.br_circlecenters[var_58c6f769655e8f23];
          circleradius = level.br_level.br_circleradii[var_58c6f769655e8f23] * constraint.var_917f09dc83a22978;
          var_c9a97794ca0d49c7 = utility::ispointinsidecircle(point, circleorigin, circleradius);

          if(var_c9a97794ca0d49c7 != constraint.behavior == "Within") {
            var_712289f34051dcc2 = 0;
            function_8d2a17daae98575f("Rejecting Spawn point because it's not " + constraint.behavior + " circle " + var_58c6f769655e8f23 + " with scalar " + constraint.var_917f09dc83a22978 + " (radius: " + circleradius + ")");
          }

          break;
        default:
          assertmsg("<dev string:x2a6>" + constraint.var_61923655c4aeef2);
          break;
      }

      if(!var_712289f34051dcc2) {
        break;
      }
    }

    if(var_712289f34051dcc2) {
      var_b87198c2dd7ccf8b[var_b87198c2dd7ccf8b.size] = spawndata;
    }
  }

  function_aaeacb1b499e9ce5("Filtered out " + points.size - var_b87198c2dd7ccf8b.size + " spawnpoints. Found " + var_b87198c2dd7ccf8b.size + " valid spawnpoints for " + function_ccc4c48350d921bd(var_90ea7cee64ab71ca.activitydefinition));
  return var_b87198c2dd7ccf8b;
}

function private function_f682f2fa453fbedb(activity_instance, params) {
  switch (params.var_14b8c08b89dfa263) {
    case #"hash_f3f770333d8988b1":
      var_efc50089ccd51428 = activity_instance_common::getactivitycategory(activity_instance);
      var_2db5a4f57ea02996 = function_b5b149bf81dc33a1(params.var_80a14b6e152d89b);
      return issubstr(var_efc50089ccd51428, var_2db5a4f57ea02996);
    case #"hash_8c41dd300ada028d":
      var_efc50089ccd51428 = activity_instance_common::getactivitytype(activity_instance);
      var_2db5a4f57ea02996 = function_ccc4c48350d921bd(params.var_80a14b6e152d89b);
      return issubstr(var_efc50089ccd51428, var_2db5a4f57ea02996);
    default:
      assertmsg("<dev string:x2c7>");
      return 0;
  }
}

function private function_7850ddfd95a76162(activity_instance, params) {
  switch (params.var_14b8c08b89dfa263) {
    case #"hash_f3f770333d8988b1":
      var_efc50089ccd51428 = activity_instance_common::getactivitycategory(activity_instance);
      return issubstr(var_efc50089ccd51428, params.var_2db5a4f57ea02996);
    case #"hash_8c41dd300ada028d":
      var_efc50089ccd51428 = activity_instance_common::getactivitytype(activity_instance);
      return issubstr(var_efc50089ccd51428, params.var_2db5a4f57ea02996);
    default:
      assertmsg("<dev string:x2c7>");
      return 0;
  }
}

function function_6d116875d23c858d(activity_instance, params) {
  return !function_f72295ae20829456(activity_instance, params);
}

function private function_f72295ae20829456(activity_instance, params) {
  return activity_instance.type == params;
}

function function_3427727590420365(activity_instance, params) {
  foreach(state in params) {
    if(activity_instance_common::getactivitystate(activity_instance) == state) {
      return true;
    }
  }

  return false;
}

function private function_84caae2951bb6bbd(origin, type) {
  conditions = spawnStruct();
  conditions conditional_container::function_3c3be461141746c0();
  conditional_container::addcondition(conditions, &function_f72295ae20829456, type);
  conditional_container::addcondition(conditions, &function_3427727590420365, ["Active", "Idle"]);
  return activity_common::function_3eba33db536a1da6(origin, undefined, conditions);
}

function private function_d8b2088f0e9d8c03(origin, var_14b8c08b89dfa263, var_80a14b6e152d89b) {
  conditions = spawnStruct();
  conditions conditional_container::function_3c3be461141746c0();
  conditional_container::addcondition(conditions, &function_f682f2fa453fbedb, {
    #var_80a14b6e152d89b: var_80a14b6e152d89b, #var_14b8c08b89dfa263: var_14b8c08b89dfa263
  });
  return activity_common::function_3eba33db536a1da6(origin, undefined, conditions);
}

function private function_ca062399c8c075ba(origin, var_14b8c08b89dfa263, var_2db5a4f57ea02996) {
  conditions = spawnStruct();
  conditions conditional_container::function_3c3be461141746c0();
  conditional_container::addcondition(conditions, &function_7850ddfd95a76162, {
    #var_2db5a4f57ea02996: var_2db5a4f57ea02996, #var_14b8c08b89dfa263: var_14b8c08b89dfa263
  });
  return activity_common::function_3eba33db536a1da6(origin, undefined, conditions);
}

function private function_b4dbd0ca48c66b61(points, var_4b1441e2d904bcb0) {
  switch (var_4b1441e2d904bcb0) {
    case #"hash_d950ebd1da4d0aa2":
      return utility::array_random(points);
    case #"hash_675d2f3f8dd1d4ea":
      bestpoint = undefined;

      foreach(point in points) {
        var_93c34c7ba3f30f52 = getplayerinfluenceatposition(point.origin, 1);

        if(!isDefined(bestpoint) || var_93c34c7ba3f30f52 > getplayerinfluenceatposition(bestpoint.origin, 1)) {
          bestpoint = point;
        }
      }

      return bestpoint;
    case #"hash_c18bad81243ce9f3":
      bestpoint = undefined;
      var_dd2c1f52fb6bb31e = undefined;
      circleorigin = level.br_level.br_circlecenters[level.br_circle.circleindex + 2];
      circleradius = level.br_level.br_circleradii[level.br_circle.circleindex + 2];
      var_382bc386bb9347e7 = 13500;
      var_94617d585d8395d0 = 20250000;
      var_f5c0b6c651c57846 = throttle::throttle_initialize_gate("cradle_gas_spawn_selection");

      foreach(point in points) {
        throttle::function_793863e476bf1524(var_f5c0b6c651c57846);
        function_8d2a17daae98575f("CradleGas Evaluating point " + point.origin);

        if(!isDefined(bestpoint)) {
          bestpoint = point;
          var_dd2c1f52fb6bb31e = getplayersinradius(point.origin, var_382bc386bb9347e7).size;
          var_57d1078bf9939e45 = utility::ispointinsidecircle(bestpoint.origin, circleorigin, circleradius);
          function_8d2a17daae98575f("CradleGas Initial Best Point set to " + point.origin);
          continue;
        }

        var_c9a97794ca0d49c7 = utility::ispointinsidecircle(point.origin, circleorigin, circleradius);

        if(!var_57d1078bf9939e45 && var_c9a97794ca0d49c7) {
          bestpoint = point;
          var_dd2c1f52fb6bb31e = getplayersinradius(point.origin, var_382bc386bb9347e7).size;
          var_57d1078bf9939e45 = var_c9a97794ca0d49c7;
          function_8d2a17daae98575f("CradleGas New Best Point set to " + point.origin + " (inside circle)");
          continue;
        }

        if(var_57d1078bf9939e45 && !var_c9a97794ca0d49c7) {
          function_8d2a17daae98575f("CradleGas Skipping point " + point.origin + " because best point is already inside circle.");
          continue;
        }

        players = getplayersinradius(point.origin, var_382bc386bb9347e7);
        var_60bad15914781484 = 0;

        foreach(player in players) {
          if(distancesquared(player.origin, point.origin) < var_94617d585d8395d0) {
            var_60bad15914781484 = 1;
            break;
          }
        }

        if(var_60bad15914781484) {
          function_8d2a17daae98575f("CradleGas Skipping point " + point.origin + " because it overlaps players.");
          continue;
        }

        playercount = players.size;

        if(playercount > var_dd2c1f52fb6bb31e) {
          bestpoint = point;
          var_dd2c1f52fb6bb31e = playercount;
          var_57d1078bf9939e45 = var_c9a97794ca0d49c7;
          function_8d2a17daae98575f("CradleGas New Best Point set to " + point.origin + " with player count " + playercount);
        }
      }

      function_aaeacb1b499e9ce5("CradleGas Selected Spawn Point at " + bestpoint.origin + " with player count of " + var_dd2c1f52fb6bb31e);
      throttle::throttle_destroy(var_f5c0b6c651c57846);
      return bestpoint;
    case #"hash_16e4c63ecf5fd28e":
      bestpoint = undefined;

      foreach(point in points) {
        var_93c34c7ba3f30f52 = getplayerinfluenceatposition(point.origin, 1);

        if(!isDefined(bestpoint) || var_93c34c7ba3f30f52 < getplayerinfluenceatposition(bestpoint.origin, 1)) {
          bestpoint = point;
        }
      }

      return bestpoint;
    default:
      assertmsg("<dev string:x2dc>");
      break;
  }
}

function private function_16dc71100da28044(params) {
  if(randomfloat(1) > params.spawnchance) {
    function_aaeacb1b499e9ce5("Spawning no activities because of spawn chance.");
    return;
  }

  thread function_886e7ee567ae912d(params);
}

function private function_886e7ee567ae912d(params) {
  level endon(#"hash_61e935b878210dac");

  throttle = throttle::throttle_initialize_gate("activity_spawn_per_frame", level.var_a927e71b58c1041c.var_af31955b6c9dfb64);

  for(i = 0; i < params.spawncount; i++) {
    throttle::function_793863e476bf1524(throttle);
    totalweight = 0;
    weights = [];
    var_9e846fb7dabc3bb5 = [];
    var_b99336ee1ed60634 = [];
    var_c0c13a2ba9ba2b75 = [];
    var_925814b5339fc58c = [];

    foreach(entry in params.schedule.var_a9dfc10a29865ad2) {
      if(function_d40b3aa8f34f046b(entry)) {
        function_aaeacb1b499e9ce5("Excluding activity " + entry.activitydefinition + " because of Exclusion Conditions.");
        continue;
      }

      spawnpoints = function_df5dfb8dc4edbfd8(entry, params.schedule.label);

      if(spawnpoints.size == 0) {
        function_aaeacb1b499e9ce5("Excluding activity " + entry.activitydefinition + " because no valid spawn points exist.");
        continue;
      }

      var_f1b193699556675f = function_a8e5d27512ee04d8(spawnpoints, entry);

      if(var_f1b193699556675f.size == 0) {
        function_aaeacb1b499e9ce5("Excluding activity " + entry.activitydefinition + " because all valid spawn points were filtered out.");
        continue;
      }

      spawnpoint = function_b4dbd0ca48c66b61(var_f1b193699556675f, entry.spawnselection);
      totalweight += entry.weight;
      weights[weights.size] = entry.weight;
      var_9e846fb7dabc3bb5[var_9e846fb7dabc3bb5.size] = entry.activitydefinition;
      var_b99336ee1ed60634[var_b99336ee1ed60634.size] = function_f857607443561e10(entry);
      var_c0c13a2ba9ba2b75[var_c0c13a2ba9ba2b75.size] = function_9546e862ccc51c79(entry).var_6cb90bd34d18aa5b;
      var_925814b5339fc58c[var_925814b5339fc58c.size] = spawnpoint;

      foreach(point in spawnpoints) {
        if(point.origin == spawnpoint.origin) {
          point.used = 1;
          break;
        }
      }
    }

    if(totalweight == 0) {
      function_aaeacb1b499e9ce5("No activities were valid - skipping spawn action.");
      return;
    }

    roll = randomintrange(0, totalweight);
    var_e171a4aa39610933 = undefined;

    for(j = 0; j < weights.size; j++) {
      roll -= weights[j];

      if(roll < 0) {
        var_e171a4aa39610933 = j;
        function_aaeacb1b499e9ce5("Chose activity: " + var_9e846fb7dabc3bb5[var_e171a4aa39610933]);
        break;
      }
    }

    if(!isDefined(var_e171a4aa39610933)) {
      assertmsg("<dev string:x2fa>");
    }

    varianttag = var_9e846fb7dabc3bb5[var_e171a4aa39610933];
    type = function_ccc4c48350d921bd(varianttag);

    if(!isDefined(level.var_a927e71b58c1041c.var_243f162dc6e624e1[type])) {
      level.var_a927e71b58c1041c.var_243f162dc6e624e1[type] = 0;
    }

    level.var_a927e71b58c1041c.var_243f162dc6e624e1[type]++;

    if(var_c0c13a2ba9ba2b75[var_e171a4aa39610933] == "MapPlacedVariants" || var_c0c13a2ba9ba2b75[var_e171a4aa39610933] == "ReferenceStructs") {
      varianttag = var_925814b5339fc58c[var_e171a4aa39610933].variant;
    }

    activityinstance = activity_instance_common::function_9b387cb1af0d5b4b(varianttag, var_925814b5339fc58c[var_e171a4aa39610933].origin, {
      #angles: var_925814b5339fc58c[var_e171a4aa39610933].angles, #var_1bc4d8c45cb4b6e3: var_9e846fb7dabc3bb5[var_e171a4aa39610933]
    });
    level.var_a927e71b58c1041c.var_da8376c609ab3c58[params.schedule.label].var_34683e7f9fceb34f[level.var_a927e71b58c1041c.var_da8376c609ab3c58[params.schedule.label].var_34683e7f9fceb34f.size] = activityinstance;
    function_5e13d492785dd2d7(var_b99336ee1ed60634[var_e171a4aa39610933], activityinstance);
    function_3967769b9010c430(activityinstance, level.var_a927e71b58c1041c.var_da8376c609ab3c58[params.schedule.label].var_bca85c4d3968d00a);
    function_aaeacb1b499e9ce5("Spawned Activity " + i + 1 + " of " + params.spawncount + " " + varianttag + " at " + var_925814b5339fc58c[var_e171a4aa39610933].origin);
    var_414a1927f176f869 = randomfloatrange(params.var_6bfa3cd2a96e7771 ?? 0, params.var_91c4f45e9676ec0b ?? 0);
    function_aaeacb1b499e9ce5("Waiting for random stagger: " + var_414a1927f176f869 + " seconds");
    wait var_414a1927f176f869;
  }

  throttle::throttle_destroy(throttle);
}

function private function_3967769b9010c430(activityinstance, var_bca85c4d3968d00a) {
  if(var_bca85c4d3968d00a["EntersGas"]) {
    thread function_c7e1a1f23fede696(activityinstance, var_bca85c4d3968d00a["EntersGas"], 1, 1);
  }

  if(var_bca85c4d3968d00a["LeavesGas"]) {
    thread function_c7e1a1f23fede696(activityinstance, var_bca85c4d3968d00a["LeavesGas"], 0, 1);
  }

  if(var_bca85c4d3968d00a["EntersCircleGas"]) {
    thread function_c7e1a1f23fede696(activityinstance, var_bca85c4d3968d00a["EntersCircleGas"], 1, 0);
  }

  if(var_bca85c4d3968d00a["LeavesCircleGas"]) {
    thread function_c7e1a1f23fede696(activityinstance, var_bca85c4d3968d00a["LeavesCircleGas"], 0, 0);
  }
}

function private function_c7e1a1f23fede696(activityinstance, var_bca85c4d3968d00a, var_1e9a3e7dcf47b0bb, var_3ff7c16e0b69edb9) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");

  while(true) {
    point = activity_instance_common::function_776ee11e7acc64a5(activityinstance);
    var_171501653d192328 = br_circle::function_6bf5d4e680297398(point);

    if(var_3ff7c16e0b69edb9) {
      var_171501653d192328 = var_171501653d192328 || br_circle_util::function_4c6afbf2b757376a(point, 1);
    }

    if(var_1e9a3e7dcf47b0bb == var_171501653d192328) {
      function_5f158e489306628(var_bca85c4d3968d00a, activityinstance);
      return;
    }

    wait level.var_a927e71b58c1041c.var_cdcb86918ef004a4;
  }
}

function private function_b7e99426cd1629f3(params) {
  activitylist = params.schedule.var_34683e7f9fceb34f;
  function_aaeacb1b499e9ce5("Scheduler notifying all activities from schedule " + params.schedule.label + " with " + params.notifyname);

  foreach(activity in activitylist) {
    activity notify(params.notifyname);
  }
}

function private function_8438aa7c5011b57f(params) {
  activitylist = level.activities.instances;
  function_aaeacb1b499e9ce5("Scheduler notifying all activities of type " + params.activitytype + " with " + params.notifyname);

  foreach(activity in activitylist) {
    if(issubstr(activity_instance_common::getactivitytype(activity), params.activitytype)) {
      activity notify(params.notifyname);
    }
  }
}

function private function_2eb18c4f5c9fc19(params, activityinstance) {
  if(!activityinstance) {
    assertmsg("<dev string:x31d>");
  }

  activityinstance notify(params.notifyname);
}

function private function_75738fc8ac6c52a3(params) {
  function_aaeacb1b499e9ce5("Scheduler cleaning up activities from schedule " + params.schedule.label);
  var_953429a7a0c24b12 = level.var_a927e71b58c1041c.var_da8376c609ab3c58[params.schedule.label].var_34683e7f9fceb34f;

  for(i = 0; i < var_953429a7a0c24b12.size - params.mincount; i++) {
    activity_instance_common::function_9aeeabe50fc9cc3e(var_953429a7a0c24b12[i]);
  }
}

function private function_dcfb24ab41438f09(params, activityinstance) {
  if(!activityinstance) {
    assertmsg("<dev string:x35e>");
  }

  function_aaeacb1b499e9ce5("Scheduler cleaning up activity " + activityinstance.varianttag + ":" + activityinstance.id);
  activity_instance_common::function_9aeeabe50fc9cc3e(activityinstance);
}

function private function_faee9e8392928da3() {
  self notify(#"hash_999d32247500996c");
  self endon(#"hash_999d32247500996c");
  level endon(#"game_ended");
  level childthread function_1491cb550ce543();
  level childthread function_a5b4dc2499bba0c0("br_circle_set", level.var_a927e71b58c1041c.var_4837208fea8dac3d["CircleSet"]);
  level childthread function_a5b4dc2499bba0c0("br_circle_started", level.var_a927e71b58c1041c.var_4837208fea8dac3d["CircleBeginClose"]);
  level childthread function_a5b4dc2499bba0c0("br_circle_closed", level.var_a927e71b58c1041c.var_4837208fea8dac3d["CircleClosed"]);
  level childthread function_a54b097c9921c2c1();
  level childthread function_f9e8ab5d63547d07();
}

function private function_1491cb550ce543() {
  if(getdvarint(@ "hash_330aada25d5aa8ab", 0)) {
    return;
  }

  flags::function_2f3408423ccc9b2e("prematch_cleanup_done");
  function_aaeacb1b499e9ce5("Scheduler firing events for match start!");
  function_5f158e489306628(level.var_a927e71b58c1041c.var_8643c71f53626b60);
}

function private function_a5b4dc2499bba0c0(notifyname, var_b78274135341ba9d) {
  while(true) {
    level waittill(notifyname);
    function_aaeacb1b499e9ce5("Scheduler firing for circle index " + level.br_circle.circleindex + " " + notifyname);
    function_5f158e489306628(var_b78274135341ba9d["" + level.br_circle.circleindex]);
  }
}

function private function_b1d1d9bb11960e25(timewaited, var_b6653e90285a9eb2) {
  besttime = undefined;

  foreach(timer, actions in var_b6653e90285a9eb2) {
    floattime = float(timer);

    if(floattime < timewaited + 0.001) {
      continue;
    }

    if(!isDefined(besttime) || floattime < besttime) {
      besttime = floattime;
    }
  }

  return besttime;
}

function private function_e3e971166731c0ca(var_733790371248277f) {
  switch (var_733790371248277f) {
    case #"hash_cf939cfe79a5c027":
      level waittill(#"prematch_fade_done");
      break;
    case #"hash_d2aba1b4c847a6b8":
      flags::function_2f3408423ccc9b2e("br_ready_to_jump");
      break;
    default:
      assertmsg("<dev string:x39c>");
      break;
  }

  function_aaeacb1b499e9ce5("Began executing timer events for: " + var_733790371248277f);
  timewaited = 0;

  for(i = 0; i < level.var_a927e71b58c1041c.var_b6653e90285a9eb2[var_733790371248277f].size; i++) {
    nexttime = function_b1d1d9bb11960e25(timewaited, level.var_a927e71b58c1041c.var_b6653e90285a9eb2[var_733790371248277f]);

    if(!isDefined(nexttime)) {
      assertmsg("<dev string:x3b6>");
    }

    wait nexttime - timewaited;
    timewaited = float(nexttime);
    function_aaeacb1b499e9ce5("Executing events for " + var_733790371248277f + " + " + timewaited);
    function_5f158e489306628(level.var_a927e71b58c1041c.var_b6653e90285a9eb2[var_733790371248277f][nexttime + ""]);
  }
}

function private function_a54b097c9921c2c1() {
  childthread function_e3e971166731c0ca("prematch_fade_done");
  childthread function_e3e971166731c0ca("br_ready_to_jump");
}

function private function_f9e8ab5d63547d07() {
  foreach(notifyname, action in level.var_a927e71b58c1041c.var_1a1f1cd42b9efe54) {
    childthread function_c76c51a9aa6eae51(notifyname, action);
  }
}

function private function_c76c51a9aa6eae51(notifyname, actions) {
  self waittill(notifyname);
  function_aaeacb1b499e9ce5("Scheduler firing events for " + notifyname);
  function_5f158e489306628(actions);
}

function private function_5f158e489306628(actions, extradata) {
  level endon(#"hash_61e935b878210dac");

  foreach(action in actions) {
    throttle::function_793863e476bf1524(level.var_a927e71b58c1041c.var_c8113077425d5dc3);

    if(extradata) {
      utility::delaythread(action.params.delay, action.function, action.params, extradata);
      continue;
    }

    utility::delaythread(action.params.delay, action.function, action.params);
  }
}

function private function_aaeacb1b499e9ce5(string) {
  logstring("[BR Activity Scheduler] " + string);
}

function private function_8d2a17daae98575f(string) {
  if(getdvarint(@ "hash_17dbc23923fb8c44", 0) == 1) {
    logstring("[BR Activity Scheduler] " + string);
  }
}

function private function_e305524af521b5f8() {
  foreach(name, pool in level.var_a927e71b58c1041c.resources) {
    logstring("[BR Activity Scheduler] Pool Name: " + name + " Capacity: " + pool.capacity);
    usage = 0;

    foreach(var_d0a63f543b15d2c in pool.var_5f373363df1057ed) {
      logstring("[BR Activity Scheduler] Activity ID: " + var_d0a63f543b15d2c.activityinstanceid + " Count: " + var_d0a63f543b15d2c.count);
      usage += var_d0a63f543b15d2c.count;
    }

    logstring("[BR Activity Scheduler] Total Usage: " + usage);
  }
}

function private function_da8e475342a8d1e(params) {
  action = level.var_a927e71b58c1041c.var_4837208fea8dac3d[params[0]][params[1]][int(params[2])];
  utility::delaythread(action.params.delay, action.function, action.params);
}

function private function_55097a295e68c1a8(circleevent) {
  foreach(circleindex, var_b9d05dca1ff31780 in level.var_a927e71b58c1041c.var_4837208fea8dac3d[circleevent]) {
    foreach(actionindex, action in var_b9d05dca1ff31780) {
      var_699de4c95afbf0cc = int(circleindex) + 1;
      devgui::function_cd4e263c1f3018ae("<dev string:x3d9>" + action.var_5868d186373af428 + "<dev string:x3e4>" + var_699de4c95afbf0cc + "<dev string:x3ed>" + action.debugname, "<dev string:x3f3>" + circleevent + "<dev string:x40b>" + circleindex + "<dev string:x40b>" + actionindex, &function_da8e475342a8d1e);
    }
  }
}

function private function_5aa98c4a1271a479(params) {
  action = level.var_a927e71b58c1041c.var_8643c71f53626b60[int(params[0])];
  utility::delaythread(action.params.delay, action.function, action.params);
}

function private function_e709e227bca6d42d() {
  foreach(actionindex, action in level.var_a927e71b58c1041c.var_8643c71f53626b60) {
    devgui::function_cd4e263c1f3018ae("<dev string:x3d9>" + action.var_5868d186373af428 + "<dev string:x40d>" + action.debugname, "<dev string:x41b>" + actionindex, &function_5aa98c4a1271a479);
  }
}

function private function_d9d1ff53f73a38cf() {
  foreach(schedule in level.var_a927e71b58c1041c.var_da8376c609ab3c58) {
    devgui::function_cd4e263c1f3018ae("<dev string:x3d9>" + schedule.schedule.label + "<dev string:x437>", "<dev string:x449>" + schedule.schedule.label, &function_f376b5d1e109ff30);
    devgui::function_cd4e263c1f3018ae("<dev string:x3d9>" + schedule.schedule.label + "<dev string:x458>", "<dev string:x479>" + schedule.schedule.label, &function_4355dd700bac01a0);
  }
}

function private function_4355dd700bac01a0(params) {
  if(!level.var_a927e71b58c1041c.var_50b0dd2f17f344fc[params[0]]) {
    level.var_a927e71b58c1041c.var_50b0dd2f17f344fc[params[0]] = 1;
    return;
  }

  level.var_a927e71b58c1041c.var_50b0dd2f17f344fc[params[0]] = undefined;
}

function private function_f376b5d1e109ff30(params) {
  level notify(#"hash_bff2af8120fe74dd");

  if(!isDefined(level.var_a927e71b58c1041c.spawnpoints[params[0]])) {
    println("<dev string:x496>" + params[0] + "<dev string:x4bf>");
    function_df5dfb8dc4edbfd8(level.var_a927e71b58c1041c.var_da8376c609ab3c58[params[0]].schedule.var_a9dfc10a29865ad2[0], level.var_a927e71b58c1041c.var_da8376c609ab3c58[params[0]].schedule.label);
  }

  foreach(spawn in level.var_a927e71b58c1041c.spawnpoints[params[0]]) {
    if(spawn.used) {
      function_64af1e327012c3fb(spawn.variant, spawn.origin, spawn.angles, "<dev string:x548>", level.var_a927e71b58c1041c.var_50b0dd2f17f344fc[params[0]]);
      continue;
    }

    function_64af1e327012c3fb(spawn.variant, spawn.origin, spawn.angles, "<dev string:x54e>", level.var_a927e71b58c1041c.var_50b0dd2f17f344fc[params[0]]);
  }
}

function private function_64af1e327012c3fb(text, origin, angles, coloroverride, var_4b870aee71b36431) {
  switch (coloroverride) {
    case #"hash_883ff07272b4f9c":
      color = (0, 1, 0);
      questcircle = "<dev string:x552>";
      break;
    case #"hash_97430f6c58e61cbc":
    default:
      color = (1, 0, 0);
      questcircle = "<dev string:x562>";
      break;
  }

  forward = anglesToForward(angles ?? (0, 0, 0));
  timesec = getdvarint(@ "hash_67d5df901321f3d5", 600);
  timeframes = int(timesec / level.framedurationseconds);
  thread function_62a0da817d4c56f4(text, origin, color, timeframes);
  ray = origin + (0, 0, 20000);
  forwardpos = origin + forward * 75;
  thread utility::draw_line_for_time(origin, ray, color[0], color[1], color[2], timesec, "<dev string:x574>");
  thread function_97281f569ff975da(origin, forwardpos, color, timesec);

  if(!var_4b870aee71b36431) {
    thread function_b42f365dd49ec568(questcircle, origin[0], origin[1], 400, self, timesec);
  }
}

function private function_97281f569ff975da(origin, forwardpos, color, time) {
  level endon(#"hash_bff2af8120fe74dd");
  endtime = gettime() + time * 1000;

  while(gettime() < endtime) {
    utility::draw_arrow(origin, forwardpos, color);
    waitframe();
  }
}

function private function_62a0da817d4c56f4(text, origin, color, timeframes) {
  level endon(#"hash_bff2af8120fe74dd");

  while(timeframes > 0) {
    print3d(origin, text, color, 1, 10, 10, 1);
    timeframes -= 10;
    timesec = 10 * level.framedurationseconds;
    wait timesec;
  }
}

function private function_b42f365dd49ec568(id, x, y, radius, owner, time) {
  wait 1;
  mapcircle = spawnquestcircle(id, x, y, radius, self);
  mapcircle show();
  level utility::waittill_any_timeout(time, "<dev string:x574>");
  mapcircle delete();
}

function private function_c686343cfb8bbcab(params) {
  var_b9d05dca1ff31780 = level.var_a927e71b58c1041c.var_b6653e90285a9eb2[params[0]][params[1]];

  foreach(action in var_b9d05dca1ff31780) {
    utility::delaythread(action.params.delay, action.function, action.params);
  }
}

function private function_54be2e0c8a101a7d(timertype) {
  foreach(actionindex, var_b9d05dca1ff31780 in level.var_a927e71b58c1041c.var_b6653e90285a9eb2[timertype]) {
    foreach(action in var_b9d05dca1ff31780) {
      devgui::function_cd4e263c1f3018ae("<dev string:x3d9>" + action.var_5868d186373af428 + "<dev string:x586>" + timertype + "<dev string:x58e>" + int(actionindex) + "<dev string:x592>" + action.debugname, "<dev string:x595>" + timertype + "<dev string:x40b>" + actionindex, &function_c686343cfb8bbcab);
    }
  }
}

function private function_11f5dca33e3446ad() {
  devgui::function_9082edeb5db93280("<dev string:x5ac>");
  devgui::function_eaac4ba4b3caf621("<dev string:x5c3>", @ "hash_684e4cd9ea43ba8d");
  devgui::function_eaac4ba4b3caf621("<dev string:x5e7>", @ "hash_330aada25d5aa8ab");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x60c>", "<dev string:x620>", &function_e305524af521b5f8);
  function_e709e227bca6d42d();
  function_d9d1ff53f73a38cf();
  function_55097a295e68c1a8("<dev string:x639>");
  function_55097a295e68c1a8("<dev string:x646>");
  function_55097a295e68c1a8("<dev string:x650>");
  function_54be2e0c8a101a7d("<dev string:x661>");
  function_54be2e0c8a101a7d("<dev string:x674>");
  devgui::function_77df7fe7dd273e10();
}

# /