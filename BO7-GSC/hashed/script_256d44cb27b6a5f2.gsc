/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_256d44cb27b6a5f2.gsc
**********************************************/

#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\mp\playerachievements;

#namespace winstreak;

function private autoexec __init__system__() {
  system::register(#"win_streak", undefined, &pre_init, &post_init);
}

function private pre_init() {}

function private post_init() {
  if(!(getdvarint(@ "hash_106a82fa56d6c24f", 1) > 0)) {
    return;
  }

  level.winstreak = spawnStruct();
  function_b8c813f884d1effb();

  if(function_323522a0ab2ee503()) {
    level callback::add(#"player_connect", &on_player_connect);
    level callback::add(#"player_disconnect", &on_player_disconnect);
    level callback::add(#"hash_eb54ccc016130a88", &function_6d7acbafb1f4d32d);

    level callback::add(#"hash_9d92d48a58900ff6", &function_7ca542a6cbb39622);
  }

  setup_devgui();
}

function function_bfe07eb8c6d2db88(target, var_4337f11b8230a45f, var_ee570bf926268689) {
  if(!(getdvarint(@ "hash_106a82fa56d6c24f", 1) > 0)) {
    return;
  }

  thread function_67240080854c6dd2(target, 1, var_4337f11b8230a45f, var_ee570bf926268689);
}

function function_8434cc9b1f5a4b95(target) {
  if(!(getdvarint(@ "hash_106a82fa56d6c24f", 1) > 0)) {
    return;
  }

  thread function_67240080854c6dd2(target, 0);
}

function private function_323522a0ab2ee503() {
  if(!(getdvarint(@ "hash_106a82fa56d6c24f", 1) > 0)) {
    return false;
  }

  if(!level.winstreak.config) {
    return false;
  }

  if(!level.winstreak.config.var_e17395ee4e155814 || level.winstreak.config.var_e17395ee4e155814 == -1) {
    return false;
  }

  return true;
}

function private function_2e13ca1ab335630e() {
  var_31e94ecc9fbce548 = getscriptbundlenames(#"winstreakbundle");
  currentseason = getdvarint(@ "current_season", -1);

  foreach(bundlename in var_31e94ecc9fbce548) {
    var_7ac1aa20d95abc32 = getscriptbundle(bundlename);

    if(var_7ac1aa20d95abc32 && var_7ac1aa20d95abc32.season == currentseason) {
      return var_7ac1aa20d95abc32;
    }
  }
}

function private function_b8c813f884d1effb() {
  if(level.gametypebundle.isltm) {
    return;
  }

  gametype = game_utility::getgametype();
  scriptbundle = function_2e13ca1ab335630e();

  if(!scriptbundle) {
    println("<dev string:x24>" + getdvarint(@ "current_season", -1));
    return;
  }

  if(gametype == "br") {
    level.winstreak.config = scriptbundle.battleroyaleconfig;
    return;
  }

  if(gametype == "resurgence") {
    level.winstreak.config = scriptbundle.resurgenceconfig;
    return;
  }

  if(gametype == "bongo") {
    level.winstreak.config = scriptbundle.bongoconfig;
  }
}

function private on_player_connect(params) {
  player = self;

  if(!isDefined(player.winstreak)) {
    player.winstreak = spawnStruct();

    if(isbot(player)) {
      player.winstreak.var_a50921b1ed7d1c4a = getdvarint(@ "hash_3b0cf7d093bea552", 0);
      return;
    }

    player function_f7449428c4129fcc();

    if(getdvarint(@ "hash_4fe028361da9d3c8", 0) > 0) {
      player function_97eb799c41ac77bd();
      return;
    }

    player function_97eb799c41ac77bd();
  }
}

function private function_6d7acbafb1f4d32d(params) {
  winstreak = 0;

  if(params.victim.winstreak) {
    winstreak = params.victim.winstreak.var_a50921b1ed7d1c4a ?? 0;
  }

  winstreak = getdvarint(@ "hash_a4ca39877939bbbf", winstreak);

  if(winstreak > 0) {
    thread points::doscoreevent(#"elimination_winstreak", params.objweapon);
  }
}

function private function_f7449428c4129fcc() {
  achievementid = level.winstreak.config.var_e17395ee4e155814;
  assert(achievementid, "<dev string:x55>");
  thread function_bd3406c6d9e0e861(achievementid);
  playerachievements::getstate(self, achievementid);
}

function private function_bd3406c6d9e0e861(achievementid) {
  self notify(#"hash_b3e0efc4ac03d42f");
  self endon(#"hash_b3e0efc4ac03d42f");
  self endon(#"disconnect");
  self waittillmatch(#"challengeprogress", achievementid);
  var_3d88c965707d9a25 = playerachievements::function_ce48098d17912e1f(self, achievementid, "progress", 0);
  println("<dev string:x7f>" + self.name + "<dev string:xa2>" + achievementid + "<dev string:xac>" + var_3d88c965707d9a25);
  self.winstreak.var_a50921b1ed7d1c4a = var_3d88c965707d9a25;
  partymembers = [self];

  if(level.matchmakingmatch) {
    fireteammembers = self getfireteammembers();

    foreach(fireteammember in fireteammembers) {
      partymembers[partymembers.size] = fireteammember;
    }
  }

  partymembers = arrayremoveduplicates(partymembers);
  partymembers = function_5713d46873b29625(partymembers);
  var_12f45f8e2c93d7e7 = 0;

  foreach(member in partymembers) {
    if(member.winstreak.var_a50921b1ed7d1c4a && member.winstreak.var_a50921b1ed7d1c4a > 0) {
      var_12f45f8e2c93d7e7 = 1;
      break;
    }
  }

  foreach(player in partymembers) {
    if(!isDefined(player)) {
      continue;
    }

    if(var_12f45f8e2c93d7e7) {
      player setclientomnvar(o "ui_party_members_have_ongoing_winstreak", 1);
      continue;
    }

    player setclientomnvar(o "ui_party_members_have_ongoing_winstreak", 0);
  }
}

function private on_player_disconnect(params) {
  if(!isDefined(self.winstreak.var_a50921b1ed7d1c4a) || self.winstreak.var_a50921b1ed7d1c4a <= 0) {
    return;
  }

  partymembers = [];

  if(level.matchmakingmatch) {
    fireteammembers = self getfireteammembers();

    foreach(fireteammember in fireteammembers) {
      partymembers[partymembers.size] = fireteammember;
    }
  }

  partymembers = arrayremoveduplicates(partymembers);
  partymembers = function_5713d46873b29625(partymembers);
  var_12f45f8e2c93d7e7 = 0;

  foreach(member in partymembers) {
    if(member.winstreak.var_a50921b1ed7d1c4a && member.winstreak.var_a50921b1ed7d1c4a > 0) {
      var_12f45f8e2c93d7e7 = 1;
      break;
    }
  }

  foreach(player in partymembers) {
    if(!isDefined(player)) {
      continue;
    }

    if(var_12f45f8e2c93d7e7) {
      player setclientomnvar(o "ui_party_members_have_ongoing_winstreak", 1);
      continue;
    }

    player setclientomnvar(o "ui_party_members_have_ongoing_winstreak", 0);
  }
}

function private function_67240080854c6dd2(target, should_show, var_4337f11b8230a45f, var_ee570bf926268689) {
  player = self;
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!target) {
    assertmsg("<dev string:xb8>");
    return;
  }

  var_62fbea9cb24f9836 = target getentitynumber();
  omnvar = function_efba04acb2f9246e(var_62fbea9cb24f9836);
  player thread function_c2db9d3d438ed560(omnvar, var_62fbea9cb24f9836, should_show, var_4337f11b8230a45f, var_ee570bf926268689);
}

function private function_c2db9d3d438ed560(omnvar, var_62fbea9cb24f9836, should_show, var_4337f11b8230a45f, var_ee570bf926268689) {
  player = self;
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_e5652a304f75ea6b = should_show ? var_4337f11b8230a45f : 0;
  omnvar_value = player function_8087a5d064b81c0(omnvar, var_62fbea9cb24f9836, var_e5652a304f75ea6b, var_ee570bf926268689);
  player setclientomnvar(omnvar, omnvar_value);
  waitframe();
  player function_e69f53f80eb440a4(omnvar);
}

function private function_8087a5d064b81c0(omnvar, var_62fbea9cb24f9836, var_4337f11b8230a45f, var_ee570bf926268689) {
  player = self;
  value = 0;
  var_19f364528d876b4a = 0;

  if(var_ee570bf926268689) {
    var_19f364528d876b4a = 1;
  }

  assert((var_62fbea9cb24f9836 & 2047) === var_62fbea9cb24f9836, "<dev string:xe5>");
  value += var_62fbea9cb24f9836 << 0;
  var_4337f11b8230a45f = clampint(var_4337f11b8230a45f, 0, 31);
  value += var_4337f11b8230a45f << 11;
  assert((var_19f364528d876b4a & 1) === var_19f364528d876b4a, "<dev string:xe5>");
  value += var_19f364528d876b4a << 16;
  var_74ed249fe1cc9cfb = player function_80988973d7591e2e(omnvar);
  value += var_74ed249fe1cc9cfb << 17;
  return value;
}

function private function_97eb799c41ac77bd() {
  assert(self.winstreak, "<dev string:xf9>");
  self.winstreak.var_9eb9581a8a821026 = [];
  self.winstreak.var_6f220bb43209a1cc = [];

  for(i = 0; i < 5; i++) {
    omnvar = "ui_win_streak_channel_" + i + 1;
    self.winstreak.var_9eb9581a8a821026[omnvar] = 1;
    self.winstreak.var_6f220bb43209a1cc[omnvar] = 0;
  }
}

function private function_efba04acb2f9246e(var_62fbea9cb24f9836) {
  level endon(#"game_ended");
  player = self;
  player endon(#"death_or_disconnect");
  player notify("stop_win_streak_channel_alloc_" + var_62fbea9cb24f9836);
  player endon("stop_win_streak_channel_alloc_" + var_62fbea9cb24f9836);

  while(true) {
    omnvar = player function_c88f34ab89c721f();

    if(omnvar) {
      break;
    }

    waitframe();
  }

  return omnvar;
}

function private function_c88f34ab89c721f() {
  player = self;
  assert(player.winstreak, "<dev string:xf9>");

  foreach(omnvar, is_free in player.winstreak.var_9eb9581a8a821026) {
    if(is_free) {
      player.winstreak.var_9eb9581a8a821026[omnvar] = 0;
      return omnvar;
    }
  }
}

function private function_e69f53f80eb440a4(omnvar) {
  player = self;
  assert(player.winstreak, "<dev string:xf9>");
  player.winstreak.var_9eb9581a8a821026[omnvar] = 1;
}

function private function_80988973d7591e2e(omnvar) {
  player = self;
  assert(player.winstreak, "<dev string:xf9>");
  player.winstreak.var_6f220bb43209a1cc[omnvar] += 1;
  player.winstreak.var_6f220bb43209a1cc[omnvar] &= 1;
  return player.winstreak.var_6f220bb43209a1cc[omnvar];
}

function private setup_devgui() {
  devgui::function_9082edeb5db93280("<dev string:x118>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x126>", "<dev string:x137>", &function_38ae966bb195ab4d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x155>", "<dev string:x165>", &function_cc2ee57043547825);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x182>", "<dev string:x191>", &function_5ee057c3a2a51da9);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x1ad>");
  var_6dd2ae01b130369e = 16;

  for(i = 0; i < var_6dd2ae01b130369e; i++) {
    lv = i + 1;
    devgui::function_cd4e263c1f3018ae(lv, "<dev string:x1ca>" + lv, &function_9e5dca3a3cc83d98);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_9e5dca3a3cc83d98(params) {
  me = level.players[0];
  var_4337f11b8230a45f = int(params[0]);

  if(me.var_8aaf5644da13e6d) {
    me function_bfe07eb8c6d2db88(me.var_8aaf5644da13e6d, var_4337f11b8230a45f);

    if(!isDefined(me.var_b137c996b99b9bfa)) {
      me.var_b137c996b99b9bfa = [];
    }

    var_62fbea9cb24f9836 = me.var_8aaf5644da13e6d getentitynumber();
    me.var_b137c996b99b9bfa[var_62fbea9cb24f9836] = var_4337f11b8230a45f;
  }
}

function private function_5ee057c3a2a51da9(params) {
  me = level.players[0];

  if(me.var_8aaf5644da13e6d) {
    me function_8434cc9b1f5a4b95(me.var_8aaf5644da13e6d);

    if(!isDefined(me.var_b137c996b99b9bfa)) {
      me.var_b137c996b99b9bfa = [];
    }

    var_62fbea9cb24f9836 = me.var_8aaf5644da13e6d getentitynumber();
    me.var_b137c996b99b9bfa[var_62fbea9cb24f9836] = 0;
  }
}

function private function_38ae966bb195ab4d() {
  self notify(#"hash_5cd1762450af669e");
  self endon(#"hash_5cd1762450af669e");
  player = level.players[0];
  player endon(#"death_or_disconnect");
  level endon(#"game_ended", #"hash_bf16346515752e05");

  while(true) {
    if(player.sessionstate != "<dev string:x1e8>") {
      waitframe();
      continue;
    }

    var_bee4b6bbfed0c55b = player function_fed502b7f8891e6();

    if(!var_bee4b6bbfed0c55b) {
      waitframe();
      continue;
    }

    player.var_8aaf5644da13e6d = var_bee4b6bbfed0c55b;
    debug_color = (1, 1, 0);
    debug_string = "<dev string:x1f0>";

    if(player.var_b137c996b99b9bfa) {
      var_62fbea9cb24f9836 = var_bee4b6bbfed0c55b getentitynumber();

      if(player.var_b137c996b99b9bfa[var_62fbea9cb24f9836]) {
        debug_color = (0, 1, 0);
        debug_string = var_62fbea9cb24f9836 + "<dev string:x1f1>" + player.var_b137c996b99b9bfa[var_62fbea9cb24f9836];
      }
    }

    player function_4641de835d2d7cb(var_bee4b6bbfed0c55b, debug_string, debug_color);
    waitframe();
  }
}

function private function_7ca542a6cbb39622(params) {
  if(!(getdvarint(@ "hash_106a82fa56d6c24f", 1) > 0)) {
    return;
  }

  foreach(player in level.players) {
    foreach(var_5fef21b1cd5936d0 in params.teamplayers) {
      var_fa6f400c4f1e37f1 = 0;

      if(var_5fef21b1cd5936d0.winstreak) {
        var_fa6f400c4f1e37f1 = var_5fef21b1cd5936d0.winstreak.var_a50921b1ed7d1c4a ?? 0;
      }

      var_fa6f400c4f1e37f1 = getdvarint(@ "hash_a4ca39877939bbbf", var_fa6f400c4f1e37f1);

      var_fa6f400c4f1e37f1 += 1;
      player function_bfe07eb8c6d2db88(var_5fef21b1cd5936d0, var_fa6f400c4f1e37f1, 1);
    }
  }
}

function private function_fed502b7f8891e6() {
  var_a7a404ce7bd87446 = createentitytypemask(["<dev string:x1f3>"]);
  var_f05621cae586a83d = cos(30);

  if(isPlayer(self) && self getcamerathirdperson()) {
    view_origin = self getcamerathirdpersonorigin();
    var_f05621cae586a83d = cos(80);
  } else if(issentient(self.vehicle)) {
    veh = self.vehicle;
    view_origin = veh getEye() + (0, 0, self getplayerviewheight() / 2);
  } else {
    view_origin = self getvieworigin();
  }

  trace_start = view_origin;
  player_angles = self getplayerangles();
  var_fe7a645b39ffd903 = anglesToForward(player_angles);
  trace_dist = 2500;
  var_d3f030749f6993cf = getentitiesinradiusfrompartitiongrid(trace_start, trace_dist, var_a7a404ce7bd87446, [self]);
  var_cfd336c4bde101c5 = 0;

  foreach(ent in var_d3f030749f6993cf) {
    var_b450de0f1a8cf657 = vectordot(var_fe7a645b39ffd903, vectorNormalize(ent.origin - trace_start));
    var_79856eee032728bd = var_b450de0f1a8cf657 >= var_f05621cae586a83d;

    if(!var_79856eee032728bd) {
      continue;
    }

    var_cfd336c4bde101c5 = 1;
    break;
  }

  if(!var_cfd336c4bde101c5) {
    return;
  }

  trace_end = trace_start + var_fe7a645b39ffd903 * trace_dist;
  var_f79efbe4ba0fbc79 = self isvehicleactive();
  trace_contents = trace::create_contents(1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
  ignore_ents = [];
  ignore_ents[ignore_ents.size] = self;
  results = physics_raycast(trace_start, trace_end, trace_contents, ignore_ents, var_f79efbe4ba0fbc79, "<dev string:x200>", 0, 1);
  return results.size ? results[0]["<dev string:x215>"] : undefined;
}

function private function_cc2ee57043547825() {
  level notify(#"hash_bf16346515752e05");
}

function private function_4641de835d2d7cb(target, var_487c7510603edfd9, color, sphere_radius) {
  if(!isDefined(var_487c7510603edfd9)) {
    var_487c7510603edfd9 = "<dev string:x1f0>";
  }

  if(!isDefined(color)) {
    color = (1, 0, 0);
  }

  if(!isDefined(sphere_radius)) {
    sphere_radius = 5;
  }

  level endon(#"hash_bf16346515752e05");

  if(!target || !target.origin || !self) {
    return;
  }

  end = target.origin + (0, 0, 30);
  line(self.origin, end, color);
  sphere(end, sphere_radius, color);
  print3d(end, var_487c7510603edfd9, color);
}

# /