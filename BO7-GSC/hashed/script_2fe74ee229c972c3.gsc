/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2fe74ee229c972c3.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_49e4a4c208f44b76;
#using script_59143e62a1ecdc59;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\supers;

#namespace namespace_8b05698ba9b8c9de;

function autoexec main() {
  if(!getdvarint(@ "hash_a9e966a0d3e4c6bb", 0)) {
    return;
  }

  if(!(level.gametypebundle.skills.enableskills ?? level.gamemodebundle.enableskills)) {
    return;
  }

  level.var_5ff959d4abc65644 = [];
  level.var_7b319720bc04b783 = [];
  var_53186a089b55f4a4 = level.gametypebundle.skills.skill_list ?? level.gamemodebundle.skill_list;

  if(isDefined(var_53186a089b55f4a4)) {
    var_f86fde98285acb67 = getscriptbundle(var_53186a089b55f4a4);
    assert(isDefined(var_f86fde98285acb67), getxhashsourcename(var_53186a089b55f4a4) + "<dev string:x24>");
    skills = var_f86fde98285acb67.skills ?? [];

    foreach(index, var_33e23af1f5f389d1 in skills) {
      skill = var_33e23af1f5f389d1.skill;

      if(skill) {
        level function_1c254b725136220f(skill, index);
      }
    }

    var_f6815ee7c02481fd = var_f86fde98285acb67.var_f6815ee7c02481fd ?? [];

    foreach(index, var_33e23af1f5f389d1 in var_f6815ee7c02481fd) {
      skill = var_33e23af1f5f389d1.skill;

      if(skill) {
        level function_1c254b725136220f(skill, index);
      }
    }
  }

  level thread function_6e917301c3abad5();

  level.var_b42dd05a19f65257 = &init;

  if(level.gametypebundle.var_858d230de58cc743) {
    level.var_858d230de58cc743 = getscriptbundle(level.gametypebundle.var_858d230de58cc743);
  }

  function_5abdd3998e36d767();

  if(getbuildversion() != "SHIP") {
    level thread function_60251d3506f7495();
  }
}

function private function_1c254b725136220f(skill, var_be3fb4345470e4bd) {
  skillbundle = getscriptbundle(skill);
  skillbundle = function_12555e7d94002a8(skillbundle);
  assert(skillbundle, getxhashsourcename(skill) + "<dev string:x3b>");

  if(!skillbundle) {
    return;
  }

  skillbundle.index = var_be3fb4345470e4bd;
  assert(!level.var_5ff959d4abc65644[skillbundle.skillref][skillbundle.skilllevel], getxhashsourcename(skillbundle.skillref) + "<dev string:x54>" + skillbundle.skilllevel + "<dev string:x67>" + getxhashsourcename(skill) + "<dev string:x80>");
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

function init() {
  foreach(var_5b3a86db42edd3e1 in level.var_86bd886a4ac78dd8) {
    [[var_5b3a86db42edd3e1]]();
  }

  namespace_64a89dd78801462c::init();
  level function_4b29bd1a99467937();
  level function_b0164324d65dff5();
  level callback::add(#"player_death", &function_6235000978d59411);
  level callback::add(#"player_spawned", &function_9e18ccbb29fa31f4);
  utility::registersharedfunc(#"skills", #"hash_81c597e30e6a6cd1", &function_de6dd9dbcc405135);
  utility::registersharedfunc(#"skills", #"hash_3ef454ea7778895e", &function_9e89d12cb994c6e2);
  utility::registersharedfunc(#"skills", #"hash_caf936d46b7e8c96", &function_8d4955e34f89528a);
  utility::registersharedfunc(#"skills", #"hash_6dc9835d47a52b35", &function_9806153ccc39456e);
}

function function_b667da63ece9b966(var_ad2af75586eccea4, initfunc) {
  if(!isxhash(var_ad2af75586eccea4)) {
    assertmsg(var_ad2af75586eccea4 + "<dev string:x82>");
    return;
  }

  if(!isfunction(initfunc)) {
    assertmsg("<dev string:x9b>");
    return;
  }

  if(!isDefined(level.var_86bd886a4ac78dd8)) {
    level.var_86bd886a4ac78dd8 = [];
  }

  assert(!isDefined(level.var_86bd886a4ac78dd8[var_ad2af75586eccea4]), getxhashsourcename(var_ad2af75586eccea4) + "<dev string:xe7>");
  level.var_86bd886a4ac78dd8[var_ad2af75586eccea4] = initfunc;
}

function private function_12555e7d94002a8(scriptbundle) {
  if(!isstruct(scriptbundle)) {
    assert("<dev string:xfc>");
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

function private function_b0164324d65dff5() {
  var_960f09b05d213628 = level.var_5ff959d4abc65644;

  foreach(skillref, var_74aee428cb08847c in var_960f09b05d213628) {
    foreach(skillbundle in var_74aee428cb08847c) {
      var_ce0e488781b25679 = level utility::callsharedfunc(skillref, #"hash_8698c290a2e85469", skillbundle);

      if(var_ce0e488781b25679) {
        assert(isarray(var_ce0e488781b25679), "<dev string:x122>");

        foreach(weapon in var_ce0e488781b25679) {
          level.var_7b319720bc04b783[getxhashasset(weapon)] = skillref;
        }
      }
    }
  }
}

function private function_4b29bd1a99467937() {
  foreach(skillref, var_74aee428cb08847c in level.var_5ff959d4abc65644) {
    exists = utility::issharedfuncdefined(skillref, #"hash_f89602d29c289ca4");

    if(exists) {
      foreach(skillbundle in var_74aee428cb08847c) {
        utility::callsharedfunc(skillref, #"hash_f89602d29c289ca4", skillbundle);
      }
    }
  }
}

function private function_6235000978d59411(params) {
  self.var_1f7050a4c29b6a13 = arraycopy(self.var_dca458d5323eaa16);

  foreach(skillref, rarity in self.var_dca458d5323eaa16) {
    function_9e89d12cb994c6e2(skillref);
  }
}

function private function_9e18ccbb29fa31f4(params) {
  thread function_9adca665ae5e6f01();

  if(!params.revivespawn) {
    self.var_dca458d5323eaa16 = [];
  }

  if(params.revivespawn) {
    if(isDefined(self.var_1f7050a4c29b6a13) && self.var_1f7050a4c29b6a13.size > 0) {
      waitframe();

      foreach(skillref, rarity in self.var_1f7050a4c29b6a13) {
        function_de6dd9dbcc405135(skillref, rarity, 1, 1);
      }

      self.var_1f7050a4c29b6a13 = undefined;
    }

    return;
  }

  if(isDefined(self.loadoutSkills)) {
    waitframe();
    var_2fcda0c1f18387fe = 5;
    var_b0da27edf99ed2e = 0;

    foreach(var_68ffb124ecf20c1c in self.loadoutSkills) {
      skillbundle = getscriptbundlefieldvalues(var_68ffb124ecf20c1c, [#"hash_8a8689a416ba2897", #"hash_3cffcc4b5cef55c4"]);

      if(isDefined(skillbundle)) {
        var_b0da27edf99ed2e++;
        function_de6dd9dbcc405135(skillbundle.skillref, skillbundle.skilllevel, undefined, 1);

        if(var_b0da27edf99ed2e % var_2fcda0c1f18387fe == 0) {
          var_b0da27edf99ed2e = 0;
          waitframe();
        }
      }
    }

    self.loadoutSkills = undefined;
  }
}

function private function_ca32a1f7793ee661(skillref, skilllevel) {
  if(self.isdisconnecting) {
    return 1;
  }

  namespace_64a89dd78801462c::function_4b8f034991c3fe5d(skillref, skilllevel);

  if(utility::issharedfuncdefined(skillref, #"hash_8b7b39470f2518c2")) {
    skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
    success = [[utility::getsharedfunc(skillref, #"hash_8b7b39470f2518c2")]](skillbundle);
  }

  return success;
}

function private function_d9de377beb1143bf(skillref, skilllevel, var_fbd8edb1f5026b96, var_cc8f9a53a9ec507f = 0) {
  assert(isDefined(level.var_5ff959d4abc65644[skillref]), getxhashsourcename(skillref) + "<dev string:x14a>");
  assert(isDefined(level.var_5ff959d4abc65644[skillref][skilllevel]), skilllevel + "<dev string:x161>" + getxhashsourcename(skillref) + "<dev string:x17c>");

  if(!isPlayer(self)) {
    assertmsg("<dev string:x184>");
    return;
  }

  var_dca458d5323eaa16 = self.var_dca458d5323eaa16 ?? [];

  if(var_dca458d5323eaa16[skillref] && var_dca458d5323eaa16[skillref] == skilllevel) {
    if(!var_fbd8edb1f5026b96) {
      assertmsg("<dev string:x19a>" + getxhashsourcename(skillref) + "<dev string:x1af>" + skilllevel + "<dev string:x1ba>");
    }

    return;
  }

  var_40f8bfdccfee51bf = level.var_5ff959d4abc65644[skillref][skilllevel];

  if(var_40f8bfdccfee51bf.abilityref) {
    var_85570ee8e79f6945 = var_40f8bfdccfee51bf.abilityref == supers_mp::getcurrentsuperref(#"tactical");
    var_c9b3cfa3b72ad9f1 = var_40f8bfdccfee51bf.abilityref == supers_mp::getcurrentsuperref(#"default");

    if(!var_85570ee8e79f6945 && !var_c9b3cfa3b72ad9f1) {
      assertmsg(getxhashsourcename(var_40f8bfdccfee51bf.abilityref) + "<dev string:x1d8>" + getxhashsourcename(skillref));
      return;
    }

    slot = var_c9b3cfa3b72ad9f1 ? #"default" : #"tactical";
    var_28328bfa2117a938 = supers_mp::getsuperpointsneeded(undefined, slot);
  }

  success = function_ca32a1f7793ee661(skillref, skilllevel);

  if(success) {
    var_dca458d5323eaa16[skillref] = skilllevel;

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

    if(var_28328bfa2117a938) {
      var_b05a7f83f28e157c = supers_mp::getsuperpointsneeded(undefined, slot);
      namespace_64a89dd78801462c::function_6a7d11fd91f732df(slot, var_28328bfa2117a938, var_b05a7f83f28e157c);
    }

    level callback::callback(#"hash_e2c6786dd2a9063", {
      #var_cc8f9a53a9ec507f: var_cc8f9a53a9ec507f, #player: self, #skilllevel: skilllevel, #skillref: skillref
    });
  }

  self.var_dca458d5323eaa16 = var_dca458d5323eaa16;
  return success;
}

function private function_ecff4f9b685d17a8(skillref) {
  assert(isDefined(level.var_5ff959d4abc65644[skillref]), getxhashsourcename(skillref) + "<dev string:x14a>");

  if(!isPlayer(self)) {
    assertmsg("<dev string:x184>");
    return;
  }

  skilllevel = self.var_dca458d5323eaa16[skillref];

  if(!isDefined(skilllevel)) {
    return;
  }

  var_40f8bfdccfee51bf = level.var_5ff959d4abc65644[skillref][skilllevel];

  if(var_40f8bfdccfee51bf) {
    if(var_40f8bfdccfee51bf.abilityref) {
      var_85570ee8e79f6945 = var_40f8bfdccfee51bf.abilityref == supers_mp::getcurrentsuperref(#"tactical");
      var_c9b3cfa3b72ad9f1 = var_40f8bfdccfee51bf.abilityref == supers_mp::getcurrentsuperref(#"default");

      if(!var_85570ee8e79f6945 && !var_c9b3cfa3b72ad9f1) {
        assertmsg(getxhashsourcename(var_40f8bfdccfee51bf.abilityref) + "<dev string:x1d8>" + getxhashsourcename(skillref));
        return;
      }

      slot = var_c9b3cfa3b72ad9f1 ? #"default" : #"tactical";
      var_b05a7f83f28e157c = supers_mp::getsuperpointsneeded(undefined, slot);
    }

    if(utility::issharedfuncdefined(skillref, #"hash_4aa03f4559ac50a5")) {
      skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
      [[utility::getsharedfunc(skillref, #"hash_4aa03f4559ac50a5")]](skillbundle);
    }

    namespace_64a89dd78801462c::function_c399dada8a4f94b2(skillref);
    level callback::callback(#"hash_428f65b6d51787a9", {
      #player: self, #skilllevel: skilllevel, #skillref: skillref
    });

    if(var_b05a7f83f28e157c) {
      var_28328bfa2117a938 = supers_mp::getsuperpointsneeded(undefined, slot);
      namespace_64a89dd78801462c::function_6a7d11fd91f732df(slot, var_b05a7f83f28e157c, var_28328bfa2117a938);
    }
  }

  self.var_dca458d5323eaa16[skillref] = undefined;
}

function private function_de6dd9dbcc405135(skillref, skilllevel, var_fbd8edb1f5026b96, var_cc8f9a53a9ec507f = 0) {
  return function_d9de377beb1143bf(skillref, skilllevel, var_fbd8edb1f5026b96, var_cc8f9a53a9ec507f);
}

function private function_9e89d12cb994c6e2(skillref) {
  function_ecff4f9b685d17a8(skillref);
}

function private function_8d4955e34f89528a() {
  foreach(skillref, skilllevel in self.var_dca458d5323eaa16) {
    function_9e89d12cb994c6e2(skillref);
  }
}

function private function_9806153ccc39456e(skillref) {
  if(isDefined(level.var_5ff959d4abc65644[skillref][self.var_dca458d5323eaa16[skillref]])) {
    return level.var_5ff959d4abc65644[skillref][self.var_dca458d5323eaa16[skillref]].index;
  } else if(isDefined(level.var_5ff959d4abc65644[skillref][self.var_bcde97a1f15e0648[skillref]])) {
    return level.var_5ff959d4abc65644[skillref][self.var_bcde97a1f15e0648[skillref]].index;
  }

  return 0;
}

function private function_5abdd3998e36d767() {
  var_2007867e0cbe557a = game_utility::getgametype() != "<dev string:x1ef>";

  if(var_2007867e0cbe557a) {
    devgui::function_9082edeb5db93280("<dev string:x1f2>");
    devgui::add_devgui_command("<dev string:x1fd>", "<dev string:x208>", -1);

    foreach(skillref, var_eb5c88c4a11f25e8 in level.var_5ff959d4abc65644) {
      var_e5cfb0667f6d0934 = getxhashsourcename(skillref);

      foreach(tier, skill in var_eb5c88c4a11f25e8) {
        devgui::add_devgui_command("<dev string:x228>" + var_e5cfb0667f6d0934 + "<dev string:x230>" + tier, "<dev string:x237>" + var_e5cfb0667f6d0934 + "<dev string:x253>" + tier);
      }

      devgui::add_devgui_command("<dev string:x228>" + var_e5cfb0667f6d0934 + "<dev string:x273>", "<dev string:x27b>" + var_e5cfb0667f6d0934 + "<dev string:x299>", -1);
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
      thread function_cfaedd2455abc1a4(var_8dc1e280c03c37f1, var_79ab9254f57009f0[#"hash_1d10f800d9e84748"], var_79ab9254f57009f0[#"hash_1d9ed3c5fc8da797"], var_79ab9254f57009f0[#"hash_61eb7867d1ed9bc6"]);
    }

    if(var_79ab9254f57009f0[#"bot_give_skill_ref"]) {
      thread function_5a1b92e3376e1474(var_8dc1e280c03c37f1, var_79ab9254f57009f0["bot_give_skill_ref"], var_79ab9254f57009f0["bot_give_skill_level"]);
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
  return [#"hash_b0c87df09eefd64c": utility::function_53bb2e3fbe1dcc9e(@ "hash_30a3678cc73f1aa1", 0), #"hash_534847642d9eeb9d": utility::consume_dvar(@ "hash_1bac5623d57e81ca", ""), #"hash_61eb7867d1ed9bc6": utility::function_53bb2e3fbe1dcc9e(@ "hash_92c78b461a5a751c", -1), #"bot_give_skill_level": utility::function_53bb2e3fbe1dcc9e(@ "bot_give_skill_level", -1), #"hash_1d9ed3c5fc8da797": utility::function_53bb2e3fbe1dcc9e(@ "hash_7ff2253b8082b3d0", -1), #"bot_give_skill_ref": utility::consume_dvar(@ "hash_cd5de1648d991155", ""), #"hash_1d10f800d9e84748": utility::consume_dvar(@ "hash_97f1b124da958ccb", "")];
}

function private function_5a1b92e3376e1474(var_8dc1e280c03c37f1, var_3b07fca6dc832267, skill_level, var_f04c1cd5cf40e505) {
  var_4b0fc059ddb7ae58 = getxhash(var_3b07fca6dc832267);

  foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
    var_d45e0fbb266f3b6d = var_978db2f80b412138 squad_utility::function_c0c042f61085310b(1);

    if(!isDefined(var_d45e0fbb266f3b6d)) {
      continue;
    }

    var_ce85a46d49696e2b = getdvarint(@ "hash_fa536bc1c4c0d1ac", 0);

    if(var_ce85a46d49696e2b) {
      var_d45e0fbb266f3b6d function_9e89d12cb994c6e2(var_4b0fc059ddb7ae58);
    }

    var_d45e0fbb266f3b6d function_de6dd9dbcc405135(var_4b0fc059ddb7ae58, skill_level);
    waitframe();
  }
}

function private function_cfaedd2455abc1a4(var_8dc1e280c03c37f1, var_3b07fca6dc832267, skill_level, var_f04c1cd5cf40e505) {
  var_b1970586fa5fa5a0 = getxhash(var_3b07fca6dc832267);
  var_ce85a46d49696e2b = getdvarint(@ "hash_fa536bc1c4c0d1ac", 0);

  if(var_ce85a46d49696e2b) {
    foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
      var_978db2f80b412138 function_9e89d12cb994c6e2(var_b1970586fa5fa5a0);
    }

    waitframe();
  }

  foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
    var_978db2f80b412138 function_de6dd9dbcc405135(var_b1970586fa5fa5a0, skill_level);
    var_978db2f80b412138 iprintlnbold("Granted skill: " + var_3b07fca6dc832267 + ", Tier " + skill_level + " (player facing: Tier " + skill_level + 1 + ")");
    waitframe();
  }
}

function private function_22135cc918df2af5(var_8dc1e280c03c37f1, var_50432716cc5e859a) {
  var_4fb7081d1f621291 = getxhash(var_50432716cc5e859a);

  foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
    var_978db2f80b412138 function_9e89d12cb994c6e2(var_4fb7081d1f621291);
    var_978db2f80b412138 iprintlnbold("Removed skill: " + var_50432716cc5e859a);
    waitframe();
  }
}

function private function_60478782bf766bd5(var_8dc1e280c03c37f1) {
  foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
    var_978db2f80b412138 function_8d4955e34f89528a();
    var_978db2f80b412138 iprintlnbold("Removed all skills");
    waitframe();
  }
}

function private function_6e917301c3abad5() {
  self notify(#"hash_97ad6958db771538");
  self endon(#"hash_97ad6958db771538");

  while(true) {
    level waittill(#"hash_7e967560bc92fa01", var_facf97ba9e42d82d);

    if(var_facf97ba9e42d82d.var_b14be9c9b6c6ccbb == "<dev string:x29b>") {
      level function_3ab5bc39b45bbce7(var_facf97ba9e42d82d.asset_name);
    }
  }
}

function private function_3ab5bc39b45bbce7(skill) {
  skillbundle = getscriptbundle(skill);
  players = level.players;

  foreach(player in players) {
    var_dca458d5323eaa16 = player.var_dca458d5323eaa16;
    skillref = skillbundle.skillref;
    skilllevel = skillbundle.skilllevel;

    if(var_dca458d5323eaa16[skillref] && var_dca458d5323eaa16[skillref] == skilllevel) {
      player function_9e89d12cb994c6e2(skillref);
      waitframe();
      player function_de6dd9dbcc405135(skillref, skilllevel);
    }
  }
}

function private function_9adca665ae5e6f01() {
  self notify(#"hash_23a22a448267223b");
  self endon(#"hash_23a22a448267223b");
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
      hudelem.alignx = "<dev string:x2a1>";
      hudelem.aligny = "<dev string:x2a6>";
      hudelem.x = 30;
      hudelem.y = 20;
      hudelem.foreground = 1;
      hudelem.color = (1, 1, 1);
      hudelem.fontscale = 0.75;
      self.var_c821c4f78b8f4ca5 = hudelem;
    }

    var_108d843a95ce5dc0 = "<dev string:x2aa>";
    var_dca458d5323eaa16 = self.var_dca458d5323eaa16;

    if(var_dca458d5323eaa16.size) {
      var_108d843a95ce5dc0 = "<dev string:x2bb>";

      foreach(key, LVL in var_dca458d5323eaa16) {
        var_108d843a95ce5dc0 = var_108d843a95ce5dc0 + getxhashsourcename(key) + "<dev string:x2d0>" + LVL + 1 + "<dev string:x2d4>";
      }
    }

    var_dca458d5323eaa16 = self.var_dca458d5323eaa16;

    if(var_dca458d5323eaa16.size) {
      var_108d843a95ce5dc0 += "<dev string:x2d6>";

      foreach(key, LVL in var_dca458d5323eaa16) {
        var_108d843a95ce5dc0 = var_108d843a95ce5dc0 + getxhashsourcename(key) + "<dev string:x2d0>" + LVL + 1 + "<dev string:x2d4>";
      }
    }

    if(self.skilltracks.size) {
      var_108d843a95ce5dc0 += "<dev string:x2e1>";

      foreach(var_733edfd58722517d in self.skilltracks) {
        var_108d843a95ce5dc0 = var_108d843a95ce5dc0 + getxhashsourcename(var_733edfd58722517d.name) + "<dev string:x2d4>";
      }
    }

    if((var_490ecec605775920 ?? "<dev string:x2ec>") != var_108d843a95ce5dc0) {
      hudelem setdevtext(var_108d843a95ce5dc0);
    }
  }
}

# /