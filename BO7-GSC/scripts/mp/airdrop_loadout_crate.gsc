/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\airdrop_loadout_crate.gsc
************************************************/

#using script_26633cc19c31f1db;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_400030cfadc03f31;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\common\ae_utility;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\hud_message;

#namespace airdrop_loadout_crate;

function private autoexec __init__system__() {
  system::register(#"airdrop_loadout_crate", #"hash_60ba902b1d647a74", undefined, &post_main);
}

function private post_main() {
  function_b815c117a2d6ea71();
}

function private function_b815c117a2d6ea71() {
  if(!level.package_airdrop.enabled) {
    return;
  }

  gamemodebundle = getgamemodescriptbundle();
  level.var_f04aa33339fc802a = gamemodebundle.var_f04aa33339fc802a;

  if(!namespace_9f3964457e09acb7::function_fa19528c206bd43(level.var_f04aa33339fc802a)) {
    function_8930c8ccd0ad3e9e(level.var_f04aa33339fc802a);
  }
}

function private function_8930c8ccd0ad3e9e(var_80bfe8b1a7e67c58) {
  namespace_9f3964457e09acb7::function_d95b296cb7d6b294(var_80bfe8b1a7e67c58, &function_41c25c2506e23c49);

  if(!namespace_9f3964457e09acb7::function_fa19528c206bd43(var_80bfe8b1a7e67c58)) {
    return;
  }

  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_80bfe8b1a7e67c58, #"hash_f35f0e2b6123474f", &function_86280b6e97cf260c);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_80bfe8b1a7e67c58, #"hash_10aa0fcbbcad75fb", &function_58ba692fd39b8d86);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_80bfe8b1a7e67c58, #"hash_9975d82eada04c6c", &function_72c88a72a331b6f9);
}

function private function_41c25c2506e23c49(crate) {
  player = self;
  player endon(#"disconnect");

  if(self.insertingarmorplate) {
    player notify(#"try_armor_cancel", "loadout_open");
  }

  var_a6975c3b19393da1 = 1;

  if((isbot(player) || isautopilot(player)) && isDefined(level.bot_funcs["select_class_from_airdrop"])) {
    retval = player[[level.bot_funcs["select_class_from_airdrop"]]]();
    var_a6975c3b19393da1 = 0;
  } else {
    retval = player br::br_selectdropbagclass(crate);
  }

  if(retval) {
    crate brloadoutcratepostcapture(player);
  } else {
    return;
  }

  if(var_a6975c3b19393da1) {
    br::br_giveselectedclass(player, 1, 1);
  }

  loadouttype = isstartstr(player.class, "custom") ? 1 : 0;
  player challenges::function_1a5812d73b979e8(loadouttype);
  player.endmatchstats["loadoutsOpened"] = (player.endmatchstats["loadoutsOpened"] ?? 0) + 1;
  dropbagpos = crate.origin;
  wait 0.5;
  br_analytics::branalytics_dropbagused(player, dropbagpos, crate);
  br_analytics::branalytics_inventory_snapshot(player, "dropbag_used");
  crate notify(#"hash_edb785fbd228830b", self);
}

function private function_86280b6e97cf260c(var_43afd42204b001ce) {
  spawntype = var_43afd42204b001ce.extradata.spawntype ?? 0;
  self.dropbagspawntypeenum = spawntype;

  if(spawntype == 1) {
    self setscriptablepartstate("objective", "active_squad");
  }

  if(!var_43afd42204b001ce.extradata.staticSpawn && isDefined(level.teamdata[self.team]["alivePlayers"])) {
    foreach(teammate in level.teamdata[self.team]["alivePlayers"]) {
      if(isDefined(teammate) && !teammate br_public::isplayeringulag()) {
        if(spawntype == 1) {
          teammate thread hud_message::showsplash("br_airdrop_incoming_squad");
          continue;
        }

        teammate thread hud_message::showsplash("br_airdrop_incoming");
      }
    }

    if(!br_public::istutorial()) {
      br_public::brleaderdialogteam("dropbag_incoming", self.team, 1, 2, undefined);
    }
  }

  if(var_43afd42204b001ce.player) {
    br_analytics::branalytics_dropbagdeployed(var_43afd42204b001ce.player, self.origin, spawntype, self);
  }

  if(isDefined(var_43afd42204b001ce.extradata.var_6bb90fbad80400c) && isDefined(var_43afd42204b001ce.instance)) {
    self[[var_43afd42204b001ce.extradata.var_6bb90fbad80400c]](var_43afd42204b001ce.instance);
  }
}

function private function_58ba692fd39b8d86(isfirstactivation) {
  if(isfirstactivation) {
    utility::callsharedfunc(#"airdrop", #"registercrateforcleanup", self);
  }
}

function private function_72c88a72a331b6f9(immediate) {
  utility::callsharedfunc(#"airdrop", #"bronloadoutcratedestroyed", immediate);

  if(self.numuses > 0 && isPlayer(self.owner)) {
    self.owner challenges::function_a0936b0e5b4550f3("super_loadout_drop", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), self.numuses);
  }
}

function spawnLoadoutCrate(player, position, spawntype, staticSpawn) {
  overridestruct = {
    #dropheight: staticSpawn ? position[2] : undefined, #droporigin: position
  };
  overridestruct.extradata = {
    #staticSpawn: staticSpawn, #spawntype: spawntype
  };
  [crate] = namespace_9f3964457e09acb7::function_879c6e5ae52233df(level.var_f04aa33339fc802a, player, undefined, overridestruct);
  airdrop::function_93131a7c7bf0090e(crate, ["position": position, "spawnType": spawntype, "staticSpawn": staticSpawn, "player.origin": player.origin, "func": "spawnLoadoutCrate"]);
  return crate;
}

function private function_6982ded1427379e3() {
  overridestruct = {
    #var_506f162fae5199cc: 1, #skipminimapicon: 1, #var_f1b1db4ae9e5ccbc: 1, #var_aa2bfcf28487c0ca: 0
  };
  overridestruct.extradata = {
    #var_478454c30af633da: 1, #staticSpawn: 1, #spawntype: 0
  };
  return overridestruct;
}

function private function_68de6181146665da() {
  overridestruct = {
    #var_506f162fae5199cc: 1, #skipminimapicon: 1, #var_f1b1db4ae9e5ccbc: 1, #var_aa2bfcf28487c0ca: 0, #planescount: 1, #var_8e83b15472993439: 0, #droplocationtype: "map_center"};
  overridestruct.extradata = {
    #var_478454c30af633da: 1, #staticSpawn: 1, #spawntype: 0
  };
  return overridestruct;
}

function private function_d40ac651b7041327(overridestruct) {
  if(!isDefined(level.var_f04aa33339fc802a) || !namespace_9f3964457e09acb7::function_fa19528c206bd43(level.var_f04aa33339fc802a)) {
    function_b815c117a2d6ea71();
  }

  return namespace_9f3964457e09acb7::function_879c6e5ae52233df(level.var_f04aa33339fc802a, undefined, "neutral", overridestruct);
}

function private function_c70ddeac40572b8(overridestruct) {
  if(!namespace_9f3964457e09acb7::function_fa19528c206bd43("airdrop_loadout_crate_contested")) {
    function_8930c8ccd0ad3e9e("airdrop_loadout_crate_contested");
  }

  return namespace_9f3964457e09acb7::function_879c6e5ae52233df("airdrop_loadout_crate_contested", undefined, "neutral", overridestruct);
}

function private function_860c6f1b6907a1a2(overridestruct, debugdata) {
  [crate] = function_d40ac651b7041327(overridestruct);
  airdrop::function_93131a7c7bf0090e(crate, debugdata);
  return crate;
}

function spawnBattleRoyaleLoadoutCrate(dropstart, dropend, angles = undefined) {
  overridestruct = function_6982ded1427379e3();
  overridestruct.droporigin = dropend;
  overridestruct.dropheight = dropstart[2];
  overridestruct.dropangles = angles ?? (0, randomfloat(360), 0);
  return function_860c6f1b6907a1a2(overridestruct, ["dropEnd": dropend, "dropStart": dropstart, "func": "spawnBattleRoyaleLoadoutCrate"]);
}

function startPublicEventBattleRoyaleLoadoutPlaneAirdrop(activityinstance, var_6bb90fbad80400c, cratecount, droporigin, dropradius, planeangles = undefined, planeheight = undefined, var_4f6fef3211483c93 = undefined) {
  overridestruct = function_68de6181146665da();
  overridestruct.droporigin = droporigin;
  overridestruct.dropradius = dropradius;
  overridestruct.dropheight = planeheight ?? level.var_4280cdebdfea8385 ?? 12000;
  overridestruct.var_e99a789e113b7ba4 = cratecount;
  overridestruct.instance = activityinstance;
  overridestruct.extradata.var_6bb90fbad80400c = var_6bb90fbad80400c;
  overridestruct.extradata.planeangles = planeangles;

  if(isDefined(var_4f6fef3211483c93)) {
    overridestruct.var_4015f4909a7722e5 = var_4f6fef3211483c93.pathradius;
    overridestruct.var_a238f8847e16057e = var_4f6fef3211483c93.var_72c0afeaa1bb09fc;
    overridestruct.var_7ce84f7710a333d1 = var_4f6fef3211483c93.var_764e4f15c5c12fb3;
    overridestruct.var_55c241b661fa662f = var_4f6fef3211483c93.dropfunc;
    overridestruct.extradata.var_1e435386c7339add = var_4f6fef3211483c93.dropdata;
  }

  var_9a007a3e7fb189eb = function_c70ddeac40572b8(overridestruct);

  foreach(crate in var_9a007a3e7fb189eb) {
    airdrop::function_93131a7c7bf0090e(crate, ["dropRadius": dropradius, "dropOrigin": droporigin, "crateCount": cratecount, "func": "startPublicEventBattleRoyaleLoadoutPlaneAirdrop"]);
  }

  return var_9a007a3e7fb189eb;
}

function brloadoutcratepostcapture(player) {
  if(!isDefined(self.numuses)) {
    self.numuses = 0;
  }

  if(!isDefined(self.playersused)) {
    self.playersused = [];
  }

  if(!isDefined(self.playerscaptured)) {
    self.playerscaptured = [];
  }

  self.playerscaptured[player getentitynumber()] = player;
  self.playersused[self.playersused.size] = player;
  self.numuses++;
  airdrop::function_b9fc17612f972c6f(player, 0);
  self notify(#"hash_46171d7389a9f291", player);
  player notify(#"hash_4894ea414576990a", self);

  if(self.strongholdcrate || self.var_fa487df922edd83a) {
    return;
  }

  if(!self.var_43afd42204b001ce.extradata.var_478454c30af633da && self.numuses >= level.teamdata[player.team]["teamCount"]) {
    if(self.choosenlocation.inuse) {
      self.choosenlocation.inuse = 0;
    }

    thread airdrop::destroycrate();
  }

  challenges::function_37e945722d6497f3(player, "pickup_airdrop_crate", 1);
}