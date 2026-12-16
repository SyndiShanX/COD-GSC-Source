/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6187721eaae1fecb.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\operator;
#using scripts\mp\playerachievements;

#namespace namespace_ba85a2679db00eae;

function autoexec function_fece30de29d145a7() {
  utility::registersharedfunc(#"seasonalevents", #"init", &init);
  utility::registersharedfunc(#"seasonalevents", #"hash_9ac2b9e8f2f956fc", &function_2a5243859d5a7917);
  utility::registersharedfunc(#"seasonalevents", #"hash_b7f17adcf8b16e89", &function_dbcd2af4c9b3e742);
  utility::registersharedfunc(#"seasonalevents", #"hash_8e0285feedbf6bcf", &function_748c3b7fe3d362fe);
  utility::registersharedfunc(#"seasonalevents", #"hash_b798047a7a76866f", &function_8dbb04cc287ad6a);
}

function private on_player_connect(params) {
  function_68a660b5c5f6b501();
  function_1dd25d53f67fa11f();

  if(level.var_267cd48e4d3a2bc1 && isDefined(level.var_eef8279a8f0bd513)) {
    currenttime = function_a88ec804d23ea62();

    foreach(event in level.var_eef8279a8f0bd513) {
      var_7f50f4c2410a875c = function_d2e4ad256ce3861a(currenttime, event.starttime, event.endtime);

      if(event.var_7ccebe94c50ff4c8 != var_7f50f4c2410a875c) {
        event.var_7ccebe94c50ff4c8 = var_7f50f4c2410a875c;
        println("<dev string:x24>" + (level.var_b04ccf08e93f813 ?? 0) + "<dev string:x4e>" + event.dvarsuffix + "<dev string:x73>" + event.var_7ccebe94c50ff4c8);
      }
    }
  }
}

function private function_5394ebc0c703ea17(var_844499143bc349f6, dvarsuffix) {
  return hashcat(@ "hash_88ee7db03151b840", var_844499143bc349f6, "_", dvarsuffix);
}

function private function_6e56a70463e4347b(i) {
  return i + 1;
}

function private function_d2e4ad256ce3861a(currenttime, starttime, endtime) {
  return currenttime >= starttime && currenttime < endtime;
}

function private function_a88ec804d23ea62() {
  var_42c03680eb636de = getsystemtime();
  currenttime = var_42c03680eb636de;

  if(level.var_267cd48e4d3a2bc1) {
    currenttime = var_42c03680eb636de + function_abfe5010d7e3f1e1();
  }

  return currenttime;
}

function private function_68a660b5c5f6b501() {
  if(getdvarint(@ "hash_2fba87a13d2a72f2") && level.gametypebundle.var_4691e4f847f109a5) {
    var_e9cd3abec0f61e9e = getdvarint(@ "hash_4848accb7f9d6b3", -1);

    if(var_e9cd3abec0f61e9e >= 0) {
      setomnvar("<dev string:x92>", var_e9cd3abec0f61e9e);
      return;
    }

    currenttime = function_a88ec804d23ea62();

    foreach(var_db81fbe24fb2471, event in level.var_eef8279a8f0bd513) {
      if(!function_d2e4ad256ce3861a(currenttime, event.starttime, event.endtime)) {
        continue;
      }

      if(isDefined(event.var_81a3796e444a157a)) {
        setomnvar("ui_winners_circle_event", var_db81fbe24fb2471);
        return;
      }
    }

    setomnvar("ui_winners_circle_event", -1);
  }
}

function private function_1dd25d53f67fa11f() {
  currenttime = function_a88ec804d23ea62();

  foreach(event in level.var_eef8279a8f0bd513) {
    if(!function_d2e4ad256ce3861a(currenttime, event.starttime, event.endtime)) {
      continue;
    }

    if(event.var_fdaefb9e7a243564) {
      playerachievements::getstate(self, event.var_fdaefb9e7a243564);
    }
  }
}

function private function_de0447cf9e2376fa() {
  if(isDefined(level.var_eef8279a8f0bd513)) {
    return;
  }

  var_60a23c7dd9d524f = level.projectbundle.var_465061fbebcd06fb;
  var_32f121465ee6eeb7 = isDefined(var_60a23c7dd9d524f) ? getscriptbundle(var_60a23c7dd9d524f) : undefined;

  if(!isDefined(var_32f121465ee6eeb7)) {
    return;
  }

  level.var_267cd48e4d3a2bc1 = getdvarint(@ "hash_dec5cd614ac064d", 0) && !level.leagueplaymatch && !level.var_309e3d9dac389de6;
  var_eef8279a8f0bd513 = [];
  var_2e505f49537f4ff2 = undefined;

  if(getdvarint(@ "hash_1286ccb2658d4dbb", 0)) {
    var_2e505f49537f4ff2 = getscriptbundle(var_32f121465ee6eeb7.testeventlist);
  } else {
    var_2e505f49537f4ff2 = getscriptbundle(var_32f121465ee6eeb7.eventlist);
  }

  level.var_bb60ec50aed6acb1 = 0;
  currenttime = function_a88ec804d23ea62();

  if(isDefined(var_2e505f49537f4ff2)) {
    foreach(assetref in var_2e505f49537f4ff2.events) {
      if(!isDefined(assetref.eventdata)) {
        continue;
      }

      bundledata = getscriptbundle(assetref.eventdata);

      if(!isDefined(bundledata)) {
        continue;
      }

      eventDisabled = getdvarint(function_5394ebc0c703ea17("eventDisabled", bundledata.dvarsuffix));

      if(eventDisabled) {
        continue;
      }

      starttime = getDvar(function_5394ebc0c703ea17("startTime", bundledata.dvarsuffix), bundledata.starttime);
      endtime = getDvar(function_5394ebc0c703ea17("endTime", bundledata.dvarsuffix), bundledata.endtime);
      starttime = starttime ? int(starttime) : 0;
      endtime = endtime ? int(endtime) : 9000000000;
      var_7ccebe94c50ff4c8 = function_d2e4ad256ce3861a(currenttime, starttime, endtime);
      killdropconfig = bundledata.template == "MYSTERY_BOX" ? bundledata.templatedata.mysteryboxdata.killdropconfig : bundledata.templatedata.var_6d758f0d37e445b5.killdropconfig;
      stopDropsOnComplete = getdvarint(function_5394ebc0c703ea17("stopDropsOnComplete", bundledata.dvarsuffix), killdropconfig.stopDropsOnComplete ?? 1);
      var_9d90d6a249880dca = [];
      var_42ed96217f9f6149 = 0;

      for(i = 0; i < bundledata.var_df196e5d49e0ceec.size; i++) {
        var_b15ec449f6e9e1b5 = bundledata.var_df196e5d49e0ceec[i];
        var_1f5e268350ef8dd7 = var_b15ec449f6e9e1b5.var_5e2622aacbefd7a3;
        var_1f5e268350ef8dd7 = getDvar(function_5394ebc0c703ea17("featuredPerkLootID_" + function_6e56a70463e4347b(i), bundledata.dvarsuffix), var_1f5e268350ef8dd7);
        var_1f5e268350ef8dd7 = var_1f5e268350ef8dd7 ? int(var_1f5e268350ef8dd7) : 0;

        if(var_1f5e268350ef8dd7 == 0) {
          continue;
        }

        var_a7a7cd6e2f0a5442 = {
          #usage: var_b15ec449f6e9e1b5.usage, #var_1f5e268350ef8dd7: var_1f5e268350ef8dd7
        };

        if(var_b15ec449f6e9e1b5.var_863a6ed39b24406d) {
          var_a7a7cd6e2f0a5442.var_4b710480349acb2a = var_b15ec449f6e9e1b5.var_bd6d30a29db5650d / 100;
        } else {
          var_a7a7cd6e2f0a5442.var_be5d006f083ab467 = var_b15ec449f6e9e1b5.var_bd6d30a29db5650d;
        }

        var_9d90d6a249880dca[var_1f5e268350ef8dd7] = var_a7a7cd6e2f0a5442;
        var_42ed96217f9f6149 = 1;
        level.var_bb60ec50aed6acb1 = 1;
      }

      pointscategories = [];

      for(i = 0; i < bundledata.templatedata.var_46a0f31a846d7413.pointscategories.size; i++) {
        key = bundledata.templatedata.var_46a0f31a846d7413.pointscategories[i].key;
        key = getDvar(function_5394ebc0c703ea17("pointsCategoryKey_" + function_6e56a70463e4347b(i), bundledata.dvarsuffix), key);
        pointscategories[pointscategories.size] = key;
      }

      eventdata = {
        #var_81a3796e444a157a: bundledata.var_81a3796e444a157a, #var_42ed96217f9f6149: var_42ed96217f9f6149, #pointscategories: pointscategories, #var_9d90d6a249880dca: var_9d90d6a249880dca, #stopDropsOnComplete: stopDropsOnComplete, #var_7ccebe94c50ff4c8: var_7ccebe94c50ff4c8, #endtime: endtime, #starttime: starttime, #dvarsuffix: bundledata.dvarsuffix, #template: bundledata.template
      };
      var_8c4436ae82decf7d = tablelookuprownum(level.projectbundle.var_7ab00b87d7fb6fe6, 1, bundledata.challengereference);

      if(var_8c4436ae82decf7d >= 0) {
        eventdata.var_fdaefb9e7a243564 = int(tablelookupbyrow(level.projectbundle.var_7ab00b87d7fb6fe6, var_8c4436ae82decf7d, 0));
        eventdata.var_f63e9bd17d5582f5 = int(tablelookupbyrow(level.projectbundle.var_7ab00b87d7fb6fe6, var_8c4436ae82decf7d, 4));
      }

      var_eef8279a8f0bd513[var_eef8279a8f0bd513.size] = eventdata;
    }
  }

  level.var_eef8279a8f0bd513 = var_eef8279a8f0bd513;
  function_68a660b5c5f6b501();

  foreach(player in level.players) {
    player function_1dd25d53f67fa11f();
  }
}

function private init() {
  level.var_b04ccf08e93f813 = 0;
  function_de0447cf9e2376fa();

  if(level.var_267cd48e4d3a2bc1) {
    callback::add(#"player_connect", &on_player_connect);
  }
}

function private function_2a5243859d5a7917(params) {
  if(level.var_267cd48e4d3a2bc1) {
    currenttime = function_a88ec804d23ea62();

    foreach(event in level.var_eef8279a8f0bd513) {
      if(!event.var_42ed96217f9f6149) {
        continue;
      }

      if(function_d2e4ad256ce3861a(currenttime, event.starttime, event.endtime)) {
        return 1;
      }
    }

    return 0;
  }

  return level.var_bb60ec50aed6acb1;
}

function private function_748c3b7fe3d362fe(params) {
  usage = params.usage;

  if(!usage) {
    assertmsg("<dev string:xaa>");
    return;
  }

  if(!isDefined(self.var_68f56ad6f1483544)) {
    self.var_68f56ad6f1483544 = [];
  }

  var_1d7d9169c1928fdd = self.var_68f56ad6f1483544[usage];

  if(!var_1d7d9169c1928fdd.var_9374768edd45ae01) {
    self.var_68f56ad6f1483544[usage] = structcopy(function_28340cd0137ff791(params));
    self.var_68f56ad6f1483544[usage].var_9374768edd45ae01 = 1;
    var_1d7d9169c1928fdd = self.var_68f56ad6f1483544[usage];
  }

  if(var_1d7d9169c1928fdd && !var_1d7d9169c1928fdd.var_dd13a915ed42b77c) {
    if(var_1d7d9169c1928fdd.var_4b710480349acb2a) {
      return [int((params.basevalue ?? 0) * var_1d7d9169c1928fdd.var_4b710480349acb2a), var_1d7d9169c1928fdd.var_1f5e268350ef8dd7];
    }

    return [var_1d7d9169c1928fdd.var_be5d006f083ab467 ?? 0, var_1d7d9169c1928fdd.var_1f5e268350ef8dd7];
  }

  return [0, 0];
}

function private function_28340cd0137ff791(params) {
  usage = params.usage;

  if(!usage) {
    assertmsg("<dev string:xf1>");
    return;
  }

  [var_962602f37ee300e2, var_7a7f7d66f297edf7, var_7d1157c4b4b08b6d] = function_ad07e92361be985d();
  currenttime = function_a88ec804d23ea62();

  foreach(event in level.var_eef8279a8f0bd513) {
    if(!function_d2e4ad256ce3861a(currenttime, event.starttime, event.endtime)) {
      continue;
    }

    foreach(lootid, lootinfo in event.var_9d90d6a249880dca) {
      if(lootinfo.usage != usage) {
        continue;
      }

      if(var_962602f37ee300e2 == lootid || var_7a7f7d66f297edf7 == lootid || var_7d1157c4b4b08b6d == lootid) {
        return lootinfo;
      }
    }
  }

  return {
    #var_dd13a915ed42b77c: 1
  };
}

function private function_abfe5010d7e3f1e1() {
  var_4b14fa37cc1f3c36 = 0;

  if(level.var_267cd48e4d3a2bc1) {
    foreach(player in level.players) {
      timeWarpOffsetSeconds = player getplayerdata("common", "timeWarpOffsetSeconds") ?? 0;

      if(timeWarpOffsetSeconds > var_4b14fa37cc1f3c36) {
        var_4b14fa37cc1f3c36 = timeWarpOffsetSeconds;
      }
    }

    if(level.var_b04ccf08e93f813 < var_4b14fa37cc1f3c36) {
      println("<dev string:x13a>" + var_4b14fa37cc1f3c36);
      level.var_b04ccf08e93f813 = var_4b14fa37cc1f3c36;
    }
  }

  return var_4b14fa37cc1f3c36;
}

function function_ad07e92361be985d() {
  player = self;
  var_962602f37ee300e2 = undefined;
  var_7a7f7d66f297edf7 = undefined;
  var_7d1157c4b4b08b6d = undefined;

  if(isDefined(player.operatorcustomization.skinlootid)) {
    var_962602f37ee300e2 = player.operatorcustomization.skinlootid;
  }

  var_aa1a608286de80e = utility::ismp() && !isbrgamemode() && game_utility::getgametype() != "ob";

  if(var_aa1a608286de80e) {
    var_7a7f7d66f297edf7 = player operator::function_ce41b4b58036e41c(0);
    var_7d1157c4b4b08b6d = player operator::function_ce41b4b58036e41c(1);
  }

  return [var_962602f37ee300e2, var_7a7f7d66f297edf7, var_7d1157c4b4b08b6d];
}

function private function_dbcd2af4c9b3e742() {
  assert(isDefined(level.var_eef8279a8f0bd513));
  assert(isPlayer(self));
  [var_962602f37ee300e2, var_7a7f7d66f297edf7, var_7d1157c4b4b08b6d] = function_ad07e92361be985d();
  currenttime = function_a88ec804d23ea62();

  foreach(event in level.var_eef8279a8f0bd513) {
    if(!function_d2e4ad256ce3861a(currenttime, event.starttime, event.endtime)) {
      continue;
    }

    var_bf1fc9c0a898b250 = getarraykeys(event.var_9d90d6a249880dca);

    if(var_962602f37ee300e2 && arraycontains(var_bf1fc9c0a898b250, var_962602f37ee300e2)) {
      return true;
    }

    if(var_7a7f7d66f297edf7 && arraycontains(var_bf1fc9c0a898b250, var_7a7f7d66f297edf7)) {
      return true;
    }

    if(var_7d1157c4b4b08b6d && arraycontains(var_bf1fc9c0a898b250, var_7d1157c4b4b08b6d)) {
      return true;
    }
  }

  return false;
}

function function_8dbb04cc287ad6a() {
  bundledata = level.var_eef8279a8f0bd513[getomnvar("ui_winners_circle_event")];

  if(isDefined(bundledata.var_81a3796e444a157a)) {
    return {
      #var_ff51f55329817601: {
        #angles: (0, 0, 0), #origin: (0, 0, -15550)
      }, #bundledata: bundledata
    };
  }
}