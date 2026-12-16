/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1ec532eb6eacdf6f.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_3156272e8cb1d737;

function function_76eb282120e46bc6() {
  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_c430d655e960cdd4) {
    utility::add_fx("weyward_downed_attack_beam", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_c430d655e960cdd4);
  }

  function_be24e54f5f0026a7();
}

function function_c30fcfbe8423b180() {
  self.var_1b1b971af5d4da6f = [];
  self.var_8a9deea3bbabb237 = [];
  self.var_dbc00b9502a3c1b0 = [];
  thread function_735885cde63e532e();
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_92a9b86b0301214e = settings.var_12c5810a1f5cdf34 ?? 3000;
  self.var_45eddbd53ef4a2e2 = settings.var_64636e132ff8afaf ?? 3;
  self.var_a89a1c44c52f8c5c = settings.var_c3806012328f25a ?? 80;
  self.var_4422041c64521c1b = settings.var_a2686332b5984c78 ?? 100;
  self.var_9b604197c5bc9264 = settings.var_c8bbf37c55563917 ?? 60;
  self.var_47f909a7b135bd7b = settings.var_f429a2b25886e611 ?? 5;
  self.var_e46cf013bb2f61a4 = settings.var_37684f3c6312d46d ?? 20;
  self.var_2a034636f4fb6cf6 = settings.var_29732cdef33dcd1f ?? 50;
  self.var_6722e8daa105bc93 = settings.var_8bff086ae9d6868f ?? 1.5;
  self.var_3716ec8f6e2ec2d4 = settings.var_e409fd2f93d9a9c8 ?? 2;
  self.var_92a97f00257ba24b = settings.var_3f7bb2b88716e688 ?? 1;
  self.var_5e921636375a534d = settings.var_97d38efc1764065c ?? 10;
  self.var_28bce4e1acdd461b = settings.var_cbc6a67b23c0ceac ?? 0.4;
  self.var_72d983bca9be2681 = settings.var_fb9fe9b63e6e4a60 ?? 8;
  self.var_716ccecbcce893bf = settings.var_4d964924db8c59f0 ?? 0.3;
  self.var_bc1b4e49d3cdb40a = settings.var_5d55b28f119b3744 ?? 1;
}

function function_e96a54e85618b368(taskid, params) {
  assert(isalive(self) && isai(self));

  if(!isalive(self) || !isai(self)) {
    return anim.failure;
  }

  if(!getdvarint(@ "hash_b1364919978e2b70", self.var_bc1b4e49d3cdb40a)) {
    return anim.failure;
  }

  range = getdvarfloat(@ "hash_b74dfd879aeaa40", self.var_92a9b86b0301214e);
  enemies = self function_f017e352a29a57a1(self.origin, range, 0);
  var_a046ff9ae666e399 = 0;

  foreach(enemy in enemies) {
    if(!isPlayer(enemy) || !isalive(enemy)) {
      continue;
    }

    if(!enemy.inlaststand) {
      continue;
    }

    if(function_d2be69694ec7bdc7(enemy)) {
      continue;
    }

    if(function_6135c7dc95773a9d(enemy)) {
      var_a046ff9ae666e399 = 1;
    }
  }

  if(var_a046ff9ae666e399) {
    return anim.success;
  }

  return anim.failure;
}

function private function_d2be69694ec7bdc7(player) {
  foreach(var_82ea8e9c954842ad in self.var_1b1b971af5d4da6f) {
    if(isalive(var_82ea8e9c954842ad) && isDefined(var_82ea8e9c954842ad.var_cc3401c97ccbaf81) && var_82ea8e9c954842ad.var_cc3401c97ccbaf81 == player) {
      return true;
    }
  }

  if(isDefined(self.var_8a9deea3bbabb237)) {
    foreach(var_62535a3ae53ded43 in self.var_8a9deea3bbabb237) {
      if(var_62535a3ae53ded43 == player) {
        return true;
      }
    }
  }

  foreach(var_62535a3ae53ded43 in self.var_dbc00b9502a3c1b0) {
    if(var_62535a3ae53ded43 == player) {
      return true;
    }
  }

  return false;
}

function private function_6135c7dc95773a9d(target_player) {
  if(!isalive(target_player) || !target_player.inlaststand || function_d2be69694ec7bdc7(target_player) || utility::flag("playing_game_over_scene")) {
    return false;
  }

  self.var_dbc00b9502a3c1b0[self.var_dbc00b9502a3c1b0.size] = target_player;
  thread function_e3f4d5e5cda6c58f(target_player);
  return true;
}

function private function_e3f4d5e5cda6c58f(target_player) {
  function_3fde749fb7d52be5();
  spawn_pos = self.origin;
  var_82ea8e9c954842ad = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(function_b3988325430ce242("zombie_wither_downed"), spawn_pos, (0, 0, 0), self.team);

  while(!var_82ea8e9c954842ad && isalive(self) && isalive(target_player) && target_player.inlaststand) {
    zombies = arrayrandomize(getaiarray("team_two_hundred"));

    foreach(zombie in zombies) {
      if(!isalive(zombie) || issubstr(zombie.subclass, "zombie_weyward") || issubstr(zombie.subclass, "zombie_wither") || issubstr(zombie.subclass, "hvt")) {
        continue;
      }

      zombie.nocorpse = 1;
      zombie kill();
      waitframe();
      waitframe();
      break;
    }

    var_82ea8e9c954842ad = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(function_b3988325430ce242("zombie_wither_downed"), spawn_pos, (0, 0, 0), self.team);

    if(var_82ea8e9c954842ad) {
      break;
    }

    waitframe();
  }

  if(!var_82ea8e9c954842ad) {
    function_e5a23c51b07dfa2a(target_player);
    return;
  }

  var_82ea8e9c954842ad.var_cc3401c97ccbaf81 = target_player;
  var_82ea8e9c954842ad.var_58592ea89b5e7acf = self;
  callback::callback("on_summoned_by_weyward", {
    #ent: var_82ea8e9c954842ad
  });
  var_82ea8e9c954842ad.var_117de03607567274 = utility::spawn_tag_origin(self.origin);
  var_82ea8e9c954842ad thread utility::delete_on_death(var_82ea8e9c954842ad.var_117de03607567274);
  var_82ea8e9c954842ad linkTo(var_82ea8e9c954842ad.var_117de03607567274, "tag_origin");
  var_82ea8e9c954842ad.var_a7ed9e6e58df0ed8 = gettime();
  function_e5a23c51b07dfa2a(target_player);
  self.var_1b1b971af5d4da6f[self.var_1b1b971af5d4da6f.size] = var_82ea8e9c954842ad;
  thread function_9109c2d03ae9cdf9(var_82ea8e9c954842ad, target_player);
  var_82ea8e9c954842ad callback::add(#"on_ai_killed", &function_26cf60520af4f4e6, {
    #target_player: target_player, #var_82ea8e9c954842ad: var_82ea8e9c954842ad
  });

  if(function_bac4a6048348f708()) {
    println("<dev string:x24>" + target_player.origin + "<dev string:x59>" + self.var_1b1b971af5d4da6f.size);
  }
}

function private function_9109c2d03ae9cdf9(var_82ea8e9c954842ad, target_player) {
  self endon(#"death");
  var_82ea8e9c954842ad endon(#"death");
  var_e5bcedf0231124f = getdvarfloat(@ "hash_89bf806c1d771ed8", self.var_45eddbd53ef4a2e2);
  move_speed = getdvarfloat(@ "hash_333864ce2798d7f6", self.var_a89a1c44c52f8c5c);
  var_288ad4629bc4b29a = getdvarfloat(@ "hash_48198d13da514ac5", self.var_4422041c64521c1b);
  var_166d22af66fb94e5 = getdvarfloat(@ "hash_732e6933784d73e", self.var_e46cf013bb2f61a4);
  var_2c075fa23c46910f = getdvarfloat(@ "hash_ae6240df48aaab32", self.var_9b604197c5bc9264);
  var_48ee71281f56f926 = gettime();

  while(true) {
    current_time = gettime();
    dt = (current_time - var_48ee71281f56f926) / 1000;
    var_48ee71281f56f926 = current_time;

    if(dt <= 0) {
      waitframe();
      continue;
    }

    if(!isalive(target_player) || !target_player.inlaststand || utility::flag("playing_game_over_scene")) {
      function_813a05ad84ca2874(var_82ea8e9c954842ad);
      return;
    }

    if(target_player.var_996c0e8784d84c2c || !target_player isonground()) {
      waitframe();
      continue;
    }

    var_871334982abee979 = distance2d(var_82ea8e9c954842ad.var_117de03607567274.origin, target_player.origin);
    goal_pos = target_player.origin + (0, 0, function_52eb53b3bd27bcaf(target_player.origin, var_2c075fa23c46910f, getdvarfloat(@ "hash_7a7c9b578474cc31", self.var_47f909a7b135bd7b), var_871334982abee979, var_288ad4629bc4b29a));
    var_77c12d6d15e5d53 = var_82ea8e9c954842ad.var_117de03607567274.origin;
    var_ea40e0af76de736d = goal_pos - var_77c12d6d15e5d53;
    dist_to_target = length(var_ea40e0af76de736d);

    if(dist_to_target <= var_288ad4629bc4b29a) {
      break;
    }

    if(dist_to_target > 0.1) {
      var_bddee24531ffb6ca = clamp(var_871334982abee979 / var_288ad4629bc4b29a, 0.2, 1);
      var_e2d86ce3b03c987 = move_speed * var_bddee24531ffb6ca;
      movement = vectorNormalize(var_ea40e0af76de736d) * var_e2d86ce3b03c987 * dt;

      if(length(movement) > dist_to_target) {
        movement = var_ea40e0af76de736d;
      }

      new_pos = var_77c12d6d15e5d53 + movement;
      trace_contents = trace::create_contents(0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0);
      trace_result = trace::ray_trace(var_77c12d6d15e5d53, new_pos, undefined, trace_contents);

      if(trace_result["fraction"] < 1) {
        hit_pos = trace_result["position"];
        var_3cb607c143ecc1a3 = trace_result["normal"];

        if(isDefined(var_3cb607c143ecc1a3) && length(var_3cb607c143ecc1a3) > 0.1) {
          var_4b93e11d422da79d = vectordot(vectorNormalize(var_ea40e0af76de736d), var_3cb607c143ecc1a3);
          var_d01f6012f64776fb = vectorNormalize(var_ea40e0af76de736d) - var_3cb607c143ecc1a3 * var_4b93e11d422da79d;

          if(length(var_d01f6012f64776fb) > 0.1) {
            new_pos = var_77c12d6d15e5d53 + vectorNormalize(var_d01f6012f64776fb) * move_speed * dt;
          } else {
            new_pos = hit_pos + var_3cb607c143ecc1a3 * var_166d22af66fb94e5;
          }
        } else {
          new_pos = hit_pos;
        }
      }

      var_9b6964675145d117 = function_ca55e92444cf63a4(var_82ea8e9c954842ad, current_time) * dt;
      var_c818623cd33b9a99 = function_21bc6c6a38af9698(var_82ea8e9c954842ad, current_time) * dt;
      var_82ea8e9c954842ad.var_117de03607567274.origin = new_pos + var_9b6964675145d117 + var_c818623cd33b9a99;
    }

    if(dist_to_target > 1) {
      face_angles = vectortoangles(var_ea40e0af76de736d);
      var_82ea8e9c954842ad.var_117de03607567274.angles = (0, face_angles[1], 0);
    }

    if(function_bac4a6048348f708()) {
      line(var_77c12d6d15e5d53, goal_pos, (1, 0, 0.5));
      sphere(var_77c12d6d15e5d53, 10, (1, 0, 0.5));
      print3d(var_77c12d6d15e5d53 + (0, 0, 30), "<dev string:x63>" + int(dist_to_target), (1, 0, 0.5), 0.5, 0.5);
    }

    waitframe();
  }

  function_5ad6e7ba0e1c2af8(var_82ea8e9c954842ad, target_player);
}

function private function_5ad6e7ba0e1c2af8(var_82ea8e9c954842ad, target_player) {
  self endon(#"death");
  var_82ea8e9c954842ad endon(#"death");
  var_85211343c05760d1 = getdvarfloat(@ "hash_30603f15a9b7893c", self.var_2a034636f4fb6cf6);
  var_2c075fa23c46910f = getdvarfloat(@ "hash_ae6240df48aaab32", self.var_9b604197c5bc9264);
  var_257ab213c2877b8c = getdvarfloat(@ "hash_7a7c9b578474cc31", self.var_47f909a7b135bd7b);
  var_c44874964e91cebe = getdvarfloat(@ "hash_46a2b29ed22ab539", self.var_6722e8daa105bc93);
  var_166d22af66fb94e5 = getdvarfloat(@ "hash_732e6933784d73e", self.var_e46cf013bb2f61a4);
  var_f3078b7d276da46b = getdvarfloat(@ "hash_6c84106fddc5100a", self.var_3716ec8f6e2ec2d4);
  var_d7e801761ef98609 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_c430d655e960cdd4;

  if(isDefined(var_d7e801761ef98609)) {
    var_82ea8e9c954842ad.var_50534737a43dd716 = playfxontagsbetweenclients(utility::getfx("weyward_downed_attack_beam"), var_82ea8e9c954842ad, "j_skull_jaw", target_player, "j_mainroot");
    var_82ea8e9c954842ad utility::function_7c10ea82c1e305b8("eyes", "on");
    var_82ea8e9c954842ad thread utility::delete_on_death(var_82ea8e9c954842ad.var_50534737a43dd716);
    target_player utility::callsharedfunc(#"fullscreenfx", #"hash_382df7654f0561bd", {
      #postfxbundlename: self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4ef7e184952de7dc
    });
  }

  var_369a76b86c78d261 = target_player.var_6d6cabc3ea455c9b ?? 1;
  target_player.var_6d6cabc3ea455c9b = var_f3078b7d276da46b;
  var_82ea8e9c954842ad.var_4707684c913806ff = var_369a76b86c78d261;
  var_82ea8e9c954842ad.var_87f4d765d3a39467 = 1;
  target_player notify(#"hash_cf5205c433f5bc80", var_82ea8e9c954842ad);

  if(function_bac4a6048348f708()) {
    println("<dev string:x6a>" + var_f3078b7d276da46b);
  }

  var_48ee71281f56f926 = gettime();

  while(true) {
    current_time = gettime();
    dt = (current_time - var_48ee71281f56f926) / 1000;
    var_48ee71281f56f926 = current_time;

    if(dt <= 0) {
      waitframe();
      continue;
    }

    if(!isalive(target_player) || !target_player.inlaststand) {
      function_f382a9a4d9b47401(var_82ea8e9c954842ad);
      function_813a05ad84ca2874(var_82ea8e9c954842ad);
      return;
    }

    if(target_player.var_996c0e8784d84c2c || !target_player isonground()) {
      waitframe();
      continue;
    }

    var_871334982abee979 = distance2d(var_82ea8e9c954842ad.var_117de03607567274.origin, target_player.origin);
    var_aaf4b9c50ac5393c = target_player.origin + anglesToForward(target_player.angles) * var_85211343c05760d1 / 2;
    var_152521c0936421f6 = function_52eb53b3bd27bcaf(var_aaf4b9c50ac5393c, var_2c075fa23c46910f, var_257ab213c2877b8c, var_871334982abee979, var_85211343c05760d1);
    goal_pos = var_aaf4b9c50ac5393c + (0, 0, var_152521c0936421f6);
    var_77c12d6d15e5d53 = var_82ea8e9c954842ad.var_117de03607567274.origin;
    var_d400165710de8af = goal_pos - var_77c12d6d15e5d53;
    var_bc49bdf2afb2cba8 = length(var_d400165710de8af);

    if(var_bc49bdf2afb2cba8 < 40) {
      var_d400165710de8af = (0, 0, 0);
    }

    var_424b4352e9bc81d6 = clamp(var_c44874964e91cebe * dt, 0, 0.5);
    movement = var_d400165710de8af * var_424b4352e9bc81d6;
    new_pos = var_77c12d6d15e5d53 + movement;
    trace_contents = trace::create_contents(0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0);
    trace_result = trace::ray_trace(var_77c12d6d15e5d53, new_pos, undefined, trace_contents);

    if(trace_result["fraction"] < 1) {
      var_3cb607c143ecc1a3 = trace_result["normal"];

      if(isDefined(var_3cb607c143ecc1a3) && length(var_3cb607c143ecc1a3) > 0.1) {
        var_4b93e11d422da79d = vectordot(vectorNormalize(var_d400165710de8af), var_3cb607c143ecc1a3);
        var_d01f6012f64776fb = vectorNormalize(var_d400165710de8af) - var_3cb607c143ecc1a3 * var_4b93e11d422da79d;

        if(length(var_d01f6012f64776fb) > 0.1) {
          new_pos = var_77c12d6d15e5d53 + vectorNormalize(var_d01f6012f64776fb) * length(movement);
        } else {
          new_pos = trace_result["position"] + var_3cb607c143ecc1a3 * var_166d22af66fb94e5;
        }
      }
    }

    var_9b6964675145d117 = function_ca55e92444cf63a4(var_82ea8e9c954842ad, current_time) * dt;
    var_c818623cd33b9a99 = function_21bc6c6a38af9698(var_82ea8e9c954842ad, current_time) * dt;
    var_82ea8e9c954842ad.var_117de03607567274.origin = new_pos + var_9b6964675145d117 + var_c818623cd33b9a99;
    var_a25c34876e5bb299 = target_player.origin - var_82ea8e9c954842ad.var_117de03607567274.origin;

    if(length(var_a25c34876e5bb299) > 0.1) {
      face_angles = vectortoangles(var_a25c34876e5bb299);
      var_82ea8e9c954842ad.var_117de03607567274.angles = (0, face_angles[1], 0);
    }

    if(function_bac4a6048348f708()) {
      line(var_82ea8e9c954842ad.var_117de03607567274.origin, target_player.origin, (1, 0, 0));
      print3d(var_82ea8e9c954842ad.var_117de03607567274.origin + (0, 0, 40), "<dev string:xa8>" + var_f3078b7d276da46b + "<dev string:xb3>" + int(var_bc49bdf2afb2cba8), (1, 0, 0), 0.8, 0.5);
    }

    waitframe();
  }
}

function private function_26cf60520af4f4e6(params, var_82a9e1b3da572654) {
  var_82ea8e9c954842ad = var_82a9e1b3da572654.var_82ea8e9c954842ad;
  target_player = var_82a9e1b3da572654.target_player;
  var_9ce8f85a9f227a89 = var_82ea8e9c954842ad.var_58592ea89b5e7acf;
  var_9ce8f85a9f227a89 function_f382a9a4d9b47401(var_82ea8e9c954842ad);

  if(isDefined(var_82ea8e9c954842ad.var_117de03607567274)) {
    var_82ea8e9c954842ad.var_117de03607567274 delete();
  }

  var_9ce8f85a9f227a89 function_3fde749fb7d52be5();

  if(var_9ce8f85a9f227a89 function_bac4a6048348f708()) {
    println("<dev string:xb7>" + var_9ce8f85a9f227a89.var_1b1b971af5d4da6f.size);
  }

  if(isalive(target_player) && target_player.inlaststand) {
    var_9ce8f85a9f227a89.var_8a9deea3bbabb237[var_9ce8f85a9f227a89.var_8a9deea3bbabb237.size] = target_player;
    respawn_delay = getdvarfloat(@ "hash_1360df24df75348f", var_9ce8f85a9f227a89.var_92a97f00257ba24b);
    wait respawn_delay;
    var_9ce8f85a9f227a89 function_26da7a50e4348ea5(target_player);

    if(isalive(var_9ce8f85a9f227a89) && isalive(target_player) && target_player.inlaststand) {
      var_9ce8f85a9f227a89 function_6135c7dc95773a9d(target_player);

      if(var_9ce8f85a9f227a89 function_bac4a6048348f708()) {
        println("<dev string:xe1>");
      }
    }
  }
}

function private function_813a05ad84ca2874(var_82ea8e9c954842ad) {
  if(!isalive(var_82ea8e9c954842ad)) {
    return;
  }

  function_f382a9a4d9b47401(var_82ea8e9c954842ad);

  if(isDefined(var_82ea8e9c954842ad.var_50534737a43dd716)) {
    var_82ea8e9c954842ad.var_50534737a43dd716 delete();
  }

  if(isDefined(var_82ea8e9c954842ad.var_117de03607567274)) {
    var_82ea8e9c954842ad unlink();
    var_82ea8e9c954842ad.var_117de03607567274 delete();
  }

  var_82ea8e9c954842ad.forceannihilate = 1;
  var_82ea8e9c954842ad kill(self.origin, self);
}

function private function_f382a9a4d9b47401(var_82ea8e9c954842ad) {
  if(!var_82ea8e9c954842ad.var_87f4d765d3a39467 || !(isDefined(var_82ea8e9c954842ad.var_cc3401c97ccbaf81) && isDefined(var_82ea8e9c954842ad.var_4707684c913806ff))) {
    return;
  }

  var_82ea8e9c954842ad.var_87f4d765d3a39467 = 0;
  target = var_82ea8e9c954842ad.var_cc3401c97ccbaf81;

  if(!isDefined(target)) {
    return;
  }

  target.var_6d6cabc3ea455c9b = var_82ea8e9c954842ad.var_4707684c913806ff;
  var_82ea8e9c954842ad.var_4707684c913806ff = undefined;
  target utility::callsharedfunc(#"fullscreenfx", #"hash_494b07757cd511a5", {
    #postfxbundlename: self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4ef7e184952de7dc
  });
}

function private function_735885cde63e532e() {
  self waittill(#"death");

  foreach(var_82ea8e9c954842ad in self.var_1b1b971af5d4da6f) {
    if(isalive(var_82ea8e9c954842ad)) {
      function_f382a9a4d9b47401(var_82ea8e9c954842ad);

      if(isDefined(var_82ea8e9c954842ad.var_50534737a43dd716)) {
        var_82ea8e9c954842ad.var_50534737a43dd716 delete();
      }

      if(isDefined(var_82ea8e9c954842ad.var_117de03607567274)) {
        var_82ea8e9c954842ad unlink();
        var_82ea8e9c954842ad.var_117de03607567274 delete();
      }

      var_82ea8e9c954842ad.forceannihilate = 1;
      var_82ea8e9c954842ad kill(self.origin, self);
    }
  }

  self.var_1b1b971af5d4da6f = [];
  self.var_dbc00b9502a3c1b0 = [];
}

function private function_3fde749fb7d52be5() {
  self.var_1b1b971af5d4da6f = function_46f9072493651dc9(self.var_1b1b971af5d4da6f);
}

function private function_26da7a50e4348ea5(player) {
  filtered = [];

  foreach(p in self.var_8a9deea3bbabb237) {
    if(isDefined(p) && p != player) {
      filtered[filtered.size] = p;
    }
  }

  self.var_8a9deea3bbabb237 = filtered;
}

function private function_e5a23c51b07dfa2a(player) {
  filtered = [];

  foreach(p in self.var_dbc00b9502a3c1b0) {
    if(isDefined(p) && p != player) {
      filtered[filtered.size] = p;
    }
  }

  self.var_dbc00b9502a3c1b0 = filtered;
}

function private function_ca55e92444cf63a4(var_82ea8e9c954842ad, current_time) {
  var_c0aeb8a1d574589a = getdvarfloat(@ "hash_252c27b31327c53b", self.var_5e921636375a534d);
  var_ff43c7a4095b1666 = getdvarfloat(@ "hash_82f3441657c44e6d", self.var_28bce4e1acdd461b);
  time_s = (current_time - var_82ea8e9c954842ad.var_a7ed9e6e58df0ed8) / 1000;
  var_867abd4486f03443 = time_s * var_ff43c7a4095b1666 * 360;
  return (sin(var_867abd4486f03443) * var_c0aeb8a1d574589a, cos(var_867abd4486f03443 * 1.3) * var_c0aeb8a1d574589a * 0.7, 0);
}

function private function_21bc6c6a38af9698(var_82ea8e9c954842ad, current_time) {
  var_d01c4288a5cfc760 = getdvarfloat(@ "hash_30a37fb75e98ed2f", self.var_72d983bca9be2681);
  var_fc8a9fde36f240f0 = getdvarfloat(@ "hash_cb3c40d0c8b1ac31", self.var_716ccecbcce893bf);
  time_s = (current_time - var_82ea8e9c954842ad.var_a7ed9e6e58df0ed8) / 1000;
  var_32592ae204e65ab5 = time_s * var_fc8a9fde36f240f0 * 360;
  return (0, 0, sin(var_32592ae204e65ab5) * var_d01c4288a5cfc760);
}

function private function_52eb53b3bd27bcaf(player_origin, var_2557c013c261529e, var_257ab213c2877b8c, var_9612e55d981ec3c6, var_281cdbe6926d1374) {
  var_d4b5957510dbdf47 = clamp(var_9612e55d981ec3c6 / var_281cdbe6926d1374, 0, 1);
  desired_height = var_257ab213c2877b8c + (var_2557c013c261529e - var_257ab213c2877b8c) * var_d4b5957510dbdf47;
  trace_start = player_origin + (0, 0, 5);
  trace_end = player_origin + (0, 0, desired_height + 30);
  trace_contents = trace::create_contents(0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0);
  trace_result = trace::ray_trace(trace_start, trace_end, undefined, trace_contents);

  if(trace_result["fraction"] < 1) {
    var_e50b23fef5e95df1 = (desired_height + 25) * trace_result["fraction"];
    return clamp(var_e50b23fef5e95df1, var_257ab213c2877b8c, desired_height);
  }

  return desired_height;
}

function private function_be24e54f5f0026a7() {
  devgui::function_9082edeb5db93280("<dev string:x11b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x142>", "<dev string:x156>", &function_149be93133115b18);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x172>", "<dev string:x186>", &function_6912f294bfb6ec09);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1a8>", "<dev string:x1bc>", &function_c82b7584d5d0e793);
  devgui::function_77df7fe7dd273e10();
}

function private function_149be93133115b18(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x1df>");

  if(isDefined(var_e6691189e2b9db57)) {
    target = undefined;

    foreach(player in level.players) {
      if(isalive(player) && player.inlaststand) {
        target = player;
        break;
      }
    }

    if(isDefined(target)) {
      var_e6691189e2b9db57 function_6135c7dc95773a9d(target);
      return;
    }

    println("<dev string:x1ee>");
  }
}

function private function_6912f294bfb6ec09(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x1df>");

  if(isDefined(var_e6691189e2b9db57)) {
    foreach(var_82ea8e9c954842ad in var_e6691189e2b9db57.var_1b1b971af5d4da6f) {
      if(isalive(var_82ea8e9c954842ad)) {
        if(isDefined(var_82ea8e9c954842ad.var_50534737a43dd716)) {
          var_82ea8e9c954842ad.var_50534737a43dd716 delete();
        }

        if(isDefined(var_82ea8e9c954842ad.var_117de03607567274)) {
          var_82ea8e9c954842ad unlink();
          var_82ea8e9c954842ad.var_117de03607567274 delete();
        }

        var_82ea8e9c954842ad.forceannihilate = 1;
        var_82ea8e9c954842ad kill(var_e6691189e2b9db57.origin, var_e6691189e2b9db57);
      }
    }

    var_e6691189e2b9db57.var_1b1b971af5d4da6f = [];
  }
}

function private function_c82b7584d5d0e793(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x220>", @ "hash_2625f90605270362");
}

function private function_bac4a6048348f708() {
  return getdvarint(@ "hash_2625f90605270362", 0) > 0;
}

# /