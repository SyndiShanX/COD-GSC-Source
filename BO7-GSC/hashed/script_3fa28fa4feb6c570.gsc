/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3fa28fa4feb6c570.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_gametype_resurgence.gsc;
#using scripts\mp\loot\common_kiosk.gsc;
#using scripts\mp\currency.gsc;
#using script_53d999e26576a580;
#using script_6395e6ab2f9d20a6;
#using script_d661692006989e6;
#using scripts\common\callbacks;
#using scripts\common\omnvar_utility;
#using scripts\common\utility;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;

#namespace rapid_surge;

function autoexec main() {
  utility::flag_wait("br_init");
  init();
}

function init() {
  level.brgametype.var_7d82cf003e8136df = level.gametypebundle.var_2613652964fd7563;

  if(!level.brgametype.var_7d82cf003e8136df || getdvarint(@ "hash_4c4b39de0d82265e", 0) == 1) {
    return;
  }

  level.brgametype.var_f2f0c12e7018ba68 = getdvarfloat(@ "hash_72c23e37f3fdaaff", level.gametypebundle.var_f2f0c12e7018ba68);
  level.brgametype.var_c0312dba53dde18d = getdvarfloat(@ "hash_590d41d592f1a3ce", level.gametypebundle.var_c0312dba53dde18d);
  level callback::add("scripted_item_used", &function_aed4f9542b232b09);
  level callback::add("scripted_item_can_use", &function_d54c58917520180);
  level callback::add("scripted_item_can_autouse", &function_6b26d29769ec991);
  level callback::add(#"hash_a20e721cf931b9d0", &function_3fbb5b47b6bb11d);
  level callback::add(#"on_squad_wiped", &function_166b73f0a1d17909);
  level callback::add(#"hash_eff572fcb538519d", &function_b8d2f1a57e6bb277);
  utility::registersharedfunc(#"rapid_surge", #"hash_5af7b1c6edbcedf0", &function_ac311c0653475921);
  utility::registersharedfunc(#"gametype", #"resurgencedisable", &function_1412664f5a522f48);
  utility::registersharedfunc(#"gametype", #"hash_f858d01d5bc62840", &function_9c154acc294d5343);
  function_32709a2b22617486();
}

function function_32709a2b22617486() {
  game["dialog"]["rare_wzan_orrt"] = "rare_wzan_orrt";
  game["dialog"]["rare_wzan_mrrt"] = "rare_wzan_mrrt";
}

function function_d54c58917520180(params) {
  if(!isPlayer(self)) {
    return 0;
  }

  return function_62b2f89e61cfbd1a();
}

function function_6b26d29769ec991(params) {
  return function_d54c58917520180(params);
}

function function_62b2f89e61cfbd1a() {
  if(function_8f322b605ff7d64f(self.team) == 0 && level.brgametype.var_c0312dba53dde18d != 0) {
    return true;
  }

  if(function_21bc75c28d32e0ac() < level.brgametype.var_c0312dba53dde18d) {
    return true;
  }

  if(!level.brgametype.respawnenable) {
    return true;
  }

  return false;
}

function private function_aed4f9542b232b09(params) {
  var_d71d78b875003639 = params.bundle.ref == "wz_consumable_rapid_surge";
  var_be30764230341fa1 = params.var_7a6920acc86cb305;

  if(!var_d71d78b875003639 && !var_be30764230341fa1 || !isDefined(self)) {
    return;
  }

  if(!level.brgametype.respawnenable) {
    function_9ebc6e882d3d7045(1, 200);
    return;
  }

  playerteam = self.team;
  var_ba213bb303aaa05d = function_8f322b605ff7d64f(playerteam) + 1;
  teams::setteamdata(playerteam, "rapid_surge_count", var_ba213bb303aaa05d);
  reduction = function_21bc75c28d32e0ac();
  var_5ca1f616bf6b0a8c = int(reduction * 100);
  var_76834fcc05278b06 = !function_62b2f89e61cfbd1a();
  hud_util::showsplashtoteam(playerteam, var_76834fcc05278b06 ? "br_resurgence_rapid_surge_pickup_max" : "br_resurgence_rapid_surge_pickup", var_5ca1f616bf6b0a8c);
  var_cffb597d14f196c1 = !var_76834fcc05278b06 ? "rare_wzan_orrt" : "rare_wzan_mrrt";
  br_public::brleaderdialogplayer(var_cffb597d14f196c1, self, 1, 0, 0, undefined, "dx_br_brrr_");
  teamplayers = teams::getteamdata(playerteam, "players");
  var_40360acc07f5fa82 = function_62b2f89e61cfbd1a();
  var_e7194db7435910db = int(br_gametype_resurgence::getrespawndelay(1) * level.brgametype.var_f2f0c12e7018ba68);
  br_gametype_resurgence::function_2744f34fc84b001e(self, var_e7194db7435910db, #"hash_4dea8b0c0d593017");

  foreach(player in teamplayers) {
    player omnvar_utility::function_85d5f88af471ac4b(o "ui_rapid_surge_token", 0, 3, var_ba213bb303aaa05d);

    if(!var_40360acc07f5fa82) {
      player omnvar_utility::function_85d5f88af471ac4b(o "ui_rapid_surge_token", 3, 1, 1);
    }
  }

  return 1;
}

function function_8f322b605ff7d64f(playerteam) {
  if(!level.brgametype.var_7d82cf003e8136df) {
    return 0;
  }

  if(!teams::function_b00ab7e503f33379(playerteam, "rapid_surge_count")) {
    teams::setteamdata(playerteam, "rapid_surge_count", 0);
    return 0;
  }

  return teams::getteamdata(playerteam, "rapid_surge_count");
}

function function_21bc75c28d32e0ac() {
  var_ed98ccd07bbfc2d9 = function_8f322b605ff7d64f(self.team);
  return min(var_ed98ccd07bbfc2d9 * level.brgametype.var_f2f0c12e7018ba68, level.brgametype.var_c0312dba53dde18d);
}

function function_ac311c0653475921(respawndelay) {
  if(!level.brgametype.var_7d82cf003e8136df) {
    return 1;
  }

  reduction = function_21bc75c28d32e0ac();
  var_53192402058b828f = int(ceil(respawndelay * (1 - reduction)));
  return var_53192402058b828f;
}

function function_166b73f0a1d17909(params) {
  if(getdvarint(@ "hash_eceb1a6479bb3cea", 0) == 0) {
    return;
  }

  victim = params.victim;

  if(function_8f322b605ff7d64f(victim.team) > 0) {
    spawnoptions = common_item::function_65c7b093a7001815(victim.origin, victim.angles);
    item = level common_item::items_spawnitemfromscriptable("brloot_rapid_surge", 1, spawnoptions);
    lootid = common_item::items_getlootidfromref("wz_consumable_rapid_surge");
    typestring = common_item::function_9deb822f286163b1(lootid);
    victim common_item::function_bcf1c4a4473d9e79(lootid, undefined, undefined, undefined, undefined, typestring, undefined, undefined, item.type, item.origin, item.count);
  }
}

function function_1412664f5a522f48() {
  foreach(player in level.players) {
    player function_295b289f2e6b2e23();
    player setclientomnvar(o "ui_rapid_surge_token", 0);
  }

  foreach(team, data in level.teamdata) {
    if(teams::function_b00ab7e503f33379(team, "rapid_surge_count")) {
      teams::setteamdata(team, "rapid_surge_count", 0);
    }
  }

  common_kiosk::function_8e75a0bbf4978d44("rapid_surge");
}

function private function_295b289f2e6b2e23() {
  var_ed98ccd07bbfc2d9 = function_8f322b605ff7d64f(self.team);

  if(var_ed98ccd07bbfc2d9 > 0) {
    function_9ebc6e882d3d7045(var_ed98ccd07bbfc2d9, 50);
  }
}

function private function_9ebc6e882d3d7045(var_400fd5601ee45aca, var_e6b878c3d9cf6e38) {
  if(br::isbrteameliminated(self.team)) {
    return;
  }

  var_e3d042d225e57659 = var_400fd5601ee45aca * var_e6b878c3d9cf6e38;
  currency::add_currency_amount("cash", var_e3d042d225e57659, "rapid_surge_token_conversion");
  lower_message::setlowermessageomnvar("br_rapid_surge_conversion", undefined, 3);
  item_currency::function_b3dc7865b2c24da2(var_e3d042d225e57659);
}

function function_3fbb5b47b6bb11d(params) {
  return level.brgametype.var_7d82cf003e8136df && !level.brgametype.respawnenable && params.itemkey == "rapid_surge";
}

function function_9c154acc294d5343(type, value, team, rewardorigin, rewardangles, rewardscriptable, players, squadindex, var_c23fb958032d4041) {
  if(getdvarint(@ "hash_403d4560793c6162", 0) == 1 && value == "brloot_rapid_surge") {
    if(var_c23fb958032d4041 function_62b2f89e61cfbd1a()) {
      var_8a46f44130a441d9 = {
        #var_7a6920acc86cb305: 1
      };
      var_c23fb958032d4041 function_aed4f9542b232b09(var_8a46f44130a441d9);
    }
  }
}

function function_b8d2f1a57e6bb277(params) {
  if(getdvarint(@ "hash_403d4560793c6162", 0) == 1) {
    var_97e554b96f8ee2c6 = params.rewards["callback"];

    if(!isDefined(var_97e554b96f8ee2c6)) {
      return;
    }

    var_ba4a62a813774038 = var_97e554b96f8ee2c6 == "brloot_rapid_surge";
    var_40360acc07f5fa82 = params.player function_62b2f89e61cfbd1a();

    if(var_ba4a62a813774038 && var_40360acc07f5fa82) {
      var_f66479ce4f72eae6 = teams::getteamdata(params.player.team, "players");
      namespace_5c4d20478f7c27fb::displaysplashtoplayers(var_f66479ce4f72eae6, "br_vip_quest_you_killed_the_vip_rapid_surge");
      return 1;
    }
  }

  return 0;
}