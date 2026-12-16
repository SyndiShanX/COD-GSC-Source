/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_18efd858026d70d2.gsc
**********************************************/

#using script_15cfcb3ef3b9c20b;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\operator;

#namespace player_banter;

function private autoexec __init__system__() {
  system::register(#"player_banter", undefined, &preinit, &function_8e6f42288af40642);
}

function preinit() {
  level callback::add(#"player_connect", &on_player_connect);
  level.var_c97699fb53d374ee = spawnStruct();
}

function function_8e6f42288af40642() {
  if(isofflinetoolrun(31)) {
    return;
  }

  function_2f79e43115bee810();

  level thread function_2f46273ec4650148();
}

function function_2f79e43115bee810() {
  if(overlord::function_c883d9cdcde00d28()) {
    utility::flag_wait("overlord_ready");
  }

  level.var_c97699fb53d374ee.var_2b7610a66e79ac05 = [];
  var_15c0388c9beaa362 = getscriptbundlenames(#"hash_1489568391154342");

  foreach(var_44f8e3d9973defe9 in var_15c0388c9beaa362) {
    var_d20753946e7aa7ac = getscriptbundle(var_44f8e3d9973defe9);

    foreach(var_27366b9be5cfe6c7 in var_d20753946e7aa7ac.banterarray) {
      level.var_c97699fb53d374ee.var_2b7610a66e79ac05[var_27366b9be5cfe6c7.bantername] = var_27366b9be5cfe6c7.conversations;

      foreach(s_conversation in var_27366b9be5cfe6c7.conversations) {
        s_conversation.var_1908d52fd4146b7 = [];

        if(isarray(s_conversation.soundevents)) {
          foreach(var_14df828a71ba12f0 in s_conversation.soundevents) {
            if(isDefined(var_14df828a71ba12f0.overlordconversationname)) {
              var_957e6ec297551351 = level.overlord.conversations[var_14df828a71ba12f0.overlordconversationname];

              if(isstring(var_14df828a71ba12f0.overlordconversationname) && !isDefined(var_957e6ec297551351)) {
                var_957e6ec297551351 = level.overlord.conversations[getxhash(var_14df828a71ba12f0.overlordconversationname)];
              }

              assert(isDefined(var_957e6ec297551351), "<dev string:x24>" + getxhashsourcename(var_14df828a71ba12f0.overlordconversationname) + "<dev string:x3b>");
              s_conversation.var_1908d52fd4146b7[s_conversation.var_1908d52fd4146b7.size] = #"OVERLORD";
              continue;
            }

            s_conversation.var_1908d52fd4146b7[s_conversation.var_1908d52fd4146b7.size] = var_14df828a71ba12f0.operatorref;
            assert(isDefined(var_14df828a71ba12f0.alias) || isDefined(var_14df828a71ba12f0.var_8091abf05e31fb11), "<dev string:x4b>" + getxhashsourcename(var_27366b9be5cfe6c7.bantername) + "<dev string:x6c>" + getxhashsourcename(var_14df828a71ba12f0.operatorref));
          }
        }

        if(var_27366b9be5cfe6c7.condition === "playersNearby") {
          s_conversation.condition = "playersNearby";
          s_conversation.var_1118158318c00e48 = var_27366b9be5cfe6c7.var_1118158318c00e48;
        }
      }
    }
  }

  utility::flag_set("player_banter_ready");
}

function private on_player_connect(params) {
  if(isbot(self)) {
    self.skip_face = 1;
  }
}

function function_4e52fa5ab3baa17(var_8984c1f1eeea88ec) {
  return level.var_c97699fb53d374ee.var_96a4d62a1a3cb7dd[var_8984c1f1eeea88ec] || level.var_c97699fb53d374ee.var_96a4d62a1a3cb7dd[getxhash(var_8984c1f1eeea88ec)];
}

function function_575495aebfd95d01(b_paused = 1) {
  if(b_paused) {
    utility::flag_set("player_banter_paused");
    return;
  }

  utility::flag_clear("player_banter_paused");
}

function function_8e5652ae847ece02() {
  return utility::flag("player_banter_playing");
}

function function_4e1aff6241ebea8() {
  return isDefined(self.var_8984c1f1eeea88ec) || isDefined(self.var_1b36ece8f91ad5f2);
}

function function_850de641659a4090() {
  utility::flag_waitopen("player_banter_playing");
}

function function_59ab3c2fe1424d34(var_8984c1f1eeea88ec) {
  var_6a1412db62ddfc7f = level.var_c97699fb53d374ee.var_2b7610a66e79ac05[var_8984c1f1eeea88ec];

  if(isstring(var_8984c1f1eeea88ec) && !isDefined(var_6a1412db62ddfc7f)) {
    var_8984c1f1eeea88ec = getxhash(var_8984c1f1eeea88ec);
    var_6a1412db62ddfc7f = level.var_c97699fb53d374ee.var_2b7610a66e79ac05[var_8984c1f1eeea88ec];
  }

  if(isDefined(var_6a1412db62ddfc7f)) {
    return true;
  }

  return false;
}

function function_3b5ae9db63bad39(var_8984c1f1eeea88ec, a_players, var_2c398f88238528ff, var_966642d7acc91994 = 0) {
  level endon(#"hash_44bf5ac7736d9879");

  if(function_8e5652ae847ece02() && !var_966642d7acc91994) {
    return false;
  }

  overlord::function_29d8b7aaf2aa133a(a_players);
  utility::flag_waitopen("player_banter_paused");

  if(!isDefined(a_players)) {
    a_players = level.players;
  }

  a_alive_players = [];

  foreach(player in a_players) {
    if(isalive(player) && player.sessionstate == "playing") {
      a_alive_players[a_alive_players.size] = player;
    }
  }

  a_players = arrayrandomize(a_alive_players);
  var_6a1412db62ddfc7f = level.var_c97699fb53d374ee.var_2b7610a66e79ac05[var_8984c1f1eeea88ec];

  if(isstring(var_8984c1f1eeea88ec) && !isDefined(var_6a1412db62ddfc7f)) {
    var_8984c1f1eeea88ec = getxhash(var_8984c1f1eeea88ec);
    var_6a1412db62ddfc7f = level.var_c97699fb53d374ee.var_2b7610a66e79ac05[var_8984c1f1eeea88ec];
  }

  if(!isDefined(var_6a1412db62ddfc7f)) {
    assertmsg("<dev string:x7b>" + getxhashsourcename(var_8984c1f1eeea88ec) + "<dev string:x94>");
    return false;
  }

  if(isDefined(var_2c398f88238528ff)) {
    var_5b380cfdb0795f5d = var_6a1412db62ddfc7f[var_2c398f88238528ff];
    var_5b380cfdb0795f5d.var_de7a8ed23afe8712 = undefined;
  } else {
    var_6a1412db62ddfc7f = arrayrandomize(var_6a1412db62ddfc7f);
  }

  var_6b186f1eee2114c = [];

  if(isDefined(var_5b380cfdb0795f5d)) {
    foreach(index, var_94f173f7903cda80 in var_5b380cfdb0795f5d.var_1908d52fd4146b7) {
      if(var_94f173f7903cda80 === #"OVERLORD") {
        continue;
      }

      foreach(player in a_players) {
        var_cd335c02f877c3c0 = player.operatorcustomization.operatorref;

        if(var_cd335c02f877c3c0 === var_94f173f7903cda80) {
          var_6b186f1eee2114c[index] = player;
          break;
        }
      }
    }

    var_5b380cfdb0795f5d.var_de7a8ed23afe8712 = var_6b186f1eee2114c;
  } else {
    var_644f19da32417e03 = [];

    foreach(s_conversation in var_6a1412db62ddfc7f) {
      foreach(index, var_94f173f7903cda80 in s_conversation.var_1908d52fd4146b7) {
        if(var_94f173f7903cda80 === #"OVERLORD") {
          continue;
        }

        foreach(player in a_players) {
          var_cd335c02f877c3c0 = player.operatorcustomization.operatorref;

          if(getxhashasset(var_cd335c02f877c3c0) == getxhashasset(var_94f173f7903cda80)) {
            var_6b186f1eee2114c[index] = player;
            player.var_9f5d6a311256fd00 = [];

            foreach(var_7fd9743381740b86 in a_players) {
              if(var_7fd9743381740b86 != player && var_7fd9743381740b86.operatorcustomization.operatorref === var_94f173f7903cda80) {
                player.var_9f5d6a311256fd00[player.var_9f5d6a311256fd00.size] = var_7fd9743381740b86;
              }
            }

            break;
          }
        }
      }

      var_252223e577df671d = 0;

      foreach(var_27bd606a90aa107c in s_conversation.var_1908d52fd4146b7) {
        if(var_27bd606a90aa107c === #"OVERLORD") {
          continue;
        }

        var_252223e577df671d++;
      }

      if(var_6b186f1eee2114c.size > 0 && var_6b186f1eee2114c.size == var_252223e577df671d) {
        if(s_conversation.condition === "playersNearby") {
          var_a3457137f6058a61 = 1;
          var_9f2e091eb7160671 = 0;
          var_349cc9bf9491a74b = 0;

          for(var_a227742f7e8f80ea = 0; var_a227742f7e8f80ea < var_6b186f1eee2114c.size; var_a227742f7e8f80ea++) {
            player1 = var_6b186f1eee2114c[var_a227742f7e8f80ea];

            for(var_3651ae43d1799087 = var_a227742f7e8f80ea + 1; var_3651ae43d1799087 < var_6b186f1eee2114c.size; var_3651ae43d1799087++) {
              player2 = var_6b186f1eee2114c[var_3651ae43d1799087];

              if(!(isDefined(player1) && isDefined(player2) && isDefined(s_conversation.var_1118158318c00e48))) {
                continue;
              }

              if(player1 === player2) {
                continue;
              }

              n_distance = distance(player1.origin, player2.origin);

              if(isarray(player1.var_9f5d6a311256fd00) && player1.var_9f5d6a311256fd00.size > 0) {
                player1.var_9f5d6a311256fd00 = utility::get_array_of_closest(player2.origin, player1.var_9f5d6a311256fd00);
                var_7fd9743381740b86 = player1.var_9f5d6a311256fd00[0];
                var_491c9b1cb446006d = distance(var_7fd9743381740b86.origin, player2.origin);

                if(var_491c9b1cb446006d < n_distance) {
                  n_distance = var_491c9b1cb446006d;
                  var_6b186f1eee2114c[var_a227742f7e8f80ea] = var_7fd9743381740b86;
                  player1 = var_6b186f1eee2114c[var_a227742f7e8f80ea];
                }
              }

              if(isarray(player2.var_9f5d6a311256fd00) && player2.var_9f5d6a311256fd00.size > 0) {
                player2.var_9f5d6a311256fd00 = utility::get_array_of_closest(player1.origin, player2.var_9f5d6a311256fd00);
                var_7fd9743381740b86 = player2.var_9f5d6a311256fd00[0];
                var_491c9b1cb446006d = distance(var_7fd9743381740b86.origin, player1.origin);

                if(var_491c9b1cb446006d < n_distance) {
                  n_distance = var_491c9b1cb446006d;
                  var_6b186f1eee2114c[var_3651ae43d1799087] = var_7fd9743381740b86;
                  player2 = var_6b186f1eee2114c[var_3651ae43d1799087];
                }
              }

              if(n_distance > s_conversation.var_1118158318c00e48) {
                var_a3457137f6058a61 = 0;
                break;
              }

              var_9f2e091eb7160671 += n_distance;
              var_349cc9bf9491a74b++;
            }

            if(!var_a3457137f6058a61) {
              break;
            }
          }

          if(var_a3457137f6058a61) {
            var_644f19da32417e03[var_644f19da32417e03.size] = s_conversation;
            s_conversation.var_de7a8ed23afe8712 = var_6b186f1eee2114c;

            if(var_349cc9bf9491a74b > 0) {
              s_conversation.var_67f66b7715e98c0e = var_9f2e091eb7160671 / var_349cc9bf9491a74b;
            }
          }
        } else {
          var_644f19da32417e03[var_644f19da32417e03.size] = s_conversation;
          s_conversation.var_de7a8ed23afe8712 = var_6b186f1eee2114c;
        }
      }

      var_6b186f1eee2114c = [];
    }

    foreach(player in a_players) {
      player.var_9f5d6a311256fd00 = undefined;
    }

    var_644f19da32417e03 = arrayrandomize(var_644f19da32417e03);
    var_5b380cfdb0795f5d = var_644f19da32417e03[0];

    if(isDefined(var_5b380cfdb0795f5d.var_67f66b7715e98c0e)) {
      foreach(var_659d082502370ddb in var_644f19da32417e03) {
        if(var_659d082502370ddb.var_67f66b7715e98c0e < var_5b380cfdb0795f5d.var_67f66b7715e98c0e) {
          var_5b380cfdb0795f5d = var_659d082502370ddb;
        }
      }
    }
  }

  if(isDefined(var_5b380cfdb0795f5d)) {
    level.var_c97699fb53d374ee.var_96a4d62a1a3cb7dd[var_8984c1f1eeea88ec] = 1;
    level.var_c97699fb53d374ee.var_d3b97339fa760067 = var_8984c1f1eeea88ec;
    utility::flag_set("player_banter_playing");

    if(isDefined(var_5b380cfdb0795f5d.var_de7a8ed23afe8712)) {
      foreach(var_7ed9233edaa135ac in var_5b380cfdb0795f5d.var_de7a8ed23afe8712) {
        if(isPlayer(var_7ed9233edaa135ac)) {
          var_7ed9233edaa135ac.var_1b36ece8f91ad5f2 = var_8984c1f1eeea88ec;
        }
      }
    }

    if(isDefined(var_5b380cfdb0795f5d.conversationasset) && !isDefined(var_2c398f88238528ff)) {
      var_125e6d2b1bf5fcc2 = conversationstart(var_5b380cfdb0795f5d.conversationasset, var_5b380cfdb0795f5d.var_de7a8ed23afe8712);

      foreach(var_14df828a71ba12f0 in var_5b380cfdb0795f5d.soundevents) {
        if(isDefined(var_14df828a71ba12f0.overlordconversationname)) {
          level utility::flag_set("player_banter_playing");
          var_b09a27514d46423 = overlord::function_e4b6b75b01ea6bc9(var_14df828a71ba12f0.overlordconversationname);
          level utility::delaythreadendon(var_b09a27514d46423 + level.framedurationseconds, "player_banter_playing", &function_3e9f31e2a0177f77, a_players);
          overlord::playconversation(var_14df828a71ba12f0.overlordconversationname, a_players);
          continue;
        }

        if(isDefined(var_14df828a71ba12f0.alias)) {
          n_time = lookupsoundlength(var_14df828a71ba12f0.alias, 1) / 1000;
          level utility::flag_set("player_banter_playing");
          level utility::delaythreadendon(n_time + level.framedurationseconds, "player_banter_playing", &function_3e9f31e2a0177f77, a_players);
          wait n_time;
        }
      }
    } else {
      for(index = 0; index < var_5b380cfdb0795f5d.soundevents.size; index++) {
        utility::flag_waitopen("player_banter_paused");
        var_14df828a71ba12f0 = var_5b380cfdb0795f5d.soundevents[index];

        if(isDefined(var_14df828a71ba12f0.overlordconversationname)) {
          if(utility::flag("overlord_paused")) {
            var_b1bcafdad53bc5a5 = 1;
            overlord::function_724ca7b94bf1fb66(0);
          }

          level utility::flag_set("player_banter_playing");
          var_b09a27514d46423 = overlord::function_e4b6b75b01ea6bc9(var_14df828a71ba12f0.overlordconversationname);
          level utility::delaythreadendon(var_b09a27514d46423 + level.framedurationseconds, "player_banter_playing", &function_3e9f31e2a0177f77, a_players);
          overlord::playconversation(var_14df828a71ba12f0.overlordconversationname, a_players, var_14df828a71ba12f0.delaybefore);

          if(var_b1bcafdad53bc5a5) {
            overlord::function_724ca7b94bf1fb66(1);
            var_b1bcafdad53bc5a5 = undefined;
          }

          if(isDefined(var_14df828a71ba12f0.delayafter)) {
            wait var_14df828a71ba12f0.delayafter;
          }

          continue;
        }

        player = var_5b380cfdb0795f5d.var_de7a8ed23afe8712[index] ?? level.players[0];
        var_db86f524ad2ed575 = var_14df828a71ba12f0.delayafter ?? 0;
        n_wait = lookupsoundlength(var_14df828a71ba12f0.alias, 1) / 1000;
        level utility::flag_set("player_banter_playing");
        level utility::delaythreadendon(n_wait + var_db86f524ad2ed575 + level.framedurationseconds, "player_banter_playing", &function_3e9f31e2a0177f77, a_players);

        if(isalive(player)) {
          player.var_cb00b5dec3739246 = var_14df828a71ba12f0.alias;
          player.var_8984c1f1eeea88ec = var_8984c1f1eeea88ec;
          player val::set("player_banter", "allow_battlechatter_vo", 0);

          if(isDefined(var_14df828a71ba12f0.var_8091abf05e31fb11)) {
            if(isDefined(var_14df828a71ba12f0.delaybefore)) {
              wait var_14df828a71ba12f0.delaybefore;
            }

            player playsoundevent(var_14df828a71ba12f0.var_8091abf05e31fb11);
            wait max(n_wait + var_db86f524ad2ed575, 0);
          } else {
            player dialogue::say(var_14df828a71ba12f0.alias, undefined, undefined, undefined, var_14df828a71ba12f0.delaybefore);

            if(var_db86f524ad2ed575 > 0) {
              wait var_db86f524ad2ed575;
            }
          }

          player function_921dc8e5b2b9dfe2();
        }
      }
    }

    if(isDefined(var_5b380cfdb0795f5d.var_de7a8ed23afe8712)) {
      foreach(var_7ed9233edaa135ac in var_5b380cfdb0795f5d.var_de7a8ed23afe8712) {
        if(isPlayer(var_7ed9233edaa135ac)) {
          var_7ed9233edaa135ac.var_1b36ece8f91ad5f2 = undefined;
        }
      }
    }

    function_3e9f31e2a0177f77(a_players);
    level.var_c97699fb53d374ee.var_d3b97339fa760067 = undefined;
    return true;
  }

  return false;
}

function private function_3e9f31e2a0177f77(a_players = level.players) {
  level utility::flag_clear("player_banter_playing");

  foreach(player in a_players) {
    player function_921dc8e5b2b9dfe2();
  }
}

function private function_921dc8e5b2b9dfe2() {
  if(isDefined(self)) {
    self.var_cb00b5dec3739246 = undefined;
    self.var_8984c1f1eeea88ec = undefined;
    self.var_1b36ece8f91ad5f2 = undefined;
    val::reset("player_banter", "allow_battlechatter_vo");
  }
}

function private function_ccb18d48b2bc049f(var_99626d7a4bbf613, var_6d0c2d99e3f03bd9 = 0) {
  if(!var_6d0c2d99e3f03bd9) {
    if(isDefined(level.var_649ee89b28667c15)) {
      self[[level.var_649ee89b28667c15]]();
    }

    return;
  }

  if(var_6d0c2d99e3f03bd9 && isDefined(var_99626d7a4bbf613)) {
    if(isDefined(level.var_1c8477e400cdc8c4)) {
      self[[level.var_1c8477e400cdc8c4]](var_99626d7a4bbf613);
    }
  }
}

function function_4682263196c4e001(a_players = level.players) {
  if(function_8e5652ae847ece02()) {
    level notify(#"hash_44bf5ac7736d9879");
    function_3e9f31e2a0177f77(a_players);
  }
}

function function_2f46273ec4650148() {
  devgui::function_9082edeb5db93280("<dev string:xcc>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xde>", "<dev string:xf9>", &function_8400c976dec5bda3, 1);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x112>");
  devgui::function_cd4e263c1f3018ae("<dev string:x133>", "<dev string:x13e>", &function_12476521fe6a1efc);
  devgui::function_cd4e263c1f3018ae("<dev string:x161>", "<dev string:x16c>", &function_12476521fe6a1efc);
  devgui::function_cd4e263c1f3018ae("<dev string:x18f>", "<dev string:x198>", &function_12476521fe6a1efc);
  devgui::function_cd4e263c1f3018ae("<dev string:x1b9>", "<dev string:x1c2>", &function_12476521fe6a1efc);
  devgui::function_cd4e263c1f3018ae("<dev string:x1e3>", "<dev string:x1f1>", &function_12476521fe6a1efc);
  devgui::function_cd4e263c1f3018ae("<dev string:x214>", "<dev string:x220>", &function_12476521fe6a1efc);
  devgui::function_cd4e263c1f3018ae("<dev string:x242>", "<dev string:x24c>", &function_12476521fe6a1efc);
  devgui::function_cd4e263c1f3018ae("<dev string:x270>", "<dev string:x27c>", &function_12476521fe6a1efc);
  devgui::function_cd4e263c1f3018ae("<dev string:x2a0>", "<dev string:x2ab>", &function_12476521fe6a1efc);
  devgui::function_cd4e263c1f3018ae("<dev string:x2ce>", "<dev string:x2d9>", &function_12476521fe6a1efc);
  devgui::function_cd4e263c1f3018ae("<dev string:x2fc>", "<dev string:x305>", &function_12476521fe6a1efc);
  devgui::function_cd4e263c1f3018ae("<dev string:x326>", "<dev string:x32f>", &function_12476521fe6a1efc);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x350>");

  foreach(var_8984c1f1eeea88ec, var_7afd31beaf1245fd in level.var_c97699fb53d374ee.var_2b7610a66e79ac05) {
    devgui::function_cd4e263c1f3018ae(getxhashsourcename(var_8984c1f1eeea88ec) + "<dev string:x365>", "<dev string:x385>" + getxhashsourcename(var_8984c1f1eeea88ec) + "<dev string:x39a>", &function_df5e172428e21f2d);

    foreach(index, s_conversation in var_7afd31beaf1245fd) {
      var_4c3d78fc4693f38c = "<dev string:x3ba>";
      var_eba9fd7be4379cf9 = "<dev string:x3ba>";

      foreach(var_a5a55bce88b9fa89, var_94f173f7903cda80 in s_conversation.var_1908d52fd4146b7) {
        if(var_94f173f7903cda80 === #"OVERLORD") {
          var_4c3d78fc4693f38c = "<dev string:x3bb>";
        } else {
          switch (var_94f173f7903cda80) {
            case % "t10_rus_pl_weaver":
            case % "sat_rus_pl_weaver":
              var_4c3d78fc4693f38c = "<dev string:x3c4>";
              break;
            case % "t10_usa_pl_carver":
            case % "sat_usa_pl_carver":
              var_4c3d78fc4693f38c = "<dev string:x3cb>";
              break;
            case % "t10_gbr_pl_grey":
            case % "sat_gbr_pl_grey":
              var_4c3d78fc4693f38c = "<dev string:x3d2>";
              break;
            case % "sat_phl_pl_maya":
            case % "t10_phl_pl_maya":
              var_4c3d78fc4693f38c = "<dev string:x3d7>";
              break;
            case % "sat_ger_pl_purple":
              var_4c3d78fc4693f38c = "<dev string:x3dc>";
              break;
            case % "sat_usa_pl_amber":
              var_4c3d78fc4693f38c = "<dev string:x3e6>";
              break;
            case % "sat_jpn_pl_scarlet":
              var_4c3d78fc4693f38c = "<dev string:x3ee>";
              break;
            case % "sat_rus_pl_magenta":
              var_4c3d78fc4693f38c = "<dev string:x3f4>";
              break;
          }
        }

        var_eba9fd7be4379cf9 += var_4c3d78fc4693f38c;

        if(var_a5a55bce88b9fa89 != s_conversation.var_1908d52fd4146b7.size - 1) {
          var_eba9fd7be4379cf9 += "<dev string:x3fc>";
        }
      }

      devgui::function_cd4e263c1f3018ae(getxhashsourcename(var_8984c1f1eeea88ec) + "<dev string:x3fe>" + index + "<dev string:x400>" + var_eba9fd7be4379cf9 + "<dev string:x403>", "<dev string:x385>" + getxhashsourcename(var_8984c1f1eeea88ec) + "<dev string:x405>" + index, &function_df5e172428e21f2d);
    }
  }

  devgui::function_77df7fe7dd273e10();
}

function function_8400c976dec5bda3() {
  while(true) {
    foreach(player in level.players) {
      if(isDefined(player.var_cb00b5dec3739246) && isDefined(player.var_8984c1f1eeea88ec)) {
        color = utility::array_random([(0.5, 0.5, 1), (1, 0, 0)]);
        print3d(player.origin, getxhashsourcename(player.var_8984c1f1eeea88ec) + "<dev string:x407>" + getxhashsourcename(player.var_cb00b5dec3739246), (0.5, 0.5, 1), undefined, 0.35, undefined, 1);
      }
    }

    waitframe();
  }
}

function function_12476521fe6a1efc(params) {
  var_cd335c02f877c3c0 = getxhashasset(params[0]);
  var_c60831fe9b32324 = spawnStruct();
  var_c60831fe9b32324.origin = devgui::function_97024c0a6d1256a6();
  var_c60831fe9b32324.angles = level.players[0] getplayerangles();
  level thread[[level.bot_funcs["<dev string:x410>"]]](1, level.players[0].team, undefined, undefined, undefined, undefined, var_c60831fe9b32324);
  level waittill(#"player_spawned", player);
  player operator::createoperatorcustomization(var_cd335c02f877c3c0, player operator::function_447fce2531e40d0e(var_cd335c02f877c3c0));
}

function function_df5e172428e21f2d(params) {
  if(params[1] == "<dev string:x41b>") {
    level thread function_3b5ae9db63bad39(params[0]);
    return;
  }

  level thread function_3b5ae9db63bad39(params[0], undefined, int(params[1]));
}

# /