/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7af2b8e26f12cabb.gsc
**********************************************/

#using script_44280f644740bac;
#using script_791d33f366fa4602;

#namespace namespace_7a7cdcbf32a03f17;

function init() {
  level endon(#"game_ended");
  level waittill(#"hash_557be8499a49cc19");
  function_a5014cf09fbe8971();
  function_2391b41c53f9038f();

  var_579f0804528a0dd2 = "<dev string:x24>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x57>", "<dev string:x6b>", &function_af1a52bea44f26f, var_579f0804528a0dd2, "<dev string:x6f>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x74>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x9e>", "<dev string:x6b>", &function_9739ee76be749d44, var_579f0804528a0dd2, "<dev string:x6f>", undefined);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:xb9>", "<dev string:x6b>", &function_6651e204fe03994c, var_579f0804528a0dd2, "<dev string:x6f>", undefined);
  }
}

function private function_a5014cf09fbe8971() {
  var_5bf349e1e9de1a4f = (0, 0, 0);
  var_67ce164c6605b3f0 = (100, 300, 500);
  angles = (0, 0, 0);
  function_64ff19cdc4f4210e("<dev string:xd4>", var_5bf349e1e9de1a4f, var_67ce164c6605b3f0, angles, "<dev string:xe5>", 1, 1, 3);

  name = "ringseal_1";
  var_5bf349e1e9de1a4f = (-30300, -2238, -1480);
  angles = (30, 90, 0);
  function_79f6e1d70097dd11(name, var_5bf349e1e9de1a4f, angles, 260);
  name = "ringseal_2";
  var_5bf349e1e9de1a4f = (1180, 7920, -16750);
  angles = (17.81, 0, 0);
  function_79f6e1d70097dd11(name, var_5bf349e1e9de1a4f, angles, 425);
  name = "ringseal_3";
  var_5bf349e1e9de1a4f = (38123, 7900, -28225);
  angles = (33, 0, 0);
  function_79f6e1d70097dd11(name, var_5bf349e1e9de1a4f, angles, 425);
  name = "ringseal_4";
  var_5bf349e1e9de1a4f = (39150, 7900, -28910);
  angles = (33, 0, 0);
  function_79f6e1d70097dd11(name, var_5bf349e1e9de1a4f, angles, 425);
  name = "ringseal_5";
  var_5bf349e1e9de1a4f = (51250, 7930, -32650);
  angles = (9.8, 0, 0);
  function_79f6e1d70097dd11(name, var_5bf349e1e9de1a4f, angles, 425);
}

function private function_79f6e1d70097dd11(name, var_54d5c8050102211e, angles, radius) {
  var_5bf349e1e9de1a4f = var_54d5c8050102211e;
  var_67ce164c6605b3f0 = (100, 125, 75);
  localoffset = (0, 0, radius);
  i = 0;

  while(i < 360) {
    var_c74c0e93648108c6 = combineangles(angles, (0, 0, i));
    var_5bf349e1e9de1a4f = var_54d5c8050102211e + rotatevector(localoffset, var_c74c0e93648108c6);
    function_64ff19cdc4f4210e(name + i, var_5bf349e1e9de1a4f, var_67ce164c6605b3f0, var_c74c0e93648108c6);
    i += 30;
  }
}

function private function_64ff19cdc4f4210e(targetname, var_3941bc5c13322d9e, var_67ce164c6605b3f0, angles, var_3d6a1a85fa4c99e6, var_5fac99c61ce13251, var_9bdca9e20b45de1b, var_defa4e1809f8bd9b) {
  var_42cf502b6d79c11c = spawn("trigger_box", var_3941bc5c13322d9e, 0, var_67ce164c6605b3f0, var_67ce164c6605b3f0);
  var_42cf502b6d79c11c.targetname = targetname;
  var_42cf502b6d79c11c.angles = angles;
  var_42cf502b6d79c11c.script_noteworthy = "kill";
  var_42cf502b6d79c11c.script_label = var_5fac99c61ce13251 ? "wingsuit_required" : undefined;
  var_42cf502b6d79c11c.isscripted = 1;

  if(function_b6e966c8f8346c15(var_3d6a1a85fa4c99e6) && var_9bdca9e20b45de1b && var_defa4e1809f8bd9b) {
    var_42cf502b6d79c11c.script_parameters = var_3d6a1a85fa4c99e6;
    var_dbde0eb9148a5d9d = namespace_ded8111a82138b68::function_127430c86dd7d88c(var_9bdca9e20b45de1b, var_defa4e1809f8bd9b);
    var_42cf502b6d79c11c.target = var_dbde0eb9148a5d9d.checkpoint.targetname;
  }
}

function private function_b6e966c8f8346c15(var_3d6a1a85fa4c99e6) {
  if(!var_3d6a1a85fa4c99e6) {
    return 0;
  }

  switch (var_3d6a1a85fa4c99e6) {
    case #"hash_adb1cd289479419c":
    case #"hash_b3c007b3f6f8b165":
    case #"hash_bf0b551225d7e040":
      return 1;
    default:
      assertmsg("<dev string:x10a>" + var_3d6a1a85fa4c99e6);
      return 0;
  }
}

function private function_2391b41c53f9038f() {
  var_9b3677ebddac30e4 = getEntArray("kill", "script_noteworthy");

  foreach(var_42cf502b6d79c11c in var_9b3677ebddac30e4) {
    targetname = var_42cf502b6d79c11c.targetname;

    if(targetname) {
      var_94f507c4cee24d37 = hashcat(@ "hash_7356003147f32e0e", targetname);
      var_5ba0687fdd5adcdb = getdvarint(var_94f507c4cee24d37, 0);

      if(var_5ba0687fdd5adcdb) {
        continue;
      }
    }

    if(isDefined(var_42cf502b6d79c11c.script_label)) {
      switch (var_42cf502b6d79c11c.script_label) {
        case #"hash_5212723eea4ea3a1":
          var_42cf502b6d79c11c.var_5fac99c61ce13251 = 1;
          break;
        default:
          assertmsg("<dev string:x137>" + var_42cf502b6d79c11c.script_group + "<dev string:x14e>");
          break;
      }
    }

    if(isDefined(var_42cf502b6d79c11c.target) && var_42cf502b6d79c11c.target != "") {
      var_5a9c48a0186c1117 = getEnt(var_42cf502b6d79c11c.target, "targetname");

      if(function_b6e966c8f8346c15(var_42cf502b6d79c11c.script_parameters) && var_5a9c48a0186c1117) {
        switch (var_42cf502b6d79c11c.script_parameters) {
          case #"hash_bf0b551225d7e040":
            var_42cf502b6d79c11c.var_7d2a381382af2584 = var_5a9c48a0186c1117.zoneindex;
            var_42cf502b6d79c11c.var_23b6e02ec1962b54 = var_5a9c48a0186c1117.var_9edcb06427e136cc;
            break;
          case #"hash_b3c007b3f6f8b165":
            var_42cf502b6d79c11c.var_7f6b8b00be70706 = var_5a9c48a0186c1117.zoneindex;
            var_42cf502b6d79c11c.var_aa316401a0aed86 = var_5a9c48a0186c1117.var_9edcb06427e136cc;
            break;
          case #"hash_adb1cd289479419c":
            var_42cf502b6d79c11c.var_ba156ddd023dd332 = var_5a9c48a0186c1117.zoneindex;
            var_42cf502b6d79c11c.var_faff550e7091af5a = var_5a9c48a0186c1117.var_9edcb06427e136cc;
            break;
        }
      }
    }

    function_639d5f2e618b926f(var_42cf502b6d79c11c);
    var_42cf502b6d79c11c thread function_100349365d8368c();
  }
}

function private function_639d5f2e618b926f(var_42cf502b6d79c11c) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!isDefined(var_cc391870082dcf41.var_9b3677ebddac30e4)) {
    var_cc391870082dcf41.var_9b3677ebddac30e4 = [];
  }

  if(var_42cf502b6d79c11c.var_7d2a381382af2584 && var_42cf502b6d79c11c.var_23b6e02ec1962b54) {
    var_9083c1d9e333ef44 = var_cc391870082dcf41.var_afad088dc0cd7ba7[var_42cf502b6d79c11c.var_7d2a381382af2584][var_42cf502b6d79c11c.var_23b6e02ec1962b54];
  }

  if(var_42cf502b6d79c11c.var_7f6b8b00be70706 && var_42cf502b6d79c11c.var_aa316401a0aed86) {
    var_d9d2c167551d546a = var_cc391870082dcf41.var_afad088dc0cd7ba7[var_42cf502b6d79c11c.var_7f6b8b00be70706][var_42cf502b6d79c11c.var_aa316401a0aed86];
  }

  if(var_42cf502b6d79c11c.var_ba156ddd023dd332 && var_42cf502b6d79c11c.var_faff550e7091af5a) {
    var_3df6b9a672d36926 = var_cc391870082dcf41.var_afad088dc0cd7ba7[var_42cf502b6d79c11c.var_ba156ddd023dd332][var_42cf502b6d79c11c.var_faff550e7091af5a];
  }

  var_bc0625fe20b91e0 = {
    #var_3df6b9a672d36926: var_3df6b9a672d36926, #var_d9d2c167551d546a: var_d9d2c167551d546a, #var_9083c1d9e333ef44: var_9083c1d9e333ef44, #var_42cf502b6d79c11c: var_42cf502b6d79c11c
  };
  var_cc391870082dcf41.var_9b3677ebddac30e4[var_cc391870082dcf41.var_9b3677ebddac30e4.size] = var_bc0625fe20b91e0;
}

function private function_100349365d8368c() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger", var_b37d5221d1f6697a);
    targetplayer = namespace_ded8111a82138b68::function_689377905ae386ba(var_b37d5221d1f6697a);

    if(!targetplayer && isalive(var_b37d5221d1f6697a) && isPlayer(var_b37d5221d1f6697a)) {
      targetplayer = var_b37d5221d1f6697a;
    }

    if(!targetplayer) {
      continue;
    }

    if(targetplayer.var_1ae950ea7671389d.var_59e2fdeca3342c99) {
      continue;
    }

    if(!function_319f1cee3a98304f(targetplayer, self)) {
      continue;
    }

    namespace_ded8111a82138b68::function_aae76b5997fc6288(targetplayer);
    targetplayer notify(#"frun_killzone_death");
  }
}

function function_319f1cee3a98304f(player, var_42cf502b6d79c11c) {
  var_25aec1fa1cee3985 = player.var_1ae950ea7671389d.zoneindex;
  var_a2a675cd5ce7825 = player.var_1ae950ea7671389d.var_9edcb06427e136cc;

  if(isDefined(var_42cf502b6d79c11c.var_7d2a381382af2584) && isDefined(var_42cf502b6d79c11c.var_23b6e02ec1962b54)) {
    var_5356a009a56bbc32 = var_25aec1fa1cee3985 > var_42cf502b6d79c11c.var_7d2a381382af2584;
    var_cdc54b9b62bcc60e = var_25aec1fa1cee3985 == var_42cf502b6d79c11c.var_7d2a381382af2584 && var_a2a675cd5ce7825 >= var_42cf502b6d79c11c.var_23b6e02ec1962b54;
    var_a620f70b3a79368 = var_5356a009a56bbc32 || var_cdc54b9b62bcc60e;
  } else {
    var_a620f70b3a79368 = 1;
  }

  if(isDefined(var_42cf502b6d79c11c.var_7f6b8b00be70706) && isDefined(var_42cf502b6d79c11c.var_aa316401a0aed86)) {
    var_817e9dc6299e35f4 = var_25aec1fa1cee3985 < var_42cf502b6d79c11c.var_7f6b8b00be70706;
    var_13b7839d5357528 = var_25aec1fa1cee3985 == var_42cf502b6d79c11c.var_7f6b8b00be70706 && var_a2a675cd5ce7825 < var_42cf502b6d79c11c.var_aa316401a0aed86;
    var_24956f782cc46a12 = var_817e9dc6299e35f4 || var_13b7839d5357528;
  } else {
    var_24956f782cc46a12 = 1;
  }

  if(isDefined(var_42cf502b6d79c11c.var_ba156ddd023dd332) && isDefined(var_42cf502b6d79c11c.var_faff550e7091af5a)) {
    var_f770c1906521788e = var_42cf502b6d79c11c.var_ba156ddd023dd332 == var_25aec1fa1cee3985 && var_42cf502b6d79c11c.var_faff550e7091af5a == var_a2a675cd5ce7825;
  } else {
    var_f770c1906521788e = 1;
  }

  var_a84d4a7a164d2350 = !var_42cf502b6d79c11c.var_5fac99c61ce13251 || player.var_1ae950ea7671389d.var_bbe93c9fcd9344a5;
  return var_a620f70b3a79368 && var_24956f782cc46a12 && var_f770c1906521788e && var_a84d4a7a164d2350;
}

function private function_af1a52bea44f26f(host, args) {
  var_8005b965951cc17 = namespace_ec33f26de741e14e::function_7fb3afaa98ee9eeb("<dev string:x6b>");
  var_8005b965951cc17.var_262b5c20a64e679c = !var_8005b965951cc17.var_262b5c20a64e679c;
  level thread function_a39cfbd5c0431e8f(var_8005b965951cc17.var_262b5c20a64e679c);
}

function private function_a39cfbd5c0431e8f(enabled) {
  self notify(#"hash_badf5680b8f2aeb3");
  self endon(#"hash_badf5680b8f2aeb3");

  if(!enabled) {
    return;
  }

  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  while(true) {
    player = level.players[0];

    if(!player) {
      waitframe();
      continue;
    }

    foreach(var_bc0625fe20b91e0 in var_cc391870082dcf41.var_9b3677ebddac30e4) {
      distancesq = distancesquared(player.origin, var_bc0625fe20b91e0.var_42cf502b6d79c11c.origin);

      if(distancesq < 2500000000) {
        function_edc3ee7cf5d950ce(var_bc0625fe20b91e0, player);
      }
    }

    waitframe();
  }
}

function private function_edc3ee7cf5d950ce(var_bc0625fe20b91e0, player) {
  origin = var_bc0625fe20b91e0.var_42cf502b6d79c11c.origin;
  isactive = function_319f1cee3a98304f(player, var_bc0625fe20b91e0.var_42cf502b6d79c11c);

  if(var_bc0625fe20b91e0.var_3df6b9a672d36926) {
    var_74a11bb09c75c570 = "<dev string:x177>";
    var_7cb873517468da39 = isactive ? (1, 0.5, 0) : (0.5, 0.5, 0.5);
    var_f1bc987bca91404 = (1, 0.5, 0);
    var_c44b8733e10ec9d5 = var_bc0625fe20b91e0.var_3df6b9a672d36926;
  } else if(var_bc0625fe20b91e0.var_9083c1d9e333ef44) {
    var_74a11bb09c75c570 = "<dev string:x183>";
    var_7cb873517468da39 = isactive ? (0.5, 0.5, 1) : (0.5, 0.5, 0.5);
    var_f1bc987bca91404 = (0.5, 0.5, 1);
    var_c44b8733e10ec9d5 = var_bc0625fe20b91e0.var_9083c1d9e333ef44;
  } else if(var_bc0625fe20b91e0.var_d9d2c167551d546a) {
    var_74a11bb09c75c570 = "<dev string:x18e>";
    var_7cb873517468da39 = isactive ? (1, 0, 0) : (0.5, 0.5, 0.5);
    var_f1bc987bca91404 = (1, 0, 0);
    var_c44b8733e10ec9d5 = var_bc0625fe20b91e0.var_d9d2c167551d546a;
  } else {
    var_74a11bb09c75c570 = "<dev string:x199>";
    var_7cb873517468da39 = (0, 0.75, 0);
  }

  var_bc0625fe20b91e0.var_7bcd71e6527c444e = var_74a11bb09c75c570 + (var_c44b8733e10ec9d5.checkpoint.zoneindex ?? "<dev string:x1a3>") + "<dev string:x1a4>" + (var_c44b8733e10ec9d5.checkpoint.var_9edcb06427e136cc ?? "<dev string:x1a3>");
  var_bc0625fe20b91e0.var_1ac0d399b5c003a5 = "<dev string:x1b2>" + (isactive ? "<dev string:x1bb>" : "<dev string:x1c3>") + "<dev string:x1cc>" + (var_bc0625fe20b91e0.var_42cf502b6d79c11c.var_5fac99c61ce13251 ? "<dev string:x1e0>" : "<dev string:x1e5>");

  if(var_f1bc987bca91404) {
    line(origin, var_c44b8733e10ec9d5.checkpoint.origin, var_f1bc987bca91404, 1);
  }

  print3d(origin + (0, 0, 40), var_bc0625fe20b91e0.var_1ac0d399b5c003a5, (0.5, 0.5, 1), 1, 1, 1, 1);
  print3d(origin + (0, 0, 60), var_bc0625fe20b91e0.var_7bcd71e6527c444e, (0.5, 0.5, 1), 1, 1, 1, 1);
  print3d(origin + (0, 0, 80), "<dev string:x1eb>" + (var_bc0625fe20b91e0.var_42cf502b6d79c11c.targetname ?? "<dev string:x1a3>") + "<dev string:x1f7>", (1, 1, 1), 1, 1, 1, 1);
  drawtrigger(var_bc0625fe20b91e0.var_42cf502b6d79c11c, var_7cb873517468da39, 1, 1, 1);
}

function private function_9739ee76be749d44(host, args) {
  if(!isDefined(level.var_5bba0f9fa2519d46)) {
    level.var_5bba0f9fa2519d46 = 0;
  }

  level.var_5bba0f9fa2519d46 += 1;
  angles = host getplayercameraangles();
  host iprintln("<dev string:x1f9>" + host.origin + "<dev string:x204>" + angles);
  function_79f6e1d70097dd11("<dev string:x209>" + level.var_5bba0f9fa2519d46, host.origin, angles, 425);
}

function private function_6651e204fe03994c(host, args) {
  if(!isDefined(level.var_5bba0f9fa2519d46)) {
    level.var_5bba0f9fa2519d46 = 0;
  }

  level.var_5bba0f9fa2519d46 += 1;
  angles = host getplayercameraangles();
  host iprintln("<dev string:x1f9>" + host.origin + "<dev string:x204>" + angles);
  function_79f6e1d70097dd11("<dev string:x209>" + level.var_5bba0f9fa2519d46, host.origin, angles, 250);
}

# /