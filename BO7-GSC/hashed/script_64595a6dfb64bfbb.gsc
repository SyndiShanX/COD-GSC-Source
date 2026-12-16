/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_64595a6dfb64bfbb.gsc
**********************************************/

#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\utility\game_utility;

#namespace namespace_45ad11e0c904ca70;

function private autoexec __init__system__() {
  system::register(#"hash_b4a6f18d8dd6c617", #"bgb", &__init__, &__main__);
}

function private __init__() {
  if(getdvarint(@ "hash_58b6c6f19581070c") || getdvarint(@ "hash_294f374ff45e6632") || getmatchrulesdata("zmData", "disableBGB")) {
    return;
  }

  callback::add(#"player_connect", &on_player_connect);
  callback::add("on_round_start", &on_round_start);
  callback::add("on_round_end", &on_round_end);
  callback::add("zm_exfil_success", &on_round_end);
  callback::add("zm_exfil_failure", &on_round_end);
  utility::registersharedfunc(#"hash_be28122e3a96907e", #"hash_ced75e023f3c8a20", &function_a3411808ea4d58eb);
}

function private __main__() {
  if(getdvarint(@ "hash_58b6c6f19581070c") || getdvarint(@ "hash_294f374ff45e6632") || getmatchrulesdata("zmData", "disableBGB")) {
    return;
  }
}

function private on_player_connect(params) {
  thread setup_devgui();
}

function on_round_start(params) {
  foreach(player in level.players) {
    player.var_a61ee633171141af = gettime();
  }
}

function on_round_end(params) {
  n_current_time = gettime();
  var_957e9d25e3f9e03 = params.var_957e9d25e3f9e03 ?? level.players;

  foreach(player in var_957e9d25e3f9e03) {
    if(!isPlayer(player)) {
      continue;
    }

    if(!isDefined(player.var_a61ee633171141af) || player.var_a61ee633171141af == 0) {
      var_25dc583c72ac7ba9 = 0;
    } else {
      var_25dc583c72ac7ba9 = n_current_time - player.var_a61ee633171141af;
    }

    var_1f2c0e75481f12a4 = utility::callsharedfunc(#"zombie_challenges", #"hash_25e2d68792d7b86a");
    aeeventname = #"zm_round_end";
    aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
    var_7924c4217cee5320 = game_utility::function_67138bc0fb9151ff();
    gamemode = level.challengegamemode;
    eventparams = [];
    utility::callsharedfunc(#"challenges", #"hash_20d6b9ff2d84e1e7", aeeventname, eventparams);
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_f3034aff9c9a5f6e")] = int(var_25dc583c72ac7ba9 / 1000);
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gobblegum_earn_rate_multiplier")] = int(getdvarfloat(@ "hash_a4bd3657b64a4479", 1) * 100);
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"pause_time_cumulative")] = function_e3cd85eead6e1fc7();
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_essence_collected")] = player.var_261e247f6094462;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_map_name")] = var_1f2c0e75481f12a4;

    if(player.var_f8ed1f37b6e13f4c) {
      eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_f3034aff9c9a5f6e")] = 1800;
    }

    if(isDefined(aeeventid)) {
      player function_2e45314624fdfdb8(aeeventid, eventparams);
    }

    player callback::callback("gobble_gum_on_round_end");
    player.var_a61ee633171141af = undefined;
  }
}

function function_a3411808ea4d58eb() {
  if(getdvarint(@ "hash_58b6c6f19581070c") || getdvarint(@ "hash_294f374ff45e6632") || getmatchrulesdata("zmData", "disableBGB")) {
    return 2147483647;
  }

  if(!isDefined(self.var_a61ee633171141af) || self.var_a61ee633171141af == 0) {
    var_25dc583c72ac7ba9 = 0;
  } else {
    var_25dc583c72ac7ba9 = gettime() - self.var_a61ee633171141af;
  }

  return int(clamp(900000 - var_25dc583c72ac7ba9, 0, 2147483647));
}

function private setup_devgui() {
  if(isDefined(level.var_f48fb440bc1fb0d3)) {
    return;
  }

  self endon(#"disconnect");
  wait 2;
  var_85cc4ceee30acd7f = self.name;
  devgui::function_9082edeb5db93280("<dev string:x24>" + var_85cc4ceee30acd7f + "<dev string:x2c>");
  devgui::function_cd4e263c1f3018ae("<dev string:x2e>", "<dev string:x4e>" + var_85cc4ceee30acd7f, &function_b1fb09d59c0f32d8);
  devgui::function_77df7fe7dd273e10();
}

function function_b1fb09d59c0f32d8(a_params) {
  player = function_fdfae7e5048bf698(a_params[0]);
  player.var_f8ed1f37b6e13f4c = 1;
}

function function_fdfae7e5048bf698(str_name) {
  foreach(player in level.players) {
    if(player.name == str_name) {
      return player;
    }

    if(isbot(player)) {
      if(issubstr(player.name, str_name)) {
        return player;
      }
    }
  }
}

function private function_9204bdd561429e80() {
  self notify("95e3f3e7647d0fcd");
  self endon("95e3f3e7647d0fcd");
  self endon(#"disconnect");
  self.var_e31fa44d3f590f81 fadeovertime(0.05);
  self.var_e31fa44d3f590f81.alpha = 1;
  self.var_e31fa44d3f590f81.hidden = 0;
  self.var_e31fa44d3f590f81 setdevtext("<dev string:x69>");
  wait 3;
  self.var_e31fa44d3f590f81 fadeovertime(1);
  self.var_e31fa44d3f590f81.alpha = 0;
}

# /