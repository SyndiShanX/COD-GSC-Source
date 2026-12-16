/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\gametypes\zm_rb_battle.gsc
****************************************************/

#using script_11083f13727030d8;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_laststand.gsc;
#using scripts\mp\zm\zm.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\zm_player_damage.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\zm\zm_utility.gsc;
#using script_44cd18225e55c2ac;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_exfil_sat.gsc;
#using scripts\mp\zm\gametypes\zm_rb.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\hud_util;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\hud_message;
#using scripts\mp\laststand;
#using scripts\mp\playerlogic;

#namespace zm_rb_battle;

function private autoexec __init__system__() {
  system::register(#"zm_rb_battle", undefined, &pre_main, &post_main);
}

function main() {
  level.var_309f8f867be84cac = level.callbackplayerdamage;
  utility::add_fx("zm_battle_round_turn_zombie_fx", "vfx_sat_gameplay_zm_battle_zombie_upgrade");
  utility::add_fx("zm_battle_zombie_dot_beam_fx_pink", "vfx_sat_gameplay_zm_battle_tethering_variant_beam_pink");
  utility::add_fx("zm_battle_zombie_dot_beam_fx_green", "vfx_sat_gameplay_zm_battle_tethering_variant_beam_green");
  utility::add_fx("zm_battle_zombie_dot_beam_fx_blue", "vfx_sat_gameplay_zm_battle_tethering_variant_beam_blue");
  utility::add_fx("zm_battle_zombie_dot_beam_fx_orange", "vfx_sat_gameplay_zm_battle_tethering_variant_beam_orange");
  level callback::add(#"hash_d1a92de471252a4c", &function_4a858a1890a40761);
  level callback::add(#"prematch_done", &on_prematch_done);
  zm_rb::main();
  level.var_7ba8e230ba9b5a6 = level.getspawnpoint;
  level.getspawnpoint = &function_ad695af0ad886d23;
  level.forceteamassignmentoverride = &function_106b4ec52c161221;
  level.var_88b2f2f2ff4a5eb9 = 1;
  level.callbackplayerdamage = &function_d8dd6f115f9cc3e5;
  level.var_916aae8097d37e9e = &function_5e44c2be9935ea2b;
  level.var_4f74daf63a19988 = &function_672254a8ad55cb9b;
  level thread function_d04ad8053ddf342f();
  level.var_597f31ee570896c0 = undefined;
  level.var_a4cfd83be97ed632 = 0.1;
  level.var_322288976df3a25f = 1;
  level.var_545d992d40a9d7de = &function_47e7fd3186c92684;
  level.var_6781718da4f78d1c.spawndelay = 0.5;
  level.var_26b0e4fd32e52842 = 1;
  level.var_65957518390e3d2a = &function_1850a9749b8a371a;
  zm_round_spawning::function_47a0f02e6a5d5987(60);
  level.var_8becd2bbda719919 = [];
  level.var_65170497e30cb890 = 0;
  level callback::add(#"player_disconnect", &function_64b197e703d64c71);
  level callback::add(#"player_death", &function_cb993eb68903e55f);
  level callback::add(#"player_connect", &onplayerconnect);
  level callback::add(#"player_spawned", &function_a98d4a7e879aad4e);
  level callback::add("on_turned", &function_2155df2d270bd080);
  level callback::add("on_brainrot_end", &function_d621f384d1ce9621);
  utility::registersharedfunc(#"gametype", #"hash_d0478e891f1b7f12", &function_a6997b7f59c5d720);
  utility::registersharedfunc(#"zm", #"hash_275603844e04e7ac", &function_e47a14a8bc1980d);
  utility::registersharedfunc(#"zm", #"hash_8e5cbc74839b479b", &function_15d5b1b6ff9f4d32);
  utility::registersharedfunc(#"zm", #"hash_95f8b65e45fc2ef4", &function_27d0e721b387e31b);
  utility::registersharedfunc(#"zm", #"hash_57e52c648ecc4c3c", &function_303b32452b560183);
  utility::registersharedfunc(#"zombie", #"hash_8bb723b1f8109716", &function_28d5778f1a74e5e0);
  level.var_2877abcdb93fa63e = 1;
  level.var_6f7c74f0631d7019 = 1;
  level.var_96d4f8dc0c3cfea3 = 1;
  level.var_f26901c860968ae9 = 1;
  level.var_a2ec909b9c4522c9 = 1;
  utility::registersharedfunc(#"zm", #"hash_23531ae6b4a96397", &function_b7e19ab19a8f879c);
  level callback::add("on_round_end", &function_345a175ca0e95d6);
  level.var_5542fc8f8eafa0c0 = 1;
  level callback::add("on_zombie_ai_spawned", &function_f065b4d5bb4b6c6d);
  level zombie_utils::function_dfae6a5bd222c586(&function_a718539dd97c6a1f);
  callback::get_template("dawg") callback::add("on_ai_init", &function_b0c254f0de61901d);
  level thread function_c92fa0d874f6fc2a();
}

function private pre_main() {
  if(!function_f1e239dcd2d059e8()) {
    return;
  }

  iprintlnbold("<dev string:x24>");

  utility::registersharedfunc(#"hash_e6631a637c421a0", #"hash_e7d385b05ef40638", &function_aba24040138248c6);
}

function private post_main() {
  if(!function_f1e239dcd2d059e8()) {
    return;
  }

  iprintlnbold("<dev string:x3b>");
  setdevdvar(@ "bot_notarget", 2);

  level callback::add(#"register_team_data", &function_fed950ba91b95eca);
  level.modelaststandallowed = &function_316af3d056afeb2d;
  level thread function_67ff27704bbf6bc0();
}

function function_67ff27704bbf6bc0() {
  level endon(#"game_ended");
  utility::registersharedfunc(#"shockstick", #"hash_282a95fe348c0434", &function_f88257b6c159b403);
  level thread function_51056a5373d7a409();
  utility::flag_wait_all("scriptables_ready", "zone_setup_finished");
  utility::flag_set("power_on");
}

function private function_7d4ea2ca1855aeeb() {
  return level.connectingplayers;
}

function private function_d04ad8053ddf342f() {
  level endon(#"game_ended");

  if(!game_utility_mp::matchmakinggame()) {
    level.connectingplayers = 1;
    println("<dev string:x53>" + level.connectingplayers);
    return;
  }

  level.connectingplayers = 4;

  while(!level.players.size) {
    waitframe();
  }

  humancount = 0;
  partymembers = getpartyinfo();

  foreach(memberinfo in partymembers) {
    if(!memberinfo.isai) {
      humancount++;
    }
  }

  level.connectingplayers = humancount;
  println("<dev string:x85>" + level.connectingplayers);
}

function private function_4a858a1890a40761(params) {
  if(level.prematchperiod) {
    utility::flag_set("delay_begin_round_logic");
  }
}

function private on_prematch_done(params) {
  utility::flag_clear("delay_begin_round_logic");
}

function private onplayerconnect(params) {
  utility::ent_flag_init("zmbattle_color_init");
  thread function_92dd64e788a3774e();
}

function private function_92dd64e788a3774e(time) {
  self endon(#"disconnect");
  timeout = gettime() + utility::function_4b74c15943231980(60);
  self.var_a7773b1c7453eb22 = 1;

  while(true) {
    if(function_791dcf0ce4bf51e7() || gettime() >= timeout) {
      self.var_a7773b1c7453eb22 = undefined;
      return;
    }

    wait 1;
  }
}

function private function_791dcf0ce4bf51e7() {
  if(isbot(self)) {
    return true;
  }

  return istrue(self.versusdone);
}

function private function_1850a9749b8a371a() {
  count = 0;

  foreach(player in level.players) {
    if(!player.pers["streamSyncComplete"] || player.model == "") {
      continue;
    }

    if(player.var_a7773b1c7453eb22) {
      continue;
    }

    count++;
  }

  var_627995efe61b41ed = function_7d4ea2ca1855aeeb();
  return count >= var_627995efe61b41ed;
}

function function_51056a5373d7a409() {
  level utility::flag_wait("begin_round_logic");
  wait 2;

  foreach(player in level.players) {
    player thread hud_message::showsplash(#"zm_rb_battle");
  }
}

function private function_ad695af0ad886d23() {
  return [[level.var_7ba8e230ba9b5a6]]();
}

function private function_aba24040138248c6() {
  return 30;
}

function private function_106b4ec52c161221(params) {
  self.var_4e51acfa5ac7d486 = self getentitynumber();
  return zm::function_824ea4febe3f5318(params);
}

function private function_c92fa0d874f6fc2a() {
  level endon(#"game_ended");
  waitframe();
  addfaction("zombies0");
  addfaction("zombies1");
  addfaction("zombies2");
  addfaction("zombies3");
  addfaction("friendly_agents0");
  addfaction("friendly_agents1");
  addfaction("friendly_agents2");
  addfaction("friendly_agents3");
  function_12caff5f610d2f9("friendly_agents0", "zombies0", "HOSTILE");
  function_12caff5f610d2f9("friendly_agents0", "zombies1", "NEUTRAL");
  function_12caff5f610d2f9("friendly_agents0", "zombies2", "NEUTRAL");
  function_12caff5f610d2f9("friendly_agents0", "zombies3", "NEUTRAL");
  function_12caff5f610d2f9("friendly_agents1", "zombies1", "HOSTILE");
  function_12caff5f610d2f9("friendly_agents1", "zombies0", "NEUTRAL");
  function_12caff5f610d2f9("friendly_agents1", "zombies2", "NEUTRAL");
  function_12caff5f610d2f9("friendly_agents1", "zombies3", "NEUTRAL");
  function_12caff5f610d2f9("friendly_agents2", "zombies2", "HOSTILE");
  function_12caff5f610d2f9("friendly_agents2", "zombies0", "NEUTRAL");
  function_12caff5f610d2f9("friendly_agents2", "zombies1", "NEUTRAL");
  function_12caff5f610d2f9("friendly_agents2", "zombies3", "NEUTRAL");
  function_12caff5f610d2f9("friendly_agents3", "zombies3", "HOSTILE");
  function_12caff5f610d2f9("friendly_agents3", "zombies0", "NEUTRAL");
  function_12caff5f610d2f9("friendly_agents3", "zombies1", "NEUTRAL");
  function_12caff5f610d2f9("friendly_agents3", "zombies2", "NEUTRAL");
}

function private function_9e675e863e6e3d62(faction) {
  var_ab36476e753c8548 = self getfaction();

  if(var_ab36476e753c8548 == faction) {
    return;
  }

  if(var_ab36476e753c8548 && var_ab36476e753c8548 != "") {
    self leavefaction();
  }

  if(faction && faction != "") {
    self joinfaction(faction);
  }
}

function private function_fed950ba91b95eca(_) {
  level.teamnamelist = level.activeteams;
}

function private function_d8dd6f115f9cc3e5(einflictor, eattacker, idamage, idflags, smeansofdeath, fdistance, objweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, var_2300d396e46c0fe7, var_cdd29ad5d1362c2, var_6e998899533df3cf, willknockdown, additionalparams) {
  dmg_struct = {
    #additionalparams: additionalparams, #willknockdown: willknockdown, #var_6e998899533df3cf: var_6e998899533df3cf, #var_cdd29ad5d1362c2: var_cdd29ad5d1362c2, #var_2300d396e46c0fe7: var_2300d396e46c0fe7, #partname: partname, #modelindex: modelindex, #timeoffset: timeoffset, #shitloc: shitloc, #vdir: vdir, #vpoint: vpoint, #objweapon: objweapon, #fdistance: fdistance, #smeansofdeath: smeansofdeath, #idflags: idflags, #idamage: idamage, #eattacker: eattacker, #einflictor: einflictor
  };

  if(isPlayer(eattacker) || isPlayer(eattacker.owner)) {
    if(isPlayer(eattacker.owner)) {
      player_attacker = eattacker.owner;
    } else {
      player_attacker = eattacker;
    }

    if(player_attacker.team != self.team) {
      dmg_struct.idamage = 0;
    }
  }

  dmg_struct = namespace_1b9d7114ac9b32e3::function_8509d988e53f1c55(dmg_struct);
  [[level.var_309f8f867be84cac]](dmg_struct.einflictor, dmg_struct.eattacker, dmg_struct.idamage, dmg_struct.idflags, dmg_struct.smeansofdeath, dmg_struct.fdistance, dmg_struct.objweapon, dmg_struct.vpoint, dmg_struct.vdir, dmg_struct.shitloc, dmg_struct.timeoffset, dmg_struct.modelindex, dmg_struct.partname, dmg_struct.var_2300d396e46c0fe7, dmg_struct.var_cdd29ad5d1362c2);
}

function private function_316af3d056afeb2d(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration) {
  var_5a21ae30d213cce9 = zm_laststand::function_d96558297a3c2b2b(undefined, [self]);
  return laststand::function_7072b516e6cffb7c() > 0 || var_5a21ae30d213cce9;
}

function private function_5e44c2be9935ea2b() {
  if(level.var_41e82ca9c2b4c55a) {
    return;
  }

  var_2c8dd3a974851bf2 = [];

  foreach(team in level.activeteams ?? []) {
    var_2c8dd3a974851bf2[var_2c8dd3a974851bf2.size] = {
      #var_741060df695c7f61: 0, #team: team
    };
  }

  waitframe();
  alive_players = zm_laststand::get_alive_players();

  if(alive_players.size <= 1) {
    if(getdvarint(@ "hash_53657f2e905ea522", 0)) {
      return;
    }

    level.var_41e82ca9c2b4c55a = 1;
    level utility::flag_set("zm_game_over");
    waitframe();
    winner = alive_players[0];

    if(isDefined(winner)) {
      winner thread function_33c747f2d3395db8();
    }

    foreach(player in level.players) {
      player val::set("zm_rb_battle_end_game", "ignoreme", 1);
      player val::set("zm_rb_battle_end_game", "damage", 0);
      player val::set("zm_rb_battle_end_game", "usability", 0);
      player val::set("zm_rb_battle_end_game", "allow_revive_teammate", 0);
      player killstreaks::clearkillstreaks();
    }

    level notify(#"hash_c3feb4193eacaf44");

    player_number = winner ? "<dev string:xb3>" + winner getentitynumber() : "<dev string:xba>";
    iprintlnbold("<dev string:xbf>" + player_number);
    logstring("<dev string:xbf>" + player_number);

    var_21a2b6ca7b9a3e0f = 1;
    namespace_2c0a06b7d96890b6::slowmotionendofgame(var_21a2b6ca7b9a3e0f);

    foreach(player in level.players) {
      if(!isalive(player) || player.sessionstate == "spectator") {
        player thread function_cacb899fd5e76ff3();
        continue;
      }

      player thread namespace_6538eb3d75c4239b::function_8f261015e4f861ae(player == winner);
    }

    wait 4.5;
    level.var_1a7d5de49b6970b1 = 1;
    level.postgamehitmarkerwaittime = 0;
    utility::array_thread(level.players, &val::reset_all, "zm_rb_battle_end_game");
    end_reason = game["end_reason"]["objective_completed"];
    level namespace_2c0a06b7d96890b6::endgame(winner, end_reason, game["end_reason"]["mp_faction_eliminated"]);
  }
}

function private function_cacb899fd5e76ff3() {
  self endon(#"disconnect");
  self.var_14955bc056bab547 = 1;
  thread playerlogic::spawnclient();
  self waittill(#"spawned_player");
  val::set("zm_rb_battle_end_game", "freezecontrols", 1);
  val::set("zm_rb_battle_end_game", "show_hud", 0);
  val::set("zm_rb_battle_end_game", "show_crosshair", 0);
  thread hud_util::fade_out(0, "black");
  thread namespace_6538eb3d75c4239b::function_8f261015e4f861ae(0);
}

function private function_672254a8ad55cb9b(_) {}

function private function_33c747f2d3395db8() {
  round_num = zm_utility::get_round_number();

  if(round_num >= 15) {
    var_f4d7db627a54c9c8 = 2;
  } else if(round_num >= 10 && utility::cointoss()) {
    var_f4d7db627a54c9c8 = 2;
  } else if(round_num >= 5) {
    var_f4d7db627a54c9c8 = 1;
  } else {
    return;
  }

  bgb::function_701b66d2240de5a4(var_f4d7db627a54c9c8);
}

function private function_a718539dd97c6a1f(dmg_struct) {
  player_attacker = isPlayer(dmg_struct.eattacker) ? dmg_struct.eattacker : dmg_struct.eattacker.owner;

  if(isPlayer(player_attacker) && !function_15d5b1b6ff9f4d32(player_attacker, self)) {
    val::set("insta_kill", "kill_on_damage", 0);
    return 0;
  }

  return -1;
}

function function_f1e239dcd2d059e8() {
  return game_utility::getgametype() == "zm_rb_battle";
}

function private function_64b197e703d64c71(params) {
  function_b622592f0cdd80b9(self);
}

function private function_cb993eb68903e55f(params) {
  function_b622592f0cdd80b9(self);

  foreach(player in level.var_8becd2bbda719919) {
    player.var_dc3889efdf3539fc++;
    player stats::function_fe615555f60e88b9(player.var_dc3889efdf3539fc);
  }
}

function private function_a98d4a7e879aad4e(params) {
  if(isbot(self)) {
    zm::function_bb6410e521a32fce(params);
  }

  self.var_1421ac16245da12a = [];

  if(level.var_8becd2bbda719919.size > 0) {
    val::set("zombie_battle", "round_spawning_ignore_player", 1);
  }

  level.var_8becd2bbda719919[level.var_8becd2bbda719919.size] = self;
  self.var_dc3889efdf3539fc = 0;
  stats::function_fe615555f60e88b9(self.var_dc3889efdf3539fc);
}

function private function_b622592f0cdd80b9(player) {
  function_dfe7d8de018dafa9(player);
  var_440829c970056409 = -1;

  for(index = 0; index < level.var_8becd2bbda719919.size; index++) {
    if(level.var_8becd2bbda719919[index] == player) {
      var_440829c970056409 = index;
      break;
    }
  }

  if(var_440829c970056409 < 0) {
    return;
  }

  if(var_440829c970056409 < level.var_65170497e30cb890) {
    level.var_65170497e30cb890--;
  } else if(level.var_65170497e30cb890 >= level.var_8becd2bbda719919.size - 1) {
    level.var_65170497e30cb890 = 0;
    function_1842f81521d746a();
  }

  level.var_8becd2bbda719919 = arrayremove(level.var_8becd2bbda719919, player);
  var_61247b05ea20fd49 = level.var_8becd2bbda719919[level.var_65170497e30cb890];

  if(isDefined(var_61247b05ea20fd49)) {
    var_61247b05ea20fd49 val::reset("zombie_battle", "round_spawning_ignore_player");
  }
}

function private function_dfe7d8de018dafa9(player) {
  if(!player.var_1421ac16245da12a) {
    return;
  }

  foreach(var_b4ed6962472eaca6 in player.var_1421ac16245da12a) {
    if(var_b4ed6962472eaca6.beam) {
      var_b4ed6962472eaca6.beam delete();
    }

    if(var_b4ed6962472eaca6.zombie) {
      var_b4ed6962472eaca6.zombie.var_91ff6dfd15819d5b = 0;
      var_b4ed6962472eaca6.zombie.var_cdecf1e47953c494 = undefined;
    }
  }

  player.var_1421ac16245da12a = [];
}

function private function_47e7fd3186c92684() {
  return 10;
}

function private function_345a175ca0e95d6(params) {
  level endon(#"game_ended");
  wait 3;
  var_da000f0f5791f912 = getaiarray();
  next_round = params.roundnumber + 1;

  foreach(zombie in var_da000f0f5791f912) {
    if(!isalive(zombie)) {
      continue;
    }

    if(!function_6d832749991a9f10(zombie)) {
      continue;
    }

    new_health = int(namespace_9d8e359c3b1041e5::function_870440d8340968c0(zombie.subclass, next_round));

    if(new_health > zombie.maxhealth) {
      var_3f2e530d6e2c76c0 = zombie.health / zombie.maxhealth;
      zombie ai::function_38dbe69f03da5207(new_health);
      zombie.health = int(zombie.maxhealth * var_3f2e530d6e2c76c0);
    }

    zombie._blackboard.var_e9288b4c21f355a9 = next_round;

    if(isDefined(level.var_148e14aa588539af)) {
      [[level.var_148e14aa588539af]](zombie, next_round);
    }

    playFXOnTag(utility::getfx("zm_battle_round_turn_zombie_fx"), zombie, "tag_origin");
  }
}

function private function_f88257b6c159b403(shockstick) {
  if(isai(self)) {
    if(shockstick.owner != self.enemy) {
      return false;
    }
  }

  return true;
}

function private function_b0c254f0de61901d(params) {
  setignoremegroup("team_players", "dawg");
  thread function_c49f4d44b2d78cdc();
}

function private function_f065b4d5bb4b6c6d(params) {
  if(!function_6d832749991a9f10(self)) {
    return;
  }

  if(!level.var_940944048759b0ed && self.var_8f7b67390c7a40b2 && !issubstr(self.var_8f7b67390c7a40b2, "zombie_base")) {
    level.var_940944048759b0ed = self.var_8f7b67390c7a40b2;
  }

  if(level.var_65170497e30cb890 >= level.var_8becd2bbda719919.size) {
    level.var_65170497e30cb890 = 0;
  }

  var_61247b05ea20fd49 = level.var_8becd2bbda719919[level.var_65170497e30cb890];
  var_61247b05ea20fd49 val::set("zombie_battle", "round_spawning_ignore_player", 1);
  zombie_utils::function_943c4490a2b966c8(var_61247b05ea20fd49, "zm_rb_battle", -1);
  self.favoriteenemy = var_61247b05ea20fd49;
  level.var_65170497e30cb890++;

  if(level.var_65170497e30cb890 < level.var_8becd2bbda719919.size) {
    function_384409e9f3ad9ad8(function_b3988325430ce242(self.subclass));
  } else {
    level.var_65170497e30cb890 = 0;

    if(level.var_940944048759b0ed) {
      function_384409e9f3ad9ad8(level.var_940944048759b0ed);
      level.var_940944048759b0ed = undefined;
    } else {
      function_1842f81521d746a();
    }
  }

  var_61247b05ea20fd49 = level.var_8becd2bbda719919[level.var_65170497e30cb890];
  var_61247b05ea20fd49 val::reset("zombie_battle", "round_spawning_ignore_player");
  thread function_b1e2af32920822d();
  thread function_4d89c01337b6b118();
}

function private function_6d832749991a9f10(zombie) {
  if(!isDefined(zombie.var_104b92bfbd83cbbb)) {
    return false;
  }

  return zombie.var_104b92bfbd83cbbb == "zm_round_spawning" || zombie.var_104b92bfbd83cbbb == "special_zombie_spawn" || zombie.var_104b92bfbd83cbbb == "zm_cleanup" || zombie.var_104b92bfbd83cbbb == "mixed_zombie_spawn";
}

function private function_4d89c01337b6b118() {
  self endon(#"death");

  while(true) {
    wait 30;

    if(self.var_91ff6dfd15819d5b) {
      continue;
    }

    var_677fd192aa2dbd2b = "run";

    if(self._blackboard.movetype == "super_sprint") {
      target_player = self.favoriteenemy;

      if(target_player && function_2d68335716d8f01f(target_player) && function_a64d3c3e96a809ed(target_player)) {
        thread function_1aa4dda781285561(target_player);
      }

      continue;
    } else if(self._blackboard.movetype == "sprint") {
      var_677fd192aa2dbd2b = "super_sprint";
    }

    if(self._blackboard.movetype == "run") {
      var_677fd192aa2dbd2b = "sprint";
    }

    zombie_utils::function_a8ce00e0448cb6f0(var_677fd192aa2dbd2b, "battle_speedup", 18);

    if(var_677fd192aa2dbd2b != self._blackboard.movetype) {
      return;
    }
  }
}

function private function_3014f94d8df1a4a0() {
  return int(24 / level.var_8becd2bbda719919.size);
}

function private function_2d68335716d8f01f(player) {
  if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 1, 0)) {
    return false;
  }

  if(self.target_attractor || zombie_utils::function_bf1464d09f4e4b40()) {
    return false;
  }

  if(player utility::ent_flag("aether_shroud_in_use")) {
    return false;
  }

  return true;
}

function private function_a64d3c3e96a809ed(player) {
  if(!player.var_1421ac16245da12a) {
    return true;
  }

  return player.var_1421ac16245da12a.size < function_3014f94d8df1a4a0();
}

function private function_1aa4dda781285561(target_player) {
  self endon(#"death");

  if(!isDefined(self.var_ed39bb77e3525b11) || !isDefined(target_player.var_ed39bb77e3525b11)) {
    if(!isDefined(target_player.var_ed39bb77e3525b11)) {
      target_player function_da964da2e4ae81e0();

      if(!self || !target_player) {
        return;
      }

      if(!function_2d68335716d8f01f(target_player) || !function_a64d3c3e96a809ed(target_player)) {
        return;
      }
    }

    if(!isDefined(self.var_ed39bb77e3525b11) || !isDefined(target_player.var_ed39bb77e3525b11)) {
      msg = "<dev string:xd8>";

      if(!isDefined(self.var_ed39bb77e3525b11)) {
        msg += "<dev string:x106>" + self getentitynumber() + "<dev string:x10e>";
      }

      if(!isDefined(target_player.var_ed39bb77e3525b11)) {
        msg += "<dev string:x135>" + target_player getentitynumber() + "<dev string:x13d>";
      }

      assertmsg(msg);

      return;
    }
  }

  self.var_91ff6dfd15819d5b = 1;
  self.var_f97bdacf1059e265 = target_player;
  self.var_cdecf1e47953c494 = playfxontagsbetweenclients(utility::getfx("zm_battle_zombie_dot_beam_fx" + self.var_ed39bb77e3525b11), self, "j_spine4", target_player, "j_spine4");
  self.var_b3957a8305a0d21a = {
    #zombie: self, #beam: self.var_cdecf1e47953c494
  };
  target_player.var_1421ac16245da12a[target_player.var_1421ac16245da12a.size] = self.var_b3957a8305a0d21a;
  callback::add(#"on_ai_killed", &function_20980fc0323c91d3);

  if(target_player getscriptablepartstate("ltm_mode_fx", 1) != "battle_tether_on" + target_player.var_ed39bb77e3525b11) {
    target_player setscriptablepartstate("ltm_mode_fx", "battle_tether_on" + target_player.var_ed39bb77e3525b11, 0);
  }

  while(true) {
    target_player = self.favoriteenemy;

    if(!target_player || !function_2d68335716d8f01f(target_player)) {
      function_6851185ebe76c4f4();
      return;
    }

    target_player dodamage(1, target_player.origin, self, self);
    wait 1;
  }
}

function private function_da964da2e4ae81e0(timeout = 1) {
  self endon(#"death_or_disconnect");
  utility::ent_flag_wait_or_timeout("zmbattle_color_init", timeout);
}

function private function_20980fc0323c91d3(params) {
  function_6851185ebe76c4f4();
}

function private function_6851185ebe76c4f4() {
  callback::remove(#"on_ai_killed", &function_20980fc0323c91d3);

  if(self.var_cdecf1e47953c494) {
    target_player = self.var_f97bdacf1059e265;

    if(target_player.var_1421ac16245da12a && self.var_b3957a8305a0d21a) {
      target_player.var_1421ac16245da12a = arrayremove(target_player.var_1421ac16245da12a, self.var_b3957a8305a0d21a);
    }

    self.var_cdecf1e47953c494 delete();

    if(target_player && !target_player.var_1421ac16245da12a.size) {
      target_player setscriptablepartstate("ltm_mode_fx", "all_vfx_off", 0);
    }
  }

  self.var_91ff6dfd15819d5b = 0;
}

function private function_b1e2af32920822d() {
  self endon(#"death");

  if(getdvarint(@ "hash_c7c69df615ba2ab4", 0)) {
    thread function_3e0e95f6310901be();
  }

  thread function_d0fbe87cf3cd06af();

  while(true) {
    self waittill(#"enemy");
    thread function_8babe99d5ad21bd4();

    if(!isalive(self.favoriteenemy) && !zombie_utils::function_bf1464d09f4e4b40()) {
      var_61247b05ea20fd49 = undefined;
      var_9751294ac742693b = 999999;

      foreach(player in level.var_8becd2bbda719919) {
        if(!isDefined(player.var_22ccf3c1bf47d57a)) {
          player.var_22ccf3c1bf47d57a = 0;
        }

        if(player.var_22ccf3c1bf47d57a < var_9751294ac742693b) {
          var_61247b05ea20fd49 = player;
          var_9751294ac742693b = player.var_22ccf3c1bf47d57a;
        }
      }

      if(var_61247b05ea20fd49) {
        var_61247b05ea20fd49.var_22ccf3c1bf47d57a++;
        zombie_utils::function_943c4490a2b966c8(var_61247b05ea20fd49, "zm_rb_battle", -1);
        self.favoriteenemy = var_61247b05ea20fd49;
      }
    }
  }
}

function private function_384409e9f3ad9ad8(aitype) {
  level.var_fea17bce20653bd0 = 1;
  level.var_ce15231a8fc0b26e = aitype;
  level.var_7ca494dfc830114f = 1;
}

function private function_1842f81521d746a() {
  level.var_fea17bce20653bd0 = 0;
  level.var_ce15231a8fc0b26e = undefined;
  level.var_7ca494dfc830114f = 0;
}

function private function_d0fbe87cf3cd06af() {
  self endon(#"death");
  utility::ent_flag_init("base_eye_glow_off");
  utility::flag_wait("scriptables_ready");
  waitframe();
  wait 0.1;

  if(self isscriptable()) {
    if(self.subclass && issubstr(self.subclass, "zombie_mimic")) {
      utility::function_32b24db3127bff40(#"mouth", "mouth_off");
    } else {
      utility::function_32b24db3127bff40(#"base", "base_off");
    }
  }

  val::set("zm_rb_battle", "allow_change_zombie_eye_glow", 0);
  utility::ent_flag_set("base_eye_glow_off");
}

function private function_8babe99d5ad21bd4() {
  self endon(#"death");
  utility::ent_flag_wait("base_eye_glow_off");
  player = self.enemy ?? self.favoriteenemy;

  if(!isPlayer(player)) {
    return;
  }

  if(isDefined(player.sessionuimemberindex) && self isscriptable()) {
    index = player.sessionuimemberindex;

    if(getdvarint(@ "hash_6840db0c9cf52e10", -1) >= 0) {
      index = getdvarint(@ "hash_6840db0c9cf52e10");
    }

    if(self.subclass && issubstr(self.subclass, "zombie_mimic")) {
      part = #"mouth";
      var_8b6c69688972275 = "mouth";
    } else {
      part = #"base";
      var_8b6c69688972275 = "eyes";
    }

    switch (index) {
      default:
        vfx = "rb_battle_green_" + var_8b6c69688972275;
        self.var_ed39bb77e3525b11 = "_green";
        player.var_ed39bb77e3525b11 = "_green";
        break;
      case 1:
        vfx = "rb_battle_orange_" + var_8b6c69688972275;
        self.var_ed39bb77e3525b11 = "_orange";
        player.var_ed39bb77e3525b11 = "_orange";
        break;
      case 2:
        vfx = "rb_battle_blue_" + var_8b6c69688972275;
        self.var_ed39bb77e3525b11 = "_blue";
        player.var_ed39bb77e3525b11 = "_blue";
        break;
      case 3:
        vfx = "rb_battle_pink_" + var_8b6c69688972275;
        self.var_ed39bb77e3525b11 = "_pink";
        player.var_ed39bb77e3525b11 = "_pink";
        break;
    }

    utility::function_32b24db3127bff40(part, vfx);
    player utility::ent_flag_set("zmbattle_color_init");
    println("<dev string:x106>" + self getentitynumber() + "<dev string:x163>" + self.var_ed39bb77e3525b11 + "<dev string:x176>" + player getentitynumber());
  }

  if(isDefined(player.var_4e51acfa5ac7d486)) {
    function_9e675e863e6e3d62("zombies" + player.var_4e51acfa5ac7d486);
  }
}

function function_a6997b7f59c5d720(var_f58efe54298922f3) {
  if(!isPlayer(var_f58efe54298922f3.owner)) {
    return;
  }

  foreach(player in level.players) {
    if(function_27d0e721b387e31b(player, var_f58efe54298922f3.owner) && player != var_f58efe54298922f3.owner) {
      laststand::function_868823d2f6a204d2(var_f58efe54298922f3, player);
      continue;
    }

    laststand::function_9199954e53abe5f(var_f58efe54298922f3, player);
  }
}

function function_15d5b1b6ff9f4d32(player, agent) {
  assert(isPlayer(player));
  assert(isai(agent));

  if(player utility::ent_flag("aether_shroud_in_use")) {
    return false;
  }

  if(!isDefined(agent.favoriteenemy.var_4e51acfa5ac7d486)) {
    return true;
  }

  if(player.var_4e51acfa5ac7d486 == agent.favoriteenemy.var_4e51acfa5ac7d486) {
    return true;
  }

  var_ccd970a7220fb0f3 = agent.favoriteenemy && namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(agent.favoriteenemy, 1, 0);

  if(var_ccd970a7220fb0f3) {
    return false;
  }

  if(player.var_4e51acfa5ac7d486 == agent.enemy.var_4e51acfa5ac7d486) {
    return true;
  }

  return false;
}

function function_27d0e721b387e31b(player, other_player) {
  assert(isPlayer(player));
  assert(isPlayer(other_player));

  return player.var_4e51acfa5ac7d486 == other_player.var_4e51acfa5ac7d486;
}

function private function_c49f4d44b2d78cdc() {
  level endon(#"game_ended");
  self endon(#"death");
  waitframe();

  if(isDefined(self.owner.var_4e51acfa5ac7d486)) {
    function_9e675e863e6e3d62("friendly_agents" + self.owner.var_4e51acfa5ac7d486);
  }
}

function function_e47a14a8bc1980d(agentarray, target_player) {
  if(!isDefined(agentarray) || !target_player) {
    return [];
  }

  var_11699547211f9f4f = [];

  foreach(agent in agentarray) {
    if(!isalive(agent) || !isai(agent)) {
      continue;
    }

    if(level function_15d5b1b6ff9f4d32(target_player, agent)) {
      var_11699547211f9f4f[var_11699547211f9f4f.size] = agent;
    }
  }

  return var_11699547211f9f4f;
}

function function_303b32452b560183(attractor, target) {
  if(!attractor || !isai(target)) {
    return false;
  }

  var_131aa53b01bdfa4e = isPlayer(attractor.source) ? attractor.source : attractor.source.owner;

  if(!isPlayer(var_131aa53b01bdfa4e)) {
    return true;
  }

  return level function_15d5b1b6ff9f4d32(var_131aa53b01bdfa4e, target);
}

function function_2155df2d270bd080(params) {
  if(function_cff0e6df5a208825("friendly_agents")) {
    self.var_d62a0925419196ad = self.favoriteenemy;
    self.favoriteenemy = undefined;
  }
}

function function_d621f384d1ce9621(params) {
  if(function_cff0e6df5a208825("zombies") && self.var_d62a0925419196ad) {
    self.favoriteenemy = self.var_d62a0925419196ad;
    self.var_d62a0925419196ad = undefined;
  }
}

function function_cff0e6df5a208825(var_914e56e3672a1f18) {
  function_9e675e863e6e3d62();
  var_4f4c5c45724f5fc5 = self.var_bd22ba6c600a23a3 ?? self.var_fb2e0070ae6f04e4;

  if(isPlayer(var_4f4c5c45724f5fc5) && isalive(var_4f4c5c45724f5fc5)) {
    if(isDefined(var_4f4c5c45724f5fc5.var_4e51acfa5ac7d486)) {
      function_9e675e863e6e3d62(var_914e56e3672a1f18 + var_4f4c5c45724f5fc5.var_4e51acfa5ac7d486);
      return true;
    }
  }

  return false;
}

function private function_b7e19ab19a8f879c() {
  allow = !level.nojip ?? 1;
  setpresencejoin(allow);

  if(!allow) {
    level thread function_5e44c2be9935ea2b();
  }
}

function private function_28d5778f1a74e5e0(var_f8b3e4f092263429) {
  if(var_f8b3e4f092263429 == #"quick_revive_last_chance") {
    return true;
  }

  return false;
}

function private function_3e0e95f6310901be() {
  self notify(#"hash_6ccda143fb975187");
  self endon(#"hash_6ccda143fb975187");
  self endon(#"death");

  while(true) {
    var_83e3debba79e4480 = -1;

    if(isDefined(self.enemy)) {
      var_83e3debba79e4480 = self.enemy getentitynumber();
    }

    print3d(self.origin + (0, 0, 64), "<dev string:x18e>" + var_83e3debba79e4480, var_83e3debba79e4480 >= 0 ? (0, 1, 0) : (1, 0, 0), 1, 1, 1);
    waitframe();
  }
}

# /