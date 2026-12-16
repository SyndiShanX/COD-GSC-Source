/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_jugg_common.gsc
******************************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_26633cc19c31f1db;
#using script_2ad7dff7e51218da;
#using script_400030cfadc03f31;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_c130airdrop.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using script_629fd7d4479d556d;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\hud_util;
#using scripts\mp\juggernaut;
#using scripts\mp\loot\common_item;

#namespace br_jugg_common;

function init() {
  assert(isDefined(level.c130deliveriesinprogress));
  level.addjuggfunctionality = &addjuggfunctionality;
  level.clearbrinventory = &dropallunusableitems;
  utility::registersharedfunc(#"br_juggernaut", #"oncrateactivate", &function_74274ddde34a01be);
  utility::registersharedfunc(#"br_juggernaut", #"oncrateuse", &function_4ae63a48587d5e92);
  utility::registersharedfunc(#"br_juggernaut", #"oncratedestroy", &oncratedestroy);
  level thread br_c130airdrop::init();
  level.activejuggernauts = [];
  level.brjuggsettings = [];
  level.var_87dcbe75f0888a71 = [];
  init_br_jugg_setting("br_juggdrop_incoming_splash_setting", "br_juggdrop_incoming");
  level thread function_db744ba226228a01();

  setdevdvarifuninitialized(@ "scr_br_jugg_num_drops", 3);
  setdevdvarifuninitialized(@ "hash_fca632f39743dfa8", 0);
  setdevdvarifuninitialized(@ "hash_7ed2e5c3764afc91", 20000);
  setdevdvarifuninitialized(@ "hash_5ac354aab53a33fe", 9600);
  setdevdvarifuninitialized(@ "hash_4c96c13074cf77e5", 5);
  setdevdvarifuninitialized(@ "hash_4b258e12bbf733e3", 300);
  setdevdvarifuninitialized(@ "hash_14531681ab16f185", 30);
  setdevdvarifuninitialized(@ "hash_656b5e056fdbf096", 0);
  setdevdvarifuninitialized(@ "hash_3372053939d80fa4", 0);
  setdevdvarifuninitialized(@ "hash_d4b2c13dead25aac", 0);
  setdevdvarifuninitialized(@ "hash_90fb266842b5bc2a", 1);
  setdevdvarifuninitialized(@ "hash_a9e8e75fb57047aa", 1.25);
  level thread function_b93ce441ec752eb7();
  level thread function_22a3965836467258();

  callback::add(#"hash_86e3c1e73a4b02c6", &initpostmain);
  callback::add(#"game_ended", &function_bfc2f117db533367);
}

function initpostmain(params) {
  initdroplocations();
  level.numactivejuggdrops = 0;
}

function function_db744ba226228a01() {
  level endon(#"game_ended");
  level waittill(#"hash_64c4c3e529bcdb13");
  level.var_32beadb10d765f2d = utility::function_49a778e73bbb0f58(@ "hash_8bdba732f0732c95", "1.0,1.0,1.0,1.0", level.streakglobals.streakbundles["juggernaut"].var_30b4e508d5421dfc);
  level.var_32beadb10d765f2d = utility::function_d2db822aceef856a(level.var_32beadb10d765f2d, ",")[level.maxsquadsize - 1] ?? 1;
  level.var_6b65f9b5c3a2c3b = function_b2cf09b0259c40cb();

  if(level.var_6b65f9b5c3a2c3b.airdropasset) {
    level.var_236a38f198a8e72a = level.var_6b65f9b5c3a2c3b.airdropasset;
    namespace_9f3964457e09acb7::function_d95b296cb7d6b294(level.var_236a38f198a8e72a, &oncrateuse, &oncrateactivate, &oncratedestroy);
    return;
  }

  logstring("br_jugg_common::initbrjuggconfig" + "No airdrop asset defined in the juggernaut config!");
}

function function_b2cf09b0259c40cb() {
  var_1a346e7c0b45e1dc = level.streakglobals.streakbundles["juggernaut"].var_b35bb5546fa92f2c;

  if(!var_1a346e7c0b45e1dc) {
    logstring("[br_jugg_common::createBRJuggConfig] No juggernaut config found! The juggernaut config will not be initialized.");
    return;
  }

  config = juggernaut::jugg_createconfig(var_1a346e7c0b45e1dc);
  config.overheatlimit = 100;
  config.overheatcooldown = 3;
  config.overheatreductiontime = 1;
  config.overheatreductionrate = 0.5;
  config.overheatreductionamount = 5;
  config.infiniteammo = 0;
  config.maxhealth = getdvarint(@ "hash_3218524c6270a8ea", config.maxhealth);
  config.maxhealth = int(config.maxhealth * (level.var_32beadb10d765f2d ?? 1));
  config.startinghealth = config.maxhealth;
  config.vehiclecankillhealth = int(config.maxhealth / config.maxvehicledamagedivisor);
  juggernaut::function_2ef6e7bd444b89ea(config);
  return config;
}

function onplayerkilled(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, killid) {
  if(isPlayer(attacker) && attacker killstreak::isjuggernaut()) {
    var_e8793226fd034639 = getdvarfloat(@ "hash_ee5d6c86090456ee", 0.166667);
    var_fb75c5339ecc8b0b = int(attacker.maxhealth * var_e8793226fd034639);
    attacker function_9e8e77a3a23b4d26(var_fb75c5339ecc8b0b);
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
  if(utility::issharedfuncdefined(#"gametype", #"hash_ded3090518300d77")) {
    utility::callsharedfunc(#"gametype", #"hash_ded3090518300d77");
    return;
  }

  spawnoptions = common_item::function_b5f9898fe07a29f9(self);
  common_inventory::inventory_dropammo(spawnoptions);
  common_inventory::inventory_dropweapons(spawnoptions);
  common_inventory::function_dea44924bc39c69a(spawnoptions);
  common_inventory::function_22b6752ea0b8d004(spawnoptions);
  common_inventory::function_c06d8f2a85102c39(spawnoptions);
  common_inventory::function_7191bfc32dde4117(spawnoptions);
  common_inventory::function_bea629729eedb95d(spawnoptions);
  common_inventory::function_457446259943ace1(spawnoptions);
  common_inventory::function_8f0b4f273c78dd61(spawnoptions);
}

function initdroplocations() {
  if(!isDefined(level.calloutglobals.namelocations) || level.calloutglobals.namelocations.size == 0) {
    println("<dev string:x24>");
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

function getdroplocationnearcurrentcircle(radiusbuffer, var_7806d73790c18cf2) {
  location = undefined;

  if(level.juggdroplocations.size > 0) {
    foreach(locinfo in level.juggdroplocations) {
      if(!ispointnearcurrentsafecircle(locinfo, radiusbuffer)) {
        continue;
      }

      if(locinfo.occupied) {
        continue;
      }

      if(function_7d56350293647ac1(locinfo.origin)) {
        continue;
      }

      if(isnearactivejugg(locinfo.origin)) {
        continue;
      }

      if(function_26fec83e59e63569(locinfo.origin, var_7806d73790c18cf2)) {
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

function function_26fec83e59e63569(droplocation, var_7806d73790c18cf2) {
  mindist = getdvarint(@ "hash_5ac354aab53a33fe", 9600);
  mindistsq = mindist * mindist;

  foreach(dropcircle in var_7806d73790c18cf2) {
    if(distance2dsquared(droplocation, dropcircle.origin) < mindistsq) {
      return true;
    }
  }

  return false;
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

function function_7d56350293647ac1(droplocation) {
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
    dropcircle = getdroplocationnearcurrentcircle(radiusbuffer, droplocations);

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

  if(!level.var_236a38f198a8e72a) {
    assertmsg("<dev string:x1a3>" + "<dev string:x1c3>");
    return;
  }

  if(showsplash) {
    var_3d5b45f716852725 = get_br_jugg_setting("br_juggdrop_incoming_splash_setting");
    hud_util::showsplashtoall(var_3d5b45f716852725);
  }

  foreach(dropcircle in droplocations) {
    var_838640e7c9cf34be = function_bc66d85667452aa(dropcircle);
    dropcircle function_4fe21ad5cf317f57(var_838640e7c9cf34be);
    overridestruct = {
      #dropradius: var_838640e7c9cf34be.radius, #droporigin: var_838640e7c9cf34be.origin
    };
    [crate] = namespace_9f3964457e09acb7::function_879c6e5ae52233df(level.var_236a38f198a8e72a, undefined, undefined, overridestruct);
    crate.circleindex = level.br_circle.circleindex;
    level.var_87dcbe75f0888a71[level.var_87dcbe75f0888a71.size] = crate;
    wait randomfloatrange(var_2eb0f4a1ee34f2a3, var_e5997dd5a718245);
  }
}

function private function_4fe21ad5cf317f57(var_838640e7c9cf34be) {
  dropcircle = self;
  dropcircle.origin = var_838640e7c9cf34be.origin;
  dropcircle.dropradius = var_838640e7c9cf34be.radius;

  if(isDefined(dropcircle.beacon)) {
    dropcircle.beacon.origin = dropcircle.origin;
  }
}

function private function_bc66d85667452aa(dropcircle) {
  var_838640e7c9cf34be = {
    #radius: dropcircle.dropradius ?? 5000, #origin: dropcircle.origin
  };

  if(level.br_circle_disabled || !level.br_circle || level.br_circle.circleindex < 0) {
    return var_838640e7c9cf34be;
  }

  safecircleorigin = br_circle::getsafecircleorigin();
  safecircleradius = br_circle::getsafecircleradius();
  var_2ac036881147312e = {
    #radius: safecircleradius, #origin: safecircleorigin
  };
  return namespace_9f3964457e09acb7::function_7d52124313f56a(var_838640e7c9cf34be, safecircleorigin, safecircleradius, 0, undefined, var_2ac036881147312e);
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

function oncrateactivate(initialactivation) {
  juggernaut::oncrateactivated(initialactivation);
  function_4b9b9e9cd326d7d6(initialactivation);
}

function private function_74274ddde34a01be(initialactivation) {
  function_4b9b9e9cd326d7d6(initialactivation);
}

function private function_4b9b9e9cd326d7d6(initialactivation) {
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
    level.var_87dcbe75f0888a71 = arrayremove(level.var_87dcbe75f0888a71, self);
    function_5c7b11daf6c3bd75("time_out");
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
  level.var_87dcbe75f0888a71 = arrayremove(level.var_87dcbe75f0888a71, self);
  function_5c7b11daf6c3bd75("destroyed_in_gas");
  airdrop::destroycrate();
}

function oncrateuse(crate) {
  player = self;
  crate function_786196fe1289d7e0(player);
  crate juggernaut::oncratecaptured(player);
}

function private function_4ae63a48587d5e92(player, leveldata) {
  function_786196fe1289d7e0(player);

  if(leveldata.destroyoncapture) {
    cratecleanup();
  }
}

function private function_786196fe1289d7e0(player) {
  if(!isDefined(self.data)) {
    self.data = {};
  }

  self.data.config = structcopy(level.var_6b65f9b5c3a2c3b, 1);
  player.jugg_source = self.source;
  utility::callsharedfunc(#"gametype", #"hash_db9e9fbfcdcfb4a1", player);
  notifycapturetoplayers(player);
  level.var_87dcbe75f0888a71 = arrayremove(level.var_87dcbe75f0888a71, self);
  self.usedtime = gettime();
  function_5c7b11daf6c3bd75("used");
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

  assert(!isDefined(level.brjuggsettings[source][name]), "<dev string:x21a>" + name + "<dev string:x25a>" + source);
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

function function_5c7b11daf6c3bd75(reason) {
  crate = self;
  player = utility::array_get_first_item(crate.playerscaptured);
  playerid = player ? player getplayerunoid() : "-1";
  dlog_recordevent("dlog_event_br_jugg_crate_info", ["spawn_time", crate.birthtime, "circle_index", crate.circleindex ?? -1, "pos_x", crate.destination[0], "pos_y", crate.destination[1], "used_time", crate.usedtime ?? -1, "player_id", playerid, "reason", reason]);
}

function function_bfc2f117db533367(params) {
  foreach(crate in level.var_87dcbe75f0888a71) {
    crate function_5c7b11daf6c3bd75("end_of_match");
  }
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
    hud_util::showsplashtoall("<dev string:x267>");

    foreach(drop in dropcircles) {
      if(!level.var_236a38f198a8e72a) {
        assertmsg("<dev string:x27c>" + "<dev string:x1c3>");
        return;
      }

      overridestruct = {
        #dropradius: drop.dropradius ?? 5000, #droporigin: drop.origin
      };
      namespace_9f3964457e09acb7::function_879c6e5ae52233df(level.var_236a38f198a8e72a, undefined, undefined, overridestruct);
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

    if(isDefined(trace) && trace["<dev string:x29e>"] != "<dev string:x2a6>") {
      dropcircle = createjuggdroplocation(trace["<dev string:x2b3>"]);
      dropcircle.beacon = spawn("<dev string:x2bc>", dropcircle.origin);
      dropcircle.beacon setModel("<dev string:x2c9>");
      dropcircle.beacon setscriptablepartstate("<dev string:x2dd>", "<dev string:x2ee>", 0);
      dropcircle game_utility::questcircle_create("<dev string:x2f1>", dropcircle.origin, 5000);
      dropcircle game_utility::questcircle_showtoall();
    }

    if(isDefined(dropcircle)) {
      if(!level.var_236a38f198a8e72a) {
        assertmsg("<dev string:x2ff>" + "<dev string:x1c3>");
        return;
      }

      overridestruct = {
        #droporigin: dropcircle.origin
      };
      namespace_9f3964457e09acb7::function_879c6e5ae52233df(level.var_236a38f198a8e72a, undefined, undefined, overridestruct);
    } else {
      iprintlnbold("<dev string:x323>");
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