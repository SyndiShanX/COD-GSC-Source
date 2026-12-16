/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_cdbbc61db6e8ab4.gsc
*********************************************/

#using script_5cb6af9395d116c0;
#using scripts\common\devgui;
#using scripts\common\scene;

#namespace namespace_44fbd164fa2341e3;

function function_b94262a07ef51ab8() {
  while(!getdvarint(@ "hash_26c0d3d10c872389", 0)) {
    waitframe();
  }

  devgui::init_devgui();
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x35>", "<dev string:x4a>", &Scorpio::function_96429c231e4af458);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x59>", "<dev string:x65>", &Scorpio::function_2737405cf9fb2a23);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x71>", "<dev string:x8a>", &Scorpio::function_731dc0dcbf1e744b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x99>", "<dev string:xb1>", &Scorpio::function_876f13f543032ce2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc9>", "<dev string:xe4>", &function_bad9ca06ab1bbf18);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xfa>", "<dev string:x116>", &function_877b9a525be4f8c3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12d>", "<dev string:x14e>", &Scorpio::function_3cffc07b3e2ef150);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x160>", "<dev string:x181>", &Scorpio::function_3cffc37b3e2ef7e9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x193>", "<dev string:x1bc>", &function_86b065ddc41477ff);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1dc>", "<dev string:x20a>", &function_defa9221adee47bf);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x22f>", "<dev string:x257>", &function_f6281c6ec454b067);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x276>", "<dev string:x297>", &function_722fd098b491c49d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2ae>", "<dev string:x2d7>", &function_b361c7c0e2de6622);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2f7>", "<dev string:x325>", &function_5dabe06be5e8b9f4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x34a>", "<dev string:x372>", &function_5e76a60f29269348);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x391>", "<dev string:x3b2>", &function_e028e9fd487fa71a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3c9>", "<dev string:x3f4>", &function_8a1e271a991d0f69);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x404>", "<dev string:x42f>", &function_8a1e241a991d08d0);
  devgui::function_eaac4ba4b3caf621("<dev string:x43f>", @ "hash_50005837457e510e", 0);
  devgui::function_eaac4ba4b3caf621("<dev string:x45e>", @ "hash_2c00fccac61f2089", 0);
  devgui::function_eaac4ba4b3caf621("<dev string:x47c>", @ "hash_ba90189bd75b136c", 0);
  devgui::function_77df7fe7dd273e10();
}

function function_8a1e271a991d0f69() {
  setDvar(@ "hash_2c79bf8106ddb5da", 1);
}

function function_8a1e241a991d08d0() {
  setDvar(@ "hash_2c79bf8106ddb5da", 2);
}

function function_7726dd451bb42ab0() {
  sphere(level.players[0].origin, 60, (1, 0, 0), 0, 200);
  print3d(level.players[0].origin - (-5000, 0, 0), level.players[0].origin - level.var_12293405e87c42f3.origin, (1, 0, 0), 1, 10, 1000);
  print3d(level.players[0].origin - (-5000, 0, 300), level.players[0].angles, (0, 1, 0), 1, 10, 1000);
}

function function_ed8278e7a9ab6de8() {}

function private function_a8e005f7d464e614() {
  return level.var_12293405e87c42f3;
}

function private function_31866b883f387497() {
  return level.var_cca761f05769a6b1.scenedata.sceneobjectdata[0].activeanimation;
}

function private function_e7351743ac10d961() {
  return getdvarfloat(@ "hash_b3516b8c376d659e", 1);
}

function private function_bad9ca06ab1bbf18() {
  function_9a6e91083c23482e(&function_a8e005f7d464e614, &function_31866b883f387497, &function_e7351743ac10d961, @ "hash_81f9f0d08f84eca1");
}

function private function_c89c43ec97e1f2ea() {
  if(!isDefined(level.var_3cb7df9900f648f8)) {
    level.var_3cb7df9900f648f8 = {};
  }

  level.var_3cb7df9900f648f8.var_90c67bf672cbcdf9 = 0;
}

function private function_a9c1034b3239d2ea(text) {
  if(!isDefined(level.var_3cb7df9900f648f8)) {
    level.var_3cb7df9900f648f8 = {};
  }

  if(!isDefined(level.var_3cb7df9900f648f8.var_90c67bf672cbcdf9)) {
    level.var_3cb7df9900f648f8.var_90c67bf672cbcdf9 = 0;
  }

  level.var_3cb7df9900f648f8.var_90c67bf672cbcdf9++;
  y_pos = 30 + level.var_3cb7df9900f648f8.var_90c67bf672cbcdf9 * 18;
  printtoscreen2d(400, y_pos, text, (0.75, 0.75, 0.75), 1.2, 2);
}

function private function_23d248847e44dce6(text) {
  if(level.var_3cb7df9900f648f8.var_d4aa6fbed1583b9a) {
    if(getdvarint(level.var_3cb7df9900f648f8.var_d4aa6fbed1583b9a, 0)) {
      return;
    }
  }

  function_a9c1034b3239d2ea(text);
}

function private function_c12ca1e336ff70c4() {
  rig = level.var_3cb7df9900f648f8.rig;
  xanim = level.var_3cb7df9900f648f8.xanim;
  var_74bc5db43a9207cf = level.var_3cb7df9900f648f8.rate;
  timefrac = rig getanimtime(xanim);
  durationseconds = getanimlength(xanim);
  timeseconds = durationseconds * timefrac;
  timefrac = round(timefrac, 0.01);
  durationseconds = round(durationseconds, 0.1);
  timeseconds = round(timeseconds, 0.1);
  function_23d248847e44dce6("<dev string:x49a>" + getxhashsourcename(getanimname(xanim)));
  function_23d248847e44dce6("<dev string:x4a1>" + timefrac + "<dev string:x4ad>" + timeseconds + "<dev string:x4bb>" + durationseconds);
}

function function_8d8e52699754b9c7(rig) {
  if(level.var_3cb7df9900f648f8.rig == rig) {
    if(level.var_3cb7df9900f648f8.var_22f6e4262efc002d || level.var_3cb7df9900f648f8.var_5c189a8b6d1ddd50) {
      return 1;
    }
  }
}

function private function_da7f330033834065(var_b5e0e4a9c84bc91e, var_cbd7d20f3a185cbf, var_dd77a48ad83d048b, var_d4aa6fbed1583b9a) {
  if(!isDefined(var_d4aa6fbed1583b9a)) {
    var_d4aa6fbed1583b9a = undefined;
  }

  if(level.var_3cb7df9900f648f8.enabled) {
    function_877b9a525be4f8c3();
    return;
  }

  function_9a6e91083c23482e(var_b5e0e4a9c84bc91e, var_cbd7d20f3a185cbf, var_dd77a48ad83d048b, var_d4aa6fbed1583b9a);
}

function private function_877b9a525be4f8c3() {
  level notify(#"hash_c77d7fd9a519a76c");
  level.var_3cb7df9900f648f8.enabled = 0;
  level.var_3cb7df9900f648f8 = undefined;
  iprintln("<dev string:x4bf>");
}

function private function_9a6e91083c23482e(var_b5e0e4a9c84bc91e, var_cbd7d20f3a185cbf, var_dd77a48ad83d048b, var_d4aa6fbed1583b9a) {
  if(!isDefined(var_d4aa6fbed1583b9a)) {
    var_d4aa6fbed1583b9a = undefined;
  }

  level endon(#"hash_c77d7fd9a519a76c");
  assert(isfunction(var_b5e0e4a9c84bc91e));

  if(!isfunction(var_b5e0e4a9c84bc91e)) {
    return;
  }

  assert(isfunction(var_cbd7d20f3a185cbf));

  if(!isfunction(var_cbd7d20f3a185cbf)) {
    return;
  }

  assert(isfunction(var_dd77a48ad83d048b));

  if(!isfunction(var_dd77a48ad83d048b)) {
    return;
  }

  iprintln("<dev string:x4d7>");

  if(!isDefined(level.var_3cb7df9900f648f8)) {
    level.var_3cb7df9900f648f8 = {};
  }

  var_3cb7df9900f648f8 = level.var_3cb7df9900f648f8;
  var_3cb7df9900f648f8.enabled = 1;
  var_3cb7df9900f648f8.rig = undefined;
  var_3cb7df9900f648f8.xanim = undefined;
  var_3cb7df9900f648f8.var_22f6e4262efc002d = 0;
  var_3cb7df9900f648f8.var_5c189a8b6d1ddd50 = 0;
  var_3cb7df9900f648f8.rate = 4;
  var_3cb7df9900f648f8.var_d4aa6fbed1583b9a = var_d4aa6fbed1583b9a;
  var_3cb7df9900f648f8.var_9fa04c892b605df7 = 0;
  var_3cb7df9900f648f8.var_1161c85c7efe0000 = 0;
  function_c89c43ec97e1f2ea();
  player = level.players[0];
  var_3cb7df9900f648f8.rig = [[var_b5e0e4a9c84bc91e]]();

  while(!isent(level.var_3cb7df9900f648f8.rig)) {
    function_c89c43ec97e1f2ea();
    function_23d248847e44dce6("<dev string:x4ee>");
    level.var_3cb7df9900f648f8.rig = [[var_b5e0e4a9c84bc91e]]();
    waitframe();
  }

  while(var_3cb7df9900f648f8.enabled) {
    var_3cb7df9900f648f8.xanim = [[var_cbd7d20f3a185cbf]]();

    while(var_3cb7df9900f648f8.enabled && !isanimation(var_3cb7df9900f648f8.xanim)) {
      function_c89c43ec97e1f2ea();
      function_23d248847e44dce6("<dev string:x517>");
      var_3cb7df9900f648f8.xanim = [[var_cbd7d20f3a185cbf]]();
      waitframe();
    }

    var_3b6022bfddd285c2 = player buttonPressed("<dev string:x542>");
    var_ec4051f4fea9333c = player buttonPressed("<dev string:x54d>");
    var_3cb7df9900f648f8.var_5c189a8b6d1ddd50 = var_3b6022bfddd285c2 || var_ec4051f4fea9333c;
    var_868d2356440bf8c9 = var_3cb7df9900f648f8.var_9fa04c892b605df7;
    var_3cb7df9900f648f8.var_9fa04c892b605df7 = player buttonPressed("<dev string:x557>");
    var_79c6e0f74b8c8ef0 = var_3cb7df9900f648f8.var_9fa04c892b605df7 && !var_868d2356440bf8c9;
    var_49fa5fbc35916f2 = var_3cb7df9900f648f8.var_1161c85c7efe0000;
    var_3cb7df9900f648f8.var_1161c85c7efe0000 = player buttonPressed("<dev string:x561>");
    var_eb4eb742758b725 = var_3cb7df9900f648f8.var_1161c85c7efe0000 && !var_49fa5fbc35916f2;

    if(var_79c6e0f74b8c8ef0) {
      var_3cb7df9900f648f8.var_22f6e4262efc002d = !var_3cb7df9900f648f8.var_22f6e4262efc002d;
    }

    if(var_eb4eb742758b725) {
      var_3cb7df9900f648f8.rate *= 2;

      if(var_3cb7df9900f648f8.rate > 32) {
        var_3cb7df9900f648f8.rate = 4;
      }
    }

    function_c89c43ec97e1f2ea();
    function_23d248847e44dce6("<dev string:x569>");
    function_23d248847e44dce6("<dev string:x596>" + "<dev string:x542>" + "<dev string:x5a1>" + "<dev string:x54d>" + "<dev string:x5a9>");
    function_23d248847e44dce6("<dev string:x561>" + "<dev string:x5b2>" + "<dev string:x557>" + "<dev string:x5c7>");
    function_23d248847e44dce6("<dev string:x5d6>" + var_3cb7df9900f648f8.rate);
    walkanimrate = [[var_dd77a48ad83d048b]]();

    if(!isnumber(walkanimrate)) {
      assertmsg("<dev string:x5e3>");
      function_877b9a525be4f8c3();
      return;
    }

    var_708d2a1c35682c72 = walkanimrate * var_3cb7df9900f648f8.rate;

    if(var_3b6022bfddd285c2) {
      var_3cb7df9900f648f8.rig setanimrate(var_3cb7df9900f648f8.xanim, var_708d2a1c35682c72);
      function_23d248847e44dce6("<dev string:x61e>" + var_708d2a1c35682c72);
    } else if(var_ec4051f4fea9333c) {
      timefrac = var_3cb7df9900f648f8.rig getanimtime(var_3cb7df9900f648f8.xanim);
      durationseconds = getanimlength(var_3cb7df9900f648f8.xanim);
      timeseconds = durationseconds * timefrac;
      var_667e89509092e206 = var_708d2a1c35682c72 * level.framedurationseconds;
      var_ca4e9d9fb81940e = max(0, timeseconds - var_667e89509092e206);
      var_a40257ac49acaaad = var_ca4e9d9fb81940e / durationseconds;
      var_3cb7df9900f648f8.rig setanimrate(var_3cb7df9900f648f8.xanim, 0);
      var_3cb7df9900f648f8.rig setanimtime(var_3cb7df9900f648f8.xanim, var_a40257ac49acaaad);
      function_23d248847e44dce6("<dev string:x63c>" + var_708d2a1c35682c72 * -1);
    } else if(var_3cb7df9900f648f8.var_22f6e4262efc002d) {
      var_3cb7df9900f648f8.rig setanimrate(var_3cb7df9900f648f8.xanim, 0);
      function_23d248847e44dce6("<dev string:x654>");
    } else {
      var_3cb7df9900f648f8.rig setanimrate(var_3cb7df9900f648f8.xanim, walkanimrate);
      function_23d248847e44dce6("<dev string:x66a>" + walkanimrate);
    }

    function_c12ca1e336ff70c4();
    waitframe();
  }
}

function function_370aece3766eb77() {}

function function_86b065ddc41477ff() {
  self notify(#"hash_6188eee1c273bf5b");
  self endon(#"hash_6188eee1c273bf5b");

  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  Scorpio::function_731dc0dcbf1e744b();
  level endon(#"scorpio_scene_stopped");
  level.var_cca761f05769a6b1.origin = (0, 0, 0);
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1 scene::set_scriptbundle("scene_sat_wc_scorpio_path01");

  foreach(var_4a1ad098d589a970 in level.var_56174d118d349e38) {
    level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, var_4a1ad098d589a970, "scorpio", 1);
  }

  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_headlaunch", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_exit_finish", "scorpio", 1);

  do {
    level thread Scorpio::function_4ae2405defa657d();
    level.var_12293405e87c42f3 notify(#"scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [18, 19]);
    wait 6.6;
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [20]);
    level.var_12293405e87c42f3 notify(#"scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [38, 39]);
    wait 6.6;
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [40]);
    level.var_12293405e87c42f3 notify(#"scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [55, 56]);
    wait 6.6;
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [57]);
    level thread Scorpio::function_af48c80740390e44();
  }
  while(getdvarint(@ "hash_fb3081b870a26896", 0));
}

function function_defa9221adee47bf() {
  self notify(#"hash_16671835745694d7");
  self endon(#"hash_16671835745694d7");

  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  Scorpio::function_731dc0dcbf1e744b();
  level endon(#"scorpio_scene_stopped");
  level.var_cca761f05769a6b1.origin = (0, 0, 0);
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1 scene::set_scriptbundle("scene_sat_wc_scorpio_path01");

  foreach(var_4a1ad098d589a970 in level.var_56174d118d349e38) {
    level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, var_4a1ad098d589a970, "scorpio", 1);
  }

  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_headlaunch", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_exit_finish", "scorpio", 1);

  do {
    level thread Scorpio::function_4ae2405defa657d();
    level.var_12293405e87c42f3 notify(#"scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [18, 19]);
    wait 6.6;
    level.players[0] playxcam("sat_wc_cin_scorpio_path01_a_head_launch_end_xcam", 0, level.var_cca761f05769a6b1.origin, level.var_cca761f05769a6b1.angles);
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [20]);
    level.var_12293405e87c42f3 notify(#"scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [38, 39]);
    wait 6.6;
    level.players[0] playxcam("sat_wc_cin_scorpio_path01_b_head_launch_end_xcam", 0, (-1390.93, -29410.9, 4628.5), (0, 0, 0));
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [40]);
    level.var_12293405e87c42f3 notify(#"scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [55, 56]);
    wait 6.6;
    level.players[0] playxcam("sat_wc_cin_scorpio_path01_c_head_launch_end_xcam", 0, (9409.88, -42439.6, 5890.95), (0, 0, 0));
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [57]);
    level thread Scorpio::function_af48c80740390e44();
  }
  while(getdvarint(@ "hash_fb3081b870a26896", 0));
}

function function_f6281c6ec454b067() {
  self notify(#"hash_61842e92afb81613");
  self endon(#"hash_61842e92afb81613");

  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  Scorpio::function_731dc0dcbf1e744b();
  level endon(#"scorpio_scene_stopped");
  level.var_cca761f05769a6b1.origin = (0, 0, 0);
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1 scene::set_scriptbundle("scene_sat_wc_scorpio_path01");

  foreach(var_4a1ad098d589a970 in level.var_56174d118d349e38) {
    level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, var_4a1ad098d589a970, "scorpio", 1);
  }

  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp_loop", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_beam_start", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_beam_stop", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_attack_beam", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp_a", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp_b", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_laser_a", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_laser_b", "scorpio", 1);

  do {
    level thread Scorpio::function_4ae2405defa657d();
    level.var_12293405e87c42f3 notify(#"scorpio_stomp_a");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [12, 13]);
    wait 10.133;
    wait getdvarfloat(@ "hash_e13b1ba78c68a912", 0);
    level.var_12293405e87c42f3 notify(#"scorpio_laser_a");
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [14]);
    level.var_12293405e87c42f3 notify(#"scorpio_attack_beam");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [15, 16]);
    wait 11.3333;
    level.var_12293405e87c42f3 thread Scorpio::function_232cdd9c622061e4();
    wait getdvarfloat(@ "hash_f4cd847bec922ddc", 0);
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [17]);
    level.var_12293405e87c42f3 notify(#"scorpio_stomp_b");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [32, 33]);
    wait 10.133;
    wait getdvarfloat(@ "hash_e13b1ba78c68a912", 0);
    level.var_12293405e87c42f3 notify(#"scorpio_laser_b");
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [34]);
    level.var_12293405e87c42f3 notify(#"scorpio_attack_beam");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [35, 36]);
    wait 11.3447;
    level.var_12293405e87c42f3 thread Scorpio::function_232cdd9c622061e4();
    wait getdvarfloat(@ "hash_f4cd847bec922ddc", 0);
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [37]);
    level thread Scorpio::function_af48c80740390e44();
  }
  while(getdvarint(@ "hash_fb3081b870a26896", 0));
}

function function_722fd098b491c49d() {
  self notify(#"hash_fcc35f6aa0894049");
  self endon(#"hash_fcc35f6aa0894049");

  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  Scorpio::function_731dc0dcbf1e744b();
  level endon(#"scorpio_scene_stopped");
  level.var_cca761f05769a6b1.origin = (0, 0, 0);
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1 scene::set_scriptbundle("scene_sat_wc_scorpio_path01");

  foreach(var_4a1ad098d589a970 in level.var_56174d118d349e38) {
    level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, var_4a1ad098d589a970, "scorpio", 1);
  }

  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_path_start", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_exit_finish", "scorpio", 1);

  do {
    level thread Scorpio::function_4ae2405defa657d();
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [58]);
    level.var_12293405e87c42f3 waittill(#"scorpio_exit_finish");
    level thread Scorpio::function_af48c80740390e44();

    if(!getdvarint(@ "hash_26c0d3d10c872389", 0)) {
      Scorpio::function_96429c231e4af458();
      return;
    }
  }
  while(getdvarint(@ "hash_fb3081b870a26896", 0));
}

function function_b361c7c0e2de6622() {
  self notify(#"hash_b92109c3d286f1c5");
  self endon(#"hash_b92109c3d286f1c5");

  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  Scorpio::function_731dc0dcbf1e744b();
  level endon(#"scorpio_scene_stopped");
  level.var_cca761f05769a6b1.origin = (0, 0, 0);
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1 scene::set_scriptbundle("scene_sat_wc_scorpio_path02");

  foreach(var_4a1ad098d589a970 in level.var_56174d118d349e38) {
    level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, var_4a1ad098d589a970, "scorpio", 1);
  }

  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_headlaunch", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_exit_finish", "scorpio", 1);

  do {
    level thread Scorpio::function_4ae2405defa657d();
    level.var_12293405e87c42f3 notify(#"scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [18, 19]);
    wait 6.6;
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [20]);
    level.var_12293405e87c42f3 notify(#"scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [38, 39]);
    wait 6.6;
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [40]);
    level.var_12293405e87c42f3 notify(#"scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [52, 53]);
    wait 6.6;
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [54]);
    level thread Scorpio::function_af48c80740390e44();
  }
  while(getdvarint(@ "hash_fb3081b870a26896", 0));
}

function function_5dabe06be5e8b9f4() {
  self notify(#"hash_7cb4559fd430f5db");
  self endon(#"hash_7cb4559fd430f5db");

  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  Scorpio::function_731dc0dcbf1e744b();
  level endon(#"scorpio_scene_stopped");
  level.var_cca761f05769a6b1.origin = (0, 0, 0);
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1 scene::set_scriptbundle("scene_sat_wc_scorpio_path02");

  foreach(var_4a1ad098d589a970 in level.var_56174d118d349e38) {
    level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, var_4a1ad098d589a970, "scorpio", 1);
  }

  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_headlaunch", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_exit_finish", "scorpio", 1);

  do {
    level thread Scorpio::function_4ae2405defa657d();
    level.var_12293405e87c42f3 notify(#"scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [18, 19]);
    wait 6.6;
    level.players[0] playxcam("sat_wc_cin_scorpio_path02_a_head_launch_end_xcam", 0, level.var_cca761f05769a6b1.origin, level.var_cca761f05769a6b1.angles);
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [20]);
    level.var_12293405e87c42f3 notify(#"scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [38, 39]);
    wait 6.6;
    level.players[0] playxcam("sat_wc_cin_scorpio_path02_b_head_launch_end_xcam", 0, (31823, 16593.3, 5329.44), (0, 0, 0));
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [40]);
    level.var_12293405e87c42f3 notify(#"scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [52, 53]);
    wait 6.6;
    level.players[0] playxcam("sat_wc_cin_scorpio_path02_c_head_launch_end_xcam", 0, (16760, 17241.7, 4531.61), (0, 0, 0));
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [54]);
    level thread Scorpio::function_af48c80740390e44();
  }
  while(getdvarint(@ "hash_fb3081b870a26896", 0));
}

function function_5e76a60f29269348() {
  self notify(#"hash_5b974bec5222d8c4");
  self endon(#"hash_5b974bec5222d8c4");

  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  Scorpio::function_731dc0dcbf1e744b();
  level endon(#"scorpio_scene_stopped");
  level.var_cca761f05769a6b1.origin = (0, 0, 0);
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1 scene::set_scriptbundle("scene_sat_wc_scorpio_path02");

  foreach(var_4a1ad098d589a970 in level.var_56174d118d349e38) {
    level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, var_4a1ad098d589a970, "scorpio", 1);
  }

  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp_loop", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_beam_start", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_beam_stop", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_attack_beam", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp_a", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp_b", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_laser_a", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_laser_b", "scorpio", 1);

  do {
    level thread Scorpio::function_4ae2405defa657d();
    level.var_12293405e87c42f3 notify(#"scorpio_stomp_a");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [12, 13]);
    wait 10.133;
    wait getdvarfloat(@ "hash_e13b1ba78c68a912", 0);
    level.var_12293405e87c42f3 notify(#"scorpio_laser_a");
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [14]);
    level.var_12293405e87c42f3 notify(#"scorpio_attack_beam");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [15, 16]);
    wait 11.3333;
    level.var_12293405e87c42f3 thread Scorpio::function_232cdd9c622061e4();
    wait getdvarfloat(@ "hash_f4cd847bec922ddc", 0);
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [17]);
    level.var_12293405e87c42f3 notify(#"scorpio_stomp_b");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [32, 33]);
    wait 10.133;
    wait getdvarfloat(@ "hash_e13b1ba78c68a912", 0);
    level.var_12293405e87c42f3 notify(#"scorpio_laser_b");
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [34]);
    level.var_12293405e87c42f3 notify(#"scorpio_attack_beam");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [35, 36]);
    wait 11.3447;
    level.var_12293405e87c42f3 thread Scorpio::function_232cdd9c622061e4();
    wait getdvarfloat(@ "hash_f4cd847bec922ddc", 0);
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [37]);
    level thread Scorpio::function_af48c80740390e44();
  }
  while(getdvarint(@ "hash_fb3081b870a26896", 0));
}

function function_e028e9fd487fa71a() {
  self notify(#"hash_c9673f82d77446");
  self endon(#"hash_c9673f82d77446");

  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  Scorpio::function_731dc0dcbf1e744b();
  level endon(#"scorpio_scene_stopped");
  level.var_cca761f05769a6b1.origin = (0, 0, 0);
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1 scene::set_scriptbundle("scene_sat_wc_scorpio_path02");

  foreach(var_4a1ad098d589a970 in level.var_56174d118d349e38) {
    level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, var_4a1ad098d589a970, "scorpio", 1);
  }

  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_path_start", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_exit_finish", "scorpio", 1);

  do {
    level thread Scorpio::function_4ae2405defa657d();
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [55]);
    level.var_12293405e87c42f3 waittill(#"scorpio_exit_finish");
    level thread Scorpio::function_af48c80740390e44();

    if(!getdvarint(@ "hash_26c0d3d10c872389", 0)) {
      Scorpio::function_96429c231e4af458();
      return;
    }
  }
  while(getdvarint(@ "hash_fb3081b870a26896", 0));
}

function function_14621e4ec6cb5265() {
  self notify(#"hash_b47f4e498c97abea");
  self endon(#"hash_b47f4e498c97abea");

  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  Scorpio::function_731dc0dcbf1e744b();
  level endon(#"scorpio_scene_stopped");
  level.var_cca761f05769a6b1.origin = (0, 0, 0);
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1 scene::set_scriptbundle("scene_sat_wc_cin_scorpio");

  foreach(var_4a1ad098d589a970 in level.var_56174d118d349e38) {
    level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, var_4a1ad098d589a970, "scorpio", 1);
  }

  do {
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [0, 1]);
    wait 0.1;
  }
  while(getdvarint(@ "hash_fb3081b870a26896", 0));
}

function function_8f5a1c9bad508d46() {
  self notify(#"hash_9f91f4fd384a1a02");
  self endon(#"hash_9f91f4fd384a1a02");

  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  Scorpio::function_731dc0dcbf1e744b();
  level endon(#"scorpio_scene_stopped");
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1.origin = level.var_12293405e87c42f3.origin ?? (0, 0, 0);
  level.var_cca761f05769a6b1 scene::set_scriptbundle("scene_sat_wc_cin_scorpio");

  do {
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, "exit");
    wait 0.1;
  }
  while(getdvarint(@ "hash_fb3081b870a26896", 0));
}

function function_5e5184ddbcce0ccd() {
  self notify(#"hash_aac967d9156a7e59");
  self endon(#"hash_aac967d9156a7e59");

  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  Scorpio::function_731dc0dcbf1e744b();
  level endon(#"scorpio_scene_stopped");
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1.origin = level.var_12293405e87c42f3.origin ?? (0, 0, 0);
  level.var_cca761f05769a6b1 scene::set_scriptbundle("sat_wc_cin_scorpio_head_launch_modular");

  do {
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3);
    wait getdvarfloat(@ "hash_eed18867766a125f", 3.3);
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, "end");
  }
  while(getdvarint(@ "hash_fb3081b870a26896", 0));
}

function function_9692ea19a4ca0369() {
  self notify(#"hash_437f20ded5cea006");
  self endon(#"hash_437f20ded5cea006");

  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  Scorpio::function_731dc0dcbf1e744b();
  level endon(#"scorpio_scene_stopped");
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1.origin = level.var_12293405e87c42f3.origin ?? (0, 0, 0);
  level.var_cca761f05769a6b1 scene::set_scriptbundle("scene_sat_wc_cin_scorpio_attack_laser");
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_beam_start", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_beam_stop", "scorpio", 1);

  do {
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3);
    wait getdvarfloat(@ "hash_f4cd847bec922ddc", 1);
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, "end");
  }
  while(getdvarint(@ "hash_fb3081b870a26896", 0));
}

function function_a0b760b73e1c156f() {
  self notify(#"hash_195921606efcd19b");
  self endon(#"hash_195921606efcd19b");
  Scorpio::function_731dc0dcbf1e744b();
  level endon(#"scorpio_scene_stopped");
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1.origin = level.var_12293405e87c42f3.origin ?? (0, 0, 0);
  level.var_cca761f05769a6b1 scene::set_scriptbundle("scene_sat_wc_cin_scorpio_attack_stomp");

  do {
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3);
    wait getdvarfloat(@ "hash_e13b1ba78c68a912", 1);
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, "end");
  }
  while(getdvarint(@ "hash_fb3081b870a26896", 0));
}

function function_f0624e90144541c2() {
  if(!getdvarint(@ "hash_fb3081b870a26896", 0)) {
    iprintlnbold("<dev string:x680>");

    setDvar(@ "hash_fb3081b870a26896", 1);
    return;
  }

  iprintlnbold("<dev string:x696>");

  setDvar(@ "hash_fb3081b870a26896", 0);
}