/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_79385a9417dacb61.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\telemetry_utils;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\loot\common_item;

#namespace namespace_cfae64f3a0392b9e;

function autoexec main() {
  if(getdvarint(@ "hash_a7e5296c23bdcbb4", !getmatchrulesdata("commonOption", "powerTiersEnabled")) || isbrgamemode()) {
    return;
  }

  level callback::add(#"player_spawned", &function_4415af3007149d04);
  level callback::add(#"player_death", &function_8a902db19c3079d6);
  level callback::add(#"hash_3b81ca15a16b5585", &function_72c580641320b75a);
  level callback::add(#"hash_e2c6786dd2a9063", &function_4b9999f24a7eac62);
  level callback::add(#"hash_428f65b6d51787a9", &function_4b9999f24a7eac62);
  utility::registersharedfunc(#"powertier", #"hash_b668ce7e16021a6a", &function_3862fd3e38b21121);

  function_5abdd3998e36d767();
}

function function_6d4cdb24ee2c66c0() {
  if(!isPlayer(self)) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(!isDefined(self.powertier)) {
    return 0;
  }

  var_c96d3e7dca74c40b = self.powertier - 1 + (self.var_1db23e0735771ec5 ?? 0) + (self.var_38cdb896b8360654 ?? 0) ?? 0;
  return int(max(0, var_c96d3e7dca74c40b));
}

function function_4415af3007149d04(params) {
  if(!isDefined(self.powertier)) {
    self.var_75fe6ea3646371a8 = 0;
    self.var_1db23e0735771ec5 = 0;
    self.var_38cdb896b8360654 = 0;
    self.pers["telemetry"].var_1ce4b4cdb26ab236 = 0;
    function_69df1bfb965b995d(1, 0);
  } else {
    function_69df1bfb965b995d(self.powertier, 0);
  }

  if(getdvarint(@ "hash_999856e13671157f", 1)) {
    self.var_24954f14e27b448d = 1;
  }

  self.var_e6220c70b7e9204e = level.laststandhealth;

  if(self.pers["powerTier_pendingReward"]) {
    self.var_75fe6ea3646371a8 = self.pers["powerTier_powerTierXP"];
    self.var_9e88c99ba6c5a19e = self.pers["powerTier_powerTierNextTierXP"];
    thread function_ef05c43368e714fa();
  }

  waittillframeend();
  var_d0ac98140d602f14 = getdvarint(@ "hash_df50efcbcc9d73f", level.var_858d230de58cc743.var_d0ac98140d602f14 ?? 0);

  if(params.revivespawn && var_d0ac98140d602f14) {
    function_3a1a3b1e6169c47a(var_d0ac98140d602f14, 1);
  }
}

function function_8a902db19c3079d6(params) {
  victim = params.victim;

  if(!victim || !isPlayer(victim)) {
    return;
  }

  var_ae19f81f2a78a8c8 = level.var_858d230de58cc743.var_ae19f81f2a78a8c8;

  if(var_ae19f81f2a78a8c8) {
    spawn_options = common_item::function_bc5ff2958b71a708(victim.origin);
    item = common_item::function_61c2c0251e742ffd(var_ae19f81f2a78a8c8, undefined, spawn_options);
    item function_7653c765b6c7b815();
    item enablescriptableplayeruse(victim);
    attacker = params.attacker;

    if(attacker && isPlayer(attacker)) {
      item enablescriptableplayeruse(attacker);
    }
  }
}

function function_72c580641320b75a(params) {
  if(!level.var_858d230de58cc743.var_d1c4712963f44757) {
    return;
  }

  var_acecf1de8ec2250a = self.var_ed1c1b178bc1175b < 3 ? 61 : 77;

  if(self.powertier >= var_acecf1de8ec2250a) {
    return;
  }

  if(!isPlayer(self)) {
    return;
  }

  self endon(#"death_or_disconnect");
  self endon(#"hash_13bddce4e64956bf");

  if(!self.pers["powerTier_pendingReward"]) {
    if(getdvarint(@ "hash_cba6ac45aa726a70", 0)) {
      debug::function_9d6fee9cf5908ddc("<dev string:x7a>" + self.var_75fe6ea3646371a8);
    }

    if(getdvarint(@ "hash_d085b6a8a2285a3a", 0)) {
      debug::function_9d6fee9cf5908ddc("<dev string:x85>" + self.var_75fe6ea3646371a8);
    }

    self.var_75fe6ea3646371a8 += params.points;
    self.pers["telemetry"].var_1ce4b4cdb26ab236 = self.pers["telemetry"].var_1ce4b4cdb26ab236 + params.points;
    ob::function_2c2ba98432629961();

    if(self.var_52ebca6bcb51dc20) {
      self.var_75fe6ea3646371a8 = clampint(self.var_75fe6ea3646371a8, 0, self.var_9e88c99ba6c5a19e - 1);
    }

    if(self.var_75fe6ea3646371a8 >= self.var_9e88c99ba6c5a19e) {
      self.pers["powerTier_pendingReward"] = 1;
      self.pers["powerTier_xpParams"] = params;
      self.pers["powerTier_powerTierXP"] = self.var_75fe6ea3646371a8;
      self.pers["powerTier_powerTierNextTierXP"] = self.var_9e88c99ba6c5a19e;
      function_75cc84297f5ba7ab(0, params.event);
      logstring("[OB_POWER_TIER] Player [" + (self.name ?? "") + "] earned skill with " + self.var_75fe6ea3646371a8 + "/" + self.var_9e88c99ba6c5a19e + " xp points.");
      thread function_3a5fccea6318f64a(1);
      utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_92aa850c92f2fac0", [self]);

      if(self.var_6c41ce781dd1b407) {
        return;
      }

      self.var_75fe6ea3646371a8 -= self.var_9e88c99ba6c5a19e;
      self.var_75fe6ea3646371a8 = maxint(self.var_75fe6ea3646371a8, 0);
      self.var_ee9dd6c37c4bb99b = undefined;
      self.pers["powerTier_pendingReward"] = 0;
      function_69df1bfb965b995d(self.powertier + 1, 1);
      logstring("[OB_POWER_TIER] Player [" + (self.name ?? "") + "] combat rating increased.");

      if(self.powertier < var_acecf1de8ec2250a || !level.var_858d230de58cc743.var_ef04ed6afc2d4b75) {
        var_2bdca540cb1e51c3 = self.var_832e4f138f18c200 == "CORE_UPGRADE" ? level.var_858d230de58cc743.var_969aa65b21ab595a : level.var_858d230de58cc743.var_5bb06be1c6dd46c9;

        if(var_2bdca540cb1e51c3) {
          self playsoundtoplayer(var_2bdca540cb1e51c3, self);
        }
      } else {
        self playsoundtoplayer(level.var_858d230de58cc743.var_ef04ed6afc2d4b75, self);
      }
    }
  }

  function_b03835d70ce9355d(params.event, params.points);
  function_75cc84297f5ba7ab();
}

function function_b03835d70ce9355d(xp_source, xp_amount) {
  player = self;
  eventparams = [];
  eventparams[eventparams.size] = "xp_earned_ts";
  eventparams[eventparams.size] = gettime() ?? -1;
  eventparams[eventparams.size] = "xp_source";
  eventparams[eventparams.size] = xp_source ?? #"";
  eventparams[eventparams.size] = "xp_amount";
  eventparams[eventparams.size] = xp_amount ?? 0;
  player dlog_recordplayerevent("dlog_event_ob_player_skill_xp_earned", eventparams);
}

function function_3862fd3e38b21121(params) {
  var_5bc5678a675b1341 = getdvarint(@ "hash_19cbbbc7563acd26", level.var_858d230de58cc743.var_5bc5678a675b1341 ?? 0);

  for(i = 0; i < var_5bc5678a675b1341; i++) {
    var_74ea1d6c42ad51a1 = self.var_9e88c99ba6c5a19e - self.var_75fe6ea3646371a8;
    function_72c580641320b75a({
      #points: var_74ea1d6c42ad51a1
    });
  }
}

function function_3a1a3b1e6169c47a(var_d9affdc6b4777920, var_749d3d2595c17ae5) {
  if(!self.powertier) {
    return;
  }

  if(var_749d3d2595c17ae5) {
    while(self.var_1f7050a4c29b6a13) {
      waitframe();
    }
  } else if(self.var_1f7050a4c29b6a13.size) {
    var_c9839c614bfae27c = 1;
    self.var_dca458d5323eaa16 = self.var_1f7050a4c29b6a13;
  } else if(self.isdisconnecting) {
    var_c9839c614bfae27c = 1;
  }

  logstring("[OB_POWER_TIER] Player [" + (self.name ?? "") + "] losing " + var_d9affdc6b4777920 + " from power tier " + self.powertier + ".");
  var_27060f81362044b3 = clampint(var_d9affdc6b4777920, 0, self.powertier - 1);
  var_3ce9289a5c028701 = var_27060f81362044b3;
  self.var_eaa1e4853aa390e9 = var_27060f81362044b3;
  self.var_e045a890094e3bfc = 0;
  self.var_fbd4b2fd37c7ce47 = 0;

  foreach(skillref, skilllevel in self.var_dca458d5323eaa16) {
    skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
    skillcategory = skillbundle.skillcategory;

    if(skillcategory == #"end_game") {
      self.var_e045a890094e3bfc += skilllevel + 1;

      if(!var_c9839c614bfae27c) {
        utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", skillref);
      } else {
        self.var_dca458d5323eaa16[skillref] = undefined;
      }

      continue;
    }

    if(skillcategory == #"nightmare") {
      self.var_fbd4b2fd37c7ce47 += skilllevel + 1;

      if(!var_c9839c614bfae27c) {
        utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", skillref);
        continue;
      }

      self.var_dca458d5323eaa16[skillref] = undefined;
    }
  }

  var_cd1b743bdad198b1 = [];

  foreach(skilltrack in self.skilltracks) {
    if(!skilltrack.isspecial) {
      var_cd1b743bdad198b1[var_cd1b743bdad198b1.size] = skilltrack;
    }
  }

  self.skilltracks = var_cd1b743bdad198b1;
  self.var_1db23e0735771ec5 = 0;
  self.var_38cdb896b8360654 = 0;
  var_e48e2da022db5569 = [];

  for(i = 0; i < var_27060f81362044b3; i++) {
    var_31f73ed4015fc20d = utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_645ee2bb8bf341ad", self.powertier - 1 - i);

    if(var_31f73ed4015fc20d.skillchoice == "NEW_TRACK" && var_31f73ed4015fc20d.var_54880b4df4a8e32a < self.skilltracks.size) {
      mostRecentSkillTrackLootID = self.pers["mostRecentSkillTrackLootID"];

      if(mostRecentSkillTrackLootID && self.skilltracks[mostRecentSkillTrackLootID]) {
        var_683c0d561cbb5672 = self.skilltracks[mostRecentSkillTrackLootID];
        self.skilltracks[mostRecentSkillTrackLootID] = undefined;
        self.pers["mostRecentSkillTrackLootID"] = undefined;
      } else {
        var_683c0d561cbb5672 = self.skilltracks[self.skilltracks.size - 1];
        self.skilltracks[self.skilltracks.size - 1] = undefined;
      }

      foreach(skill in var_683c0d561cbb5672.skills) {
        skillref = skill.skillref;
        skilllevel = self.var_dca458d5323eaa16[skillref];

        if(isDefined(skilllevel)) {
          var_e48e2da022db5569[var_e48e2da022db5569.size] = {
            #skilllevel: skilllevel, #skillref: skillref
          };
        }
      }
    }
  }

  var_b56a86f9fbb7dbe4 = getscriptbundlefieldvalue(level.var_858d230de58cc743.var_4e18ee5e7c3b2610, #"skills");

  if(self.powertier < 61) {
    var_49777dc332f0c37b = 1;

    foreach(skill in var_b56a86f9fbb7dbe4) {
      skilllevel = self.var_dca458d5323eaa16[skill.skillref];

      if(!isDefined(skilllevel)) {
        var_49777dc332f0c37b = 0;
        break;
      }

      skillbundle = level.var_5ff959d4abc65644[skill.skillref][skilllevel];

      if(skilllevel != skillbundle.maxSkillLevel) {
        var_49777dc332f0c37b = 0;
        break;
      }
    }

    if(var_49777dc332f0c37b) {
      var_67a4a9f5144b1aa1 = 0;
      var_426779e9ebb4b75c = 0;

      for(powertier = self.powertier - var_27060f81362044b3; powertier < 61; powertier++) {
        var_31f73ed4015fc20d = utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_645ee2bb8bf341ad", powertier);

        if(var_31f73ed4015fc20d.skillchoice == "DAMAGE_UPGRADE") {
          var_67a4a9f5144b1aa1++;
          continue;
        }

        if(var_31f73ed4015fc20d.skillchoice == "SURVIVAL_UPGRADE") {
          var_426779e9ebb4b75c++;
        }
      }
    }
  }

  powertier = self.powertier;

  while(var_3ce9289a5c028701 && self.var_dca458d5323eaa16.size) {
    var_31f73ed4015fc20d = utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_645ee2bb8bf341ad", powertier - 1);
    var_54579d84c01579de = undefined;

    if(var_67a4a9f5144b1aa1 || !isDefined(var_67a4a9f5144b1aa1) && var_31f73ed4015fc20d.skillchoice == "DAMAGE_UPGRADE") {
      var_dca458d5323eaa16 = [];

      foreach(skill in var_b56a86f9fbb7dbe4) {
        skilllevel = self.var_dca458d5323eaa16[skill.skillref];

        if(isDefined(skilllevel) && skill.var_a641a158f82c38fe) {
          skillbundle = level.var_5ff959d4abc65644[skill.skillref][skilllevel];
          var_dca458d5323eaa16[var_dca458d5323eaa16.size] = {
            #skillbundle: skillbundle, #skilllevel: skilllevel
          };
        }
      }

      if(var_dca458d5323eaa16.size) {
        var_dca458d5323eaa16 = function_7243d45b5d82f431(var_dca458d5323eaa16, #skilllevel, 1);
        var_54579d84c01579de = var_dca458d5323eaa16[0].skillbundle;

        if(var_67a4a9f5144b1aa1) {
          var_67a4a9f5144b1aa1--;
        }
      }
    } else if(var_426779e9ebb4b75c || !isDefined(var_426779e9ebb4b75c) && var_31f73ed4015fc20d.skillchoice == "SURVIVAL_UPGRADE") {
      var_dca458d5323eaa16 = [];

      foreach(skill in var_b56a86f9fbb7dbe4) {
        skilllevel = self.var_dca458d5323eaa16[skill.skillref];

        if(isDefined(skilllevel) && !skill.var_a641a158f82c38fe) {
          skillbundle = level.var_5ff959d4abc65644[skill.skillref][skilllevel];
          var_dca458d5323eaa16[var_dca458d5323eaa16.size] = {
            #skillbundle: skillbundle, #skilllevel: skilllevel
          };
        }
      }

      if(var_dca458d5323eaa16.size) {
        var_dca458d5323eaa16 = function_7243d45b5d82f431(var_dca458d5323eaa16, #skilllevel, 1);
        var_54579d84c01579de = var_dca458d5323eaa16[0].skillbundle;

        if(var_426779e9ebb4b75c) {
          var_426779e9ebb4b75c--;
        }
      }
    } else if(var_e48e2da022db5569.size) {
      skill = var_e48e2da022db5569[var_e48e2da022db5569.size - 1];
      var_54579d84c01579de = level.var_5ff959d4abc65644[skill.skillref][skill.skilllevel];

      if(skill.skilllevel == 0) {
        var_e48e2da022db5569[var_e48e2da022db5569.size - 1] = undefined;
      } else {
        skill.skilllevel--;
      }
    } else {
      var_5081ac841a5ad337 = 0;

      foreach(skillref, skilllevel in self.var_dca458d5323eaa16) {
        skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];

        if(skillbundle.skillcategory == #"end_game" || skillbundle.skillcategory == #"nightmare" || skillbundle.skillcategory == #"core_stat") {
          continue;
        }

        if(skillbundle.maxSkillLevel == 0) {
          var_54579d84c01579de = skillbundle;
          break;
        }

        if(skilllevel >= var_5081ac841a5ad337) {
          var_5081ac841a5ad337 = skilllevel;
          var_54579d84c01579de = skillbundle;
        }
      }
    }

    if(var_54579d84c01579de) {
      if(!var_c9839c614bfae27c) {
        utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", var_54579d84c01579de.skillref);

        if(var_54579d84c01579de.skilllevel > 0) {
          utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", var_54579d84c01579de.skillref, var_54579d84c01579de.skilllevel - 1, 1, 1);
        }
      } else if(var_54579d84c01579de.skilllevel > 0) {
        self.var_dca458d5323eaa16[var_54579d84c01579de.skillref] = var_54579d84c01579de.skilllevel - 1;
      } else {
        self.var_dca458d5323eaa16[var_54579d84c01579de.skillref] = undefined;
      }

      var_3ce9289a5c028701--;
      powertier--;
      continue;
    }

    assertmsg("<dev string:x91>" + var_3ce9289a5c028701 + "<dev string:xb8>" + powertier);
    break;
  }

  self.var_75fe6ea3646371a8 = 0;
  self.pers["powerTier_powerTierXP"] = 0;
  self.powertier -= var_27060f81362044b3 - var_3ce9289a5c028701;
  function_69df1bfb965b995d(self.powertier, 0);
  self.var_37fab1707f1681e8 = undefined;
  utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_9a28d6cd3de8589e", self.powertier);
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

  function_75cc84297f5ba7ab();
}

function function_4b9999f24a7eac62(params) {
  player = params.player;

  if(!player || !params.skillref || !isDefined(params.skilllevel)) {
    return;
  }

  skillbundle = level.var_5ff959d4abc65644[params.skillref][params.skilllevel];
  skillcategory = skillbundle.skillcategory;

  if(skillcategory != #"end_game" && skillcategory != #"nightmare") {
    return;
  }

  if(player.var_8480709ca4977987) {
    return;
  }

  player.var_8480709ca4977987 = 1;
  waittillframeend();
  player.var_8480709ca4977987 = 0;

  if(!player) {
    return;
  }

  player.var_1db23e0735771ec5 = 0;
  player.var_38cdb896b8360654 = 0;
  var_da5f024e634b003d = [];
  var_f56ba134dee7c7b8 = 0;
  var_3734788617a9bbff = 0;
  var_fc419f63efbf887c = player.var_ed1c1b178bc1175b > 0 ? 2 : 1;
  var_fadc9939f3f5d597 = player.var_ed1c1b178bc1175b > 1 ? 2 : 1;
  var_cec6d7babfd60567 = getdvarint(@ "hash_d52ea7779919a84c", 1);

  foreach(skillref, skilllevel in player.var_dca458d5323eaa16) {
    skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];

    switch (getxhash(skillbundle.skillcategory)) {
      case #"end_game":
        var_f56ba134dee7c7b8++;

        if(var_cec6d7babfd60567 && var_f56ba134dee7c7b8 > var_fc419f63efbf887c) {
          var_da5f024e634b003d[var_da5f024e634b003d.size] = skillbundle.skillref;
          break;
        }

        player.var_1db23e0735771ec5 += skilllevel + 1;
        break;
      case #"nightmare":
        var_3734788617a9bbff++;

        if(var_cec6d7babfd60567 && var_3734788617a9bbff > var_fadc9939f3f5d597) {
          var_da5f024e634b003d[var_da5f024e634b003d.size] = skillbundle.skillref;
          break;
        }

        player.var_38cdb896b8360654 += skilllevel + 1;
        break;
    }
  }

  foreach(skillref in var_da5f024e634b003d) {
    player utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", skillref);
  }

  player function_75cc84297f5ba7ab();
}

function function_69df1bfb965b995d(powertier, playfx) {
  if(self.powertier != powertier) {
    telemetry_utils::function_bce6584b90db3f0d("power_tier_" + (self.powertier ?? 0) + "_" + (powertier ?? 0));
    level callback::callback(#"hash_6c71d319dc089c27", {
      #powertier: powertier, #player: self, #event: #"hash_f806b55b771c5da0"});
  }

  self.powertier = powertier;
  var_858d230de58cc743 = level.var_858d230de58cc743;
  var_a3b408cd38c035ba = 500;

  foreach(var_91b83336928ed4d9 in var_858d230de58cc743.var_a35da1eac33aeefb) {
    if(powertier >= var_91b83336928ed4d9.var_3313ec5b87eee64f) {
      var_a3b408cd38c035ba = var_91b83336928ed4d9.var_a3b408cd38c035ba;
      continue;
    }

    break;
  }

  self.var_9e88c99ba6c5a19e = var_a3b408cd38c035ba;
  ob::function_332da4f77cda494();
}

function function_ef05c43368e714fa() {
  self endon(#"disconnect");
  self.pers["powerTier_pendingReward"] = 1;
  function_75cc84297f5ba7ab();
  logstring("[OB_POWER_TIER] Player [" + (self.name ?? "") + "] restored skill selection with " + self.var_75fe6ea3646371a8 + "/" + self.var_9e88c99ba6c5a19e + " xp points.");
  utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_92aa850c92f2fac0", [self]);

  if(self.var_6c41ce781dd1b407) {
    return;
  }

  if(self.var_75fe6ea3646371a8 >= self.var_9e88c99ba6c5a19e) {
    self.var_75fe6ea3646371a8 -= self.var_9e88c99ba6c5a19e;
    self.var_75fe6ea3646371a8 = maxint(self.var_75fe6ea3646371a8, 0);
  }

  self.var_ee9dd6c37c4bb99b = undefined;
  self.pers["powerTier_pendingReward"] = 0;
  function_69df1bfb965b995d(self.powertier + 1, 1);
  logstring("[OB_POWER_TIER] Player [" + (self.name ?? "") + "] combat rating increased after restoring rewards.");

  if(self.pers["powerTier_xpParams"]) {
    function_b03835d70ce9355d(self.pers["powerTier_xpParams"].event, self.pers["powerTier_xpParams"].points);
  }

  function_75cc84297f5ba7ab();

  if(level.var_858d230de58cc743.var_5bb06be1c6dd46c9) {
    self playsoundtoplayer(level.var_858d230de58cc743.var_5bb06be1c6dd46c9, self);
  }
}

function function_49df213d9360b40a(tier, var_75fe6ea3646371a8) {
  assert(isPlayer(self));
  function_69df1bfb965b995d(tier, 0);
  var_61049c84782d521b = utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_20f154cc7ce486fe");

  if(self.powertier != var_61049c84782d521b) {
    self.powertier = var_61049c84782d521b;
  }

  self.var_75fe6ea3646371a8 = clampint(var_75fe6ea3646371a8, 0, 16383);
  function_75cc84297f5ba7ab(1);
}

function function_75cc84297f5ba7ab(RESTORE = 0, var_afc5f0b52d1ec6df) {
  self setclientomnvar("ui_ob_power_tier_restore", RESTORE);
  self setclientomnvar("ui_ob_power_tier", function_6d4cdb24ee2c66c0());
  var_acecf1de8ec2250a = self.var_ed1c1b178bc1175b < 3 ? 61 : 77;

  if(self.powertier >= var_acecf1de8ec2250a) {
    self setclientomnvar("ui_ob_power_tier_xp", 1);
    self setclientomnvar("ui_ob_power_tier_next_level_xp", 1);
  } else {
    self setclientomnvar("ui_ob_power_tier_xp", clampint(self.var_75fe6ea3646371a8, 0, 16383));
    self setclientomnvar("ui_ob_power_tier_next_level_xp", clampint(self.var_9e88c99ba6c5a19e, 0, 16383));
  }

  squadmemberindex = self.sessionuimemberindex;

  if(!(isDefined(squadmemberindex) && isDefined(self.team)) || self.isdisconnecting || squadmemberindex >= level.maxsquadsize || squadmemberindex < 0) {
    return;
  }

  squadmates = level.teamdata[self.team]["players"];

  if(isDefined(level.squaddata[self.team][self.sessionsquadid])) {
    squadmates = level.squaddata[self.team][self.sessionsquadid].players;
  }

  foreach(player in squadmates) {
    if(player.sessionuimemberindex < level.maxsquadsize) {
      powertier = player function_6d4cdb24ee2c66c0();

      foreach(player2 in squadmates) {
        if(player2 isconnected() && !player2.isdisconnecting) {
          player2 setclientomnvar("ui_ob_power_tier_squad_index_" + player.sessionuimemberindex, powertier);
        }
      }
    }
  }
}

function function_3a5fccea6318f64a(duration) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(!isDefined(self)) {
    return;
  }

  self setscriptablepartstate("power_tier_fx", "super_fx_on", 0);
  wait duration;
  self setscriptablepartstate("power_tier_fx", "super_fx_off", 0);
}

function function_52ebca6bcb51dc20() {
  self.var_52ebca6bcb51dc20 = 1;
}

function function_2c3d5a09659f6e69() {
  self.var_52ebca6bcb51dc20 = undefined;
}

function private function_5abdd3998e36d767() {
  var_2007867e0cbe557a = game_utility::getgametype() != "<dev string:xe3>";

  if(var_2007867e0cbe557a) {
    devgui::function_9082edeb5db93280("<dev string:xe6>");
    devgui::add_devgui_command("<dev string:xf5>", "<dev string:xfe>");
    devgui::add_devgui_command("<dev string:x120>", "<dev string:x12c>");
    devgui::add_devgui_command("<dev string:x14f>", "<dev string:x156>");
    devgui::add_devgui_command("<dev string:x173>", "<dev string:x17c>");
    devgui::function_77df7fe7dd273e10();
  }

  level thread function_60251d3506f7495();
}

function private function_60251d3506f7495() {
  while(true) {
    if(!isDefined(level.players)) {
      waitframe();
      continue;
    }

    var_8dc1e280c03c37f1 = level.players;
    clientnum = int(getDvar(@ "hash_13d8008e8edc58d5", "<dev string:x199>"));

    if(clientnum != -1) {
      setDvar(@ "hash_13d8008e8edc58d5", "<dev string:x199>");
      client = utility::function_3bc2c606a1c39e2f(clientnum);

      if(isPlayer(client)) {
        var_8dc1e280c03c37f1 = [client];
      }
    }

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

    if(var_79ab9254f57009f0[#"hash_766cebf11f32a9dc"]) {
      thread function_4fa7c278b9f1d95b(var_8dc1e280c03c37f1, var_79ab9254f57009f0[#"hash_766cebf11f32a9dc"]);
    }

    if(var_79ab9254f57009f0[#"hash_79a4ac4985fdf408"]) {
      thread function_f71122bb8436370e(var_8dc1e280c03c37f1, var_79ab9254f57009f0[#"hash_79a4ac4985fdf408"]);
    }

    waitframe();
  }
}

function private function_d736a179632efa58() {
  return [#"hash_79a4ac4985fdf408": utility::function_53bb2e3fbe1dcc9e(@ "hash_964f41754c917503", 0), #"hash_766cebf11f32a9dc": utility::function_53bb2e3fbe1dcc9e(@ "hash_3c2cba353ca2e863", 0)];
}

function private function_4fa7c278b9f1d95b(var_8dc1e280c03c37f1, var_664f2fabd9ad2c8f) {
  foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
    if(var_664f2fabd9ad2c8f == 1) {
      var_978db2f80b412138 function_52ebca6bcb51dc20();
    } else {
      var_978db2f80b412138 function_2c3d5a09659f6e69();
    }

    waitframe();
  }
}

function private function_f71122bb8436370e(var_8dc1e280c03c37f1, var_42496e1c161b7415) {
  var_42496e1c161b7415 = clampint(var_42496e1c161b7415, 1, 99);

  foreach(var_978db2f80b412138 in var_8dc1e280c03c37f1) {
    for(i = 0; i < var_42496e1c161b7415; i++) {
      params = spawnStruct();
      params.points = var_978db2f80b412138.var_9e88c99ba6c5a19e - var_978db2f80b412138.var_75fe6ea3646371a8;
      var_978db2f80b412138 function_72c580641320b75a(params);
    }

    waitframe();
  }
}

# /