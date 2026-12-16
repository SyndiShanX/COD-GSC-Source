/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_480ac8eb154c8bac.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace item_lootkey;

function private autoexec __init__system__() {
  system::register(#"item_lootkey", #"common_item", &function_f4420bb5697bd134, undefined);
}

function function_f4420bb5697bd134() {
  if(!isDefined(level.var_7cfa349300de9774)) {
    level.var_7cfa349300de9774 = spawnStruct();
  }

  if(!isDefined(level.gamemodebundle.lootkeybundle)) {
    return;
  }

  var_c6d327b881d9b04b = getscriptbundle(level.gamemodebundle.lootkeybundle);

  if(!isDefined(var_c6d327b881d9b04b)) {
    assertmsg("<dev string:x24>");
    return;
  }

  var_89006a1c264456aa = getscriptbundle(hashcat(%"hash_2ecd0e6a15cf428b", level.mapname, "_lootkey_bundle"));
  level.var_7cfa349300de9774.lootkeybundle = var_89006a1c264456aa ?? var_c6d327b881d9b04b;

  if(!isDefined(level.var_7cfa349300de9774.lootkeybundle)) {
    return;
  }

  if(!utility::callsharedfunc(#"game", #"iscommonitemenabled")) {
    return;
  }

  common_item::function_4b30c091d3b04a25("lootkey");
  common_item::function_84174b793b5fe9a7("lootkey", #"use", &function_553a21b99a568a87);
  common_item::function_84174b793b5fe9a7("lootkey", #"hash_7e229a719d57bfe1", &utility::always_true);

  level thread function_ad090627e3ca61b4();
}

function function_553a21b99a568a87(itembundle, item, autouse, var_981c264073bf1154) {
  if(item.var_4631081df2c3fb6a) {
    if(isDefined(item.owner) && item.owner != self) {
      return true;
    }

    if(isDefined(item) && isDefined(item.root)) {
      item.root delete();
    }
  }

  if(isDefined(self.var_7cdcfc5fb5849f1a) && self.var_7cdcfc5fb5849f1a != 0) {
    var_fcaa4d3a5ca6121d = ["", "zmloot_lootkey_small", "zmloot_lootkey_medium", "zmloot_lootkey_large", "zmloot_lootkey_legendary"][self.var_7cdcfc5fb5849f1a];
    common_item::items_spawnnewitemfromscriptable(var_fcaa4d3a5ca6121d, self.origin);
  }

  for(i = 1; i < ["", "t10_zm_lootkey_small", "t10_zm_lootkey_medium", "t10_zm_lootkey_large", "t10_zm_lootkey_legendary"].size; i++) {
    if(itembundle.ref == ["", "t10_zm_lootkey_small", "t10_zm_lootkey_medium", "t10_zm_lootkey_large", "t10_zm_lootkey_legendary"][i]) {
      self.var_7cdcfc5fb5849f1a = i;
      break;
    }
  }

  sparams = {
    #owner: self
  };

  if(isDefined(self.var_7cdcfc5fb5849f1a) && self.var_7cdcfc5fb5849f1a != 0) {
    sparams.var_41f8529e24f6fb4b = self.var_7cdcfc5fb5849f1a;
  }

  callback::callback("lootkey_used", sparams);
  return false;
}

function on_ai_killed(params) {
  if(self.var_48960fedb514aedd || self.var_a13bed1ac47e1b2c || self.var_f7fb30c6fe83c8e3) {
    return;
  }

  n_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);

  if(n_round > 0 && n_round < 15) {
    var_48e5ffcba8be38a6 = level.var_7cfa349300de9774.lootkeybundle.var_43bfb2f05feb9a16;
  } else if(n_round >= 15 && n_round < 25) {
    var_48e5ffcba8be38a6 = level.var_7cfa349300de9774.lootkeybundle.var_43bfb1f05feb97e3;
  } else if(n_round >= 25 && n_round < 35) {
    var_48e5ffcba8be38a6 = level.var_7cfa349300de9774.lootkeybundle.var_43bfb0f05feb95b0;
  } else if(n_round >= 35) {
    var_48e5ffcba8be38a6 = level.var_7cfa349300de9774.lootkeybundle.var_43bfb7f05feba515;
  }

  if(!isDefined(var_48e5ffcba8be38a6)) {
    var_48e5ffcba8be38a6 = level.var_7cfa349300de9774.lootkeybundle.var_43bfb2f05feb9a16;
  }

  if(isDefined(self.aicategory) && self.aicategory != "normal") {
    spawnoptions = common_item::function_65c7b093a7001815(self.origin);
    common_item::function_38cde6a6acb68ea6(var_48e5ffcba8be38a6, 1, spawnoptions);
  }
}

function function_b17c68cf95160f9f(reward_level) {
  assert(isint(reward_level), "<dev string:x4d>");
  var_d84843677033ae3a = [undefined, level.var_7cfa349300de9774.lootkeybundle.var_feb6862a1ab64082, level.var_7cfa349300de9774.lootkeybundle.var_8fcb8c7b05279bd0, level.var_7cfa349300de9774.lootkeybundle.var_5905e18773b9aefe, level.var_7cfa349300de9774.lootkeybundle.var_73d2627deb8eef2c][reward_level];

  if(isDefined(var_d84843677033ae3a)) {
    return var_d84843677033ae3a;
  }
}

function function_1dcea2dbc321ee7(var_d9906d678f78a3fa) {
  assert(isxhashasset(var_d9906d678f78a3fa), "<dev string:x87>");
  var_571861311f1508e0 = [undefined, level.var_7cfa349300de9774.lootkeybundle.var_feb6862a1ab64082, level.var_7cfa349300de9774.lootkeybundle.var_8fcb8c7b05279bd0, level.var_7cfa349300de9774.lootkeybundle.var_5905e18773b9aefe, level.var_7cfa349300de9774.lootkeybundle.var_73d2627deb8eef2c];

  for(i = 0; i < var_571861311f1508e0.size + 1; i++) {
    lootkeybundle = var_571861311f1508e0[i];

    if(lootkeybundle == var_d9906d678f78a3fa) {
      return i;
    }
  }
}

function private function_ad090627e3ca61b4() {
  devgui::function_9082edeb5db93280("<dev string:xc9>");
  devgui::function_cd4e263c1f3018ae("<dev string:xdb>", "<dev string:xdb>", &function_432dce99190e4555);
  devgui::function_77df7fe7dd273e10();
}

function function_432dce99190e4555(a_params) {
  spawnoptions = common_item::function_b5f9898fe07a29f9(level.players[0]);
  common_item::function_38cde6a6acb68ea6("<dev string:xf1>", 9, spawnoptions);
}

# /