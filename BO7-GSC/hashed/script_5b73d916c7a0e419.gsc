/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5b73d916c7a0e419.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_169d47bdecd29782;
#using script_194f8050b4a6d3a1;
#using script_1ade2fa7cae9593d;
#using scripts\mp\agents\agent_utils.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\loot\common_instance_inventory.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_79385a9417dacb61;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;
#using scripts\mp\ob\ob_skill_select;
#using scripts\mp\ob\ob_upgrade_splash;
#using scripts\mp\supers;

#namespace namespace_db700e93288e4bbe;

function autoexec main() {
  if(getdvarint(@ "hash_a9e966a0d3e4c6bb", 0)) {
    return;
  }

  if(!(level.gametypebundle.skills.enableskills ?? level.gamemodebundle.enableskills) || isbrgamemode()) {
    return;
  }

  level.var_26a6406c08b4fd65 = [];
  level.var_5ff959d4abc65644 = [];
  level.var_7b319720bc04b783 = [];
  var_53186a089b55f4a4 = level.gametypebundle.skills.skill_list ?? level.gamemodebundle.skill_list;
  var_ff3e7ab471202f85 = level.gametypebundle.skills.skilltracklist ?? level.gamemodebundle.skilltracklist;
  var_f86fde98285acb67 = getscriptbundle(var_53186a089b55f4a4);
  var_974155d5d1b9324a = getscriptbundle(var_ff3e7ab471202f85);

  if(isDefined(var_f86fde98285acb67)) {
    assert(isDefined(var_f86fde98285acb67), getxhashsourcename(var_53186a089b55f4a4) + "<dev string:x24>");
    assert(isDefined(var_974155d5d1b9324a), getxhashsourcename(var_ff3e7ab471202f85) + "<dev string:x3b>");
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

      foreach(index, skill in skilltrack.skills) {
        if(skill.disabled) {
          continue;
        }

        if(skill.skillbundle) {
          level function_1c254b725136220f(skill.skillbundle, index);
        }

        if(skill.var_8fb259ab28661ccc) {
          level function_1c254b725136220f(skill.var_8fb259ab28661ccc, index);
        }

        if(skill.var_8fb25cab28662365) {
          level function_1c254b725136220f(skill.var_8fb25cab28662365, index);
        }

        if(skill.var_8fb25bab28662132) {
          level function_1c254b725136220f(skill.var_8fb25bab28662132, index);
        }
      }
    }

    foreach(index, var_33e23af1f5f389d1 in var_f86fde98285acb67.skills) {
      skill = var_33e23af1f5f389d1.skill;

      if(!skill) {
        continue;
      }

      skillbundle = getscriptbundle(skill);

      if(level.var_5ff959d4abc65644[skillbundle.skillref] && level.var_5ff959d4abc65644[skillbundle.skillref][skillbundle.skilllevel]) {
        level.var_5ff959d4abc65644[skillbundle.skillref][skillbundle.skilllevel].index = index;
        continue;
      }

      level function_1c254b725136220f(skill, index);
    }

    foreach(index, var_33e23af1f5f389d1 in var_f86fde98285acb67.var_f6815ee7c02481fd) {
      skill = var_33e23af1f5f389d1.skill;

      if(!skill) {
        continue;
      }

      skillbundle = getscriptbundle(skill);

      if(level.var_5ff959d4abc65644[skillbundle.skillref] && level.var_5ff959d4abc65644[skillbundle.skillref][skillbundle.skilllevel]) {
        level.var_5ff959d4abc65644[skillbundle.skillref][skillbundle.skilllevel].index = index;
        continue;
      }

      level function_1c254b725136220f(skill, index);
    }
  }

  level thread function_6e917301c3abad5();

  level.var_b42dd05a19f65257 = &init;
  level.var_5e13510a4bcb35a0 = 0;

  if(!level.gametypebundle.var_858d230de58cc743) {
    return;
  }

  level.var_858d230de58cc743 = getscriptbundle(level.gametypebundle.var_858d230de58cc743);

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

  function_5abdd3998e36d767();

  if(getbuildversion() != "SHIP") {
    level thread function_60251d3506f7495();
  }
}

function private function_1c254b725136220f(skill, var_be3fb4345470e4bd) {
  skillbundle = getscriptbundle(skill);
  skillbundle = function_859d25c07efd92ca(skillbundle);
  assert(skillbundle, getxhashsourcename(skill) + "<dev string:x57>");

  if(!skillbundle) {
    return;
  }

  skillbundle.index = var_be3fb4345470e4bd;
  skillbundle.asset = skill;

  if(!level.var_5ff959d4abc65644[skillbundle.skillref]) {
    level.var_5ff959d4abc65644[skillbundle.skillref] = [];

    if(skillbundle.abilityref) {
      level.var_5ff959d4abc65644[skillbundle.skillref][#"hash_ebb99dc50d4aa1cf"] = skillbundle.abilityref;
    }
  }

  assert(!level.var_5ff959d4abc65644[skillbundle.skillref][skillbundle.skilllevel], getxhashsourcename(skillbundle.skillref) + "<dev string:x70>" + skillbundle.skilllevel + "<dev string:x83>" + getxhashsourcename(skill) + "<dev string:x9c>");
  level.var_5ff959d4abc65644[skillbundle.skillref][skillbundle.skilllevel] = skillbundle;

  if(skillbundle.abilityref) {
    if(!isDefined(level.var_df3fc2ed023c3c0d)) {
      level.var_df3fc2ed023c3c0d = [];
    }

    if(!isDefined(level.var_df3fc2ed023c3c0d[skillbundle.abilityref])) {
      level.var_df3fc2ed023c3c0d[skillbundle.abilityref] = [];
    }

    level.var_df3fc2ed023c3c0d[skillbundle.abilityref][skillbundle.skilllevel] = skillbundle;
  }

  return skillbundle;
}

function private function_f8d85d3174f2e33c(slot, var_1078d7a3549450d5, var_27be419a6e61f096) {
  if(!var_1078d7a3549450d5 || !var_27be419a6e61f096 || var_1078d7a3549450d5 == var_27be419a6e61f096) {
    return;
  }

  if(supers_mp::issuperinuse(slot)) {
    return;
  }

  currentpoints = supers_mp::getcurrentsuperpoints(slot);
  newpointtotal = currentpoints / var_1078d7a3549450d5 * var_27be419a6e61f096;
  supers_mp::setsuperbasepoints(newpointtotal, undefined, slot);
}

function private function_4b29bd1a99467937() {
  foreach(skillref, var_74aee428cb08847c in level.var_5ff959d4abc65644) {
    exists = utility::issharedfuncdefined(skillref, #"hash_f89602d29c289ca4");

    if(exists) {
      for(i = 0; i < var_74aee428cb08847c.size; i++) {
        utility::callsharedfunc(skillref, #"hash_f89602d29c289ca4", var_74aee428cb08847c[i]);
      }
    }
  }
}

function private function_b0164324d65dff5() {
  var_960f09b05d213628 = level.var_5ff959d4abc65644;

  foreach(skillref, var_74aee428cb08847c in var_960f09b05d213628) {
    foreach(skillbundle in var_74aee428cb08847c) {
      var_ce0e488781b25679 = level utility::callsharedfunc(skillref, #"hash_8698c290a2e85469", skillbundle);

      if(var_ce0e488781b25679) {
        assert(isarray(var_ce0e488781b25679), "<dev string:x9e>");

        foreach(weapon in var_ce0e488781b25679) {
          level.var_7b319720bc04b783[getxhashasset(weapon)] = skillref;
        }
      }
    }
  }
}

function private function_6e917301c3abad5() {
  self notify(#"hash_fa902190e0205b97");
  self endon(#"hash_fa902190e0205b97");

  while(true) {
    level waittill(#"hash_7e967560bc92fa01", var_facf97ba9e42d82d);

    if(var_facf97ba9e42d82d.var_b14be9c9b6c6ccbb == "<dev string:xc6>") {
      level function_3ab5bc39b45bbce7(var_facf97ba9e42d82d.asset_name);
    }
  }
}

function private function_3ab5bc39b45bbce7(skill) {
  skillbundle = getscriptbundle(skill);
  var_b71462f80cd7fe1 = isDefined(skillbundle.abilityref);
  players = level.players;

  foreach(player in players) {
    var_dca458d5323eaa16 = player function_94d827e7a50c6f1d(var_b71462f80cd7fe1);
    skillref = skillbundle.skillref;
    skilllevel = skillbundle.skilllevel;

    if(var_dca458d5323eaa16[skillref] && var_dca458d5323eaa16[skillref] == skilllevel) {
      player function_474a08a0c197134(skillref);
      waitframe();
      player function_3ceb333c50dbd4cb(skillref, skilllevel);
    }
  }
}

function private function_9adca665ae5e6f01() {
  self notify(#"hash_f4ac22158933b36a");
  self endon(#"hash_f4ac22158933b36a");
  assert(isPlayer(self));
  self endon(#"disconnect");
  setdvarifuninitialized(@ "hash_56940a6c9f10a85", 0);

  for(var_490ecec605775920 = undefined; true; var_490ecec605775920 = var_108d843a95ce5dc0) {
    waitframe();
    visible = getdvarint(@ "hash_56940a6c9f10a85", 0) != 0;

    if(!visible) {
      if(isDefined(self.var_c821c4f78b8f4ca5)) {
        self.var_c821c4f78b8f4ca5 destroy();
        self.var_c821c4f78b8f4ca5 = undefined;
      }

      var_490ecec605775920 = undefined;
      wait randomfloatrange(0.75, 1.5);
      continue;
    }

    hudelem = self.var_c821c4f78b8f4ca5;

    if(!isDefined(hudelem)) {
      hudelem = newclienthudelem(self);
      hudelem.alignx = "<dev string:xcc>";
      hudelem.aligny = "<dev string:xd1>";
      hudelem.x = 30;
      hudelem.y = 20;
      hudelem.foreground = 1;
      hudelem.color = (1, 1, 1);
      hudelem.fontscale = 0.75;
      self.var_c821c4f78b8f4ca5 = hudelem;
    }

    var_108d843a95ce5dc0 = "<dev string:xd5>";
    var_dca458d5323eaa16 = function_94d827e7a50c6f1d(1);

    if(var_dca458d5323eaa16.size) {
      var_108d843a95ce5dc0 = "<dev string:xe6>";

      foreach(key, LVL in var_dca458d5323eaa16) {
        var_108d843a95ce5dc0 = var_108d843a95ce5dc0 + getxhashsourcename(key) + "<dev string:xfb>" + LVL + 1 + "<dev string:xff>";
      }
    }

    var_dca458d5323eaa16 = function_94d827e7a50c6f1d(0);

    if(var_dca458d5323eaa16.size) {
      var_108d843a95ce5dc0 += "<dev string:x101>";

      foreach(key, LVL in var_dca458d5323eaa16) {
        var_108d843a95ce5dc0 = var_108d843a95ce5dc0 + getxhashsourcename(key) + "<dev string:xfb>" + LVL + 1 + "<dev string:xff>";
      }
    }

    if(self.skilltracks.size) {
      var_108d843a95ce5dc0 += "<dev string:x10c>";

      foreach(var_733edfd58722517d in self.skilltracks) {
        var_108d843a95ce5dc0 = var_108d843a95ce5dc0 + getxhashsourcename(var_733edfd58722517d.name) + "<dev string:xff>";
      }
    }

    if((var_490ecec605775920 ?? "<dev string:x117>") != var_108d843a95ce5dc0) {
      hudelem setdevtext(var_108d843a95ce5dc0);
    }
  }
}

function init() {
  foreach(var_5b3a86db42edd3e1 in level.var_86bd886a4ac78dd8) {
    [[var_5b3a86db42edd3e1]]();
  }

  level function_4b29bd1a99467937();
  level function_b0164324d65dff5();
  level callback::add(#"player_death", &function_f7d55428b3ef309b);
  level callback::add(#"player_spawned", &function_7914d6a9d11654d2);
  utility::registersharedfunc(#"skills", #"hash_1f0a435d01dc412b", &function_c204d8ef571d19c0);
  utility::registersharedfunc(#"skills", #"hash_7839ce6cac4cb514", &function_84e3ce8b5ae14ff);
  utility::registersharedfunc(#"skills", #"hash_785df5a84d4d0b95", &function_feeccf386ffe759c);
  utility::registersharedfunc(#"skills", #"hash_d1b0a8ba618e0ca8", &function_6b10df256881fc0b);
  utility::registersharedfunc(#"skills", #"hash_6dc9835d47a52b35", &function_b4c5928391767e1);
  utility::registersharedfunc(#"skills", #"hash_a6980b8a3e3542b2", &function_bb9713b6d637debb);
  utility::registersharedfunc(#"skills", #"getsuperpointsneeded", &function_f75f55f1b8571e53);
  utility::registersharedfunc(#"skills", #"hash_cff4503d5032d9d2", &function_78528ecebd639d6d);
  utility::registersharedfunc(#"skills", #"hash_2ae7f8231121f66c", &function_af49fe6484e3a149);
  utility::registersharedfunc(#"skills", #"hash_28be1e74b50af850", &function_f210d2df48e0410a);
  utility::registersharedfunc(#"skills", #"hash_b5a7f9c7f63c374a", &function_3d5866519a25bbb8);
  utility::registersharedfunc(#"skills", #"hash_2fd3deb81c953c81", &function_e2c4a7c719e75fb3);
  utility::registersharedfunc(#"skills", #"hash_81c597e30e6a6cd1", &function_3ceb333c50dbd4cb);
  utility::registersharedfunc(#"skills", #"hash_3ef454ea7778895e", &function_474a08a0c197134);
  utility::registersharedfunc(#"skills", #"hash_f097fe7d59e53293", &function_81f3b7bf3ffade1e);
  utility::registersharedfunc(#"skills", #"hash_79530ea7319d30d6", &function_be2bcf2bcc0a9b2b);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_e31febe4a760ad29", &function_490747a9a77e888f);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_20f154cc7ce486fe", &function_6ae0a787a1d6b10b);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_92aa850c92f2fac0", &function_4be523713b8258fe);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_9a28d6cd3de8589e", &function_c78e9f8ae3241430);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_645ee2bb8bf341ad", &function_2400e270530f4ac8);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_89712717ea90983f", &function_6c4914123ec70d29);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_58e5601d13fdffef", &function_3e90b486de426409);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"hash_3269b552c6ce7634", &function_6729084538d6c006);
  utility::registersharedfunc(#"hash_a10db0602f417877", #"reset", &function_157d37ad31db9592);
  ui::lui_registercallback("ob_skill_select_intro_complete", &function_a463aa654aa04df);
  players = level.players;

  foreach(player in players) {
    self setclientomnvar("ui_ob_selectable_skill_index_1", 0);
    self setclientomnvar("ui_ob_selectable_skill_index_2", 0);
    self setclientomnvar("ui_ob_selectable_skill_index_3", 0);
  }
}

function function_b667da63ece9b966(var_ad2af75586eccea4, initfunc) {
  if(!isxhash(var_ad2af75586eccea4)) {
    assertmsg(var_ad2af75586eccea4 + "<dev string:x118>");
    return;
  }

  if(!isfunction(initfunc)) {
    assertmsg("<dev string:x131>");
    return;
  }

  if(!isDefined(level.var_86bd886a4ac78dd8)) {
    level.var_86bd886a4ac78dd8 = [];
  }

  assert(!isDefined(level.var_86bd886a4ac78dd8[var_ad2af75586eccea4]), getxhashsourcename(var_ad2af75586eccea4) + "<dev string:x17d>");
  level.var_86bd886a4ac78dd8[var_ad2af75586eccea4] = initfunc;
}

function private function_859d25c07efd92ca(scriptbundle) {
  if(!isstruct(scriptbundle)) {
    assert("<dev string:x192>");
    return scriptbundle;
  }

  scriptbundle.availablegamemodes = undefined;
  scriptbundle.availableoffline = undefined;
  scriptbundle.availableprojects = undefined;
  scriptbundle.name = undefined;
  scriptbundle.categoryname = undefined;
  scriptbundle.description = undefined;
  scriptbundle.effects = undefined;
  scriptbundle.icon = undefined;
  scriptbundle.var_712245a57fc6440b = undefined;
  scriptbundle.var_8df2625eee877b4a = undefined;
  scriptbundle.iconsmall = undefined;
  scriptbundle.var_198ee826e37b2092 = undefined;
  scriptbundle.unlockableprojects = undefined;
  scriptbundle.unlocktype = undefined;

  if(scriptbundle.var_f9e99c9f1364af1a.size <= 0) {
    scriptbundle.var_f9e99c9f1364af1a = undefined;
  }

  if(scriptbundle.var_203d53e7a282f347.size <= 0) {
    scriptbundle.var_203d53e7a282f347 = undefined;
  }

  if(scriptbundle.var_710ff8c0c61b069f.size <= 0) {
    scriptbundle.var_710ff8c0c61b069f = undefined;
  }

  if(scriptbundle.var_fd2544416a5afbbb.size <= 0) {
    scriptbundle.var_fd2544416a5afbbb = undefined;
  }

  return scriptbundle;
}

function function_f7d55428b3ef309b(params) {
  self.var_1f7050a4c29b6a13 = arraycopy(self.var_dca458d5323eaa16);

  foreach(skillref, rarity in self.var_dca458d5323eaa16) {
    function_474a08a0c197134(skillref);
  }

  if(ob_skill_select::function_184eb6a2bf8dfc06()) {
    ob_skill_select::function_5f1a80de4407a33d();
    self setclientomnvar("ui_ob_skill_reward_reason", 0);
    self setclientomnvar("ui_ob_selectable_skill_index_1", 0);
    self setclientomnvar("ui_ob_selectable_skill_index_2", 0);
  }
}

function function_7914d6a9d11654d2(params) {
  if(level.var_5e13510a4bcb35a0 && isDefined(self.var_dca458d5323eaa16)) {
    function_d741797888dacd2b();
  }

  thread function_9adca665ae5e6f01();

  if(!params.revivespawn) {
    self.var_dca458d5323eaa16 = [];
    self.var_bcde97a1f15e0648 = [];
    self.var_3ec847b9b5bb1abb = 0;
    self.var_fe6f091fe36c6136 = 0;
    self.skilltracks = [];
  }

  if(isDefined(self.loadoutSkillTracks)) {
    self.skilltracks = self.loadoutSkillTracks;
  }

  squad = teams::function_72b89edf6b47c40a(self);
  var_8c5067d0870248c8 = self.var_8c5067d0870248c8 ?? squad.var_8c5067d0870248c8 ?? undefined;

  if(var_8c5067d0870248c8) {
    function_9d7c461c00f2f588(var_8c5067d0870248c8, 1);
  }

  if(getdvarint(@ "hash_badbc3b85aaeddfb", 1)) {
    if(params.revivespawn) {
      if(isDefined(self.var_1f7050a4c29b6a13) && self.var_1f7050a4c29b6a13.size > 0) {
        waitframe();

        foreach(skillref, rarity in self.var_1f7050a4c29b6a13) {
          function_3ceb333c50dbd4cb(skillref, rarity, 1, 1);
        }

        self.var_1f7050a4c29b6a13 = undefined;
      }
    } else if(isDefined(self.loadoutSkills)) {
      waitframe();
      var_2fcda0c1f18387fe = 5;
      var_b0da27edf99ed2e = 0;

      foreach(var_68ffb124ecf20c1c in self.loadoutSkills) {
        skillbundle = getscriptbundlefieldvalues(var_68ffb124ecf20c1c, [#"hash_8a8689a416ba2897", #"skilllevel"]);

        if(isDefined(skillbundle)) {
          var_b0da27edf99ed2e++;
          function_3ceb333c50dbd4cb(skillbundle.skillref, skillbundle.skilllevel, undefined, 1);

          if(var_b0da27edf99ed2e % var_2fcda0c1f18387fe == 0) {
            var_b0da27edf99ed2e = 0;
            waitframe();
          }
        }
      }

      self.loadoutSkills = undefined;
    }
  } else {
    if(isDefined(self.loadoutSkills)) {
      waitframe();
      var_2fcda0c1f18387fe = 5;
      var_b0da27edf99ed2e = 0;

      foreach(var_68ffb124ecf20c1c in self.loadoutSkills) {
        skillbundle = getscriptbundlefieldvalues(var_68ffb124ecf20c1c, [#"hash_8a8689a416ba2897", #"skilllevel"]);

        if(isDefined(skillbundle)) {
          var_b0da27edf99ed2e++;
          function_3ceb333c50dbd4cb(skillbundle.skillref, skillbundle.skilllevel, undefined, 1);

          if(var_b0da27edf99ed2e % var_2fcda0c1f18387fe == 0) {
            var_b0da27edf99ed2e = 0;
            waitframe();
          }
        }
      }
    }

    if(params.revivespawn && isDefined(self.var_1f7050a4c29b6a13) && self.var_1f7050a4c29b6a13.size > 0) {
      foreach(skillref, rarity in self.var_1f7050a4c29b6a13) {
        function_3ceb333c50dbd4cb(skillref, rarity, 1, 1);
      }

      self.var_1f7050a4c29b6a13 = undefined;
    }
  }

  if(!getdvarint(@ "hash_a7e5296c23bdcbb4", !getmatchrulesdata("commonOption", "powerTiersEnabled"))) {
    self endon(#"disconnect");

    while(!isDefined(self.powertier)) {
      waitframe();
    }

    if(!isDefined(self.var_37fab1707f1681e8)) {
      function_c78e9f8ae3241430(self.powertier);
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

function function_6ae0a787a1d6b10b() {
  var_61049c84782d521b = 1;

  if(self.var_dca458d5323eaa16) {
    foreach(skillref, skilllevel in self.var_dca458d5323eaa16) {
      if(function_84e3ce8b5ae14ff(skillref, skilllevel) != #"end_game" && function_84e3ce8b5ae14ff(skillref, skilllevel) != #"nightmare" && function_84e3ce8b5ae14ff(skillref, skilllevel) != #"ability") {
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

function private function_d240cf8d1b255cf0(skillref, skilllevel) {
  function_62a9298a56dec0e(skillref, skilllevel);
  function_91d889f2043c905d(skillref, skilllevel);
  function_57ff2e5d36dc297f(skillref, skilllevel);
  function_740967ee9e2436ec(skillref, skilllevel);
  function_9558ef01c3fdd497(skillref, skilllevel);
  function_1b4d21b03d7c8b2f(skillref, skilllevel);
}

function private function_9905db6daa265e8f(skillref) {
  if(self.var_40f8bfdccfee51bf) {
    foreach(var_72943aafce43b22e in getarraykeys(self.var_40f8bfdccfee51bf)) {
      self.var_40f8bfdccfee51bf[var_72943aafce43b22e][skillref] = undefined;

      if(self.var_40f8bfdccfee51bf[var_72943aafce43b22e].size == 0) {
        self.var_40f8bfdccfee51bf[var_72943aafce43b22e] = undefined;
      }
    }

    function_deb4305a56c1b162(skillref);
  }

  if(self.var_40f8bfdccfee51bf.size == 0) {
    self.var_40f8bfdccfee51bf = undefined;
  }

  utility::delaythreadendon(level.framedurationseconds, "disconnect", &function_87ee9845cb9fe41d, 0);
}

function private function_b462f90ad3426fa9(var_72943aafce43b22e, skillref, value) {
  assert(var_72943aafce43b22e, "<dev string:x1b8>");
  assert(skillref, "<dev string:x1d4>");
  prevvalue = function_44d6ac51e2d0d975(var_72943aafce43b22e, skillref);

  if(value != prevvalue) {
    if(!isDefined(self.var_40f8bfdccfee51bf)) {
      self.var_40f8bfdccfee51bf = [];
    }

    if(!isDefined(self.var_40f8bfdccfee51bf[var_72943aafce43b22e])) {
      self.var_40f8bfdccfee51bf[var_72943aafce43b22e] = [];
    }

    self.var_40f8bfdccfee51bf[var_72943aafce43b22e][skillref] = value;
  }

  return prevvalue;
}

function private function_ecb88166f5f9aafd(var_72943aafce43b22e) {
  return self.var_40f8bfdccfee51bf ? self.var_40f8bfdccfee51bf[var_72943aafce43b22e] : undefined;
}

function private function_44d6ac51e2d0d975(var_72943aafce43b22e, skillref) {
  if(self.var_40f8bfdccfee51bf && self.var_40f8bfdccfee51bf[var_72943aafce43b22e]) {
    return self.var_40f8bfdccfee51bf[var_72943aafce43b22e][skillref];
  }
}

function private function_62a9298a56dec0e(skillref, skilllevel) {
  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
  function_b462f90ad3426fa9(#"hash_ffd1a1ccd059fcd4", skillref, skillbundle.var_8a7e931ef8403306);
}

function private function_9558ef01c3fdd497(skillref, skilllevel) {
  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
  function_b462f90ad3426fa9(#"points_needed", skillref, skillbundle.var_fd5d1a68b3e94d53);
}

function private function_91d889f2043c905d(skillref, skilllevel) {
  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
  function_b462f90ad3426fa9(#"clip_ammo", skillref, skillbundle.var_b5897eb9041c5c6d);
}

function private function_57ff2e5d36dc297f(skillref, skilllevel) {
  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
  function_b462f90ad3426fa9(#"hash_fe095f357d0f1c28", skillref, skillbundle.var_d7b45ec30f3ee649);
}

function private function_740967ee9e2436ec(skillref, skilllevel) {
  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
  function_96f138e210281836(skillref, skillbundle.var_e42104ee9ff4294, 1);
  function_c886899abb9f359c(skillref, skillbundle.var_384debb260d2cd06, 1);
}

function private function_1b4d21b03d7c8b2f(skillref, skilllevel) {
  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
  var_fa0181af0d6f5cf7 = skillbundle.var_2f6dcf180e151dd8;
  var_bbb9e31466247c8 = skillbundle.var_e9c95aa8826a1df;

  if(var_fa0181af0d6f5cf7 || var_bbb9e31466247c8) {
    function_b462f90ad3426fa9(#"hash_8f006cc684809500", skillref, var_fa0181af0d6f5cf7 ?? 1);
    function_b462f90ad3426fa9(#"hash_2c985273bf8ae8cf", skillref, var_bbb9e31466247c8 ?? 1);
    function_b462f90ad3426fa9(#"hash_9f5de7edf6d01403", skillref, skillbundle.abilityref);

    if(!self.var_34564defd35a616b) {
      zombie_utils::function_dfae6a5bd222c586(&function_a450500b04edb79a);
      agent_utils::function_bc89b9076dd93902(&function_a450500b04edb79a);
      assert(!callback::exists(#"hash_2346898712859996", &function_d5f3a51941a33196));
      callback::add(#"hash_2346898712859996", &function_d5f3a51941a33196);
      self.var_34564defd35a616b = 1;
    }
  }
}

function private function_deb4305a56c1b162(skillref) {
  assert(self.var_40f8bfdccfee51bf, "<dev string:x1ee>");

  if(self.var_34564defd35a616b) {
    var_e75b9985fcbae5ed = self.var_40f8bfdccfee51bf[#"hash_8f006cc684809500"];
    var_4dcc8659026b7d22 = self.var_40f8bfdccfee51bf[#"hash_2c985273bf8ae8cf"];

    if((!var_e75b9985fcbae5ed || var_e75b9985fcbae5ed.size == 0) && (!var_4dcc8659026b7d22 || var_4dcc8659026b7d22.size == 0)) {
      zombie_utils::function_10c0c35c21e3ed9d(&function_a450500b04edb79a);
      agent_utils::function_def5273cfe3c9109(&function_a450500b04edb79a);
      assert(callback::exists(#"hash_2346898712859996", &function_d5f3a51941a33196));
      callback::remove(#"hash_2346898712859996", &function_d5f3a51941a33196);
      self.var_34564defd35a616b = undefined;
    }
  }
}

function private function_a450500b04edb79a(params) {
  attacker = params.eattacker;

  if(!attacker || !attacker.var_40f8bfdccfee51bf) {
    return params.idamage;
  }

  return function_679b064302ce77f4(params, attacker, attacker.var_40f8bfdccfee51bf[#"hash_8f006cc684809500"]);
}

function private function_d5f3a51941a33196(params) {
  attacker = params.eattacker;

  if(!attacker || !attacker.var_40f8bfdccfee51bf) {
    return;
  }

  params.idamage = params.victim function_679b064302ce77f4(params, attacker, attacker.var_40f8bfdccfee51bf[#"hash_2c985273bf8ae8cf"]);
}

function private function_679b064302ce77f4(params, attacker, var_b2eea1b9a32706f7) {
  if(!var_b2eea1b9a32706f7) {
    return params.idamage;
  }

  weapon = params.sweapon ?? params.objweapon;

  if(!weapon) {
    return params.idamage;
  }

  var_e93a67c34276fb3f = supers_mp::getsuperrefforsuperweapon(weapon);

  if(!var_e93a67c34276fb3f) {
    return params.idamage;
  }

  var_cae0ce078e2d9f17 = attacker.var_40f8bfdccfee51bf[#"hash_9f5de7edf6d01403"];

  if(!var_cae0ce078e2d9f17) {
    return params.idamage;
  }

  var_ef05f6f43312a02a = getxhash(var_e93a67c34276fb3f);

  foreach(skillref in getarraykeys(var_b2eea1b9a32706f7)) {
    var_34578384de57f6bc = var_cae0ce078e2d9f17[skillref];

    if(var_ef05f6f43312a02a == var_34578384de57f6bc) {
      var_e4f16a5e1bf3498a = var_b2eea1b9a32706f7[skillref];
      return (params.idamage * var_e4f16a5e1bf3498a);
    }
  }

  return params.idamage;
}

function private function_bb9713b6d637debb(abilityref, points) {
  var_82a7497bcb70d506 = function_ecb88166f5f9aafd(#"hash_ffd1a1ccd059fcd4");

  if(!var_82a7497bcb70d506) {
    return points;
  }

  var_14ff600126db61f9 = isxhash(abilityref) ? abilityref : getxhash(abilityref);

  foreach(skillref, var_1110daa6b567a1fb in var_82a7497bcb70d506) {
    if(var_1110daa6b567a1fb > 0) {
      var_65da82ea06e48e74 = function_10da84f2bec77f8e(skillref);

      if(var_65da82ea06e48e74 == var_14ff600126db61f9) {
        points += points * var_1110daa6b567a1fb;
      }
    }
  }

  return points;
}

function private function_f75f55f1b8571e53(abilityref) {
  return function_f5fee476eccacca0(abilityref, #"points_needed");
}

function private function_78528ecebd639d6d(abilityref) {
  return function_f5fee476eccacca0(abilityref, #"clip_ammo");
}

function private function_af49fe6484e3a149(abilityref) {
  return function_f5fee476eccacca0(abilityref, #"hash_fe095f357d0f1c28");
}

function private function_f5fee476eccacca0(abilityref, field) {
  if(!abilityref) {
    return;
  }

  var_77e54b067da365cf = function_ecb88166f5f9aafd(field);

  if(!var_77e54b067da365cf) {
    return;
  }

  var_14ff600126db61f9 = isxhash(abilityref) ? abilityref : getxhash(abilityref);

  foreach(skillref, value in var_77e54b067da365cf) {
    var_65da82ea06e48e74 = function_10da84f2bec77f8e(skillref);

    if(var_65da82ea06e48e74 == var_14ff600126db61f9) {
      return value;
    }
  }
}

function private function_f721b0a77e8fd0b9(var_72943aafce43b22e, skillref, slot, value, var_2f3a5b6401c9cc5c, var_6defd201ac3edd5) {
  prevvalue = function_b462f90ad3426fa9(var_72943aafce43b22e, skillref, value);

  if((value ?? 0) != (prevvalue ?? 0)) {
    function_87ee9845cb9fe41d(var_2f3a5b6401c9cc5c);
  }
}

function function_e2c4a7c719e75fb3(skillref, var_83da8fd4a6239c83, slot, var_ddf9c632d4775273) {
  field = slot == "primary" ? #"hash_9bb70f7f991a48a" : #"hash_7d73bf9bd1c973ea";
  function_f721b0a77e8fd0b9(field, skillref, slot, var_83da8fd4a6239c83, var_ddf9c632d4775273, 0);
}

function private function_96f138e210281836(skillref, var_ae23c0ade44cbe7d, var_b3c7a51865ba60ab) {
  function_f721b0a77e8fd0b9(#"hash_9ff76e145d7f2145", skillref, "secondary", var_ae23c0ade44cbe7d, var_b3c7a51865ba60ab, 1);
}

function private function_c886899abb9f359c(skillref, var_ff5dfcb3c876202a, var_b3c7a51865ba60ab) {
  function_f721b0a77e8fd0b9(#"hash_ab6c58831806af45", skillref, "secondary", var_ff5dfcb3c876202a, var_b3c7a51865ba60ab, 1);
}

function private function_87ee9845cb9fe41d(var_ddf9c632d4775273) {
  foreach(equipref in equipment_mp::function_46b102c55f314986()) {
    maxammo = equipment_mp::getequipmentmaxammo(equipref);
    currentammo = equipment_mp::getequipmentammo(equipref);
    newammo = var_ddf9c632d4775273 || currentammo > maxammo ? maxammo : currentammo;
    equipment_mp::setequipmentammo(equipref, newammo, maxammo);
    tableinfo = equipment_mp::getequipmenttableinfo(equipref);

    if(tableinfo.bundle.issuper) {
      if(newammo >= maxammo) {
        supers_mp::function_235acb90dc5ccdbe(#"tactical");
        continue;
      }

      supers_mp::superpointschanged(#"tactical");
    }
  }
}

function private function_f210d2df48e0410a(equipmentref) {
  var_83da8fd4a6239c83 = 0;
  superref = function_16a6987f98dda085(equipmentref);

  if(superref) {
    var_40f8bfdccfee51bf = function_ecb88166f5f9aafd(#"hash_9ff76e145d7f2145");

    if(var_40f8bfdccfee51bf) {
      foreach(skillref, bonus in var_40f8bfdccfee51bf) {
        abilityref = function_10da84f2bec77f8e(skillref);

        if(abilityref == superref) {
          var_83da8fd4a6239c83 += bonus;
        }
      }
    }
  } else {
    slot = equipment_mp::findequipmentslot(equipmentref);

    if(slot) {
      var_98244f0fad94693a = slot == "primary" ? #"hash_9bb70f7f991a48a" : #"hash_7d73bf9bd1c973ea";
      var_40f8bfdccfee51bf = function_ecb88166f5f9aafd(var_98244f0fad94693a);

      if(var_40f8bfdccfee51bf) {
        foreach(bonus in var_40f8bfdccfee51bf) {
          var_83da8fd4a6239c83 += bonus ?? 0;
        }
      }
    }
  }

  return var_83da8fd4a6239c83;
}

function private function_3d5866519a25bbb8(equipmentref) {
  superref = function_16a6987f98dda085(equipmentref);

  if(superref) {
    var_40f8bfdccfee51bf = function_ecb88166f5f9aafd(#"hash_ab6c58831806af45");

    if(var_40f8bfdccfee51bf.size > 0) {
      return utility::array_max(var_40f8bfdccfee51bf);
    }
  }
}

function private function_16a6987f98dda085(equipmentref) {
  tableinfo = equipment_mp::getequipmenttableinfo(equipmentref);
  superref = tableinfo.bundle.superref;

  if(superref) {
    superref = isxhash(superref) ? superref : getxhash(superref);
  }

  return superref;
}

function private function_be4b714df46ce505(var_30d1e904fc7d78db) {
  if(self.var_76e0ffe10856577c[var_30d1e904fc7d78db]) {
    self.var_76e0ffe10856577c[var_30d1e904fc7d78db] = undefined;
  }
}

function private function_52dacbf6345f01ea(data) {
  var_241a160eac6a925 = data.player.var_76e0ffe10856577c[data.var_30d1e904fc7d78db];

  if(!var_241a160eac6a925) {
    return false;
  }

  return gettime() - var_241a160eac6a925 < data.cooldown * 1000;
}

function private function_be2bcf2bcc0a9b2b(data) {
  player = data.player;

  if(data.cooldown && data.var_30d1e904fc7d78db && function_52dacbf6345f01ea(data)) {
    return;
  }

  ai_tier = namespace_56c17948148b183f::function_93ea8042dfa88681();

  if(!ai_tier || !arraycontains(data.var_3b55b60765b98d29, ai_tier)) {
    return;
  }

  if(randomfloat(1) > data.probability) {
    return;
  }

  var_5e94b7b011663cfd = data.idamage > self.health;
  weapon = data.sweapon ?? data.objweapon;

  if(!weapon) {
    weapon = player getcurrentweapon();
  }

  var_41c8d742f46ed3fb = player ammo_mod::get_ammo_mod_name(weapon);
  var_58e7e0121c794d5c = getarraykeys(level.ammo_mods);
  var_58e7e0121c794d5c = arrayremove(var_58e7e0121c794d5c, "none");

  if(data.var_563eb10bd0071b7d && var_41c8d742f46ed3fb && var_58e7e0121c794d5c.size > 1) {
    var_58e7e0121c794d5c = arrayremove(var_58e7e0121c794d5c, var_41c8d742f46ed3fb);
  }

  if(data.var_37be93f6c213c614.size > 0) {
    struct = utility::random_weighted_struct(data.var_37be93f6c213c614);
    var_35a7e90f80366839 = struct.ammomod;
  }

  if(!var_35a7e90f80366839) {
    var_35a7e90f80366839 = utility::array_random(var_58e7e0121c794d5c);
  }

  player.var_88cc283ee5d29498 = 1;
  var_b1ece7ee0e8bf412 = weapon::buildweapon(level.laststandweapon);
  player ammo_mod::add_ammo_mod_to_weapon(var_b1ece7ee0e8bf412, var_35a7e90f80366839, 0);

  if(ai_tier == 3) {
    var_1a0a60539bea873f = ["fw_ammomod": #"fw_big_game", "deadwire": #"deadwire_big_game", "napalmburst": #"napalmburst_big_game", "shadowvortex": #"shadowvortex_big_game", "cryofreeze": #"cryofreeze_big_game", "brainrot": #"brainrot_big_game", "shatterblast": #"shatterblast_big_game", "lightray": #"lightray_big_game"];
    var_b1487eb1ce65e991 = var_1a0a60539bea873f[var_35a7e90f80366839];
    var_9b94c25b898a5660 = getxhash(var_35a7e90f80366839);
    var_40c64f99a08dd9de = player.zombie_augments[var_9b94c25b898a5660];
    var_d2c1edec5a9f0994 = level.zombie_augments[var_b1487eb1ce65e991].var_9f9a3afac6467400;
    player.zombie_augments[var_9b94c25b898a5660] = {
      #var_4c411197d5638fd4: var_b1487eb1ce65e991
    };
    level.zombie_augments[var_b1487eb1ce65e991].var_9f9a3afac6467400 = 1;
  }

  var_ad5d0f2a4afb15ff = level.perkbundles["specialty_elemental_pop"].var_9de0bd5324529537;
  var_cccb07d81333c1a1 = ammo_mod::function_8690b51476bd5e87(var_5e94b7b011663cfd, data.inflictor, player, data.idamage, data.idflags, "MOD_PISTOL_BULLET", var_b1ece7ee0e8bf412, data.vpoint, data.vdir, data.shitloc, data.timeoffset, data.modelindex, data.partname, data.objweapon, var_ad5d0f2a4afb15ff, weapon, data.var_b8f3721c1cf18fb7);

  if(data.cooldown && data.var_30d1e904fc7d78db && var_cccb07d81333c1a1) {
    if(!isDefined(player.var_76e0ffe10856577c)) {
      player.var_76e0ffe10856577c = [];
    }

    player.var_76e0ffe10856577c[data.var_30d1e904fc7d78db] = gettime();
  }

  if(var_b1487eb1ce65e991) {
    player.zombie_augments[var_9b94c25b898a5660] = var_40c64f99a08dd9de;
    level.zombie_augments[var_b1487eb1ce65e991].var_9f9a3afac6467400 = var_d2c1edec5a9f0994;
  }

  player ammo_mod::function_e6267ae500506234(var_b1ece7ee0e8bf412, 0);

  if(var_41c8d742f46ed3fb != "" && var_41c8d742f46ed3fb != "none") {
    if(!player ammo_mod::function_ba9b2ecd18bdbdd8(weapon, var_41c8d742f46ed3fb)) {
      player ammo_mod::add_ammo_mod_to_weapon(weapon, var_41c8d742f46ed3fb);
    }
  }

  return var_35a7e90f80366839;
}

function function_10da84f2bec77f8e(skillref) {
  return level.var_5ff959d4abc65644[skillref][#"hash_ebb99dc50d4aa1cf"];
}

function private function_74bcf6218fef920f(skillref, skilllevel) {
  if(self.isdisconnecting) {
    return 1;
  }

  function_d240cf8d1b255cf0(skillref, skilllevel);

  if(utility::issharedfuncdefined(skillref, #"hash_8b7b39470f2518c2")) {
    skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
    success = [[utility::getsharedfunc(skillref, #"hash_8b7b39470f2518c2")]](skillbundle);
  }

  return success;
}

function private function_94d827e7a50c6f1d(var_b71462f80cd7fe1) {
  return var_b71462f80cd7fe1 ? self.var_bcde97a1f15e0648 : self.var_dca458d5323eaa16;
}

function private function_fbf937639883bcf9(var_dca458d5323eaa16, var_b71462f80cd7fe1) {
  if(var_b71462f80cd7fe1) {
    self.var_bcde97a1f15e0648 = var_dca458d5323eaa16;
    return;
  }

  self.var_dca458d5323eaa16 = var_dca458d5323eaa16;
}

function private function_f2f16fdf16f40be1(skillref, skilllevel, var_b71462f80cd7fe1, var_fbd8edb1f5026b96, var_cc8f9a53a9ec507f = 0) {
  assert(isDefined(level.var_5ff959d4abc65644[skillref]), getxhashsourcename(skillref) + "<dev string:x224>");
  assert(isDefined(level.var_5ff959d4abc65644[skillref][skilllevel]), skilllevel + "<dev string:x23b>" + getxhashsourcename(skillref) + "<dev string:x256>");
  var_40f8bfdccfee51bf = level.var_5ff959d4abc65644[skillref][skilllevel];

  if(!isPlayer(self)) {
    assertmsg("<dev string:x25e>");
    return;
  }

  if(var_b71462f80cd7fe1) {
    abilityref = function_10da84f2bec77f8e(skillref);
    var_85570ee8e79f6945 = abilityref == supers_mp::getcurrentsuperref(#"tactical");
    var_c9b3cfa3b72ad9f1 = abilityref == supers_mp::getcurrentsuperref(#"default");

    if(!var_85570ee8e79f6945 && !var_c9b3cfa3b72ad9f1) {
      assertmsg(getxhashsourcename(abilityref) + "<dev string:x274>" + getxhashsourcename(skillref));
      return;
    }

    slot = var_c9b3cfa3b72ad9f1 ? #"default" : #"tactical";
    var_28328bfa2117a938 = supers_mp::getsuperpointsneeded(undefined, slot);
  }

  var_dca458d5323eaa16 = function_94d827e7a50c6f1d(var_b71462f80cd7fe1);

  if(var_dca458d5323eaa16[skillref] && var_dca458d5323eaa16[skillref] == skilllevel) {
    if(!var_fbd8edb1f5026b96) {
      assertmsg("<dev string:x28b>" + getxhashsourcename(skillref) + "<dev string:x2a0>" + skilllevel + "<dev string:x2ab>");
    }

    return;
  }

  success = function_74bcf6218fef920f(skillref, skilllevel);

  if(success) {
    var_dca458d5323eaa16[skillref] = skilllevel;
    self.var_63607c42018684a5[var_40f8bfdccfee51bf.index] = skillref;

    if(var_40f8bfdccfee51bf.var_c5f85fc80a76cf7c.var_eacbf2fc79e9e24d && var_40f8bfdccfee51bf.var_c5f85fc80a76cf7c.var_ed18e03af39a0e2e && !var_cc8f9a53a9ec507f) {
      self setscriptablepartstate(var_40f8bfdccfee51bf.var_c5f85fc80a76cf7c.var_eacbf2fc79e9e24d, var_40f8bfdccfee51bf.var_c5f85fc80a76cf7c.var_ed18e03af39a0e2e);
    }

    if(var_40f8bfdccfee51bf.var_c5f85fc80a76cf7c.fullscreenfx && !var_cc8f9a53a9ec507f) {
      var_67f2f3a09774e530 = self.visibilitymode.darkbackgroundvalue ? % "cer_vismode_nosaturation" : var_40f8bfdccfee51bf.var_c5f85fc80a76cf7c.fullscreenfx;
      utility::callsharedfunc(#"fullscreenfx", #"hash_382df7654f0561bd", {
        #postfxbundlename: var_67f2f3a09774e530
      }, 1, 1);
    }

    if(var_40f8bfdccfee51bf.var_c5f85fc80a76cf7c.var_e950df4b4ced9ad4 && !var_cc8f9a53a9ec507f) {
      self playsoundtoplayer(var_40f8bfdccfee51bf.var_c5f85fc80a76cf7c.var_e950df4b4ced9ad4, self);
    }

    if(!var_cc8f9a53a9ec507f) {
      switch (skillref) {
        case #"armor_upgrade":
        case #"health_upgrade":
        case #"move_speed_upgrade":
          if(level.var_858d230de58cc743.var_9dd001c13ad03813) {
            thread function_5e15678afc7595d4(2, level.var_5ff959d4abc65644[skillref][skilllevel].index + 1);
          }

          break;
        case #"damage_upgrade":
          if(level.var_858d230de58cc743.var_585583c11017b0fd) {
            thread function_5e15678afc7595d4(1, level.var_5ff959d4abc65644[skillref][skilllevel].index + 1, skilllevel + 1);
          }

          break;
      }
    }

    level callback::callback(#"hash_e2c6786dd2a9063", {
      #player: self, #skilllevel: skilllevel, #skillref: skillref
    });
  }

  if(success && var_b71462f80cd7fe1) {
    var_b05a7f83f28e157c = supers_mp::getsuperpointsneeded(undefined, slot);
    function_f8d85d3174f2e33c(slot, var_28328bfa2117a938, var_b05a7f83f28e157c);
  }

  var_9eb5d60136de1c65 = level.var_858d230de58cc743.var_89b06cbde19c889e ?? 7;

  if(var_40f8bfdccfee51bf.var_6040d5f43ca7a49a) {
    if(skilllevel == self.var_3ec847b9b5bb1abb) {
      self.var_fe6f091fe36c6136++;
    }

    if(self.var_fe6f091fe36c6136 >= var_9eb5d60136de1c65) {
      self.var_3ec847b9b5bb1abb++;
      self.var_fe6f091fe36c6136 = 0;
    }
  }

  function_fbf937639883bcf9(var_dca458d5323eaa16, var_b71462f80cd7fe1);

  if(level.var_5e13510a4bcb35a0) {
    function_d741797888dacd2b();
  }

  return success;
}

function private function_e364bf60e7c20ace(skillref, var_b71462f80cd7fe1) {
  assert(isDefined(level.var_5ff959d4abc65644[skillref]), getxhashsourcename(skillref) + "<dev string:x224>");

  if(!isPlayer(self)) {
    assertmsg("<dev string:x25e>");
    return;
  }

  var_dca458d5323eaa16 = function_94d827e7a50c6f1d(var_b71462f80cd7fe1);

  if(!isDefined(var_dca458d5323eaa16[skillref])) {
    return;
  }

  skill = var_dca458d5323eaa16[skillref];

  if(var_b71462f80cd7fe1) {
    abilityref = function_10da84f2bec77f8e(skillref);
    slot = abilityref == supers_mp::getcurrentsuperref(#"default") ? #"default" : #"tactical";
    var_b05a7f83f28e157c = supers_mp::getsuperpointsneeded(undefined, slot);
  }

  if(isDefined(skill)) {
    skillbundle = level.var_5ff959d4abc65644[skillref][skill];
    self.var_63607c42018684a5[skillbundle.index] = undefined;
    var_dca458d5323eaa16[skillref] = undefined;

    if(utility::issharedfuncdefined(skillref, #"hash_4aa03f4559ac50a5")) {
      [[utility::getsharedfunc(skillref, #"hash_4aa03f4559ac50a5")]](skillbundle);
    }

    function_9905db6daa265e8f(skillref);
  }

  if(var_b71462f80cd7fe1) {
    var_28328bfa2117a938 = supers_mp::getsuperpointsneeded(undefined, slot);
    function_f8d85d3174f2e33c(slot, var_b05a7f83f28e157c, var_28328bfa2117a938);
  }

  function_fbf937639883bcf9(var_dca458d5323eaa16, var_b71462f80cd7fe1);

  if(level.var_5e13510a4bcb35a0) {
    function_d741797888dacd2b();
  }

  function_be4b714df46ce505(skillref);
  level callback::callback(#"hash_428f65b6d51787a9", {
    #player: self, #skilllevel: skill, #skillref: skillref
  });
}

function function_3ceb333c50dbd4cb(skillref, skilllevel, var_fbd8edb1f5026b96, var_cc8f9a53a9ec507f = 0) {
  if(utility::callsharedfunc(#"skills", #"hash_7839ce6cac4cb514", skillref, skilllevel) == #"end_game" || utility::callsharedfunc(#"skills", #"hash_7839ce6cac4cb514", skillref, skilllevel) == #"nightmare") {
    var_6fca051780aa6ad1 = level.var_858d230de58cc743;

    if(var_6fca051780aa6ad1) {
      var_637b95f1b52fb538 = getscriptbundle(var_6fca051780aa6ad1.var_e59f229d9bf9be39);
      var_637b95f1b52fb538.ref = var_6fca051780aa6ad1.var_e59f229d9bf9be39;
      var_637b95f1b52fb538.isspecial = 1;
      self.skilltracks[var_637b95f1b52fb538.lootid] = var_637b95f1b52fb538;
    }
  }

  var_b71462f80cd7fe1 = isDefined(level.var_5ff959d4abc65644[skillref][#"hash_ebb99dc50d4aa1cf"]);
  return function_f2f16fdf16f40be1(skillref, skilllevel, var_b71462f80cd7fe1, var_fbd8edb1f5026b96, var_cc8f9a53a9ec507f);
}

function function_474a08a0c197134(skillref) {
  var_b71462f80cd7fe1 = isDefined(level.var_5ff959d4abc65644[skillref][#"hash_ebb99dc50d4aa1cf"]);
  function_e364bf60e7c20ace(skillref, var_b71462f80cd7fe1);
}

function function_39e0389c640eb3b8() {
  foreach(skillref, skilllevel in self.var_dca458d5323eaa16) {
    function_474a08a0c197134(skillref);
  }

  foreach(skillref, skilllevel in self.var_bcde97a1f15e0648) {
    function_474a08a0c197134(skillref);
  }
}

function private function_b4c5928391767e1(skillref) {
  if(isDefined(level.var_5ff959d4abc65644[skillref][self.var_dca458d5323eaa16[skillref]])) {
    return level.var_5ff959d4abc65644[skillref][self.var_dca458d5323eaa16[skillref]].index;
  } else if(isDefined(level.var_5ff959d4abc65644[skillref][self.var_bcde97a1f15e0648[skillref]])) {
    return level.var_5ff959d4abc65644[skillref][self.var_bcde97a1f15e0648[skillref]].index;
  }

  return 0;
}

function private function_d741797888dacd2b() {
  if(!level.var_5e13510a4bcb35a0 || !isDefined(self.var_dca458d5323eaa16)) {
    return;
  }

  var_bd0e40927c2db0d1 = getarraykeys(self.var_dca458d5323eaa16);

  for(i = 0; i < 5; i++) {
    var_be3fb4345470e4bd = function_b4c5928391767e1(var_bd0e40927c2db0d1[i]);

    if(var_be3fb4345470e4bd) {
      var_be3fb4345470e4bd += 1;
    } else {
      var_be3fb4345470e4bd = 0;
    }

    omnvarindex = i + 1;
  }

  var_bd0e40927c2db0d1 = getarraykeys(self.var_bcde97a1f15e0648);

  for(i = 0; i < 2; i++) {
    var_be3fb4345470e4bd = function_b4c5928391767e1(var_bd0e40927c2db0d1[i]);

    if(var_be3fb4345470e4bd) {
      var_be3fb4345470e4bd += 1;
    } else {
      var_be3fb4345470e4bd = 0;
    }

    omnvarindex = i + 1;
  }
}

function function_81f3b7bf3ffade1e(var_217231e4e27f898a) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  assert(var_217231e4e27f898a.duration > 0, "<dev string:x2c9>");
  val::set(var_217231e4e27f898a.id, "damage", 0);
  val::set(var_217231e4e27f898a.id, "damage_protection_omnvar", "ui_squadmate_show_damage_protection_" + self.sessionuimemberindex);

  if(var_217231e4e27f898a.scriptable_part && var_217231e4e27f898a.var_332214a1d7a1cdf5) {
    self setscriptablepartstate(var_217231e4e27f898a.scriptable_part, var_217231e4e27f898a.var_332214a1d7a1cdf5, 0);
  }

  if(var_217231e4e27f898a.var_9ac1e827a58377e3) {
    val::set(var_217231e4e27f898a.id, "damage_protection_pgb_post_fx", var_217231e4e27f898a.var_9ac1e827a58377e3);
  }

  wait var_217231e4e27f898a.duration;
  val::reset(var_217231e4e27f898a.id, "damage");
  val::reset(var_217231e4e27f898a.id, "damage_protection_omnvar");

  if(var_217231e4e27f898a.scriptable_part && var_217231e4e27f898a.var_15e4e2ed38ff71d1) {
    self setscriptablepartstate(var_217231e4e27f898a.scriptable_part, var_217231e4e27f898a.var_15e4e2ed38ff71d1, 0);
  }

  if(var_217231e4e27f898a.var_9ac1e827a58377e3) {
    val::reset(var_217231e4e27f898a.id, "damage_protection_pgb_post_fx");
  }
}

function function_67768d59fa121be2() {
  utility::callsharedfunc(#"hint", #"add_simple", "hint_skills_use", &"sat_ob/hint_skills_use", 10, undefined, undefined, undefined, undefined, 0);
}

function function_4be523713b8258fe(validplayers, var_3fce18cde0e8b5a0) {
  if(var_3fce18cde0e8b5a0) {
    return;
  }

  if(isautopilot(self)) {
    self notify(#"hash_ecda19d4dee34737");
  }

  foreach(player in validplayers) {
    if(getdvarint(@ "hash_7d59269051759e99", 1)) {
      player thread function_67768d59fa121be2();
    }

    if(getdvarint(@ "hash_7d59269051759e99", 1)) {
      player utility::callsharedfunc(#"hint", #"close", "hint_skills_use", 1);
    }

    var_64a78aa9b96cf074 = self.var_4971bba44f275df == "CORE_UPGRADE" ? level.var_858d230de58cc743.var_edbeb4ea6310eacd : level.var_858d230de58cc743.var_cb94ecdeeec42c5e;

    if(var_64a78aa9b96cf074) {
      player playsoundtoplayer(var_64a78aa9b96cf074, player);
    }

    player function_490747a9a77e888f();
  }
}

function function_2400e270530f4ac8(powertier) {
  var_a3f9f12d730c3d24 = 0;

  foreach(track in self.skilltracks) {
    if(!track.isspecial) {
      var_a3f9f12d730c3d24++;
    }
  }

  rule = level.var_4281aa3f0598bb1a["AT"][powertier];
  var_5f9ddbb27b1ddd36 = !isDefined(rule.var_b3b708bfeab41332) || self.var_ed1c1b178bc1175b >= rule.var_b3b708bfeab41332;
  var_8bcc1968343d1daa = !isDefined(rule.var_104780e73f6503de) || var_a3f9f12d730c3d24 == rule.var_104780e73f6503de;

  if(rule && var_5f9ddbb27b1ddd36 && var_8bcc1968343d1daa) {
    return rule;
  }

  foreach(rule in level.var_4281aa3f0598bb1a["EVERY"]) {
    var_5f9ddbb27b1ddd36 = !isDefined(rule.var_b3b708bfeab41332) || self.var_ed1c1b178bc1175b >= rule.var_b3b708bfeab41332;

    if(!var_5f9ddbb27b1ddd36) {
      continue;
    }

    var_8bcc1968343d1daa = !isDefined(rule.var_104780e73f6503de) || var_a3f9f12d730c3d24 == rule.var_104780e73f6503de;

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

    var_8bcc1968343d1daa = !isDefined(rule.var_104780e73f6503de) || var_a3f9f12d730c3d24 == rule.var_104780e73f6503de;

    if(!var_8bcc1968343d1daa) {
      continue;
    }

    if(powertier > rule.var_357fcbfb5c1b355f) {
      return rule;
    }
  }
}

function function_490747a9a77e888f() {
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
      function_c78e9f8ae3241430(self.powertier);

      if(!self.var_37fab1707f1681e8[0] && !self.var_37fab1707f1681e8[1]) {
        return 0;
      }
    }

    var_ee9dd6c37c4bb99b = function_83c59fc41162abe0();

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
    function_474a08a0c197134(var_1422241c481ccc9c.skillref);
    waitframe();
  }

  success = function_3ceb333c50dbd4cb(var_1422241c481ccc9c.skillref, var_1422241c481ccc9c.skilllevel);

  if(success) {
    if(var_7c3fd989c22cef86) {
      self.skilltracks[var_7c3fd989c22cef86.lootid] = var_7c3fd989c22cef86;
      self.pers["mostRecentSkillTrackLootID"] = var_7c3fd989c22cef86.lootid;
    }

    self.var_37fab1707f1681e8 = undefined;
    self.var_bebfa3d6ed66382e = undefined;
    function_c78e9f8ae3241430(self.powertier + 1);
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

  function_fabba520fe40e6ff(var_2a1677bd8ea533f9, var_1422241c481ccc9c, var_f916a5e9f77dd0ba, var_7d10ecea58bfbce0);
  return 1;
}

function function_fabba520fe40e6ff(var_2a1677bd8ea533f9, var_1422241c481ccc9c, var_f916a5e9f77dd0ba, var_7d10ecea58bfbce0) {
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

function function_7162b32a8fde6a4f(skill, var_e0aff8dcfb71c26c, forceupdate) {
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

function function_83c59fc41162abe0() {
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

  thread function_b1d911affb2a567d();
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

function function_a463aa654aa04df(params) {
  self notify(#"ob_skill_select_intro_complete");
}

function function_b1d911affb2a567d() {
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

function function_c78e9f8ae3241430(powertier) {
  var_acecf1de8ec2250a = self.var_ed1c1b178bc1175b < 3 ? 61 : 77;

  if(powertier >= var_acecf1de8ec2250a) {
    return;
  }

  if(self.var_6e6abd7fa4d7b630) {
    function_307fa41bfe51d3ea(self.var_6e6abd7fa4d7b630);
    self.var_6e6abd7fa4d7b630 = undefined;
  }

  if(!self.var_37fab1707f1681e8 || self.var_37fab1707f1681e8.size < 1) {
    var_31f73ed4015fc20d = function_2400e270530f4ac8(powertier);

    if(var_31f73ed4015fc20d) {
      function_307fa41bfe51d3ea(var_31f73ed4015fc20d.skillchoice);

      if(!self.var_37fab1707f1681e8 || self.var_37fab1707f1681e8.size < 1) {
        function_307fa41bfe51d3ea(var_31f73ed4015fc20d.var_cd884d4fa8fa3e72);
      }
    }
  }

  if(!self.var_37fab1707f1681e8 || self.var_37fab1707f1681e8.size < 1) {
    self.var_832e4f138f18c200 = self.var_4971bba44f275df;
    self.var_4971bba44f275df = "SKILL";
    self.var_37fab1707f1681e8 = self.var_37fab1707f1681e8 ?? [];
    var_f8bdfd2e38f5b96e = function_9db2a258fabfc063();
    self.var_37fab1707f1681e8 = function_c01f39e8bab4ca61(var_f8bdfd2e38f5b96e[0], var_f8bdfd2e38f5b96e[1]);
  }

  assert(isDefined(self.var_37fab1707f1681e8[0]) || isDefined(self.var_37fab1707f1681e8[1]), "<dev string:x2f0>" + powertier + "<dev string:x9c>");
}

function function_307fa41bfe51d3ea(var_31f73ed4015fc20d) {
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

        var_c4367d558c2a2c33 = function_945fd105982c7a2d(track);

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
        assertmsg("<dev string:x319>");
        function_1c870c7d7bf3805b();
      }

      self.var_832e4f138f18c200 = self.var_4971bba44f275df;
      self.var_4971bba44f275df = "NEW_TRACK";
      return;
    case #"hash_49ba77d7d34edcbc":
      var_6fca051780aa6ad1 = level.var_858d230de58cc743;

      if(var_6fca051780aa6ad1) {
        var_4e18ee5e7c3b2610 = getscriptbundle(var_6fca051780aa6ad1.var_4e18ee5e7c3b2610);
        function_d7df18fe4eb0664(var_4e18ee5e7c3b2610, 0);
      }

      self.var_832e4f138f18c200 = self.var_4971bba44f275df;
      self.var_4971bba44f275df = "CORE_UPGRADE";
      return;
    case #"hash_bc40f2488f923f8f":
      var_6fca051780aa6ad1 = level.var_858d230de58cc743;

      if(var_6fca051780aa6ad1) {
        var_11ecb72c7a1353cf = getscriptbundle(var_6fca051780aa6ad1.var_4e18ee5e7c3b2610);
        function_d7df18fe4eb0664(var_11ecb72c7a1353cf, 1);
      }

      self.var_832e4f138f18c200 = self.var_4971bba44f275df;
      self.var_4971bba44f275df = "CORE_UPGRADE";
      return;
  }
}

function function_1c870c7d7bf3805b() {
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

    var_c4367d558c2a2c33 = function_945fd105982c7a2d(track);

    if(var_c4367d558c2a2c33) {
      var_37fab1707f1681e8[var_37fab1707f1681e8.size] = var_c4367d558c2a2c33;
      var_bebfa3d6ed66382e[var_bebfa3d6ed66382e.size] = track;
    }
  }

  self.var_37fab1707f1681e8 = var_37fab1707f1681e8;
  self.var_bebfa3d6ed66382e = var_bebfa3d6ed66382e;
}

function function_1056397d183afee(skillref, skilllevel) {
  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];

  if(!skillbundle) {
    return false;
  }

  if(skillbundle.var_6040d5f43ca7a49a && skilllevel > self.var_3ec847b9b5bb1abb) {
    return false;
  }

  return true;
}

function function_9db2a258fabfc063() {
  var_f8bdfd2e38f5b96e = [];
  var_b352b95918a87716 = [];

  foreach(skilltrack in self.skilltracks) {
    var_5ae489862927355f = function_1e9bbdf2ff12b4dd(skilltrack);
    var_f2cfc0d168f95329 = var_5ae489862927355f + 1;
    oncooldown = 0;

    foreach(skill in skilltrack.skills) {
      if(skill.disabled) {
        continue;
      }

      if(self.var_1a158b8a4f9dd2a6[skill.skillref]) {
        oncooldown = 1;
        self.var_1a158b8a4f9dd2a6[skill.skillref]--;
      }

      skilllevel = function_a0694c3a04745afc(skill.skillref);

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
    var_67d6050176dd3fed = function_4ddf4d17fa6a3b5(var_b352b95918a87716);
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

function function_4ddf4d17fa6a3b5(var_b352b95918a87716) {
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

function function_945fd105982c7a2d(skilltrack) {
  foreach(skill in skilltrack.skills) {
    if(skill.var_361cdcaa190a34e3) {
      return level.var_5ff959d4abc65644[skill.skillref][0];
    }
  }
}

function function_b2c1c2ef3774920d(skilltrack) {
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

function function_d7df18fe4eb0664(track, var_724373ee50501687) {
  var_f36a6a2717cd987c = "";
  var_f36a6d2717cd9f15 = "";
  var_a5c28ab68469597b = 10;
  var_a5c28bb684695bae = 10;
  var_7040e1db02238e4c = 1;
  var_f3f3b985f0419a73 = [];
  var_fb85e0e05f7ec0f7 = arrayrandomize(track.skills);

  foreach(skill in var_fb85e0e05f7ec0f7) {
    upgraderef = skill.skillref;
    upgradelevel = function_a0694c3a04745afc(upgraderef);

    if(upgradelevel > 0) {
      var_7040e1db02238e4c = 0;
    }

    if(upgradelevel > var_a5c28ab68469597b && upgradelevel > var_a5c28bb684695bae) {
      continue;
    }

    if(!function_1056397d183afee(upgraderef, upgradelevel)) {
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

function function_a0694c3a04745afc(skillref) {
  upgradelevel = 0;

  if(self.var_dca458d5323eaa16 && isDefined(self.var_dca458d5323eaa16[skillref])) {
    upgradelevel = self.var_dca458d5323eaa16[skillref] + 1;
  }

  return upgradelevel;
}

function function_5c3dbee52a9cdc5b() {
  self endon(#"death_or_disconnect");
  var_631574f297e4a5e5 = 0;

  while(self.var_33d186df2677b56f[var_631574f297e4a5e5]) {
    nextsplash = self.var_33d186df2677b56f[var_631574f297e4a5e5];
    function_6c4914123ec70d29(nextsplash.var_776a745bfc69a995, nextsplash.splashindex, nextsplash.skilllevel);
    var_631574f297e4a5e5++;
    waitframe();
  }

  self.var_33d186df2677b56f = undefined;
  self.var_94f813c2f06c5b75 = undefined;
}

function function_5e15678afc7595d4(var_776a745bfc69a995, splashindex, skilllevel) {
  newsplash = spawnStruct();
  newsplash.var_776a745bfc69a995 = var_776a745bfc69a995 ?? 0;
  newsplash.splashindex = splashindex ?? 0;
  newsplash.skilllevel = skilllevel ?? 0;

  if(!self.var_33d186df2677b56f) {
    self.var_33d186df2677b56f = [];
    self.var_94f813c2f06c5b75 = 0;
    self.var_33d186df2677b56f[self.var_94f813c2f06c5b75] = newsplash;
    self.var_94f813c2f06c5b75++;
    thread function_5c3dbee52a9cdc5b();
    return;
  }

  self.var_33d186df2677b56f[self.var_94f813c2f06c5b75] = newsplash;
  self.var_94f813c2f06c5b75++;
}

function function_6c4914123ec70d29(var_776a745bfc69a995, splashindex, skilllevel) {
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

function function_9d7c461c00f2f588(var_8c5067d0870248c8, var_cc8f9a53a9ec507f = 0) {
  self notify(#"hash_d631b4e455021d7b");
  self endon(#"hash_d631b4e455021d7b");
  assert(isPlayer(self));
  assert(isDefined(var_8c5067d0870248c8));
  player = self;
  player endon(#"disconnect");

  while(!isDefined(player.var_dca458d5323eaa16)) {
    waitframe();
  }

  player function_157d37ad31db9592();
  player.var_8c5067d0870248c8 = var_8c5067d0870248c8;
  squad = teams::function_72b89edf6b47c40a(player);

  if(isDefined(squad)) {
    squad.var_8c5067d0870248c8 = var_8c5067d0870248c8;
  }

  if(var_8c5067d0870248c8 > 0) {
    var_ce441c5dd91822a = level.var_bb86f77304f193c4.var_b048aaa76b661eb8[var_8c5067d0870248c8 - 1];
  }

  var_63f5d251ce5e4cc7 = level.var_bb86f77304f193c4.var_b048aaa76b661eb8[var_8c5067d0870248c8];
  var_223e3017a8acb28d = var_63f5d251ce5e4cc7.var_9863884f2d02bf19;

  if(var_223e3017a8acb28d) {
    skillbundle = level.var_5ff959d4abc65644[#"health_upgrade"][var_223e3017a8acb28d - 1];

    if(isDefined(skillbundle)) {
      var_89e0d5bc7859d615 = var_ce441c5dd91822a && var_ce441c5dd91822a.var_9863884f2d02bf19 != var_63f5d251ce5e4cc7.var_9863884f2d02bf19;
      function_3ceb333c50dbd4cb(skillbundle.skillref, skillbundle.skilllevel, undefined, var_cc8f9a53a9ec507f || !var_89e0d5bc7859d615);
    }
  }

  var_3a7fb967d38eca8 = var_63f5d251ce5e4cc7.var_60de73fc67dffea8;

  if(var_3a7fb967d38eca8) {
    skillbundle = level.var_5ff959d4abc65644[#"armor_upgrade"][var_3a7fb967d38eca8 - 1];

    if(isDefined(skillbundle)) {
      var_89e0d5bc7859d615 = var_ce441c5dd91822a && var_ce441c5dd91822a.var_60de73fc67dffea8 != var_63f5d251ce5e4cc7.var_60de73fc67dffea8;
      function_3ceb333c50dbd4cb(skillbundle.skillref, skillbundle.skilllevel, undefined, var_cc8f9a53a9ec507f || !var_89e0d5bc7859d615);
    }
  }

  var_4e511b604e8b02c8 = var_63f5d251ce5e4cc7.var_e85dfdcd7b1359c8;

  if(var_4e511b604e8b02c8) {
    skillbundle = level.var_5ff959d4abc65644[#"move_speed_upgrade"][var_4e511b604e8b02c8 - 1];

    if(isDefined(skillbundle)) {
      var_89e0d5bc7859d615 = var_ce441c5dd91822a && var_ce441c5dd91822a.var_e85dfdcd7b1359c8 != var_63f5d251ce5e4cc7.var_e85dfdcd7b1359c8;
      function_3ceb333c50dbd4cb(skillbundle.skillref, skillbundle.skilllevel, undefined, var_cc8f9a53a9ec507f || !var_89e0d5bc7859d615);
    }
  }

  var_51a31e11c3f6b95a = var_63f5d251ce5e4cc7.var_4d17635b3a5e4eae;

  if(var_51a31e11c3f6b95a) {
    skillbundle = level.var_5ff959d4abc65644[#"damage_upgrade"][var_51a31e11c3f6b95a - 1];

    if(isDefined(skillbundle)) {
      var_89e0d5bc7859d615 = var_ce441c5dd91822a && var_ce441c5dd91822a.var_4d17635b3a5e4eae != var_63f5d251ce5e4cc7.var_4d17635b3a5e4eae;
      function_3ceb333c50dbd4cb(skillbundle.skillref, skillbundle.skilllevel, undefined, var_cc8f9a53a9ec507f || !var_89e0d5bc7859d615);
    }
  }

  var_7f056493a27459cb = var_63f5d251ce5e4cc7.var_ce3ce9809563cd53;

  if(var_7f056493a27459cb) {
    skillbundle = level.var_5ff959d4abc65644[#"equipment_hound"][var_7f056493a27459cb - 1];

    if(isDefined(skillbundle)) {
      function_3ceb333c50dbd4cb(skillbundle.skillref, skillbundle.skilllevel, undefined, var_cc8f9a53a9ec507f);
    }
  }
}

function function_eee81c6c2c7fdb3(var_64bb57aa2d6e8b35) {
  var_8c5067d0870248c8 = var_64bb57aa2d6e8b35.var_8c5067d0870248c8 ?? 0;
  var_8c5067d0870248c8++;

  foreach(player in var_64bb57aa2d6e8b35.players) {
    player function_9d7c461c00f2f588(var_8c5067d0870248c8);
  }
}

function function_157d37ad31db9592() {
  self notify(#"hash_13bddce4e64956bf");

  if(ob_skill_select::function_184eb6a2bf8dfc06()) {
    ob_skill_select::function_5f1a80de4407a33d();
  }

  if(self.var_dca458d5323eaa16) {
    var_bd0e40927c2db0d1 = getarraykeys(self.var_dca458d5323eaa16);

    foreach(skillref in var_bd0e40927c2db0d1) {
      function_474a08a0c197134(skillref);
    }
  }

  if(self.var_bcde97a1f15e0648) {
    var_bd0e40927c2db0d1 = getarraykeys(self.var_bcde97a1f15e0648);

    foreach(skillref in var_bd0e40927c2db0d1) {
      function_474a08a0c197134(skillref);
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
  function_c78e9f8ae3241430(self.powertier);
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

function private function_6729084538d6c006(params) {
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
    assertmsg("<dev string:x341>" + startingpoint + "<dev string:x357>");
    return;
  }

  function_157d37ad31db9592();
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
        function_3ceb333c50dbd4cb(skillbundle.skillref, skillbundle.maxSkillLevel, 1);
      }
    }

    return;
  }

  if(var_677db37a5f4f35a7.jailbreak) {
    common_item::function_61c2c0251e742ffd(var_677db37a5f4f35a7.jailbreak, undefined, common_item::function_b5f9898fe07a29f9(self));
  }
}

function function_3e90b486de426409(params, range) {
  self notify(#"hash_50c8e227b0a7e4");
  self endon(#"hash_50c8e227b0a7e4");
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
      assert(var_4907115f242fa3f4, "<dev string:x370>");
      break;
    case 1:
      var_4907115f242fa3f4 = var_56af95c2bb8c7c4e.var_8aee522e9d0a8d73[startingpoint - 1];
      assert(var_4907115f242fa3f4, "<dev string:x3a3>");
      break;
    case 2:
      var_4907115f242fa3f4 = var_56af95c2bb8c7c4e.var_c358acd4b1426868[startingpoint - 1];
      assert(var_4907115f242fa3f4, "<dev string:x3d4>");
      break;
    case 3:
      var_4907115f242fa3f4 = var_56af95c2bb8c7c4e.heavyloadouts[startingpoint - 1];
      assert(var_4907115f242fa3f4, "<dev string:x406>");
      break;
  }

  if(isDefined(var_4907115f242fa3f4)) {
    function_157d37ad31db9592();
    weapon = var_4907115f242fa3f4.weapon;

    if(weapon) {
      spawnoptions = common_item::function_b5f9898fe07a29f9(self);
      item = common_item::function_61c2c0251e742ffd(weapon, undefined, spawnoptions);
      common_item::function_2b5e2ff57d5f392(item, 0, 0);
    }

    var_923fd4a599a5a6a1 = var_4907115f242fa3f4.var_51a31e11c3f6b95a;

    if(var_923fd4a599a5a6a1) {
      var_25eeb74d40ac850 = getscriptbundle(var_923fd4a599a5a6a1);
      function_3ceb333c50dbd4cb(var_25eeb74d40ac850.skillref, var_25eeb74d40ac850.skilllevel);
    }

    var_fc5d2ed6b9b1f01a = var_4907115f242fa3f4.var_7f056493a27459cb;

    if(var_fc5d2ed6b9b1f01a) {
      var_f2bea4b59e0a9d63 = getscriptbundle(var_fc5d2ed6b9b1f01a);
      function_3ceb333c50dbd4cb(var_f2bea4b59e0a9d63.skillref, var_f2bea4b59e0a9d63.skilllevel);
    }

    var_ed2582865088ff10 = var_4907115f242fa3f4.var_223e3017a8acb28d;

    if(var_ed2582865088ff10) {
      var_3cae7e4d4201cbc9 = getscriptbundle(var_ed2582865088ff10);
      function_3ceb333c50dbd4cb(var_3cae7e4d4201cbc9.skillref, var_3cae7e4d4201cbc9.skilllevel);
    }

    armorupgrade = var_4907115f242fa3f4.var_3a7fb967d38eca8;

    if(armorupgrade) {
      var_17ea5aa551181ce2 = getscriptbundle(armorupgrade);
      function_3ceb333c50dbd4cb(var_17ea5aa551181ce2.skillref, var_17ea5aa551181ce2.skilllevel);
    }

    var_80cfd8a6b0b66f8b = var_4907115f242fa3f4.var_4e511b604e8b02c8;

    if(var_80cfd8a6b0b66f8b) {
      var_dee0f6fe0c450382 = getscriptbundle(var_80cfd8a6b0b66f8b);
      function_3ceb333c50dbd4cb(var_dee0f6fe0c450382.skillref, var_dee0f6fe0c450382.skilllevel);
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
      var_7e39406e9f90be93 = function_945fd105982c7a2d(skilltrack);
      function_3ceb333c50dbd4cb(var_7e39406e9f90be93.skillref, var_7e39406e9f90be93.skilllevel);
      self.skilltracks[skilltrack.lootid] = skilltrack;
      self.var_b69f1a7fa1467663[skilltrack.lootid] = 1;
      self.pers["mostRecentSkillTrackLootID"] = skilltrack.lootid;
      var_d1bd2c89a4901298--;
    }

    var_ce85a46d49696e2b = getdvarint(@ "hash_fa536bc1c4c0d1ac", 0);

    for(i = 0; i < var_d1bd2c89a4901298; i++) {
      var_f8bdfd2e38f5b96e = function_9db2a258fabfc063()[0];
      var_f8bdfd2e38f5b96e = arrayrandomize(var_f8bdfd2e38f5b96e);
      skillbundle = var_f8bdfd2e38f5b96e[0];

      if(var_ce85a46d49696e2b) {
        function_474a08a0c197134(skillbundle.skill.skillref);
      }

      function_3ceb333c50dbd4cb(skillbundle.skill.skillref, skillbundle.skilllevel);
    }

    var_2d4bf2d42af5448d = utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_20f154cc7ce486fe");
    namespace_cfae64f3a0392b9e::function_69df1bfb965b995d(var_2d4bf2d42af5448d, 0);
    namespace_cfae64f3a0392b9e::function_75cc84297f5ba7ab();
    self.var_37fab1707f1681e8 = undefined;
    self.var_bebfa3d6ed66382e = undefined;
    var_acecf1de8ec2250a = self.var_ed1c1b178bc1175b < 3 ? 61 : 77;

    if(self.powertier < var_acecf1de8ec2250a) {
      function_c78e9f8ae3241430(self.powertier);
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

function private function_673f33f699d531fb(skillref, skilllevel) {
  if(!skillref) {
    assertmsg("<dev string:x433>");
    return;
  }

  if(!isDefined(skilllevel)) {
    assertmsg("<dev string:x461>");
    return;
  }

  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];

  if(!skillbundle) {
    assertmsg("<dev string:x491>" + getxhashsourcename(skillref));
    return;
  }

  return skillbundle;
}

function function_c204d8ef571d19c0(skillref, skilllevel) {
  skillbundle = function_673f33f699d531fb(skillref, skilllevel);

  if(!skillbundle) {
    assertmsg("<dev string:x4c5>" + getxhashsourcename(skillref));
    return 0;
  }

  lootid = skillbundle.lootid;

  if(!isDefined(lootid)) {
    assertmsg("<dev string:x4f9>" + getxhashsourcename(skillref));
    return 0;
  }

  return lootid;
}

function function_84e3ce8b5ae14ff(skillref, skilllevel) {
  skillbundle = function_673f33f699d531fb(skillref, skilllevel);

  if(!skillbundle) {
    assertmsg("<dev string:x529>" + getxhashsourcename(skillref));
    return;
  }

  skillcategory = skillbundle.skillcategory;

  if(!isxhash(skillbundle.skillcategory)) {
    skillcategory = tolower(skillcategory);
    skillcategory = getxhash(skillcategory);
  }

  return skillcategory;
}

function function_feeccf386ffe759c(skillref, skilllevel) {
  skillbundle = function_673f33f699d531fb(skillref, skilllevel);

  if(!skillbundle) {
    assertmsg("<dev string:x55f>" + getxhashsourcename(skillref));
    return;
  }

  return loot::function_c09d31266119497d(skillbundle.rarity);
}

function function_6b10df256881fc0b(weapon) {
  var_5e9f79c4da501125 = level.var_7b319720bc04b783[weapon.basenamehash];

  if(!var_5e9f79c4da501125) {
    var_5e9f79c4da501125 = self.skillref;
  }

  return var_5e9f79c4da501125;
}

function private function_32b77c2b9dea06a8() {
  function_4be523713b8258fe(level.players);
}

function private function_5abdd3998e36d767() {
  var_2007867e0cbe557a = game_utility::getgametype() != "<dev string:x598>";

  if(var_2007867e0cbe557a) {
    devgui::function_9082edeb5db93280("<dev string:x59b>");
    devgui::add_devgui_command("<dev string:x5a6>", "<dev string:x5b1>", -1);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x5d1>", "<dev string:x5dd>", &function_32b77c2b9dea06a8);

    foreach(skillref, var_eb5c88c4a11f25e8 in level.var_5ff959d4abc65644) {
      var_e5cfb0667f6d0934 = getxhashsourcename(skillref);

      foreach(tier, skill in var_eb5c88c4a11f25e8) {
        devgui::add_devgui_command("<dev string:x5f5>" + var_e5cfb0667f6d0934 + "<dev string:x5fd>" + tier, "<dev string:x604>" + var_e5cfb0667f6d0934 + "<dev string:x620>" + tier);
      }

      devgui::add_devgui_command("<dev string:x5f5>" + var_e5cfb0667f6d0934 + "<dev string:x640>", "<dev string:x648>" + var_e5cfb0667f6d0934 + "<dev string:x666>", -1);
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
      thread function_5a1b92e3376e1474(var_8dc1e280c03c37f1, var_79ab9254f57009f0[#"bot_give_skill_ref"], var_79ab9254f57009f0[#"bot_give_skill_level"]);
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
      var_d45e0fbb266f3b6d function_474a08a0c197134(var_4b0fc059ddb7ae58);
    }

    var_d45e0fbb266f3b6d function_3ceb333c50dbd4cb(var_4b0fc059ddb7ae58, skill_level);
    waitframe();
  }
}

function private function_cfaedd2455abc1a4(var_8dc1e280c03c37f1, var_3b07fca6dc832267, skill_level) {
  var_b1970586fa5fa5a0 = getxhash(var_3b07fca6dc832267);
  var_ce85a46d49696e2b = getdvarint(@ "hash_fa536bc1c4c0d1ac", 0);

  if(var_ce85a46d49696e2b) {
    foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
      var_978db2f80b412138 function_474a08a0c197134(var_b1970586fa5fa5a0);
    }

    waitframe();
  }

  foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
    var_978db2f80b412138 function_3ceb333c50dbd4cb(var_b1970586fa5fa5a0, skill_level);
    var_978db2f80b412138 iprintlnbold("Granted skill: " + var_3b07fca6dc832267 + ", Tier " + skill_level + " (player facing: Tier " + skill_level + 1 + ")");
    waitframe();
  }
}

function private function_3545c4fa07d9cd97(var_8dc1e280c03c37f1, var_4cbe115296f90f3, var_71a8018923c391c6) {
  var_868f8bff659ca714 = getxhash(var_4cbe115296f90f3);
  var_ce85a46d49696e2b = getdvarint(@ "hash_fa536bc1c4c0d1ac", 0);

  if(var_ce85a46d49696e2b) {
    foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
      var_978db2f80b412138 function_474a08a0c197134(var_868f8bff659ca714);
    }

    waitframe();
  }

  foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
    var_978db2f80b412138 function_3ceb333c50dbd4cb(var_868f8bff659ca714, var_71a8018923c391c6);
    var_978db2f80b412138 iprintlnbold("Granted skill: " + var_4cbe115296f90f3 + ", Tier " + var_71a8018923c391c6 + " (player facing: Tier " + var_71a8018923c391c6 + 1 + ")");
    waitframe();
  }
}

function private function_22135cc918df2af5(var_8dc1e280c03c37f1, var_50432716cc5e859a) {
  var_4fb7081d1f621291 = getxhash(var_50432716cc5e859a);

  foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
    var_978db2f80b412138 function_474a08a0c197134(var_4fb7081d1f621291);
    var_978db2f80b412138 iprintlnbold("Removed skill: " + var_50432716cc5e859a);
    waitframe();
  }
}

function private function_60478782bf766bd5(var_8dc1e280c03c37f1) {
  foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
    var_978db2f80b412138 function_39e0389c640eb3b8();
    var_978db2f80b412138 iprintlnbold("Removed all skills");
    waitframe();
  }
}