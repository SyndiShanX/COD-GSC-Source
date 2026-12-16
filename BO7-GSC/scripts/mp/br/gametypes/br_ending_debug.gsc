/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_ending_debug.gsc
*******************************************************/

#using scripts\mp\br\gametypes\br_ending_cq.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_ending_util.gsc;
#using scripts\mp\br\gametypes\br_ending_chopper.gsc;
#using scripts\mp\br\gametypes\br_ending_chopper2.gsc;
#using scripts\mp\br\gametypes\br_ending_chopper_to_hq.gsc;
#using scripts\mp\br\gametypes\br_ending.gsc;
#using scripts\mp\personal_bests.gsc;
#using scripts\common\anim;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\anim;
#using scripts\mp\class;
#using scripts\mp\dev;
#using scripts\mp\gamelogic;
#using scripts\mp\operator;
#using scripts\mp\outofbounds;
#using scripts\mp\parachute;

#namespace br_ending_debug;

function private function_1a36a664977880a1(type) {
  var_e63a9d5ec4b488a0 = br_ending::function_bcd77f3717230834(type);

  if(isDefined(var_e63a9d5ec4b488a0)) {
    return self[[var_e63a9d5ec4b488a0]]();
  }

  switch (type) {
    case #"hash_d9cfbe7fb5447f0e":
      return br_ending_chopper2::function_10355abd5fe8eef9();
    case #"hash_1136bc3322c0a548":
    default:
      return br_ending_chopper::function_10355abd5fe8eef9();
  }
}

function private function_acf105a93f3995a1(type) {
  var_303b98127b982b4e = br_ending::function_fb5573725d0fb9da(type);

  if(isDefined(var_303b98127b982b4e)) {
    return self[[var_303b98127b982b4e]]();
  }

  switch (type) {
    case #"hash_d9cfbe7fb5447f0e":
      return br_ending_chopper2::get_chopperexfil_transient();
    case #"hash_18208461fac4f35e":
      return br_ending_chopper_to_hq::function_6e1569a95dff376();
    case #"hash_ce37a6540166b6f7":
      return br_ending_cq::function_aa8e694e37bf149f();
    case #"hash_1136bc3322c0a548":
    default:
      return br_ending_chopper::get_chopperexfil_transient();
  }
}

function function_f61879e453b76ae6(players) {
  if(!isDefined(players)) {
    players = level.players;
  }

  var_31b8544b63253dd4 = getdvarint(@ "hash_85485bbe1bfbee98");

  if(var_31b8544b63253dd4 > 0) {
    level.custom_giveloadout = &function_26d5682c38144e50;
    count = 0;

    foreach(player in level.players) {
      if(istestclient(player)) {
        count++;
      }
    }

    if(count < var_31b8544b63253dd4) {
      setDvar(@ "hash_3f063432e05edb44", 1);
      setDvar(@ "hash_81f3fefd0af8548e", 0);
      setDvar(@ "hash_a99be90c92d68967", 0);
      setDvar(@ "hash_33fe5ebb83d90648", 0);
      setDvar(@ "hash_43cd2bf145682550", 0);
      setDvar(@ "hash_d251722b52989f", 0);
      setDvar(@ "hash_75663a72eb414a9a", 0);
      dev_mp::spawn_test_clients(var_31b8544b63253dd4);
    }

    wait 1;
    var_77838b1cb7490516 = 7;

    if(var_31b8544b63253dd4 >= var_77838b1cb7490516) {
      players = arrayremove(level.players, level.players[0]);
    } else {
      size = players.size;
      diff = var_77838b1cb7490516 - size;

      if(diff > 0) {
        for(i = 0; i < diff; i++) {
          players[players.size] = level.players[i + size];
        }
      }
    }
  }

  return players;
}

function function_26d5682c38144e50(fauxspawn, revivespawn) {
  array = [];
  array["<dev string:x24>"] = "<dev string:x2b>";
  array["<dev string:x3c>"] = "<dev string:x46>";
  array["<dev string:x58>"] = "<dev string:x60>";
  array["<dev string:x72>"] = "<dev string:x78>";
  array["<dev string:x88>"] = "<dev string:x8e>";
  array["<dev string:x9e>"] = "<dev string:xa6>";
  array["<dev string:xb5>"] = "<dev string:xb9>";
  array["<dev string:xc7>"] = "<dev string:xcc>";
  array["<dev string:xdb>"] = "<dev string:xe0>";
  array["<dev string:xef>"] = "<dev string:xf4>";
  array["<dev string:x103>"] = "<dev string:x109>";
  array["<dev string:x119>"] = "<dev string:x11f>";
  array["<dev string:x12f>"] = "<dev string:x135>";
  array["<dev string:x145>"] = "<dev string:x152>";
  array["<dev string:x161>"] = "<dev string:x16f>";
  array["<dev string:x180>"] = "<dev string:x18e>";
  array["<dev string:x19f>"] = "<dev string:x1ad>";
  array["<dev string:x1be>"] = "<dev string:x1cc>";
  array["<dev string:x1dd>"] = "<dev string:x1eb>";
  array["<dev string:x1fc>"] = "<dev string:x20a>";
  array["<dev string:x21b>"] = "<dev string:x229>";
  array["<dev string:x23a>"] = "<dev string:x248>";
  array["<dev string:x259>"] = "<dev string:x25e>";
  array["<dev string:x26d>"] = "<dev string:x271>";
  array["<dev string:x27f>"] = "<dev string:x287>";
  array["<dev string:x299>"] = "<dev string:x29f>";
  array["<dev string:x2af>"] = "<dev string:x2b4>";
  array["<dev string:x2c3>"] = "<dev string:x2c8>";
  array["<dev string:x2d7>"] = "<dev string:x2dc>";
  array["<dev string:x2eb>"] = "<dev string:x2f1>";
  array["<dev string:x301>"] = "<dev string:x307>";
  array["<dev string:x317>"] = "<dev string:x31f>";
  array["<dev string:x32f>"] = "<dev string:x338>";
  array["<dev string:x349>"] = "<dev string:x351>";
  array["<dev string:x361>"] = "<dev string:x369>";
  array["<dev string:x379>"] = "<dev string:x382>";
  skinref = undefined;
  dvar = hashcat(@ "hash_e340a5ee5afde790", self getentitynumber());
  dvarval = getDvar(dvar);

  if(dvarval != "<dev string:x396>" && isDefined(array[dvarval])) {
    skinref = array[dvarval];
  } else {
    randomkey = utility::array_random(getarraykeys(array));
    skinref = array[randomkey];
  }

  operatorref = operator::function_30f20ce375c4ee40(skinref);
  operator::createoperatorcustomization(operatorref, undefined);
  class::giveloadout(self.team, self.class, undefined, undefined, 0);
}

function function_b5c34b127bfe59f() {
  host = gamelogic_mp::gethostplayer();
  setdvarifuninitialized(@ "hash_5d7942ff9a328997", 1);

  if(!isDefined(level.var_45f0ba87452c0478)) {
    level personal_bests::function_89f89d7adb07dcc0();
  }

  br_ending::play_ending(teams::getteamdata(host.team, "<dev string:x397>"), host.origin);
}

function debug_exfil() {
  self notify(#"hash_6fcde6e51c0b10f7");
  self endon(#"hash_6fcde6e51c0b10f7");
  devgui::function_9082edeb5db93280("<dev string:x39f>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3a9>", "<dev string:x3c0>", &function_b5c34b127bfe59f);
  devgui::function_77df7fe7dd273e10();
  var_e1ab4b65bff18be2 = 0;
  var_2c7ad727ac7c508 = 0;

  while(!isDefined(level.players) || level.players.size == 0) {
    wait 1;
  }

  while(true) {
    wait 0.1;

    if(!var_2c7ad727ac7c508 && !var_e1ab4b65bff18be2 && getdvarint(@ "hash_19a406e3c51ce52f")) {
      level.br_ending_debugmode = 1;
      thread function_e923f7db519106c6("<dev string:x3cf>");
      var_e1ab4b65bff18be2 = 1;
      thread function_d73f567b685181cb();

      foreach(player in level.players) {
        if(player ishost()) {
          player thread function_50807ec2dc09dc0d();
        }
      }
    } else if(var_e1ab4b65bff18be2 && !getdvarint(@ "hash_19a406e3c51ce52f")) {
      var_e1ab4b65bff18be2 = 0;
      level notify(#"hash_86080952b9a43f19");
      thread function_e923f7db519106c6("<dev string:x3ec>", 3);
      level.br_ending_debugmode = undefined;
    } else if(!var_e1ab4b65bff18be2 && !var_2c7ad727ac7c508 && getdvarint(@ "hash_2d200a3da7fb2518")) {
      level.br_ending_debugmode = 1;
      mode = getdvarint(@ "hash_2d200a3da7fb2518");

      if(mode == 2) {
        function_c204bdf3d4bd0ba4();
      } else {
        function_b6e168243bf8e936();
      }

      level.br_ending_debugmode = undefined;
    } else if(!var_e1ab4b65bff18be2 && !var_2c7ad727ac7c508 && getdvarint(@ "hash_5be228e043cb645a")) {
      player = level.players[0];
      winners = teams::getteamdata(player.team, "<dev string:x397>");
      var_953978ef0f995f86 = br_ending::function_aee841cc7c8285c2();
      transientname = function_acf105a93f3995a1(var_953978ef0f995f86);
      loadinfiltransient(transientname);

      for(var_9c9751620202d0b9 = 0; !var_9c9751620202d0b9; var_9c9751620202d0b9 = function_cb3f113c9a5d56f7(transientname)) {
        waitframe();
      }

      br_ending::play_ending(winners, player.origin);
      setDvar(@ "hash_5be228e043cb645a", 0);
      level notify(#"hash_3e26dfc193b4fd86");
    }

    if(getdvarint(@ "hash_9f63b6e7903d0e54", -1) > -1) {
      killnum = getdvarint(@ "hash_9f63b6e7903d0e54");

      foreach(player in level.players) {
        if(killnum == player getentitynumber()) {
          if(isalive(player)) {
            player kill();
            break;
          }
        }
      }

      setDvar(@ "hash_9f63b6e7903d0e54", -1);
    }

    if(getdvarint(@ "hash_c331bd97a07debe2", -1) > -1) {
      kicknum = getdvarint(@ "hash_c331bd97a07debe2");
      println("<dev string:x40a>" + kicknum);

      foreach(player in level.players) {
        if(kicknum == player getentitynumber()) {
          kick(kicknum, "<dev string:x41a>");
          break;
        }
      }

      setDvar(@ "hash_c331bd97a07debe2", -1);
    }
  }
}

function function_50807ec2dc09dc0d() {
  level endon(#"hash_86080952b9a43f19");
  level.var_40be24bddbcf661b = spawnStruct();
  level.var_40be24bddbcf661b.var_3fbcb283c613ab1b = br_ending::function_257afad0a62c847d();
  level.var_40be24bddbcf661b.var_8ed1681bfca46e95 = level.var_40be24bddbcf661b.var_3fbcb283c613ab1b.size;
  level.var_40be24bddbcf661b.var_4e6ac1c6c242696a = 0;

  foreach(struct in level.var_40be24bddbcf661b.var_3fbcb283c613ab1b) {
    if(!isDefined(struct.angles)) {
      struct.angles = (0, 0, 0);
    }
  }

  var_953978ef0f995f86 = br_ending::function_aee841cc7c8285c2();
  transientname = function_acf105a93f3995a1(var_953978ef0f995f86);
  loadinfiltransient(transientname);

  for(var_9c9751620202d0b9 = 0; !var_9c9751620202d0b9; var_9c9751620202d0b9 = function_cb3f113c9a5d56f7(transientname)) {
    waitframe();
  }

  if(br_ending::function_ea8177920674d8ef(var_953978ef0f995f86)) {
    level.var_40be24bddbcf661b.collision_tests = function_b5acdd94f535d88b(var_953978ef0f995f86);
  }

  childthread cursor_think();

  while(true) {
    waitframe();

    if(self useButtonPressed()) {
      if(isDefined(level.var_40be24bddbcf661b.placed_animstruct)) {
        function_937ba3599d4541c3();
      } else if(isDefined(level.var_40be24bddbcf661b.cursor_highlight)) {
        function_37f3b24127eab2b1(level.var_40be24bddbcf661b.cursor_highlight);
        level.var_40be24bddbcf661b.cursor_highlight = undefined;
      } else {
        function_37f3b24127eab2b1();
      }

      wait 0.4;
      continue;
    }

    if(self weaponswitchbuttonPressed()) {
      if(isDefined(level.var_40be24bddbcf661b.placed_animstruct)) {
        level.var_40be24bddbcf661b.var_3fbcb283c613ab1b[level.var_40be24bddbcf661b.var_3fbcb283c613ab1b.size] = level.var_40be24bddbcf661b.placed_animstruct;
        function_937ba3599d4541c3();
      } else {
        endtime = gettime() + 2000;

        while(gettime() < endtime && self weaponswitchbuttonPressed()) {
          waitframe();
        }

        if(self weaponswitchbuttonPressed()) {
          function_56f6fc211ffe222f();
        }
      }

      wait 0.4;
      continue;
    }

    if(self fragButtonPressed()) {
      if(isDefined(level.var_40be24bddbcf661b.placed_animstruct)) {
        origin = level.var_40be24bddbcf661b.placed_animstruct.origin;
        angles = level.var_40be24bddbcf661b.cursor_ang;
        function_937ba3599d4541c3();
        function_37f3b24127eab2b1();
        level.var_40be24bddbcf661b.placed_animstruct.origin = origin;
        level.var_40be24bddbcf661b.placed_animstruct.angles = angles;
      } else {
        level.var_40be24bddbcf661b.var_444e2c067db5b786 = angleclamp180(level.var_40be24bddbcf661b.var_444e2c067db5b786 - 10);
      }

      wait 0.4;
      continue;
    }

    if(self secondaryoffhandbuttonPressed()) {
      if(isDefined(level.var_40be24bddbcf661b.placed_animstruct)) {
        origin = level.var_40be24bddbcf661b.placed_animstruct.origin;
        angles = level.var_40be24bddbcf661b.placed_animstruct.angles;
        function_937ba3599d4541c3();
        function_37f3b24127eab2b1();
        level.var_40be24bddbcf661b.placed_animstruct.origin = origin;
        level.var_40be24bddbcf661b.placed_animstruct.angles = angles;
      } else {
        level.var_40be24bddbcf661b.var_444e2c067db5b786 = angleclamp180(level.var_40be24bddbcf661b.var_444e2c067db5b786 + 10);
      }

      wait 0.4;
      continue;
    }

    if(self buttonPressed("<dev string:x42b>")) {
      if(isDefined(level.var_40be24bddbcf661b.placed_animstruct)) {
        origin = level.var_40be24bddbcf661b.placed_animstruct.origin + (0, 0, 6);
        angles = level.var_40be24bddbcf661b.placed_animstruct.angles;
        function_937ba3599d4541c3();
        function_37f3b24127eab2b1();
        level.var_40be24bddbcf661b.placed_animstruct.origin = origin;
        level.var_40be24bddbcf661b.placed_animstruct.angles = angles;
      } else {
        level.var_40be24bddbcf661b.var_a5cc7e006dbb9285 = int(level.var_40be24bddbcf661b.var_a5cc7e006dbb9285 + 6);
        iprintlnbold("<dev string:x433>" + level.var_40be24bddbcf661b.var_a5cc7e006dbb9285);
      }

      wait 0.4;
      continue;
    }

    if(self buttonPressed("<dev string:x448>")) {
      if(isDefined(level.var_40be24bddbcf661b.placed_animstruct)) {
        origin = level.var_40be24bddbcf661b.placed_animstruct.origin + (0, 0, -6);
        angles = level.var_40be24bddbcf661b.placed_animstruct.angles;
        function_937ba3599d4541c3();
        function_37f3b24127eab2b1();
        level.var_40be24bddbcf661b.placed_animstruct.origin = origin;
        level.var_40be24bddbcf661b.placed_animstruct.angles = angles;
      } else {
        level.var_40be24bddbcf661b.var_a5cc7e006dbb9285 = int(level.var_40be24bddbcf661b.var_a5cc7e006dbb9285 - 6);
        iprintlnbold("<dev string:x433>" + level.var_40be24bddbcf661b.var_a5cc7e006dbb9285);
      }

      wait 0.4;
      continue;
    }

    if(self buttonPressed("<dev string:x452>")) {
      level.var_40be24bddbcf661b.var_a5cc7e006dbb9285 = 0;
      iprintlnbold("<dev string:x433>" + level.var_40be24bddbcf661b.var_a5cc7e006dbb9285);
      wait 0.4;
      continue;
    }

    if(self meleeButtonPressed()) {
      level.var_40be24bddbcf661b.var_4e6ac1c6c242696a = !level.var_40be24bddbcf661b.var_4e6ac1c6c242696a;
      setDvar(@ "hash_71ca0b42fb912a31", level.var_40be24bddbcf661b.var_4e6ac1c6c242696a);

      if(level.var_40be24bddbcf661b.var_4e6ac1c6c242696a) {
        iprintlnbold("<dev string:x45c>");
      } else {
        iprintlnbold("<dev string:x474>");
      }

      wait 0.4;
      continue;
    }

    if(self sprintbuttonPressed()) {
      if(isDefined(level.var_40be24bddbcf661b.placed_animstruct)) {
        endtime = gettime() + 2000;

        while(gettime() < endtime && self sprintbuttonPressed()) {
          waitframe();
        }

        iprintlnbold("<dev string:x48d>");
        function_82cb7954abac7879(level.var_40be24bddbcf661b.placed_animstruct);
        wait 0.4;
        continue;
      }

      function_e923f7db519106c6("<dev string:x4b1>", 1);
    }
  }
}

function function_b5acdd94f535d88b(var_953978ef0f995f86) {
  structs = [];
  bgbar = newhudelem();
  bgbar.vertalign = "<dev string:x4d4>";
  bgbar.horzalign = "<dev string:x4db>";
  bgbar.aligny = "<dev string:x4d4>";
  bgbar.x = -250;
  bgbar.y = 100;
  bgbar setshader("<dev string:x4e2>", 500, 16);
  bar = newhudelem();
  bar.vertalign = "<dev string:x4d4>";
  bar.horzalign = "<dev string:x4db>";
  bar.aligny = "<dev string:x4d4>";
  bar.x = -250 + int(2);
  bar.y = 100;
  bar.sort = 1;
  bar.maxwidth = 496;
  bar.maxheight = 12;
  bar setshader("<dev string:x4e8>", 0, 12);
  bar.percent = 0;
  level.var_40be24bddbcf661b.bar = bar;
  argsarray = function_1a36a664977880a1(var_953978ef0f995f86);

  foreach(i, argstruct in argsarray) {
    structs[structs.size] = function_2469455ff327d798(argstruct);
    adjust_bar(i / argsarray.size);
  }

  bar adjust_bar(1);
  waitframe();
  bgbar destroy();
  bar destroy();

  if(isDefined(level.var_7564c00c38776fb6)) {
    level.var_7564c00c38776fb6.alpha = 0;
  }

  return structs;
}

function adjust_bar(percent) {
  bar = level.var_40be24bddbcf661b.bar;
  bar.percent = percent;
  bar scaleovertime(0.05, int(bar.maxwidth * percent), bar.maxheight);
}

#using_animtree("mp_vehicles_always_loaded");

function function_1f806af717f6f53f(argstruct) {
  self useanimtree(#animtree);
}

#using_animtree("script_model");

function function_cc47c233d2dad47e(argstruct) {
  self useanimtree(#animtree);
}

function function_73d3a9ebb08a0c0(argstruct) {
  if(argstruct.usevehicleanimtree) {
    function_1f806af717f6f53f(argstruct);
    return;
  }

  function_cc47c233d2dad47e(argstruct);
}

function function_2469455ff327d798(argstruct) {
  angles = (0, 0, 0);
  origin = (0, 0, 0);
  struct = spawnStruct();
  struct.argstruct = argstruct;
  bonename = argstruct.bonename ?? "<dev string:x4ee>";

  if(isDefined(argstruct.numsegments)) {
    assert(isDefined(argstruct.modelname));
    assert(argstruct.numsegments > 0);
    model = spawn("<dev string:x4f9>", origin);
    model.angles = angles;
    model setModel(argstruct.modelname);
    model function_73d3a9ebb08a0c0(argstruct);
    model animScripted(argstruct.animref, origin, angles, argstruct.animref, undefined, undefined, 0, 0);
    fracdiff = 1 / argstruct.numsegments;
    struct.path = [];

    for(i = 0; i < argstruct.numsegments; i++) {
      model setanimtime(argstruct.animref, fracdiff * i);
      wait 0.1;
      var_65d4f3323b3da946 = model gettagorigin(bonename);

      if(i > 0) {
        if(distancesquared(struct.path[struct.path.size - 1], var_65d4f3323b3da946) < 2500) {
          continue;
        }
      }

      struct.path[struct.path.size] = var_65d4f3323b3da946;
    }

    model delete();
  } else if(isDefined(argstruct.sphereradius)) {
    model = spawn("<dev string:x4f9>", origin);
    model.angles = angles;
    model setModel(argstruct.modelname);
    model function_73d3a9ebb08a0c0(argstruct);
    model animScripted(argstruct.animref, origin, angles, argstruct.animref, undefined, undefined, 0, 0);
    wait 0.1;
    model setanimtime(argstruct.animref, argstruct.animpct);
    wait 0.1;
    var_65d4f3323b3da946 = model gettagorigin(bonename);
    var_e2f4e2a1b1aac7fc = model gettagangles(bonename);
    struct.origin = var_65d4f3323b3da946;
    struct.angles = var_e2f4e2a1b1aac7fc;
    model delete();
  } else {
    assert(isDefined(argstruct.cylinderradius));
    struct.origin = getstartorigin(origin, angles, argstruct.animref) + (0, 0, 2);
    struct.angles = getstartangles(origin, angles, argstruct.animref);
    waitframe();
  }

  return struct;
}

function function_56f6fc211ffe222f() {
  startpos = (-60000, -60000, 0);
  structs = sortbydistance(level.var_40be24bddbcf661b.var_3fbcb283c613ab1b, startpos);
  println("<dev string:x506>");
  println("<dev string:x396>");

  for(i = 0; i < structs.size; i++) {
    if(isDefined(structs[i].var_7187159a30090400)) {
      println("<dev string:x55f>" + i + "<dev string:x569>" + structs[i].origin + "<dev string:x589>" + structs[i].angles + "<dev string:x58c>");
      continue;
    }

    println("<dev string:x55f>" + i + "<dev string:x569>" + structs[i].origin + "<dev string:x589>" + structs[i].angles + "<dev string:x593>");
  }

  println("<dev string:x396>");
  total = structs.size;
  diff = total - level.var_40be24bddbcf661b.var_8ed1681bfca46e95;
  thread function_e923f7db519106c6("<dev string:x597>" + total + "<dev string:x5bb>" + diff, 8);
  println("<dev string:x5c2>" + total + "<dev string:x608>" + diff + "<dev string:x60f>");
}

function function_937ba3599d4541c3() {
  var_953978ef0f995f86 = br_ending::function_aee841cc7c8285c2();

  if(!isDefined(level.var_40be24bddbcf661b.placed_animstruct) || !br_ending::function_e8228be037475bb0(var_953978ef0f995f86) && !isDefined(level.var_40be24bddbcf661b.placed_animstruct.packs)) {
    return;
  }

  level.var_40be24bddbcf661b.placed_animstruct notify(#"hash_94b93d1bf2fbbb59");

  if(!br_ending::function_e8228be037475bb0(var_953978ef0f995f86)) {
    foreach(pack in level.var_40be24bddbcf661b.placed_animstruct.packs) {
      foreach(ent in pack.ents) {
        if(!isDefined(ent)) {
          continue;
        }

        if(isDefined(ent.linkedents)) {
          utility::array_delete(ent.linkedents);
        }

        ent delete();
      }
    }

    if(isDefined(level.var_40be24bddbcf661b.placed_animstruct.cam)) {
      level.var_40be24bddbcf661b.placed_animstruct.cam delete();
    }

    level.player cameraunlink();
    level.player stopxcam();
  }

  level.var_40be24bddbcf661b.placed_animstruct = undefined;
}

function function_82cb7954abac7879(removestruct) {
  level.var_40be24bddbcf661b.var_3fbcb283c613ab1b = arrayremove(level.var_40be24bddbcf661b.var_3fbcb283c613ab1b, removestruct);
}

function function_37f3b24127eab2b1(structoverride) {
  if(isDefined(structoverride)) {
    animstruct = structoverride;
  } else {
    animstruct = spawnStruct();
    animstruct.origin = level.var_40be24bddbcf661b.cursor_pos;
    animstruct.angles = level.var_40be24bddbcf661b.cursor_ang;
  }

  animstruct.pack = spawnStruct();
  animstruct.pack.models = [];
  animstruct.pack.players = [];
  animstruct.pack.cams = [];
  animstruct.istemp = 1;
  level.var_40be24bddbcf661b.placed_animstruct = animstruct;
  level.br_ending = animstruct;
  level.var_40be24bddbcf661b.placed_animstruct function_dcc1777da33095c8();
}

function function_dcc1777da33095c8() {
  self endon(#"hash_94b93d1bf2fbbb59");
  waitframe();

  if(level.script != "<dev string:x631>" && !isDefined(level.var_866b994abc905a9c)) {
    function_84b30ed2552f7ec6();
  }

  players = level.var_866b994abc905a9c;
  self.winners = players;
  var_953978ef0f995f86 = br_ending::function_aee841cc7c8285c2();
  br_ending::set_ending_pack(var_953978ef0f995f86, undefined);
  wait 1;

  if(br_ending::function_e8228be037475bb0(var_953978ef0f995f86)) {
    for(i = 0; i < players.size; i++) {
      if(!isDefined(players[i])) {
        continue;
      }

      player = players[i];
      player setcinematicmotionoverride("<dev string:x63e>");
      player utility::hidehudenable();
    }

    childthread br_ending::function_b668915ad42e422();
    return;
  }

  player = level.players[0];
  player_rigs = [];

  for(i = 0; i < players.size; i++) {
    if(!isDefined(players[i])) {
      continue;
    }

    player = players[i];
    player setcinematicmotionoverride("<dev string:x63e>");
    player utility::hidehudenable();

    if(getdvarint(@ "hash_dd3266b5409a856b") && player ishost()) {
      continue;
    }

    player br_ending_util::create_player_rig(player.animname, "<dev string:x647>", self);
    player_rigs[player_rigs.size] = player.player_rig;
  }

  childthread function_d667a544f7f5367d(players, player_rigs);
}

function function_84b30ed2552f7ec6() {
  setDvar(@ "hash_3f063432e05edb44", 1);
  setDvar(@ "hash_81f3fefd0af8548e", 0);
  setDvar(@ "hash_a99be90c92d68967", 0);
  setDvar(@ "hash_33fe5ebb83d90648", 0);
  setDvar(@ "hash_43cd2bf145682550", 0);
  setDvar(@ "hash_d251722b52989f", 0);
  setDvar(@ "hash_75663a72eb414a9a", 0);
  var_31b8544b63253dd4 = 4;
  dev_mp::spawn_test_clients(var_31b8544b63253dd4);
  level.var_866b994abc905a9c = [];

  foreach(player in level.players) {
    if(istestclient(player)) {
      level.var_866b994abc905a9c[level.var_866b994abc905a9c.size] = player;
    }
  }

  while(true) {
    spawncount = 0;

    foreach(player in level.var_866b994abc905a9c) {
      if(player.hasspawned) {
        spawncount++;
      }
    }

    if(spawncount == level.var_866b994abc905a9c.size) {
      break;
    }

    waitframe();
  }

  foreach(player in level.var_866b994abc905a9c) {
    player skydive_interrupt();
    player skydive_setdeploymentstatus(0);
    player skydive_setbasejumpingstatus(0);
    player skydive_autodeployoff();
  }
}

function function_d667a544f7f5367d(players, player_rigs, play_once) {
  childthread function_d523e2b3b95b57d9();

  while(true) {
    function_65157170bf822ee5(players, player_rigs);
  }
}

function function_65157170bf822ee5(players, player_rigs) {
  level endon(#"hash_4ca2ba630ed7a645");

  foreach(pack in self.packs) {
    if(isDefined(pack.startfunc)) {
      [[pack.startfunc]](pack.paramarray);
    }

    if(pack.players.size > 0) {
      pack.players = function_5713d46873b29625(pack.players);

      foreach(player in pack.players) {
        player dontinterpolate();

        if(isDefined(player.linkedtoent)) {
          player.linkedtoent thread anim_mp::anim_player_solo(player, player.player_rig, pack.anime, player.linkedtotag);
          continue;
        }

        thread anim_mp::anim_player_solo(player, player.player_rig, pack.anime);
      }
    }

    if(pack.ents.size > 0) {
      foreach(ent in pack.ents) {
        if(!ent.dontteleport) {
          ent dontinterpolate();
        }
      }

      thread animation::anim_single(pack.ents, pack.anime);
    }

    shouldattach = 0;

    if(!isDefined(level.var_40be24bddbcf661b)) {
      shouldattach = 1;
    } else if(level.var_40be24bddbcf661b.var_4e6ac1c6c242696a) {
      shouldattach = 1;
    }

    if(isDefined(pack.xcamasset)) {
      self.cam dontinterpolate();
      thread animation::anim_single_solo(self.cam, pack.anime);

      foreach(player in level.players) {
        player cameraunlink();
      }

      xcamlength = getxcamlength(pack.xcamasset);
      xcamlength -= 0.033;
      xcamlength -= xcamlength % 0.05;
      self.xcamasset = pack.xcamasset;
      self.xcamtime = gettime();

      if(shouldattach) {
        level.players[0] playxcam(pack.xcamasset, 0, self.origin, self.angles);
        self.xcamactive = 1;
      }

      wait xcamlength;
    } else {
      foreach(player in level.players) {
        player stopxcam();
      }

      self.xcamasset = undefined;
      self.xcamtime = undefined;
      self.xcamactive = 0;

      if(shouldattach) {
        level.players[0] cameralinkTo(self.cam, "<dev string:x65a>", 1, 1);
      }

      self.cam dontinterpolate();
      animation::anim_single_solo(self.cam, pack.anime);
    }

    waitframe();

    if(isDefined(pack.endfunc)) {
      [[pack.endfunc]](pack.var_3d181e279a220c81);
    }
  }

  foreach(player in level.players) {
    player.linkedtoent = undefined;
    player.linkedtotag = undefined;
  }
}

function function_d523e2b3b95b57d9() {
  wait 0.1;

  while(true) {
    if(level.var_40be24bddbcf661b.var_4e6ac1c6c242696a) {
      if(isDefined(self.xcamasset) && isDefined(self.xcamtime)) {
        if(!self.xcamactive) {
          timeoffset = (gettime() - self.xcamtime) * 0.001;
          level.players[0] playxcam(self.xcamasset, 0, self.origin, self.angles, timeoffset);
          self.xcamactive = 1;
        }
      } else if(isDefined(level.players[0].player_rig)) {
        level.players[0] cameralinkTo(self.cam, "<dev string:x65a>", 1, 1);
      }
    } else {
      level.players[0] cameraunlink();
      level.players[0] stopxcam();
      self.xcamactive = 0;
    }

    waitframe();
  }
}

function cursor_think() {
  level.var_40be24bddbcf661b.var_444e2c067db5b786 = 0;
  level.var_40be24bddbcf661b.var_a5cc7e006dbb9285 = 0;
  level.var_40be24bddbcf661b.cursor_pos = self.origin;
  level.var_40be24bddbcf661b.cursor_ang = self.angles;
  level.var_40be24bddbcf661b.cursor_highlight = undefined;
  maxdrawdist = 500000;
  var_162bac1a44c1ad71 = 1000;
  var_21e62892987fb453 = squared(var_162bac1a44c1ad71);

  while(true) {
    waitframe();
    update_cursor();
    level.var_40be24bddbcf661b.cursor_pos += (0, 0, level.var_40be24bddbcf661b.var_a5cc7e006dbb9285);
    level.var_40be24bddbcf661b.cursor_ang = angleclamp180(self.angles + (0, level.var_40be24bddbcf661b.var_444e2c067db5b786, 0));
    level.var_40be24bddbcf661b.cursor_highlight = undefined;

    foreach(index, struct in level.var_40be24bddbcf661b.var_3fbcb283c613ab1b) {
      distsqrd = distance2dsquared(level.players[0].origin, struct.origin);

      if(distsqrd < squared(maxdrawdist)) {
        if(!isDefined(level.var_40be24bddbcf661b.cursor_highlight) && distance2dsquared(struct.origin, level.var_40be24bddbcf661b.cursor_pos) < 40000) {
          level.var_40be24bddbcf661b.cursor_highlight = struct;
          level.var_40be24bddbcf661b.cursor_pos = struct.origin;
          level.var_40be24bddbcf661b.cursor_ang = struct.angles;
          continue;
        }

        alpha = 1;
        size = 32;

        if(distsqrd > var_21e62892987fb453) {
          if(!isDefined(struct.var_7187159a30090400)) {
            function_1150736b1620714e(struct.origin, alpha, size, (1, 1, 0), undefined, index);
          } else {
            function_1150736b1620714e(struct.origin, alpha, size, undefined, undefined, index);
          }

          continue;
        }

        draw_node(struct.origin, struct.angles, (0.9, 0.9, 0.9), size, alpha);
      }
    }

    if(isDefined(level.var_40be24bddbcf661b.cursor_highlight)) {
      function_7b5319987a462d7f();
      continue;
    }

    if(isDefined(level.var_40be24bddbcf661b.placed_animstruct)) {
      draw_node(level.var_40be24bddbcf661b.placed_animstruct.origin, level.var_40be24bddbcf661b.placed_animstruct.angles, (1, 1, 0), 16, 0.8);
      draw_node(level.var_40be24bddbcf661b.placed_animstruct.origin, level.var_40be24bddbcf661b.cursor_ang, (0.1, 0.9, 0.1), 16, 0.97);
      continue;
    }

    function_79b0164b8bb922d9();
  }
}

function function_1150736b1620714e(origin, alpha, size, color, serverduration, text) {
  if(!isDefined(color)) {
    color = (0.9, 0.9, 0.9);
  }

  if(!isDefined(serverduration)) {
    serverduration = 1;
  }

  if(distance2dsquared(level.players[0].origin, origin) > 5.76e+08) {
    return 0;
  }

  dist = distance2d(level.players[0].origin, origin);
  frac = (dist - 24000) / -5.7597e+08;
  alpha = math::lerp(1, 0.2, frac);

  if(dist > 1000) {
    frac = (dist - 1000) / 29000;
    size = math::lerp(size, 100, frac);
    alpha = math::lerp(alpha, 0.5, frac);
  }

  if(!isDefined(text)) {
    text = "<dev string:x665>";
  }

  print3d(origin, text, color, alpha, size, serverduration);
  return 1;
}

function function_7b5319987a462d7f() {
  if(!isDefined(level.var_40be24bddbcf661b.collision_tests)) {
    draw_node(level.var_40be24bddbcf661b.cursor_pos, level.var_40be24bddbcf661b.cursor_ang, (1, 1, 0), 16);
    return;
  }

  color = (1, 1, 0);

  foreach(test in level.var_40be24bddbcf661b.collision_tests) {
    if(isDefined(test.argstruct.numsegments)) {
      continue;
    }

    origin = level.var_40be24bddbcf661b.cursor_pos + rotatevector(test.origin, level.var_40be24bddbcf661b.cursor_ang);
    angles = combineangles(level.var_40be24bddbcf661b.cursor_ang, test.angles);

    if(isDefined(test.argstruct.originoffset)) {
      origin += test.argstruct.originoffset;
    }

    if(isDefined(test.argstruct.cylinderradius)) {
      cylinderradius = test.argstruct.cylinderradius;
      cylinderheight = test.argstruct.cylinderheight;
      cylinder(origin, origin + (0, 0, cylinderheight), cylinderradius, color);
      continue;
    }

    if(isDefined(test.argstruct.sphereradius)) {
      sphereradius = test.argstruct.sphereradius;
      sphere(origin, sphereradius, color);
    }
  }

  draw_node(level.var_40be24bddbcf661b.cursor_pos, level.var_40be24bddbcf661b.cursor_ang, color, 16);
}

function function_79b0164b8bb922d9() {
  if(!isDefined(level.var_40be24bddbcf661b.collision_tests)) {
    draw_node(level.var_40be24bddbcf661b.cursor_pos, level.var_40be24bddbcf661b.cursor_ang, (0.8, 0.8, 0.8), 16);
    return;
  }

  okcolor = (0.8, 0.8, 0.8);
  badcolor = (0.8, 0, 0);
  warningcolor = (0.8, 0.8, 0);
  floattracedist = -100;
  var_38bf967db75ba0d = abs(2 / floattracedist);
  origin = undefined;

  foreach(test in level.var_40be24bddbcf661b.collision_tests) {
    if(!isDefined(test.argstruct.numsegments)) {
      origin = level.var_40be24bddbcf661b.cursor_pos + rotatevector(test.origin, level.var_40be24bddbcf661b.cursor_ang);

      if(isDefined(test.argstruct.originoffset)) {
        origin += test.argstruct.originoffset;
      }
    }

    if(isDefined(test.argstruct.numsegments)) {
      for(i = 0; i < test.path.size - 1; i++) {
        origin = level.var_40be24bddbcf661b.cursor_pos + rotatevector(test.path[i], level.var_40be24bddbcf661b.cursor_ang);
        origin2 = level.var_40be24bddbcf661b.cursor_pos + rotatevector(test.path[i + 1], level.var_40be24bddbcf661b.cursor_ang);
        line(origin, origin2, (1, 1, 1), 1, 1);
      }

      continue;
    }

    if(isDefined(test.argstruct.cylinderradius)) {
      cylinderradius = test.argstruct.cylinderradius;
      cylinderheight = test.argstruct.cylinderheight;
      contents = trace::create_default_contents(1);
      floatingtrace = trace::capsule_trace(origin, origin + (0, 0, floattracedist), cylinderradius + 2, cylinderheight + 4, undefined, undefined, contents);

      if(floatingtrace["<dev string:x667>"] >= var_38bf967db75ba0d) {
        cylinder(origin, origin + (0, 0, cylinderheight), cylinderradius, warningcolor);
        print3d(origin, abs(floatingtrace["<dev string:x667>"] * floattracedist), warningcolor);
      } else if(trace::capsule_trace_passed(origin, origin + (0, 0, 4), cylinderradius + 2, cylinderheight + 4, undefined, undefined, contents)) {
        cylinder(origin, origin + (0, 0, cylinderheight), cylinderradius, okcolor);
      } else {
        cylinder(origin, origin + (0, 0, cylinderheight), cylinderradius, badcolor);
      }

      continue;
    }

    if(isDefined(test.argstruct.sphereradius)) {
      contents = trace::create_default_contents(1);
      sphereradius = test.argstruct.sphereradius;

      if(trace::sphere_trace_passed(origin, origin + (0, 0, 4), sphereradius, undefined, contents)) {
        sphere(origin, sphereradius, okcolor);
        continue;
      }

      sphere(origin, sphereradius, badcolor);
    }
  }

  draw_node(level.var_40be24bddbcf661b.cursor_pos, level.var_40be24bddbcf661b.cursor_ang, (0.8, 0.8, 0.8), 16);
}

function update_cursor() {
  start = self getEye();
  forward = anglesToForward(self getplayerangles());
  start += forward * 30;
  end = start + forward * 20000;
  contents = trace::create_default_contents(1);
  trace = trace::ray_trace_detail(start, end, undefined, contents);
  phys_trace = trace["<dev string:x670>"];

  if(distance(trace["<dev string:x670>"], phys_trace) < 0.1) {
    level.var_40be24bddbcf661b.cursor_pos = phys_trace;
  }
}

function function_d73f567b685181cb() {
  minx = min(level.br_level.br_mapbounds[0][0], level.br_level.br_mapbounds[1][0]);
  maxx = max(level.br_level.br_mapbounds[0][0], level.br_level.br_mapbounds[1][0]);
  miny = min(level.br_level.br_mapbounds[1][1], level.br_level.br_mapbounds[0][1]);
  maxy = max(level.br_level.br_mapbounds[1][1], level.br_level.br_mapbounds[0][1]);
  maxz = parachute::getc130height();
  minz = parachute::getc130sealevel() - 5000;
  spacing = 4000;
  points = [];
  pos = (minx, miny, maxz);
  rownum = 0;

  while(getdvarint(@ "hash_19a406e3c51ce52f") > 0) {
    droppedpos = utility::drop_to_ground(pos, 0, -20000);

    if(droppedpos[2] > minz && !outofbounds::ispointinoutofbounds(droppedpos)) {
      points[points.size] = droppedpos;
    }

    pos += (spacing, 0, 0);

    if(pos[0] > maxx) {
      rownum++;
      pos = (minx, miny + rownum * spacing, maxz);
    }

    if(pos[1] > maxy) {
      break;
    }

    waitframe();
  }

  setdvarifuninitialized(@ "print3d_throttle", int(points.size / 4));
  setdvarifuninitialized(@ "hash_ef8fb66dfac2f050", 5);

  while(true) {
    throttleamount = getdvarint(@ "print3d_throttle");
    drawcount = 0;

    foreach(point in points) {
      inrange = 0;

      if(function_85c83bc9ed9c4cc1(point)) {
        inrange = function_1150736b1620714e(point, 1, 24, (0, 1, 0), getdvarint(@ "hash_ef8fb66dfac2f050"));
      } else {
        inrange = function_1150736b1620714e(point, 1, 24, (1, 0, 0), getdvarint(@ "hash_ef8fb66dfac2f050"));
      }

      if(inrange) {
        drawcount++;

        if(throttleamount > 0 && drawcount >= throttleamount) {
          drawcount = 0;
          waitframe();
        }
      }
    }

    waitframe();
  }
}

function function_85c83bc9ed9c4cc1(point) {
  range = 64000000;

  foreach(struct in level.var_40be24bddbcf661b.var_3fbcb283c613ab1b) {
    if(distance2dsquared(point, struct.origin) < range) {
      return 1;
    }
  }

  return 0;
}

function draw_node(pos, angles, color, size, alpha, depthtest) {
  if(!isDefined(angles)) {
    angles = (0, 0, 0);
  }

  if(!isDefined(size)) {
    size = 32;
  }

  if(!isDefined(alpha)) {
    alpha = 1;
  }

  if(!isDefined(depthtest)) {
    depthtest = 0;
  }

  up = anglestoup(angles);
  fwd = anglesToForward(angles);
  start = pos + up;
  end = start + fwd * size;
  draw_small_arrow(start, end, color, alpha, depthtest);
  draw_box(pos, color, angles, size, alpha, depthtest);
}

function draw_small_arrow(start, end, color, alpha, depthtest) {
  if(!isDefined(alpha)) {
    alpha = 1;
  }

  if(!isDefined(depthtest)) {
    depthtest = 0;
  }

  angle = vectortoangles(end - start);
  dist = length(end - start);
  forward = anglesToForward(angle);
  forwardfar = forward * dist;
  arrow_size = 5;
  forwardclose = forward * (dist - arrow_size);
  right = anglestoright(angle);
  leftdraw = right * arrow_size * -1;
  rightdraw = right * arrow_size;
  line(start, end, color, alpha, depthtest, 1);
  line(start, start + forwardfar, color, alpha, depthtest, 1);
  line(start + forwardfar, start + forwardclose + rightdraw, color, alpha, depthtest, 1);
  line(start + forwardfar, start + forwardclose + leftdraw, color, alpha, depthtest, 1);
}

function draw_box(pos, color, angles, size, alpha, depthtest) {
  if(!isDefined(size)) {
    width = 32;
    height = 32;
  } else if(!isarray(size)) {
    width = size;
    height = size;
  } else {
    width = size[0];
    height = size[1];
  }

  if(!isDefined(angles)) {
    angles = (0, 0, 0);
  }

  if(!isDefined(alpha)) {
    alpha = 1;
  }

  if(!isDefined(depthtest)) {
    depthtest = 0;
  }

  forward = anglesToForward(angles);
  right = anglestoright(angles);
  up = anglestoup(angles);
  start = pos + forward * width * 0.5;
  start += right * width * 0.5;
  start += up * height * -0.5;
  points = [];
  points[points.size] = start;
  points[points.size] = points[points.size - 1] + forward * width * -1;
  points[points.size] = points[points.size - 1] + right * width * -1;
  points[points.size] = points[points.size - 1] + forward * width;
  offset = height * up;

  for(i = 0; i < points.size; i++) {
    line(points[i], points[i] + offset, color, alpha, depthtest);

    if(i == points.size - 1) {
      line(points[i], points[0], color, alpha, depthtest);
      line(points[i] + offset, points[0] + offset, color, alpha, depthtest);
      continue;
    }

    line(points[i], points[i + 1], color, alpha, depthtest);
    line(points[i] + offset, points[i + 1] + offset, color, alpha, depthtest);
  }
}

function function_b6e168243bf8e936() {
  animstruct = spawnStruct();
  animstruct.istemp = 1;
  animstruct.origin = (-500000, -500000, 0);
  animstruct.angles = (0, 0, 0);
  structs = br_ending::function_f72972bf5283c6b4(br_ending::function_aee841cc7c8285c2());
  animstruct.origin = structs[0].origin;
  animstruct.angles = structs[0].angles;
  function_84b30ed2552f7ec6();
  players = level.var_866b994abc905a9c;
  thread function_e923f7db519106c6("<dev string:x679>");
  animstruct.winners = players;
  level.br_ending = animstruct;
  wait 1;
  player = level.players[0];
  player_rigs = [];
  var_953978ef0f995f86 = br_ending::function_aee841cc7c8285c2();
  animstruct br_ending::set_ending_pack(var_953978ef0f995f86, undefined);
  level.var_f0150fb52a762f08["<dev string:x699>"] = 0;
  level.var_f0150fb52a762f08["<dev string:x69e>"] = 0;
  level.player thread function_79cea6d0dbe1e22b(animstruct);

  if(br_ending::function_e8228be037475bb0(var_953978ef0f995f86)) {
    player = level.players[0];
    player setcinematicmotionoverride("<dev string:x63e>");
    player utility::hidehudenable();
    index = 0;
    previndex = 0;

    while(true) {
      var_b606c051d5d90eb1 = 0;

      if(index < 0) {
        index = 0;
        var_b606c051d5d90eb1 = 1;
      } else if(index > structs.size - 1) {
        index = structs.size - 1;
        var_b606c051d5d90eb1 = 1;
      }

      struct = structs[index];

      if(isDefined(struct.var_7187159a30090400) && !var_b606c051d5d90eb1) {
        println("<dev string:x6a4>");

        if(index < previndex) {
          index--;
        } else {
          index++;
        }

        continue;
      }

      previndex = index;
      animstruct.origin = struct.origin;
      animstruct.angles = struct.angles;
      animstruct br_ending::set_ending_pack(var_953978ef0f995f86, undefined);
      waitframe();
      str = index + 1 + "<dev string:x6c9>" + structs.size + "<dev string:x6cd>" + animstruct.origin;
      thread function_e923f7db519106c6(str);
      animstruct br_ending::function_b668915ad42e422();

      if(level.var_f0150fb52a762f08["<dev string:x699>"]) {
        index--;
      } else {
        index++;
      }

      level.var_f0150fb52a762f08["<dev string:x699>"] = 0;
      level.var_f0150fb52a762f08["<dev string:x69e>"] = 0;
    }

    return;
  }

  for(i = 0; i < players.size; i++) {
    if(!isDefined(players[i])) {
      continue;
    }

    player = players[i];
    player setcinematicmotionoverride("<dev string:x63e>");
    player utility::hidehudenable();
    player br_ending_util::create_player_rig(player.animname, "<dev string:x647>", animstruct);
    player_rigs[player_rigs.size] = player.player_rig;
    outofbounds::enableoobimmunity(player);
  }

  animstruct.cam delete();

  foreach(pack in animstruct.packs) {
    foreach(ent in pack.ents) {
      if(!isDefined(ent)) {
        continue;
      }

      if(isDefined(ent.linkedents)) {
        utility::array_delete(ent.linkedents);
      }

      ent delete();
    }
  }

  animstruct br_ending::set_ending_pack(var_953978ef0f995f86, undefined);
  index = 0;
  previndex = 0;

  while(true) {
    if(index < 0) {
      index = 0;
    } else if(index > structs.size - 1) {
      index = structs.size - 1;
    }

    struct = structs[index];

    if(isDefined(struct.var_7187159a30090400)) {
      println("<dev string:x6a4>");

      if(index < previndex) {
        index--;
      } else {
        index++;
      }

      continue;
    }

    previndex = index;
    setomnvarforallclients("<dev string:x6cf>", 0);
    animstruct.origin = struct.origin;
    animstruct.angles = struct.angles;
    animstruct br_ending_util::chopperexfil_set_brcircle();
    animstruct.cam.origin = animstruct.origin;
    animstruct.cam stopanimScripted();
    animstruct animation::anim_first_frame_solo(animstruct.cam, animstruct.packs[0].anime);

    foreach(player in players) {
      player thread br_ending::player_set_weapon();
      player cameraunlink();
      player stopxcam();
      player playerlinktodelta(player.player_rig, "<dev string:x65a>", 1, 0, 0, 0, 0, 1);
      player.player_rig stopanimScripted();
      player.player_rig unlink();
      player.player_rig.origin = animstruct.origin;
      player.linkedtoent = undefined;
    }

    waitframe();

    if(isDefined(level.players[0].player_rig)) {
      level.players[0] cameralinkTo(animstruct.cam, "<dev string:x65a>", 1, 1);
    }

    waitframe();
    str = index + 1 + "<dev string:x6c9>" + structs.size + "<dev string:x6cd>" + animstruct.origin;
    thread function_e923f7db519106c6(str);
    animstruct function_65157170bf822ee5(players, player_rigs);

    if(level.var_f0150fb52a762f08["<dev string:x699>"]) {
      index--;
    } else {
      index++;
    }

    level.var_f0150fb52a762f08["<dev string:x699>"] = 0;
    level.var_f0150fb52a762f08["<dev string:x69e>"] = 0;
  }
}

function function_fca67c05fdfb62a() {
  num = self getentitynumber();

  while(true) {
    line(self.origin, self.player_rig.origin);
    print3d(self.origin, num);
    waitframe();
  }
}

function function_79cea6d0dbe1e22b(animstruct) {
  self endon(#"disconnect");

  while(true) {
    if(!level.var_f0150fb52a762f08["<dev string:x699>"] && self buttonPressed("<dev string:x6dd>")) {
      level.var_f0150fb52a762f08["<dev string:x69e>"] = 1;
      level notify(#"hash_4ca2ba630ed7a645");
      animstruct notify(#"hash_94b93d1bf2fbbb59");
      wait 0.4;
    } else if(!level.var_f0150fb52a762f08["<dev string:x69e>"] && self buttonPressed("<dev string:x6e8>")) {
      level.var_f0150fb52a762f08["<dev string:x699>"] = 1;
      level notify(#"hash_4ca2ba630ed7a645");
      animstruct notify(#"hash_94b93d1bf2fbbb59");
      wait 0.4;
    }

    waitframe();
  }
}

function function_e923f7db519106c6(text, time) {
  level notify(#"hash_b89aea78a630bad0");
  level endon(#"hash_b89aea78a630bad0");

  if(!isDefined(level.var_7564c00c38776fb6)) {
    level.var_7564c00c38776fb6 = newhudelem();
    level.var_7564c00c38776fb6.archived = 0;
    level.var_7564c00c38776fb6.vertalign = "<dev string:x4d4>";
    level.var_7564c00c38776fb6.horzalign = "<dev string:x4db>";
    level.var_7564c00c38776fb6.aligny = "<dev string:x4d4>";
    level.var_7564c00c38776fb6.alignx = "<dev string:x4db>";
    level.var_7564c00c38776fb6.y = 80;
    level.var_7564c00c38776fb6.fontscale = 1.2;
  }

  level.var_7564c00c38776fb6.alpha = 1;
  level.var_7564c00c38776fb6 setdevtext(text);
  println(text);

  if(isDefined(time)) {
    wait time;
    level.var_7564c00c38776fb6.alpha = 0;
  }
}

function function_c204bdf3d4bd0ba4() {
  structs = br_ending::function_f72972bf5283c6b4(br_ending::function_aee841cc7c8285c2());
  minx = min(level.br_level.br_mapbounds[0][0], level.br_level.br_mapbounds[1][0]);
  maxx = max(level.br_level.br_mapbounds[0][0], level.br_level.br_mapbounds[1][0]);
  miny = min(level.br_level.br_mapbounds[1][1], level.br_level.br_mapbounds[0][1]);
  maxy = max(level.br_level.br_mapbounds[1][1], level.br_level.br_mapbounds[0][1]);
  maxz = parachute::getc130height();
  midpointx = minx + (maxx - minx) * 0.5;
  midpointy = miny + (maxy - miny) * 0.5;
  origin = (midpointx, midpointy, maxz);
  angles = (72, 90, 0);

  if(!level.player isnoclip()) {
    level.player noclip();
  }

  level.player setOrigin(origin);
  level.player setplayerangles(angles);

  while(getdvarint(@ "hash_2d200a3da7fb2518") == 2) {
    foreach(struct in structs) {
      function_1150736b1620714e(struct.origin, 1, 1000);
    }

    waitframe();
  }
}

# /