/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_jugg_common.gsc
***************************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using scripts\mp\killstreaks\airdrop.gsc;
#using scripts\mp\killstreaks\juggernaut.gsc;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\br_c130;
#using scripts\mp\gametypes\br_c130airdrop;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\player;

#namespace br_jugg_common;

function init() {
  assert(isDefined(level.c130deliveriesinprogress));
  level.var_6b65f9b5c3a2c3b = function_b2cf09b0259c40cb();
  level.addjuggfunctionality = &addjuggfunctionality;
  level.clearbrinventory = &dropallunusableitems;
  utility::registersharedfunc(#"br_juggernaut", #"oncrateactivate", &oncrateactivate);
  utility::registersharedfunc(#"br_juggernaut", #"oncrateuse", &oncrateuse);
  utility::registersharedfunc(#"br_juggernaut", #"oncratedestroy", &oncratedestroy);
  level thread br_c130airdrop::init();
  level.activejuggernauts = [];
  level.brjuggsettings = [];
  init_br_jugg_setting("br_juggdrop_incoming_splash_setting", "br_juggdrop_incoming");

  setdevdvarifuninitialized(@ "scr_br_jugg_num_drops", 3);
  setdevdvarifuninitialized(@ "hash_fca632f39743dfa8", 0);
  setdevdvarifuninitialized(@ "hash_7ed2e5c3764afc91", 20000);
  setdevdvarifuninitialized(@ "hash_4c96c13074cf77e5", 5);
  setdevdvarifuninitialized(@ "hash_4b258e12bbf733e3", 300);
  setdevdvarifuninitialized(@ "hash_14531681ab16f185", 30);
  setdevdvarifuninitialized(@ "hash_656b5e056fdbf096", 0);
  setdevdvarifuninitialized(@ "hash_3372053939d80fa4", 0);
  setdevdvarifuninitialized(@ "hash_d4b2c13dead25aac", 0);
  setdevdvarifuninitialized(@ "hash_5b4c172bb66d3381", 1);
  setdevdvarifuninitialized(@ "hash_f2ddabb9926dca3b", 5);
  setdevdvarifuninitialized(@ "hash_27f2654d9fc3696d", 0);
  setdevdvarifuninitialized(@ "hash_90fb266842b5bc2a", 1);
  setdevdvarifuninitialized(@ "hash_5da0d73409690e9c", 7);
  setdevdvarifuninitialized(@ "hash_a9e8e75fb57047aa", 1.25);
  setdevdvarifuninitialized(@ "hash_95386e0fedd3f69a", 2000);
  level thread function_b93ce441ec752eb7();
  level thread function_22a3965836467258();

  callback::add(#"hash_86e3c1e73a4b02c6", &initpostmain);
}

function initpostmain(params) {
  initdroplocations();
  level.numactivejuggdrops = 0;
}

function function_b2cf09b0259c40cb() {
  config = juggernaut::function_3a0d31768240e0d5();
  config.overheatlimit = 100;
  config.overheatcooldown = 3;
  config.overheatreductiontime = 1;
  config.overheatreductionrate = 0.5;
  config.overheatreductionamount = 5;
  config.infiniteammo = 0;
  config.maxhealth = getdvarint(@ "hash_95386e0fedd3f69a", 2000);
  config.startinghealth = getdvarint(@ "hash_95386e0fedd3f69a", 2000);
  config.vehiclecankillhealth = int(config.maxhealth / config.maxvehicledamagedivisor);
  juggernaut::function_2ef6e7bd444b89ea(config);
  useweaponpickups = getdvarint(@ "hash_27f2654d9fc3696d", 0);
  config.useweaponpickups = useweaponpickups;
  usereload = getdvarint(@ "hash_5b4c172bb66d3381", 1);

  if(usereload) {
    config.classstruct.loadoutprimary = "iw9_minigunksjugg_reload_mp";
    config.usereload = usereload;
  }

  config.allows["reload"] = undefined;
  return config;
}

function modifybrgasdamage(originaldamage) {
  gasdamagescale = getdvarfloat(@ "hash_5da0d73409690e9c", 7);
  modifieddamage = originaldamage * gasdamagescale;
  return int(modifieddamage);
}

function onplayerkilled(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, killid) {
  if(isPlayer(attacker) && attacker killstreak::isjuggernaut()) {
    var_fb75c5339ecc8b0b = int(attacker.maxhealth / 6);
    function_9e8e77a3a23b4d26(var_fb75c5339ecc8b0b);
  }

  if(isDefined(self) && killstreak::isjuggernaut()) {
    self.ignoredeathsdoor = undefined;
  }
}

function function_9e8e77a3a23b4d26(var_fb75c5339ecc8b0b) {
  newhealth = self.health + var_fb75c5339ecc8b0b;

  if(newhealth > self.maxhealth) {
    newhealth = self.maxhealth;
  }

  self.health = newhealth;
  self notify(#"jugg_health_regen");
}

function addjuggfunctionality() {
  juggconfig = self.juggcontext.juggconfig;
  useoverheat = getdvarint(@ "hash_fca632f39743dfa8", 0);

  if(useoverheat) {
    thread watchoverheat(juggconfig);
    thread watchheatreduction(juggconfig);
  }

  thread mangagedeathsdoor(juggconfig);
}

function dropallunusableitems() {
  spawnoptions = common_item::function_b5f9898fe07a29f9(self);
  common_inventory::inventory_dropammo(spawnoptions);
  common_inventory::inventory_dropweapons(spawnoptions);
  common_inventory::function_dea44924bc39c69a(spawnoptions);
  common_inventory::function_22b6752ea0b8d004(spawnoptions);
  common_inventory::function_c06d8f2a85102c39(spawnoptions);
  common_inventory::function_7191bfc32dde4117(spawnoptions);
  common_inventory::function_bea629729eedb95d(spawnoptions);
}

function initdroplocations() {
  if(!isDefined(level.calloutglobals.namelocations) || level.calloutglobals.namelocations.size == 0) {
    print("<dev string:x24>");
    return;
  }

  level.juggdroplocations = [];

  foreach(index, loc in level.calloutglobals.namelocations) {
    newlocationstruct = {
      #occupied: 0, #origin: loc.origin, #id: index
    };
    level.juggdroplocations[level.juggdroplocations.size] = newlocationstruct;
  }
}

function getdroplocationnearcurrentcircle(radiusbuffer) {
  location = undefined;

  if(level.juggdroplocations.size > 0) {
    foreach(locinfo in level.juggdroplocations) {
      if(!ispointnearcurrentsafecircle(locinfo, radiusbuffer)) {
        continue;
      }

      if(locinfo.occupied) {
        continue;
      }

      if(isnearajuggdrop(locinfo.origin)) {
        continue;
      }

      if(isnearactivejugg(locinfo.origin)) {
        continue;
      }

      location = locinfo;
      locinfo.occupied = 1;
      break;
    }

    if(!isDefined(location)) {
      iprintlnbold("<dev string:xb6>");

      location = createjuggdroplocation();
    }
  } else {
    locationoverride = undefined;

    iprintlnbold("<dev string:x11d>");

    if(level.mapname == "<dev string:x193>") {
      foreach(player in level.players) {
        if(isDefined(player)) {
          locationoverride = br_circle::getrandompointinboundscircle(player.origin, 1000);
          break;
        }
      }
    }

    location = createjuggdroplocation(locationoverride);
  }

  return location;
}

function ispointnearcurrentsafecircle(locinfo, radiusbuffer) {
  if(level.br_circle_disabled || !isDefined(level.br_circle) || level.br_circle.circleindex < 0) {
    return true;
  }

  safecircleorigin = br_circle::getsafecircleorigin();
  safecircleradius = br_circle::getsafecircleradius();
  mindist = safecircleradius + radiusbuffer;
  mindistsq = mindist * mindist;

  if(distance2dsquared(locinfo.origin, safecircleorigin) <= mindistsq) {
    return true;
  }

  return false;
}

function isnearajuggdrop(droplocation) {
  mindist = getdvarint(@ "hash_7ed2e5c3764afc91", 20000);

  if(level.mapname == "<dev string:x193>") {
    mindist = 1000;
  }

  mindistsq = mindist * mindist;

  foreach(drop in level.c130successfulairdrops) {
    if(distance2dsquared(droplocation, drop.origin) < mindistsq) {
      return true;
    }
  }

  return false;
}

function isnearactivejugg(droplocation) {
  var_928ee3861b68e958 = br_circle::getsafecircleradius();
  mindistance = int(var_928ee3861b68e958 - var_928ee3861b68e958 / 3);
  mindistancesq = mindistance * mindistance;

  foreach(jugg in level.activejuggernauts) {
    if(isDefined(jugg) && distance2dsquared(droplocation, jugg.origin) < mindistancesq) {
      return true;
    }
  }

  return false;
}

function createjuggdroplocation(locationoverride) {
  newlocation = spawnStruct();

  if(isDefined(locationoverride)) {
    newlocation.origin = locationoverride;
  } else {
    numtries = 10;

    while(!isDefined(newlocation.origin)) {
      potentiallocation = br_circle::getrandompointinboundssafecircle();

      if(level.activejuggernauts.size > 0) {
        if(!isnearactivejugg(potentiallocation)) {
          newlocation.origin = potentiallocation;
        }
      } else {
        newlocation.origin = potentiallocation;
      }

      numtries--;

      if(numtries == 0 && !isDefined(newlocation.origin)) {
        newlocation.origin = potentiallocation;
      }

      waitframe();
    }
  }

  return newlocation;
}

function showdroplocations(var_419250dda2338c55, initialdrop, var_e988487572409717 = 1, var_ed5b24f8999fc4db = 1) {
  level endon(#"game_ended");
  radiusbuffer = 50000;

  if(initialdrop) {
    if(!level.br_circle_disabled) {
      level waittill(#"br_circle_set");
    }
  } else {
    radiusbuffer = 0;
  }

  droplocations = [];

  for(i = 0; i < var_419250dda2338c55; i++) {
    dropcircle = getdroplocationnearcurrentcircle(radiusbuffer);

    if(var_e988487572409717) {
      dropcircle.beacon = spawn("script_model", dropcircle.origin);
      dropcircle.beacon setModel("ks_airdrop_crate_br");
      dropcircle.beacon setscriptablepartstate("jugg_drop_beacon", "on", 0);
    }

    if(var_ed5b24f8999fc4db) {
      dropcircle game_utility::questcircle_create("Juggernaut_Br", dropcircle.origin, 5000);
      dropcircle game_utility::questcircle_showtoall();
    }

    droplocations[droplocations.size] = dropcircle;
  }

  return droplocations;
}

function startdeliveries(droplocations, source, var_ea26321bbb5fe6f0, showsplash = 1, var_2eb0f4a1ee34f2a3 = 5, var_e5997dd5a718245 = 10) {
  level endon(#"game_ended");

  if(level.mapname == "<dev string:x193>") {
    setDvar(@ "hash_d313f3ed75dbff0f", 100);
  }

  if(showsplash) {
    var_3d5b45f716852725 = get_br_jugg_setting("br_juggdrop_incoming_splash_setting");
    hud_util::showsplashtoall(var_3d5b45f716852725);
  }

  foreach(dropcircle in droplocations) {
    level thread dropdeliveryatpos(dropcircle, source, var_ea26321bbb5fe6f0);
    wait randomfloatrange(var_2eb0f4a1ee34f2a3, var_e5997dd5a718245);
  }
}

function dropdeliveryatpos(dropcircle, source, var_ea26321bbb5fe6f0 = "jugg_world") {
  level endon(#"game_ended");

  if(!isDefined(dropcircle.dropradius)) {
    dropcircle.dropradius = 5000;
  }

  droppoint = br_circle::getrandompointinboundscircle(dropcircle.origin, dropcircle.dropradius);
  pathstruct = br_c130airdrop::c130airdrop_createpath(undefined, droppoint, 1);
  dist = distance(pathstruct.startpt, pathstruct.endpt);
  travelspeed = br_c130::getc130speed();
  time = dist / travelspeed;
  c130airdrop = br_c130airdrop::c130airdrop_spawn(pathstruct, dist, travelspeed, time);
  c130airdrop.dropfunc = &dropfunc;
  c130airdrop.source = source;
  c130airdrop br_c130airdrop::c130airdrop_startdelivery(1, "battle_royale_juggernaut", var_ea26321bbb5fe6f0, dropcircle);
}

function dropfunc(var_83f61b028ba05342, var_4e6ac319ac3c8a28, var_50f673dd2f486dbb, dropcircle) {
  var_9c5ee645dd7543f6 = self.startpt;
  droppoint = self.centerpt;
  planespeed = self.speed;
  dropwaittime = distance2d(var_9c5ee645dd7543f6, droppoint) / planespeed;
  numcrates = 0;
  var_cf0b609df784666f = 0;
  level.numactivejuggdrops += var_83f61b028ba05342;

  while(numcrates < var_83f61b028ba05342) {
    wait dropwaittime;
    droplocation = br_c130airdrop::c130airdrop_findvaliddroplocation(self.origin, 1);
    crate = airdrop::dropbrc130airdropcrate(droplocation + (0, 0, level.c130airdrop_heightoverride - 100), droplocation, self.angles, var_4e6ac319ac3c8a28, var_50f673dd2f486dbb, dropcircle.nodropanim, "neutral");
    numcrates++;

    if(isDefined(dropcircle.var_8bd8f910d1b1cd3b)) {
      dropcircle game_utility::questcircle_delete();

      if(dropcircle.var_8bd8f910d1b1cd3b != "") {
        dropcircle game_utility::questcircle_create(dropcircle.var_8bd8f910d1b1cd3b, dropcircle.origin, dropcircle.var_1b490cfbbdc48339);
        dropcircle game_utility::questcircle_showtoall();
      }
    }

    if(isDefined(dropcircle.var_ea20ed6030405a14)) {
      [[dropcircle.var_ea20ed6030405a14]](droplocation);
    }

    crate.dropcircle = dropcircle;
    crate.source = self.source;
    level.c130successfulairdrops[level.c130successfulairdrops.size] = crate;
    triggerobject = airdrop::gettriggerobject(crate);
    triggerobject.usetimeoverride = getcrateusetime();
  }
}

function watchoverheat(juggconfig) {
  self endon(#"death_or_disconnect");
  self endon(#"juggernaut_end");
  level endon(#"game_ended");
  heatlimit = juggconfig.overheatlimit;
  heatcooldown = juggconfig.overheatcooldown;
  juggconfig.heatcounter = 0;

  while(true) {
    self waittill(#"weapon_fired");
    juggconfig.heatcounter++;
    juggconfig.lastheatupdate = gettime();

    if(juggconfig.heatcounter >= heatlimit) {
      iprintlnbold("OVERHEAT");
      val::set("overheat_cooldown", "fire", 0);
      wait heatcooldown;
      iprintlnbold("COOLDOWN");
      val::reset_all("overheat_cooldown");
    }
  }
}

function watchheatreduction(juggconfig) {
  self endon(#"death_or_disconnect");
  self endon(#"juggernaut_end");
  level endon(#"game_ended");
  heatreductiontime = juggconfig.overheatreductiontime;
  heatreductionrate = juggconfig.overheatreductionrate;
  heatreductionamount = juggconfig.overheatreductionamount;

  while(true) {
    if(juggconfig.heatcounter > 0 && gettime() - juggconfig.lastheatupdate >= heatreductiontime * 1000) {
      var_3f0cda8f9348357c = juggconfig.heatcounter - heatreductionrate;

      if(var_3f0cda8f9348357c < 0) {
        var_3f0cda8f9348357c = 0;
      }

      juggconfig.heatcounter = int(var_3f0cda8f9348357c);
    }

    wait 0.05;
  }
}

function mangagedeathsdoor(juggconfig) {
  self endon(#"death_or_disconnect");
  self endon(#"juggernaut_end");
  level endon(#"game_ended");
  var_c5de6a56223f4f3f = 5;

  while(true) {
    result = utility::waittill_any_return("deaths_door_enter", "jugg_health_regen");
    healed = 1;

    if(result == "deaths_door_enter") {
      healed = 0;
      self.ignoredeathsdoor = 1;
      wait var_c5de6a56223f4f3f;
    } else if(result == "jugg_health_regen") {
      healthratio = self.health / self.maxhealth;

      if(healthratio >= 0.75) {
        if(self.ignoredeathsdoor) {
          self.ignoredeathsdoor = undefined;
        }
      }
    }

    damage_effects::onexitdeathsdoor(healed);
  }
}

function droponplayerdeath(dropstruct) {
  utility::callsharedfunc(#"gametype", #"hash_17b5f6f5cf92da33", dropstruct);
  level.numactivejuggdrops--;
}

function dropjuggbox() {
  contentoverride = trace::create_contents(0, 1, 1, 1, 0, 0, 1, 1, 1);
  groundtrace = trace::ray_trace(self.origin + (0, 0, 40), self.origin - (0, 0, 10000), self, contentoverride);
  dropposition = self.origin;

  if(isDefined(groundtrace["hittype"]) && groundtrace["hittype"] != "hittype_none") {
    dropposition = groundtrace["position"];
  }

  crate = airdrop::dropbrc130airdropcrate(self.origin + (0, 0, 10), dropposition, self.angles, "battle_royale_juggernaut", "jugg_world");

  if(isDefined(crate)) {
    triggerobject = airdrop::gettriggerobject(crate);
    triggerobject.usetimeoverride = getcrateusetime();
  }
}

function oncrateactivate(initialactivation) {
  utility::callsharedfunc(#"gametype", #"hash_e6d6845fcecb4257", initialactivation);

  if(initialactivation) {
    thread watchcratetimeout();
    thread watchcrategastimeout();
  }
}

function watchcratetimeout() {
  self endon(#"death");
  cratetimeout = getdvarint(@ "hash_4b258e12bbf733e3", 300);

  if(cratetimeout > 0) {
    wait cratetimeout;
    airdrop::destroycrate();
  }
}

function watchcrategastimeout() {
  self endon(#"death");

  if(level.br_circle_disabled) {
    return;
  }

  crategastimeout = getdvarint(@ "hash_14531681ab16f185", 30);

  while(true) {
    wait 0.05;

    if(!isDefined(level.br_circle) || level.br_circle.circleindex < 0) {
      continue;
    }

    dangercircleorigin = br_circle::getdangercircleorigin();
    dangercircleradius = br_circle::getdangercircleradius();

    if(distance2dsquared(dangercircleorigin, self.origin) > dangercircleradius * dangercircleradius) {
      break;
    }
  }

  wait crategastimeout;
  airdrop::destroycrate();
}

function oncrateuse(player, cratedata) {
  if(!isDefined(self.data)) {
    self.data = {};
  }

  self.data.config = structcopy(level.var_6b65f9b5c3a2c3b, 1);
  player.jugg_source = self.source;
  utility::callsharedfunc(#"gametype", #"hash_db9e9fbfcdcfb4a1", player);
  notifycapturetoplayers(player);

  if(cratedata.destroyoncapture) {
    cratecleanup();
  }
}

function notifycapturetoplayers(owner) {
  notifyorigin = self.origin;
  notifyrange = 5000;
  playersinrange = utility::playersincylinder(notifyorigin, notifyrange, owner);

  foreach(player in playersinrange) {
    if(player::isreallyalive(player)) {
      soundtoplay = "br_jugg_capture_positive";

      if(player.team != owner.team) {
        soundtoplay = "br_jugg_capture_negative";
      }

      player playlocalsound(soundtoplay);
    }
  }
}

function oncratedestroy(immediate) {
  utility::callsharedfunc(#"gametype", #"hash_e1d2e49075bc408", immediate);
  level.numactivejuggdrops--;
  cratecleanup();
}

function cratecleanup() {
  if(isDefined(self.dropcircle)) {
    self.dropcircle.occupied = 0;
    self.dropcircle game_utility::questcircle_delete();

    if(isDefined(self.dropcircle.beacon)) {
      self.dropcircle.beacon setscriptablepartstate("jugg_drop_beacon", "off");
      self.dropcircle.beacon delete();
    }
  }

  if(isDefined(level.c130successfulairdrops)) {
    level.c130successfulairdrops = arrayremove(level.c130successfulairdrops, self);
  }
}

function init_br_jugg_setting(name, value, source = "default") {
  if(!isDefined(level.brjuggsettings[source])) {
    level.brjuggsettings[source] = [];
  }

  assert(!isDefined(level.brjuggsettings[source][name]), "<dev string:x1a3>" + name + "<dev string:x1e3>" + source);
  level.brjuggsettings[source][name] = value;
}

function get_br_jugg_setting(name, source) {
  return level.brjuggsettings[source][name] ?? level.brjuggsettings["default"][name];
}

function getcrateusetime() {
  return getdvarfloat(@ "hash_4c96c13074cf77e5", 5);
}

function getnumdrops(var_e91db667f53e669b = 3) {
  return getdvarint(@ "scr_br_jugg_num_drops", var_e91db667f53e669b);
}

function getjuggdamagescale() {
  return getdvarfloat(@ "hash_90fb266842b5bc2a", 1);
}

function getminigundamagescale() {
  return getdvarfloat(@ "hash_a9e8e75fb57047aa", 1.25);
}

function function_b93ce441ec752eb7() {
  level endon(#"game_ended");

  while(true) {
    var_7f3a43665848da28 = getdvarint(@ "hash_656b5e056fdbf096", 0);

    if(!var_7f3a43665848da28) {
      waitframe();
      continue;
    }

    var_419250dda2338c55 = getnumdrops();

    if(level.mapname == "<dev string:x193>") {
      var_419250dda2338c55 = 1;
    }

    dropcircles = showdroplocations(var_419250dda2338c55);
    hud_util::showsplashtoall("<dev string:x1f0>");

    foreach(drop in dropcircles) {
      level thread dropdeliveryatpos(drop);
      wait randomfloatrange(5, 10);
    }

    setDvar(@ "hash_656b5e056fdbf096", 0);
  }
}

function function_22a3965836467258() {
  level endon(#"game_ended");

  while(true) {
    var_7f3a43665848da28 = getdvarint(@ "hash_3372053939d80fa4", 0);

    if(!var_7f3a43665848da28) {
      waitframe();
      continue;
    }

    firstplayer = undefined;

    foreach(player in level.players) {
      if(player::isreallyalive(player)) {
        firstplayer = player;
        break;
      }
    }

    dropcircle = undefined;
    starttrace = firstplayer.origin + (0, 0, 10000);
    endtrace = firstplayer.origin - (0, 0, 20000);
    contents = trace::create_contents(0, 1, 1, 1, 0, 0, 1, 1, 1);
    trace = trace::ray_trace(starttrace, endtrace, firstplayer, contents);

    if(isDefined(trace) && trace["<dev string:x205>"] != "<dev string:x20d>") {
      dropcircle = createjuggdroplocation(trace["<dev string:x21a>"]);
      dropcircle.beacon = spawn("<dev string:x223>", dropcircle.origin);
      dropcircle.beacon setModel("<dev string:x230>");
      dropcircle.beacon setscriptablepartstate("<dev string:x244>", "<dev string:x255>", 0);
      dropcircle game_utility::questcircle_create("<dev string:x258>", dropcircle.origin, 5000);
      dropcircle game_utility::questcircle_showtoall();
    }

    if(isDefined(dropcircle)) {
      crate = airdrop::dropbrc130airdropcrate(dropcircle.origin + (0, 0, 5000), dropcircle.origin, (0, 0, 0), "<dev string:x266>", "<dev string:x27f>");

      if(isDefined(crate)) {
        crate.dropcircle = dropcircle;
        level.c130successfulairdrops[level.c130successfulairdrops.size] = crate;
        triggerobject = airdrop::gettriggerobject(crate);
        triggerobject.usetimeoverride = getcrateusetime();
      }
    } else {
      iprintlnbold("<dev string:x28a>");
    }

    setDvar(@ "hash_3372053939d80fa4", 0);
  }
}

function function_4a1f3e623fdab1d4(player) {
  level endon(#"game_ended");
  usingparachute = 0;

  while(true) {
    toggleparachute = getdvarint(@ "hash_d4b2c13dead25aac", 0);

    if(!toggleparachute) {
      waitframe();
      continue;
    }

    if(!usingparachute) {
      usingparachute = 1;
    } else {
      usingparachute = 0;
    }

    player skydive_setdeploymentstatus(usingparachute);
    player skydive_setbasejumpingstatus(usingparachute);
    setDvar(@ "hash_d4b2c13dead25aac", 0);
  }
}

# /