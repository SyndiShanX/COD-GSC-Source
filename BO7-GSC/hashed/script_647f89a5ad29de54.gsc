/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_647f89a5ad29de54.gsc
**********************************************/

#using script_46e6a605b00ce67c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_640b69521097c6a5;
#using scripts\asm\asm;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_aa44c48b952946c7;

function function_e0684a86e68e1dce(asmname, statename, tostatename, params) {
  charge_result = function_93878015f3cac174();
  self function_786bb6aa1b76c7ee("charge_result", charge_result);

  if(charge_result == 2) {
    function_766777eb71a8d2d6();
  }

  if(charge_result != 0) {
    asm::function_d82cb83c9c260d49(1);
  }

  return charge_result != 0;
}

function private function_93878015f3cac174() {
  if(zombie_stun::is_stunned()) {
    return 2;
  }

  if(!function_5cc81d72313a23cc()) {
    return 2;
  }

  if(self.var_a2638d3c0a211262 && !self getaiblackboarddynamic("no_enemies_detected")) {
    if(!self.var_ef3716baeb3bf171) {
      if(function_9d60c5a8cad973d3()) {
        self.var_ef3716baeb3bf171 = 1;
      } else {
        function_2a312a3046b71fc2("<dev string:x24>");

        return 2;
      }
    }
  }

  var_660ed1b0ae4e13fa = function_16ee2f3c74433ddc();

  if(var_660ed1b0ae4e13fa != 0) {
    return var_660ed1b0ae4e13fa;
  }

  var_56e7e70881b0b738 = anglesToForward(self.angles);
  var_4a8b0739815400f2 = var_56e7e70881b0b738 * -1;
  var_4c31afcb4655c31a = function_9899e1322e743908();
  var_e55a92d43035c80b = vectordot(var_4c31afcb4655c31a - self.origin, var_4a8b0739815400f2);

  if(var_e55a92d43035c80b > getdvarfloat(@ "hash_b6069be07d5ffd9c", self.var_cbb999639e24fefa)) {
    function_2a312a3046b71fc2("<dev string:x52>");

    if(function_5ab0ff58f870b957()) {
      return function_72e5df89ebd0c4d6();
    }

    return 2;
  }

  if(function_4df17ccd28b330a2()) {
    function_2b64cacb2d892633();
  }

  return 0;
}

function private function_9d60c5a8cad973d3() {
  var_1d46774ca6c9c5b9 = 20;
  var_1f6e1d72f582ced = self.var_2407eeb13e7a18 ?? [];

  if(!var_1f6e1d72f582ced.size) {
    return false;
  }

  forward = anglesToForward((0, self.angles[1], 0));
  var_2bb50beb49a450ea = getdvarfloat(@ "hash_e7225b45ca5b8a6", self.var_ef56616b88dae3c0) + var_1d46774ca6c9c5b9;
  var_15b2c891bd03770a = self.var_ee97cb0dc3d17280 ? length2d(self.var_ee97cb0dc3d17280 - self.origin) : 510;

  foreach(player in var_1f6e1d72f582ced) {
    if(!isalive(player)) {
      continue;
    }

    var_c51215b779b5fe59 = (player.origin[0] - self.origin[0], player.origin[1] - self.origin[1], 0);
    var_3c5ea4cb360b8450 = vectordot(var_c51215b779b5fe59, forward);

    if(var_3c5ea4cb360b8450 <= 0 || var_3c5ea4cb360b8450 > var_15b2c891bd03770a) {
      continue;
    }

    var_db18fffb8e4e503a = length(var_c51215b779b5fe59 - forward * var_3c5ea4cb360b8450);

    if(var_db18fffb8e4e503a <= var_2bb50beb49a450ea) {
      return true;
    }
  }

  return false;
}

function private function_16ee2f3c74433ddc() {
  if(function_f847f8d6a6fc8460()) {
    if(function_3ddc19af0f40c2ea(260)) {
      function_2a312a3046b71fc2("<dev string:x66>");

      return 2;
    }

    return 0;
  }

  if(!self.var_bbf410354c080fd2) {
    self.var_bbf410354c080fd2 = function_3ddc19af0f40c2ea(510);

    if(!self.var_bbf410354c080fd2) {
      return 0;
    }
  }

  if(!function_3ddc19af0f40c2ea(260)) {
    return 0;
  }

  self.var_8d997ae2ed25a10f = 260;

  if(function_5ab0ff58f870b957()) {
    return function_72e5df89ebd0c4d6();
  }

  function_2a312a3046b71fc2("<dev string:x81>");

  return 2;
}

function private function_f847f8d6a6fc8460() {
  return self.var_1d1af87ed98220e5 >= function_68a3f9a7ec520d1();
}

function private function_68a3f9a7ec520d1() {
  var_77882d7b603bb1ba = 4;
  var_fe2cdd14e156b484 = getdvarint(@ "hash_5c4dabbd1ba0bc73", self.var_c2656b40a74679a9);

  if(self.var_a2638d3c0a211262) {
    return max(var_fe2cdd14e156b484, var_77882d7b603bb1ba);
  }

  return var_fe2cdd14e156b484;
}

function private function_3ddc19af0f40c2ea(var_bf08dc3cda0a683) {
  var_ce4c30c67311cb7b = function_79852d5ebbf60813(var_bf08dc3cda0a683);
  trace = navtrace(self.origin, var_ce4c30c67311cb7b, self, 1);

  self.var_14042064a05acc4b = var_ce4c30c67311cb7b;
  self.var_aaef1c0f8c8c99be = undefined;
  self.var_2c35bd2d28a257ef = undefined;

  if(trace["fraction"] < 1) {
    var_2fb62d41cf0f46a8 = function_cd387a3827ee6d1b();

    if(var_2fb62d41cf0f46a8) {
      return function_85035edab8201816(var_ce4c30c67311cb7b, var_bf08dc3cda0a683, var_2fb62d41cf0f46a8);
    }

    self.var_aaef1c0f8c8c99be = trace["<dev string:x99>"];
    var_90ec0886f9ccf215 = trace["<dev string:xa2>"];

    if(var_90ec0886f9ccf215) {
      self.var_2c35bd2d28a257ef = var_90ec0886f9ccf215.targetname ?? var_90ec0886f9ccf215.script_noteworthy ?? var_90ec0886f9ccf215.classname;
    }

    return 1;
  }

  return 0;
}

function private function_cd387a3827ee6d1b() {
  var_8acdba58639a04db = squared(function_dd1ffa4adab710f7());

  foreach(stinger in self.summon_stingers) {
    if(!isalive(stinger)) {
      continue;
    }

    if(distancesquared(self.origin, stinger.origin) <= var_8acdba58639a04db) {
      return stinger;
    }
  }
}

function private function_dd1ffa4adab710f7() {
  var_bd97904c47587f18 = 80;
  var_fe16d0ec2b7a6917 = 15;
  return (self.var_11e27b50f16bf174 ?? var_bd97904c47587f18) + getdvarfloat(@ "hash_c9a998c7f7e2d84b", var_fe16d0ec2b7a6917);
}

function private function_85035edab8201816(var_ce4c30c67311cb7b, var_bf08dc3cda0a683, stinger) {
  var_46f9b7abe5601ff4 = vectornormalize2(var_ce4c30c67311cb7b - self.origin);
  var_73da20fd0e1f6cf5 = vectordot(stinger.origin - self.origin, var_46f9b7abe5601ff4);
  var_7e560d85af76be24 = var_73da20fd0e1f6cf5 + function_dd1ffa4adab710f7();

  if(var_7e560d85af76be24 >= var_bf08dc3cda0a683) {
    return false;
  }

  var_69f1da2725cd036a = self.origin + var_46f9b7abe5601ff4 * var_7e560d85af76be24;
  trace = navtrace(var_69f1da2725cd036a, var_ce4c30c67311cb7b, self, 1);

  if(trace["<dev string:xa9>"] < 1) {
    self.var_aaef1c0f8c8c99be = trace["<dev string:x99>"];
    var_90ec0886f9ccf215 = trace["<dev string:xa2>"];

    if(var_90ec0886f9ccf215) {
      self.var_2c35bd2d28a257ef = var_90ec0886f9ccf215.targetname ?? var_90ec0886f9ccf215.script_noteworthy ?? var_90ec0886f9ccf215.classname;
    }
  }

  return trace["fraction"] < 1;
}

function private function_5ab0ff58f870b957() {
  if(function_d0cc4eb0f2c40b91()) {
    return false;
  }

  if(self.var_1d1af87ed98220e5 >= function_68a3f9a7ec520d1()) {
    return false;
  }

  if(self.var_a2638d3c0a211262 && !self getaiblackboarddynamic("no_enemies_detected")) {
    return false;
  }

  if(self.var_a2638d3c0a211262) {
    self.var_ee97cb0dc3d17280 = function_9c857088d8d07e7c();

    if(!self.var_ee97cb0dc3d17280) {
      return false;
    }

    return true;
  }

  if(function_c0394339655e55e7(self.var_d9fe9a0680f2a786, 1)) {
    return true;
  }

  self.var_d9fe9a0680f2a786 = function_2840ace6d427c30b();

  if(isalive(self.var_d9fe9a0680f2a786)) {
    namespace_c57c4bda2cd4484a::function_5d712bb2b5876699(self.var_d9fe9a0680f2a786);
    return true;
  }

  return false;
}

function private function_d0cc4eb0f2c40b91() {
  if(!self.var_c7a3c3c3948d55f9 || !self.var_62aa1e12007f1437) {
    return false;
  }

  delta = self.origin - self.var_c7a3c3c3948d55f9;
  return abs(delta[0]) <= self.var_62aa1e12007f1437[0] && abs(delta[1]) <= self.var_62aa1e12007f1437[1] && abs(delta[2]) <= self.var_62aa1e12007f1437[2];
}

function function_9c857088d8d07e7c() {
  var_8dded88f1bbe7697 = 45;

  if(!isDefined(self.var_cb0f79c5c25b23f4)) {
    return;
  }

  var_2c4828419dca09c5 = vectornormalize2(self.var_cb0f79c5c25b23f4 - self.origin);
  var_f682eab966d54d42 = rotatepointaroundvector((0, 0, 1), var_2c4828419dca09c5, randomfloatrange(var_8dded88f1bbe7697 * -1, var_8dded88f1bbe7697));
  trace_dist = getdvarfloat(@ "hash_a99c861b3858d66d", 5000);
  trace = navtrace(self.origin, self.origin + var_f682eab966d54d42 * trace_dist, self, 1);
  return trace["position"];
}

function private function_72e5df89ebd0c4d6() {
  if(!isDefined(self.var_8d997ae2ed25a10f)) {
    self.var_8d997ae2ed25a10f = 260;
  }

  function_ff602d78795dcc6e();
  var_df44857771a8235b = anglestoright(self.angles);
  var_5b05cde7f411b4a7 = vectordot(var_df44857771a8235b, function_9899e1322e743908() - self.origin) > 0 ? "right" : "left";
  self.var_a3f6c19673ed327a = var_5b05cde7f411b4a7;
  self function_695b8e1b655c2796("charge_turn", var_5b05cde7f411b4a7);
  self.var_83b85309a5e414ed = undefined;
  self.var_6bcb9c76ec6f1870 = (0, 0, 0);
  self.var_bbf410354c080fd2 = 0;
  self.var_1d1af87ed98220e5 += 1;
  return true;
}

function private function_ff602d78795dcc6e() {
  var_1a585dfc606ad776 = 10;
  start_pos = self.origin;
  end_pos = start_pos + anglesToForward(self.angles) * (self.var_8d997ae2ed25a10f - var_1a585dfc606ad776);
  end_pos = utility::drop_to_ground(end_pos);
  self.var_ebd26f6520cc1e89 = 0;
  self settraversalattributes(start_pos, end_pos, self.angles, end_pos);

  self.var_404380a5a2b10d34 = end_pos;
}

function private function_766777eb71a8d2d6() {
  var_1a585dfc606ad776 = 10;
  start_pos = self.origin;
  end_pos = start_pos + anglesToForward(self.angles) * (260 - var_1a585dfc606ad776);
  end_pos = utility::drop_to_ground(end_pos);
  self settraversalattributes(start_pos, end_pos, self.angles, end_pos);

  self.var_404380a5a2b10d34 = end_pos;
}

function private function_2840ace6d427c30b() {
  var_dc0ad9c7daf443af = [];

  foreach(player in level.players) {
    if(self.var_d9fe9a0680f2a786 == player) {
      continue;
    }

    if(function_c0394339655e55e7(player, 1)) {
      var_dc0ad9c7daf443af[var_dc0ad9c7daf443af.size] = player;
    }
  }

  if(!var_dc0ad9c7daf443af.size) {
    self.var_9389fd9e3a844818 = undefined;

    return;
  }

  closest_target = undefined;
  closest_dist_sq = undefined;

  foreach(player in var_dc0ad9c7daf443af) {
    dist_sq = distancesquared(self.origin, player.origin);

    if(!closest_target || dist_sq < closest_dist_sq) {
      closest_target = player;
      closest_dist_sq = dist_sq;
    }
  }

  self.var_9389fd9e3a844818 = closest_target;

  return closest_target;
}

function private function_c0394339655e55e7(target, var_23eeb2d3338aaae2) {
  if(!isalive(target)) {
    return false;
  }

  if(isPlayer(target) && target.inlaststand) {
    return false;
  }

  target_pos = target.origin;

  if(isPlayer(target) && target.var_940d7b16bf043325) {
    landing_spot = function_633564ba53089520(target, target.origin, target getvelocity());
    target.var_ef553da420376383 = landing_spot;

    if(!landing_spot) {
      return false;
    }

    target_pos = landing_spot;
  }

  if(isPlayer(target) && target.team == self.team) {
    return false;
  }

  if(distancesquared(self.origin, target_pos) < squared(getdvarfloat(@ "hash_bfa92105c9e37972", self.var_1a040542fe3e0928))) {
    return false;
  }

  if(var_23eeb2d3338aaae2 && math::is_point_in_front(target_pos)) {
    return false;
  }

  var_56ef6b553eeebefd = navtrace(self.origin, target_pos, self, 1);

  if(var_56ef6b553eeebefd["fraction"] < 0.95) {
    return false;
  }

  return true;
}

function function_633564ba53089520(ent, start_pos, velocity) {
  var_2691a80dcaa37e26 = 800;
  var_b52616da90e31c73 = 4;
  var_5b7cf827cfb16121 = 0.05;
  var_7b8cd0203048b4d0 = velocity[2];
  var_95827318c0bdaa7a = (velocity[0], velocity[1], 0);
  var_a20bf3a9fb551f32 = length(var_95827318c0bdaa7a);
  var_c91217182a65b906 = var_a20bf3a9fb551f32 > 0.001 ? vectorNormalize(var_95827318c0bdaa7a) : (0, 0, 0);

  if(var_7b8cd0203048b4d0 > 0) {
    var_31552df94d338841 = 2 * var_7b8cd0203048b4d0 / var_2691a80dcaa37e26;
    var_a0231e92fb8cddd1 = start_pos + var_c91217182a65b906 * var_a20bf3a9fb551f32 * var_31552df94d338841;
  } else {
    var_a0231e92fb8cddd1 = start_pos + var_c91217182a65b906 * var_a20bf3a9fb551f32 * var_b52616da90e31c73;
  }

  var_9d87911862acd58f = navtrace(start_pos, var_a0231e92fb8cddd1, ent, 1);
  var_8cd509590831d98 = var_9d87911862acd58f["position"][2];
  var_5b0d906729ea57ae = 0;

  while(var_5b0d906729ea57ae < var_b52616da90e31c73) {
    var_5b0d906729ea57ae += var_5b7cf827cfb16121;
    var_44ba0911ea7cec0d = start_pos[2] + var_7b8cd0203048b4d0 * var_5b0d906729ea57ae - 0.5 * var_2691a80dcaa37e26 * var_5b0d906729ea57ae * var_5b0d906729ea57ae;

    if(var_44ba0911ea7cec0d <= var_8cd509590831d98) {
      var_19bcc1fe55e95a61 = start_pos + var_c91217182a65b906 * var_a20bf3a9fb551f32 * var_5b0d906729ea57ae;
      var_9d87911862acd58f = navtrace(start_pos, var_19bcc1fe55e95a61, ent, 1);
      var_5e31c41758dd3123 = var_9d87911862acd58f["fraction"] >= 1;

      if(function_4df17ccd28b330a2()) {
        function_13ef72247f938ea(start_pos, var_c91217182a65b906, var_a20bf3a9fb551f32, var_7b8cd0203048b4d0, var_2691a80dcaa37e26, var_5b0d906729ea57ae, var_9d87911862acd58f["<dev string:x99>"], var_5e31c41758dd3123);
      }

      if(!var_5e31c41758dd3123) {
        return;
      }

      return var_9d87911862acd58f["position"];
    }
  }
}

function function_3e1fc22f8d6ba1e8() {
  if(self.var_a2638d3c0a211262 && self.var_ee97cb0dc3d17280) {
    self.var_d9fe9a0680f2a786 = undefined;
  } else {
    self.var_d9fe9a0680f2a786 = self.var_55b233db3fad05f5;

    if(isPlayer(self.var_d9fe9a0680f2a786) && self.var_d9fe9a0680f2a786.inlaststand) {
      self.var_d9fe9a0680f2a786 = undefined;
    }

    if(!self.var_d9fe9a0680f2a786 || !isalive(self.var_d9fe9a0680f2a786)) {
      self.var_d9fe9a0680f2a786 = self.enemy;

      if(isPlayer(self.var_d9fe9a0680f2a786) && self.var_d9fe9a0680f2a786.inlaststand) {
        self.var_d9fe9a0680f2a786 = undefined;
      }
    }

    if(!isalive(self.var_d9fe9a0680f2a786)) {
      foreach(player in level.players) {
        if(isalive(player) && function_c0394339655e55e7(player, 0)) {
          self.var_d9fe9a0680f2a786 = player;
          break;
        }
      }

      if(!self.var_d9fe9a0680f2a786 || !isalive(self.var_d9fe9a0680f2a786)) {
        self.var_d9fe9a0680f2a786 = undefined;
        return;
      }
    }
  }

  if(!self.var_a2638d3c0a211262 && isalive(self.var_d9fe9a0680f2a786)) {
    namespace_c57c4bda2cd4484a::function_169e0fd0d1155118("charge", self.var_d9fe9a0680f2a786);
  }

  self.var_55b233db3fad05f5 = undefined;
  self.var_a3f6c19673ed327a = undefined;
  self.var_83b85309a5e414ed = undefined;
  self.var_6bcb9c76ec6f1870 = (0, 0, 0);
  self.var_bbf410354c080fd2 = 0;
  self.var_8d997ae2ed25a10f = 510;
  self.var_1d1af87ed98220e5 = 1;
  self.var_ef3716baeb3bf171 = 0;

  self.var_404380a5a2b10d34 = undefined;
  self.var_9389fd9e3a844818 = undefined;
  self.var_14042064a05acc4b = undefined;
  self.var_aaef1c0f8c8c99be = undefined;
  self.var_2c35bd2d28a257ef = undefined;

  self clearbtgoal(0);

  if(getdvarint(@ "hash_98f8e4d931159c0f", 0)) {
    namespace_fc8170c245b5da82::function_f8aee546f5ed4cfb("<dev string:xb2>", "<dev string:xee>");
  }

  asm::function_7256f5ba459c840b("charge_in");
}

function private function_5cc81d72313a23cc() {
  return self.var_a2638d3c0a211262 && isDefined(self.var_ee97cb0dc3d17280) || isalive(self.var_d9fe9a0680f2a786) && (!isPlayer(self.var_d9fe9a0680f2a786) || !self.var_d9fe9a0680f2a786.inlaststand);
}

function private function_9899e1322e743908() {
  if(self.var_a2638d3c0a211262) {
    return self.var_ee97cb0dc3d17280;
  }

  if(self.var_d9fe9a0680f2a786.var_940d7b16bf043325 && self.var_d9fe9a0680f2a786.var_ef553da420376383) {
    return self.var_d9fe9a0680f2a786.var_ef553da420376383;
  }

  return self.var_d9fe9a0680f2a786.origin;
}

function function_826d201657ff47() {
  if(isalive(self) && isai(self) && (asm::asm_getcurrentstatename(self.asmname) == "charge_intro" || asm::asm_getcurrentstatename(self.asmname) == "charge_loop")) {
    return true;
  }

  return false;
}

function function_1190218df588a93e() {
  return self getaiblackboarddynamic("charge_result") == 2;
}

function private function_79852d5ebbf60813(var_9a1544e9c75a310b) {
  var_bf08dc3cda0a683 = var_9a1544e9c75a310b ?? 510;
  var_ce4c30c67311cb7b = self.origin + anglesToForward(self.angles) * var_bf08dc3cda0a683;
  return var_ce4c30c67311cb7b;
}

function private function_4df17ccd28b330a2() {
  return getdvarint(@ "hash_34bb01539c3a8b10", 0) > 0;
}

function private function_2b64cacb2d892633() {
  if(function_5cc81d72313a23cc()) {
    var_4e01347348b82ecb = function_9899e1322e743908();
    var_c2475684cedeca5e = !self.var_a2638d3c0a211262 && isalive(self.var_d9fe9a0680f2a786) && self.var_d9fe9a0680f2a786.var_940d7b16bf043325 && self.var_d9fe9a0680f2a786.var_ef553da420376383;
    var_63041f369426ef5a = var_c2475684cedeca5e ? (1, 0.2, 0.9) : (1, 0.6, 0);
    line(self.origin, var_4e01347348b82ecb, var_63041f369426ef5a);
    sphere(var_4e01347348b82ecb, 22, var_63041f369426ef5a);
    function_2a312a3046b71fc2(var_c2475684cedeca5e ? "<dev string:xf8>" : "<dev string:x11d>", var_4e01347348b82ecb + (0, 0, 34));
  }

  if(self.var_404380a5a2b10d34) {
    line(self.origin, self.var_404380a5a2b10d34, (1, 0, 0));
    sphere(self.var_404380a5a2b10d34, 20, (1, 0, 0));
    function_2a312a3046b71fc2("<dev string:x12f>", self.var_404380a5a2b10d34 + (0, 0, 20));
  }

  if(self.var_14042064a05acc4b) {
    line(self.origin, self.var_14042064a05acc4b, (0.2, 0.8, 0.2));
    sphere(self.var_14042064a05acc4b, 14, (0.2, 0.8, 0.2));
    function_2a312a3046b71fc2("<dev string:x13d>", self.var_14042064a05acc4b + (0, 0, 20));
  }

  if(self.var_aaef1c0f8c8c99be) {
    line(self.origin, self.var_aaef1c0f8c8c99be, (0.95, 0.2, 0.95));
    sphere(self.var_aaef1c0f8c8c99be, 16, (0.95, 0.2, 0.95));
    var_1c3e7435f77b1b81 = self.var_2c35bd2d28a257ef ?? "<dev string:x14b>";
    function_2a312a3046b71fc2("<dev string:x153>" + var_1c3e7435f77b1b81, self.var_aaef1c0f8c8c99be + (0, 0, 20));
  }

  if(isalive(self.var_9389fd9e3a844818)) {
    line(self.origin, self.var_9389fd9e3a844818.origin, (0.1, 0.8, 1));
    sphere(self.var_9389fd9e3a844818.origin, 28, (0.1, 0.8, 1));
    function_2a312a3046b71fc2("<dev string:x162>", self.var_9389fd9e3a844818.origin + (0, 0, 70));
  }
}

function private function_13ef72247f938ea(start_pos, var_c91217182a65b906, var_a20bf3a9fb551f32, var_7b8cd0203048b4d0, gravity, var_4d7af564617f04f5, landing_pos, var_5e31c41758dd3123) {
  var_cc9efba54db89ec1 = 0.05;
  var_e5bb1a1a3c72d0b2 = var_5e31c41758dd3123 ? (0.2, 0.9, 1) : (1, 0.35, 0.1);
  var_2204b2c000c0a125 = var_5e31c41758dd3123 ? (0.2, 1, 0.2) : (1, 0.1, 0.1);
  var_1a1170342901570a = start_pos;
  t = 0;

  while(t < var_4d7af564617f04f5) {
    t = min(t + var_cc9efba54db89ec1, var_4d7af564617f04f5);
    point = (start_pos[0] + var_c91217182a65b906[0] * var_a20bf3a9fb551f32 * t, start_pos[1] + var_c91217182a65b906[1] * var_a20bf3a9fb551f32 * t, start_pos[2] + var_7b8cd0203048b4d0 * t - 0.5 * gravity * t * t);
    line(var_1a1170342901570a, point, var_e5bb1a1a3c72d0b2);
    var_1a1170342901570a = point;
  }

  sphere(landing_pos, 18, var_2204b2c000c0a125);
  line(landing_pos, landing_pos + (0, 0, 70), var_2204b2c000c0a125);
  function_2a312a3046b71fc2(var_5e31c41758dd3123 ? "<dev string:x16f>" : "<dev string:x181>", landing_pos + (0, 0, 80));
}

function function_2a312a3046b71fc2(text, pos) {
  if(function_4df17ccd28b330a2()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:x1a1>" + text, (0.2, 0.8, 0.2));
  }
}

# /