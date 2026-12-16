/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_67a9708d4bdb8c80.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_380ce71bf263d28b;
#using script_6137b1347e4f3445;
#using script_678806a161fee2b3;
#using script_7390fc30ef0c4bdc;
#using script_764cab28b23ab290;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\mp\playerlogic;

#namespace namespace_f843154cbd0fa00c;

function private autoexec __init__system__() {
  system::register(#"hash_8b73581da02c1209", undefined, undefined, &init);
}

function init() {
  if(!level.ztron.var_f771214e277c6775) {
    return;
  }

  level waittill(#"hash_193c122758be0943");
  ui::lui_registercallback("bink_complete", &function_e299e113986b920b);

  initdevgui();
}

function function_3c6629de7583260c(note) {
  level endon(note);

  while(true) {
    self waittill(#"cabinet_player_input");
    level notify(note);
    return;
  }
}

function function_e299e113986b920b(params) {
  level notify(#"stop_cinematic");
}

function function_9b14a60ad872f44e() {
  namespace_a9612201fa22447e::function_f5177e090dadd8f4(2);
  namespace_52aba2f352ef9408::function_9ecee6f38c56d30f(0);
  clearmusicstate();

  foreach(player in level.players) {
    player thread namespace_52aba2f352ef9408::fade_out(0, 1, 0.5);
  }

  wait 0.5;
  setomnvar("ui_ztron_cabinet_post_game_state", 3);
  setomnvar("ui_ztron_cabinet_cine_state", 1);
  playcinematicforall("sat_ztron_intro_cabinet", 1);

  foreach(player in level.players) {
    player thread namespace_52aba2f352ef9408::fade_in(0, 0, 0.5);
    player playlocalsound("cin_ztron_intro_cabinet_pt1");
  }

  wait 9;
  setmusicstate("ztron_cabinet_attract");
  setomnvar("ui_ztron_cabinet_cine_state", 2);
  playcinematicforall("", 1, 0, 16);

  foreach(player in level.players) {
    player notifyonplayercommand("cabinet_player_input", "+gostand");
  }

  foreach(player in level.players) {
    player thread function_3c6629de7583260c("unpause_cinematic");
  }

  level waittill(#"unpause_cinematic");
  setomnvar("ui_ztron_cabinet_cine_state", 1);
  playcinematicforall("", 1);
  clearmusicstate();

  foreach(player in level.players) {
    player playlocalsound("cin_ztron_press_start");
    player playlocalsound("cin_ztron_intro_cabinet_pt2");
  }

  wait 10;
  setomnvar("ui_ztron_cabinet_cine_state", 3);

  foreach(player in level.players) {
    player thread function_3c6629de7583260c("stop_cinematic");
  }

  level utility::waittill_any_timeout(60, "stop_cinematic");
  setomnvar("ui_ztron_cabinet_cine_state", 0);
  namespace_52aba2f352ef9408::function_9ecee6f38c56d30f(0.5);

  foreach(player in level.players) {
    player stoplocalsound("cin_ztron_intro_cabinet_pt2");
    player thread namespace_52aba2f352ef9408::fade_in(0, 1, 0.5);
  }

  wait 0.5;

  foreach(player in level.players) {
    player notifyonplayercommandremove("cabinet_player_input", "+gostand");
  }

  namespace_a9612201fa22447e::function_bddb5fe817c432f1();
  namespace_a9612201fa22447e::function_f5177e090dadd8f4(0);
  setomnvar("ui_ztron_cabinet_post_game_state", 0);
  setomnvarforallclients("ui_ztron_disable_scoreboard", 0);
}

function function_8547df1f1f3d594b() {
  wait 0.5;

  foreach(player in level.players) {
    player notify(#"ztron_exit_taken");
    player notify(#"hash_87531a3d574c8509");
  }

  level notify(#"ztron_exit_taken");
  level notify(#"hash_87531a3d574c8509");
}

function function_8163e85b3da986a3(endreason) {
  foreach(player in level.players) {
    player thread namespace_52aba2f352ef9408::fade_out(1, 1, 0.5);
  }

  wait 0.5;
  setomnvarforallclients("post_game_state", 8);
  wait 0.5;

  foreach(player in level.players) {
    player thread namespace_52aba2f352ef9408::fade_in(0, 0, 0.5);
  }

  setomnvar("ui_ztron_cabinet_post_game_state", 1);
  wait 10;

  if(endreason == game["end_reason"]["mp_faction_eliminated"]) {
    setomnvar("ui_ztron_cabinet_post_game_state", 0);
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("game_over", namespace_609fd939f61b7ae1::function_d0ec00d4cc5debc7());
    wait 3;
  }

  setomnvarforallclients("post_game_state", 5);
  wait 8;
  namespace_52aba2f352ef9408::function_9ecee6f38c56d30f(0.5);

  foreach(player in level.players) {
    player thread namespace_52aba2f352ef9408::fade_in(0, 1, 0);
  }
}

function endgame(endreason) {
  namespace_52aba2f352ef9408::function_9ecee6f38c56d30f(2);
  level notify(#"arena_completed");
  level notify(#"arena_deactivated");
  level notify(#"round_over");
  namespace_c6844df2197438db::function_ac1e49175da7897d("gameEvent", "gameOver");

  foreach(player in level.players) {
    player thread playerlogic::spawnintermission();

    if(!player.ztron.dead) {
      player playerlogic::decrementalivecount(player.team);
    }
  }

  if(isDefined(level.ztron.var_8a9067aa4cd65369)) {
    namespace_a9612201fa22447e::function_ce7fbecb1ea8d56f();
    level notify(#"bonus_room_expired");
    level notify(#"deactivate_bonus_room");
    level thread namespace_296243f309bcb5e7::function_f7a8bdcd439072ca(level.ztron.var_8a9067aa4cd65369);
  }

  setomnvarforallclients("ui_ztron_disable_scoreboard", 1);
  waitframe();
  level notify(#"hash_1cf1c429bb1c9a07");
  namespace_52aba2f352ef9408::function_d54d1c1fe00833d6();
  namespace_52aba2f352ef9408::function_4430e75095fb2a8();
  namespace_bf36a39c10a995db::function_25f69b2b896fd56();
  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  namespace_52aba2f352ef9408::function_494e6b73ea596cc7();
  thread function_8547df1f1f3d594b();
  function_8163e85b3da986a3(endreason);
  namespace_fc6a66b92e03bbb8::function_65f469a70e3d9a68();

  foreach(player in level.players) {
    player.var_14955bc056bab547 = 1;
    player.ztron = undefined;
    player thread playerlogic::spawnclient();
  }

  wait 2;
  level.ztron.var_25ebac1bbf79245e = 1;
  level.ztron.var_352a36a9f912c62f = endreason;
  level thread namespace_609fd939f61b7ae1::game_reset();
}

function private initdevgui() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_77df7fe7dd273e10();
}

# /