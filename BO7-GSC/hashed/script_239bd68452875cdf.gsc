/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_239bd68452875cdf.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_6276e85e5a96fa38;
#using scripts\common\utility;
#using scripts\mp\bots\bots;
#using scripts\mp\gamelogic;
#using scripts\mp\hud_util;

#namespace live_ragdoll_test;

function private autoexec initialize() {
  var_e57c1b5665655323 = level.laststand ?? getmatchrulesdata("<dev string:x24>", "<dev string:x31>");

  if(var_e57c1b5665655323 == 2 || var_e57c1b5665655323 == 3) {
    setdevdvar(@ "hash_adb054a9331b4e", 0);
    setdevdvar(@ "hash_494aa0d0912c6e5f", 0);
    setdevdvar(@ "hash_53f1bc3cea55331e", 0);
    setdevdvar(@ "hash_d389265456a6e8ab", 0);
    thread function_e93b8296036e8e1e();
  }
}

function private function_d06c5c7fddbc754a() {
  return getdvarint(@ "hash_adb054a9331b4e", 0);
}

function private function_3f92cae9bf532c2b() {
  return getdvarint(@ "hash_494aa0d0912c6e5f", 0);
}

function private function_3ce4918fffbd5ba() {
  return getdvarint(@ "hash_53f1bc3cea55331e", 0);
}

function private function_e4ca026120f22c27() {
  return getdvarint(@ "hash_d389265456a6e8ab", 0);
}

function private function_cb9802b469397626() {
  self notify(#"hash_dfa72627b9968fec");
  self endon(#"hash_dfa72627b9968fec");
  level endon(#"game_ended");
  live_ragdoll_test = function_d06c5c7fddbc754a();

  while(true) {
    wait 1;
    var_ca166a8a1e0188c9 = function_d06c5c7fddbc754a();

    if(live_ragdoll_test != var_ca166a8a1e0188c9) {
      if(level.live_ragdoll_test.var_772608fac01056b4) {
        setDvar(@ "hash_adb054a9331b4e", live_ragdoll_test);
      } else {
        level notify(#"live_ragdoll_test", var_ca166a8a1e0188c9);
        live_ragdoll_test = var_ca166a8a1e0188c9;
      }
    }

    if(live_ragdoll_test == 0) {
      continue;
    }

    var_aedaf22b81d19b4c = function_3f92cae9bf532c2b();

    if(var_aedaf22b81d19b4c != 0) {
      level notify(#"hash_23f7cf4d404fd8a5", var_aedaf22b81d19b4c);
      setDvar(@ "hash_494aa0d0912c6e5f", 0);
    }

    var_193c0304eac3cb1f = function_3ce4918fffbd5ba();

    if(var_193c0304eac3cb1f != 0) {
      level notify(#"hash_157f5271ff4afd50", var_193c0304eac3cb1f);
      setDvar(@ "hash_53f1bc3cea55331e", 0);
    }

    var_643cb17cedae5278 = function_e4ca026120f22c27();

    if(var_643cb17cedae5278 != 0) {
      level notify(#"hash_57be6f34d66e5a41", var_643cb17cedae5278);
      setDvar(@ "hash_d389265456a6e8ab", 0);
    }
  }
}

function private function_e93b8296036e8e1e() {
  self notify(#"hash_4418ec3dced9cb33");
  self endon(#"hash_4418ec3dced9cb33");
  level endon(#"game_ended");
  thread function_cb9802b469397626();

  while(true) {
    level waittill(#"live_ragdoll_test", live_ragdoll_test);
    level.live_ragdoll_test = {};
    level.live_ragdoll_test.var_772608fac01056b4 = 1;
    level.live_ragdoll_test.var_54e459d33138bbd0 = gamelogic_mp::gethostplayer();
    level.live_ragdoll_test.var_6501def5c6ed6a7a = level.live_ragdoll_test.var_54e459d33138bbd0 hud_util::createfontstring("<dev string:x3b>", 1.2);
    level.live_ragdoll_test.var_6501def5c6ed6a7a.color = (0, 1, 0);
    level.live_ragdoll_test.var_6501def5c6ed6a7a hud_util::setpoint("<dev string:x43>", "<dev string:x43>", 140, 30);
    level.live_ragdoll_test.var_6501def5c6ed6a7a setdevtext("<dev string:x4b>");
    var_c32e2a0634063f29 = level.live_ragdoll_test.var_54e459d33138bbd0 getplayerangles();
    var_49cf136fe38b5f32 = 120 * anglesToForward(var_c32e2a0634063f29);
    var_b83203134390a80d = 36 * anglestoright(var_c32e2a0634063f29);
    var_9c290b8c919d05a6 = level.live_ragdoll_test.var_54e459d33138bbd0.origin + var_49cf136fe38b5f32 + var_b83203134390a80d + (0, 0, 36);
    var_a4c0ce7f6d9d774a = level.live_ragdoll_test.var_54e459d33138bbd0.origin + var_49cf136fe38b5f32 - var_b83203134390a80d + (0, 0, 36);
    var_d84cef0c36e16284 = {
      #angles: (0, var_c32e2a0634063f29[1] + 180, 0), #origin: var_9c290b8c919d05a6
    };
    var_72f66423c11f14b0 = {
      #angles: (0, var_c32e2a0634063f29[1] + 180, 0), #origin: var_a4c0ce7f6d9d774a
    };
    thread bots::spawn_bots(1, level.live_ragdoll_test.var_54e459d33138bbd0.team, &function_6484c8245761fedd, undefined, undefined, undefined, var_d84cef0c36e16284);
    level waittill(#"hash_8112655e0e206551");
    other_team = team_utility::getotherteam(level.live_ragdoll_test.var_54e459d33138bbd0.team);
    thread bots::spawn_bots(1, other_team, &function_6484c8245761fedd, undefined, undefined, undefined, var_72f66423c11f14b0);
    level waittill(#"hash_66a2874f13a8fe98");
    thread function_931da4739b874754(level.live_ragdoll_test.var_54e459d33138bbd0, "<dev string:x65>");
    thread function_931da4739b874754(level.live_ragdoll_test.var_e32ee9e8ee08ba07, "<dev string:x83>");
    thread function_931da4739b874754(level.live_ragdoll_test.var_d9084239cc1ec7f0, "<dev string:xa2>");
    waitframe();
    level.live_ragdoll_test.var_772608fac01056b4 = undefined;
    level waittill(#"live_ragdoll_test");

    if(level.live_ragdoll_test.var_54e459d33138bbd0.healthregendisabled) {
      level.live_ragdoll_test.var_54e459d33138bbd0.healthregendisabled = 0;
    }

    if(isDefined(level.live_ragdoll_test.var_d250db77a430f145)) {
      foreach(bot in level.live_ragdoll_test.var_d250db77a430f145) {
        bot bots::bot_drop();
      }
    }

    level.live_ragdoll_test.var_e32ee9e8ee08ba07 bots::bot_drop();
    level.live_ragdoll_test.var_d9084239cc1ec7f0 bots::bot_drop();
    level.live_ragdoll_test.var_e32ee9e8ee08ba07 = undefined;
    level.live_ragdoll_test.var_d9084239cc1ec7f0 = undefined;
    level.live_ragdoll_test.var_6501def5c6ed6a7a destroy();
    level.live_ragdoll_test = undefined;
  }
}

function private function_931da4739b874754(var_ed4d82fcd6d2419f, notify_string) {
  level endon(#"game_ended");
  var_ed4d82fcd6d2419f endon(#"disconnect");
  live_ragdoll_test = function_d06c5c7fddbc754a();

  while(live_ragdoll_test == 1) {
    level waittill(notify_string, var_9ea4bfa8c1fee49b);

    if(var_9ea4bfa8c1fee49b == 1) {
      function_2a6879bef5e645ce(var_ed4d82fcd6d2419f);
      continue;
    }

    if(var_9ea4bfa8c1fee49b == 2) {
      function_a9a12561ac5fe7dd(var_ed4d82fcd6d2419f);
    }
  }
}

function private function_2a6879bef5e645ce(var_ed4d82fcd6d2419f) {
  if(!player::isreallyalive(var_ed4d82fcd6d2419f)) {
    return;
  }

  var_f399c20b9e2593e0 = var_ed4d82fcd6d2419f getplayerangles();
  var_78d7bc0c4fab7aad = 120 * anglesToForward(var_f399c20b9e2593e0);
  var_b4da6b8f78d39186 = var_ed4d82fcd6d2419f.origin - var_78d7bc0c4fab7aad + (0, 0, 36);
  var_ffa3bce748a60c64 = {
    #angles: var_f399c20b9e2593e0, #origin: var_b4da6b8f78d39186
  };
  other_team = team_utility::getotherteam(var_ed4d82fcd6d2419f.team);
  thread bots::spawn_bots(1, other_team, &function_59d1778d8af1ef96, undefined, undefined, undefined, var_ffa3bce748a60c64);
  level waittill(#"hash_93c64e61a75a2532", var_f70c78f90a9304c);
  var_ed4d82fcd6d2419f.healthregendisabled = 1;
  var_ed4d82fcd6d2419f dodamage(var_ed4d82fcd6d2419f.health, var_f70c78f90a9304c.origin, var_f70c78f90a9304c, var_f70c78f90a9304c, "<dev string:xbe>", undefined, "<dev string:xcf>");
  var_ed4d82fcd6d2419f.healthregendisabled = 0;
  wait 5;
  level.live_ragdoll_test.var_d250db77a430f145[var_f70c78f90a9304c getentitynumber()] = undefined;
  var_f70c78f90a9304c bots::bot_drop();
}

function private function_a9a12561ac5fe7dd(var_ed4d82fcd6d2419f) {
  if(player::isreallyalive(var_ed4d82fcd6d2419f)) {
    return;
  }

  var_f399c20b9e2593e0 = var_ed4d82fcd6d2419f getplayerangles();
  var_78d7bc0c4fab7aad = 120 * anglesToForward(var_f399c20b9e2593e0);
  var_b4da6b8f78d39186 = var_ed4d82fcd6d2419f.origin - var_78d7bc0c4fab7aad + (0, 0, 36);
  var_ffa3bce748a60c64 = {
    #angles: var_f399c20b9e2593e0, #origin: var_b4da6b8f78d39186
  };
  thread bots::spawn_bots(1, var_ed4d82fcd6d2419f.team, &function_59d1778d8af1ef96, undefined, undefined, undefined, var_ffa3bce748a60c64);
  level waittill(#"hash_93c64e61a75a2532", var_4a063a60cd04e715);
  revive_trigger = level.revivetriggers[var_ed4d82fcd6d2419f.guid];
  var_5cc6d6a2f5b69a73 = revive_trigger.origin;
  use_time = 1 + revive_trigger.usetime * 0.001;
  var_3134fb574ee8067e = (utility::cointoss() ? 1 : -1) * randomfloatrange(12, 24);
  var_3134fc574ee808b1 = (utility::cointoss() ? 1 : -1) * randomfloatrange(12, 24);
  var_a7a7f20db54665a8 = var_5cc6d6a2f5b69a73 + (var_3134fb574ee8067e, var_3134fc574ee808b1, 36);
  var_7eda9d8950fb5383 = vectorNormalize(var_5cc6d6a2f5b69a73 - var_a7a7f20db54665a8);
  var_1337e6a455ed9502 = vectortoangles(var_7eda9d8950fb5383);
  var_4a063a60cd04e715 setOrigin(var_a7a7f20db54665a8);
  var_4a063a60cd04e715 setplayerangles(var_1337e6a455ed9502);
  var_4a063a60cd04e715 botpressbutton("<dev string:xdb>", use_time);
  var_4a063a60cd04e715 bots_util::bot_usebutton_wait(use_time);
  wait 5;
  level.live_ragdoll_test.var_d250db77a430f145[var_4a063a60cd04e715 getentitynumber()] = undefined;
  var_4a063a60cd04e715 bots::bot_drop();
}

function private function_6484c8245761fedd() {
  thread function_b555cb14d200bbac(self, "<dev string:xdf>", (1, 0, 0));
  self.ignoreall = 1;
  self botsetflag("<dev string:xf0>", 1);
  self botsetflag("<dev string:xff>", 1);
  self waittill(#"hash_c4c3867ada721e30");
  wait 3;
  var_54e459d33138bbd0 = gamelogic_mp::gethostplayer();

  if(self.team == var_54e459d33138bbd0.team) {
    level.live_ragdoll_test.var_e32ee9e8ee08ba07 = self;
    level notify(#"hash_8112655e0e206551", self);
    return;
  }

  level.live_ragdoll_test.var_d9084239cc1ec7f0 = self;
  level notify(#"hash_66a2874f13a8fe98", self);
}

function private function_59d1778d8af1ef96() {
  thread function_b555cb14d200bbac(self, "<dev string:x110>", (0, 0, 1));
  self.ignoreall = 1;
  self botsetflag("<dev string:xf0>", 1);
  self botsetflag("<dev string:xff>", 1);
  self waittill(#"hash_c4c3867ada721e30");
  wait 3;

  if(!isDefined(level.live_ragdoll_test.var_d250db77a430f145)) {
    level.live_ragdoll_test.var_d250db77a430f145 = [];
  }

  level.live_ragdoll_test.var_d250db77a430f145[self getentitynumber()] = self;
  level notify(#"hash_93c64e61a75a2532", self);
}

function private function_b555cb14d200bbac(bot, text, color) {
  level endon(#"game_ended");
  bot endon(#"disconnect");

  while(true) {
    print3d(bot.origin, text, color, 1, 0.2, 1, 1);
    waitframe();
  }
}

# /