/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2088b63a3710ec3c.gsc
**********************************************/

#using script_35ea2ad71d73089b;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_moving_platform;

function private autoexec __init__system__() {
  system::register(#"zm_moving_platform", undefined, undefined, &post_init);
}

function post_init() {
  level utility::flag_wait("begin_round_logic");
  function_6fdda0ba8f43fdb();
}

function function_6fdda0ba8f43fdb() {
  level.var_a0a65ed1b0c9645d = [];
  level.var_a0a65ed1b0c9645d = getEntArray("zm_moving_platform", #targetname);

  if(level.var_a0a65ed1b0c9645d.size == 0) {
    return;
  }

  var_91bed5636f5f050d = getEntArray("m_pltfm_vlm", "targetname");
  var_c09bd2d77e05e4e = getEntArray("m_pltfm_slickclip", "targetname");
  var_bc45d2d32752059 = getEntArray("m_pltfm_plyclip", "targetname");
  var_47d1108995277958 = getEntArray("m_pltfm_slickclip_btm", "targetname");

  foreach(v in var_91bed5636f5f050d) {
    owner = function_b21056d585c710d(level.var_a0a65ed1b0c9645d, v.origin, 9999);
    v enablelinkTo();
    v linkTo(owner);
    v.var_9fdd2673a48332d0 = owner;
    owner.var_9a9bc52c5e2db333 = v;
    v thread function_7a10f9b8873021e9();
    owner.var_fd1c051943958fd3 = owner.origin + (0, 0, 10);
    owner.var_918464e0d5bece97 = owner.origin - (0, 0, 10);
    owner thread function_87a166fb93ffbeef();
  }

  foreach(clip in var_c09bd2d77e05e4e) {
    owner = function_b21056d585c710d(level.var_a0a65ed1b0c9645d, clip.origin, 9999);
    clip enablelinkTo();
    clip linkTo(owner);
    clip.var_9fdd2673a48332d0 = owner;
    owner.var_954e28ef2b10ad82 = clip;
    clip notsolid();
  }

  foreach(clip in var_bc45d2d32752059) {
    owner = function_b21056d585c710d(level.var_a0a65ed1b0c9645d, clip.origin, 9999);
    clip enablelinkTo();
    clip linkTo(owner);
    clip.var_9fdd2673a48332d0 = owner;
    owner.var_59f931d3a85c740f = clip;
    clip solid();
  }

  foreach(clip in var_47d1108995277958) {
    owner = function_b21056d585c710d(level.var_a0a65ed1b0c9645d, clip.origin, 9999);
    clip enablelinkTo();
    clip linkTo(owner);
    clip.var_9fdd2673a48332d0 = owner;
    clip solid();
  }

  level thread function_2b1fa1079f3d3e5d();
}

function function_2b1fa1079f3d3e5d() {
  level endon(#"game_ended");

  for(i = 0; i < level.var_a0a65ed1b0c9645d.size; i++) {
    level.var_a0a65ed1b0c9645d[i] rotateYaw(15 * i, 0.05);
    wait 0.1;
    level.var_a0a65ed1b0c9645d[i].start_angles = level.var_a0a65ed1b0c9645d[i].angles;
  }
}

function function_c16477402f1d9c3a(platform, var_b849f592d8c6bc4a) {
  if(!isDefined(self.var_7f4016b1e5df5533)) {
    self.var_7f4016b1e5df5533 = [];
  }

  if(var_b849f592d8c6bc4a) {
    if(!arraycontains(self.var_7f4016b1e5df5533, platform)) {
      self.var_7f4016b1e5df5533[self.var_7f4016b1e5df5533.size] = platform;
      thread function_b9e211876ffe13c();
      thread function_5edc38f66bf69712(platform);
    }
  } else {
    self.var_7f4016b1e5df5533 = arrayremove(self.var_7f4016b1e5df5533, platform);
  }

  self.var_b849f592d8c6bc4a = self.var_7f4016b1e5df5533.size > 0;
}

function private function_5edc38f66bf69712(platform) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(true) {
    if(self istouching(platform) == 0) {
      function_c16477402f1d9c3a(platform, 0);
      break;
    }

    waitframe();
  }
}

function function_7a10f9b8873021e9() {
  level endon(#"game_ended");

  while(true) {
    roll = 0;

    foreach(player in level.players) {
      if(player istouching(self)) {
        roll = 1;
        player function_c16477402f1d9c3a(self, 1);
      }
    }

    if(self.var_8d4db722d63090b) {
      if(!self.var_9fdd2673a48332d0.var_6f94844477c699f1) {
        function_8d748791ae0942c();
      }
    } else if(roll) {
      thread function_25d64e50cdda5bfb();
    }

    waitframe();
  }
}

function private function_b9e211876ffe13c() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(self.var_8ad9c553e7688ebe && self hasweapon(self.var_8ad9c553e7688ebe)) {
    wait 0.05;

    if(self) {
      killstreakdeploy::streakdeploy_cancelalldeployments();
      self notify(#"equip_deploy_cancel");
    }
  }
}

function function_25d64e50cdda5bfb() {
  level endon(#"game_ended");
  self endon(#"hash_e55adb2ac7971ca9");
  self.var_8d4db722d63090b = 1;
  wait 2;
  self.var_9fdd2673a48332d0 notify(#"hash_3c7173c457ea7c0a");
  self.var_9fdd2673a48332d0 thread function_27c8f06d0b7e4d04();
  self.var_9fdd2673a48332d0 thread function_87a166fb93ffbeef();
}

function function_87a166fb93ffbeef() {
  level endon(#"game_ended");
  self endon(#"hash_3c7173c457ea7c0a");
  wait randomfloat(2);

  while(true) {
    self moveTo(self.var_fd1c051943958fd3, 5, 1, 1);
    self waittill(#"movedone");
    self moveTo(self.var_918464e0d5bece97, 5, 1, 1);
    self waittill(#"movedone");
  }
}

function function_27c8f06d0b7e4d04() {
  level endon(#"game_ended");
  self endon(#"hash_2d6b4b64669d115");
  childthread function_3405b2eacd05e88c(150, 5);
  self playSound(#"hash_2c41f1d3ee843cfd");
  self playLoopSound(#"hash_ef0b96815c4acd43");
  wait 3;
  thread function_25ac9d7a6ea3abe0(1);
  self.var_6f94844477c699f1 = 1;
  wait 2;
  self stoploopsound();
  self playSound(#"hash_2c7f7dcfa6116ec4");
  thread function_25ac9d7a6ea3abe0(0);
  self playSound(#"hash_2c41f1d3ee843cfd");
  self playLoopSound(#"hash_ef0b96815c4acd43");
  childthread function_3405b2eacd05e88c(-175, 5, 0.55, 0.45);
  self waittill(#"hash_c45011cfb8042197");
  childthread function_3405b2eacd05e88c(25, 2.5, 0.5, 0.5);
  self waittill(#"hash_c45011cfb8042197");
  self stoploopsound();
  self playSound(#"hash_2c7f7dcfa6116ec4");
  self.var_9a9bc52c5e2db333.var_8d4db722d63090b = 0;
  self.var_6f94844477c699f1 = 0;
}

function private function_3405b2eacd05e88c(var_95e7db09220b829b, time, var_1ab003dc43d82a0a = 0.75, var_89ccd3d1d038be19 = 0.25) {
  level endon(#"game_ended");
  time_elapsed = 0;
  var_aa5e31c32aaec336 = var_95e7db09220b829b / time / level.framedurationseconds;
  var_35dc89fc6e11889d = time * var_1ab003dc43d82a0a;
  var_cf0044147505a7f0 = time * var_89ccd3d1d038be19;
  var_ea632af287c0ba0d = time - var_cf0044147505a7f0;
  var_fb4612e9c2123296 = 0;
  self.var_db4e675b045fcfa8 = var_95e7db09220b829b;
  var_dfb90150804d1491 = 1;
  var_648022615e5973bd = 0;
  rumble_duration = abs(var_95e7db09220b829b / 30);
  var_d955c504f6431149 = abs(var_95e7db09220b829b / 800);
  var_928a0a6921163787 = time > 3 ? "heavy_3s" : "light_2s";

  foreach(player in level.players) {
    if(isalive(player) && player istouching(self.var_9a9bc52c5e2db333)) {
      player playRumbleOnEntity(var_928a0a6921163787);
    }
  }

  while(true) {
    if(time_elapsed > time) {
      self notify(#"hash_c45011cfb8042197");
      return;
    }

    if(time_elapsed < var_35dc89fc6e11889d && var_35dc89fc6e11889d > 0) {
      var_d63d8bb1bb4f8747 = var_aa5e31c32aaec336 * time_elapsed / var_35dc89fc6e11889d;
    } else if(time_elapsed > var_ea632af287c0ba0d && var_cf0044147505a7f0 > 0) {
      var_d63d8bb1bb4f8747 = var_aa5e31c32aaec336 * (1 - (time_elapsed - var_ea632af287c0ba0d) / var_cf0044147505a7f0);
    } else {
      var_d63d8bb1bb4f8747 = var_aa5e31c32aaec336;
    }

    if(var_648022615e5973bd > var_dfb90150804d1491) {
      var_648022615e5973bd = 0;
      earthquake(var_d955c504f6431149, rumble_duration, self.origin, 150);
    }

    self addroll(var_d63d8bb1bb4f8747);
    time_elapsed += level.framedurationseconds;
    var_648022615e5973bd += level.framedurationseconds;
    var_fb4612e9c2123296 += var_d63d8bb1bb4f8747;
    wait level.framedurationseconds;
  }
}

function function_c493b0d951f55c0a() {
  level endon(#"game_ended");
  self notify(#"hash_2d6b4b64669d115");
  self.var_9a9bc52c5e2db333.var_8d4db722d63090b = 0;
  var_95e7db09220b829b = self.var_db4e675b045fcfa8 ? self.var_db4e675b045fcfa8 / abs(self.var_db4e675b045fcfa8) : 5;
  function_3405b2eacd05e88c(var_95e7db09220b829b, 1, 0);
  thread function_25ac9d7a6ea3abe0(0);
  self rotateTo(self.start_angles, 3, 1.5, 1.5);
  self waittill(#"rotatedone");
  self stoploopsound();
  self playSound(#"hash_2c7f7dcfa6116ec4");
}

function function_25ac9d7a6ea3abe0(var_5bd9b6a6a6a5d2a0) {
  level endon(#"game_ended");

  if(var_5bd9b6a6a6a5d2a0) {
    if(self.var_954e28ef2b10ad82) {
      self.var_954e28ef2b10ad82 solid();
    }

    return;
  }

  if(self.var_954e28ef2b10ad82) {
    self.var_954e28ef2b10ad82 notsolid();
  }
}

function function_8d748791ae0942c() {
  var_87e43a7971e42fb = 0;

  foreach(player in level.players) {
    if(player istouching(self)) {
      var_87e43a7971e42fb = 1;
      break;
    }
  }

  if(var_87e43a7971e42fb == 0) {
    self.var_9fdd2673a48332d0 thread function_c493b0d951f55c0a();
    self notify(#"hash_e55adb2ac7971ca9");
  }
}