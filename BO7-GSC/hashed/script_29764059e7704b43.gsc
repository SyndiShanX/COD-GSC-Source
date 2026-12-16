/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29764059e7704b43.gsc
**********************************************/

#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\bots\bots;
#using scripts\mp\operator;

#namespace namespace_226d1acbd80c264a;

function private autoexec __init__system__() {
  system::register(#"hash_212230dbc95c3ae9", undefined, undefined, &function_d03657dab3b263a1);
}

function private function_d03657dab3b263a1() {
  if(getdvarint(@ "hash_e6afce2cf5cf7515")) {
    return;
  }

  if(getdvarint(@ "hash_742caa13b3c2e685")) {
    return;
  }

  if(getdvarint(@ "hash_21b7433fe7d7e5ec", 1)) {
    return;
  }

  level endon(#"game_ended");
  setdvarifuninitialized(@ "hash_95e34f0acb24f5b1", 48);
  setdvarifuninitialized(@ "hash_643fb203d0765042", (750, 0, 0));
  setdvarifuninitialized(@ "hash_2d18f8b8b4998819", "<dev string:x24>");
  setDvar(@ "bot_disableallai", 1);
  setDvar(@ "hash_803cefdbe23f6bfe", 1);
  level.var_22773e0b911bedd3 = 1;
  level.var_7885fca068dae5d6 = 0;
  level.var_ba57ea5862ae69c5 = [];
  devgui::function_9082edeb5db93280("<dev string:x2b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4c>", "<dev string:x65>", &function_5367399920875bab);
  devgui::add_devgui_command("<dev string:x85>", "<dev string:x91>");
  devgui::function_eaac4ba4b3caf621("<dev string:x104>", @ "hash_d923532208e882e5");
  operator::function_2a088dd032a61c0a();
  level.var_2c0e835e4b112cdf = spawnStruct();
  level.var_2c0e835e4b112cdf.var_e3397abdb9c6b5ed = [];
  level.var_2c0e835e4b112cdf.var_4d6a525f76ee7053 = [];

  foreach(operator in level.var_b3fc180d242c4d12) {
    operatorbundle = operator::getoperatorbundle(operator);
    skins = operatorbundle.skins;

    foreach(skin in skins) {
      var_e72a106c23460887 = tolower(getxhashsourcename(skin.skin));

      if(function_99a10e54384be139(var_e72a106c23460887, operatorbundle)) {
        devgui::function_cd4e263c1f3018ae("<dev string:x114>" + var_e72a106c23460887, "<dev string:x11b>" + level.var_2c0e835e4b112cdf.var_e3397abdb9c6b5ed.size, &function_2fe508b123d6ed72);
        level.var_2c0e835e4b112cdf.var_e3397abdb9c6b5ed[level.var_2c0e835e4b112cdf.var_e3397abdb9c6b5ed.size] = operator;
        level.var_2c0e835e4b112cdf.var_4d6a525f76ee7053[level.var_2c0e835e4b112cdf.var_4d6a525f76ee7053.size] = var_e72a106c23460887;
      }
    }
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_99a10e54384be139(var_e72a106c23460887, operatorbundle) {
  if(issubstr(var_e72a106c23460887, "<dev string:x136>")) {
    if(getdvarint(@ "hash_8fb0b273e38438db", 1) && (issubstr(var_e72a106c23460887, "<dev string:x13a>") || issubstr(var_e72a106c23460887, "<dev string:x149>") || issubstr(var_e72a106c23460887, "<dev string:x158>") || issubstr(var_e72a106c23460887, "<dev string:x162>"))) {
      return 0;
    } else {
      return 1;
    }

    return;
  }

  return 0;
}

function private function_5367399920875bab() {
  level endon(#"game_ended");

  if(getdvarint(@ "hash_d79850106ac81a77")) {
    setDvar(@ "hash_d79850106ac81a77", 0);
    level.var_7885fca068dae5d6 = 0;
  }

  angles = (0, 180, 0);
  spacing = getdvarfloat(@ "hash_95e34f0acb24f5b1");
  right = anglestoright(angles) * spacing;
  left = anglestoleft(angles) * spacing;
  var_e181d691e00641a4 = 1;
  var_25797e9c698fe5c3 = 1;

  for(i = 0; i < level.var_2c0e835e4b112cdf.var_e3397abdb9c6b5ed.size; i++) {
    var_f42f76c57d89a47e = undefined;
    var_99a979d9340fd300 = undefined;

    if(i > 0) {
      if(i % 2 == 1) {
        var_f42f76c57d89a47e = right;
        var_99a979d9340fd300 = var_e181d691e00641a4;
        var_e181d691e00641a4++;
      } else {
        var_f42f76c57d89a47e = left;
        var_99a979d9340fd300 = var_25797e9c698fe5c3;
        var_25797e9c698fe5c3++;
      }
    }

    function_b5d9a88cacf47cec(var_99a979d9340fd300, var_f42f76c57d89a47e);
  }
}

function private function_b5d9a88cacf47cec(var_99a979d9340fd300 = 0, var_23330bc5eb3f428 = (0, 0, 0)) {
  starting_origin = getdvarvector(@ "hash_643fb203d0765042");
  angles = (0, 180, 0);
  team = getDvar(@ "hash_2d18f8b8b4998819");
  spawner = spawnStruct();
  spawner.angles = angles;
  origin = starting_origin + var_23330bc5eb3f428 * var_99a979d9340fd300;
  spawner.origin = origin;

  if(getdvarint(@ "hash_d923532208e882e5", 0)) {
    thread utility::draw_line_for_time(origin, origin + (0, 0, 128), 1, 1, 1, 120, "game_ended");
  }

  bots::spawn_bots(1, team, &function_25e573fe3838d91c, undefined, undefined, "recruit", spawner);
}

function private function_25e573fe3838d91c() {
  self function_3a7598d6982eb648(1);
  index = level.var_1f9fb992094061db ?? level.var_7885fca068dae5d6;

  if(isDefined(level.var_1f9fb992094061db)) {
    level.var_1f9fb992094061db = undefined;
  } else {
    level.var_7885fca068dae5d6++;
  }

  operator::createoperatorcustomization(level.var_2c0e835e4b112cdf.var_e3397abdb9c6b5ed[index], level.var_2c0e835e4b112cdf.var_4d6a525f76ee7053[index]);
  level.var_ba57ea5862ae69c5[level.var_ba57ea5862ae69c5.size] = self;
  thread function_b214cce58c4999d2();
}

function private function_f2fc8e48ea99d57a() {
  foreach(bot in level.var_ba57ea5862ae69c5) {
    bot kill();
  }
}

function private function_b214cce58c4999d2() {
  level endon(#"game_ended");
  self waittill(#"death");
  level.var_ba57ea5862ae69c5 = arrayremove(level.var_ba57ea5862ae69c5, self);
}

function private function_90c05b25589265ef() {
  foreach(bot in level.var_ba57ea5862ae69c5) {
    bot botsetflag("disable_rotation", 0);
  }
}

function private function_2fe508b123d6ed72(params) {
  if(!isDefined(params) || params.size < 1) {
    return;
  }

  if(level.var_ba57ea5862ae69c5.size > 0) {
    adddebugcommand("<dev string:x178>");
  }

  level.var_1f9fb992094061db = int(params[0]);
  function_b5d9a88cacf47cec();
}