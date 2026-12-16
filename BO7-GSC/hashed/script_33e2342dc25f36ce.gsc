/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_33e2342dc25f36ce.gsc
**********************************************/

#using script_48554021bb847168;
#using scripts\common\devgui;
#using scripts\mp\utility\game_utility;

#namespace namespace_4517d7469a87050b;

function function_8c0c83920890aa02() {
  if(!isDefined(level.var_209702629f5d6123) || level.var_209702629f5d6123.size == 0) {
    assertmsg("<dev string:x24>");
    return;
  }

  level.var_1d7efc3f2b404ad2 = -1;
  thread function_db7ca5669c416406();
  devgui::function_9082edeb5db93280("<dev string:x69>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7b>", "<dev string:x8d>", &function_300cdaf1d39b6f7f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9f>", "<dev string:xb7>", &function_cb01460db474536c);
  devgui::function_77df7fe7dd273e10();
  function_1997d27f6d5928b3();
}

function function_90114e43914d1001(var_dcbb0e41966f2ef6, var_2b07e7738353dabc, var_a3a90d6684f9d940, var_bb3669900976077b, var_f7c78baeb32c76a8, var_17cd793cf25963e9) {
  if(!isDefined(var_17cd793cf25963e9)) {
    var_17cd793cf25963e9 = undefined;
  }

  if(!isDefined(level.var_209702629f5d6123)) {
    level.var_209702629f5d6123 = [];
  }

  if(!isDefined(level.var_209702629f5d6123[var_dcbb0e41966f2ef6])) {
    level.var_209702629f5d6123[var_dcbb0e41966f2ef6] = {
      #var_17cd793cf25963e9: var_17cd793cf25963e9, #var_f7c78baeb32c76a8: var_f7c78baeb32c76a8, #var_bb3669900976077b: var_bb3669900976077b, #var_a3a90d6684f9d940: var_a3a90d6684f9d940, #var_2b07e7738353dabc: var_2b07e7738353dabc
    };
  }
}

function private function_665eca4cab8c3124() {
  map_name = game_utility::getmapname();
  fileid = function_b70280649f0c0c0d(map_name + "<dev string:xcf>" + "<dev string:xd1>", "<dev string:xe1>", "<dev string:xe6>" + "<dev string:xfa>" + map_name);
  file_content = function_a865c969ccd16b89(fileid);
  var_e4b8e92ae5b00eac = [];
  var_7e6084a5e693ed32 = "<dev string:xfc>";

  for(i = 0; i < file_content.size; i++) {
    if((file_content[i] == "<dev string:xfd>" || i == file_content.size - 1) && var_7e6084a5e693ed32 != "<dev string:xfc>") {
      var_e4b8e92ae5b00eac[var_e4b8e92ae5b00eac.size] = var_7e6084a5e693ed32;
      var_7e6084a5e693ed32 = "<dev string:xfc>";
      continue;
    }

    var_7e6084a5e693ed32 += file_content[i];
  }

  var_97d3c7131d9e1be2 = 0;
  var_35d28ed647d22d4b = [];
  var_f1edb88d64312851 = [];

  foreach(line in var_e4b8e92ae5b00eac) {
    if(!var_97d3c7131d9e1be2 && issubstr(line, "<dev string:xff>")) {
      var_97d3c7131d9e1be2 = 1;
      continue;
    }

    if(issubstr(line, "<dev string:x101>")) {
      values = strtok(line, "<dev string:x101>");

      if(values.size == 3) {
        var_f1edb88d64312851[values[0]] = [values[1], values[2]];
      }

      continue;
    }

    if(issubstr(line, "<dev string:x103>")) {
      var_97d3c7131d9e1be2 = 0;
      var_35d28ed647d22d4b[var_35d28ed647d22d4b.size] = var_f1edb88d64312851;
    }
  }

  function_9c33c17f1c093741(fileid);
  return var_35d28ed647d22d4b;
}

function private function_300cdaf1d39b6f7f() {
  if(!isDefined(level.var_209702629f5d6123)) {
    iprintlnbold("<dev string:x105>");
    return 0;
  }

  var_f7b77e138be4487c = [];

  foreach(var_dcbb0e41966f2ef6, var_b80639e3d3b22b59 in level.var_209702629f5d6123) {
    var_a0395a5fce2f6511 = isDefined(var_b80639e3d3b22b59.var_bb3669900976077b) ? [[var_b80639e3d3b22b59.var_bb3669900976077b]]() : "<dev string:xfc>";
    var_736f8f3cb903c1ce = namespace_ea83ef75335221dd::function_5847501232705d38(var_b80639e3d3b22b59.var_2b07e7738353dabc, var_b80639e3d3b22b59.var_a3a90d6684f9d940, var_a0395a5fce2f6511);
    namespace_ea83ef75335221dd::function_5f9b63ec7a92782b(var_736f8f3cb903c1ce, var_b80639e3d3b22b59.var_a3a90d6684f9d940, var_a0395a5fce2f6511);
    var_f7b77e138be4487c[var_dcbb0e41966f2ef6] = [var_736f8f3cb903c1ce + var_b80639e3d3b22b59.var_a3a90d6684f9d940, var_a0395a5fce2f6511];
  }

  map_name = game_utility::getmapname();
  fileid = function_b70280649f0c0c0d(map_name + "<dev string:xcf>" + "<dev string:xd1>", "<dev string:x139>", "<dev string:xe6>" + "<dev string:xfa>" + map_name);
  function_ca002d660d981cd(fileid, "<dev string:xff>");

  foreach(var_dcbb0e41966f2ef6, var_b80639e3d3b22b59 in var_f7b77e138be4487c) {
    file_name = var_b80639e3d3b22b59[0];
    var_e7b722ea507bc4c1 = var_b80639e3d3b22b59[1];
    function_ca002d660d981cd(fileid, var_dcbb0e41966f2ef6 + "<dev string:x101>" + file_name + "<dev string:x101>" + var_e7b722ea507bc4c1);
  }

  function_ca002d660d981cd(fileid, "<dev string:x103>");
  function_9c33c17f1c093741(fileid);
  iprintlnbold("<dev string:x140>");
  function_1997d27f6d5928b3();
}

function private function_604447c408b17d7b(group_index) {
  var_b82f0e39412db966 = function_665eca4cab8c3124();

  if(group_index < 0 || group_index >= var_b82f0e39412db966.size) {
    assertmsg("<dev string:x162>");
    return;
  }

  var_f1edb88d64312851 = var_b82f0e39412db966[group_index];

  foreach(var_dcbb0e41966f2ef6, var_6e92e862cf45b3b0 in level.var_209702629f5d6123) {
    if(isDefined(var_f1edb88d64312851[var_dcbb0e41966f2ef6])) {
      var_f7c78baeb32c76a8 = var_6e92e862cf45b3b0.var_f7c78baeb32c76a8;
      file_name = var_f1edb88d64312851[var_dcbb0e41966f2ef6][0];
      var_e7b722ea507bc4c1 = var_f1edb88d64312851[var_dcbb0e41966f2ef6][1];

      if(isDefined(var_f7c78baeb32c76a8)) {
        [[var_f7c78baeb32c76a8]](file_name, var_e7b722ea507bc4c1);
      }
    }
  }

  level.var_1d7efc3f2b404ad2 = group_index;
  iprintlnbold("<dev string:x1a7>" + group_index + 1 + "<dev string:x1be>");
}

function private function_bea3108b6bd1e86b() {
  map_name = game_utility::getmapname();
  fileid = function_b70280649f0c0c0d(map_name + "<dev string:xcf>" + "<dev string:xd1>", "<dev string:xe1>", "<dev string:xe6>" + "<dev string:xfa>" + map_name);
  file_content = function_a865c969ccd16b89(fileid);
  var_9a6d83274d4c426c = 0;
  var_5489ad31dd8f5929 = 0;

  for(i = 0; i < file_content.size; i++) {
    if(!var_9a6d83274d4c426c && file_content[i] == "<dev string:xff>") {
      var_9a6d83274d4c426c = 1;
      continue;
    }

    if(var_9a6d83274d4c426c && file_content[i] == "<dev string:x103>") {
      var_9a6d83274d4c426c = 0;
      var_5489ad31dd8f5929++;
    }
  }

  function_9c33c17f1c093741(fileid);
  return var_5489ad31dd8f5929;
}

function private function_4f13c56366926902(params) {
  group_index = int(params[0]);
  function_604447c408b17d7b(group_index);
}

function private function_cb01460db474536c() {
  if(level.var_1d7efc3f2b404ad2 != -1) {
    foreach(var_6e92e862cf45b3b0 in level.var_209702629f5d6123) {
      if(isDefined(var_6e92e862cf45b3b0.var_17cd793cf25963e9)) {
        [[var_6e92e862cf45b3b0.var_17cd793cf25963e9]]();
      }
    }

    iprintlnbold("<dev string:x1c7>");
  }
}

function private function_1997d27f6d5928b3() {
  var_5489ad31dd8f5929 = function_bea3108b6bd1e86b();

  for(i = 0; i < var_5489ad31dd8f5929; i++) {
    devgui::function_cd4e263c1f3018ae("<dev string:x1de>" + i + 1, "<dev string:x1f7>" + i, &function_4f13c56366926902, 0, i + 2);
  }
}

function private function_db7ca5669c416406() {
  level endon(#"game_ended");

  while(true) {
    printtoscreen2d(100, 900, "<dev string:x208>" + (level.var_1d7efc3f2b404ad2 == -1 ? "<dev string:x226>" : level.var_1d7efc3f2b404ad2 + 1), (0, 0, 1), 1.4, 1);
    waitframe();
  }
}

# /