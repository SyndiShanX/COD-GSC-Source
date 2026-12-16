/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_42dce9db67f42567.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace namespace_90bf81e33db2e672;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"fast_revive", &init);
}

function init() {
  utility::registersharedfunc(#"fast_revive", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"fast_revive", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"hash_8a9074faaf7b732f", &function_b0f8cce4da821455);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"fast_revive"][rarity];
  self.var_a12ec60b3cfebf6b = var_337abaf6a67108d0.var_362c92bea07858d8;
  self.var_b28ff570ea60bd03 = var_337abaf6a67108d0.var_153f299b1b087952;

  if(self.var_b28ff570ea60bd03) {
    function_c890f8746cd9d2e0(var_337abaf6a67108d0);
  }

  return true;
}

function private function_c890f8746cd9d2e0(var_337abaf6a67108d0) {
  var_39cb857719e8f3ce = var_337abaf6a67108d0.var_51b5e59c7abcfdf0;
  var_963c41ac208982e5 = var_337abaf6a67108d0.var_a49923b76e3cc161;
  var_7913e6efdb008c72 = var_337abaf6a67108d0.var_1890cb6406f4309d;
  assert(var_39cb857719e8f3ce && isDefined(var_963c41ac208982e5) || var_7913e6efdb008c72, "<dev string:x24>" + getxhashsourcename(var_337abaf6a67108d0.skillref) + "<dev string:x45>" + var_337abaf6a67108d0.skilllevel);
  self.var_e45918908d454e36 = {
    #var_214bf1dc7f5f641c: var_7913e6efdb008c72 ?? 0, #var_af317469312285eb: var_963c41ac208982e5 ?? 1, #var_7cf7a17f704f0679: var_39cb857719e8f3ce ?? 0
  };
}

function private function_c51f1692ecb73bfe() {
  if(self.var_b28ff570ea60bd03) {
    self notify(#"hash_ccb50a769dafe144");
    function_4a18866b788015e7();
    self.var_e45918908d454e36 = undefined;
    self.var_b28ff570ea60bd03 = undefined;
  }

  self.var_a12ec60b3cfebf6b = undefined;
}

function private function_b0f8cce4da821455(params) {
  reviver = params.reviver;
  var_3546bad88653893c = reviver.var_e45918908d454e36 ?? self.var_e45918908d454e36;
  var_333aa8386107975 = reviver.var_b28ff570ea60bd03 ?? self.var_b28ff570ea60bd03;

  if(!var_333aa8386107975 || !var_3546bad88653893c) {
    return;
  }

  if(!params.selfrevive) {
    thread function_b7f94cc2a3fcd9b8(var_3546bad88653893c, reviver);
  }

  reviver thread function_b7f94cc2a3fcd9b8(var_3546bad88653893c, reviver);
}

function private function_b7f94cc2a3fcd9b8(var_31389415574c377f, reviver) {
  self notify("93e7ae64f910e133");
  self endon("93e7ae64f910e133");
  self endon(#"disconnect");
  self endon(#"hash_ccb50a769dafe144");

  if(var_31389415574c377f.var_7cf7a17f704f0679) {
    function_a2890766f17296c6(var_31389415574c377f.var_af317469312285eb);
  }

  if(var_31389415574c377f.var_214bf1dc7f5f641c && self == reviver) {
    function_57c47e0afb013dae(var_31389415574c377f.var_214bf1dc7f5f641c);
  }

  utility::waittill_notify_or_timeout("death", var_31389415574c377f.var_7cf7a17f704f0679);
  function_4a18866b788015e7();
}

function private function_a2890766f17296c6(var_8c11ac947531381d) {
  var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

  if(var_6b3038b8c446034e) {
    common::function_1f09590404e452e4("skill_healthy_revival", var_8c11ac947531381d);
  } else {
    weapons::function_4512b7715789e4cf("skill_healthy_revival", var_8c11ac947531381d);
  }

  weapons::updatemovespeedscale();
}

function private function_4a18866b788015e7() {
  var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

  if(var_6b3038b8c446034e) {
    if(common::function_8ff835bf23198a0("skill_healthy_revival")) {
      common::function_d85a92c557ea5a52("skill_healthy_revival");
    }
  } else if(weapons::function_8131aea7eb196354("skill_healthy_revival")) {
    weapons::function_986fc44dada307f4("skill_healthy_revival");
  }

  weapons::updatemovespeedscale();
}

function private function_57c47e0afb013dae(var_bfd9a1b518cc6aa6) {
  var_135e34021a3776b7 = int(self.maxhealth * var_bfd9a1b518cc6aa6);
  self.health = clampint(var_135e34021a3776b7 + self.health, 0, self.maxhealth);
}