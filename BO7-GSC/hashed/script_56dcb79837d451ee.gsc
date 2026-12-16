/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_56dcb79837d451ee.gsc
**********************************************/

#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_73de116fe4733020;

function autoexec main() {
  level thread function_25e74982bad276b2();
}

function function_25e74982bad276b2() {
  while(!isDefined(level.struct_class_names)) {
    wait 1;
  }

  level.var_e3a25508acccec8a = utility::getStructArray("<dev string:x24>", "<dev string:x39>");

  if(!level.var_e3a25508acccec8a.size) {
    level.var_e3a25508acccec8a = undefined;
    return;
  }

  level.var_7ec6b946ce125825 = 0;
  level.var_4fdd3d1133b558be = 0;
  level.var_142478e638411141 = 1;
  level.var_9f7cbda10cd8473a = 1;

  foreach(var_9bc762b6a9670a91 in level.var_e3a25508acccec8a) {
    assert(isDefined(var_9bc762b6a9670a91.script_string), "<dev string:x4b>");
    var_9bc762b6a9670a91.s_bundle = getscriptbundle("<dev string:x94>" + var_9bc762b6a9670a91.script_string);
    var_9bc762b6a9670a91.var_6358c7810e05e32 = 0;
    thread spawn_asset(var_9bc762b6a9670a91);
  }

  a_s_temp = [];

  foreach(n_index, s_instance in level.var_e3a25508acccec8a) {
    if(!isDefined(s_instance.targetname)) {
      s_instance.targetname = "<dev string:xa6>" + n_index;
    }

    a_s_temp[s_instance.targetname] = s_instance;
  }

  level.var_e3a25508acccec8a = a_s_temp;
  level thread function_c3feee0121413687();
  level thread function_1681c7d2d54cca80();
  level thread function_a03bb59318abadcd();
}

function function_c3feee0121413687() {
  while(!isDefined(level.player)) {
    waitframe();
  }

  wait 0.25;
  setdvarifuninitialized(@ "hash_40ad028737193fbc", 1);
  setdvarifuninitialized(@ "hash_af2088374ac3b8ad", 1);
  adddebugcommand("<dev string:xbb>");
  adddebugcommand("<dev string:x112>");
  waitframe();

  foreach(var_5e15fcd0ea00060d, s_instance in level.var_e3a25508acccec8a) {
    adddebugcommand("<dev string:x171>" + var_5e15fcd0ea00060d + "<dev string:x1a7>" + var_5e15fcd0ea00060d + "<dev string:x1d1>");
    adddebugcommand("<dev string:x1d4>" + var_5e15fcd0ea00060d + "<dev string:x20d>" + var_5e15fcd0ea00060d + "<dev string:x1d1>");
    adddebugcommand("<dev string:x23a>" + var_5e15fcd0ea00060d + "<dev string:x279>" + var_5e15fcd0ea00060d + "<dev string:x1d1>");
    waitframe();
  }

  adddebugcommand("<dev string:x2a3>");
  level thread function_c6bec6f386ddca52();
}

function private function_c6bec6f386ddca52() {
  level notify(#"hash_f640e19217618ac8");
  level endon(#"hash_f640e19217618ac8");
  level endon(#"game_ended");

  while(true) {
    waitframe();
    level.var_7ec6b946ce125825 = getdvarint(@ "hash_af2088374ac3b8ad", 0);
    level.var_4fdd3d1133b558be = getdvarint(@ "hash_40ad028737193fbc", 0);
    var_ee2abe2b69dc301a = getdvarint(@ "hash_6a97927c7fa376a", 0);
    var_9d98fcdaeb1eeec9 = getDvar(@ "hash_aa480c2109cbaaec");
    var_89cc9df4fbffb5d2 = getDvar(@ "hash_419027c07c5cac85");
    var_47dc40595d2cd6c7 = getDvar(@ "hash_28c1468f736008a6");

    if(var_ee2abe2b69dc301a != 0) {
      function_beee767444cd9d72();
    }

    if(var_9d98fcdaeb1eeec9 != "<dev string:x300>") {
      thread function_c8f31b58abe2cbf(var_9d98fcdaeb1eeec9);
    }

    if(var_89cc9df4fbffb5d2 != "<dev string:x300>") {
      function_d174e50fc33577e8(var_89cc9df4fbffb5d2);
    }

    if(var_47dc40595d2cd6c7 != "<dev string:x300>") {
      function_b97063b5b36ddbc1(var_47dc40595d2cd6c7);
    }

    setDvar(@ "hash_aa480c2109cbaaec", "<dev string:x300>");
    setDvar(@ "hash_419027c07c5cac85", "<dev string:x300>");
    setDvar(@ "hash_28c1468f736008a6", "<dev string:x300>");
    setDvar(@ "hash_6a97927c7fa376a", 0);
  }
}

function function_beee767444cd9d72() {
  foreach(s_instance in level.var_e3a25508acccec8a) {
    if(isDefined(s_instance.var_82a51ea103c54078)) {
      if(isDefined(s_instance.var_82a51ea103c54078.var_a59619ff66db1cd2)) {
        foreach(var_4d07d9e5a03d5195 in s_instance.var_82a51ea103c54078.var_a59619ff66db1cd2) {
          if(isDefined(var_4d07d9e5a03d5195)) {
            var_4d07d9e5a03d5195 delete();
          }
        }
      }

      s_instance.var_82a51ea103c54078 delete();
    }

    if(isDefined(s_instance.e_rotator)) {
      s_instance.e_rotator delete();
    }

    if(isDefined(s_instance.var_a190e8a030eedd0f)) {
      s_instance.var_a190e8a030eedd0f delete();
    }
  }
}

function function_c8f31b58abe2cbf(str_instance) {
  if(str_instance == "<dev string:x300>") {
    return;
  }

  s_instance = level.var_e3a25508acccec8a[str_instance];
  function_700f2ecb08ccc4e1(s_instance);
  var_c8572d255c28dc2f = 200;
  host = level.player;
  v_forward = anglesToForward(host getplayerangles());
  v_forward *= var_c8572d255c28dc2f;
  v_player_origin = host getorigin();
  v_origin = v_player_origin + v_forward;

  if(isDefined(s_instance.var_a190e8a030eedd0f)) {
    s_instance.var_a190e8a030eedd0f delete();
  }

  s_instance.var_a190e8a030eedd0f = spawn("<dev string:x301>", v_origin);
  s_instance.var_a190e8a030eedd0f.var_fd1725d5f1b6482 = 1;
  s_instance.e_rotator unlink();
  s_instance.e_rotator.origin = s_instance.var_a190e8a030eedd0f.origin;
  s_instance.e_rotator linkTo(s_instance.var_a190e8a030eedd0f);
  s_instance.var_a190e8a030eedd0f linkTo(host);
  s_instance.var_a190e8a030eedd0f thread function_a3cc85511aa0830e();
}

function function_a3cc85511aa0830e() {
  host = level.player;
  host endon(#"death");
  self endon(#"death");

  while(true) {
    var_88a1f2acfe00be33 = host getnormalizedmovement();
    var_35a76a6a129b3dc2 = (0, 0, 0);

    if(level.var_7ec6b946ce125825 && host adsButtonPressed() && var_88a1f2acfe00be33 != (0, 0, 0)) {
      self unlink();
      self.origin = (self.origin[0], self.origin[1], self.origin[2] + var_88a1f2acfe00be33[0] * 3);
      self linkTo(host);
    }

    waitframe();
  }
}

function function_d174e50fc33577e8(str_instance) {
  if(str_instance == "<dev string:x300>") {
    return;
  }

  s_instance = level.var_e3a25508acccec8a[str_instance];
  function_700f2ecb08ccc4e1(s_instance);
  host = level.player;
  v_forward = anglesToForward(host getplayerangles());
  v_forward *= 4000;
  v_eye = host getEye();
  v_origin = physicstrace(v_eye, v_eye + v_forward);

  if(isDefined(s_instance.var_a190e8a030eedd0f)) {
    s_instance.var_a190e8a030eedd0f delete();
  }

  s_instance.var_a190e8a030eedd0f = spawn("<dev string:x301>", v_origin);
  s_instance.e_rotator.origin = v_origin;
  s_instance.e_rotator linkTo(s_instance.var_a190e8a030eedd0f);
}

function function_b97063b5b36ddbc1(str_instance) {
  if(str_instance == "<dev string:x300>") {
    return;
  }

  s_instance = level.var_e3a25508acccec8a[str_instance];
  function_700f2ecb08ccc4e1(s_instance);

  if(isDefined(s_instance.var_a190e8a030eedd0f)) {
    s_instance.var_a190e8a030eedd0f delete();
  }

  s_instance.e_rotator.origin = s_instance.origin;
}

function function_1681c7d2d54cca80() {
  while(!isDefined(level.player)) {
    waitframe();
  }

  wait 0.5;
  host = level.player;
  host endon(#"disconnect");
  level thread function_f568aae89de3a25b();

  while(true) {
    if(!level.var_7ec6b946ce125825) {
      host val::reset_all("<dev string:x30e>");
      waitframe();
      continue;
    }

    host val::set("<dev string:x30e>", "<dev string:x31e>", 0);

    if(host fragButtonPressed()) {
      var_e3905f9a7bf163bf = 1;
      var_d53d98896be1a303 = 0;
      host val::set("<dev string:x30e>", "<dev string:x32e>", 0);
    } else if(host adsButtonPressed()) {
      var_d53d98896be1a303 = 1;
      var_e3905f9a7bf163bf = 0;
      host val::reset("<dev string:x30e>", "<dev string:x32e>");
    } else {
      var_d53d98896be1a303 = 0;
      var_e3905f9a7bf163bf = 0;
      host val::reset("<dev string:x30e>", "<dev string:x32e>");
    }

    if((host buttonPressed("<dev string:x339>") || host buttonPressed("<dev string:x341>")) && !host sprintbuttonPressed()) {
      if(var_e3905f9a7bf163bf) {
        host function_f9a1904ad3a280b6("<dev string:x349>");
      } else if(var_d53d98896be1a303) {
        function_aacb5ad7dd21217e();
      } else {
        function_a95a58012faa6423();
      }

      while(host buttonPressed("<dev string:x339>") || host buttonPressed("<dev string:x341>")) {
        if(var_d53d98896be1a303) {
          function_6ee12621094b1ede();
        }

        waitframe();
      }
    }

    if((host buttonPressed("<dev string:x34e>") || host buttonPressed("<dev string:x358>")) && !host sprintbuttonPressed()) {
      if(var_e3905f9a7bf163bf) {
        host function_f9a1904ad3a280b6("<dev string:x362>");
      } else if(var_d53d98896be1a303) {} else {
        host cycle_model("<dev string:x362>");
      }

      while(host buttonPressed("<dev string:x34e>") || host buttonPressed("<dev string:x358>")) {
        waitframe();
      }
    }

    if((host buttonPressed("<dev string:x367>") || host buttonPressed("<dev string:x372>")) && !host sprintbuttonPressed()) {
      if(var_e3905f9a7bf163bf) {
        host function_f9a1904ad3a280b6("<dev string:x37d>");
      } else if(var_d53d98896be1a303) {
        if(utility::flag("<dev string:x383>")) {
          utility::flag_clear("<dev string:x383>");
        } else {
          utility::flag_set("<dev string:x383>");
        }
      } else {
        host cycle_model("<dev string:x37d>");
      }

      while(host buttonPressed("<dev string:x367>") || host buttonPressed("<dev string:x372>")) {
        waitframe();
      }
    }

    if((host buttonPressed("<dev string:x3a1>") || host buttonPressed("<dev string:x3ab>")) && !host sprintbuttonPressed()) {
      if(var_e3905f9a7bf163bf) {
        function_6785ef9c54890035();
        host function_f9a1904ad3a280b6("<dev string:x3b5>");
      } else if(var_d53d98896be1a303) {
        foreach(s_instance in level.var_e3a25508acccec8a) {
          if(isDefined(s_instance.var_82a51ea103c54078) && isDefined(s_instance.e_rotator) && !s_instance.var_82a51ea103c54078.var_791da473629674a0) {
            s_instance.var_82a51ea103c54078 unlink();
            s_instance.var_82a51ea103c54078 function_c711317abdfec18b();
            s_instance.var_82a51ea103c54078 linkTo(s_instance.e_rotator);
          }
        }
      } else if(utility::flag("<dev string:x3bb>")) {
        utility::flag_clear("<dev string:x3bb>");
      } else {
        utility::flag_set("<dev string:x3bb>");
      }

      while(host buttonPressed("<dev string:x3a1>") || host buttonPressed("<dev string:x3ab>")) {
        if(var_e3905f9a7bf163bf) {
          function_ccdda9d1574d23d5();
        }

        waitframe();
      }
    }

    waitframe();
  }
}

function function_f568aae89de3a25b() {
  while(true) {
    if(utility::flag("<dev string:x3d8>") || !level.var_7ec6b946ce125825) {
      waitframe();
      continue;
    }

    host = level.player;

    if(isDefined(host) && level.var_4fdd3d1133b558be) {
      x = (50, 400, 0)[0] + (0, 20, 0)[0];
      y = (50, 400, 0)[1] + (0, 20, 0)[1];

      if(host fragButtonPressed()) {
        printtoscreen2d(x, y + (0, 20, 0)[1] * 0, "<dev string:x3ea>", (1, 1, 1), 0.8);
        printtoscreen2d(x, y + (0, 20, 0)[1] * 1, "<dev string:x41d>", (1, 1, 1), 0.8);
        printtoscreen2d(x, y + (0, 20, 0)[1] * 2, "<dev string:x43e>", (1, 1, 1), 0.8);
      } else if(host adsButtonPressed()) {
        printtoscreen2d(x, y + (0, 20, 0)[1] * 0, "<dev string:x462>", (1, 1, 1), 0.8);
        printtoscreen2d(x, y + (0, 20, 0)[1] * 1, "<dev string:x479>", (1, 1, 1), 0.8);
        printtoscreen2d(x, y + (0, 20, 0)[1] * 2, "<dev string:x49b>", (1, 1, 1), 0.8);
        printtoscreen2d(x, y + (0, 20, 0)[1] * 3, "<dev string:x4c4>", (1, 1, 1), 0.8);
      } else {
        printtoscreen2d(x, y + (0, 20, 0)[1] * 0, "<dev string:x4fb>", (1, 1, 1), 0.8);
        printtoscreen2d(x, y + (0, 20, 0)[1] * 1, "<dev string:x51b>", (1, 1, 1), 0.8);
        printtoscreen2d(x, y + (0, 20, 0)[1] * 2, "<dev string:x53c>", (1, 1, 1), 0.8);
        printtoscreen2d(x, y + (0, 20, 0)[1] * 3, "<dev string:x563>", (1, 1, 1), 0.8);
        printtoscreen2d(x, y + (0, 20, 0)[1] * 4, "<dev string:x57b>", (1, 1, 1), 0.8);
        printtoscreen2d(x, y + (0, 20, 0)[1] * 5, "<dev string:x59e>", (1, 1, 1), 0.8);
      }

      printtoscreen2d((640, 25, 0)[0], (640, 25, 0)[1], "<dev string:x5b3>", (1, 1, 1), 0.8);
      function_d9186b5c35ef34d1();
    }

    waitframe();
  }
}

function function_a03bb59318abadcd(s_instance) {
  while(!isDefined(level.player)) {
    waitframe();
  }

  while(true) {
    if(utility::flag("<dev string:x3bb>") || utility::flag("<dev string:x383>")) {
      foreach(s_instance in level.var_e3a25508acccec8a) {
        function_700f2ecb08ccc4e1(s_instance);
        e_rotator = s_instance.e_rotator;
        var_597e3d8946213c72 = (e_rotator.angles[0], e_rotator.angles[1], e_rotator.angles[2]);

        if(utility::flag("<dev string:x645>")) {
          var_597e3d8946213c72 = (var_597e3d8946213c72[0] + 3, var_597e3d8946213c72[1], var_597e3d8946213c72[2]);
        }

        if(utility::flag("<dev string:x3bb>")) {
          var_597e3d8946213c72 = (s_instance.e_rotator.angles[0], s_instance.e_rotator.angles[1] + 3, s_instance.e_rotator.angles[2]);
        }

        if(utility::flag("<dev string:x383>")) {
          var_597e3d8946213c72 = (var_597e3d8946213c72[0], var_597e3d8946213c72[1], var_597e3d8946213c72[2] + 3);
        }

        var_597e3d8946213c72 = (angleclamp(var_597e3d8946213c72[0]), angleclamp(var_597e3d8946213c72[1]), angleclamp(var_597e3d8946213c72[2]));
        e_rotator rotateTo(var_597e3d8946213c72, 0.05);
      }
    }

    waitframe();
  }
}

function function_6ee12621094b1ede() {
  if(level.var_4fdd3d1133b558be) {
    printtoscreen2d((700, 530, 0)[0], (700, 530, 0)[1], "<dev string:x664>" + level.var_9f7cbda10cd8473a, (1, 1, 1), 1);
  }
}

function function_ccdda9d1574d23d5() {
  if(level.var_4fdd3d1133b558be) {
    printtoscreen2d((700, 530, 0)[0], (700, 530, 0)[1], "<dev string:x67c>" + level.var_142478e638411141 + "<dev string:x693>", (1, 1, 1), 1);
  }
}

function function_d9186b5c35ef34d1() {
  host = level.player;

  if(isDefined(host) && level.var_4fdd3d1133b558be) {
    foreach(s_instance in level.var_e3a25508acccec8a) {
      var_ae04aa79b5a2ec63 = [];

      if(isDefined(s_instance.var_82a51ea103c54078)) {
        var_ae04aa79b5a2ec63[var_ae04aa79b5a2ec63.size] = "<dev string:x695>" + (s_instance.var_2b2ca213b7a2f082.assetlabel ?? "<dev string:x69c>");
        var_ae04aa79b5a2ec63[var_ae04aa79b5a2ec63.size] = "<dev string:x6a7>" + s_instance.var_2b2ca213b7a2f082.assettype;
        var_ae04aa79b5a2ec63[var_ae04aa79b5a2ec63.size] = "<dev string:x6ae>" + function_3a9474f36bbd95bf(s_instance);
        var_ae04aa79b5a2ec63[var_ae04aa79b5a2ec63.size] = "<dev string:x6b5>" + (s_instance.targetname ?? "<dev string:x6c0>");

        if(function_4c94b184bfb1bf4c(s_instance) == "<dev string:x6d0>" && isDefined(s_instance.var_2b2ca213b7a2f082.attachmodels)) {
          foreach(var_4d0b309f1c9b7a23 in s_instance.var_2b2ca213b7a2f082.attachmodels) {
            str_tag = var_4d0b309f1c9b7a23.var_be147a09ee598460 ?? "<dev string:x6d7>";
            var_ae04aa79b5a2ec63[var_ae04aa79b5a2ec63.size] = "<dev string:x6e2>" + var_4d0b309f1c9b7a23.attachmodel + "<dev string:x6f4>" + str_tag + "<dev string:x6f7>";
          }

          if(isDefined(s_instance.var_2b2ca213b7a2f082.var_e53060512f8e9039)) {
            var_ae04aa79b5a2ec63[var_ae04aa79b5a2ec63.size] = "<dev string:x6f9>" + s_instance.var_2b2ca213b7a2f082.var_be76bde4aa37d75f + 1 + "<dev string:x708>" + s_instance.var_2b2ca213b7a2f082.var_e53060512f8e9039;
          }
        }

        s_scene = function_f5345377ad5e75e7(s_instance);

        if(isDefined(s_scene) && isDefined(s_scene.scene) && s_instance.var_82a51ea103c54078.var_11c265f424e1882d) {
          var_ae04aa79b5a2ec63[var_ae04aa79b5a2ec63.size] = "<dev string:x70b>" + s_scene.scene;

          if(isDefined(s_scene.sceneshot)) {
            var_ae04aa79b5a2ec63[var_ae04aa79b5a2ec63.size] = "<dev string:x713>" + s_scene.sceneshot;
          }
        }

        if(distance2dsquared(host.origin, s_instance.var_82a51ea103c54078.origin) < 250000 && utility::within_fov(host getEye(), host getplayerangles(), s_instance.var_82a51ea103c54078 getcentroid(), 0.9)) {
          foreach(n_spacing, var_3fe5ac2f72d11497 in var_ae04aa79b5a2ec63) {
            v_pos = s_instance.var_82a51ea103c54078.origin + (-15, 0, -15);
            v_pos += (0, 0, -2.5 * n_spacing);
            print3d(v_pos, var_3fe5ac2f72d11497, (1, 1, 0), 1, 0.2);
          }
        }
      }
    }
  }
}

function function_c711317abdfec18b() {
  [n_radius] = self getboundshalfsize();
  v_ground = getgroundposition(self.origin, n_radius);
  var_1e4bd5050504c7b0 = self getpointinbounds(0, 0, -1);
  n_z_diff = var_1e4bd5050504c7b0[2] - v_ground[2];
  self.origin = (self.origin[0], self.origin[1], self.origin[2] - n_z_diff);
}

function cycle_model(str_direction) {
  if(!isDefined(str_direction)) {
    str_direction = "<dev string:x37d>";
  }

  foreach(s_instance in level.var_e3a25508acccec8a) {
    if(str_direction == "<dev string:x362>") {
      if(!isDefined(s_instance.var_6358c7810e05e32)) {
        s_instance.var_6358c7810e05e32 = 1;
      }

      s_instance.var_6358c7810e05e32--;

      if(s_instance.var_6358c7810e05e32 < 0) {
        s_instance.var_6358c7810e05e32 = s_instance.s_bundle.assetlist.size - 1;
      }
    } else {
      if(!isDefined(s_instance.var_6358c7810e05e32)) {
        s_instance.var_6358c7810e05e32 = -1;
      }

      s_instance.var_6358c7810e05e32++;

      if(s_instance.var_6358c7810e05e32 > s_instance.s_bundle.assetlist.size - 1) {
        s_instance.var_6358c7810e05e32 = 0;
      }
    }

    spawn_asset(s_instance);
  }
}

function function_3f55d413128a1ac8(operator_ref) {
  var_f86a0d45a1bbf6a5 = getoperatorscriptbundle(operator_ref);

  if(!isDefined(var_f86a0d45a1bbf6a5)) {
    println("<dev string:x71a>" + getxhashsourcename(operator_ref));
    return;
  }

  return var_f86a0d45a1bbf6a5;
}

function function_8055284ff6222e7b(var_729fd4ce36644fa1) {
  var_57a3e5470cd36f42 = getoperatorskinscriptbundle(var_729fd4ce36644fa1);

  if(!isDefined(var_57a3e5470cd36f42)) {
    println("<dev string:x747>" + getxhashsourcename(var_729fd4ce36644fa1));
    return;
  }

  return var_57a3e5470cd36f42;
}

function function_3a9474f36bbd95bf(s_instance) {
  str_name = "<dev string:x778>";
  str_type = function_4c94b184bfb1bf4c(s_instance);

  switch (str_type) {
    case #"hash_769eb8a21188fc4":
      str_name = s_instance.s_bundle.assetlist[s_instance.var_6358c7810e05e32].model;
      break;
    case #"hash_8cfcad56b3b4065d":
      str_name = getxhashsourcename(s_instance.s_bundle.assetlist[s_instance.var_6358c7810e05e32].operator);
      break;
    case #"hash_425f82dd2bc1f2a0":
      str_name = getxhashsourcename(s_instance.s_bundle.assetlist[s_instance.var_6358c7810e05e32].operatorskin);
      break;
    case #"hash_842bba4c2f48ddf0":
      str_name = s_instance.s_bundle.assetlist[s_instance.var_6358c7810e05e32].character;
      break;
    default:
      break;
  }

  return str_name;
}

function function_4c94b184bfb1bf4c(s_instance) {
  var_b5fbf89727aa16a9 = s_instance.var_6358c7810e05e32;
  str_type = s_instance.s_bundle.assetlist[var_b5fbf89727aa16a9].assettype;
  return str_type;
}

function function_b5ffe6b9ae7088da(s_instance, var_962050f232b5c478) {
  if(var_962050f232b5c478) {
    v_offset = (s_instance.var_61027d2724fe83d3.x ?? 0, s_instance.var_61027d2724fe83d3.y ?? 0, s_instance.var_61027d2724fe83d3.z ?? 0);
  } else {
    v_offset = (s_instance.var_2b2ca213b7a2f082.spawnoffsetpos.x ?? 0, s_instance.var_2b2ca213b7a2f082.spawnoffsetpos.y ?? 0, s_instance.var_2b2ca213b7a2f082.spawnoffsetpos.z ?? 0);
  }

  return v_offset;
}

function function_dc445bb90ecad200(s_instance, var_962050f232b5c478) {
  if(var_962050f232b5c478) {
    v_offset = (s_instance.var_6954e8266f0e9e4d.x ?? 0, s_instance.var_6954e8266f0e9e4d.y ?? 0, s_instance.var_6954e8266f0e9e4d.z ?? 0);
  } else {
    v_offset = (s_instance.var_2b2ca213b7a2f082.var_75602065bbf8896.x ?? 0, s_instance.var_2b2ca213b7a2f082.var_75602065bbf8896.y ?? 0, s_instance.var_2b2ca213b7a2f082.var_75602065bbf8896.z ?? 0);
  }

  return v_offset;
}

function function_76dacffa5342b1e2(s_instance) {
  var_b5fbf89727aa16a9 = s_instance.var_2b2ca213b7a2f082.var_9d1fbdcb2650d4e5;
  var_3aae57a7f9465d32 = s_instance.var_2b2ca213b7a2f082.var_3203112ef6d19b1d[var_b5fbf89727aa16a9];
  v_offset = (var_3aae57a7f9465d32.var_61027d2724fe83d3.x ?? 0, var_3aae57a7f9465d32.var_61027d2724fe83d3.y ?? 0, var_3aae57a7f9465d32.var_61027d2724fe83d3.z ?? 0);
  return v_offset;
}

function function_9d1f84f9b39d87c8(s_instance) {
  var_b5fbf89727aa16a9 = s_instance.var_2b2ca213b7a2f082.var_9d1fbdcb2650d4e5;
  var_3aae57a7f9465d32 = s_instance.var_2b2ca213b7a2f082.var_3203112ef6d19b1d[var_b5fbf89727aa16a9];
  v_offset = (var_3aae57a7f9465d32.var_6954e8266f0e9e4d.x ?? 0, var_3aae57a7f9465d32.var_6954e8266f0e9e4d.y ?? 0, var_3aae57a7f9465d32.var_6954e8266f0e9e4d.z ?? 0);
  return v_offset;
}

function function_f5345377ad5e75e7(s_instance) {
  var_b5fbf89727aa16a9 = s_instance.var_2b2ca213b7a2f082.var_9d1fbdcb2650d4e5;

  if(!isarray(s_instance.var_2b2ca213b7a2f082.var_3203112ef6d19b1d) || !s_instance.var_2b2ca213b7a2f082.var_3203112ef6d19b1d.size) {
    return;
  }

  s_scene = s_instance.var_2b2ca213b7a2f082.var_3203112ef6d19b1d[var_b5fbf89727aa16a9];
  return s_scene;
}

function spawn_asset(s_instance) {
  while(!isDefined(level.player)) {
    waitframe();
  }

  function_700f2ecb08ccc4e1(s_instance);
  host = level.player;

  if(isDefined(s_instance.var_82a51ea103c54078) && isDefined(s_instance.var_82a51ea103c54078.var_a59619ff66db1cd2)) {
    foreach(model in s_instance.var_82a51ea103c54078.var_a59619ff66db1cd2) {
      model delete();
    }

    s_instance.var_82a51ea103c54078.var_a59619ff66db1cd2 = undefined;
  }

  if(isDefined(s_instance.var_82a51ea103c54078)) {
    s_instance.var_82a51ea103c54078 delete();
  }

  s_instance.var_2b2ca213b7a2f082 = s_instance.s_bundle.assetlist[s_instance.var_6358c7810e05e32];

  if(!isDefined(s_instance.var_2b2ca213b7a2f082.var_9d1fbdcb2650d4e5)) {
    s_instance.var_2b2ca213b7a2f082.var_9d1fbdcb2650d4e5 = 0;
  }

  str_type = function_4c94b184bfb1bf4c(s_instance);
  v_pos = s_instance.e_rotator.origin + function_b5ffe6b9ae7088da(s_instance);
  v_ang = s_instance.e_rotator.angles + function_dc445bb90ecad200(s_instance);

  switch (str_type) {
    case #"hash_842bba4c2f48ddf0":
      s_instance.var_82a51ea103c54078 = function_2e371f829f9db6b4(s_instance, v_pos, v_ang);
      break;
    case #"hash_8cfcad56b3b4065d":
      s_instance.var_82a51ea103c54078 = function_d3e5a06e0fb884c9(s_instance, v_pos, v_ang);
      break;
    case #"hash_425f82dd2bc1f2a0":
      s_instance.var_82a51ea103c54078 = function_e7d15d9a7b9ea504(s_instance, v_pos, v_ang);
      break;
    case #"hash_769eb8a21188fc4":
      var_f1a97383025ea8 = function_3a9474f36bbd95bf(s_instance);
      s_instance.var_82a51ea103c54078 = utility::spawn_model(var_f1a97383025ea8, v_pos, v_ang);
      break;
    default:
      iprintlnbold("<dev string:x7a0>");
      return;
  }

  s_instance.var_82a51ea103c54078 linkTo(s_instance.e_rotator);
  s_instance.e_rotator unlink();
  s_instance.e_rotator.angles = (s_instance.e_rotator.angles[0], s_instance.e_rotator.angles[1], 0);

  if(isDefined(s_instance.var_a190e8a030eedd0f)) {
    s_instance.var_a190e8a030eedd0f unlink();
    s_instance.var_a190e8a030eedd0f.angles = (s_instance.var_a190e8a030eedd0f.angles[0], s_instance.var_a190e8a030eedd0f.angles[1], 0);

    if(s_instance.var_a190e8a030eedd0f.var_fd1725d5f1b6482) {
      s_instance.e_rotator linkTo(s_instance.var_a190e8a030eedd0f);
      s_instance.var_a190e8a030eedd0f linkTo(host);
    }
  }

  if(str_type == "<dev string:x6d0>" && isDefined(s_instance.var_2b2ca213b7a2f082.attachmodels)) {
    s_instance.var_82a51ea103c54078.var_a59619ff66db1cd2 = [];

    foreach(var_4d0b309f1c9b7a23 in s_instance.var_2b2ca213b7a2f082.attachmodels) {
      if(!isDefined(var_4d0b309f1c9b7a23.attachmodel)) {
        continue;
      }

      str_tag = var_4d0b309f1c9b7a23.var_be147a09ee598460 ?? "<dev string:x6d7>";
      var_4d07d9e5a03d5195 = utility::spawn_model(var_4d0b309f1c9b7a23.attachmodel, s_instance.var_82a51ea103c54078.origin, s_instance.var_82a51ea103c54078.angles);
      var_4d07d9e5a03d5195 linkTo(s_instance.var_82a51ea103c54078, str_tag, function_b5ffe6b9ae7088da(var_4d0b309f1c9b7a23, 1), function_dc445bb90ecad200(var_4d0b309f1c9b7a23, 1));
      s_instance.var_82a51ea103c54078.var_a59619ff66db1cd2[s_instance.var_82a51ea103c54078.var_a59619ff66db1cd2.size] = var_4d07d9e5a03d5195;
    }
  }
}

function function_2e371f829f9db6b4(s_instance, v_pos, v_ang) {
  var_daf7dc861ce9a958 = getxhashasset(function_3a9474f36bbd95bf(s_instance));

  if(function_df63e3c9842e8497(var_daf7dc861ce9a958)) {
    entity = spawn("<dev string:x301>", v_pos);

    if(isDefined(entity)) {
      entity function_589df9c1869fcee4(1);
      entity setcharacter(var_daf7dc861ce9a958);
      entity.angles = v_ang;
    }
  }

  return entity;
}

function function_e7d15d9a7b9ea504(s_instance, v_pos, v_ang, var_fc343e6e0296c22) {
  entity = undefined;
  var_bed3c302cc7ccfd2 = undefined;

  if(isDefined(var_fc343e6e0296c22)) {
    var_bed3c302cc7ccfd2 = function_8055284ff6222e7b(var_fc343e6e0296c22);
  } else {
    var_bed3c302cc7ccfd2 = function_8055284ff6222e7b(s_instance.s_bundle.assetlist[s_instance.var_6358c7810e05e32].operatorskin);
  }

  if(isDefined(var_bed3c302cc7ccfd2)) {
    var_ffdcd064ce4b93de = isDefined(var_bed3c302cc7ccfd2.var_7ee18fd3d0f73ac0) ? getscriptbundlefieldvalue(var_bed3c302cc7ccfd2.var_7ee18fd3d0f73ac0, #"model") : undefined;
    var_d8318302fe0418c0 = isDefined(var_bed3c302cc7ccfd2.var_76515354c5a33a52) ? getscriptbundlefieldvalue(var_bed3c302cc7ccfd2.var_76515354c5a33a52, #"model") : undefined;

    if(isDefined(var_ffdcd064ce4b93de)) {
      entity = utility::spawn_model(var_ffdcd064ce4b93de, v_pos, v_ang);
    }

    if(isDefined(var_d8318302fe0418c0)) {
      entity function_589df9c1869fcee4(1);
      entity attach(var_d8318302fe0418c0, "<dev string:x300>", 1);
    }
  }

  return entity;
}

function function_d3e5a06e0fb884c9(s_instance, v_pos, v_ang) {
  operator_ref = s_instance.s_bundle.assetlist[s_instance.var_6358c7810e05e32].operator;
  var_f86a0d45a1bbf6a5 = function_3f55d413128a1ac8(operator_ref);
  entity = undefined;

  if(isDefined(var_f86a0d45a1bbf6a5.defaultskin)) {
    entity = function_e7d15d9a7b9ea504(s_instance, v_pos, v_ang, var_f86a0d45a1bbf6a5.defaultskin);
  }

  return entity;
}

function function_700f2ecb08ccc4e1(s_instance) {
  if(!isDefined(s_instance.e_rotator)) {
    s_instance.e_rotator = spawn("<dev string:x301>", s_instance.origin);
    s_instance.e_rotator.angles = s_instance.angles ?? (0, 0, 0);
  }

  if(!isDefined(s_instance.var_57ae3409d51a4a04) && isDefined(s_instance.script_linkname)) {
    s_instance.var_57ae3409d51a4a04 = spawn("<dev string:x301>", s_instance.origin);
    s_instance.var_57ae3409d51a4a04.angles = s_instance.angles;
    s_instance.var_71dd5c0eea063942 = getEntArray(s_instance.script_linkname, #script_linkto);

    foreach(ent in s_instance.var_71dd5c0eea063942) {
      ent linkTo(s_instance.var_57ae3409d51a4a04);
    }
  }
}

function function_f9a1904ad3a280b6(str_option) {
  if(!isDefined(str_option)) {
    str_option = "<dev string:x37d>";
  }

  foreach(s_instance in level.var_e3a25508acccec8a) {
    var_2b2ca213b7a2f082 = s_instance.var_2b2ca213b7a2f082;

    if(str_option == "<dev string:x362>") {
      var_2b2ca213b7a2f082.var_9d1fbdcb2650d4e5--;

      if(var_2b2ca213b7a2f082.var_9d1fbdcb2650d4e5 < 0) {
        var_2b2ca213b7a2f082.var_9d1fbdcb2650d4e5 = var_2b2ca213b7a2f082.var_3203112ef6d19b1d.size - 1;
      }

      s_instance.var_82a51ea103c54078.var_11c265f424e1882d = undefined;
    } else if(str_option == "<dev string:x37d>") {
      var_2b2ca213b7a2f082.var_9d1fbdcb2650d4e5++;

      if(var_2b2ca213b7a2f082.var_9d1fbdcb2650d4e5 > var_2b2ca213b7a2f082.var_3203112ef6d19b1d.size - 1) {
        var_2b2ca213b7a2f082.var_9d1fbdcb2650d4e5 = 0;
      }

      s_instance.var_82a51ea103c54078.var_11c265f424e1882d = undefined;
    }

    s_scene = function_f5345377ad5e75e7(s_instance);

    if(isDefined(s_scene)) {
      if(isDefined(s_instance.var_82a51ea103c54078)) {
        if(str_option == "<dev string:x3b5>") {
          var_387ccd7a0bf3bbd8 = 1;
        } else {
          var_387ccd7a0bf3bbd8 = 0;
        }

        s_instance function_bc05fd68e6a4ac22(s_scene, var_387ccd7a0bf3bbd8);
      }

      continue;
    }

    if(isDefined(s_instance.var_82a51ea103c54078) && s_instance.var_82a51ea103c54078.var_11c265f424e1882d && !s_instance.var_82a51ea103c54078.var_791da473629674a0) {
      s_instance.e_rotator scene::stop();
      s_instance.var_82a51ea103c54078 linkTo(s_instance.e_rotator);
      s_instance.var_82a51ea103c54078.var_11c265f424e1882d = undefined;
    }
  }
}

function function_bc05fd68e6a4ac22(s_scene, var_5afee459e3f197b8) {
  if(isDefined(self.e_rotator.script_scenescriptbundle)) {
    self.e_rotator scene::stop();
  }

  self.e_rotator.script_scenescriptbundle = s_scene.scene;

  if(var_5afee459e3f197b8) {
    if(self.var_82a51ea103c54078.var_11c265f424e1882d) {
      self.e_rotator thread scene::play(self.var_82a51ea103c54078, s_scene.sceneshot, s_scene.scene);
    }

    return;
  }

  if(self.var_82a51ea103c54078.var_11c265f424e1882d) {
    n_start_time = 0;
    b_paused = 1;
    self.var_82a51ea103c54078.var_11c265f424e1882d = undefined;
  } else {
    n_start_time = 0;
    b_paused = 0;
    self.var_82a51ea103c54078.var_11c265f424e1882d = 1;
  }

  self.e_rotator scene::stop();
  self.e_rotator thread scene::play(self.var_82a51ea103c54078, s_scene.sceneshot, s_scene.scene, n_start_time);
}

function function_a5a90d387847e2ab(s_instance) {
  var_2b2ca213b7a2f082 = s_instance.var_2b2ca213b7a2f082;
  var_9d1fbdcb2650d4e5 = var_2b2ca213b7a2f082.var_9d1fbdcb2650d4e5;

  if(isDefined(s_instance.var_82a51ea103c54078.var_4d07d9e5a03d5195)) {
    foreach(model in s_instance.var_82a51ea103c54078.var_a59619ff66db1cd2) {
      model delete();
    }
  }

  if(isarray(var_2b2ca213b7a2f082.var_3203112ef6d19b1d) && isDefined(var_2b2ca213b7a2f082.var_3203112ef6d19b1d[var_9d1fbdcb2650d4e5].attachmodel)) {
    s_anim = var_2b2ca213b7a2f082.var_3203112ef6d19b1d[var_9d1fbdcb2650d4e5];
    var_ed3b75c04056f6e1 = s_anim.attachmodel;
    str_tag = s_anim.var_be147a09ee598460 ?? "<dev string:x6d7>";
    s_instance.var_82a51ea103c54078.var_4d07d9e5a03d5195 = spawn("<dev string:x301>", s_instance.var_82a51ea103c54078.origin);
    s_instance.var_82a51ea103c54078.var_4d07d9e5a03d5195.angles = s_instance.var_82a51ea103c54078.angles ?? (0, 0, 0);
    var_8662368b2900e733 = function_76dacffa5342b1e2(s_instance);
    var_5c1f181df783cd09 = function_9d1f84f9b39d87c8(s_instance);
    s_instance.var_82a51ea103c54078.var_4d07d9e5a03d5195 linkTo(s_instance.var_82a51ea103c54078, str_tag, var_8662368b2900e733, var_5c1f181df783cd09);
    return;
  }

  if(isDefined(var_2b2ca213b7a2f082.attachmodel)) {
    var_ed3b75c04056f6e1 = var_2b2ca213b7a2f082.attachmodel;
    str_tag = var_2b2ca213b7a2f082.var_be147a09ee598460 ?? "<dev string:x6d7>";
    s_instance.var_82a51ea103c54078.var_4d07d9e5a03d5195 = spawn("<dev string:x301>", s_instance.var_82a51ea103c54078.origin);
    s_instance.var_82a51ea103c54078.var_4d07d9e5a03d5195.angles = s_instance.var_82a51ea103c54078.angles ?? (0, 0, 0);
    var_8662368b2900e733 = function_76dacffa5342b1e2(s_instance);
    var_5c1f181df783cd09 = function_9d1f84f9b39d87c8(s_instance);
    s_instance.var_82a51ea103c54078.var_4d07d9e5a03d5195 linkTo(s_instance.var_82a51ea103c54078, str_tag, var_8662368b2900e733, var_5c1f181df783cd09);
  }
}

function function_6785ef9c54890035() {
  if(level.var_142478e638411141 == 1) {
    level.var_142478e638411141 = 0.1;
    return;
  }

  if(level.var_142478e638411141 == 0.5) {
    level.var_142478e638411141 = 1;
    return;
  }

  if(level.var_142478e638411141 == 0.1) {
    level.var_142478e638411141 = 0.5;
  }
}

function function_aacb5ad7dd21217e() {
  level.var_9f7cbda10cd8473a -= 0.25;

  if(level.var_9f7cbda10cd8473a < 0.25) {
    level.var_9f7cbda10cd8473a = 1;
  }

  foreach(s_instance in level.var_e3a25508acccec8a) {
    if(isDefined(s_instance.var_82a51ea103c54078)) {}

    if(isDefined(s_instance.var_82a51ea103c54078.var_4d07d9e5a03d5195)) {}
  }
}

function function_a95a58012faa6423() {
  foreach(s_instance in level.var_e3a25508acccec8a) {
    var_2b2ca213b7a2f082 = s_instance.var_2b2ca213b7a2f082;

    if(var_2b2ca213b7a2f082.assettype != "<dev string:x6d0>") {
      continue;
    }

    if(isarray(var_2b2ca213b7a2f082.var_9f770fc12b4aa2fd) && var_2b2ca213b7a2f082.var_9f770fc12b4aa2fd.size > 0 && isDefined(s_instance.var_82a51ea103c54078)) {
      if(!isDefined(var_2b2ca213b7a2f082.var_be76bde4aa37d75f)) {
        var_2b2ca213b7a2f082.var_be76bde4aa37d75f = 0;
        s_instance.var_2b2ca213b7a2f082.var_e53060512f8e9039 = var_2b2ca213b7a2f082.var_9f770fc12b4aa2fd[var_2b2ca213b7a2f082.var_be76bde4aa37d75f].modelvariant;
        s_instance.var_82a51ea103c54078 setModel(s_instance.var_2b2ca213b7a2f082.var_e53060512f8e9039);
        continue;
      }

      var_2b2ca213b7a2f082.var_be76bde4aa37d75f++;

      if(var_2b2ca213b7a2f082.var_be76bde4aa37d75f >= var_2b2ca213b7a2f082.var_9f770fc12b4aa2fd.size) {
        var_2b2ca213b7a2f082.var_be76bde4aa37d75f = -1;
        s_instance.var_82a51ea103c54078 setModel(var_2b2ca213b7a2f082.model);
        s_instance.var_2b2ca213b7a2f082.var_e53060512f8e9039 = undefined;
        continue;
      }

      s_instance.var_2b2ca213b7a2f082.var_e53060512f8e9039 = var_2b2ca213b7a2f082.var_9f770fc12b4aa2fd[var_2b2ca213b7a2f082.var_be76bde4aa37d75f].modelvariant;

      if(isDefined(s_instance.var_2b2ca213b7a2f082.var_e53060512f8e9039)) {
        s_instance.var_82a51ea103c54078 setModel(s_instance.var_2b2ca213b7a2f082.var_e53060512f8e9039);
      }
    }
  }
}

# /