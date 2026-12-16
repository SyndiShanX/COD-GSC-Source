/*****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\conf.gsc
*****************************************/

#using script_11083f13727030d8;
#using script_353e34c229ca1589;
#using script_37a945f9ae16cee7;
#using script_3c8ea7f78632414c;
#using script_45dbfb1869cdd1bd;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_596b87215f1ff115;
#using scripts\mp\common\equipment\temp_v.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\common\callbacks;
#using scripts\mp\codcasterclientmatchdata;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\persistence;
#using scripts\mp\spawnlogic;

#namespace conf;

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
  level.var_d26b0e3f803ec32f = &function_d26b0e3f803ec32f;
  level.delayleadtakendialog = 0.25;
  level.conf_fx["vanish"] = loadfxasset(level.dogtagdata.var_ce8f83aec7bb9f4 ?? "");

  if(game_utility::getgametype() == "conf_v") {
    level.var_5b4b6d7aef345c0e = 1;
  }
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  level.scoreconfirm = getmatchrulesdata("confData", "pointsPerConfirm") ?? 1;
  level.scoredeny = getmatchrulesdata("confData", "pointsPerDeny") ?? 0;
  level.killstreakconfirmed = getmatchrulesdata("confData", "killstreakConfirmed") ?? 0;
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
    game_utility_mp::setobjectivetext(entry, &"objectives/conf");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/conf");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/conf_score");
    }

    game_utility_mp::setobjectivehinttext(entry, &"objectives/conf_hint");
  }

  initspawns();

  if(level.dogtagsenabled) {
    level.dogtagallyonusecb = &dogtagallyonusecb;
    level.dogtagenemyonusecb = &dogtagenemyonusecb;
  } else {
    collectibles::initialize();
    callback::add(#"hash_88faf14222e9c0e2", &function_ea0c2104ac949e8e);
    callback::add(#"hash_64d5ef3aec7665f8", &function_616ab6b4ec977c84);
    callback::add(#"hash_163ce3e6ccfcab8d", &function_6402fe41e96c7cad);
  }

  if(function_af97119c53ff9092()) {
    halfscore = int(game_utility_mp::getscorelimit() / 2);

    foreach(team in level.teamnamelist) {
      function_b38d64e2ddc0d075(team, halfscore);
    }
  }

  thread function_d8499e5cde081c3a();
}

function initspawns() {
  spawnlogic::setactivespawnlogic(#"default");
  spawnlogic::function_6dbabb72223a4bca();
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

function updategametypedvars() {
  common::updatecommongametypedvars();
  setdynamicdvar(@ "scr_conf_promode", 0);
}

function getspawnpoint() {
  return spawnlogic::function_3f9d5fcfb93d4190(self);
}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  common::oncommonnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);
}

function onspawnplayer(spawndata) {
  hud_message::function_ef4318a0090caa0f(#"kill_collect_tags");
}

function function_d26b0e3f803ec32f(team) {
  assert(isDefined(team));
  scorelimit = 10;
  var_d262c35ec7ded597 = level.roundscorelimit - getteamscore(team);

  if(var_d262c35ec7ded597 <= scorelimit) {
    return true;
  }

  return false;
}

function function_d8499e5cde081c3a() {
  self endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_46a6b424af6acbc2") != 0) {
      gamescore::giveteamscoreforobjective("<dev string:x24>", getdvarint(@ "hash_46a6b424af6acbc2"), 0);
      break;
    } else if(getdvarint(@ "hash_86e14326e43c0115") != 0) {
      gamescore::giveteamscoreforobjective("<dev string:x2b>", getdvarint(@ "hash_86e14326e43c0115"), 0);
      break;
    }

    wait 1;
  }

  setdevdvar(@ "hash_46a6b424af6acbc2", 0);
  setdevdvar(@ "hash_86e14326e43c0115", 0);
  thread function_d8499e5cde081c3a();
}

function private function_ea0c2104ac949e8e(params) {
  namespace_26d230c726563961::function_28103d3430792dce(params.spawn_origin, #"hash_ee195756a9b23203");
}

function private function_616ab6b4ec977c84(params) {
  namespace_26d230c726563961::function_28103d3430792dce(params.player.origin, #"hash_1be800946eae34dc");

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(params.player))) {
    if(isDefined(params.player.leaderboarddata["denied"])) {
      params.player.leaderboarddata["denied"] = params.player.leaderboarddata["denied"] + 1;
    }

    if(isDefined(level.leaderboardfunc["denied"])) {
      [[level.leaderboardfunc["denied"]]](params.player, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x30>");

    if(isDefined(params.player.pers["denied"])) {
      params.player.pers["denied"] = params.player.pers["denied"] + 1;
    }
  }

  params.player persistence::statsetchild("round", "denied", params.player.pers["denied"]);
  dogtagallyonusecb(params.player);
}

function private function_6402fe41e96c7cad(params) {
  namespace_26d230c726563961::function_28103d3430792dce(params.player.origin, #"hash_4a078520bceaa1e8");

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(params.player))) {
    if(isDefined(params.player.leaderboarddata["confirmed"])) {
      params.player.leaderboarddata["confirmed"] = params.player.leaderboarddata["confirmed"] + 1;
    }

    if(isDefined(level.leaderboardfunc["confirmed"])) {
      [[level.leaderboardfunc["confirmed"]]](params.player, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x30>");

    if(isDefined(params.player.pers["confirmed"])) {
      params.player.pers["confirmed"] = params.player.pers["confirmed"] + 1;
    }
  }

  params.player persistence::statsetchild("round", "confirmed", params.player.pers["confirmed"]);
  dogtagenemyonusecb(params.player);
}

function dogtagallyonusecb(player) {
  if(isPlayer(player)) {
    player stats::setextrascore1(player.pers["denied"], "denied");
    player gamescore::giveteamscoreforobjective(player.pers["team"], level.scoredeny, 0);

    if(function_4a6c38a05e6fc7f7()) {
      player givesuper();
    }

    player thread function_c3c6a729ca46502a();
  }
}

function private function_c3c6a729ca46502a() {
  self notify(#"hash_c29ec9a990f4d2ee");
  self endon(#"hash_c29ec9a990f4d2ee");
  self endon(#"disconnect");

  if(!isDefined(self.var_1ff1f3e81c4017f)) {
    self.var_1ff1f3e81c4017f = 0;
  }

  self.var_1ff1f3e81c4017f += 1;
  wait 2;

  if(self.var_1ff1f3e81c4017f >= 5) {
    thread points::doscoreevent(#"mode_kc_mass_deny");
  }

  self.var_1ff1f3e81c4017f = undefined;
}

function dogtagenemyonusecb(player) {
  if(isPlayer(player)) {
    player dialog::leaderdialogonplayer(#"kill_confirmed", undefined, undefined, undefined, 4);
    player stats::setextrascore0(player.pers["confirmed"], "confirmed");

    if(function_4a6c38a05e6fc7f7()) {
      player givesuper();
    }

    if(level.killstreakconfirmed) {
      if(!isDefined(player.perks["specialty_killstreak_to_scorestreak"])) {
        player killstreaks::givestreakpoints(#"capture", 1, 0);
      } else {
        player killstreaks::givestreakpoints(#"capture", 1, 150);
      }
    }

    player codcasterclientmatchdata::function_8ecc753b54a5740f(15, 1);
  }

  player gamescore::giveteamscoreforobjective(player.pers["team"], level.scoreconfirm, 0);

  if(function_af97119c53ff9092()) {
    otherteam = team_utility::getotherteam(player.pers["team"]);
    newenemyscore = getteamscore(player.pers["team"]);
    function_b38d64e2ddc0d075(otherteam, game_utility_mp::getscorelimit() - newenemyscore);
  }
}

function givesuper() {
  temp_v::function_b6bc6293e5bcfc9a();
}

function function_af97119c53ff9092() {
  return game_utility::getgametype() == "conf_tw";
}

function function_4a6c38a05e6fc7f7() {
  return game_utility::getgametype() == "conf_v";
}

function function_b38d64e2ddc0d075(team, score) {
  gamescore::setteamscore(team, score, 0);
  level notify(#"update_team_score", team, score);
}