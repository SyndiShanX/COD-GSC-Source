/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_177dd3bc9470a6b5.gsc
**********************************************/

#using script_1637b912f50c85d2;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\br\gametypes\br_circle_peek.gsc;
#using script_53d999e26576a580;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\conditional_container;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\poi;

#namespace namespace_a77ba43de7b3e276;

function private autoexec __init__system__() {
  system::register(#"hash_df54e8756799f66b", [#"common_item", #"activity_common", #"spatial_zone_container"], &init, undefined);
}

function private init() {
  if(!common_item::items_isenabled()) {
    return;
  }

  if(!activity_common::function_54d6e6ddd48363b7()) {
    return;
  }

  if(!isbrgamemode()) {
    return;
  }

  var_3c8441d2cace240a = function_7bef2be0b2cda59a();

  if(!isDefined(var_3c8441d2cace240a) || var_3c8441d2cace240a.size == 0) {
    return;
  }

  function_4e9ede7826376974();
  function_35f02c66d294a91d();
  function_9016ecc89e90c94a();
  function_d47c263e661bd81b();
  level thread function_9824ecddec0fd99f();
}

function private function_4e9ede7826376974() {
  level.var_24ce2fa3f4e798ce = {};
  level.var_24ce2fa3f4e798ce.var_cc0e4315eede2fec = [];
  level.var_24ce2fa3f4e798ce.var_ec04bf3a584cbd90 = [];
  level.var_24ce2fa3f4e798ce.hidepercent = utility::function_48f723fdc612ec65(@ "hash_cde23b521b81aa73", 0.7, level.gametypebundle.var_e03c6c6524bde63c);
  level.var_24ce2fa3f4e798ce.var_eae36c09cff3d6c0 = utility::function_49a778e73bbb0f58(@ "hash_d9a778f31a83da20", "", level.gametypebundle.var_eae36c09cff3d6c0);
  level.var_24ce2fa3f4e798ce.var_3a2cc4e923991ef5 = utility::function_edc4cc03e9e60b3e(@ "hash_526a7311f94ae394", 1200, level.gametypebundle.var_9cb095042fb73d82);
  level.var_24ce2fa3f4e798ce.var_ca4984dbd98c87af = utility::function_edc4cc03e9e60b3e(@ "hash_bcb0c81517def3a4", 315, level.gametypebundle.var_ca4984dbd98c87af);
  level.var_24ce2fa3f4e798ce.var_d2733bebc895f475 = utility::function_edc4cc03e9e60b3e(@ "hash_36c299d6f9524df8", 0, level.gametypebundle.var_d2733bebc895f475);
  level.var_24ce2fa3f4e798ce.locationmin = utility::function_edc4cc03e9e60b3e(@ "hash_61d045aa9b2d5565", 3, level.gametypebundle.locationmin);
  level.var_24ce2fa3f4e798ce.var_f0371c3aaa1db0b7 = utility::function_edc4cc03e9e60b3e(@ "hash_d730f6c60eca50fe", 0, level.gametypebundle.var_f0371c3aaa1db0b7);
  level.var_24ce2fa3f4e798ce.lastcircle = utility::function_edc4cc03e9e60b3e(@ "hash_96878da693689ccd", 4, level.gametypebundle.lastcircle);
  level.var_24ce2fa3f4e798ce.var_6b059ba6e7923b61 = utility::function_edc4cc03e9e60b3e(@ "hash_41d708400ba020e1", 5, level.gametypebundle.var_6b059ba6e7923b61);
  level.var_24ce2fa3f4e798ce.var_e44ee9b00344ffc6 = utility::function_edc4cc03e9e60b3e(@ "hash_8152d3da5f317323", 0, level.gametypebundle.var_e44ee9b00344ffc6);
  level.var_24ce2fa3f4e798ce.rewards = {};
  level.var_24ce2fa3f4e798ce.rewards.categorytogroup = [];
  level.var_24ce2fa3f4e798ce.rewards.grouptorewards = [];
  level.var_24ce2fa3f4e798ce.rewards.scalertoscaleinfo = [];
  level.var_24ce2fa3f4e798ce.rewards.rewardtotype = [];
  level.var_24ce2fa3f4e798ce.rewards.rewardtovalue = [];
  level.var_24ce2fa3f4e798ce.var_d2958f8f05865d78 = utility::function_48f723fdc612ec65(@ "hash_e417538156777b68", 0.2, level.gametypebundle.var_d2958f8f05865d78);
  level.var_24ce2fa3f4e798ce.var_ffa2c5fe1c38cb78 = utility::function_edc4cc03e9e60b3e(@ "scr_br_quest_bonus_enabled", 1, level.gametypebundle.var_ffa2c5fe1c38cb78);
  level.var_24ce2fa3f4e798ce.var_1900cf632676172b = utility::function_edc4cc03e9e60b3e(@ "hash_fc594163bc63961b", 5, level.gametypebundle.var_1900cf632676172b);
  level.var_24ce2fa3f4e798ce.var_286863dc363b45d0 = utility::function_edc4cc03e9e60b3e(@ "hash_868a4514edae1c1d", 1, level.gametypebundle.var_286863dc363b45d0);
  level.var_24ce2fa3f4e798ce.tiers = [];

  if(!level.var_7a5ae1416d298edd) {
    level.var_7a5ae1416d298edd = &namespace_5c4d20478f7c27fb::function_af273cd97b41f6f0;
  }

  if(!utility::issharedfuncdefined(#"br_legendary_supply_drop", #"legendary_supply_oncrateuse")) {
    utility::registersharedfunc(#"br_legendary_supply_drop", #"legendary_supply_oncrateuse", &namespace_b07ae935f75c3c1d::function_4059aab25747f034);
  }

  var_c6ed3d9889279ae0 = ["BRPlayerEnterGulagMoment", "BRPlayerLeaveGulagMoment", "BRPlayerKilledMoment", "BRPlayerRespawnedMoment", "BRCircleTick", "BRCircleRelocate", "BRTimerExpired", "BRCacheOpened", "BRAgentKilledMoment"];
  var_38c5026e3d88a5d = level.activities.activitymoments;
  var_38c5026e3d88a5d = arraycombine(var_38c5026e3d88a5d, var_c6ed3d9889279ae0);
  level.var_e4594d201dbdb749 = getnoentvolumearray("exclude_contract_objectives", #script_noteworthy);
  var_bd05d7c4541fe595 = strtok(level.var_24ce2fa3f4e798ce.var_eae36c09cff3d6c0, ", ");

  foreach(var_a7d2754b3c70f71c in var_bd05d7c4541fe595) {
    foreach(volume in level.var_e4594d201dbdb749) {
      if(volume.targetname == var_a7d2754b3c70f71c) {
        level.var_e4594d201dbdb749 = arrayremove(level.var_e4594d201dbdb749, volume);
        break;
      }
    }
  }
}

function private function_35f02c66d294a91d() {
  activity_common::function_9fd46b47e0d8481d(2, &function_4f6e32ed3053e085);
  activity_common::function_9fd46b47e0d8481d(3, &function_6a00b6bdcad6bd09);
  activity_common::function_9fd46b47e0d8481d(1, &setupinstance);
  activity_common::function_9fd46b47e0d8481d(4, &function_90a01c3afa80c539);
  common_item::function_4b30c091d3b04a25("activitystarter");
  common_item::function_84174b793b5fe9a7("activitystarter", #"hash_e8583c899ddff7b", &function_85b88974c6b75949);
  common_item::function_84174b793b5fe9a7("activitystarter", #"use", &function_12b6d87b587420e4);
  common_item::function_84174b793b5fe9a7("activitystarter", #"hash_9e49dfaa7c147654", &function_a2614196c53bf7a2);
  callback::add("lootcache_looted", &function_ff0cca529842eb06);
  callback::add(#"hash_51a6b1f1e6e29d3c", &function_ff0cca529842eb06);
  callback::add("circle_relocation", &function_f8a4a23edd4f52ad);
  callback::add("br_player_killed", &onplayerkilled);
  callback::add(#"hash_c15c682d6a5dcae0", &onplayerentergulag);
  callback::add(#"hash_438552ad6e5b08a0", &function_c94b44f4b59ca287);
  callback::add(#"br_player_respawn", &function_3f84c7c5a53692ff);
  callback::add(#"on_ai_killed", &onagentkilled);
  level.var_24ce2fa3f4e798ce.var_a9b234c9e9601ab0 = &function_28779161e0912456;
  thread br_circle_peek::setupcirclepeek();
  br_circle::registercirclecallbacks(3, &dangercircletick, &dangermulticircletick, &function_dd32a8bb6a1fe649);
  utility::registersharedfunc(#"br", #"hash_209c6b6e037bd0ea", &function_afc15d4bdb062dff);
  level.var_941fc1b70b63fdab = &function_ec033034ce1ae61;
}

function private function_ec033034ce1ae61() {
  return level.var_24ce2fa3f4e798ce;
}

function private function_9016ecc89e90c94a() {
  var_3c8441d2cace240a = function_7bef2be0b2cda59a();

  if(!isDefined(var_3c8441d2cace240a) || var_3c8441d2cace240a.size == 0) {
    return;
  }

  level.var_24ce2fa3f4e798ce.var_3f09331d04a683ad = [];
  level.var_24ce2fa3f4e798ce.var_af82df8473fe6b7 = [];

  for(listindex = 0; listindex < var_3c8441d2cace240a.size; listindex++) {
    entry = var_3c8441d2cace240a[listindex];

    if(!entry.activity || !entry.variant) {
      continue;
    }

    if(isDefined(entry.scriptable)) {
      level.var_24ce2fa3f4e798ce.var_3f09331d04a683ad[entry.scriptable] = entry.variant;
      level.var_24ce2fa3f4e798ce.var_af82df8473fe6b7[entry.scriptable] = entry.spawninfo;
    }

    function_a9a8165656e26139("ui_br_objective_types", listindex, 1, 1);
    namespace_9085ae059032a84f::function_74af1ab4059e3c06(entry.activity, entry.variant);
  }
}

function private function_d47c263e661bd81b() {
  level.var_24ce2fa3f4e798ce.var_cbd7f4e8feb34f18 = [];
  var_89d075e90f6ca66d = tablelookupgetnumrows("mp/brmissions.csv");

  for(var_39520877e3384490 = 0; var_39520877e3384490 < var_89d075e90f6ca66d; var_39520877e3384490++) {
    tableindex = int(tablelookupbyrow("mp/brmissions.csv", var_39520877e3384490, 0));
    missionref = tablelookupbyrow("mp/brmissions.csv", var_39520877e3384490, 1);
    level.var_24ce2fa3f4e798ce.var_cbd7f4e8feb34f18[missionref] = tableindex;
  }
}

function private function_7bef2be0b2cda59a() {
  listbundlename = level.gametypebundle.var_3c8441d2cace240a;
  listoverride = getDvar(@ "hash_c16eabfbddcb41a2", "");

  if(listoverride != "") {
    listbundlename = "activitystarterlist:" + listoverride;
  }

  if(!isDefined(listbundlename)) {
    return;
  }

  listbundle = getscriptbundle(listbundlename);

  if(!isDefined(listbundle)) {
    return;
  }

  return listbundle.var_3c8441d2cace240a;
}

function private function_9824ecddec0fd99f() {
  level endon(#"game_ended");

  if(!isDefined(level.var_24ce2fa3f4e798ce)) {
    return;
  }

  utility::flag_wait("onStartGameTypeFinished");
  level.var_24ce2fa3f4e798ce.var_5bbdc30b6feaec4a = [];
  level.var_24ce2fa3f4e798ce.hiddentablets = [];
  level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675 = [];
  level.var_24ce2fa3f4e798ce.var_eadfe43e300095f8 = [];
  level.var_24ce2fa3f4e798ce.var_b073c6c9822b3544 = teams::squadasteamenabled() && getdvarint(@ "hash_c74cd10916ec3f46", 0);
  level.var_24ce2fa3f4e798ce.var_83d96d332c90289 = getdvarint(@ "hash_71b547668a085e68", 1) == 1;
  var_a607fd9f7950bc61 = [];
  var_8838247fda60ea73 = [];
  var_f0371c3aaa1db0b7 = level.var_24ce2fa3f4e798ce.var_f0371c3aaa1db0b7;

  if(level.var_24ce2fa3f4e798ce.locationmin > 0 && isDefined(level.poi_names)) {
    foreach(poi in level.poi_names) {
      poiname = poi::function_356e66e91a150a02(poi);
      var_8838247fda60ea73[poiname] = level.var_24ce2fa3f4e798ce.locationmin;
    }
  }

  var_7de5dad0b8cc8c91 = getdvarint(@ "hash_9896905a180dc84", 1);

  foreach(scriptable, variant in level.var_24ce2fa3f4e798ce.var_3f09331d04a683ad) {
    tablets = getentitylessscriptablearray(scriptable);
    tablets = function_5713d46873b29625(tablets);
    spawninfo = level.var_24ce2fa3f4e798ce.var_af82df8473fe6b7[scriptable];

    foreach(tablet in tablets) {
      if(function_548788523dc12975(variant, tablet)) {
        if(var_7de5dad0b8cc8c91 && spawninfo.mincircle > 0) {
          level.var_24ce2fa3f4e798ce.hiddentablets[level.var_24ce2fa3f4e798ce.hiddentablets.size] = tablet;
        } else {
          var_a607fd9f7950bc61[var_a607fd9f7950bc61.size] = tablet;
        }

        continue;
      }

      if(!getcodegate(#"hash_7fff7c13f6cce76f")) {
        namespace_5c4d20478f7c27fb::function_6bffa5b640e96072(tablet);
      }
    }
  }

  var_760d06f9e500845d = int(var_a607fd9f7950bc61.size * level.var_24ce2fa3f4e798ce.hidepercent);
  var_a607fd9f7950bc61 = arrayrandomize(var_a607fd9f7950bc61);
  level.var_24ce2fa3f4e798ce.hiddentablets = arrayrandomize(level.var_24ce2fa3f4e798ce.hiddentablets);
  level.var_24ce2fa3f4e798ce.hiddentablets = arraycombine(level.var_24ce2fa3f4e798ce.hiddentablets, utility::array_slice(var_a607fd9f7950bc61, 0, var_760d06f9e500845d));
  level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675 = utility::array_slice(var_a607fd9f7950bc61, var_760d06f9e500845d, var_a607fd9f7950bc61.size);
  level.var_24ce2fa3f4e798ce.var_5bbdc30b6feaec4a = arraycombine(level.var_24ce2fa3f4e798ce.hiddentablets, level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675);
  function_487867c8d2e3eec4(var_8838247fda60ea73);
  function_1d47fc84a51893f1(var_f0371c3aaa1db0b7);
  function_8d1feb0d9dcc2d6e();

  foreach(tablet in level.var_24ce2fa3f4e798ce.var_5bbdc30b6feaec4a) {
    assert(isDefined(tablet.var_edc89ff04fe6a343), "<dev string:x24>" + tablet getscriptableindex() + "<dev string:x40>");
  }

  level thread function_2b369520ddba33ad();
  totalcontracts = level.var_24ce2fa3f4e798ce.var_5bbdc30b6feaec4a.size;
  activecontracts = level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675.size;
  hiddencontracts = level.var_24ce2fa3f4e798ce.hiddentablets.size;
  level.var_24ce2fa3f4e798ce.var_1b0c92a836296d3a = activecontracts;
  br_analytics::branalytics_inittablets(totalcontracts, activecontracts, hiddencontracts, level.var_24ce2fa3f4e798ce.hidepercent);

  if(utility::issharedfuncdefined(#"gametype", #"hash_1c48ad8e4dae6be5")) {
    level.var_24ce2fa3f4e798ce thread utility::callsharedfunc(#"gametype", #"hash_1c48ad8e4dae6be5");
  } else if(br_gametypes::isfeatureenabled(#"tabletreplace")) {
    level.var_24ce2fa3f4e798ce thread tabletreplace();
  } else if(var_7de5dad0b8cc8c91) {
    level.var_24ce2fa3f4e798ce thread delayedshowtablets();
  }

  level callback::callback(#"hash_92f629d70137a6ae");
  level utility::flag_set(#"hash_92f629d70137a6ae");

  thread function_76347ba97624b4a1();
}

function function_28779161e0912456(team) {
  if(isDefined(level.var_24ce2fa3f4e798ce) && isDefined(level.var_24ce2fa3f4e798ce.var_ec04bf3a584cbd90)) {
    return level.var_24ce2fa3f4e798ce.var_ec04bf3a584cbd90[team];
  }
}

function function_76347ba97624b4a1() {
  level endon(#"game_ended");

  while(true) {
    var_66d9efe1edd7b4f7 = getdvarint(@ "hash_86d0a6d671419333", 0);

    if(var_66d9efe1edd7b4f7 > 0) {
      setDvar(@ "hash_86d0a6d671419333", 0);
      var_66d9efe1edd7b4f7 = min(var_66d9efe1edd7b4f7, level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675.size);

      foreach(tablet in level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675) {
        function_e0a5bf95d38bf455(tablet);
        var_66d9efe1edd7b4f7 -= 1;

        if(var_66d9efe1edd7b4f7 <= 0) {
          break;
        }

        waitframe();
      }
    }

    wait 0.5;
  }
}

function private function_487867c8d2e3eec4(var_8838247fda60ea73) {
  if(!var_8838247fda60ea73 || !var_8838247fda60ea73.size) {
    return;
  }

  for(i = level.var_24ce2fa3f4e798ce.hiddentablets.size - 1; i >= 0; i--) {
    tablet = level.var_24ce2fa3f4e798ce.hiddentablets[i];
    poi = poi::poi_findpoioriginisin(tablet.origin);
    poiname = poi::function_356e66e91a150a02(poi);
    spawninfo = level.var_24ce2fa3f4e798ce.var_af82df8473fe6b7[tablet.type];

    if(spawninfo && spawninfo.mincircle > 0) {
      continue;
    }

    if(isDefined(poiname) && isDefined(var_8838247fda60ea73[poiname])) {
      namespace_5c4d20478f7c27fb::function_f8419d4926b6e433(tablet);
      level.var_24ce2fa3f4e798ce.hiddentablets[i] = level.var_24ce2fa3f4e798ce.hiddentablets[level.var_24ce2fa3f4e798ce.hiddentablets.size - 1];
      level.var_24ce2fa3f4e798ce.hiddentablets[level.var_24ce2fa3f4e798ce.hiddentablets.size - 1] = undefined;
      var_8838247fda60ea73[poiname]--;

      if(!var_8838247fda60ea73[poiname]) {
        var_8838247fda60ea73[poiname] = undefined;

        if(!var_8838247fda60ea73.size) {
          break;
        }
      }
    }
  }
}

function private function_1d47fc84a51893f1(var_f0371c3aaa1db0b7) {
  var_f0371c3aaa1db0b7 -= level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675.size;

  if(var_f0371c3aaa1db0b7 <= 0) {
    return;
  }

  for(i = level.var_24ce2fa3f4e798ce.hiddentablets.size - 1; i >= 0; i--) {
    tablet = level.var_24ce2fa3f4e798ce.hiddentablets[i];
    spawninfo = level.var_24ce2fa3f4e798ce.var_af82df8473fe6b7[tablet.type];

    if(spawninfo && spawninfo.mincircle > 0) {
      continue;
    }

    if(br_circle::ispointwithininitialdangercircle(tablet.origin)) {
      namespace_5c4d20478f7c27fb::function_f8419d4926b6e433(tablet);
      level.var_24ce2fa3f4e798ce.hiddentablets[i] = level.var_24ce2fa3f4e798ce.hiddentablets[level.var_24ce2fa3f4e798ce.hiddentablets.size - 1];
      level.var_24ce2fa3f4e798ce.hiddentablets[level.var_24ce2fa3f4e798ce.hiddentablets.size - 1] = undefined;
      var_f0371c3aaa1db0b7--;

      if(var_f0371c3aaa1db0b7 == 0) {
        break;
      }
    }
  }
}

function private function_8d1feb0d9dcc2d6e() {
  var_e02d95db19e3e345 = level.var_24ce2fa3f4e798ce.var_3a2cc4e923991ef5;
  var_1a0e6f2636db14c5 = level.var_24ce2fa3f4e798ce.var_d2733bebc895f475;
  var_ff9c5d2de97da123 = level.var_24ce2fa3f4e798ce.var_ca4984dbd98c87af;

  if(var_e02d95db19e3e345 > 0 || var_1a0e6f2636db14c5 > 0 || var_ff9c5d2de97da123 > 0) {
    var_82c6c7815fe431e1 = 0;
    var_ea6a40311d9c88b4 = [];

    for(i = level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675.size - 1; i >= 0; i--) {
      tablet = level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675[i];
      excluded = tablet namespace_5c4d20478f7c27fb::function_68f2ccbc07be54d(var_e02d95db19e3e345, level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675);
      var_865c04b9fd9a5439 = tablet namespace_5c4d20478f7c27fb::function_68f2ccbc07be54d(var_1a0e6f2636db14c5, level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675, activity_instance_common::getactivitytype(tablet.var_edc89ff04fe6a343.activityinstance));
      var_ba128678dea71907 = tablet namespace_5c4d20478f7c27fb::function_62fbf778fbab9c2b(var_ff9c5d2de97da123, level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675);

      if(excluded || var_865c04b9fd9a5439 || var_ba128678dea71907) {
        var_ea6a40311d9c88b4[var_ea6a40311d9c88b4.size] = tablet;
        level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675[i] = level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675[level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675.size - 1];
        level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675[level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675.size - 1] = undefined;
        var_82c6c7815fe431e1++;
      }
    }

    namespace_5c4d20478f7c27fb::function_28cfe75da788438f("CONTRACT", "Repopulating " + var_82c6c7815fe431e1 + " Contracts due to distance exclusion.");

    for(i = level.var_24ce2fa3f4e798ce.hiddentablets.size - 1; i >= 0; i--) {
      if(var_82c6c7815fe431e1 == 0) {
        break;
      }

      tablet = level.var_24ce2fa3f4e798ce.hiddentablets[i];
      spawninfo = level.var_24ce2fa3f4e798ce.var_af82df8473fe6b7[tablet.type];

      if(spawninfo && spawninfo.mincircle > 0) {
        continue;
      }

      excluded = tablet namespace_5c4d20478f7c27fb::function_68f2ccbc07be54d(var_e02d95db19e3e345, level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675);
      var_865c04b9fd9a5439 = tablet namespace_5c4d20478f7c27fb::function_68f2ccbc07be54d(var_1a0e6f2636db14c5, level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675, activity_instance_common::getactivitytype(tablet.var_edc89ff04fe6a343.activityinstance));
      var_ba128678dea71907 = tablet namespace_5c4d20478f7c27fb::function_62fbf778fbab9c2b(var_ff9c5d2de97da123, level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675);

      if(!(excluded || var_865c04b9fd9a5439 || var_ba128678dea71907)) {
        namespace_5c4d20478f7c27fb::function_f8419d4926b6e433(tablet);
        level.var_24ce2fa3f4e798ce.hiddentablets[i] = level.var_24ce2fa3f4e798ce.hiddentablets[level.var_24ce2fa3f4e798ce.hiddentablets.size - 1];
        level.var_24ce2fa3f4e798ce.hiddentablets[level.var_24ce2fa3f4e798ce.hiddentablets.size - 1] = undefined;
        var_82c6c7815fe431e1--;
      }
    }

    if(var_82c6c7815fe431e1) {
      namespace_5c4d20478f7c27fb::function_28cfe75da788438f("CONTRACT", "Failed to repopulate " + var_82c6c7815fe431e1 + " Contracts.");
    }

    level.var_24ce2fa3f4e798ce.hiddentablets = arraycombine(level.var_24ce2fa3f4e798ce.hiddentablets, var_ea6a40311d9c88b4);
  }
}

function private function_2b369520ddba33ad() {
  level endon(#"game_ended");

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_5bbdc30b6feaec4a) || level.var_24ce2fa3f4e798ce.var_5bbdc30b6feaec4a.size == 0) {
    return;
  }

  flags::gameflagwait("prematch_done");
  var_ef273788189c67cd = getdvarint(@ "hash_88cc8ac36a3c2863", 32);
  tablet_throttle = throttle::throttle_initialize_gate("tablet", var_ef273788189c67cd);

  foreach(tablet in level.var_24ce2fa3f4e798ce.hiddentablets) {
    throttle::function_793863e476bf1524(tablet_throttle);
    namespace_5c4d20478f7c27fb::function_6bffa5b640e96072(tablet);
  }

  throttle::throttle_destroy(tablet_throttle);
}

function delayedshowtablets() {
  if(!isDefined(level.br_level)) {
    return;
  }

  if(level.br_circle_disabled) {
    return;
  }

  flags::gameflagwait("prematch_done");
  lastcircle = int(min(level.var_24ce2fa3f4e798ce.lastcircle, level.br_level.br_circleclosetimes.size));
  showpercent = getdvarfloat(@ "hash_743253d28cd0d1f7", 0.3);
  validtablets = [];
  var_1fca032a3e4ac57d = getdvarint(@ "hash_256e361ad85b753", 32);
  var_2c79f2b1b59c9d6d = throttle::throttle_initialize_gate("delayedShowTablet", var_1fca032a3e4ac57d);

  for(i = 0; i < level.var_24ce2fa3f4e798ce.hiddentablets.size; i++) {
    throttle::function_793863e476bf1524(var_2c79f2b1b59c9d6d);
    tablet = level.var_24ce2fa3f4e798ce.hiddentablets[i];
    tablet.circleindex = br_circle_util::function_b9385c27e6459e42(tablet.origin);

    if(tablet.circleindex >= 0) {
      validtablets[validtablets.size] = tablet;
    }
  }

  throttle::throttle_destroy(var_2c79f2b1b59c9d6d);
  level.var_24ce2fa3f4e798ce.hiddentablets = arrayrandomize(validtablets);
  level.var_24ce2fa3f4e798ce.var_1eb36bef03722400 = [];

  for(i = 0; i < level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675.size; i++) {
    tablettype = level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675[i].type;

    if(!arraycontains(level.var_24ce2fa3f4e798ce.var_1eb36bef03722400, tablettype)) {
      level.var_24ce2fa3f4e798ce.var_1eb36bef03722400[level.var_24ce2fa3f4e798ce.var_1eb36bef03722400.size] = tablettype;
    }
  }

  while(true) {
    level waittill(#"br_circle_set");

    if(!level.br_circle.circleindex) {
      br_analytics::branalytics_delayedshowtablets(0, showpercent, validtablets.size, 0);
      continue;
    }

    var_e02d95db19e3e345 = level.var_24ce2fa3f4e798ce.var_3a2cc4e923991ef5;
    var_eb798324546a36c4 = [];
    var_877226b6f2d75f2f = [];

    foreach(scriptable, spawninfo in level.var_24ce2fa3f4e798ce.var_af82df8473fe6b7) {
      var_877226b6f2d75f2f[scriptable] = 0;

      if(namespace_5c4d20478f7c27fb::function_ca55fe718632b570(spawninfo) != 1) {
        var_eb798324546a36c4[scriptable] = 0;
        continue;
      }

      var_6ae7618eedc05d79 = namespace_5c4d20478f7c27fb::function_dc401ee9c856c395(spawninfo);

      if(var_6ae7618eedc05d79 > -1) {
        var_eb798324546a36c4[scriptable] = var_6ae7618eedc05d79;
        continue;
      }

      var_eb798324546a36c4[scriptable] = spawninfo.var_c33340dd29167082;
    }

    validtablets = [];
    prioritytablets = [];
    skippedtablets = [];
    var_419f3b6b8e8c6c39 = [];

    for(i = 0; i < level.var_24ce2fa3f4e798ce.hiddentablets.size; i++) {
      tablet = level.var_24ce2fa3f4e798ce.hiddentablets[i];

      if(!isDefined(tablet)) {
        continue;
      }

      if(tablet.circleindex >= level.br_circle.circleindex) {
        result = namespace_5c4d20478f7c27fb::function_ca55fe718632b570(tablet.task.type);

        if(result == -1) {
          continue;
        } else if(result == 0) {
          skippedtablets[skippedtablets.size] = tablet;
          continue;
        }

        if(var_eb798324546a36c4[tablet.type] > 0) {
          if(level.var_24ce2fa3f4e798ce.var_e44ee9b00344ffc6 && var_e02d95db19e3e345 > 0) {
            if(tablet namespace_5c4d20478f7c27fb::function_34071c53dfc789e6(var_e02d95db19e3e345) || tablet namespace_5c4d20478f7c27fb::function_1ae755867d59c68(var_e02d95db19e3e345, validtablets)) {
              var_419f3b6b8e8c6c39[var_419f3b6b8e8c6c39.size] = tablet;
              continue;
            }
          }

          prioritytablets[prioritytablets.size] = tablet;
          var_eb798324546a36c4[tablet.type]--;
          continue;
        }

        if(var_e02d95db19e3e345 > 0) {
          if(tablet namespace_5c4d20478f7c27fb::function_34071c53dfc789e6(var_e02d95db19e3e345)) {
            skippedtablets[skippedtablets.size] = tablet;
            continue;
          }

          if(tablet namespace_5c4d20478f7c27fb::function_1ae755867d59c68(var_e02d95db19e3e345, validtablets)) {
            skippedtablets[skippedtablets.size] = tablet;
            continue;
          }
        }

        validtablets[validtablets.size] = tablet;
      }
    }

    if(level.var_24ce2fa3f4e798ce.var_e44ee9b00344ffc6) {
      foreach(tablet in var_419f3b6b8e8c6c39) {
        if(var_eb798324546a36c4[tablet.type] > 0) {
          prioritytablets[prioritytablets.size] = tablet;
          var_eb798324546a36c4[tablet.type]--;
        }
      }
    }

    showcount = int(ceil(validtablets.size * showpercent));
    var_e5702e20fac1982c = int(max(0, level.var_24ce2fa3f4e798ce.var_1b0c92a836296d3a - level.var_24ce2fa3f4e798ce.var_1b0c92a836296d3a / level.var_24ce2fa3f4e798ce.var_6b059ba6e7923b61 * level.br_circle.circleindex - level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675.size));
    showcount = minint(showcount, var_e5702e20fac1982c);
    var_cb3b8ec1111fac84 = 0;

    foreach(tablet in prioritytablets) {
      if(!isDefined(tablet)) {
        continue;
      }

      namespace_5c4d20478f7c27fb::function_f8419d4926b6e433(tablet);
      var_877226b6f2d75f2f[tablet.type]++;
      var_cb3b8ec1111fac84++;
    }

    foreach(tablet in validtablets) {
      if(var_cb3b8ec1111fac84 >= showcount) {
        skippedtablets[skippedtablets.size] = tablet;
        continue;
      }

      if(var_877226b6f2d75f2f[tablet.type] >= level.var_24ce2fa3f4e798ce.var_af82df8473fe6b7[tablet.type].var_ce584e150b2ca66c && level.var_24ce2fa3f4e798ce.var_af82df8473fe6b7[tablet.type].var_ce584e150b2ca66c >= 0) {
        skippedtablets[skippedtablets.size] = tablet;
        continue;
      }

      namespace_5c4d20478f7c27fb::function_f8419d4926b6e433(tablet);
      var_877226b6f2d75f2f[tablet.type]++;
      var_cb3b8ec1111fac84++;
    }

    level.var_24ce2fa3f4e798ce.hiddentablets = skippedtablets;
    level.var_24ce2fa3f4e798ce.var_5bbdc30b6feaec4a = arraycombine(level.var_24ce2fa3f4e798ce.hiddentablets, level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675);
    br_analytics::branalytics_delayedshowtablets(level.br_circle.circleindex, showpercent, validtablets.size, var_cb3b8ec1111fac84);

    if(var_cb3b8ec1111fac84 > 0) {
      var_539b6cd633ca95a4 = 0;

      foreach(var_93bc0edd833f9fd2, index in var_877226b6f2d75f2f) {
        if(var_877226b6f2d75f2f[var_93bc0edd833f9fd2] > 0 && !arraycontains(level.var_24ce2fa3f4e798ce.var_1eb36bef03722400, var_93bc0edd833f9fd2)) {
          level.var_24ce2fa3f4e798ce.var_1eb36bef03722400[level.var_24ce2fa3f4e798ce.var_1eb36bef03722400.size] = var_93bc0edd833f9fd2;
          var_539b6cd633ca95a4 = 1;
        }
      }

      if(level.var_24ce2fa3f4e798ce.var_83d96d332c90289 && var_539b6cd633ca95a4) {
        foreach(p in level.players) {
          if(!isDefined(p) || !p player::isreallyalive() || p br_public::isplayerinorgoingtogulag()) {
            continue;
          }

          p hud_message::function_ccbbac80e736b9f9("br_new_contract_type_circle", undefined, undefined, undefined, 1);
        }
      }
    }

    if(level.br_circle.circleindex >= lastcircle) {
      break;
    }
  }
}

function tabletreplace() {
  if(!isDefined(level.br_level)) {
    return;
  }

  flags::gameflagwait("prematch_done");
  level.var_24ce2fa3f4e798ce.hiddentablets = arrayrandomize(level.var_24ce2fa3f4e798ce.hiddentablets);
  var_5368e009f37fca29 = 0;
  var_fb7aaa2eb6f53014 = level.tabletreplacefrequency;
  i = 0;
  var_e02d95db19e3e345 = level.var_24ce2fa3f4e798ce.var_3a2cc4e923991ef5;
  var_4edaca160c18b946 = 0;
  var_6c795f8538a36fce = 0;
  var_8867e993707e0eaa = 0;

  while(level.var_24ce2fa3f4e798ce.hiddentablets.size > 0) {
    if(!var_6c795f8538a36fce && !var_8867e993707e0eaa && !var_4edaca160c18b946) {
      level utility::waittill_any("contract_started", "tablet_consumed_by_gas");
    }

    tablet = level.var_24ce2fa3f4e798ce.hiddentablets[i];

    if(!isDefined(tablet) || !isDefined(tablet.origin)) {
      if(arraycontains(level.var_24ce2fa3f4e798ce.hiddentablets, tablet)) {
        level.var_24ce2fa3f4e798ce.hiddentablets[i] = undefined;

        if(isint(i)) {
          function_cdc669dbc8ea2101(level.var_24ce2fa3f4e798ce.hiddentablets);
        }
      }

      var_8867e993707e0eaa = 1;

      if(i >= level.var_24ce2fa3f4e798ce.hiddentablets.size) {
        i = 0;
      }

      continue;
    }

    var_8867e993707e0eaa = 0;

    if(level.br_multi_circle_enabled && !var_4edaca160c18b946) {
      if(!br_circle_util::ispointinmulticircledanger(tablet.origin, level.var_ea96217a33eb6457)) {
        if(arraycontains(level.var_24ce2fa3f4e798ce.hiddentablets, tablet)) {
          level.var_24ce2fa3f4e798ce.hiddentablets[i] = undefined;

          if(isint(i)) {
            function_cdc669dbc8ea2101(level.var_24ce2fa3f4e798ce.hiddentablets);
          }
        }

        i++;

        if(i >= level.var_24ce2fa3f4e798ce.hiddentablets.size) {
          i = 0;
        }

        var_6c795f8538a36fce = 1;
        continue;
      }
    }

    if(var_e02d95db19e3e345 > 0 && tablet namespace_5c4d20478f7c27fb::function_34071c53dfc789e6(var_e02d95db19e3e345)) {
      i++;

      if(i >= level.var_24ce2fa3f4e798ce.hiddentablets.size) {
        i = 0;
        var_4edaca160c18b946 = 0;
        continue;
      }

      var_4edaca160c18b946 = 1;
      continue;
    }

    var_6c795f8538a36fce = 0;
    var_4edaca160c18b946 = 0;

    if(isDefined(level.tabletreplacefrequency) && level.tabletreplacefrequency != -1) {
      var_5368e009f37fca29++;

      if(var_5368e009f37fca29 >= var_fb7aaa2eb6f53014) {
        namespace_5c4d20478f7c27fb::function_f8419d4926b6e433(tablet);

        if(arraycontains(level.var_24ce2fa3f4e798ce.hiddentablets, tablet)) {
          level.var_24ce2fa3f4e798ce.hiddentablets[i] = undefined;

          if(isint(i)) {
            function_cdc669dbc8ea2101(level.var_24ce2fa3f4e798ce.hiddentablets);
          }
        }

        var_fb7aaa2eb6f53014 += level.tabletreplacefrequency;
      }

      continue;
    }

    namespace_5c4d20478f7c27fb::function_f8419d4926b6e433(tablet);

    if(arraycontains(level.var_24ce2fa3f4e798ce.hiddentablets, tablet)) {
      level.var_24ce2fa3f4e798ce.hiddentablets[i] = undefined;

      if(isint(i)) {
        function_cdc669dbc8ea2101(level.var_24ce2fa3f4e798ce.hiddentablets);
      }
    }
  }
}

function private function_85b88974c6b75949(player, item, itembundle, spawnoptions) {
  variant = level.var_24ce2fa3f4e798ce.var_3f09331d04a683ad[item.type];
  success = function_548788523dc12975(variant, item);

  if(!success) {
    namespace_5c4d20478f7c27fb::function_6bffa5b640e96072(item);
  }
}

function private function_4f6e32ed3053e085(params) {
  activity = params[0];
  level.var_24ce2fa3f4e798ce.var_cc0e4315eede2fec[level.var_24ce2fa3f4e798ce.var_cc0e4315eede2fec.size] = activity;
  activitycategory = activity_instance_common::getactivitycategory(activity);

  if(activitycategory == "Contract") {
    function_74d4cfdf03942098(activity);
  }
}

function private function_74d4cfdf03942098(activity) {
  activityvariantname = activity.varianttag;
  level.var_24ce2fa3f4e798ce.var_ec04bf3a584cbd90[activity.team] = activity;
  activity namespace_5c4d20478f7c27fb::function_4e9e312232df58ab(activityvariantname);
}

function private function_6a00b6bdcad6bd09(params) {
  activity = params[0];
  var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity);

  if(var_332f929de1894b2b.var_31fe81fca001e407) {
    activity_instance_common::function_9b387cb1af0d5b4b(var_332f929de1894b2b.var_31fe81fca001e407);
  }

  level.var_24ce2fa3f4e798ce.var_cc0e4315eede2fec = arrayremove(level.var_24ce2fa3f4e798ce.var_cc0e4315eede2fec, activity);
  activitycategory = activity_instance_common::getactivitycategory(activity);

  if(activitycategory == "Contract") {
    function_ee1e86cd56a236db(activity);
  }

  callback::callback(#"hash_464a5dd8bb5fc1e9", {
    #activityinstance: activity
  });
}

function private function_ee1e86cd56a236db(activity) {
  if(isDefined(level.var_24ce2fa3f4e798ce.var_ec04bf3a584cbd90[activity.team])) {
    level.var_24ce2fa3f4e798ce.var_ec04bf3a584cbd90[activity.team] = undefined;
  }
}

function function_90a01c3afa80c539(params) {
  activity = params[0];
  activitycategory = activity_instance_common::getactivitycategory(activity);

  if(activitycategory == "Contract" && teams::function_b00ab7e503f33379(activity.team, "players")) {
    playerlist = teams::getteamdata(activity.team, "players");

    foreach(player in playerlist) {
      player namespace_5c4d20478f7c27fb::function_9f77cccca136d836();
    }
  }
}

function private setupinstance(params) {
  activity = params[0];
  props = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity);

  if(props.syncsetup) {
    activity_instance_common::function_68f3f41c0fdc02f3(params);
  } else {
    activity_instance_common::setupinstance(params);
  }

  activity namespace_9085ae059032a84f::function_13b825099ff661e(activity);

  if(utility::issharedfuncdefined(#"hash_b8f5b4ffeda887e3", #"hash_bcbfb56578aa60e")) {
    utility::callsharedfunc(#"hash_b8f5b4ffeda887e3", #"hash_bcbfb56578aa60e", activity);
  }
}

function private function_775e6e3efd07e312(activity, scriptable, player) {
  activity.var_ca369031b554da2f = player;
  activity.team = player.team;
  player thread points::doscoreevent(#"br_mission_pickup_tablet");
  namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(activity, player.name + " joined activity via contract tablet interact.");
  level.var_24ce2fa3f4e798ce.var_5bbdc30b6feaec4a = arrayremove(level.var_24ce2fa3f4e798ce.var_5bbdc30b6feaec4a, scriptable);
  player callback::callback(#"hash_7633ef4b4aa02c94", {
    #scriptable: scriptable, #activity: activity
  });
  level notify(#"contract_started", activity.team);
  namespace_5c4d20478f7c27fb::function_6bffa5b640e96072(scriptable);
}

function private function_e0a5bf95d38bf455(scriptable) {
  level notify(#"contract_started", scriptable.var_edc89ff04fe6a343.activityinstance.team);
  level.var_24ce2fa3f4e798ce.var_5bbdc30b6feaec4a = arrayremove(level.var_24ce2fa3f4e798ce.var_5bbdc30b6feaec4a, scriptable);
  namespace_5c4d20478f7c27fb::function_6bffa5b640e96072(scriptable);
}

function private function_12b6d87b587420e4(itembundle, item, autouse, var_981c264073bf1154) {
  level thread common_item::function_e8dfe5e68a7a03b4(self, itembundle);
  return true;
}

function private function_a2614196c53bf7a2(itembundle, item, autouse, allowswap) {
  var_c8b9bfb7b4c3d6d9 = 1;

  if(utility::issharedfuncdefined(#"activity", #"hash_6cef4604e39b1588")) {
    var_c8b9bfb7b4c3d6d9 = utility::callsharedfunc(#"activity", #"hash_6cef4604e39b1588", self);
  }

  participationconditions = item.var_edc89ff04fe6a343.activityinstance.participationconditions;
  return var_c8b9bfb7b4c3d6d9 && conditional_container::function_33051347e9187361(participationconditions, self);
}

function private function_548788523dc12975(variant, scriptable) {
  if(!isDefined(variant) || !isDefined(scriptable)) {
    return false;
  }

  activity = activity_instance_common::function_9b387cb1af0d5b4b(variant, scriptable.origin);

  if(isDefined(activity) && activity.state != "Cleanup") {
    activity.tablet = scriptable;
    activity activity_participation::function_7dd54a3f491d8ec8(scriptable, 0, &function_775e6e3efd07e312);
    return true;
  }

  return false;
}

function onplayerkilled(deathdata) {
  attacker = deathdata.attacker;
  victim = deathdata.victim;
  namespace_5c4d20478f7c27fb::function_e6250fc87b2e5e72("BRPlayerKilledMoment", {
    #victim: victim, #attacker: attacker
  });
}

function onplayerentergulag(params) {
  player = params.player;
  namespace_5c4d20478f7c27fb::function_e6250fc87b2e5e72("BRPlayerEnterGulagMoment", {
    #player: player
  });
}

function function_c94b44f4b59ca287(params) {
  player = params.player;
  namespace_5c4d20478f7c27fb::function_e6250fc87b2e5e72("BRPlayerLeaveGulagMoment", {
    #player: player
  });
}

function function_3f84c7c5a53692ff(params) {
  player = params.player;
  namespace_5c4d20478f7c27fb::function_e6250fc87b2e5e72("BRPlayerRespawnedMoment", {
    #player: player
  });
}

function onagentkilled(params) {
  agent = params.victim;
  attacker = params.eattacker;
  namespace_5c4d20478f7c27fb::function_e6250fc87b2e5e72("BRAgentKilledMoment", {
    #shitloc: params.shitloc, #sweapon: params.sweapon, #smeansofdeath: params.smeansofdeath, #attacker: attacker, #agent: agent
  });
}

function dangercircletick(dangercircleorigin, dangercircleradius, thresholdradius) {}

function dangermulticircletick() {
  namespace_5c4d20478f7c27fb::function_e6250fc87b2e5e72("BRCircleTick");
  hiddentablets = [];

  foreach(tablet in level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675) {
    if(!(isDefined(tablet) && isDefined(tablet.type) && isDefined(tablet.origin))) {
      continue;
    }

    if(!br_circle_util::ispointinmulticircledanger(tablet.origin, level.var_ea96217a33eb6457)) {
      level.var_24ce2fa3f4e798ce.var_5bbdc30b6feaec4a = arrayremove(level.var_24ce2fa3f4e798ce.var_5bbdc30b6feaec4a, tablet);
      level notify(#"tablet_consumed_by_gas");
      namespace_5c4d20478f7c27fb::function_6bffa5b640e96072(tablet);
    }
  }

  return hiddentablets;
}

function function_dd32a8bb6a1fe649(tablet) {}

function function_f8a4a23edd4f52ad(params) {
  namespace_5c4d20478f7c27fb::function_73a69a713bac3359("BRCircleRelocate", {
    #params: params
  });
}

function function_ff0cca529842eb06(params) {
  player = self;
  namespace_5c4d20478f7c27fb::function_59e94911ee8444c3(player, "BRCacheOpened", {
    #cache: params.cacheinstance, #player: player
  });
}

function function_afc15d4bdb062dff(contractref, origin, angles) {
  var_3c8441d2cace240a = function_7bef2be0b2cda59a();

  foreach(activitystarter in var_3c8441d2cace240a) {
    ref = activitystarter.variant;

    if(ref == contractref) {
      spawnoptions = common_item::function_bc5ff2958b71a708(origin, angles);
      spawnoptions.var_fd47e835523b473f = 1;
      spawnoptions.var_8bb8a5f40b911466 = 1;
      spawnoptions.critical = 1;
      newtablet = common_item::function_61c2c0251e742ffd(common_item_database::function_ca9ca606e66b5911(activitystarter.scriptable), 1, spawnoptions);
      namespace_5c4d20478f7c27fb::function_f8419d4926b6e433(newtablet);
      return newtablet;
    }
  }
}