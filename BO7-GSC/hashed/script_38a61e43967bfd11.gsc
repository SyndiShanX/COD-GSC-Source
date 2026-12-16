/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_38a61e43967bfd11.gsc
**********************************************/

#using script_14f857806c1ea0cc;
#using script_16ea1b94f0f381b3;
#using script_190e128009243fcb;
#using script_1fc20b38e0fc8291;
#using script_46e6a605b00ce67c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_cannonball.gsc;
#using script_647f89a5ad29de54;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\asm\asm;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\playerhealth;

#namespace namespace_562d300cd25d95cf;

function function_721331952e522204() {
  function_bcf51ac97a871369();
}

function function_cdcfdfc73ca5701d(var_778c069be92e1e4f) {
  self.var_c2656b40a74679a9 = var_778c069be92e1e4f;
}

function function_117fc9696de5b755(cooldown_s) {
  self.var_d5d2a9f12ebfa608 = cooldown_s;
}

function function_b315953887314114(center, var_e44843b6c6a832a5) {
  self.var_c7a3c3c3948d55f9 = center;
  self.var_62aa1e12007f1437 = var_e44843b6c6a832a5;
}

function function_352aeaca3b19325a() {
  var_77882d7b603bb1ba = 4;
  var_fe2cdd14e156b484 = getdvarint(@ "hash_5c4dabbd1ba0bc73", self.var_c2656b40a74679a9);

  if(self.var_a2638d3c0a211262) {
    var_fe2cdd14e156b484 = max(var_fe2cdd14e156b484, var_77882d7b603bb1ba);
  }

  self.var_1d1af87ed98220e5 = var_fe2cdd14e156b484 + 1;
}

function function_b11f6b6960961d2d() {
  if(!utility::ent_flag("in_charge")) {
    return;
  }

  function_352aeaca3b19325a();
  self notify(#"bchargeended");
}

function function_35c6e1facd2f793a() {
  self function_786bb6aa1b76c7ee("charge_into_dash_combo", 0);
  self.var_32fb5961d98edf81 = 0;
  self.var_3cb89955446d1ea4 = 0;
  self.var_dbf4529899f0bd1c = 0;
  self.var_55b233db3fad05f5 = undefined;
  self.var_d9fe9a0680f2a786 = undefined;
  self.var_c7a3c3c3948d55f9 = undefined;
  self.var_62aa1e12007f1437 = undefined;
  self.var_a2638d3c0a211262 = 0;
  self.var_ee97cb0dc3d17280 = undefined;
  self.var_fb16c56412d6a406 = 0;
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.charge_min_dist = settings.var_538970cf82f5952e ?? 400;
  self.var_49ca9b687266ef97 = settings.var_2786f67d2a824f6b ?? 45;
  self.var_d5d2a9f12ebfa608 = settings.chargecooldown ?? 8;
  self.var_901b019cb1313a3 = settings.var_4345cf1873906643 ?? 0.5;
  self.var_f6e713188e67d70a = settings.var_ede1ac67e6f94f33 ?? 5.5;
  self.var_ef56616b88dae3c0 = settings.var_b2f876a92723bcca ?? 200;
  self.var_93180d7ace3ddbe0 = settings.var_e916d382ecba7d2e;
  self.var_6f2559fd4e6dc2d2 = settings.var_bd95cbff470c069b ?? 140;
  self.var_5b1390e0caeb3df3 = settings.var_f8d5b983ac274da5 ?? 30;
  self.var_648b5b9c444e28d2 = settings.var_93206737f3e60579 ?? 600;
  self.var_bb4055daf354be69 = settings.var_84a1964b55298ab5 ?? 55;
  self.var_1dc7f879611fbd1 = settings.var_fdc086706c788b13 ?? 600;
  self.var_7e479b6fb7e6a718 = settings.var_fe8c269bf283f14b ?? 1;
  self.var_cbb999639e24fefa = settings.var_323b73d4dbb6112 ?? 200;
  self.var_c2656b40a74679a9 = settings.var_1abc9e021a4e87b2 ?? 2;
  self.var_1a040542fe3e0928 = settings.var_6444860588080a81 ?? 200;
  self.var_19f348f7ac0b1319 = settings.var_c7dc57e2d98d1fd6 ?? 0.2;
  self.var_b6bd8706405788af = settings.var_28e1b0d0a3a53ccf ?? 5;
  self.var_86b1728fe2c128e7 = settings.var_fb2cff2e5b4711c5 ?? 0.75;
  self.var_6c9f65132aac2523 = [1.1, settings.var_c6b97a99fb8a16bf ?? 1.11, settings.var_da7d3742a8a163de ?? 1.12, settings.var_94c2ce2945bb51d ?? 1.13];
  self.var_8c99b8d704afedc4 = settings.var_82a0364ba8769de2 ?? 0.15;
  thread function_a407b87e904f860a();
  thread function_f2a7226e20a92912();
  thread function_24c16f1151475460();

  thread function_1e32956e9bac8815();
}

function function_d54b76646dbf52d3(taskid, params) {
  assert(isalive(self) && isai(self));

  if(!isalive(self) || !isai(self)) {
    return anim.failure;
  }

  if(zombie_stun::is_stunned()) {
    return anim.failure;
  }

  if(utility::ent_flag("in_charge")) {
    return anim.running;
  }

  if(function_d0cc4eb0f2c40b91()) {
    return anim.failure;
  }

  if(!getdvarint(@ "hash_1c9f1c0b896fc076", self.var_7e479b6fb7e6a718)) {
    if(namespace_c57c4bda2cd4484a::function_4a278f68fa44b37("charge")) {
      namespace_c57c4bda2cd4484a::function_e150aff9299e8439();
    }

    return anim.failure;
  }

  if(namespace_c57c4bda2cd4484a::function_4a278f68fa44b37("charge")) {
    var_54536d6f9c8a4837 = namespace_c57c4bda2cd4484a::function_3ff492a8c06c648e();

    if(!namespace_c57c4bda2cd4484a::function_3719f5ec7b5bd679()) {
      namespace_c57c4bda2cd4484a::function_f24771760c767129();
      return anim.failure;
    }

    if(isPlayer(var_54536d6f9c8a4837) && var_54536d6f9c8a4837.inlaststand) {
      namespace_c57c4bda2cd4484a::function_f24771760c767129();
      return anim.failure;
    }

    if(!namespace_c57c4bda2cd4484a::function_b997dd252e9900bd()) {
      return anim.failure;
    }

    var_56ef6b553eeebefd = navtrace(self.origin, var_54536d6f9c8a4837.origin, self, 1);

    if(var_56ef6b553eeebefd["fraction"] < 0.9) {
      turret = function_5326e4ebce049f0a(var_56ef6b553eeebefd, 1);

      if(turret) {
        return anim.failure;
      }

      if(var_56ef6b553eeebefd["fraction"] < 0.9) {
        function_eca781625d600c9b();
        namespace_c57c4bda2cd4484a::function_e150aff9299e8439();
        return anim.failure;
      }
    }

    forward_dir = anglesToForward((0, self.angles[1], 0));
    var_487dd6796c7dae4d = vectornormalize2(var_54536d6f9c8a4837.origin - self.origin);

    if(vectordot(forward_dir, var_487dd6796c7dae4d) <= 0.4) {
      function_eca781625d600c9b();
      namespace_c57c4bda2cd4484a::function_e70c18ec4d85221f();
      return anim.failure;
    }

    self.var_55b233db3fad05f5 = var_54536d6f9c8a4837;
    function_a5b7553299c99ae2();
    thread function_db560c0a0b5c1923();
    return anim.running;
  }

  if(!function_af087da6391a4616()) {
    return anim.failure;
  }

  if(!self.enemy || !isalive(self.enemy)) {
    return anim.failure;
  }

  if(isPlayer(self.enemy) && self.enemy.inlaststand) {
    return anim.failure;
  }

  var_47027981d4bf6bc2 = distancesquared(self.origin, self.enemy.origin);
  min_dist = getdvarfloat(@ "hash_6280da3fb8330730", self.charge_min_dist);

  if(var_47027981d4bf6bc2 < squared(min_dist) && !function_79ff89d81df056e()) {
    return anim.failure;
  }

  var_e3f120a17ad1ce1f = utility::getyawtospot(self.enemy.origin);
  max_yaw = getdvarfloat(@ "hash_a2b32a33776f5ebd", self.var_49ca9b687266ef97);

  if(abs(var_e3f120a17ad1ce1f) > max_yaw) {
    return anim.failure;
  }

  var_56ef6b553eeebefd = navtrace(self.origin, self.enemy.origin, self, 1);

  if(var_56ef6b553eeebefd["fraction"] < 0.9) {
    turret = function_5326e4ebce049f0a(var_56ef6b553eeebefd, 1);

    if(turret) {
      return anim.failure;
    }

    if(var_56ef6b553eeebefd["fraction"] < 0.9) {
      function_eca781625d600c9b();
      return anim.failure;
    }
  }

  function_a5b7553299c99ae2();
  thread function_db560c0a0b5c1923();
  return anim.running;
}

function private function_5326e4ebce049f0a(var_56ef6b553eeebefd, var_a69bb37fb7a81dcb = 0) {
  var_535b06baa867e27f = 200;

  if(!var_56ef6b553eeebefd["position"]) {
    return 0;
  }

  foreach(player in level.players) {
    if(!player.placedsentries || !player.placedsentries["remote_turret"]) {
      continue;
    }

    foreach(turret in player.placedsentries["remote_turret"]) {
      if(!turret || !turret utility::ent_flag("remote_sentry_deployed") || !turret.var_d4395803edd6f6c6) {
        continue;
      }

      if(turret.navbounds && distance2dsquared(var_56ef6b553eeebefd["position"], turret.origin) <= squared(var_535b06baa867e27f)) {
        destroynavobstacle(turret.navbounds);
        turret.navbounds = undefined;

        if(var_a69bb37fb7a81dcb) {
          self.var_48fb7de8013213fd = turret;
          thread function_a4fafa887b3057a4(turret);
        }

        return turret;
      }
    }
  }
}

function private function_a4fafa887b3057a4(turret) {
  waitframe();

  if(self.var_48fb7de8013213fd != turret) {
    return;
  }

  function_eca781625d600c9b();
}

function private function_a5b7553299c99ae2() {
  turret = self.var_48fb7de8013213fd;
  self.var_48fb7de8013213fd = undefined;

  if(turret) {
    thread function_a85c799bd443aa30(turret);
  }
}

function private function_eca781625d600c9b() {
  turret = self.var_48fb7de8013213fd;
  self.var_48fb7de8013213fd = undefined;

  if(turret) {
    function_eb5a6269cae85c7f(turret);
  }
}

function private function_a85c799bd443aa30(turret) {
  var_2230b48fa04dffcc = 120;
  var_535b06baa867e27f = 200;
  turret endon(#"kill_turret", #"death");
  level endon(#"game_ended");
  var_aaf38a1a816e2cac = 0;

  while(var_aaf38a1a816e2cac < var_2230b48fa04dffcc) {
    if(!isalive(self)) {
      level function_eb5a6269cae85c7f(turret);
      return;
    }

    if(utility::ent_flag("in_charge")) {
      break;
    }

    var_aaf38a1a816e2cac++;
    waitframe();
  }

  if(!isalive(self) || !utility::ent_flag("in_charge")) {
    level function_eb5a6269cae85c7f(turret);
    return;
  }

  while(true) {
    if(!isalive(self)) {
      level function_eb5a6269cae85c7f(turret);
      return;
    }

    if(distance2dsquared(self.origin, turret.origin) <= squared(var_535b06baa867e27f)) {
      turret notify(#"kill_turret", 1, 1, 0);
      return;
    }

    if(!utility::ent_flag("in_charge")) {
      level function_eb5a6269cae85c7f(turret);
      return;
    }

    waitframe();
  }
}

function private function_1465d33cb636e023(player) {
  self endon(#"death", #"bchargeended");
  var_4bfdece339de74d3 = 2;
  var_c1980663ecee5e57 = 280;

  if(!utility::ent_flag("in_charge")) {
    self waittill(#"hash_9e18389f00c01822");
  }

  utility::ent_flag_wait_or_timeout("in_charge", var_4bfdece339de74d3);

  if(!utility::ent_flag("in_charge")) {
    return;
  }

  while(true) {
    if(!isalive(player) || !isalive(player.var_82d6de6bb0b4a788)) {
      return;
    }

    if(distance2dsquared(self.origin, player.var_82d6de6bb0b4a788.origin) <= squared(var_c1980663ecee5e57)) {
      var_e97a4f4962bc3f25 = player bgb::function_ad853cdb036bfd57("helping_hound");

      if(var_e97a4f4962bc3f25) {
        player.var_82d6de6bb0b4a788 function_7f8988ce63c1623d(0);
        player bgb::take(var_e97a4f4962bc3f25);
      }

      return;
    }

    waitframe();
  }
}

function private function_eb5a6269cae85c7f(turret) {
  if(!turret || !turret utility::ent_flag("remote_sentry_deployed") || !turret.var_d4395803edd6f6c6 || turret.navbounds) {
    return;
  }

  turret.navbounds = createnavbadplacebyshape(turret.origin, turret.angles, 8, turret.var_d4395803edd6f6c6, turret.var_d4395803edd6f6c6);
}

function function_81a73ee60da05b9a(taskid, params) {
  assert(isalive(self) && isai(self));

  if(!isalive(self) || !isai(self)) {
    return anim.failure;
  }

  if(zombie_stun::is_stunned()) {
    return anim.failure;
  }

  if(utility::ent_flag("in_charge")) {
    return anim.running;
  }

  if(function_d0cc4eb0f2c40b91()) {
    return anim.failure;
  }

  if(!getdvarint(@ "hash_1c9f1c0b896fc076", self.var_7e479b6fb7e6a718)) {
    return anim.failure;
  }

  if(utility::flag("playing_game_over_scene")) {
    return anim.failure;
  }

  if(!self getaiblackboarddynamic("no_enemies_detected")) {
    return anim.failure;
  }

  if(self.var_caa78a711562a0f1) {
    return anim.failure;
  }

  var_901b019cb1313a3 = getdvarfloat(@ "hash_fa7d4bb4feb54a51", self.var_901b019cb1313a3);

  if(self.var_3cb89955446d1ea4 && !utility::time_has_passed(self.var_3cb89955446d1ea4, var_901b019cb1313a3)) {
    return anim.failure;
  }

  var_ee97cb0dc3d17280 = namespace_aa44c48b952946c7::function_9c857088d8d07e7c();

  if(!var_ee97cb0dc3d17280) {
    namespace_aa44c48b952946c7::function_2a312a3046b71fc2("<dev string:x24>");

    return anim.failure;
  }

  self.var_a2638d3c0a211262 = 1;
  self.var_ee97cb0dc3d17280 = var_ee97cb0dc3d17280;
  self.var_fb16c56412d6a406 = function_ebf68be6a1625b30(var_ee97cb0dc3d17280);
  self orientmode("face angle", angleclamp180(vectortoyaw(var_ee97cb0dc3d17280 - self.origin)));
  thread function_db560c0a0b5c1923();
  return anim.running;
}

function private function_ebf68be6a1625b30(target_pos) {
  var_e7c8b22bbe4730bf = -0.1;
  forward_dir = anglesToForward((0, self.angles[1], 0));
  var_487dd6796c7dae4d = vectornormalize2(target_pos - self.origin);
  return vectordot(forward_dir, var_487dd6796c7dae4d) <= var_e7c8b22bbe4730bf;
}

function private function_5cc81d72313a23cc() {
  return self.var_a2638d3c0a211262 && isDefined(self.var_ee97cb0dc3d17280) || isalive(self.var_d9fe9a0680f2a786) && (!isPlayer(self.var_d9fe9a0680f2a786) || !self.var_d9fe9a0680f2a786.inlaststand) && !utility::flag("playing_game_over_scene");
}

function private function_9899e1322e743908() {
  if(self.var_a2638d3c0a211262) {
    return self.var_ee97cb0dc3d17280;
  }

  return self.var_d9fe9a0680f2a786.origin;
}

function private function_d0cc4eb0f2c40b91() {
  if(!self.var_c7a3c3c3948d55f9) {
    return false;
  }

  if(!self.var_62aa1e12007f1437) {
    return false;
  }

  delta = self.origin - self.var_c7a3c3c3948d55f9;
  return abs(delta[0]) <= self.var_62aa1e12007f1437[0] && abs(delta[1]) <= self.var_62aa1e12007f1437[1] && abs(delta[2]) <= self.var_62aa1e12007f1437[2];
}

function function_f720008f12cb85d3() {
  self.var_dbf4529899f0bd1c = gettime();
}

function private function_79ff89d81df056e() {
  if(asm::asm_getcurrentstatename(self.asmname) != "move") {
    return 0;
  }

  delay_s = getdvarfloat(@ "hash_cb770409f15e7e14", self.var_f6e713188e67d70a);
  return utility::time_has_passed(self.var_dbf4529899f0bd1c, delay_s);
}

function private function_24c16f1151475460() {
  self endon(#"death");

  while(true) {
    self waittill(#"bmeleeended");
    function_f720008f12cb85d3();
  }
}

function private function_af087da6391a4616() {
  cooldown = function_5e9c30056ec151d2();
  current_time = gettime();

  if(self.var_32fb5961d98edf81 > 0) {
    var_cc8f8e7d2ce57f7 = current_time - self.var_32fb5961d98edf81;

    if(var_cc8f8e7d2ce57f7 < cooldown) {
      return false;
    }
  }

  return true;
}

function function_b7fcbf9c3db4f16f() {
  if(!self.var_32fb5961d98edf81) {
    return 0;
  }

  return max(0, function_5e9c30056ec151d2() - gettime() - self.var_32fb5961d98edf81);
}

function private function_5e9c30056ec151d2() {
  var_7c1015f93ef4e51a = getdvarfloat(@ "hash_c77b49e10195a61a", self.var_d5d2a9f12ebfa608) * 1000;
  var_1db1d12235dd0f9a = namespace_e5dbf62e6847e701::function_1e8ea900b7d3d48f();
  var_9067a20e10ab1bd5 = getdvarfloat(@ "hash_fad551f9103ddf75", self.var_86b1728fe2c128e7);
  return var_7c1015f93ef4e51a * (1 + var_1db1d12235dd0f9a * var_9067a20e10ab1bd5);
}

function private function_db560c0a0b5c1923() {
  if(zombie_stun::is_stunned()) {
    return;
  }

  if(function_d0cc4eb0f2c40b91()) {
    return;
  }

  namespace_aa44c48b952946c7::function_3e1fc22f8d6ba1e8();

  if(!function_5cc81d72313a23cc()) {
    return;
  }

  var_b0a4a37c654dae64 = self.turnrate;
  self.turnrate = getdvarfloat(@ "hash_98d4e8dc53c04a8", 1);
  thread function_5006db6e8111773();
  self waittill(#"hash_730c53e28810a592");
  self.turnrate = var_b0a4a37c654dae64;
}

function private function_5006db6e8111773() {
  self endon(#"death");
  self endon(#"hash_730c53e28810a592");

  while(true) {
    if(!function_5cc81d72313a23cc()) {
      return;
    }

    target_pos = function_9899e1322e743908();
    self orientmode("face angle", angleclamp180(vectortoyaw(target_pos - self.origin)));
    waitframe();
  }
}

function private function_1ebd29d94c08f17d() {
  self endon(#"hash_836efc1107f5d88c");
  function_6114db90686b0e13();
}

function private function_290f8fe5d9e23d6d() {
  self endon(#"death");
  self endon(#"bchargeended");
  self endon(#"hash_a91d2d69a2d9dd8d");

  if(zombie_stun::is_stunned()) {
    return;
  }

  function_6114db90686b0e13();
}

function private function_6114db90686b0e13() {
  impact_radius = getdvarfloat(@ "hash_e7225b45ca5b8a6", self.var_ef56616b88dae3c0);
  var_6f2559fd4e6dc2d2 = getdvarfloat(@ "hash_b1c8037076f1fc18", self.var_6f2559fd4e6dc2d2);
  var_2a74b6ca797cbcf = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_87c6765822cd6eeb;

  if(var_2a74b6ca797cbcf && level.players.size > 1) {
    var_6f2559fd4e6dc2d2 += var_6f2559fd4e6dc2d2 * (level.players.size - 1) * var_2a74b6ca797cbcf;
  }

  while(true) {
    potential_targets = getplayersandaiarrayinradius(self.origin, impact_radius);

    foreach(target in potential_targets) {
      if(target == self) {
        continue;
      }

      if(target utility::ent_flag("weyward_charged")) {
        continue;
      }

      if(isPlayer(target)) {
        if(target.team == self.team) {
          continue;
        }

        target dodamage(var_6f2559fd4e6dc2d2, self.origin, self, self, "MOD_MELEE");
        target namespace_9d8e359c3b1041e5::shellshocksharedfunc(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e916d382ecba7d2e, #"damage", 5);
        var_55b5eb386fd88dd6 = function_aff9e3318887c1fb(self, target);
        target utility::ent_flag_set("weyward_charged");

        if(var_55b5eb386fd88dd6) {
          target thread function_ce7b72da190a0e99();
        } else {
          target thread utility::ent_flag_clear_delayed("weyward_charged", 2);
        }

        continue;
      }

      if(isai(target)) {
        if(target.team === self.team && target.aicategory === "normal") {
          var_c3f3db8d4a01e8fe = vectornormalize2(target.origin - self.origin);
          var_42978c733d4394ab = vectorcross(var_c3f3db8d4a01e8fe, (0, 0, 1));

          if(lengthsquared(var_42978c733d4394ab) > 0.001) {
            var_c3f3db8d4a01e8fe = rotatepointaroundvector(var_42978c733d4394ab, var_c3f3db8d4a01e8fe, getdvarfloat(@ "hash_b7a4613422859e89", 45));
          }

          target namespace_5ab1d264026f6371::function_24f16fda82b04529(var_c3f3db8d4a01e8fe, getdvarfloat(@ "hash_ab9ca6c7abbe9bc3", 700), namespace_5ab1d264026f6371::function_7675d8c512712a21(1, getdvarfloat(@ "hash_a3c6788c8e8ffa84", 8), 0, getdvarfloat(@ "hash_52834e28e775c3a9", 900)), "roll_forward");
        }

        target utility::ent_flag_set("weyward_charged");
        target thread utility::ent_flag_clear_delayed("weyward_charged", 2);
      }
    }

    if(function_4df17ccd28b330a2()) {
      sphere(self.origin, impact_radius, (0.2, 0.8, 0.2));
    }

    waitframe();
  }
}

function private function_aff9e3318887c1fb(var_e6691189e2b9db57, player) {
  if(player.inlaststand) {
    return false;
  }

  var_c51215b779b5fe59 = vectornormalize2(player.origin - var_e6691189e2b9db57.origin);
  right = anglestoright(var_e6691189e2b9db57.angles);
  var_c91217182a65b906 = anglesToForward(var_e6691189e2b9db57.angles);
  yaw_angle = getdvarfloat(@ "hash_b6a806e4b4978d1f", self.var_bb4055daf354be69);
  var_e3bb8760231b58a0 = getdvarfloat(@ "hash_6183bb58e376c2a9", self.var_5b1390e0caeb3df3);
  var_c8cf90daee0f67a3 = getdvarfloat(@ "hash_3c3b3bea7ecd0a60", self.var_648b5b9c444e28d2);

  if(vectordot(right, var_c51215b779b5fe59) > 0) {
    yaw_angle *= -1;
  }

  var_c91217182a65b906 = rotatepointaroundvector((0, 0, 1), var_c91217182a65b906, yaw_angle);
  var_c91217182a65b906 = vectornormalize2(var_c91217182a65b906);
  var_c1599df9410e4282 = anglestoright(vectortoangles(var_c91217182a65b906));
  var_f33f8b9259fbb7e9 = rotatepointaroundvector(var_c1599df9410e4282, var_c91217182a65b906, var_e3bb8760231b58a0);
  player.var_940d7b16bf043325 = undefined;
  player.var_ef553da420376383 = undefined;

  if(var_e3bb8760231b58a0 > 0) {
    player.var_940d7b16bf043325 = 1;
    player.var_ef553da420376383 = namespace_aa44c48b952946c7::function_633564ba53089520(player, player.origin, var_f33f8b9259fbb7e9 * var_c8cf90daee0f67a3);
  }

  player knockback(var_f33f8b9259fbb7e9, var_c8cf90daee0f67a3, 1);
  player earthquakeforplayer(0.75, 0.75, var_e6691189e2b9db57.origin, self.var_ef56616b88dae3c0);
  player playRumbleOnEntity("heavy_1s");
  player playSound(#"hash_75baefd1c5df2e82");
  player notify(#"zombie_weyward_charge_knockback");
  player val::set("zombie_weyward_charge_knockback", "health_regen", 0);
  player utility::delaythreadendon(3, ["disconnect", "zombie_weyward_charge_knockback"], &function_778b3c931db5e80b);

  if(self.var_93180d7ace3ddbe0) {
    player namespace_9d8e359c3b1041e5::shellshocksharedfunc(self.var_93180d7ace3ddbe0, #"damage", 1.5);
  }

  player thread function_fd8e17b0f00a4575(var_e6691189e2b9db57);
  return var_e3bb8760231b58a0 > 0;
}

function function_778b3c931db5e80b() {
  val::reset("zombie_weyward_charge_knockback", "health_regen");

  if(isalive(self) && self.health == 1) {
    playerhealth::forcehealthregen(self, 1);
  }
}

function private function_fd8e17b0f00a4575(var_e6691189e2b9db57) {
  self endon(#"death");
  var_f07ec2e26d68259f = 0.3;

  foreach(var_82ea8e9c954842ad in var_e6691189e2b9db57.var_bfec04d50947b318) {
    if(isalive(var_82ea8e9c954842ad)) {
      var_82ea8e9c954842ad function_7f8988ce63c1623d(0);
      var_82ea8e9c954842ad utility::delaycallendon(3, "death", &function_7f8988ce63c1623d, 1);
    }
  }

  wait var_f07ec2e26d68259f;

  if(isalive(self)) {
    while(!self isonground()) {
      waitframe();
    }
  }

  foreach(var_82ea8e9c954842ad in var_e6691189e2b9db57.var_bfec04d50947b318) {
    if(isalive(var_82ea8e9c954842ad)) {
      var_82ea8e9c954842ad function_7f8988ce63c1623d(1);
    }
  }
}

function private function_ce7b72da190a0e99() {
  self endon(#"death");
  self endon(#"disconnect");
  start_time = gettime();
  utility::wait_time_in_ms(300);

  while(!self isonground() && !utility::time_has_passed(start_time, 3)) {
    waitframe();
  }

  utility::ent_flag_clear("weyward_charged");
  self.var_940d7b16bf043325 = undefined;
  self.var_ef553da420376383 = undefined;
}

function private function_a407b87e904f860a() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_9e18389f00c01822");
    utility::ent_flag_set("in_charge");
    childthread function_21104ce34c871a3a();
    self.var_55b233db3fad05f5 = undefined;
    self.var_4d4dba5080e52e89 = 1;
    utility::function_7c10ea82c1e305b8("charge_attack", "charge_intro");

    if(namespace_aa44c48b952946c7::function_826d201657ff47()) {
      childthread function_829ac1f8b822b821();
      childthread function_130c713eda1b379d();
      childthread function_aff257255ba19188();
      self waittill(#"bchargeended");
      asm::function_d82cb83c9c260d49(1);
      utility::function_7c10ea82c1e305b8("charge_attack", "off");
      self function_f2df0257c63f229("charge_result");
      function_f720008f12cb85d3();
    }

    utility::ent_flag_clear("in_charge");

    if(self.var_a2638d3c0a211262) {
      self.var_3cb89955446d1ea4 = gettime();

      if(!self getaiblackboarddynamic("no_enemies_detected")) {
        self.var_32fb5961d98edf81 = gettime();
      }
    } else {
      self.var_32fb5961d98edf81 = gettime();
    }

    self.var_a2638d3c0a211262 = 0;
    self.var_ee97cb0dc3d17280 = undefined;
    self.var_fb16c56412d6a406 = 0;
    childthread function_eef8df54bc52760b();
  }
}

function private function_21104ce34c871a3a() {
  var_535b06baa867e27f = 200;
  self endon(#"death");
  self endon(#"bchargeended");
  level endon(#"game_ended");

  while(true) {
    foreach(player in level.players) {
      if(!player.placedsentries || !player.placedsentries["remote_turret"]) {
        continue;
      }

      foreach(turret in player.placedsentries["remote_turret"]) {
        if(turret && turret utility::ent_flag("remote_sentry_deployed") && distance2dsquared(self.origin, turret.origin) <= squared(var_535b06baa867e27f)) {
          turret notify(#"kill_turret", 1, 1, 0);
        }
      }
    }

    waitframe();
  }
}

function private function_f2a7226e20a92912() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_d95a7f380e652b77");

    if(namespace_9772b0f07bd45dc3::function_43a5a5d8f21362b8(1)) {
      self function_786bb6aa1b76c7ee("charge_into_dash_combo", 1);
    }
  }
}

function private function_130c713eda1b379d() {
  self endon(#"death");
  self endon(#"bchargeended");

  while(true) {
    utility::waittill_any_in_array(["bchargeintroend", "bchargeturnend"]);
    var_74e301fdeed5bfda = self.var_6c9f65132aac2523[int(clamp(level.players.size - 1, 0, 3))];
    var_d353ba6baac2d084 = namespace_cd8bbe65e9117660::function_4a4306933ef021b1() >= 1;
    asm::function_d82cb83c9c260d49(var_74e301fdeed5bfda + (var_d353ba6baac2d084 ? self.var_8c99b8d704afedc4 : 0));
  }
}

function private function_eef8df54bc52760b() {
  self endon(#"death");
  self endon(#"hash_9e18389f00c01822");
  var_28f09bb71258ee44 = getdvarfloat(@ "hash_1ed72f61a4327d2b", self.var_19f348f7ac0b1319);
  duration = getdvarfloat(@ "hash_5f29e925d075022d", self.var_b6bd8706405788af);
  self.var_4d4dba5080e52e89 = 1 - var_28f09bb71258ee44;
  wait duration;
  self.var_4d4dba5080e52e89 = 1;
}

function private function_aff257255ba19188() {
  self endon(#"bchargeended");

  while(true) {
    self waittill(#"hash_5f675b10f3291ff9");
    thread function_b4b527af32b2cf2();
    var_d353ba6baac2d084 = namespace_cd8bbe65e9117660::function_4a4306933ef021b1() >= 1;

    if(var_d353ba6baac2d084) {
      namespace_cd8bbe65e9117660::function_9ca1d6c21ef9f3ac();
    }

    utility::function_7c10ea82c1e305b8("charge_attack", var_d353ba6baac2d084 ? "charge_loop_empowered" : "charge_loop");
    childthread function_1ebd29d94c08f17d();
    self waittill(#"hash_836efc1107f5d88c");
    var_44c2d91a03909fa = namespace_aa44c48b952946c7::function_1190218df588a93e();
    asm::function_d82cb83c9c260d49(1);
    utility::function_7c10ea82c1e305b8("charge_attack", "off");
    self function_f2df0257c63f229("charge_result");

    if(var_44c2d91a03909fa) {
      childthread function_290f8fe5d9e23d6d();
    }
  }
}

function private function_b4b527af32b2cf2() {
  if(!function_5cc81d72313a23cc()) {
    return;
  }

  var_f682eab966d54d42 = anglesToForward(self.angles);
  trace_dist = getdvarfloat(@ "hash_a99c861b3858d66d", 5000);
  trace_end = self.origin + var_f682eab966d54d42 * trace_dist;
  var_56ef6b553eeebefd = navtrace(self.origin, trace_end, self, 1);

  if(var_56ef6b553eeebefd["fraction"] < 1) {
    var_8f62a5b18cb68fc = var_56ef6b553eeebefd["fraction"];
    turret = function_5326e4ebce049f0a(var_56ef6b553eeebefd);

    if(turret) {
      waitframe();
      var_56ef6b553eeebefd = navtrace(self.origin, trace_end, self, 1);

      if(var_56ef6b553eeebefd["fraction"] == var_8f62a5b18cb68fc) {
        level function_eb5a6269cae85c7f(turret);
      } else {
        thread function_a85c799bd443aa30(turret);
      }
    }
  }

  end = var_56ef6b553eeebefd["position"];
  var_7f34180df115288 = length(self getboundshalfsize()) * 3;
  namespace_e5dbf62e6847e701::function_7522313fe70458eb(self.origin, end, var_7f34180df115288);

  foreach(player in level.players) {
    if(!player.var_82d6de6bb0b4a788 || !isalive(player.var_82d6de6bb0b4a788)) {
      continue;
    }

    thread function_1465d33cb636e023(player);
  }
}

function private function_829ac1f8b822b821() {
  self endon(#"death");
  self endon(#"bchargeended");

  while(true) {
    self waittill(#"hash_7bcd2232fbd660bc");

    if(!function_5cc81d72313a23cc()) {
      continue;
    }

    var_5e54b9b7ec23c037 = self.turnrate;
    self.turnrate = getdvarfloat(@ "hash_9cc7ec685141d653", 0.45);

    if(function_4df17ccd28b330a2()) {
      childthread function_790f9c14bce37b0f();
    }

    childthread function_270f31fdd11012b4();
    msg = utility::waittill_any_in_array_or_timeout(["charge_turn_orient_end", "charge_turn_orient_internal_stop"], 5);

    if(msg == "timeout") {
      self notify(#"charge_turn_orient_internal_stop");
    }

    self.var_ebd26f6520cc1e89 = 1;
    self.turnrate = var_5e54b9b7ec23c037;
  }
}

function private function_270f31fdd11012b4() {
  var_7acfef96a6b0d02d = 0.98;
  var_360dae559ba59d5a = 89;
  var_d15178104b99a558 = 91;
  self endon(#"death");
  self endon(#"bchargeended");
  self endon(#"charge_turn_orient_end");
  self endon(#"charge_turn_orient_internal_stop");

  if(function_4df17ccd28b330a2()) {
    iprintlnbold("<dev string:x4d>" + self.var_a3f6c19673ed327a + "<dev string:x72>" + self.angles[1]);
  }

  while(function_5cc81d72313a23cc()) {
    var_6dab5e574e646143 = function_2b90aadcd2f606c5();
    var_487dd6796c7dae4d = vectorNormalize(var_6dab5e574e646143 - self.origin);
    forward_dir = anglesToForward(self.angles);
    var_c8fb2d52a91e4cdb = vectordot(forward_dir, var_487dd6796c7dae4d);
    var_e1ce60380fbeb83a = vectortoyaw(var_6dab5e574e646143 - self.origin);
    var_4270e47f11623e7b = angleclamp180(var_e1ce60380fbeb83a - self.angles[1]);

    switch (self.var_a3f6c19673ed327a) {
      case #"hash_96815ce4f2a3dbc5":
        if(var_4270e47f11623e7b > 0) {
          var_4270e47f11623e7b = var_360dae559ba59d5a * -1;
        }

        break;
      case #"hash_c9b3133a17a3b2d0":
        if(var_4270e47f11623e7b < 0) {
          var_4270e47f11623e7b = var_d15178104b99a558;
        }

        break;
    }

    target_yaw = self.angles[1] + var_4270e47f11623e7b;

    if(function_4df17ccd28b330a2()) {
      iprintlnbold("<dev string:x78>" + target_yaw + "<dev string:x8f>" + var_4270e47f11623e7b + "<dev string:x97>" + self.angles[1] + "<dev string:xa1>" + var_c8fb2d52a91e4cdb);
    }

    if(var_c8fb2d52a91e4cdb < var_7acfef96a6b0d02d) {
      self orientmode("face angle", target_yaw);
    } else {
      break;
    }

    waitframe();
  }
}

function private function_2b90aadcd2f606c5() {
  var_fa94fd4f74e60fb2 = squared(2200);

  if(self.var_a2638d3c0a211262) {
    return self.var_ee97cb0dc3d17280;
  }

  target = self.var_d9fe9a0680f2a786;

  if(target.var_940d7b16bf043325) {
    var_e1f381a7c17d2955 = namespace_aa44c48b952946c7::function_633564ba53089520(target, target.origin, target getvelocity());

    if(var_e1f381a7c17d2955) {
      target.var_ef553da420376383 = var_e1f381a7c17d2955;
      return var_e1f381a7c17d2955;
    }

    if(target.var_ef553da420376383) {
      return target.var_ef553da420376383;
    }
  }

  var_759489aa4df70b9a = distancesquared(self.origin, target.origin);
  var_844ed7aabadc614a = getdvarfloat(@ "hash_e99bbcb7be808ccd", 0.5);
  var_8471e1aabb02bf00 = getdvarfloat(@ "hash_e977a6b7be57e1b3", 1);

  if(var_759489aa4df70b9a >= squared(1350)) {
    var_844ed7aabadc614a = 0.35;
    var_8471e1aabb02bf00 = 0.8;
  }

  prediction_time = math::remap(var_759489aa4df70b9a, 0, var_fa94fd4f74e60fb2, var_844ed7aabadc614a, var_8471e1aabb02bf00);
  var_df9adb69b75ff5f3 = target getvelocity();
  return target.origin + var_df9adb69b75ff5f3 * prediction_time;
}

function private function_790f9c14bce37b0f() {
  var_d2e7d0ee37ebe02c = 90;
  self endon(#"death");
  self endon(#"bchargeended");
  self endon(#"charge_turn_orient_end");

  while(true) {
    if(!function_5cc81d72313a23cc()) {
      return;
    }

    var_6dab5e574e646143 = function_2b90aadcd2f606c5();
    var_c2df7122a7030b4 = self.origin + anglesToForward(self.angles) * var_d2e7d0ee37ebe02c;
    line(self.origin, var_c2df7122a7030b4, (0.2, 0.8, 1));
    sphere(var_c2df7122a7030b4, 12, (0.2, 0.8, 1));
    namespace_aa44c48b952946c7::function_2a312a3046b71fc2("<dev string:xa7>", var_c2df7122a7030b4 + (0, 0, 18));
    line(self.origin, var_6dab5e574e646143, (1, 0.6, 0));
    sphere(var_6dab5e574e646143, 18, (1, 0.6, 0));
    namespace_aa44c48b952946c7::function_2a312a3046b71fc2("<dev string:xbb>", var_6dab5e574e646143 + (0, 0, 24));
    waitframe();
  }
}

function private function_bcf51ac97a871369() {
  devgui::function_9082edeb5db93280("<dev string:xce>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xee>", "<dev string:xfb>", &function_7730422ff64fb572);
  devgui::function_cd4e263c1f3018ae("<dev string:x110>", "<dev string:x125>", &function_5d6ebd8438e2768c);
  devgui::function_cd4e263c1f3018ae("<dev string:x142>", "<dev string:x157>", &function_5d6ebd8438e2768c);
  devgui::function_cd4e263c1f3018ae("<dev string:x174>", "<dev string:x189>", &function_5d6ebd8438e2768c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1a6>", "<dev string:x1b3>", &function_4634fbb4d55e30eb);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1cf>", "<dev string:x1e4>", &function_1f2849a10968582f);
  devgui::function_77df7fe7dd273e10();
}

function private function_1e32956e9bac8815() {
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    if(function_580b629f2e34a7d2() && self.var_c7a3c3c3948d55f9 && self.var_62aa1e12007f1437) {
      center = self.var_c7a3c3c3948d55f9;
      var_e44843b6c6a832a5 = self.var_62aa1e12007f1437;
      min = center - var_e44843b6c6a832a5;
      max = center + var_e44843b6c6a832a5;
      var_72cc9a8bb8135d0b = (min[0], max[1], min[2]);
      var_89ef2d891d499b94 = (max[0], max[1], min[2]);
      var_91a945cc3c4495b8 = (max[0], min[1], min[2]);
      var_3d9572610a53387 = (min[0], min[1], min[2]);
      var_54e4dcd42bf7530b = (min[0], max[1], max[2]);
      var_a93ef2dffb9f9d94 = (max[0], max[1], max[2]);
      var_73c18814b0288bb8 = (max[0], min[1], max[2]);
      var_6d6d130f75576587 = (min[0], min[1], max[2]);
      color = (1, 0, 0);
      line(var_72cc9a8bb8135d0b, var_89ef2d891d499b94, color);
      line(var_89ef2d891d499b94, var_91a945cc3c4495b8, color);
      line(var_91a945cc3c4495b8, var_3d9572610a53387, color);
      line(var_3d9572610a53387, var_72cc9a8bb8135d0b, color);
      line(var_54e4dcd42bf7530b, var_a93ef2dffb9f9d94, color);
      line(var_a93ef2dffb9f9d94, var_73c18814b0288bb8, color);
      line(var_73c18814b0288bb8, var_6d6d130f75576587, color);
      line(var_6d6d130f75576587, var_54e4dcd42bf7530b, color);
      line(var_72cc9a8bb8135d0b, var_54e4dcd42bf7530b, color);
      line(var_89ef2d891d499b94, var_a93ef2dffb9f9d94, color);
      line(var_91a945cc3c4495b8, var_73c18814b0288bb8, color);
      line(var_3d9572610a53387, var_6d6d130f75576587, color);
    }

    wait 1;
  }
}

function private function_1f2849a10968582f(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x208>", @ "hash_7f2c5f43798344d4");
}

function private function_580b629f2e34a7d2() {
  return getdvarint(@ "hash_7f2c5f43798344d4", 0) > 0;
}

function private function_7730422ff64fb572(params) {
  function_359abaad02228fce();
}

function private function_5d6ebd8438e2768c(params) {
  if(!params[0]) {
    return;
  }

  function_359abaad02228fce(int(params[0]));
}

function private function_359abaad02228fce(var_fe2cdd14e156b484) {
  player = level.players[0];

  if(!isalive(player)) {
    return;
  }

  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(player.origin, undefined, "<dev string:x225>");

  if(var_e6691189e2b9db57) {
    var_56ef6b553eeebefd = navtrace(var_e6691189e2b9db57.origin, player.origin, var_e6691189e2b9db57, 1);

    if(var_56ef6b553eeebefd["<dev string:x234>"] < 0.95) {
      turret = var_e6691189e2b9db57 function_5326e4ebce049f0a(var_56ef6b553eeebefd, 1);

      if(turret) {
        return;
      }
    }

    if(var_fe2cdd14e156b484) {
      var_bffc5d5401c9715e = var_e6691189e2b9db57.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1abc9e021a4e87b2 ?? 2;
      var_e6691189e2b9db57 function_cdcfdfc73ca5701d(var_fe2cdd14e156b484);
      var_e6691189e2b9db57 thread function_66af2ca29fd11f38(var_bffc5d5401c9715e);
    }

    var_e6691189e2b9db57.var_55b233db3fad05f5 = player;
    var_e6691189e2b9db57 function_a5b7553299c99ae2();
    var_e6691189e2b9db57 function_db560c0a0b5c1923();
  }
}

function private function_66af2ca29fd11f38(var_bffc5d5401c9715e) {
  self endon(#"death");
  self waittill(#"bchargeended");
  function_cdcfdfc73ca5701d(var_bffc5d5401c9715e);
}

function private function_4634fbb4d55e30eb(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x23d>", @ "hash_34bb01539c3a8b10");
}

function private function_4df17ccd28b330a2() {
  return getdvarint(@ "hash_34bb01539c3a8b10", 0) > 0;
}

# /