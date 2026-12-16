/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_f7379e1a7ba288a.gsc
*********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\br\br_upgrade_splash;
#using scripts\mp\flags;

#namespace namespace_35df009b6aad4665;

function autoexec main() {
  if(!(level.gametypebundle.skills.enableskills ?? level.gamemodebundle.enableskills)) {
    return;
  }

  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"hash_78e954b6926b215c", &init);
  var_ff3e7ab471202f85 = level.gametypebundle.skills.skilltracklist ?? level.gamemodebundle.skilltracklist;

  if(isDefined(var_ff3e7ab471202f85)) {
    var_974155d5d1b9324a = getscriptbundle(var_ff3e7ab471202f85);
    assert(isDefined(var_974155d5d1b9324a), getxhashsourcename(var_ff3e7ab471202f85) + "<dev string:x24>");
    level.skilltracklist = [];

    foreach(index, track in var_974155d5d1b9324a.skilltracklist) {
      if(!track.skilltrack) {
        continue;
      }

      skilltrack = getscriptbundle(track.skilltrack);
      skilltrack.index = index;
      skilltrack.ref = track.skilltrack;
      function_139571626b6f3228(skilltrack);
      level.skilltracklist[level.skilltracklist.size] = skilltrack;

      if(track.var_d37e61d21c0a2c77) {
        level.var_4c1500769aa35467 = skilltrack;
      }
    }
  }

  if(!level.gametypebundle.var_858d230de58cc743) {
    return;
  }

  level.var_858d230de58cc743 = getscriptbundle(level.gametypebundle.var_858d230de58cc743);
  assert(isDefined(level.var_858d230de58cc743), getxhashsourcename(level.gametypebundle.var_858d230de58cc743) + "<dev string:x40>");
}

function init() {
  level callback::add(#"player_spawned", &function_2c71ae5a1d3d4c5);
  level callback::add(#"player_death", &function_c31f710b0ba9dd34);
  level callback::add(#"elimination_assist", &function_43a742577557b6a4);
  utility::registersharedfunc(#"bots", #"hash_312dd93312ce98a6", &function_685687c49b437d67);

  devgui::function_9082edeb5db93280("<dev string:x65>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x76>", "<dev string:x97>", &function_9a2320d825dc7a24);
  devgui::function_77df7fe7dd273e10();
}

function private function_139571626b6f3228(skilltrack) {
  foreach(var_f8792fbd70e36a4f in skilltrack.skills) {
    foreach(skill in var_f8792fbd70e36a4f.skills) {
      if(skill.disabled) {
        var_f8792fbd70e36a4f.skills = arrayremove(var_f8792fbd70e36a4f.skills, skill);
      }
    }
  }
}

function private function_141b75ad9f2d4c95(player, targetlevel) {
  if(!level.var_4c1500769aa35467 || targetlevel <= 0) {
    return;
  }

  for(tier = 0; tier < targetlevel; tier++) {
    var_f8792fbd70e36a4f = level.var_4c1500769aa35467.skills[tier];

    if(!var_f8792fbd70e36a4f) {
      continue;
    }

    var_8ecfa9edcd5f71e5 = undefined;

    if(var_f8792fbd70e36a4f.randomize) {
      var_484115a92739f1bf = var_f8792fbd70e36a4f.var_d1bd2c89a4901298 ?? 1;
      var_1d4636e797eb6ee1 = var_f8792fbd70e36a4f.skills.size;

      if(var_484115a92739f1bf < var_1d4636e797eb6ee1) {
        var_8ecfa9edcd5f71e5 = [];
        keys = [];

        for(i = 0; i < var_1d4636e797eb6ee1; i++) {
          keys[i] = i;
        }

        for(i = 0; i < var_484115a92739f1bf; i++) {
          var_5567d6fb509da7b8 = randomintrange(0, var_1d4636e797eb6ee1);
          randomkey = keys[var_5567d6fb509da7b8];
          var_164ea0547c7b4086 = var_f8792fbd70e36a4f.skills[randomkey];
          var_8ecfa9edcd5f71e5[var_8ecfa9edcd5f71e5.size] = var_164ea0547c7b4086;

          if(var_5567d6fb509da7b8 != var_1d4636e797eb6ee1 - 1) {
            keys[var_5567d6fb509da7b8] = keys[var_1d4636e797eb6ee1 - 1];
          }

          var_1d4636e797eb6ee1--;
        }
      }
    }

    if(!isDefined(var_8ecfa9edcd5f71e5)) {
      var_8ecfa9edcd5f71e5 = var_f8792fbd70e36a4f.skills;
    }

    var_b79e5a3b46cae70 = 0;

    foreach(skill in var_8ecfa9edcd5f71e5) {
      player function_d2dbc96fdcba3144(skill.skillbundle, 0);

      if(!var_b79e5a3b46cae70 && player.var_b713638c1bc12dc7.size < 18) {
        skillbundle = getscriptbundle(skill.skillbundle);

        if(skillbundle && !skillbundle.disabled) {
          splashindex = level.var_5ff959d4abc65644[skillbundle.skillref][skillbundle.skilllevel].index + 1;
          slot = player.var_b713638c1bc12dc7.size + 1;
          player.var_b713638c1bc12dc7[player.var_b713638c1bc12dc7.size] = splashindex;
          var_b79e5a3b46cae70 = 1;
        }
      }
    }
  }

  player.skilllevel = targetlevel;
  player setscriptablepartstate("skill_track_level_up", "tier_" + player.skilllevel + "_down", 0);
  function_e5480129ccf79226(player);
}

function function_51220390e8a3c1f5(player, targetlevel) {
  if(!player || !isPlayer(player)) {
    return;
  }

  player.skilllevel = 0;
  player.var_c1ffac14a5dafd35 = undefined;
  player utility::callsharedfunc(#"skills", #"hash_caf936d46b7e8c96");
  player setclientomnvar("ui_bonus_tier", 0);
  player setclientomnvar("ui_bonus_remove_tier", level.var_4c1500769aa35467.skills.size);
  player.var_b713638c1bc12dc7 = [];

  if(level.var_4c1500769aa35467) {
    var_acecf1de8ec2250a = level.var_4c1500769aa35467.skills.size;
    targetlevel = max(0, min(targetlevel, var_acecf1de8ec2250a));
  }

  if(targetlevel > 0) {
    function_141b75ad9f2d4c95(player, targetlevel);
  }

  wait 0.5;
  player setclientomnvar("ui_bonus_remove_tier", 0);
}

function function_2c71ae5a1d3d4c5(params) {
  player = params.player;

  if(!player || !isPlayer(player)) {
    return;
  }

  var_9b8768be66e7caf7 = player.var_d01d32dff288fd81;
  player.var_d01d32dff288fd81 = undefined;
  player.skilllevel = 0;
  player.var_c1ffac14a5dafd35 = undefined;
  player utility::callsharedfunc(#"skills", #"hash_caf936d46b7e8c96");
  player.var_b713638c1bc12dc7 = [];
  player setclientomnvar("ui_bonus_tier", 0);
  player setclientomnvar("ui_bonus_remove_tier", 0);

  if(var_9b8768be66e7caf7) {
    function_141b75ad9f2d4c95(player, var_9b8768be66e7caf7);
  }
}

function function_c31f710b0ba9dd34(params) {
  if(!flags::gameflag("prematch_done")) {
    return;
  }

  victim = params.victim;

  if(!victim || !isPlayer(victim)) {
    return;
  }

  attacker = params.attacker;

  if(attacker && isPlayer(attacker)) {
    function_9e97467199778d2f(attacker);
  }

  victim.var_b713638c1bc12dc7 = undefined;
  victim setclientomnvar("ui_bonus_tier", 0);
  victim setclientomnvar("ui_bonus_remove_tier", 0);
  victim setscriptablepartstate("skill_track_level_up", "off", 0);
}

function function_43a742577557b6a4(params) {
  if(!flags::gameflag("prematch_done")) {
    return;
  }

  if(self && isPlayer(self)) {
    function_9e97467199778d2f(self);
  }
}

function private function_685687c49b437d67(var_2f55edb7a895b70a) {
  while(!self.var_c1ffac14a5dafd35 && self.skilllevel < var_2f55edb7a895b70a) {
    var_11de7b33b1439196 = self.skilllevel;
    function_9e97467199778d2f(self);

    if(self.skilllevel == var_11de7b33b1439196) {
      break;
    }
  }
}

function function_9e97467199778d2f(player) {
  if(!level.var_4c1500769aa35467) {
    return;
  }

  var_8dec45b25b0f52ef = 0;
  var_f8792fbd70e36a4f = level.var_4c1500769aa35467.skills[player.skilllevel];

  if(var_f8792fbd70e36a4f) {
    var_8ecfa9edcd5f71e5 = undefined;

    if(var_f8792fbd70e36a4f.randomize) {
      var_484115a92739f1bf = var_f8792fbd70e36a4f.var_d1bd2c89a4901298 ?? 1;
      var_1d4636e797eb6ee1 = var_f8792fbd70e36a4f.skills.size;

      if(var_484115a92739f1bf < var_1d4636e797eb6ee1) {
        var_8ecfa9edcd5f71e5 = [];
        keys = [];

        for(i = 0; i < var_1d4636e797eb6ee1; i++) {
          keys[i] = i;
        }

        for(i = 0; i < var_484115a92739f1bf; i++) {
          var_5567d6fb509da7b8 = randomintrange(0, var_1d4636e797eb6ee1);
          randomkey = keys[var_5567d6fb509da7b8];
          var_164ea0547c7b4086 = var_f8792fbd70e36a4f.skills[randomkey];
          var_8ecfa9edcd5f71e5[var_8ecfa9edcd5f71e5.size] = var_164ea0547c7b4086;

          if(var_5567d6fb509da7b8 != var_1d4636e797eb6ee1 - 1) {
            keys[var_5567d6fb509da7b8] = keys[var_1d4636e797eb6ee1 - 1];
          }

          var_1d4636e797eb6ee1--;
        }
      }
    }

    if(!isDefined(var_8ecfa9edcd5f71e5)) {
      var_8ecfa9edcd5f71e5 = var_f8792fbd70e36a4f.skills;
    }

    foreach(skill in var_8ecfa9edcd5f71e5) {
      var_8dec45b25b0f52ef |= player function_d2dbc96fdcba3144(skill.skillbundle, !var_8dec45b25b0f52ef);
    }
  }

  player.skilllevel++;
  function_e5480129ccf79226(player);
  level utility::callsharedfunc(#"hash_5abf51a17e91105b", #"hash_9e804612aa8be619", player);

  if(var_8dec45b25b0f52ef) {
    player setscriptablepartstate("skill_track_level_up", "tier_" + player.skilllevel, 0);

    if(player.skilllevel >= level.var_4c1500769aa35467.skills.size) {
      player.var_c1ffac14a5dafd35 = 1;
    }
  }
}

function function_d2dbc96fdcba3144(var_a38f88c0b0abecd0, var_8dec45b25b0f52ef) {
  skillbundle = getscriptbundle(var_a38f88c0b0abecd0);

  if(skillbundle && !skillbundle.disabled) {
    if(var_8dec45b25b0f52ef) {
      utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", skillbundle.skillref, skillbundle.skilllevel, undefined, 1);
      function_7ad11a3f86012ad9(2, level.var_5ff959d4abc65644[skillbundle.skillref][skillbundle.skilllevel].index + 1);
      var_e950df4b4ced9ad4 = skillbundle.var_c5f85fc80a76cf7c.var_e950df4b4ced9ad4;

      if(var_e950df4b4ced9ad4) {
        self playsoundtoplayer(var_e950df4b4ced9ad4, self);
      }
    } else {
      utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", skillbundle.skillref, skillbundle.skilllevel);
    }

    return true;
  }

  return false;
}

function function_769438c405917c0() {
  self endon(#"death_or_disconnect");
  var_631574f297e4a5e5 = 0;

  while(self.var_33d186df2677b56f[var_631574f297e4a5e5]) {
    nextsplash = self.var_33d186df2677b56f[var_631574f297e4a5e5];
    function_619d3203c1674e5e(nextsplash.var_776a745bfc69a995, nextsplash.splashindex, nextsplash.skilllevel);
    var_631574f297e4a5e5++;
    waitframe();
  }

  self.var_33d186df2677b56f = undefined;
  self.var_94f813c2f06c5b75 = undefined;
}

function function_7ad11a3f86012ad9(var_776a745bfc69a995, splashindex, skilllevel) {
  newsplash = spawnStruct();
  newsplash.var_776a745bfc69a995 = var_776a745bfc69a995 ?? 0;
  newsplash.splashindex = splashindex ?? 0;
  newsplash.skilllevel = skilllevel ?? 0;

  if(!self.var_33d186df2677b56f) {
    self.var_33d186df2677b56f = [];
    self.var_94f813c2f06c5b75 = 0;
    self.var_33d186df2677b56f[self.var_94f813c2f06c5b75] = newsplash;
    self.var_94f813c2f06c5b75++;
    thread function_769438c405917c0();
    return;
  }

  self.var_33d186df2677b56f[self.var_94f813c2f06c5b75] = newsplash;
  self.var_94f813c2f06c5b75++;
}

function function_619d3203c1674e5e(var_776a745bfc69a995, splashindex, skilllevel) {
  self endon(#"death_or_disconnect");
  self setclientomnvar("ui_ob_upgrade_splash_type", var_776a745bfc69a995);
  self setclientomnvar("ui_ob_upgrade_splash_asset_index", splashindex);
  self setclientomnvar("ui_ob_damage_skill_level", skilllevel);
  br_upgrade_splash::function_4f501682b5c95216();
  self waittill(#"upgradesplashhide");
  br_upgrade_splash::function_b8b49406f1fb3f12();

  if(!isDefined(self.var_b713638c1bc12dc7)) {
    self.var_b713638c1bc12dc7 = [];
  }

  if(self.var_b713638c1bc12dc7.size < 18) {
    slot = self.var_b713638c1bc12dc7.size + 1;
    self.var_b713638c1bc12dc7[self.var_b713638c1bc12dc7.size] = splashindex;
  }

  while(br_upgrade_splash::function_4661d3ddb069dbf5()) {
    waitframe();
  }
}

function function_e5480129ccf79226(player) {
  var_3f99f525e55fbc1 = min(player.skilllevel, level.var_4c1500769aa35467.skills.size);
  player setclientomnvar("ui_bonus_tier", var_3f99f525e55fbc1);
  maxtimems = getdvarint(@ "hash_e6647378e211af20", 120) * 1000;
  var_963edc0a27d3d158 = var_3f99f525e55fbc1 / level.var_4c1500769aa35467.skills.size * maxtimems;
  player setclientomnvar("ui_cranked_timer_time", int(var_963edc0a27d3d158));
}

function private function_9a2320d825dc7a24() {
  foreach(player in level.players) {
    function_9e97467199778d2f(player);
  }
}

# /