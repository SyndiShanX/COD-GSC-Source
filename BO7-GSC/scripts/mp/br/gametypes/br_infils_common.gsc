/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_infils_common.gsc
********************************************************/

#using scripts\mp\br\gametypes\br_gulag.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\mp\common\equipment\combataxe.gsc;
#using script_213aa5354290e47d;
#using script_23eca243497ca70a;
#using script_26ccbfe3954cacf4;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_vehicles.gsc;
#using script_409e4f9a95c285eb;
#using scripts\mp\music_br.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_infils_ac130_short.gsc;
#using scripts\mp\br\gametypes\br_utility.gsc;
#using scripts\mp\br\gametypes\br_c130.gsc;
#using scripts\mp\br\gametypes\br_infils_ac130.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\common\equipment\throwing_knife.gsc;
#using scripts\mp\common\equipment\molotov.gsc;
#using script_53b7545c53ce9f5a;
#using scripts\mp\br\gametypes\br_infils_ac130_v0.gsc;
#using scripts\mp\br\gametypes\br_infils_util.gsc;
#using scripts\mp\common\equipment\thermite.gsc;
#using scripts\mp\br\gametypes\br_infils_legacy.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\notetrack;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\armor;
#using scripts\mp\class;
#using scripts\mp\deathicons;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\meatshield;
#using scripts\mp\operator;
#using scripts\mp\outofbounds;
#using scripts\mp\playerlogic;
#using scripts\mp\weapons;

#namespace br_infils_common;

function private autoexec __init__system__() {
  system::register(#"br_infils_common", undefined, &pre_main, &post_main);
}

function pre_main() {
  if(!isbrgamemode()) {
    return;
  }

  level.br_infil_funcs = [];
}

function register_infil(name, init_func) {
  if(!isbrgamemode()) {
    return;
  }

  assert(isDefined(level.br_infil_funcs));
  assert(!isDefined(level.br_infil_funcs[name]));
  level.br_infil_funcs[name] = init_func;
}

function post_main() {
  if(getdvarint(@ "hash_e6afce2cf5cf7515") != 0) {
    return;
  }

  if(!isbrgamemode() || level.istrainingcourse) {
    return;
  }

  br_infils_legacy::init();

  if(br_infils_legacy::function_bb14cfd60cc8058()) {
    return;
  }

  assert(!isDefined(level.infilstruct));
  level.infilstruct = {
    #players: []
  };
  register_state(0, "prematch", &state_prematch, "infil_prematch");
  register_state(1, "fadedown", &state_fadedown, "infil_fadedown");
  register_state(2, "streaming", &state_streaming, "infil_streaming");
  register_state(3, "cinematic", &state_cinematic, "infil_cinematic");
  register_state(4, "animatic", &state_animatic, "infil_animatic");
  register_state(5, "flyover", &state_flyover, "infil_flyover");
  register_state(6, "done", &state_done, "infil_done");
  function_daaef2ba44d450df();
  function_ced01d2fc0a3dec2();
  level thread function_4fa5da73ea318ae3();

  thread testdvarloop();
}

function function_4fa5da73ea318ae3() {
  level endon(#"game_ended");
  level endon(#"hash_c2dd99cfd8593a6d");
  level.infilcurrentstate = undefined;
  waitframe();
  startstate = 0;

  while(true) {
    if(!isDefined(level.infilcurrentstate)) {
      set_state(startstate);
    } else {
      set_state(level.infilcurrentstate + 1);
    }

    if(level.infilcurrentstate == 6) {
      break;
    }
  }
}

function private kill_state_machine() {
  level notify(#"hash_c2dd99cfd8593a6d");
}

function register_state(statenum, statename, statefunc, var_ce7ee8a4feaa7d8e) {
  if(!isDefined(level.infilstates)) {
    level.infilstates = [];
  }

  assert(!isDefined(level.infilstates[statenum]));
  newstate = {
    #var_ce7ee8a4feaa7d8e: var_ce7ee8a4feaa7d8e, #statefunc: statefunc, #name: statename
  };
  level.infilstates[statenum] = newstate;
}

function set_state(statenum) {
  level.infilcurrentstate = statenum;
  newstatedata = level.infilstates[level.infilcurrentstate];
  level notify(newstatedata.var_ce7ee8a4feaa7d8e);

  if(isDefined(level.infilstruct.statecallbacks[newstatedata.name])) {
    [[level.infilstruct.statecallbacks[newstatedata.name]]]();
  }

  if(isDefined(newstatedata.statefunc)) {
    [[newstatedata.statefunc]]();
  }
}

function state_prematch() {
  c130pathstruct = undefined;

  if(!level.br_infils_disabled && !level.var_32cd3f9427fdc5d9) {
    if(utility::issharedfuncdefined(#"gametype", #"createc130pathstruct")) {
      c130pathstruct = utility::callsharedfunc(#"gametype", #"createc130pathstruct");
    } else {
      c130pathstruct = br_c130::createtestc130path(level.var_fbd5de3a03b0c767, undefined);
    }
  }

  level.infilstruct.c130pathstruct = c130pathstruct;

  if(getdvarint(@ "hash_602981760e1c923d", 1)) {
    if(!level.skipprematch && !level.prematchstarted) {
      level waittill(#"start_prematch");
    }

    if(isDefined(level.infilstruct.var_e3fb172254c8751)) {
      [[level.infilstruct.var_e3fb172254c8751]]();
      br_infils_util::function_fffda20dc2c2df07(&function_10ba4f99309da0d0);
      thread function_7fd63b8aa5976005();
    }
  }

  if(!level.prematchstarted) {
    level waittill(#"prematch_started");
  }

  if(level.br_infils_disabled) {
    level.infilstruct.players = br_utility::function_1304786bb742a29c();
    flags::gameflagset("prematch_fade_done");
    waitframe();
    level.allowprematchdamage = 0;

    if(!level.skipprematch) {
      forcespawnplayers(level.infilstruct.players);
    }

    function_fef7342ce0e19a47();

    if(!br_gametypes::isfeaturedisabled(#"onelife")) {
      level.disablespawning = 1;
      level.numlives = 1;
    }

    foreach(player in level.infilstruct.players) {
      if(!isDefined(player)) {
        continue;
      }

      player.plotarmor = undefined;

      if(level.var_29dfd9d7916ace30) {
        player thread br::givestandardtableloadout(0, 1);
      }
    }

    flags::gameflagset("br_ready_to_jump");
    kill_state_machine();
    return;
  }

  if(utility::issharedfuncdefined(#"gametype", #"infilsequence")) {
    utility::callsharedfunc(#"gametype", #"infilsequence");
    flags::gameflagset("br_ready_to_jump");
    kill_state_machine();
  }
}

function function_10ba4f99309da0d0() {
  if(isDefined(level.infilstruct.var_12c03eae53e9bb4c)) {
    self[[level.infilstruct.var_12c03eae53e9bb4c]]();
  } else {
    self setallstreamloaddist(0);
  }

  self predictstreamposuntilcleared(level.infilstruct.var_691e7e9e310bf4c9);
}

function function_7fd63b8aa5976005() {
  while(true) {
    if(level.infilcurrentstate > 3) {
      break;
    }

    foreach(player in level.players) {
      if(isDefined(level.infilstruct.var_12c03eae53e9bb4c)) {
        player[[level.infilstruct.var_12c03eae53e9bb4c]]();
      } else {
        player setallstreamloaddist(0);
      }

      player predictstreamposuntilcleared(level.infilstruct.var_691e7e9e310bf4c9);
    }

    wait 10;
  }
}

function state_fadedown() {
  if(isDefined(level.var_227e8e9e1fb940d1)) {
    foreach(codcaster in level.var_227e8e9e1fb940d1) {
      codcaster setclientomnvar("ui_br_infil_started", 1);
      codcaster setclientomnvar("ui_br_infiled", 0);
    }
  }

  if(isDefined(level.skip_death_vo)) {
    level.skip_death_vo = undefined;
  }

  assert(isDefined(level.infilstruct.c130pathstruct));
  br_c130::spawnc130(level.infilstruct.c130model, level.infilstruct.var_f265685cdcfee833, level.infilstruct.var_9d24745d02be135e, level.infilstruct.var_67c8deee3845395d, level.infilstruct.c130pathstruct, level.infilstruct.var_3ebd56e1708e1387, level.infilstruct.c130soundalias);
  assert(isDefined(level.br_ac130));
  level.infilstruct.c130 = level.br_ac130;
  level.infilstruct.players = br_utility::function_1304786bb742a29c();

  if(manager::function_a0e7b7d42c9dbf4b()) {
    manager::function_89073acfbf418766(level.infilstruct.players);
  }

  if(function_35c1b8c3a14fd328()) {
    level.infilstruct.players = arrayremove(level.infilstruct.players, level.player);
  }

  function_ee08fadf2a691598();

  if(level.var_8f64d94451f73542 && isDefined(level.infilstruct.var_5d4279bd2555561)) {
    [[level.infilstruct.var_5d4279bd2555561]](level.infilstruct.c130.animstruct);
  }

  deathicons::removealldeathicons();
  setomnvar("ui_hide_player_icons", 1);
  setomnvar("ui_infil_hide_ui", 1);
  level.br_c130spawndone = 0;
  level.infiltransistioning = 1;
  level.infilcinematicactive = 1;
  level.allowprematchdamage = 0;
  level.freefallstartcb = &br::freefallstartfunc;

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player function_57a2d0c37e17457e();
  }

  br_infils_util::function_fffda20dc2c2df07(&function_df49a2ed87f3c40e);
  level.infilstruct.c130 thread gunship_updateplayercount();
  br_infils_util::waitandpause(1);

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player function_72ef25f9bcb7da6c();
  }

  br_infils_util::function_fffda20dc2c2df07(&function_27498f675f37f2b0);
  waitframe();
}

function private function_57a2d0c37e17457e() {
  if(level.var_8f64d94451f73542) {
    self predictstreamposuntilcleared(level.infilstruct.var_eebe498248baa141);
  } else if(isDefined(level.infilstruct.c130.animstruct.var_b6e5f06b0c65a1d7)) {
    self predictstreamposuntilcleared(level.infilstruct.c130.animstruct.var_b6e5f06b0c65a1d7.origin);
  } else if(function_817017b08b045a91() == "hq_ac130_v2") {
    self predictstreamposuntilcleared(level.infilstruct.c130.animstruct.origin);
  } else {
    self predictstreamposuntilcleared(level.infilstruct.c130.origin);
  }

  function_7e0010cfd9c634c6(level.infilstruct.c130);
  function_396db998e7e074b0();
  br_infils_util::function_d36ff11e6bc121f6(1, "stateMachine");
  self setclientdvar(@ "voice_proximity_enemy_client", 0);
}

function function_df49a2ed87f3c40e() {
  self endon(#"disconnect");
  function_57a2d0c37e17457e();
  br_infils_util::waitandpause(1);
  waitframe();
}

function private function_72ef25f9bcb7da6c() {
  if(isDefined(level.infilstruct.var_12c03eae53e9bb4c)) {
    self[[level.infilstruct.var_12c03eae53e9bb4c]]();
    return;
  }

  self setallstreamloaddist(-1);
}

function private function_27498f675f37f2b0() {
  self endon(#"disconnect");
  function_72ef25f9bcb7da6c();
}

function private function_7e0010cfd9c634c6(c130) {
  self.c130 = c130;
  utility::hidehudenable();
  class::blockclasschange();
  br::setplayerprematchallows();

  if(self isnoclip()) {
    self noclip();
  }

  if(self isufo()) {
    self ufo();
  }
}

function private gunship_updateplayercount() {
  level endon(#"game_ended");
  self notify(#"hash_dfb177465a3238bd");
  self endon(#"hash_dfb177465a3238bd");
  level.infilstruct.playersinc130 = 0;

  while(true) {
    setomnvar("ui_br_players_left_in_plane", level.infilstruct.playersinc130);

    if(!isDefined(self)) {
      break;
    }

    wait 0.5;
  }
}

function state_streaming() {
  br_vehicles::emptyallvehicles();
  flags::gameflagset("prematch_fade_done");

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player setclientomnvar("ui_open_menu_from_script", -1);
  }

  var_3dbb16f97a7a5003 = level.infilstruct.c130.origin;
  var_33becf5e32e7b2ba = level.infilstruct.c130;

  if(isDefined(level.infilstruct.c130.animstruct.var_b6e5f06b0c65a1d7)) {
    var_3dbb16f97a7a5003 = level.infilstruct.c130.animstruct.var_b6e5f06b0c65a1d7.origin;
    var_33becf5e32e7b2ba = level.infilstruct.c130.animstruct.var_b6e5f06b0c65a1d7;
  }

  forcespawnplayers(level.infilstruct.players, var_3dbb16f97a7a5003, var_33becf5e32e7b2ba);
  br_infils_util::function_fffda20dc2c2df07(&function_8ca85693ea2d4a98);
  level.snatchspawnalltoc130done = 1;
  function_fef7342ce0e19a47();

  if(!br_gametypes::isfeaturedisabled(#"onelife")) {
    level.disablespawning = 1;
    level.numlives = 1;
  }

  br_infils_util::waitandpause(getdvarfloat(@ "hash_669c21dc4d23066d", 3));

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(!level.infilstruct.var_cfd89587fdc657ad) {
      player clearpredictedstreampos();
    }

    player br_infils_util::endprematchskydiving();
    player.br_isininfil = 1;
  }

  setomnvar("ui_infil_hide_ui", 0);
  br_infils_util::refreshteamvisibility(level.infilstruct.players);
  br_infils_util::function_fffda20dc2c2df07(&function_f14f7f4bdcdee51e);
}

function function_8ca85693ea2d4a98() {
  self endon(#"disconnect");
  var_3dbb16f97a7a5003 = level.infilstruct.c130.origin;
  var_33becf5e32e7b2ba = level.infilstruct.c130;

  if(isDefined(level.infilstruct.c130.animstruct.var_b6e5f06b0c65a1d7)) {
    var_3dbb16f97a7a5003 = level.infilstruct.c130.animstruct.var_b6e5f06b0c65a1d7.origin;
    var_33becf5e32e7b2ba = level.infilstruct.c130.animstruct.var_b6e5f06b0c65a1d7;
  }

  forcespawnplayers([self], var_3dbb16f97a7a5003, var_33becf5e32e7b2ba);
  function_f43a943cad07968b();
}

function function_f14f7f4bdcdee51e() {
  self endon(#"disconnect");
  self clearpredictedstreampos();
  br_infils_util::endprematchskydiving();
  self.br_isininfil = 1;
  br_infils_util::refreshteamvisibilityforteam(self.team);
}

function private forcespawnplayer() {
  self endon(#"disconnect");

  if(self.class == "") {
    self.class = "custom1";
    self.pers["class"] = "custom1";
  }

  playerlogic::spawnplayer(0);
  self.br_infilstarted = 1;
  self notify(#"brwaitandspawnclientcomplete");
  self setclientomnvar("ui_br_transition_type", 0);
  self setclientomnvar("ui_br_extended_load_screen", 0);
}

function private forcespawnplayers(players, spawnorigin, var_8f2f34e7cc124606) {
  for(i = 0; i < players.size; i++) {
    player = players[i];

    if(!isDefined(player)) {
      continue;
    }

    if(!isDefined(player.team) || player.team == "spectator" || player.team == "codcaster") {
      assertmsg("<dev string:x24>");
      continue;
    }

    player setclientomnvar("ui_br_transition_type", 0);
    player setclientomnvar("ui_br_extended_load_screen", 0);
    prevpos = player.origin;

    if(!level.br_infils_disabled) {
      player br_infils_util::endprematchskydiving();
    }

    player clearladderstate();

    if(isalive(player)) {
      player stopliveragdoll();
    }

    player meatshield::function_db06fbfec0ffa2eb();

    if(!level.br_infils_disabled) {
      player br::playerexecutionsdisable();
      player val::set("br_infil", "offhand_throwback", 0);
      player val::set("br_infil", "melee", 0);
    }

    player.var_ee4e521e94b41b6a = undefined;

    if(!isalive(player)) {
      if(player.waitingtospawnamortize) {
        player utility::waittill_any("spawned_player", "disconnect");

        if(isDefined(player) && isDefined(spawnorigin)) {
          player setOrigin(spawnorigin);
        }
      } else {
        if(isDefined(spawnorigin)) {
          player.forcespawnorigin = spawnorigin;
        }

        player forcespawnplayer();
      }
    } else if(isDefined(spawnorigin)) {
      player setOrigin(spawnorigin);
    }

    if(!isDefined(player)) {
      continue;
    }

    player thread function_3c70719d2317d79d();
    player.br_infilstarted = 1;
    player thread[[level.parachutetakeweaponscb]]();
    player.plotarmor = 1;

    if(isDefined(var_8f2f34e7cc124606)) {
      player playerlinkTo(var_8f2f34e7cc124606);
      player.c130 = var_8f2f34e7cc124606;

      if(function_bcca26e6456e3959(player)) {
        player player_utility::function_dbe5a52a6654a982();
        player player_utility::function_9d378d725bb4831e("br_infils_common::forceSpawnPlayers()");
      }
    }

    if(player.br_iseliminated) {
      br_utility::unmarkplayeraseliminated(player, "forceSpawnPlayers");
    }

    if(isDefined(spawnorigin)) {
      utility::callsharedfunc(#"gametype", #"onplayerteleport", player, prevpos, spawnorigin, "c130");
    }

    player notify(#"beginC130");
  }
}

function private function_3c70719d2317d79d() {
  self endon(#"disconnect");
  player = self;
  waittillframeend();
  var_c21d9d544e0d1923 = getmatchrulesdata("commonOption", "infilArmor");
  infilreserveplates = getmatchrulesdata("commonOption", "infilReservePlates");
  player.spawnarmor = var_c21d9d544e0d1923;
  player armor::givestartingarmor(var_c21d9d544e0d1923, infilreserveplates);
}

function private function_fef7342ce0e19a47() {
  if(br_gametypes::isfeaturedisabled(#"squadleader")) {
    return;
  }

  if(level.teambased) {
    foreach(team in level.teamnamelist) {
      teamplayers = teams::getteamdata(team, "players");
      brsquadleader = br_infils_util::setupbrsquadleader(teamplayers);

      if(isDefined(brsquadleader)) {
        br_infils_util::registerbrsquadleaderjumpcommands(brsquadleader);
        brsquadleader thread br_infils_util::watchbrsquadleaderdisconnect(team);
      }

      br::updatesquadleaderpassstateforteam(team);
    }

    return;
  }

  foreach(player in level.infilstruct.players) {
    if(isDefined(player)) {
      br_infils_util::registerbrsquadleaderjumpcommands(player);
    }
  }
}

function private function_f43a943cad07968b() {
  if(br_gametypes::isfeaturedisabled(#"squadleader")) {
    return;
  }

  if(level.teambased) {
    teamplayers = teams::getteamdata(self.team, "players");
    brsquadleader = br_infils_util::setupbrsquadleader(teamplayers);

    if(isDefined(brsquadleader)) {
      br_infils_util::registerbrsquadleaderjumpcommands(brsquadleader);
      brsquadleader thread br_infils_util::watchbrsquadleaderdisconnect(self.team);
    }

    br::updatesquadleaderpassstateforteam(self.team);
    return;
  }

  br_infils_util::registerbrsquadleaderjumpcommands(self);
}

function state_cinematic() {
  setomnvar("ui_in_infil", 1);
  function_a370399950b463ad();
  thread function_9ca9aec3113074f2();
  level thread function_92b22618a3be5a58();
  function_2aa7e129d78f5583();
}

function function_92b22618a3be5a58() {
  if(isDefined(level.infilstruct.var_3a2e6ef0dea2917f)) {
    var_5081bf0daf7ab833 = level.infilstruct.var_5081bf0daf7ab833 ?? level.infilstruct.binktime;
    wait var_5081bf0daf7ab833;
    br_infils_util::function_573cdd2bc439ec67(0.3, level.infilstruct.players, "stateMachine");
  }
}

function function_3bea9e5514adaf9f() {
  self endon(#"disconnect");
  function_e980b6eed552f03d();
}

function state_animatic() {
  function_53da71f75821f219();

  if(!isDefined(level.infilstruct.var_3a2e6ef0dea2917f)) {
    br_infils_util::function_573cdd2bc439ec67(1, level.infilstruct.players, "stateMachine");
  }

  if(level.var_8f64d94451f73542) {
    br_infils_util::function_fffda20dc2c2df07(&function_c7517a99cc704f12);
  } else {
    br_infils_util::function_fffda20dc2c2df07(&state_animatic_playerlatejoin);
  }

  function_35b04ee9c2c41cc5();
}

function function_c7517a99cc704f12() {
  self endon(#"disconnect");
  self notify(#"beginC130");

  if(level.infilcurrentstate == 4 && !level.infilstruct.c130.var_2c86924721507731) {
    level.infilstruct.c130 waittill(#"start_moving");
  }

  br_infils_util::function_333c77fc70a9408e(1, "stateMachine");
  player::_freezelookcontrols(0);
  br_infils_util::refreshteamvisibilityforteam(self.team);
}

function state_animatic_playerlatejoin() {
  self endon(#"disconnect");
  self notify(#"beginC130");
  br_infils_util::function_333c77fc70a9408e(1, "stateMachine");
  br_infils_util::function_8fa0e0e9181d322(self);
  player::_freezelookcontrols(1);
  activepack = undefined;

  if(isDefined(level.infilstruct) && isDefined(level.infilstruct.animstruct)) {
    activepack = level.infilstruct.animstruct.activepack;
  }

  if(isDefined(activepack.playerfunc)) {
    level.infilstruct.animstruct[[activepack.playerfunc]](self, activepack.var_6d8067a88da0e813);
  }

  if(activepack.islooping) {
    player::_freezelookcontrols(0);
    activepack function_6867b677431c1e48(self);
    wait 1;
    self cameraunlink();
    self stopxcam();
    thread br_c130::orbitcam(level.infilstruct.c130);
    br_infils_util::refreshteamvisibilityforteam(self.team);
    return;
  }

  self cameraunlink();
  self stopxcam();
  activepack function_46fc105ef7e82157(self);
  activepack function_6867b677431c1e48(self);

  if(function_bcca26e6456e3959(self)) {
    player_utility::function_dbe5a52a6654a982();
    player_utility::function_9d378d725bb4831e("br_infils_common::state_animatic_playerLateJoin()");
  }
}

function function_939f0d1a2134fe0e() {
  packs = level.infilstruct.c130.animstruct.packs;
  lastindex = packs.size - 2;
  totaltime = 0;

  for(index = lastindex; index >= 0; index--) {
    pack = packs[index];
    anime = level.scr_anim[pack.camerainfo.ent.animname][pack.anime];

    if(animhasnotetrack(anime, "teleport")) {
      teleporttime = utility::get_notetrack_time(anime, "teleport");
      totaltime += teleporttime;
      continue;
    }

    totaltime += pack function_9a1dc7da19b8863();
  }

  return totaltime;
}

function state_flyover() {
  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player state_flyover_player();

    if(player isplayerheadless()) {
      registerheadlessinfil(player);
    }
  }

  if(isDefined(level.var_227e8e9e1fb940d1)) {
    foreach(codcaster in level.var_227e8e9e1fb940d1) {
      codcaster setclientomnvar("ui_br_infiled", 1);
    }
  }

  level.br_ac130 utility::callsharedfunc(#"gametype", #"addtoc130infil");
  br_infils_util::function_fffda20dc2c2df07(&function_c7ba4fa4613cc225);
  setomnvar("ui_in_infil", -1);
  level.infiltransistioning = undefined;
  level.infilcinematicactive = 0;
  flags::gameflagset("infil_animatic_complete");
  level thread state_flyover_vo();

  if(isDefined(level.headlessinfilplayers)) {
    level thread function_924df9daf0c6849b();
  }

  function_7d10e65f893e0751();
  level waittill(#"br_c130_left_bounds");
}

function private state_flyover_player() {
  self setallstreamloaddist(0);
  br_public::playerclearstreamhintorigin();

  if(!level.infilstruct.var_dfeffb86c1dd09b6) {
    self setclientdvar(@ "cg_fov", 65);
    self setclientdvar(@ "cg_fov_viewmodel", 65);

    if(!level.infilstruct.var_ea87d0ead0c54f1c) {
      self setclientdvar(@ "cg_disable_user_fov", 0);
    }

    self disablephysicaldepthoffieldscripting();
    player::setdof_default();
  }

  self.instantclassswapallowed = 1;
  class::unblockclasschange();

  if(utility::get_int_or_0(self.hidehudenabled) > 0) {
    utility::hidehuddisable();
  }

  self visionsetfadetoblackforplayer("", 1);
  self notify(#"joining_infil");
  self.br_infilstarted = 1;

  if(!level.c130inbounds) {
    self setclientomnvar("ui_hide_minimap", 1);
  }

  self.health = self.maxhealth;
  self cameraunlink();
  self stopxcam();
  br_c130::spawnplayertoc130();
  playersetupcontrolsforinfil();
  br_public::updatebrscoreboardstat("isInInfilPlane", 1);
  level.infilstruct.playersinc130++;
  br_public::function_c61dc6b780cede50();
  thread playercleanupinfilondisconnect();
}

function private state_flyover_vo() {
  br_public::brleaderdialog("match_start", 0, level.infilstruct.players, undefined, undefined, undefined, level.brgametype.dialogprefix);
  level thread br_c130::waittoplayinfildialog();

  if(level.brgametype.var_4eb9a38adad726dd && isDefined(game["dialog"]["offense_obj"])) {
    soundname = br_public::function_98922162e13bc0aa("match_start", level.brgametype.dialogprefix);

    if(isDefined(soundname)) {
      soundlength = lookupsoundlength(soundname, 1) / 1000;
      wait soundlength + 1;
    }

    br_public::brleaderdialog("offense_obj", 0, level.infilstruct.players, undefined, undefined, undefined, level.brgametype.dialogprefix);
  }
}

function function_c7ba4fa4613cc225() {
  self endon(#"disconnect");
  state_flyover_player();
  thread watchinfiljumpanim();
  br_public::brleaderdialog("match_start", 0, [self], undefined, undefined, undefined, level.brgametype.dialogprefix);
  player::_freezelookcontrols(0);
  self cameraunlink();
  self stopxcam();
  thread br_c130::orbitcam(level.infilstruct.c130);
  br_infils_util::refreshteamvisibilityforteam(self.team);
}

function state_done() {
  function_e893e47e20b784d7();
}

function private registerheadlessinfil(player) {
  if(!isDefined(level.headlessinfilplayers)) {
    level.headlessinfilplayers = [];
  }

  level.headlessinfilplayers[level.headlessinfilplayers.size] = player;
}

function private function_924df9daf0c6849b() {
  level endon(#"game_ended");
  dist = distance(level.br_ac130.pathstruct.startpt, level.br_ac130.pathstruct.endpt);
  time = dist / br_c130::getc130speed() / level.headlessinfilplayers.size;

  for(i = 0; i < level.headlessinfilplayers.size; i++) {
    wait time;
    level.headlessinfilplayers[i] notify(#"halo_jump_c130");
  }

  level.headlessinfilplayers = undefined;
}

function private playersetupcontrolsforinfil(soloonly = 0) {
  self setclientomnvar("ui_br_infil_started", 1);
  self setclientomnvar("ui_br_infiled", 0);

  if(!soloonly) {
    self notifyonplayercommand("halo_jump_c130", "+gostand");

    if(!isbot(self)) {
      self notifyonplayercommand("halo_jump_parachute_c130", "+open_parachute");
    }
  } else {
    self notifyonplayercommand("halo_jump_solo_c130", "+gostand");

    if(!isbot(self)) {
      self notifyonplayercommand("halo_jump_parachute_solo_c130", "+open_parachute");
    }
  }

  self notifyonplayercommand("br_pass_squad_leader", "+usereload");
  self notifyonplayercommand("br_pass_squad_leader", "+activate");
}

function private playercleanupinfilondisconnect() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"cancel_c130");
  self endon(#"br_jump");
  self waittill(#"disconnect");

  if(isDefined(level.infilstruct) && level.infilstruct.playersinc130 > 0) {
    level.infilstruct.playersinc130--;
  }
}

function private function_7d10e65f893e0751() {
  level.infiljumpentsspawned = 0;

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player thread watchinfiljumpanim();
  }
}

function playjumpsoundtosquad() {
  aliasname = "evt_br_infil_squadmate_jump";

  if(br_public::isplayerbrsquadleader()) {
    aliasname = "evt_br_infil_squad_leader_jump";
  }

  self playsoundtoteam(aliasname, self.team, self);
}

function private function_3d81eb0c4e37aed2() {
  self endon(#"disconnect");
  wait 5;
  self setclientdvar(@ "voice_proximity_enemy_client", 1);
  br::playerexecutionsenable();
  val::reset_all("br_infil");
}

function private watchinfiljumpanim() {
  self endon(#"death_or_disconnect");
  self.hasspawnweapons = 0;
  self waittill(#"br_jump");

  if(isDefined(level.infilstruct.jumpfunc)) {
    self thread[[level.infilstruct.jumpfunc]]();
  }

  var_d1f48918cfe61df0 = getdvarint(@ "hash_8be4acc5eebb19ca", 1) != 0;

  if(level.infiljumpentsspawned >= 100) {
    var_d1f48918cfe61df0 = 0;
  }

  shouldteleport = undefined;

  if(var_d1f48918cfe61df0) {
    shouldteleport = 0;
    assert(isDefined(level.infilstruct.var_3bead1a95b75d55d));
    [propanimname, var_1a748d2d620d47, playeranimname, playerlinktag] = [[level.infilstruct.var_3bead1a95b75d55d]]();
    parentent = level.infilstruct.c130;

    if(isDefined(level.infilstruct.animstruct) && level.infilstruct.animstruct.var_da512ea4d07dcaff) {
      parentent = level.infilstruct.animstruct.c130;
    }

    var_ff1429cfdb4e629a["parent"] = spawn("script_model", parentent.origin);
    level.infiljumpentsspawned++;
    var_ff1429cfdb4e629a["parent"] setModel("generic_prop_x10");
    var_ff1429cfdb4e629a["parent"] forcenetfieldhighlod(1);
    var_ff1429cfdb4e629a["parent"] linkTo(parentent, "tag_body", (0, 0, 0), (0, 0, 0));
    var_ff1429cfdb4e629a[playerlinktag] = spawn("script_model", var_ff1429cfdb4e629a["parent"] gettagorigin(playerlinktag));
    level.infiljumpentsspawned++;
    var_ff1429cfdb4e629a[playerlinktag] setModel("tag_player");
    var_ff1429cfdb4e629a[playerlinktag] forcenetfieldhighlod(1);
    var_ff1429cfdb4e629a[playerlinktag] linkTo(var_ff1429cfdb4e629a["parent"], playerlinktag, (0, 0, 0), (0, 0, 0));
    self playerlinkTo(var_ff1429cfdb4e629a[playerlinktag], "tag_player");
    player_utility::function_b54a1e23734ef07(1);
    self playanimscriptsceneevent("scripted_scene", playeranimname);
    self.infilanimindex = undefined;
    self.var_edbda953d7469bd7 = undefined;
    self playlocalsound("evt_br_infil_jump_stinger");
    music_br::function_68293509b7c0bc7(self);
    playjumpsoundtosquad();
    var_ff1429cfdb4e629a["parent"] scriptmodelplayanim(propanimname, "prop");
    jumpanimlength = getanimlength(var_1a748d2d620d47);
    var_7c1475d50024c7ab = 1;
    jumpanimlength = max(jumpanimlength, var_7c1475d50024c7ab + 0.1);
    wait jumpanimlength - var_7c1475d50024c7ab;
    self cameradefault();

    if(isDefined(level.infilstruct.var_9a4f6a9353c9055c)) {
      self thread[[level.infilstruct.var_9a4f6a9353c9055c]]();
    }

    thread function_3d81eb0c4e37aed2();
    wait var_7c1475d50024c7ab;

    foreach(ent in var_ff1429cfdb4e629a) {
      ent delete();
      level.infiljumpentsspawned--;
    }
  } else {
    shouldteleport = 1;
    waittillframeend();
    thread function_3d81eb0c4e37aed2();
  }

  self.infilanimindex = undefined;
  self.var_edbda953d7469bd7 = undefined;
  self.infilactive = undefined;
  self stopanimscriptsceneevent();
  self notify(#"infil_jump_done");

  if(shouldteleport) {
    waitframe();

    if(isDefined(level.infilstruct.c130)) {
      if(isDefined(level.infilstruct.c130.playeroffsets) && isDefined(level.infilstruct.c130.currentplayeroffset)) {
        offset = level.infilstruct.c130.playeroffsets[level.infilstruct.c130.currentplayeroffset];
        self setOrigin(level.infilstruct.c130.origin + offset, 1, 1);
        level.infilstruct.c130.currentplayeroffset++;

        if(level.infilstruct.c130.currentplayeroffset == level.infilstruct.c130.playeroffsets.size) {
          level.infilstruct.c130.currentplayeroffset = 0;
        }

        player_utility::function_b54a1e23734ef07(1);
        playjumpsoundtosquad();

        if(isDefined(level.infilstruct.var_9a4f6a9353c9055c)) {
          self thread[[level.infilstruct.var_9a4f6a9353c9055c]]();
        }
      }
    }
  }

  if(utility::issharedfuncdefined(#"gametype", #"hash_a8cbefa722d941ce")) {
    thread utility::callsharedfunc(#"gametype", #"hash_a8cbefa722d941ce", self);
  }
}

function private function_f73dbf30d8185cb0(players) {
  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    linkedchildren = player getlinkedchildren();

    if(isDefined(linkedchildren) && linkedchildren.size) {
      numchildren = linkedchildren.size;

      if(numchildren > 0) {
        message = "Infil Player (" + player.name + ") with (" + numchildren + ") linked ents: ";

        foreach(childent in linkedchildren) {
          var_375460e28504266b = childent function_d2f9f0194ffec5fc();

          if(var_375460e28504266b.size > 0) {
            message += "stack:" + var_375460e28504266b + ",";
          }

          if(isDefined(childent.equipmentref)) {
            message += "equip:" + childent.equipmentref + ",";
            continue;
          }

          if(isDefined(childent.weapon_name)) {
            message += "weapon:" + childent.weapon_name + ",";
            continue;
          }

          if(isDefined(childent.model)) {
            message += "model:" + childent.model + ",";
            continue;
          }

          message += "?,";
        }

        script::demoforcesre(message);
      }
    }
  }
}

function private function_53da71f75821f219() {
  if(isDefined(level.skip_death_vo)) {
    level.skip_death_vo = undefined;
  }

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player notify(#"beginC130");
    player br_utility::function_a8021859c16f9008();
    linkedchildren = player getlinkedchildren();

    foreach(childent in linkedchildren) {
      if(childent.equipmentref == "equip_molotov") {
        player molotov::molotov_clear_burning(1);
        childent delete();
        continue;
      }

      if(childent.equipmentref == "equip_thermite") {
        childent thread thermite::thermite_destroy(1);
        continue;
      }

      if(childent.equipmentref == "equip_shockstick") {
        childent thread shock_stick::shockstick_destroy(1);
      }
    }

    player thread weapons::deleteplacedequipment(1);
  }

  if(isDefined(level.throwingknives)) {
    foreach(throwingknife in level.throwingknives) {
      if(isDefined(throwingknife)) {
        throwingknife thread throwing_knife::throwing_knife_deletepickup();
      }
    }
  }

  if(isDefined(level.var_b0a44d3b1eabae93)) {
    foreach(combataxe in level.var_b0a44d3b1eabae93) {
      if(isDefined(combataxe)) {
        combataxe thread combataxe::function_9d8f65a089e1b61();
      }
    }
  }

  br_infils_util::refreshteamvisibility(level.infilstruct.players);
  function_f73dbf30d8185cb0(level.infilstruct.players);
}

function private function_396db998e7e074b0() {
  videoname = level.infilstruct.var_3a2e6ef0dea2917f;

  if(!isDefined(videoname)) {
    return;
  }

  self preloadcinematicforplayer(videoname);
}

function private function_a370399950b463ad() {
  videoname = level.infilstruct.var_3a2e6ef0dea2917f;

  if(!isDefined(videoname)) {
    return;
  }

  level thread music_br::function_af7220102b36ae29(level.infilstruct.players);

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player function_8683380408d3d654(0);
    player setclientomnvar("ui_br_bink_overlay_state", 3);
  }
}

function private function_e980b6eed552f03d() {
  videoname = level.infilstruct.var_3a2e6ef0dea2917f;

  if(!isDefined(videoname)) {
    return;
  }

  self setplayermusicstate("");
  self playcinematicforplayer(videoname);
  self setclientomnvar("ui_br_bink_overlay_state", 3);
}

function infilvideocompletecallback(channel, val) {
  if(self.var_cbb6cf9a94be8458) {
    return;
  }

  if(channel == "bink_complete") {
    level notify(#"hash_534990df78a84347");
    self setclientomnvar("ui_br_bink_overlay_state", 0);
    self stopcinematicforplayer();
    self.var_cbb6cf9a94be8458 = 1;
  }
}

function private function_9ca9aec3113074f2() {
  level endon(#"game_ended");

  if(!isDefined(level.infilstruct.var_3a2e6ef0dea2917f)) {
    return;
  }

  var_5081bf0daf7ab833 = level.infilstruct.var_5081bf0daf7ab833 ?? level.infilstruct.binktime;
  var_e438673271741452 = getdvarfloat(@ "hash_cff458b5fb25561a", var_5081bf0daf7ab833);
  wait var_e438673271741452;

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player setclientomnvar("ui_br_bink_overlay_state", 0);
    player stopcinematicforplayer();
  }
}

function private function_2aa7e129d78f5583() {
  videoname = level.infilstruct.var_3a2e6ef0dea2917f;

  if(!isDefined(videoname)) {
    return;
  }

  assert(isDefined(level.infilstruct.binktime));
  wait level.infilstruct.binktime;
}

function private function_dcac11cdf400ec1b(player) {
  assert(isDefined(self.camerainfo));
  cameraent = self.camerainfo.ent;
  cameratag = undefined;

  if(isfunction(self.camerainfo.var_a87edda589012079)) {
    cameratag = self[[self.camerainfo.var_a87edda589012079]](player);
  } else if(isarray(self.camerainfo.var_a87edda589012079)) {
    assert(player.infilanimindex <= self.camerainfo.var_a87edda589012079.size);
    cameratag = self.camerainfo.var_a87edda589012079[player.infilanimindex - 1];
  } else {
    cameratag = self.camerainfo.var_a87edda589012079;
  }

  return [cameraent, cameratag];
}

function private uses_xcam() {
  assert(isDefined(self.camerainfo));
  return isDefined(self.camerainfo.xcamasset);
}

function private function_46fc105ef7e82157(player, var_f72cc7d49b1f3e1e) {
  [cameraent, cameratag] = function_dcac11cdf400ec1b(player);

  if(uses_xcam()) {
    if(!var_f72cc7d49b1f3e1e) {
      xcamasset = self.camerainfo.xcamasset;

      if(isDefined(self.camerainfo.xcamfunction)) {
        xcamasset = self[[self.camerainfo.xcamfunction]](player);
      }

      player cameraunlink();
      animstarttime = level.var_1876c8b6eb953a37 ? getframeduration() * 0.001 : undefined;

      if(level.infilstruct.var_39f40041d77aaab4) {
        player playxcamontag(xcamasset, 0, cameraent, cameratag, animstarttime, 1, 1, 1);
      } else {
        player playxcamontag(xcamasset, 0, cameraent, cameratag, animstarttime, 1);
      }
    }

    return;
  }

  player stopxcam();
  player cameralinkTo(cameraent, cameratag, 1, 1);
}

function private function_56bb7cdda6ec1858(player) {
  [cameraent, cameratag] = function_dcac11cdf400ec1b(player);
  cameraorigin = cameraent gettagorigin(cameratag);
  cameraangles = cameraent gettagangles(cameratag);
  return [cameraorigin, cameraangles];
}

function private function_9a1dc7da19b8863() {
  assert(isDefined(self.camerainfo));

  if(uses_xcam()) {
    return self.camerainfo.xcamlength;
  }

  return self.camerainfo.animlength;
}

function private function_6867b677431c1e48(player) {
  assert(player.infilanimindex <= self.playerpositions.size);

  if(!player.hasspawned) {
    logstring("attach_player_to_animatic: player" + player getxuid() + "has not spawned yet");
  }

  linkent = self.playerpositions[player.infilanimindex - 1].ent;
  animname = self.playerpositions[player.infilanimindex - 1].animname;

  if(level.var_b248208057eef915) {
    if(isDefined(self.playerpositions[player.infilanimindex - 1].animnamefem)) {
      if(player operator::isfemale()) {
        animname = self.playerpositions[player.infilanimindex - 1].animnamefem;
      }
    }
  }

  var_9eae63379021fe6d = 0;
  var_a74d1430e522ad95 = player.var_9cde8b4b2a697687;

  if(var_a74d1430e522ad95 != linkent) {
    var_9eae63379021fe6d = 1;
  }

  if(var_9eae63379021fe6d) {
    player playerlinkTo(linkent, "tag_player");
    player.var_9cde8b4b2a697687 = linkent;
  }

  player playanimscriptsceneevent("scripted_scene", animname);
}

function private unfreezeplayercontrols(delaytime) {
  wait delaytime;

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player player::_freezelookcontrols(0);
  }
}

function private playinfilsequence(var_df720711dd79fea7) {
  self endon(#"stopScene");
  level.infilstruct.animstruct = self;
  level.infilstruct.var_df720711dd79fea7 = var_df720711dd79fea7;
  self.activepack = undefined;
  level.infilstruct.var_39f40041d77aaab4 = self.var_39f40041d77aaab4 ?? 0;
  var_3a238e44047ac624 = 0;

  var_3a238e44047ac624 = function_5e7c30c827f65843();

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    br_infils_util::function_8fa0e0e9181d322(player);
    player player::_freezelookcontrols(1);
    player.infilactive = 1;
  }

  if(level.infilstruct.var_39f40041d77aaab4 && isDefined(self.camerarunner)) {
    self.camerarunner val::set("br_infil", "cinematics_participant", 1);
  }

  foreach(pack in self.packs) {
    self.activepack = pack;

    if(var_df720711dd79fea7) {
      iprintlnbold("<dev string:x72>" + pack.anime);
    }

    if(pack.islooping) {
      br_infils_util::refreshteamvisibility(level.infilstruct.players);
    }

    if(isDefined(pack.fov)) {
      br_infils_util::allplayers_setfov(pack.fov);
    } else {
      br_infils_util::function_4b282a3b31aae42a();
    }

    if(isDefined(pack.fstop) && isDefined(pack.focusdist)) {
      br_infils_util::allplayers_setphysicaldof(pack.fstop, pack.focusdist, pack.focusspeed, pack.aperturespeed, pack.focalpoint);
    }

    if(isDefined(pack.startfunc)) {
      [[pack.startfunc]](pack.var_d664c1119b3ae972);
    }

    foreach(player in level.infilstruct.players) {
      if(!isDefined(player)) {
        continue;
      }

      if(isDefined(pack.playerfunc)) {
        [[pack.playerfunc]](player, pack.var_6d8067a88da0e813);
      }

      if(!isDefined(pack.var_70b246e04887fc4a)) {
        player cameraunlink();
        player stopxcam();
        pack function_46fc105ef7e82157(player);
      }
    }

    if(isDefined(pack.fx)) {
      playFX(utility::getfx(pack.fx), pack.fxorigin, anglesToForward(pack.fxangles), anglestoup(pack.fxangles));
    }

    pack.ents = function_5713d46873b29625(pack.ents);

    foreach(ent in pack.ents) {
      animstarttime = level.var_1876c8b6eb953a37 ? getframeduration() * 0.001 : undefined;

      if(level.infilstruct.var_39f40041d77aaab4) {
        ent val::set("br_infil", "cinematics_participant", 1);
        ent scriptmodelplayanim(level.scr_anim[ent.animname][pack.anime], ent.animname, animstarttime, 1, "none");
      } else {
        if(!ent.dontteleport) {
          ent dontinterpolate();
        }

        ent scriptmodelplayanim(level.scr_anim[ent.animname][pack.anime], ent.animname, animstarttime);
      }

      ent thread notetrack::start_notetrack_wait(ent, ent.animname, pack.anime, ent.animname, level.scr_anim[ent.animname][pack.anime]);
    }

    foreach(rig in pack.lightingrigs) {
      foreach(probe in rig.probes) {
        origin_offset = probe.origin_offset;
        angles_offset = probe.angles_offset;

        if(!isDefined(angles_offset)) {
          angles_offset = (0, 0, 0);
        }

        probe show();
        probe linkTo(rig.linkent, "tag_origin", origin_offset, angles_offset);
      }

      foreach(light in rig.lights) {
        if(isDefined(light.original_intensity)) {
          light setlightintensity(light.original_intensity);
        }

        origin_offset = light.origin_offset;
        angles_offset = light.angles_offset;

        if(!isDefined(angles_offset)) {
          angles_offset = (0, 0, 0);
        }

        light linkTo(rig.linkent, "tag_origin", origin_offset, angles_offset);
      }
    }

    var_15a6be3ad1787021 = 0;
    var_8f9b0f7dbb016eab = 4;

    var_8f9b0f7dbb016eab = function_486c89102889361c();

    pack.var_ebbf2026208f047d = function_5713d46873b29625(pack.var_ebbf2026208f047d);

    foreach(proxy in pack.var_ebbf2026208f047d) {
      animstarttime = level.var_1876c8b6eb953a37 ? getframeduration() * 0.001 : undefined;

      if(level.infilstruct.var_39f40041d77aaab4) {
        proxy val::set("br_infil", "cinematics_participant", 1);
        proxy scriptmodelplayanim(level.scr_anim[proxy.animname][pack.anime], proxy.animname, animstarttime, 1, "none");
      } else {
        proxy dontinterpolate();
        proxy scriptmodelplayanim(level.scr_anim[proxy.animname][pack.anime], proxy.animname, animstarttime);
      }

      if(var_3a238e44047ac624) {
        if(!isDefined(pack.var_30043414aa6e135f)) {
          if(var_15a6be3ad1787021 < var_8f9b0f7dbb016eab) {
            proxy show();
          } else {
            proxy hide();
          }
        }
      } else {
        proxy hide();
      }

      var_15a6be3ad1787021++;
    }

    foreach(player in level.infilstruct.players) {
      if(!isDefined(player)) {
        continue;
      }

      if(level.infilstruct.var_39f40041d77aaab4) {
        player val::set("br_infil", "cinematics_participant", 1);
      }

      pack function_6867b677431c1e48(player);

      if(var_3a238e44047ac624) {
        if(var_df720711dd79fea7 || function_bcca26e6456e3959(player)) {
          player player_utility::function_dbe5a52a6654a982();
          player player_utility::function_9d378d725bb4831e("br_infils_common::playInfilSequence()");
        }
      }
    }

    if(pack.islooping) {
      break;
    }

    animlength = pack function_9a1dc7da19b8863();
    br_infils_util::waitandpause(animlength);
  }

  function_f623142e1cd1ac0b();
  wait 1;

  if(!level.infilstruct.var_dfeffb86c1dd09b6) {
    br_infils_util::allplayers_clearphysicaldof();
    br_infils_util::function_4b282a3b31aae42a();
  }

  if(level.infilstruct.var_39f40041d77aaab4) {
    foreach(player in level.infilstruct.players) {
      if(!isDefined(player)) {
        continue;
      }

      player val::reset("br_infil", "cinematics_participant");

      if(isDefined(player.var_9cde8b4b2a697687)) {
        player.var_9cde8b4b2a697687 = undefined;
      }
    }
  }

  if(getdvarint(@ "hash_187e8c5233803ac8", 0)) {
    thread function_b1d6c2f045a7a342();
  } else if(var_df720711dd79fea7) {
    foreach(player in level.infilstruct.players) {
      if(!isDefined(player)) {
        continue;
      }

      player cameraunlink();
      player stopxcam();
      player br_c130::orbitcam(level.br_ac130);
    }
  }

  level thread unfreezeplayercontrols(1.2);
}

function private function_f623142e1cd1ac0b() {
  var_6c3a000feb34faeb = 4;
  contents = physics_createcontents(["physicscontents_playerclip"]);
  var_5ea37490d9890e32 = self.playertags && self.playertags.size > 0 ? self.playertags[0] : self.movingc130;
  assert(var_5ea37490d9890e32, "<dev string:x80>");

  while(var_5ea37490d9890e32) {
    var_5cbeb344988b395e = physics_querypoint(var_5ea37490d9890e32.origin, var_6c3a000feb34faeb, contents, undefined, "physicsquery_any");

    if(!var_5cbeb344988b395e) {
      break;
    }

    waitframe();
  }
}

function private function_5065b5c9173828cc(var_df720711dd79fea7) {
  self endon(#"stopScene");
  level.infilstruct.animstruct = self;
  level.infilstruct.var_df720711dd79fea7 = var_df720711dd79fea7;

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    br_infils_util::function_8fa0e0e9181d322(player);
    player player::_freezelookcontrols(1);
  }

  if(isDefined(level.infilstruct.var_d650395a7108a9c2)) {
    [[level.infilstruct.var_d650395a7108a9c2]](self);
  }

  if(!level.infilstruct.var_dfeffb86c1dd09b6) {
    br_infils_util::allplayers_clearphysicaldof();
    br_infils_util::function_4b282a3b31aae42a();
  }

  if(getdvarint(@ "hash_187e8c5233803ac8", 0)) {
    thread function_b1d6c2f045a7a342();
  } else if(var_df720711dd79fea7) {
    foreach(player in level.infilstruct.players) {
      if(!isDefined(player)) {
        continue;
      }

      player cameraunlink();
      player stopxcam();
      player br_c130::orbitcam(level.br_ac130);
    }
  }

  level thread unfreezeplayercontrols(1.2);
}

function function_b1d6c2f045a7a342() {
  if(!level.var_8f64d94451f73542) {
    transitiontime = 1;
    wait transitiontime;
  }

  c130 = self.movingc130;

  if(!isDefined(c130)) {
    c130 = self.c130;
  }

  entaxis = anglestoaxis(c130.angles);
  entright = -1 * entaxis["<dev string:xbc>"];
  entup = entaxis["<dev string:xc2>"];

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    slotnumber = player.infilanimindex - 1;
    cameraorigin = undefined;
    cameraangles = undefined;

    if(level.var_8f64d94451f73542) {
      assert(isDefined(level.infilstruct.var_57d9814dcb2bcbed));
      [cameraorigin, cameraangles] = self[[level.infilstruct.var_57d9814dcb2bcbed]](player);
    } else {
      assert(isDefined(self.activepack));
      [cameraorigin, cameraangles] = self.activepack function_56bb7cdda6ec1858(player);
    }

    baseorigin = player getvieworigin();
    playerparent = player getlinkedparent();
    var_3be7a68967401d37 = playerparent.angles;
    rayorigin = cameraorigin;
    raydir = anglesToForward(cameraangles);
    planenormal = (raydir[0] * -1, raydir[1] * -1, 0);
    planenormal = vectorNormalize(planenormal);
    denominator = vectordot(planenormal, raydir * -1);
    difference = rayorigin - baseorigin;
    numerator = vectordot(planenormal, difference);
    t = numerator / denominator;
    result = rayorigin + t * raydir;
    worldorigin = result;
    localoffset = coordtransformtranspose(worldorigin, baseorigin, var_3be7a68967401d37);
    println("<dev string:xc5>" + slotnumber + "<dev string:xdf>" + localoffset[0] + "<dev string:xe2>" + localoffset[1] + "<dev string:xe2>" + localoffset[2] + "<dev string:xe4>");
    neworigin = coordtransform(localoffset, baseorigin, var_3be7a68967401d37);
    cameradistance = distance(cameraorigin, neworigin);
    var_a2b8bd65a8f16f39 = neworigin - cameraorigin;
    var_a2b8bd65a8f16f39 = vectorNormalize(var_a2b8bd65a8f16f39);
    var_ee5bfd5117ac7406 = vectordot(raydir, var_a2b8bd65a8f16f39);
    println("<dev string:xe6>" + slotnumber + "<dev string:xff>" + cameradistance + "<dev string:x10c>" + var_ee5bfd5117ac7406 + "<dev string:xe4>");
    var_124e75d9a55f7416 = cameraorigin - neworigin;
    var_cb9911ecd63f33a6 = length(var_124e75d9a55f7416);
    var_a12f6f2f2ef29484 = acos(var_124e75d9a55f7416[2] / var_cb9911ecd63f33a6);
    println("<dev string:x114>" + slotnumber + "<dev string:x130>" + var_cb9911ecd63f33a6 + "<dev string:x13a>" + var_a12f6f2f2ef29484 + "<dev string:xe4>");
  }
}

function safe_delete() {
  if(!isDefined(self)) {
    return;
  }

  if(self.dontdelete) {
    return;
  }

  if(isDefined(self.innards)) {
    self.innards delete();
  }

  self delete();
}

function cleanupents() {
  foreach(pack in self.packs) {
    pack.var_ebbf2026208f047d = function_5713d46873b29625(pack.var_ebbf2026208f047d);

    foreach(proxy in pack.var_ebbf2026208f047d) {
      proxy safe_delete();
    }

    pack.playerpositions = function_5713d46873b29625(pack.playerpositions);

    foreach(posstruct in pack.playerpositions) {
      if(isDefined(posstruct.ent)) {
        posstruct.ent safe_delete();
      }
    }

    pack.playerpositions = [];
    pack.ents = function_5713d46873b29625(pack.ents);

    foreach(ent in pack.ents) {
      if(isDefined(ent.linkedents)) {
        utility::array_delete(ent.linkedents);
      }

      ent safe_delete();
    }

    pack.staticents = function_5713d46873b29625(pack.staticents);

    foreach(ent in pack.staticents) {
      if(isDefined(ent.linkedents)) {
        utility::array_delete(ent.linkedents);
      }

      ent safe_delete();
    }
  }
}

function private function_817017b08b045a91() {
  defaultscenetype = "ac130";

  if(level.br_infil_funcs.size > 0) {
    defaultscenetype = getarraykey(level.br_infil_funcs, 0);
  }

  scenetype = function_834408c69ab78ac9();

  if(isDefined(scenetype)) {
    return scenetype;
  }

  scenetype = function_c4277aec3ae78273();

  if(isDefined(scenetype)) {
    return scenetype;
  }

  return defaultscenetype;
}

function function_962df7256771b267() {
  var_a48a6a55747d272b = getmatchrulesdata("brData", "infil");

  if(!var_a48a6a55747d272b) {
    var_a48a6a55747d272b = function_baad64cedbfe2a7a();
  }

  infil = getDvar(@ "hash_73ceea1f4554b02a");

  if(!infil) {
    infil = var_a48a6a55747d272b;
  }

  if(!infil) {
    return;
  }

  if(isxhashasset(infil)) {
    var_c0c5edb780be52c5 = infil;
  } else {
    var_c0c5edb780be52c5 = hashcat(%"hash_7f2c894fabf3e196", infil);
  }

  bundle = getscriptbundle(var_c0c5edb780be52c5);
  assert(bundle, "<dev string:x14a>" + infil);
  return bundle;
}

function private function_baad64cedbfe2a7a() {
  mapinfo = level.mapinfobundle ?? getmapscriptbundle();

  foreach(var_c0929d5b10f3f848 in mapinfo.var_567765e036417050.var_801430285d3b4c56) {
    foreach(infil in var_c0929d5b10f3f848.var_4e2a66f8f7f6141b) {
      return infil.bundle;
    }
  }
}

function private function_c4277aec3ae78273() {
  bundle = function_962df7256771b267();

  if(!(isDefined(bundle) && isDefined(bundle.var_54de151fd0c26a14)) || bundle.var_54de151fd0c26a14 == "") {
    return;
  }

  return bundle.var_54de151fd0c26a14;
}

function private function_834408c69ab78ac9() {
  scenetype = getDvar(@ "hash_2f5821f46995d1e2", "");

  if(scenetype != "") {
    return scenetype;
  }
}

function private function_daaef2ba44d450df() {
  level.infilstruct.statecallbacks = [];
  level.infilstruct.var_3a2e6ef0dea2917f = undefined;
  scenetype = function_817017b08b045a91();

  if(isDefined(level.br_infil_funcs[scenetype])) {
    [[level.br_infil_funcs[scenetype]]]();
    return;
  }

  switch (scenetype) {
    case #"hash_1136bc3322c0a548":
      level.var_8f64d94451f73542 = 0;
      namespace_aadd460c66d71dd4::init();
      break;
    case #"hash_5428ebdaaca96e36":
      level.var_8f64d94451f73542 = 0;
      br_infils_ac130_v0::init();
      break;
    case #"hash_ee578a15ca8b126d":
      level.var_8f64d94451f73542 = 1;
      namespace_56acda7adda17189::init();
      break;
    case #"hash_a9257f2a837c6176":
      level.var_8f64d94451f73542 = 0;
      namespace_d9bbc36a8c8a35ca::init();
      break;
    case #"hash_b730c3301d705212":
      level.var_8f64d94451f73542 = 0;
      br_infils_ac130_short::init();
      break;
    case #"hash_a9f638b560f8481f":
    default:
      level.var_8f64d94451f73542 = 0;
      br_infils_ac130::init();
      break;
  }
}

function function_ee08fadf2a691598() {
  assert(isDefined(level.infilstruct.c130));
  animstruct = function_a8719d48afa1b495(level.infilstruct.c130);
  function_d1002b8e261cba3b(animstruct);
  level.infilstruct.c130.animstruct = animstruct;
}

function function_35b04ee9c2c41cc5() {
  level.infilstruct.var_2c8cdd72c4c046d7 = 1;
  assert(isDefined(level.infilstruct.c130.animstruct));

  if(level.var_8f64d94451f73542) {
    level.infilstruct.c130.animstruct function_5065b5c9173828cc();
    return;
  }

  level.infilstruct.c130.animstruct playinfilsequence();
}

function function_a8719d48afa1b495(movingc130) {
  assert(isDefined(level.infilstruct.var_cee5041ecb30a2c5));
  return [[level.infilstruct.var_cee5041ecb30a2c5]](movingc130);
}

function function_66b340dfbcad4acf(origin) {
  level.var_66b340dfbcad4acf = origin;
}

function private function_d1002b8e261cba3b(animstruct) {
  staticc130 = animstruct.staticc130;

  if(isDefined(staticc130) && isDefined(level.var_66b340dfbcad4acf)) {
    staticc130.origin = level.var_66b340dfbcad4acf;
  }
}

function private function_ced01d2fc0a3dec2() {
  level.var_21ea52a8dfa4b9eb = [];
  level.brlatespawnplayer = &latespawnplayer;

  if(namespace_59bf6e78257626f7::isenabled()) {
    level.var_71ba41c0c502d09c = &function_803215a11f1cacac;
  }
}

function private function_e893e47e20b784d7() {
  level.var_21ea52a8dfa4b9eb = undefined;
}

function private function_204ee26b62066dae() {
  return isDefined(level.var_21ea52a8dfa4b9eb) && level.var_21ea52a8dfa4b9eb.size > 0;
}

function private missedinfilplayerhandler() {
  if(self.class == "") {
    self.class = "custom1";
    self.pers["class"] = "custom1";
  }

  self.br_infilstarted = 1;
  br_pickups::addrespawntoken(1);
  br_gulag::playergulagautowin("missedInfil", undefined, undefined, 1);
}

function private latespawnplayerafterinfil() {
  self endon(#"disconnect");
  self.br_isininfil = 0;
  self.br_infilstarted = 1;
  isuibot = br::function_a29e5f57c1ef9e35();
  var_5fcbad501bc25093 = isuibot && namespace_59bf6e78257626f7::isenabled();

  if(!br_gametypes::isfeaturedisabled(#"squadleader")) {
    squadmates = teams::function_d032b36d01bbbab3(self.team, self.sessionsquadid);

    if(!isDefined(squadmates) || squadmates.size == 0) {
      teamplayers = [self];
    }

    br_infils_util::setupbrsquadleader(squadmates);
  }

  self setallstreamloaddist(0);
  self clearpredictedstreampos();

  if(isDefined(self.var_ef85badc92e7af8a)) {
    foreach(overlay in self.var_ef85badc92e7af8a) {
      if(isDefined(overlay)) {
        overlay destroy();
      }
    }

    self.var_ef85badc92e7af8a = undefined;
  }

  self setclientdvar(@ "voice_proximity_enemy_client", 1);
  player_utility::function_b54a1e23734ef07();
  player_utility::function_4688d689820ff1ed("br_infils_common::lateSpawnPlayerAfterInfil()");
  self.plotarmor = 0;
  player::_freezelookcontrols(0, 1);
  self cameraunlink();
  self stopxcam();
  self setclientdvar(@ "cg_fov", 65);
  self setclientdvar(@ "cg_fov_viewmodel", 65);
  self setclientdvar(@ "cg_disable_user_fov", 0);
  self disablephysicaldepthoffieldscripting();
  player::setdof_default();

  if(self.hidehudenabled > 0) {
    utility::hidehuddisable();
  }

  self visionsetfadetoblackforplayer("", 1);
  var_d35003a1dac10f81 = "";

  if(isDefined(level.var_cd027313d113e09b)) {
    var_d35003a1dac10f81 = level.var_cd027313d113e09b;
  }

  self visionsetnakedforplayer(var_d35003a1dac10f81, 1);
  br_public::function_c61dc6b780cede50();

  if(!isalive(self)) {
    if(level.br_infils_disabled && isbot(self) && !isuibot) {
      self.jumped = 1;
      playerlogic::addtoalivecount("lateSpawn");
    }

    if(!self.alreadyaddedtoalivecount && game_utility::getgametype() == "playground" && !isbot(self)) {
      teams::addtoteamlives(self, self.team);
    }

    if(isuibot) {
      if(!var_5fcbad501bc25093) {
        thread playerlogic::spawnplayer(undefined, 0);
      }
    } else {
      thread missedinfilplayerhandler();
    }
  } else if(!var_5fcbad501bc25093) {
    assertmsg("<dev string:x16e>");
  }

  if(!isbot(self)) {
    player::setwind("1");
  }

  self setclientomnvar("ui_br_transition_type", 0);
  self setclientomnvar("ui_br_extended_load_screen", 0);
}

function latespawnplayer() {
  if(!function_204ee26b62066dae()) {
    latespawnplayerafterinfil();
    return;
  }

  assert(isDefined(level.infilstruct.players));

  if(arraycontains(level.infilstruct.players, self)) {
    return;
  }

  callbackindex = 0;

  while(callbackindex < level.var_21ea52a8dfa4b9eb.size) {
    func = level.var_21ea52a8dfa4b9eb[callbackindex];
    self[[func]]();
    callbackindex++;

    if(!function_204ee26b62066dae()) {
      latespawnplayerafterinfil();
      return;
    }
  }

  level.infilstruct.players[level.infilstruct.players.size] = self;

  if(manager::function_a0e7b7d42c9dbf4b()) {
    manager::function_89073acfbf418766([self]);
  }
}

function function_803215a11f1cacac() {
  if(self.var_462abd03626a7de) {
    return;
  }

  if(level.infiltransistioning || level.snatchspawnalltoc130done || level.br_c130spawndone) {
    assert(isDefined(level.infilstruct.players));

    if(!arraycontains(level.infilstruct.players, self)) {
      logstring("[Super Bots] LateSpawnUIBot " + self.name);
      latespawnplayer();
    }

    self.var_462abd03626a7de = 1;
  }
}

function function_bcca26e6456e3959(player) {
  if(!isDefined(player)) {
    return 0;
  }

  if(getdvarint(@ "hash_ad78f0f19c8707ab", 1) == 1) {
    return isDefined(player.c130);
  }

  return 1;
}

function private function_b3fc100f7154d153() {
  level.var_e9752d5557df31ee = 0;
  thread pauseanims();
  thread function_e1fea13d32d736ec();
}

function private function_d767a08ceb9e3087() {
  level.var_e9752d5557df31ee = undefined;
  self notify(#"stopScene");

  foreach(player in level.players) {
    player player::_freezelookcontrols(0);
    player cameradefault();
    player cameraunlink();
    player stopxcam();
    player lerpfov(65, 0.5);

    if(player.var_5d1d2a9db3eeaa3f) {
      player disablephysicaldepthoffieldscripting();
      player player::setdof_default();
      player.var_5d1d2a9db3eeaa3f = undefined;
    }
  }

  wait 1;

  foreach(player in level.players) {
    player setclientdvar(@ "cg_fov", 65);
    player setclientdvar(@ "cg_fov_viewmodel", 65);
    player setclientdvar(@ "cg_disable_user_fov", 0);
  }

  cleanupents();
}

function private pauseanims() {
  self endon(#"stopScene");
  hostplayer = gamelogic_mp::gethostplayer();

  if(!isDefined(hostplayer)) {
    return;
  }

  while(true) {
    level.var_e9752d5557df31ee = 0;

    while(hostplayer buttonPressed("<dev string:x1c2>") || hostplayer buttonPressed("<dev string:x1cd>")) {
      waitframe();
    }

    while(!hostplayer buttonPressed("<dev string:x1c2>") && !hostplayer buttonPressed("<dev string:x1cd>")) {
      waitframe();
    }

    if(isDefined(self.activepack)) {
      self.activepack.ents = function_5713d46873b29625(self.activepack.ents);

      foreach(ent in self.activepack.ents) {
        ent scriptmodelpauseanim(1);
      }

      self.activepack.var_ebbf2026208f047d = function_5713d46873b29625(self.activepack.var_ebbf2026208f047d);

      foreach(proxy in self.activepack.var_ebbf2026208f047d) {
        proxy scriptmodelpauseanim(1);
      }

      if(self.activepack uses_xcam()) {
        hostplayer pausexcam(1);
      }
    }

    level.var_e9752d5557df31ee = 1;

    while(hostplayer buttonPressed("<dev string:x1c2>") || hostplayer buttonPressed("<dev string:x1cd>")) {
      waitframe();
    }

    while(!hostplayer buttonPressed("<dev string:x1c2>") && !hostplayer buttonPressed("<dev string:x1cd>")) {
      waitframe();
    }

    if(isDefined(self.activepack)) {
      self.activepack.ents = function_5713d46873b29625(self.activepack.ents);

      foreach(ent in self.activepack.ents) {
        ent scriptmodelpauseanim(0);
      }

      self.activepack.var_ebbf2026208f047d = function_5713d46873b29625(self.activepack.var_ebbf2026208f047d);

      foreach(proxy in self.activepack.var_ebbf2026208f047d) {
        proxy scriptmodelpauseanim(0);
      }

      if(self.activepack uses_xcam()) {
        hostplayer pausexcam(0);
      }
    }
  }
}

function function_e1fea13d32d736ec() {
  self endon(#"stopScene");
  hostplayer = gamelogic_mp::gethostplayer();

  if(!isDefined(hostplayer)) {
    return;
  }

  while(true) {
    while(!hostplayer buttonPressed("<dev string:x1d8>") && !hostplayer buttonPressed("<dev string:x1e0>")) {
      waitframe();
    }

    hostplayer player_utility::function_b54a1e23734ef07();
    hostplayer player_utility::function_4688d689820ff1ed("<dev string:x1e8>");
    hostplayer cameraunlink();
    hostplayer disablephysicaldepthoffieldscripting();
    hostplayer cameradefault();
    hostplayer player::_freezelookcontrols(0);

    if(isDefined(self.activepack)) {
      [cameraorigin, cameraangles] = self.activepack function_56bb7cdda6ec1858(hostplayer);
      newplayerorg = cameraorigin + (0, 0, -60);
      var_4273bc90e0c23d57 = cameraangles;
      hostplayer setOrigin(newplayerorg);
      hostplayer setplayerangles(var_4273bc90e0c23d57);
    }

    if(!hostplayer isufo()) {
      hostplayer ufo();
    }

    setDvar(@ "hash_f94addedc8e87b69", 2);

    while(hostplayer buttonPressed("<dev string:x1d8>") || hostplayer buttonPressed("<dev string:x1e0>")) {
      waitframe();
    }

    while(!hostplayer buttonPressed("<dev string:x1d8>") && !hostplayer buttonPressed("<dev string:x1e0>")) {
      waitframe();
    }

    if(hostplayer isufo()) {
      hostplayer ufo();
    }

    setDvar(@ "hash_f94addedc8e87b69", 0);

    if(isDefined(self.activepack)) {
      self.activepack function_46fc105ef7e82157(hostplayer, 1);
    }

    hostplayer player_utility::function_dbe5a52a6654a982();
    hostplayer player_utility::function_9d378d725bb4831e("<dev string:x1e8>");
    hostplayer enablephysicaldepthoffieldscripting();

    while(hostplayer buttonPressed("<dev string:x1d8>") || hostplayer buttonPressed("<dev string:x1e0>")) {
      waitframe();
    }
  }
}

function private function_279bb000a13d6ee6(player, buttonstring, keystring, var_4c8ab5f95e62bbbc) {
  while((player buttonPressed(buttonstring) || player buttonPressed(keystring)) && br_infils_util::function_6f01e2b77b9b7e5c()) {
    waitframe();
  }

  while(!player buttonPressed(buttonstring) && !player buttonPressed(keystring) && br_infils_util::function_6f01e2b77b9b7e5c()) {
    if(isDefined(var_4c8ab5f95e62bbbc) && br_infils_util::function_e2a545749781eeb4()) {
      br_infils_util::function_4c779466069dbe9e();
      break;
    }

    waitframe();
  }
}

function private function_a26424f50a1d24b2() {
  c130pathstruct = undefined;

  if(utility::issharedfuncdefined(#"gametype", #"createc130pathstruct")) {
    c130pathstruct = utility::callsharedfunc(#"gametype", #"createc130pathstruct");
  } else {
    c130pathstruct = br_c130::createtestc130path(undefined, undefined);
  }

  level.infilstruct.c130pathstruct = c130pathstruct;
  br_c130::spawnc130(level.infilstruct.c130model, level.infilstruct.var_f265685cdcfee833, level.infilstruct.var_9d24745d02be135e, level.infilstruct.var_67c8deee3845395d, level.infilstruct.c130pathstruct, level.infilstruct.var_3ebd56e1708e1387);
  level.infilstruct.c130 = level.br_ac130;
}

function private function_e39f4c569ddb4b36() {
  if(isDefined(level.infilstruct.c130)) {
    if(isDefined(level.infilstruct.c130.innards)) {
      level.infilstruct.c130.innards delete();
    }

    level.infilstruct.c130 delete();
  }
}

function function_7930aebbba1855d() {
  hostplayer = gamelogic_mp::gethostplayer();

  if(!isDefined(hostplayer)) {
    return;
  }

  while(br_infils_util::function_6f01e2b77b9b7e5c()) {
    function_279bb000a13d6ee6(hostplayer, "<dev string:x1c2>", "<dev string:x20a>", 1);

    if(!br_infils_util::function_6f01e2b77b9b7e5c()) {
      break;
    }

    if(!isDefined(level.infilstruct)) {
      level.infilstruct = spawnStruct();
    }

    level.infilstruct.players = [hostplayer];
    startorigin = hostplayer.origin;
    startangles = hostplayer getplayerangles();
    outofbounds::enableoobimmunity(hostplayer);
    hostplayer thread[[level.parachutetakeweaponscb]]();
    players = level.infilstruct.players;
    level.infilstruct = spawnStruct();
    level.infilstruct.players = players;
    function_daaef2ba44d450df();
    function_a26424f50a1d24b2();
    animstruct = function_a8719d48afa1b495(level.infilstruct.c130);

    if(level.var_8f64d94451f73542) {
      hostplayer predictstreamposuntilcleared(level.infilstruct.var_eebe498248baa141);

      if(level.var_8f64d94451f73542 && isDefined(level.infilstruct.var_5d4279bd2555561)) {
        [[level.infilstruct.var_5d4279bd2555561]](animstruct);
      }

      wait 1;
      animstruct thread function_5065b5c9173828cc(1);
      function_279bb000a13d6ee6(hostplayer, "<dev string:x20c>", "<dev string:x216>");
      animstruct notify(#"stopScene");
      hostplayer clearpredictedstreampos();

      foreach(player in level.players) {
        player player::_freezelookcontrols(0);
        player cameradefault();
        player cameraunlink();
        player stopxcam();
        player lerpfov(65, 0.5);

        if(player.var_5d1d2a9db3eeaa3f) {
          player disablephysicaldepthoffieldscripting();
          player player::setdof_default();
          player.var_5d1d2a9db3eeaa3f = undefined;
        }
      }

      wait 1;

      foreach(player in level.players) {
        player setclientdvar(@ "cg_fov", 65);
        player setclientdvar(@ "cg_disable_user_fov", 0);
      }
    } else {
      animstruct thread playinfilsequence(1);
      animstruct function_b3fc100f7154d153();
      function_279bb000a13d6ee6(hostplayer, "<dev string:x20c>", "<dev string:x216>");
      animstruct function_d767a08ceb9e3087();
    }

    if(isDefined(animstruct.cleanupfunc)) {
      animstruct[[animstruct.cleanupfunc]]();
    }

    function_e39f4c569ddb4b36();
    hostplayer setOrigin(startorigin);
    hostplayer setplayerangles(startangles);
    outofbounds::disableoobimmunity(hostplayer);
    wait 0.5;
  }
}

function function_5e7c30c827f65843() {
  return getdvarint(@ "hash_35a8afc828c370cb", 0);
}

function function_486c89102889361c() {
  return getdvarint(@ "hash_623aaa3d216921a", 4);
}

function testdvarloop() {
  setdevdvarifuninitialized(@ "br_infil_anim_pos", (5500, 0, 2000));
  setdevdvarifuninitialized(@ "hash_8545857262882e35", 0);
  setdevdvarifuninitialized(@ "hash_441165c7b355dd1b", -1);
  setdevdvarifuninitialized(@ "hash_35a8afc828c370cb", 0);
  setdevdvarifuninitialized(@ "hash_623aaa3d216921a", 4);
  setdevdvarifuninitialized(@ "hash_f6b3b7c2e066bf97", 0);
  setdevdvarifuninitialized(@ "hash_5dd356944d2c0dc5", 0);
  setdevdvarifuninitialized(@ "hash_783c8ff29b519ca5", 0);
  wait 1;

  while(true) {
    if(br_infils_util::function_6f01e2b77b9b7e5c()) {
      function_7930aebbba1855d();
    } else if(getdvarint(@ "hash_783c8ff29b519ca5", 0)) {
      setDvar(@ "hash_783c8ff29b519ca5", 0);
      level.player thread[[level.brlatespawnplayer]]();
    }

    wait 0.25;
  }
}

function function_35c1b8c3a14fd328() {
  return getdvarint(@ "hash_5dd356944d2c0dc5", 0);
}

# /