/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7c1a15229fd51c78.gsc
**********************************************/

#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_5003199e6be85294;
#using script_64355ec2069d2e95;
#using scripts\common\callbacks;
#using scripts\mp\class;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\spawnlogic;

#namespace namespace_d45d3c3c86acecfc;

function main() {
  if(getDvar(@ "g_mapname") == "mp_background") {
    return;
  }

  globallogic::init();
  globallogic::setupcallbacks();
  allowed[0] = game_utility::getgametype();
  gameobjects::main(allowed);
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  updategametypedvars();
  callback::add(#"player_spawned", &onspawnplayer);
  level.teambased = 1;
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &getspawnpoint;
  level.onnormaldeath = &onnormaldeath;
  level.modeonspawnplayer = &onspawnplayer;
  level.denyclasschoice = 1;
  level.bypassclasschoicefunc = &class::alwaysgamemodeclass;
  level.onplayerconnect = &onplayerconnect;
  function_d96e2971c87e276a();
  var_d18b3e69cd198fc6 = 1;
  level.var_67361f68db6dcf34 = [];

  for(i = 0; i < var_d18b3e69cd198fc6; i++) {
    level.var_67361f68db6dcf34[i] = 0;
  }

  level.onplayerdisconnect = &onplayerdisconnect;
  namespace_21d86dfc5d377d8a::init();

  if(game_utility_mp::matchmakinggame()) {
    level.shouldgamelobbyremainintact = &shouldgamelobbyremainintact;
  }
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
}

function onstartgametype() {
  setclientnamemode("auto_change");

  if(!isDefined(game["switchedsides"])) {
    game["switchedsides"] = 0;
  }

  if(game["switchedsides"]) {
    oldattackers = game["attackers"];
    olddefenders = game["defenders"];
    game["attackers"] = olddefenders;
    game["defenders"] = oldattackers;
  }

  foreach(entry in level.teamnamelist) {
    game_utility_mp::setobjectivetext(entry, &"objectives/template");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/template");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"hash_1ffc5eb0426f6ae4");
    }

    game_utility_mp::setobjectivehinttext(entry, &"hash_36076ec9adea0ac3");
  }

  if(isDefined(level.initspawnsoverridefunc)) {
    [[level.initspawnsoverridefunc]]();
    return;
  }

  initspawns();
}

function updategametypedvars() {
  common::updatecommongametypedvars();
}

function initspawns() {
  if(getdvarint(@ "hash_742caa13b3c2e685")) {
    return;
  }

  spawnlogic::function_6dbabb72223a4bca();
  spawnlogic::setactivespawnlogic(#"default");
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnlogic::function_3cdbb94b81729d5f(spawnkey);
  } else {
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_attackers", "mp_tdm_spawn_allies_start", game["attackers"]);
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_defenders", "mp_tdm_spawn_axis_start", game["defenders"]);
    spawnlogic::function_17e08e497a9b4136(#"primary", #"primary", "mp_tdm_spawn");
    spawnlogic::function_17e08e497a9b4136(#"fallback", #"fallback", "mp_tdm_spawn_secondary", 1);
  }

  spawnlogic::finalizemap();
}

function getspawnpoint() {
  if(self.var_f29dc93306875523) {
    var_7d179594e9b9d748 = "tutorial_" + self.var_f29dc93306875523;

    if(var_7d179594e9b9d748 == "tutorial_move") {
      sourceent = level.var_35268b5c3c846214;
    } else {
      sourceent = self.var_b5e25f53db98a707;
    }

    if(sourceent) {
      return {
        #index: 1, #angles: sourceent.angles ?? self.angles ?? (0, 0, 0), #origin: sourceent.origin
      };
    }
  }

  return spawnlogic::function_3f9d5fcfb93d4190(self);
}

function onspawnplayer(spawndata) {}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  common::oncommonnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);
}

function onplayerconnect(player) {
  player endon(#"disconnect");
  player waittill(#"spawned");

  for(i = 0; i < level.var_67361f68db6dcf34.size; i++) {
    if(!level.var_67361f68db6dcf34[i]) {
      player.var_349ee6f8c30659f1 = i;
      level.var_67361f68db6dcf34[i] = 1;
      break;
    }
  }

  assert(isDefined(player.var_349ee6f8c30659f1), "<dev string:x24>");

  if(!isDefined(player.var_349ee6f8c30659f1)) {
    return;
  }

  player class::function_e84a99f0f4904c66();
  player.pers["gamemodeLoadout"] = level.var_a43af749038e1a62;
  primaryweapon = player.pers["gamemodeLoadout"]["loadoutPrimary"];
  secondaryweapon = player.pers["gamemodeLoadout"]["loadoutSecondary"];
  player loadweaponsforplayer([primaryweapon, secondaryweapon], 1);
  namespace_21d86dfc5d377d8a::onplayerconnect(player);
  player namespace_5a75cabd00ec95ef::onplayerconnect();
}

function private onplayerdisconnect(player) {
  if(isDefined(player.var_349ee6f8c30659f1)) {
    level.var_67361f68db6dcf34[player.var_349ee6f8c30659f1] = 0;
  }

  namespace_21d86dfc5d377d8a::onplayerdisconnect(player);
  player namespace_5a75cabd00ec95ef::onplayerdisconnect();
}

function shouldgamelobbyremainintact() {
  axisscore = int(game["teamScores"]["axis"]);
  alliesscore = int(game["teamScores"]["allies"]);
  differential = axisscore - alliesscore;
  return differential < 10;
}

function private function_d96e2971c87e276a() {
  assert(!isDefined(level.var_a43af749038e1a62), "<dev string:x4f>");
  level.var_a43af749038e1a62 = [];
  level.var_a43af749038e1a62["loadoutPrimary"] = "rex_me_fists_mp";
  level.var_a43af749038e1a62["loadoutPrimaryAttachment"] = "none";
  level.var_a43af749038e1a62["loadoutPrimaryAttachment2"] = "none";
  level.var_a43af749038e1a62["loadoutPrimaryCamo"] = "none";
  level.var_a43af749038e1a62["loadoutPrimaryReticle"] = "none";
  level.var_a43af749038e1a62["loadoutPrimaryVariantID"] = 0;
  level.var_a43af749038e1a62["loadoutEquipmentPrimary"] = "none";
  level.var_a43af749038e1a62["loadoutEquipmentSecondary"] = "none";
  level.var_a43af749038e1a62["loadoutSuper"] = "none";
  level.var_a43af749038e1a62["loadoutStreakType"] = "assault";
  level.var_a43af749038e1a62["loadoutKillstreak1"] = "none";
  level.var_a43af749038e1a62["loadoutKillstreak2"] = "none";
  level.var_a43af749038e1a62["loadoutKillstreak3"] = "none";
  level.var_a43af749038e1a62["loadoutUsingSpecialist"] = 1;
  level.var_a43af749038e1a62["loadoutPerks"] = ["specialty_warhead"];
  level.var_a43af749038e1a62["loadoutExtraPerks"] = ["specialty_null"];
  level.var_a43af749038e1a62["loadoutGesture"] = "playerData";
  level.var_a43af749038e1a62["loadoutFieldUpgrade1"] = "none";
  level.var_a43af749038e1a62["loadoutFieldUpgrade2"] = "none";
}