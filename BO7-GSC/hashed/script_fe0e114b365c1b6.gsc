/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_fe0e114b365c1b6.gsc
*********************************************/

#using script_27f04264fa1bb0cd;
#using script_4ce55cfc81c444ad;
#using script_547ba35b29c2bc7f;
#using scripts\common\system;

#namespace namespace_6c5e4059c3f00303;

function private autoexec __init__system__() {
  system::register(#"hash_a8bd87855584e660", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"gem", #"use", &function_15405898cbc4039c);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"gem", #"hash_1f119304435ec399", &function_ad5f01fe70e9ffad);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"gem", #"hash_3836c356bfe5bc30", &function_2c983537c15e53e7);
}

function function_f1b5ce25161ea3cb(scriptable, count, positioningresults, spawnoptions) {}

function private function_15405898cbc4039c(params) {
  item = params.scriptable;
  player = params.player;

  if(item.inuse) {
    return;
  }

  if(item.scale > 8.5) {
    player namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("ztron_happy"));
  }

  player namespace_e6385ecb35c7ab63::function_2b536a925758bb71();
  item namespace_bf36a39c10a995db::function_f580915d21ddba69(player, undefined, 2, &function_799e25f3799eedfc);
}

function private function_799e25f3799eedfc(item) {
  if(item getscriptableparthasstate("body", "trail")) {
    item setscriptablepartstate("body", "trail");
  }
}

function private function_2c983537c15e53e7(params) {
  if(isDefined(params.launchforce)) {
    params.var_5325ac948384b241 = 0;
  }

  if(!isDefined(params.scale)) {
    params.scale = function_d28afb59911eacbe();
  }

  return params;
}

function function_d28afb59911eacbe() {
  t = randomfloat(1);

  if(t < 0.9) {
    return randomfloatrange(1, 2);
  }

  if(t < 0.98) {
    return randomfloatrange(1, 5);
  }

  return randomfloatrange(1, 10);
}

function private function_ad5f01fe70e9ffad(item, params) {
  if(isDefined(item)) {
    item function_b398682b38f521f5(1);
    item.scale = params.scale;

    if(isDefined(params.overridestate) && item getscriptableparthasstate("body", params.overridestate)) {
      item setscriptablepartstate("body", params.overridestate);
    }

    if(isDefined(params.launchforce)) {
      item physicslaunchserver(item.origin, params.launchforce * 15);

      if(!params.shootable) {
        item thread function_1eebc767b7091a96();
      }
    } else if(!params.shootable) {
      item notsolid();
    }

    if(isDefined(params.var_94a6561aeb9877de)) {
      item.scale = params.var_94a6561aeb9877de;
    }
  }
}

function private function_1eebc767b7091a96() {
  self endon(#"death");
  wait 0.1;

  while(isDefined(self)) {
    bodyid = self physics_getbodyid(0);
    linearvelocity = physics_getbodylinvel(bodyid);

    if(length(linearvelocity) == 0) {
      self notsolid();
      break;
    }

    wait 0.1;
  }
}