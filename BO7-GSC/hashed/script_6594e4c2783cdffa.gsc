/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6594e4c2783cdffa.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_208a12cbcccbfa63;
#using script_22bf2244ec619ed7;
#using script_26633cc19c31f1db;
#using scripts\mp\interaction.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\br\gametypes\br_map_quest.gsc;
#using script_3c8ea7f78632414c;
#using scripts\mp\br\gametypes\br_bunker_utility.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\br\gametypes\br_keypad_util.gsc;
#using scripts\mp\br\gametypes\br_deployable_kiosk.gsc;
#using script_df8c162c8d4de02;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\flags;
#using scripts\mp\loot\common_item;

#namespace namespace_393fd1c2b46fd5a5;

function private autoexec __init__system__() {
  system::register(#"br_interact_sidequest", [#"br_map_quest", #"hash_60ba902b1d647a74"], &pre_main, &post_main);
}

function private pre_main() {
  level.var_d183bb82535202af = [];
  function_d6ec1821cce7b0a2();
}

function private post_main() {
  function_be42f4c9916fca3c();
  scriptable::scriptable_addusedcallbackbypart("interact_sidequest_keypad", &keypadscriptableused);
}

function function_be42f4c9916fca3c() {
  foreach(sidequest in level.var_d183bb82535202af) {
    if(!level.br_map_quest.enabled) {
      level.br_map_quest.quests[sidequest.name].is_enabled = 0;
    }

    isenabled = level.br_map_quest.quests[sidequest.name].is_enabled;

    if(!isenabled) {
      level.br_map_quest.quests[sidequest.name] function_1677d23360456063();
    }
  }
}

function function_d6ec1821cce7b0a2() {
  mapinfo = getactivemapinfobundle();

  if(!isDefined(mapinfo)) {
    return;
  }

  if(!isDefined(mapinfo.var_d183bb82535202af)) {
    return;
  }

  var_1e9f007d452369d9 = getscriptbundle(mapinfo.var_d183bb82535202af);

  foreach(sidequestbundle in var_1e9f007d452369d9.sidequestlist) {
    if(isDefined(sidequestbundle.sidequest)) {
      sidequest = getscriptbundle(sidequestbundle.sidequest);
      function_897db2c71c8592ca(sidequest);
      level.var_d183bb82535202af[level.var_d183bb82535202af.size] = sidequest;

      level thread function_a0a4bc0df00e209c(sidequest.name);
    }
  }
}

function function_897db2c71c8592ca(sidequest) {
  quest = {
    #interactsidequest: sidequest, #var_a5353bec6759e310: &function_a5353bec6759e310, #on_infil: &on_infil, #on_init: &on_init, #name: sidequest.name
  };
  quest.interactsidequest.var_993b47761b841edd = [];
  br_map_quest::register(quest);
  level.br_map_quest.quests[quest.name].is_enabled = isDefined(sidequest.var_bfe8477b4e7f47d) ? !sidequest.var_bfe8477b4e7f47d : level.br_map_quest.quests[quest.name].is_enabled;
}

function on_init() {
  self.interactsidequest thread utility::callsharedfunc(#"interact_sidequest", getxhash(self.interactsidequest.name + "_on_init"));
  function_1677d23360456063();
}

function on_infil() {
  self.interactsidequest thread utility::callsharedfunc(#"interact_sidequest", getxhash(self.interactsidequest.name + "_on_infil"));
  thread function_dae72d7119d24d4f();
}

function function_a5353bec6759e310() {
  self.interactsidequest thread utility::callsharedfunc(#"interact_sidequest", getxhash(self.interactsidequest.name + "_on_disabled"));
}

function function_1677d23360456063() {
  self.interactsidequest function_b23d4a24a5e9fe60();
  self.interactsidequest function_626ab4a41b25a440();

  if(self.interactsidequest.lockeddoor.var_d2472b8f65b52d3 && isDefined(self.interactsidequest.doorlocation)) {
    foreach(doorlocation in self.interactsidequest.doorlocation) {
      thread lockdoor(doorlocation);
    }
  }

  if(self.interactsidequest.killtrigger.var_367ff2bebb56c87f && isDefined(self.interactsidequest.killtrigger.var_d70bfd44c5336c03)) {
    self.interactsidequest thread function_ed4d3020827ad3c5(self.interactsidequest.killtrigger.var_d70bfd44c5336c03);
  }

  if(!level.br_map_quest.quests[self.name].is_enabled) {
    thread function_8d59e3b44d83ba5e();
  }
}

function function_dae72d7119d24d4f() {
  if(isDefined(self.interactsidequest.flag)) {
    utility::flag_wait(self.interactsidequest.flag);
  }

  foreach(interactlocation in self.interactsidequest.interactlocations) {
    if(self.interactsidequest.keypad.usekeypad) {
      keypad = spawnscriptable("interact_sidequest_keypad_scriptable", interactlocation.origin, interactlocation.angles);
      keypad.successfunction = &keypad_success;
      keypad.code["string"] = self.interactsidequest.keypad.var_4a95d141872d1587;
      keypad.quest = self.interactsidequest;
      keypad.script_codelength = int(self.interactsidequest.keypad.var_671f89c114619447);

      if(!isDefined(self.interactsidequest.keypads)) {
        self.interactsidequest.keypads = [];
      }

      self.interactsidequest.keypads[self.interactsidequest.keypads.size] = keypad;
      continue;
    }

    scriptable = spawnscriptable(self.interactsidequest.var_80fd27cf385932eb ?? "interact_sidequest_scriptable", interactlocation.origin, interactlocation.angles);
    scriptable.interact = interaction::function_2558ae94964fd952(scriptable, &interactused, undefined, undefined, &interacthintstring);
    scriptable.interact.quest = self.interactsidequest;
    scriptable.interact.var_746b2f5b32febd08 = "sidequest_" + self.name;

    if(!isDefined(self.interactsidequest.interactscriptables)) {
      self.interactsidequest.interactscriptables = [];
    }

    self.interactsidequest.interactscriptables[self.interactsidequest.interactscriptables.size] = scriptable;
  }

  if(isDefined(self.interactsidequest.keyitem.consumableitem) && self.interactsidequest.keyitem.spawnitem) {
    self.interactsidequest.var_1a984eaf526e8054 = function_753e7ebd1e5ac65b(self.interactsidequest.keyitem.consumableitem, self.interactsidequest.var_ef25fd93a8c6e38d.origin, self.interactsidequest.var_ef25fd93a8c6e38d.angles);
  }

  flags::gameflaginit(self.name + "_interactScriptables_spawned", 1);
}

function function_b23d4a24a5e9fe60() {
  if(isDefined(self.interacttarget)) {
    interactlocations = utility::getStructArray(self.interacttarget);

    if(isDefined(interactlocations)) {
      self.interactlocations = [];

      foreach(interactlocation in interactlocations) {
        newlocation = spawnStruct();
        newlocation.origin = interactlocation.origin;
        newlocation.angles = interactlocation.angles;
        self.interactlocations[self.interactlocations.size] = newlocation;
      }
    }
  }

  if(self.interactlocations.size == 0) {
    self.interactlocations = utility::callsharedfunc(#"interact_sidequest", getxhash(self.name + "_getInteractPositions"));
  }

  if(self.var_6709de2d21f87343) {
    if(self.var_1e8f4bdd84ea4b34 == self.var_d36032a6687352f6) {
      amount = self.var_1e8f4bdd84ea4b34;
    } else {
      amount = randomintrange(self.var_1e8f4bdd84ea4b34, self.var_d36032a6687352f6 + 1);
    }

    self.interactlocations = arrayrandomize(self.interactlocations);
    self.interactlocations = utility::array_slice(self.interactlocations, 0, amount);
  }

  if(isDefined(self.lootstruct)) {
    foreach(lootstruct in self.lootstruct) {
      if(isDefined(lootstruct.var_c98547865c07f50d)) {
        var_da342b4c9118421f = utility::getStruct(lootstruct.var_c98547865c07f50d);

        if(isDefined(var_da342b4c9118421f)) {
          lootstruct.var_da342b4c9118421f = spawnStruct();
          lootstruct.var_da342b4c9118421f.origin = var_da342b4c9118421f.origin;
          lootstruct.var_da342b4c9118421f.angles = var_da342b4c9118421f.angles;
        }
      }

      if(isDefined(lootstruct.var_3c7086f448fabffa)) {
        var_2c6e29223118330a = utility::getStruct(lootstruct.var_3c7086f448fabffa);

        if(isDefined(var_2c6e29223118330a)) {
          lootstruct.var_2c6e29223118330a = spawnStruct();
          lootstruct.var_2c6e29223118330a.origin = var_2c6e29223118330a.origin;
          lootstruct.var_2c6e29223118330a.angles = var_2c6e29223118330a.angles;
        }
      }
    }
  }

  if(isDefined(self.keyitem.keytargets)) {
    randomlocation = utility::array_random(self.keyitem.keytargets);
    var_ef25fd93a8c6e38d = utility::getStruct(randomlocation.location);

    if(isDefined(var_ef25fd93a8c6e38d)) {
      self.var_ef25fd93a8c6e38d = spawnStruct();
      self.var_ef25fd93a8c6e38d.origin = var_ef25fd93a8c6e38d.origin;
      self.var_ef25fd93a8c6e38d.angles = var_ef25fd93a8c6e38d.angles;
    }
  }

  if(isDefined(self.lockeddoor.doortargetname)) {
    doorlocations = utility::getStructArray(self.lockeddoor.doortargetname);

    if(isDefined(doorlocations)) {
      self.doorlocation = [];

      foreach(doorlocation in doorlocations) {
        newlocation = spawnStruct();
        newlocation.origin = doorlocation.origin;
        newlocation.angles = doorlocation.angles;
        self.doorlocation[self.doorlocation.size] = newlocation;
      }
    }
  }
}

function function_8bea705ff109b3e3() {}

function function_626ab4a41b25a440() {
  foreach(lootstruct in self.lootstruct) {
    if(lootstruct.var_4aba222d563838fd == "airdrop") {
      foreach(var_6415fe4cf8da2777 in lootstruct.var_65e17c76f2186ef6) {
        if(!namespace_9f3964457e09acb7::function_fa19528c206bd43(var_6415fe4cf8da2777.airdrop)) {
          if(var_6415fe4cf8da2777.var_7bdf102b0db91211) {
            level thread br_deployable_kiosk::function_1cc0e3b19bbe480c(var_6415fe4cf8da2777.airdrop);
            continue;
          }

          namespace_9f3964457e09acb7::function_d95b296cb7d6b294(var_6415fe4cf8da2777.airdrop);
        }
      }
    }
  }
}

function function_b5c048d9c5e0e3b7(player) {
  if(!isDefined(self.lootstruct)) {
    return;
  }

  foreach(lootstruct in self.lootstruct) {
    if(lootstruct.itemspawnlist && lootstruct.var_74030fcf087ad767) {
      assertmsg("<dev string:x24>");
      continue;
    }

    if(lootstruct.var_4aba222d563838fd == "airdrop") {
      function_d0da89aba1a75b8e(lootstruct);
      continue;
    } else if(lootstruct.var_4aba222d563838fd == "at_pos") {
      spawnoptions = common_item::function_bc5ff2958b71a708(lootstruct.var_2c6e29223118330a.origin, lootstruct.var_2c6e29223118330a.angles);
    } else if(lootstruct.var_4aba222d563838fd == "to_pos_from_pos") {
      spawnoptions = common_item::function_f5dfaa3bbdf99a33(lootstruct.var_2c6e29223118330a.origin, lootstruct.var_da342b4c9118421f.origin, lootstruct.var_2c6e29223118330a.angles);
    } else {
      spawnoptions = common_item::function_65c7b093a7001815(lootstruct.var_da342b4c9118421f.origin, lootstruct.var_da342b4c9118421f.angles);
    }

    thread function_c0f00c1b27c12a35(lootstruct, spawnoptions, player);
  }
}

function function_c0f00c1b27c12a35(lootstruct, spawnoptions, player) {
  level endon(#"game_ended");
  self endon(#"hash_46a2d474e4b820fb");
  spawnlistname = function_bcaa27f2008ecfa4(lootstruct);
  var_cea27f7621c1e637 = lootstruct.var_cea27f7621c1e637 ?? 1;

  if(lootstruct.var_5f8fce9f698af946) {
    multiplier = game_utility::function_f24780eadd3fb772();
    var_cea27f7621c1e637 *= multiplier;
  }

  if(lootstruct.var_16f2af8fba4e478b) {
    teamcount = teams::getteamdata(player.team, "teamCount");
    lootstruct.lootquantity += teamcount;
  }

  var_1ee5b24d57cb5fb8 = lootstruct.var_8e487ce9f9d67ca8 ?? 0;
  var_a5c0a5382b2ad0cc = lootstruct.var_9ef58196fedeb5e ?? 0;
  wait var_1ee5b24d57cb5fb8;

  for(i = 0; i < var_cea27f7621c1e637; i++) {
    common_item::function_38cde6a6acb68ea6(spawnlistname, lootstruct.lootquantity, spawnoptions);
    wait var_a5c0a5382b2ad0cc;
  }
}

function function_bcaa27f2008ecfa4(lootstruct) {
  if(lootstruct.var_74030fcf087ad767) {
    spawnlist = common_cache::function_73fc13f2febd3a2(lootstruct.var_74030fcf087ad767);
    return spawnlist.spawnlistname;
  }

  return lootstruct.itemspawnlist;
}

function function_d0da89aba1a75b8e(lootstruct) {
  var_13ae67772953fa98 = function_a04dc883bff479c8(self, lootstruct);

  foreach(airdrop in lootstruct.var_65e17c76f2186ef6) {
    level thread function_ab944d711279b449(var_13ae67772953fa98, airdrop);
  }
}

function private function_233b3f80fd218b8f(var_6415fe4cf8da2777) {
  offset = var_6415fe4cf8da2777.offset;

  if(!isDefined(offset)) {
    return (0, 0, 0);
  }

  return utility::function_b73ecb08dfaa1bc5(offset);
}

function private function_a04dc883bff479c8(quest, lootstruct) {
  var_7237854e3be197ca = lootstruct.var_2c6e29223118330a.origin;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  callbackname = getxhash(quest.name + "_getAirdropBaseOrigin");
  var_649831f8dabc3923 = quest utility::callsharedfunc(#"interact_sidequest", callbackname, lootstruct);
  return var_649831f8dabc3923 ?? (0, 0, 0);
}

function function_ab944d711279b449(var_13ae67772953fa98, var_6415fe4cf8da2777) {
  level endon(#"game_ended");
  wait var_6415fe4cf8da2777.delay;
  dropoffset = function_233b3f80fd218b8f(var_6415fe4cf8da2777);
  overridestruct = {
    #droporigin: var_13ae67772953fa98 + dropoffset
  };
  thread namespace_9f3964457e09acb7::function_879c6e5ae52233df(var_6415fe4cf8da2777.airdrop, undefined, undefined, overridestruct);
}

function function_ca9b30633cbb6920() {}

function function_753e7ebd1e5ac65b(itemname, origin, angles) {
  itembundle = common_item::function_cf68ad18114498b2(itemname);

  if(!isDefined(itembundle)) {
    return;
  }

  keyitem = common_item::function_a87dc047f584d2c7(itembundle, origin, angles, undefined, 1);
  return keyitem;
}

function function_57ed1f26808f7c63() {}

function private keypad_success(instance) {
  instance.quest sidequestcompleted(self, instance);

  foreach(keypad in instance.quest.keypads) {
    keypad setscriptablepartstate("interact_sidequest_keypad", "off");
  }
}

function private keypadscriptableused(instance, part, state, player, bautouse, usestring) {
  level thread _keypadscriptableused(instance, part, state, player, bautouse);
}

function private _keypadscriptableused(instance, part, state, player, bautouse) {
  assert(part == "<dev string:x64>");
  instance setscriptablepartstate(part, "off");
  player br_bunker_utility::keypad_playerinteractwithkeypadloop(instance);

  if(isDefined(player)) {
    player br_keypad_util::playersetkeypadstateindex(0);
  }

  wait 1;

  if(instance.codestatus != 2) {
    instance setscriptablepartstate(part, "on");
  }
}

function private function_8d59e3b44d83ba5e() {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("prematch_fade_done");

  if(self.interactsidequest.keypad.usekeypad) {
    foreach(interactlocation in self.interactsidequest.interactlocations) {
      keypad = spawnscriptable("interact_sidequest_keypad_scriptable", interactlocation.origin, interactlocation.angles);
      keypad setscriptablepartstate("interact_sidequest_keypad", "disabled");
    }
  }
}

function function_903998cc6c35e471() {}

function interactused(player) {
  if(function_cd0dcb8dd3fa6f6f(player)) {
    return;
  }

  var_ab2c9a712291dc9 = isDefined(self.quest.keyitem.consumableitem) || self.quest.keyitem.usemoney;

  if(!function_f0cf2c461270fd6f(player) && var_ab2c9a712291dc9) {
    function_9b26d98313b977ea(player, self.quest.keyitem.var_3bd3ce965dd8232c, self.quest.keyitem.var_2f21232714e2eebc, self.quest.keyitem.var_dc079e1e10efa47f, self.quest.keyitem.var_49a4cf2d60ed83ca);
    return;
  }

  var_90c9dc8924ea5c17 = function_f177d852da235445(player);

  if(!var_90c9dc8924ea5c17) {
    function_9b26d98313b977ea(player, self.quest.var_38678346c1ffcaf, self.quest.var_bf6248982a23cc7f, self.quest.var_231d97912268fb3e, self.quest.var_69baedaa065b351f);
    self setscriptablepartstate("base", "failed");
    thread function_d79025109554c3f0();
    utility::callsharedfunc(#"interact_sidequest", getxhash(self.name + "_on_interact_fail"));
    return;
  }

  function_1dda59684115b981();
  self.quest.var_993b47761b841edd[self.quest.var_993b47761b841edd.size] = player;
  self.quest sidequestcompleted(player, self);
}

function function_cd0dcb8dd3fa6f6f(player) {
  if(arraycontains(self.quest.var_993b47761b841edd, player)) {
    if(isDefined(self.quest.var_51922303d9229f0a)) {
      player[[level.showerrormessagefunc]](self.quest.var_51922303d9229f0a);
    }

    return 1;
  }
}

function function_f0cf2c461270fd6f(player) {
  var_7089410b4e99793d = 0;

  if(isDefined(self.quest.keyitem.consumableitem)) {
    if(player namespace_97c12caa4d416ca0::function_98c2ae3c964a1fbb(self.quest.keyitem.consumableitem)) {
      var_7089410b4e99793d = 1;

      if(self.quest.keyitem.useitem) {
        player namespace_97c12caa4d416ca0::function_96204007f35d9ae5(self.quest.keyitem.consumableitem);
      }
    }
  } else if(self.quest.keyitem.usemoney) {
    if(player currency::function_a1686337d9f29f1f(level.gametypebundle.currencytype, self.quest.keyitem.interactcost)) {
      var_7089410b4e99793d = 1;
      player currency::function_b5fe1e05c892a7f3(level.gametypebundle.currencytype, self.quest.keyitem.interactcost);
    }
  }

  return var_7089410b4e99793d;
}

function function_f177d852da235445(player) {
  success = 1;

  if(self.quest.var_c0fceb8d457d783a < 100) {
    success = utility::percent_chance(self.quest.var_c0fceb8d457d783a);
  }

  if(self.quest.var_2817929e0b7be2b1) {
    self.quest.var_c0fceb8d457d783a += self.quest.var_2817929e0b7be2b1;
  }

  return success;
}

function function_9b26d98313b977ea(player, errormsg, var_4d430d4323c0c60b, sounddelay, soundpos) {
  if(isDefined(errormsg)) {
    player[[level.showerrormessagefunc]](errormsg);
  }

  if(isDefined(var_4d430d4323c0c60b)) {
    thread function_83b6a2cb36339066(player, self.origin, var_4d430d4323c0c60b, sounddelay, soundpos);
  }
}

function function_d79025109554c3f0() {
  cooldown = self.quest.var_2365022442c4bed;

  if(cooldown > 0) {
    wait cooldown;
  }

  if(self.quest.var_42e8f205ff738387 > 0) {
    self.quest.var_2365022442c4bed += self.quest.var_42e8f205ff738387;
  }

  self.quest.var_1a3e06bbdeb76db--;

  if(self.quest.var_1a3e06bbdeb76db > 0) {
    self setscriptablepartstate("base", "alive");
  }
}

function function_1dda59684115b981() {
  if(self.quest.repeatinteract) {
    self setscriptablepartstate("base", "disabled");
    thread function_d79025109554c3f0();
    return;
  }

  foreach(interact in self.quest.interactscriptables) {
    interact setscriptablepartstate("base", "disabled");
  }
}

function interacthintstring(interact, player) {
  hintstruct = {
    #interactable: 1, #var_26bbd300351fde34: 0, #string: interact.quest.prompt, #type: "HINT_BUTTON"};

  if(interact.quest.keyitem.usemoney) {
    hintstruct.params = [interact.quest.keyitem.interactcost * 10];
  }

  return hintstruct;
}

function function_8bd140bc23eeaab3() {}

function sidequestcompleted(player, interact) {
  if(self.is_completed && (!self.repeatinteract || self.var_1a3e06bbdeb76db <= 0)) {
    return;
  }

  params = {
    #completed_by: teams::getteamdata(player.team, "players"), #is_successful: 1
  };
  br_map_quest::on_completed(params);
  thread executecallbackfunction(player);
  thread function_83b6a2cb36339066(player, interact.origin, self.var_6734ad8de1962b51, self.var_815314d99ac1c1ed, self.var_915574c32490f60);
  givescoreevent(player);
  function_b5c048d9c5e0e3b7(player);
  function_b7bdb3064f1e3341(self.completionexploder);
  unlockdoor();
  function_d76bd77d10b9cb22();
  challenges::function_37e945722d6497f3(player, self.challengeref, 1, 1);
  function_62ae05f98f13c009(player);
}

function givescoreevent(player) {
  if(!isDefined(self.scoreeventref)) {
    return;
  }

  points::function_40522c040a4e7b1(player.team, getxhash(self.scoreeventref));
}

function function_62ae05f98f13c009(player) {
  if(isDefined(player)) {
    player dlog_recordplayerevent("dlog_event_interact_sidequest_completion", ["quest_name", self.name]);
  }
}

function executecallbackfunction(player) {
  utility::callsharedfunc(#"interact_sidequest", getxhash(self.name), player);
}

function function_e51353074923d1c7() {}

function lockdoor(doorlocation) {
  level waittill(#"scriptables_ready");
  door = function_6cf720856f2ecd74(doorlocation.origin, 100);

  if(isDefined(door)) {
    if(!isDefined(self.interactsidequest.var_21711ffa03ce6d2f)) {
      self.interactsidequest.var_21711ffa03ce6d2f = [];
    }

    self.interactsidequest.var_21711ffa03ce6d2f[self.interactsidequest.var_21711ffa03ce6d2f.size] = door;
    door scriptabledoorfreeze(1);

    if(!self.is_enabled) {
      function_a3c9b47a06362985(door);
    }
  }
}

function function_b7bdb3064f1e3341(var_6bae853753ca3d40) {
  if(isDefined(var_6bae853753ca3d40)) {
    utility::exploder(var_6bae853753ca3d40);
  }
}

function unlockdoor() {
  if(!isDefined(self.var_21711ffa03ce6d2f)) {
    return;
  }

  foreach(door in self.var_21711ffa03ce6d2f) {
    door scriptabledoorfreeze(0);
    playsoundatpos(door.origin, "evt_door_unlock");
  }
}

function function_a3c9b47a06362985(door) {
  var_e367641af88b0c01 = anglesToForward(door.angles) * 52 / 2;
  offset = var_e367641af88b0c01 + anglestoright(door.angles);
  gate = spawnscriptable("blocker_toggleable_door_security_gate_single_vis", door.origin + offset, door.angles + (0, -90, 0));
  gate setscriptablepartstate("state", "visible");
  var_a4010d4e681c2351 = var_e367641af88b0c01 + anglestoleft(door.angles);
  var_63e18d1dc3e03bf9 = spawnscriptable("blocker_toggleable_door_security_gate_single_vis", door.origin + var_a4010d4e681c2351, door.angles + (0, 90, 0));
  var_63e18d1dc3e03bf9 setscriptablepartstate("state", "visible");
}

function function_143ade3a9e94a6c0() {}

function function_ed4d3020827ad3c5(var_3a4e762979b57667) {
  level waittill(#"scriptables_ready");
  triggerarray = getnoentvolumearray(var_3a4e762979b57667, #targetname);

  foreach(trigger in triggerarray) {
    if(isDefined(trigger)) {
      if(!isDefined(self.killtriggers)) {
        self.killtriggers = [];
      }

      self.killtriggers[self.killtriggers.size] = trigger;
      trigger::makeenterexittrigger(trigger, &function_4c6242c8e3089a54);
    }
  }
}

function function_4c6242c8e3089a54(player, killtrigger) {
  if(isPlayer(player)) {
    player kill(player.origin, player, player, "MOD_TRIGGER_HURT");
  }
}

function function_d76bd77d10b9cb22() {
  if(!isDefined(self.killtriggers)) {
    return;
  }

  foreach(trigger in self.killtriggers) {
    trigger notify(#"hash_73537c07898a047a");
  }
}

function function_fa5639188a80b1ea() {}

function function_83b6a2cb36339066(player, var_8b616a4e8eb5b646, soundname, sounddelay, soundpos) {
  level endon(#"game_ended");

  if(!soundname) {
    return;
  }

  if(sounddelay) {
    wait sounddelay;
  }

  switch (soundpos) {
    case #"hash_79379a76247cec00":
      playsoundatpos(var_8b616a4e8eb5b646, soundname);
      break;
    case #"hash_38498a8625c859b8":
      audio_utility::function_63bf1584c79c055([player], soundname);
      break;
    default:
      break;
  }
}

function private function_a0a4bc0df00e209c(questname) {
  devgui::function_9082edeb5db93280("<dev string:x7e>" + questname + "<dev string:x8c>");
  devgui::function_cd4e263c1f3018ae("<dev string:x8e>", "<dev string:xa2>" + questname, &function_d2f086afc90ebef0);
  devgui::function_77df7fe7dd273e10();
}

function private function_d2f086afc90ebef0(params) {
  player = level.players[0];

  if(!isDefined(player)) {
    return;
  }

  questname = params[0];

  foreach(quest in level.var_d183bb82535202af) {
    if(quest.name == questname) {
      var_96af409778b6b941 = quest.repeatinteract;
      var_abe455cebc74c0d = quest.var_1a3e06bbdeb76db;
      quest.repeatinteract = 1;
      quest.var_1a3e06bbdeb76db = var_abe455cebc74c0d + 1;
      quest sidequestcompleted(player, undefined);
      quest.repeatinteract = var_96af409778b6b941;
      quest.var_1a3e06bbdeb76db = var_abe455cebc74c0d;
      break;
    }
  }
}

# /