/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ob\ob_dialogue_util.gsc
**********************************************/

#using script_14d76aa023628152;
#using scripts\mp\overlord.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\utility;

#namespace namespace_a44ea015d13493;

function function_bcb7e936377aa6bf() {}

function function_64e611d5b3db9f2e(dialogue, players, var_cdf477eda0a78811, var_e796fb9ff9201afc, clearcurrent, maxlines) {
  if(!isDefined(self.var_1c02349c6d98a704)) {
    self.var_1c02349c6d98a704 = 0;
  }

  if(!isDefined(maxlines) && isDefined(level.var_b332ab4e308e478b)) {
    maxlines = level.var_b332ab4e308e478b;
  }

  assert(!isDefined(maxlines) || maxlines >= 1, "<dev string:x24>");

  if(!isDefined(var_cdf477eda0a78811)) {
    var_cdf477eda0a78811 = "distance";
  }

  if(!isDefined(players)) {
    players = level.players;
  }

  if(!isarray(players)) {
    array = [];
    array[0] = players;
    players = array;
  }

  if(!isDefined(var_e796fb9ff9201afc)) {
    var_e796fb9ff9201afc = 512;
  }

  var_70d674602692d264 = var_e796fb9ff9201afc * var_e796fb9ff9201afc;

  foreach(player in players) {
    if(clearcurrent && isDefined(player.dialoguehud) || isDefined(player.dialoguehud) && player.dialoguehud.size >= maxlines) {
      function_490ed9e2b5d8dd6c(players, 1, maxlines - 1);
    }
  }

  if(isPlayer(self)) {
    color = "^3";
  } else if(isDefined(self.team)) {
    switch (self.team) {
      case #"hash_7c2d091e6337bf54":
        color = "^1";
        break;
      case #"hash_5f54b9bf7583687f":
        color = "^5";
        break;
      case #"hash_24b14065e10b1f8d":
        color = "^4";
        break;
      default:
        color = "^2";
        break;
    }
  } else {
    color = "^2";
  }

  print_str = "";

  if(isDefined(self.name)) {
    print_str += self.name;
  } else if(isPlayer(self)) {
    print_str += "Player";
  } else if(isDefined(self.team)) {
    if(isDefined(level.var_d2b0a2a8d5fde2d4[self.team])) {
      print_str += level.var_d2b0a2a8d5fde2d4[self.team];
    } else {
      switch (self.team) {
        case #"hash_7c2d091e6337bf54":
          print_str += "Enemy";
          break;
        case #"hash_24b14065e10b1f8d":
          print_str += "Team3";
          break;
        case #"hash_5f54b9bf7583687f":
          print_str += "Friendly";
          break;
        default:
          print_str += "Civ";
          break;
      }
    }
  }

  if(print_str != "") {
    print_str = color + print_str;
  }

  foreach(player in players) {
    var_c5649557ab2f0155 = "";

    if(var_cdf477eda0a78811 == "always") {
      var_c5649557ab2f0155 = " (radio)";
    } else if(isDefined(self.origin)) {
      playerdistsq = distancesquared(self.origin, player.origin);

      if(playerdistsq > var_70d674602692d264) {
        if(var_cdf477eda0a78811 == "never") {
          continue;
        } else {
          var_c5649557ab2f0155 = " (radio)";
        }
      }
    }

    var_d7566886f6b9556b = print_str + var_c5649557ab2f0155 + ": ^7" + dialogue;
    thread function_63cec73e5f8707ab(var_d7566886f6b9556b, player);
  }
}

function function_63cec73e5f8707ab(string, player) {
  if(isDefined(self.var_1c02349c6d98a704)) {
    self.var_1c02349c6d98a704++;
  }

  var_1f2d1184e020963f = int(4.9);
  lineheight = int(10);
  var_3a80a7bd515e3e74 = int(2);

  if(isDefined(level.var_246632663f4539d4)) {
    endy = level.var_246632663f4539d4;
  } else {
    endy = 420;
  }

  width = int(clamp(string.size * var_1f2d1184e020963f, 350, 630));
  string_array = utility::wrap_text(string, int(630 / var_1f2d1184e020963f));
  height = lineheight * string_array.size + var_3a80a7bd515e3e74 * 2;
  text_array = [];

  foreach(i, string in string_array) {
    text = newclienthudelem(player);
    text.alpha = 0;

    text setdevtext(string);

    text.fontscale = 1;
    text.row = i;
    text_array[text_array.size] = text;
  }

  bg = newclienthudelem(player);
  bg.alpha = 0;
  bg setshader("black", width, height);

  if(isDefined(player.dialoguehud)) {
    foreach(dialogueline in player.dialoguehud) {
      foreach(hud in dialogueline) {
        hud moveovertime(0.3);
        hud.y -= height + 5;
      }
    }
  } else {
    player.dialoguehud = [];
  }

  array = arraycombine(text_array, [bg]);
  array[0] endon(#"ob_dialogue_print_clear");
  player.dialoguehud[player.dialoguehud.size] = array;

  foreach(hud in array) {
    hud.alignx = "center";
    hud.aligny = "top";
    hud.x = 320;
    hud.y = height * -1;
    hud.sort = 5;

    if(isDefined(hud.row)) {
      hud.y += hud.row * lineheight + var_3a80a7bd515e3e74;
    }
  }

  endy -= height;

  foreach(hud in array) {
    hud fadeovertime(0.3);

    if(isDefined(hud.row)) {
      hud.alpha = 1;
    } else {
      hud.alpha = 0.5;
    }

    hud moveovertime(0.3);

    if(isDefined(hud.row)) {
      hud.y = endy + hud.row * lineheight + var_3a80a7bd515e3e74;
      continue;
    }

    hud.y = endy;
  }

  wait 8.3;

  foreach(hud in array) {
    hud fadeovertime(2);
    hud.alpha = 0;
  }

  wait 2;

  if(isDefined(self.var_1c02349c6d98a704)) {
    self.var_1c02349c6d98a704--;

    if(self.var_1c02349c6d98a704 < 0) {
      self.var_1c02349c6d98a704 = 0;
    }
  }

  foreach(i, dialogueline in player.dialoguehud) {
    if(dialogueline[0] == array[0]) {
      player.dialoguehud[i] = undefined;

      if(isint(i)) {
        function_cdc669dbc8ea2101(player.dialoguehud);
      }

      break;
    }
  }

  if(!player.dialoguehud.size) {
    player.dialoguehud = undefined;
  }

  foreach(hud in array) {
    hud destroy();
  }
}

function function_490ed9e2b5d8dd6c(players = level.players, immediate, maxlines) {
  if(!isarray(players)) {
    array = [];
    array[0] = players;
    players = array;
  }

  foreach(player in players) {
    if(!isDefined(player.dialoguehud)) {
      return;
    }

    thread function_f2a8ec6b33a9cd7d(player, immediate, maxlines);
  }
}

function function_f2a8ec6b33a9cd7d(player, immediate, maxlines = 0) {
  linestoclear = [];
  currentlines = player.dialoguehud.size;

  for(i = 0; i < currentlines && currentlines - linestoclear.size > maxlines; i++) {
    player.dialoguehud[i][0] notify(#"ob_dialogue_print_clear");
    linestoclear[linestoclear.size] = player.dialoguehud[i];
    player.dialoguehud[i] = undefined;
  }

  player.dialoguehud = arraycombine(player.dialoguehud);

  if(!immediate) {
    foreach(dialogueline in linestoclear) {
      foreach(hud in dialogueline) {
        if(hud.alpha > 0) {
          hud fadeovertime(2);
          hud.alpha = 0;
        }
      }
    }

    wait 2;
  }

  if(isDefined(player.dialoguehud) && !player.dialoguehud.size) {
    player.dialoguehud = undefined;
  }

  foreach(dialogueline in linestoclear) {
    foreach(hud in dialogueline) {
      if(isDefined(hud)) {
        hud destroy();
      }
    }
  }
}

function function_5dd188f92cdcc2f9() {}

function function_cad9d9ba8c1649a8(var_6f0f75bb4949321, position, endons) {
  self endon(#"activity_ended");

  if(isDefined(endons)) {
    foreach(str in endons) {
      self endon(str);
    }
  }

  for(var_6ab9cab40be69133 = []; isDefined(position); var_6ab9cab40be69133 = arraycombine(players, var_6ab9cab40be69133)) {
    wait 1;

    if(isvector(position)) {
      org = position;
    } else {
      org = position.origin;
    }

    players = function_51e6d195c113bf0f(org);

    if(players.size > 0 && var_6ab9cab40be69133.size > 0) {
      players = arrayremove(players, var_6ab9cab40be69133);
    }

    if(players.size > 0) {
      namespace_3192fb6d0258167::function_cb4750c84882dd07(var_6f0f75bb4949321, players);
    }
  }
}

function function_4dfe0f98d49e2245(var_6f0f75bb4949321, position) {
  self endon(#"activity_ended");
  wait 1;
  players = function_51e6d195c113bf0f(position);

  if(players.size > 0) {
    namespace_3192fb6d0258167::function_cb4750c84882dd07(var_6f0f75bb4949321, players);
  }
}

function function_51e6d195c113bf0f(position) {
  self endon(#"activity_ended");
  players = [];
  var_37c8b9effa47207c = region_difficulty_manager::function_f9fbb630598afdc7(position);

  foreach(player in level.players) {
    if(isalive(player)) {
      var_973339c0023ebe8c = region_difficulty_manager::function_f9fbb630598afdc7(player.origin);

      if(var_973339c0023ebe8c.index == var_37c8b9effa47207c.index && !activity_participation::function_75a087aafc3f50a4(player)) {
        players[players.size] = player;
      }
    }
  }

  return players;
}

function function_ef5f3aa7dd329ee9(var_6f0f75bb4949321, position, range, endons) {
  self endon(#"activity_ended");

  if(isDefined(endons)) {
    foreach(str in endons) {
      self endon(str);
    }
  }

  if(!isDefined(range)) {
    range = 3072;
  }

  for(var_6ab9cab40be69133 = []; isDefined(position); var_6ab9cab40be69133 = arraycombine(players, var_6ab9cab40be69133)) {
    wait 1;

    if(!isDefined(position)) {
      break;
    }

    if(isvector(position)) {
      org = position;
    } else {
      org = position.origin;
    }

    players = function_4095952bb2b88e3c(org, range);

    if(players.size > 0 && var_6ab9cab40be69133.size > 0) {
      players = arrayremove(players, var_6ab9cab40be69133);
    }

    if(players.size > 0) {
      namespace_3192fb6d0258167::function_cb4750c84882dd07(var_6f0f75bb4949321, players);
    }
  }
}

function function_69c16219002ce52a(var_6f0f75bb4949321, position, range) {
  self endon(#"activity_ended");

  if(!isDefined(range)) {
    range = 3072;
  }

  if(isvector(position)) {
    org = position;
  } else {
    org = position.origin;
  }

  wait 1;
  players = function_4095952bb2b88e3c(org, range);

  if(players.size > 0) {
    namespace_3192fb6d0258167::function_cb4750c84882dd07(var_6f0f75bb4949321, players);
  }
}

function function_4095952bb2b88e3c(position, range) {
  self endon(#"activity_ended");
  players = player_utility::script_getplayersinradius(position, range);

  if(players.size > 0) {
    foreach(player in players) {
      if(activity_participation::function_e7fc1202ac164928(self, player)) {
        continue;
      }

      if(activity_participation::function_75a087aafc3f50a4(player)) {
        players = arrayremove(players, player);
      }
    }
  }

  return players;
}

function function_dc4e170d2a0bcc7b(activity_instance, var_4bb8a1d0b8201252, var_f66207cc8525e0b8, wait_time = 60, loop_time = 0) {
  self notify(#"hash_e2346517e2037ec4");
  self endon(#"hash_e2346517e2037ec4");
  activity_instance endon(#"reset");
  activity_instance endon(#"hash_90cbb55089bebc06");

  if(!isDefined(var_4bb8a1d0b8201252)) {
    var_4bb8a1d0b8201252 = utility::create_deck([]);
  }

  if(!isDefined(var_f66207cc8525e0b8)) {
    var_f66207cc8525e0b8 = utility::create_deck([]);
  }

  if(var_4bb8a1d0b8201252.items.size <= 0 && var_f66207cc8525e0b8.items.size <= 0) {
    return;
  }

  childthread function_b110fdf1206553b5(activity_instance, var_4bb8a1d0b8201252, var_f66207cc8525e0b8, wait_time, loop_time);

  while(true) {
    activity_instance waittill(#"hash_fdb9a9759eb73a30");
    childthread function_b110fdf1206553b5(activity_instance, var_4bb8a1d0b8201252, var_f66207cc8525e0b8, wait_time, loop_time);
  }
}

function private function_b110fdf1206553b5(activity_instance, var_4bb8a1d0b8201252, var_f66207cc8525e0b8, wait_time, loop_time) {
  self notify(#"hash_2800209b23fc381a");
  self endon(#"hash_2800209b23fc381a");
  activity_instance endon(#"reset");
  activity_instance endon(#"hash_478f922a2ef2cb22");
  activity_instance endon(#"hash_90cbb55089bebc06");
  var_90e785614ef01966 = var_4bb8a1d0b8201252.items.size;
  var_18c5be85f0b2c356 = 0;
  var_8bcdc4d0c62224ec = var_f66207cc8525e0b8.items.size;
  nag_count = 0;

  if(loop_time <= 0) {
    var_90e785614ef01966 = min(var_90e785614ef01966, 1);
    var_8bcdc4d0c62224ec = min(var_8bcdc4d0c62224ec, 1);
    loop_time = wait_time;
  }

  var_dc3dacc6b9347f89 = var_4bb8a1d0b8201252;

  if(var_90e785614ef01966 <= 0) {
    if(var_8bcdc4d0c62224ec <= 0) {
      return;
    }

    var_dc3dacc6b9347f89 = var_f66207cc8525e0b8;
  }

  if(getdvarint(@ "hash_fb7ddd656c8358e7", 0) > 0) {
    wait_time = getdvarint(@ "hash_fb7ddd656c8358e7", 0);
    loop_time = wait_time;
  }

  wait wait_time;

  while(var_18c5be85f0b2c356 < var_90e785614ef01966 || nag_count < var_8bcdc4d0c62224ec) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(activity_instance.team, activity_instance.sessionsquadid);

    if(!overlord::function_dce0a14273dfa0a8(var_64bb57aa2d6e8b35.players)) {
      var_2bd5057684b04767 = var_dc3dacc6b9347f89 utility::deck_draw();

      if(var_dc3dacc6b9347f89 == var_4bb8a1d0b8201252) {
        var_18c5be85f0b2c356++;
        level thread overlord::playconversation(var_2bd5057684b04767, var_64bb57aa2d6e8b35.players);
      } else {
        nag_count++;
        level thread overlord::playevent(var_2bd5057684b04767, var_64bb57aa2d6e8b35.players);
      }

      squad_leader = squad_utility::getsquadleader(activity_instance.team, activity_instance.sessionsquadid);

      if(var_90e785614ef01966 <= 0) {
        var_dc3dacc6b9347f89 = var_f66207cc8525e0b8;
      } else if(var_8bcdc4d0c62224ec <= 0) {
        var_dc3dacc6b9347f89 = var_4bb8a1d0b8201252;
      } else {
        var_dc3dacc6b9347f89 = var_dc3dacc6b9347f89 == var_4bb8a1d0b8201252 ? var_f66207cc8525e0b8 : var_4bb8a1d0b8201252;
      }

      wait loop_time;
    }

    wait 1;
  }
}

function function_59555024123d61b1() {
  self notify(#"hash_478f922a2ef2cb22");
}

function function_a75a6225c05ffc2a() {
  self notify(#"hash_fdb9a9759eb73a30");
}

function function_350aab4e9e891554() {
  self notify(#"hash_90cbb55089bebc06");
}