/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4a941421347ff7df.gsc
**********************************************/

#using script_2ca303a73fb6436d;
#using script_37d9a569491ff1e0;
#using script_47366beb5ba9fa22;
#using script_49e4a4c208f44b76;
#using script_4ae1a952802852f7;
#using script_5adad3b6e57811aa;
#using script_626264ce9b97c032;
#using script_67bad8bd9685e057;
#using script_7845ba34dcf9b77b;
#using script_7a9487f45303d680;
#using script_7bf46d34c10761a4;
#using script_d74ae0b4aa21186;
#using scripts\mp\bots\bots_gametype_super_shared;

#namespace mind_config;

function createevents() {
  function_aad8f797fb852e02();
}

function function_aad8f797fb852e02() {
  var_b9b23cce1c7f97fe = 7800;
  nearby_targets::createevent(var_b9b23cce1c7f97fe);
  namespace_c11142cfacfb2826::createevent();
  interactable_fobs::createevent();
}

function function_d4ff4acc71410acb() {
  function_5db957a61d1facfa();
  return function_c5721a6eacea2886();
}

function function_c5721a6eacea2886() {
  descriptions = [];

  if(getdvarint(@ "hash_e4dae95c1ca21e20", 0)) {
    descriptions["AutoRunMap"] = mind::function_5a8d4f1e3543b4ba(&namespace_cfbf3e363210f7ae::createdecision, undefined);
    return descriptions;
  }

  descriptions["Combat"] = mind::function_5a8d4f1e3543b4ba(&namespace_95c62566abc47727::createdecision, &namespace_cf699c4c504e63f::combatconstants);
  descriptions["Wander"] = mind::function_5a8d4f1e3543b4ba(&namespace_73faf998e0ac6104::createdecision, &namespace_cf699c4c504e63f::wanderconstants);
  descriptions["CaptureFlag"] = mind::function_5a8d4f1e3543b4ba(&capture_flag::createdecision, &namespace_cf699c4c504e63f::function_7fdae62b3066f367);
  descriptions["CaptureFlagGW"] = mind::function_5a8d4f1e3543b4ba(&capture_flag_gw::createdecision, &namespace_cf699c4c504e63f::function_522644131a5491b1);
  descriptions["CaptureHardpoint"] = mind::function_5a8d4f1e3543b4ba(&capture_hardpoint::createdecision, &namespace_cf699c4c504e63f::function_876ade716e9c3a9a);
  return descriptions;
}

function function_5db957a61d1facfa() {
  if(isDefined(level.mind.personalities)) {
    return;
  }

  personalities = [];
  var_42b54816d4eb36ab = 0;
  proportions = function_d677870d61ebcf51();

  foreach(name, proportion in proportions) {
    assert(proportion >= 0, "<dev string:x24>" + name + "<dev string:x45>");
    var_42b54816d4eb36ab += proportion;
    personality = spawnStruct();
    personality.proportion = proportion;
    personality.decisionnames = function_28316fe680626ef(name);
    personalities[name] = personality;
  }

  assert(var_42b54816d4eb36ab > 0);

  foreach(personality in personalities) {
    personality.proportion /= var_42b54816d4eb36ab;
  }

  level.mind.personalities = personalities;
}

function function_d677870d61ebcf51() {
  proportions = [];
  proportions["default"] = getdvarfloat(@ "hash_dfd0051082e1f237", 1);
  proportions["sniper"] = getdvarfloat(@ "hash_8a746ee0f068d111", 0);
  proportions["babysitter"] = getdvarfloat(@ "hash_eaeeb4a12c7dcde5", 0);
  return proportions;
}

function function_28316fe680626ef(mind_personality) {
  decisionset = mind::runcallback("GetDecisionSet", mind_personality);
  var_7237854e3be197ca = decisionset;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return function_659075cc673426e2(mind_personality);
}

function private function_659075cc673426e2(mind_personality) {
  switch (mind_personality) {
    case #"hash_6191aaef9f922f96":
    case #"hash_7038dec66d8275be":
    case #"hash_79cb20639fcda706":
      return function_d7308b3b2b54a661();
    default:
      assertmsg("<dev string:x5e>");
      return;
  }
}

function function_d7308b3b2b54a661() {
  if(getdvarint(@ "hash_e4dae95c1ca21e20", 0)) {
    return ["AutoRunMap"];
  }

  return ["Combat", "Wander"];
}

function function_ad32ada0fcba9ef0() {
  assert(isDefined(self.mind_personality));
  personality = level.mind.personalities[self.mind_personality];
  assert(isDefined(personality));
  return personality.decisionnames;
}

function function_118a22c088e91252() {
  return &bots_gametype_super_shared::function_8e48d7e569f73fa2;
}

function function_9104eae940a20cf2() {
  assert(isDefined(self.mind_personality));
  gametype = game_utility::getgametype();
  botmindpersonality = self.mind_personality ?? "undefined";
  botdifficulty = self botgetdifficulty() ?? "undefined";
  return [gametype + "." + botmindpersonality + "." + botdifficulty, gametype + "." + botmindpersonality + ".*", gametype + ".*." + botdifficulty, gametype + ".*.*", "*." + botmindpersonality + "." + botdifficulty, "*." + botmindpersonality + ".*", "*.*." + botdifficulty, ""];
}

function function_45262766d75ca7f5(var_ed6895dc7a69735, matchlist) {
  for(index = 0; index < matchlist.size; index++) {
    metatag = matchlist[index];
    var_7237854e3be197ca = var_ed6895dc7a69735[metatag];

    if(isDefined(var_7237854e3be197ca)) {
      return var_7237854e3be197ca;
    }
  }

  assertmsg("<dev string:x7c>");
}