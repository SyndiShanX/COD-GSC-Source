/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4264337d9d42a4d0.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\br\gametypes\br_bunker_utility.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\flags;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\playerachievements;

#namespace namespace_e190d7ff394e5ad0;

function private autoexec __init__system__() {
  system::register(#"hash_573520eb8bb31597", undefined, &function_59b64014ec1b06eb, undefined);
}

function private function_59b64014ec1b06eb() {
  thread main();
}

function private main() {
  function_5c4de6fdc4dae18();
}

function private function_5c4de6fdc4dae18() {
  level endon(#"game_ended");

  if(!level.gametypebundle.var_8feab651d46d21e7 || getdvarint(@ "hash_44a1f87e1fc68be9", 0) == 1) {
    return;
  }

  init_dev_gui();
  function_cf9e45759523ca7e();
  callback::add(#"player_connect", &function_5c8953420160bf88);
  callback::add(#"hash_7633ef4b4aa02c94", &function_a5316f188a9e755b);
  callback::add(#"hash_92f629d70137a6ae", &function_b0fa1c7c90136d88);
}

function private function_b0fa1c7c90136d88(params) {
  if(game_utility_mp::privatematch()) {
    return 0;
  }

  function_95b3cdc28bee4220();

  if(!getdvarint(@ "hash_5f2e8961ce6800f0", 0) && !function_2dfcb1eb5cf9cb72()) {
    logstring("contract_elite_spawn::contract_elite_is_match_valid - match is not valid!");
    return;
  }

  if(!getdvarint(@ "hash_5f2e8961ce6800f0", 0) && !function_cd5da75f80143b73()) {
    logstring("contract_elite_spawn::contract_elite_tablet_any_one_has_CQ_token - no players have CQ token");
    return;
  }

  if(getdvarint(@ "hash_45894c18a845fc10", 1)) {
    thread function_ab902ae04f184b75();
  }

  thread function_493a79009d90daea();
  thread function_150cedbd2c1e5241();
  thread function_62b01275bf94ec15();

  for(i = 0; i < level.var_8f136c8fd717b50.var_d715606c781daf51.numspawn; i++) {
    var_ac05a35c20062cf5 = function_bb00165187720990();

    if(!isDefined(var_ac05a35c20062cf5)) {
      break;
    }

    if(!isDefined(level.var_8f136c8fd717b50.tablets)) {
      level.var_8f136c8fd717b50.tablets = [];
    }

    level.var_8f136c8fd717b50.tablets[level.var_8f136c8fd717b50.tablets.size] = var_ac05a35c20062cf5;
  }

  function_13907679dafbe91b();
}

function private function_a5316f188a9e755b(params) {
  itemtype = params.activity.varianttag;
  item = params.scriptable;

  if(itemtype == "elite_ironclad" && item && item.type == level.var_8f136c8fd717b50.var_d715606c781daf51.var_662c0e0f93d5cb33) {
    function_f290aa8b5ee42705(item);

    if(!getdvarint(@ "hash_3139404a28d45266", 0)) {
      logstring("contract_elite_spawn::on_common_item_used -> redeeming token for player " + self.name);
      challenges::function_c3bb7e398db26f49();
    }
  }
}

function private function_cf9e45759523ca7e() {
  level.var_8f136c8fd717b50 = {};
  var_475a65568f5da3be = getDvar(@ "hash_214bd32ecd32be2b", "champions_quest_settings_ingame_ironclad");
  level.var_8f136c8fd717b50.var_d715606c781daf51 = getscriptbundle(hashcat(%"hash_7cbd51496ee82983", var_475a65568f5da3be));
  var_1a1b2f807eff3d34 = getDvar(@ "hash_90a87023a787b969", "champions_quest_settings_global_ironclad");
  level.var_8f136c8fd717b50.var_b99015e5d63b6443 = getscriptbundle(hashcat(%"hash_3a59f70225b655a9", var_1a1b2f807eff3d34));
}

function private function_5c8953420160bf88(params) {
  if(isbot(self)) {
    return;
  }

  var_71ec5b331d77e8f1 = function_7cec2b8a6d070948();

  if(var_71ec5b331d77e8f1 > 0) {
    thread function_55e5ff455785e077(var_71ec5b331d77e8f1);

    if(utility::issharedfuncdefined(#"elite_ironclad", #"on_player_connected", 0)) {
      utility::callsharedfunc(#"elite_ironclad", #"on_player_connected", var_71ec5b331d77e8f1);
    }

    playerachievements::getstate(self, var_71ec5b331d77e8f1);
  }
}

function function_7cec2b8a6d070948() {
  if(level.gametypebundle.var_8feab651d46d21e7 && level.var_8f136c8fd717b50.var_b99015e5d63b6443) {
    return level.var_8f136c8fd717b50.var_b99015e5d63b6443.var_4b4a5ee58e2207a4;
  }
}

function private function_55e5ff455785e077(var_71ec5b331d77e8f1) {
  self endon(#"disconnect");
  self waittillmatch(#"challengeprogress", var_71ec5b331d77e8f1);
  challenges::function_cbbd0e7b71fa0d1e(var_71ec5b331d77e8f1);

  if(isDefined(level.var_8f136c8fd717b50.tablets)) {
    if(function_d79a46d20c62e5b0(self)) {
      function_accb0d75162d591a();
    }
  }
}

function private function_cd5da75f80143b73() {
  foreach(player in level.players) {
    if(function_d79a46d20c62e5b0(player)) {
      return true;
    }
  }

  return false;
}

function private function_95b3cdc28bee4220() {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  waitframe();
}

function private function_bb00165187720990() {
  var_aca62897ae41fa94 = getlootspawnpointcount();

  if(var_aca62897ae41fa94 == 0) {
    assertmsg("<dev string:x24>");
    return;
  }

  var_ac4ea5562756ef1d = randomint(var_aca62897ae41fa94);
  current_index = var_ac4ea5562756ef1d;

  while(true) {
    var_12b22f441aa2f95d = getlootspawnpoint(current_index);

    if(function_1c0b8e1906a799ce(var_12b22f441aa2f95d)) {
      break;
    }

    current_index = (current_index + 1) % var_aca62897ae41fa94;

    if(current_index == var_ac4ea5562756ef1d) {
      assertmsg("<dev string:x69>");
      return;
    }
  }

  var_ac05a35c20062cf5 = function_7cf49d67d6226b99(var_12b22f441aa2f95d.origin, var_12b22f441aa2f95d.angles);
  disablelootspawnpoint(current_index);
  return var_ac05a35c20062cf5;
}

function private function_7cf49d67d6226b99(origin, angles) {
  ground_offset = getdvarint(@ "hash_6616b12ed778fb40", 16);
  spawn_origin = origin + (0, 0, ground_offset);
  spawn_options = common_item::function_bc5ff2958b71a708(spawn_origin, angles);
  spawn_options.var_fd47e835523b473f = 1;
  spawn_options.var_8bb8a5f40b911466 = 1;
  spawn_options.critical = 1;
  var_ac05a35c20062cf5 = common_item::function_61c2c0251e742ffd(common_item::function_80af1e9daffacc7d(level.var_8f136c8fd717b50.var_d715606c781daf51.var_662c0e0f93d5cb33), 1, spawn_options);
  var_ac05a35c20062cf5 setscriptablepartstate(level.var_8f136c8fd717b50.var_d715606c781daf51.var_662c0e0f93d5cb33, "visible");
  var_ac05a35c20062cf5 function_7653c765b6c7b815();

  foreach(player in level.players) {
    if(var_ac05a35c20062cf5 scriptablemaskallowed()) {
      var_ac05a35c20062cf5 function_d6a7b7ef13a57f38(player);
    }
  }

  return var_ac05a35c20062cf5;
}

function private function_1c0b8e1906a799ce(var_9c0a936fdf13eecd) {
  if(!function_4d8bf982a880bc4e(var_9c0a936fdf13eecd.index) || var_9c0a936fdf13eecd.game_extrainfo == 1) {
    return false;
  }

  if(br_contract_manager::function_d0e283b300baf433(var_9c0a936fdf13eecd.origin)) {
    return false;
  }

  if(var_9c0a936fdf13eecd.var_7170c800cd435d40 == 0) {
    return false;
  }

  if(br_gametypes::isfeatureenabled(#"circle") && level.var_8f136c8fd717b50.var_d715606c781daf51.var_f3c59172d6694bed) {
    danger_time = br_circle_util::gettimetilldangerforpoint(var_9c0a936fdf13eecd.origin);
    circle_end = br_circle::gettimetillcircleclosing(1);

    if(circle_end < danger_time) {
      return false;
    }
  }

  if(br_bunker_utility::function_5f3fda39a064e862(var_9c0a936fdf13eecd.origin)) {
    return false;
  }

  return true;
}

function private function_62b01275bf94ec15() {
  level endon(#"game_ended");
  flags::gameflagwait("infil_animatic_complete");
  wait 1.5;
  var_1c46d07eabedb094 = [];

  foreach(player in level.players) {
    if(function_d79a46d20c62e5b0(player)) {
      if(!var_1c46d07eabedb094[player.team]) {
        var_1c46d07eabedb094[player.team] = 1;
        hud_util::showsplashtoteam(player.team, level.var_8f136c8fd717b50.var_d715606c781daf51.var_56a45f8c829a2b9a, undefined, undefined, undefined, undefined, level.var_8f136c8fd717b50.var_d715606c781daf51.var_2c3a354c4f04bbb5);
        level thread br_public::brleaderdialogteam(level.var_8f136c8fd717b50.var_d715606c781daf51.var_e5f400458296beca, player.team, undefined, 2);
      }
    }
  }
}

function private function_150cedbd2c1e5241() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_done");

  for(circle = 0; true; circle++) {
    function_d1ef89854157f1c0(circle);
    level waittill(#"br_circle_set");
  }
}

function private function_493a79009d90daea() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_done");
  timer = getdvarint(@ "hash_89e38055ad9ac8ec", -1);

  if(timer != -1) {
    wait timer;
    function_f290aa8b5ee42705();
  }
}

function private function_d1ef89854157f1c0(circle_index) {
  if(circle_index >= level.var_8f136c8fd717b50.var_d715606c781daf51.var_4e546608028d0fea) {
    function_f290aa8b5ee42705();
  }
}

function private function_f290aa8b5ee42705(var_9977ac7b415a5042) {
  if(!(isDefined(level.var_8f136c8fd717b50) && isDefined(level.var_8f136c8fd717b50.tablets))) {
    return;
  }

  foreach(tablet in level.var_8f136c8fd717b50.tablets) {
    if(!isDefined(tablet)) {
      continue;
    }

    if(var_9977ac7b415a5042 != tablet) {
      tablet function_7653c765b6c7b815();

      foreach(player in level.players) {
        if(tablet scriptablemaskallowed()) {
          tablet function_d6a7b7ef13a57f38(player);
        }
      }
    }
  }

  level.var_8f136c8fd717b50.tablets = [];
}

function private function_ac95e58167a2b784() {
  player = self;

  if(!(isDefined(level.var_8f136c8fd717b50) && isDefined(level.var_8f136c8fd717b50.tablets))) {
    return;
  }

  foreach(tablet in level.var_8f136c8fd717b50.tablets) {
    if(!isDefined(tablet)) {
      continue;
    }

    tablet disablescriptableplayeruse(player);

    if(tablet scriptablemaskallowed() && !tablet function_50b79f4d4032e234(player)) {
      tablet function_d6a7b7ef13a57f38(player);
    }
  }
}

function private function_13907679dafbe91b() {
  if(!(isDefined(level.var_8f136c8fd717b50) && isDefined(level.var_8f136c8fd717b50.tablets))) {
    return;
  }

  foreach(player in level.players) {
    if(function_d79a46d20c62e5b0(player)) {
      player function_accb0d75162d591a();
      continue;
    }

    player function_ac95e58167a2b784();
  }
}

function private function_accb0d75162d591a() {
  player = self;

  if(!(isDefined(level.var_8f136c8fd717b50) && isDefined(level.var_8f136c8fd717b50.tablets))) {
    return;
  }

  foreach(tablet in level.var_8f136c8fd717b50.tablets) {
    if(!isDefined(tablet)) {
      continue;
    }

    tablet enablescriptableplayeruse(player);

    if(tablet scriptablemaskallowed()) {
      tablet function_6113853a877d5460(player);
    }
  }
}

function private function_d79a46d20c62e5b0(player) {
  return player.var_82a2163fbb84a684 && player.var_82a2163fbb84a684 > 0 || getdvarint(@ "hash_3189c115e658ac69", 0);
}

function private function_2dfcb1eb5cf9cb72() {
  assert(isDefined(level.totalplayers));

  if(level.var_8f136c8fd717b50.var_d715606c781daf51.var_91b380f71234a20d > 0) {
    percentage = level.var_8f136c8fd717b50.var_d715606c781daf51.var_91b380f71234a20d / 100;
    var_ee7e4762f16f61fd = getdvarint(@ "party_maxplayers");
    var_77df3ed83db655c0 = var_ee7e4762f16f61fd * percentage;

    if(level.totalplayers < var_77df3ed83db655c0) {
      return false;
    }
  }

  return true;
}

function function_ab902ae04f184b75() {
  level endon(#"game_ended");
  level waittill(#"hash_9609f01aea71b406");
  function_f290aa8b5ee42705();
}

function private init_dev_gui() {
  var_2ba69d88abe636ca = "<dev string:xaf>";
  devgui::function_9082edeb5db93280(var_2ba69d88abe636ca + "<dev string:xce>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd8>", "<dev string:xf1>", &function_d4f462c9d3cd78be);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(var_2ba69d88abe636ca);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x10a>", "<dev string:x119>", &function_e31a46b3777042a0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x128>", "<dev string:x144>", &function_fcca1010ca11d5e8);
  devgui::function_77df7fe7dd273e10();
}

function private function_e31a46b3777042a0() {
  var_ac05a35c20062cf5 = function_7cf49d67d6226b99(level.player.origin, (0, 0, 0));
  level.var_8f136c8fd717b50.tablets[level.var_8f136c8fd717b50.tablets.size] = var_ac05a35c20062cf5;
  function_13907679dafbe91b();
}

function private function_fcca1010ca11d5e8() {
  if(isDefined(level.var_8f136c8fd717b50.tablets) && level.var_8f136c8fd717b50.tablets.size > 0) {
    if(!isDefined(level.elite_ironclad.var_4521333d3db1a377)) {
      level.elite_ironclad.var_4521333d3db1a377 = 0;
    }

    tablet = level.var_8f136c8fd717b50.tablets[level.elite_ironclad.var_4521333d3db1a377];
    level.player setOrigin(tablet.origin + (0, 0, 50));
    level.elite_ironclad.var_4521333d3db1a377++;

    if(level.elite_ironclad.var_4521333d3db1a377 >= level.var_8f136c8fd717b50.tablets.size) {
      level.elite_ironclad.var_4521333d3db1a377 = 0;
    }
  }
}

function function_d4f462c9d3cd78be() {
  hud_util::showsplashtoall(level.var_8f136c8fd717b50.var_d715606c781daf51.var_56a45f8c829a2b9a, undefined, undefined, undefined, undefined, level.var_8f136c8fd717b50.var_d715606c781daf51.var_2c3a354c4f04bbb5);
}

# /