/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_contract_manager.gsc
***********************************************************/

#using scripts\mp\overlord.gsc;
#using script_17267ea0966a3768;
#using script_194f8050b4a6d3a1;
#using scripts\mp\talking_gun.gsc;
#using scripts\mp\br\gametypes\br_timedrun_quest.gsc;
#using script_1df1ae965888eae;
#using script_1fc86654ca3f775e;
#using scripts\mp\br\gametypes\br_vip_quest.gsc;
#using scripts\mp\br\gametypes\br_assassination_quest.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_safecrack_quest.gsc;
#using script_35ea2ad71d73089b;
#using scripts\mp\loot\common_kiosk.gsc;
#using script_3c8ea7f78632414c;
#using script_3ceee332bf1eaf4b;
#using script_3e64ce907951397b;
#using scripts\mp\br\gametypes\br_bunker_utility.gsc;
#using script_4307d073db53f093;
#using script_44d041e3f6378fc4;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_circle_peek.gsc;
#using script_5560f3066718e34c;
#using script_55ed7d43694734d8;
#using script_56e2519a4d33f9a2;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_elite_broken_arrow.gsc;
#using scripts\mp\br\gametypes\br_quest_util.gsc;
#using scripts\mp\squads.gsc;
#using scripts\mp\br\gametypes\br_dom_quest.gsc;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using script_72a098af390f1072;
#using script_76a9469bdb2c8bb1;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\mp\br\gametypes\br_scavenger_quest.gsc;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\ai_fortress;
#using scripts\mp\challenges;
#using scripts\mp\flags;
#using scripts\mp\hud_message;
#using scripts\mp\locksandkeys;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\poi;

#namespace br_contract_manager;

function function_2c05e0c3d3568609() {
  if(getcodegate(#"hash_7fff7c13f6cce76f")) {
    return;
  }

  arecontractsenabled = utility::function_edc4cc03e9e60b3e(@ "hash_56d4c1121bffcdf1", 1, istrue(level.gametypebundle.enablecontracts));

  if(!arecontractsenabled) {
    if(!isDefined(level.var_24ce2fa3f4e798ce)) {
      thread function_36380e05f8258e66();
    }

    return;
  }

  if(game_utility::getgametype() == "dmz") {
    return;
  }

  level utility::flag_init("br_contract_manager_init");
  level.contractmanager = spawnStruct();
  level.contractmanager.var_e03c6c6524bde63c = utility::function_48f723fdc612ec65(@ "hash_4ec62b4599196026", 0.7, level.gametypebundle.var_e03c6c6524bde63c);
  level.contractmanager.var_6b059ba6e7923b61 = utility::function_edc4cc03e9e60b3e(@ "hash_41d708400ba020e1", 5, level.gametypebundle.var_6b059ba6e7923b61);
  level.contractmanager.locationmin = utility::function_edc4cc03e9e60b3e(@ "hash_61d045aa9b2d5565", 3, level.gametypebundle.locationmin);
  level.contractmanager.var_f0371c3aaa1db0b7 = utility::function_edc4cc03e9e60b3e(@ "hash_3b86f15e6ab5c0b0", 0, level.gametypebundle.var_f0371c3aaa1db0b7);
  level.contractmanager.var_57990374e7137981 = utility::function_edc4cc03e9e60b3e(@ "hash_341fd6b76f01c2e8", 1200, level.gametypebundle.var_57990374e7137981);
  level.contractmanager.var_9cb095042fb73d82 = utility::function_edc4cc03e9e60b3e(@ "hash_526a7311f94ae394", 1200, level.gametypebundle.var_9cb095042fb73d82);
  level.contractmanager.lastcircle = utility::function_edc4cc03e9e60b3e(@ "hash_96878da693689ccd", 4, level.gametypebundle.lastcircle);
  level.contractmanager.var_d2958f8f05865d78 = utility::function_48f723fdc612ec65(@ "hash_e417538156777b68", 0.2, level.gametypebundle.var_d2958f8f05865d78);
  level.contractmanager.var_ffa2c5fe1c38cb78 = utility::function_edc4cc03e9e60b3e(@ "scr_br_quest_bonus_enabled", 1, level.gametypebundle.var_ffa2c5fe1c38cb78);
  level.contractmanager.var_1900cf632676172b = utility::function_edc4cc03e9e60b3e(@ "hash_fc594163bc63961b", 5, level.gametypebundle.var_1900cf632676172b);
  level.contractmanager.var_286863dc363b45d0 = utility::function_edc4cc03e9e60b3e(@ "hash_868a4514edae1c1d", 1, level.gametypebundle.var_286863dc363b45d0);
  level.contractmanager.var_dc52ccd301b92f4f = utility::function_48f723fdc612ec65(@ "hash_53befb3a9881c61c", 0.5, level.gametypebundle.var_dc52ccd301b92f4f);
  level.contractmanager.var_eae36c09cff3d6c0 = utility::function_49a778e73bbb0f58(@ "hash_d9a778f31a83da20", "", level.gametypebundle.var_eae36c09cff3d6c0);

  if(common_item::items_isenabled()) {
    common_item::function_4b30c091d3b04a25("activitystarter");
    common_item::function_84174b793b5fe9a7("activitystarter", #"use", &function_e53aaf28ba448bcf);
    common_item::function_84174b793b5fe9a7("activitystarter", #"canautouse", &function_646e596034672318);
    common_item::function_84174b793b5fe9a7("activitystarter", #"hash_9e49dfaa7c147654", &function_190d28195fb735f5);

    common_item::function_9c9e4c71569f3ae8(&function_bdbdeb959248f26e);
  }

  level.var_59cbd4c4c932a897 = getnoentvolumearray("exclude_contract_objectives", #script_noteworthy);
  var_bd05d7c4541fe595 = strtok(level.contractmanager.var_eae36c09cff3d6c0, ", ");

  foreach(var_a7d2754b3c70f71c in var_bd05d7c4541fe595) {
    foreach(volume in level.var_59cbd4c4c932a897) {
      if(volume.targetname == var_a7d2754b3c70f71c) {
        level.var_59cbd4c4c932a897 = arrayremove(level.var_59cbd4c4c932a897, volume);
        break;
      }
    }
  }

  br_scavenger_quest::function_d61b29ded0232e9c(level.var_59cbd4c4c932a897);
  function_7ec0d28902eeb0e2();

  if(level.ssc) {
    level waittill(#"hash_95d55582cc34326e");
  }

  inittablets();
  disconnect_event_aggregator::registerondisconnecteventcallback(&onplayerdisconnect);
  br_circle_peek::setupcirclepeek();
  callback::add(#"player_assimilated", &function_2550892140fff0c1);
  lui_game_event_aggregator::registeronluieventcallback(&function_dbddd582addf522c);
  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["mission_gen_accept"] = "gnrc_wzan_msns";
  game["dialog"]["mission_misc_success"] = "gnrc_wzan_msnc";
  game["dialog"]["mission_obj_change"] = "gnrc_wzan_bjcn";
  game["dialog"]["mission_obj_moved"] = "gnrc_wzan_bjcr";
  game["dialog"]["mission_obj_next_ptarget"] = "gnrc_wzan_trgn";
  game["dialog"]["mission_obj_next_nptarget"] = "gnrc_wzan_bjcn";
  game["dialog"]["mission_obj_warning_time"] = "gnrc_wzan_mstw";
  game["dialog"]["mission_obj_warning_capture"] = "mission_mission_obj_warning_capture";
  game["dialog"]["mission_obj_circle_fail"] = "gnrc_wzan_msfr";
  game["dialog"]["mission_gen_fail"] = "gnrc_wzan_msnf";
  game["dialog"]["mission_gen_fail_time"] = "gnrc_wzan_mstt";
  game["dialog"]["mission_teammate_down"] = "tmmd_wzan_mssn";
  game["dialog"]["mission_enemy_down"] = "nmyd_wzan_mssn";
  level._effect["vfx_dom_flare"] = loadfxasset("vfx_iw8_br_gameplay_flare_dom");
  level._effect["vfx_revive_flare"] = loadfxasset("vfx_iw8_br_gameplay_flare_revive");
  level._effect["vfx_smktrail_mortar"] = loadfxasset("vfx_iw8_br_gameplay_flare_smktrail");
  level._effect["vfx_marker_base_orange_pulse"] = loadfxasset("vfx_iw8_br_gameplay_tr_marker");
  level.brmodevariantrewardcullfunc = undefined;
  br_circle::registercirclecallbacks(3, &dangercircletick, &dangermulticircletick, &function_dd32a8bb6a1fe649);
  callback::add("lootcache_looted", &function_918f6f1ff6efac88);
  callback::add(#"hash_51a6b1f1e6e29d3c", &function_918f6f1ff6efac88);
  callback::add("circle_relocation", &onCircleRelocation);

  debuginit();
  thread function_9313ac7c59ca74de();

  level utility::flag_set("br_contract_manager_init");
}

function private function_788c767ad5f212a0() {
  var_2afbfbbf510393c = getDvar(@ "hash_ef2cf60c13db433f", "");

  if(var_2afbfbbf510393c != "" || !isDefined(level.gametypebundle)) {
    var_d44522211e12cd3f = "contractlist:" + (var_2afbfbbf510393c ?? "br_contractlist");
  } else {
    var_d44522211e12cd3f = game_utility::function_bf2984e0278cf917(level.gametypebundle.var_5ead51064df09c1b).contractlist;
  }

  return getscriptbundle(var_d44522211e12cd3f).contractlist;
}

function function_7ec0d28902eeb0e2() {
  level.contractmanager.contractdata = [];
  level.contractmanager.var_ab95e990a9975df8 = [];
  level.contractmanager.var_d20593a250baacb6 = [];
  level.contractmanager.var_ec04bf3a584cbd90 = [];
  level.contractmanager.var_eadfe43e300095f8 = [];
  level.contractmanager.var_6869b28625f86223 = [];
  level.contractmanager.currenttasks = [];
  level.contractmanager.defaultfilter = [];
  level.contractmanager.defaultfilter[0] = &filtercondition_isdead;
  level.contractmanager.defaultfilter[1] = &filtercondition_ingulag;
  level.contractmanager.var_a53b51ae8a01a37b = getdvarint(@ "hash_f6a77ffd2ac4d6d1", 1);
  level.contractmanager.rewards = spawnStruct();
  level.contractmanager.rewards.categorytogroup = [];
  level.contractmanager.rewards.grouptorewards = [];
  level.contractmanager.rewards.scalertoscaleinfo = [];
  level.contractmanager.rewards.rewardtotype = [];
  level.contractmanager.rewards.rewardtovalue = [];
  level.contractmanager.tiers = [];
  level.contractmanager.var_4ed75045012f35a = "MP_BR_INGAME/CONTRACT_CANCEL_TIME";
  level.contractmanager.cancelmessage = "MP_BR_INGAME/CONTRACT_CANCEL";
  level.contractmanager.var_47ca1f8bfd0c7ece = [];
  level.contractmanager.var_f47c95550183eda9 = [];
  level.contractmanager.var_b073c6c9822b3544 = teams::squadasteamenabled() && getdvarint(@ "hash_c74cd10916ec3f46", 0);
  contractlist = function_788c767ad5f212a0();

  for(contractidx = 0; contractidx < contractlist.size; contractidx++) {
    if(!isDefined(contractlist[contractidx].contract)) {
      continue;
    }

    contractbundle = getscriptbundle(contractlist[contractidx].contract);
    contractdata = spawnStruct();
    contractdata.index = contractidx;
    contractdata.enabled = contractbundle.enabled;
    contractdata.ref = contractbundle.name;
    contractdata.lootref = contractbundle.starterloot;
    contractdata.contracttime = contractbundle.contracttime;
    contractdata.rewardgroup = contractbundle.rewardgroup;
    contractdata.funcs = [];
    contractdata.var_9b0f065779b5af30 = contractbundle.var_9b0f065779b5af30;
    contractdata.var_83d4ad26c60bfb29 = contractbundle.mincircle;
    contractdata.var_e0d5eb2fac343453 = contractbundle.maxcircle;
    contractdata.var_d416063dbd153813 = contractbundle.var_c33340dd29167082;
    contractdata.var_546301a0b9b1e599 = contractbundle.var_ce584e150b2ca66c;
    contractdata.var_3e66e51a241b9989 = contractbundle.var_3e66e51a241b9989;
    level.contractmanager.contractdata[level.contractmanager.contractdata.size] = contractdata;
    level.contractmanager.var_ab95e990a9975df8[contractdata.ref] = contractdata;
    level.contractmanager.var_d20593a250baacb6[contractdata.lootref] = contractdata;

    if(utility::issharedfuncdefined(contractdata.ref, #"get_contract_data")) {
      utility::callsharedfunc(contractdata.ref, #"get_contract_data", contractdata);
      continue;
    }

    switch (contractdata.ref) {
      case #"hash_f4a9126c03d3385b":
        br_dom_quest::getcontractdata(contractdata);
        break;
      case #"hash_96e641d7fe5b1cf1":
        br_assassination_quest::getcontractdata(contractdata);
        break;
      case #"hash_f81960af7095fbde":
        br_assassination_quest::getcontractdata(contractdata, "master");
        break;
      case #"hash_7b0c576c4a7e4890":
        br_vip_quest::getcontractdata(contractdata);
        break;
      case #"hash_5c57b61aa79410db":
        br_scavenger_quest::getcontractdata(contractdata);
        break;
      case #"hash_d0eb63c46c25ef55":
        br_timedrun_quest::getcontractdata(contractdata);
        break;
      case #"hash_cf3abe09f0094696":
        namespace_a931d21c1ce06e44::getcontractdata(contractdata);
        break;
      case #"hash_bf5597954aaed3d7":
        namespace_82decafd3957aee8::getcontractdata(contractdata);
        break;
      case #"hash_d22bc78737d8a069":
        br_safecrack_quest::getcontractdata(contractdata);
        break;
      case #"hash_69146251ab5ca13a":
        br_elite_broken_arrow::getcontractdata(contractdata);
        break;
      case #"hash_4aae0f3e58abb932":
        namespace_318c320cb088a69d::getcontractdata(contractdata);
        break;
      case #"hash_9bcbe04c85a6a767":
        namespace_384fce4a31518799::getcontractdata(contractdata);
        break;
      case #"hash_73f686029a5278dc":
        namespace_cbd61b2aa35daa1b::getcontractdata(contractdata);
        break;
      case #"hash_74ed0c0772e5616":
      case #"hash_1c8102acfec27e36":
      case #"hash_3684a21686064f80":
      case #"hash_55cbaf99a55ad833":
      case #"hash_74becfc3db09261d":
      case #"hash_c13e659fe3bd1db3":
      case #"hash_d055a3a4707f4721":
      case #"hash_e2589cebce7ef39c":
        break;
      default:
        logprint("Unhandled contract type: " + contractdata.ref);
        break;
    }
  }

  numstates = tablelookupgetnumrows("mp/brmissions.csv");

  for(stateidx = 0; stateidx < numstates; stateidx++) {
    state = spawnStruct();
    state.index = int(tablelookupbyrow("mp/brmissions.csv", stateidx, 0));
    state.ref = tablelookupbyrow("mp/brmissions.csv", stateidx, 1);
    state.contractref = tablelookupbyrow("mp/brmissions.csv", stateidx, 18);
    level.contractmanager.var_6869b28625f86223[state.ref] = state;
  }
}

function inittablets() {
  level.contractmanager.activetablets = [];
  level.contractmanager.hiddentablets = [];
  level.contractmanager.var_18d07b59d1165e7e = [];
  level.contractmanager.var_49f4d421a1819b70 = [];
  level.contractmanager.var_b2a0d08193a033e6 = [];
  hidepercent = 0;
  var_e03c6c6524bde63c = level.contractmanager.var_e03c6c6524bde63c;
  var_8838247fda60ea73 = [];
  locationmin = level.contractmanager.locationmin;
  var_f0371c3aaa1db0b7 = level.contractmanager.var_f0371c3aaa1db0b7;

  if(locationmin > 0 && isDefined(level.poi_names)) {
    foreach(poi in level.poi_names) {
      poiname = poi::function_356e66e91a150a02(poi);
      var_8838247fda60ea73[poiname] = locationmin;
    }
  }

  totalcontracts = 0;

  foreach(type in level.contractmanager.contractdata) {
    if(!type.var_be297e0d783e8843) {
      tablets = getentitylessscriptablearray(type.lootref);
    } else {
      tablets = [[type.funcs["spawnScriptables"]]]();
    }

    tablets = function_5713d46873b29625(tablets);

    if(!type.enabled) {
      foreach(tablet in tablets) {
        function_a28ecf3e9eb9e64a(tablet);
      }

      continue;
    }

    level.contractmanager.var_49f4d421a1819b70[type.lootref] = 0;
    level.contractmanager.var_b2a0d08193a033e6[type.lootref] = 0;

    if(isDefined(type.var_7aa79ff0f805b843)) {
      hidepercent = type.var_7aa79ff0f805b843;
    } else {
      hidepercent = var_e03c6c6524bde63c;
    }

    var_57990374e7137981 = level.contractmanager.var_57990374e7137981;

    if(var_57990374e7137981 > 0 && tablets.size > 0) {
      foreach(kiosk in common_kiosk::function_5c2447fa1580c330()) {
        closetablets = getlootscriptablearrayinradius(type.lootref, undefined, kiosk.origin, var_57990374e7137981);

        foreach(closetablet in closetablets) {
          closetablet.hideme = 1;
        }
      }

      for(i = tablets.size - 1; i >= 0; i--) {
        if(!tablets[i].hideme) {
          continue;
        }

        tablets[i].hideme = undefined;
        result = function_a28ecf3e9eb9e64a(tablets[i]);
        assert(result, "<dev string:x2b>");
        tablets[i] = tablets[tablets.size - 1];
        tablets[tablets.size - 1] = undefined;
      }
    }

    for(i = tablets.size - 1; i >= 0; i--) {
      tablet = tablets[i];
      tablet tabletinit(type);

      if(!tablet.init || ai_fortress::function_f45832ffece5dbb(tablet.origin) || !br_circle::ispointwithininitialdangercircle(tablet.origin) || function_d0e283b300baf433(tablet.origin)) {
        result = function_a28ecf3e9eb9e64a(tablet);
        assert(result, "<dev string:x2b>");
        tablets[i] = tablets[tablets.size - 1];
        tablets[tablets.size - 1] = undefined;
      }
    }

    var_161d5af736be45b4 = type.funcs["onPostTabletInit"];

    if(isDefined(var_161d5af736be45b4)) {
      level[[var_161d5af736be45b4]]();
    }

    totalcontracts += tablets.size;

    if(tablets.size) {
      setobjectivetypesomvarbit(type);
    }

    if(type.var_83d4ad26c60bfb29 > 0) {
      var_80a9edfd2aa7a3ff = tablets.size;
    } else {
      var_cdf758dee1735293 = tablets.size * hidepercent;
      var_80a9edfd2aa7a3ff = int(var_cdf758dee1735293);
      extrachance = var_cdf758dee1735293 - var_80a9edfd2aa7a3ff;

      if(randomfloat(1) < extrachance) {
        var_80a9edfd2aa7a3ff++;
      }
    }

    for(i = 0; i < var_80a9edfd2aa7a3ff; i++) {
      randindex = randomintrange(0, tablets.size);
      tablet = tablets[randindex];
      level.contractmanager.hiddentablets[level.contractmanager.hiddentablets.size] = tablets[randindex];
      tablets[randindex] = tablets[tablets.size - 1];
      tablets[tablets.size - 1] = undefined;
    }

    foreach(tablet in tablets) {
      if(var_8838247fda60ea73.size > 0) {
        poi = poi::poi_findpoioriginisin(tablet.origin);
        poiname = poi::function_356e66e91a150a02(poi);

        if(isDefined(poiname) && isDefined(var_8838247fda60ea73[poiname])) {
          var_8838247fda60ea73[poiname]--;

          if(!var_8838247fda60ea73[poiname]) {
            var_8838247fda60ea73[poiname] = undefined;
          }
        }
      }
    }

    foreach(tablet in tablets) {
      if(var_f0371c3aaa1db0b7 > 0) {
        if(br_circle::ispointwithininitialdangercircle(tablet.origin)) {
          var_f0371c3aaa1db0b7--;
        }
      }
    }

    foreach(tablet in tablets) {
      tablet tabletshow();
    }
  }

  if(var_8838247fda60ea73.size) {
    level.contractmanager.hiddentablets = arrayrandomize(level.contractmanager.hiddentablets);

    for(i = level.contractmanager.hiddentablets.size - 1; i >= 0; i--) {
      tablet = level.contractmanager.hiddentablets[i];

      if(!isDefined(tablet.task)) {
        continue;
      }

      poi = poi::poi_findpoioriginisin(tablet.origin);

      if(!isDefined(poi)) {
        continue;
      }

      poiname = poi::function_356e66e91a150a02(poi);

      if(isDefined(poiname) && isDefined(var_8838247fda60ea73[poiname]) && function_93f2b8f289652e2(tablet.task.type, 1) == 1) {
        level.contractmanager.hiddentablets[i] = level.contractmanager.hiddentablets[level.contractmanager.hiddentablets.size - 1];
        level.contractmanager.hiddentablets[level.contractmanager.hiddentablets.size - 1] = undefined;
        tablet tabletshow();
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

  if(var_f0371c3aaa1db0b7 > 0) {
    level.contractmanager.hiddentablets = arrayrandomize(level.contractmanager.hiddentablets);

    for(i = level.contractmanager.hiddentablets.size - 1; i >= 0; i--) {
      tablet = level.contractmanager.hiddentablets[i];

      if(br_circle::ispointwithininitialdangercircle(tablet.origin) && function_93f2b8f289652e2(tablet.task.type, 1) == 1) {
        tablet tabletshow();
        var_f0371c3aaa1db0b7--;

        if(var_f0371c3aaa1db0b7 == 0) {
          break;
        }
      }
    }
  }

  var_9cb095042fb73d82 = squared(level.contractmanager.var_9cb095042fb73d82);

  if(var_9cb095042fb73d82 > 0) {
    var_82c6c7815fe431e1 = 0;
    var_ea6a40311d9c88b4 = [];

    for(i = level.contractmanager.activetablets.size - 1; i >= 0; i--) {
      tablet = level.contractmanager.activetablets[i];

      if(tablet function_34071c53dfc789e6(var_9cb095042fb73d82, level.contractmanager.activetablets)) {
        level.contractmanager.activetablets[i] = level.contractmanager.activetablets[level.contractmanager.activetablets.size - 1];
        level.contractmanager.activetablets[level.contractmanager.activetablets.size - 1] = undefined;
        var_ea6a40311d9c88b4[var_ea6a40311d9c88b4.size] = tablet;
        var_82c6c7815fe431e1++;
      }
    }

    level.contractmanager.hiddentablets = arrayrandomize(level.contractmanager.hiddentablets);

    for(i = level.contractmanager.hiddentablets.size - 1; i >= 0; i--) {
      if(var_82c6c7815fe431e1 == 0) {
        break;
      }

      tablet = level.contractmanager.hiddentablets[i];

      if(isDefined(tablet.task.type)) {
        if(!tablet function_34071c53dfc789e6(var_9cb095042fb73d82, level.contractmanager.activetablets) && function_93f2b8f289652e2(tablet.task.type, 1) == 1) {
          tablet tabletshow();
          var_82c6c7815fe431e1--;
        }
      }
    }

    level.contractmanager.hiddentablets = arraycombine(level.contractmanager.hiddentablets, var_ea6a40311d9c88b4);
  }

  level thread function_2b369520ddba33ad();
  activecontracts = level.contractmanager.activetablets.size;
  hiddencontracts = level.contractmanager.hiddentablets.size;
  level.contractmanager.var_1b0c92a836296d3a = activecontracts;

  level thread function_a360fe748c75f5e7(160000);

  br_analytics::branalytics_inittablets(totalcontracts, activecontracts, hiddencontracts, hidepercent);

  if(utility::issharedfuncdefined(#"gametype", #"hash_1c48ad8e4dae6be5")) {
    level.contractmanager thread utility::callsharedfunc(#"gametype", #"hash_1c48ad8e4dae6be5");
  } else if(br_gametypes::isfeatureenabled(#"tabletreplace")) {
    level.contractmanager thread tabletreplace();
  } else {
    level.contractmanager thread delayedshowtablets();
  }

  level notify(#"hash_626f1cbb34b08a9b");
}

function function_36380e05f8258e66() {
  var_ef273788189c67cd = getdvarint(@ "hash_88cc8ac36a3c2863", 32);
  tablet_throttle = throttle::throttle_initialize_gate("tablet", var_ef273788189c67cd);
  contractlist = function_788c767ad5f212a0();
  flags::gameflagwait("prematch_done");

  for(contractidx = 0; contractidx < contractlist.size; contractidx++) {
    if(!isDefined(contractlist[contractidx].contract)) {
      continue;
    }

    contractbundle = getscriptbundle(contractlist[contractidx].contract);
    tablets = getentitylessscriptablearray(contractbundle.starterloot);

    foreach(tablet in tablets) {
      throttle::function_793863e476bf1524(tablet_throttle);
      pickups::loothide(tablet);
    }
  }
}

function private function_e53aaf28ba448bcf(itembundle, item, autouse, var_981c264073bf1154) {
  if(self.canhackcontracts) {
    thread namespace_4b457d8a1589d3af::function_65e79827fc9cbdf8(item, self);
    return item.count;
  } else {
    function_9490728b1fe4323(item);
  }

  return 0;
}

function private function_646e596034672318(itembundle, item, autouse, allowswap) {
  return false;
}

function function_190d28195fb735f5(itembundle, item, autouse, allowswap) {
  return !function_9cb0572c407b9880(function_6b738bc71eb53bd4()) || self.canhackcontracts;
}

function function_918f6f1ff6efac88(params) {
  if(isbrgamemode() && isDefined(level.contractmanager)) {
    foreach(contract in level.contractmanager.contractdata) {
      if(isDefined(contract.funcs["onCacheLooted"])) {
        foreach(task in level.contractmanager.currenttasks) {
          if(contract.ref == task.type.ref) {
            task[[contract.funcs["onCacheLooted"]]](params.player, params.instance.type);
          }
        }
      }
    }
  }
}

function function_12bf8ec6b4419503(i_distance_sq, var_e33007e788481556 = level.contractmanager.activetablets) {
  if(!isarray(var_e33007e788481556)) {
    return;
  }

  i_distance = sqrt(i_distance_sq);
  var_e33007e788481556 = sortbydistancecullbyradius(var_e33007e788481556, self.origin, i_distance);

  foreach(tablet in var_e33007e788481556) {
    if(tablet == self) {
      continue;
    }

    return tablet;
  }
}

function function_34071c53dfc789e6(i_distance_sq, var_e33007e788481556) {
  nearbytablet = function_12bf8ec6b4419503(i_distance_sq, var_e33007e788481556);
  return isDefined(nearbytablet);
}

function setobjectivetypesomvarbit(type) {
  index = function_e01c7810f3c75f0b(type.ref);
  assert(index < 32, "<dev string:x66>" + type.ref + "<dev string:x72>");
  function_a9a8165656e26139("ui_br_objective_types", index, 1, 1);
}

function tabletreplace() {
  if(!isDefined(level.br_level)) {
    return;
  }

  flags::gameflagwait("prematch_done");
  level.contractmanager.hiddentablets = arrayrandomize(level.contractmanager.hiddentablets);
  var_5368e009f37fca29 = 0;
  var_fb7aaa2eb6f53014 = level.tabletreplacefrequency;

  for(i = 0; i < level.contractmanager.hiddentablets.size; i++) {
    level utility::waittill_any("quest_started", "tablet_consumed_by_gas");
    tablet = level.contractmanager.hiddentablets[i];

    if(level.br_multi_circle_enabled) {
      while(!br_circle_util::function_7dba95e6f0e08799(tablet.origin)) {
        i++;
        tablet = level.contractmanager.hiddentablets[i];

        if(i >= level.contractmanager.hiddentablets.size) {
          return;
        }
      }
    }

    if(isDefined(level.tabletreplacefrequency) && level.tabletreplacefrequency != -1) {
      var_5368e009f37fca29++;

      if(var_5368e009f37fca29 >= var_fb7aaa2eb6f53014) {
        tablet tabletshow();
        var_fb7aaa2eb6f53014 += level.tabletreplacefrequency;
        i++;
      }

      continue;
    }

    tablet tabletshow();
  }
}

function function_fffb65b0e4bd2b69(newtablet) {
  level notify(#"hash_fcc1b2315748aabd", newtablet);
}

function function_afc15d4bdb062dff(contractref, origin, angles, iselite) {
  foreach(data in level.contractmanager.contractdata) {
    ref = data.ref;

    if(ref == contractref) {
      if(common_item::items_isenabled()) {
        spawnoptions = common_item::function_bc5ff2958b71a708(origin, angles);
        spawnoptions.var_fd47e835523b473f = 1;
        spawnoptions.var_8bb8a5f40b911466 = 1;
        spawnoptions.critical = 1;
        newtablet = common_item::function_61c2c0251e742ffd(common_item::function_80af1e9daffacc7d(data.lootref), 1, spawnoptions);
      } else {
        newtablet = spawnscriptable(data.lootref, origin, angles);
        pickups::registerscriptableinstance(newtablet);
      }

      newtablet tabletinit(data);
      newtablet tabletshow();
      function_fffb65b0e4bd2b69(newtablet);
      return newtablet;
    }
  }
}

function delayedshowtablets() {
  if(!isDefined(level.br_level)) {
    return;
  }

  flags::gameflagwait("prematch_done");
  lastcircle = int(min(level.contractmanager.lastcircle, level.br_level.br_circleclosetimes.size));
  showpercent = getdvarfloat(@ "hash_743253d28cd0d1f7", 0.3);
  validtablets = [];
  var_1fca032a3e4ac57d = getdvarint(@ "hash_256e361ad85b753", 32);
  var_2c79f2b1b59c9d6d = throttle::throttle_initialize_gate("delayedShowTablet", var_1fca032a3e4ac57d);

  for(i = 0; i < level.contractmanager.hiddentablets.size; i++) {
    throttle::function_793863e476bf1524(var_2c79f2b1b59c9d6d);
    tablet = level.contractmanager.hiddentablets[i];
    tablet.circleindex = br_circle_util::function_b9385c27e6459e42(tablet.origin);

    if(tablet.circleindex >= 0) {
      validtablets[validtablets.size] = tablet;
    }
  }

  throttle::throttle_destroy(var_2c79f2b1b59c9d6d);
  level.contractmanager.hiddentablets = arrayrandomize(validtablets);

  while(true) {
    level waittill(#"br_circle_set");

    if(!level.br_circle.circleindex) {
      br_analytics::branalytics_delayedshowtablets(0, showpercent, validtablets.size, 0);
      continue;
    }

    var_9cb095042fb73d82 = squared(level.contractmanager.var_9cb095042fb73d82);
    var_eb798324546a36c4 = [];
    var_877226b6f2d75f2f = [];

    foreach(type in level.contractmanager.contractdata) {
      var_877226b6f2d75f2f[type.lootref] = 0;

      if(function_93f2b8f289652e2(type) != 1) {
        var_eb798324546a36c4[type.lootref] = 0;
        continue;
      }

      var_6ae7618eedc05d79 = function_dc401ee9c856c395(type);

      if(var_6ae7618eedc05d79 > -1) {
        var_eb798324546a36c4[type.lootref] = var_6ae7618eedc05d79;
        continue;
      }

      var_eb798324546a36c4[type.lootref] = type.var_d416063dbd153813;
    }

    validtablets = [];
    prioritytablets = [];
    skippedtablets = [];

    for(i = 0; i < level.contractmanager.hiddentablets.size; i++) {
      tablet = level.contractmanager.hiddentablets[i];

      if(!isDefined(tablet)) {
        continue;
      }

      if(tablet.circleindex >= level.br_circle.circleindex) {
        if(!function_18a4e317f83d467d(tablet)) {
          continue;
        }

        result = function_93f2b8f289652e2(tablet.task.type);

        if(result == -1) {
          continue;
        } else if(result == 0) {
          skippedtablets[skippedtablets.size] = tablet;
          continue;
        }

        if(var_9cb095042fb73d82 > 0) {
          if(tablet function_34071c53dfc789e6(var_9cb095042fb73d82, level.contractmanager.activetablets)) {
            skippedtablets[skippedtablets.size] = tablet;
            continue;
          }

          if(tablet function_34071c53dfc789e6(var_9cb095042fb73d82, validtablets)) {
            skippedtablets[skippedtablets.size] = tablet;
            continue;
          }
        }

        if(var_eb798324546a36c4[tablet.type] > 0) {
          prioritytablets[prioritytablets.size] = tablet;
          var_eb798324546a36c4[tablet.type]--;
          continue;
        }

        validtablets[validtablets.size] = tablet;
      }
    }

    showcount = int(ceil(validtablets.size * showpercent));
    var_e5702e20fac1982c = int(max(0, level.contractmanager.var_1b0c92a836296d3a - level.contractmanager.var_1b0c92a836296d3a / level.contractmanager.var_6b059ba6e7923b61 * level.br_circle.circleindex - level.contractmanager.activetablets.size));
    showcount = minint(showcount, var_e5702e20fac1982c);
    var_cb3b8ec1111fac84 = 0;

    foreach(tablet in prioritytablets) {
      if(!isDefined(tablet)) {
        continue;
      }

      tablet tabletshow();
      var_877226b6f2d75f2f[tablet.type]++;
      var_cb3b8ec1111fac84++;
    }

    foreach(tablet in validtablets) {
      if(var_cb3b8ec1111fac84 >= showcount) {
        skippedtablets[skippedtablets.size] = tablet;
        continue;
      }

      if(var_877226b6f2d75f2f[tablet.type] >= level.contractmanager.var_d20593a250baacb6[tablet.type].var_546301a0b9b1e599 && level.contractmanager.var_d20593a250baacb6[tablet.type].var_546301a0b9b1e599 >= 0) {
        skippedtablets[skippedtablets.size] = tablet;
        continue;
      }

      tablet tabletshow();
      var_877226b6f2d75f2f[tablet.type]++;
      var_cb3b8ec1111fac84++;
    }

    level.contractmanager.hiddentablets = skippedtablets;
    br_analytics::branalytics_delayedshowtablets(level.br_circle.circleindex, showpercent, validtablets.size, var_cb3b8ec1111fac84);

    if(level.br_circle.circleindex >= lastcircle) {
      break;
    }
  }
}

function function_18a4e317f83d467d(tablet) {
  if(isDefined(tablet.task.type.funcs["validateContractNotInStronghold"])) {
    return tablet.task[[tablet.task.type.funcs["validateContractNotInStronghold"]]]();
  }

  return 1;
}

function function_4fc77f3ec3e6e634() {
  self endon(#"game_ended");

  while(!isDefined(level.lockedvolumes) || level.lockedvolumes.size < 1) {
    wait 0.5;
  }

  foreach(tablet in level.contractmanager.activetablets) {
    if(isDefined(tablet.task.type.funcs["validateContractNotInStronghold"])) {
      tablet.task[[tablet.task.type.funcs["validateContractNotInStronghold"]]]();
    }
  }
}

function disablealltablets() {
  foreach(type in level.contractmanager.contractdata) {
    tablets = getlootscriptablearray(type.lootref);

    if(type.enabled) {
      foreach(tablet in tablets) {
        tablet tablethide();
      }
    }
  }
}

function function_a28ecf3e9eb9e64a(tablet) {
  if(flags::gameflag("prematch_done")) {
    assertmsg("<dev string:x83>");
    return;
  }

  if(tablet.var_b40b29fd272da45b) {
    return 0;
  }

  count = level.contractmanager.var_18d07b59d1165e7e.size;
  level.contractmanager.var_18d07b59d1165e7e[count] = tablet;
  tablet.var_b40b29fd272da45b = 1;
  return 1;
}

function function_2b369520ddba33ad() {
  flags::gameflagwait("prematch_done");
  var_ef273788189c67cd = getdvarint(@ "hash_88cc8ac36a3c2863", 32);
  tablet_throttle = throttle::throttle_initialize_gate("tablet", var_ef273788189c67cd);

  foreach(tablet in level.contractmanager.var_18d07b59d1165e7e) {
    throttle::function_793863e476bf1524(tablet_throttle);
    tablet thread tablethide();
    tablet.var_b40b29fd272da45b = undefined;
  }

  level.contractmanager.var_18d07b59d1165e7e = undefined;

  foreach(tablet in level.contractmanager.hiddentablets) {
    throttle::function_793863e476bf1524(tablet_throttle);
    tablet thread tablethide();
  }

  foreach(tablet in level.contractmanager.activetablets) {
    if(tablet.startdisabled) {
      throttle::function_793863e476bf1524(tablet_throttle);
      tablet.startdisabled = undefined;
      tablet thread tablethide();
    }
  }

  throttle::throttle_destroy(tablet_throttle);
}

function tablethide(hideforever) {
  self endon(#"show");

  if(hideforever) {
    self.hiddenforever = 1;
  }

  oncontracttablethide(self);

  if(isDefined(level.contractmanager.var_b2a0d08193a033e6[self.type])) {
    level.contractmanager.var_b2a0d08193a033e6[self.type]++;
  }

  flags::gameflagwait("prematch_done");
  pickups::loothide(self);
}

function function_dd32a8bb6a1fe649(obj) {
  if(isDefined(obj.tablettype) && !obj.hiddenforever) {
    allowshow = 1;

    if(isDefined(obj.tablettype.funcs["onShowAgain"])) {
      allowshow = obj.task[[obj.tablettype.funcs["onShowAgain"]]]();
    }

    if(allowshow) {
      obj tabletshow(1);
    }
  }
}

function tabletshow(var_6671f943688540cb) {
  assert(isDefined(self.init));

  if(isDefined(level.contractmanager.var_49f4d421a1819b70[self.type])) {
    level.contractmanager.var_49f4d421a1819b70[self.type]++;
  }

  self notify(#"show");
  part = self.type;
  self setscriptablepartstate(part, "visible");

  if(!arraycontains(level.contractmanager.activetablets, self)) {
    level.contractmanager.activetablets[level.contractmanager.activetablets.size] = self;
  }

  if(arraycontains(level.contractmanager.hiddentablets, self)) {
    level.contractmanager.hiddentablets = arrayremove(level.contractmanager.hiddentablets, self);
  }

  if(!var_6671f943688540cb) {
    br_analytics::branalytics_spawntablet(self);
  }

  level callback::callback(#"hash_647c235e4e300eb1", {
    #ref: self.tablettype.ref, #tablet: self
  });
}

function tabletinit(type, iselite) {
  if(isDefined(self.init)) {
    return;
  }

  self.init = 1;
  self.tablettype = type;
  tabletinit = type.funcs["onInit"];

  if(isDefined(tabletinit)) {
    task = spawnStruct();
    task.type = type;
    task.iselite = iselite;
    task.tablet = self;
    self.task = task;
    self.init = task[[tabletinit]]();

    if(!self.init) {
      br_analytics::branalytics_invalidtablet(self);
    }
  }

  return self.init;
}

function oncontracttablethide(instance) {
  if(!isDefined(level.contractmanager)) {
    return;
  }

  level.contractmanager.activetablets = arrayremove(level.contractmanager.activetablets, instance);

  if(utility::issharedfuncdefined(#"gametype", #"oncontracttablethide")) {
    utility::callsharedfunc(#"gametype", #"oncontracttablethide", instance.task);
  }

  instance notify(#"onTabletHidden");

  if(isDefined(instance) && isDefined(instance.tablettype) && isDefined(instance.tablettype.ref)) {
    contractdata = function_e92ed9aae2a073ad(instance.tablettype.ref);

    if(isDefined(contractdata) && isDefined(contractdata.funcs["onTabletHidden"])) {
      [[contractdata.funcs["onTabletHidden"]]](instance);
    }
  }

  level callback::callback(#"hash_8e122b28ddf02a0", {
    #ref: instance.tablettype.ref, #tablet: instance
  });
}

function function_3d62ad47bb990e95(player) {
  if(!self.var_6671f943688540cb) {
    br_analytics::branalytics_missionstart(self, player);
  }

  team = player.team;
  idx = team;
  self.team = team;
  self.var_fe0156f1cf4e5f41 = player;
  self.ended = undefined;

  if(level.contractmanager.var_b073c6c9822b3544) {
    idx = player.sessionsquadid;
    self.squadindex = idx;
  }

  function_645d5f233e8b5442(idx, self);
  level.contractmanager.currenttasks[level.contractmanager.currenttasks.size] = self;

  if(isDefined(player.closestpoi)) {
    self.startingpoi = player.closestpoi;
  }

  function_9566ff59d4afcce6(self.type.ref);

  if(utility::issharedfuncdefined(#"gametype", #"setactivecontractstatusomnvar")) {
    utility::callsharedfunc(#"gametype", #"setactivecontractstatusomnvar", team, self);
  }

  players = function_85e5094486ad4b57();

  foreach(friendlyplayer in players) {
    if(!self.var_6671f943688540cb) {
      challenges::function_7bc79aeb658f2606(friendlyplayer, self.type.index, player);
    }

    talking_gun::talkinggun_event(friendlyplayer, #"contract_start");
  }

  level notify(#"quest_started", idx);
}

function endcontract(success, rewards, var_7dcfa778765f05d1, var_8b55d0911674b2ba, endstate) {
  team = self.team;
  idx = self.squadindex ?? team;
  callback::callback(#"hash_4db98ff8a0b15541", {
    #success: istrue(success), #index: idx, #task: self
  });
  numteamplayers = 0;
  assert(isDefined(level.contractmanager.var_ec04bf3a584cbd90[idx]), "<dev string:xb1>" + idx + "<dev string:xe9>");
  islegendarycontract = istrue(self.islegendarycontract);

  if(utility::issharedfuncdefined(#"gametype", #"setactivecontractstatusomnvar")) {
    utility::callsharedfunc(#"gametype", #"setactivecontractstatusomnvar", team);
  }

  if(!self.iselite) {
    function_c99523533b27649f();
    function_645d5f233e8b5442(idx, undefined);
  }

  players = function_85e5094486ad4b57();

  foreach(player in players) {
    player setclientomnvar("ui_br_objective_index", 0);
  }

  if(success) {
    numteamplayers = players.size;

    foreach(player in players) {
      player setclientomnvar("ui_br_objective_duration_time", 0);

      if(!isDefined(player.brmissionscompleted)) {
        player.brmissionscompleted = 0;
      }

      player.brmissionscompleted++;

      if(level.var_4d2ffb649fcef6ea) {
        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
          if(isDefined(player.leaderboarddata["objectivesCompleted"])) {
            player.leaderboarddata["objectivesCompleted"] = player.leaderboarddata["objectivesCompleted"] + 1;
          }

          if(isDefined(level.leaderboardfunc["objectivesCompleted"])) {
            [[level.leaderboardfunc["objectivesCompleted"]]](player, 1);
          }

          assert(isint(1) || isfloat(1), "<dev string:xeb>");

          if(isDefined(player.pers["objectivesCompleted"])) {
            player.pers["objectivesCompleted"] = player.pers["objectivesCompleted"] + 1;
          }
        }

        player br_public::updatebrscoreboardstat("missionsCompleted", player.pers["objectivesCompleted"]);
      } else {
        player br_public::updatebrscoreboardstat("missionsCompleted", player.brmissionscompleted);
      }

      if(!isDefined(player.var_1cb9bb9f1476cdd4)) {
        player.var_1cb9bb9f1476cdd4 = [];
      }

      if(!arraycontains(player.var_1cb9bb9f1476cdd4, self.type.ref)) {
        player.var_1cb9bb9f1476cdd4[player.var_1cb9bb9f1476cdd4.size] = self.type.ref;
      }

      challenges::function_84e8396c49d7b89d(player, self.type.index, 1, 1, self.startingpoi, self.type.ref, undefined, islegendarycontract);
    }

    if(!isDefined(level.contractmanager.var_eadfe43e300095f8[idx])) {
      level.contractmanager.var_eadfe43e300095f8[idx] = 0;
    }

    level.contractmanager.var_eadfe43e300095f8[idx]++;

    if(utility::issharedfuncdefined(#"gametype", #"givecontractadditionalrewards")) {
      utility::callsharedfunc(#"gametype", #"givecontractadditionalrewards", team, self);
    }

    callback::callback(#"hash_de2a1126daab1985", {
      #players: players
    });
  } else {
    foreach(player in players) {
      player setclientomnvar("ui_br_objective_duration_time", 0);
      challenges::function_84e8396c49d7b89d(player, self.type.index, 0, 1, undefined, self.type.ref, undefined, islegendarycontract);
    }

    if(isDefined(var_7dcfa778765f05d1)) {
      var_44eabfaaeeccd596 = isDefined(var_8b55d0911674b2ba) ? teams::getsquadmates(var_7dcfa778765f05d1, var_8b55d0911674b2ba) : teams::getteamdata(var_7dcfa778765f05d1, "players");

      foreach(var_1cf12352269e9a61 in var_44eabfaaeeccd596) {
        challenges::function_84e8396c49d7b89d(var_1cf12352269e9a61, self.type.index, 1, 2, undefined, self.type.ref, undefined, islegendarycontract);
      }
    }
  }

  instanceholder = spawnStruct();
  instanceholder.questcategory = self.category;
  instanceholder.islegendarycontract = self.islegendarycontract;

  if(success) {
    instanceholder.result = "success";
  } else {
    instanceholder.result = "failure";
  }

  if(isDefined(self.tablet)) {
    instanceholder.missionid = string(self.tablet.index);
    instanceholder.endstate = endstate;

    if(!isDefined(rewards)) {
      rewards = [];
    }

    br_analytics::branalytics_missionend(instanceholder, 1, rewards, numteamplayers);
  }

  if(!self.iselite) {
    level.contractmanager.currenttasks = arrayremove(level.contractmanager.currenttasks, self);
  }
}

function function_9490728b1fe4323(instance) {
  lootref = instance.type;
  idx = function_6b738bc71eb53bd4();

  if(isDefined(level.contractmanager.var_d20593a250baacb6[lootref].funcs["onTeamAssigned"])) {
    if(function_9cb0572c407b9880(idx)) {
      assertmsg(idx + "<dev string:x111>");
      return;
    }

    if(br_publicevents::ispubliceventoftypeactive(%"contractor")) {
      instance.task.contractoractive = 1;
    }

    if(utility::issharedfuncdefined(#"gametype", #"additionalrewardsoncontractpickup")) {
      utility::callsharedfunc(#"gametype", #"additionalrewardsoncontractpickup", self.team, instance.task);
    }

    instance tablethide();
    instance.task function_3d62ad47bb990e95(self);
    instance.task.var_48423c6dad66d9c3 = self;
    instance.task[[level.contractmanager.var_d20593a250baacb6[lootref].funcs["onTeamAssigned"]]]();
    br_plunder::modify_plunder_itemsinworld("brloot_mission_tablet", -1);

    if(arraycontains(level.contractmanager.activetablets, instance)) {
      oncontracttablethide(instance);
    }

    instance.task function_4ce08e6d11678a2(#"br_mission_pickup_tablet");
    callback::callback(#"hash_5da51e054f563a20", {
      #index: idx, #task: instance.task
    });

    if(utility::issharedfuncdefined(#"gametype", #"playadditionalcontractvoonpickup")) {
      utility::callsharedfunc(#"gametype", #"playadditionalcontractvoonpickup", self.team, instance.task);
    }

    return;
  }

  assertmsg("<dev string:x151>" + instance.type.ref);
}

function function_27236a33ea7d5ad9(team, shouldforce) {
  if(!isDefined(level.contractmanager.var_783f7d22ddce5c52)) {
    level.contractmanager.var_783f7d22ddce5c52 = [];
  }

  level.contractmanager.var_783f7d22ddce5c52[team] = shouldforce;
}

function function_af264a228f8c4b11(team) {
  return isDefined(level.contractmanager) && isDefined(level.contractmanager.var_783f7d22ddce5c52) && level.contractmanager.var_783f7d22ddce5c52[team];
}

function function_9cb0572c407b9880(idx) {
  return isDefined(level.contractmanager) && isDefined(level.contractmanager.var_ec04bf3a584cbd90[idx]);
}

function selectindex(team, squadindex) {
  return level.contractmanager.var_b073c6c9822b3544 ? squadindex : team;
}

function function_10576a4d43567108() {
  return selectindex(self.team, self.squadindex);
}

function function_6b738bc71eb53bd4() {
  return selectindex(self.team, self.sessionsquadid);
}

function function_85e5094486ad4b57(team = self.team, squadindex = self.squadindex) {
  squadindex = level.contractmanager.var_b073c6c9822b3544 ? squadindex : undefined;
  return isDefined(squadindex) ? teams::getsquadmates(team, squadindex) : teams::getteamdata(team, "players");
}

function function_e1073238262d21f0(player) {
  return level.contractmanager.var_b073c6c9822b3544 ? self.squadindex == player.sessionsquadid : self.team == player.team;
}

function function_28779161e0912456(idx) {
  if(isDefined(level.contractmanager) && isDefined(level.contractmanager.var_ec04bf3a584cbd90)) {
    return level.contractmanager.var_ec04bf3a584cbd90[idx];
  }
}

function function_645d5f233e8b5442(idx, contract) {
  if(!(isDefined(level.contractmanager) && isDefined(level.contractmanager.var_ec04bf3a584cbd90))) {
    return;
  }

  level.contractmanager.var_ec04bf3a584cbd90[idx] = contract;
}

function dangercircletick(dangercircleorigin, dangercircleradius, thresholdradius) {
  var_1bdc861911b3625e = dangercircleradius + thresholdradius;
  activetablets = [];

  if(!(isDefined(level.contractmanager) && isDefined(level.contractmanager.activetablets))) {
    return;
  } else {
    activetablets = level.contractmanager.activetablets;
  }

  foreach(contract in level.contractmanager.contractdata) {
    if(isDefined(contract.funcs["circleTick"])) {
      foreach(task in level.contractmanager.currenttasks) {
        if(contract.ref == task.type.ref) {
          task[[contract.funcs["circleTick"]]](dangercircleorigin, var_1bdc861911b3625e);
        }
      }
    }
  }

  foreach(tablet in activetablets) {
    if(distance2dsquared(dangercircleorigin, tablet.origin) > var_1bdc861911b3625e * var_1bdc861911b3625e) {
      if(level.wztrain_info.contract == tablet) {
        if(!level.wztrain_info.var_408cd6fb6be7aff8) {
          level.wztrain_info.var_408cd6fb6be7aff8 = 1;
          tablet.task notify(#"entered_gas");
        }
      } else {
        tablet tablethide();
        level.contractmanager.hiddentablets[level.contractmanager.hiddentablets.size] = tablet;
        br_plunder::modify_plunder_itemsinworld("brloot_mission_tablet", -1);
        level notify(#"tablet_consumed_by_gas");
      }

      continue;
    }

    if(level.wztrain_info.contract == tablet) {
      level.wztrain_info.var_408cd6fb6be7aff8 = 0;
    }
  }
}

function dangermulticircletick() {
  if(!isDefined(level.contractmanager)) {
    return;
  }

  foreach(contract in level.contractmanager.contractdata) {
    if(isDefined(contract.funcs["circleTick"])) {
      foreach(task in level.contractmanager.currenttasks) {
        if(contract.ref == task.type.ref) {
          task[[contract.funcs["circleTick"]]]();
        }
      }
    }
  }

  hiddentablets = [];

  if(level.wztrain_info.contract && !arraycontains(level.contractmanager.activetablets, level.wztrain_info.contract)) {
    level.contractmanager.activetablets[level.contractmanager.activetablets.size] = level.wztrain_info.contract;
  }

  foreach(tablet in level.contractmanager.activetablets) {
    if(!(isDefined(tablet) && isDefined(tablet.type) && isDefined(tablet.tablettype))) {
      continue;
    }

    if(!isDefined(tablet.origin)) {
      logstring("br_contract_manager::dangerMultiCircleTick tablet does not have an origin! " + tablet.type);
      continue;
    }

    if(!br_circle_util::ispointinmulticircledanger(tablet.origin, level.var_ea96217a33eb6457)) {
      if(level.wztrain_info.contract == tablet) {
        if(!level.wztrain_info.var_408cd6fb6be7aff8) {
          level.wztrain_info.var_408cd6fb6be7aff8 = 1;
          tablet.task notify(#"entered_gas");
          hiddentablets[hiddentablets.size] = tablet;
          oncontracttablethide(tablet);
          pickups::loothide(tablet);
        }
      } else {
        hiddentablets[hiddentablets.size] = tablet;
        oncontracttablethide(tablet);
        pickups::loothide(tablet);
        br_plunder::modify_plunder_itemsinworld("brloot_mission_tablet", -1);
        level notify(#"tablet_consumed_by_gas");
      }

      continue;
    }

    if(level.wztrain_info.contract == tablet && level.wztrain_info.var_408cd6fb6be7aff8) {
      level.wztrain_info.var_408cd6fb6be7aff8 = 0;
    }
  }

  return hiddentablets;
}

function onCircleRelocation(params) {
  var_ab234bb71ab92631 = 0;

  var_ef273788189c67cd = getdvarint(@ "hash_a9ec52b9d0ca3d72", 32);
  tablet_throttle = throttle::throttle_initialize_gate("tablet_reinit", var_ef273788189c67cd);
  callback::callback("contracts_reinit");

  foreach(tablet in level.contractmanager.activetablets) {
    if(!(isDefined(tablet) && isDefined(tablet.type) && isDefined(tablet.tablettype))) {
      continue;
    }

    if(!isDefined(tablet.origin)) {
      logstring("br_contract_manager::onCircleRelocation tablet does not have an origin! " + tablet.type);
      continue;
    }

    lootref = tablet.type;
    var_741456381482cd4 = 1;

    if(isDefined(level.contractmanager.var_d20593a250baacb6[lootref].funcs["onCircleRelocation"])) {
      var_741456381482cd4 = tablet.task[[level.contractmanager.var_d20593a250baacb6[lootref].funcs["onCircleRelocation"]]]();
      throttle::function_793863e476bf1524(tablet_throttle);
    }

    if(!var_741456381482cd4) {
      tablet thread tablethide(1);

      var_ab234bb71ab92631 += 1;
    }
  }

  println("<dev string:x183>" + var_ab234bb71ab92631);
  var_420e121060a9cf8b = 0;

  foreach(tablet in level.contractmanager.hiddentablets) {
    if(!(isDefined(tablet) && isDefined(tablet.type) && isDefined(tablet.tablettype))) {
      continue;
    }

    if(!isDefined(tablet.origin)) {
      logstring("br_contract_manager::onCircleRelocation tablet does not have an origin! " + tablet.type);
      continue;
    }

    if(tablet.hiddenforever) {
      continue;
    }

    lootref = tablet.type;
    var_741456381482cd4 = 1;

    if(isDefined(level.contractmanager.var_d20593a250baacb6[lootref].funcs["onCircleRelocation"])) {
      var_741456381482cd4 = tablet.task[[level.contractmanager.var_d20593a250baacb6[lootref].funcs["onCircleRelocation"]]]();
    }

    if(var_741456381482cd4) {
      tablet.circleindex = br_circle_util::function_b9385c27e6459e42(tablet.origin);
    } else {
      tablet.circleindex = -1;
      tablet.hiddenforever = 1;

      var_420e121060a9cf8b += 1;
    }

    foreach(type in level.contractmanager.contractdata) {
      var_e2107337a6f23550 = type.funcs["onPostCircleRelocation"];

      if(isDefined(var_e2107337a6f23550)) {
        level[[var_e2107337a6f23550]]();
      }
    }

    throttle::function_793863e476bf1524(tablet_throttle);
  }

  println("<dev string:x1a2>" + var_420e121060a9cf8b);
}

function onplayerkilled(attacker, victim) {
  if(!(isDefined(level.contractmanager) && isDefined(victim))) {
    return;
  }

  foreach(task in level.contractmanager.currenttasks) {
    if(isDefined(task.type.funcs["onPlayerKilled"])) {
      task[[task.type.funcs["onPlayerKilled"]]](attacker, victim);
    }
  }
}

function function_ec8e0db9b18cc122(victim) {
  if(!(isDefined(level.contractmanager) && isDefined(victim))) {
    return;
  }

  foreach(task in level.contractmanager.currenttasks) {
    if(isDefined(task.type.funcs["onMarkPlayerAsEliminated"])) {
      task[[task.type.funcs["onMarkPlayerAsEliminated"]]](victim);
    }
  }
}

function onplayerconnect(player) {
  if(!(isDefined(player.team) && isDefined(level.contractmanager))) {
    return;
  }

  squadindex = undefined;
  idx = player.team;

  if(level.contractmanager.var_b073c6c9822b3544) {
    if(!isDefined(player.sessionsquadid)) {
      return;
    }

    squadindex = player.sessionsquadid;
    idx = squadindex;
  }

  setquestrewardtier(getquestrewardtier(idx), player.team, squadindex);
  player function_4f491042394a6a2f();
}

function onplayerdisconnect(player) {
  if(!(isDefined(level.contractmanager) && isDefined(player))) {
    return;
  }

  foreach(task in level.contractmanager.currenttasks) {
    if(isDefined(task.type.funcs["onPlayerDisconnect"])) {
      task[[task.type.funcs["onPlayerDisconnect"]]](player);
    }
  }
}

function onplayerentergulag() {
  if(!isDefined(level.contractmanager)) {
    return;
  }

  idx = function_6b738bc71eb53bd4();

  if(function_9cb0572c407b9880(idx)) {
    task = function_28779161e0912456(idx);

    if(isDefined(task.type.funcs["onEnterGulag"])) {
      task[[task.type.funcs["onEnterGulag"]]](self);
    }

    if(isDefined(task.var_e702f7ee6139a98d)) {
      function_53cdbd5f48a66a5a();
    }
  }

  onglobalplayerentergulag();
}

function onglobalplayerentergulag() {
  foreach(task in level.contractmanager.currenttasks) {
    if(isDefined(task.type.funcs["onGlobalPlayerEnterGulag"])) {
      task[[task.type.funcs["onGlobalPlayerEnterGulag"]]](self);
    }
  }
}

function onplayerrespawn() {
  if(!isDefined(level.contractmanager)) {
    return;
  }

  idx = function_6b738bc71eb53bd4();
  self setclientomnvar("ui_player_spawned_notify", gettime());

  if(function_9cb0572c407b9880(idx)) {
    task = function_28779161e0912456(idx);

    if(isDefined(task.type.funcs["onPlayerRespawn"])) {
      task[[task.type.funcs["onPlayerRespawn"]]](self);
    }

    if(isDefined(task.var_e702f7ee6139a98d)) {
      function_53cdbd5f48a66a5a();
    }
  }

  onglobalplayerrespawn();
}

function onglobalplayerrespawn() {
  foreach(task in level.contractmanager.currenttasks) {
    if(isDefined(task.type.funcs["onGlobalPlayerRespawn"])) {
      task[[task.type.funcs["onGlobalPlayerRespawn"]]](self);
    }
  }
}

function packsplashparambits(contractindex, rewardcash) {
  assert(contractindex >= 0 && contractindex < 64);
  assert(rewardcash >= 0 && rewardcash < 8192);
  value = contractindex;
  value |= rewardcash << 5;
  return value;
}

function function_1f816e3c3465df7e(splashref, contractindex, rewardcash, delay, splashlistoverride, team = self.team, squadindex = self.squadindex) {
  if(delay > 0) {
    wait delay;
  }

  params = packsplashparambits(contractindex, rewardcash);
  players = function_85e5094486ad4b57(team, squadindex);

  foreach(player in players) {
    player thread hud_message::showsplash(splashref, params, undefined, undefined, undefined, splashlistoverride);
  }
}

function function_5c7e547ccc13711b(splash_key, params, splashlistoverride, team = self.team, squadindex = self.squadindex) {
  assert(isDefined(splash_key), "<dev string:x1c1>");
  players = function_85e5094486ad4b57(team, squadindex);
  displaysplashtoplayers(players, splash_key, params, splashlistoverride);
}

function displaysplashtoplayers(players, splash_key, params, splashlistoverride) {
  assert(isDefined(splash_key), "<dev string:x1fc>");

  if(isDefined(level.br_ending)) {
    return;
  }

  foreach(player in players) {
    if(player br_public::isplayeringulag()) {
      continue;
    }

    if(isbot(player) && br_public::istutorial()) {
      continue;
    }

    if(isDefined(params)) {
      if(isDefined(params.excludedplayers)) {
        if(arraycontains(params.excludedplayers, player)) {
          continue;
        }
      }
    }

    displayplayersplash(player, splash_key, params, splashlistoverride);
  }
}

function displayplayersplash(player, splash_key, params, splashlistoverride) {
  assert(isDefined(splash_key), "<dev string:x22e>" + player.name);

  if(isDefined(params) && isDefined(params.packedbits)) {
    player thread hud_message::showsplash(splash_key, params.packedbits, undefined, undefined, undefined, splashlistoverride);
    return;
  }

  if(isDefined(params) && isDefined(params.intvar)) {
    player thread hud_message::showsplash(splash_key, params.intvar, undefined, undefined, undefined, splashlistoverride);
    return;
  }

  player thread hud_message::showsplash(splash_key, undefined, undefined, undefined, undefined, splashlistoverride);
}

function function_7c9586992cf68ed1(splash_key) {
  if(utility::issharedfuncdefined(#"gametype", #"getcontractsplashrefoverride")) {
    splash_key = utility::callsharedfunc(#"gametype", #"getcontractsplashrefoverride", self, splash_key);
  }

  return splash_key;
}

function function_ba80ad6a1d946b85(state, missionid, player_ref = self.var_fe0156f1cf4e5f41, team = self.team, squadindex = self.squadindex) {
  players = function_85e5094486ad4b57(team, squadindex);

  foreach(player in players) {
    player displaysquadmessagetoplayer(player_ref, state, missionid);
  }
}

function displaysquadmessagetoplayer(player_ref, state, missionid) {
  player = player_ref getentitynumber();

  if(!isDefined(state)) {
    state = 0;
  }

  if(!isDefined(player)) {
    player = 0;
  }

  if(!isDefined(missionid)) {
    missionid = 0;
  }

  value = 0;
  value = missionid << 12 | player << 4 | state;
  self setclientomnvar("ui_br_expanded_obit_message", value);
}

function function_4ce08e6d11678a2(ref) {
  players = function_85e5094486ad4b57();

  foreach(player in players) {
    player giveplayerpoints(player, ref);
  }
}

function giveplayerpoints(player, ref) {
  player thread points::doscoreevent(ref);
}

function function_b49b725168351e6(amount, team = self.team, squadindex = self.squadindex) {
  players = function_85e5094486ad4b57(team, squadindex);
  var_4fa2322207914d5d = getdvarfloat(@ "hash_7165dad703502609", 0.4);

  foreach(player in players) {
    if(isbot(player) && br_public::istutorial()) {
      continue;
    }

    tempamount = amount;

    if(!player::isreallyalive(player)) {
      tempamount = int(amount * var_4fa2322207914d5d);
    } else {
      tempamount = int(tempamount * br_quest_util::function_bf57ff81684bd6a(player));
    }

    player br_plunder::playerplunderpickup(tempamount);
    level.br_plunder.plunder_awarded_by_missions_total += tempamount;
  }
}

function function_83568686b37e6a1d(amount, team = self.team, squadindex = self.squadindex) {
  players = function_85e5094486ad4b57(team, squadindex);
  amountperplayer = int(amount / players.size);

  foreach(player in players) {
    if(isbot(player) && br_public::istutorial()) {
      continue;
    }

    var_598d99a13ff89b63 = int(amountperplayer * br_quest_util::function_bf57ff81684bd6a(player));
    player br_plunder::playerplunderpickup(var_598d99a13ff89b63);
    level.br_plunder.plunder_awarded_by_missions_total += var_598d99a13ff89b63;
    br_analytics::trackcashevent(player, "mission", var_598d99a13ff89b63);
  }
}

function function_106e2298800cd4b2(category, column, nullreturn) {
  if(category == "intel") {
    category = "intel_upload";
  }

  data = tablelookup("mp/brmissions.csv", 1, category, column);

  if(!isDefined(data) || data == "") {
    return nullreturn;
  }

  return int(data);
}

function function_93f2b8f289652e2(type, nocircle) {
  assert(isDefined(type));
  mincircle = type.var_83d4ad26c60bfb29;
  maxcircle = type.var_e0d5eb2fac343453;

  if(nocircle) {
    if(mincircle <= 0) {
      return 1;
    } else {
      return 0;
    }
  }

  if(level.br_circle.circleindex < mincircle) {
    return 0;
  }

  if(level.br_circle.circleindex > maxcircle && maxcircle != -1) {
    return -1;
  }

  return 1;
}

function function_dc401ee9c856c395(type) {
  assert(isDefined(type));
  mincircle = type.var_83d4ad26c60bfb29;
  var_6ae7618eedc05d79 = type.var_9b0f065779b5af30;

  if(level.br_circle.circleindex == mincircle) {
    return var_6ae7618eedc05d79;
  }

  return -1;
}

function function_7d7e225a8f9c9222(contractname, rewardposition, team = self.team, contract = self, squadindex = self.squadindex) {
  contractbundle = function_33c901ddb7f5c50(contractname);
  groupref = contractbundle.rewardgroup;

  if(groupref) {
    squadindex = level.contractmanager.var_b073c6c9822b3544 ? squadindex : undefined;
    players = function_85e5094486ad4b57(team, squadindex);
    return function_83f627106ef43736(groupref, rewardposition, team, contract, squadindex);
  }
}

function function_83f627106ef43736(groupref, rewardposition, team = self.team, contract = self, squadindex = self.squadindex) {
  if(groupref) {
    squadindex = level.contractmanager.var_b073c6c9822b3544 ? squadindex : undefined;
    players = function_85e5094486ad4b57(team, squadindex);
    rewardscriptable = undefined;

    if(rewardposition.var_ea4a540642460712 || rewardposition.isdeployablekiosk || rewardposition.visible && isDefined(rewardposition.index)) {
      rewardscriptable = rewardposition;
    }

    rewards = br_quest_util::givequestrewardgroup(groupref, team, rewardposition.origin, rewardposition.angles, rewardscriptable, players, squadindex);

    if(utility::issharedfuncdefined(#"gametype", #"modifybasecontractrewards")) {
      utility::callsharedfunc(#"gametype", #"modifybasecontractrewards", team, contract, rewards);
    }

    return rewards;
  }
}

function function_7864d8f2e3f3454b(task, instance, team) {
  if(isDefined(task.type.funcs["onFinishContract"])) {
    task thread[[task.type.funcs["onFinishContract"]]](task, instance, team);
    return true;
  }

  return false;
}

function function_e01c7810f3c75f0b(ref) {
  return level.contractmanager.var_ab95e990a9975df8[ref].index;
}

function getquestindex(ref) {
  return level.contractmanager.var_6869b28625f86223[ref].index;
}

function getquesttableindex(ref) {
  index = int(tablelookup("mp/brmissions.csv", 1, ref, 0));
  return index;
}

function function_d2646c7b2b23ae4b(eventref, team, squadindex, delay) {
  if(isDefined(squadindex) && level.contractmanager.var_b073c6c9822b3544) {
    level thread overlord::function_3aaf8e5681173423(eventref, team, squadindex, delay);
    return;
  }

  level thread overlord::function_be2d6dc71f97faa6(eventref, team, delay);
}

function function_87e10a6e85d45d58(ref) {
  players = function_85e5094486ad4b57();

  foreach(player in players) {
    player uiobjectiveshow(ref);
  }
}

function uiobjectiveshow(ref) {
  assert(isPlayer(self));
  index = getquestindex(ref);
  setquestindexomnvar(index);
}

function function_c99523533b27649f() {
  players = function_85e5094486ad4b57();

  foreach(player in players) {
    player uiobjectivehide();
  }
}

function uiobjectivehide() {
  assert(isPlayer(self));
  setquestindexomnvar(0);
}

function function_9fe564137142e8ee(value, value2) {
  players = function_85e5094486ad4b57();

  foreach(player in players) {
    player uiobjectivesetparameter(value, value2);
  }
}

function uiobjectivesetparameter(value, value2) {
  assert(isPlayer(self));
  self setclientomnvar("ui_br_objective_param", value);

  if(isDefined(value2)) {
    assert(isDefined(value), "<dev string:x265>");
    self setclientomnvar("ui_br_objective_extraParam", value2);
  }
}

function uiobjectivesetlootid(value) {
  assert(isPlayer(self));
  self setclientomnvar("ui_br_objective_loot_id", value);
}

function createquestobjicon(iconref, state, var_e9c32dc17ce1bb57, contract) {
  self.objectiveiconid = objidpoolmanager::requestobjectiveid(1);

  if(getdvarint(@ "hash_4b48454d225475a", 0) == 1) {
    logstring("[GSC_OBJECTIVE] Creating quest objective icon " + self.objectiveiconid);
  }

  if(self.objectiveiconid != -1) {
    objidpoolmanager::objective_add_objective(self.objectiveiconid, state, (0, 0, 0), iconref);
    function_9b8e4487dc719615(self.objectiveiconid, contract);
    objective_showtoplayersinmask(self.objectiveiconid);
    objidpoolmanager::objective_set_play_intro(self.objectiveiconid, 1);

    if(isDefined(var_e9c32dc17ce1bb57)) {
      movequestobjicon(var_e9c32dc17ce1bb57);
    }

    return;
  }

  println(self.category + "<dev string:x2a7>");
}

function function_9b8e4487dc719615(objectiveiconid, contract) {
  var_7793fa2b5b1d00f9 = 4;

  if(utility::issharedfuncdefined(#"gametype", #"getspecialobjectivebackgroundtype")) {
    var_7793fa2b5b1d00f9 = utility::callsharedfunc(#"gametype", #"getspecialobjectivebackgroundtype", contract);
  }

  objidpoolmanager::update_objective_setbackground(objectiveiconid, var_7793fa2b5b1d00f9);
}

function movequestobjicon(neworigin) {
  objidpoolmanager::update_objective_position(self.objectiveiconid, neworigin);
}

function showquestobjicontoplayer(player) {
  objective_addclienttomask(self.objectiveiconid, player);
}

function showquestobjicontoall(objid) {
  objective_addalltomask(objid);
}

function hidequestobjiconfromplayer(player) {
  objective_removeclientfrommask(self.objectiveiconid, player);
}

function checkforactiveobjicon() {
  return isDefined(self.objectiveiconid);
}

function deletequestobjicon() {
  if(getdvarint(@ "hash_4b48454d225475a", 0) == 1) {
    logstring("[GSC_OBJECTIVE] Deleting quest objective icon " + self.objectiveiconid);
  }

  objidpoolmanager::objective_playermask_hidefromall(self.objectiveiconid);
  objidpoolmanager::returnobjectiveid(self.objectiveiconid);
}

function function_b6def068f44f04c9(objectiveidnum, teamname, iselite) {
  players = teams::getteamdata(teamname, "players");

  foreach(player in players) {
    if(player::isreallyalive(player) && !player br_public::isplayeringulag()) {
      if(iselite) {
        questchain = quest_chain::function_2d09fe0b8396ea40(teamname);

        if(isDefined(questchain)) {
          objective_addclienttomask(objectiveidnum, player);
        }

        continue;
      }

      objective_addclienttomask(objectiveidnum, player);
    }
  }
}

function function_3f9bfc2528d612aa(objectiveidnum) {
  players = function_85e5094486ad4b57();

  foreach(player in players) {
    if(player::isreallyalive(player) && !player br_public::isplayeringulag()) {
      objective_addclienttomask(objectiveidnum, player);
    }
  }
}

function function_c0bc7ce931921c06(player) {
  if(!(isDefined(player.team) && isDefined(self.team))) {
    return false;
  }

  if(isDefined(self.squadindex)) {
    return (self.squadindex == player.sessionsquadid);
  }

  return player.team == self.team;
}

function function_14a772eecc5cf7d1(gestureweaponobj, var_48e9b160167e8daf, animdelay) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  assert(isDefined(gestureweaponobj) && gestureweaponobj.basename != "<dev string:x2c3>", "<dev string:x2c8>");
  result = weapon_utility::giveandfireoffhandreliable(gestureweaponobj, var_48e9b160167e8daf);
  phonegesture = issubstr(gestureweaponobj.basename, "phone");

  if(result && phonegesture) {
    killstreak_utility::function_f45c61b25dd7ae02("uav");
  }

  self notify(#"gesture_deploy_ended");

  if(self.inlaststand) {
    thread killstreakdeploy::watchlaststandend(gestureweaponobj);
  }

  if(animdelay > 0) {
    wait animdelay;
  }

  return result;
}

function utilflare_shootflare(spawn_origin, flaretype, var_f951735683ac7938, var_3ee032294dd9dd49, var_ac5529f58167b2b, activityinstance) {
  level endon(#"game_ended");
  content_filter = trace::create_contents(0, 1, 0, 1, 0, 0, 0);
  new_position = trace::ray_trace(spawn_origin + (0, 0, 4000), spawn_origin, undefined, content_filter, undefined, 1)["position"];

  if(!isDefined(var_f951735683ac7938)) {
    var_f951735683ac7938 = 0;
  }

  if(var_f951735683ac7938) {
    flare = spawn("script_model", spawn_origin, 0, 1);
  } else {
    flare = spawn("script_model", new_position, 0, 1);
  }

  if(!isDefined(flare)) {
    return;
  }

  start_pos = flare.origin;
  flare.angles = vectortoangles((0, 0, 1));

  if(isDefined(var_3ee032294dd9dd49)) {
    flare setModel("equip_flare_ob");
  } else if(var_ac5529f58167b2b) {
    flare setModel("equip_flare_br_persistent");
    activityinstance.flare = flare;
  } else {
    var_87723e4aad61183e = 0;

    if(isDefined(flaretype) && utility::issharedfuncdefined(#"hash_866290f3a309172b", #"hash_aefe28d1fed6a259")) {
      var_87723e4aad61183e = utility::callsharedfunc(#"hash_866290f3a309172b", #"hash_aefe28d1fed6a259", flaretype);
      var_2172b3bb950c3549 = "equip_flare_br_" + flaretype;
    }

    if(var_87723e4aad61183e) {
      flare setModel(var_2172b3bb950c3549);
    } else {
      flare setModel("equip_flare_br");
    }
  }

  wait 0.5;
  start_state = isDefined(flaretype) && flare getscriptableparthasstate("launch", "start_" + flaretype) ? "start_" + flaretype : "start";
  flare setscriptablepartstate("launch", start_state, 0);
  travel_state = isDefined(flaretype) && flare getscriptableparthasstate("travel", "start_" + flaretype) ? "start_" + flaretype : "start";

  if(isDefined(flaretype)) {
    if(flaretype == "4th_july") {
      playsoundatpos(start_pos, "mus_iw9_flare_launch_stinger_july4");
    }
  }

  flare setscriptablepartstate("travel", travel_state, 0);
  flare thread _utilflare_lerpflare(flaretype, var_ac5529f58167b2b);
}

function _utilflare_lerpflare(flaretype, var_ac5529f58167b2b) {
  self endon(#"death");
  level endon(#"game_ended");
  movetime = 3.125;
  self moveTo(self.origin + (0, 0, 2500), movetime);
  wait movetime;
  _utilflare_flareexplode(flaretype, var_ac5529f58167b2b);
}

function _utilflare_flareexplode(flaretype = "<undefined>", var_ac5529f58167b2b) {
  self setscriptablepartstate("travel", "off", 0);

  if(!_utilflare_isvalidflaretype(flaretype, 1) && var_ac5529f58167b2b) {
    assertmsg("<dev string:x31b>" + flaretype + "<dev string:xe9>");
    return;
  } else if(!_utilflare_isvalidflaretype(flaretype) && !var_ac5529f58167b2b) {
    assertmsg("<dev string:x359>" + flaretype + "<dev string:xe9>");
    return;
  }

  fxstate = "start_" + flaretype;
  self setscriptablepartstate("explode", fxstate, 0);

  if(var_ac5529f58167b2b) {
    thread function_646889a4fb85f1e5(flaretype);
    return;
  }

  thread sfx_br_flare_phosphorus(flaretype);
}

function _utilflare_isvalidflaretype(flaretype, var_ac5529f58167b2b) {
  if(utility::issharedfuncdefined(#"hash_866290f3a309172b", #"hash_aefe28d1fed6a259")) {
    if(utility::callsharedfunc(#"hash_866290f3a309172b", #"hash_aefe28d1fed6a259", flaretype)) {
      return 1;
    }
  }

  validflaretype = 0;

  if(isDefined(flaretype) && var_ac5529f58167b2b) {
    switch (flaretype) {
      case #"hash_c18a5e54713480e4":
      case #"hash_f4a9126c03d3385b":
        validflaretype = 1;
        break;
    }
  } else if(isDefined(flaretype)) {
    switch (flaretype) {
      case #"hash_81d3708cb9f6fbd":
      case #"hash_3d59be23329d4272":
      case #"hash_46a03ade8d786057":
      case #"hash_b06d15a59bd8ea50":
      case #"hash_c03ed6f6f4fe9dad":
      case #"hash_f4a9126c03d3385b":
        validflaretype = 1;
        break;
    }
  }

  return validflaretype;
}

function sfx_br_flare_phosphorus(flaretype) {
  self endon(#"death");
  level endon(#"game_ended");
  var_f8adc1a860b779ae = isDefined(flaretype) && self getscriptableparthasstate("phosphorus", "start_" + flaretype) ? "start_" + flaretype : "start";
  var_dd712f292ad4a929 = isDefined(flaretype) && self getscriptableparthasstate("phosphorus_loop", "start_" + flaretype) ? "start_" + flaretype : "start";
  var_2c520a51c7f6d995 = isDefined(flaretype) && self getscriptableparthasstate("phosphorus", "end_" + flaretype) ? "end_" + flaretype : "end";
  self setscriptablepartstate("phosphorus", var_f8adc1a860b779ae, 0);
  wait 0.3;
  self setscriptablepartstate("phosphorus_loop", var_dd712f292ad4a929, 0);

  switch (flaretype) {
    case #"hash_46a03ade8d786057":
      wait 40;
      break;
    case #"hash_f4a9126c03d3385b":
      break;
    case #"hash_81d3708cb9f6fbd":
      wait 2;
      break;
    default:
      wait 12;
      break;
  }

  self setscriptablepartstate("phosphorus", var_2c520a51c7f6d995, 0);
  wait 0.3;
  self setscriptablepartstate("phosphorus_loop", "off", 0);
  wait 5;
  self delete();
}

function function_646889a4fb85f1e5(flaretype) {
  self endon(#"death");
  level endon(#"game_ended");
  var_f8adc1a860b779ae = isDefined(flaretype) && self getscriptableparthasstate("phosphorus", "start_" + flaretype) ? "start_" + flaretype : "start";
  var_dd712f292ad4a929 = isDefined(flaretype) && self getscriptableparthasstate("phosphorus_loop", "start_" + flaretype) ? "start_" + flaretype : "start";
  var_2c520a51c7f6d995 = isDefined(flaretype) && self getscriptableparthasstate("phosphorus", "end_" + flaretype) ? "end_" + flaretype : "end";
  fxstate = "end_" + flaretype;
  self setscriptablepartstate("phosphorus", var_f8adc1a860b779ae, 0);
  wait 0.3;
  self setscriptablepartstate("phosphorus_loop", var_dd712f292ad4a929, 0);
  self waittill(#"hash_739027432f9c536c");
  self setscriptablepartstate("explode", fxstate, 0);
  self setscriptablepartstate("phosphorus", var_2c520a51c7f6d995, 0);
  wait 0.3;
  self setscriptablepartstate("phosphorus_loop", "off", 0);
  wait 5;
  self delete();
}

function questpointgetradius(point) {
  radius = 0;

  if(point.spawnflags & 4) {
    radius = 256;
  } else if(point.spawnflags & 2) {
    radius = 128;
  } else if(point.spawnflags & 1) {
    radius = 168;
  }

  return radius;
}

function function_33c901ddb7f5c50(contractname) {
  if(isDefined(level.contractmanager.var_ab95e990a9975df8)) {
    return level.contractmanager.var_ab95e990a9975df8[contractname];
  }
}

function function_4bc46e9c9bb0d265(category) {
  contractbundle = function_33c901ddb7f5c50(category);
  contracttime = contractbundle.contracttime;

  if(!isDefined(contracttime)) {
    return 0;
  }

  return contracttime;
}

function function_e92ed9aae2a073ad(contractref) {
  if(!(isDefined(level.contractmanager) && isDefined(level.contractmanager.var_ab95e990a9975df8))) {
    return;
  }

  return level.contractmanager.var_ab95e990a9975df8[contractref];
}

function function_3fbbc67df36be7bb(time, animbuffer = 0) {
  self.totaltime = time + animbuffer;

  foreach(player in teams::getteamdata(self.team, "players")) {
    player setclientomnvar("ui_br_objective_duration_time", self.totaltime * 1000);
  }

  self.missionstarttime = gettime();
  self.missiontime = self.missionstarttime + self.totaltime * 1000;
  function_a21d0af31443edfc();
}

function function_3a67c27d33cb206c(time) {
  self.missiontime += time * 1000;
  currenttime = gettime();
  elapsed = currenttime - self.missionstarttime;
  newtime = self.totaltime * 1000 - elapsed + time * 1000;

  foreach(player in teams::getteamdata(self.team, "players")) {
    player setclientomnvar("ui_br_objective_duration_time", newtime);
  }

  function_a21d0af31443edfc();
}

function function_cf8dc263065eabc9(time) {
  if(self.missiontime - gettime() <= 1000) {
    return;
  }

  if(self.missiontime - gettime() - time * 1000 <= 0) {
    self.missiontime = gettime() + 1000;
  } else {
    self.missiontime -= time * 1000;
  }

  function_a21d0af31443edfc();
}

function function_a21d0af31443edfc() {
  players = function_85e5094486ad4b57();

  foreach(player in players) {
    player setclientomnvar("ui_br_objective_countdown_timer", self.missiontime);
  }

  contractdata = function_e92ed9aae2a073ad(self.category);
  updatefunc = contractdata.funcs["onTimerUpdate"];

  if(isDefined(updatefunc)) {
    [[updatefunc]]();
  }

  thread function_ba413f6e6e9fa43f();
}

function function_74170131b71209ba() {
  curtime = gettime();
  endtime = self.missiontime;
  return (endtime - curtime) / 1000;
}

function function_ba413f6e6e9fa43f() {
  self notify(#"hash_712bc7b5bc2fdeb7");
  self endon(#"game_ended");
  self endon(#"hash_712bc7b5bc2fdeb7");
  self endon(#"hash_b34b1493e2094a8f");
  waittime = (self.missiontime - gettime()) / 1000;

  if(waittime < 0) {
    self.missiontime = gettime() + 1000;
    waittime = (self.missiontime - gettime()) / 1000;
  }

  wait waittime;
  contractdata = function_e92ed9aae2a073ad(self.category);
  expiredfunc = contractdata.funcs["onTimerExpired"];

  if(isDefined(expiredfunc)) {
    [[expiredfunc]]();
  }
}

function questrewardcirclepeek(team, squadindex) {
  if(isDefined(squadindex)) {
    return;
  }

  br_circle_peek::function_6de0d379275546d1(team);
}

function function_5f48264a2892eeef(team, squadindex) {
  var_15f3fcf6c0c8df08 = self;

  if(player::isreallyalive(var_15f3fcf6c0c8df08) && !var_15f3fcf6c0c8df08 br_public::isplayeringulag()) {
    var_15f3fcf6c0c8df08 br_pickups::forcegivesuper("super_supply_drop", 1, 0, 0, 0);
    return;
  }

  players = function_85e5094486ad4b57(team, squadindex);

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    if(player == var_15f3fcf6c0c8df08) {
      continue;
    }

    if(!player::isreallyalive(player)) {
      continue;
    }

    if(player br_public::isplayeringulag()) {
      continue;
    }

    player br_pickups::forcegivesuper("super_supply_drop", 1, 0, 0, 0);
    break;
  }
}

function function_2f14979bf83bc3db(time) {
  self.contracttotaltime = time;

  if(utility::issharedfuncdefined(#"gametype", #"hash_6b56733ee9bf2290")) {
    time = utility::callsharedfunc(#"gametype", #"hash_6b56733ee9bf2290", self, time);
  }

  if(utility::issharedfuncdefined(#"gametype", #"getspecialcontracttime")) {
    time = utility::callsharedfunc(#"gametype", #"getspecialcontracttime", self, time);
  }

  return time;
}

function function_7f2bcd04a826b94e(time) {
  if(utility::issharedfuncdefined(#"gametype", #"hash_97f3ff570459093f")) {
    time = utility::callsharedfunc(#"gametype", #"hash_97f3ff570459093f", self, time);
  }

  return time;
}

function getquestrewardtier(idx) {
  utilstruct = br_quest_util::function_53e65e7cba4b09db();
  tier = utilstruct.tiers[idx];

  if(!isDefined(tier)) {
    tier = 0;
  }

  return tier;
}

function setquestrewardtier(tier, team, squadindex) {
  utilstruct = br_quest_util::function_53e65e7cba4b09db();

  if(utilstruct.var_ffa2c5fe1c38cb78) {
    if(tier > utilstruct.var_1900cf632676172b && utilstruct.var_286863dc363b45d0) {
      tier = utilstruct.var_1900cf632676172b;
    }

    idx = squadindex ?? team;
    utilstruct.tiers[idx] = tier;
    function_365b0b3e0a4c5743(team, tier, squadindex);
  }
}

function function_907ba50d40fb0a0c(value, team, squadindex) {
  idx = squadindex ?? team;
  setquestrewardtier(getquestrewardtier(idx) + value, team, squadindex);
}

function addquestrewardtierframeend(value, team, squadindex) {
  waittillframeend();
  idx = squadindex ?? team;
  setquestrewardtier(getquestrewardtier(idx) + value, team, squadindex);
}

function function_f4a5876cbb7cf34(team, value) {
  utilstruct = br_quest_util::function_53e65e7cba4b09db();

  if(utilstruct.var_ffa2c5fe1c38cb78) {
    return (value + int(value * float(getquestrewardtier(team)) * utilstruct.var_d2958f8f05865d78));
  }

  return value;
}

function function_9566ff59d4afcce6(ref) {
  index = getquesttableindex(ref);
  players = function_85e5094486ad4b57();

  foreach(player in players) {
    player setquestindexomnvar(index);
  }
}

function function_3ee820240b414ddb(questindex) {
  players = function_85e5094486ad4b57();

  foreach(player in players) {
    player setquestindexomnvar(questindex);
  }
}

function setquestindexomnvar(questindex) {
  self setclientomnvar("ui_br_objective_index", questindex);
}

function function_365b0b3e0a4c5743(team, tier, squadindex) {
  players = function_85e5094486ad4b57(team, squadindex);

  foreach(player in players) {
    player setquestrewardtieromnvar(tier);
  }

  var_caa5e459cef21260 = tier + 1;

  if(var_caa5e459cef21260 > 1) {
    displaysplashtoplayers(players, "br_multi_contract_tier_" + var_caa5e459cef21260);
  }
}

function setquestrewardtieromnvar(tier) {
  self setclientomnvar("ui_br_objective_reward_tier", tier);
}

function function_173bf8dac654a1e1(targetplayer, threatlevel) {
  if(isDefined(targetplayer) && self.aq_targethudenabled) {
    entitynumber = targetplayer getentitynumber();
  } else {
    entitynumber = -1;
  }

  entitynumber += 1;
  value = threatlevel << 8 | entitynumber;
  self setclientomnvar("ui_br_assassination_target", value);
}

function function_4f491042394a6a2f() {
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(!level.contractmanager.var_a53b51ae8a01a37b || isbot(player)) {
    return;
  }

  flags::gameflagwait("infil_animatic_complete");

  while(level.contractmanager.activetablets.size > 0) {
    player waittill(#"hash_4c899cfd503a471b", notification, var_f1fbdfbc829c686d);

    if(notification != "custom_loot_card_update") {
      continue;
    }

    assert(isDefined(var_f1fbdfbc829c686d));

    if(!var_f1fbdfbc829c686d || !player::isreallyalive(player)) {
      continue;
    }

    closestphone = function_47c86977a18df38b(level.contractmanager.activetablets, player.origin, 400);

    if(isDefined(closestphone)) {
      if(utility::issharedfuncdefined(#"gametype", #"setclosebycontractstatusomnvar")) {
        utility::callsharedfunc(#"gametype", #"setclosebycontractstatusomnvar", player, closestphone.task);
      }

      if(player.canhackcontracts) {
        namespace_4b457d8a1589d3af::function_fb301c73f666fe9c(closestphone, player);
      }
    }
  }
}

function private function_a360fe748c75f5e7(mindistancesq) {
  level endon(#"game_ended");
  level waittill(#"hash_c5b02a04adb4ecce");

  foreach(phone in level.contractmanager.activetablets) {
    if(!isDefined(phone)) {
      continue;
    }

    foreach(otherphone in level.contractmanager.activetablets) {
      if(!isDefined(otherphone)) {
        continue;
      }

      if(phone == otherphone) {
        continue;
      }

      if(distancesquared(phone.origin, otherphone.origin) <= mindistancesq) {
        println("<dev string:x38d>");
      }
    }
  }
}

function function_2550892140fff0c1(params) {
  player = self;
  oldteam = params.oldteam;
  newteam = params.newteam;

  foreach(task in level.contractmanager.currenttasks) {
    if(task.type.ref == "assassination") {
      if(task.targetplayer == player) {
        if(isDefined(task.type.funcs["onTargetAssimilated"])) {
          task[[task.type.funcs["onTargetAssimilated"]]](player, oldteam, newteam);
        }

        continue;
      }

      if(task.targetplayer.team == oldteam) {
        if(isDefined(task.type.funcs["onTargetTeamTearDown"])) {
          task[[task.type.funcs["onTargetTeamTearDown"]]](player, oldteam, newteam);
        }

        continue;
      }

      if(task.targetplayer.team == newteam) {
        if(isDefined(task.type.funcs["onTargetTeamAssimilated"])) {
          task[[task.type.funcs["onTargetTeamAssimilated"]]](player, oldteam, newteam);
        }
      }
    }
  }

  if(isDefined(level.contractmanager.var_ec04bf3a584cbd90[oldteam])) {
    if(isDefined(level.contractmanager.var_ec04bf3a584cbd90[oldteam].type.funcs["onPlayerTearDown"])) {
      foreach(task in level.contractmanager.currenttasks) {
        if(level.contractmanager.var_ec04bf3a584cbd90[oldteam].team == task.team) {
          task[[task.type.funcs["onPlayerTearDown"]]](player, oldteam, newteam);
        }
      }
    }
  }

  if(isDefined(level.contractmanager.var_ec04bf3a584cbd90[newteam])) {
    if(isDefined(level.contractmanager.var_ec04bf3a584cbd90[newteam].type.funcs["onPlayerAssimilated"])) {
      foreach(task in level.contractmanager.currenttasks) {
        if(level.contractmanager.var_ec04bf3a584cbd90[newteam].team == task.team) {
          task thread function_7f4bf78cb09b0426(player, oldteam, newteam);
        }
      }
    }
  }

  br_circle_peek::function_a70e58c72b536c47(oldteam, newteam);
}

function function_7f4bf78cb09b0426(player, oldteam, newteam) {
  level endon(#"game_ended");
  self endon(#"hash_b34b1493e2094a8f");
  waitframe();
  self[[self.type.funcs["onPlayerAssimilated"]]](player, oldteam, newteam);
}

function function_a0e70de0d9b56fb0(newtablet, lootref) {
  if(!isDefined(level.contractmanager.contractdata)) {
    return;
  }

  foreach(data in level.contractmanager.contractdata) {
    if(data.lootref == lootref) {
      newtablet tabletinit(data);
      break;
    }
  }
}

function private debuginit() {
  devgui::function_9082edeb5db93280("<dev string:x42c>");
  devgui::add_devgui_command("<dev string:x43a>", "<dev string:x443>");
  devgui::add_devgui_command("<dev string:x463>", "<dev string:x46e>");
  devgui::add_devgui_command("<dev string:x494>", "<dev string:x4a5>");
  devgui::add_devgui_command("<dev string:x4c9>", "<dev string:x4d6>");

  foreach(data in level.contractmanager.contractdata) {
    ref = data.ref;
    devgui::add_devgui_command("<dev string:x4f7>" + ref, "<dev string:x4fe>" + ref + "<dev string:x51b>");
    devgui::add_devgui_command("<dev string:x51e>" + ref, "<dev string:x52a>" + ref + "<dev string:x51b>");
    devgui::add_devgui_command("<dev string:x547>" + ref, "<dev string:x556>" + ref + "<dev string:x51b>");
    devgui::add_devgui_command("<dev string:x57b>" + ref, "<dev string:x587>" + ref + "<dev string:x51b>");
  }

  devgui::function_77df7fe7dd273e10();
}

function function_9313ac7c59ca74de() {
  level endon(#"game_ended");

  while(!isDefined(level.players[0])) {
    waitframe();
  }

  idx = level.players[0] function_6b738bc71eb53bd4();

  while(true) {
    foreach(data in level.contractmanager.contractdata) {
      ref = data.ref;
      dvar = hashcat(@ "hash_1fbd753c98c4b8b4", ref);

      if(getdvarint(dvar, 0)) {
        setDvar(dvar, 0);

        foreach(tablet in level.contractmanager.activetablets) {
          if(tablet.type == data.lootref) {
            level.players[0] function_9490728b1fe4323(tablet);
            break;
          }
        }
      }

      dvar = @ "hash_79cdeeba217bc3d8";

      if(getdvarint(dvar, 0)) {
        setDvar(dvar, 0);
        task = level.contractmanager.var_ec04bf3a584cbd90[idx];
        task endcontract(1);
      }

      dvar = @ "hash_99194b03dd977e5";

      if(getdvarint(dvar, 0)) {
        setDvar(dvar, 0);
        task = level.contractmanager.var_ec04bf3a584cbd90[idx];
        task endcontract(undefined);
      }

      dvar = hashcat(@ "hash_8f2895efe9ecd943", ref);

      if(getdvarint(dvar, 0)) {
        setDvar(dvar, 0);
        tablet = spawnscriptable(data.lootref, level.players[0].origin);
        pickups::registerscriptableinstance(tablet);
        tablet tabletinit(data);
        tablet tabletshow();
        function_fffb65b0e4bd2b69(tablet);
      }

      dvar = hashcat(@ "hash_511c5d962c539aa8", ref);

      if(getdvarint(dvar, 0)) {
        setDvar(dvar, 0);

        if(level.contractmanager.var_b073c6c9822b3544) {
          foreach(team, squadarray in level.squaddata) {
            foreach(squadindex, squad in squadarray) {
              players = teams::getsquadmates(team, squadindex, 1);

              if(players.size > 0 && players[0].sessionsquadid != level.players[0].sessionsquadid) {
                function_e1384ed619bd6d5c(players[0], ref);
              }
            }
          }
        } else {
          foreach(teamdata in level.teamdata) {
            if(teamdata["<dev string:x5ab>"].size > 0) {
              if(teamdata["<dev string:x5ab>"][0].team != level.players[0].team) {
                function_e1384ed619bd6d5c(teamdata["<dev string:x5ab>"][0], ref);
              }
            }
          }
        }
      }

      dvar = hashcat(@ "hash_7b9d7f89b65a3054", ref);

      if(getdvarint(dvar, 0)) {
        setDvar(dvar, 0);

        if(level.contractmanager.var_b073c6c9822b3544) {
          foreach(team, squadarray in level.squaddata) {
            foreach(squadindex, squad in squadarray) {
              players = teams::getsquadmates(team, squadindex, 1);

              if(isDefined(level.contractmanager.var_ec04bf3a584cbd90[players[0].sessionsquadid])) {
                continue;
              }

              if(players.size > 0 && players[0].sessionsquadid != level.players[0].sessionsquadid) {
                function_e1384ed619bd6d5c(players[0], ref);
                break;
              }
            }
          }

          continue;
        }

        foreach(teamdata in level.teamdata) {
          if(teamdata["<dev string:x5ab>"].size > 0) {
            if(isDefined(level.contractmanager.var_ec04bf3a584cbd90[teamdata["<dev string:x5ab>"][0].team])) {
              continue;
            }

            if(teamdata["<dev string:x5ab>"][0].team != level.players[0].team) {
              function_e1384ed619bd6d5c(teamdata["<dev string:x5ab>"][0], ref);
              break;
            }
          }
        }
      }
    }

    var_66d9efe1edd7b4f7 = getdvarint(@ "hash_86d0a6d671419333", 0);

    if(var_66d9efe1edd7b4f7 > 0) {
      setDvar(@ "hash_86d0a6d671419333", 0);
      var_66d9efe1edd7b4f7 = min(var_66d9efe1edd7b4f7, level.contractmanager.activetablets.size);

      foreach(tablet in level.contractmanager.activetablets) {
        tablet tablethide();
        oncontracttablethide(tablet);
        var_66d9efe1edd7b4f7 -= 1;

        if(var_66d9efe1edd7b4f7 <= 0) {
          break;
        }
      }
    }

    wait 0.5;
  }
}

function function_bdbdeb959248f26e(params) {
  item = params.item;
  itembundle = params.itembundle;

  if(isDefined(item) && isDefined(itembundle) && flags::gameflag("<dev string:x5b8>")) {
    if(itembundle.lootitemtype == % "hash_738d248ec973b8d2") {
      foreach(data in level.contractmanager.contractdata) {
        if(item.type == data.lootref) {
          item.keepinmap = 1;
          item tabletinit(data);
          break;
        }
      }
    }
  }
}

function function_e1384ed619bd6d5c(player, contractref) {
  if(!(isDefined(player.team) && isDefined(level.contractmanager.contractdata) && isDefined(level.contractmanager.var_ab95e990a9975df8[contractref]))) {
    return;
  }

  newtablet = undefined;

  foreach(data in level.contractmanager.contractdata) {
    ref = data.ref;

    if(ref == contractref) {
      newtablet = spawnscriptable(data.lootref, (0, 0, 0), (0, 0, 0));
      pickups::registerscriptableinstance(newtablet);
      newtablet tabletinit(data);
      function_fffb65b0e4bd2b69(newtablet);
      break;
    }
  }

  if(!isDefined(newtablet)) {
    return;
  }

  newtablet.task function_3d62ad47bb990e95(player);
  newtablet.task[[level.contractmanager.var_ab95e990a9975df8[contractref].funcs["<dev string:x5c6>"]]]();
}

function function_42827c79f1968770(player, defaultfilter) {
  filter = undefined;

  if(utility::issharedfuncdefined(#"gametype", #"getcontractmanagerfilter")) {
    filter = utility::callsharedfunc(#"gametype", #"getcontractmanagerfilter", player);
  }

  if(!isDefined(filter)) {
    filter = defaultfilter;
  }

  return filter;
}

function filtercondition_isdead(player) {
  if(!isalive(player)) {
    return false;
  }

  return true;
}

function filtercondition_ingulag(player) {
  if(player br_public::isplayerinorgoingtogulag()) {
    return false;
  }

  return true;
}

function filtercondition_iseliminated(player) {
  if(player.br_iseliminated) {
    return false;
  }

  return true;
}

function function_5080bebe8ff42294(team, squadindex) {
  validplayers = [];
  players = function_85e5094486ad4b57(team, squadindex);

  foreach(player in players) {
    if(!player br_public::isplayerinorgoingtogulag() && player::isreallyalive(player)) {
      validplayers[validplayers.size] = player;
    }
  }

  return validplayers;
}

function function_52c4002a1b5a9030(team, squadindex) {
  var_8c2d118ee9374c1f = getdvarint(@ "hash_9d25d6735879edd5", 1);
  var_a100c4dd0c4f7657 = getdvarint(@ "hash_896b3c10c7a229fa", 1);
  var_9250f7d5b7c39ee7 = getdvarint(@ "hash_6d95fadfacaba24f", 60);

  if(isDefined(squadindex) && !squads::function_eee6396d37a87f96(team, squadindex, "currentContractCancels")) {
    squads::function_9f63a83550fcfd48(team, squadindex, "currentContractCancels", 0);
  } else if(!isDefined(level.teamdata[team]["currentContractCancels"])) {
    level.teamdata[team]["currentContractCancels"] = 0;
  }

  if(var_8c2d118ee9374c1f > 0) {
    var_22f5ad7829f47eb6 = isDefined(squadindex) ? squads::getsquaddata(team, squadindex, "currentContractCancels") : level.teamdata[team]["currentContractCancels"];

    if(var_22f5ad7829f47eb6 == var_8c2d118ee9374c1f - 1 && var_a100c4dd0c4f7657) {
      function_35cbe034f1956abd(team, squadindex, var_9250f7d5b7c39ee7);
      function_ba382e3b3fda76f7(team, squadindex);
      return true;
    } else if(var_22f5ad7829f47eb6 >= var_8c2d118ee9374c1f) {
      if(var_a100c4dd0c4f7657) {
        if(gettime() < function_4dc9b019602597e9(team, squadindex)) {
          self.var_e702f7ee6139a98d = [];
          playersonteam = function_5080bebe8ff42294(team, squadindex);

          foreach(player in playersonteam) {
            var_f53364666834da49 = (function_4dc9b019602597e9(team, squadindex) - gettime()) / 1000;
            var_f53364666834da49 = int(max(0, ceil(var_f53364666834da49)));
            player hud_message::showerrormessage(level.contractmanager.var_4ed75045012f35a, var_f53364666834da49);
          }

          return false;
        }

        function_35cbe034f1956abd(team, squadindex, var_9250f7d5b7c39ee7);
        function_ba382e3b3fda76f7(team, squadindex);
        return true;
      } else {
        self.var_e702f7ee6139a98d = [];
        playersonteam = function_5080bebe8ff42294(team, squadindex);

        foreach(player in playersonteam) {
          player hud_message::showerrormessage(level.contractmanager.cancelmessage);
        }

        return false;
      }
    }
  }

  function_ba382e3b3fda76f7(team, squadindex);
  return true;
}

function function_35cbe034f1956abd(team, squadindex, var_9250f7d5b7c39ee7) {
  if(isDefined(squadindex)) {
    squads::function_9f63a83550fcfd48(team, squadindex, "cancelDelayTime", gettime() + var_9250f7d5b7c39ee7 * 1000);
    return;
  }

  level.teamdata[team]["cancelDelayTime"] = gettime() + var_9250f7d5b7c39ee7 * 1000;
}

function function_4dc9b019602597e9(team, squadindex) {
  if(isDefined(squadindex)) {
    return squads::getsquaddata(team, squadindex, "cancelDelayTime");
  }

  return level.teamdata[team]["cancelDelayTime"];
}

function function_ba382e3b3fda76f7(team, squadindex, amount = 1) {
  if(isDefined(squadindex)) {
    current = squads::getsquaddata(team, squadindex, "currentContractCancels");
    squads::function_9f63a83550fcfd48(team, squadindex, "currentContractCancels", current + amount);
    return;
  }

  level.teamdata[team]["currentContractCancels"] = level.teamdata[team]["currentContractCancels"] + amount;
}

function function_ceff83833201750e(team) {
  if(isDefined(self.type.funcs["onCancel"])) {
    self thread[[self.type.funcs["onCancel"]]](team);
  }
}

function function_efc317b649761d32(team, squadindex) {
  if(!isDefined(self.var_e702f7ee6139a98d)) {
    self.var_e702f7ee6139a98d = [];
    return 0;
  }

  numplayers = 0;
  playersonteam = function_5080bebe8ff42294(team, squadindex);

  foreach(player in playersonteam) {
    if(arraycontains(self.var_e702f7ee6139a98d, player)) {
      numplayers++;
    }
  }

  return numplayers;
}

function function_90dd4fd8f842fdb(team, squadindex) {
  if(!isDefined(self.var_e702f7ee6139a98d)) {
    self.var_e702f7ee6139a98d = [];
    return false;
  }

  playersonteam = function_5080bebe8ff42294(team, squadindex);

  if(function_efc317b649761d32(team, squadindex) == playersonteam.size && function_52c4002a1b5a9030(team, squadindex)) {
    function_d2646c7b2b23ae4b("mission_cancel_complete", team, squadindex, 1);
    function_ceff83833201750e(team);

    foreach(player in playersonteam) {
      player setclientomnvar("ui_br_contract_cancellation_state", 0);
    }

    thread function_5c7e547ccc13711b("br_contract_cancelled_" + self.type.ref);

    if(isDefined(squadindex)) {
      level thread br_public::function_d37b11df5bdfb45b("mission_gen_fail", team, squadindex, 1, 2);
    } else {
      level thread br_public::brleaderdialogteam("mission_gen_fail", team, 1, 2);
    }

    return true;
  }

  return false;
}

function function_121d761f81c5a69c() {
  idx = function_6b738bc71eb53bd4();

  if(function_9cb0572c407b9880(idx)) {
    contract = function_28779161e0912456(idx);

    if(!isDefined(contract)) {
      assertmsg("<dev string:x5d5>");
      return;
    }

    if(!isDefined(contract.type.funcs["onCancel"])) {
      assertmsg("<dev string:x61f>");
      return;
    }

    if(!isDefined(contract.var_e702f7ee6139a98d)) {
      contract.var_e702f7ee6139a98d = [];
    }

    squadindex = level.contractmanager.var_b073c6c9822b3544 ? self.sessionsquadid : undefined;

    if(arraycontains(contract.var_e702f7ee6139a98d, self)) {
      contract function_90dd4fd8f842fdb(self.team, squadindex);
      return;
    }

    contract.var_e702f7ee6139a98d[contract.var_e702f7ee6139a98d.size] = self;

    if(!contract function_90dd4fd8f842fdb(self.team, squadindex)) {
      friendlyplayers = function_5080bebe8ff42294(self.team, squadindex);
      overlord::playevent("mission_cancel_request", arrayremove(friendlyplayers, contract.var_e702f7ee6139a98d));
      var_196ba86d7faa9e2b = contract function_efc317b649761d32(self.team, squadindex);
      totalplayers = friendlyplayers.size;
      combineddata = var_196ba86d7faa9e2b | totalplayers << 3;

      foreach(player in friendlyplayers) {
        player setclientomnvar("ui_br_contract_cancellation_state", combineddata);
      }

      if(contract.var_e702f7ee6139a98d.size > 0) {
        foreach(player in friendlyplayers) {
          if(!arraycontains(contract.var_e702f7ee6139a98d, player)) {
            displayplayersplash(player, "br_" + contract.type.ref + "_quest_pending");
          }
        }
      }
    }
  }
}

function function_53cdbd5f48a66a5a() {
  idx = function_6b738bc71eb53bd4();

  if(function_9cb0572c407b9880(idx)) {
    contract = function_28779161e0912456(idx);
    squadindex = level.contractmanager.var_b073c6c9822b3544 ? self.sessionsquadid : undefined;
    friendlyplayers = function_5080bebe8ff42294(self.team, squadindex);

    if(!isDefined(contract)) {
      assertmsg("<dev string:x5d5>");
      return;
    }

    if(!isDefined(contract.var_e702f7ee6139a98d)) {
      return;
    }

    if(arraycontains(contract.var_e702f7ee6139a98d, self)) {
      if(br_public::isplayerinorgoingtogulag() || !player::isreallyalive(self)) {
        contract.var_e702f7ee6139a98d = arrayremove(contract.var_e702f7ee6139a98d, self);
      }
    }

    if(!contract function_90dd4fd8f842fdb(self.team, squadindex)) {
      overlord::playevent("mission_cancel_request", arrayremove(friendlyplayers, contract.var_e702f7ee6139a98d));
      var_196ba86d7faa9e2b = contract function_efc317b649761d32(self.team, squadindex);
      totalplayers = friendlyplayers.size;
      combineddata = var_196ba86d7faa9e2b | totalplayers << 3;

      foreach(player in friendlyplayers) {
        player setclientomnvar("ui_br_contract_cancellation_state", combineddata);
      }
    }
  }
}

function function_dbddd582addf522c(notification, value) {
  if(isDefined(notification)) {
    switch (notification) {
      case #"hash_9fd64c8b171158f":
        function_121d761f81c5a69c();
        break;
    }
  }
}

function function_d0e283b300baf433(tabletorigin) {
  isunderwater = 0;
  waterheightz = getwaterheightatlocation(tabletorigin);

  if(isDefined(waterheightz)) {
    diffz = tabletorigin[2] - waterheightz;
    isunderwater = diffz < 0;
  }

  return isunderwater;
}

function function_ef612fee431a6a0a(instance) {
  if(common_item::items_isenabled()) {
    return common_item::function_f107d23d5275a951(instance.type, "activitystarter");
  }

  return 0;
}

function function_2159ab6c273022cc(origin, mindistsq, maxdistsq, checkcircles, var_bbcc58bab9cf8264) {
  allpoints = getunusedlootcachepoints();
  selectedpoint = undefined;
  backuppoints = [];
  circlecenter = br_circle::getnextsafecircleorigin();
  circleradius = br_circle::getnextsafecircleradius();

  foreach(point in allpoints) {
    if(function_d0e283b300baf433(point.origin)) {
      continue;
    }

    if(ai_fortress::function_f96df72675d7e8c6(point.origin)) {
      continue;
    }

    if(br_scavenger_quest::function_9e34ff6f77321bef(point.origin)) {
      continue;
    }

    if(br_bunker_utility::function_5f3fda39a064e862(point.origin)) {
      continue;
    }

    if(locksandkeys::function_9894956c856a7904(point.origin)) {
      continue;
    }

    if(checkcircles && isDefined(circlecenter) && isDefined(circleradius)) {
      if(distance2dsquared(circlecenter, point.origin) > circleradius * circleradius) {
        continue;
      }
    }

    if(var_bbcc58bab9cf8264) {
      backuppoints[backuppoints.size] = point;
    }

    dist = distance2dsquared(origin, point.origin);

    if(dist > mindistsq && dist < maxdistsq) {
      selectedpoint = point;
      break;
    }
  }

  if(!isDefined(selectedpoint)) {
    if(backuppoints.size > 0) {
      selectedpoint = backuppoints[randomint(backuppoints.size)];
    } else {
      selectedpoint = allpoints[randomint(allpoints.size)];
    }
  }

  return selectedpoint;
}