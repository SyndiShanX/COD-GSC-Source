/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_80384e18a067d91.gsc
*********************************************/

#using script_1fc20b38e0fc8291;
#using script_30a611dc97bb45c;
#using script_46e6a605b00ce67c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_28e5ad2371b42fe6;

function function_e4d8e5546536614f() {}

function function_3fbf1b1e2bbcda97() {
  self.var_a91bd029284b1261 = getdvarint(@ "hash_a1f1fbbb2b1d18f7", 1);
  self.turnrate = getdvarfloat(@ "hash_9eb91e5809ae424e", 0.1);
  self function_786bb6aa1b76c7ee("in_move_turn", 0);
  thread function_6ebbd00d98b82397();
}

function private function_6ebbd00d98b82397() {
  self endon(#"death");
  self.var_b2d3b88f7c1d2404 = 0;

  while(true) {
    var_316149904859a0e = getdvarfloat(@ "hash_567c2a5e753cdc7f", -1);

    if(var_316149904859a0e > 0) {
      self aisetdesiredspeed(var_316149904859a0e);
      self aisettargetspeed(var_316149904859a0e);
      waitframe();
      continue;
    }

    if(utility::ent_flag("in_melee")) {
      waitframe();
      continue;
    }

    var_2f8186549fe62e97 = undefined;

    if(asm_bb::bb_movetyperequested("run")) {
      var_2f8186549fe62e97 = [260, getdvarfloat(@ "hash_1a0eb0fd8cdd198a", 350)];
    } else if(asm_bb::bb_movetyperequested("walk")) {
      var_2f8186549fe62e97 = [150, getdvarfloat(@ "hash_4fd588e67f963012", 210)];
    }

    if(!isDefined(var_2f8186549fe62e97)) {
      waitframe();
      continue;
    }

    var_73907523da8accb4 = getdvarfloat(@ "hash_b6fdcb9b404ef572", 1);
    var_4d395e738e5475e0 = getdvarfloat(@ "hash_2e5344b7474fceec", 2);
    var_f94281509c5def5 = getdvarfloat(@ "hash_d97fc82bdda9ab95", 250);
    var_5950ad72c654d5c1 = level.framedurationseconds / var_73907523da8accb4;
    var_7d1a27a574d80981 = level.framedurationseconds / var_4d395e738e5475e0;
    var_c422220816ee0427 = isDefined(self.last_dmg_struct.timehit) && gettime() - self.last_dmg_struct.timehit < var_f94281509c5def5;
    var_1e709a6c59e3ec5d = 0;
    var_bfd9a1b518cc6aa6 = self.health / self.maxhealth;

    if(var_bfd9a1b518cc6aa6 > 0.5 && var_bfd9a1b518cc6aa6 < 0.75 || var_bfd9a1b518cc6aa6 < 0.25) {
      var_1e709a6c59e3ec5d = 0.5;
    }

    var_12232b932fba82de = var_1e709a6c59e3ec5d;

    if(var_c422220816ee0427) {
      var_12232b932fba82de = 1;
    } else if(isDefined(self.enemy)) {
      var_68e2834572008705 = distance(self.enemy.origin, self.origin);
      max_dist = 1000;

      if(var_68e2834572008705 < max_dist) {
        var_12232b932fba82de = 1 - math::remap(var_68e2834572008705, 300, max_dist, var_1e709a6c59e3ec5d, 1);
      }
    }

    if(var_12232b932fba82de > self.var_b2d3b88f7c1d2404) {
      self.var_b2d3b88f7c1d2404 = min(self.var_b2d3b88f7c1d2404 + var_5950ad72c654d5c1, var_12232b932fba82de);
    } else if(var_12232b932fba82de < self.var_b2d3b88f7c1d2404) {
      self.var_b2d3b88f7c1d2404 = max(self.var_b2d3b88f7c1d2404 - var_7d1a27a574d80981, var_12232b932fba82de);
    }

    new_speed = math::remap(self.var_b2d3b88f7c1d2404, 0, 1, var_2f8186549fe62e97[0], var_2f8186549fe62e97[1]);
    new_speed *= self.var_4d4dba5080e52e89 ?? 1;
    self aisetdesiredspeed(new_speed);
    self aisettargetspeed(new_speed);

    if(function_b0443635804311af()) {
      print3d(self.origin + (0, 0, 200), "<dev string:x24>" + self.var_b2d3b88f7c1d2404 + "<dev string:x37>" + new_speed, (0.5, 0.7, 0.5), 1, 1.2);
    }

    waitframe();
  }
}

function function_e8a03612c9e074d2(asmname, statename, tostatename, params) {
  if(zombie_stun::is_stunned()) {
    return false;
  }

  if(self.var_59a67f4a2bd3b5f7 || self.var_9c344f8b4d3d4884 || utility::ent_flag("in_dash")) {
    return false;
  }

  var_2e0c1fcaf0f0dc69 = function_4d754e872ef76a60();
  var_d2a5c08c61e99d85 = namespace_c57c4bda2cd4484a::function_4ba53d85ae1fd91c();

  if(!isDefined(var_2e0c1fcaf0f0dc69) || !isalive(var_2e0c1fcaf0f0dc69)) {
    var_da1a210d7f9ab427 = self getpath(1);

    if(!isDefined(var_da1a210d7f9ab427) || var_da1a210d7f9ab427.size == 0) {
      return false;
    }

    var_825e1e9a99b0fa18 = var_da1a210d7f9ab427[0];
  } else {
    var_825e1e9a99b0fa18 = var_2e0c1fcaf0f0dc69.origin;
  }

  var_21294bf414bbd274 = vectorNormalize(var_825e1e9a99b0fa18 - self.origin);
  forward_dir = anglesToForward(self.angles);
  var_28f520279565e71e = vectordot(forward_dir, var_21294bf414bbd274);

  if(var_28f520279565e71e <= 0.4 && (var_d2a5c08c61e99d85 || !namespace_9772b0f07bd45dc3::function_43a5a5d8f21362b8())) {
    self.var_586e492099e32b94 = vectortoyaw(var_21294bf414bbd274);
    var_b2286f659fbdec5a = angleclamp180(self.var_586e492099e32b94 - self.angles[1]);
    self.var_e25c59ea6e574581 = var_b2286f659fbdec5a >= 0 ? 1 : -1;
    self.var_825e1e9a99b0fa18 = var_825e1e9a99b0fa18;
    return true;
  }

  return false;
}

function function_3ee0cd12cb1d87f2(asmname, statename, tostatename, params) {
  if(zombie_stun::is_stunned()) {
    self function_786bb6aa1b76c7ee("in_move_turn", 0);
    return;
  }

  if(self.var_59a67f4a2bd3b5f7 || self.var_9c344f8b4d3d4884 || utility::ent_flag("in_dash")) {
    self function_786bb6aa1b76c7ee("in_move_turn", 0);
    return;
  }

  var_646a11fe1666064c = self.var_e25c59ea6e574581 == 1 ? "left" : "right";
  self function_695b8e1b655c2796("move_turn", var_646a11fe1666064c);

  if(function_b0443635804311af()) {
    println("<dev string:x43>" + var_646a11fe1666064c + "<dev string:x5e>" + self.angles[1] + "<dev string:x65>" + self.var_586e492099e32b94);
  }

  animid = asm::asm_getanim(asmname, statename);

  if(animid != -1) {
    thread asm::asm_playanimstate(asmname, statename, params);
    thread function_490a0706b110aeff();
    return;
  }

  self function_786bb6aa1b76c7ee("in_move_turn", 0);
}

function private function_490a0706b110aeff() {
  self endon(#"death");
  self endon(#"move_turn_end");
  self endon(#"move_turn_orient_end");
  var_2e0c1fcaf0f0dc69 = function_4d754e872ef76a60();

  if(isDefined(var_2e0c1fcaf0f0dc69) && isalive(var_2e0c1fcaf0f0dc69)) {
    enemy_pos = var_2e0c1fcaf0f0dc69.origin;
  } else {
    enemy_pos = self.var_825e1e9a99b0fa18;
  }

  var_21294bf414bbd274 = vectorNormalize(enemy_pos - self.origin);
  forward_dir = anglesToForward(self.angles);
  var_28f520279565e71e = vectordot(forward_dir, var_21294bf414bbd274);
  var_e20edf33fe217723 = getdvarfloat(@ "hash_c1a064042f9e6767", 0.5);
  var_e231d533fe47a8dd = getdvarfloat(@ "hash_c1c352042fc48789", 0.8);
  var_29e02dab080043bc = self.turnrate;
  var_e8d42f92a7f9b715 = math::remap(var_28f520279565e71e, -1, 0.4, var_e231d533fe47a8dd, var_e20edf33fe217723);
  thread move_turn_orient_end(var_29e02dab080043bc);
  self waittill(#"hash_9661bf246d6cd509");
  var_b358c154706f7a7f = enemy_pos;

  while(true) {
    self.turnrate = var_e8d42f92a7f9b715;
    var_2e0c1fcaf0f0dc69 = function_4d754e872ef76a60();

    if(!isalive(var_2e0c1fcaf0f0dc69)) {
      target_pos = var_b358c154706f7a7f;
    } else {
      target_pos = var_2e0c1fcaf0f0dc69.origin;
    }

    target_yaw = vectortoyaw(target_pos - self.origin);
    var_b2286f659fbdec5a = angleclamp180(target_yaw - self.angles[1]);

    if(function_b0443635804311af()) {
      print3d(self.origin + (0, 0, 200), "<dev string:x73>" + target_yaw + "<dev string:x8a>" + var_b2286f659fbdec5a + "<dev string:x97>" + target_pos, (0.2, 0.8, 1), 1, 1.2);
      dist = distance(self.origin, target_pos);
      var_209713b4c3b299a8 = self.origin + anglesToForward((0, target_yaw, 0)) * dist;
      level thread debug::drawline(self.origin, var_209713b4c3b299a8, 0.5, (0, 0, 1));
    }

    self orientmode("face angle", target_yaw);
    var_b358c154706f7a7f = target_pos;
    waitframe();
  }
}

function private function_4d754e872ef76a60() {
  var_d2a5c08c61e99d85 = namespace_c57c4bda2cd4484a::function_4ba53d85ae1fd91c();
  return var_d2a5c08c61e99d85 ?? self.enemy;
}

function private move_turn_orient_end(var_29e02dab080043bc) {
  self endon(#"death");
  utility::waittill_any_in_array_or_timeout(["move_turn_end", "move_turn_orient_end"], 5);
  self.turnrate = var_29e02dab080043bc;
  self orientmode("face enemy");
}

function private function_34603a4d629f26c8(target) {
  var_ac81d876a4bc6d3b = 1000000;
  distance_to_target = clamp(distancesquared(self.origin, target.origin), 0, var_ac81d876a4bc6d3b);
  prediction_time = math::remap(distance_to_target, var_ac81d876a4bc6d3b, 0, getdvarfloat(@ "hash_15232c74dd3e5ed2", 0.1), getdvarfloat(@ "hash_14ff3674dd15fa18", 0.5));
  var_df9adb69b75ff5f3 = target getvelocity();

  if(function_b0443635804311af()) {
    println("<dev string:xa5>" + var_df9adb69b75ff5f3 + "<dev string:xc1>" + prediction_time);
  }

  return target.origin + var_df9adb69b75ff5f3 * prediction_time;
}

function private function_b0443635804311af() {
  return getdvarint(@ "hash_1fe0a6ca689647ad", 0) > 0;
}