/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4d18dbd6f4b1437f.gsc
**********************************************/

#using script_208a12cbcccbfa63;
#using scripts\common\math;
#using scripts\common\utility;

#namespace Launcher;

function function_5afdff4799d6dec1() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");

  if(utility::flag_exist("moving_platforms_initialized")) {
    utility::flag_wait("moving_platforms_initialized");
  }

  self.n_push_strength = self.script_float ?? 1000;
  self.var_9910091c915a7507 = self.script_multiplier ?? 0;
  self.var_e448010df4d19b81 = self.script_parameters == "fixed";
  self.var_713216b46b9e8134 = self.script_wait ?? 0;
  self.var_59b62ad045cc8139 = self.script_soundalias ?? undefined;
  self.waittill_notify = issubstr(self.script_parameters, "waittill_notify") ?? 0;
  self.waittill_second_notify = issubstr(self.script_parameters, "waittill_second_notify") ?? 0;
  self.waittill_jump = issubstr(self.script_parameters, "waittill_jump") ?? 0;
  self.waittill_slide = issubstr(self.script_parameters, "waittill_slide") ?? 0;
  self.reflector = issubstr(self.script_parameters, "reflector") ?? 0;
  self.launch_offset = self.script_offset ?? (0, 0, 8);
  self.var_879daf2e74d97eab = getentitylessscriptablearray(self.target, #targetname);

  if(self.code_classname === "trigger_multiple" || self.classname == "noent_volume_trigger") {
    self.var_fabb7a40d83ad9c2 = "brush";
  } else {
    self.var_fabb7a40d83ad9c2 = "origin_angles";
  }

  var_698e25038353a180 = 1;

  if(self.waittill_notify || self.waittill_second_notify) {
    self.var_470601ddee1be967 = self;
    self.parent = self getlinkedparent();

    if(isDefined(self.parent)) {
      self.var_470601ddee1be967 = self.parent;
    }

    if(self.waittill_notify) {
      thread function_c36d9c2282f62294("push_start");
    } else if(self.waittill_second_notify) {
      thread function_c36d9c2282f62294("push_start_2");
    }

    var_698e25038353a180 = 0;
  }

  if(self.var_713216b46b9e8134 > 0) {
    thread function_5cc64d022891c0c1();
    var_698e25038353a180 = 0;
  }

  if(self.waittill_jump) {
    thread function_b6b85b642e9f98f8(1);
    var_698e25038353a180 = 0;
  }

  if(self.waittill_slide) {
    thread function_b6b85b642e9f98f8(0, 1);
    var_698e25038353a180 = 0;
  }

  if(var_698e25038353a180) {
    trigger::makeenterexittrigger(self, &function_56cae147520e9afb, &function_d1fb715b904369ef);
  }

  thread function_f463d0f6504f544e();
}

function private function_cbededb973285cba(player, Launcher) {
  if(Launcher.var_fabb7a40d83ad9c2 == "brush") {
    launchdir = player.origin + (0, 0, 32) - Launcher.origin;
  } else if(Launcher.var_fabb7a40d83ad9c2 == "origin_angles") {
    launchdir = anglesToForward(Launcher.angles);
  } else {
    assert(0, "<dev string:x24>" + (Launcher.var_fabb7a40d83ad9c2 ?? "<dev string:x4f>"));
    launchdir = anglesToForward(Launcher.angles);
  }

  playerdir = player getvelocity();
  var_cb48af336de18165 = vectorNormalize(launchdir);

  if(Launcher.reflector) {
    var_fcfe9ebb628f427f = math::vector_reflect(playerdir, var_cb48af336de18165);
    var_cb48af336de18165 = vectorNormalize(var_fcfe9ebb628f427f);
  }

  if(Launcher.var_e448010df4d19b81) {
    var_7e5071248827f856 = vectortoangles(var_cb48af336de18165);

    if(lengthsquared(playerdir) != 0) {
      playerangles = vectortoangles(playerdir);
      var_647fb91c1ebd3f35 = math::angle_lerp(var_7e5071248827f856[1], playerangles[1], Launcher.var_9910091c915a7507);
      var_279011da45a52309 = (var_7e5071248827f856[0], var_647fb91c1ebd3f35, 0);
    } else {
      var_279011da45a52309 = (var_7e5071248827f856[0], var_7e5071248827f856[1], 0);
    }

    var_cb48af336de18165 = anglesToForward(var_279011da45a52309);
  } else if(Launcher.var_9910091c915a7507 > 0) {
    var_30bf3627047ac4c2 = vectorNormalize(playerdir);
    var_f29286b77b36aa4c = var_cb48af336de18165 + var_30bf3627047ac4c2 * Launcher.var_9910091c915a7507;
    var_cb48af336de18165 = vectorNormalize(var_f29286b77b36aa4c);
  }

  launchstrength = Launcher.n_push_strength;

  if(player utility::isusingremote() && player.usingremote === "remote_robot") {
    launchstrength *= 0.5;
  }

  return var_cb48af336de18165 * launchstrength;
}

function private function_e0819e386887d43b(player) {
  level endon(#"game_ended");

  if(!isalive(player) || player.var_b74fcc57d58d1500 == 1) {
    return;
  }

  player.var_b74fcc57d58d1500 = 1;
  launchvector = function_cbededb973285cba(player, self);

  if(self.var_59b62ad045cc8139) {
    offset = vectorNormalize(player.origin - self.origin);
    var_a778536032930895 = self.origin + offset * -1;
    playsoundatpos(var_a778536032930895, self.var_59b62ad045cc8139);
  }

  if(self.var_879daf2e74d97eab) {
    foreach(scriptable in self.var_879daf2e74d97eab) {
      scriptable setscriptablepartstate("launcher_anim", "launcher_anim_play");
    }
  }

  player function_a4a572d8d09b0f46();
  player setOrigin(player.origin + self.launch_offset);
  player allowjump(0);
  player.var_b2b4a5303ac9f384 = 1;
  player thread function_95da73a6a2df281c();
  player thread function_9e441bcab525d785();
  waitframe();
  player setvelocity(launchvector);
  self notify(#"hash_5f7a6d6c5da68aad");
}

function private function_95da73a6a2df281c() {
  level endon(#"game_ended");
  wait 0.2;
  self.var_b74fcc57d58d1500 = 0;
  self allowjump(1);
}

function private function_9e441bcab525d785() {
  level endon(#"game_ended");
  wait 0.2;

  while(self.var_b2b4a5303ac9f384 === 1) {
    if(self isonground()) {
      self.var_b2b4a5303ac9f384 = 0;
    }

    wait 0.2;
  }
}

function private function_56cae147520e9afb(player, trigger) {
  if(isPlayer(player)) {
    trigger thread function_e0819e386887d43b(player);
  }
}

function private function_d1fb715b904369ef(player, trigger) {
  if(isPlayer(player)) {
    player.var_b74fcc57d58d1500 = 0;
  }
}

function private function_c4a9ea08c4cebe7e() {
  level endon(#"game_ended");

  if(isDefined(self.var_470601ddee1be967)) {
    self.var_470601ddee1be967 endon(#"hash_b40ccfc8a4f2fee3");
  }

  while(true) {
    foreach(player in level.players) {
      if(player istouching(self)) {
        thread function_e0819e386887d43b(player);
      }
    }

    wait 0.2;
  }
}

function private function_c36d9c2282f62294(notify_msg) {
  level endon(#"game_ended");

  while(true) {
    self.var_470601ddee1be967 waittill(notify_msg);
    thread function_c4a9ea08c4cebe7e();
  }
}

function private function_5cc64d022891c0c1() {
  level endon(#"game_ended");
  var_499b7304997ecef3 = 0;

  while(true) {
    var_1237215c5558e91a = 0;

    foreach(player in level.players) {
      if(player istouching(self)) {
        var_1237215c5558e91a++;

        if(var_499b7304997ecef3 >= self.var_713216b46b9e8134) {
          thread function_e0819e386887d43b(player);
        }
      }
    }

    if(var_499b7304997ecef3 >= self.var_713216b46b9e8134 || var_1237215c5558e91a < 1) {
      var_499b7304997ecef3 = 0;
    } else {
      var_499b7304997ecef3 += 0.2;
    }

    wait 0.2;
  }
}

function private function_b6b85b642e9f98f8(var_5718a5de9704db4f, var_1744a388bbaf1fcc) {
  level endon(#"game_ended");

  while(true) {
    foreach(player in level.players) {
      if(player istouching(self)) {
        if(var_5718a5de9704db4f == 1) {
          if(player isjumping() || player isdiving()) {
            player_velocity = player getvelocity();

            if(player_velocity[2] > 0) {
              thread function_e0819e386887d43b(player);
            }
          }

          continue;
        }

        if(var_1744a388bbaf1fcc == 1) {
          if(player issprintsliding() || player isdiving()) {
            thread function_e0819e386887d43b(player);
          }
        }
      }
    }

    waitframe();
  }
}

function private function_f463d0f6504f544e() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_baee3bb1721c386b", 0)) {
      function_80dedebf1e437344(level.players[0], self);
    }

    waitframe();
  }
}

function private function_80dedebf1e437344(player, Launcher) {
  var_ef87b8583634dd50 = Launcher.origin + Launcher.launch_offset;

  if(player && distancesquared(player.origin, Launcher.origin) < 4000000) {
    launchvector = function_cbededb973285cba(player, Launcher);
  } else {
    launchvector = anglesToForward(Launcher.angles) * Launcher.n_push_strength;
  }

  launchdir = vectorNormalize(launchvector);
  line(var_ef87b8583634dd50, var_ef87b8583634dd50 + launchdir * 96, (1, 0.5, 0), 1, 0, 1);
  line(Launcher.origin, var_ef87b8583634dd50, (1, 0, 0), 1, 0, 1);
  drawtrigger(Launcher, (0, 1, 1), 0);
  var_6740e6960ea9c977 = Launcher.origin + (0, 0, 48);
  var_84869a91239d825e = "<dev string:x54>" + Launcher.var_fabb7a40d83ad9c2;
  var_5041be141c78c256 = "<dev string:x5f>" + Launcher.n_push_strength + "<dev string:x6a>" + Launcher.var_9910091c915a7507;
  var_f9576a3a9d9381ec = "<dev string:x78>" + Launcher.var_e448010df4d19b81 + "<dev string:x86>" + Launcher.var_713216b46b9e8134 + "<dev string:x96>" + Launcher.reflector;
  print3d(var_6740e6960ea9c977, var_84869a91239d825e, (1, 1, 1), 1, 1, 1, 1);
  print3d(var_6740e6960ea9c977 + (0, 0, -20), var_5041be141c78c256, (1, 1, 1), 1, 1, 1, 1);
  print3d(var_6740e6960ea9c977 + (0, 0, -40), var_f9576a3a9d9381ec, (1, 1, 1), 1, 1, 1, 1);
  var_16e6b07febbff4bc = launchvector;

  for(i = 1; i <= 20; i++) {
    t = i * 0.15;
    var_8f2ad24d6dc89273 = var_ef87b8583634dd50 + var_16e6b07febbff4bc * t;
    var_8f2ad24d6dc89273 += (0, 0, -400 * t * t);
    sphere(var_8f2ad24d6dc89273, 4, (1, 1, 0), 0);
  }
}

# /