/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_15b3eaa4f332b304.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_762e73cd6088bff;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace skill_sprint_shot;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"sprint_shot", &init);
}

function init() {
  utility::registersharedfunc(#"sprint_shot", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"sprint_shot", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  perk::giveperk("specialty_sprintfire");

  if(var_337abaf6a67108d0.var_cc7daab17cdfb326) {
    thread function_e31cb4e0f5f8c219(var_337abaf6a67108d0.var_cc7daab17cdfb326);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  function_6db9e994bb3709af();
  perk::removeperk("specialty_sprintfire");
  self notify(#"hash_618e61cc5baf8952");
}

function private function_e31cb4e0f5f8c219(var_944a6c3e54221fe7) {
  self notify(#"hash_af9c22f517ca63d8");
  self endon(#"hash_af9c22f517ca63d8");
  self endon(#"death_or_disconnect");
  self endon(#"hash_618e61cc5baf8952");

  if(!isDefined(level.var_76ba9cb0cea6cb56)) {
    level.var_76ba9cb0cea6cb56 = throttle::throttle_initialize("skill_sprint_shot", 4);
  }

  while(true) {
    throttle::throttle_wait_in_queue(level.var_76ba9cb0cea6cb56, self);

    if(self playerads() >= 1) {
      function_75c320e7ffa8562b(var_944a6c3e54221fe7);
    } else {
      function_6db9e994bb3709af();
    }

    waitframe();
  }
}

function private function_75c320e7ffa8562b(var_944a6c3e54221fe7) {
  scaler = var_944a6c3e54221fe7 - 1;
  var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

  if(var_6b3038b8c446034e) {
    if(!common::function_8ff835bf23198a0("skill_sprint_shot")) {
      common::function_ac4bf3256b2545e3("skill_sprint_shot", scaler);
      weapons::updatemovespeedscale();
    }

    return;
  }

  if(!weapons::function_67041fa03f87323c("skill_sprint_shot")) {
    weapons::addextramovespeed("skill_sprint_shot", scaler);
    weapons::updatemovespeedscale();
  }
}

function private function_6db9e994bb3709af() {
  var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

  if(var_6b3038b8c446034e) {
    if(common::function_8ff835bf23198a0("skill_sprint_shot")) {
      common::function_d85a92c557ea5a52("skill_sprint_shot");
      weapons::updatemovespeedscale();
    }

    return;
  }

  if(weapons::function_67041fa03f87323c("skill_sprint_shot")) {
    weapons::removeextramovespeed("skill_sprint_shot");
    weapons::updatemovespeedscale();
  }
}