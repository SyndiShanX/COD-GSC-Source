/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_34480588ab049163.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_4ce55cfc81c444ad;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_c9144136d44580e6;

function private autoexec __init__system__() {
  system::register(#"hash_b9fce2e6aec4ea4b", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"magnet", #"use", &function_71bffcfa98157c3f);
  utility::add_fx("vfx_ztron_magnet", "vfx_sat_zm_magnet_ring_zdo_ztron");
  utility::add_fx("vfx_ztron_magnet_fade", "vfx_sat_zm_magnet_ring_fade_ztron");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_magnet_lp", "evt_ztron_pickup_magnet_active_lp", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_magnet_fade_OS", "evt_ztron_pickup_magnet_active_end");
  level thread function_884c98cd00b56ac6();
}

function function_71bffcfa98157c3f(params) {
  player = params.player;
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  function_b92c24c0c07a31bd(player, itemdata.duration);
}

function function_b92c24c0c07a31bd(player, duration) {
  player endon(#"disconnect");
  player endon(#"death");

  if(isDefined(player.ztron.var_ba3fa9db1128c069)) {
    player.ztron.var_ba3fa9db1128c069 notify(#"expired");
  }

  waitframe();
  var_ba3fa9db1128c069 = utility::spawn_model("tag_origin", player.origin);
  var_ba3fa9db1128c069.var_94aa2bee2b8fd1c2 = squared(400);

  if(player.ztron.var_2588c7465d7536b2 & 524288) {
    var_ba3fa9db1128c069.var_94aa2bee2b8fd1c2 = int(squared(400) * 1.5);
    duration *= 1.5;
  }

  player.ztron.var_ba3fa9db1128c069 = var_ba3fa9db1128c069;
  level.ztron.var_8903038a140bdc6d[level.ztron.var_8903038a140bdc6d.size] = var_ba3fa9db1128c069;
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_magnet_lp", undefined, var_ba3fa9db1128c069);
  playFXOnTag(utility::getfx("vfx_ztron_magnet"), var_ba3fa9db1128c069, "tag_origin");
  var_ba3fa9db1128c069 thread function_b9ef95c5d865964d(player);
  var_ba3fa9db1128c069 thread function_dbeac90b8f1a4a0b(player);
  var_ba3fa9db1128c069 thread function_3c390c864c0a9fa0(player);
  namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("ztron_item_magnet_group"));
  duration = player namespace_5dacfe5e65973b06::function_10777122eee28fa8(duration);

  while(!namespace_bf36a39c10a995db::function_4b0636e7b2fc461f()) {
    waitframe();
  }

  wait duration;
  namespace_c6844df2197438db::function_7f6675ec960961b3(var_ba3fa9db1128c069);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_magnet_fade_OS", var_ba3fa9db1128c069.origin);
  var_ba3fa9db1128c069 notify(#"expired");
}

function private function_99a5fcdf9057076c(item) {
  if(isDefined(self.var_9e9f4765a006b71c)) {
    return [[self.var_9e9f4765a006b71c]](item);
  }

  if(item.inuse) {
    return 0;
  }

  bundlename = namespace_bf36a39c10a995db::function_2f7a695f25056625(item);
  itemtype = getscriptbundlefieldvalue(bundlename, #"hash_19d96f2896a51b3");
  return itemtype == #"money" || itemtype == #"coin" || itemtype == #"boost" || itemtype == #"nuke";
}

function private function_884c98cd00b56ac6() {
  self notify(#"hash_738bd6ee369c4aef");
  self endon(#"hash_738bd6ee369c4aef");
  level endon(#"ztron_game_is_over");
  level.ztron.var_8903038a140bdc6d = [];

  while(true) {
    waitframe();

    if(level.ztron.var_8903038a140bdc6d.size == 0) {
      continue;
    }

    foreach(item in level.ztron.itemdef.spawneditems) {
      if(!isDefined(item)) {
        continue;
      }

      foreach(orb in level.ztron.var_8903038a140bdc6d) {
        if(!isDefined(orb)) {
          continue;
        }

        if(!orb function_99a5fcdf9057076c(item)) {
          continue;
        }

        distsq = distancesquared(orb.origin, item.origin);
        var_5c2e474d453e6b5d = orb.var_94aa2bee2b8fd1c2 ?? squared(400);

        if(isDefined(level.ztron.var_d96c0f30b7a3a11e)) {
          var_5c2e474d453e6b5d = level.ztron.var_d96c0f30b7a3a11e;
        }

        if(distsq > var_5c2e474d453e6b5d) {
          continue;
        }

        if(isent(item)) {
          target = item;
        } else {
          item thread namespace_bf36a39c10a995db::function_bae0ccef6b0adbca();
          target = item.org;
        }

        if(!isDefined(target)) {
          continue;
        }

        var_208a6a73417f7ed0 = item.var_208a6a73417f7ed0 ?? 10;
        var_208a6a73417f7ed0 = level.ztron.var_3cc1134d2808a4e1 ?? var_208a6a73417f7ed0;
        var_92d067146e3895b4 = vectorNormalize(orb.origin - target.origin);
        scale = (var_5c2e474d453e6b5d - distsq) / var_5c2e474d453e6b5d * var_208a6a73417f7ed0;
        movevec = var_92d067146e3895b4 * scale;
        target.origin += movevec;
        item notify(#"attracted");
        item thread function_e9b4227897d6e2bb(orb);
      }
    }
  }
}

function function_e9b4227897d6e2bb(attractor) {
  self notify(#"hash_102e3006729cf48f");
  self endon(#"hash_102e3006729cf48f");
  self endon(#"attracted");
  self endon(#"death");
  msg = attractor utility::waittill_any_return("expired", "death");
  target = isent(self) ? self : self.org;

  if(isDefined(target)) {
    var_9e1a89b22e702898 = 32;
    pos = getgroundposition(target.origin, 32) + (0, 0, 20);

    while(isDefined(target) && target.origin[2] - pos[2] > var_9e1a89b22e702898) {
      target.origin -= (0, 0, var_9e1a89b22e702898);

      if(abs(target.origin[2] - pos[2]) < var_9e1a89b22e702898) {
        target.origin = pos;
      }

      waitframe();
    }

    if(isDefined(target)) {
      target.origin = pos;
    }
  }

  if(isDefined(self.org)) {
    namespace_bf36a39c10a995db::function_fc50a80f5784c3a6();
  }
}

function private function_b9ef95c5d865964d(player) {
  self notify(#"hash_f9dc8fc8d406fa7f");
  self endon(#"hash_f9dc8fc8d406fa7f");
  self endon(#"expired");
  player utility::waittill_any("death", "kill_shield", "disconnect", "ztron_exit_taken", "ztron_teleporter_taken", "clone_shutdown");
  self notify(#"expired");
}

function private function_dbeac90b8f1a4a0b(player) {
  self linktoignorerotation(player, "tag_origin", (0, 0, 60), (0, 0, 0));
}

function private function_3c390c864c0a9fa0(player) {
  self notify(#"hash_816f850527b8f76a");
  self endon(#"hash_816f850527b8f76a");
  self endon(#"death");
  self waittill(#"expired");
  level.ztron.var_8903038a140bdc6d = arrayremove(level.ztron.var_8903038a140bdc6d, self);

  if(isDefined(player)) {
    stopFXOnTag(utility::getfx("vfx_ztron_magnet"), self, "tag_origin");
    playFXOnTag(utility::getfx("vfx_ztron_magnet_fade"), self, "tag_origin");
  }

  wait 1;

  if(isDefined(self)) {
    self unlink();
    self delete();
  }
}