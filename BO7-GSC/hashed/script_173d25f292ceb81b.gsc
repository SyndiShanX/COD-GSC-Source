/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_173d25f292ceb81b.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_26ccbfe3954cacf4;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_utility.gsc;
#using scripts\mp\br\gametypes\br_spawnrespawn.gsc;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\flags;
#using scripts\mp\loot\common_item_redeploy_token;
#using scripts\mp\playerlogic;

#namespace namespace_dbe39b5552754770;

function function_1fd0c1b4145222f1() {
  return getdvarint(@ "hash_c9c26bc31266dadb", 0);
}

function init() {
  if(!function_1fd0c1b4145222f1()) {
    return;
  }

  utility::registersharedfunc(#"gametype", #"getdefaultloadout", &getdefaultloadout);
  utility::registersharedfunc(#"gametype", #"hash_c16e26abbcb3752f", &function_22cb162d3517d39d);
  utility::registersharedfunc(#"gametype", #"mayconsiderplayerdead", &mayconsiderplayerdead);
  utility::registersharedfunc(#"gametype", #"isteameliminated", &isteameliminated);
  utility::registersharedfunc(#"gametype", #"hash_7ef8ba2c02fa6180", &function_9d446d79ac755427);
  utility::registersharedfunc(#"gametype", #"onplayerkilled", &onplayerkilled);
  level thread initpostmain();
}

function initpostmain() {
  waitframe();
  level.brgametype.respawnenable = 1;
}

function getdefaultloadout() {
  respawnloadout = br_spawnrespawn::function_a4305f2e039b471e();
  return respawnloadout[0];
}

function function_6973e22363642362() {
  noextraammo = 0;

  if(isDefined(level.respawnloadout)) {
    if(isDefined(level.br_circle) && isDefined(level.br_circle.circleindex)) {
      if(level.br_circle.circleindex == level.respawnloadout.size - 1) {
        noextraammo = 1;
      }
    }
  }

  return noextraammo;
}

function function_22cb162d3517d39d() {
  return manager::SurvivalCurveMayConsiderBotDead(self);
}

function isteameliminated(team) {
  result = 1;

  if(manager::isenabled()) {
    result = manager::isteameliminated(team);
  }

  foreach(player in teams::getteamdata(team, "players")) {
    if(isalive(player) || player br_public::hasrespawntoken()) {
      result = 0;
      break;
    }
  }

  return result;
}

function mayconsiderplayerdead(player) {
  if(flags::gameflag("prematch_done") && flags::gameflag("prematch_fade_done")) {
    if(isbot(player) && function_a18f970a934462b7()) {
      player namespace_2afd1329f38a0c5e::function_16ab0a48337237ef();
    }

    if(player br_public::hasrespawntoken()) {
      player thread waitrespawn();
      br_utility::markplayeraseliminated(player);
    }
  }

  return true;
}

function waitrespawn() {
  if(!level.brgametype.respawnenable) {
    return;
  }

  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");
  player showrespawntimer();
  player.respawndelay = getrespawndelay();
  function_49c11ecb1e26d264(player.respawndelay);

  while(player.respawndelay > 0) {
    if(isalive(player)) {
      player.respawndelay = 0;
    } else {
      function_49c11ecb1e26d264(player.respawndelay);
    }

    player br_public::updatebrscoreboardstat("respawnInSeconds", player.respawndelay);

    if(player.respawndelay <= 5) {
      player playsoundtoplayer("ui_mp_resurgence_timer_quarter_sec", player);
    } else if(player.respawndelay <= 10) {
      player playsoundtoplayer("ui_mp_resurgence_timer_half_sec", player);
    } else if(player.respawndelay % 4 == 2) {
      player playsoundtoplayer("ui_mp_resurgence_timer", player);
    } else {
      player playsoundtoplayer("ui_mp_resurgence_timer_tick", player);
    }

    wait 1;
    player.respawndelay--;
  }

  player hiderespawntimer();
  player function_49c11ecb1e26d264(0);
  player br_public::updatebrscoreboardstat("respawnInSeconds", 0);

  if(!isalive(player)) {
    player thread doingrespawn(level.teamdata[player.team]["alivePlayers"]);
  }
}

function getrespawndelay() {
  if(!function_a18f970a934462b7()) {
    return getdvarint(@ "hash_4c44a2bf84e757d1", 8);
  }

  return getdvarint(@ "hash_38eaace6346da179", 2);
}

function hiderespawntimer() {
  currentvalue = self getclientomnvar("ui_resurgenceRespawnTimer");
  newvalue = currentvalue &~16384;
  self setclientomnvar("ui_resurgenceRespawnTimer", newvalue);
}

function showrespawntimer() {
  currentvalue = self getclientomnvar("ui_resurgenceRespawnTimer");
  newvalue = currentvalue | 16384;
  self setclientomnvar("ui_resurgenceRespawnTimer", newvalue);
}

function function_49c11ecb1e26d264(value) {
  assert(value <= 16383);
  currentvalue = self getclientomnvar("ui_resurgenceRespawnTimer");
  otherbits = currentvalue &~16383;
  newvalue = otherbits | value;
  self setclientomnvar("ui_resurgenceRespawnTimer", newvalue);
}

function doingrespawn(aliveteammates) {
  assert(isDefined(self), "<dev string:x24>");
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");
  player notify(#"hash_d0f2eb189feee4b8");

  if(player.respawningfromtoken) {
    return 0;
  }

  player.respawningfromtoken = 1;
  player namespace_2afd1329f38a0c5e::function_16ab0a48337237ef();
  player playerlogic::addtoalivecount("arcade_royale");
  br_utility::unmarkplayeraseliminated(player);
  respawnstruct = function_62dff2abe80e7f15(aliveteammates);
  player.var_1be091ba55db848e = "arcade_royale";
  player br_spawnrespawn::br_doingrespawn(undefined, respawnstruct);
}

function function_62dff2abe80e7f15(aliveteammates) {
  rs = br_spawnrespawn::function_1ecfc7c6647ddf97(&respawncleanup, "br_ac130_flyby", undefined);
  rs br_spawnrespawn::function_ecc6ed28c3fae86b(&prerespawn);
  rs.optparams.aliveteammates = aliveteammates;
  return rs;
}

function prerespawn(optparams) {
  hiderespawntimer();
  return false;
}

function respawncleanup(optparams) {
  self notify(#"resurgenceRespawn");
  self.health = self.maxhealth;
  val::set("resurgenceRespawn", "player_for_spawn_logic", 0);
  br_public::updatebrscoreboardstat("isRespawning", 0);
}

function function_9d446d79ac755427(deathdata) {
  if(!getdvarint(@ "hash_e07243410e9b2958", 1) && function_a18f970a934462b7() && deathdata.victim br_public::hasrespawntoken()) {
    return 0;
  }
}

function function_a18f970a934462b7() {
  return level.br_circle.circleindex >= level.br_level.br_circlecenters.size - level.br_level.br_movingcirclecount - 1;
}

function onplayerkilled(deathdata) {
  if(!level.br_prematchstarted) {
    return;
  }

  if(level.gameended) {
    return;
  }

  attacker = deathdata.attacker;
  victim = deathdata.victim;

  if(!isPlayer(victim)) {
    return;
  }

  if(!isDefined(attacker)) {
    attacker = victim;
  }

  if(!isPlayer(attacker)) {
    return;
  }

  circleindex = level.br_circle.circleindex ?? 0;
}