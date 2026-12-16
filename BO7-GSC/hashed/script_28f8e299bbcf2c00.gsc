/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_28f8e299bbcf2c00.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_2de83d6261680959;
#using script_4fb7a9021a570c8a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_6d4c5bf7d72d6d4a;
#using script_79edb4ed1f52fb62;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_ad1e70308dadf7a4;

function function_68c6c5770986c491() {
  level thread function_e0d2a290c5c88282();
}

function function_bd79dd77d67ed20d() {
  self.vantagepoint = "south";
  self.var_3c6d3b81b669f09a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3c6d3b81b669f09a;
  self.var_f761d812657bbe64 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f761d812657bbe64;
  self.var_811a1d3d27b1c649 = 3;
  thread function_ef981ded6246e2de();
}

function function_bb84a2a1a383f923(var_1100670fcdac8a7b, var_a726d52b0c649611, var_9c57ff34f26d4dc1, var_820c1890e6000d43) {
  self.vantagepoints = [];
  self.vantagepoints["south"] = var_1100670fcdac8a7b;
  self.vantagepoints["west"] = var_a726d52b0c649611;
  self.vantagepoints["north"] = var_9c57ff34f26d4dc1;
  self.vantagepoints["east"] = var_820c1890e6000d43;
}

function function_4a1cbc8699d71a69() {
  self.vantagepoint = undefined;
  self notify(#"hash_705715d52635e990");
}

function function_9e1aff0dd982c8dc(var_8b6823e8677d5878, tetherradius) {
  self.var_d7c8b7472cb3ba0e = {
    #tetherradius: tetherradius, #var_8b6823e8677d5878: var_8b6823e8677d5878
  };
}

function function_9bd74d854992fd6c(phase) {
  self.var_811a1d3d27b1c649 = phase;
}

function private function_ef981ded6246e2de() {
  self notify(#"hash_c5c1b30ba5a8e4f7");
  self endon(#"hash_c5c1b30ba5a8e4f7");
  self endon(#"death");
  self endon(#"hash_705715d52635e990");
  var_d938ff4d7f6235da = 300;
  var_3f304b11c044ec0e = 1;

  while(true) {
    var_5d5abe75bec85d38 = utility::waittill_any_return("move_right_start", "move_left_start", "move_fly_over");
    self function_786bb6aa1b76c7ee("in_idle_waiting_for_action", 1);
    waitmsg = utility::waittill_any_in_array_or_timeout(["armor_break_start", "hibernation_start", "idle_loop_end"], 2);

    if(waitmsg == "idle_loop_end") {
      self.var_fbd2b9707b5bd16f = 1;

      switch (var_5d5abe75bec85d38) {
        case #"hash_aaeaba9170006d5a":
          self.var_7bd8c0a747b9f670 = "right";
          function_a265cb2399b739ab(self.var_7bd8c0a747b9f670);
          break;
        case #"hash_55999c09b768f5db":
          self.var_7bd8c0a747b9f670 = "left";
          function_a265cb2399b739ab(self.var_7bd8c0a747b9f670);
          break;
        case #"hash_ecf2d71cb3d1a4e9":
          self.var_7bd8c0a747b9f670 = "opposite";
          self.var_ccfda1adf717360 = 1;
          function_a265cb2399b739ab(self.var_7bd8c0a747b9f670, 1);
          var_5e3f37d759772fd1 = self.var_aaa137c3d26e323e >= self.var_811a1d3d27b1c649;

          if(!var_5e3f37d759772fd1) {
            var_ccb08dfa08540bad = namespace_e32f30a543f3334::function_2b5399eb48fff418();
            thread function_e5ec995acbf9b215();
          } else {
            thread namespace_3333f15122a725d8::function_e17d8c0df80cd369();
          }

          thread function_fd87253eccd082bd();
          break;
      }

      asm::function_7256f5ba459c840b("move_in");
      self function_786bb6aa1b76c7ee("in_idle_waiting_for_action", 0);
      utility::waittill_notify_or_timeout("diana_move_end", 25);

      if(var_5d5abe75bec85d38 == "move_fly_over" && self.var_880d535ffe6db36f) {
        if(!var_5e3f37d759772fd1) {
          namespace_e32f30a543f3334::function_475ea39f2ec29a34(var_ccb08dfa08540bad);
        }

        wait var_3f304b11c044ec0e;
        var_515c41c5c6d82d34 = anglesToForward(self.var_880d535ffe6db36f.angles) * -2000;
        var_515c41c5c6d82d34 = self.var_880d535ffe6db36f.origin + var_515c41c5c6d82d34 + (0, 0, -2000);
        self forceteleport(var_515c41c5c6d82d34, self.var_880d535ffe6db36f.angles, 40000);
        function_eb8ac6f0093f942f(self.var_880d535ffe6db36f.origin, self.var_880d535ffe6db36f.angles);
        thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("intro_finish", "intro_finish", var_515c41c5c6d82d34, self.var_880d535ffe6db36f.angles, "spawn_animating");
        utility::waittill_notify_or_timeout("intro_finished", 4.5);
        self notify(#"move_fly_over_complete");
      }

      self.var_ccfda1adf717360 = undefined;
      self.var_fbd2b9707b5bd16f = undefined;

      if(self.var_880d535ffe6db36f) {
        self forceteleport(self.var_880d535ffe6db36f.origin, self.var_880d535ffe6db36f.angles, var_d938ff4d7f6235da);
        self.var_880d535ffe6db36f = undefined;
      }

      if(self.var_7bd8c0a747b9f670 == "opposite") {
        if(self.var_f9e48b7ff2c39654.size + 1 > 6) {
          self.var_f9e48b7ff2c39654[self.var_f9e48b7ff2c39654.size - 1] = undefined;
        }

        self.var_f9e48b7ff2c39654 = arraycombine(["move_fly_over"], self.var_f9e48b7ff2c39654);
        self.var_fc5df94b84690417 = gettime();
      } else if(self.var_7bd8c0a747b9f670 == "left" || self.var_7bd8c0a747b9f670 == "right") {
        self.var_8fad37f51430ed9d = gettime();

        if(self.var_f9e48b7ff2c39654.size + 1 > 6) {
          self.var_f9e48b7ff2c39654[self.var_f9e48b7ff2c39654.size - 1] = undefined;
        }

        self.var_f9e48b7ff2c39654 = arraycombine(["move_left_or_right"], self.var_f9e48b7ff2c39654);
      }

      self.var_7bd8c0a747b9f670 = undefined;
      continue;
    }

    self function_786bb6aa1b76c7ee("in_idle_waiting_for_action", 0);
  }
}

function private function_a265cb2399b739ab(direction, var_c09dc5cc752647b5) {
  params = {
    #var_315c3f93aa18970f: self.vantagepoint
  };

  switch (self.vantagepoint) {
    case #"hash_fbd39e4f5634905a":
      switch (direction) {
        case #"hash_96815ce4f2a3dbc5":
          self.vantagepoint = "east";
          break;
        case #"hash_c9b3133a17a3b2d0":
          self.vantagepoint = "west";
          break;
        case #"hash_5e8d04fc8bad0698":
          self.vantagepoint = "north";
          break;
      }

      break;
    case #"hash_a1e9b77432f55b0e":
      switch (direction) {
        case #"hash_96815ce4f2a3dbc5":
          self.vantagepoint = "south";
          break;
        case #"hash_c9b3133a17a3b2d0":
          self.vantagepoint = "north";
          break;
        case #"hash_5e8d04fc8bad0698":
          self.vantagepoint = "east";
          break;
      }

      break;
    case #"hash_b9ff0a9f617355e4":
      switch (direction) {
        case #"hash_96815ce4f2a3dbc5":
          self.vantagepoint = "west";
          break;
        case #"hash_c9b3133a17a3b2d0":
          self.vantagepoint = "east";
          break;
        case #"hash_5e8d04fc8bad0698":
          self.vantagepoint = "south";
          break;
      }

      break;
    case #"hash_22ce3b03c1e51a9c":
      switch (direction) {
        case #"hash_96815ce4f2a3dbc5":
          self.vantagepoint = "north";
          break;
        case #"hash_c9b3133a17a3b2d0":
          self.vantagepoint = "south";
          break;
        case #"hash_5e8d04fc8bad0698":
          self.vantagepoint = "west";
          break;
      }

      break;
  }

  if(var_c09dc5cc752647b5) {
    var_f8a9c64333a5d723 = namespace_c88bf786cf91c1f0::function_f84be701d1a07953();

    if(var_f8a9c64333a5d723) {
      var_ad783f494bb96041 = self.vantagepoint;

      foreach(var_315c3f93aa18970f in getarraykeys(self.vantagepoints)) {
        if(distance2dsquared(var_f8a9c64333a5d723.origin, self.vantagepoints[var_315c3f93aa18970f].origin) < distance2dsquared(var_f8a9c64333a5d723.origin, self.vantagepoints[var_ad783f494bb96041].origin)) {
          var_ad783f494bb96041 = var_315c3f93aa18970f;
        }
      }

      self.vantagepoint = var_ad783f494bb96041;
    }
  }

  params.var_dc86ce9c653750f0 = self.vantagepoint;

  if(!params.var_dc86ce9c653750f0) {
    params.var_dc86ce9c653750f0 = "north";
  }

  callback::callback("on_vantage_point_changed", params);
}

function private function_eb8ac6f0093f942f(var_df857b4fa05c54d7, var_76728da757005237) {
  traversalattributes = {};
  traversalattributes.startpos = self.origin;
  traversalattributes.endpos = var_df857b4fa05c54d7;
  traversalattributes.angles = var_76728da757005237;

  if(traversalattributes.startpos && traversalattributes.endpos && traversalattributes.angles) {
    self settraversalattributes(traversalattributes.startpos, traversalattributes.endpos, traversalattributes.angles, traversalattributes.endpos);
  }
}

function private function_e5ec995acbf9b215() {
  self notify(#"hash_253f8fa1b3db6e44");
  self endon(#"hash_253f8fa1b3db6e44");
  self endon(#"death");
  self endon(#"hash_b26f77ed4233043");
  namespace_e32f30a543f3334::function_475ea39f2ec29a34(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_421df2ceee70ef75);

  while(true) {
    self waittill(#"hash_7637960e2edabf26");
    targets = function_51fa5f90bc674f51();

    foreach(target in targets) {
      thread namespace_e32f30a543f3334::function_f3b26a38f5cd3a75(target, 0, 1);
      wait 0.2;
    }
  }
}

function private function_fd87253eccd082bd() {
  self notify(#"hash_b4b001e1a1c5dcc0");
  self endon(#"hash_b4b001e1a1c5dcc0");
  self endon(#"death");
  self endon(#"hash_b26f77ed4233043");
  namespace_146a55a1d6991dbf::function_258cc64099d507fc(arrayrandomize(["lower_torso_left", "upper_torso_right"]));
  utility::waittill_notify_or_timeout("move_fly_over_complete", 30.5);
  namespace_146a55a1d6991dbf::function_7be0540f93d9f77f();
}

function private function_51fa5f90bc674f51() {
  var_37978fcff137b2fb = 7;
  var_e0990bde390f1dcf = 3;
  potentialtargets = self.var_8f07f1045f74e12e ?? level.players;
  potentialtargets = function_5713d46873b29625(potentialtargets);
  targets = [];

  for(i = 0; i < var_e0990bde390f1dcf; i++) {
    if(potentialtargets.size > 0) {
      player = utility::array_random(potentialtargets);

      if(player) {
        player.var_9a779dfaf473e1ef = undefined;
        targets[targets.size] = player;
        potentialtargets = arrayremove(potentialtargets, player);
      }

      continue;
    }

    player = utility::array_random(self.var_c15224f047a275e5 ?? level.players);

    if(player) {
      player.var_9a779dfaf473e1ef = 1;
      targets[targets.size] = player;
    }
  }

  for(i = 0; i < var_e0990bde390f1dcf; i++) {
    if(!self.var_6e49f7b694f29bf1 || self.var_6e49f7b694f29bf1.size == 0 || targets[i].var_9a779dfaf473e1ef || !arraycontains(self.var_6e49f7b694f29bf1, targets[i])) {
      player = targets[i];

      if(!player) {
        continue;
      }

      for(attempt = 0; attempt < var_37978fcff137b2fb; attempt++) {
        randomoffset = utility::getrandompointincircle(player.origin, 500);
        navpoint = getclosestpointonnavmesh(randomoffset);

        if(!navpoint) {
          continue;
        }

        if(self.var_d7c8b7472cb3ba0e && distance2dsquared(navpoint, self.var_d7c8b7472cb3ba0e.var_8b6823e8677d5878) > squared(self.var_d7c8b7472cb3ba0e.tetherradius)) {
          continue;
        }

        break;
      }

      if(navpoint) {
        targets[i] = {
          #origin: navpoint
        };
      }
    }
  }

  return targets;
}

function function_6b33e7f9e69db05c(taskid, params) {
  if(!self.vantagepoint || !self.vantagepoints) {
    return anim.failure;
  }

  switch (self.vantagepoint) {
    case #"hash_fbd39e4f5634905a":
      var_648f6574737ff60 = "west";
      var_4cfe232b6e6f37a1 = "east";
      break;
    case #"hash_a1e9b77432f55b0e":
      var_648f6574737ff60 = "north";
      var_4cfe232b6e6f37a1 = "south";
      break;
    case #"hash_b9ff0a9f617355e4":
      var_648f6574737ff60 = "east";
      var_4cfe232b6e6f37a1 = "west";
      break;
    case #"hash_22ce3b03c1e51a9c":
      var_648f6574737ff60 = "south";
      var_4cfe232b6e6f37a1 = "north";
      break;
    default:
      return anim.failure;
  }

  var_da60a8c3675aae43 = self.vantagepoints[var_648f6574737ff60];
  var_b674d9c6fd1ae2ec = self.vantagepoints[var_4cfe232b6e6f37a1];

  if(!var_da60a8c3675aae43 || !var_b674d9c6fd1ae2ec) {
    return anim.failure;
  }

  var_a9264de239b9bf2e = function_ca2c5a2c060a42fb(var_da60a8c3675aae43.origin);
  var_1a8cf3438dec4d9d = function_ca2c5a2c060a42fb(var_b674d9c6fd1ae2ec.origin);

  if(var_a9264de239b9bf2e > var_1a8cf3438dec4d9d) {
    self notify(#"move_left_start");
  } else if(var_1a8cf3438dec4d9d > var_a9264de239b9bf2e) {
    self notify(#"move_right_start");
  } else if(randomint(2)) {
    self notify(#"move_left_start");
  } else {
    self notify(#"move_right_start");
  }

  return anim.success;
}

function private function_ca2c5a2c060a42fb(traceorigin) {
  var_74255aae70d92f57 = 0;

  foreach(player in level.players) {
    if(!isalive(player) || player.ignoreme && !player.var_f468cf5c9e75db1 || player.notarget || player.var_1136ead1ffb2b240 || player getthreatbiasgroup() == "ignored_by_zombies" || player.inlaststand || player.sessionstate != "playing") {
      continue;
    }

    result = trace::ray_trace(traceorigin, player getEye(), [self, player], trace::create_world_contents());

    if(result["fraction"] == 1) {
      var_74255aae70d92f57++;
    }
  }

  return var_74255aae70d92f57;
}

function function_9a8a210f3bc285e9(taskid, params) {
  if(!self.var_6e49f7b694f29bf1 || self.var_6e49f7b694f29bf1.size == 0) {
    return 1;
  }

  var_c1969725dc7e6086 = gettime() - (self.var_8fad37f51430ed9d ?? 0);
  var_68111c688f4f153b = clamp(math::remap(var_c1969725dc7e6086, 0, utility::function_4b74c15943231980(self.var_3c6d3b81b669f09a), 0, 1), 0, 1);
  return var_68111c688f4f153b;
}

function function_45950a19ede544a3(taskid, params) {
  var_4634c2e718a565a1 = 0;

  foreach(var_2bdea747682d42f1 in self.var_f9e48b7ff2c39654) {
    if(var_2bdea747682d42f1 == "move_left_or_right") {
      var_4634c2e718a565a1++;
    }
  }

  var_9a48b1aac439ed1d = clamp(math::remap(var_4634c2e718a565a1, 3, 0, 0, 1), 0, 1);
  return var_9a48b1aac439ed1d;
}

function function_83e525487564462d(taskid, params) {
  return self.var_aaa137c3d26e323e >= 2;
}

function function_f9e38c6ac25d9e73(taskid, params) {
  if(!self.var_6e49f7b694f29bf1 || self.var_6e49f7b694f29bf1.size == 0 || !self.var_8f07f1045f74e12e || self.var_8f07f1045f74e12e.size == 0) {
    return 1;
  }

  var_4a5ac6b64aada926 = gettime() - (self.var_fc5df94b84690417 ?? 0);
  var_68111c688f4f153b = clamp(math::remap(var_4a5ac6b64aada926, 0, utility::function_4b74c15943231980(self.var_f761d812657bbe64), 0, 1), 0, 1);
  return var_68111c688f4f153b;
}

function function_db31e403339a5e63(taskid, params) {
  if(self.var_f9e48b7ff2c39654.size > 0 && self.var_aaa137c3d26e323e >= self.var_811a1d3d27b1c649 && (self.var_f9e48b7ff2c39654[0] == "move_fly_over" || self.var_f9e48b7ff2c39654[0] == "move_left_or_right")) {
    return 0;
  }

  if(!self.var_6e49f7b694f29bf1 || self.var_6e49f7b694f29bf1.size == 0) {
    return 1;
  }

  var_56a310a82f469905 = 0;

  foreach(var_2bdea747682d42f1 in self.var_f9e48b7ff2c39654) {
    if(var_2bdea747682d42f1 == "move_fly_over") {
      var_56a310a82f469905++;
    }
  }

  var_9a48b1aac439ed1d = clamp(math::remap(var_56a310a82f469905, 3, 0, 0, 1), 0, 1);
  return var_9a48b1aac439ed1d;
}

function function_e0d2a290c5c88282() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3b>", "<dev string:x46>", &move_right);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x51>", "<dev string:x5b>", &move_left);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x65>", "<dev string:x73>", &move_fly_over);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x81>", "<dev string:x98>", &function_e44c58276749cdc9);
  devgui::function_77df7fe7dd273e10();
  level thread function_701471ce41d07f01();
}

function move_right(params) {
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xaf>");

  if(isDefined(var_50ae732bcc047b35)) {
    var_50ae732bcc047b35 notify(#"move_right_start");
  }
}

function move_left(params) {
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xaf>");

  if(isDefined(var_50ae732bcc047b35)) {
    var_50ae732bcc047b35 notify(#"move_left_start");
  }
}

function move_fly_over(params) {
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xaf>");

  if(isDefined(var_50ae732bcc047b35)) {
    var_50ae732bcc047b35 notify(#"move_fly_over");
  }
}

function function_e44c58276749cdc9() {
  currentval = getdvarint(@ "hash_dff3a02d642f27fe", 0);
  setDvar(@ "hash_dff3a02d642f27fe", currentval ? 0 : 1);
}

function private function_701471ce41d07f01() {
  level endon(#"game_ended");
  var_e3b5c8d2f4cbbc28 = 1.2;
  var_c27d33ae5293d45a = 14;
  var_32e00b421795abcb = 12;
  var_8d37acee5be34522 = 10;

  while(true) {
    if(getdvarint(@ "hash_dff3a02d642f27fe", 0)) {
      var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xaf>");

      if(isalive(var_50ae732bcc047b35) && isDefined(var_50ae732bcc047b35.vantagepoints)) {
        function_283456128ac5cba5(var_50ae732bcc047b35, var_e3b5c8d2f4cbbc28, var_c27d33ae5293d45a, var_32e00b421795abcb, var_8d37acee5be34522);
      }
    }

    waitframe();
  }
}

function private function_283456128ac5cba5(var_50ae732bcc047b35, textscale, lineheight, var_2bf41e41fa2d8af5, var_8fed0e6d9097d850) {
  var_ac7b26748b29c172 = [];
  var_ac7b26748b29c172["<dev string:xbc>"] = (1, 0.2, 0.2);
  var_ac7b26748b29c172["<dev string:xc2>"] = (0.2, 0.6, 1);
  var_ac7b26748b29c172["<dev string:xc7>"] = (0.2, 1, 0.2);
  var_ac7b26748b29c172["<dev string:xcd>"] = (1, 1, 0.2);
  var_4633f12bce24cde9 = var_50ae732bcc047b35.vantagepoint ?? "<dev string:xd2>";
  var_ac0c71745a00708 = var_50ae732bcc047b35.var_7bd8c0a747b9f670 ?? "<dev string:xd2>";

  foreach(var_1531ffa2b6aa373f, var_fc1766b62054b18c in var_50ae732bcc047b35.vantagepoints) {
    if(!isDefined(var_fc1766b62054b18c) || !isDefined(var_fc1766b62054b18c.origin)) {
      continue;
    }

    var_a960c5da5611f64b = var_ac7b26748b29c172[var_1531ffa2b6aa373f] ?? (1, 1, 1);
    var_d1616aa6922db16e = var_fc1766b62054b18c.origin;
    var_9f53867e628b43d7 = var_1531ffa2b6aa373f == var_4633f12bce24cde9;
    var_ab0320db9c12bf3f = var_9f53867e628b43d7 ? var_2bf41e41fa2d8af5 * 2 : var_2bf41e41fa2d8af5;
    debugstar(var_d1616aa6922db16e, var_a960c5da5611f64b, 1, undefined, var_ab0320db9c12bf3f);
    var_c81b8e6ef3dc0985 = "<dev string:xd7>";

    if(var_9f53867e628b43d7) {
      var_c81b8e6ef3dc0985 = "<dev string:xd8>";
    }

    print3d(var_d1616aa6922db16e + (0, 0, 40), var_1531ffa2b6aa373f + var_c81b8e6ef3dc0985, var_a960c5da5611f64b, 1, textscale, 1);

    if(var_9f53867e628b43d7) {
      line(var_50ae732bcc047b35.origin + (0, 0, 36), var_d1616aa6922db16e, var_a960c5da5611f64b, 0, 1);
    }

    if(isDefined(var_fc1766b62054b18c.angles)) {
      fwd = anglesToForward(var_fc1766b62054b18c.angles);
      var_c22681d875422ec = var_d1616aa6922db16e + fwd * 150;
      line(var_d1616aa6922db16e, var_c22681d875422ec, var_a960c5da5611f64b, 0, 1);
    }
  }

  if(var_ac0c71745a00708 != "<dev string:xd2>" && isDefined(var_50ae732bcc047b35.vantagepoint) && isDefined(var_50ae732bcc047b35.vantagepoints[var_50ae732bcc047b35.vantagepoint])) {
    var_7e701796fa606dc0 = var_50ae732bcc047b35.vantagepoints[var_50ae732bcc047b35.vantagepoint];
    destorigin = var_7e701796fa606dc0.origin;
    var_d9b46da426236229 = var_ac7b26748b29c172[var_50ae732bcc047b35.vantagepoint] ?? (1, 0, 1);
    line(var_50ae732bcc047b35.origin + (0, 0, 50), destorigin + (0, 0, 20), var_d9b46da426236229, 0, 1);
    var_7dbc146468480c50 = vectornormalize2(destorigin - var_50ae732bcc047b35.origin);
    var_5eaec2dab3afcc6a = destorigin - var_7dbc146468480c50 * 80 + (0, 0, 20);
    rightvec = vectorcross(var_7dbc146468480c50, (0, 0, 1));
    arrowleft = var_5eaec2dab3afcc6a + rightvec * 40;
    arrowright = var_5eaec2dab3afcc6a - rightvec * 40;
    line(destorigin + (0, 0, 20), arrowleft, var_d9b46da426236229, 0, 1);
    line(destorigin + (0, 0, 20), arrowright, var_d9b46da426236229, 0, 1);
    print3d(var_50ae732bcc047b35.origin + (0, 0, 80), "<dev string:xe3>" + var_ac0c71745a00708 + "<dev string:xec>" + var_50ae732bcc047b35.vantagepoint, var_d9b46da426236229, 1, textscale, 1);
  }

  var_e3373825fdb53548 = [];
  var_e3373825fdb53548[0] = "<dev string:xbc>";
  var_e3373825fdb53548[1] = "<dev string:xc2>";
  var_e3373825fdb53548[2] = "<dev string:xc7>";
  var_e3373825fdb53548[3] = "<dev string:xcd>";

  for(i = 0; i < var_e3373825fdb53548.size; i++) {
    var_ce5b60579efa91fe = (i + 1) % var_e3373825fdb53548.size;
    var_210270f87ef92d5f = var_50ae732bcc047b35.vantagepoints[var_e3373825fdb53548[i]];
    var_210271f87ef92f92 = var_50ae732bcc047b35.vantagepoints[var_e3373825fdb53548[var_ce5b60579efa91fe]];

    if(isDefined(var_210270f87ef92d5f) && isDefined(var_210270f87ef92d5f.origin) && isDefined(var_210271f87ef92f92) && isDefined(var_210271f87ef92f92.origin)) {
      line(var_210270f87ef92d5f.origin + (0, 0, 5), var_210271f87ef92f92.origin + (0, 0, 5), (0.4, 0.4, 0.4), 0, 1);
    }
  }

  var_afc210217e9c6a38 = var_50ae732bcc047b35.origin + (0, 0, 120);
  linenum = 0;
  debugstar(var_50ae732bcc047b35.origin + (0, 0, 36), (1, 0, 1), 1, undefined, var_8fed0e6d9097d850);
  print3d(var_afc210217e9c6a38 - (0, 0, lineheight * linenum), "<dev string:xf1>", (1, 0, 1), 1, textscale, 1);
  linenum++;
  var_a960c5da5611f64b = var_ac7b26748b29c172[var_4633f12bce24cde9] ?? (1, 1, 1);
  print3d(var_afc210217e9c6a38 - (0, 0, lineheight * linenum), "<dev string:x104>" + var_4633f12bce24cde9, var_a960c5da5611f64b, 1, textscale, 1);
  linenum++;
  print3d(var_afc210217e9c6a38 - (0, 0, lineheight * linenum), "<dev string:x114>" + var_ac0c71745a00708, (1, 1, 1), 1, textscale, 1);
  linenum++;
  var_f1c9ef6abe1003b1 = gettime() - (var_50ae732bcc047b35.var_8fad37f51430ed9d ?? 0);
  var_3d9ab87aa5b135b1 = utility::function_4b74c15943231980(var_50ae732bcc047b35.var_3c6d3b81b669f09a ?? 0);
  var_50aac5fdac9fc5e8 = var_3d9ab87aa5b135b1 - var_f1c9ef6abe1003b1;

  if(var_50aac5fdac9fc5e8 > 0) {
    print3d(var_afc210217e9c6a38 - (0, 0, lineheight * linenum), "<dev string:x125>" + int(var_50aac5fdac9fc5e8 / 1000) + "<dev string:x133>", (1, 0.5, 0), 1, textscale, 1);
  } else {
    print3d(var_afc210217e9c6a38 - (0, 0, lineheight * linenum), "<dev string:x135>", (0, 1, 0), 1, textscale, 1);
  }

  linenum++;
  var_f1e4da6abe2e318c = gettime() - (var_50ae732bcc047b35.var_fc5df94b84690417 ?? 0);
  var_afcc8e1c9ab8d18 = utility::function_4b74c15943231980(var_50ae732bcc047b35.var_f761d812657bbe64 ?? 0);
  var_f4fd00d238bb5f17 = var_afcc8e1c9ab8d18 - var_f1e4da6abe2e318c;

  if(var_f4fd00d238bb5f17 > 0) {
    print3d(var_afc210217e9c6a38 - (0, 0, lineheight * linenum), "<dev string:x148>" + int(var_f4fd00d238bb5f17 / 1000) + "<dev string:x133>", (1, 0.5, 0), 1, textscale, 1);
  } else {
    print3d(var_afc210217e9c6a38 - (0, 0, lineheight * linenum), "<dev string:x15b>", (0, 1, 0), 1, textscale, 1);
  }

  linenum++;

  if(isDefined(var_50ae732bcc047b35.var_880d535ffe6db36f)) {
    var_db1c9457af766b13 = var_50ae732bcc047b35.var_880d535ffe6db36f.origin;
    print3d(var_afc210217e9c6a38 - (0, 0, lineheight * linenum), "<dev string:x173>" + var_db1c9457af766b13, (0.5, 1, 1), 1, textscale, 1);
    linenum++;
    debugstar(var_db1c9457af766b13 + (0, 0, 20), (0.5, 1, 1), 1);
    line(var_50ae732bcc047b35.origin + (0, 0, 36), var_db1c9457af766b13 + (0, 0, 20), (0.5, 1, 1), 0, 1);
  }
}

# /