/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5ae27f052cdec39.gsc
*********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_194f8050b4a6d3a1;
#using script_1ade2fa7cae9593d;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_gametype_dmz.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using scripts\mp\loot\common_instance_inventory.gsc;
#using script_77f7bab3424bb943;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gamelogic;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\operator;

#namespace dmz_dog_tag;

function private autoexec __init__system__() {
  system::register(#"dogtag", #"common_item", &function_7aa914e7b99624b2, undefined);
}

function private function_7aa914e7b99624b2() {
  if(!function_8ee07314dbc6f4d7()) {
    return;
  }

  level.var_fe9082d170768688 = [];
  level.var_1b4ca59164742e80 = [];
  level.var_74325596166ce2b6 = [];
  level.var_fe604c516960e40e = [];
  level.dogtagmeansofdeath = [["MOD_UNKNOWN", "MOD_DOWN", "MOD_TEAM_WIPED", "MOD_DESPAWN"], ["MOD_PISTOL_BULLET", "MOD_RIFLE_BULLET", "MOD_EXPLOSIVE_BULLET"], ["MOD_GRENADE", "MOD_GRENADE_SPLASH"], ["MOD_PROJECTILE", "MOD_PROJECTILE_SPLASH", "MOD_EXPLOSIVE", "MOD_SCORESTREAK"], ["MOD_MELEE", "MOD_MELEE_DOG", "MOD_MELEE_ALIEN"], ["MOD_HEAD_SHOT"], ["MOD_CRUSH", "MOD_IMPACT"], ["MOD_FALLING"], ["MOD_SUICIDE", "MOD_TRIGGER_HURT"], ["MOD_FIRE", "MOD_FIRE_BULLET", "MOD_ELEMENTAL_FIRE"], ["MOD_EXECUTION", "MOD_MEATSHIELD"], ["MOD_PENETRATION"], ["MOD_INTERROGATE"], ["MOD_ELEMENTAL_ELEC"], ["MOD_ELEMENTAL_COLD"], ["MOD_ELEMENTAL_TOXIC"], ["MOD_ELEMENTAL_DARK"], ["MOD_ELEMENTAL_LIGHT"], ["MOD_RADIATION"], ["MOD_TEAM_TO_GULAG"], ["MOD_TEAM_REPOSITIONING"]];
  callback::add(#"player_connect", &onplayerconnect);
  callback::add(#"player_spawned", &onplayerspawn);
  callback::add(#"player_extracted", &function_6dabd8def75a469a);
  utility::registersharedfunc(#"dogtag", #"hash_b1ef20ed883d0945", &getdogtagdata);
  callback::add(#"player_assimilated", &onteamchange);
  common_item::function_4b30c091d3b04a25("dogtag");
  common_item::function_84174b793b5fe9a7("dogtag", #"use", &usedogtag);
  common_item::function_84174b793b5fe9a7("dogtag", #"canautouse", &function_ef411319f71e7850);
  common_item::function_84174b793b5fe9a7("dogtag", #"hash_9886eb1395647ce1", &function_3f23879132f430f);
  common_item::function_84174b793b5fe9a7("dogtag", #"hash_3b20384273982dc8", &function_716a9ec0bf85a9c1);
  common_item::function_84174b793b5fe9a7("dogtag", #"database_additem", &function_17f9580e28cb1ba8);
  common_item::function_84174b793b5fe9a7("dogtag", #"hash_e2da6c78fc49f200", &function_c6ae15440fccda23);
  common_item::function_84174b793b5fe9a7("dogtag", #"spawnscriptable", &function_4a33138b679ade68);
  callback::add(#"hash_43fa020e1f5bd32e", &function_4d71d80d00e36e8c);
  callback::add("lootcache_looted", &onCacheLooted);

  level thread debugdogtags();
}

function private onplayerconnect(params) {
  if(!isDefined(level.dogtaginfo)) {
    level.dogtaginfo = [];
  }

  self endon(#"disconnect");
  self waittill(#"spawned_player");

  if(!self) {
    return;
  }

  self setclientomnvar("ui_dmz_dog_tag", function_3b3e7146aa7adc8c(self));
}

function private function_6dabd8def75a469a(params) {
  for(backpackindex = 0; backpackindex < common_inventory::function_7d8024a0beed38ae(); backpackindex++) {
    lootid = common_inventory::inventory_getlootidatbackpackindex(backpackindex);

    if(!isDefined(lootid) || lootid == 0) {
      continue;
    }

    if(!function_7b2fcbd8d8d2e2a3(lootid) && !function_dd760c59915e326d(lootid)) {
      continue;
    }

    itembundle = common_item::function_b202b16941992cca(lootid);

    if(!itembundle) {
      continue;
    }

    additionaldata = common_inventory_groups::function_af51bdd9c1c5acd3(1, backpackindex);

    if(!additionaldata) {
      continue;
    }

    data = level.dogtaginfo[additionaldata.var_80a55ae41f929b49];

    if(!data) {
      continue;
    }

    self function_c715719d40ece48d(data.victimxuid ?? "0", data.killerxuid ?? "0", data.meansofdeathint ?? 0, data.timeofdeath ?? 0, data.bountyScore ?? 0, data.operatorskinlootid ?? lootid, data.poiindex ?? 0, itembundle.var_af7e293dfbed7bd8 ?? 0);

    if(!function_dd760c59915e326d(lootid)) {
      continue;
    }

    var_f118922d6f1d1e00 = utility::callsharedfunc(#"bosses", #"hash_d9367d6b9c423d16", common_item_database::function_db2360bc1c33f6f9(lootid));

    if(!isDefined(var_f118922d6f1d1e00)) {
      continue;
    }

    foreach(player in teams::getteamdata(self.team, "players")) {
      var_738643b87d9694aa = player getplayerdata(level.var_6f9b00680ed002d8, "bossBoardKills", var_f118922d6f1d1e00);
      player setplayerdata(level.var_6f9b00680ed002d8, "bossBoardKills", var_f118922d6f1d1e00, var_738643b87d9694aa + 1);
    }
  }
}

function private onplayerspawn(params) {
  if(!params.revivespawn || !isDefined(self.dogtag)) {
    return;
  }

  common_item::function_2b5e2ff57d5f392(self.dogtag, 0);
}

function private onteamchange(params) {
  playerinfo = level.dogtaginfo[self.guid];

  if(!isDefined(playerinfo)) {
    return;
  }

  playerinfo.team = params.newteam;

  foreach(teammember in teams::getteamdata(params.newteam, "players")) {
    for(i = 0; i < teammember common_inventory::function_9cd65c8312048802(); i++) {
      if(!function_7b2fcbd8d8d2e2a3(teammember common_inventory::inventory_getlootidatbackpackindex(i))) {
        continue;
      }

      additionaldata = common_inventory_groups::function_af51bdd9c1c5acd3(2, i);

      if(!additionaldata) {
        continue;
      }

      data = level.dogtaginfo[additionaldata.var_80a55ae41f929b49];

      if(!data || data.victimteam != teammember.team) {
        continue;
      }

      teammember common_inventory::inventory_setbackpackitematindex(i, 0, 0);

      if(isDefined(data.victim)) {
        function_e57e36b55e67b657(data.victim);
      }

      if(data.victim != teammember) {
        br_gametype_dmz::showdmzsplash("dmz_recover_dog_tag", [teammember]);
      }
    }
  }
}

function function_e57e36b55e67b657(player) {
  function_ff4a0e3c9d3674dc(player, 1);

  if(namespace_491a227798b0f629::isenabled()) {
    namespace_491a227798b0f629::function_79183cad3c7b34e5(player.var_c140cb3b186d3ae2 ?? 0);
  }

  if(!level.var_22046ec20ae0ea90) {
    br_gametype_dmz::showdmzsplash("dmz_recover_dog_tag", [player], undefined);
  }
}

function function_2adb7498fb190f(killer, var_80a55ae41f929b49) {
  data = level.dogtaginfo[var_80a55ae41f929b49];

  if(!data.var_cd6c3ada3e34f283) {
    data.var_cd6c3ada3e34f283 = 1;
    br_gametype_dmz::showdmzsplash("dmz_kill_confirm_dog_tag", [killer]);
  }
}

function private function_3f23879132f430f(item, togroup) {
  itembundle = common_item::function_6b8ff3d5f2688336(item);

  if(!usedogtag(itembundle, item, undefined, undefined, 1)) {
    item.dontdrop = 1;
    return [item, 0];
  }

  return [item, togroup];
}

function private usedogtag(itembundle, item, autouse, var_981c264073bf1154, var_b445eb440698ea28 = 0) {
  if(item.var_b63192f61121f97 && namespace_491a227798b0f629::isenabled() && namespace_8847b452ba111ea8::isenabled()) {
    namespace_8847b452ba111ea8::function_79183cad3c7b34e5();
    return 0;
  }

  lootid = common_item::function_779887309ec71dfe(itembundle);

  if(!var_b445eb440698ea28 && function_dd760c59915e326d(lootid)) {
    var_73347bba95ffde1 = function_2e675cc26b8792f9(itembundle, self.origin);
    var_73347bba95ffde1.currentowner = self;
    var_73347bba95ffde1.scriptable = undefined;
    objidpoolmanager::objective_teammask_removefrommask(var_73347bba95ffde1.enemyobjid, self.team);
    objidpoolmanager::objective_teammask_single(var_73347bba95ffde1.var_59c578116594b93f, self.team);
    level notify("dog_tag_picked_up_" + lootid, self.team);
    utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_62df333dcc424ae4", [self]);
  }

  data = level.dogtaginfo[item.additionaldata.var_80a55ae41f929b49];

  if(!data) {
    return item.count;
  }

  if(self.team == data.victimteam) {
    if(!data.victim || data.victim != self) {
      br_gametype_dmz::showdmzsplash("dmz_recover_dog_tag", [self], undefined);
    }

    if(data.victim) {
      function_e57e36b55e67b657(data.victim);
    }

    return 0;
  }

  if(data.killer == self) {
    thread function_2adb7498fb190f(self, item.additionaldata.var_80a55ae41f929b49);
  }

  if(!function_dd760c59915e326d(lootid) && hasomnvar("ui_bounty_wanted_collected_loot_id")) {
    self setclientomnvar("ui_bounty_wanted_collected_loot_id", lootid);
    index = (namespace_491a227798b0f629::function_d6112fe3de4a7987(data.bountyScore) ?? -1) + 1;
    entnumber = data.victim getentitynumber();
    skinlootid = 0;

    if(isPlayer(data.victim)) {
      skinref = data.victim operator::function_cc5d60d5178c5007();
      skinlootid = loot::getlootidfromref(skinref) ?? 0;
    }

    namespace_491a227798b0f629::function_9134eb92130b9544("ui_bounty_wanted_collected_", entnumber, index, skinlootid);
  }

  return item.count;
}

function private function_c6ae15440fccda23(player, itembundle, item, inventorygroup, params) {
  slot = params.index;

  if(!isDefined(slot)) {
    return;
  }

  data = item.additionaldata.var_80a55ae41f929b49 ? level.dogtaginfo[item.additionaldata.var_80a55ae41f929b49] : undefined;
  player setplayerdata(level.var_6f9b00680ed002d8, "backpackDogTagInfo", slot, "victimXuid", data.victimxuid ?? "0");
  player setplayerdata(level.var_6f9b00680ed002d8, "backpackDogTagInfo", slot, "killerXuid", data.killerxuid ?? "0");
  player setplayerdata(level.var_6f9b00680ed002d8, "backpackDogTagInfo", slot, "meansOfDeath", data.meansofdeathint ?? 0);
  player setplayerdata(level.var_6f9b00680ed002d8, "backpackDogTagInfo", slot, "timeOfDeath", data.timeofdeath ?? 0);
  player setplayerdata(level.var_6f9b00680ed002d8, "backpackDogTagInfo", slot, "poiIndex", data.poiindex ?? 0);
  player setplayerdata(level.var_6f9b00680ed002d8, "backpackDogTagInfo", slot, "bountyScore", data.bountyScore ?? 0);
}

function private onCacheLooted(params) {
  if(!params.cacheinstance.var_80a55ae41f929b49) {
    return;
  }

  data = getdogtagdata(params.cacheinstance.var_80a55ae41f929b49);

  if(data) {
    self setplayerdata(level.var_6f9b00680ed002d8, "enemyPlayerDogTagInfo", "victimXuid", data.victimxuid ?? "0");
    self setplayerdata(level.var_6f9b00680ed002d8, "enemyPlayerDogTagInfo", "killerXuid", data.killerxuid ?? "0");
    self setplayerdata(level.var_6f9b00680ed002d8, "enemyPlayerDogTagInfo", "meansOfDeath", data.meansofdeathint ?? 0);
    self setplayerdata(level.var_6f9b00680ed002d8, "enemyPlayerDogTagInfo", "timeOfDeath", data.timeofdeath ?? 0);
    self setplayerdata(level.var_6f9b00680ed002d8, "enemyPlayerDogTagInfo", "poiIndex", data.poiindex ?? 0);
    self setplayerdata(level.var_6f9b00680ed002d8, "enemyPlayerDogTagInfo", "bountyScore", data.bountyScore ?? 0);
  }
}

function private function_ef411319f71e7850(itembundle, item, autouse, allowswap) {
  return true;
}

function private function_716a9ec0bf85a9c1(params) {
  return {
    #count: hasdogtag(self) ? 1 : 0, #name: level.var_bdb809807c06b646
  };
}

function private function_17f9580e28cb1ba8(itembundlename) {
  lootid = common_item::function_b01955b20c77371d(itembundlename);

  if(lootid) {
    if(!level.var_634a0f2558753e30) {
      level.var_bdb809807c06b646 = itembundlename;
    }

    var_1dec1ced008fb4f4 = common_item::function_90c3e0c1fd55d6b6(itembundlename);

    if(isDefined(var_1dec1ced008fb4f4.var_af7e293dfbed7bd8) && var_1dec1ced008fb4f4.scriptable) {
      if(var_1dec1ced008fb4f4.var_af7e293dfbed7bd8 == 0) {
        level.var_634a0f2558753e30 = 1;
      }

      if(var_1dec1ced008fb4f4.var_bf85a3a3f9fb5195) {
        level.var_fe9082d170768688[var_1dec1ced008fb4f4.var_af7e293dfbed7bd8] = var_1dec1ced008fb4f4.scriptable;
        level.var_1b4ca59164742e80[var_1dec1ced008fb4f4.var_af7e293dfbed7bd8] = lootid;
        return;
      }

      level.var_74325596166ce2b6[level.var_74325596166ce2b6.size] = var_1dec1ced008fb4f4.scriptable;
      level.var_fe604c516960e40e[level.var_fe604c516960e40e.size] = lootid;
    }
  }
}

function hasdogtag(player) {
  if(!function_8ee07314dbc6f4d7()) {
    return false;
  }

  if(player br_public::isplayeringulag()) {
    return false;
  }

  if(!isDefined(level.dogtaginfo)) {
    level.dogtaginfo = [];
  }

  hastag = level.dogtaginfo[player.guid].hastag;
  return !isDefined(hastag) || hastag;
}

function function_8ee07314dbc6f4d7() {
  return level.gametypebundle.dropdogtags && getdvarint(@ "hash_c172182c38d61b3", 1) == 1;
}

function function_a084b2fcf3307a37(player) {
  if(game_utility::getgametype() != "dmz" && getdvarint(@ "hash_7bea5a5cf88445dc", 0)) {
    return "brloot_dogtag";
  }

  tier = function_3b3e7146aa7adc8c(player);

  if(isDefined(level.var_fe9082d170768688)) {
    return level.var_fe9082d170768688[tier];
  }

  return "rex_loot_dogtag_steel";
}

function function_d19864f8c32f315f(player) {
  tier = function_3b3e7146aa7adc8c(player);

  if(isDefined(level.var_1b4ca59164742e80)) {
    return level.var_1b4ca59164742e80[tier];
  }

  return 94773;
}

function function_b11e1152414b6b63(lootid) {
  foreach(tier, var_424eb7cafb031bd5 in level.var_1b4ca59164742e80) {
    if(var_424eb7cafb031bd5 == lootid) {
      return tier;
    }
  }

  return 0;
}

function function_3b3e7146aa7adc8c(player) {
  if(!isDefined(level.var_fe9082d170768688) && isDefined(level.var_1b4ca59164742e80)) {
    assertmsg("<dev string:x24>");
    return 0;
  }

  if(!isDefined(player)) {
    assertmsg("<dev string:x56>");
    return 0;
  }

  overridetier = getdvarint(@ "hash_855a310cd1834a3e", -1);

  if(overridetier >= 0) {
    return overridetier;
  }

  var_96e6dbb0af3d97f3 = namespace_8847b452ba111ea8::function_e2bf67c04711b64f(player);
  return function_b11e1152414b6b63(var_96e6dbb0af3d97f3);
}

function function_ff4a0e3c9d3674dc(player, hastag) {
  data = level.dogtaginfo[player.guid];

  if(data) {
    data.hastag = hastag;
  }

  if(hastag) {
    omnvarvalue = function_3b3e7146aa7adc8c(player);
  } else {
    omnvarvalue = -1;
  }

  player setclientomnvar("ui_dmz_dog_tag", omnvarvalue);
}

function function_7b2fcbd8d8d2e2a3(lootid) {
  return isDefined(lootid) && isDefined(level.var_1b4ca59164742e80) && arraycontains(level.var_1b4ca59164742e80, lootid);
}

function function_dd760c59915e326d(lootid) {
  return isDefined(lootid) && isDefined(level.var_fe604c516960e40e) && arraycontains(level.var_fe604c516960e40e, lootid);
}

function function_5e8cc941466ba7e6(player, var_80a55ae41f929b49) {
  if(!player.team || !level.dogtaginfo) {
    return false;
  }

  return level.dogtaginfo[var_80a55ae41f929b49].victimteam == player.team;
}

function function_40dfa7754a2416ca(killer, var_80a55ae41f929b49) {
  if(!killer.guid || level.dogtaginfo) {
    return false;
  }

  return level.dogtaginfo[var_80a55ae41f929b49].killer == killer;
}

function getdogtagdata(var_dfb11c726fa02ad7) {
  guid = isent(var_dfb11c726fa02ad7) ? var_dfb11c726fa02ad7.guid : var_dfb11c726fa02ad7;

  if(!isDefined(guid)) {
    return;
  }

  return level.dogtaginfo[guid];
}

function function_34d0a7ddfa21db1c(victim, killer, meansofdeath = "MOD_UNKNOWN") {
  if(!isDefined(level.dogtaginfo)) {
    level.dogtaginfo = [];
  }

  if(isDefined(victim) && isDefined(killer) && (victim == killer || !isPlayer(killer))) {
    killer = undefined;
  }

  if(!hasdogtag(victim)) {
    return;
  }

  function_6ac803eed478cacb(victim, killer, meansofdeath);
}

function private function_6ac803eed478cacb(victim, killer, meansofdeath) {
  meansofdeathint = 0;

  foreach(index, array in level.dogtagmeansofdeath) {
    if(arraycontains(array, meansofdeath)) {
      meansofdeathint = index;
      break;
    }
  }

  if(!isDefined(level.dogtaginfo[victim.guid])) {
    level.dogtaginfo[victim.guid] = {
      #hastag: 1, #victimxuid: isPlayer(victim) ? function_fffbd405b1911268(victim getxuid()) : undefined, #victimguid: victim.guid, #victim: victim
    };
  }

  level.dogtaginfo[victim.guid].killer = killer;
  level.dogtaginfo[victim.guid].killerxuid = isPlayer(killer) ? function_fffbd405b1911268(killer getxuid()) : undefined;
  level.dogtaginfo[victim.guid].victimteam = victim.team;
  level.dogtaginfo[victim.guid].meansofdeathint = meansofdeathint;
  level.dogtaginfo[victim.guid].timeofdeath = getsystemtime();
  level.dogtaginfo[victim.guid].poiindex = utility::callsharedfunc(#"poi", #"hash_cd2758a499bb6be4", utility::callsharedfunc(#"poi", #"poi_findpoioriginisin", victim.origin));
  level.dogtaginfo[victim.guid].operatorskinlootid = victim.operatorcustomization.skinlootid;
  level.dogtaginfo[victim.guid].bountyScore = int(min(victim.bountyScore ?? 0, 255));
  level.dogtaginfo[victim.guid].var_cd6c3ada3e34f283 = 0;
}

function function_3dbdce08c63b95aa() {
  var_f6d9ea6e3c1cb794 = 0;
  var_eabf8f96f9eb1901 = 0;

  for(i = 0; i < common_inventory::function_9cd65c8312048802(); i++) {
    lootid = common_inventory::inventory_getlootidatbackpackindex(i);

    if(function_7b2fcbd8d8d2e2a3(lootid)) {
      var_f6d9ea6e3c1cb794 += 1;
      continue;
    }

    if(function_dd760c59915e326d(lootid)) {
      var_eabf8f96f9eb1901 += 1;
    }
  }

  return [var_f6d9ea6e3c1cb794, var_eabf8f96f9eb1901];
}

function private function_4a33138b679ade68(scriptable, count, positioningdata, spawnoptions) {
  dogtag = spawnscriptable(scriptable, positioningdata.finalorigin, positioningdata.finalangles, undefined, positioningdata.payload, spawnoptions.payload);
  itemspawnentry = common_item::function_80af1e9daffacc7d(scriptable);

  if(function_dd760c59915e326d(common_item::function_779887309ec71dfe(itemspawnentry))) {
    data = function_2e675cc26b8792f9(itemspawnentry, positioningdata.finalorigin);
    data.currentowner = undefined;
    data.scriptable = dogtag;
    objidpoolmanager::function_6bc07fb92848feab(data.enemyobjid);
    objidpoolmanager::function_7736d86e518e223(data.var_59c578116594b93f);
  }

  return dogtag;
}

function private function_73347bba95ffde1(ref) {
  if(!isDefined(level.var_65c55ffe758f0ec)) {
    level.var_65c55ffe758f0ec = [];
  }

  if(!isDefined(level.var_65c55ffe758f0ec[ref])) {
    level.var_65c55ffe758f0ec[ref] = {};
  }

  return level.var_65c55ffe758f0ec[ref];
}

function private function_984e62dcdaea8f81(ref) {
  objid = function_73347bba95ffde1(ref).enemyobjid;
  return isDefined(objid) && objid != -1;
}

function private function_2e675cc26b8792f9(itemspawnentry, origin) {
  var_73347bba95ffde1 = function_73347bba95ffde1(itemspawnentry.ref);

  if(function_984e62dcdaea8f81(itemspawnentry.ref)) {
    return var_73347bba95ffde1;
  }

  enemyobjid = objidpoolmanager::requestobjectiveid(99);
  var_59c578116594b93f = objidpoolmanager::requestobjectiveid(99);

  if(enemyobjid == -1 || var_59c578116594b93f == -1) {
    return var_73347bba95ffde1;
  }

  var_73347bba95ffde1.enemyobjid = enemyobjid;
  var_73347bba95ffde1.var_59c578116594b93f = var_59c578116594b93f;

  foreach(objid in [enemyobjid, var_59c578116594b93f]) {
    objective_setlabel(objid, itemspawnentry.titlestring);
    objective_setpings(objid, 1);
    objective_setzoffset(objid, (0, 0, 40)[2]);
    objective_icon(objid, "ui_rex_hud_icon_dogtag_case");
    function_3759e26b1b750f5(objid, function_c182766395482505());
    objective_setbackground(objid, 1);
    objective_position(objid, origin);
    objective_setownerteam(objid, undefined);
    objective_setprogressteam(objid, undefined);
    objective_setfadedisabled(objid, 0);
    function_ac9886e0e2860e18(objid, 50000, 55000);
    objective_disableping(objid, 0);
    objidpoolmanager::function_8aca17b6b24b886e(objid, 16);
    objective_setplayintro(objid, 0);
  }

  objective_state(enemyobjid, "current");
  objective_state(var_59c578116594b93f, "active");
  objidpoolmanager::function_6bc07fb92848feab(enemyobjid);
  objidpoolmanager::function_7736d86e518e223(var_59c578116594b93f);
  level thread function_c78de4d560332e0(itemspawnentry);
  return var_73347bba95ffde1;
}

function private function_c78de4d560332e0(itemspawnentry) {
  level endon(#"game_ended");
  level endon(itemspawnentry.ref + "_extracted");
  waittillframeend();
  data = function_73347bba95ffde1(itemspawnentry.ref);

  while(true) {
    if(isDefined(data.currentowner)) {
      objective_position(data.enemyobjid, data.currentowner.origin + (0, 0, 35));
      objective_position(data.var_59c578116594b93f, data.currentowner.origin + (0, 0, 35));
    } else if(isDefined(data.scriptable)) {
      objective_position(data.enemyobjid, data.scriptable.origin);
      objective_position(data.var_59c578116594b93f, data.scriptable.origin);
    } else {
      objidpoolmanager::returnobjectiveid(data.enemyobjid);
      objidpoolmanager::returnobjectiveid(data.var_59c578116594b93f);
      data.enemyobjid = -1;
      data.var_59c578116594b93f = -1;
      return;
    }

    objective_ping(data.enemyobjid);
    objective_ping(data.var_59c578116594b93f);
    wait 5;
  }
}

function private function_4d71d80d00e36e8c(params) {
  if(!isDefined(params.lootid) || params.lootid == 0) {
    return;
  }

  if(!isDefined(params.quantity) || params.quantity == 0) {
    return;
  }

  if(!function_dd760c59915e326d(params.lootid)) {
    return;
  }

  itemspawnentry = common_item::function_b202b16941992cca(params.lootid);
  data = function_2e675cc26b8792f9(itemspawnentry, params.cache.origin);
  data.currentowner = undefined;
  data.scriptable = params.cache;
  objidpoolmanager::function_6bc07fb92848feab(data.enemyobjid);
  objidpoolmanager::function_7736d86e518e223(data.var_59c578116594b93f);
}

function debugdogtags() {
  while(true) {
    if(getdvarint(@ "hash_b044a50f64f8d1f4", 0)) {
      setDvar(@ "hash_b044a50f64f8d1f4", 0);
      dogtags = getentitylessscriptablearray("<dev string:x92>");

      if(dogtags.size) {
        dogtag = dogtags[0];
        bot = undefined;

        foreach(player in level.players) {
          if(isbot(player) && player::isreallyalive(player)) {
            bot = player;
            break;
          }
        }

        bot common_item::function_96119bed8ab4c5d9(dogtag, 0);
      }
    }

    if(getdvarint(@ "hash_db9e3d9e8570dfb3", 0)) {
      setDvar(@ "hash_db9e3d9e8570dfb3", 0);
      enemybot = undefined;

      foreach(player in level.players) {
        if(isbot(player) && isalive(player) && player.team != level.players[0].team) {
          enemybot = player;
          break;
        }
      }

      friendlybot = undefined;

      foreach(player in level.players) {
        if(isbot(player) && isalive(player) && player.health > 50 && player.team == level.players[0].team) {
          friendlybot = player;
          break;
        }
      }

      friendlybot dodamage(10000, enemybot.origin, enemybot, enemybot);
      wait 3;
      friendlybot dodamage(10000, enemybot.origin, enemybot, enemybot);
    }

    if(getdvarint(@ "hash_c6dd0ae8694d585b", 0) == 1) {
      setDvar(@ "hash_c6dd0ae8694d585b", 0);
      gamelogic_mp::gethostplayer() function_6dabd8def75a469a();
    }

    waitframe();
  }
}

# /