/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_32d93a194074fa6a.gsc
**********************************************/

#using script_6981400abfcd765c;
#using scripts\common\telemetry_utils;

#namespace ftue_tip;

function ftue_tip_init(var_3b581115eee4dfcc) {
  if(ftue_progress::ftue_enabled()) {
    var_9ba9b49ab90e094e = getscriptbundle(var_3b581115eee4dfcc);

    if(isDefined(var_9ba9b49ab90e094e)) {
      function_75cd26b36c26deb9(var_9ba9b49ab90e094e);
    }
  }
}

function function_197c6dbd7e501a20(var_6091cbcfc07a37d1) {
  var_8260aba025c68d4 = [];
  var_8260aba025c68d4["ALL"] = -1;
  var_8260aba025c68d4["NONE"] = 0;
  var_8260aba025c68d4["LOW"] = 1;
  var_8260aba025c68d4["MID"] = 2;
  var_8260aba025c68d4["HIGH"] = 3;
  var_8260aba025c68d4["EXPERT"] = 4;
  return var_8260aba025c68d4[var_6091cbcfc07a37d1] ?? var_8260aba025c68d4["ALL"];
}

function function_1c01fc6e2467944e(var_ed6077b03f130d99) {
  var_3ddbf71141ca67dc = [];
  var_3ddbf71141ca67dc["LOW"] = 10;
  var_3ddbf71141ca67dc["MED"] = 20;
  var_3ddbf71141ca67dc["HIGH"] = 30;
  var_3ddbf71141ca67dc["HIGHEST"] = 40;
  var_3ddbf71141ca67dc["TOP"] = 60;
  return var_3ddbf71141ca67dc[var_ed6077b03f130d99] ?? var_3ddbf71141ca67dc["LOW"];
}

function ftue_tip_initplayer() {
  self.var_6e713f2014b8fe0c = spawnStruct();
  function_55ac6801568cdf99(0);
}

function private function_75cd26b36c26deb9(list_bundle) {
  level.ftuetips_table = [];
  level.var_877b4af438da68bf = [];
  index = 1;

  foreach(bundle in list_bundle.ftuetips_list) {
    ftuetip_ref = bundle.ref;

    if(isDefined(ftuetip_ref)) {
      tip = spawnStruct();
      tip.id = index;
      tip.bundle = bundle.bundle;
      level.ftuetips_table[ftuetip_ref] = tip;
      level.var_877b4af438da68bf[index] = ftuetip_ref;
    }

    index++;
  }
}

function function_bb643ddeb2f6e3fc() {
  assert(isPlayer(self));
  return istrue(self.ftuetips_enabled);
}

function function_c9cca7ed21647155(ref, params = spawnStruct()) {
  if(!isDefined(level.ftuetips_table)) {
    return;
  }

  assert(isPlayer(self));

  if(params.sound) {
    self playlocalsound("uin_tip_appearance");
  }

  if(isDefined(params.waittimeoverride)) {
    self.waittimeoverride = params.waittimeoverride;
  }

  function_64f14e3754f5b3d3(ref, params.callback, params.duration);
}

function function_c2198fe46a43aff8(tipindex, data) {
  if(!ftue_progress::ftue_enabled()) {
    return;
  }

  assert(isint(tipindex) && tipindex >= 0 && tipindex < 100, "<dev string:x24>" + tipindex);
  keyhash = getxhash(data.key);
  level.var_a0091bd8bb5fd717 = level.var_a0091bd8bb5fd717 ?? {};
  level.var_a0091bd8bb5fd717.contextualtips = level.var_a0091bd8bb5fd717.contextualtips ?? [];
  level.var_13483806c100ad3e = level.var_13483806c100ad3e ?? [];
  level.var_2e3590a0be8bd1ef = level.var_2e3590a0be8bd1ef ?? [];
  level.var_a0091bd8bb5fd717.contextualtips[keyhash] = data;
  level.var_13483806c100ad3e[tipindex] = keyhash;
  level.var_2e3590a0be8bd1ef[keyhash] = tipindex;
}

function function_d454ba9425f5164c(tipid, key, condfunc, execfunc, var_887f369888f42d5b, priority, notificationid, inprematch) {
  data = {
    #inprematch: inprematch ?? 0, #notificationid: notificationid ?? "currentContextualTipCompleted", #execfunc: execfunc ?? &function_517f769824070ef6, #condfunc: condfunc ?? &function_60a29644e3a7c4, #priority: priority ?? 30, #var_887f369888f42d5b: var_887f369888f42d5b ?? [0, 1, 2, 3], #key: key, #id: tipid
  };
  function_c2198fe46a43aff8(tipid, data);
}

function function_71074e02901b1265(var_9abe56897693a283, var_2569bbde753d6277, condfunc, execfunc) {
  var_887f369888f42d5b = [];

  foreach(expertise in var_2569bbde753d6277.var_887f369888f42d5b) {
    var_887f369888f42d5b[var_887f369888f42d5b.size] = function_197c6dbd7e501a20(expertise.var_812f4262086d904a);
  }

  if(var_887f369888f42d5b.size == 0) {
    var_887f369888f42d5b = [0, 1, 2, 3];
  }

  var_dd8cecd01ff5f6a2 = {
    #var_a8e58134d734dee5: var_2569bbde753d6277.var_a8e58134d734dee5, #var_891c1e15e69a5293: var_9abe56897693a283
  };
  data = {
    #inprematch: var_2569bbde753d6277.inprematch ?? 0, #notificationid: var_2569bbde753d6277.var_85e2a5d9ee80e7f2 ? "currentContextualTipCompleted" : "currentContextualTipAborted", #execfunc: execfunc ?? &function_517f769824070ef6, #var_dd8cecd01ff5f6a2: var_dd8cecd01ff5f6a2, #condfunc: &function_f246c5e69ecaf1b0, #priority: function_1c01fc6e2467944e(var_2569bbde753d6277.priority), #var_887f369888f42d5b: var_887f369888f42d5b, #key: var_9abe56897693a283, #id: var_2569bbde753d6277.id
  };
  function_be701115362b5193(var_9abe56897693a283, var_2569bbde753d6277.var_fee57a1a659ebc03);
  function_c2198fe46a43aff8(var_2569bbde753d6277.id, data);
}

function function_be701115362b5193(var_891c1e15e69a5293, var_fee57a1a659ebc03) {
  level.var_11133cb0607b498f = level.var_11133cb0607b498f ?? {};
  level.var_11133cb0607b498f.var_3128982b9edb0001 = level.var_11133cb0607b498f.var_3128982b9edb0001 ?? [];
  level.var_11133cb0607b498f.var_3128982b9edb0001[var_891c1e15e69a5293] = [];
  var_81b93d3cf5844830 = level.var_11133cb0607b498f.var_3128982b9edb0001[var_891c1e15e69a5293];

  foreach(step in var_fee57a1a659ebc03) {
    params = {
      #var_9b3000a2f37ff90f: step.var_7aab10ae09d48477 == "int" ? step.var_cc9063caae1fe580 : step.var_f6ae8e62fc3b476b, #datakey: step.datakey, #callbacktype: step.callbacktype, #callbackname: step.callbackname, #var_891c1e15e69a5293: var_891c1e15e69a5293
    };
    var_81b93d3cf5844830[step.datakey] = step.var_7aab10ae09d48477 == "int" ? 0 : 0;
    [[level.var_11133cb0607b498f.var_7df46f7e792a7ed[step.var_d74b3b83b5107d61]]](params);
  }
}

function function_f246c5e69ecaf1b0(var_dd8cecd01ff5f6a2) {
  var_891c1e15e69a5293 = var_dd8cecd01ff5f6a2.var_891c1e15e69a5293;

  foreach(step in var_dd8cecd01ff5f6a2.var_a8e58134d734dee5) {
    params = {
      #var_dec8a38453275dcb: step.loots, #var_9b3000a2f37ff90f: step.var_7aab10ae09d48477 == "int" ? step.var_cc9063caae1fe580 : step.var_f6ae8e62fc3b476b, #datakey: step.datakey, #var_891c1e15e69a5293: var_891c1e15e69a5293
    };
    result = [[level.var_11133cb0607b498f.var_676d11a91d9e3069[step.conditionalfunction]]](params);

    if(result && step.var_ce8d07aa49877c45) {
      ftue_progress::function_d00c0941d634466b(level.var_2e3590a0be8bd1ef[var_891c1e15e69a5293]);
      continue;
    }

    if(!result && !step.var_ce8d07aa49877c45) {
      return false;
    }
  }

  return true;
}

function function_60a29644e3a7c4(params) {
  return true;
}

function function_517f769824070ef6(tipid, notificationid) {
  function_c9cca7ed21647155(tipid);
  waitframe();
  self notify(notificationid);
}

function private function_64f14e3754f5b3d3(ref, callback, duration) {
  if(!isPlayer(self)) {
    return;
  }

  ftuetip_id = function_9cc52f74c008f3f7(ref);

  if(!isDefined(ftuetip_id)) {
    assertmsg("<dev string:x50>" + ref + "<dev string:x7d>");
    return;
  }

  function_55ac6801568cdf99(ftuetip_id);
  self setftuetipid(ftuetip_id);
  thread function_a96df8f20bd6b51a(ref, 0);
  self notify(#"hash_a955c6c4a519b56");

  if(isDefined(duration)) {
    wait duration;
    function_953a5a3682bc5957();
  }
}

function function_84dafc5c5a3f97ff(ref, issucceed, params) {
  if(!isDefined(ref)) {
    assertmsg("<dev string:xad>" + ref + "<dev string:xd5>" + level.ftuetips_table);
    return;
  }

  if(!isDefined(self)) {
    return;
  }

  if(!isDefined(params)) {
    params = spawnStruct();
  }

  if(!function_a23b3ba313ea096()) {
    function_c9cca7ed21647155(ref);
    ftue_tip_wait(1, params.duration);
  }

  if(params.sound) {
    sound = "uin_tip_complete";

    if(!issucceed) {
      sound = "uin_tip_failed";
    }

    self playlocalsound(sound);
  }

  function_ab381037b06a31b2(ref, issucceed);
  result = "SUCCESS";

  if(!issucceed) {
    result = "FAILED";
  }

  thread function_a96df8f20bd6b51a(ref, 1, result);
  ftue_tip_wait(0.8, params.duration);
  function_953a5a3682bc5957(params.duration);
}

function function_e1b6c8c6f8f3dc45(issucceeded, params) {
  tipid = function_18b4e3afc3869bc5();

  if(tipid == 0) {
    return;
  }

  tipref = function_43d52df2874e8a0(tipid);
  assert(isDefined(tipref));
  function_84dafc5c5a3f97ff(tipref, issucceeded, params);
}

function function_ab381037b06a31b2(ref, issucceed) {
  if(!isDefined(level.ftuetips_table)) {
    return;
  }

  assert(isPlayer(self));
  function_ef5b05e5d4c2490e(ref, function_dd08872ebcb290a0(issucceed));
}

function private function_ef5b05e5d4c2490e(ref, newstate) {
  if(!isPlayer(self)) {
    return;
  }

  self setftuetipstate(newstate);
}

function private function_dd08872ebcb290a0(issucceed) {
  newstate = 0;

  if(isDefined(issucceed)) {
    if(issucceed) {
      newstate = 1;
    } else {
      newstate = 2;
    }
  }

  return newstate;
}

function function_953a5a3682bc5957(overridewaittime) {
  function_55ac6801568cdf99(0);
  self clearftuetip();
  ftue_tip_wait(0.5, overridewaittime);
}

function private ftue_tip_wait(defaultwaittime, overridewaittime) {
  waittime = defaultwaittime;

  if(isDefined(overridewaittime)) {
    waittime = overridewaittime;
  }

  if(waittime > 0) {
    wait waittime;
  }
}

function function_817c1ed230cb866c(callback) {
  if(isDefined(callback)) {
    thread function_4555cd2d3c58f035(callback);
  }
}

function private function_4555cd2d3c58f035(callback) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(!isDefined(self.var_6e713f2014b8fe0c)) {
    return;
  }

  if(!isDefined(callback)) {
    return;
  }

  while(true) {
    self waittill(#"luinotifyserver", event, value);

    if(event == "ftuetip_completed") {
      if(value == function_18b4e3afc3869bc5()) {
        tipref = function_43d52df2874e8a0(value);

        if(isDefined(tipref)) {
          self[[callback]](tipref);
          return;
        }
      }
    }
  }
}

function private function_43d52df2874e8a0(index) {
  return level.var_877b4af438da68bf[index];
}

function private function_9cc52f74c008f3f7(tip_ref) {
  id = level.ftuetips_table[tip_ref].id;
  return id;
}

function function_cd5fd90805a9ca0c(tip_ref) {
  id = level.ftuetips_table[tip_ref].bundle;
  return id;
}

function private function_a23b3ba313ea096() {
  return self.var_6e713f2014b8fe0c.ftuetipid != 0;
}

function private function_18b4e3afc3869bc5() {
  return self.var_6e713f2014b8fe0c.ftuetipid;
}

function private function_55ac6801568cdf99(newid) {
  self.var_6e713f2014b8fe0c.ftuetipid = newid;
}

function private function_a96df8f20bd6b51a(ref, finished, result) {
  tipid = function_cd5fd90805a9ca0c(ref);
  var_9afa0298d9070e0d = [#"stepname", #"stepnumber", #"issingle", #"ismandatory", #"isautomatic"];
  telemetrydata = getscriptbundlefieldvalues(hashcat(%"hash_6b016976aff9ae9f", tipid), var_9afa0298d9070e0d);
  assert(isDefined(telemetrydata), "<dev string:xf1>" + tipid);

  if(!function_e8ca6a3a523ace55(telemetrydata)) {
    return;
  }

  telemetrydata.player = self;
  callback = "mobile_ftue_step_start";

  if(telemetrydata.issingle) {
    telemetrydata.result = "SUCCESS";
    callback = "mobile_ftue_step_single";
  } else if(finished) {
    telemetrydata.result = result;
    callback = "mobile_ftue_step_finished";
  }

  telemetry_utils::function_af2d366f9522f76f(callback, telemetrydata);
}

function private function_e8ca6a3a523ace55(telemetrydata) {
  return telemetrydata.stepname;
}