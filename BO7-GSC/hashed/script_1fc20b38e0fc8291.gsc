/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1fc20b38e0fc8291.gsc
**********************************************/

#using script_190e128009243fcb;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_38a61e43967bfd11;
#using script_46e6a605b00ce67c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_4cc8a0ecc1f50901;
#using script_640b69521097c6a5;
#using script_6a71daf1a601e6f5;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_9772b0f07bd45dc3;

function function_4ae528e72a7e4964() {
  function_b458a037df882ec9();
}

function function_455640e34ccee849(cooldown_s) {
  self.var_3b0e94cacb0567c0 = cooldown_s;
}

function function_243754bbfbe41d62(cooldown_s) {
  self.var_f9dbb2766aaa877d = cooldown_s;
}

function function_74b1abf2ff7760b9() {
  function_4300b63d28ccdcec();
  self.var_7cbde7b93399a096 = 0;
  self.var_59a67f4a2bd3b5f7 = 0;
  self.var_5854d52bc771060 = undefined;
  self.var_149c7ca28b59287b = 0;
  self.var_9c344f8b4d3d4884 = 0;
  self.var_50781d61dc86a4bf = 1;
  self.var_40343aab3a3be65e = undefined;
  self.var_3b89efd305efc98d = undefined;
  self notify(#"dash_cancelled");
  self notify(#"bdashended");
  utility::ent_flag_clear("in_dash");
  utility::function_7c10ea82c1e305b8("dash", "off");
  utility::function_7c10ea82c1e305b8("dash_impact", "off");
  self.turnrate = getdvarfloat(@ "hash_9eb91e5809ae424e", 0.1);
}

function function_78ee30c467f0dada() {
  self.var_a4028c005af94a05 = 0;
  self.var_df13f8eb676bae22 = 0;
  self.var_76197e1f6e9de341 = 0;
  self.var_66e9628acb91535d = 0;
  self.var_d4984593f407a505 = undefined;
  self.var_a754b82be6b582a3 = undefined;
  self.var_6eb184994f060f2c = undefined;
  self.var_95b6de8f06af3afd = 0;
  self.var_90ed982408bb66a5 = undefined;
  self.var_1cf0ad3b437ffbc3 = undefined;
  self.var_669dfe06cc13b98c = undefined;
  self.var_ccb28f4c49b9f2b6 = undefined;
  self.var_50781d61dc86a4bf = 1;
  self.var_9c344f8b4d3d4884 = 0;
  self.var_a51c77ac6a55f857 = 0;
  self.var_40343aab3a3be65e = undefined;
  self.var_7cbde7b93399a096 = 0;
  self.var_59a67f4a2bd3b5f7 = 0;
  self.var_5854d52bc771060 = undefined;
  self.var_149c7ca28b59287b = 0;
  self.var_f122084c179b6412 = 0;
  self.var_e463e01d922ca747 = 0;
  self.var_3b89efd305efc98d = undefined;
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_3b0e94cacb0567c0 = settings.var_f0503fbc6f311e74 ?? 7;
  self.var_f436015a784fd6d6 = settings.var_407cf46bfc67931c ?? 1;
  self.var_a50620578c87cd34 = settings.var_7618694e08490981 ?? 1000;
  self.var_4f8044d391620065 = settings.var_a804a1d826886f24 ?? 0.5;
  self.var_9cfec2901f9e9ad4 = settings.var_84b7916e776b0a62 ?? 0;
  self.var_61abea2ed9e609b8 = settings.var_7ca65fdd83ceb36f ?? 600;
  self.var_c2d80a92e9dabd4e = settings.var_7ce41792e1cfea56 ?? 0.15;
  self.var_6c3fdc08552c87c9 = settings.var_59ada85f4e9fb2e0 ?? 350;
  self.var_bf19d4231dfe122c = settings.var_36eec205d59f3011 ?? 2;
  self.var_c0c4796bce072f68 = settings.var_d67801fccd06969e ?? 2;
  self.var_f9dbb2766aaa877d = settings.var_5f4dbc7988b3ef75 ?? 7;
  self.var_3076152a3d1090ee = settings.var_c40f0dc384b2361f ?? 100;
  self.var_b6ff6012a9076027 = settings.var_34039b26b2512a81 ?? 500;
  self.var_5ffa91983de9a78a = settings.var_ebc7573822581750 ?? 20;
  self.var_88fc4b511eacdfe2 = settings.var_100ec5491f7e2ae4 ?? 300;
  self.var_45cd0e8da08930d8 = settings.var_506afaf8fd5f3202 ?? 200;
  self.var_90cbf53c8aadc70a = settings.var_abaa5746e1e169f3 ?? 90;
  self.var_4426c19e05baff2b = settings.var_67d0369942a8db5d ?? 30;
  self.var_95725ddb8cd0791a = settings.var_f5121715b9a993e1 ?? 500;
  self.var_b8dbeae628c43c90 = settings.var_4bc4cdb5ec3b123 ?? 1;
  self.var_cb16347c9f706fef = settings.var_3cd9a4e6f97560c7 ?? 110;
  self.var_750fa061a984e09e = settings.var_b336e66cdcd90b5f ?? 0.25;
  thread function_381ad2ba9c355c0f();
  thread function_5df580fadaba6f9f();
  thread function_106801f66cbd7c6a();
}

function private function_bbc373b97c7dee44() {
  self endon(#"death");
  self endon(#"dash_cancelled");
  wait 6;

  if(!self.var_7cbde7b93399a096) {
    return;
  }

  self.var_7cbde7b93399a096 = 0;
}

function function_bdcff76d5355e86f(taskid, params) {
  if(self getaiblackboarddynamic("charge_into_dash_combo")) {
    self function_786bb6aa1b76c7ee("charge_into_dash_combo", 0);
  }

  assert(isalive(self) && isai(self));

  if(!isalive(self) || !isai(self)) {
    return anim.failure;
  }

  if(zombie_stun::is_stunned()) {
    return anim.failure;
  }

  if(asm::asm_getcurrentstatename(self.asmname) == "dash") {
    return anim.running;
  }

  if(self.var_7cbde7b93399a096) {
    return anim.running;
  }

  if(namespace_cf4ab51195a21b92::function_9dddd89ce61e2f9e()) {
    return anim.running;
  }

  if(!getdvarint(@ "hash_ab75c3355dac252e", self.var_b8dbeae628c43c90)) {
    return anim.failure;
  }

  var_b50121b889671274 = function_1de098af38a28c57(self.var_ccb28f4c49b9f2b6);

  if(utility::time_has_passed(self.var_a4028c005af94a05, var_b50121b889671274)) {
    var_97f39f09610a5f61 = isalive(self.var_ccb28f4c49b9f2b6) && self.var_76197e1f6e9de341 >= getdvarfloat(@ "hash_16367d320e06778c", self.var_f436015a784fd6d6);
    var_846ec42fb41b70f9 = self.var_66e9628acb91535d >= getdvarfloat(@ "hash_b377957a646d0ed7", self.var_4f8044d391620065);

    if(var_97f39f09610a5f61 && var_846ec42fb41b70f9) {
      var_ef10226e8d8b874 = vectorNormalize(self.var_ccb28f4c49b9f2b6.origin - self.origin);

      if(vectordot(anglesToForward(self.angles), var_ef10226e8d8b874) >= 0.95) {
        direction = function_f6dff83f1a9ba519(self.var_ccb28f4c49b9f2b6);

        if(isDefined(direction)) {
          var_d721e18aba4cb066 = function_7bd1eaf46ce5d740(self.var_ccb28f4c49b9f2b6);

          if(function_a99cfab6565f7a32(direction, var_d721e18aba4cb066)) {
            self.var_3b89efd305efc98d = undefined;
            return anim.failure;
          }

          self.var_f122084c179b6412 = 1;
          self.var_76197e1f6e9de341 = 0;
          self.var_66e9628acb91535d = 0;
          self.var_ccb28f4c49b9f2b6 = undefined;
          function_cc887d13811b9d6f(direction, undefined, 0, var_d721e18aba4cb066);
          return anim.success;
        }
      }
    }
  }

  if(function_43a5a5d8f21362b8(1)) {
    return anim.running;
  }

  return anim.failure;
}

function function_43a5a5d8f21362b8(var_2ce2f5b464056fe8) {
  if(zombie_stun::is_stunned()) {
    return false;
  }

  if(!getdvarint(@ "hash_ab75c3355dac252e", self.var_b8dbeae628c43c90)) {
    return false;
  }

  if(utility::time_has_passed(self.var_df13f8eb676bae22, getdvarfloat(@ "hash_22d1dbe6aea7a9b3", self.var_f9dbb2766aaa877d))) {
    var_bc5b2f70ad12260 = getdvarfloat(@ "hash_839b1333a27c128d", self.var_b6ff6012a9076027);
    var_a587e09287e29f13 = function_265f522fdbaf8c10();
    var_ce56fe807b3e078b = function_283d7d8a52cbd5f4();
    var_8972e87ef00c88d = var_a587e09287e29f13 * var_bc5b2f70ad12260 + var_ce56fe807b3e078b - 15;
    [var_dc807007f62302a6, var_9fc971fa817763ae, var_a70d30da31d3b773] = function_c12459e7a96618f2(var_8972e87ef00c88d);

    if(var_dc807007f62302a6) {
      if(abs(var_dc807007f62302a6) >= getdvarfloat(@ "hash_df6a56db008c916d", self.var_cb16347c9f706fef)) {
        var_db72e15d0ca9a676 = function_e4670c4b0acd6059(var_a70d30da31d3b773, var_a587e09287e29f13, var_bc5b2f70ad12260, var_ce56fe807b3e078b);

        if(var_db72e15d0ca9a676) {
          var_fc75a01b3953dd4a = var_db72e15d0ca9a676 <= 1;

          if(var_2ce2f5b464056fe8) {
            self.var_7cbde7b93399a096 = 1;
            self.var_50781d61dc86a4bf = 0.65;
            self.var_9c344f8b4d3d4884 = var_fc75a01b3953dd4a;
            self._blackboard.meleerequestedtarget = var_9fc971fa817763ae;
            self.var_59a67f4a2bd3b5f7 = 1;
            self.var_5854d52bc771060 = var_9fc971fa817763ae;
            self.var_149c7ca28b59287b = var_db72e15d0ca9a676 - 1;
            namespace_c57c4bda2cd4484a::function_5d712bb2b5876699(var_9fc971fa817763ae);
          }

          if(var_fc75a01b3953dd4a && function_75d58fc6275b7ee9(var_9fc971fa817763ae)) {
            if(var_2ce2f5b464056fe8) {
              function_681e089555a938d2(1);
              self.var_df13f8eb676bae22 = gettime();
              self.var_e463e01d922ca747 = 0;
              function_80a25f5c975e2dd0(var_9fc971fa817763ae);
              thread function_bbc373b97c7dee44();
            }

            return true;
          }

          if(var_2ce2f5b464056fe8) {
            function_681e089555a938d2(var_fc75a01b3953dd4a);
            function_cc887d13811b9d6f("target", var_9fc971fa817763ae, var_fc75a01b3953dd4a, 0);
            thread function_bbc373b97c7dee44();
          }

          return true;
        }
      }
    }
  }

  return false;
}

function private function_265f522fdbaf8c10() {
  var_a587e09287e29f13 = 2 - self.var_a51c77ac6a55f857;

  if(var_a587e09287e29f13 <= 0) {
    return 2;
  }

  return var_a587e09287e29f13;
}

function private function_a99cfab6565f7a32(direction, var_d721e18aba4cb066) {
  right_dir = anglestoright(self.angles);
  var_bc5b2f70ad12260 = getdvarfloat(@ "hash_839b1333a27c128d", self.var_b6ff6012a9076027);

  if(var_d721e18aba4cb066) {
    var_bc5b2f70ad12260 = getdvarfloat(@ "hash_4cadfed15b80c92f", self.var_6c3fdc08552c87c9);
  }

  switch (direction) {
    case #"hash_c9b3133a17a3b2d0":
      var_bd75475a757d43a9 = ((var_d721e18aba4cb066 ? self.origin + right_dir * var_bc5b2f70ad12260 * -1 : self.var_3b89efd305efc98d) ?? self.origin) + right_dir * var_bc5b2f70ad12260 * -1 * 0.5;
      var_ad800807d268034a = right_dir * -1;
      break;
    case #"hash_96815ce4f2a3dbc5":
      var_bd75475a757d43a9 = ((var_d721e18aba4cb066 ? self.origin + right_dir * var_bc5b2f70ad12260 : self.var_3b89efd305efc98d) ?? self.origin) + right_dir * var_bc5b2f70ad12260 * 0.5;
      var_ad800807d268034a = right_dir;
      break;
    default:
      return false;
  }

  var_56ef6b553eeebefd = navtrace(var_bd75475a757d43a9, var_bd75475a757d43a9 + var_ad800807d268034a * 250, self, 1);
  return var_56ef6b553eeebefd["fraction"] < 1;
}

function private function_283d7d8a52cbd5f4() {
  return getdvarfloat(@ "hash_fe76add00fc1181a", self.var_9e1d198f65ea9898 ?? 120);
}

function private function_e4670c4b0acd6059(var_a0d3f1c68d25c770, var_a587e09287e29f13, var_bc5b2f70ad12260, var_ce56fe807b3e078b) {
  var_8b05503d14f73363 = var_ce56fe807b3e078b - 15;

  if(var_8b05503d14f73363 <= 0) {
    return;
  }

  if(var_a0d3f1c68d25c770 > var_a587e09287e29f13 * var_bc5b2f70ad12260 + var_8b05503d14f73363) {
    return;
  }

  for(var_3a26faf1f83525ba = 1; var_3a26faf1f83525ba <= var_a587e09287e29f13; var_3a26faf1f83525ba++) {
    if(var_a0d3f1c68d25c770 <= var_3a26faf1f83525ba * var_bc5b2f70ad12260 + var_8b05503d14f73363) {
      return var_3a26faf1f83525ba;
    }
  }
}

function private function_681e089555a938d2(var_a655865d6d4946c3) {
  if(var_a655865d6d4946c3) {
    self.var_a51c77ac6a55f857 = 1;
  }

  self.var_a51c77ac6a55f857++;

  if(self.var_a51c77ac6a55f857 >= 2) {
    self.var_a51c77ac6a55f857 = 0;
    self.var_e463e01d922ca747 = 1;
  }
}

function private function_47cb184ab93cdde7(target) {
  if(!isalive(target)) {
    return false;
  }

  target_pos = function_9b85bf0ef3b9d7bf(target);
  var_ee6433c31961982d = vectorNormalize(target_pos - self.origin);
  var_dc807007f62302a6 = angleclamp180(vectortoyaw(var_ee6433c31961982d) - self.angles[1]);
  return abs(var_dc807007f62302a6) >= 90;
}

function private function_65eff24097f8f057(target) {
  if(!isalive(target)) {
    return false;
  }

  return distance(self.origin, function_9b85bf0ef3b9d7bf(target)) <= function_283d7d8a52cbd5f4() - 15;
}

function private function_b0ae41361a82bc4d() {
  return getdvarfloat(@ "hash_a90e14a647440c38", self.var_750fa061a984e09e);
}

function private function_9b85bf0ef3b9d7bf(target) {
  var_df9adb69b75ff5f3 = target getvelocity();
  return target.origin + var_df9adb69b75ff5f3 * function_b0ae41361a82bc4d();
}

function private function_20b2ec3875996357() {
  return getdvarfloat(@ "hash_1d666ab2b9f6caf8", 315);
}

function private function_75d58fc6275b7ee9(target) {
  if(!isalive(target)) {
    return true;
  }

  var_1b5855c7c67ef34 = function_20b2ec3875996357();
  return max(distance(self.origin, function_9b85bf0ef3b9d7bf(target)) - var_1b5855c7c67ef34, 0) < var_1b5855c7c67ef34;
}

function private function_80a25f5c975e2dd0(target) {
  self.var_59a67f4a2bd3b5f7 = 0;
  self.var_5854d52bc771060 = undefined;
  self.var_149c7ca28b59287b = 0;
  self.var_9c344f8b4d3d4884 = 0;
  self.var_50781d61dc86a4bf = 1;

  if(zombie_stun::is_stunned()) {
    self.var_7cbde7b93399a096 = 0;
    return;
  }

  if(isalive(target)) {
    thread function_1e8e0ba18ad67b4a();
    namespace_e0806d607cc39181::function_6546aa1a41debe5d(target);
    return;
  }

  self.var_7cbde7b93399a096 = 0;
}

function private function_1e8e0ba18ad67b4a() {
  self endon(#"death");
  self endon(#"dash_cancelled");
  utility::waittill_notify_or_timeout("weyward_stinger_swipe_start", 1);

  while(namespace_cf4ab51195a21b92::function_9dddd89ce61e2f9e()) {
    waitframe();
  }

  self.var_7cbde7b93399a096 = 0;
}

function private function_221381bb3b0dff26(target) {
  self.var_59a67f4a2bd3b5f7 = 0;
  self.var_5854d52bc771060 = undefined;
  self.var_149c7ca28b59287b = 0;
  self.var_9c344f8b4d3d4884 = 1;
  self._blackboard.meleerequestedtarget = target;
  function_681e089555a938d2(1);
}

function private function_7e5f2c4e0e3c9b5b() {
  self endon(#"death");
  self endon(#"hash_e09ad0d77ab9f60e");
  self endon(#"dash_cancelled");
  target = self.var_5854d52bc771060;

  if(!isalive(target) || function_65eff24097f8f057(target) || !function_47cb184ab93cdde7(target)) {
    function_80a25f5c975e2dd0(target);
    return;
  }

  wait 0;

  if(function_65eff24097f8f057(target) || !function_47cb184ab93cdde7(target)) {
    function_80a25f5c975e2dd0(target);
    return;
  }

  self.var_149c7ca28b59287b--;
  var_fc75a01b3953dd4a = self.var_149c7ca28b59287b <= 0;
  self.var_50781d61dc86a4bf = 0.65;
  self.var_9c344f8b4d3d4884 = var_fc75a01b3953dd4a;
  self._blackboard.meleerequestedtarget = target;

  if(var_fc75a01b3953dd4a && function_75d58fc6275b7ee9(target)) {
    function_80a25f5c975e2dd0(target);
    return;
  }

  function_681e089555a938d2(var_fc75a01b3953dd4a);
  function_cc887d13811b9d6f("target", target, var_fc75a01b3953dd4a, 0);
}

function private function_c12459e7a96618f2(var_bc5b2f70ad12260) {
  players = self function_f017e352a29a57a1(self.origin, var_bc5b2f70ad12260, 1);
  var_9b3afd51b9a750b8 = undefined;
  best_dist = undefined;
  best_target = undefined;

  foreach(player in players) {
    if(!isPlayer(player) || !isalive(player)) {
      continue;
    }

    var_40a0ba237fc871cf = function_9b85bf0ef3b9d7bf(player);
    var_c51215b779b5fe59 = vectorNormalize(var_40a0ba237fc871cf - self.origin);
    var_222a95ba3da9faa5 = vectortoyaw(var_c51215b779b5fe59);
    var_dc807007f62302a6 = angleclamp180(var_222a95ba3da9faa5 - self.angles[1]);

    if(abs(var_dc807007f62302a6) < 90) {
      continue;
    }

    var_56ef6b553eeebefd = navtrace(self.origin, var_40a0ba237fc871cf, self, 1);

    if(var_56ef6b553eeebefd["fraction"] < 0.9) {
      continue;
    }

    player_dist = distance(self.origin, var_40a0ba237fc871cf);

    if(!isDefined(best_dist) || player_dist < best_dist) {
      var_9b3afd51b9a750b8 = var_dc807007f62302a6;
      best_dist = player_dist;
      best_target = player;
    }
  }

  if(!isDefined(var_9b3afd51b9a750b8)) {
    return;
  }

  return [var_9b3afd51b9a750b8, best_target, best_dist];
}

function private function_381ad2ba9c355c0f() {
  self endon(#"death");
  var_17f11989c9dc7d25 = cos(getdvarfloat(@ "hash_a9eabb2a3ed96e40", self.var_5ffa91983de9a78a));

  while(true) {
    var_41af3a2a701f6137 = 0;
    players = self function_f017e352a29a57a1(self.origin, self.var_a50620578c87cd34 ?? 1000, 1);

    foreach(player in players) {
      if(!isPlayer(player) || !isalive(player)) {
        continue;
      }

      if(!utility::within_fov(player getEye(), player getplayerangles(), self.origin, var_17f11989c9dc7d25)) {
        continue;
      }

      if(!sighttracepassed(player getEye(), self getcentroid(), 0, player, self)) {
        continue;
      }

      self.var_76197e1f6e9de341 += level.framedurationseconds;
      self.var_ccb28f4c49b9f2b6 = player;
      var_41af3a2a701f6137 = 1;

      if(function_325aaa5e2731d102()) {
        line(player getEye(), self getcentroid(), (1, 1, 0));
        print3d(self.origin + (0, 0, 100), "<dev string:x24>" + self.var_76197e1f6e9de341, (1, 1, 0));
        print3d(self.origin + (0, 0, 80), "<dev string:x2c>" + self.var_66e9628acb91535d, (0, 1, 1));
      }

      break;
    }

    if(!var_41af3a2a701f6137) {
      self.var_76197e1f6e9de341 = 0;
      self.var_ccb28f4c49b9f2b6 = undefined;
    }

    waitframe();
  }
}

function private function_5df580fadaba6f9f() {
  self endon(#"death");

  while(true) {
    if(isalive(self.enemy)) {
      if(self.var_d4984593f407a505 != self.enemy) {
        self.var_66e9628acb91535d = 0;
        self.var_d4984593f407a505 = self.enemy;
        self.var_a754b82be6b582a3 = undefined;
        self.var_6eb184994f060f2c = undefined;
      }

      var_9906adf81f7a22d9 = distancesquared(self.origin, self.enemy.origin);

      if(!isDefined(self.var_a754b82be6b582a3)) {
        self.var_a754b82be6b582a3 = var_9906adf81f7a22d9;
        self.var_6eb184994f060f2c = self.origin;
      } else {
        var_4b2ce735265d99f8 = vectorNormalize(self.enemy.origin - self.origin);
        var_e85bfc629c1f366a = vectordot(anglesToForward(self.angles), var_4b2ce735265d99f8) >= 0.1;
        var_cb974e35da72ac3e = distancesquared(self.origin, self.var_6eb184994f060f2c) > 0 && var_9906adf81f7a22d9 < self.var_a754b82be6b582a3;
        self.var_a754b82be6b582a3 = var_9906adf81f7a22d9;
        self.var_6eb184994f060f2c = self.origin;

        if(var_e85bfc629c1f366a && var_cb974e35da72ac3e) {
          self.var_66e9628acb91535d += level.framedurationseconds;
        } else {
          self.var_66e9628acb91535d = 0;
        }
      }

      function_61dbcd2a34518c52();
    } else {
      self.var_66e9628acb91535d = 0;
      self.var_d4984593f407a505 = undefined;
      self.var_a754b82be6b582a3 = undefined;
      self.var_6eb184994f060f2c = undefined;
      self.var_95b6de8f06af3afd = 0;
      self.var_90ed982408bb66a5 = undefined;
      self.var_1cf0ad3b437ffbc3 = undefined;
      self.var_669dfe06cc13b98c = undefined;
    }

    waitframe();
  }
}

function private function_61dbcd2a34518c52() {
  if(self.var_90ed982408bb66a5 != self.enemy) {
    self.var_95b6de8f06af3afd = 0;
    self.var_90ed982408bb66a5 = self.enemy;
    self.var_1cf0ad3b437ffbc3 = undefined;
    self.var_669dfe06cc13b98c = undefined;
  }

  var_1aaabb623f7163 = getdvarfloat(@ "hash_fba916eb59535882", self.var_61abea2ed9e609b8);
  var_9906adf81f7a22d9 = distancesquared(self.origin, self.enemy.origin);

  if(var_9906adf81f7a22d9 > squared(var_1aaabb623f7163)) {
    self.var_95b6de8f06af3afd = 0;
    self.var_1cf0ad3b437ffbc3 = undefined;
    self.var_669dfe06cc13b98c = undefined;
    return;
  }

  var_4b2ce735265d99f8 = vectorNormalize(self.enemy.origin - self.origin);
  var_e85bfc629c1f366a = vectordot(anglesToForward(self.angles), var_4b2ce735265d99f8) >= 0.1;

  if(!isDefined(self.var_1cf0ad3b437ffbc3)) {
    self.var_1cf0ad3b437ffbc3 = var_9906adf81f7a22d9;
    self.var_669dfe06cc13b98c = self.origin;
    return;
  }

  var_cb974e35da72ac3e = distancesquared(self.origin, self.var_669dfe06cc13b98c) > 0 && var_9906adf81f7a22d9 < self.var_1cf0ad3b437ffbc3;
  self.var_1cf0ad3b437ffbc3 = var_9906adf81f7a22d9;
  self.var_669dfe06cc13b98c = self.origin;

  if(var_e85bfc629c1f366a && var_cb974e35da72ac3e) {
    self.var_95b6de8f06af3afd += level.framedurationseconds;
    return;
  }

  self.var_95b6de8f06af3afd = 0;
}

function private function_1de098af38a28c57(var_6283cea4b0ccfb5b) {
  var_f5d1876c3c52e96d = getdvarfloat(@ "hash_b25fb2ff794e1e96", self.var_3b0e94cacb0567c0);

  if(!function_7bd1eaf46ce5d740(var_6283cea4b0ccfb5b)) {
    return var_f5d1876c3c52e96d;
  }

  return getdvarfloat(@ "hash_c97a7922b518073e", self.var_9cfec2901f9e9ad4);
}

function private function_7bd1eaf46ce5d740(var_6283cea4b0ccfb5b) {
  if(!isalive(var_6283cea4b0ccfb5b) || !isPlayer(var_6283cea4b0ccfb5b) || self.enemy != var_6283cea4b0ccfb5b) {
    return 0;
  }

  if(self.var_95b6de8f06af3afd < getdvarfloat(@ "hash_b3a9b422609de048", self.var_c2d80a92e9dabd4e)) {
    return 0;
  }

  var_a0d3f1c68d25c770 = distancesquared(self.origin, var_6283cea4b0ccfb5b.origin);

  if(var_a0d3f1c68d25c770 > squared(getdvarfloat(@ "hash_fba916eb59535882", self.var_61abea2ed9e609b8))) {
    return 0;
  }

  if(var_a0d3f1c68d25c770 <= squared(namespace_e0806d607cc39181::function_649a2398227bfc1(var_6283cea4b0ccfb5b))) {
    return 0;
  }

  charge_min_dist = getdvarfloat(@ "hash_6280da3fb8330730", self.charge_min_dist);
  var_5711feb83172d4fe = namespace_562d300cd25d95cf::function_b7fcbf9c3db4f16f();
  var_da994ceb6f0cf37e = getdvarfloat(@ "hash_dbbdd5b141ac7ff2", self.var_bf19d4231dfe122c) * 1000;

  if(var_5711feb83172d4fe <= var_da994ceb6f0cf37e && var_a0d3f1c68d25c770 < squared(charge_min_dist)) {
    return 0;
  }

  var_a1cb6da989dfbb55 = getdvarfloat(@ "hash_8bc16b07b441f31a", self.var_c0c4796bce072f68);
  return utility::time_has_passed(self.var_a4028c005af94a05, var_a1cb6da989dfbb55);
}

function private function_f6dff83f1a9ba519(target) {
  if(!isDefined(target)) {
    self.var_3b89efd305efc98d = undefined;
    return;
  }

  trace_dist = getdvarfloat(@ "hash_a9bca4224e440bb0", self.var_88fc4b511eacdfe2);
  right_dir = anglestoright(self.angles);
  var_5aec12f712f4a48c = [];
  var_5aec12f712f4a48c["right"] = right_dir;
  var_5aec12f712f4a48c["left"] = right_dir * -1;
  var_7fcba210957bb6ba = undefined;
  best_dist = undefined;
  var_35b2671730e50b1f = undefined;

  foreach(var_f82dd6df6cae32d, var_9ed8b69adfd3551c in var_5aec12f712f4a48c) {
    trace_end = self.origin + var_9ed8b69adfd3551c * trace_dist;
    var_56ef6b553eeebefd = navtrace(self.origin, trace_end, self, 1);

    if(var_56ef6b553eeebefd["fraction"] < 0.5) {
      if(function_325aaa5e2731d102()) {
        line(self.origin, var_56ef6b553eeebefd["<dev string:x37>"], (1, 0, 0), 1, 1);
        print3d(var_56ef6b553eeebefd["<dev string:x37>"] + (0, 0, 20), var_f82dd6df6cae32d + "<dev string:x40>", (1, 0, 0));
      }

      continue;
    }

    end_pos = var_56ef6b553eeebefd["position"];
    dist_to_target = distance(end_pos, target.origin);

    if(function_325aaa5e2731d102()) {
      line(self.origin, end_pos, (0, 1, 0), 1, 1);
      print3d(end_pos + (0, 0, 20), var_f82dd6df6cae32d + "<dev string:x4a>" + dist_to_target, (0, 1, 0));
    }

    if(!isDefined(best_dist) || dist_to_target < best_dist) {
      best_dist = dist_to_target;
      var_7fcba210957bb6ba = var_f82dd6df6cae32d;
      var_35b2671730e50b1f = end_pos;
    }
  }

  self.var_3b89efd305efc98d = var_35b2671730e50b1f;
  return var_7fcba210957bb6ba;
}

function private function_8da402cfd7448294(start_pos, end_pos) {
  var_56ef6b553eeebefd = navtrace(start_pos, end_pos, self, 1);

  if(function_5326e4ebce049f0a(var_56ef6b553eeebefd)) {
    return;
  }

  return var_56ef6b553eeebefd["position"];
}

function private function_5326e4ebce049f0a(var_56ef6b553eeebefd) {
  var_104801158b0ca3b8 = 200;

  if(!var_56ef6b553eeebefd["position"]) {
    return false;
  }

  foreach(player in level.players) {
    if(!player.placedsentries || !player.placedsentries["remote_turret"]) {
      continue;
    }

    foreach(turret in player.placedsentries["remote_turret"]) {
      if(!turret || !turret utility::ent_flag("remote_sentry_deployed") || !turret.var_d4395803edd6f6c6) {
        continue;
      }

      if(turret.navbounds && distance2dsquared(var_56ef6b553eeebefd["position"], turret.origin) <= squared(var_104801158b0ca3b8)) {
        destroynavobstacle(turret.navbounds);
        turret.navbounds = undefined;
        self.var_b8c405f32b753f09 = turret;
        return true;
      }
    }
  }

  return false;
}

function private function_e5430a898de8b5b9(turret, direction, target, var_183f7e6fd734b64b, var_d721e18aba4cb066) {
  waitframe();

  if(self.var_b8c405f32b753f09 != turret) {
    return;
  }

  self.var_b8c405f32b753f09 = undefined;

  if(!isalive(self) || zombie_stun::is_stunned()) {
    function_eb5a6269cae85c7f(turret);
    return;
  }

  function_cc887d13811b9d6f(direction, target, var_183f7e6fd734b64b, var_d721e18aba4cb066);
  thread function_21a9c82b7f2f6038(turret);
}

function private function_21a9c82b7f2f6038(turret) {
  level endon(#"game_ended");
  level utility::waittill_any_ents_return(self, "death", self, "bdashended", self, "dash_cancelled");
  function_eb5a6269cae85c7f(turret);
}

function private function_4300b63d28ccdcec() {
  turret = self.var_b8c405f32b753f09;
  self.var_b8c405f32b753f09 = undefined;
  function_eb5a6269cae85c7f(turret);
}

function private function_eb5a6269cae85c7f(turret) {
  if(!turret || !turret utility::ent_flag("remote_sentry_deployed") || !turret.var_d4395803edd6f6c6 || turret.navbounds) {
    return;
  }

  turret.navbounds = createnavbadplacebyshape(turret.origin, turret.angles, 8, turret.var_d4395803edd6f6c6, turret.var_d4395803edd6f6c6);
}

function private function_cc887d13811b9d6f(direction, target, var_183f7e6fd734b64b, var_d721e18aba4cb066) {
  if(zombie_stun::is_stunned()) {
    return;
  }

  direction = function_ce771dc899720bae(direction, target, var_183f7e6fd734b64b, var_d721e18aba4cb066);

  if(self.var_b8c405f32b753f09) {
    thread function_e5430a898de8b5b9(self.var_b8c405f32b753f09, direction, target, var_183f7e6fd734b64b, var_d721e18aba4cb066);
    return;
  }

  self function_695b8e1b655c2796("dash", direction);
  thread function_61fd0432865c4f85();

  if(var_183f7e6fd734b64b) {
    thread function_a3a7a39acf82534e();
  } else if(self.var_59a67f4a2bd3b5f7) {
    thread function_2bff501f6c884c2d();
  }

  if(getdvarint(@ "hash_98f8e4d931159c0f", 0)) {
    namespace_fc8170c245b5da82::function_f8aee546f5ed4cfb("<dev string:x4d>", "<dev string:x6d>");
  }

  asm::function_7256f5ba459c840b("dash");
}

function private function_2bff501f6c884c2d() {
  self endon(#"death");
  self endon(#"bdashended");
  self waittill(#"hash_8ba6f9810f098480");
  asm::asm_fireevent(self.asmname, "finish");
}

function private function_a3a7a39acf82534e() {
  self endon(#"death");
  self endon(#"bdashended");
  self waittill(#"hash_23df8a8f64e1dc03");
  asm::asm_fireevent(self.asmname, "finish");
}

function private function_ce771dc899720bae(direction, target, var_183f7e6fd734b64b, var_d721e18aba4cb066) {
  var_bc5b2f70ad12260 = getdvarfloat(@ "hash_839b1333a27c128d", self.var_b6ff6012a9076027);

  if(var_d721e18aba4cb066) {
    var_bc5b2f70ad12260 = getdvarfloat(@ "hash_4cadfed15b80c92f", self.var_6c3fdc08552c87c9);
  }

  start_pos = self.origin;
  end_pos = undefined;
  var_e8d2ed439740aebd = self.angles;
  var_83a1ffa426b58644 = direction;

  switch (direction) {
    case #"hash_c9b3133a17a3b2d0":
      end_pos = ((var_d721e18aba4cb066 ? start_pos + anglestoright(self.angles) * var_bc5b2f70ad12260 * -1 : self.var_3b89efd305efc98d) ?? start_pos) + anglestoright(self.angles) * var_bc5b2f70ad12260 * -1 * 0.5;
      break;
    case #"hash_96815ce4f2a3dbc5":
      end_pos = ((var_d721e18aba4cb066 ? start_pos + anglestoright(self.angles) * var_bc5b2f70ad12260 : self.var_3b89efd305efc98d) ?? start_pos) + anglestoright(self.angles) * var_bc5b2f70ad12260 * 0.5;
      break;
    case #"hash_5163a22eb8c03302":
      end_pos = start_pos + anglesToForward(self.angles) * var_bc5b2f70ad12260 * -1;
      break;
    case #"hash_343323f1597ffea8":
      if(isalive(target)) {
        target_pos = function_9b85bf0ef3b9d7bf(target);
        var_ee6433c31961982d = vectorNormalize(target_pos - start_pos);
        end_pos = target_pos;

        if(distancesquared(start_pos, end_pos) > squared(var_bc5b2f70ad12260)) {
          end_pos = start_pos + var_ee6433c31961982d * var_bc5b2f70ad12260;
        }

        if(var_183f7e6fd734b64b) {
          end_pos = target_pos - var_ee6433c31961982d * function_20b2ec3875996357();

          if(distancesquared(start_pos, end_pos) > squared(var_bc5b2f70ad12260)) {
            end_pos = start_pos + var_ee6433c31961982d * var_bc5b2f70ad12260;
          }
        }

        var_48bb9827d465abd6 = vectortoangles(var_ee6433c31961982d);
        var_7c3e88675060690d = angleclamp180(var_48bb9827d465abd6[1] + 180);
        var_e8d2ed439740aebd = (var_48bb9827d465abd6[0], var_7c3e88675060690d, var_48bb9827d465abd6[2]);
        self.var_40343aab3a3be65e = var_7c3e88675060690d;
        yaw_diff = angleclamp180(vectortoyaw(var_ee6433c31961982d) - self.angles[1]);

        if(yaw_diff >= 90 && yaw_diff < 112.5) {
          var_83a1ffa426b58644 = 4;
        } else if(yaw_diff >= 112.5 && yaw_diff < 170) {
          var_83a1ffa426b58644 = 1;
        } else if(yaw_diff >= 170 && yaw_diff <= 180) {
          var_83a1ffa426b58644 = 2;
        } else if(yaw_diff > -112.5 && yaw_diff <= -90) {
          var_83a1ffa426b58644 = 6;
        } else if(yaw_diff > -170 && yaw_diff <= -112.5) {
          var_83a1ffa426b58644 = 3;
        } else if(yaw_diff >= -180 && yaw_diff <= -170) {
          var_83a1ffa426b58644 = 2;
        }
      }

      break;
  }

  if(start_pos && end_pos && var_e8d2ed439740aebd) {
    end_pos = function_8da402cfd7448294(start_pos, end_pos);

    if(!end_pos) {
      return var_83a1ffa426b58644;
    }

    end_pos = utility::drop_to_ground(end_pos, 350);

    if(function_325aaa5e2731d102()) {
      sphere(end_pos, 24, (0, 1, 1), 0, 30);
    }

    self.var_d7a2e688fbb687e5 = start_pos;
    self.var_906a17f3e231e7fc = end_pos;
    self settraversalattributes(start_pos, end_pos, var_e8d2ed439740aebd, end_pos);
  }

  self.var_3b89efd305efc98d = undefined;
  return var_83a1ffa426b58644;
}

function private function_25b900c4acdadc09(var_91fb80672a95f52e, target) {
  foreach(var_1c23c3b4b3af5469 in var_91fb80672a95f52e) {
    if(var_1c23c3b4b3af5469 == target) {
      return true;
    }
  }

  return false;
}

function private function_61fd0432865c4f85() {
  self endon(#"death");
  self endon(#"bdashended");
  impact_radius = getdvarfloat(@ "hash_bc602a6662f947e", self.var_45cd0e8da08930d8);
  var_90cbf53c8aadc70a = getdvarfloat(@ "hash_6f5086f914935fb0", self.var_90cbf53c8aadc70a);
  var_91fb80672a95f52e = [];

  while(true) {
    namespace_e0806d607cc39181::function_6510106c4d7b2934(self.origin, impact_radius);
    potential_targets = getplayersandaiarrayinradius(self.origin, impact_radius);

    foreach(target in potential_targets) {
      if(target == self) {
        continue;
      }

      if(function_25b900c4acdadc09(var_91fb80672a95f52e, target)) {
        continue;
      }

      var_91fb80672a95f52e[var_91fb80672a95f52e.size] = target;

      if(isPlayer(target)) {
        if(target.team == self.team) {
          continue;
        }

        target dodamage(var_90cbf53c8aadc70a, self.origin, self, self, "MOD_MELEE");
        var_62759a566df431e1 = function_aff9e3318887c1fb(self, target, self.var_50781d61dc86a4bf);

        if(var_62759a566df431e1 && self.var_59a67f4a2bd3b5f7 && target == self.var_5854d52bc771060) {
          function_221381bb3b0dff26(target);
        }

        utility::function_7c10ea82c1e305b8("dash_impact", "on");
        continue;
      }

      if(isai(target)) {
        if(target.team === self.team && target.aicategory === "normal") {
          target zombie_knockdown::function_6fc167d4a3590991(self.origin);
        }
      }
    }

    if(function_325aaa5e2731d102()) {
      sphere(self.origin, 18, (1, 0, 1));
      sphere(self.origin, impact_radius, (0, 1, 0));
    }

    waitframe();
  }
}

function private function_aff9e3318887c1fb(var_e6691189e2b9db57, player, var_3d29e7a8e02eca98) {
  if(player.inlaststand) {
    return false;
  }

  var_c51215b779b5fe59 = vectornormalize2(player.origin - var_e6691189e2b9db57.origin);
  var_5353cc84fc825d3 = anglestoright(vectortoangles(var_c51215b779b5fe59));
  var_f33f8b9259fbb7e9 = rotatepointaroundvector(var_5353cc84fc825d3, var_c51215b779b5fe59, getdvarfloat(@ "hash_1d6d566d0c1fcf61", var_e6691189e2b9db57.var_4426c19e05baff2b));
  player knockback(var_f33f8b9259fbb7e9, getdvarfloat(@ "hash_285b25197c92e0a8", var_e6691189e2b9db57.var_95725ddb8cd0791a) * var_3d29e7a8e02eca98, 1);
  return true;
}

function private function_b73ec8535c2a6e40() {
  if(!self.var_d7a2e688fbb687e5 || !self.var_906a17f3e231e7fc) {
    return;
  }

  dir = vectornormalize2(self.var_906a17f3e231e7fc - self.var_d7a2e688fbb687e5);
  end = self.origin + dir * getdvarfloat(@ "hash_839b1333a27c128d", self.var_b6ff6012a9076027);
  var_7f34180df115288 = length(self getboundshalfsize()) * 3;
  namespace_e5dbf62e6847e701::function_7522313fe70458eb(self.origin, end, var_7f34180df115288);
}

function private function_b200ac05a14a92b8() {
  self endon(#"death");
  self endon(#"bdashended");
  self waittill(#"hash_ba373f107434ede");

  while(true) {
    if(self.var_906a17f3e231e7fc) {
      self forceteleport(self.var_906a17f3e231e7fc, self.angles, 3000);
    }

    waitframe();
  }
}

function private function_106801f66cbd7c6a() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_e09ad0d77ab9f60e");
    utility::ent_flag_set("in_dash");
    utility::function_7c10ea82c1e305b8("dash", "loop");
    thread function_b200ac05a14a92b8();
    function_b73ec8535c2a6e40();

    if(self.var_40343aab3a3be65e) {
      self.turnrate = getdvarfloat(@ "hash_4d11203e10526f35", 0.8);
      self orientmode("face angle", self.var_40343aab3a3be65e);
      self.var_40343aab3a3be65e = undefined;
    }

    self waittill(#"bdashended");
    utility::ent_flag_clear("in_dash");
    utility::function_7c10ea82c1e305b8("dash", "off");
    utility::function_7c10ea82c1e305b8("dash_impact", "off");
    self.var_c221c2a6812747cd = gettime();

    if(self.var_f122084c179b6412) {
      self.var_a4028c005af94a05 = self.var_c221c2a6812747cd;
      self.var_f122084c179b6412 = 0;
    }

    if(self.var_e463e01d922ca747) {
      self.var_df13f8eb676bae22 = self.var_c221c2a6812747cd;
      self.var_e463e01d922ca747 = 0;
    }

    self.var_40343aab3a3be65e = undefined;
    self.turnrate = getdvarfloat(@ "hash_9eb91e5809ae424e", 0.1);

    if(self.var_9c344f8b4d3d4884) {
      function_80a25f5c975e2dd0(self._blackboard.meleerequestedtarget);
      continue;
    }

    if(self.var_59a67f4a2bd3b5f7) {
      thread function_7e5f2c4e0e3c9b5b();
      continue;
    }

    self.var_50781d61dc86a4bf = 1;
  }
}

function private function_b458a037df882ec9() {
  devgui::function_9082edeb5db93280("<dev string:x72>");
  devgui::function_cd4e263c1f3018ae("<dev string:x90>", "<dev string:xa1>", &function_c2c2daea5ada8152);
  devgui::function_cd4e263c1f3018ae("<dev string:xba>", "<dev string:xca>", &function_c2c2daea5ada8152);
  devgui::function_cd4e263c1f3018ae("<dev string:xe2>", "<dev string:xf2>", &function_c2c2daea5ada8152);
  devgui::function_cd4e263c1f3018ae("<dev string:x10a>", "<dev string:x11c>", &function_c2c2daea5ada8152);
  devgui::function_cd4e263c1f3018ae("<dev string:x136>", "<dev string:x14f>", &function_c2c2daea5ada8152);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x171>", "<dev string:x17c>", &function_62cc98b7a882fcef);
  devgui::function_77df7fe7dd273e10();
}

function private function_c2c2daea5ada8152(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x196>");

  if(!isDefined(var_e6691189e2b9db57) || !isDefined(params[0])) {
    return;
  }

  if(params[0] == "<dev string:x1a5>" || params[0] == "<dev string:x1ac>") {
    var_4b2ce735265d99f8 = vectorNormalize(level.players[0].origin - var_e6691189e2b9db57.origin);
    var_a5859bf5302f4908 = vectortoyaw(var_4b2ce735265d99f8);
    yaw_diff = angleclamp180(var_a5859bf5302f4908 - var_e6691189e2b9db57.angles[1]);
    var_e6691189e2b9db57 setaimangles((0, yaw_diff, 0));
  }

  target = undefined;
  var_183f7e6fd734b64b = 0;
  direction = params[0];

  if(params[0] == "<dev string:x1a5>" || params[0] == "<dev string:x1ac>") {
    target = level.players[0];
  }

  if(params[0] == "<dev string:x1ac>") {
    direction = "<dev string:x1a5>";
    var_183f7e6fd734b64b = 0;
    var_e6691189e2b9db57.var_50781d61dc86a4bf = 0.65;
    var_e6691189e2b9db57.var_9c344f8b4d3d4884 = 0;
    var_e6691189e2b9db57.var_7cbde7b93399a096 = 1;
    var_e6691189e2b9db57.var_59a67f4a2bd3b5f7 = 1;
    var_e6691189e2b9db57.var_5854d52bc771060 = target;
    var_e6691189e2b9db57.var_149c7ca28b59287b = 1;
    var_e6691189e2b9db57._blackboard.meleerequestedtarget = target;
  }

  var_e6691189e2b9db57 function_cc887d13811b9d6f(direction, target, var_183f7e6fd734b64b, 0);

  if(params[0] == "<dev string:x1ac>") {
    var_e6691189e2b9db57 thread function_bbc373b97c7dee44();
  }
}

function private function_62cc98b7a882fcef(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x1bb>", @ "hash_fb555ae012d03ba8");
}

function private function_325aaa5e2731d102() {
  return getdvarint(@ "hash_fb555ae012d03ba8", 0) > 0;
}

# /