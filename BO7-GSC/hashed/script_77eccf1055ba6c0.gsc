/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_77eccf1055ba6c0.gsc
*********************************************/

#using script_208a12cbcccbfa63;
#using script_223a7dcb8f1c31b9;
#using script_353e34c229ca1589;
#using script_37a945f9ae16cee7;
#using script_44280f644740bac;
#using scripts\mp\gametypes\frun_free_run.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_29443a521c37a7fc;

function init() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

  if(!isDefined(var_cc391870082dcf41.var_aba14e927341097a)) {
    var_cc391870082dcf41.var_aba14e927341097a = game_utility_mp::function_4b7180ed8c2e9742("gametypebundle_frun");
  }

  var_cc391870082dcf41.var_89fa9d9a603525c3 = getdvarint(@ "hash_f41e72190c1dbd7", var_cc391870082dcf41.var_aba14e927341097a.var_cb5c09071e3d5874 ?? 1500);
  var_cc391870082dcf41.var_b319a11128eb6df5 = getdvarint(@ "hash_b6a7785eb6b31135", var_cc391870082dcf41.var_aba14e927341097a.var_a3bc2d33fb2bd5a6 ?? 500);
  var_cc391870082dcf41.var_148c7871815c14c6 = getdvarfloat(@ "hash_311e337a147d5c3c", var_cc391870082dcf41.var_aba14e927341097a.var_a9ed26cc65dcc82d ?? 800);
  var_cc391870082dcf41.var_948ea464f4432830 = getdvarfloat(@ "hash_74084af53743c7f9", var_cc391870082dcf41.var_aba14e927341097a.var_8f5ebd71bd28dfce ?? 0.75);
  var_cc391870082dcf41.var_a8c1467292c87baa = getdvarfloat(@ "hash_bd94bfb6267b8127", var_cc391870082dcf41.var_aba14e927341097a.var_242330bc815da858 ?? 2.5);
  var_cc391870082dcf41.var_8b0a98d50d7e105a = utility::function_6f5d2e1f1ff70482(getdvarfloat(@ "hash_4d83973be58e436b", var_cc391870082dcf41.var_aba14e927341097a.var_a256222978620c32 ?? 1800));
  var_cc391870082dcf41.var_864033a1afbdbf6f = getdvarint(@ "hash_42e76a8a9dd07195", var_cc391870082dcf41.var_aba14e927341097a.var_66795a28df0e34b0 ?? 1);
  var_cc391870082dcf41.var_b2b8c5bbe9a23daa = getdvarfloat(@ "hash_aa8708da7505ba06", var_cc391870082dcf41.var_aba14e927341097a.var_c28aa6e989e0e8d5 ?? 1900000);
  var_cc391870082dcf41.var_98dd7ea6eeda83e7 = getdvarint(@ "hash_491f7df82d705757", var_cc391870082dcf41.var_aba14e927341097a.var_4de39151d3aa7908 ?? 3);
  var_cc391870082dcf41.var_6eaba596ad2c5518 = utility::function_6f5d2e1f1ff70482(getdvarint(@ "hash_9b2d853355855219", var_cc391870082dcf41.var_aba14e927341097a.var_2f1642eeb0db94b4 ?? 200));
  var_cc391870082dcf41.var_da7ab9f670f6660d = getdvarint(@ "hash_12b4681f54e9e6b0", var_cc391870082dcf41.var_aba14e927341097a.var_bd8ceed11eafda9 ?? 1);
  var_cc391870082dcf41.var_32d91b71e61f8b15 = getdvarint(@ "hash_1d6259d0de77b36c", var_cc391870082dcf41.var_aba14e927341097a.var_dac3b07a5c27413d ?? 0);
  var_cc391870082dcf41.var_84d1dbcaf7d2e286 = squared(getdvarint(@ "hash_aa3d9170f2ddbc5", var_cc391870082dcf41.var_aba14e927341097a.var_295e96de6c0360ec ?? 1300));
  var_cc391870082dcf41.var_d3bcc8034e8ebb40 = getdvarint(@ "hash_b2e6f4a9f8a6e1d7", var_cc391870082dcf41.var_aba14e927341097a.var_4cfe2d55894bafae ?? 1500);
  var_cc391870082dcf41.var_ba748a5edfda3787 = getdvarfloat(@ "hash_4edbe8a7272f090f", var_cc391870082dcf41.var_aba14e927341097a.var_d1d1ea0a8bacc790 ?? 1.005);
  var_cc391870082dcf41.var_4952d4695940b10d = getdvarint(@ "hash_c2ae5a60be80cfeb", var_cc391870082dcf41.var_aba14e927341097a.var_fb4517c059a05950 ?? 1);
  var_cc391870082dcf41.var_8fc8cd0e7d06518f = getdvarint(@ "hash_fbedd25e866110b6", var_cc391870082dcf41.var_aba14e927341097a.var_ac1dcbdd33aad62f ?? 1);
  var_cc391870082dcf41.var_ebb1b5e1824cbabd = {};
  function_59dab1aadb23a079();
  function_8686191e164138e9();
  level callback::add(#"hash_6cd8138b7ddba849", &function_8eeac8ded02d77aa);
  var_b07e98b27b7474c6 = getEnt("wingsuit_zone_start_trigger", #script_noteworthy);
  level trigger::makeenterexittrigger(var_b07e98b27b7474c6, &function_828146a9df07fb7e);

  var_579f0804528a0dd2 = "<dev string:x24>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x5c>", "<dev string:x74>", &function_a7af488dc6d64f59, var_579f0804528a0dd2, "<dev string:x78>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x88>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:xb2>", "<dev string:x74>", &function_1eec1c7b0f47ae17, var_579f0804528a0dd2, "<dev string:x78>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:xc5>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:xf1>", "<dev string:x74>", &function_d253f69fcb490e45, var_579f0804528a0dd2, "<dev string:x78>", undefined);
  }
}

function function_59dab1aadb23a079() {
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8c40263a95df6cd8 = [];
  var_8c40263a95df6cd8 = var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8c40263a95df6cd8;
  var_d5f397c92518a55 = [];
  trigger = getEnt("first_wingsuit_ring", #script_noteworthy);
  var_d5f397c92518a55[trigger getentitynumber()] = var_8c40263a95df6cd8.size;
  trigger::makeenterexittrigger(trigger, &function_b962c55828861263, undefined, undefined, undefined, undefined, var_8c40263a95df6cd8.size);
  var_8c40263a95df6cd8[var_8c40263a95df6cd8.size] = {
    #trigger: trigger
  };

  while(true) {
    trigger = getEnt(trigger.target, #script_noteworthy);
    var_d5f397c92518a55[trigger getentitynumber()] = var_8c40263a95df6cd8.size;
    trigger::makeenterexittrigger(trigger, &function_b962c55828861263, undefined, undefined, undefined, undefined, var_8c40263a95df6cd8.size);
    var_8c40263a95df6cd8[var_8c40263a95df6cd8.size] = {
      #trigger: trigger
    };

    if(trigger.script_noteworthy == "wingsuit_end") {
      break;
    }
  }

  var_bb3b1a4fba69132e = getEntArray("wingsuit_ring_centre", #script_noteworthy);

  foreach(var_8e25f673a31dbe69 in var_bb3b1a4fba69132e) {
    trigger = getEnt(var_8e25f673a31dbe69.target, #targetname);
    var_8c40263a95df6cd8[var_d5f397c92518a55[trigger getentitynumber()]].center = var_8e25f673a31dbe69;
  }

  killtriggers = getEntArray("wingsuit_kill_trigger", #script_noteworthy);

  foreach(killtrigger in killtriggers) {
    trigger = getEnt(killtrigger.target, #targetname);
    var_ace0e7f66ef88fac = var_8c40263a95df6cd8[var_d5f397c92518a55[trigger getentitynumber()]];
    var_ace0e7f66ef88fac.killtrigger = killtrigger;
    trigger::makeenterexittrigger(killtrigger, &function_2b79899bfc464e2a);
  }

  var_a118ed316acb55b2 = getentitylessscriptablearray("wingsuit_ring", #script_noteworthy);

  foreach(visual in var_a118ed316acb55b2) {
    trigger = getEnt(visual.target, #targetname);
    var_8c40263a95df6cd8[var_d5f397c92518a55[trigger getentitynumber()]].var_6a41077566f415f5 = visual;
  }

  var_118a16741ba3dd67 = getentitylessscriptablearray("wingsuit_ring_lit", #script_noteworthy);

  foreach(visual in var_118a16741ba3dd67) {
    trigger = getEnt(visual.target, #targetname);
    var_8c40263a95df6cd8[var_d5f397c92518a55[trigger getentitynumber()]].var_c4d97a5e33190d06 = visual;
    visual setscriptablepartstate(#"light", #"on");
  }

  var_2216b8bd5fdd7cf5 = getEntArray("wingsuit_ring_attachment", #script_noteworthy);

  foreach(collider in var_2216b8bd5fdd7cf5) {
    trigger = getEnt(collider.target, #targetname);
    var_cbde3645f2c2c8e1 = trigger getentitynumber();
    var_8c40263a95df6cd8[var_d5f397c92518a55[var_cbde3645f2c2c8e1]].collider = collider;
    collider enablelinkTo();
    collider linkTo(var_8c40263a95df6cd8[var_d5f397c92518a55[var_cbde3645f2c2c8e1]].center);
  }

  var_3fdf250279954bdf = getEntArray("wingsuit_checkpoint", #script_noteworthy);

  foreach(checkpoint in var_3fdf250279954bdf) {
    if(!checkpoint.script_label) {
      continue;
    }

    foreach(var_8fce346890fbba2f, ring in var_8c40263a95df6cd8) {
      if(ring.trigger.script_noteworthy == checkpoint.script_label) {
        checkpoint.var_635026ea67b026d1 = var_8fce346890fbba2f;
        break;
      }
    }
  }
}

function private function_ce774d22e539f043(player, trigger) {
  if(!isPlayer(player) || !isalive(player)) {
    return;
  }

  function_105c09e54abd16c2(player);
}

function function_105c09e54abd16c2(player) {
  player.var_1ae950ea7671389d.var_af7d4416daf710ee = 1;
}

function private function_888afab044bbd33c(player) {
  return player.var_1ae950ea7671389d.var_af7d4416daf710ee;
}

function private function_5b4908b550f41333(player) {
  player.var_1ae950ea7671389d.var_af7d4416daf710ee = 0;
}

function function_ca7da31bda8e254c() {
  self notify(#"hash_5c700e5bc0a4cd3d");
  self endon(#"hash_5c700e5bc0a4cd3d");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

  if(!var_cc391870082dcf41.var_4952d4695940b10d) {
    return;
  }

  waitframe();

  while(self) {
    if(self.var_1ae950ea7671389d.var_bbe93c9fcd9344a5 && !self iswingsuitdeployed()) {
      var_66322ee3bc7a5708 = self isonground() || self isonladder() || self isonzipline() || self isonascender();
      var_af1b5454810046e6 = !var_66322ee3bc7a5708 && (self isbasejumpavailable() || self isinfreefall() || self isskydiving());

      if(var_af1b5454810046e6) {
        self skydive_beginfreefall();
        self skydive_deployparachute();
        wait 0.25;
      }
    }

    waitframe();
  }
}

function function_a7538c20aa2dd747() {
  self notify(#"hash_44d23ef9eb57816f");
  self endon(#"hash_44d23ef9eb57816f");
  self endon(#"death_or_disconnect");

  while(self) {
    if(!isPlayer(self) || !isalive(self)) {
      break;
    }

    if(function_888afab044bbd33c(self)) {
      thread function_3f24337d01ea0a9(self, self.origin);
    }

    waitframe();
  }
}

function function_183ded8ab72ea1da() {
  self notify(#"hash_1f56c14ce0d6ea5e");
  self endon(#"hash_1f56c14ce0d6ea5e");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

  if(!var_cc391870082dcf41.var_8fc8cd0e7d06518f) {
    return;
  }

  waitframe();

  while(self) {
    if(self.var_1ae950ea7671389d.var_bbe93c9fcd9344a5 && self.var_1ae950ea7671389d.var_b29f5c9ab160dda7) {
      var_66322ee3bc7a5708 = self isonground() || self isonladder() || self isonzipline() || self isonascender();

      if(var_66322ee3bc7a5708) {
        function_f6c7f9bb7bb8881d(self);
        namespace_1b96644b28500f05::function_aae76b5997fc6288(self);
      }
    }

    waitframe();
  }
}

function private function_8686191e164138e9() {
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  var_cc391870082dcf41.var_ebb1b5e1824cbabd.pathstructs = [];
  var_cc391870082dcf41.var_ebb1b5e1824cbabd.pathpoints = [];
  var_41b90478ccb4f2c3 = var_cc391870082dcf41.var_ebb1b5e1824cbabd.pathstructs;
  var_779e6a8c9be83f08 = var_cc391870082dcf41.var_ebb1b5e1824cbabd.pathpoints;

  for(curnode = utility::getStruct("wingsuit_target_path_start", "script_noteworthy"); curnode; curnode = utility::getStruct(curnode.target, "targetname")) {
    var_41b90478ccb4f2c3[var_41b90478ccb4f2c3.size] = curnode;
    var_779e6a8c9be83f08[var_779e6a8c9be83f08.size] = curnode.origin;

    if(!curnode.target) {
      break;
    }
  }

  var_651601f7d6dbc126 = spawn("trigger_radius", var_779e6a8c9be83f08[0], 0, 800, 800);
  trigger::makeenterexittrigger(var_651601f7d6dbc126, &function_ce774d22e539f043);
  var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8e9b11a84b6d2433 = function_70f5e2084fafa10d(var_cc391870082dcf41.var_ebb1b5e1824cbabd.pathpoints);
}

function private function_2e6aa984c0aeaf0(player) {
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

  foreach(ring in var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8c40263a95df6cd8) {
    if(ring.var_6a41077566f415f5) {
      ring.var_6a41077566f415f5 function_d6a7b7ef13a57f38(player);
    }

    if(ring.var_c4d97a5e33190d06) {
      ring.var_c4d97a5e33190d06 function_d6a7b7ef13a57f38(player);
    }
  }
}

function private function_8eeac8ded02d77aa(params) {
  function_2e6aa984c0aeaf0(self);
}

function private function_70f5e2084fafa10d(pathpoints) {
  var_9c10d6932006d854 = level.framedurationseconds;
  totaldistance = 0;
  point = 1;

  while(point < pathpoints.size) {
    totaldistance += distance(pathpoints[point - 1], pathpoints[point]);
    point += 1;
  }

  var_7ba9f1da294c8b5 = [];
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  var_f22e87dfeee0c22 = 0;
  point = 1;

  while(point < pathpoints.size) {
    dist = distance(pathpoints[point - 1], pathpoints[point]);
    var_7f4596978bd4442e = dist / var_cc391870082dcf41.var_148c7871815c14c6;
    var_f22e87dfeee0c22 += var_7f4596978bd4442e;
    var_7ba9f1da294c8b5[var_7ba9f1da294c8b5.size] = var_7f4596978bd4442e;
    point += 1;
  }

  var_7ba9f1da294c8b5[var_7ba9f1da294c8b5.size] = var_9c10d6932006d854;
  tension = clamp(0.5, 0.01, 1);
  alpha = clamp(0.75, 0, 1);
  splineid = function_53253e8ea222ed60(pathpoints, var_7ba9f1da294c8b5, 0, tension, alpha, 1);
  totaldistance = function_176ae9ba12543764(splineid);
  var_4fa4ecdd814e538d = [];

  for(s = 0; s < var_f22e87dfeee0c22; s++) {
    point = function_2bf2352736fc6ac8(splineid, s);
    var_4fa4ecdd814e538d[var_4fa4ecdd814e538d.size] = point;
  }

  return {
    #var_f22e87dfeee0c22: var_f22e87dfeee0c22, #var_4fa4ecdd814e538d: var_4fa4ecdd814e538d, #var_7ba9f1da294c8b5: var_7ba9f1da294c8b5, #pathpoints: pathpoints, #splineid: splineid
  };
}

function private function_3f24337d01ea0a9(player, var_39a49dc4dece1623) {
  self notify(#"hash_8a161607fb745d92");
  self endon(#"hash_8a161607fb745d92");
  player endon(#"death_or_disconnect");
  function_5b4908b550f41333(player);
  function_f6c7f9bb7bb8881d(player);
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  pathpoints = var_cc391870082dcf41.var_ebb1b5e1824cbabd.pathpoints;
  var_7c170ceae0649b57 = [#"teamselect", player getentitynumber()];
  var_1d99511c6ec62a39 = spawnscriptable("mp_sat_freerun_wingsuit_chase_target", pathpoints[0], undefined, undefined, var_7c170ceae0649b57);
  player.var_1ae950ea7671389d.var_b29f5c9ab160dda7 = var_1d99511c6ec62a39;
  var_1d99511c6ec62a39 setscriptablepartstate(#"base", #"active");
  starttimeseconds = function_ca602e5df1f2d896(var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8e9b11a84b6d2433.var_4fa4ecdd814e538d, var_39a49dc4dece1623);

  if(var_cc391870082dcf41.var_864033a1afbdbf6f) {
    player thread function_fd17360462312fbf(player, starttimeseconds);
  }

  var_1d99511c6ec62a39 function_f9d371f2122d686b(pathpoints, player, starttimeseconds);

  if(var_1d99511c6ec62a39) {
    var_1d99511c6ec62a39 setscriptablepartstate(#"base", #"Caught");
  }
}

function private function_f6c7f9bb7bb8881d(player) {
  if(player.var_1ae950ea7671389d.var_b29f5c9ab160dda7) {
    player.var_1ae950ea7671389d.var_b29f5c9ab160dda7 freescriptable();
    player.var_1ae950ea7671389d.var_b29f5c9ab160dda7 = undefined;
    player.var_1ae950ea7671389d.var_4beaa026e8952df = undefined;
  }
}

function private function_fd17360462312fbf(player, var_c6cbea51379083ef) {
  self notify(#"hash_fdd862fb8457975c");
  self endon(#"hash_fdd862fb8457975c");
  player endon(#"death_or_disconnect");
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  var_8e9b11a84b6d2433 = var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8e9b11a84b6d2433;
  var_5d95b3efc97d4832 = var_c6cbea51379083ef;
  var_92e41db552a5791b = var_cc391870082dcf41.var_98dd7ea6eeda83e7;
  var_310eb32985bd2183 = var_cc391870082dcf41.var_b2b8c5bbe9a23daa;
  startpoint = var_8e9b11a84b6d2433.var_4fa4ecdd814e538d[var_5d95b3efc97d4832];
  var_b6251ee9578406d6 = distancesquared(player.origin, startpoint);

  if(var_b6251ee9578406d6 > var_310eb32985bd2183) {
    Warning = "<dev string:x105>";
    Warning += "<dev string:x136>";
    Warning += "<dev string:x171>" + player.origin;
    Warning += "<dev string:x17e>" + (player.var_1ae950ea7671389d.var_5d2808acb2baf0ab.origin ?? "<dev string:x18a>");
    Warning += "<dev string:x18f>" + (player.var_1ae950ea7671389d.zoneindex ?? 0) + "<dev string:x1a5>" + (player.var_1ae950ea7671389d.var_9edcb06427e136cc ?? 0);
    assertmsg(Warning);

    wait 0.25;
  }

  var_87686b3f3ffddda8 = var_cc391870082dcf41.var_6eaba596ad2c5518;
  var_a1b12518448f46c2 = int(var_8e9b11a84b6d2433.var_f22e87dfeee0c22 - 1);

  while(player.var_1ae950ea7671389d.var_b29f5c9ab160dda7 && var_5d95b3efc97d4832 < var_a1b12518448f46c2) {
    curpoint = var_8e9b11a84b6d2433.var_4fa4ecdd814e538d[var_5d95b3efc97d4832];
    var_3f89165f9e1e2fa4 = distancesquared(player.origin, curpoint);

    for(i = 1; i < var_92e41db552a5791b; i++) {
      var_696aed4c4121188b = var_5d95b3efc97d4832 + i;

      if(var_696aed4c4121188b >= var_8e9b11a84b6d2433.var_4fa4ecdd814e538d.size) {
        continue;
      }

      nextpoint = var_8e9b11a84b6d2433.var_4fa4ecdd814e538d[var_696aed4c4121188b];
      var_3053668d6034e0cf = distancesquared(player.origin, nextpoint);

      if(var_3053668d6034e0cf < var_3f89165f9e1e2fa4) {
        var_3f89165f9e1e2fa4 = var_3053668d6034e0cf;
        curpoint = nextpoint;
        var_5d95b3efc97d4832 = var_696aed4c4121188b;
      }
    }

    player.var_1ae950ea7671389d.var_b21b9e929d2232a9 = curpoint;

    if(var_3f89165f9e1e2fa4 > var_310eb32985bd2183) {
      function_f6c7f9bb7bb8881d(player);
      namespace_1b96644b28500f05::function_aae76b5997fc6288(player);
      return;
    }

    wait var_87686b3f3ffddda8;
  }
}

function private function_ca602e5df1f2d896(var_779e6a8c9be83f08, targetpos) {
  var_5ba6d6f92890cf5c = undefined;
  var_3ab6dffbe70bc2b0 = undefined;

  foreach(index, point in var_779e6a8c9be83f08) {
    distancesq = distancesquared(targetpos, point);

    if(!isDefined(var_5ba6d6f92890cf5c) || distancesq < var_5ba6d6f92890cf5c) {
      var_5ba6d6f92890cf5c = distancesq;
      var_3ab6dffbe70bc2b0 = index;
    }
  }

  return var_3ab6dffbe70bc2b0 ?? 0;
}

function private function_f9d371f2122d686b(pathpoints, player, starttimeseconds) {
  self notify(#"hash_fa69c06e6823fd61");
  self endon(#"hash_fa69c06e6823fd61");
  self endon(#"death");
  self endon(#"stop_curve");
  var_9c10d6932006d854 = level.framedurationseconds;
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  var_8e9b11a84b6d2433 = var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8e9b11a84b6d2433;
  var_5d95b3efc97d4832 = starttimeseconds;
  var_4e9a068160e71dfa = level.framedurationseconds;
  var_db3f21e6adad591f = var_5d95b3efc97d4832;

  while(self && var_5d95b3efc97d4832 < var_8e9b11a84b6d2433.var_f22e87dfeee0c22) {
    self.origin = function_2bf2352736fc6ac8(var_8e9b11a84b6d2433.splineid, var_5d95b3efc97d4832);
    self.var_7a0089c1369689a8 = function_2bf2352736fc6ac8(var_8e9b11a84b6d2433.splineid, var_5d95b3efc97d4832 + 3);
    self.angles = function_7062a9ae37ef4c8b(var_8e9b11a84b6d2433.splineid, var_5d95b3efc97d4832);

    if(var_5d95b3efc97d4832 >= var_db3f21e6adad591f) {
      self.var_fe951488e0bc375b = function_6fccf8548f429182(player, self.origin, var_cc391870082dcf41.var_a8c1467292c87baa, var_cc391870082dcf41.var_948ea464f4432830, var_cc391870082dcf41.var_89fa9d9a603525c3, var_cc391870082dcf41.var_b319a11128eb6df5);
      self.var_d0f4c2e381d1f875 = function_6fccf8548f429182(player, self.var_7a0089c1369689a8, var_cc391870082dcf41.var_a8c1467292c87baa, var_cc391870082dcf41.var_948ea464f4432830, var_cc391870082dcf41.var_89fa9d9a603525c3, var_cc391870082dcf41.var_b319a11128eb6df5);
      var_db3f21e6adad591f = var_5d95b3efc97d4832 + var_cc391870082dcf41.var_8b0a98d50d7e105a;
    }

    var_4e9a068160e71dfa = var_9c10d6932006d854 * self.var_fe951488e0bc375b;
    var_5d95b3efc97d4832 += var_4e9a068160e71dfa;
    waitframe();
  }
}

function private function_6fccf8548f429182(player, var_368849e38c19b00f, var_76227f9e199c8e21, var_68a1ef5dd3ab1323, maxdistance, mindistance) {
  if(!isPlayer(player) || !isalive(player)) {
    assertmsg("<dev string:x1a7>");
    return 1;
  }

  distance = distance(player.origin, var_368849e38c19b00f);
  var_82b885bec4f1fdff = max(0, distance - mindistance);
  var_b047aa5dc541fb54 = var_82b885bec4f1fdff / maxdistance;
  var_f3d22165a71e01d0 = var_76227f9e199c8e21 - var_b047aa5dc541fb54;
  var_ec5fdadfe68fe050 = clamp(var_f3d22165a71e01d0, var_68a1ef5dd3ab1323, var_76227f9e199c8e21);
  multiplier = var_ec5fdadfe68fe050;
  return multiplier;
}

function private function_828146a9df07fb7e(player, trigger) {
  self notify(#"hash_ba0c7cceb2c15b8f");
  self endon(#"hash_ba0c7cceb2c15b8f");

  if(player.var_1ae950ea7671389d.var_455040a21c942a72 || !isPlayer(player) || !isalive(player)) {
    return;
  }

  player function_1ca79e09e9f633d2();
  player function_a144ec87d3acc2ad(0);
  player.var_1ae950ea7671389d.var_455040a21c942a72 = 1;
}

function private function_b962c55828861263(player, trigger, triggerindex) {
  if(!isPlayer(player) || !isalive(player)) {
    return;
  }

  if(!self.var_1ae950ea7671389d.var_bbe93c9fcd9344a5 || !self.var_1ae950ea7671389d.var_b29f5c9ab160dda7) {
    return;
  }

  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  player.var_1ae950ea7671389d.var_4beaa026e8952df = var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8c40263a95df6cd8[triggerindex].killtrigger;
  player thread function_6fc8e1e2b62e5e69(player);
  player function_71f44724c5564e7e(triggerindex);
  player function_a144ec87d3acc2ad(triggerindex + 1);
  player namespace_26d230c726563961::playlocalsoundfx(#"winguit_ring");
  pbgpostfxbundlestart(player, %"sat_mp_freerun_ws_ring");
}

function private function_2b79899bfc464e2a(player, trigger) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player endon(#"hash_b634bc2e748614c7");

  if(!self.var_1ae950ea7671389d.var_bbe93c9fcd9344a5 || !self.var_1ae950ea7671389d.var_b29f5c9ab160dda7) {
    return;
  }

  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

  if(!var_cc391870082dcf41.var_da7ab9f670f6660d) {
    return;
  }

  wait 0.2;

  if(trigger == player.var_1ae950ea7671389d.var_4beaa026e8952df) {
    return;
  }

  namespace_1b96644b28500f05::function_aae76b5997fc6288(player);
}

function private function_6fc8e1e2b62e5e69(player) {
  self notify(#"hash_675d4f3242695cf9");
  self endon(#"hash_675d4f3242695cf9");
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

  if(var_cc391870082dcf41.var_32d91b71e61f8b15) {
    var_49df5ac72b63bd65 = player getvelocity();
    var_9cff07b6f7d9cd69 = anglesToForward(player getplayerangles());
    player setvelocity(var_49df5ac72b63bd65 + var_9cff07b6f7d9cd69 * 500);
    return;
  }

  endtimems = gettime() + var_cc391870082dcf41.var_d3bcc8034e8ebb40;

  while(isPlayer(player) && isalive(player)) {
    if(gettime() >= endtimems) {
      break;
    }

    var_81ea891e6bc9cb1e = player getvelocity();
    var_83039e1e6cfe6a0d = lengthsquared(var_81ea891e6bc9cb1e);

    if(var_83039e1e6cfe6a0d < var_cc391870082dcf41.var_84d1dbcaf7d2e286) {
      var_79415083d951c6f6 = var_81ea891e6bc9cb1e * var_cc391870082dcf41.var_ba748a5edfda3787;
      player setvelocity(var_79415083d951c6f6);
    }

    waitframe();
  }
}

function function_a144ec87d3acc2ad(ringindex) {
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  var_8c40263a95df6cd8 = var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8c40263a95df6cd8;

  if(ringindex < 0 || ringindex >= var_8c40263a95df6cd8.size) {
    return;
  }

  if(var_8c40263a95df6cd8[ringindex].var_6a41077566f415f5 && var_8c40263a95df6cd8[ringindex].var_c4d97a5e33190d06) {
    var_8c40263a95df6cd8[ringindex].var_c4d97a5e33190d06 function_6113853a877d5460(self);
    var_8c40263a95df6cd8[ringindex].var_6a41077566f415f5 function_d6a7b7ef13a57f38(self);
  }
}

function function_71f44724c5564e7e(ringindex) {
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  var_8c40263a95df6cd8 = var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8c40263a95df6cd8;

  if(ringindex < 0 || ringindex >= var_8c40263a95df6cd8.size) {
    return;
  }

  if(var_8c40263a95df6cd8[ringindex].var_6a41077566f415f5 && var_8c40263a95df6cd8[ringindex].var_c4d97a5e33190d06) {
    var_8c40263a95df6cd8[ringindex].var_6a41077566f415f5 function_6113853a877d5460(self);
    var_8c40263a95df6cd8[ringindex].var_c4d97a5e33190d06 function_d6a7b7ef13a57f38(self);
  }
}

function function_1ca79e09e9f633d2() {
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

  foreach(ring in var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8c40263a95df6cd8) {
    if(ring.var_6a41077566f415f5 && ring.var_c4d97a5e33190d06) {
      ring.var_6a41077566f415f5 function_6113853a877d5460(self);
      ring.var_c4d97a5e33190d06 function_d6a7b7ef13a57f38(self);
    }
  }
}

function private function_a7af488dc6d64f59(host, args) {
  var_e192ef1147f518ac = namespace_ec33f26de741e14e::function_7fb3afaa98ee9eeb("<dev string:x74>");
  var_e192ef1147f518ac.var_ded7be848ee3759a = !var_e192ef1147f518ac.var_ded7be848ee3759a;
  level thread function_f35ed16b4482eb79(var_e192ef1147f518ac.var_ded7be848ee3759a);
}

function private function_f35ed16b4482eb79(enabled) {
  self notify(#"hash_237b02e50aab68af");
  self endon(#"hash_237b02e50aab68af");

  if(!enabled) {
    return;
  }

  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

  while(true) {
    player = level.players[0];

    if(!player) {
      waitframe();
      continue;
    }

    foreach(index, var_ace0e7f66ef88fac in var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8c40263a95df6cd8) {
      var_dfbe331c7b1f42f9 = var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8c40263a95df6cd8[index + 1];
      distancesq = distancesquared(player.origin, var_ace0e7f66ef88fac.center.origin);

      if(distancesq < 20000000) {
        function_b3827d85be74a984(player, index, var_ace0e7f66ef88fac, var_dfbe331c7b1f42f9);
      }
    }

    waitframe();
  }
}

function private function_b3827d85be74a984(host, index, var_35611af0300ee14a, var_466eedc44d8ceabb) {
  origin = var_35611af0300ee14a.center.origin;

  if(!var_35611af0300ee14a.var_6a41077566f415f5) {
    assertmsg("<dev string:x1b4>");
  }

  var_e73c15952d4b75e6 = var_35611af0300ee14a.var_6a41077566f415f5 function_50b79f4d4032e234(host);
  var_bad8466f000a6e55 = var_35611af0300ee14a.var_c4d97a5e33190d06 function_50b79f4d4032e234(host);

  if(var_bad8466f000a6e55 && var_e73c15952d4b75e6) {
    var_5c5034c52bf01dcb = "<dev string:x1c1>";
    var_7cb873517468da39 = (1, 0, 0);
  } else if(var_bad8466f000a6e55) {
    var_5c5034c52bf01dcb = "<dev string:x1cb>";
    var_7cb873517468da39 = (0, 1, 0);
  } else if(var_e73c15952d4b75e6) {
    var_5c5034c52bf01dcb = "<dev string:x1d4>";
    var_7cb873517468da39 = (0, 0, 1);
  } else {
    var_5c5034c52bf01dcb = "<dev string:x1df>";
    var_7cb873517468da39 = (0.75, 0.75, 0.75);
  }

  if(var_466eedc44d8ceabb) {
    line(origin, var_466eedc44d8ceabb.center.origin, (1, 0.75, 0.75), 1, 0);
  }

  var_35611af0300ee14a.var_66be49adeb840328 = "<dev string:x1e9>" + index + "<dev string:x1f8>" + var_5c5034c52bf01dcb;
  print3d(origin + (0, 0, 200), var_35611af0300ee14a.var_66be49adeb840328, (1, 1, 1), 1, 1, 1, 1);
  box(origin, 0, (1, 0.75, 0.75), 0, 1);

  if(var_35611af0300ee14a.var_6a41077566f415f5) {
    sphere(var_35611af0300ee14a.var_6a41077566f415f5.origin, 30, (0.5, 0, 1), 1);
  }

  if(var_35611af0300ee14a.killtrigger) {
    drawtrigger(var_35611af0300ee14a.killtrigger, (1, 0, 0), 0);
  }

  drawtrigger(var_35611af0300ee14a.trigger, var_7cb873517468da39, 0);
}

function private function_1eec1c7b0f47ae17(host, args) {
  host function_3f24337d01ea0a9(host, host.origin);
}

function private function_d253f69fcb490e45(host, args) {
  var_e192ef1147f518ac = namespace_ec33f26de741e14e::function_7fb3afaa98ee9eeb("<dev string:x74>");
  var_e192ef1147f518ac.var_37d5ae223e5dfc26 = !var_e192ef1147f518ac.var_37d5ae223e5dfc26;
  level thread function_364f53de3a7c54e5(var_e192ef1147f518ac.var_37d5ae223e5dfc26, host);
}

function private function_364f53de3a7c54e5(enabled, player) {
  self notify(#"hash_187dab6dcd03d1b9");
  self endon(#"hash_187dab6dcd03d1b9");

  if(!enabled || !player) {
    return;
  }

  while(true) {
    function_6664ee99684fe22d(player);
    waitframe();
  }
}

function private function_6664ee99684fe22d(player) {
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

  foreach(pathpoint in var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8e9b11a84b6d2433.pathpoints) {
    sphere(pathpoint, 10, (0.5, 0, 1), 1);
  }

  foreach(pathpoint in var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8e9b11a84b6d2433.var_4fa4ecdd814e538d) {
    sphere(pathpoint, 10, (1, 1, 0), 1);
  }

  if(player.var_1ae950ea7671389d.var_b21b9e929d2232a9) {
    var_331e38461c38c0a3 = player.var_1ae950ea7671389d.var_b21b9e929d2232a9;
    var_5feafc607be8eb9c = distancesquared(player.origin, var_331e38461c38c0a3);
    var_ca87f43e853ecfce = clamp(var_5feafc607be8eb9c / var_cc391870082dcf41.var_b2b8c5bbe9a23daa, 0, 1);
    var_22d047ebdb4e873a = (var_ca87f43e853ecfce * 1, 1 - var_ca87f43e853ecfce, 0);
    line(player.origin, var_331e38461c38c0a3, var_22d047ebdb4e873a, 1, 1);
    sphere(var_331e38461c38c0a3, 15, var_22d047ebdb4e873a, 1);
    sphere(player.origin, 10, var_22d047ebdb4e873a, 1);
  }

  if(!player.var_1ae950ea7671389d.var_124652e8b6b5e993) {
    player.var_1ae950ea7671389d.var_124652e8b6b5e993 = 1;
    player childthread utility::function_9f777c9a7fffb9fc(var_cc391870082dcf41.var_ebb1b5e1824cbabd.var_8e9b11a84b6d2433.splineid, 999, "<dev string:x204>");
  }

  var_1d99511c6ec62a39 = player.var_1ae950ea7671389d.var_b29f5c9ab160dda7;

  if(!var_1d99511c6ec62a39) {
    return;
  }

  var_8086fb44cbecea09 = var_1d99511c6ec62a39.var_fe951488e0bc375b;
  var_6792150decbf4cb4 = var_1d99511c6ec62a39.var_d0f4c2e381d1f875;

  if(!isDefined(var_8086fb44cbecea09)) {
    return;
  }

  var_727499df48bb4055 = var_8086fb44cbecea09 < var_6792150decbf4cb4;

  if(var_727499df48bb4055) {
    var_92791e90cab31daa = var_6792150decbf4cb4;
    line(player.origin, var_1d99511c6ec62a39.var_7a0089c1369689a8, (1, 0.5, 0), 1, 1);
  } else {
    var_92791e90cab31daa = var_8086fb44cbecea09;
    line(player.origin, var_1d99511c6ec62a39.origin, (0, 1, 0), 1, 1);
  }

  maxdistance = var_cc391870082dcf41.var_89fa9d9a603525c3 / 3;
  mindistance = var_cc391870082dcf41.var_b319a11128eb6df5 / 3;
  sphere(var_1d99511c6ec62a39.origin, maxdistance, (0.75, 0.75, 0.75), 0);
  sphere(var_1d99511c6ec62a39.origin, mindistance, (0.75, 0.75, 0.75), 0);
  sphere(var_1d99511c6ec62a39.var_7a0089c1369689a8, 150, (0.5, 0, 1), 0);
  var_6607ea54a06f41c6 = max(0, var_92791e90cab31daa - var_cc391870082dcf41.var_948ea464f4432830);
  var_ac2551e9b3dbffba = var_cc391870082dcf41.var_a8c1467292c87baa - var_cc391870082dcf41.var_948ea464f4432830;
  ratio = var_6607ea54a06f41c6 / var_ac2551e9b3dbffba;
  var_f3d22165a71e01d0 = 1 - ratio;
  curcolor = (1 * ratio, 0, 1 * var_f3d22165a71e01d0);
  var_a83ee2bc43a8b284 = maxdistance - mindistance;
  size = mindistance + var_a83ee2bc43a8b284 * ratio;
  sphere(var_1d99511c6ec62a39.origin, size, curcolor, 0);

  if(!isDefined(var_755e1cc7b70bb0e5)) {
    var_755e1cc7b70bb0e5 = "<dev string:x20f>" + "<dev string:x21c>" + var_cc391870082dcf41.var_948ea464f4432830 + "<dev string:x227>" + var_92791e90cab31daa + "<dev string:x227>" + var_cc391870082dcf41.var_a8c1467292c87baa;
  }

  printtoscreen2d(20, 100, var_755e1cc7b70bb0e5, (1, 1, 1), 2);
}

# /