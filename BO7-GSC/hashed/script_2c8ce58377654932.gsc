/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2c8ce58377654932.gsc
**********************************************/

#using script_2231df0146ba39c;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\gametypes\skirmish_util.gsc;
#using script_596b87215f1ff115;
#using script_629fd7d4479d556d;
#using script_7af4b8f37e520205;
#using scripts\common\callbacks;
#using scripts\common\omnvar_utility;
#using scripts\common\utility;
#using scripts\mp\gameobjects;
#using scripts\mp\objidpoolmanager;

#namespace namespace_e965e5c30872dcae;

function init() {
  level.var_3a3b9a0af2ceee4 = getmatchrulesdata("skirmishData", "captureTime");
  level.var_cb87bb6555f6eb52 = getmatchrulesdata("skirmishData", "secureRadius");
  level.var_8dd46223a66b9760 = level.gametypebundle.var_d53839bc5188682;
  level.var_f2eaa4f7b281eece = level.gametypebundle.var_f2929f7952dc8ad0;
  level.var_7ef9c9868ae8b25e = level.gametypebundle.var_266e0d6731b4f546;
  level.var_aa3648dc6237fc9a = level.gametypebundle.var_80e37eae18ccdad6;
  level.var_85b177faa9935b2a.var_61c006b49d4bc07d = getdvarint(@ "hash_eee08f810315b8fb", level.gametypebundle.var_61c006b49d4bc07d) == 1;
  level.var_9a7ba85e3b2e411d = getdvarint(@ "hash_e9b973cf7e2f1eda", 1);
  level.var_b1f3bfc4cefdc0bc = getdvarint(@ "hash_edee111bfe61c070", 2);
  level.var_ef13effbfbcc37d = getdvarfloat(@ "hash_9a34342a7ffb03ff", 2.25);
  level.var_416a7c7caeabd6e7["a"] = (-5156, 3856, 316);
  level.var_416a7c7caeabd6e7["b"] = (-5659, -1575, -66);
  level.var_416a7c7caeabd6e7["c"] = (-4995, -5621, 292.7);
  level.var_416a7c7caeabd6e7["d"] = (5, 501, 1048);
  level.var_416a7c7caeabd6e7["e"] = (2159, -3640, -1.3);
  level.var_416a7c7caeabd6e7["f"] = (4178, 750, 432);
  level.var_416a7c7caeabd6e7["g"] = (7488, 1610, -166);
  level.var_416a7c7caeabd6e7["h"] = (2662, 6063, -123.9);

  if(level.var_7ef9c9868ae8b25e) {
    if(level.var_aa3648dc6237fc9a) {
      level.var_64ba6deb7c92d094["secure_a"] = [(0, 0, 0), (0, 500, 0), (0, 0, 0)];
      level.var_64ba6deb7c92d094["secure_b"] = [(500, 0, 0), (500, 500, 0), (500, 0, 0)];
      level.var_64ba6deb7c92d094["secure_c"] = [(1000, 0, 0), (1000, 500, 0), (1000, 0, 0)];
      level.var_64ba6deb7c92d094["secure_d"] = [(1500, 0, 0), (1500, 500, 0), (1500, 0, 0)];
      level.var_64ba6deb7c92d094["secure_e"] = [(2000, 0, 0), (2000, 500, 0), (2000, 0, 0)];
      level.var_64ba6deb7c92d094["secure_f"] = [(2500, 0, 0), (2500, 500, 0), (2500, 0, 0)];
      level.var_64ba6deb7c92d094["secure_g"] = [(3000, 0, 0), (3000, 500, 0), (3000, 0, 0)];
      level.var_64ba6deb7c92d094["secure_h"] = [(3500, 0, 0), (3500, 500, 0), (3500, 0, 0)];
      level.var_64ba6deb7c92d094["secure_i"] = [(4000, 0, 0), (4000, 500, 0), (4000, 0, 0)];
      level.var_64ba6deb7c92d094["secure_j"] = [(4500, 0, 0), (4500, 500, 0), (4500, 0, 0)];
      function_d3654c7bc071c9b5();
    }

    level callback::add(#"hash_dddba5a09a399291", &function_21396bf10feb0abc);
    level callback::add(#"killstreak_finish_use", &function_27227e27fae8f0c4);
  }

  level callback::add(#"player_disconnect", &onplayerdisconnect);
}

function function_d3654c7bc071c9b5() {
  foreach(var_8569f07b3c72cd06, pathnodes in level.var_64ba6deb7c92d094) {
    foreach(index, nodeorigin in pathnodes) {
      var_6f49e3ce9b2c126b = spawnStruct();
      var_6f49e3ce9b2c126b.targetname = var_8569f07b3c72cd06 + "_node_" + index;
      var_6f49e3ce9b2c126b.target = var_8569f07b3c72cd06 + "_node_" + index + 1;
      var_6f49e3ce9b2c126b.origin = nodeorigin;
      utility::addstruct(var_6f49e3ce9b2c126b);
    }
  }
}

function function_69cc9ddffa0a9b17(var_8569f07b3c72cd06) {
  patharray = [];
  startnode = utility::getStruct(var_8569f07b3c72cd06 + "_node_0", "targetname");

  if(!isDefined(startnode)) {
    return;
  }

  patharray[patharray.size] = startnode;
  currnode = startnode;

  while(true) {
    if(!isDefined(currnode.target)) {
      break;
    }

    currnode = utility::getStruct(currnode.target, "targetname");

    if(!isDefined(currnode)) {
      break;
    }

    patharray[patharray.size] = currnode;
  }

  return patharray;
}

function function_fa55b91e30114fe7() {
  if(self.patrolpath.size == self.currentnode + 1) {
    return;
  }

  return self.patrolpath[self.currentnode + 1];
}

function function_4be998cd802fd4ec(params) {
  assert(isstruct(params));
  level endon(#"game_ended");
  triggers = getEntArray("skirmish_secure", #targetname);
  var_bc4bf0925fcaf6fa = utility::getStructArray("skirmish_secure_flag_origin");

  foreach(trigger in triggers) {
    if(trigger.target == params.target && level.var_f2eaa4f7b281eece) {
      flagorigin = trigger.origin;

      foreach(var_c6843e36d327776d in var_bc4bf0925fcaf6fa) {
        if(var_c6843e36d327776d.script_noteworthy == params.target) {
          flagorigin = var_c6843e36d327776d.origin;
          break;
        }
      }

      level.var_38e34c30519dde90[params.target].objidnum = objidpoolmanager::requestobjectiveid(1);
      level.var_38e34c30519dde90[params.target] = gameobjects::createuseobject("neutral", trigger, [], (0, 0, 45), level.var_38e34c30519dde90[params.target].objidnum, undefined, 0);
      level.var_38e34c30519dde90[params.target] gameobjects::setvisibleteam("any");
      level.var_38e34c30519dde90[params.target].showworldicon = 0;
      level.var_38e34c30519dde90[params.target].var_9edddfe29c11591 = params.target;
      level.var_38e34c30519dde90[params.target].activitytype = params.type;
      level.var_38e34c30519dde90[params.target].activityname = params.name;
      level.var_38e34c30519dde90[params.target].origin = flagorigin;
      level.var_38e34c30519dde90[params.target] thread function_dc1b74a3e1c66b27(trigger.target, trigger.script_label);
      level.var_38e34c30519dde90[params.target].onplayerexit = &onplayerexit;
      level.var_38e34c30519dde90[params.target].var_f86aff2e377524e = 0;
      level.var_38e34c30519dde90[params.target] skirmish_util::function_27e85aa699653fa1("waypoint_secure");
      level.var_38e34c30519dde90[params.target] function_ebe709e6217ad62f(level.var_38e34c30519dde90[params.target].objidnum, level.var_38e34c30519dde90[params.target].origin);
      return level.var_38e34c30519dde90[params.target];
    }
  }

  if(level.var_7ef9c9868ae8b25e) {
    var_7acbb08d569fd489 = utility::getStruct(params.target + "_node_0", "targetname");
    level.var_38e34c30519dde90[params.target] = spawn("script_model", var_7acbb08d569fd489.origin);
    level.var_38e34c30519dde90[params.target].showworldicon = 0;
    level.var_38e34c30519dde90[params.target].var_9edddfe29c11591 = params.target;
    level.var_38e34c30519dde90[params.target].activitytype = params.type;
    level.var_38e34c30519dde90[params.target].activityname = params.name;
    level.var_38e34c30519dde90[params.target].objidnum = objidpoolmanager::requestobjectiveid(1);
    level.var_38e34c30519dde90[params.target].offset3d = (0, 0, 45);
    level.var_38e34c30519dde90[params.target] gameobjects::setvisibleteam("any");
    level.var_38e34c30519dde90[params.target].patrolpath = function_69cc9ddffa0a9b17(params.target);
    level.var_38e34c30519dde90[params.target].currentnode = 0;
    level.var_38e34c30519dde90[params.target] setModel("skirmish_secure_script_fx_origin");
    objidpoolmanager::objective_add_objective(level.var_38e34c30519dde90[params.target].objidnum, "current", var_7acbb08d569fd489.origin + level.var_38e34c30519dde90[params.target].offset3d, undefined);
    level.var_38e34c30519dde90[params.target] skirmish_util::function_27e85aa699653fa1("waypoint_secure", undefined, level.var_38e34c30519dde90[params.target].objidnum);
    level.var_38e34c30519dde90[params.target] function_ebe709e6217ad62f(level.var_38e34c30519dde90[params.target].objidnum, level.var_38e34c30519dde90[params.target].origin);
    level.var_38e34c30519dde90[params.target] setscriptablepartstate("main", "disabled");
    trigger = spawn("trigger_radius", level.var_38e34c30519dde90[params.target].origin, 0, level.var_cb87bb6555f6eb52, 60);
    var_e4b161577d5a84de = gameobjects::createuseobject("neutral", trigger, [], (0, 0, 45), level.var_38e34c30519dde90[params.target].objidnum, undefined, 0);
    var_e4b161577d5a84de.onplayerenter = &function_61f15e25c5679dd3;
    var_e4b161577d5a84de.onplayerexit = &function_537bbb3ba4bb4667;
    var_e4b161577d5a84de.playersintrigger = [];
    var_e4b161577d5a84de.trigger enablelinkTo();
    var_e4b161577d5a84de.trigger linkTo(level.var_38e34c30519dde90[params.target]);
    var_e4b161577d5a84de.activity_instance = level.var_38e34c30519dde90[params.target];
    level.var_38e34c30519dde90[params.target].var_132b898496c602a7 = var_e4b161577d5a84de;
    return level.var_38e34c30519dde90[params.target];
  }

  if(isDefined(level.var_416a7c7caeabd6e7[params.target])) {
    level.var_38e34c30519dde90[params.target] = spawnStruct();
    level.var_38e34c30519dde90[params.target].var_9edddfe29c11591 = params.target;
    level.var_38e34c30519dde90[params.target].activitytype = params.type;
    level.var_38e34c30519dde90[params.target].activityname = params.name;
    level.var_38e34c30519dde90[params.target].origin = level.var_38e34c30519dde90[params.target].flagorigin;
    level.var_38e34c30519dde90[params.target].offset3d = (0, 0, 45);
    level.var_38e34c30519dde90[params.target].objidnum = objidpoolmanager::requestobjectiveid(1);
    level.var_38e34c30519dde90[params.target] skirmish_util::function_27e85aa699653fa1("waypoint_secure");
    level.var_38e34c30519dde90[params.target] function_ebe709e6217ad62f(level.var_38e34c30519dde90[params.target].objidnum, level.var_38e34c30519dde90[params.target].origin);
    return level.var_38e34c30519dde90[params.target];
  }
}

function function_dc45388a42fe7e(var_38e34c30519dde90, params) {
  var_38e34c30519dde90 thread function_90f65a5fb3b9712c(params.var_51f5a92414c2f4f8);
}

function function_72fb79e8e2124f3(params) {
  assert(isstruct(params));
  flagcarrier = level.var_38e34c30519dde90[params.target].claimplayer;
  level.var_38e34c30519dde90[params.target].var_132b898496c602a7.trigger delete();
  level.var_38e34c30519dde90[params.target] = undefined;
  skirmish_util::function_3059ce0968f29709("secure_", flagcarrier, params.winningteam);
  skirmish_util::function_f0219df3de59b8fc(#"hash_ae862a87fbde993b", flagcarrier.origin, level.var_fd5a14340d3320e9, params.winningteam);
}

function function_ab80adb41ddd9fc0(param) {
  triggers = getEntArray("skirmish_secure", #targetname);

  foreach(trigger in triggers) {
    if(trigger.target == param && level.var_f2eaa4f7b281eece) {
      return trigger.origin;
    }
  }

  if(level.var_7ef9c9868ae8b25e) {
    return function_69cc9ddffa0a9b17(param)[0].origin;
  }

  return level.var_416a7c7caeabd6e7[param];
}

function private function_90f65a5fb3b9712c(var_98a051b80739a41e) {
  level endon(#"game_ended");
  self endon(#"hash_2ab96b9b977e9d35");
  self.var_98a051b80739a41e = var_98a051b80739a41e;

  self.var_7a8784dd3bfbf9a2 = getdvarint(@ "hash_fb0c6496a228c83f", 0);
  printtoscreen2d(50, 675, "<dev string:x24>" + self.var_9edddfe29c11591, (1, 0, 1), 1.5, 500);

  if(self.var_7a8784dd3bfbf9a2) {
    thread function_a026c6167e1bb4d3();
  }

  self.teamprogress = [];
  self.teamprogress["axis"] = 0;
  self.teamprogress["allies"] = 0;
  self.var_9c5e2f45cc1cff58 = undefined;
  thread function_aa68f4f701fc8428(function_7fdafba0edf8929b());
  var_9dc85fa33317c3a0 = skirmish_util::function_afc407a06438534e(self) ? "SKR_Secure_Objective_Heat" : "SKR_Secure_Objective";
  game_utility::questcircle_create(var_9dc85fa33317c3a0, level.var_38e34c30519dde90[self.var_9edddfe29c11591].origin, level.var_fd5a14340d3320e9);
  game_utility::questcircle_showtoall();
  self.var_d339769714fc98ac = 0;
  thread function_3fec787e1e063a4f();

  while(true) {
    utility::waittill_any("skr_flag_dropped", "skr_flag_picked_up");

    if(isDefined(self.var_9c5e2f45cc1cff58)) {
      if(level.var_7ef9c9868ae8b25e) {
        self setscriptablepartstate("main", self.var_9c5e2f45cc1cff58.team);
        thread function_9d85499d322db5d4();
      } else {
        thread function_7639a0f5bb48d842();
      }

      thread function_157531f98340ad(self.var_9c5e2f45cc1cff58);

      if(!level.var_f2eaa4f7b281eece) {
        thread function_eed093f5030f08a6();
        continue;
      }

      thread function_947c268b8afab874();
    }
  }
}

function function_157531f98340ad(var_9c5e2f45cc1cff58) {
  level endon(#"game_ended");
  self endon(#"hash_2ab96b9b977e9d35");
  self endon(#"skr_flag_dropped");
  var_9c5e2f45cc1cff58 waittill(#"death_or_disconnect");

  if(isDefined(self.var_9c5e2f45cc1cff58)) {
    thread function_6165fb36326fca9d();
  }
}

function function_7fdafba0edf8929b(var_90555ca669ccfcf5) {
  level endon(#"game_ended");
  self endon(#"hash_2ab96b9b977e9d35");
  flagorigin = var_90555ca669ccfcf5 ?? level.var_38e34c30519dde90[self.var_9edddfe29c11591].origin;

  if(self.var_7a8784dd3bfbf9a2) {
    thread function_bc6064256266ab6b(var_90555ca669ccfcf5);
  }

  var_e4d7f49e8039a388 = spawn("script_model", flagorigin);
  var_e4d7f49e8039a388.trigger = spawn("trigger_radius", flagorigin, 0, 20, 60);
  var_e4d7f49e8039a388.var_98a051b80739a41e = self.var_98a051b80739a41e;
  var_e4d7f49e8039a388 setModel("misc_loot_activity_phone_skr");
  self.outlineid = outline::outlineenableforall(var_e4d7f49e8039a388, "sat_transmit_outline_skirmish", "equipment");
  function_bdb4e5985ee57345(flagorigin);
  return var_e4d7f49e8039a388;
}

function function_aa68f4f701fc8428(var_e4d7f49e8039a388) {
  self endon(#"game_ended");
  self endon(#"hash_2ab96b9b977e9d35");
  self endon(#"skr_flag_picked_up");
  var_2ea0d6d5293b708b = undefined;

  if(level.var_f2eaa4f7b281eece) {
    var_2ea0d6d5293b708b = self.trigger getentitynumber();
  }

  while(true) {
    var_e4d7f49e8039a388.trigger waittill(#"trigger", player);

    if(!isPlayer(player)) {
      continue;
    }

    if(!player player::isreallyalive()) {
      continue;
    }

    if(player ismeatshieldvictim()) {
      continue;
    }

    if(level.var_f2eaa4f7b281eece) {
      if(!isDefined(player.touchtriggers[var_2ea0d6d5293b708b])) {
        continue;
      }

      function_59a93ce19fa7eabc(player.pers["team"]);
    }

    playsoundatpos(player.origin, "amb_emt_t10_skirmish_secure_asset_picked");
    player.var_4fb9141feec972cf = spawn("script_model", player.origin);
    player.var_4fb9141feec972cf setModel("tag_origin");
    player.var_4fb9141feec972cf linkTo(player, "tag_origin", (0, 0, 0), (0, 0, 0));
    player.var_4fb9141feec972cf playLoopSound(#"hash_c05bae488cb029c5");
    outline::outlinedisable(self.outlineid, self);
    var_e4d7f49e8039a388.trigger delete();
    var_e4d7f49e8039a388 delete();
    self.var_9c5e2f45cc1cff58 = player;
    player function_d0c85b889016c3c5();
    self.var_9f54249c905fec90 = 0;
    var_964638138b9c9a25 = self.var_9c5e2f45cc1cff58 getplayerclientnum();

    if(var_964638138b9c9a25 > 63) {
      assert("<dev string:x4f>");
    } else {
      var_a6b9fbf81f140751 = 17;
      omnvar_utility::function_8b206c75cb7ad548("ui_objective_" + self.zone, var_a6b9fbf81f140751, 6, var_964638138b9c9a25);
    }

    function_88069276d7b3c58b(player);
    player setclientomnvar("ui_hud_carried_item_count", 1);
    self notify(#"skr_flag_picked_up");

    printtoscreen2d(50, 575, "<dev string:x8e>", (1, 1, 1), 1.5, 100);
  }
}

function function_9d85499d322db5d4() {
  level endon(#"game_ended");
  self endon(#"hash_2ab96b9b977e9d35");
  self endon(#"skr_flag_dropped");
  self.var_9c5e2f45cc1cff58 endon(#"death_or_disconnect");
  self.var_9c5e2f45cc1cff58.var_9b27b07089f7700d = 0;
  self.var_6ad3d89d8ed567b2 = 1;
  function_26591dc81efa5fe8();

  while(isDefined(self.var_9c5e2f45cc1cff58)) {
    var_caca34b9d1fd9d81 = self.var_9c5e2f45cc1cff58.team;
    nextnode = function_fa55b91e30114fe7();
    var_62f45dca84e04d58 = 1 - distance2d(self.origin, nextnode.origin) / distance2d(self.patrolpath[self.currentnode].origin, nextnode.origin);
    var_62f45dca84e04d58 = clamp(var_62f45dca84e04d58, 0, 1);
    var_9a36202726bf2200 = (self.currentnode + var_62f45dca84e04d58) / (self.patrolpath.size - 1);
    var_9a36202726bf2200 = clamp(var_9a36202726bf2200, 0, 1);
    self.var_9c5e2f45cc1cff58 setclientomnvar("ui_objectiveSteppedProgressBar", var_9a36202726bf2200);

    if(var_62f45dca84e04d58 == 1) {
      self.currentnode++;
      nextnode = function_fa55b91e30114fe7();

      if(!isDefined(nextnode)) {
        break;
      }

      function_1c1fa7fb5d1ce5e3(nextnode);
      var_86dff0e4653c8432 = skirmish_util::function_afc407a06438534e(self);
      var_76ce85d74c9cb1e3 = level.var_9aa66bd5a0a587ad * (var_86dff0e4653c8432 ? 2 : 1);
      self.var_9c5e2f45cc1cff58.var_9b27b07089f7700d += var_76ce85d74c9cb1e3;
      self.teamprogress[var_caca34b9d1fd9d81] += var_76ce85d74c9cb1e3;
      function_26591dc81efa5fe8();
      scoreeventmsg = var_86dff0e4653c8432 ? "mode_skr_flag_carry_hvs" : "mode_skr_flag_carry";
      skirmish_util::function_9bc92b9d0f473f97(level.var_9aa66bd5a0a587ad * (var_86dff0e4653c8432 ? 2 : 1), scoreeventmsg, self.var_9c5e2f45cc1cff58);

      foreach(player in self.var_132b898496c602a7.playersintrigger) {
        if(player.team == var_caca34b9d1fd9d81 && player != self.var_9c5e2f45cc1cff58) {
          player points::doscoreevent(getxhash(scoreeventmsg));
        }
      }
    } else if(self.var_6ad3d89d8ed567b2) {
      function_1c1fa7fb5d1ce5e3(nextnode, 1);
    }

    waitframe();
  }

  if(player::isreallyalive(self.var_9c5e2f45cc1cff58)) {
    self.var_9c5e2f45cc1cff58 function_3f738cb141106e2f();
    self.var_9c5e2f45cc1cff58 playlocalsound("uin_t10_skirmish_secure_objective_complete");
    self setscriptablepartstate("main", "disabled");
    self.var_f86aff2e377524e = 1;
    thread function_e8e6fbcd8705f968(self.var_9c5e2f45cc1cff58);
    self.var_9c5e2f45cc1cff58 = undefined;
  }
}

function function_7639a0f5bb48d842() {
  level endon(#"game_ended");
  self endon(#"hash_2ab96b9b977e9d35");
  self endon(#"skr_flag_dropped");
  self.var_9c5e2f45cc1cff58 endon(#"death_or_disconnect");
  self.var_9c5e2f45cc1cff58.var_9b27b07089f7700d = 0;
  function_26591dc81efa5fe8();
  starttime = gettime();
  endtime = gettime() + level.var_3a3b9a0af2ceee4 * 1000;

  if(level.var_9a7ba85e3b2e411d) {
    var_14209ebcf76b9ab7 = level.var_3a3b9a0af2ceee4 / level.var_296eaddf3f4f7675;
    var_a6293773e4a86c48 = starttime + level.var_b1f3bfc4cefdc0bc * 1000;
    var_ec5e2ab004f552fc = self.var_d339769714fc98ac * level.var_b1f3bfc4cefdc0bc * 1000;
    currentprogress = gettime() - starttime + var_ec5e2ab004f552fc / 1000;

    if(currentprogress == 0) {
      self.var_9c5e2f45cc1cff58 setclientomnvar("ui_objectiveSteppedProgressBar", 0);
    } else {
      self.var_9c5e2f45cc1cff58 setclientomnvar("ui_objectiveSteppedProgressBar", currentprogress / level.var_3a3b9a0af2ceee4);
    }

    while(self.var_d339769714fc98ac < var_14209ebcf76b9ab7) {
      waitframe();

      if(isDefined(self.var_9c5e2f45cc1cff58) && gettime() > var_a6293773e4a86c48) {
        var_86dff0e4653c8432 = skirmish_util::function_afc407a06438534e(self);
        self.var_9c5e2f45cc1cff58 setclientomnvar("ui_objectiveSteppedProgressBar", (gettime() - starttime + var_ec5e2ab004f552fc) / level.var_3a3b9a0af2ceee4 * 1000);
        var_a6293773e4a86c48 = gettime() + level.var_b1f3bfc4cefdc0bc * 1000;
        self.var_d339769714fc98ac++;
        self.var_9c5e2f45cc1cff58.var_9b27b07089f7700d += level.var_51328d3d6cd16d3d * (var_86dff0e4653c8432 ? 2 : 1);
        function_26591dc81efa5fe8();
        scoreeventmsg = var_86dff0e4653c8432 ? "mode_skr_flag_carry_hvs" : "mode_skr_flag_carry";
        skirmish_util::function_9bc92b9d0f473f97(level.var_51328d3d6cd16d3d * (var_86dff0e4653c8432 ? 2 : 1), scoreeventmsg, self.var_9c5e2f45cc1cff58);
      }
    }
  } else {
    while(gettime() < endtime) {
      waitframe();

      if(isDefined(self.var_9c5e2f45cc1cff58)) {
        self.var_9c5e2f45cc1cff58 setclientomnvar("ui_objectiveSteppedProgressBar", (gettime() - starttime) / 1000);
      }
    }
  }

  if(player::isreallyalive(self.var_9c5e2f45cc1cff58)) {
    self.var_9c5e2f45cc1cff58 function_3f738cb141106e2f();
    self.var_9c5e2f45cc1cff58 playlocalsound("uin_t10_skirmish_secure_objective_complete");
    self.var_f86aff2e377524e = 1;
    thread function_e8e6fbcd8705f968(self.var_9c5e2f45cc1cff58);
    self.var_9c5e2f45cc1cff58 = undefined;
  }
}

function function_e8e6fbcd8705f968(var_a4160abd10dde4bf) {
  self notify(#"hash_2ab96b9b977e9d35");

  if(game_utility::function_985c90b550503e0d()) {
    game_utility::questcircle_delete();
  }

  var_a4160abd10dde4bf function_c879062a01f8630a();

  if(level.var_f2eaa4f7b281eece) {
    function_59a93ce19fa7eabc("off");
  }

  self.claimplayer = var_a4160abd10dde4bf;
  var_86dff0e4653c8432 = skirmish_util::function_afc407a06438534e(self);
  var_5f78c95518437eb3 = level.var_7ef9c9868ae8b25e ? level.var_32c152afc08dd0db : level.var_ad7564db111429d5;
  var_9f9b6dbb7538d427 = var_5f78c95518437eb3 * (var_86dff0e4653c8432 ? 2 : 1);
  self.teamprogress[var_a4160abd10dde4bf.team] += var_9f9b6dbb7538d427;
  var_13cb63f883077f27 = var_a4160abd10dde4bf.pers["team"];
  scoreeventmsg = var_86dff0e4653c8432 ? #"hash_c6fa4b0db39d9cae" : #"hash_b975d11cd7750aea";
  var_a4160abd10dde4bf setclientomnvar("ui_hud_carried_item_count", 0);
  skirmish_util::function_7691fe63b803b07e(self.var_132b898496c602a7.playersintrigger, var_a4160abd10dde4bf.team, scoreeventmsg, var_a4160abd10dde4bf, 1);
  namespace_b657d0f19fdfbb9e::function_e2e9bae1569d6b44(self.activitytype, self.activityname, var_13cb63f883077f27, [var_a4160abd10dde4bf]);
  function_1d607166f4de6f4c();

  if(level.var_9a7ba85e3b2e411d) {
    wait 1.5;
  }

  var_a4160abd10dde4bf setclientomnvar("ui_objectiveSteppedProgressBar", -1);
  skirmish_util::function_9bc92b9d0f473f97(var_9f9b6dbb7538d427, scoreeventmsg, var_a4160abd10dde4bf);
  skirmish_util::function_55c12155a11106a0(var_a4160abd10dde4bf);

  printtoscreen2d(50, 700, "<dev string:xa7>" + self.var_9edddfe29c11591 + "<dev string:xb9>" + level.var_ad7564db111429d5 + "<dev string:xbf>", (0, 1, 0), 1.5, 100);
}

function onplayerexit(player) {
  if(player == self.var_9c5e2f45cc1cff58 && !self.var_f86aff2e377524e) {
    function_6165fb36326fca9d();
  }
}

function function_eed093f5030f08a6() {
  level endon(#"game_ended");
  self endon(#"hash_2ab96b9b977e9d35");
  self endon(#"skr_flag_dropped");
  self.var_9c5e2f45cc1cff58 endon(#"death_or_disconnect");

  while(true) {
    if(isDefined(self.var_9c5e2f45cc1cff58)) {
      var_b272729aee9a3ccc = distance2d(level.var_38e34c30519dde90[self.var_9edddfe29c11591].origin, self.var_9c5e2f45cc1cff58.origin);

      if(var_b272729aee9a3ccc >= level.var_cb87bb6555f6eb52) {
        thread function_6165fb36326fca9d();
        return;
      }

      if(var_b272729aee9a3ccc >= level.var_cb87bb6555f6eb52 - 100 && self.var_9c5e2f45cc1cff58 isonground()) {
        printtoscreen2d(50, 700, "<dev string:xc7>" + self.var_9edddfe29c11591, (1, 0, 0), 1.5, 100);
      } else {
        function_273ab6e259fbabb4();
      }

      if(!player::isreallyalive(self.var_9c5e2f45cc1cff58)) {
        thread function_6165fb36326fca9d();
        return;
      }
    }

    wait 0.1;
  }
}

function function_947c268b8afab874() {
  level endon(#"game_ended");
  self endon(#"hash_2ab96b9b977e9d35");
  self endon(#"skr_flag_dropped");
  self.var_9c5e2f45cc1cff58 endon(#"death_or_disconnect");

  while(isDefined(self.var_9c5e2f45cc1cff58)) {
    if(isDefined(self.var_680c481fb5a582c4)) {
      var_fb46130abdfa7519 = distance2d(self.var_680c481fb5a582c4, self.var_9c5e2f45cc1cff58.origin);

      if(var_fb46130abdfa7519 > 20 && self.var_9c5e2f45cc1cff58 isonground()) {
        self.var_680c481fb5a582c4 = self.var_9c5e2f45cc1cff58.origin;
      }
    } else if(self.var_9c5e2f45cc1cff58 isonground()) {
      self.var_680c481fb5a582c4 = self.var_9c5e2f45cc1cff58.origin;
    }

    wait 0.1;
  }
}

function function_273ab6e259fbabb4() {
  var_b272729aee9a3ccc = distance2d(level.var_38e34c30519dde90[self.var_9edddfe29c11591].origin, self.var_9c5e2f45cc1cff58.origin);

  if(var_b272729aee9a3ccc <= level.var_cb87bb6555f6eb52 - 100 && self.var_9c5e2f45cc1cff58 isonground()) {
    self.var_680c481fb5a582c4 = self.var_9c5e2f45cc1cff58.origin;
  }
}

function onplayerdisconnect(params) {
  foreach(instance in level.var_38e34c30519dde90) {
    if(self == instance.var_9c5e2f45cc1cff58) {
      instance thread function_6165fb36326fca9d();
    }
  }
}

function private function_61f15e25c5679dd3(player) {
  if(!isDefined(self.var_63d1c1ac85f15eed[player.team])) {
    self.var_63d1c1ac85f15eed[player.team] = 0;
  }

  self.var_63d1c1ac85f15eed[player.team]++;
  self.playersintrigger[self.playersintrigger.size] = player;

  if(player.team == self.activity_instance.var_9c5e2f45cc1cff58.team) {
    self.activity_instance.var_6ad3d89d8ed567b2 = 1;
    self.activity_instance notify(#"hash_cb65fb6568c8fef1");
  }
}

function private function_537bbb3ba4bb4667(player) {
  self.var_63d1c1ac85f15eed[player.team]--;
  self.playersintrigger = arrayremove(self.playersintrigger, player);

  if(player.team == self.activity_instance.var_9c5e2f45cc1cff58.team) {
    self.activity_instance.var_6ad3d89d8ed567b2 = 1;
    self.activity_instance notify(#"hash_cb65fb6568c8fef1");
  }
}

function private function_ba15682765a84aca() {
  var_975ee3f1ab043776 = [1, 1.4, 1.8, 2.2, 2.6, 3, 3];
  var_9a84669ee00948f9 = self.var_9c5e2f45cc1cff58.team ? self.var_132b898496c602a7.var_63d1c1ac85f15eed[self.var_9c5e2f45cc1cff58.team] : 0;
  var_1f4cb042194b3fa3 = clamp(var_9a84669ee00948f9, 1, 7);
  return var_975ee3f1ab043776[var_1f4cb042194b3fa3 - 1];
}

function private function_1c1fa7fb5d1ce5e3(var_691630e0fb2b8a86, var_8b446f28594667cc) {
  self endon(#"hash_cb65fb6568c8fef1");

  if(!var_691630e0fb2b8a86) {
    return;
  }

  self.var_6ad3d89d8ed567b2 = 0;
  var_1bbd2f6f60347dd9 = level.var_ef13effbfbcc37d / function_ba15682765a84aca();
  var_94c8d8c510f43fda = var_8b446f28594667cc ? distance2d(self.origin, var_691630e0fb2b8a86.origin) / distance2d(self.patrolpath[self.currentnode].origin, var_691630e0fb2b8a86.origin) : 1;
  self moveTo(var_691630e0fb2b8a86.origin, var_1bbd2f6f60347dd9 * var_94c8d8c510f43fda);
  game_utility::function_46937702faf2b20d(var_691630e0fb2b8a86.origin, undefined, var_1bbd2f6f60347dd9 * var_94c8d8c510f43fda);
}

function function_6165fb36326fca9d(var_98a051b80739a41e) {
  self endon(#"hash_2ab96b9b977e9d35");
  self endon(#"skr_flag_dropped");

  printtoscreen2d(50, 675, "<dev string:xf9>" + self.var_9edddfe29c11591, (1, 0, 0), 1.5, 200);

  objective_unpinforclient(self.objidnum, self.var_9c5e2f45cc1cff58);

  if(level.var_7ef9c9868ae8b25e) {
    level.var_38e34c30519dde90[self.var_9edddfe29c11591] moveTo(level.var_38e34c30519dde90[self.var_9edddfe29c11591].origin, 0.1);
    var_b272729aee9a3ccc = distance2d(level.var_38e34c30519dde90[self.var_9edddfe29c11591].origin, self.var_9c5e2f45cc1cff58.origin);
    var_e473965e1fa87fbf = level.var_cb87bb6555f6eb52 - 100;

    if(var_b272729aee9a3ccc <= var_e473965e1fa87fbf) {
      self.var_680c481fb5a582c4 = self.var_9c5e2f45cc1cff58.origin;
    } else {
      self.var_680c481fb5a582c4 = vectorlerp(level.var_38e34c30519dde90[self.var_9edddfe29c11591].origin, self.var_9c5e2f45cc1cff58.origin, var_e473965e1fa87fbf / var_b272729aee9a3ccc);
    }

    self.var_680c481fb5a582c4 = getgroundposition(self.var_680c481fb5a582c4, 20, 100, 100);
  }

  if(level.var_f2eaa4f7b281eece) {
    function_59a93ce19fa7eabc("idle");
  }

  playsoundatpos(self.var_9c5e2f45cc1cff58.origin, "amb_emt_t10_skirmish_secure_asset_dropped");
  self.var_9c5e2f45cc1cff58 function_3f738cb141106e2f();
  self.var_9c5e2f45cc1cff58 setclientomnvar("ui_objectiveSteppedProgressBar", -1);
  self.var_9c5e2f45cc1cff58 setclientomnvar("ui_hud_carried_item_count", 0);
  self setscriptablepartstate("main", "disabled");

  if(isDefined(self.var_9c5e2f45cc1cff58)) {
    self.var_9c5e2f45cc1cff58 function_c879062a01f8630a();
    self.var_9c5e2f45cc1cff58 = undefined;
  }

  if(isDefined(self.var_680c481fb5a582c4) && (level.var_8dd46223a66b9760 || level.var_7ef9c9868ae8b25e)) {
    var_e4d7f49e8039a388 = function_7fdafba0edf8929b(self.var_680c481fb5a582c4);
    wait 0.5;
    thread function_aa68f4f701fc8428(var_e4d7f49e8039a388);
    thread function_c37e026b20af695f(var_e4d7f49e8039a388);
  } else {
    thread function_aa68f4f701fc8428(function_7fdafba0edf8929b());
  }

  self notify(#"skr_flag_dropped");
}

function function_c37e026b20af695f(var_e4d7f49e8039a388) {
  self endon(#"skr_flag_picked_up");
  currentwaittime = 0;

  while(currentwaittime < 10) {
    waitframe();
    currentwaittime += level.framedurationseconds;
  }

  var_e4d7f49e8039a388.trigger delete();
  var_e4d7f49e8039a388 delete();
  self notify(#"hash_b36c7798a5a015fa");
  thread function_aa68f4f701fc8428(function_7fdafba0edf8929b());

  printtoscreen2d(50, 675, "<dev string:x125>" + self.var_9edddfe29c11591 + "<dev string:x12b>", (1, 0, 0), 1.5, 200);
}

function function_3f738cb141106e2f() {
  if(self.var_4fb9141feec972cf) {
    self.var_4fb9141feec972cf stoploopsound(#"hash_c05bae488cb029c5");
    self.var_4fb9141feec972cf delete();
    self.var_4fb9141feec972cf = undefined;
  }
}

function function_d0c85b889016c3c5() {
  if(!player::isreallyalive(self)) {
    return;
  }

  outline::_hudoutlineviewmodelenable("outlinefill_you_sabattack", 0);
  self.friendlyoutlineid = outline::outlineenableforteam(self, self.team, "outlinefill_friendly_hvt", "level_script", undefined, 1);
  self.var_e82835bccfbadc6d = outline::outlineenableforteam(self, team_utility::getotherteam(self.team), "outlinefill_enemy_hvt", "level_script", undefined, 1);
}

function function_c879062a01f8630a() {
  outline::outlinedisable(self.friendlyoutlineid, self);
  outline::outlinedisable(self.var_e82835bccfbadc6d, self);
  outline::_hudoutlineviewmodeldisable();
}

function private function_21396bf10feb0abc(params) {
  player = params.streakinfo.owner;

  if(level.flagcarrier == player && killstreak::isremotekillstreak(params.streakinfo.streakname)) {
    if(params.streakinfo.streakname == "valkyrie_rocket") {
      player waittill(#"hash_c071be8a86256c8b");
      player waittill(#"hash_769534f8253e5aa7");
    }
  }
}

function private function_27227e27fae8f0c4(params) {}

function function_dc1b74a3e1c66b27(target, label) {
  othervisuals = getentitylessscriptablearray(target, #targetname);
  chevrons = [];

  foreach(visual in othervisuals) {
    index = chevrons.size;
    chevrons[index] = visual;
    chevrons[index].numchevrons = 1;
  }

  self.chevrons = chevrons;
  function_59a93ce19fa7eabc("idle");
}

function function_59a93ce19fa7eabc(state) {
  self notify(#"updatechevrons");
  self endon(#"updatechevrons");

  while(!isDefined(self.chevrons)) {
    waitframe();
  }

  var_1a5d8528edba5ab0 = "chevron_";

  foreach(chevron in self.chevrons) {
    for(i = 0; i < chevron.numchevrons; i++) {
      chevron setscriptablepartstate(var_1a5d8528edba5ab0 + i + (level.gametypebundle.var_45b9f58d54501ba6 ?? ""), state);
    }
  }
}

function function_bdb4e5985ee57345(flagorigin) {
  self.offset3d = (0, 0, 45);
  skirmish_util::function_27e85aa699653fa1("waypoint_secure", undefined, self.objidnum);
  function_ebe709e6217ad62f(self.objidnum, flagorigin);
}

function function_ebe709e6217ad62f(objid, curorigin) {
  objective_setbackground(objid, 2);
  function_c97f0baa8ba1ccc6(objid, "sat_ui_hud_skirmish_waypoint_high_value_sector_star_tacmap");
  objective_setshowprogress(objid, 1);
  objective_setzoffset(objid, 0);
  objective_position(objid, curorigin + self.offset3d);
  objective_state(objid, "current");
  objective_setplayintro(objid, 0);
  objective_setownerteam(objid, "neutral");
  function_8eab38514b79538d(objid, getdvarint(@ "hash_1e0197370cf88095", 7874));
}

function function_88069276d7b3c58b(player) {
  self.curorigin = self.origin;
  offset3d = (0, 0, 7);
  gameobjects::setownerteam(player.team);
  skirmish_util::function_27e85aa699653fa1("waypoint_secure_defend", "waypoint_secure_attack", self.objidnum);
  self.var_9c5e2f45cc1cff58 function_9e33ffb39931c8d(self.objidnum, offset3d, player);
  objective_pinforclient(self.objidnum, self.var_9c5e2f45cc1cff58);
  thread function_c7f73cfe7253bbee();
}

function function_9e33ffb39931c8d(objid, offset3d, player) {
  objective_setbackground(objid, 2);
  objective_position(objid, self getEye() + offset3d);
  objective_state(objid, "current");
  objective_setplayintro(objid, 0);
  objective_setownerteam(objid, player.team);
}

function function_c7f73cfe7253bbee() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self notify(#"hash_be6e93c793773faf");
  self endon(#"hash_be6e93c793773faf");
  self endon(#"hash_2ab96b9b977e9d35");

  if(!isDefined(level.objpingdelay)) {
    level.objpingdelay = 0;
  }

  previousupdatetime = gettime();

  while(isDefined(self.var_9c5e2f45cc1cff58)) {
    objpos = self.var_9c5e2f45cc1cff58 getEye() + self.offset3d;
    objidpoolmanager::update_objective_position(self.objidnum, objpos);
    objective_ping(self.objidnum);
    currtime = gettime();

    if(currtime - previousupdatetime >= level.objpingdelay * 1000) {
      objidpoolmanager::update_objective_position(self.objidnum, objpos);
      objective_ping(self.objidnum);
      previousupdatetime = currtime;
    }

    waitframe();
  }
}

function function_1d607166f4de6f4c() {
  if(isDefined(self.objidnum)) {
    objidpoolmanager::returnobjectiveid(self.objidnum);
    self.objidnum = undefined;
  }
}

function private function_3fec787e1e063a4f() {
  level endon(#"game_ended");
  self endon(#"hash_2ab96b9b977e9d35");

  if(level.var_7ef9c9868ae8b25e) {
    while(self.currentnode < self.patrolpath.size - 1) {
      nextnode = function_fa55b91e30114fe7();
      var_62f45dca84e04d58 = 1 - distance2d(self.origin, nextnode.origin) / distance2d(self.patrolpath[self.currentnode].origin, nextnode.origin);
      var_62f45dca84e04d58 = clamp(var_62f45dca84e04d58, 0, 1);
      var_9a36202726bf2200 = (self.currentnode + var_62f45dca84e04d58) / (self.patrolpath.size - 1);
      var_9a36202726bf2200 = clamp(var_9a36202726bf2200, 0, 1);

      if(isDefined(self.var_9c5e2f45cc1cff58) && self.var_9c5e2f45cc1cff58 player::isreallyalive()) {
        objidpoolmanager::objective_show_progress(self.objidnum, 1, 0);
        objidpoolmanager::objective_show_progress(self.objidnum, 1, 0);
        objidpoolmanager::objective_set_progress(self.objidnum, var_9a36202726bf2200);
      } else if(isDefined(self.objidnum)) {
        if(var_9a36202726bf2200 != 0) {
          objidpoolmanager::objective_show_progress(self.objidnum, 1, 0);
          objidpoolmanager::objective_set_progress(self.objidnum, var_9a36202726bf2200);
        }
      }

      waitframe();
    }

    return;
  }

  var_43d6bac5feeee9ac = level.var_3a3b9a0af2ceee4 / level.var_296eaddf3f4f7675;

  while(self.var_d339769714fc98ac < var_43d6bac5feeee9ac) {
    currentprogress = clamp(self.var_d339769714fc98ac / var_43d6bac5feeee9ac, 0, 1);

    if(isDefined(self.var_9c5e2f45cc1cff58)) {
      objidpoolmanager::objective_show_progress(self.objidnum, 1, 0);
      objidpoolmanager::objective_set_progress(self.objidnum, currentprogress);
    } else if(isDefined(self.objidnum)) {
      objidpoolmanager::objective_show_progress(self.objidnum, 1, 0);
      objidpoolmanager::objective_set_progress(self.objidnum, currentprogress);
    }

    waitframe();
  }
}

function function_868bd071bd89616(player) {
  player setclientomnvar("ui_skirmishSecureStreak", self.teamprogress[player.team]);
}

function function_26591dc81efa5fe8() {
  var_af5944ba8500daa = level.var_85b177faa9935b2a.running[self.activitytype][self.activityname].var_abeeeb468698d789.triggerenterents;

  if(!var_af5944ba8500daa) {
    return;
  }

  foreach(ent in var_af5944ba8500daa) {
    if(isPlayer(ent)) {
      function_868bd071bd89616(ent);
    }
  }
}

function function_a026c6167e1bb4d3() {
  level endon(#"game_ended");
  self endon(#"hash_2ab96b9b977e9d35");

  while(true) {
    cylinder(level.var_38e34c30519dde90[self.var_9edddfe29c11591].origin, level.var_38e34c30519dde90[self.var_9edddfe29c11591].origin + (0, 0, 10000), level.var_cb87bb6555f6eb52, (1, 0, 0), 0, 10);
    cylinder(level.var_38e34c30519dde90[self.var_9edddfe29c11591].origin, level.var_38e34c30519dde90[self.var_9edddfe29c11591].origin + (0, 0, 10000), level.var_cb87bb6555f6eb52 - 100, (1, 1, 0), 0, 10);
    wait 0.01;
  }
}

function function_bc6064256266ab6b(var_90555ca669ccfcf5) {
  level endon(#"game_ended");
  self endon(#"hash_2ab96b9b977e9d35");
  self endon(#"skr_flag_picked_up");
  self endon(#"hash_b36c7798a5a015fa");
  flagorigin = var_90555ca669ccfcf5 ?? level.var_38e34c30519dde90[self.var_9edddfe29c11591].origin;

  while(true) {
    cylinder(flagorigin, flagorigin + (0, 0, 60), 20, (0, 1, 0), 0, 10);
    wait 0.01;
  }
}

function function_614baa9a0614b119(secure, player) {}

function function_c9a15a0921a98c34(secure, player) {}

function function_ab4e0b1bb14ffc51(secure, player) {}