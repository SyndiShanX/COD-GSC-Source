/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1fa6b583cbdeadea.gsc
**********************************************/

#using script_6995a3eb7d571a9f;
#using scripts\common\callbacks;
#using scripts\common\devgui;

#namespace wildcard_high_roller;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_58444f7322bdb955);
}

function function_58444f7322bdb955(params) {
  bundle = level.wildcardbundles["wildcard_high_roller"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("wildcard_high_roller", &function_b61aa652f6c295e0, &function_9a5b5ccd01c88b31, [], &function_a6abc618b217065e);
  }

  level callback::add(#"hash_5ab6d087553bd62f", &function_df4762cd4c5a4d27);
  level callback::add(#"hash_efd1801a62921f1c", &function_74f5300fa6f53030);
  level callback::add(#"hash_263b7787b761917f", &function_5afc7eb048a89ecf);
  level callback::add(#"hash_152a1ab7758bead2", &function_ba6f75ad0a9a15d8);
  level callback::add(#"hash_dd3af83b12238bf5", &function_19bb303f3a93e7e1);
  level callback::add(#"hash_15b5bc31a89fd02b", &function_34d2b9325385441);
  level callback::add(#"hash_bc53f926031ea3f6", &function_5cc1f88469699f3d);
  level callback::add(#"hash_dd3cc659d7255154", &function_c068712dd5be0c27);
  level callback::add(#"hash_a1314093a84c7a9d", &function_43925749fce6925d);
  level callback::add(#"hash_2e73c786a3b2d7b2", &function_aed9781cf81dd1c2);
  level callback::add(#"killstreak_finish_use", &function_c35bf7a73f65a349);

  debuginit();
}

function private function_a6abc618b217065e() {
  maxtries = 30;
  tries = 0;

  while(!level.var_efe904b9522300b6 && tries < maxtries) {
    tries++;
    waitframe();
  }

  var_d095f005c0da8be0 = level.sharedfuncs[#"killstreak"][#"hash_5f93815d19d9921b"];

  if(!isDefined(var_d095f005c0da8be0)) {
    assertmsg("<dev string:x24>");
  }

  var_e178b41dd6a27748 = {
    #var_1aff168701aa25e3: "ui_score_streak_earned_time_high_roller", #var_127ba5b011d4a3bc: "ui_score_streak_stowable_high_roller", #var_e2a68aebbe8dae4c: "ui_score_streak_inbound_high_roller", #var_9892270410a78bc6: "ui_score_streak_last_round_earned_high_roller", #var_6b5a9f1cf7b9a33b: "ui_score_streak_time_in_use_high_roller", #var_636e590c35fff57d: "ui_score_streak_blocked_state_high_roller", #var_d18451bc463ec462: "ui_score_streak_used_this_life_high_roller", #var_a67f0bbf11f1fa72: "ui_score_streak_available_high_roller", #var_ee62d4ee0574a3e9: "ui_score_streak_index_high_roller", #var_fdb7f7fb190dfb30: "ui_score_streak_cost_high_roller"};
  [[var_d095f005c0da8be0]](#"high_roller", var_e178b41dd6a27748);
}

function private function_b61aa652f6c295e0() {
  self[[level.sharedfuncs[#"killstreak"][#"hash_3163ed1117273710"]]]();
}

function private function_9a5b5ccd01c88b31() {
  self[[level.sharedfuncs[#"killstreak"][#"hash_3163ed1117273710"]]]();
}

function private function_df4762cd4c5a4d27(params) {
  if(isDefined(self.perks["wildcard_high_roller"])) {
    params.var_bc80fe1ba4bc4e52[params.var_bc80fe1ba4bc4e52.size] = #"high_roller";
    return;
  }

  if(self.streakdata.streaks[#"high_roller"].quantity > 0) {
    params.var_bc80fe1ba4bc4e52[params.var_bc80fe1ba4bc4e52.size] = #"high_roller";
  }
}

function private function_74f5300fa6f53030(params) {
  if(params.classa.var_22adeafdea660e78 != params.classb.var_22adeafdea660e78) {
    return false;
  }

  return true;
}

function private function_880201aa8baef909(params) {
  params.copystruct.var_22adeafdea660e78 = params.classstruct.var_22adeafdea660e78;
  params.copystruct.var_3dc3538e1b2c4de9 = params.classstruct.var_3dc3538e1b2c4de9;
}

function private function_19bb303f3a93e7e1(params) {
  params.copiedstruct.var_22adeafdea660e78 = params.classstruct.var_22adeafdea660e78;
}

function private function_34d2b9325385441(params) {
  params.struct.var_22adeafdea660e78 = "none";
  params.struct.var_3dc3538e1b2c4de9 = 0;
}

function private function_5cc1f88469699f3d(params) {
  var_8c260c92a8bd05ea = level.sharedfuncs[#"loot"][#"hash_ca4103c28ac67fef"];

  if(params.var_4d362babbfd5b4b1 && !var_8c260c92a8bd05ea) {
    assertmsg("<dev string:x6e>");
  }

  if(level.gametypebundle.var_8c6019c19fcca74c) {
    cackillstreak = level.gametypebundle.var_8c6019c19fcca74c;
  } else if(self.var_8c6019c19fcca74c) {
    cackillstreak = self.var_8c6019c19fcca74c;
  } else if(params.var_4d362babbfd5b4b1 && var_8c260c92a8bd05ea) {
    lootid = self getplayerdata(level.loadoutdata, #"highrollerkillstreaksetup", #"killstreaklootid");

    if(lootid == 0) {
      cackillstreak = "none";
    } else {
      cackillstreak = [[var_8c260c92a8bd05ea]](lootid);

      if(cackillstreak.size == 0) {
        cackillstreak = "none";
      }
    }

    var_45262618c3f6102a = 1;
  } else {
    cackillstreak = self getplayerdata(level.loadoutdata, #"squadmembers", #"highrollerkillstreaksetup", #"killstreak");
    var_45262618c3f6102a = 1;
  }

  if(var_45262618c3f6102a && cackillstreak != "none") {
    streakbundles = level.streakglobals.streakbundles;

    if(!streakbundles[cackillstreak].var_883566fc1e9d2da3) {
      cackillstreak = "none";
    } else if(killstreakisrestricted(cackillstreak)) {
      cackillstreak = "none";
    } else {
      var_32dbca3143d9c4a5 = level.sharedfuncs[#"loot"][#"hash_e6e225cd660c4758"];

      if(var_32dbca3143d9c4a5 && self[[var_32dbca3143d9c4a5]](cackillstreak)) {
        cackillstreak = "none";
      }
    }
  }

  if(cackillstreak == "none") {
    if(!level.onlinegame || getdvarint(@ "xblive_privatematch")) {
      cackillstreak = function_78f358bd76c9853d(params);
    }
  }

  params.struct.var_22adeafdea660e78 = cackillstreak != "none" ? cackillstreak : "radar_ping";
  blueprintindex = function_9f6f840868cfaebb(params.var_4d362babbfd5b4b1, params.struct.var_22adeafdea660e78);

  if(level.gametypebundle.var_8c6019c19fcca74c) {
    blueprintindex = 0;
  }

  params.struct.var_3dc3538e1b2c4de9 = blueprintindex;
}

function private function_9f6f840868cfaebb(var_4d362babbfd5b4b1, killstreakref) {
  if(var_4d362babbfd5b4b1) {
    lootid = self getplayerdata(level.loadoutdata, "highRollerKillstreakSetup", "blueprintLootID");
  } else {
    lootid = self getplayerdata(level.loadoutdata, "squadMembers", "highRollerKillstreakSetup", "blueprintLootID");
  }

  return killstreaks::function_a9203223832db05d(killstreakref, lootid);
}

function private function_c068712dd5be0c27(params) {
  if(self.var_8c6019c19fcca74c) {
    params.struct.var_22adeafdea660e78 = self.var_8c6019c19fcca74c;
  }
}

function private function_5afc7eb048a89ecf(params) {
  if(isDefined(self.perks["wildcard_high_roller"])) {
    var_71fa156e711338fc = level.gametypebundle.var_8c6019c19fcca74c ?? self.var_8c6019c19fcca74c;

    if(!isDefined(var_71fa156e711338fc)) {
      var_71fa156e711338fc = params.loadoutstruct.var_22adeafdea660e78 ?? "radar_ping";
    }

    params.var_ff6326b758f9af76[#"high_roller"] = var_71fa156e711338fc;
  }
}

function private function_ba6f75ad0a9a15d8(params) {
  playerstreakdata = self[[level.sharedfuncs[#"killstreak"][#"getplayerstreakdata"]]]();
  var_ba30568bb8b61a7c = playerstreakdata.streaks[#"high_roller"];

  if(isDefined(self.perks["wildcard_high_roller"])) {
    if(!isDefined(var_ba30568bb8b61a7c)) {
      params.var_5c710f085ff14a15 = 1;
    }

    return;
  }

  if(isDefined(var_ba30568bb8b61a7c)) {
    if((var_ba30568bb8b61a7c.quantity ?? 0) == 0) {
      params.var_5c710f085ff14a15 = 1;
    }
  }
}

function private function_43925749fce6925d(params) {
  function_64930ca452e5c97d();
}

function private function_aed9781cf81dd1c2(params) {
  playerstreakdata = self[[level.sharedfuncs[#"killstreak"][#"getplayerstreakdata"]]]();

  if(!playerstreakdata) {
    return;
  }

  streakinfo = playerstreakdata.streaks[#"high_roller"];

  if(!streakinfo) {
    return;
  }

  if(isDefined(self.perks["wildcard_high_roller"])) {
    streakinfo.var_ee827611420942ac = undefined;
    return;
  }

  streakinfo.var_ee827611420942ac = 1;
}

function private function_c35bf7a73f65a349(params) {
  streakinfo = params.streakinfo;
  owner = streakinfo.owner;

  if(streakinfo.var_9384480e6997afd7 === #"high_roller" && isPlayer(owner)) {
    var_67784841ab96e816 = isDefined(owner.perks["wildcard_high_roller"]);

    if(!var_67784841ab96e816) {
      owner function_64930ca452e5c97d();
      playerstreakdata = owner[[level.sharedfuncs[#"killstreak"][#"getplayerstreakdata"]]]();

      if(isDefined(playerstreakdata.streaks[#"high_roller"])) {
        playerstreakdata.streaks[#"high_roller"] = undefined;
      }

      owner[[level.sharedfuncs[#"killstreak"][#"hash_3163ed1117273710"]]]();
    }
  }
}

function private function_64930ca452e5c97d() {
  var_ee62d4ee0574a3e9 = level.streakglobals.slotomnvars[#"high_roller"];

  if(var_ee62d4ee0574a3e9) {
    self setclientomnvar(var_ee62d4ee0574a3e9, 0);
  }
}

function private function_78f358bd76c9853d(params) {
  var_7237854e3be197ca = self.var_5f2121327659e90e;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  streakbundles = level.streakglobals.streakbundles;

  if(!streakbundles.size) {
    return "none";
  }

  var_8c260c92a8bd05ea = level.sharedfuncs[#"loot"][#"hash_ca4103c28ac67fef"];
  var_b213b3316abf14c3 = "none";
  var_81d0e14e62e212db = 0;
  var_8461aa9f1cd909da = level.gamemodebundle.streakearn == #"score";
  var_8690962f9c477a03 = level.onlinegame && params.var_4d362babbfd5b4b1;

  foreach(streakref, streakbundle in streakbundles) {
    if(!streakbundle.var_883566fc1e9d2da3) {
      continue;
    }

    if(streakref == params.struct.loadoutkillstreak1) {
      continue;
    }

    if(streakref == params.struct.loadoutkillstreak2) {
      continue;
    }

    if(streakref == params.struct.loadoutkillstreak3) {
      continue;
    }

    streakcost = var_8461aa9f1cd909da ? streakbundle.scorecost : streakbundle.kills;

    if(streakcost > var_81d0e14e62e212db) {
      if(var_8690962f9c477a03) {
        var_b066a5a142a81f53 = [[var_8c260c92a8bd05ea]](streakbundle.lootid);

        if(var_b066a5a142a81f53 == streakref) {
          var_b213b3316abf14c3 = streakref;
          var_81d0e14e62e212db = streakcost;
        }

        continue;
      }

      var_b213b3316abf14c3 = streakref;
      var_81d0e14e62e212db = streakcost;
    }
  }

  if(var_b213b3316abf14c3 == "none") {
    return "none";
  }

  self.var_5f2121327659e90e = var_b213b3316abf14c3;
  return var_b213b3316abf14c3;
}

function private debuginit() {
  devgui::function_9082edeb5db93280("<dev string:xbb>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd1>", "<dev string:xe2>", &function_23b7426013768636);
  devgui::function_77df7fe7dd273e10();
}

function private function_23b7426013768636() {
  player = getentbynum(0);

  if(isDefined(player)) {
    player[[level.sharedfuncs[#"perk"][#"giveperk"]]]("<dev string:xe7>");
    player[[level.sharedfuncs[#"killstreak"][#"awardkillstreak"]]]("<dev string:xfc>", "<dev string:x107>", undefined, undefined, undefined, #"high_roller");
  }
}

# /