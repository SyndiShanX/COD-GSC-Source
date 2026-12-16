/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1f7a0c4a27e7e186.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace namespace_69870d3a29bda576;

function autoexec init() {
  if(getdvarint(@ "hash_b42e148f11d9d225", 0) == 0) {
    return;
  }

  level.var_94e7945270937496 = [];
  level.var_fe93b2d87b86b70d = function_14c1332f43be5ca();
  function_72af222c246062ec("lootcache_looted", "lootcache_looted");
  function_72af222c246062ec("item_pickup", #"player_item_pickup");
  function_72af222c246062ec("item_manual_pickup", #"player_item_pickup");
  function_72af222c246062ec("used_item", #"player_used_item");
  function_72af222c246062ec("used_ascender", #"hash_154e9b7b9e114a2c");
  function_72af222c246062ec("mantle", #"mantle_begin");
  function_72af222c246062ec("deal_damage", #"hash_9a164c4229e3bc49");
  function_72af222c246062ec("revive_start", #"hash_4cd04b297f3576a");
  function_72af222c246062ec("crate_used", #"hash_202df9e08f5ae960");
  function_72af222c246062ec("vehicle_enter", #"player_vehicle_enter");
  function_72af222c246062ec("swim_enter", #"hash_217a0a0536f749b8");
}

function function_72af222c246062ec(var_469072f93ecbd83b, callbackname) {
  if(getdvarint(@ "hash_b42e148f11d9d225", 0) == 0) {
    return;
  }

  if(isDefined(var_469072f93ecbd83b) && isDefined(callbackname) && arraycontains(level.var_fe93b2d87b86b70d, var_469072f93ecbd83b)) {
    level.var_94e7945270937496[callbackname] = function_db9188039354c695(var_469072f93ecbd83b);
  }
}

function function_6b1acbf1e055f37f() {
  if(getdvarint(@ "hash_b42e148f11d9d225", 0) == 0) {
    return;
  }

  foreach(player in level.players) {
    if(isbot(player)) {
      continue;
    }

    player thread function_c869b26cf6f7875d();
  }

  level callback::add(#"player_connect", &function_87b129bb3544ed43);
}

function function_87b129bb3544ed43(params) {
  if(!isDefined(self.pers["passedAFKActions"])) {
    thread function_c869b26cf6f7875d();
  }
}

function private function_14c1332f43be5ca() {
  var_615853f226545b40 = getDvar(@ "hash_df77ba0fe5525046", "");
  return strtok(var_615853f226545b40, "|");
}

function private function_c869b26cf6f7875d() {
  self.pers["passedAFKActions"] = 0;
  self.pers["passedAFKTime"] = gettime();

  if(isDefined(level.gametypebundle.var_25acead60a233819)) {
    foreach(activity in level.gametypebundle.var_25acead60a233819) {
      callback::add(activity.var_cb7c429c22d88f0, &function_448d3c637303a216);
    }

    return;
  }

  foreach(callbackname, var_74713542c89d8448 in level.var_94e7945270937496) {
    function_358ba564bd6c2fc7(callbackname, var_74713542c89d8448);
  }
}

function private function_448d3c637303a216(params) {
  if(isDefined(level.var_f5c49cf37c68f91c)) {
    [[level.var_f5c49cf37c68f91c]]();
    return;
  }

  self.pers["passedAFKActions"] = 1;
}

function private function_c4d0b3ce7ba184f9(var_469072f93ecbd83b) {
  function_448d3c637303a216();
  function_621c7bb5f46c94ec(var_469072f93ecbd83b);

  foreach(callbackname, var_74713542c89d8448 in level.var_94e7945270937496) {
    callback::remove(callbackname, var_74713542c89d8448);
  }
}

function private function_358ba564bd6c2fc7(callbackname, var_74713542c89d8448) {
  callback::add(callbackname, var_74713542c89d8448);
}

function private function_db9188039354c695(var_469072f93ecbd83b) {
  switch (var_469072f93ecbd83b) {
    case #"hash_f35d8fda8f5aa137":
      return &function_f6655ad1f193c25a;
    case #"hash_1d7eb4d6d396ade3":
      return &function_d23118be0bc54c20;
    case #"hash_bc7b2c50024e8e42":
      return &function_61c65431c476a22f;
    case #"hash_1a8b7a3e72d9b2fe":
      return &function_8fc61982cf5c5b61;
    case #"hash_9f8737fb9ab2a0f4":
      return &function_87f433fde5dc44fb;
    case #"hash_35405ef168cb4d6":
      return &function_8e4f583d89a6427f;
    case #"hash_4c53b9b48093b141":
      return &function_e0fc87bd391d7506;
    case #"hash_dbe2633d2a345647":
      return &function_bd21c6252831f1e;
    case #"hash_96ddd5f832ddad78":
      return &function_e8bad271bd5cb4d;
    case #"hash_8661f460881c12d6":
      return &function_a64bf54ccd491229;
    case #"hash_ecfa236e8409ce40":
      return &function_74ecf4a57a6c5605;
  }
}

function private function_621c7bb5f46c94ec(var_469072f93ecbd83b) {
  player = self;
  eventparams = ["action", getxhash(var_469072f93ecbd83b)];
  player dlog_recordplayerevent("dlog_event_player_afk_action_passed", eventparams);
}

function private function_f6655ad1f193c25a(params, additionalparams) {
  function_c4d0b3ce7ba184f9("lootcache_looted");
}

function private function_d23118be0bc54c20(params, additionalparams) {
  function_c4d0b3ce7ba184f9("item_pickup");
}

function private function_61c65431c476a22f(params, additionalparams) {
  if(params.autouse) {
    return;
  }

  function_c4d0b3ce7ba184f9("item_manual_pickup");
}

function private function_8fc61982cf5c5b61(params, additionalparams) {
  function_c4d0b3ce7ba184f9("used_item");
}

function private function_87f433fde5dc44fb(params, additionalparams) {
  function_c4d0b3ce7ba184f9("used_ascender");
}

function private function_8e4f583d89a6427f(params, additionalparams) {
  function_c4d0b3ce7ba184f9("mantle");
}

function private function_e0fc87bd391d7506(params, additionalparams) {
  function_c4d0b3ce7ba184f9("deal_damage");
}

function private function_bd21c6252831f1e(params, additionalparams) {
  function_c4d0b3ce7ba184f9("revive_start");
}

function private function_e8bad271bd5cb4d(params, additionalparams) {
  function_c4d0b3ce7ba184f9("crate_used");
}

function private function_a64bf54ccd491229(params, additionalparams) {
  function_c4d0b3ce7ba184f9("vehicle_enter");
}

function private function_74ecf4a57a6c5605(params, additionalparams) {
  function_c4d0b3ce7ba184f9("swim_enter");
}