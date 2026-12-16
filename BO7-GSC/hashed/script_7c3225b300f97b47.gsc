/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7c3225b300f97b47.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_timedrun_quest.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_354b7d73ef5d4ead;
#using scripts\mp\loot\common_kiosk.gsc;
#using script_53d999e26576a580;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\mp\br\gametypes\br_deployable_kiosk.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\system;
#using scripts\mp\objidpoolmanager;

#namespace namespace_feb0cf2daf7e4f97;

function private autoexec __init__system__() {
  system::register(#"hash_e943b722ec29fa58", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_CONTRACT_TIMEDRUN", &function_8f2c5dda7d42fa82);
}

function function_8f2c5dda7d42fa82() {
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_TIMEDRUN", 0, &function_9f01c3a966878b38);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_TIMEDRUN", 1, &function_367d23d3e7e137b8);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_TIMEDRUN", 2, &function_93b07825039f15a5);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_TIMEDRUN", 3, &function_6153df9de3dc3807);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_a17ef48e715805da, "BR_CONTRACT_TIMEDRUN");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &namespace_5c4d20478f7c27fb::function_d0dded8c467ac5dd, "BR_CONTRACT_TIMEDRUN");
  activity_common::function_2dd4f07fa5c3e911("BRTimerExpired", &function_fd1f0fb6db7fc0ca, "BR_CONTRACT_TIMEDRUN");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerKilledMoment", &function_fa8f3c9248ee471e, "BR_CONTRACT_TIMEDRUN");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerEnterGulagMoment", &function_816d78babcafb5d9, "BR_CONTRACT_TIMEDRUN");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerRespawnedMoment", &function_a711a7603d208545, "BR_CONTRACT_TIMEDRUN");
  activity_common::function_2dd4f07fa5c3e911("BRCircleTick", &function_5349093e7f95bc29, "BR_CONTRACT_TIMEDRUN");
  assert(isDefined(game["<dev string:x24>"]));
  level._effect["vfx_marker_base_orange_pulse"] = loadfxasset("vfx_iw8_br_gameplay_tr_marker");
}

function function_9f01c3a966878b38() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  function_bc041d7a3efbfe87(self.varianttag, self.var_332f929de1894b2b);
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_bc041d7a3efbfe87(variantname, data) {
  assert(isDefined(game["<dev string:x24>"]));

  if(!isDefined(game["dialog"]["mission_timedrun_" + variantname + "_accept"])) {
    game["dialog"]["mission_timedrun_" + variantname + "_accept"] = data.acceptvo;
    game["dialog"]["mission_timedrun_" + variantname + "_success"] = data.successvo;
    game["dialog"]["mission_timedrun_" + variantname + "_fail_time"] = data.var_f3d9be6b6ae42780;
    game["dialog"]["mission_timedrun_" + variantname + "_fail_circle"] = data.var_7996b2d5b768cfd1;
  }
}

function function_367d23d3e7e137b8() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(!function_8ea86d47e4c2bab8()) {
    self.endstate = "NoTargetError";
    activity_instance_common::endactivity(self, 0);
    return;
  }

  namespace_5c4d20478f7c27fb::function_3fbbc67df36be7bb(self.var_332f929de1894b2b.contracttime);
  level thread br_public::brleaderdialogteam("mission_timedrun_" + self.varianttag + "_accept", self.team, 1, 1, undefined, self.var_332f929de1894b2b.var_11c52046ee17c775, undefined, 1);
  params = spawnStruct();

  if(isDefined(self.var_f92f09f90f2d2d99)) {
    params.distance = distance2d(self.var_441d26d05f86b224, self.var_f92f09f90f2d2d99);
  }

  namespace_5c4d20478f7c27fb::function_7ffcc3c218aece5c(params);
  function_3b2d7e6b9985b6da();
}

function function_93b07825039f15a5(activity_succeeded) {
  self endon(#"instance_destroyed");
  succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);
  function_4f62b08e94a89743(succeeded);
  function_e7293b92efbe5d5d();
}

function function_6153df9de3dc3807() {
  self endon(#"instance_destroyed");
  function_7eb60158266c3f94();
}

function function_a17ef48e715805da(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
}

function private function_8ea86d47e4c2bab8() {
  self.origin = self.var_1103806baee402d5;
  return function_6f377b2839c7d7b6(1);
}

function private function_3b2d7e6b9985b6da() {
  thread function_ab4aa5399e0c313e();
  function_2cebad3129de4ff8();
  function_3c2a469ae392b804();
}

function private function_b5b84366c48382f7(target) {
  if(!isDefined(target)) {
    if(isDefined(self.var_f92f09f90f2d2d99)) {
      function_7eb60158266c3f94();
    }

    self.var_60de57e0dd65d20a = undefined;
    self.var_f92f09f90f2d2d99 = undefined;
    self.var_39251d60a63fc227 = undefined;
    self.var_d10d820d66d107b9 = undefined;
    self.var_caf7fc719888db86 = undefined;
    self.kiosk = undefined;
    return false;
  }

  targetid = target.targetid;
  targetorigin = target.origin;
  targetangles = target.angles ?? (0, 0, 0);
  var_105588ce51ab93a1 = target.var_614b263957df1978;
  var_ac2bf1e862eaf3e = target.var_9aaebddcbd952541;
  targetkiosk = target.kiosk;

  if(var_ac2bf1e862eaf3e && isDefined(targetid) && self.var_60de57e0dd65d20a != targetid) {
    br_deployable_kiosk::function_723054718bc154a5(targetid);
  }

  self.var_60de57e0dd65d20a = targetid;
  self.var_f92f09f90f2d2d99 = targetorigin;
  self.var_39251d60a63fc227 = targetangles;
  self.var_d10d820d66d107b9 = var_105588ce51ab93a1;
  self.var_caf7fc719888db86 = var_ac2bf1e862eaf3e;
  self.kiosk = targetkiosk;
  return true;
}

function private function_6f377b2839c7d7b6(var_15b6ccbc6b90dfb8 = 0, var_4084e963af9ed72e = 1) {
  target = undefined;

  if(isDefined(self.var_60de57e0dd65d20a)) {
    target = br_timedrun_quest::function_8a755cb0912dd0e4(self.var_60de57e0dd65d20a);

    if(isDefined(target) && !target.var_9aaebddcbd952541 && !br_timedrun_quest::function_c1ae0bcd765767f1(target.kiosk)) {
      target = undefined;
    }
  } else if(br_timedrun_quest::function_c1ae0bcd765767f1(self.kiosk)) {
    target = {
      #kiosk: self.kiosk, #var_9aaebddcbd952541: 0, #angles: self.kiosk.angles, #origin: self.kiosk.origin
    };
  } else if(var_15b6ccbc6b90dfb8) {
    self.origin = self.var_1103806baee402d5;
    target = br_timedrun_quest::function_20ecef5ae3a6c07b(self.var_332f929de1894b2b, var_4084e963af9ed72e);
  }

  return function_b5b84366c48382f7(target);
}

function private function_9d9a24c5a045ba46() {
  return isDefined(self.var_f92f09f90f2d2d99) && !self.var_caf7fc719888db86 && br_timedrun_quest::function_c1ae0bcd765767f1(self.kiosk);
}

function private function_b0c7b89b833e9b9c() {
  if(self.var_caf7fc719888db86) {
    if(!isDefined(self.var_f92f09f90f2d2d99)) {
      return self.curorigin;
    }

    return self.var_f92f09f90f2d2d99;
  }

  if(!isDefined(self.var_f92f09f90f2d2d99)) {
    return;
  }

  forwardvector = (0, 0, 0);

  if(!self.var_caf7fc719888db86) {
    forwardvector = anglesToForward(self.var_39251d60a63fc227);
  }

  return self.var_f92f09f90f2d2d99 + forwardvector * 12;
}

function private function_2246249835a91c33() {
  if(!self.var_caf7fc719888db86) {
    return;
  }

  if(!isDefined(self.var_d10d820d66d107b9.origin)) {
    return;
  }

  return self.var_d10d820d66d107b9;
}

function private function_ab4aa5399e0c313e() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level endon(#"game_ended");

  while(true) {
    function_6f377b2839c7d7b6();

    if(isDefined(self.var_f92f09f90f2d2d99)) {
      function_aed1aba495e1f54f();
    }

    waitframe();
  }
}

function private function_7eb60158266c3f94(var_21aadc2170f5557d = 1) {
  if(isDefined(self.objectiveiconid) && self.objectiveiconid != -1) {
    br_contract_manager::deletequestobjicon();
  }

  self.objectiveiconid = undefined;
  self.var_b4e138523d13478e = undefined;

  if(var_21aadc2170f5557d && isDefined(self.finishlinevfx)) {
    self.finishlinevfx delete();
    self.finishlinevfx = undefined;
  }

  if(var_21aadc2170f5557d) {
    self.var_6b31829f4a89b5e0 = undefined;
  }

  self.curorigin = undefined;
}

function private function_aed1aba495e1f54f() {
  self.curorigin = function_b0c7b89b833e9b9c();

  if(!isDefined(self.curorigin)) {
    return;
  }

  var_bc3098e0bcc7ac67 = function_2246249835a91c33();

  if(self.var_caf7fc719888db86 && !isDefined(var_bc3098e0bcc7ac67)) {
    function_7eb60158266c3f94(0);
    return;
  }

  objectiveorigin = self.curorigin + (0, 0, 65);

  if(isDefined(var_bc3098e0bcc7ac67)) {
    objectiveorigin = var_bc3098e0bcc7ac67.origin;
  } else if(isDefined(self.var_b4e138523d13478e)) {
    function_7eb60158266c3f94(0);
  }

  if(!isDefined(self.objectiveiconid) || self.objectiveiconid == -1) {
    br_contract_manager::createquestobjicon("ui_map_icon_obj_supplyrun", "current", objectiveorigin, self);
    self.var_b4e138523d13478e = undefined;

    if(isDefined(self.objectiveiconid) && self.objectiveiconid != -1) {
      objective_removeallfrommask(self.objectiveiconid);
      br_contract_manager::function_b6def068f44f04c9(self.objectiveiconid, self.team);
      objective_setshowdistance(self.objectiveiconid, 1);
      objective_setshowoncompass(self.objectiveiconid, 1);
      function_2b8e3d3ae2a6414a(self.objectiveiconid, 0);
      function_44a344c68a68f28d(self.objectiveiconid, 0);
      function_461834c350793158(self.objectiveiconid, 1);
      function_5a1f9b4d7de0b23b(self.objectiveiconid, 1);
      objective_sethideelevation(self.objectiveiconid, 1);

      if(var_bc3098e0bcc7ac67) {
        self.var_b4e138523d13478e = var_bc3098e0bcc7ac67;
        objective_setzoffset(self.objectiveiconid, 65);
      } else {
        self.var_b4e138523d13478e = undefined;
        br_contract_manager::movequestobjicon(objectiveorigin);
        objective_setzoffset(self.objectiveiconid, 0);
      }
    }
  }

  if(!isDefined(self.objectiveiconid) || self.objectiveiconid == -1) {
    return;
  }

  if(self.var_caf7fc719888db86) {
    if(isDefined(self.finishlinevfx)) {
      self.finishlinevfx delete();
      self.finishlinevfx = undefined;
    }

    objective_position(self.objectiveiconid, objectiveorigin);
    self.var_6b31829f4a89b5e0 = undefined;
    return;
  }

  if(self.var_6b31829f4a89b5e0 != self.kiosk) {
    if(isDefined(self.finishlinevfx)) {
      self.finishlinevfx delete();
      self.finishlinevfx = undefined;
    }

    self.var_6b31829f4a89b5e0 = self.kiosk;
  }

  if(!isDefined(self.finishlinevfx)) {
    function_7a2ea8cf2577cf59();
  }
}

function private function_7a2ea8cf2577cf59() {
  if(!isDefined(self.curorigin)) {
    return;
  }

  finishlinevfx = spawnfx(level._effect["vfx_marker_base_orange_pulse"], self.curorigin + (0, 0, 10));
  finishlinevfx.angles = vectortoangles((0, 0, 1));
  finishlinevfx hide();
  triggerfx(finishlinevfx);
  players = self.playerparticipants;

  foreach(player in players) {
    finishlinevfx showtoplayer(player);
  }

  self.finishlinevfx = finishlinevfx;
}

function private function_2cebad3129de4ff8() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level endon(#"game_ended");
  radiussq = self.var_332f929de1894b2b.captureradius * self.var_332f929de1894b2b.captureradius;

  while(true) {
    if(!function_9d9a24c5a045ba46()) {
      waitframe();
      continue;
    }

    players = self.playerparticipants;

    foreach(player in players) {
      if(distancesquared(player.origin, self.var_f92f09f90f2d2d99) < radiussq) {
        return;
      }
    }

    waitframe();
  }
}

function private function_3c2a469ae392b804() {
  level thread br_public::brleaderdialogteam("mission_timedrun_" + self.varianttag + "_success", self.team, 1, 1, undefined, self.var_332f929de1894b2b.var_61dfddd29578c7ba, undefined, 1);
  self.endstate = "Win";
  activity_instance_common::endactivity(self, 1);
}

function private function_fd1f0fb6db7fc0ca(var_8fb6571535ac1544) {
  level thread br_public::brleaderdialogteam("mission_timedrun_" + self.varianttag + "_fail_time", self.team, 1, 1, undefined, self.var_332f929de1894b2b.var_ed34f1483a8e251c, undefined, 1);
  self.endstate = "Time";
  activity_instance_common::endactivity(self, 0);
}

function private function_fa8f3c9248ee471e(params) {
  if(activity_participation::function_e7fc1202ac164928(self, params.victim)) {
    if(!namespace_5c4d20478f7c27fb::function_79f1eba39959ffed(self)) {
      self.endstate = "Killed";
      activity_instance_common::endactivity(self, 0);
    }
  }
}

function private function_816d78babcafb5d9(params) {
  if(activity_participation::function_e7fc1202ac164928(self, params.player)) {
    if(isDefined(self.objectiveiconid) && self.objectiveiconid != -1) {
      objidpoolmanager::objective_playermask_hidefrom(self.objectiveiconid, params.player);
    }
  }
}

function private function_a711a7603d208545(params) {
  if(activity_participation::function_e7fc1202ac164928(self, params.player)) {
    if(isDefined(self.objectiveiconid) && self.objectiveiconid != -1) {
      objidpoolmanager::objective_playermask_addshowplayer(self.objectiveiconid, params.player);
    }
  }
}

function private function_5349093e7f95bc29(params) {
  if(self.var_b6c5eeeebd9383f5) {
    return;
  }

  if(isDefined(self.var_f92f09f90f2d2d99)) {
    if(!br_circle_util::ispointindangercircle(self.var_f92f09f90f2d2d99, level.var_ea96217a33eb6457)) {
      level thread br_public::brleaderdialogteam("mission_timedrun_" + self.varianttag + "_fail_circle", self.team, 1, 1, undefined, self.var_332f929de1894b2b.var_bddea2f4a049fb25, undefined, 1);
      self.var_b6c5eeeebd9383f5 = 1;
      self.endstate = "Circle";
      activity_instance_common::endactivity(self, 0);
    }
  }
}

function private function_4f62b08e94a89743(succeeded) {
  if(succeeded) {
    if(self.var_332f929de1894b2b.var_8f0553f03845fb80) {
      var_e74988f46612c668 = self.playerparticipants;

      foreach(player in var_e74988f46612c668) {
        if(!isDefined(player.var_ab040a722be8621a)) {
          player.var_ab040a722be8621a = [];
        }

        if(player.var_ab040a722be8621a.size > 0) {
          foreach(kiosk in player.var_ab040a722be8621a) {
            if(common_kiosk::function_c892a782bb09e4b8(kiosk, player)) {
              namespace_c1eb57f703cec4be::kioskfiresaledoneforplayer(kiosk, player);
            }
          }

          player.var_ab040a722be8621a = [];
        }

        player.var_ab040a722be8621a[player.var_ab040a722be8621a.size] = self.kiosk;
      }
    }

    rewards = br_contract_manager::function_83f627106ef43736(self.var_332f929de1894b2b.rewardgroup, self.kiosk);
  }

  namespace_5c4d20478f7c27fb::endcontract(succeeded, rewards, self.endstate);
}

function private function_e7293b92efbe5d5d() {
  function_7eb60158266c3f94(0);

  if(self.var_332f929de1894b2b.cleanupdelay > 0 && isDefined(self.finishlinevfx)) {
    thread br_timedrun_quest::function_72fefa9e7d41c11f(self.var_332f929de1894b2b.cleanupdelay, self.finishlinevfx);
  } else if(isDefined(self.finishlinevfx)) {
    self.finishlinevfx delete();
  }

  self.finishlinevfx = undefined;
  self.var_6b31829f4a89b5e0 = undefined;
  self.curorigin = undefined;
}