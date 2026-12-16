/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7e874027fd36f44f.gsc
**********************************************/

#using script_208a12cbcccbfa63;
#using script_353e34c229ca1589;
#using script_37a945f9ae16cee7;
#using script_3b5f1fa53313feda;
#using script_44280f644740bac;
#using script_791d33f366fa4602;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_94a725a4853ac529;

function init() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!isDefined(var_cc391870082dcf41.var_2fbbb592a4127a39)) {
    var_cc391870082dcf41.var_2fbbb592a4127a39 = game_utility_mp::function_4b7180ed8c2e9742("gametypebundle_frune");
  }

  var_cc391870082dcf41.var_89fa9d9a603525c3 = getdvarint(@ "hash_bee375610491fc22", var_cc391870082dcf41.var_2fbbb592a4127a39.var_f354d36721431933 ?? 1500);
  var_cc391870082dcf41.var_b319a11128eb6df5 = getdvarint(@ "hash_4cc4c540b9fa2b68", var_cc391870082dcf41.var_2fbbb592a4127a39.var_9cadfe1f8ead1629 ?? 500);
  var_cc391870082dcf41.var_148c7871815c14c6 = getdvarfloat(@ "hash_5ca3529d20be11cb", var_cc391870082dcf41.var_2fbbb592a4127a39.var_69b4735ceff927b0 ?? 800);
  var_cc391870082dcf41.var_948ea464f4432830 = getdvarfloat(@ "hash_ec0876ecb45bf4ec", var_cc391870082dcf41.var_2fbbb592a4127a39.var_9df5feff364cfbed ?? 0.75);
  var_cc391870082dcf41.var_a8c1467292c87baa = getdvarfloat(@ "hash_9e39809c2f14751a", var_cc391870082dcf41.var_2fbbb592a4127a39.var_3e6df2b8b78b363 ?? 2.5);
  var_cc391870082dcf41.var_8b0a98d50d7e105a = utility::function_6f5d2e1f1ff70482(getdvarfloat(@ "hash_cfac5636c1558be8", var_cc391870082dcf41.var_2fbbb592a4127a39.var_8b0d4680a5ca769f ?? 1800));
  var_cc391870082dcf41.var_864033a1afbdbf6f = getdvarint(@ "hash_e983671accde142", var_cc391870082dcf41.var_2fbbb592a4127a39.var_686dd4be3be80469 ?? 1);
  var_cc391870082dcf41.var_b2b8c5bbe9a23daa = getdvarfloat(@ "hash_98de46224e5992a7", var_cc391870082dcf41.var_2fbbb592a4127a39.var_6c615b98c09ca842 ?? 1900000);
  var_cc391870082dcf41.var_98dd7ea6eeda83e7 = getdvarint(@ "hash_b4a9dc09de6a2566", var_cc391870082dcf41.var_2fbbb592a4127a39.var_9e8ac1ea3f234cc3 ?? 3);
  var_cc391870082dcf41.var_6eaba596ad2c5518 = utility::function_6f5d2e1f1ff70482(getdvarint(@ "hash_ad74111e24dcf3e2", var_cc391870082dcf41.var_2fbbb592a4127a39.var_cb4ce8df990476d5 ?? 200));
  var_cc391870082dcf41.var_766d535374c2081c = getdvarfloat(@ "hash_21c01efe940d3b7b", var_cc391870082dcf41.var_2fbbb592a4127a39.var_c869d8b69e73955a ?? 4000000);
  var_cc391870082dcf41.var_34b33022d2478c4d = getdvarfloat(@ "hash_4fdd62d74033accf", var_cc391870082dcf41.var_2fbbb592a4127a39.var_4dc165b8f8a054c6 ?? 1e+06);
  var_cc391870082dcf41.var_da7ab9f670f6660d = getdvarint(@ "hash_cf94a49db0b528db", var_cc391870082dcf41.var_2fbbb592a4127a39.var_d51527b28870228c ?? 1);
  var_cc391870082dcf41.var_59ca663ac24b2a3 = getdvarint(@ "hash_918332b842f61a02", var_cc391870082dcf41.var_2fbbb592a4127a39.var_5ead49c0f91e4ce5 ?? 1);
  assert(var_cc391870082dcf41.var_b2b8c5bbe9a23daa < var_cc391870082dcf41.var_766d535374c2081c, "<dev string:x24>");
  assert(var_cc391870082dcf41.var_34b33022d2478c4d < var_cc391870082dcf41.var_b2b8c5bbe9a23daa, "<dev string:x6a>");
  var_cc391870082dcf41.var_84d1dbcaf7d2e286 = squared(getdvarint(@ "hash_22f0a6b88199acae", var_cc391870082dcf41.var_2fbbb592a4127a39.var_effa240cb0e9b1a9 ?? 1300));
  var_cc391870082dcf41.var_d3bcc8034e8ebb40 = getdvarint(@ "hash_c1ce439c76f300c0", var_cc391870082dcf41.var_2fbbb592a4127a39.var_c10df503cf36ac53 ?? 1500);
  var_cc391870082dcf41.var_ba748a5edfda3787 = getdvarfloat(@ "hash_e8c5bbd3eb2e0056", var_cc391870082dcf41.var_2fbbb592a4127a39.var_a6f6ea792b4f790b ?? 1.005);
  var_cc391870082dcf41.var_4952d4695940b10d = getdvarint(@ "hash_13be64426a09160a", var_cc391870082dcf41.var_2fbbb592a4127a39.var_17f932dac2c5a1c7 ?? 1);
  var_cc391870082dcf41.var_1db3bb91f6cefaba = [];
  function_59dab1aadb23a079();
  function_8686191e164138e9();
  level callback::add(#"hash_6cd8138b7ddba849", &function_828146a9df07fb7e);

  var_579f0804528a0dd2 = "<dev string:xc5>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:xfd>", "<dev string:x115>", &function_a7af488dc6d64f59, var_579f0804528a0dd2, "<dev string:x119>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x129>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x153>", "<dev string:x115>", &function_1eec1c7b0f47ae17, var_579f0804528a0dd2, "<dev string:x119>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x166>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x192>", "<dev string:x115>", &function_d253f69fcb490e45, var_579f0804528a0dd2, "<dev string:x119>", undefined);
  }
}

function private function_59dab1aadb23a079() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_49dbe13e3cc32995 = getEntArray("first_wingsuit_ring", #script_parameters);

  foreach(trigger in var_49dbe13e3cc32995) {
    var_ace0e7f66ef88fac = {
      #trigger: trigger
    };
    trigger.var_a66b1fa9a85ebac8 = var_ace0e7f66ef88fac;
    var_8c40263a95df6cd8 = [var_ace0e7f66ef88fac];
    var_5baac50de685242d = {
      #var_8c40263a95df6cd8: var_8c40263a95df6cd8
    };
    var_ace0e7f66ef88fac.var_68dee5345341afdc = var_8c40263a95df6cd8;
    var_ace0e7f66ef88fac.var_ac8ee80b02649fcd = var_5baac50de685242d;
    var_cc391870082dcf41.var_1db3bb91f6cefaba[var_cc391870082dcf41.var_1db3bb91f6cefaba.size] = var_5baac50de685242d;
    trigger::makeenterexittrigger(trigger, &function_b962c55828861263, undefined, undefined, undefined, undefined, var_ace0e7f66ef88fac);
  }

  foreach(var_31703a94976152a4 in var_cc391870082dcf41.var_1db3bb91f6cefaba) {
    var_8c40263a95df6cd8 = var_31703a94976152a4.var_8c40263a95df6cd8;
    trigger = var_8c40263a95df6cd8[0].trigger;

    while(true) {
      trigger = getEnt(trigger.target, #targetname);
      var_ace0e7f66ef88fac = {
        #trigger: trigger
      };
      trigger.var_a66b1fa9a85ebac8 = var_ace0e7f66ef88fac;
      var_ace0e7f66ef88fac.var_68dee5345341afdc = var_8c40263a95df6cd8;
      var_ace0e7f66ef88fac.var_ac8ee80b02649fcd = var_31703a94976152a4;
      var_31703a94976152a4.var_8c40263a95df6cd8[var_31703a94976152a4.var_8c40263a95df6cd8.size] = var_ace0e7f66ef88fac;
      trigger::makeenterexittrigger(trigger, &function_b962c55828861263, undefined, undefined, undefined, undefined, var_ace0e7f66ef88fac);

      if(!trigger.target) {
        break;
      }
    }
  }

  starttriggers = getEntArray("wingsuit_start_trigger", #script_noteworthy);

  foreach(var_651601f7d6dbc126 in starttriggers) {
    trigger = getEnt(var_651601f7d6dbc126.target, #targetname);
    trigger.var_a66b1fa9a85ebac8.var_651601f7d6dbc126 = var_651601f7d6dbc126;
  }

  var_bb3b1a4fba69132e = getEntArray("wingsuit_ring_centre", #script_noteworthy);

  foreach(var_8e25f673a31dbe69 in var_bb3b1a4fba69132e) {
    trigger = getEnt(var_8e25f673a31dbe69.target, #targetname);
    trigger.var_a66b1fa9a85ebac8.center = var_8e25f673a31dbe69;
  }

  killtriggers = getEntArray("wingsuit_kill_trigger", #script_noteworthy);

  foreach(killtrigger in killtriggers) {
    trigger = getEnt(killtrigger.target, #targetname);
    trigger.var_a66b1fa9a85ebac8.killtrigger = killtrigger;
    trigger::makeenterexittrigger(killtrigger, &function_2b79899bfc464e2a);
  }

  var_a118ed316acb55b2 = getentitylessscriptablearray("wingsuit_ring_unlit", #script_noteworthy);

  foreach(visual in var_a118ed316acb55b2) {
    trigger = getEnt(visual.target, #targetname);
    trigger.var_a66b1fa9a85ebac8.var_6a41077566f415f5 = visual;
  }

  var_118a16741ba3dd67 = getentitylessscriptablearray("wingsuit_ring_lit", #script_noteworthy);

  foreach(visual in var_118a16741ba3dd67) {
    trigger = getEnt(visual.target, #targetname);
    trigger.var_a66b1fa9a85ebac8.var_c4d97a5e33190d06 = visual;
    visual setscriptablepartstate(#"light", #"on");
  }

  var_2216b8bd5fdd7cf5 = getEntArray("wingsuit_ring_attachment", #script_noteworthy);

  foreach(collider in var_2216b8bd5fdd7cf5) {
    trigger = getEnt(collider.target, #targetname);
    trigger.var_a66b1fa9a85ebac8.collider = collider;
    collider enablelinkTo();
    collider linkTo(trigger.var_a66b1fa9a85ebac8.center);
  }

  var_e076467c00e4ea4 = utility::getStructArray("wingsuit_target_path_start", "script_noteworthy");

  foreach(startnode in var_e076467c00e4ea4) {
    trigger = getEnt(startnode.script_parameters, #targetname);
    trigger.var_a66b1fa9a85ebac8.splinestartnode = startnode;
  }

  var_3fdf250279954bdf = getEntArray("wingsuit_checkpoint", #script_noteworthy);

  foreach(var_280b831239ce382c in var_3fdf250279954bdf) {
    trigger = getEnt(var_280b831239ce382c.script_label, #targetname);
    trigger.var_a66b1fa9a85ebac8.var_280b831239ce382c = var_280b831239ce382c;
    var_280b831239ce382c.var_a66b1fa9a85ebac8 = trigger.var_a66b1fa9a85ebac8;
  }
}

function private function_ce774d22e539f043(player, trigger) {
  if(!isPlayer(player) || !isalive(player)) {
    return;
  }

  player.var_1ae950ea7671389d.var_7e467608b5bb093a = trigger;
}

function private function_23d8bfb5b9bf1895(player, trigger) {
  if(player.var_1ae950ea7671389d.var_7e467608b5bb093a) {
    player.var_1ae950ea7671389d.var_7e467608b5bb093a = undefined;
  }
}

function function_105c09e54abd16c2(player, var_5baac50de685242d) {
  player.var_1ae950ea7671389d.var_fde64571361c08d0 = var_5baac50de685242d;
}

function private function_5cbdc0f45836e6c0(player) {
  return player.var_1ae950ea7671389d.var_fde64571361c08d0;
}

function private function_5b4908b550f41333(player) {
  player.var_1ae950ea7671389d.var_fde64571361c08d0 = undefined;
}

function function_ca7da31bda8e254c() {
  self notify(#"hash_6d2e4e5bbe072608");
  self endon(#"hash_6d2e4e5bbe072608");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!var_cc391870082dcf41.var_4952d4695940b10d) {
    return;
  }

  waitframe();

  while(self) {
    if(self.var_1ae950ea7671389d.var_bbe93c9fcd9344a5 && !self iswingsuitdeployed()) {
      var_66322ee3bc7a5708 = self isonground() || self isonladder() || self isonzipline() || self isonascender();
      var_af1b5454810046e6 = !var_66322ee3bc7a5708 && (self isbasejumpavailable() || self isinfreefall() || self isskydiving());

      if(var_af1b5454810046e6) {
        val::set("frune_player_val", "skydive_force_script_collide", 1);
        self skydive_beginfreefall();
        self skydive_deployparachute();
        wait 0.25;
      }
    }

    waitframe();
  }
}

function function_fa8cd9286636aa86() {
  self notify(#"hash_ca50e550c2a015f8");
  self endon(#"hash_ca50e550c2a015f8");
  self endon(#"death_or_disconnect");

  while(self) {
    if(!isPlayer(self) || !isalive(self)) {
      waitframe();
      continue;
    }

    if(!self.var_1ae950ea7671389d.var_7e467608b5bb093a) {
      waitframe();
      continue;
    }

    var_7e467608b5bb093a = self.var_1ae950ea7671389d.var_7e467608b5bb093a;
    var_5012b59668143ee0 = function_4687359b506e4ad4(self, var_7e467608b5bb093a.var_ac8ee80b02649fcd.var_8e9b11a84b6d2433);

    if(!isPlayer(self) || !isalive(self)) {
      waitframe();
      continue;
    }

    if(var_5012b59668143ee0) {
      function_105c09e54abd16c2(self, var_7e467608b5bb093a.var_ac8ee80b02649fcd);
    } else {
      namespace_ded8111a82138b68::function_aae76b5997fc6288(self);
    }

    waitframe();
  }
}

function function_a7538c20aa2dd747() {
  self notify(#"hash_c0b06ea5f66ef419");
  self endon(#"hash_c0b06ea5f66ef419");
  self endon(#"death_or_disconnect");

  while(self) {
    if(!isPlayer(self) || !isalive(self)) {
      break;
    }

    var_c2efaec2cb5a270e = function_5cbdc0f45836e6c0(self);

    if(var_c2efaec2cb5a270e) {
      thread function_3f24337d01ea0a9(self, self.origin, var_c2efaec2cb5a270e);
    }

    waitframe();
  }
}

function function_183ded8ab72ea1da() {
  self notify(#"hash_a5100bd965338a4b");
  self endon(#"hash_a5100bd965338a4b");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  waitframe();

  while(self) {
    if(self.var_1ae950ea7671389d.var_bbe93c9fcd9344a5 && self.var_1ae950ea7671389d.var_b29f5c9ab160dda7) {
      var_66322ee3bc7a5708 = self isonground() || self isonladder() || self isonzipline() || self isonascender();
      iswingsuitdeployed = self iswingsuitdeployed();
      var_83039e1e6cfe6a0d = lengthsquared(self getvelocity());
      isstuck = !isDefined(var_83039e1e6cfe6a0d) || var_83039e1e6cfe6a0d < 100;

      if(var_66322ee3bc7a5708 || !iswingsuitdeployed || isstuck || self.var_1ae950ea7671389d.var_a30f15c98c66d0a0) {
        function_f6c7f9bb7bb8881d(self);
        namespace_ded8111a82138b68::function_aae76b5997fc6288(self);
        wait 0.2;
      }
    }

    waitframe();
  }
}

function private function_8686191e164138e9() {
  foreach(var_5baac50de685242d in game[#"hash_afc5977efa9bd5cf"].var_1db3bb91f6cefaba) {
    var_41b90478ccb4f2c3 = [];
    var_779e6a8c9be83f08 = [];
    var_5baac50de685242d.pathstructs = var_41b90478ccb4f2c3;
    var_5baac50de685242d.pathpoints = var_779e6a8c9be83f08;

    for(curnode = var_5baac50de685242d.var_8c40263a95df6cd8[0].splinestartnode; curnode; curnode = utility::getStruct(curnode.target, "targetname")) {
      var_41b90478ccb4f2c3[var_41b90478ccb4f2c3.size] = curnode;
      var_779e6a8c9be83f08[var_779e6a8c9be83f08.size] = curnode.origin;

      if(!curnode.target) {
        break;
      }
    }

    var_651601f7d6dbc126 = var_5baac50de685242d.var_8c40263a95df6cd8[0].var_651601f7d6dbc126 ?? spawn("trigger_radius", var_779e6a8c9be83f08[0], 0, 400, 400);
    var_651601f7d6dbc126.var_92dccc4bfa6c1bee = !isDefined(var_5baac50de685242d.var_8c40263a95df6cd8[0].var_651601f7d6dbc126);
    var_651601f7d6dbc126.var_ac8ee80b02649fcd = var_5baac50de685242d;
    trigger::makeenterexittrigger(var_651601f7d6dbc126, &function_ce774d22e539f043, &function_23d8bfb5b9bf1895);
    var_5baac50de685242d.var_651601f7d6dbc126 = var_651601f7d6dbc126;
    var_5baac50de685242d.var_8e9b11a84b6d2433 = function_70f5e2084fafa10d(var_5baac50de685242d.pathpoints);
  }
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
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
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

function private function_3f24337d01ea0a9(player, var_39a49dc4dece1623, var_ebb1b5e1824cbabd) {
  self notify(#"hash_f29bb6c1a4fc97b");
  self endon(#"hash_f29bb6c1a4fc97b");
  player endon(#"death_or_disconnect");
  function_5b4908b550f41333(player);
  function_f6c7f9bb7bb8881d(player);
  pathpoints = var_ebb1b5e1824cbabd.pathpoints;
  var_7c170ceae0649b57 = [#"teamselect", player getentitynumber()];
  var_1d99511c6ec62a39 = spawnscriptable("mp_sat_freerun_wingsuit_chase_target", pathpoints[0], undefined, undefined, var_7c170ceae0649b57);
  player.var_1ae950ea7671389d.var_b29f5c9ab160dda7 = var_1d99511c6ec62a39;
  player.var_1ae950ea7671389d.var_a30f15c98c66d0a0 = undefined;
  var_1d99511c6ec62a39 setscriptablepartstate(#"base", #"active");
  starttimeseconds = function_ca602e5df1f2d896(var_ebb1b5e1824cbabd.var_8e9b11a84b6d2433.var_4fa4ecdd814e538d, var_39a49dc4dece1623);

  if(game[#"hash_afc5977efa9bd5cf"].var_864033a1afbdbf6f) {
    player thread function_fd17360462312fbf(player, starttimeseconds, var_ebb1b5e1824cbabd.var_8e9b11a84b6d2433);
  }

  var_1d99511c6ec62a39 function_f9d371f2122d686b(pathpoints, player, starttimeseconds, var_ebb1b5e1824cbabd.var_8e9b11a84b6d2433);

  if(var_1d99511c6ec62a39) {
    var_1d99511c6ec62a39 setscriptablepartstate(#"base", #"Caught");
  }
}

function function_f6c7f9bb7bb8881d(player) {
  if(player.var_1ae950ea7671389d.var_b29f5c9ab160dda7) {
    player.var_1ae950ea7671389d.var_b29f5c9ab160dda7 freescriptable();
    player.var_1ae950ea7671389d.var_b29f5c9ab160dda7 = undefined;
    player.var_1ae950ea7671389d.var_4beaa026e8952df = undefined;
    player.var_1ae950ea7671389d.var_a30f15c98c66d0a0 = undefined;
  }
}

function private function_fd17360462312fbf(player, var_c6cbea51379083ef, var_8e9b11a84b6d2433) {
  self notify(#"hash_6dd7a5850e5abf97");
  self endon(#"hash_6dd7a5850e5abf97");
  player endon(#"death_or_disconnect");
  player endon(#"hash_b634bc2e748614c7");
  var_5012b59668143ee0 = function_a12cdefcd090c2f9(player, var_c6cbea51379083ef, var_8e9b11a84b6d2433);

  if(!var_5012b59668143ee0) {
    self.var_1ae950ea7671389d.var_a30f15c98c66d0a0 = 1;
  }
}

function private function_3fb56cf82f55bf52() {
  return game[#"hash_afc5977efa9bd5cf"].var_b2b8c5bbe9a23daa - game[#"hash_afc5977efa9bd5cf"].var_34b33022d2478c4d;
}

function private function_4687359b506e4ad4(player, var_8e9b11a84b6d2433) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_310eb32985bd2183 = var_cc391870082dcf41.var_766d535374c2081c;
  startpoint = var_8e9b11a84b6d2433.var_4fa4ecdd814e538d[0];
  var_b6251ee9578406d6 = distancesquared(player.origin, startpoint);

  if(var_b6251ee9578406d6 > var_310eb32985bd2183) {
    Warning = "<dev string:x1a6>";
    Warning += "<dev string:x1df>";
    Warning += "<dev string:x237>" + player.origin;
    Warning += "<dev string:x244>" + (player.var_1ae950ea7671389d.var_5d2808acb2baf0ab.origin ?? "<dev string:x250>");
    Warning += "<dev string:x255>" + (player.var_1ae950ea7671389d.zoneindex ?? 0) + "<dev string:x26b>" + (player.var_1ae950ea7671389d.var_9edcb06427e136cc ?? 0);
    assertmsg(Warning);

    wait 0.25;
  }

  player.var_1ae950ea7671389d.var_b21b9e929d2232a9 = startpoint;

  var_87686b3f3ffddda8 = var_cc391870082dcf41.var_6eaba596ad2c5518;
  var_3f89165f9e1e2fa4 = var_b6251ee9578406d6;
  var_513e68c28c7f7ba8 = function_3fb56cf82f55bf52();

  while(true) {
    var_3f89165f9e1e2fa4 = distancesquared(player.origin, startpoint);

    if(var_3f89165f9e1e2fa4 > var_310eb32985bd2183) {
      return false;
    }

    if(player && player iswingsuitdeployed() && var_3f89165f9e1e2fa4 < var_513e68c28c7f7ba8) {
      break;
    }

    wait var_87686b3f3ffddda8;
  }

  return true;
}

function private function_a12cdefcd090c2f9(player, var_c6cbea51379083ef, var_8e9b11a84b6d2433) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_5d95b3efc97d4832 = var_c6cbea51379083ef;
  var_92e41db552a5791b = var_cc391870082dcf41.var_98dd7ea6eeda83e7;
  var_310eb32985bd2183 = var_cc391870082dcf41.var_b2b8c5bbe9a23daa;
  startpoint = var_8e9b11a84b6d2433.var_4fa4ecdd814e538d[var_5d95b3efc97d4832];
  var_b6251ee9578406d6 = distancesquared(player.origin, startpoint);

  if(var_b6251ee9578406d6 > var_310eb32985bd2183) {
    Warning = "<dev string:x26d>";
    Warning += "<dev string:x29e>";
    Warning += "<dev string:x237>" + player.origin;
    Warning += "<dev string:x244>" + (player.var_1ae950ea7671389d.var_5d2808acb2baf0ab.origin ?? "<dev string:x250>");
    Warning += "<dev string:x255>" + (player.var_1ae950ea7671389d.zoneindex ?? 0) + "<dev string:x26b>" + (player.var_1ae950ea7671389d.var_9edcb06427e136cc ?? 0);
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
      return false;
    }

    wait var_87686b3f3ffddda8;
  }

  return true;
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

function private function_f9d371f2122d686b(pathpoints, player, starttimeseconds, var_8e9b11a84b6d2433) {
  self notify(#"hash_ba66c3cb5c4415c9");
  self endon(#"hash_ba66c3cb5c4415c9");
  self endon(#"death");
  self endon(#"stop_curve");
  var_9c10d6932006d854 = level.framedurationseconds;
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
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
    assertmsg("<dev string:x2d9>");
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

function private function_828146a9df07fb7e(params) {
  player = self;

  if(!isPlayer(player) || !isalive(player)) {
    return;
  }

  player function_1ca79e09e9f633d2();

  foreach(var_5baac50de685242d in game[#"hash_afc5977efa9bd5cf"].var_1db3bb91f6cefaba) {
    var_1d8f8c08460f2782 = var_5baac50de685242d.var_8c40263a95df6cd8[0];
    player function_a144ec87d3acc2ad(var_1d8f8c08460f2782);
  }

  player.var_1ae950ea7671389d.var_455040a21c942a72 = 1;
}

function private function_4c2326b4ed730a71(var_ace0e7f66ef88fac) {
  var_8c40263a95df6cd8 = var_ace0e7f66ef88fac.var_68dee5345341afdc;

  foreach(i, var_92c68deb0b01609b in var_8c40263a95df6cd8) {
    if(var_ace0e7f66ef88fac == var_92c68deb0b01609b && var_8c40263a95df6cd8.size > i + 1) {
      return var_8c40263a95df6cd8[i + 1];
    }
  }
}

function private function_b962c55828861263(player, trigger, var_ace0e7f66ef88fac) {
  if(!isPlayer(player) || !isalive(player)) {
    return;
  }

  if(!self.var_1ae950ea7671389d.var_bbe93c9fcd9344a5 || !self.var_1ae950ea7671389d.var_b29f5c9ab160dda7) {
    return;
  }

  player.var_1ae950ea7671389d.var_4beaa026e8952df = var_ace0e7f66ef88fac.killtrigger;
  player.var_1ae950ea7671389d.var_9c2e9d85c8a0a8b4 = var_ace0e7f66ef88fac.var_280b831239ce382c;
  player thread function_6fc8e1e2b62e5e69(player);
  player function_71f44724c5564e7e(var_ace0e7f66ef88fac);
  var_dfbe331c7b1f42f9 = function_4c2326b4ed730a71(var_ace0e7f66ef88fac);

  if(var_dfbe331c7b1f42f9) {
    player function_a144ec87d3acc2ad(var_dfbe331c7b1f42f9);
  }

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

  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!var_cc391870082dcf41.var_da7ab9f670f6660d) {
    return;
  }

  wait 0.2;

  if(trigger == player.var_1ae950ea7671389d.var_4beaa026e8952df) {
    if(player.var_1ae950ea7671389d.var_9c2e9d85c8a0a8b4.script_parameters == "wingsuit_course_end") {
      if(var_cc391870082dcf41.var_59ca663ac24b2a3) {
        namespace_c41f357b2d127aee::function_b90bc384cbf8537a(player, var_cc391870082dcf41.emptyloadout);
      }

      function_f6c7f9bb7bb8881d(player);
    }

    return;
  }

  player.var_1ae950ea7671389d.var_a30f15c98c66d0a0 = 1;
}

function private function_6fc8e1e2b62e5e69(player) {
  self notify(#"hash_3b36a4df0c46b9de");
  self endon(#"hash_3b36a4df0c46b9de");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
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

function function_2e7b310429c9cfe5(player, checkpoint) {
  if(!checkpoint.var_a66b1fa9a85ebac8) {
    return;
  }

  player function_1ca79e09e9f633d2();
  player function_a144ec87d3acc2ad(checkpoint.var_a66b1fa9a85ebac8);
}

function private function_a144ec87d3acc2ad(var_ace0e7f66ef88fac) {
  if(!var_ace0e7f66ef88fac.var_6a41077566f415f5) {
    assertmsg("<dev string:x2e6>" + var_ace0e7f66ef88fac);
    return;
  }

  if(!var_ace0e7f66ef88fac.var_c4d97a5e33190d06) {
    assertmsg("<dev string:x30d>" + var_ace0e7f66ef88fac);
    return;
  }

  var_ace0e7f66ef88fac.var_c4d97a5e33190d06 function_6113853a877d5460(self);
  var_ace0e7f66ef88fac.var_6a41077566f415f5 function_d6a7b7ef13a57f38(self);
}

function private function_71f44724c5564e7e(var_ace0e7f66ef88fac) {
  if(!var_ace0e7f66ef88fac.var_6a41077566f415f5) {
    assertmsg("<dev string:x2e6>" + var_ace0e7f66ef88fac);
    return;
  }

  if(!var_ace0e7f66ef88fac.var_c4d97a5e33190d06) {
    assertmsg("<dev string:x30d>" + var_ace0e7f66ef88fac);
    return;
  }

  var_ace0e7f66ef88fac.var_6a41077566f415f5 function_6113853a877d5460(self);
  var_ace0e7f66ef88fac.var_c4d97a5e33190d06 function_d6a7b7ef13a57f38(self);
}

function private function_1ca79e09e9f633d2() {
  foreach(var_5baac50de685242d in game[#"hash_afc5977efa9bd5cf"].var_1db3bb91f6cefaba) {
    foreach(var_ace0e7f66ef88fac in var_5baac50de685242d.var_8c40263a95df6cd8) {
      if(!var_ace0e7f66ef88fac.var_6a41077566f415f5) {
        assertmsg("<dev string:x2e6>" + var_ace0e7f66ef88fac);
        continue;
      }

      if(!var_ace0e7f66ef88fac.var_c4d97a5e33190d06) {
        assertmsg("<dev string:x30d>" + var_ace0e7f66ef88fac);
        continue;
      }

      var_ace0e7f66ef88fac.var_6a41077566f415f5 function_6113853a877d5460(self);
      var_ace0e7f66ef88fac.var_c4d97a5e33190d06 function_d6a7b7ef13a57f38(self);
    }
  }
}

function private function_a7af488dc6d64f59(host, args) {
  var_e192ef1147f518ac = namespace_ec33f26de741e14e::function_7fb3afaa98ee9eeb("<dev string:x115>");
  var_e192ef1147f518ac.var_ded7be848ee3759a = !var_e192ef1147f518ac.var_ded7be848ee3759a;
  level thread function_f35ed16b4482eb79(var_e192ef1147f518ac.var_ded7be848ee3759a);
}

function private function_f35ed16b4482eb79(enabled) {
  self notify(#"hash_28f180b64bb308b4");
  self endon(#"hash_28f180b64bb308b4");

  if(!enabled) {
    return;
  }

  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  while(true) {
    player = level.players[0];

    if(!player) {
      waitframe();
      continue;
    }

    foreach(var_ebb1b5e1824cbabd in var_cc391870082dcf41.var_1db3bb91f6cefaba) {
      foreach(index, var_ace0e7f66ef88fac in var_ebb1b5e1824cbabd.var_8c40263a95df6cd8) {
        var_dfbe331c7b1f42f9 = var_ebb1b5e1824cbabd.var_8c40263a95df6cd8[index + 1];
        distancesq = distancesquared(player.origin, var_ace0e7f66ef88fac.center.origin);

        if(distancesq < 20000000) {
          function_b3827d85be74a984(player, index, var_ace0e7f66ef88fac, var_dfbe331c7b1f42f9);
        }
      }
    }

    waitframe();
  }
}

function private function_b3827d85be74a984(host, index, var_35611af0300ee14a, var_466eedc44d8ceabb) {
  origin = var_35611af0300ee14a.center.origin;

  if(!var_35611af0300ee14a.var_6a41077566f415f5) {
    assertmsg("<dev string:x338>");
  }

  var_e73c15952d4b75e6 = var_35611af0300ee14a.var_6a41077566f415f5 function_50b79f4d4032e234(host);
  var_bad8466f000a6e55 = var_35611af0300ee14a.var_c4d97a5e33190d06 function_50b79f4d4032e234(host);

  if(var_bad8466f000a6e55 && var_e73c15952d4b75e6) {
    var_5c5034c52bf01dcb = "<dev string:x345>";
    var_7cb873517468da39 = (1, 0, 0);
  } else if(var_bad8466f000a6e55) {
    var_5c5034c52bf01dcb = "<dev string:x34f>";
    var_7cb873517468da39 = (0, 1, 0);
  } else if(var_e73c15952d4b75e6) {
    var_5c5034c52bf01dcb = "<dev string:x358>";
    var_7cb873517468da39 = (0, 0, 1);
  } else {
    var_5c5034c52bf01dcb = "<dev string:x363>";
    var_7cb873517468da39 = (0.75, 0.75, 0.75);
  }

  if(var_466eedc44d8ceabb) {
    line(origin, var_466eedc44d8ceabb.center.origin, (1, 0.75, 0.75), 1, 0);
  }

  var_35611af0300ee14a.var_66be49adeb840328 = "<dev string:x36d>" + index + "<dev string:x37c>" + var_5c5034c52bf01dcb;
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
  assertmsg("<dev string:x388>");
  host function_3f24337d01ea0a9(host, host.origin);
}

function private function_d253f69fcb490e45(host, args) {
  var_e192ef1147f518ac = namespace_ec33f26de741e14e::function_7fb3afaa98ee9eeb("<dev string:x115>");
  var_e192ef1147f518ac.var_37d5ae223e5dfc26 = !var_e192ef1147f518ac.var_37d5ae223e5dfc26;
  level thread function_364f53de3a7c54e5(var_e192ef1147f518ac.var_37d5ae223e5dfc26, host);
}

function private function_364f53de3a7c54e5(enabled, player) {
  self notify(#"hash_a2c78412ed35e4a9");
  self endon(#"hash_a2c78412ed35e4a9");

  if(!enabled || !player) {
    return;
  }

  while(true) {
    function_6664ee99684fe22d(player);
    waitframe();
  }
}

function private function_6664ee99684fe22d(player) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  foreach(var_5baac50de685242d in var_cc391870082dcf41.var_1db3bb91f6cefaba) {
    foreach(pathpoint in var_5baac50de685242d.var_8e9b11a84b6d2433.pathpoints) {
      sphere(pathpoint, 10, (0.5, 0, 1), 1);
    }
  }

  foreach(var_5baac50de685242d in var_cc391870082dcf41.var_1db3bb91f6cefaba) {
    foreach(pathpoint in var_5baac50de685242d.var_8e9b11a84b6d2433.var_4fa4ecdd814e538d) {
      sphere(pathpoint, 10, (1, 1, 0), 1);
    }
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

    foreach(var_5baac50de685242d in var_cc391870082dcf41.var_1db3bb91f6cefaba) {
      player childthread utility::function_9f777c9a7fffb9fc(var_5baac50de685242d.var_8e9b11a84b6d2433.splineid, 999, "<dev string:x3b2>");
    }
  }

  foreach(var_5baac50de685242d in var_cc391870082dcf41.var_1db3bb91f6cefaba) {
    function_35c7f8f99e5398f4(var_5baac50de685242d, player);

    foreach(var_ace0e7f66ef88fac in var_5baac50de685242d.var_8c40263a95df6cd8) {
      function_b5da8da33f4d34aa(var_ace0e7f66ef88fac);
    }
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
    var_755e1cc7b70bb0e5 = "<dev string:x3bd>" + "<dev string:x3ca>" + var_cc391870082dcf41.var_948ea464f4432830 + "<dev string:x3d5>" + var_92791e90cab31daa + "<dev string:x3d5>" + var_cc391870082dcf41.var_a8c1467292c87baa;
  }

  printtoscreen2d(20, 100, var_755e1cc7b70bb0e5, (1, 1, 1), 2);
}

function private function_35c7f8f99e5398f4(var_5baac50de685242d, player) {
  var_651601f7d6dbc126 = var_5baac50de685242d.var_651601f7d6dbc126;

  if(!var_651601f7d6dbc126) {
    return;
  }

  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_e5c872c04bc2f32e = var_5baac50de685242d.var_8e9b11a84b6d2433.var_4fa4ecdd814e538d[0];
  var_758c630782daee01 = 4 * var_cc391870082dcf41.var_766d535374c2081c;

  if(distancesquared(player.origin, var_e5c872c04bc2f32e) > var_758c630782daee01) {
    return;
  }

  drawtrigger(var_651601f7d6dbc126, (0, 1, 1), 1);
  sphere(var_e5c872c04bc2f32e, sqrt(var_cc391870082dcf41.var_766d535374c2081c), (1, 0, 0), 0);
  sphere(var_e5c872c04bc2f32e, sqrt(function_3fb56cf82f55bf52()), (1, 0.5, 0), 0);
  sphere(var_e5c872c04bc2f32e, sqrt(var_cc391870082dcf41.var_b2b8c5bbe9a23daa), (0, 1, 0), 0);

  if(!isDefined(var_5baac50de685242d.var_ba3f3b9b82101707)) {
    var_5baac50de685242d.var_ba3f3b9b82101707 = "<dev string:x3d9>" + (var_651601f7d6dbc126.target ?? "<dev string:x250>");
  }

  if(!isDefined(var_5baac50de685242d.var_2d957041047e9f07)) {
    var_5baac50de685242d.var_2d957041047e9f07 = "<dev string:x3eb>" + (var_651601f7d6dbc126.var_92dccc4bfa6c1bee ? "<dev string:x402>" : "<dev string:x407>");
  }

  var_5baac50de685242d.var_f9c9028a9b3bec10 = "<dev string:x40d>" + (isDefined(player.var_1ae950ea7671389d.var_7e467608b5bb093a) ? "<dev string:x402>" : "<dev string:x407>");
  print3d(var_651601f7d6dbc126.origin + (0, 0, 60), var_5baac50de685242d.var_ba3f3b9b82101707, (1, 1, 1), 1, 1, 1, 1);
  print3d(var_651601f7d6dbc126.origin + (0, 0, 40), var_5baac50de685242d.var_2d957041047e9f07, (1, 1, 1), 1, 1, 1, 1);
  print3d(var_651601f7d6dbc126.origin + (0, 0, 20), var_5baac50de685242d.var_f9c9028a9b3bec10, (1, 1, 1), 1, 1, 1, 1);
}

function private function_b5da8da33f4d34aa(var_ace0e7f66ef88fac) {
  center = var_ace0e7f66ef88fac.center;

  if(!center) {
    return;
  }

  if(!isDefined(var_ace0e7f66ef88fac.var_376a22a244b1df73)) {
    var_ace0e7f66ef88fac.var_376a22a244b1df73 = "<dev string:x3d9>" + center.target;
  }

  print3d(center.origin + (0, 0, 20), var_ace0e7f66ef88fac.var_376a22a244b1df73, (1, 1, 1), 1, 1, 1, 1);
}

# /