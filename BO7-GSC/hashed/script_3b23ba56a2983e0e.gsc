/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3b23ba56a2983e0e.gsc
**********************************************/

#using scripts\mp\killstreaks\airdrop.gsc;
#using scripts\mp\killstreaks\chopper_support.gsc;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\gametypes\br_lootchopper;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_publicevents;
#using scripts\mp\gametypes\dmz_bosses;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\points;
#using scripts\mp\vehicles\damage;

#namespace namespace_a30dcdead1a3bf54;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"champion_chopper", &init);
}

function init(eventinfo) {
  eventinfo.activatefunc = &activatefunc;
  eventinfo.waitfunc = &waitfunc;
  eventinfo.postinitfunc = &postinitfunc;
  thread chopperinit();
}

function chopperinit() {
  setDvar(hashcat(@ "scr_", "chopper", "_disabled"), 1);
  setDvar(@ "hash_fb9f16d91bcc8a8", 0);
  setDvar(@ "hash_85e8885fce5027e7", "veh_airdrop_escort_champion_phys");
  setDvar(@ "hash_fad92b3f5a4631f2", "veh9_mil_air_heli_hind_champion_weapons");
  level.var_7b6fcaa8e75ec93e = &function_301dea8397df89e7;
  level.var_6006bb980952f429 = &function_1a82341d8134c141;

  if(getdvarint(@ "hash_58163c73f7fbab8c", 0)) {
    utility::registersharedfunc(#"br_lootchopper", #"championchopper_oncrateuse", &function_378206e8a0a84ec8);
  }

  level dmz_bosses::initbosses();

  dmz_bosses::init_dev_gui("<dev string:x24>");

  boss = level.bosses["chopper"];
  [[boss.initfunc]](boss);
}

function postinitfunc() {}

function waitfunc() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  eventstarttime = calculateeventstarttime();
  wait eventstarttime;
}

function activatefunc() {
  level endon(#"game_ended");
  hud_util::showsplashtoall("br_champion_chopper_event_start");
  br_public::brleaderdialog("public_events_choppers_start");
  setomnvar("ui_minimap_pulse", 1);
  numchoppers = getdvarint(@ "hash_2b0e04a31a35cc57", 1);
  spawnchoppers(numchoppers);
}

function calculateeventstarttime() {
  minstarttime = getdvarfloat(@ "hash_43560f4e801b8dda", 60);
  maxstarttime = getdvarfloat(@ "hash_4378f94e8041a530", 120);

  if(maxstarttime > minstarttime) {
    return randomfloatrange(minstarttime, maxstarttime);
  }

  return minstarttime;
}

function spawnchoppers(numchoppers) {
  var_55896cd0ebec938e = function_d81b3eadda290694();

  if(numchoppers > var_55896cd0ebec938e.size) {
    assertmsg("<dev string:x2c>" + numchoppers + "<dev string:x4c>" + var_55896cd0ebec938e.size);
    numchoppers = var_55896cd0ebec938e.size;
  }

  for(i = 0; i < numchoppers; i++) {
    bossloc = spawnStruct();
    bossloc.origin = var_55896cd0ebec938e[i];
    dmz_bosses::spawnboss("chopper", bossloc);
  }
}

function function_d81b3eadda290694() {
  var_55896cd0ebec938e = [];

  foreach(origin in level.poi_origins) {
    if(br_circle::ispointincurrentsafecircle(origin)) {
      var_55896cd0ebec938e[var_55896cd0ebec938e.size] = origin;
    }
  }

  return utility::array_randomize(var_55896cd0ebec938e);
}

function function_301dea8397df89e7(chopperinstance) {
  chopper = chopperinstance.chopper;
  damage::set_death_callback(chopper vehicle::get_ref(), &chopper_handledeathdamage);
  chopper.lootfunc = &function_1925eb9c137bd602;
  chopper playLoopSound("br_heli_infil_hero_lp");
  objidnum = chopperinstance.objidnum;
  objidpoolmanager::update_objective_icon(objidnum, "hud_icon_minimap_vehicle_heli_hind");
  objidpoolmanager::update_objective_ownerteam(objidnum, chopper.team);
}

function function_1925eb9c137bd602() {
  if(getdvarint(@ "hash_58163c73f7fbab8c", 0)) {
    droplocation = br_lootchopper::lootchopper_finddroplocation(self.origin + (0, 0, 500));

    if(isDefined(droplocation)) {
      plundercrate = airdrop::dropbrlootchoppercrateforpublicevent(self.origin, droplocation);
      plundercrate.usetimeoverride = 10;
    } else {
      assertmsg("<dev string:x5c>" + self.origin);
    }
  }

  playsoundatpos(self.origin, "ks_support_chopper_explode");
}

function function_378206e8a0a84ec8(player) {
  var_5f01d9b22205d080 = "mp/loot/br/champion_mgl/lootset_supply_drop_boss.csv";
  common_item::function_45c338c4003d5f13(self, 0);
  pickupents = [];
  script::demoforcesre("Removed br_lootcache code here. Create script cache key(s) to spawn items if needed.");

  foreach(ent in pickupents) {
    ent.lootsource = "c130_box";
  }

  if(!isDefined(player.lootcachesopened)) {
    player.lootcachesopened = 1;
  } else {
    player.lootcachesopened++;
  }

  player thread points::doscoreevent(#"hash_6499ce3d42f1c7d2");
}

function chopper_handledeathdamage(data) {
  instance = self.bossinstance;

  if(isDefined(instance)) {
    instance notify(#"boss_death");
    instance.killed = 1;
    instance.killer = data.attacker;
  }

  chopper_support::choppersupport_handledeathdamage(data);
  function_4310b0f912543a7f(data);
  self notify(#"death");
  return true;
}

function function_4310b0f912543a7f(data) {
  team = data.attacker.team;
  chopper = self;

  if(!isstring(team)) {
    return;
  }

  data.attacker thread points::doscoreevent(#"hash_adb08e37172d8ef2");
}

function function_1a82341d8134c141(chopperinstance, player) {
  bossname = chopperinstance.name;
  boss = level.bosses[bossname];

  if(isDefined(boss.revealfunc)) {
    chopperinstance[[boss.revealfunc]](player, 0);
  }
}