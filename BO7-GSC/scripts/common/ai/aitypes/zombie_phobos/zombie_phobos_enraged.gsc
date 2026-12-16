/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_enraged.gsc
*****************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_9b5133e30c53a4d3;

function function_2487cd4ddfbb9cdc() {
  function_3807f593c08b6aa1();
}

function function_4b6b0082c790c2a2() {}

function function_a312daddd9ac722e(taskid, params) {
  if(is_enraged()) {
    return anim.failure;
  }

  if(self.var_f6540b6336f76a68) {
    return anim.failure;
  }

  var_bf863109d9eae9d = self.var_bf863109d9eae9d ?? 0.5;
  var_bf863109d9eae9d = getdvarfloat(@ "hash_a33f13fd10bbed2e", var_bf863109d9eae9d);
  var_50bf64a7697b8e7 = self.maxhealth * var_bf863109d9eae9d;

  if(self.health > var_50bf64a7697b8e7) {
    return anim.failure;
  }

  if(self getaiblackboarddynamic("in_enraged_transformation") > 0) {
    return anim.running;
  }

  if(self getaiblackboarddynamic("enraged_requested") > 0) {
    return anim.running;
  }

  thread function_384c19f0bb871a23();
  return anim.running;
}

function is_enraged() {
  if(self getaiblackboarddynamic("is_enraged") > 0) {
    return true;
  }

  return false;
}

function function_384c19f0bb871a23() {
  self function_786bb6aa1b76c7ee("enraged_requested", 1);
  self waittill(#"enraged_start_anim");
  zombie_utils::function_a8ce00e0448cb6f0("run", "enraged", 25);
  utility::function_7c10ea82c1e305b8("enraged", "on");
  utility::function_7c10ea82c1e305b8("eye", "enraged");
  wait 2.5;
  level callback::callback("phobos_enraged_start_vo");
  callback::callback("phobos_enraged_start");
}

function private function_3807f593c08b6aa1() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3c>", "<dev string:x4a>", &function_4d4def51e274eec4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5f>", "<dev string:x6d>", &function_86a42c9c6fcf7593);
  devgui::function_77df7fe7dd273e10();
}

function private function_4d4def51e274eec4(params) {
  phobos = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x89>");

  if(isDefined(phobos)) {
    phobos function_384c19f0bb871a23();
  }
}

function private function_86a42c9c6fcf7593(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x97>", @ "hash_afec1a4f0f9e6c38");
}

function private function_4c861295994b0214() {
  return getdvarint(@ "hash_afec1a4f0f9e6c38", 0) > 0;
}

# /