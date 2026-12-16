/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_21eb8cfd25d4abbc.gsc
**********************************************/

#using script_48554021bb847168;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\mp\utility\game_utility;

#namespace namespace_65874e704742c645;

function function_3111a875ed39ca98(player) {
  if(!isDefined(player)) {
    player = undefined;
  }

  if(function_2e790a824b317ac7()) {
    iprintlnbold("<dev string:x24>");
    return 0;
  }

  if(!isDefined(player)) {
    if(isDefined(level.player)) {
      player = level.player;
    } else {
      assertmsg("<dev string:x52>");
      return 0;
    }
  }

  level.var_79a7df24cab1169 = 1;
  function_3eeced085d3ef8d1();

  if(level.var_cfe681c01d8bfc7.size > 0) {
    function_9dd492d7010b65e9(1);
  } else {
    function_9dd492d7010b65e9(0);
  }

  if(!player isnoclip()) {
    adddebugcommand("<dev string:x91>");
  }

  level.var_4b3ed0f0ce3a332d = 0;

  if(getdvarint(@ "hash_90dfd1b7dc84670e", 0) == 0) {
    setDvar(@ "hash_90dfd1b7dc84670e", 1);
    level.var_4b3ed0f0ce3a332d = 1;
  }

  iprintlnbold("<dev string:x98>");
  thread function_f08a5b8a62a3eb93(player);
  thread function_956eddd69a41f9aa();
  thread function_2b7bccab33958ac9(player);
  thread function_e6d66b272a5deb0f(player);
  return 1;
}

function function_ade64709c250c57c() {
  if(!function_2e790a824b317ac7()) {
    iprintlnbold("<dev string:xb7>");
    return;
  }

  level notify(#"hash_4977a9b9fec23be5");
  level.var_79a7df24cab1169 = 0;

  if(level.player isnoclip()) {
    adddebugcommand("<dev string:x91>");
  }

  if(level.var_4b3ed0f0ce3a332d) {
    setDvar(@ "hash_90dfd1b7dc84670e", 0);
    level.var_4b3ed0f0ce3a332d = 0;
  }
}

function function_c99d3717aef15779(var_3847dc3575656408, callbackfunction, var_5c6cf7b8db65a693) {
  if(!isDefined(var_5c6cf7b8db65a693)) {
    var_5c6cf7b8db65a693 = undefined;
  }

  function_3eeced085d3ef8d1();

  if(isDefined(level.var_85d34f97cc5b9f58[var_3847dc3575656408])) {
    assertmsg("<dev string:xf0>" + var_3847dc3575656408 + "<dev string:x111>");
    return;
  }

  var_9a8e8223d3ab1f69 = spawnStruct();
  var_9a8e8223d3ab1f69.name_id = var_3847dc3575656408;
  var_9a8e8223d3ab1f69.var_5c6cf7b8db65a693 = var_5c6cf7b8db65a693;

  if(isDefined(callbackfunction)) {
    var_9a8e8223d3ab1f69.callbackfunction = callbackfunction;
  } else {
    var_9a8e8223d3ab1f69.callbackfunction = &function_5a8eb6f6cc479751;
  }

  if(level.var_8c42a960acf49218 == -1) {
    var_9a8e8223d3ab1f69.isselected = 1;
    level.var_8c42a960acf49218 = 0;
  } else {
    var_9a8e8223d3ab1f69.isselected = 0;
  }

  level.var_cfe681c01d8bfc7[level.var_cfe681c01d8bfc7.size] = var_9a8e8223d3ab1f69;
  level.var_85d34f97cc5b9f58[var_3847dc3575656408] = var_9a8e8223d3ab1f69;

  if(function_6588ab738d9d9616() == 0 && function_6588ab738d9d9616() != 2) {
    function_9dd492d7010b65e9(1);
  }
}

function function_a1d4c1249f95b42e() {
  level.var_cfe681c01d8bfc7 = [];
  level.var_85d34f97cc5b9f58 = [];
  level.var_8c42a960acf49218 = -1;

  if(function_2e790a824b317ac7()) {
    function_9dd492d7010b65e9(0);
  }
}

function function_b4d340c670f105dd() {
  function_3eeced085d3ef8d1();
  devgui::function_9082edeb5db93280("<dev string:x13c>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x159>", "<dev string:x16a>", &function_88c0263d38c20a4a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x183>", "<dev string:x197>", &function_b857b2a82ebfa5b1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1b3>", "<dev string:x1b9>", &function_3111a875ed39ca98);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1c7>", "<dev string:x1d3>", &function_61949f908e3a058e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1e0>", "<dev string:x1e5>", &function_2db5ebdfbe0ed451);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1f2>", "<dev string:x1f7>", &function_fb0e1c80b584d743);
  devgui::function_77df7fe7dd273e10();
  namespace_ea83ef75335221dd::function_52defaf90913e64f("<dev string:x204>", "<dev string:x231>", "<dev string:x231>", "<dev string:x248>", function_5a5281810874254f(), &function_51c52a494f7db380);
}

function function_88c0263d38c20a4a() {
  function_de6ee02f9fb0e262(function_5a5281810874254f());
}

function function_b857b2a82ebfa5b1() {
  foreach(trigger_struct in level.var_6e17524d1c295d26) {
    trigger_struct.trigger delete();
  }

  level.var_6e17524d1c295d26 = [];
}

function private function_61949f908e3a058e() {
  function_2db5ebdfbe0ed451();
  function_ade64709c250c57c();
}

function private function_cda6be842e63a59c() {
  return level.var_2411cdfb44cb75ba;
}

function function_5a5281810874254f() {
  return "<dev string:x24d>" + game_utility::getmapname() + "<dev string:x262>";
}

function private function_2e790a824b317ac7() {
  return istrue(level.var_79a7df24cab1169);
}

function private function_d3614fcb4245ae4a() {
  if(isDefined(level.var_8c42a960acf49218) && isDefined(level.var_cfe681c01d8bfc7) && level.var_cfe681c01d8bfc7.size > 0) {
    return level.var_cfe681c01d8bfc7[level.var_8c42a960acf49218];
  }

  return;
}

function private function_5a8eb6f6cc479751(player) {
  iprintlnbold("<dev string:x27a>");
}

function private function_3eeced085d3ef8d1() {
  if(!isDefined(level.var_6e17524d1c295d26)) {
    level.var_6e17524d1c295d26 = [];
  }

  if(!isDefined(level.var_cfe681c01d8bfc7)) {
    level.var_cfe681c01d8bfc7 = [];
  }

  if(!isDefined(level.var_85d34f97cc5b9f58)) {
    level.var_85d34f97cc5b9f58 = [];
  }

  if(!isDefined(level.var_8c42a960acf49218)) {
    level.var_8c42a960acf49218 = -1;
  }

  if(!isDefined(level.var_2411cdfb44cb75ba)) {
    Files = function_73796ddfbc223146(function_5a5281810874254f(), "<dev string:x296>" + "<dev string:x248>");

    if(Files.size > 0) {
      level.var_2411cdfb44cb75ba = Files[0];
      return;
    }

    level.var_2411cdfb44cb75ba = namespace_ea83ef75335221dd::function_5f9b63ec7a92782b(game_utility::getmapname() + "<dev string:x298>" + "<dev string:x231>", "<dev string:x248>", function_5a5281810874254f());
  }
}

function private function_a7cf8078b3c43b7a(key_name) {
  return level.var_85d34f97cc5b9f58[key_name];
}

function private function_fbad3dfd136b8633(direction) {
  if(level.var_cfe681c01d8bfc7.size == 0) {
    return;
  }

  if(direction == "<dev string:x29a>") {
    var_a831acb71413c862 = function_d3614fcb4245ae4a();
    var_a831acb71413c862.isselected = 0;
    level.var_8c42a960acf49218 += 1;

    if(level.var_8c42a960acf49218 >= level.var_cfe681c01d8bfc7.size) {
      level.var_8c42a960acf49218 = 0;
    }

    var_8131ee2912fd9e51 = function_d3614fcb4245ae4a();
    var_8131ee2912fd9e51.isselected = 1;
    return;
  }

  if(direction == "<dev string:x29f>") {
    var_a831acb71413c862 = function_d3614fcb4245ae4a();
    var_a831acb71413c862.isselected = 0;
    level.var_8c42a960acf49218 -= 1;

    if(level.var_8c42a960acf49218 < 0) {
      level.var_8c42a960acf49218 = level.var_cfe681c01d8bfc7.size - 1;
    }

    var_8131ee2912fd9e51 = function_d3614fcb4245ae4a();
    var_8131ee2912fd9e51.isselected = 1;
  }
}

function private function_9dd492d7010b65e9(newstate) {
  level.var_c31a0c8c348ea75c = newstate;
  iprintlnbold("<dev string:x2a2>");
}

function private function_6588ab738d9d9616() {
  if(!isDefined(level.var_c31a0c8c348ea75c)) {
    level.var_c31a0c8c348ea75c = 0;
  }

  return level.var_c31a0c8c348ea75c;
}

function private function_f08a5b8a62a3eb93(player) {
  player endon(#"disconnect");
  level endon(#"game_ended");
  level endon(#"hash_4977a9b9fec23be5");
  var_df498d4b49f7a350 = 0;

  for(;;) {
    var_77fa0e3cca43db98 = function_6588ab738d9d9616();

    if(var_77fa0e3cca43db98 == 0) {
      wait 1.5;
      continue;
    }

    start = player getEye() + (7, 7, 7);
    end = start + vectorNormalize(anglesToForward(player getplayerangles())) * 2000;
    [hit_position, hit_trigger] = function_54add41d236dc7cb(player, start, end);
    var_87c2f2b6e964f3d6 = isDefined(hit_position);
    var_13a23fff146f0bf5 = (1, 0, 0);
    var_19aa55953c3b56e2 = 0;

    if(var_87c2f2b6e964f3d6) {
      if(var_77fa0e3cca43db98 == 1) {
        var_19aa55953c3b56e2 = !isDefined(hit_trigger);
      } else if(var_77fa0e3cca43db98 == 2) {
        var_19aa55953c3b56e2 = isDefined(hit_trigger);
      }

      if(var_19aa55953c3b56e2) {
        var_13a23fff146f0bf5 = (0, 1, 0);

        if(var_77fa0e3cca43db98 == 1) {
          var_2ff444dc00497889 = function_d3614fcb4245ae4a();

          if(isDefined(var_2ff444dc00497889)) {
            print3d(hit_position, "<dev string:x2b5>" + var_2ff444dc00497889.name_id, (0, 0, 1), 1, 1, 1, 1);
          }
        } else if(var_77fa0e3cca43db98 == 2) {
          var_13a23fff146f0bf5 = (0, 1, 0);
          print3d(hit_position, "<dev string:x2bc>", (0, 0, 1), 1, 1, 1, 1);
        }
      }

      if(var_77fa0e3cca43db98 == 2) {
        sphere(hit_position, 25, var_13a23fff146f0bf5, 0, 1);
      } else if(var_77fa0e3cca43db98 == 1) {
        sphere(hit_position, 50, var_13a23fff146f0bf5, 0, 1);
      }
    }

    line(start, end, var_13a23fff146f0bf5, 1, 0, 1);

    if(var_19aa55953c3b56e2 && player buttonPressed("<dev string:x2c3>")) {
      if(!var_df498d4b49f7a350) {
        if(var_77fa0e3cca43db98 == 1) {
          var_2ff444dc00497889 = function_d3614fcb4245ae4a();

          if(isDefined(var_2ff444dc00497889)) {
            thread spawntrigger(player, hit_position, var_2ff444dc00497889.callbackfunction, var_2ff444dc00497889.name_id, var_2ff444dc00497889.var_5c6cf7b8db65a693);
          }
        } else if(var_77fa0e3cca43db98 == 2) {
          removetrigger(hit_trigger);
        }
      }

      var_df498d4b49f7a350 = 1;
    } else {
      var_df498d4b49f7a350 = 0;
    }

    waitframe();
  }
}

function private function_54add41d236dc7cb(player, start, end) {
  hit_trigger = undefined;
  hit_position = undefined;
  var_87c2f2b6e964f3d6 = undefined;
  var_13a23fff146f0bf5 = (1, 0, 0);
  raycast_results = physics_raycast(start, end, trace::create_default_contents(), player, 0, "<dev string:x2ca>");
  var_87c2f2b6e964f3d6 = raycast_results.size > 0 && isDefined(raycast_results[0]["<dev string:x2df>"]);

  if(var_87c2f2b6e964f3d6) {
    hit_position = raycast_results[0]["<dev string:x2df>"];
  }

  foreach(trigger_struct in level.var_6e17524d1c295d26) {
    if(math::segmentvssphere(start, end, trigger_struct.trigger.origin, 50)) {
      hit_trigger = trigger_struct.trigger;
      break;
    }
  }

  return [hit_position, hit_trigger];
}

function private spawntrigger(player, origin, callbackfunction, name_id, var_5c6cf7b8db65a693) {
  if(!isDefined(var_5c6cf7b8db65a693)) {
    var_5c6cf7b8db65a693 = undefined;
  }

  if(!isDefined(callbackfunction)) {
    assertmsg("<dev string:x2e8>");
    return;
  }

  iprintlnbold("<dev string:x31e>");
  var_d1731c1c5c658b97 = spawnStruct();
  thread namespace_ea83ef75335221dd::function_8550afed58d9513c(player, name_id, origin, 50, callbackfunction, var_d1731c1c5c658b97, 0, var_5c6cf7b8db65a693);
  var_2e98318b64ca5d95 = spawnStruct();
  var_2e98318b64ca5d95.callback_key = name_id;
  var_2e98318b64ca5d95.trigger = var_d1731c1c5c658b97.trigger;
  level.var_6e17524d1c295d26[level.var_6e17524d1c295d26.size] = var_2e98318b64ca5d95;
}

function private removetrigger(var_3597ce96da92d837) {
  if(!isDefined(var_3597ce96da92d837)) {
    return;
  }

  foreach(index, trigger_struct in level.var_6e17524d1c295d26) {
    if(trigger_struct.trigger == var_3597ce96da92d837) {
      trigger_struct.trigger delete();
      level.var_6e17524d1c295d26[index] = undefined;

      if(isint(index)) {
        function_cdc669dbc8ea2101(level.var_6e17524d1c295d26);
      }

      iprintlnbold("<dev string:x32d>");
      break;
    }
  }
}

function private function_956eddd69a41f9aa() {
  level endon(#"game_ended");
  level endon(#"hash_4977a9b9fec23be5");

  for(;;) {
    current_state = function_6588ab738d9d9616();
    state_text = "<dev string:x33d>";

    switch (current_state) {
      case 1:
        state_text = "<dev string:x33e>";
        break;
      case 2:
        state_text = "<dev string:x34b>";
        break;
      case 0:
        state_text = "<dev string:x35b>";
        break;
    }

    printtoscreen2d(600, 50, "<dev string:x375>" + state_text, (0.39, 0.58, 0.93), 1.7);
    printtoscreen2d(600, 80, "<dev string:x385>" + "<dev string:x38c>" + "<dev string:x392>", (0.39, 0.58, 0.93), 1.2);
    printtoscreen2d(600, 110, "<dev string:x3a4>" + "<dev string:x2c3>" + "<dev string:x3a9>", (0.39, 0.58, 0.93), 1.2);
    printtoscreen2d(600, 140, "<dev string:x3c1>" + string(level.var_6e17524d1c295d26.size), (0.39, 0.58, 0.93), 1.2);
    waitframe();
  }
}

function private function_2b7bccab33958ac9(player) {
  player endon(#"disconnect");
  level endon(#"game_ended");
  level endon(#"hash_4977a9b9fec23be5");
  var_c4fc8c60609666cf = 1300;
  var_487995f1900477fb = 30;

  for(;;) {
    if(function_6588ab738d9d9616() != 1) {
      waitframe();
      continue;
    }

    var_20052bb0ef52d8ba = 100;
    printtoscreen2d(var_c4fc8c60609666cf - 100, var_20052bb0ef52d8ba - var_487995f1900477fb - 10, "<dev string:x3da>", (0.39, 0.58, 0.93), 1.8);
    printtoscreen2d(var_c4fc8c60609666cf - 120, var_20052bb0ef52d8ba + 10, "<dev string:x3f0>" + "<dev string:x3f5>", (0, 1, 0), 1.3);
    printtoscreen2d(var_c4fc8c60609666cf - 120, var_20052bb0ef52d8ba + 30, "<dev string:x3fa>" + "<dev string:x401>", (0, 1, 0), 1.3);

    for(i = 0; i < level.var_cfe681c01d8bfc7.size; i++) {
      var_9a8e8223d3ab1f69 = level.var_cfe681c01d8bfc7[i];
      var_dd746cdd561fb9fa = (0.39, 0.58, 0.93);
      text_scale = 1.2;

      if(var_9a8e8223d3ab1f69.isselected) {
        var_dd746cdd561fb9fa = (0, 1, 0);
        text_scale = 1.6;
      }

      printtoscreen2d(var_c4fc8c60609666cf, var_20052bb0ef52d8ba, i + "<dev string:x405>" + var_9a8e8223d3ab1f69.name_id, var_dd746cdd561fb9fa, text_scale);
      var_20052bb0ef52d8ba += var_487995f1900477fb;
    }

    waitframe();
  }
}

function private function_e6d66b272a5deb0f(player) {
  player endon(#"disconnect");
  level endon(#"game_ended");
  level endon(#"hash_4977a9b9fec23be5");
  button_down = 0;

  for(;;) {
    var_77fa0e3cca43db98 = function_6588ab738d9d9616();

    if(var_77fa0e3cca43db98 == 1 && player buttonPressed("<dev string:x401>")) {
      if(!button_down) {
        function_fbad3dfd136b8633("<dev string:x29a>");
      }

      button_down = 1;
    } else if(var_77fa0e3cca43db98 == 1 && player buttonPressed("<dev string:x3f5>")) {
      if(!button_down) {
        function_fbad3dfd136b8633("<dev string:x29f>");
      }

      button_down = 1;
    } else if(player buttonPressed("<dev string:x38c>")) {
      if(!button_down) {
        function_9dd492d7010b65e9(var_77fa0e3cca43db98 == 1 ? 2 : 1);
      }

      button_down = 1;
    } else {
      button_down = 0;
    }

    waitframe();
  }
}

function function_2db5ebdfbe0ed451() {
  function_3eeced085d3ef8d1();

  if(level.var_6e17524d1c295d26.size == 0) {
    iprintlnbold("<dev string:x408>");
    return;
  }

  fileid = function_b70280649f0c0c0d(function_cda6be842e63a59c(), "<dev string:x42c>", function_5a5281810874254f());

  if(fileid == -1) {
    return;
  }

  foreach(trigger_struct in level.var_6e17524d1c295d26) {
    origin = trigger_struct.trigger.origin;
    callback_key = trigger_struct.callback_key;
    var_d037e0d2aa14fe91 = "<dev string:x432>" + origin[0] + "<dev string:x43b>" + origin[1] + "<dev string:x43b>" + origin[2] + "<dev string:x43e>" + callback_key + "<dev string:x44c>";
    function_ca002d660d981cd(fileid, var_d037e0d2aa14fe91);
  }

  function_9c33c17f1c093741(fileid);
  iprintlnbold("<dev string:x44e>");
}

function function_fb0e1c80b584d743(player, file_name, var_e7b722ea507bc4c1) {
  if(!isDefined(player)) {
    player = undefined;
  }

  if(!isDefined(file_name)) {
    file_name = undefined;
  }

  if(!isDefined(var_e7b722ea507bc4c1)) {
    var_e7b722ea507bc4c1 = undefined;
  }

  function_3eeced085d3ef8d1();

  if(!isDefined(player)) {
    player = level.player;
  }

  if(!isDefined(player)) {
    assertmsg("<dev string:x483>");
    return;
  }

  if(!isDefined(file_name)) {
    file_name = function_cda6be842e63a59c();
  }

  if(!isDefined(var_e7b722ea507bc4c1)) {
    var_e7b722ea507bc4c1 = function_5a5281810874254f();
  }

  fileid = function_b70280649f0c0c0d(file_name, "<dev string:x498>", function_5a5281810874254f());

  if(fileid == -1) {
    return;
  }

  filecontent = function_a865c969ccd16b89(fileid);
  function_9c33c17f1c093741(fileid);

  if(filecontent == "<dev string:x33d>" || filecontent == "<dev string:x49d>") {
    return;
  }

  function_b857b2a82ebfa5b1();
  currentline = "<dev string:x33d>";
  var_2aad874c7cdd6ad8 = [];

  for(i = 0; i < filecontent.size; i++) {
    if((filecontent[i] == "<dev string:x49f>" || i == filecontent.size - 1) && currentline != "<dev string:x33d>") {
      var_2aad874c7cdd6ad8[var_2aad874c7cdd6ad8.size] = currentline;
      currentline = "<dev string:x33d>";
      continue;
    }

    currentline += filecontent[i];
  }

  foreach(line in var_2aad874c7cdd6ad8) {
    origin = [];
    callback_key = "<dev string:x33d>";
    var_94999b2817dc92ab = 0;
    var_c39ebf336928c017 = "<dev string:x33d>";

    for(i = 0; i < line.size; i++) {
      char = line[i];

      if(char != "<dev string:x4a1>" && var_94999b2817dc92ab == 0) {
        continue;
      } else if(var_94999b2817dc92ab == 0) {
        var_94999b2817dc92ab = 1;
        continue;
      }

      if(origin.size < 3) {
        if(char != "<dev string:x4a3>" && char != "<dev string:x44c>") {
          var_c39ebf336928c017 += char;
        } else {
          origin[origin.size] = var_c39ebf336928c017;
          var_c39ebf336928c017 = "<dev string:x33d>";
        }

        if(origin.size == 3) {
          var_94999b2817dc92ab = 0;
        }

        continue;
      }

      if(callback_key == "<dev string:x33d>") {
        if(char != "<dev string:x44c>") {
          var_c39ebf336928c017 += char;
          continue;
        }

        callback_key = var_c39ebf336928c017;
        var_c39ebf336928c017 = "<dev string:x33d>";
        var_94999b2817dc92ab = 0;
        break;
      }
    }

    origin_vector = (float(origin[0]), float(origin[1]), float(origin[2]));
    var_4263c8954af5d95 = function_a7cf8078b3c43b7a(callback_key);

    if(isDefined(var_4263c8954af5d95)) {
      thread spawntrigger(player, origin_vector, var_4263c8954af5d95.callbackfunction, callback_key, var_4263c8954af5d95.var_5c6cf7b8db65a693);
    }
  }

  iprintlnbold("<dev string:x4a5>");
}

function function_bc8c91f3b418514a(file_name, var_e7b722ea507bc4c1) {
  function_51c52a494f7db380([file_name, var_e7b722ea507bc4c1]);
}

function private function_51c52a494f7db380(params) {
  file_name = params[0];
  var_e7b722ea507bc4c1 = params[1];
  function_2db5ebdfbe0ed451();
  function_b857b2a82ebfa5b1();
  level.var_2411cdfb44cb75ba = file_name;
  function_fb0e1c80b584d743(level.player, file_name, var_e7b722ea507bc4c1);
  iprintlnbold("<dev string:x4db>" + file_name + "<dev string:x4f3>");
}

# /