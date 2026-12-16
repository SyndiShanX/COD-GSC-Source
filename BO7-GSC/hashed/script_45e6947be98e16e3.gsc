/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_45e6947be98e16e3.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using script_27af1dac0930f28e;
#using script_2f981f68661d5e1a;
#using script_35ee5e2cef30eea2;
#using script_5dfa1fb6b030bdcb;
#using script_61565a6c1fdee6ac;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using script_782ed84671b152fb;
#using script_b5c3028255f05a7;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\gamelogic;

#namespace namespace_727c07157c884ff5;

function init() {
  level.var_11133cb0607b498f = level.var_11133cb0607b498f ?? {};
  level.var_11133cb0607b498f.var_676d11a91d9e3069 = [];
  level.var_11133cb0607b498f.var_676d11a91d9e3069["isOnGround"] = &function_bbfa84d08a937f5;
  level.var_11133cb0607b498f.var_676d11a91d9e3069["isPlayerSafeAnywhere"] = &function_6471b7a984eb7e87;
  level.var_11133cb0607b498f.var_676d11a91d9e3069["playerGotArmorPlates"] = &playerGotArmorPlates;
  level.var_11133cb0607b498f.var_676d11a91d9e3069["validateCondDataIsTrue"] = &validateCondDataIsTrue;
  level.var_11133cb0607b498f.var_676d11a91d9e3069["validateCondDataValue"] = &validateCondDataValue;
  level.var_11133cb0607b498f.var_676d11a91d9e3069["validateCircleIndex"] = &validateCircleIndex;
  level.var_11133cb0607b498f.var_676d11a91d9e3069["trackLuiNotifyServerMessage"] = &trackLuiNotifyServerMessage;
  level.var_11133cb0607b498f.var_676d11a91d9e3069["IsLootNearPlayer"] = &IsLootNearPlayer;
  level.var_11133cb0607b498f.var_676d11a91d9e3069["hasTeammateEliminated"] = &hasTeammateEliminated;
  level.var_11133cb0607b498f.var_676d11a91d9e3069["hasEnoughMoney"] = &hasEnoughMoney;
  level.var_11133cb0607b498f.var_676d11a91d9e3069["isPlayerFreeFalling"] = &isPlayerFreeFalling;
}

function validateCondDataIsTrue(params) {
  var_48f40acb84a2265c = namespace_70ebaadbdb24c64d::function_cc2f74a7cb8daa12(params.var_891c1e15e69a5293);
  return var_48f40acb84a2265c && var_48f40acb84a2265c[params.datakey];
}

function validateCondDataValue(params) {
  var_48f40acb84a2265c = namespace_70ebaadbdb24c64d::function_cc2f74a7cb8daa12(params.var_891c1e15e69a5293);
  result = var_48f40acb84a2265c && isDefined(var_48f40acb84a2265c[params.datakey]) && var_48f40acb84a2265c[params.datakey] == params.var_9b3000a2f37ff90f;
  return result;
}

function playerGotArmorPlates(params) {
  return armor::function_22290101992e4874() > 0;
}

function validateCircleIndex(params) {
  return level.br_circle.circleindex == params.var_9b3000a2f37ff90f;
}

function trackLuiNotifyServerMessage(params) {
  var_48f40acb84a2265c = namespace_70ebaadbdb24c64d::function_cc2f74a7cb8daa12(params.var_891c1e15e69a5293);
  var_7783c2a7ef3bc71d = var_48f40acb84a2265c[params.datakey];

  if(!isDefined(var_7783c2a7ef3bc71d)) {
    var_48f40acb84a2265c[params.datakey] = 0;
    thread function_14731f7b24eae3ce(params);
  }

  return var_7783c2a7ef3bc71d;
}

function private function_14731f7b24eae3ce(params) {
  self endon(#"disconnect");
  level endon(#"game_end");
  assert(isDefined(self));

  while(true) {
    self waittill(#"luinotifyserver", message, value);
    datakey = params.datakey;

    if(message == datakey) {
      var_48f40acb84a2265c = namespace_70ebaadbdb24c64d::function_cc2f74a7cb8daa12(params.var_891c1e15e69a5293);
      var_48f40acb84a2265c[datakey] = 1;
      break;
    }
  }
}

function IsLootNearPlayer(params) {
  foreach(var_2c67cce493677bbe in params.var_dec8a38453275dcb) {
    var_9b63abffb10d8f58 = getlootscriptablearrayinradius(var_2c67cce493677bbe.loot, undefined, self.origin, params.var_9b3000a2f37ff90f);

    if(var_9b63abffb10d8f58 && var_9b63abffb10d8f58.size > 0) {
      return true;
    }
  }

  return false;
}

function hasTeammateEliminated(params) {
  if(!self.team) {
    return;
  }

  foreach(player in teams::getteamdata(self.team, "players")) {
    if(player != self && player.br_iseliminated) {
      return 1;
    }
  }

  return 0;
}

function hasEnoughMoney(params) {
  return self.plundercount * 10 >= params.var_9b3000a2f37ff90f;
}

function function_76035c8e0ac4b5f0(params) {
  assert(isDefined(params));
  assert(isDefined(params.circleindex));
  return level.br_circle.circleindex >= params.circleindex;
}

function function_b1c7685ac37709ee(params) {
  assert(isDefined(params));
  assert(isDefined(params.var_cb5bf8ec0dfc02a7));
  dangercircleradius = level.br_circle.dangercircleent.origin[2];
  return dangercircleradius > params.var_cb5bf8ec0dfc02a7;
}

function function_616b36694e0a4d5() {
  if(function_88f70b445cbda9b1()) {
    foreach(ally in self.nearbyallies) {
      if(ally.inlaststand) {
        return true;
      }
    }
  }

  return false;
}

function function_c04cf3b0a1df4691() {
  if(function_98154fcb15750955()) {
    foreach(enemy in self.nearbyenemies) {
      if(enemy.inlaststand) {
        return true;
      }
    }
  }

  return false;
}

function function_ab3300532cd9a40f(dist) {
  if(br_gametypes::isfeaturedisabled(#"kiosk") || !isDefined(level.var_4ace53e164079136.instances)) {
    return false;
  }

  buystation = function_47c86977a18df38b(level.var_4ace53e164079136.instances, self.origin, dist);

  if(isDefined(buystation)) {
    self.var_11133cb0607b498f.var_7a972ebbd8010f53 = buystation;
    return true;
  }

  return false;
}

function function_4e28a5536a8acba2(params) {
  assert(isDefined(params));
  assert(isDefined(params.var_dd6175144d8931a8));
  return function_ab3300532cd9a40f(params.var_dd6175144d8931a8);
}

function function_282b0d131dd79a82() {
  self.var_11133cb0607b498f.grounddrops = ftue_loadout::function_70e44dcf20375ded();

  foreach(grounddrops in self.var_11133cb0607b498f.grounddrops) {
    if(isDefined(grounddrops) && isDefined(grounddrops.team) && grounddrops.team == self.team) {
      return true;
    }
  }

  return false;
}

function function_3fd61caeed3a4449(params) {
  assert(isDefined(params));
  assert(isDefined(params.var_a2ee575af77bbb3e));

  if(self.var_11133cb0607b498f.grounddrops.size > 0) {
    foreach(loadoutdrop in self.var_11133cb0607b498f.grounddrops) {
      if(isDefined(loadoutdrop) && isDefined(loadoutdrop.team)) {
        if(loadoutdrop.team == self.team && distance(loadoutdrop.origin, self.origin) <= params.var_a2ee575af77bbb3e) {
          self.var_11133cb0607b498f.var_32628d2694a19b8 = loadoutdrop;
          return true;
        }
      }
    }
  }

  return false;
}

function function_40e1fe3b16a91e72(radius) {
  grounddrops = ftue_loadout::function_70e44dcf20375ded();

  if(!isDefined(grounddrops)) {
    return;
  }

  var_20ed50e6d49184f = sortbydistancecullbyradius(grounddrops, self.origin, radius);

  foreach(grounddrop in var_20ed50e6d49184f) {
    if(isDefined(grounddrop.team) && grounddrop.team == self.team) {
      self.var_11133cb0607b498f.grounddrops = grounddrops;
      self.var_11133cb0607b498f.var_32628d2694a19b8 = grounddrop;
      return 1;
    }
  }

  return 0;
}

function function_a148a17f534520ff() {
  return isDefined(self.var_11133cb0607b498f.var_32628d2694a19b8);
}

function function_eeb08902e747d826() {
  return self isshooting();
}

function function_8ed7e782cd39eee9() {
  return !function_eeb08902e747d826();
}

function function_10b2bb63a199e0a3(params) {
  expectedvalue = 1;

  if(isDefined(params) && isDefined(params.expectedvalue)) {
    expectedvalue = params.expectedvalue;
  }

  return expectedvalue == self.var_11133cb0607b498f.eventscondition["GulagStarted"].isactive;
}

function function_e11070f8c39b516() {
  return self.var_11133cb0607b498f.eventscondition["PlayerShotByEnemy"].isactive;
}

function function_4a9574cdba75b5d3() {
  return !function_e11070f8c39b516();
}

function function_6471b7a984eb7e87(params) {
  return !function_98154fcb15750955() && function_8ed7e782cd39eee9() && ftue_player::function_b940805bdd38cde7() && isalive(self);
}

function function_da24926f47408f3a(params) {
  expectedvalue = params.expectedvalue ?? 1;
  return expectedvalue == function_6471b7a984eb7e87();
}

function function_d6346b47316cfeca(params) {
  expectedvalue = params.expectedvalue ?? 1;
  return expectedvalue == (function_6471b7a984eb7e87() && ftue_movement::function_b637614feabc055f());
}

function function_748dffc202f20964(params) {
  expectedvalue = params.expectedvalue ?? 1;
  return self.var_748dffc202f20964 == expectedvalue;
}

function function_affdbc5a1801e01c() {
  return false;
}

function function_b80a8768d6ae141a() {
  if(self isspectatinganyone() && self getclientomnvar("ui_requestRedeployButton_state") > 1) {
    return true;
  }

  return false;
}

function function_f23b3081cd0fcfe0() {
  if(isDefined(self.var_11133cb0607b498f.var_ce53c4bce083d394.var_5043a2d01e658cc0)) {
    if(self.var_11133cb0607b498f.var_ce53c4bce083d394.var_5043a2d01e658cc0) {
      return true;
    }

    return false;
  }

  return false;
}

function function_98154fcb15750955() {
  nearbyenemies = getentitiesinradiusfrompartitiongrid(self.origin, 1000, createentitytypemask(["etype_player"]), [self]);
  return nearbyenemies && nearbyenemies.size > 0;
}

function function_594e989d11db31e4() {
  if(isDefined(self.var_bc5a0f9e5ec20e4e)) {
    return (self.var_bc5a0f9e5ec20e4e.size > 0);
  }

  return false;
}

function function_88f70b445cbda9b1() {
  if(isDefined(self.nearbyallies)) {
    return (self.nearbyallies.size > 0);
  }

  return false;
}

function function_f7e0f9f348708385() {
  if(!function_98154fcb15750955()) {
    return false;
  }

  foreach(currentenemy in self.nearbyenemies) {
    if(isDefined(currentenemy) && currentenemy isshooting()) {
      return true;
    }
  }

  return false;
}

function function_969703618e87966b() {
  return false;
}

function function_d1566269fe60d9a0() {
  if(!function_98154fcb15750955()) {
    return false;
  }

  foreach(currentenemy in self.nearbyenemies) {
    if(!isalive(currentenemy)) {
      self.var_11133cb0607b498f.var_ce53c4bce083d394.killedenemy = currentenemy;
      return true;
    }
  }

  return false;
}

function function_eb67b51ce22d2d0c() {
  if(self.var_11133cb0607b498f.var_bdcc1fed73c1b7fb.cashpicked) {
    return true;
  }

  return false;
}

function function_5b93b34229d4622a(params) {
  assert(isDefined(params));
  assert(isDefined(params.mindistance));
  assert(isDefined(params.maxdistance));
  mindistance = params.mindistance;
  maxdistance = params.maxdistance;

  for(i = 0; i < level.var_a0091bd8bb5fd717.var_c6b2d55070c7f917.size; i++) {
    cashlist = getlootscriptablearrayinradius(level.var_a0091bd8bb5fd717.var_c6b2d55070c7f917[i], undefined, self.origin, maxdistance);

    if(cashlist.size >= 1) {
      cash = cashlist[0];
      dist = distance2d(cash.origin, self.origin);

      if(dist >= mindistance) {
        self.var_11133cb0607b498f.var_bdcc1fed73c1b7fb.closedcash = cash;
        return true;
      }
    }
  }

  return false;
}

function function_d3d4cff7c7087f39() {
  self.var_11133cb0607b498f.var_bdcc1fed73c1b7fb.var_70cd990462dd48a6 = 1;
}

function function_e39a9c2b02f9a535(params) {
  assert(isDefined(params));
  assert(isDefined(params.expectedvalue));
  return params.expectedvalue == ftue_cash::function_8fb1f467dcab16c9(self.var_11133cb0607b498f.var_bdcc1fed73c1b7fb.closedcash);
}

function function_c78b9b134e8f22cf(params) {
  assert(isDefined(params));
  assert(isDefined(params.var_559bb6b61fbe6ea2));
  return function_e31421c7f6bbe724(self.var_11133cb0607b498f.var_ce53c4bce083d394.waypointposition, params.var_559bb6b61fbe6ea2, self.var_11133cb0607b498f.var_ce53c4bce083d394.waypointposition);
}

function function_7a60602f93e27687(params) {
  assert(isDefined(params));
  assert(isDefined(params.var_559bb6b61fbe6ea2));
  return function_c3c67edfef45b7f4(self.var_11133cb0607b498f.var_ce53c4bce083d394.waypointposition, params.var_559bb6b61fbe6ea2, self.var_11133cb0607b498f.var_ce53c4bce083d394.waypointposition);
}

function function_fae015843b69fbe8(params) {
  assert(isDefined(params));
  assert(isDefined(params.var_9e53da5ccf535707));
  return function_e31421c7f6bbe724(self.var_11133cb0607b498f.var_bdcc1fed73c1b7fb.waypointposition, params.var_9e53da5ccf535707, self.var_11133cb0607b498f.var_bdcc1fed73c1b7fb.waypoint);
}

function function_22bfa02c238151de() {
  return !isalive(self.var_11133cb0607b498f.var_15a355a64b7c4cbb.allydown);
}

function function_80920d1b7209ee97(allies) {
  if(!isDefined(allies)) {
    return;
  }

  foreach(ally in allies) {
    if(!isalive(ally)) {
      return ally;
    }
  }
}

function function_217acc5fadb2a0aa() {
  return function_80920d1b7209ee97(self.allallies);
}

function function_98bb6e823ac946d1() {
  return function_80920d1b7209ee97(self.nearbyallies);
}

function function_962a6f44d52089f6(params) {
  assert(isDefined(params));
  assert(isDefined(params.var_422ac04238675000));
  var_9ec2e30b282c56b9 = self.allallies;

  if(params.var_24242c77316ee796) {
    var_9ec2e30b282c56b9 = self.nearbyallies;
  }

  if(!isDefined(var_9ec2e30b282c56b9)) {
    return 0;
  }

  var_422ac04238675000 = params.var_422ac04238675000;

  foreach(ally in var_9ec2e30b282c56b9) {
    if(!isalive(ally)) {
      self.var_11133cb0607b498f.deadally = ally;
      return var_422ac04238675000;
    }

    if(!var_422ac04238675000) {
      return 1;
    }
  }

  return 0;
}

function function_aedb892a1c78e040() {
  if(isDefined(self.var_11133cb0607b498f.deadally) && ftue_player::function_de7cca2ef9bc611c(self, self.var_11133cb0607b498f.deadally)) {
    return false;
  }

  return true;
}

function function_11ef24d0e4aaf282() {
  wait 1;
  var_ca00d6ab058c8873 = self getcurrentprimaryweapon();

  foreach(notweapon in self.var_11133cb0607b498f.var_cf82970e3c0a2bc6.notweapons) {
    if(var_ca00d6ab058c8873.basename == notweapon) {
      return false;
    }
  }

  if(self.var_11133cb0607b498f.var_cf82970e3c0a2bc6.firstweapon != var_ca00d6ab058c8873) {
    return true;
  }

  return false;
}

function function_78bec54d64c6d014(params) {
  assert(isDefined(params));
  assert(isDefined(params.var_9d3132c8ba63a719));

  if(self.var_11133cb0607b498f.var_cdf8f9cd67258dc >= params.var_9d3132c8ba63a719) {
    return true;
  }

  return false;
}

function function_9909c3350df0537c(params) {
  assert(isDefined(params));
  assert(isDefined(params.var_3c253437b2ab5284));

  if(function_88f70b445cbda9b1()) {
    return (self.nearbyallies.size == params.var_3c253437b2ab5284);
  }

  return false;
}

function function_4641037497231bce() {
  if(function_88f70b445cbda9b1()) {
    foreach(ally in self.nearbyallies) {
      if(!ally isonground()) {
        return false;
      }
    }

    return true;
  }

  return false;
}

function function_bbfa84d08a937f5(params) {
  return self isonground();
}

function isPlayerFreeFalling(params) {
  return self isinfreefall();
}

function function_de4789026e8d795c(params) {
  returnvalue = self isvehicleactive();

  if(isDefined(params) && isDefined(params.expectedvalue)) {
    return (params.expectedvalue == returnvalue);
  }

  return returnvalue;
}

function function_ae55d906f194f6b2(params) {
  returnvalue = self isvehicleactive() && self == ftue_vehicles::function_441683b10aa68b57(self.vehicle);

  if(isDefined(params) && isDefined(params.expectedvalue)) {
    return (params.expectedvalue == returnvalue);
  }

  return returnvalue;
}

function function_a37c618069078107(params) {
  if(isDefined(self.var_11133cb0607b498f.var_5b3ecb2a43070915.var_8a09422cea9dd0a5.itemsdropped)) {
    if(isDefined(self.lootcachesopened)) {
      if(self.lootcachesopened == self.var_11133cb0607b498f.lootcachesopened) {
        return true;
      }
    } else if(self.var_11133cb0607b498f.lootcachesopened == 0) {
      return true;
    }
  }

  return false;
}

function function_d005d5cdba731b18(params) {
  returnvalue = gamelogic_mp::inprematch();

  if(isDefined(params) && isDefined(params.expectedvalue)) {
    return (params.expectedvalue == returnvalue);
  }

  return returnvalue;
}

function function_76f44af8b032d0b0(params) {
  if(level.allowarmor) {
    var_7c8a0aa7d85cbae6 = armor::function_22290101992e4874();

    if(var_7c8a0aa7d85cbae6 > 0) {
      return armor::caninsertarmor();
    }
  }

  return 0;
}

function function_3700200c8e51cdc2(params) {
  returnvalue = istrue(self.var_11133cb0607b498f.inventoryitemadded);

  if(isDefined(params) && isDefined(params.expectedvalue)) {
    return (params.expectedvalue == returnvalue);
  }

  return returnvalue;
}

function function_49ae08a5c8be41b0(params) {
  returnvalue = istrue(self.var_11133cb0607b498f.hasgasmask);

  if(isDefined(params) && isDefined(params.expectedvalue)) {
    return (params.expectedvalue == returnvalue);
  }

  return returnvalue;
}

function function_73933bd7c983e971(params) {
  vel = self getvelocity();
  returnvalue = length2dsquared(vel) > 0;

  if(isDefined(params) && isDefined(params.expectedvalue)) {
    return (params.expectedvalue == returnvalue);
  }

  return returnvalue;
}

function function_c3fc40d66be29af5(params) {
  returnvalue = self issprinting();

  if(isDefined(params) && isDefined(params.expectedvalue)) {
    return (params.expectedvalue == returnvalue);
  }

  return returnvalue;
}

function function_70d7cf997249e872(params) {
  returnvalue = self isswimming();

  if(isDefined(params) && isDefined(params.expectedvalue)) {
    return (params.expectedvalue == returnvalue);
  }

  return returnvalue;
}

function function_666973781b4c8792(params) {
  assert(isDefined(params));
  assert(isDefined(params.var_69a7da470814aa46));
  tablet = br_contract_manager::function_12bf8ec6b4419503(params.var_69a7da470814aa46);
  self.var_11133cb0607b498f.var_97de1c9c7b4a8d85 = tablet;
  return isDefined(tablet);
}

function function_db633fd3f9ac034a(params) {
  returnvalue = istrue(self.var_11133cb0607b498f.hasperkpack);

  if(isDefined(params) && isDefined(params.expectedvalue)) {
    return (params.expectedvalue == returnvalue);
  }

  return returnvalue;
}

function function_dd13fad7a4999f6b(params) {
  returnvalue = istrue(self.var_11133cb0607b498f.var_1f5fc91e28cc16a6);

  if(isDefined(params) && isDefined(params.expectedvalue)) {
    return (params.expectedvalue == returnvalue);
  }

  return returnvalue;
}

function function_2cd95ff652807766(bot) {
  self waittill(#"hash_b96ef5d040fa5d61");
  self.var_11133cb0607b498f.var_ce53c4bce083d394.waypointposition = utility::drop_to_ground(bot.origin, 100) + (0, 0, 1);
  self.var_11133cb0607b498f.var_ce53c4bce083d394.waypoint = ftue_objectives::function_518a2916085fd4f8(self.var_11133cb0607b498f.var_ce53c4bce083d394.waypointposition, &"ftue_mobile/pick_up_loot", "icon_waypoint_objective_general", 25, self, 1);
}

function function_e31421c7f6bbe724(position, distancetoitem, item) {
  if(isDefined(item)) {
    dist = distance(position, self.origin);
    maxdistance = distancetoitem + distancetoitem * 0.2;
    return (dist >= maxdistance);
  }

  return false;
}

function function_c3c67edfef45b7f4(position, distancetoitem, item) {
  if(isDefined(item)) {
    dist = distance(position, self.origin);
    mindistance = distancetoitem + distancetoitem * 0.2;
    return (dist <= mindistance);
  }

  return false;
}

function function_b7cf37986181df6a() {
  params = spawnStruct();
  params.amount = 4000;
  return ftue_cash::function_11d35b17ca7c28ef(params);
}