/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3d0100bf79570a1.gsc
*********************************************/

#using script_14d76aa023628152;
#using script_2fe74ee229c972c3;
#using script_49e4a4c208f44b76;
#using scripts\mp\loot\common_instance_inventory.gsc;
#using script_79385a9417dacb61;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;
#using scripts\mp\ob\ob_skill_select;
#using scripts\mp\ob\ob_upgrade_splash;

#namespace namespace_70e397062f3f2556;

function autoexec main() {
  if(!getdvarint(@ "hash_a9e966a0d3e4c6bb", 0)) {
    return;
  }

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
      skilltrack.isspecial = istrue(track.isspecial);
      skilltrack.var_d37e61d21c0a2c77 = istrue(track.var_d37e61d21c0a2c77);
      level.skilltracklist[level.skilltracklist.size] = skilltrack;
    }
  }

  if(!level.gametypebundle.var_858d230de58cc743) {
    return;
  }

  level.var_858d230de58cc743 = getscriptbundle(level.gametypebundle.var_858d230de58cc743);
  assert(isDefined(level.var_858d230de58cc743), getxhashsourcename(level.gametypebundle.var_858d230de58cc743) + "<dev string:x40>");

  if(level.var_858d230de58cc743.var_4281aa3f0598bb1a) {
    level.var_4281aa3f0598bb1a = [];
    level.var_4281aa3f0598bb1a["AT"] = [];
    level.var_4281aa3f0598bb1a["EVERY"] = [];
    level.var_4281aa3f0598bb1a["ABOVE"] = [];
    level.var_e5407a42d2fc1f0 = 0;

    foreach(rule in level.var_858d230de58cc743.var_4281aa3f0598bb1a) {
      switch (rule.var_31f73ed4015fc20d) {
        case #"hash_fa7cecf6bda5da28":
          level.var_4281aa3f0598bb1a["AT"][rule.var_357fcbfb5c1b355f] = rule;
          break;
        case #"hash_b6dc0a17d2ed3244":
          level.var_4281aa3f0598bb1a["EVERY"][rule.var_1d3ea4dae36a3fd0] = rule;
          break;
        case #"hash_6255df36888fcd0a":
          level.var_4281aa3f0598bb1a["ABOVE"][rule.var_357fcbfb5c1b355f] = rule;
          break;
        default:
          break;
      }

      if(rule.skillchoice == "NEW_TRACK") {
        rule.var_54880b4df4a8e32a = level.var_e5407a42d2fc1f0;
        level.var_e5407a42d2fc1f0++;
      }
    }
  }
}

function init() {
  level callback::add(#"hash_e2c6786dd2a9063", &function_2a7f96ce8d50c38f);
  level callback::add(#"player_death", &function_b9a55e2db124cd33);
  level callback::add(#"player_spawned", &function_71ca51d52380208a);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_e31febe4a760ad29", &function_c5ba63908b9bcaa7);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_20f154cc7ce486fe", &function_315ca51712e9e354);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_92aa850c92f2fac0", &function_6af4ae67e2db2ea6);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_9a28d6cd3de8589e", &function_d7674fd8579fbcb8);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_645ee2bb8bf341ad", &function_5d67d292f2c4697);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_89712717ea90983f", &function_1323d25aa379ead1);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_58e5601d13fdffef", &function_b8fe304aea4f82b1);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_3269b552c6ce7634", &function_23888ba187a6e4be);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"reset", &function_c46c6e25a71dd61a);
  ui::lui_registercallback("ob_skill_select_intro_complete", &function_a463aa654aa04df);
  players = level.players;

  foreach(player in players) {
    self setclientomnvar("ui_ob_selectable_skill_index_1", 0);
    self setclientomnvar("ui_ob_selectable_skill_index_2", 0);
    self setclientomnvar("ui_ob_selectable_skill_index_3", 0);
  }
}

function private function_b9a55e2db124cd33(params) {
  if(ob_skill_select::function_184eb6a2bf8dfc06()) {
    ob_skill_select::function_5f1a80de4407a33d();
    self setclientomnvar("ui_ob_skill_reward_reason", 0);
    self setclientomnvar("ui_ob_selectable_skill_index_1", 0);
    self setclientomnvar("ui_ob_selectable_skill_index_2", 0);
  }
}

function private function_71ca51d52380208a(params) {
  if(!params.revivespawn) {
    self.var_3ec847b9b5bb1abb = 0;
    self.var_fe6f091fe36c6136 = 0;
    self.skilltracks = [];
  }

  if(isDefined(self.loadoutSkillTracks)) {
    self.skilltracks = self.loadoutSkillTracks;
  }

  if(!getdvarint(@ "hash_a7e5296c23bdcbb4", !getmatchrulesdata("commonOption", "powerTiersEnabled"))) {
    self endon(#"disconnect");

    while(!isDefined(self.powertier)) {
      waitframe();
    }

    if(!isDefined(self.var_37fab1707f1681e8)) {
      function_d7674fd8579fbcb8(self.powertier);
    }

    self setclientomnvar("ui_ob_skill_upgrade_type", 1);

    if(self.var_4971bba44f275df) {
      switch (self.var_4971bba44f275df) {
        case #"hash_3c6a2be723070e29":
          self setclientomnvar("ui_ob_skill_upgrade_type", 3);
          break;
        case #"hash_f89a366fb7e1d999":
          self setclientomnvar("ui_ob_skill_upgrade_type", 0);
          break;
      }
    }
  }
}

function private function_2a7f96ce8d50c38f(params) {
  if(!params.player || !params.skillref || !isDefined(params.skilllevel)) {
    return;
  }

  player = params.player;
  skillref = params.skillref;
  skilllevel = params.skilllevel;
  var_cc8f9a53a9ec507f = params.var_cc8f9a53a9ec507f ?? 0;
  waittillframeend();

  if(utility::callsharedfunc(#"skills", #"hash_7839ce6cac4cb514", skillref, skilllevel) == #"end_game" || utility::callsharedfunc(#"skills", #"hash_7839ce6cac4cb514", skillref, skilllevel) == #"nightmare") {
    var_6fca051780aa6ad1 = level.var_858d230de58cc743;

    if(var_6fca051780aa6ad1) {
      var_637b95f1b52fb538 = getscriptbundle(var_6fca051780aa6ad1.var_e59f229d9bf9be39);
      var_637b95f1b52fb538.ref = var_6fca051780aa6ad1.var_e59f229d9bf9be39;
      var_637b95f1b52fb538.isspecial = 1;
      player.skilltracks[var_637b95f1b52fb538.lootid] = var_637b95f1b52fb538;
    }
  }

  var_40f8bfdccfee51bf = level.var_5ff959d4abc65644[skillref][skilllevel];

  if(!var_cc8f9a53a9ec507f) {
    switch (skillref) {
      case #"armor_upgrade":
      case #"health_upgrade":
      case #"move_speed_upgrade":
        if(level.var_858d230de58cc743.var_9dd001c13ad03813) {
          player thread function_49ef4fbfc5ead2c(2, level.var_5ff959d4abc65644[skillref][skilllevel].index + 1);
        }

        break;
      case #"damage_upgrade":
        if(level.var_858d230de58cc743.var_585583c11017b0fd) {
          player thread function_49ef4fbfc5ead2c(1, level.var_5ff959d4abc65644[skillref][skilllevel].index + 1, skilllevel + 1);
        }

        break;
    }
  }

  var_9eb5d60136de1c65 = level.var_858d230de58cc743.var_89b06cbde19c889e ?? 7;

  if(var_40f8bfdccfee51bf.var_6040d5f43ca7a49a) {
    if(skilllevel == player.var_3ec847b9b5bb1abb) {
      player.var_fe6f091fe36c6136++;
    }

    if(player.var_fe6f091fe36c6136 >= var_9eb5d60136de1c65) {
      player.var_3ec847b9b5bb1abb++;
      player.var_fe6f091fe36c6136 = 0;
    }
  }
}

function private function_315ca51712e9e354() {
  var_61049c84782d521b = 1;

  if(self.var_dca458d5323eaa16) {
    foreach(skillref, skilllevel in self.var_dca458d5323eaa16) {
      if(utility::callsharedfunc(#"skills", #"hash_7839ce6cac4cb514", skillref, skilllevel) != #"end_game" && utility::callsharedfunc(#"skills", #"hash_7839ce6cac4cb514", skillref, skilllevel) != #"nightmare" && utility::callsharedfunc(#"skills", #"hash_7839ce6cac4cb514", skillref, skilllevel) != #"ability") {
        var_61049c84782d521b += skilllevel + 1;
      }
    }
  } else if(self.loadoutSkills) {
    foreach(var_68ffb124ecf20c1c in self.loadoutSkills) {
      bundle = getscriptbundlefieldvalues(var_68ffb124ecf20c1c, [#"skilllevel", #"skillCategory"]);

      if(isDefined(bundle.skilllevel) && bundle.skillcategory != #"end_game" && bundle.skillcategory != #"nightmare" && bundle.skillcategory != #"ability") {
        var_61049c84782d521b += bundle.skilllevel + 1;
      }
    }
  }

  return var_61049c84782d521b;
}

function private function_23409423a9b51e0a() {
  utility::callsharedfunc(#"hint", #"add_simple", "hint_skills_use", &"sat_ob/hint_skills_use", 10, undefined, undefined, undefined, undefined, 0);
}

function private function_6af4ae67e2db2ea6(validplayers, var_3fce18cde0e8b5a0) {
  if(var_3fce18cde0e8b5a0) {
    return;
  }

  if(isautopilot(self)) {
    self notify(#"hash_ecda19d4dee34737");
  }

  foreach(player in validplayers) {
    if(getdvarint(@ "hash_7d59269051759e99", 1)) {
      player thread function_23409423a9b51e0a();
    }

    if(getdvarint(@ "hash_7d59269051759e99", 1)) {
      player utility::callsharedfunc(#"hint", #"close", "hint_skills_use", 1);
    }

    var_64a78aa9b96cf074 = self.var_4971bba44f275df == "CORE_UPGRADE" ? level.var_858d230de58cc743.var_edbeb4ea6310eacd : level.var_858d230de58cc743.var_cb94ecdeeec42c5e;

    if(var_64a78aa9b96cf074) {
      player playsoundtoplayer(var_64a78aa9b96cf074, player);
    }

    player function_c5ba63908b9bcaa7();
  }
}

function private function_5d67d292f2c4697(powertier) {
  rule = level.var_4281aa3f0598bb1a["AT"][powertier];
  var_5f9ddbb27b1ddd36 = !isDefined(rule.var_b3b708bfeab41332) || self.var_ed1c1b178bc1175b >= rule.var_b3b708bfeab41332;
  var_8bcc1968343d1daa = !isDefined(rule.var_104780e73f6503de) || self.skilltracks.size == rule.var_104780e73f6503de;

  if(rule && var_5f9ddbb27b1ddd36 && var_8bcc1968343d1daa) {
    return rule;
  }

  foreach(rule in level.var_4281aa3f0598bb1a["EVERY"]) {
    var_5f9ddbb27b1ddd36 = !isDefined(rule.var_b3b708bfeab41332) || self.var_ed1c1b178bc1175b >= rule.var_b3b708bfeab41332;

    if(!var_5f9ddbb27b1ddd36) {
      continue;
    }

    var_8bcc1968343d1daa = !isDefined(rule.var_104780e73f6503de) || self.skilltracks.size == rule.var_104780e73f6503de;

    if(!var_8bcc1968343d1daa) {
      continue;
    }

    if(powertier == rule.var_1d3ea4dae36a3fd0 || powertier > rule.var_1d3ea4dae36a3fd0 && (powertier - rule.var_1d3ea4dae36a3fd0) % rule.var_357fcbfb5c1b355f == 0) {
      return rule;
    }
  }

  foreach(rule in level.var_4281aa3f0598bb1a["ABOVE"]) {
    var_5f9ddbb27b1ddd36 = !isDefined(rule.var_b3b708bfeab41332) || self.var_ed1c1b178bc1175b >= rule.var_b3b708bfeab41332;

    if(!var_5f9ddbb27b1ddd36) {
      continue;
    }

    var_8bcc1968343d1daa = !isDefined(rule.var_104780e73f6503de) || self.skilltracks.size == rule.var_104780e73f6503de;

    if(!var_8bcc1968343d1daa) {
      continue;
    }

    if(powertier > rule.var_357fcbfb5c1b355f) {
      return rule;
    }
  }
}

function private function_c5ba63908b9bcaa7() {
  var_2a1677bd8ea533f9 = gettime();
  self endon(#"death_or_disconnect");
  self endon(#"hash_13bddce4e64956bf");
  logstring("[OB_SKILLS] Showing skill selections [" + (self.var_37fab1707f1681e8[0].lootid ?? 0) + "] and [" + (self.var_37fab1707f1681e8[1].lootid ?? 0) + "] to player [" + (self.name ?? "") + "]");
  var_6fca051780aa6ad1 = level.var_858d230de58cc743;

  if(var_6fca051780aa6ad1.var_fe8c5e1fb6b3032b && self.var_37fab1707f1681e8[0].skillref == #"damage_upgrade") {
    var_ee9dd6c37c4bb99b = 0;

    if(level.var_858d230de58cc743.var_37fb8867a336b4b8) {
      self playsoundtoplayer(level.var_858d230de58cc743.var_37fb8867a336b4b8, self);
    }
  } else {
    if(!self.var_37fab1707f1681e8[0] && !self.var_37fab1707f1681e8[1]) {
      function_d7674fd8579fbcb8(self.powertier);

      if(!self.var_37fab1707f1681e8[0] && !self.var_37fab1707f1681e8[1]) {
        return 0;
      }
    }

    var_ee9dd6c37c4bb99b = function_f9520204c29a34d8();

    if(!self) {
      return;
    }

    if(!isDefined(var_ee9dd6c37c4bb99b)) {
      self.var_6c41ce781dd1b407 = 1;
      return 0;
    }
  }

  if(!self.var_37fab1707f1681e8[var_ee9dd6c37c4bb99b]) {
    var_ee9dd6c37c4bb99b = !var_ee9dd6c37c4bb99b;
  }

  var_f916a5e9f77dd0ba = self.var_37fab1707f1681e8[0];
  var_7d10ecea58bfbce0 = self.var_37fab1707f1681e8[1];
  var_1422241c481ccc9c = self.var_37fab1707f1681e8[var_ee9dd6c37c4bb99b];

  if(self.var_bebfa3d6ed66382e) {
    var_7c3fd989c22cef86 = self.var_bebfa3d6ed66382e[var_ee9dd6c37c4bb99b];

    if(!isDefined(self.var_b69f1a7fa1467663)) {
      self.var_b69f1a7fa1467663 = [];
    }

    if(self.var_bebfa3d6ed66382e[0].lootid) {
      self.var_b69f1a7fa1467663[self.var_bebfa3d6ed66382e[0].lootid] = 1;
    }

    if(self.var_bebfa3d6ed66382e[1].lootid) {
      self.var_b69f1a7fa1467663[self.var_bebfa3d6ed66382e[1].lootid] = 1;
    }
  }

  waitframe();

  if(var_ee9dd6c37c4bb99b == -1) {
    return 0;
  }

  logstring("[OB_SKILLS] Player [" + (self.name ?? "") + "] selected skill [" + (self.var_37fab1707f1681e8[var_ee9dd6c37c4bb99b].lootid ?? 0) + "]");

  if(self.var_37fab1707f1681e8[var_ee9dd6c37c4bb99b]) {
    var_abbd983ebcd58640 = level.var_858d230de58cc743.var_b3bce724f6c59480 ?? 1;
    self.var_1a158b8a4f9dd2a6[self.var_37fab1707f1681e8[var_ee9dd6c37c4bb99b].skillref] = var_abbd983ebcd58640;
  }

  var_1e7729977d160441 = 1;

  if(var_ee9dd6c37c4bb99b) {
    var_1e7729977d160441 = 0;
  }

  if(self.var_37fab1707f1681e8[var_1e7729977d160441]) {
    var_39c8f17e8e25156c = level.var_858d230de58cc743.var_cdf13a972110ce94 ?? 1;
    self.var_1a158b8a4f9dd2a6[self.var_37fab1707f1681e8[var_1e7729977d160441].skillref] = var_39c8f17e8e25156c;
  }

  if(isDefined(self.var_dca458d5323eaa16[var_1422241c481ccc9c.skillref])) {
    utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", var_1422241c481ccc9c.skillref);
    waitframe();
  }

  success = utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", var_1422241c481ccc9c.skillref, var_1422241c481ccc9c.skilllevel);

  if(success) {
    if(var_7c3fd989c22cef86) {
      self.skilltracks[var_7c3fd989c22cef86.lootid] = var_7c3fd989c22cef86;
      self.pers["mostRecentSkillTrackLootID"] = var_7c3fd989c22cef86.lootid;
    }

    self.var_37fab1707f1681e8 = undefined;
    self.var_bebfa3d6ed66382e = undefined;
    function_d7674fd8579fbcb8(self.powertier + 1);
  }

  self setclientomnvar("ui_ob_selectable_skill_index_1", 0);
  self setclientomnvar("ui_ob_selectable_skill_index_2", 0);

  if(self.var_4971bba44f275df) {
    switch (self.var_4971bba44f275df) {
      case #"hash_3c6a2be723070e29":
        self setclientomnvar("ui_ob_skill_upgrade_type", 3);
        break;
      case #"hash_f89a366fb7e1d999":
        self setclientomnvar("ui_ob_skill_upgrade_type", 0);
        break;
      default:
        self setclientomnvar("ui_ob_skill_upgrade_type", 1);
        break;
    }
  } else {
    self setclientomnvar("ui_ob_skill_upgrade_type", 1);
  }

  function_56b5d621c0401c57(var_2a1677bd8ea533f9, var_1422241c481ccc9c, var_f916a5e9f77dd0ba, var_7d10ecea58bfbce0);
  return 1;
}

function private function_56b5d621c0401c57(var_2a1677bd8ea533f9, var_1422241c481ccc9c, var_f916a5e9f77dd0ba, var_7d10ecea58bfbce0) {
  player = self;
  eventparams = [];
  eventparams[eventparams.size] = "level_up_ts";
  eventparams[eventparams.size] = var_2a1677bd8ea533f9 ?? -1;
  eventparams[eventparams.size] = "skill_selection_ts";
  eventparams[eventparams.size] = gettime() ?? -1;
  eventparams[eventparams.size] = "initial_level";
  eventparams[eventparams.size] = self.powertier ?? -1;
  eventparams[eventparams.size] = "end_level";
  eventparams[eventparams.size] = self.powertier + (1 ?? -1);
  eventparams[eventparams.size] = "skill_choice_one";
  eventparams[eventparams.size] = var_f916a5e9f77dd0ba.skillref ?? #"";
  eventparams[eventparams.size] = "skill_choice_one_track";
  eventparams[eventparams.size] = var_f916a5e9f77dd0ba.skillcategory ?? "";
  eventparams[eventparams.size] = "skill_choice_one_rarity";
  eventparams[eventparams.size] = var_f916a5e9f77dd0ba.rarity ?? "";
  eventparams[eventparams.size] = "skill_choice_one_level";
  eventparams[eventparams.size] = var_f916a5e9f77dd0ba.skilllevel ?? -1;
  eventparams[eventparams.size] = "skill_choice_one_max_level";
  eventparams[eventparams.size] = var_f916a5e9f77dd0ba.maxSkillLevel ?? -1;
  eventparams[eventparams.size] = "skill_choice_two";
  eventparams[eventparams.size] = var_7d10ecea58bfbce0.skillref ?? #"";
  eventparams[eventparams.size] = "skill_choice_two_track";
  eventparams[eventparams.size] = var_7d10ecea58bfbce0.skillcategory ?? "";
  eventparams[eventparams.size] = "skill_choice_two_rarity";
  eventparams[eventparams.size] = var_7d10ecea58bfbce0.rarity ?? "";
  eventparams[eventparams.size] = "skill_choice_two_level";
  eventparams[eventparams.size] = var_7d10ecea58bfbce0.skilllevel ?? -1;
  eventparams[eventparams.size] = "skill_choice_two_max_level";
  eventparams[eventparams.size] = var_7d10ecea58bfbce0.maxSkillLevel ?? -1;
  eventparams[eventparams.size] = "chosen_skill";
  eventparams[eventparams.size] = var_1422241c481ccc9c.skillref ?? #"";
  eventparams[eventparams.size] = "playlist_name";
  eventparams[eventparams.size] = getplaylistname() ?? "";
  player dlog_recordplayerevent("dlog_event_ob_player_skill_gained", eventparams);
}

function private function_36694afff35a3927(skill, var_e0aff8dcfb71c26c, forceupdate) {
  var_9a9be88b4df858d = [];
  var_9a9be88b4df858d[#"level_up"] = 1;
  var_9a9be88b4df858d[#"contract"] = 2;

  if(!self.shouldshowsplash) {
    self.shouldshowsplash = 0;
  }

  if(var_9a9be88b4df858d[skill.rewardreason]) {
    var_b86bb73c5211b404 = var_9a9be88b4df858d[skill.rewardreason];
  } else {
    var_b86bb73c5211b404 = 0;
  }

  if(!skill.var_a01db2ddad5f20a) {
    skill.var_a01db2ddad5f20a = 0;
  }

  if(!skill.rewardtier) {
    skill.rewardtier = 0;
  }

  if(var_e0aff8dcfb71c26c) {
    if(self.shouldshowsplash == 0) {
      self.shouldshowsplash++;
      return;
    }

    self.shouldshowsplash--;
  }
}

function private function_f9520204c29a34d8() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_13bddce4e64956bf");

  while(!val::get("allow_skill_select") || self iswingsuitdeployed() || self isvehicleactive()) {
    wait 1;
  }

  if(self.var_37fab1707f1681e8[0]) {
    self setclientomnvar("ui_ob_selectable_skill_index_1", self.var_37fab1707f1681e8[0].index + 1);
  }

  if(self.var_37fab1707f1681e8[1]) {
    self setclientomnvar("ui_ob_selectable_skill_index_2", self.var_37fab1707f1681e8[1].index + 1);
  }

  self setclientomnvar("ui_ob_skill_reward_reason", 1);
  utility::waittill_notify_or_timeout("ob_skill_select_intro_complete", 1.2);

  while(!val::get("allow_skill_select") || self iswingsuitdeployed() || self isvehicleactive()) {
    wait 1;
  }

  ob_skill_select::function_8290b1293f4ac661();
  var_332268be8a7aa5cd = self.var_4971bba44f275df == "CORE_UPGRADE" ? level.var_858d230de58cc743.var_a8165267d9e1d0c2 : level.var_858d230de58cc743.var_fd9981ece1b9e68f;

  if(var_332268be8a7aa5cd) {
    self playsoundtoplayer(var_332268be8a7aa5cd, self);
  }

  thread function_14b84b7a756da45();
  var_ee9dd6c37c4bb99b = utility::waittill_any_return("SkillSelectLeft", "SkillSelectRight", "allow_skill_select");
  ob_skill_select::function_5f1a80de4407a33d();

  if(!self) {
    return;
  }

  self setclientomnvar("ui_ob_skill_reward_reason", 0);

  if(var_ee9dd6c37c4bb99b != "allow_skill_select") {
    return (var_ee9dd6c37c4bb99b == "SkillSelectLeft" ? 0 : 1);
  }
}

function private function_a463aa654aa04df(params) {
  self notify(#"ob_skill_select_intro_complete");
}

function private function_14b84b7a756da45() {
  self endon(#"death_or_disconnect");
  var_45a37781b03ac7f = self.var_4971bba44f275df == "CORE_UPGRADE" ? level.var_858d230de58cc743.var_1765a49615297b82 : level.var_858d230de58cc743.var_4a0f1eec6d4c7f93;
  var_350eb222d79f2014 = self.var_4971bba44f275df == "CORE_UPGRADE" ? level.var_858d230de58cc743.var_367c7016d490277 : level.var_858d230de58cc743.var_a61e6763dec42c58;

  if(!var_45a37781b03ac7f || !var_350eb222d79f2014) {
    return;
  }

  self.var_ee9dd6c37c4bb99b = utility::waittill_any_return("SkillSelectLeftSFX", "SkillSelectRightSFX");

  if(self.var_ee9dd6c37c4bb99b == "SkillSelectLeftSFX") {
    self playsoundtoplayer(var_45a37781b03ac7f, self);
    return;
  }

  self playsoundtoplayer(var_350eb222d79f2014, self);
}

function private function_d7674fd8579fbcb8(powertier) {
  var_acecf1de8ec2250a = self.var_ed1c1b178bc1175b < 3 ? 61 : 77;

  if(powertier >= var_acecf1de8ec2250a) {
    return;
  }

  if(self.var_6e6abd7fa4d7b630) {
    function_d0f05ba56cd59072(self.var_6e6abd7fa4d7b630);
    self.var_6e6abd7fa4d7b630 = undefined;
  }

  if(!self.var_37fab1707f1681e8 || self.var_37fab1707f1681e8.size < 1) {
    var_31f73ed4015fc20d = function_5d67d292f2c4697(powertier);

    if(var_31f73ed4015fc20d) {
      function_d0f05ba56cd59072(var_31f73ed4015fc20d.skillchoice);

      if(!self.var_37fab1707f1681e8 || self.var_37fab1707f1681e8.size < 1) {
        function_d0f05ba56cd59072(var_31f73ed4015fc20d.var_cd884d4fa8fa3e72);
      }
    }
  }

  if(!self.var_37fab1707f1681e8 || self.var_37fab1707f1681e8.size < 1) {
    self.var_832e4f138f18c200 = self.var_4971bba44f275df;
    self.var_4971bba44f275df = "SKILL";
    self.var_37fab1707f1681e8 = self.var_37fab1707f1681e8 ?? [];
    var_f8bdfd2e38f5b96e = function_bdf3d0dbb887649b();
    self.var_37fab1707f1681e8 = function_c01f39e8bab4ca61(var_f8bdfd2e38f5b96e[0], var_f8bdfd2e38f5b96e[1]);
  }

  assert(isDefined(self.var_37fab1707f1681e8[0]) || isDefined(self.var_37fab1707f1681e8[1]), "<dev string:x65>" + powertier + "<dev string:x8e>");
}

function private function_d0f05ba56cd59072(var_31f73ed4015fc20d) {
  switch (var_31f73ed4015fc20d) {
    case #"hash_f89a366fb7e1d999":
      var_23308e473685170b = self.skilltracks.size ?? 0;
      Tracks = self.var_7abd0979037af008.size ? self.var_7abd0979037af008 : arrayrandomize(level.skilltracklist);
      var_37fab1707f1681e8 = [];
      var_bebfa3d6ed66382e = [];

      foreach(track in Tracks) {
        if(self.var_b69f1a7fa1467663[track.lootid]) {
          continue;
        }

        if(istrue(track.isspecial)) {
          continue;
        }

        if(getdvarint(hashcat(@ "hash_9a65e084422541cb", track.lootid), 0)) {
          continue;
        }

        if(self.skilltracks[track.lootid]) {
          continue;
        }

        if(self.var_cb09b499c93849b2[track.lootid]) {
          logstring("[OB_SKILLS] Player [" + (self.name ?? "") + "] Skilltrack Selection: Skilltrack [" + track.ref + "] is disabled for the player");
          continue;
        }

        var_c4367d558c2a2c33 = function_8b36c29974ecb1e5(track);

        if(var_c4367d558c2a2c33) {
          if(var_23308e473685170b == 0 && istrue(track.var_d37e61d21c0a2c77)) {
            var_37fab1707f1681e8[0] = var_c4367d558c2a2c33;
            var_bebfa3d6ed66382e[0] = track;
            continue;
          }

          var_37fab1707f1681e8[var_37fab1707f1681e8.size] = var_c4367d558c2a2c33;
          var_bebfa3d6ed66382e[var_bebfa3d6ed66382e.size] = track;
        }
      }

      self.var_37fab1707f1681e8 = var_37fab1707f1681e8;
      self.var_bebfa3d6ed66382e = var_bebfa3d6ed66382e;

      if(!var_37fab1707f1681e8[0] || !var_37fab1707f1681e8[1]) {
        assertmsg("<dev string:x90>");
        function_431d3558224bad53();
      }

      self.var_832e4f138f18c200 = self.var_4971bba44f275df;
      self.var_4971bba44f275df = "NEW_TRACK";
      return;
    case #"hash_49ba77d7d34edcbc":
      var_6fca051780aa6ad1 = level.var_858d230de58cc743;

      if(var_6fca051780aa6ad1) {
        var_4e18ee5e7c3b2610 = getscriptbundle(var_6fca051780aa6ad1.var_4e18ee5e7c3b2610);
        function_2389826c2ba9a43c(var_4e18ee5e7c3b2610, 0);
      }

      self.var_832e4f138f18c200 = self.var_4971bba44f275df;
      self.var_4971bba44f275df = "CORE_UPGRADE";
      return;
    case #"hash_bc40f2488f923f8f":
      var_6fca051780aa6ad1 = level.var_858d230de58cc743;

      if(var_6fca051780aa6ad1) {
        var_11ecb72c7a1353cf = getscriptbundle(var_6fca051780aa6ad1.var_4e18ee5e7c3b2610);
        function_2389826c2ba9a43c(var_11ecb72c7a1353cf, 1);
      }

      self.var_832e4f138f18c200 = self.var_4971bba44f275df;
      self.var_4971bba44f275df = "CORE_UPGRADE";
      return;
  }
}

function private function_431d3558224bad53() {
  Tracks = arrayrandomize(level.skilltracklist);
  var_37fab1707f1681e8 = [];
  var_bebfa3d6ed66382e = [];

  if(!isDefined(self.var_b69f1a7fa1467663)) {
    self.var_b69f1a7fa1467663 = [];
  }

  foreach(track in Tracks) {
    if(self.var_b69f1a7fa1467663[track.lootid]) {
      logstring("[OB_SKILLS] Player [" + (self.name ?? "") + "] Skilltrack Selection: Skilltrack [" + track.ref + "] was already shown");
    }

    if(track.isspecial) {
      logstring("[OB_SKILLS] Player [" + (self.name ?? "") + "] Skilltrack Selection: Skilltrack [" + track.ref + "] is special");
      continue;
    }

    if(getdvarint(hashcat(@ "hash_9a65e084422541cb", track.lootid), 0)) {
      logstring("[OB_SKILLS] Player [" + (self.name ?? "") + "] Skilltrack Selection: Skilltrack [" + track.ref + "] is disabled");
      continue;
    }

    if(self.skilltracks[track.lootid]) {
      logstring("[OB_SKILLS] Player [" + (self.name ?? "") + "] Skilltrack Selection: Skilltrack [" + track.ref + "] is already owned");
      continue;
    }

    if(self.var_cb09b499c93849b2[track.lootid]) {
      logstring("[OB_SKILLS] Player [" + (self.name ?? "") + "] Skilltrack Selection: Skilltrack [" + track.ref + "] is disabled for the player");
      continue;
    }

    var_c4367d558c2a2c33 = function_8b36c29974ecb1e5(track);

    if(var_c4367d558c2a2c33) {
      var_37fab1707f1681e8[var_37fab1707f1681e8.size] = var_c4367d558c2a2c33;
      var_bebfa3d6ed66382e[var_bebfa3d6ed66382e.size] = track;
    }
  }

  self.var_37fab1707f1681e8 = var_37fab1707f1681e8;
  self.var_bebfa3d6ed66382e = var_bebfa3d6ed66382e;
}

function private function_55f0b722ffefbf76(skillref, skilllevel) {
  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];

  if(!skillbundle) {
    return false;
  }

  if(skillbundle.var_6040d5f43ca7a49a && skilllevel > self.var_3ec847b9b5bb1abb) {
    return false;
  }

  return true;
}

function private function_bdf3d0dbb887649b() {
  var_f8bdfd2e38f5b96e = [];
  var_b352b95918a87716 = [];

  foreach(skilltrack in self.skilltracks) {
    var_5ae489862927355f = function_1e9bbdf2ff12b4dd(skilltrack);
    oncooldown = 0;

    foreach(skill in skilltrack.skills) {
      if(skill.disabled) {
        continue;
      }

      if(self.var_1a158b8a4f9dd2a6[skill.skillref]) {
        oncooldown = 1;
        self.var_1a158b8a4f9dd2a6[skill.skillref]--;
      }

      skilllevel = function_e7aabc89ab530194(skill.skillref);

      if(skill.var_a641a158f82c38fe && var_5ae489862927355f != 3) {
        continue;
      }

      if(!level.var_5ff959d4abc65644[skill.skillref][skilllevel]) {
        continue;
      }

      skillbundle = level.var_5ff959d4abc65644[skill.skillref][skilllevel];

      if(skillbundle.disabled) {
        continue;
      }

      if(getdvarint(hashcat(@ "hash_15ef5d7f9a360a5a", skillbundle.lootid), 0)) {
        continue;
      }

      if(skillbundle.skillcategory == #"end_game" || skillbundle.skillcategory == #"nightmare") {
        continue;
      }

      if(skilllevel > var_5ae489862927355f || oncooldown) {
        var_cc886abc35dc7f56 = spawnStruct();
        var_cc886abc35dc7f56.skill = skill;
        var_cc886abc35dc7f56.skilllevel = skilllevel;
        var_b352b95918a87716[var_b352b95918a87716.size] = var_cc886abc35dc7f56;
      } else {
        var_cc886abc35dc7f56 = spawnStruct();
        var_cc886abc35dc7f56.skill = skill;
        var_cc886abc35dc7f56.skilllevel = skilllevel;
        var_f8bdfd2e38f5b96e[var_f8bdfd2e38f5b96e.size] = var_cc886abc35dc7f56;
      }

      oncooldown = 0;
    }
  }

  var_f8bdfd2e38f5b96e = arrayrandomize(var_f8bdfd2e38f5b96e);
  return [var_f8bdfd2e38f5b96e, var_b352b95918a87716];
}

function private function_1e9bbdf2ff12b4dd(skilltrack) {
  var_74aee428cb08847c = [];
  var_74aee428cb08847c[0] = 0;
  var_74aee428cb08847c[1] = 0;
  var_74aee428cb08847c[2] = 0;
  var_f8440dd185c5a9ef = 1;
  var_999e4f6cedae3b46 = getdvarint(@ "hash_8515c0834d473502", level.var_858d230de58cc743.var_999e4f6cedae3b46 ?? 4);
  var_983b23f0da063ba8 = getdvarint(@ "hash_ea627e12e276295c", level.var_858d230de58cc743.var_983b23f0da063ba8 ?? 4);

  foreach(skill in skilltrack.skills) {
    if(isDefined(self.var_dca458d5323eaa16[skill.skillref])) {
      var_74aee428cb08847c[self.var_dca458d5323eaa16[skill.skillref]]++;
    }

    if(!skill.var_a641a158f82c38fe && (!self.var_dca458d5323eaa16[skill.skillref] || self.var_dca458d5323eaa16[skill.skillref] < 2)) {
      var_f8440dd185c5a9ef = 0;
    }
  }

  if(var_f8440dd185c5a9ef) {
    return 3;
  }

  if(var_74aee428cb08847c[1] + var_74aee428cb08847c[2] >= var_983b23f0da063ba8) {
    return 2;
  }

  if(var_74aee428cb08847c[0] + var_74aee428cb08847c[1] + var_74aee428cb08847c[2] >= var_999e4f6cedae3b46) {
    return 1;
  }

  return 0;
}

function private function_c01f39e8bab4ca61(var_f8bdfd2e38f5b96e, var_b352b95918a87716) {
  if(!isarray(var_f8bdfd2e38f5b96e)) {
    assert(0);
    return [];
  }

  var_5aeed3dd691bc64b = level.var_5ff959d4abc65644[var_f8bdfd2e38f5b96e[0].skill.skillref][var_f8bdfd2e38f5b96e[0].skilllevel];
  var_5aeed4dd691bc87e = level.var_5ff959d4abc65644[var_f8bdfd2e38f5b96e[1].skill.skillref][var_f8bdfd2e38f5b96e[1].skilllevel];

  if(!var_5aeed3dd691bc64b || !var_5aeed4dd691bc87e) {
    var_67d6050176dd3fed = function_1f81ff37f6c05b9d(var_b352b95918a87716);
    var_8b659c1ab0670fc8 = 0;

    if(!var_5aeed3dd691bc64b && var_67d6050176dd3fed) {
      var_5aeed3dd691bc64b = level.var_5ff959d4abc65644[var_67d6050176dd3fed[var_8b659c1ab0670fc8].skill.skillref][var_67d6050176dd3fed[var_8b659c1ab0670fc8].skilllevel];
      var_8b659c1ab0670fc8++;
    }

    if(!var_5aeed4dd691bc87e && var_67d6050176dd3fed) {
      var_5aeed4dd691bc87e = level.var_5ff959d4abc65644[var_67d6050176dd3fed[var_8b659c1ab0670fc8].skill.skillref][var_67d6050176dd3fed[var_8b659c1ab0670fc8].skilllevel];
    }
  }

  return [var_5aeed3dd691bc64b, var_5aeed4dd691bc87e];
}

function private function_1f81ff37f6c05b9d(var_b352b95918a87716) {
  skills = [];

  for(skilllevel = 0; skilllevel < 3; skilllevel++) {
    skills[skilllevel] = [];

    for(cooldown = 0; cooldown < 5; cooldown++) {
      skills[skilllevel][cooldown] = [];
    }
  }

  foreach(skill in var_b352b95918a87716) {
    var_7c9b1c214b667132 = self.var_1a158b8a4f9dd2a6[skill.skillref] ?? 0;
    skilllevel = skill.skilllevel;
    skills[skilllevel][var_7c9b1c214b667132][skills[skilllevel][var_7c9b1c214b667132].size] = skill;
  }

  var_5aeed3dd691bc64b = undefined;
  var_5aeed4dd691bc87e = undefined;

  for(skilllevel = 0; skilllevel < 3; skilllevel++) {
    var_ca6d055ebf037681 = skills[skilllevel];

    for(cooldown = 0; cooldown < 5; cooldown++) {
      var_5ea1a345177a8a04 = var_ca6d055ebf037681[cooldown];

      foreach(skill in var_5ea1a345177a8a04) {
        if(skill) {
          if(!var_5aeed3dd691bc64b) {
            var_5aeed3dd691bc64b = skill;
          } else {
            var_5aeed4dd691bc87e = skill;
          }

          if(var_5aeed3dd691bc64b && var_5aeed4dd691bc87e) {
            return [var_5aeed3dd691bc64b, var_5aeed4dd691bc87e];
          }
        }
      }
    }
  }

  return [var_5aeed3dd691bc64b, var_5aeed4dd691bc87e];
}

function private function_8b36c29974ecb1e5(skilltrack) {
  foreach(skill in skilltrack.skills) {
    if(skill.var_361cdcaa190a34e3) {
      return level.var_5ff959d4abc65644[skill.skillref][0];
    }
  }
}

function private function_1a9aeccf421f3b55(skilltrack) {
  if(!self.var_dca458d5323eaa16) {
    return false;
  }

  foreach(skill in skilltrack.skills) {
    if(!skill.var_a641a158f82c38fe && (!self.var_dca458d5323eaa16[skill.skillref] || self.var_dca458d5323eaa16[skill.skillref] < 2)) {
      return false;
    }
  }

  return true;
}

function private function_2389826c2ba9a43c(track, var_724373ee50501687) {
  var_f36a6a2717cd987c = "";
  var_f36a6d2717cd9f15 = "";
  var_a5c28ab68469597b = 10;
  var_a5c28bb684695bae = 10;
  var_7040e1db02238e4c = 1;
  var_f3f3b985f0419a73 = [];
  var_fb85e0e05f7ec0f7 = arrayrandomize(track.skills);

  foreach(skill in var_fb85e0e05f7ec0f7) {
    upgraderef = skill.skillref;
    upgradelevel = function_e7aabc89ab530194(upgraderef);

    if(upgradelevel > 0) {
      var_7040e1db02238e4c = 0;
    }

    if(upgradelevel > var_a5c28ab68469597b && upgradelevel > var_a5c28bb684695bae) {
      continue;
    }

    if(!function_55f0b722ffefbf76(upgraderef, upgradelevel)) {
      continue;
    }

    if(var_724373ee50501687 != istrue(skill.var_a641a158f82c38fe)) {
      continue;
    }

    if(skill.var_361cdcaa190a34e3) {
      if(level.var_5ff959d4abc65644[upgraderef]) {
        var_f3f3b985f0419a73[var_f3f3b985f0419a73.size] = level.var_5ff959d4abc65644[upgraderef][upgradelevel];
      }
    }

    if(var_a5c28ab68469597b >= var_a5c28bb684695bae) {
      var_f36a6a2717cd987c = upgraderef;
      var_a5c28ab68469597b = upgradelevel;
      continue;
    }

    var_f36a6d2717cd9f15 = upgraderef;
    var_a5c28bb684695bae = upgradelevel;
  }

  if(var_7040e1db02238e4c) {
    self.var_37fab1707f1681e8 = var_f3f3b985f0419a73;
  }

  if(level.var_5ff959d4abc65644[var_f36a6a2717cd987c]) {
    var_5aeed3dd691bc64b = level.var_5ff959d4abc65644[var_f36a6a2717cd987c][var_a5c28ab68469597b];
  }

  if(level.var_5ff959d4abc65644[var_f36a6d2717cd9f15]) {
    var_5aeed4dd691bc87e = level.var_5ff959d4abc65644[var_f36a6d2717cd9f15][var_a5c28bb684695bae];
  }

  self.var_37fab1707f1681e8 = [var_5aeed3dd691bc64b, var_5aeed4dd691bc87e];
}

function private function_e7aabc89ab530194(skillref) {
  upgradelevel = 0;

  if(self.var_dca458d5323eaa16 && isDefined(self.var_dca458d5323eaa16[skillref])) {
    upgradelevel = self.var_dca458d5323eaa16[skillref] + 1;
  }

  return upgradelevel;
}

function private function_24fb774f373e4713() {
  self endon(#"death_or_disconnect");
  var_631574f297e4a5e5 = 0;

  while(self.var_33d186df2677b56f[var_631574f297e4a5e5]) {
    nextsplash = self.var_33d186df2677b56f[var_631574f297e4a5e5];
    function_1323d25aa379ead1(nextsplash.var_776a745bfc69a995, nextsplash.splashindex, nextsplash.skilllevel);
    var_631574f297e4a5e5++;
    waitframe();
  }

  self.var_33d186df2677b56f = undefined;
  self.var_94f813c2f06c5b75 = undefined;
}

function private function_49ef4fbfc5ead2c(var_776a745bfc69a995, splashindex, skilllevel) {
  newsplash = spawnStruct();
  newsplash.var_776a745bfc69a995 = var_776a745bfc69a995 ?? 0;
  newsplash.splashindex = splashindex ?? 0;
  newsplash.skilllevel = skilllevel ?? 0;

  if(!self.var_33d186df2677b56f) {
    self.var_33d186df2677b56f = [];
    self.var_94f813c2f06c5b75 = 0;
    self.var_33d186df2677b56f[self.var_94f813c2f06c5b75] = newsplash;
    self.var_94f813c2f06c5b75++;
    thread function_24fb774f373e4713();
    return;
  }

  self.var_33d186df2677b56f[self.var_94f813c2f06c5b75] = newsplash;
  self.var_94f813c2f06c5b75++;
}

function private function_1323d25aa379ead1(var_776a745bfc69a995, splashindex, skilllevel) {
  self endon(#"death_or_disconnect");
  self setclientomnvar("ui_ob_upgrade_splash_type", var_776a745bfc69a995);
  self setclientomnvar("ui_ob_upgrade_splash_asset_index", splashindex);
  self setclientomnvar("ui_ob_damage_skill_level", skilllevel);
  ob_upgrade_splash::function_53a940c51aeaf9ad();
  self waittill(#"upgradesplashhide");
  ob_upgrade_splash::function_e6f0b39659b32a01();

  while(ob_upgrade_splash::function_cd6e81ef1d26d86a()) {
    waitframe();
  }
}

function private function_23888ba187a6e4be(params) {
  assert(isPlayer(self));
  params = strtok(params, "#");
  startingpoint = int(params[0] ?? 0);
  var_fee255159982c44d = int(params[1] ?? 0);
  prestige = params[2];

  if(startingpoint <= 0) {
    return;
  }

  var_677db37a5f4f35a7 = level.var_bb86f77304f193c4.var_402e89fa59ab5eb8[startingpoint - 1];

  if(!isDefined(var_677db37a5f4f35a7)) {
    assertmsg("<dev string:xb8>" + startingpoint + "<dev string:xce>");
    return;
  }

  function_c46c6e25a71dd61a();
  self endon(#"hash_13bddce4e64956bf");
  var_4ac747f8c7814e07 = var_677db37a5f4f35a7.var_7506069a9d6f2ce ?? 0;

  if(isDefined(prestige)) {
    prestige = int(prestige);
    self.var_ed1c1b178bc1175b = prestige;
    utility::callsharedfunc(#"ob", #"hash_cc4e2bcf7e45b223");

    if(prestige > 2 && startingpoint >= 13) {
      var_4ac747f8c7814e07 = 77;
    }
  }

  for(i = 0; i < var_4ac747f8c7814e07; i++) {
    namespace_cfae64f3a0392b9e::function_72c580641320b75a({
      #points: self.var_9e88c99ba6c5a19e
    });
  }

  if(var_fee255159982c44d) {
    waitframe();
    currentweapon = self function_ca1904a5dd87fd53() ?? self getcurrentweapon();

    if(currentweapon.isalternate) {
      currentweapon = currentweapon getnoaltweapon();
    }

    utility::callsharedfunc(#"zombie", #"hash_e546039029657cd5", currentweapon, 5);
    common_item::function_61c2c0251e742ffd(%"hash_6746660b468e32bb", undefined, common_item::function_b5f9898fe07a29f9(self));
    var_772b6fa1fa6b086b = function_c11af7a197679429(%"hash_30c2993c80e9147c", prestige > 0 ? 2 : 1);
    var_66c0b4ed1f8ac764 = function_c11af7a197679429(%"hash_49cf80fc158cd603", prestige > 1 ? 2 : 1);
    itemnames = arraycombine(var_772b6fa1fa6b086b, var_66c0b4ed1f8ac764);

    foreach(itemname in itemnames) {
      itemref = getscriptbundlefieldvalue(itemname, #"ref");
      skillbundle = getscriptbundlefieldvalues(hashcat(%"skill:", itemref), [#"hash_8a8689a416ba2897", #"maxSkillLevel"]);

      if(skillbundle.skillref) {
        utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", skillbundle.skillref, skillbundle.maxSkillLevel, 1);
      }
    }

    return;
  }

  if(var_677db37a5f4f35a7.jailbreak) {
    common_item::function_61c2c0251e742ffd(var_677db37a5f4f35a7.jailbreak, undefined, common_item::function_b5f9898fe07a29f9(self));
  }
}

function function_b8fe304aea4f82b1(params, range) {
  self notify(#"hash_fc30abf17ecde422");
  self endon(#"hash_fc30abf17ecde422");
  assert(isPlayer(self));
  params = strtok(params, "#");
  startingpoint = int(params[0] ?? 0);
  var_fee255159982c44d = int(params[1] ?? 0);
  prestige = params[2];
  var_56af95c2bb8c7c4e = level.var_bb86f77304f193c4;
  var_4907115f242fa3f4 = 0;

  if(startingpoint <= 0) {
    return;
  }

  switch (range) {
    case 0:
      var_4907115f242fa3f4 = var_56af95c2bb8c7c4e.var_3764937357361866[startingpoint - 1];
      assert(var_4907115f242fa3f4, "<dev string:xe7>");
      break;
    case 1:
      var_4907115f242fa3f4 = var_56af95c2bb8c7c4e.var_8aee522e9d0a8d73[startingpoint - 1];
      assert(var_4907115f242fa3f4, "<dev string:x11a>");
      break;
    case 2:
      var_4907115f242fa3f4 = var_56af95c2bb8c7c4e.var_c358acd4b1426868[startingpoint - 1];
      assert(var_4907115f242fa3f4, "<dev string:x14b>");
      break;
    case 3:
      var_4907115f242fa3f4 = var_56af95c2bb8c7c4e.heavyloadouts[startingpoint - 1];
      assert(var_4907115f242fa3f4, "<dev string:x17d>");
      break;
  }

  if(isDefined(var_4907115f242fa3f4)) {
    function_c46c6e25a71dd61a();
    weapon = var_4907115f242fa3f4.weapon;

    if(weapon) {
      spawnoptions = common_item::function_b5f9898fe07a29f9(self);
      item = common_item::function_61c2c0251e742ffd(weapon, undefined, spawnoptions);
      common_item::function_2b5e2ff57d5f392(item, 0, 0);
    }

    var_923fd4a599a5a6a1 = var_4907115f242fa3f4.var_51a31e11c3f6b95a;

    if(var_923fd4a599a5a6a1) {
      var_25eeb74d40ac850 = getscriptbundle(var_923fd4a599a5a6a1);
      utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", var_25eeb74d40ac850.skillref, var_25eeb74d40ac850.skilllevel);
    }

    var_fc5d2ed6b9b1f01a = var_4907115f242fa3f4.var_7f056493a27459cb;

    if(var_fc5d2ed6b9b1f01a) {
      var_f2bea4b59e0a9d63 = getscriptbundle(var_fc5d2ed6b9b1f01a);
      utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", var_f2bea4b59e0a9d63.skillref, var_f2bea4b59e0a9d63.skilllevel);
    }

    var_ed2582865088ff10 = var_4907115f242fa3f4.var_223e3017a8acb28d;

    if(var_ed2582865088ff10) {
      var_3cae7e4d4201cbc9 = getscriptbundle(var_ed2582865088ff10);
      utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", var_3cae7e4d4201cbc9.skillref, var_3cae7e4d4201cbc9.skilllevel);
    }

    armorupgrade = var_4907115f242fa3f4.var_3a7fb967d38eca8;

    if(armorupgrade) {
      var_17ea5aa551181ce2 = getscriptbundle(armorupgrade);
      utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", var_17ea5aa551181ce2.skillref, var_17ea5aa551181ce2.skilllevel);
    }

    var_80cfd8a6b0b66f8b = var_4907115f242fa3f4.var_4e511b604e8b02c8;

    if(var_80cfd8a6b0b66f8b) {
      var_dee0f6fe0c450382 = getscriptbundle(var_80cfd8a6b0b66f8b);
      utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", var_dee0f6fe0c450382.skillref, var_dee0f6fe0c450382.skilllevel);
    }

    skilltracks = [];

    if(var_4907115f242fa3f4.var_24ec338da1d3b415) {
      var_4e5072af1d0bef55 = getscriptbundle(var_4907115f242fa3f4.var_24ec338da1d3b415);
      var_4e5072af1d0bef55.ref = var_4907115f242fa3f4.var_24ec338da1d3b415;
      var_4e5072af1d0bef55.isspecial = istrue(var_4e5072af1d0bef55.isspecial);
      var_4e5072af1d0bef55.var_d37e61d21c0a2c77 = istrue(var_4e5072af1d0bef55.var_d37e61d21c0a2c77);
      skilltracks[skilltracks.size] = var_4e5072af1d0bef55;
    }

    if(var_4907115f242fa3f4.var_24ec308da1d3ad7c) {
      var_4e506faf1d0be8bc = getscriptbundle(var_4907115f242fa3f4.var_24ec308da1d3ad7c);
      var_4e506faf1d0be8bc.ref = var_4907115f242fa3f4.var_24ec308da1d3ad7c;
      var_4e506faf1d0be8bc.isspecial = istrue(var_4e506faf1d0be8bc.isspecial);
      var_4e506faf1d0be8bc.var_d37e61d21c0a2c77 = istrue(var_4e506faf1d0be8bc.var_d37e61d21c0a2c77);
      skilltracks[skilltracks.size] = var_4e506faf1d0be8bc;
    }

    if(var_4907115f242fa3f4.var_24ec318da1d3afaf) {
      var_4e5070af1d0beaef = getscriptbundle(var_4907115f242fa3f4.var_24ec318da1d3afaf);
      var_4e5070af1d0beaef.ref = var_4907115f242fa3f4.var_24ec318da1d3afaf;
      var_4e5070af1d0beaef.isspecial = istrue(var_4e5070af1d0beaef.isspecial);
      var_4e5070af1d0beaef.var_d37e61d21c0a2c77 = istrue(var_4e5070af1d0beaef.var_d37e61d21c0a2c77);
      skilltracks[skilltracks.size] = var_4e5070af1d0beaef;
    }

    var_d1bd2c89a4901298 = var_4907115f242fa3f4.var_484115a92739f1bf ?? 0;

    if(isDefined(prestige)) {
      prestige = int(prestige);
      self.var_ed1c1b178bc1175b = prestige;
      utility::callsharedfunc(#"ob", #"hash_cc4e2bcf7e45b223");

      if(prestige > 2 && startingpoint >= 13) {
        var_d1bd2c89a4901298 += 16;

        foreach(skilltrack in level.skilltracklist) {
          if(!skilltrack.isspecial && !function_389a4f515c2668d4(skilltracks, #ref, skilltrack.ref)) {
            skilltracks[skilltracks.size] = skilltrack;
            break;
          }
        }
      }
    }

    foreach(skilltrack in skilltracks) {
      var_7e39406e9f90be93 = function_8b36c29974ecb1e5(skilltrack);
      utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", var_7e39406e9f90be93.skillref, var_7e39406e9f90be93.skilllevel);
      self.skilltracks[skilltrack.lootid] = skilltrack;
      self.var_b69f1a7fa1467663[skilltrack.lootid] = 1;
      self.pers["mostRecentSkillTrackLootID"] = skilltrack.lootid;
      var_d1bd2c89a4901298--;
    }

    var_ce85a46d49696e2b = getdvarint(@ "hash_fa536bc1c4c0d1ac", 0);

    for(i = 0; i < var_d1bd2c89a4901298; i++) {
      var_f8bdfd2e38f5b96e = function_bdf3d0dbb887649b()[0];
      var_f8bdfd2e38f5b96e = arrayrandomize(var_f8bdfd2e38f5b96e);
      skillbundle = var_f8bdfd2e38f5b96e[0];

      if(var_ce85a46d49696e2b) {
        utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", skillbundle.skill.skillref);
      }

      utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", skillbundle.skill.skillref, skillbundle.skilllevel);
    }

    var_2d4bf2d42af5448d = utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_20f154cc7ce486fe");
    namespace_cfae64f3a0392b9e::function_69df1bfb965b995d(var_2d4bf2d42af5448d, 0);
    namespace_cfae64f3a0392b9e::function_75cc84297f5ba7ab();
    self.var_37fab1707f1681e8 = undefined;
    self.var_bebfa3d6ed66382e = undefined;
    var_acecf1de8ec2250a = self.var_ed1c1b178bc1175b < 3 ? 61 : 77;

    if(self.powertier < var_acecf1de8ec2250a) {
      function_d7674fd8579fbcb8(self.powertier);
      upgradetype = 1;

      if(self.var_4971bba44f275df) {
        switch (self.var_4971bba44f275df) {
          case #"hash_3c6a2be723070e29":
            upgradetype = 3;
            break;
          case #"hash_f89a366fb7e1d999":
            upgradetype = 0;
            break;
        }
      }

      self setclientomnvar("ui_ob_skill_upgrade_type", upgradetype);
    }

    if(var_fee255159982c44d) {
      currentweapon = item.weaponobj ?? self function_ca1904a5dd87fd53() ?? self getcurrentweapon();

      if(currentweapon.isalternate) {
        currentweapon = currentweapon getnoaltweapon();
      }

      utility::callsharedfunc(#"zombie", #"hash_e546039029657cd5", currentweapon, 5);
      common_item::function_61c2c0251e742ffd(%"hash_6746660b468e32bb", undefined, common_item::function_b5f9898fe07a29f9(self));
      var_772b6fa1fa6b086b = function_c11af7a197679429(%"hash_30c2993c80e9147c", prestige > 0 ? 2 : 1);
      var_66c0b4ed1f8ac764 = function_c11af7a197679429(%"hash_49cf80fc158cd603", prestige > 1 ? 2 : 1);
      itemnames = arraycombine(var_772b6fa1fa6b086b, var_66c0b4ed1f8ac764);

      foreach(itemname in itemnames) {
        itemref = getscriptbundlefieldvalue(itemname, #"ref");
        skillbundle = getscriptbundlefieldvalues(hashcat(%"skill:", itemref), [#"hash_8a8689a416ba2897", #"maxSkillLevel"]);

        if(skillbundle.skillref) {
          utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", skillbundle.skillref, skillbundle.maxSkillLevel, 1);
        }
      }
    }
  }
}

function private function_c46c6e25a71dd61a() {
  self notify(#"hash_13bddce4e64956bf");

  if(ob_skill_select::function_184eb6a2bf8dfc06()) {
    ob_skill_select::function_5f1a80de4407a33d();
  }

  if(self.var_dca458d5323eaa16) {
    var_bd0e40927c2db0d1 = getarraykeys(self.var_dca458d5323eaa16);

    foreach(skillref in var_bd0e40927c2db0d1) {
      utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", skillref);
    }
  }

  if(self.var_bcde97a1f15e0648) {
    var_bd0e40927c2db0d1 = getarraykeys(self.var_bcde97a1f15e0648);

    foreach(skillref in var_bd0e40927c2db0d1) {
      utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", skillref);
    }
  }

  self.var_75fe6ea3646371a8 = 0;
  self.var_9e88c99ba6c5a19e = 0;
  namespace_cfae64f3a0392b9e::function_69df1bfb965b995d(1);
  self.var_3ec847b9b5bb1abb = 0;
  self.var_fe6f091fe36c6136 = 0;
  self.skilltracks = [];
  self.var_b69f1a7fa1467663 = [];
  self.var_7abd0979037af008 = [];
  self.var_1f7050a4c29b6a13 = undefined;
  self.pers["mostRecentSkillTrackLootID"] = undefined;
  self.pers["powerTier_pendingReward"] = undefined;
  self.var_37fab1707f1681e8 = [];
  function_d7674fd8579fbcb8(self.powertier);
  self setclientomnvar("ui_ob_skill_upgrade_type", 1);

  if(self.var_4971bba44f275df) {
    switch (self.var_4971bba44f275df) {
      case #"hash_3c6a2be723070e29":
        self setclientomnvar("ui_ob_skill_upgrade_type", 3);
        break;
      case #"hash_f89a366fb7e1d999":
        self setclientomnvar("ui_ob_skill_upgrade_type", 0);
        break;
    }
  }

  if(namespace_8847b452ba111ea8::isenabled() && level.var_bb86f77304f193c4.var_386f370256579af8) {
    foreach(var_f56623bd3361d482 in level.var_8f270e6f9451724d) {
      namespace_8847b452ba111ea8::function_295a263162af11ac(var_f56623bd3361d482);
    }

    namespace_8847b452ba111ea8::function_295a263162af11ac(#"hash_952f20a0293debc7");
    namespace_8847b452ba111ea8::function_295a263162af11ac(#"hash_fc1160f8e3c9f8ef");
  }
}

function private function_32b77c2b9dea06a8() {
  function_6af4ae67e2db2ea6(level.players);
}

function private function_5abdd3998e36d767() {
  var_2007867e0cbe557a = game_utility::getgametype() != "<dev string:x1aa>";

  if(var_2007867e0cbe557a) {
    devgui::function_9082edeb5db93280("<dev string:x1ad>");
    devgui::add_devgui_command("<dev string:x1b8>", "<dev string:x1c3>", -1);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x1e3>", "<dev string:x1ef>", &function_32b77c2b9dea06a8);

    foreach(skillref, var_eb5c88c4a11f25e8 in level.var_5ff959d4abc65644) {
      var_e5cfb0667f6d0934 = getxhashsourcename(skillref);

      foreach(tier, skill in var_eb5c88c4a11f25e8) {
        devgui::add_devgui_command("<dev string:x207>" + var_e5cfb0667f6d0934 + "<dev string:x20f>" + tier, "<dev string:x216>" + var_e5cfb0667f6d0934 + "<dev string:x232>" + tier);
      }

      devgui::add_devgui_command("<dev string:x207>" + var_e5cfb0667f6d0934 + "<dev string:x252>", "<dev string:x25a>" + var_e5cfb0667f6d0934 + "<dev string:x278>", -1);
    }

    devgui::function_77df7fe7dd273e10();
  }
}

function private function_60251d3506f7495() {
  while(true) {
    waitframe();

    if(!isDefined(level.players)) {
      continue;
    }

    var_8dc1e280c03c37f1 = level.players;
    var_6e4cf32910d62e5b = getDvar(@ "hash_6680968c4b8d69c3");

    if(isDefined(var_6e4cf32910d62e5b)) {
      foreach(player in level.players) {
        if(player.name == var_6e4cf32910d62e5b) {
          var_8dc1e280c03c37f1 = [player];
          break;
        }
      }
    }

    var_79ab9254f57009f0 = function_d736a179632efa58();

    if(var_79ab9254f57009f0[#"hash_1d10f800d9e84748"]) {
      thread function_cfaedd2455abc1a4(var_8dc1e280c03c37f1, var_79ab9254f57009f0[#"hash_1d10f800d9e84748"], var_79ab9254f57009f0[#"hash_1d9ed3c5fc8da797"]);
    }

    if(var_79ab9254f57009f0[#"bot_give_skill_ref"]) {
      thread function_5a1b92e3376e1474(var_8dc1e280c03c37f1, var_79ab9254f57009f0["bot_give_skill_ref"], var_79ab9254f57009f0["bot_give_skill_level"]);
    }

    if(var_79ab9254f57009f0[#"hash_da710ec657b72064"]) {
      thread function_3545c4fa07d9cd97(var_8dc1e280c03c37f1, var_79ab9254f57009f0[#"hash_da710ec657b72064"], var_79ab9254f57009f0[#"hash_7d092ae22f70fefb"]);
    }

    if(var_79ab9254f57009f0[#"hash_534847642d9eeb9d"]) {
      thread function_22135cc918df2af5(var_8dc1e280c03c37f1, var_79ab9254f57009f0[#"hash_534847642d9eeb9d"]);
    }

    if(var_79ab9254f57009f0[#"hash_b0c87df09eefd64c"]) {
      thread function_60478782bf766bd5(var_8dc1e280c03c37f1);
    }
  }
}

function private function_d736a179632efa58() {
  return [#"hash_b0c87df09eefd64c": utility::function_53bb2e3fbe1dcc9e(@ "hash_30a3678cc73f1aa1", 0), #"hash_534847642d9eeb9d": utility::consume_dvar(@ "hash_1bac5623d57e81ca", ""), #"hash_7d092ae22f70fefb": utility::function_53bb2e3fbe1dcc9e(@ "hash_535db081daa5b42c", -1), #"hash_da710ec657b72064": utility::consume_dvar(@ "hash_ab9bdc6dc145907f", ""), #"hash_61eb7867d1ed9bc6": utility::function_53bb2e3fbe1dcc9e(@ "hash_92c78b461a5a751c", -1), #"bot_give_skill_level": utility::function_53bb2e3fbe1dcc9e(@ "bot_give_skill_level", -1), #"hash_1d9ed3c5fc8da797": utility::function_53bb2e3fbe1dcc9e(@ "hash_7ff2253b8082b3d0", -1), #"bot_give_skill_ref": utility::consume_dvar(@ "hash_cd5de1648d991155", ""), #"hash_1d10f800d9e84748": utility::consume_dvar(@ "hash_97f1b124da958ccb", "")];
}

function private function_5a1b92e3376e1474(var_8dc1e280c03c37f1, var_3b07fca6dc832267, skill_level) {
  var_4b0fc059ddb7ae58 = getxhash(var_3b07fca6dc832267);

  foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
    var_d45e0fbb266f3b6d = var_978db2f80b412138 squad_utility::function_c0c042f61085310b(1);

    if(!isDefined(var_d45e0fbb266f3b6d)) {
      continue;
    }

    var_ce85a46d49696e2b = getdvarint(@ "hash_fa536bc1c4c0d1ac", 0);

    if(var_ce85a46d49696e2b) {
      var_d45e0fbb266f3b6d utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", var_4b0fc059ddb7ae58);
    }

    var_d45e0fbb266f3b6d utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", var_4b0fc059ddb7ae58, skill_level);
    waitframe();
  }
}

function private function_cfaedd2455abc1a4(var_8dc1e280c03c37f1, var_3b07fca6dc832267, skill_level) {
  var_b1970586fa5fa5a0 = getxhash(var_3b07fca6dc832267);
  var_ce85a46d49696e2b = getdvarint(@ "hash_fa536bc1c4c0d1ac", 0);

  if(var_ce85a46d49696e2b) {
    foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
      var_978db2f80b412138 utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", var_b1970586fa5fa5a0);
    }

    waitframe();
  }

  foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
    var_978db2f80b412138 utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", var_b1970586fa5fa5a0, skill_level);
    var_978db2f80b412138 iprintlnbold("Granted skill: " + var_3b07fca6dc832267 + ", Tier " + skill_level + " (player facing: Tier " + skill_level + 1 + ")");
    waitframe();
  }
}

function private function_3545c4fa07d9cd97(var_8dc1e280c03c37f1, var_4cbe115296f90f3, var_71a8018923c391c6) {
  var_868f8bff659ca714 = getxhash(var_4cbe115296f90f3);
  var_ce85a46d49696e2b = getdvarint(@ "hash_fa536bc1c4c0d1ac", 0);

  if(var_ce85a46d49696e2b) {
    foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
      var_978db2f80b412138 utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", var_868f8bff659ca714);
    }

    waitframe();
  }

  foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
    var_978db2f80b412138 utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", var_868f8bff659ca714, var_71a8018923c391c6);
    var_978db2f80b412138 iprintlnbold("Granted skill: " + var_4cbe115296f90f3 + ", Tier " + var_71a8018923c391c6 + " (player facing: Tier " + var_71a8018923c391c6 + 1 + ")");
    waitframe();
  }
}

function private function_22135cc918df2af5(var_8dc1e280c03c37f1, var_50432716cc5e859a) {
  var_4fb7081d1f621291 = getxhash(var_50432716cc5e859a);

  foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
    var_978db2f80b412138 utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", var_4fb7081d1f621291);
    var_978db2f80b412138 iprintlnbold("Removed skill: " + var_50432716cc5e859a);
    waitframe();
  }
}

function private function_60478782bf766bd5(var_8dc1e280c03c37f1) {
  foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
    var_978db2f80b412138 utility::callsharedfunc(#"skills", #"hash_caf936d46b7e8c96");
    var_978db2f80b412138 iprintlnbold("Removed all skills");
    waitframe();
  }
}