/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_43a0f8295780db24.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_4d948776d7c0cf78;

function private autoexec init() {
  level.var_e168f636001e6d48 = 0;
  level thread function_b4b41794dd0c13a();
}

function private function_b4b41794dd0c13a() {
  level endon(#"game_ended");

  while(getdvarint(@ "hash_25f0066f16d2db60", 0) == 0) {
    wait 1;
  }

  if(level.var_e168f636001e6d48 == 0) {
    capturetype = getdvarint(@ "hash_25f0066f16d2db60", 0);

    if(capturetype == 1) {
      function_2c84df11dac4907e();
    }

    if(capturetype == 2) {
      function_73fddfad5dcf4043();
    }

    if(capturetype == 3) {
      function_6c7cebb23a70ca4c();
    }

    if(capturetype == 4) {
      function_e78680b1d5fc5f7f();
    }
  }
}

function private function_2c84df11dac4907e() {
  CaptureData = level.var_555b114226be967a;
  var_c8809af3d56515cd = [];
  var_4309797eb8c29d8e = [];
  offset = level.var_e94c78dff814742d;

  if(isDefined(CaptureData)) {
    function_55e4856b26354fda(1, 1);

    if(!isarray(CaptureData)) {
      CaptureData = [CaptureData];
    }

    foreach(Capture in CaptureData) {
      substrings = strtok(Capture, "<dev string:x24>");
      var_fd3831dced9696b6 = substrings[0] + "<dev string:x24>" + substrings[1] + "<dev string:x24>" + substrings[2];
      var_8547909224f06597 = "<dev string:x26>" + substrings[3] + "<dev string:x24>" + substrings[4];

      if(isDefined(var_c8809af3d56515cd)) {
        var_c8809af3d56515cd[var_c8809af3d56515cd.size] = utility::stringtovec3(var_fd3831dced9696b6);
      } else {
        var_c8809af3d56515cd[0] = utility::stringtovec3(var_fd3831dced9696b6);
      }

      if(isDefined(var_4309797eb8c29d8e)) {
        var_4309797eb8c29d8e[var_4309797eb8c29d8e.size] = utility::stringtovec3(var_8547909224f06597);
        continue;
      }

      var_4309797eb8c29d8e[0] = utility::stringtovec3(var_8547909224f06597);
    }

    for(i = 0; i < var_c8809af3d56515cd.size; i++) {
      if(isDefined(offset)) {
        var_c8809af3d56515cd[i] += offset;
      }

      function_4c39a7b5c5aaab08(var_c8809af3d56515cd[i], var_4309797eb8c29d8e[i], "<dev string:x29>", i, 1, 0);
      wait 1;
    }

    iprintlnbold("<dev string:x38>");
    wait 1;
    iprintlnbold("<dev string:x38>");
    function_fc97568accdd65f5();
    return;
  }

  iprintlnbold("<dev string:xb1>");
}

function private function_73fddfad5dcf4043() {
  function_55e4856b26354fda(1, 1);
  wait 1;
  var_c2d6f14e53383a3c = utility::getStructArray("<dev string:xe6>", "<dev string:xf6>");

  if(!isDefined(var_c2d6f14e53383a3c) || var_c2d6f14e53383a3c.size == 0) {
    iprintlnbold("<dev string:x101>");
    return;
  }

  foreach(camera in var_c2d6f14e53383a3c) {
    if(!isDefined(camera.script_index)) {
      assertmsg("<dev string:x150>");
    }
  }

  var_c2d6f14e53383a3c = utility::array_sort_by_script_index(var_c2d6f14e53383a3c);

  for(i = 0; i < var_c2d6f14e53383a3c.size; i++) {
    function_4c39a7b5c5aaab08(var_c2d6f14e53383a3c[i].origin, var_c2d6f14e53383a3c[i].angles, "<dev string:x17b>", i, 1, 0);
    wait 1;
  }

  iprintlnbold("<dev string:x38>");
  function_fc97568accdd65f5();
}

function private function_6c7cebb23a70ca4c() {
  function_55e4856b26354fda(1, 1);
  wait 1;
  var_c2d6f14e53383a3c = utility::getStructArray("<dev string:x18a>", "<dev string:xf6>");

  if(!isDefined(var_c2d6f14e53383a3c) || var_c2d6f14e53383a3c.size == 0) {
    iprintlnbold("<dev string:x101>");
    return;
  }

  x = 0;

  for(i = 0; i < var_c2d6f14e53383a3c.size; i++) {
    offset = var_c2d6f14e53383a3c[i].origin + (200, 0, 400);
    x++;
    function_4c39a7b5c5aaab08(offset, (90, 270, 0), "<dev string:x17b>", var_c2d6f14e53383a3c[i].script_noteworthy + "<dev string:x1a8>", 0, 1);
    wait 1;
  }

  iprintlnbold("<dev string:x38>");
  function_fc97568accdd65f5();
}

function private function_e78680b1d5fc5f7f() {
  function_55e4856b26354fda(1, 1);
  wait 1;
  var_c2d6f14e53383a3c = getnoentvolumearray("<dev string:x1b4>", #classname);

  if(!isDefined(var_c2d6f14e53383a3c) || var_c2d6f14e53383a3c.size == 0) {
    iprintlnbold("<dev string:x101>");
    return;
  }

  for(i = 0; i < var_c2d6f14e53383a3c.size; i++) {
    offset = var_c2d6f14e53383a3c[i].origin + (200, 200, 2500);

    if(isDefined(var_c2d6f14e53383a3c[i].script_label)) {
      function_4c39a7b5c5aaab08(offset, (90, 270, 0), "<dev string:x17b>", var_c2d6f14e53383a3c[i].script_label, 0, 1);
    } else if(isDefined(var_c2d6f14e53383a3c[i].script_parameters)) {
      function_4c39a7b5c5aaab08(offset, (90, 270, 0), "<dev string:x17b>", var_c2d6f14e53383a3c[i].script_parameters, 0, 1);
    } else if(isDefined(var_c2d6f14e53383a3c[i].var_f8f85d77795477ef)) {
      function_4c39a7b5c5aaab08(offset, (90, 270, 0), "<dev string:x17b>", var_c2d6f14e53383a3c[i].var_f8f85d77795477ef, 0, 1);
    } else if(isDefined(var_c2d6f14e53383a3c[i].script_noteworthy)) {
      function_4c39a7b5c5aaab08(offset, (90, 270, 0), "<dev string:x17b>", var_c2d6f14e53383a3c[i].script_noteworthy, 0, 1);
    }

    wait 1;
  }

  iprintlnbold("<dev string:x38>");
  function_fc97568accdd65f5();
}

function private function_55e4856b26354fda(var_45e9a052d0061f9c, var_55fe61cf585795b) {
  if(!isDefined(var_45e9a052d0061f9c)) {
    var_45e9a052d0061f9c = 1;
  }

  if(!isDefined(var_55fe61cf585795b)) {
    var_55fe61cf585795b = 0;
  }

  level.var_e168f636001e6d48 = 1;
  adddebugcommand("<dev string:x1c9>");
  adddebugcommand("<dev string:x1d1>");
  adddebugcommand("<dev string:x1de>");
  adddebugcommand("<dev string:x1ec>");
  adddebugcommand("<dev string:x1fa>");

  if(var_45e9a052d0061f9c) {
    adddebugcommand("<dev string:x1fa>");
  } else {
    adddebugcommand("<dev string:x20c>");
  }

  if(var_55fe61cf585795b) {
    adddebugcommand("<dev string:x21e>");
  } else {
    adddebugcommand("<dev string:x233>");
  }

  level.var_9555027279498c07 = level.players[0].origin;
  level.var_b92a7068df44a1c9 = level.players[0].angles;
}

function private function_fc97568accdd65f5() {
  adddebugcommand("<dev string:x1c9>");
  adddebugcommand("<dev string:x248>");
  adddebugcommand("<dev string:x255>");
  adddebugcommand("<dev string:x1fa>");
  adddebugcommand("<dev string:x233>");
  level.players[0] setOrigin(level.var_9555027279498c07);
  level.players[0] setplayerangles(level.var_b92a7068df44a1c9);
  level.var_9555027279498c07 = undefined;
  level.var_b92a7068df44a1c9 = undefined;
  setDvar(@ "hash_25f0066f16d2db60", 0);
  level.var_e168f636001e6d48 = 0;
  setDvar(@ "hash_431f5fdb23ecdbf9", 1);
  logstring("<dev string:x263>");
}

function private function_4c39a7b5c5aaab08(var_fd3831dced9696b6, var_cc8d5673cb0146c, var_1875e2c383e45f33, var_9fcba055ebe2fa12, var_492ee1964fc1c16b, var_433129fcbd104987) {
  if(!isDefined(var_9fcba055ebe2fa12)) {
    var_9fcba055ebe2fa12 = "<dev string:x2ac>";
  }

  if(!isDefined(var_492ee1964fc1c16b)) {
    var_492ee1964fc1c16b = 0;
  }

  if(!isDefined(var_433129fcbd104987)) {
    var_433129fcbd104987 = 0;
  }

  if(isDefined(var_fd3831dced9696b6) && isDefined(var_cc8d5673cb0146c)) {
    iprintlnbold("<dev string:x2ad>" + var_fd3831dced9696b6 + "<dev string:x2ba>" + var_cc8d5673cb0146c);

    if(var_433129fcbd104987) {
      level.players[0] setOrigin(var_fd3831dced9696b6);
      level.players[0] setplayerangles(var_cc8d5673cb0146c);
    } else {
      command = "<dev string:x2c5>" + var_fd3831dced9696b6 + "<dev string:x24>" + var_cc8d5673cb0146c + "<dev string:x2d1>";
      adddebugcommand(command);
    }

    wait 5;
    var_3b05a54abff3c970 = getDvar(@ "hash_8a0c32af3db5a1ae");

    if(!isDefined(var_3b05a54abff3c970) || var_3b05a54abff3c970 == "<dev string:x2ac>") {
      var_3b05a54abff3c970 = "<dev string:x2d3>" + level.mapname + "<dev string:x2e3>";
    }

    var_886b2b5d883e5e19 = var_3b05a54abff3c970 + "<dev string:x2f3>" + var_9fcba055ebe2fa12;

    if(var_492ee1964fc1c16b) {
      var_22a0e29ab4d6019b = function_584b4ef0baadb1c7();
      var_1ed63394789155a = string(var_22a0e29ab4d6019b[0]) + "<dev string:x2fc>" + string(var_22a0e29ab4d6019b[1]) + "<dev string:x2fc>" + string(var_22a0e29ab4d6019b[2]) + "<dev string:x2fc>" + string(var_22a0e29ab4d6019b[3]) + "<dev string:x2fc>" + string(var_22a0e29ab4d6019b[4]) + "<dev string:x2fc>" + string(var_22a0e29ab4d6019b[5]);
      wait 1;
      adddebugcommand("<dev string:x2fe>" + var_886b2b5d883e5e19 + "<dev string:x30e>" + var_1ed63394789155a);
    } else {
      wait 1;
      adddebugcommand("<dev string:x2fe>" + var_886b2b5d883e5e19);
    }

    return;
  }

  iprintlnbold("<dev string:x310>");
}

# /