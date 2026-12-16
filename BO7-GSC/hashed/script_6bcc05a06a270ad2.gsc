/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6bcc05a06a270ad2.gsc
**********************************************/

#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_9b5f893c39bde3a;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gamescore;
#using scripts\mp\supers;

#namespace display_transition;

function autoexec init() {
  utility::registersharedfunc(#"display_transition", #"hash_bf156b55ebcb0b45", &using_new_transitions);
  utility::registersharedfunc(#"display_transition", #"display_round_end", &display_round_end);
  utility::registersharedfunc(#"display_transition", #"hash_fe9bfcbc627c27dd", &display_match_end);
  utility::registersharedfunc(#"hash_bb64c53aee1652d8", #"hash_bb64c53aee1652d8", &function_2dcc1238eeb3963);
  function_af3aa60035f890ee();
  function_eb3e12e88a73f12();
}

function function_1f300d12c354598e(players, player_func, ...) {
  foreach(player in players) {
    player[[player_func]](flat_args(vararg, varargcount));
  }
}

function function_34038e3731892d22(player_func, ...) {
  foreach(player in level.players) {
    player[[player_func]](flat_args(vararg, varargcount));
  }
}

function function_6dd0714d57b0007(player_func, ...) {
  foreach(player in level.players) {
    player thread[[player_func]](flat_args(vararg, varargcount));
  }
}

function function_3cded2bed4db5f8(team, player_func, ...) {
  if(!isDefined(team)) {
    return;
  }

  foreach(player in level.players) {
    if(player.team === team) {
      player[[player_func]](flat_args(vararg, varargcount));
    }
  }
}

function function_e9ddf457006bf4d(player_func, ...) {
  foreach(player in level.players) {
    if(!isDefined(player.pers["team"])) {
      continue;
    }

    player[[player_func]](flat_args(vararg, varargcount));
  }
}

function using_new_transitions() {
  if(getdvarint(@ "hash_e980c30d148394e", 0) == 0) {
    return false;
  }

  if(isDefined(level.gametypebundle)) {
    if(!isDefined(level.gametypebundle.var_11f3a9480b9be992) || level.gametypebundle.var_11f3a9480b9be992.size == 0) {
      return false;
    } else {
      return istrue(level.gametypebundle.var_bbf26e077339d517);
    }
  }

  return true;
}

function private execute_transition_feature(transition, outcome, feature_enabled, feature_time, func) {
  if(feature_enabled) {
    if(transition.slowdown) {
      level.var_a24986eef7cbb20f = transition.var_79b2e33fb7a10288;
    }

    if((feature_time ?? 0) != 0) {
      wait feature_time * 0.001;
    }

    [[func]](transition, outcome);
  }
}

function function_2dcc1238eeb3963(var_7e0d24a9bb7c209a, duration) {
  transition = spawnStruct();
  transition.transitiontype = #"cinematic";
  transition.transitiontime = duration;
  transition.transitionmovie = var_7e0d24a9bb7c209a;
  level.gametypebundle.var_11f3a9480b9be992[level.gametypebundle.var_11f3a9480b9be992.size] = transition;
}

function display_match_end(outcome) {
  if(level.players.size == 0) {
    return;
  }

  function_34038e3731892d22(&function_173e950d5bd89579);
  function_624bc6735ca19661(outcome);
}

function display_round_end(outcome) {
  function_34038e3731892d22(&function_173e950d5bd89579);
  level thread function_4ecb5fb044db083b(outcome.winner);
  function_9f08ae5eed7a3fc8(outcome);
}

function function_4ecb5fb044db083b(winner) {
  if(!game_utility_mp::waslastround()) {
    level notify(#"round_end_music", winner);

    if(isDefined(level.var_f11b83f3f5087dce)) {
      level thread[[level.var_f11b83f3f5087dce]]();
      return;
    }

    return;
  }

  level notify(#"hash_fd59437961aec2ea", winner);
}

function function_173e950d5bd89579() {
  if(!isDefined(self.pers["team"])) {
    return true;
  }

  return false;
}

function private function_3d4b2b479f8d6c5c() {
  level.var_a24986eef7cbb20f = 1;
  setslowmotion(1, 1, 0);
}

function private round_end_wait(time, isslowdown) {
  if(isslowdown) {
    time *= level.var_a24986eef7cbb20f;
  }

  logstring("^5 END MATCH FLOW -- Round end wait... waiting " + time + "seconds");
  wait time;
}

function private function_e4c9304f4217f362(transition, outcome) {
  setslowmotion(transition.var_ca0236079128c799, transition.var_79b2e33fb7a10288, transition.var_75975ad0ae94d3c);
}

function private function_ea8d6703f0b3669e(transition, outcome) {
  gamelogic_mp::freezeallplayers(transition.freezetimedelay * 0.001, @ "cg_fovscale", 1, transition.var_c800e8e1119a85f3);
}

function private function_3c8353c118a35adb(transition, outcome) {}

function private function_2a237a02ffb75f61(transition, outcome) {}

function private function_c7a8c404d528f1a8(transition, outcome) {}

function private function_e55f2ca85914cd39(transition, outcome) {}

function private function_30c45984ac398ee3(transition, outcome) {}

function private function_e2cd526f57bc66aa(transition, outcome) {}

function private function_a3558f3cc5e272c5() {
  thread[[level.spawnintermission]](0);
}

function private function_3f594f90c4451179(transition, outcome) {
  var_48de8f325b00065c = 0;

  foreach(player in level.players) {
    if(player islinked()) {
      player unlink();
      var_48de8f325b00065c = 1;
    }
  }

  if(var_48de8f325b00065c) {
    waitframe();
  }

  removeallcorpses();
  function_34038e3731892d22(&function_a3558f3cc5e272c5);
}

function private function_b8e29f183a29e1c7(transition, outcome, var_7bebdddf75ac7162) {
  thread execute_transition_feature(transition, outcome, transition.slowdown, transition.var_3ab508a4ae366e42, &function_e4c9304f4217f362);
  thread execute_transition_feature(transition, outcome, transition.freezeplayers, 0, &function_ea8d6703f0b3669e);
  thread execute_transition_feature(transition, outcome, transition.announcehalftime, transition.var_f25350c8c6383228, &function_3c8353c118a35adb);
  thread execute_transition_feature(transition, outcome, transition.announcestreak, transition.var_4140cae640d649e6, &function_2a237a02ffb75f61);
  thread execute_transition_feature(transition, outcome, transition.var_2c7ee72a0cf0cac6, transition.var_d3d81ab340d449df, &function_c7a8c404d528f1a8);
  thread execute_transition_feature(transition, outcome, transition.var_bb91ae57921695dd, transition.var_d4db6d152a029d96, &function_e55f2ca85914cd39);
  thread execute_transition_feature(transition, outcome, transition.announceendgame, transition.var_8341d5441ce63d25, &function_30c45984ac398ee3);
  thread execute_transition_feature(transition, outcome, transition.var_7d1e86b357800f5, transition.var_da554382f2819c34, &function_e2cd526f57bc66aa);

  if(!isDefined(var_7bebdddf75ac7162) || isDefined(var_7bebdddf75ac7162) && !var_7bebdddf75ac7162) {
    thread execute_transition_feature(transition, outcome, transition.var_341acd8f37f80252, transition.var_dc931d94a7285dbe, &function_3f594f90c4451179);
  }
}

function private function_cbcba0bf5b1aa5ce(transition, outcome) {
  function_b8e29f183a29e1c7(transition, outcome);
  function_6dd0714d57b0007(&game_utility_mp::setuipostgamefade, 1, transition.transitiontime * 0.001, transition.transitionmovie);
  function_e9ddf457006bf4d(&function_7aec9871bba2902, outcome);
}

function private function_2b2c4923aefe809d(transition, outcome) {
  function_6dd0714d57b0007(&game_utility_mp::setuipostgamefade, 1, transition.transitiontime * 0.001, transition.transitionmovie);

  if(game["practiceRound"] && !level.forcedend) {
    game["practiceRound"] = 0;

    if(level.allowsupers && !game_utility_mp::runleanthreadmode()) {
      foreach(player in level.players) {
        player supers_mp::clearsuper();
        player perkpackage::perkpackage_reset();
      }
    }

    flags::levelflagclear("block_notifies");
  } else {
    if(level.teambased) {
      foreach(entry in level.teamnamelist) {
        gamescore::updatetotalteamscore(entry);
      }
    }

    if(level.playovertime) {
      winner = "overtime";
      game["status"] = "overtime";
    }

    flags::levelflagclear("block_notifies");
    shouldswitchsides = gamelogic_mp::checkroundswitch(level.playovertime);

    if(shouldswitchsides) {
      gamelogic_mp::onroundswitch(level.playovertime);

      if(shouldswitchsides || game["finalRound"] == 1 || game["matchPoint"] == 1) {
        shoulddisplayroundswitch = 1;

        if(game_utility::getgametype() == "arena") {
          if(game["matchPoint"] == 1 && !game["displayedMatchPoint"]) {
            game["displayedMatchPoint"] = 1;
          } else if(game["finalRound"] != 1) {
            shoulddisplayroundswitch = 0;
          }
        } else if(game_utility::getgametype() == "ballmode") {
          shoulddisplayroundswitch = 0;
        }

        if(shoulddisplayroundswitch) {
          gamelogic_mp::displayroundswitch();
          setomnvarforallclients("post_game_state", 2);
          function_6dd0714d57b0007(&game_utility_mp::setuipostgamefade, 0);
        }
      }
    }

    gamelogic_mp::function_23b981423fbd4d94();

    if(!level.forcedend) {
      endreasontext = gamelogic_mp::updateroundendreasontext(winner);
    }
  }

  function_b8e29f183a29e1c7(transition, outcome, shoulddisplayroundswitch);
}

function private function_e5df289c960b3a60(transition, outcome) {
  function_6dd0714d57b0007(&game_utility_mp::setuipostgamefade, 1, transition.transitiontime * 0.001, transition.transitionmovie);
  flags::levelflagclear("block_notifies");
  gamelogic_mp::function_ccf999439b21d96b();
  gamelogic_mp::function_23b981423fbd4d94();
  function_b8e29f183a29e1c7(transition, outcome);
}

function private function_d564e39e98e1bd93(transition, outcome) {
  gamelogic_mp::endgame_showkillcam();
}

function private function_9ee68c56d8a4b113(transition, outcome) {
  if(isDefined(level.winners_circle)) {
    level.doing_winners_circle = [[level.winners_circle.init]](outcome.winner);
  } else {
    level.doing_winners_circle = 0;
  }

  if(level.doing_winners_circle) {
    logstring("^5 END MATCH FLOW -- Doing winner's circle -- TIMESTAMP: " + gettime());
    setomnvarforallclients("post_game_state", 6);
    wait 0.1;
    [[level.winners_circle.start]](outcome.winner);
    level waittill(#"hash_78752ba37f3bd8f6");
    logstring("^5 END MATCH FLOW -- Ending winner's circle -- TIMESTAMP: " + gettime());
    [[level.winners_circle.end]]();
    return;
  }

  level notify(#"hash_c94b8debec935d3b");
}

function private function_33328428535ade85() {
  wait 0.1;

  foreach(player in level.players) {
    game_utility::fadetoblackforplayer(player, 0, 0);
  }

  level notify(#"hash_7ec75468988803c2");
}

function private function_f1c282a40ea1a79f(transition, outcome) {
  setomnvarforallclients("post_game_state", 18);
  playcinematicforall(transition.transitionmovie);
}

function function_af3aa60035f890ee() {
  level.display_transition_callbacks[#"blank"] = &function_b8e29f183a29e1c7;
  level.display_transition_callbacks[#"outcome"] = &function_cbcba0bf5b1aa5ce;
  level.display_transition_callbacks[#"switch_sides"] = &function_2b2c4923aefe809d;
  level.display_transition_callbacks[#"next_round"] = &function_e5df289c960b3a60;
  level.display_transition_callbacks[#"best_play"] = &function_d564e39e98e1bd93;
  level.display_transition_callbacks[#"winners_circle"] = &function_9ee68c56d8a4b113;
  level.display_transition_callbacks[#"cinematic"] = &function_f1c282a40ea1a79f;
}

function private function_c861f898ed384b44(transition, outcome, next_transition) {
  if(!level.var_5ce3242c82209034) {
    setomnvarforallclients("post_game_state", 1);
  }

  if(transition.transitiontype == #"winners_circle" && next_transition.transitiontype == #"cinematic") {
    thread function_33328428535ade85();
    level waittill(#"hash_7ec75468988803c2");
  }
}

function private function_ca2a9fd298e74024(transition, outcome, next_transition) {
  level notify(#"round_end_finished");
  level notify(#"hash_d31863ea978adee");
  wait 0.5;

  if(game_utility_mp::waslastround() || game_utility_mp::wasonlyround()) {
    logstring("^5 END MATCH FLOW -- SKIPPING MAP RESTART TRANSITION, LAST ROUND OR ONLY ROUND... TIMESTAMP: " + gettime());
    return;
  }

  gamelogic_mp::restart();
}

function private function_7d4f02a77c901adc(transition, outcome, next_transition) {
  stopcinematicforall(0, 1);
  setomnvarforallclients("post_game_state", 1);
}

function function_eb3e12e88a73f12() {
  level.var_eb3e12e88a73f12[#"switch_sides"] = &function_ca2a9fd298e74024;
  level.var_eb3e12e88a73f12[#"best_play"] = &function_c861f898ed384b44;
  level.var_eb3e12e88a73f12[#"winners_circle"] = &function_c861f898ed384b44;
  level.var_eb3e12e88a73f12[#"cinematic"] = &function_7d4f02a77c901adc;
  level.var_eb3e12e88a73f12[#"next_round"] = &function_ca2a9fd298e74024;
}

function function_189c8be45ebb35c7(transition_type, transition_index) {
  self setclientomnvar("ui_game_transition_index", transition_index);
}

function display_transition(transition, transition_index, outcome, lui_event) {
  [[level.display_transition_callbacks[transition.transitiontype]]](transition, outcome);

  if(transition.transitiontype == #"blank" || transition.transitiontype == #"outcome" || transition.transitiontype == #"switch_sides" || transition.transitiontype == #"next_round") {
    function_e9ddf457006bf4d(&function_189c8be45ebb35c7, lui_event, transition_index + 1);
  }
}

function init_transition(transition, transition_index, outcome) {
  if(isDefined(level.var_af3aa60035f890ee[transition.transitiontype])) {
    [[level.var_af3aa60035f890ee[transition.transitiontype]]](transition, outcome);
  }
}

function shutdown_transition(transition, outcome, next_transition) {
  logstring("^5 END MATCH FLOW -- Shutting down transition -- TIMESTAMP: " + gettime());

  if(isDefined(level.var_eb3e12e88a73f12[transition.transitiontype])) {
    [[level.var_eb3e12e88a73f12[transition.transitiontype]]](transition, outcome, next_transition);
  }

  if(transition.slowdown) {
    function_3d4b2b479f8d6c5c();
  }
}

function function_4303efccdc6386ea(transition, outcome) {
  if(transition.disabletransition) {
    return true;
  }

  if(outcome.Forfeit && transition.transitiontype != #"outcome" && transition.transitiontype != #"winners_circle") {
    return true;
  }

  if(transition.var_c67ce0425fd1eac5) {
    if(game_utility_mp::waslastround() || game_utility_mp::wasonlyround()) {
      return true;
    }
  }

  if(game_utility_mp::shouldplayovertime()) {
    if(transition.var_4e53b6c0caa8dc98) {
      return true;
    }
  } else if(transition.var_f034837eb72f1fa9) {
    return true;
  }

  if(game_utility_mp::inovertime()) {
    if(transition.var_4abfe9cb4c1592d3) {
      return true;
    }
  } else if(transition.var_bdd246696b690c3c) {
    return true;
  }

  if(transition.transitiontype == #"switch_sides") {
    if(!level.roundswitch) {
      shutdown_transition(transition, outcome);
      return true;
    }
  }

  if(transition.transitiontype == #"outcome") {
    if(level.skip_outcome) {
      return true;
    }
  }

  return false;
}

function function_cd7dc0d35a6a5f39(transitions, outcome, lui_event) {
  foreach(index, transition in transitions) {
    if(function_4303efccdc6386ea(transition, outcome)) {
      continue;
    }

    init_transition(transition, index, outcome);
    display_transition(transition, index, outcome, lui_event);
    logstring("^5 END MATCH FLOW -- Displaying match transition. Transition time = " + (transition.transitiontime ?? 0) + " -- TIMESTAMP: " + gettime());

    if((transition.transitiontime ?? 0) != 0) {
      round_end_wait(transition.transitiontime * 0.001, transition.slowdown);
    }

    shutdown_transition(transition, outcome, transitions[index + 1]);

    if(transition.transitiontype == #"outcome") {
      level thread function_e8a48ab411520ffa();
    }
  }
}

function function_e8a48ab411520ffa() {
  wait 1;
  level notify(#"hash_fa0cfbee663b705f");
}

function function_624bc6735ca19661(outcome) {
  logstring("^5 END MATCH FLOW -- Displaying match transitions... TIMESTAMP: " + gettime());
  function_cd7dc0d35a6a5f39(level.gametypebundle.var_11f3a9480b9be992, outcome, #"match_transition");
  var_ae9b4934d0138a61 = gamelogic_mp::function_66c4e07170b20b12();
  waittime = var_ae9b4934d0138a61 ? level.postroundtime : 0;

  if(var_ae9b4934d0138a61) {
    function_34038e3731892d22(&function_a3558f3cc5e272c5);
    logstring("^5 END MATCH FLOW -- Player intermission for round end... TIMESTAMP: " + gettime());
    setomnvarforallclients("post_game_state", 5);
  }

  if(!isbrgamemode()) {
    logstring("^5 END MATCH FLOW -- Setting UI postgame fade... TIMESTAMP: " + gettime());
    function_6dd0714d57b0007(&game_utility_mp::setuipostgamefade, 0);
    logstring("^5 END MATCH FLOW -- Waiting " + waittime + "seconds to set post game state... TIMESTAMP: " + gettime());

    if(var_ae9b4934d0138a61) {
      wait waittime;
    }

    if(!level.var_5ce3242c82209034) {
      setomnvarforallclients("post_game_state", 1);
    }

    level notify(#"round_end_finished");
  }
}

function function_9f08ae5eed7a3fc8(outcome) {
  logstring("^5 END MATCH FLOW -- Displaying round transitions... TIMESTAMP: " + gettime());

  if(level.gametypebundle.var_d88194005124990f) {
    if(game_utility_mp::waslastround() || game_utility_mp::wasonlyround()) {
      logstring("^5 END MATCH FLOW -- SKIPPING ROUND TRANSITIONS, LAST ROUND OR ONLY ROUND... TIMESTAMP: " + gettime());
      return;
    }
  }

  transitions = level.gametypebundle.var_c0d28f648df70abe;

  if(!isDefined(transitions)) {
    return;
  }

  function_cd7dc0d35a6a5f39(transitions, outcome, #"round_transition");
}

function function_7aec9871bba2902(outcome) {
  wait level.postgamehitmarkerwaittime;
  level notify(#"hash_bd6935872ca1b8ee");

  if(!isbrgamemode() && game_utility::getgametype() != "ob") {
    setomnvarforallclients("post_game_state", 2);
  }

  if(outcome.isround) {
    gamelogic_mp::displayroundend(outcome.winner, outcome.end_reason, outcome.end_reason_loss);
    return;
  }

  gamelogic_mp::displaygameend(outcome.winner, outcome.end_reason, outcome.end_reason_loss);
}