/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_be7da0439d09064.gsc
*********************************************/

#using scripts\mp\br\gametypes\br_dev.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\flags;
#using scripts\mp\hud_popup;
#using scripts\mp\outofbounds;

#namespace namespace_a815064a7da3b72f;

function init() {
  if(getdvarint(@ "hash_ac8dfa3636c6e111", 0) == 0) {
    return;
  }

  level.var_2f2c677e6045272d = 1;
  level.var_c02387cc3d6bed4e = getdvarint(@ "hash_a6b52f16f3853a9a", 0);
  utility::registersharedfunc(#"ftue", #"hash_adc3d7dea9a81dd7", &ftue_triggertip);
  utility::registersharedfunc(#"hud", #"ftue_trigger_landed_hint", &ftue_trigger_landed_hint);
  function_6443ed0caf8009c4();

  br_dev::registerhandlecommand(&handledevcommand_ftue);
}

function function_6443ed0caf8009c4() {
  level.var_5e08a049786cb275 = [];
  function_f6599c469bb3a7ce("br_ftue_supply_box", &function_cb7ae97db5c5bda3);
  function_f6599c469bb3a7ce("br_ftue_sliding", &function_a5a441e566ac190a);
  level thread function_2ada57a1ca21644c();
}

function function_f49737dc364fe5fe(ref) {
  if(!isDefined(self.var_5edd376507972932)) {
    self.var_5edd376507972932 = [];
  }

  if(isDefined(self.var_5edd376507972932[ref])) {
    self.var_5edd376507972932[ref]++;
    return;
  }

  self.var_5edd376507972932[ref] = 1;
}

function function_c55a278601495a5f() {
  if(!isDefined(self.var_5edd376507972932)) {
    return;
  }

  foreach(ref, aggregate in self.var_5edd376507972932) {
    self dlog_recordplayerevent("dlog_event_ftue_popup_aggregate", ["is_ftue_playlist", istrue(level.var_c02387cc3d6bed4e), "ftue_popup_ref", ref, "ftue_popup_aggregate", aggregate]);
  }
}

function function_2ada57a1ca21644c() {
  level endon(#"game_ended");
  level waittill(#"prematch_done");

  if(getdvarint(@ "hash_24c29de93e1ad520", 0) == 1) {
    foreach(player in level.players) {
      if(isDefined(player) && !isbot(player)) {
        player function_67667cdadc7fd4eb();
      }
    }
  }

  var_22ccb27faf250166 = 0;
  var_8f4aa76345b59090 = getdvarint(@ "hash_2e1526107156458a", 5);

  if(var_8f4aa76345b59090 <= 0) {
    return;
  }

  wait 10;

  while(true) {
    foreach(player in level.players) {
      if(isalive(player)) {
        foreach(func in level.var_5e08a049786cb275) {
          if(isfunction(func)) {
            player[[func]]();
          }
        }

        var_22ccb27faf250166++;
      }

      if(var_22ccb27faf250166 >= var_8f4aa76345b59090) {
        var_22ccb27faf250166 = 0;
        wait getdvarint(@ "hash_cae27c6584a113b1", 5000) / 1000;
      }
    }

    var_22ccb27faf250166 = 0;
    wait getdvarint(@ "hash_cae27c6584a113b1", 5000) / 1000;
  }
}

function function_f6599c469bb3a7ce(ref, watcherfunc) {
  level.var_5e08a049786cb275[ref] = watcherfunc;
}

function function_ea9c3e14d02fcaf2(ref) {
  id = hud_popup::function_87babd196b8f69(ref);
  var_b96eb4fed655dbe8 = hud_popup::function_372e68a1d0e98eec(id);
  return var_b96eb4fed655dbe8.tier;
}

function function_6cfed3ece7f21322(ref) {
  id = hud_popup::function_87babd196b8f69(ref);
  var_b96eb4fed655dbe8 = hud_popup::function_372e68a1d0e98eec(id);

  if(isDefined(var_b96eb4fed655dbe8.bitindex)) {
    mask = 1 << var_b96eb4fed655dbe8.bitindex;
  } else {
    var_317c145943e8f752 = id ?? "undefined_id";
    refstring = ref ?? "undefined_ref";
    script::demoforcesre("[ftue_getTipMask] infoPopupEntry.bitIndex undefined for id : " + var_317c145943e8f752 + " and ref " + refstring);
    mask = undefined;
  }

  return mask;
}

function function_523deb6e18e5bf(ref) {
  playerdata = ftue_getplayerdata();
  mask = function_6cfed3ece7f21322(ref);

  if(!isDefined(mask)) {
    return false;
  }

  return istrue(playerdata &mask);
}

function function_be4b7154b7be6cc6(ref) {
  if(!level.var_2f2c677e6045272d) {
    return false;
  }

  if(!isPlayer(self) || isbot(self) || self isplayerheadless()) {
    return false;
  }

  if(!flags::gameflag("prematch_done")) {
    return false;
  }

  if(!isalive(self)) {
    return false;
  }

  if(!flags::gameflagexists("br_ready_to_jump")) {
    return false;
  }

  if(!flags::gameflag("br_ready_to_jump") && ref != "br_ftue_suggested_landing") {
    return false;
  }

  if(player::isinlaststand(self)) {
    return false;
  }

  if(br_public::isplayeringulag()) {
    return false;
  }

  if(outofbounds::isoob(self)) {
    return false;
  }

  if(isDefined(self.br_kiosk)) {
    return false;
  }

  if(function_5ac5fbe81fc2a2c5(ref)) {
    return false;
  }

  if(function_523deb6e18e5bf(ref)) {
    function_f49737dc364fe5fe(ref);
    return false;
  }

  popupduration = getdvarint(@ "hash_185628cd0876e868", 12000);
  popupdelay = getdvarint(@ "hash_c2618ebb2ca593d3", 3000);

  if(isDefined(self.lastpopuptime) && gettime() - self.lastpopuptime <= popupduration + popupdelay) {
    return false;
  }

  if(ref != "br_ftue_gas" && br_circle::function_6bf5d4e680297398(self.origin) && ref != "br_ftue_suggested_landing") {
    return false;
  }

  if(!function_6b5ba8bfc7429c4a(ref)) {
    var_e80ec190a0d2aaff = getdvarint(@ "hash_1e4d5603f4b10d4d", 3000);
    var_9d817c8e6ecff072 = getdvarint(@ "hash_3ebb28ca5b9b3010", 500);
    var_9d0aa56dc9d441ba = self getclosestenemy(var_e80ec190a0d2aaff, var_9d817c8e6ecff072, 1);

    if(isDefined(var_9d0aa56dc9d441ba) && !isagent(var_9d0aa56dc9d441ba)) {
      return false;
    }

    if(function_ff065e4e4dea9f90(self)) {
      return false;
    }
  }

  return true;
}

function function_b48acf0cdbfb0831(pingent) {
  if(!isPlayer(self) || isbot(self)) {
    return;
  }

  if(getdvarint(@ "hash_7f7ff49d4459fedd", 0) == 1) {
    return;
  }

  if(!isDefined(pingent)) {
    return;
  }

  pingindex = undefined;

  if(isvector(pingent)) {
    var_16de0f4e12c08f4c = function_1bf3a084cfe14025(8);
    pingindex = calloutmarkerping::function_a3f0d6526c09f579(var_16de0f4e12c08f4c, pingent + (0, 0, level.calloutmarkerping.var_b41266c97bfb092c));
  } else if(isent(pingent) && isPlayer(pingent) && isDefined(pingent.team) && isalive(pingent)) {
    if(self.team != pingent.team) {
      var_2d515e25c568f2b3 = function_1bf3a084cfe14025(4);
      pingindex = calloutmarkerping::function_a3f0d6526c09f579(var_2d515e25c568f2b3, pingent.origin + (0, 0, 82));
    } else {
      var_16de0f4e12c08f4c = function_1bf3a084cfe14025(8);
      pingindex = calloutmarkerping::function_a3f0d6526c09f579(var_16de0f4e12c08f4c, pingent.origin + (0, 0, level.calloutmarkerping.var_b41266c97bfb092c));
    }
  } else if(pingent getscriptableisloot()) {
    pingindex = calloutmarkerping::function_920a63c06abdefe8(pingent.index);
  } else {
    return;
  }

  if(isDefined(pingindex)) {
    thread calloutmarkerping::predicted_timeout(pingindex);
  }
}

function ftue_triggertip(ref, pingent) {
  if(!isPlayer(self) || isbot(self)) {
    return;
  }

  if(level.var_2f2c677e6045272d && function_be4b7154b7be6cc6(ref)) {
    hud_popup::function_38e88485d81d7d7(ref);
    thread function_b48acf0cdbfb0831(pingent);
    thread function_14427d4900704e75(ref);
    self playlocalsound("uin_iw9_ftue_tip_generic");
  }
}

function function_1f5ba12b3d060c59(ref) {
  if(!isalive(self)) {
    return false;
  }

  if(br_public::isplayeringulag()) {
    return false;
  }

  if(isDefined(self.br_kiosk)) {
    return false;
  }

  if(function_ff065e4e4dea9f90(self)) {
    return false;
  }

  return true;
}

function function_14427d4900704e75(ref, mask, bimmediate) {
  assert(isPlayer(self));
  self endon(#"hash_16f24c99b1ccc8bf");

  if(!bimmediate) {
    waitduration = getdvarint(@ "hash_185628cd0876e868", 12000) / 1000;
    wait waitduration;
  }

  if(!function_1f5ba12b3d060c59(ref)) {
    function_2c91796e37baa989(ref);
    return;
  }

  if(ref == "br_ftue_suggested_landing") {
    return;
  }

  if(level.var_2f2c677e6045272d) {
    playerdata = ftue_getplayerdata();
    mask = function_6cfed3ece7f21322(ref);
    playerdata |= mask;
    ftue_setplayerdata(playerdata);
    isftueplaylist = istrue(level.var_c02387cc3d6bed4e);
    self dlog_recordplayerevent("dlog_event_ftue_popup_initial", ["ftue_popup_ref", ref, "is_ftue_playlist", isftueplaylist]);
  }
}

function function_882bc4a418cc66db() {
  if(isDefined(self.var_19f4eef76dc6a979) && !function_523deb6e18e5bf(self.var_19f4eef76dc6a979)) {
    self notify(#"hash_16f24c99b1ccc8bf");
    function_2c91796e37baa989(self.var_19f4eef76dc6a979);
    hud_popup::function_7a2062cf8e49c4b8();
    return 0;
  }
}

function function_2c91796e37baa989(ref) {
  if(isDefined(ref) && isDefined(self)) {
    if(!isDefined(self.var_440bfe659653b763)) {
      self.var_440bfe659653b763 = [];
    }

    self.var_440bfe659653b763[self.var_440bfe659653b763.size] = ref;
  }
}

function function_5ac5fbe81fc2a2c5(ref) {
  if(isDefined(self.var_440bfe659653b763)) {
    foreach(skipped_ref in self.var_440bfe659653b763) {
      if(ref == skipped_ref) {
        return true;
      }
    }
  }

  return false;
}

function ftue_getplayerdata() {
  assert(isPlayer(self));
  playerdata = self getplayerdata("mp", "ftueData", "popup_messages_01");
  return playerdata;
}

function ftue_setplayerdata(data) {
  assert(isPlayer(self));
  self setplayerdata("mp", "ftueData", "popup_messages_01", data);
}

function function_67667cdadc7fd4eb(ref) {
  assert(isPlayer(self));

  if(isDefined(ref)) {
    playerdata = ftue_getplayerdata();
    mask = function_6cfed3ece7f21322(ref);
    playerdata &= !mask;
    ftue_setplayerdata(playerdata);
    return;
  }

  self setplayerdata("mp", "ftueData", "popup_messages_01", 0);
}

function function_cafc3410f3b1cf55() {
  assert(isPlayer(self));
  matchcount = self getplayerdata("mp", "ftueData", "ftue_match_count");
  return matchcount;
}

function function_763064fb49699819(data) {
  assert(isPlayer(self));
  self setplayerdata("mp", "ftueData", "ftue_match_count", data);
}

function function_3575388e7b3207cb() {
  if(isPlayer(self)) {
    function_c55a278601495a5f();
    matchcount = self getplayerdata("mp", "ftueData", "ftue_match_count");

    if(matchcount < 10) {
      matchcount += 1;
      self setplayerdata("mp", "ftueData", "ftue_match_count", matchcount);
    }
  }
}

function function_4639617921a94fea() {
  assert(isPlayer(self));
  self setplayerdata("mp", "ftueData", "ftue_match_count", 0);
}

function function_e0f2f6db293c4367() {
  if(level.mapname == "<dev string:x24>" && getdvarint(@ "hash_97ab1e3e328ddff9", 0) == 0) {
    return;
  }

  wait 1;
  startpt = level.infilstruct.c130pathstruct.startpt;
  endpt = level.infilstruct.c130pathstruct.endpt;
  maxdist = 2000;
  maxdistsquared = maxdist * maxdist;
  locationindex = 1;

  foreach(player in level.players) {
    if(player br_public::isplayerbrsquadleader()) {
      for(i = locationindex; i <= tablelookupgetnumrows("mp/brLandingLocations.csv"); i++) {
        xvalue = int(tablelookupbyrow("mp/brLandingLocations.csv", i, 1));
        yvalue = int(tablelookupbyrow("mp/brLandingLocations.csv", i, 2));
        zvalue = int(tablelookupbyrow("mp/brLandingLocations.csv", i, 3));
        landingpoint = (xvalue, yvalue, zvalue);
        dist2dsquared = distance2dsquared(pointonsegmentnearesttopoint(startpt, endpt, landingpoint), landingpoint);

        if(dist2dsquared <= maxdistsquared) {
          locationindex = i + 1;
          player ftue_triggertip("br_ftue_suggested_landing", landingpoint);
        }
      }
    }
  }
}

function function_cb7ae97db5c5bda3() {
  if(function_be4b7154b7be6cc6("br_ftue_supply_box")) {
    var_ca77ea7d96da9013 = getentitylessscriptablearray(undefined, undefined, self.origin, 800, "body");

    if(var_ca77ea7d96da9013.size > 0) {
      var_13fc033c2285d3b7 = undefined;
      var_dc1e1039746ac67 = 640000;
      player_angles = self getplayerangles();
      player_forward = anglesToForward(player_angles);
      var_f2f9059a23692741 = 0.8;

      foreach(lootcache in var_ca77ea7d96da9013) {
        partstate = lootcache getscriptablepartstate("body", 1);

        if(!isDefined(partstate)) {
          continue;
        }

        if(partstate == #"closed_usable" || partstate == #"closed_usable_no_collision") {
          distsq = distancesquared(self.origin, lootcache.origin);
          angles = vectortoangles(lootcache.origin - self.origin);
          forward = anglesToForward(angles);
          facingdot = vectordot(forward, player_forward);

          if(facingdot > var_f2f9059a23692741) {
            if(distsq < var_dc1e1039746ac67 && abs(self.origin[2] - lootcache.origin[2]) < 80) {
              var_13fc033c2285d3b7 = lootcache;
              var_dc1e1039746ac67 = distsq;
            }
          }
        }
      }

      if(isDefined(var_13fc033c2285d3b7)) {
        ftue_triggertip("br_ftue_supply_box", var_13fc033c2285d3b7.origin);
      }
    }
  }
}

function function_fecb083307153311() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(self usinggamepad()) {
    invertslide = utility::requestgamerprofile("slideDiveInvertHoldGamepad");
  } else {
    invertslide = utility::requestgamerprofile("slideDiveInvertHoldKBM");
  }

  if(invertslide) {
    ftue_triggertip("br_ftue_sliding_invert");
    return;
  }

  ftue_triggertip("br_ftue_sliding");
}

function function_a5a441e566ac190a() {
  if(function_be4b7154b7be6cc6("br_ftue_sliding") || function_be4b7154b7be6cc6("br_ftue_sliding_invert")) {
    if(self issprinting()) {
      thread function_fecb083307153311();
    }
  }
}

function function_75685f2376c4d9dd(victim) {
  if(function_be4b7154b7be6cc6("br_ftue_enemy_down")) {
    wait 5;

    if(player::isinlaststand(victim)) {
      ftue_triggertip("br_ftue_enemy_down", victim);
    }

    return;
  }

  if(function_be4b7154b7be6cc6("br_ftue_interrogation") && function_523deb6e18e5bf("br_ftue_enemy_down")) {
    wait 3;

    if(player::isinlaststand(victim) && isalive(victim)) {
      ftue_triggertip("br_ftue_interrogation", victim);
    }
  }
}

function function_e05ce093ad06ba05(teammate) {
  if(function_be4b7154b7be6cc6("br_ftue_revive")) {
    distsq = distancesquared(self.origin, teammate.origin);

    if(distsq < 1000000) {
      ftue_triggertip("br_ftue_revive", teammate);
    }
  }
}

function function_6b5ba8bfc7429c4a(ref) {
  return ref == "br_ftue_interrogation" || ref == "br_ftue_enemy_down" || ref == "br_ftue_gas" || ref == "br_ftue_parachute" || ref == "br_ftue_suggested_landing";
}

function function_ff065e4e4dea9f90(player) {
  currenttime = gettime();
  var_d88abe6649a4ded2 = getdvarint(@ "hash_2d46f9a1548dfb28", 12000);

  if(isDefined(player) && isDefined(player.pers["lastDamageTime"]) && player.pers["lastDamageTime"] + var_d88abe6649a4ded2 > currenttime || isDefined(player.lasttimedamaged) && player.lasttimedamaged + var_d88abe6649a4ded2 > currenttime || isDefined(player.lastdamagedtime) && player.lastdamagedtime + var_d88abe6649a4ded2 > currenttime) {
    return true;
  }

  player battlechatter_mp::validaterecentattackers();

  if(player.recentattackers.size > 0) {
    return true;
  }

  if(isDefined(player.vehicle)) {
    if(player.vehicle.burningdown) {
      return true;
    }

    if(weapon_utility::islockedonto(player.vehicle)) {
      return true;
    }
  }

  if(isDefined(player) && player outofbounds::istouchingoobtrigger()) {
    return true;
  }

  return false;
}

function ftue_trigger_landed_hint() {
  if(function_be4b7154b7be6cc6("br_ftue_controls")) {
    ftue_triggertip("br_ftue_controls");
    return;
  }

  teamplayers = teams::getfriendlyplayers(self.team, 1);

  if(teamplayers.size > 0 && function_523deb6e18e5bf("br_ftue_controls") && function_be4b7154b7be6cc6("br_ftue_ping")) {
    ftue_triggertip("br_ftue_ping");
  }
}

function function_b35cb1894366eb2c(scriptablename, pickup) {
  if(function_be4b7154b7be6cc6("br_ftue_stronghold")) {
    if(!br_pickups::function_3a6d2dc9abde2071(pickup)) {
      return;
    }

    var_6f1adca00d0cf65b = level.br_pickups.br_itemtype[scriptablename] == #"key" && issubstr(scriptablename, "loot_key_fortress");

    if(var_6f1adca00d0cf65b) {
      ftue_triggertip("br_ftue_stronghold");
    }
  }
}

function handledevcommand_ftue(command, args) {
  switch (command) {
    case #"hash_331cc3d256f46a92":
      popupref = "<dev string:x3e>";

      if(isDefined(args[0])) {
        popupref = args[0];
      }

      level.player function_67667cdadc7fd4eb(popupref);
      level.player ftue_triggertip(popupref);
      break;
    case #"hash_6d4107298063ce5b":
      level.player function_67667cdadc7fd4eb();
      level.player function_4639617921a94fea();
      break;
    case #"hash_3042071cce2a405a":
      level.player function_67667cdadc7fd4eb();
      break;
    case #"hash_3e708dd7a95b6863":
      level.player function_4639617921a94fea();
      break;
    case #"hash_cd0526653dd5a3c2":
      matchcount = 1;

      if(isDefined(args)) {
        matchcount = args;
      }

      level.player function_763064fb49699819(matchcount);
      break;
    case #"hash_f51410d2484dcf62":
      level.player function_3575388e7b3207cb();
      break;
    case #"hash_75c29bbe1edeb517":
      popupref = "<dev string:xbe>";
      level.player function_67667cdadc7fd4eb(popupref);
      squadmates = teams::function_d032b36d01bbbab3(level.player.team, level.player.sessionsquadid, 1);

      foreach(player in squadmates) {
        if(player != level.player) {
          level.player ftue_triggertip(popupref, player);
          return;
        }
      }

      break;
    case #"hash_badf722cbb8a0456":
      popupref = "<dev string:xdc>";
      level.player function_67667cdadc7fd4eb(popupref);
      enemyplayers = teams::getenemyplayers(level.player.team, 1);

      foreach(player in enemyplayers) {
        if(isalive(player)) {
          level.player ftue_triggertip(popupref, player);
        }

        return;
      }

      break;
    default:
      break;
  }
}

# /