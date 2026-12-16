/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7faf11ca8ed160ac.gsc
**********************************************/

#using scripts\mp\augments\phd_flopper_augments.gsc;
#using script_459d37d348a75c7f;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace namespace_ec7416fdf6567fb1;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"super_slider", &init);
}

function private init() {
  utility::registersharedfunc(#"super_slider", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"super_slider", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"super_slider"][rarity];
  thread function_dcc0ad159dd2b87d(var_337abaf6a67108d0);
  var_ba0890c49907dd6c = var_337abaf6a67108d0.var_4a43cd5b805b8db4;

  if(var_ba0890c49907dd6c > 0) {
    self.var_a392c09f10172340 = var_ba0890c49907dd6c;
    thread function_dd5644f23a125c59(var_ba0890c49907dd6c);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_89ea9f09b2460457");

  if(self.var_a392c09f10172340) {
    self notify(#"hash_de2a28b1060f6329");
    var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

    if(var_6b3038b8c446034e) {
      if(common::function_8ff835bf23198a0("skill_super_slider_fast_sprint")) {
        common::function_d85a92c557ea5a52("skill_super_slider_fast_sprint");
      }
    } else if(weapons::function_67041fa03f87323c("skill_super_slider_fast_sprint")) {
      weapons::removeextramovespeed("skill_super_slider_fast_sprint");
    }

    weapons::updatemovespeedscale();
  }
}

function private function_dcc0ad159dd2b87d(var_337abaf6a67108d0) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_89ea9f09b2460457");
  childthread namespace_4aba393c6a2de91a::function_ba18f0bad6c5c091(var_337abaf6a67108d0.var_a72bcf6a9ec52048, 1);
}

function private function_dd5644f23a125c59(var_8c11ac947531381d) {
  self notify("61fd0329eaadb385");
  self endon("61fd0329eaadb385");
  self endon(#"death_or_disconnect");
  self endon(#"hash_de2a28b1060f6329");

  while(true) {
    self waittill(#"sprint_begin");
    var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

    if(var_6b3038b8c446034e) {
      common::function_983eeeeb432f3d8("skill_super_slider_fast_sprint", undefined, undefined, undefined, var_8c11ac947531381d);
    } else {
      weapons::addextramovespeed("skill_super_slider_fast_sprint", var_8c11ac947531381d);
    }

    weapons::updatemovespeedscale();
    utility::waittill_any("death", "sprint_end");

    if(var_6b3038b8c446034e) {
      common::function_d85a92c557ea5a52("skill_super_slider_fast_sprint");
    } else {
      weapons::removeextramovespeed("skill_super_slider_fast_sprint");
    }

    weapons::updatemovespeedscale();
    waitframe();
  }
}