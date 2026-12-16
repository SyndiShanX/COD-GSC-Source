/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_gametype_plunder.gsc
********************************************************/

#using script_21c19cfc7139d773;
#using script_2d9d24f7c63ac143;
#using script_3c9b67071a28b0ed;
#using scripts\mp\music_br.gsc;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\killstreaks\uav.gsc;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\omnvar_utility;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_tracking;
#using scripts\mp\damagefeedback;
#using scripts\mp\equipment\fulton;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\br;
#using scripts\mp\gametypes\br_analytics;
#using scripts\mp\gametypes\br_c130;
#using scripts\mp\gametypes\br_c130airdrop;
#using scripts\mp\gametypes\br_contract_manager;
#using scripts\mp\gametypes\br_gametypes;
#using scripts\mp\gametypes\br_gulag;
#using scripts\mp\gametypes\br_lootchopper;
#using scripts\mp\gametypes\br_pickups;
#using scripts\mp\gametypes\br_plunder;
#using scripts\mp\gametypes\br_plunder_dispenser;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_publicevents;
#using scripts\mp\gametypes\br_quest_util;
#using scripts\mp\gametypes\br_spawnrespawn;
#using scripts\mp\hostmigration;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\killstreaks\flares;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\killstreaks\nuke;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\rank;
#using scripts\mp\utility\disconnect_event_aggregator;
#using scripts\mp\utility\game;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\lower_message;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\stats;
#using scripts\mp\utility\teams;
#using scripts\mp\utility\weapon;

#namespace br_gametype_plunder;

function main() {
  level.var_dd10333ade220938 = &init;
  br::main();
}

function init() {
  br_gametypes::disablefeature(#"gulag");
  br_gametypes::disablefeature(#"dropbag");

  if(getdvarint(@ "hash_fe3afd6ead4aa523", 1) == 0) {
    br_gametypes::disablefeature(#"teamSpectate");
  }

  br_gametypes::enablefeature(#"allowlatejoiners");
  br_gametypes::disablefeature(#"onelife");
  br_gametypes::disablefeature(#"hash_d09f314945445b30");

  if(getdvarint(@ "hash_d507d3832769e0d7", 1) == 0) {
    br_gametypes::disablefeature(#"kiosk");
  }

  if(getdvarint(@ "hash_df75008333710e55", 1) == 1) {
    br_gametypes::enablefeature(#"tabletreplace");
  }

  br_gametypes::enablefeature(#"infilparachutevfx");
  function_e7e15909bea7cb5f();
  utility::registersharedfunc(#"gametype", #"hash_c58d6a4317d0041e", &playerdropplunderondeath);
  utility::registersharedfunc(#"gametype", #"playershouldrespawn", &playershouldrespawn);
  utility::registersharedfunc(#"gametype", #"spawnhandled", &spawnhandled);
  utility::registersharedfunc(#"gametype", #"hash_a4a6bd5fcad3b24f", &onpickuptakenintobackpack);
  utility::registersharedfunc(#"gametype", #"markplayeraseliminatedonkilled", &markplayeraseliminatedonkilled);
  utility::registersharedfunc(#"gametype", #"packclientmatchdata", &packclientmatchdata);

  if(!utility::issharedfuncdefined(#"gametype", #"lootallowedinbackpack")) {
    utility::registersharedfunc(#"gametype", #"lootallowedinbackpack", &lootallowedinbackpack, 1);
  }

  utility::registersharedfunc(#"gametype", #"playerwelcomesplashes", &playerwelcomesplashes);
  utility::registersharedfunc(#"gametype", #"hash_787878f1f37fb59c", &utility::always_false);
  utility::registersharedfunc(#"plunder", #"hash_ddc8fd635a6d63d8", &_getplunderextractlocations);
  utility::registersharedfunc(#"telemetry", #"hash_c2ff97bbe61f0a3f", &function_3f1b77968a90746d);
  utility::registersharedfunc(#"game", #"hash_897c59c034e10acb", &function_ba76d0967d44991c);
  utility::registersharedfunc(#"gametype", #"hash_4b66ccf48a0d93c5", &function_b19c926df65d8586);
  utility::registersharedfunc(#"gametype", #"viprespawnplayer", &function_7a025e7b6d4f94a);
  utility::registersharedfunc(#"gametype", #"hash_e5952e921a56e06a", &function_39cf227704a4656e);
  utility::registersharedfunc(#"gametype", #"kioskreviveplayer", &function_123038afad9e3dbc);
  level.teamplunderscoremechanic = getdvarint(@ "hash_1a7a6d4ee3338761", 0);
  level.brgametype.maxextractions = getdvarint(@ "hash_b6a790d232323e81", 5);
  level.brgametype.numextractions = 0;
  level.brgametype.firstteam = "tie";
  level.brgametype.var_6c04507ebf9c1226 = 1;
  level.brgametype.var_4eb9a38adad726dd = 1;
  level.br_prematchffa = 0;
  level.topteamsever = [];
  level.lootleaders = [];
  level.expiredlootleaders = [];
  level.called50percentprogress = 0;
  level.called75percentprogress = 0;
  level.called90percentprogress = 0;
  level.dontendonscore = 1;
  scorelimit = getdvarint(@ "hash_a07d25d87bb595de", 1000);

  if(scorelimit > 0) {
    scorelimit *= 10;
    scorelimit *= 100;
    level.scorelimit = scorelimit;
  }

  setDvar(@ "scr_br_magcount", 3);
  setDvar(@ "scr_br_loadout_option", "nothing");
  setdvarifuninitialized(@ "scr_br_respawnmaxteammateoffset", 12000);
  setomnvar("ui_br_circle_state", 4);
  setomnvar("ui_gulag_state", 1);
  setomnvar("ui_hide_redeploy_timer", 1);
  setdvarifuninitialized(@ "hash_bbb179520c2c4a14", 1);
  level.giveloadouteverytime = getdvarint(@ "hash_2efff4c3f474f5c7", 1);
  level.instantbleedoutsquadwipe = getdvarint(@ "hash_c6acab01f606ff92", 1);
  level.bottompercentagetoadjusteconomy = getdvarint(@ "hash_55e51828a59c2c5b", 50);
  level.toppercentagetoadjusteconomy = getdvarint(@ "hash_a1970e3c66611a73", 5);
  level.usemilestonephases = getdvarint(@ "hash_d7a5882fe16d92e3", 1);
  level.milestonephasepercent_vips = getdvarint(@ "hash_59cba3276a3a96c6", 10);
  level.milestonephasepercent_lzs = getdvarint(@ "hash_7fdccbee87a1ff6d", 30);
  level.milestonephasepercent_drops = getdvarint(@ "hash_d6ab3431e584ead8", 50);
  level.milestonephasepercent_helis = getdvarint(@ "hash_beac4d91ad3af5d7", 75);
  level.airdropbasecashamount = getdvarint(@ "hash_f21f22782971c2ac", 750);
  level.hideplacementuntilpercent = getdvarint(@ "hash_bfb818fa6a83f7d2", 10);
  level.hideleaderhashuntilpercent = getdvarint(@ "hash_c124a7a4afb14348", 0);
  level.showplacementsplashesandmusic = getdvarint(@ "hash_63908c5e06402524", 1);
  level.secondsbeforeplacementupdates = getdvarint(@ "hash_e616cb0e727859dd", 60);
  level.disablepercentageannouncements = getdvarint(@ "hash_69e6435403e5c322", 0);
  level.var_b4dae7254ca8ae64 = getdvarint(@ "hash_50c18d3651edf35d", 0);
  level.lootleadermarkcount = getdvarint(@ "scr_plunder_loot_leader_mark_count", 3);
  level.maxlootleadermarkcount = getdvarint(@ "scr_plunder_loot_leader_mark_count", 3);
  level.lootleadermarksize = getdvarint(@ "hash_1650346812659df2", 5000);
  level.lootleaderoneperteam = getdvarint(@ "hash_5fd1126ec81d6b0b", 1) == 1;
  level.lootleadermarksizedynamic = getdvarint(@ "hash_1b7554a04b02683c", 0);
  level.lootleadermarkstrongsize = getdvarint(@ "hash_210471fb05950431", 2000);
  level.lootleadermarkstrongvalue = getdvarint(@ "hash_f53e6f6fddbbbc11", 5000);
  level.lootleadermarkweaksize = getdvarint(@ "hash_fc8b22a888365974", 5000);
  level.lootleadermarkweakvalue = getdvarint(@ "hash_43d67f5054412e02", 1000);
  level.expiredlootleaderenabled = getdvarint(@ "hash_a88980519c8d01b6", 0) == 1;
  level.lootleadermarksontopteams = getdvarint(@ "scr_plunder_loot_leader_mark_top_teams", 2);
  level.plundermusicfirst = getdvarfloat(@ "hash_24c7c305d1ead986", 0.3);
  level.plundermusicsecond = getdvarfloat(@ "hash_3f1f73f0aeec8fd4", 0.5);
  level.plundermusicthird = getdvarfloat(@ "hash_25360b6a507d1e21", 0.75);
  level.plundermusicfourth = getdvarfloat(@ "hash_11b704eda4d01a78", 0.9);
  level.useautorespawn = getdvarint(@ "hash_9ea6558e3fdc02d8", 1);
  level.autorespawnwaittime = getdvarint(@ "hash_4beac336193a373d", 20);
  level.tokenrespawnwaittime = getdvarint(@ "hash_728cba7a2adc64db", level.autorespawnwaittime);
  level.incrementalrespawnpunish = getdvarint(@ "hash_fc3a0f4f0cdd615e", 0);
  level.incrementalrespawnpunishmax = getdvarfloat(@ "hash_5eb645f42926f53b", 15);
  level.respawnheightoverride = getdvarint(@ "scr_plunder_respawnheightoverride", 6000);
  level.respawntimedisable = getdvarint(@ "hash_73dbc19ad4c85d57", 0);
  level.parachutedeploydelay = getdvarfloat(@ "hash_12027360b079c1db", 1.5);
  level.bonusdeathplunder = getdvarint(@ "hash_d8ce253f7d3b81ff", 400);
  level.bonusdeathplunderot = getdvarint(@ "hash_8d7f79a8e24f83cb", 800);
  level.maxplunderdropondeath = getdvarint(@ "hash_39f9da18bb66e22a", 20000);
  level.minplunderdropondeath = getdvarint(@ "hash_e0a487b88d0e4410", 400);
  level.percentageplunderdrop = getdvarint(@ "hash_efd614d3ef385a53", 50);
  level.var_d86b124ce80a6f4b = getdvarint(@ "hash_4e0de97531d62635", 25);
  level.plunderfxondropthreashold = getdvarint(@ "hash_9421b492cb2d2db8", 1500);
  level.maxplunderdropinovertime = getdvarint(@ "hash_f9a79b878dee90d", 20000);
  level.executioncashmultiplier = getdvarfloat(@ "scr_plunder_executioncashmultiplier", 1);
  level.autoassignfirstquest = getdvarint(@ "hash_4a06e0523640f8fa", 0);
  level.quest_domdistmin = getdvarint(@ "hash_ad5a509fceccdbca", 5000);
  level.quest_domdistmax = getdvarint(@ "hash_ad7d5a9fcef33980", 10000);
  level.quest_assdistmin = getdvarint(@ "hash_f976a86d8da6cc4d", 2500);
  level.quest_assdistmax = getdvarint(@ "hash_f952926d8d7e2133", 7500);
  level.quest_scavdistmin = getdvarint(@ "hash_f6aa125a8f31d115", 5000);
  level.quest_scavdistmax = getdvarint(@ "hash_f6cdfc5a8f5a1b6b", 8000);
  level.quest_secretdistmin = getdvarint(@ "hash_f6aa125a8f31d115", 5000);
  level.quest_secretdistmax = getdvarint(@ "hash_f6cdfc5a8f5a1b6b", 8000);
  level.tabletreplacefrequency = getdvarfloat(@ "hash_b72a5778b96923f9", 1);
  level.skipweapondropondeath = getdvarint(@ "hash_8d982a8e8331b9f7", 0);
  level.skipequipmentdropondeath = getdvarint(@ "hash_370fb0965baf2ad5", 1);
  level.allowfultondropondeath = getdvarint(@ "hash_9250bef0872b6dfd", 1);
  level.teamplunderexfil = getdvarint(@ "hash_53675cdab06dbcf5", 0) == 1;
  level.teamplunderexfilshowviponly = getdvarint(@ "hash_7a6732d6b24b1690", 0) == 1;
  level.teamplunderexfilvipuav = getdvarint(@ "hash_efe218d17bdae2fd", 0) == 1;
  level.teamplunderexfiltimer = getdvarint(@ "hash_c655a0b01b13910a", 180);
  level.showplunderextracticonsinworld = getdvarint(@ "hash_25741495f8eabdbe", 1) == 1;
  level.shownonscriptableextracticons = getdvarint(@ "hash_9f64abb53e8eb4f5", 0);
  level.timeoutplunderextractionsites = getdvarint(@ "hash_1908e4e2a813777f", 0);
  level.moveplunderextractionsitesonuse = getdvarint(@ "hash_e5556c731830e8a", 0) == 1;
  level.extractplunderhelihealth = int(getdvarint(@ "hash_4806b7415b66c1b5", 999) * 100);
  level.extractplunderheliinvulnerable = getdvarint(@ "hash_9126054077cbefac", 1);
  level.bankplunderextractinstantly = getdvarint(@ "hash_96c1cdc24f5c05ae", 1);
  level.plunderextractalertnearby = getdvarint(@ "hash_2878716b2c2faf01", 1);
  level.matchstartextractsitedelay = getdvarint(@ "hash_33b1cb6fd6a90efd", 120);
  level.hideallunselectedextractpads = getdvarint(@ "hash_ea045e50c8947e0f", 1);
  level.setupevenlydistributedpads = getDvar(@ "mapname") == "mp_br_mechanics" ? 0 : getdvarint(@ "hash_25feb62305248c26", 1);
  level.scorerequiresbanking = getdvarint(@ "hash_2bc34d5113d02622", 0);
  level.disablewinonscore = getdvarint(@ "hash_1bcb79588e18be26", 0);
  level.doendofmatchotsequence = getdvarint(@ "hash_c567928926183d31", 180);
  level.setallclientomnvarot = level.doendofmatchotsequence > 0;
  level.overtimebuiltintomatchtimer = getdvarint(@ "hash_6c0f2aa1bb3e2b02", 1);
  level.bankingoverlimitwillendot = getdvarint(@ "hash_5406c1b726ff327c", 0);
  level.mapedgeextractionlocs = getdvarint(@ "hash_da53957720737131", 0);
  level.modespawnendofgame = &playerspawnendofgame;
  level.endmatchcameratransitions = getdvarint(@ "hash_ec4443371f0f6367", 1);
  level.overtimecashmultiplier = getdvarfloat(@ "hash_b236ecb84f9d1953", 2);
  setomnvar("ui_br_overtime_cash_multiplier", level.overtimecashmultiplier);
  level.disableonemilannounce = getdvarint(@ "hash_b94883083ec8eb80", 0);
  level.dmzlootleaderupdateonpickup = getdvarint(@ "hash_9efdb377e7ae2dff", 0) == 1;
  level.dmzwincost = getdvarint(@ "hash_a07d25d87bb595de", 1000) * 10;
  level.dmzextractcost = getdvarint(@ "hash_5cb48fb038ec819f", 300);
  level.dmzminextractcost = getdvarint(@ "hash_2c2d8ae182cf1fc", 40);
  level.dmzextractcostdecrease = getdvarint(@ "hash_27a4ecc9aa9f8224", 20);
  level.minplunderextractions = getdvarint(@ "hash_eaacc4689dd5d721", 7);
  level.maxplunderextractions = getdvarint(@ "hash_23f4eae3aeebefd3", 7);
  level.var_9dab19ebbcb4fde2 = getdvarint(@ "hash_2be698011074fc01", 1) == 1;
  level.var_60c9593987ca2cd8 = getdvarint(@ "hash_5a9165d11e511873", 0);
  level.var_b4c8dcabb0437344 = getdvarint(@ "hash_9e2a261d00656441", 1);
  level.var_c13e18e90aee7c5c = getdvarint(@ "hash_b61802a00edccfa9", 1);
  level.var_96a7927f3f03cabf = getdvarint(@ "hash_3f51edcd4ab0e8e0", 0);
  level.var_ff18bb5c2d801f3f = getdvarint(@ "hash_b86cdc68f61cf84", 0);
  level.var_7026b74f0dc81f6e = getdvarint(@ "hash_d29e2cf0e9e41d98", 0);
  level.var_d885f6a1e766b1ec = getdvarint(@ "hash_a4a28649ef4389f4", 1);
  level.brdisablefinalkillcam = 1;
  level.var_96cc681a7f319f53 = &function_d537bcb1073cbd7e;
  thread br_lootchopper::init();
  callback::add("br_currency_changed", &function_34f7006701fc334d);
  callback::add("currency_pickup", &function_d989976239d7d515);
  thread initpostmain();
  thread initdialog();

  thread devthink();
}

function function_b59f1bb53a7e1bcc(team) {
  placements = gamescore::getteamscoreplacements();
  return placements[team];
}

function initpostmain() {
  waittillframeend();
  assert(level.br_plunder.names.size > 0);

  foreach(scriptablename in level.br_plunder.names) {
    common_item::function_13398f0f1186a3f8(scriptablename, &function_dca46c111b6db828);
  }

  level.uavsettings["uav"].timeout = 60;
  flags::gameflaginit("collect_done", 0);
  flags::gameflaginit("helipad_wait_done", 0);
  flags::gameflaginit("placement_updates_allowed", 0);
  flags::gameflaginit("activate_cash_lzs", 0);
  flags::gameflaginit("activate_cash_drops", 0);
  flags::gameflaginit("activate_cash_helis", 0);
  level.modemayconsiderplayerdead = &brmayconsiderplayerdead;
  level.brmodevariantrewardcullfunc = &missions_clearinappropriaterewards;
  level.ononeleftevent = &ononeleftevent;
  level.onplayerkilled = &onplayerkilled;
  level.onpostkillcamcallback = &onpostkillcamcallback;
  level.ontimelimit = &ontimelimit;
  callback::add(#"player_spawned", &playerlootleadervalidity);
  disconnect_event_aggregator::registerondisconnecteventcallback(&onplayerdisconnect);
  thread setupmission();
  thread br_lootchopper::lootchopper_managespawns();
  thread br_c130airdrop::c130airdrop_managedrop();
  level thread br_plunder_dispenser::init();
  level.lootleadermarks = [];
  level.expiredlootleadermarks = [];

  for(i = 0; i < level.lootleadermarkcount; i++) {
    if(level.lootleadermarksontopteams > 0 && i == 0) {
      idindex = "LootLeaderTop_Plunder";
    } else {
      idindex = "LootLeader_Plunder";
    }

    instance = spawnStruct();

    instance.debugtype = "<dev string:x24>";

    instance.modifier = "";
    instance game_utility::questcircle_create(idindex, undefined, level.lootleadermarksize);
    level.lootleadermarks[i] = instance;
    instance = spawnStruct();

    instance.debugtype = "<dev string:x24>";

    instance.modifier = "";
    instance game_utility::questcircle_create("Expired_" + idindex, undefined, level.lootleadermarksize);
    level.expiredlootleadermarks[i] = instance;
  }

  if(!level.usemilestonephases) {
    level thread placementupdatewait();
  }

  thread waitandstartplunderpolling();
  level thread br_analytics::initcashtracking();
  cleanupents();

  if(level.teamplunderscoremechanic) {
    if(getdvarfloat(@ "scr_plunder_loot_leader_update_interval", 15) > 0) {
      level thread updatelootleadersonfixedinterval();
    }
  }

  if(level.showplunderextracticonsinworld && level.shownonscriptableextracticons) {
    level thread createheliextractobjectiveicons();
  }

  thread function_3d71a4a24cd9e202();

  if(level.mapedgeextractionlocs) {
    level thread initextractionlocations();
  }

  level.validautoassignquests = [];
  level.validautoassignquests[0] = "assassination";
  level.validautoassignquests[1] = "domination";
  level.validautoassignquests[2] = "scavenger";
  level thread eomawardplayerxp();

  if(level.endmatchcameratransitions) {
    level thread initendcameralocations();
  }

  speed = getdvarint(@ "hash_541028f96f581a0a", -1);

  if(speed > 0) {
    level.br_level.c130_speedoverride = speed;
  }

  level thread changecirclestateatlowtime();

  if(level.doendofmatchotsequence && level.overtimebuiltintomatchtimer) {
    level thread changetimertoovertimetimer();
  }

  thread onprematchfadedone();
}

function function_d537bcb1073cbd7e() {
  thread br_plunder::setupplunderextractionsites();
  br_plunder::initheliextractanims();
  br_plunder::inithelipropanims();
  level._effect["vfx_extract_smoke"] = loadfxasset("vfx_iw8_br_gameplay_adv_supply_drop_marker");
  level._effect["vfx_br_cashLeaderBag"] = loadfxasset("vfx_iw8_br_gameplay_money_vip_burst");
  br_plunder::initvo();
  br_plunder::initplayerplunderevents();
  br_plunder::plunder_initrepositories();
  fulton::fulton_init();
  br_plunder::initteamdatafields();
  br_plunder::inithelirepository();
}

function function_34f7006701fc334d(params) {
  player = self;
  originaltotal = params.originaltotal ?? 0;
  currenttotal = params.currenttotal ?? 0;
  amount = params.amount ?? 0;
  plunderdelta = currenttotal - originaltotal;

  if(plunderdelta != 0) {
    if(!isDefined(level.teamdata[self.team]["plunderTeamTotal"])) {
      level.teamdata[self.team]["plunderTeamTotal"] = 0;
    }

    level.teamdata[self.team]["plunderTeamTotal"] = level.teamdata[self.team]["plunderTeamTotal"] + plunderdelta;
  }
}

function onprematchfadedone() {
  flags::gameflagwait("prematch_fade_done");

  foreach(player in level.players) {
    player thread namespace_b89e5a196c93a093::clearbackpack();
  }
}

function function_3d71a4a24cd9e202() {
  if(level.timeoutplunderextractionsites > 0) {
    flags::gameflagwait("prematch_done");

    if(level.matchstartextractsitedelay > 0) {
      wait level.matchstartextractsitedelay;
    }

    level thread startplunderextractiontimers();
  }
}

function changecirclestateatlowtime() {
  level endon(#"game_ended");

  if(br_public::function_379fb7b09f4ef13e()) {
    return;
  }

  level endon(#"end_circlestate_timer");
  flags::gameflagwait("prematch_done");
  timer = game_utility_mp::function_82e3606d184524fe();
  setomnvar("ui_br_circle_state", 5);
  setomnvar("ui_hardpoint_timer", gettime() + int(timer * 1000));
  wait int(max(timer - 300, 0));
  setomnvar("ui_br_circle_state", 6);
}

function changetimertoovertimetimer() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_done");
  timer = game_utility_mp::function_82e3606d184524fe();
  waittime = int(max(timer - level.doendofmatchotsequence, 0));

  if(waittime <= 0) {
    return;
  }

  wait waittime;
  level notify(#"end_circlestate_timer");
  level thread triggerovertimetimer(undefined, undefined, 1);
}

function waitandstartplunderpolling() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_done");
  thread plunderrankupdate();
}

function cleanupents() {
  game_utility::removematchingents_bykey("delete_on_load", "targetname");
  game_utility::removematchingents_bymodel("door_prison_cell_metal_mp", 1);
  game_utility::removematchingents_bymodel("door_wooden_panel_mp_01", 1);
  game_utility::removematchingents_bymodel("me_electrical_box_street_01", 1);
}

function onplayerdisconnect(player) {
  if(isDefined(player) && flags::gameflag("prematch_done")) {
    player br::droponplayerdeath();

    if(isDefined(level.numteamswithplayers)) {
      if(level.teamdata[player.team]["players"].size == 0) {
        level.numteamswithplayers--;
      }

      return;
    }

    teams::calculatenumteamswithplayers();
  }
}

function ononeleftevent(team) {}

function onpickuptakenintobackpack(pickupent) {
  if(!(isDefined(pickupent.scriptablename) && level.var_2f2c677e6045272d)) {
    return;
  }

  var_f9b347f588c5c077 = br_pickups::function_b6ce9af1f1dbcb98(pickupent.scriptablename);

  if(var_f9b347f588c5c077) {
    namespace_a815064a7da3b72f::ftue_triggertip("br_ftue_valuables");
  }
}

function playerwelcomesplashes(data) {
  self endon(#"disconnect");
  self waittill(#"spawned_player");
  wait 1;

  if(!level.br_infils_disabled) {
    self waittill(#"joining_infil");
  } else {
    flags::gameflagwait("prematch_done");
  }

  wait 1;

  if(level.mapname == "<dev string:x2d>" && getdvarint(@ "hash_7713e10380b6cb97", 0) == 0) {
    if(isDefined(self.plotarmor)) {
      self.plotarmor = undefined;
    }
  }

  level thread teams::calculatenumteamswithplayers();

  if(soundexists("dx_bra_uktl_bm_tut_earn_cash")) {
    level br_public::brleaderdialogplayer("bm_tut_earn_cash", self);
  }

  if(level.var_7026b74f0dc81f6e) {
    hud_message::showsplash("br_gametype_plunder_welcome", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
  }

  if(self.isbrsquadleader) {
    level br_public::brleaderdialogplayer("deploy_squad_leader", self, 1, 0, 4.5);
  }

  if(level.autoassignfirstquest && level.br_prematchstarted) {
    autoassignquest(self);
  }
}

function spawnhandled(player) {
  return player.br_infilstarted && flags::gameflag("prematch_done");
}

function getdropbagdelay() {}

function trackserverend() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_done");
  var_e046b739bcbc9e72 = 0;
  var_9320fc26bcd6ea72 = 0;
  var_3bcc31fe83c67dc4 = 0;

  if(br_public::function_379fb7b09f4ef13e()) {
    return;
  }

  while(true) {
    wait 1;
    timeremaining = gamelogic_mp::gettimeremaining() / 1000;

    if(level.bmoovertime) {
      break;
    }

    if(timeremaining <= 600 && !var_e046b739bcbc9e72) {
      var_e046b739bcbc9e72 = 1;
      setomnvar("ui_br_circle_state", 1);

      foreach(player in level.players) {
        player lower_message::setlowermessageomnvar("br_dmz_10minwarning", undefined, 10);
      }

      continue;
    }

    if(timeremaining <= 300 && !var_9320fc26bcd6ea72) {
      var_9320fc26bcd6ea72 = 1;
      setomnvar("ui_br_circle_state", 2);

      foreach(player in level.players) {
        player lower_message::setlowermessageomnvar("br_dmz_5minwarning", undefined, 10);
      }

      continue;
    }

    if(timeremaining <= 0 && !var_3bcc31fe83c67dc4) {
      var_3bcc31fe83c67dc4 = 1;

      if(level.teamplunderscoremechanic) {
        return;
      }

      setomnvar("ui_nuke_countdown_active", 0);
      level.mercywintriggered = 1;
      var_78e28e74ac1a8348 = findanyaliveplayer();

      if(isPlayer(var_78e28e74ac1a8348)) {
        var_78e28e74ac1a8348 nuke::tryusenuke();
        wait 10;
        emptyteam = findteamwithnoplayers();
        level thread gamelogic_mp::endgame(emptyteam, game["end_reason"]["mercy_win"], game["end_reason"]["mercy_loss"], 0, 1);
        continue;
      }

      emptyteam = findteamwithnoplayers();
      level thread gamelogic_mp::endgame(emptyteam, game["end_reason"]["mercy_win"], game["end_reason"]["mercy_loss"], 0, 1);
    }
  }
}

function findanyaliveplayer() {
  teamkeys = getarraykeys(level.teamdata);

  foreach(key in teamkeys) {
    if(level.teamdata[key]["alivePlayers"].size > 0) {
      return level.teamdata[key]["alivePlayers"][0];
    }
  }
}

function findteamwithnoplayers() {
  teamkeys = getarraykeys(level.teamdata);

  foreach(key in teamkeys) {
    if(level.teamdata[key]["players"].size == 0) {
      return key;
    }
  }

  return "tie";
}

function onplayerkilled(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, killid) {
  br::onplayerkilled(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, killid);

  if(br_public::function_379fb7b09f4ef13e()) {
    return;
  }

  var_b9698cee334628a8 = getdvarint(@ "hash_2af6e6a061931dc", 7500);

  if(isDefined(level.splashtime_vip) && level.splashtime_vip + var_b9698cee334628a8 > gettime()) {
    hud_message::showsplash("bm_vips_marked");
  }

  if(isDefined(level.splashtime_lzs) && level.splashtime_lzs + var_b9698cee334628a8 > gettime()) {
    hud_message::showsplash("bm_extract_heli_start");
  }

  if(isDefined(level.splashtime_drops) && level.splashtime_drops + var_b9698cee334628a8 > gettime()) {
    hud_message::showsplash("br_c130airdrop_incoming");
  }

  if(isDefined(level.splashtime_helis) && level.splashtime_helis + var_b9698cee334628a8 > gettime()) {
    hud_message::showsplash("br_lootchopper_incoming");
  }
}

function brmayconsiderplayerdead(player) {
  return true;
}

function playershouldrespawn(data) {
  return true;
}

function setupmission() {
  level.brgametype.extractposition = getextractionposition();
  thread makeextractionobjective();
}

function getextractionposition() {
  var_c203ad604f17feb9 = 2500;
  centerpt = level.br_level.br_mapcenter;
  randomangles = (0, randomfloatrange(0, 360), 0);
  pathdir = anglesToForward(randomangles);
  pathradius = level.br_level.br_circleradii[0] * 2;
  endpt = centerpt + pathdir * pathradius;
  endpt = br_c130::snappointtooutofboundstriggertrace(centerpt, endpt);
  startheight = 0;
  heightent = killstreak_utility::getkillstreakairstrikeheightent();

  if(isDefined(heightent)) {
    startheight = heightent.origin[2];
  }

  start = (endpt[0], endpt[1], startheight);
  groundpt = tracegroundpoint(start);
  endpt = groundpt + (0, 0, var_c203ad604f17feb9);
  return endpt;
}

function makeextractionobjective() {
  objectiveiconid = objidpoolmanager::requestobjectiveid(1);
  level.brgametype.objectiveiconid = objectiveiconid;
  assert(objectiveiconid != -1);

  if(objectiveiconid != -1) {
    objidpoolmanager::objective_add_objective(objectiveiconid, "current", level.brgametype.extractposition, "icon_waypoint_koth");
    objidpoolmanager::update_objective_setbackground(objectiveiconid, 0);
    objidpoolmanager::objective_playermask_hidefromall(objectiveiconid);
  }
}

function setupmissionwidget() {
  flags::gameflagwait("prematch_done");
  xp = getcurrentxp();
  startindex = br_contract_manager::getquesttableindex("gt_extract_1");

  foreach(player in level.players) {
    player br_contract_manager::setquestindexomnvar(startindex);
    player br_contract_manager::uiobjectivesetparameter(xp);
  }
}

function getcurrentxp() {
  xp = getdvarint(@ "hash_911e056fab287a06", 5000);
  xpmin = getdvarint(@ "hash_728f3c5d729a3f2d", 2000);
  xpdecrease = getdvarint(@ "hash_802cc155c089e133", 200);

  if(xpmin > 0) {
    xp = int(max(xpmin, xp - level.brgametype.numextractions * xpdecrease));
  }

  return xp;
}

function showextractionobjectivetoteam(team) {
  teammates = level.teamdata[team]["players"];

  foreach(player in teammates) {
    objidpoolmanager::objective_playermask_addshowplayer(level.brgametype.objectiveiconid, player);
  }
}

function hideextractionobjectivefromteam(team) {
  teammates = level.teamdata[team]["players"];

  foreach(player in teammates) {
    objidpoolmanager::objective_playermask_hidefrom(level.brgametype.objectiveiconid, player);
  }
}

function doteamextractedupdate() {
  level.brgametype.numextractions++;
  level.brgametype.hudextractnum setvalue(level.brgametype.numextractions);
  level.brgametype.hudextractnum thread huddopulse();
  level.brgametype.hudextractmax thread huddopulse();
  cost = getcost();
  level.brgametype.hudcost setvalue(cost * 10);

  foreach(entry, teamdata in level.teamdata) {
    if(teamdata["teamCount"] > 0) {
      updateteamplunderhud(entry);
    }
  }

  xp = getcurrentxp();

  foreach(player in level.players) {
    if(!br_spawnrespawn::isteamextracted(player.team)) {
      player thread hud_message::showsplash("br_gametype_extract_extracted");
      player br_contract_manager::uiobjectivesetparameter(xp);
    }
  }
}

function brendgame() {
  function_442433a864199f3b();
  wait 1.5;
  handleendgamesplash();
  gamelogic_mp::endgame_regularmp(level.brgametype.firstteam, game["end_reason"]["objective_completed"], game["end_reason"]["br_eliminated"]);
}

function function_442433a864199f3b() {
  placements = gamescore::getteamscoreplacements();

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    placement = placements[player.team] ?? 1;
    player omnvar_utility::setcachedclientomnvar("ui_br_team_placement", placement);
    player omnvar_utility::setcachedclientomnvar("ui_br_player_position", placement);
  }
}

function handleendgamesplash() {
  foreach(player in level.players) {
    if(!br_spawnrespawn::isteamextracted(player.team)) {
      player omnvar_utility::setcachedclientomnvar("post_game_state", 2);
    }
  }
}

function function_178f2cb26287010a() {
  if(!isDefined(self.var_c703d6eac6f0908d)) {
    self.var_c703d6eac6f0908d = [];
    self.var_c703d6eac6f0908d[0] = 0;
    self.var_c703d6eac6f0908d[1] = 0;
    self.var_c703d6eac6f0908d[2] = 0;
    self.var_c703d6eac6f0908d[3] = 0;
    self.var_c703d6eac6f0908d[4] = 0;
  }

  totalcash = self.plundercount + self.plunderbanked;
  var_c9c64d84066ccbf9 = self.var_c703d6eac6f0908d[0] + self.var_c703d6eac6f0908d[1] + self.var_c703d6eac6f0908d[2] - self.var_c703d6eac6f0908d[3] - self.var_c703d6eac6f0908d[4];
  var_f12de9b8b9a151b2 = var_c9c64d84066ccbf9 - totalcash;
  self setplayerdata(level.var_6f9b00680ed002d8, "plunderAARValue", 0, int(var_f12de9b8b9a151b2));
  self setplayerdata(level.var_6f9b00680ed002d8, "plunderAARValue", 1, int(self.var_c703d6eac6f0908d[4]));
  self setplayerdata(level.var_6f9b00680ed002d8, "plunderAARValue", 2, int(self.var_c703d6eac6f0908d[3]));
  self setplayerdata(level.var_6f9b00680ed002d8, "plunderAARValue", 3, int(self.var_c703d6eac6f0908d[2]));
  self setplayerdata(level.var_6f9b00680ed002d8, "plunderAARValue", 4, int(self.var_c703d6eac6f0908d[1]));
  self setplayerdata(level.var_6f9b00680ed002d8, "plunderAARValue", 5, int(self.var_c703d6eac6f0908d[0]));
  self setplayerdata(level.var_6f9b00680ed002d8, "plunderAARValue", 6, int(totalcash));
  br_analytics::function_1d9ce94acd8288a1(br_plunder::getteamplunder(self.team) * 100, game["teamPlacements"][self.team], totalcash, self.var_c703d6eac6f0908d[0], self.var_c703d6eac6f0908d[1], self.var_c703d6eac6f0908d[2], self.var_c703d6eac6f0908d[3], self.var_c703d6eac6f0908d[4]);

  if(level.var_ff18bb5c2d801f3f) {
    team = self.team;

    if(!isDefined(level.var_b2ab59e6058508ba)) {
      level.var_b2ab59e6058508ba = [];
    }

    if(!isDefined(level.var_b2ab59e6058508ba[team])) {
      level.var_b2ab59e6058508ba[team] = spawnStruct();
      level.var_b2ab59e6058508ba[team].cashtotal = 0;
      level.var_b2ab59e6058508ba[team].var_eeeb6393ec38fbf9 = 0;
      level.var_b2ab59e6058508ba[team].contracttotal = 0;
      level.var_b2ab59e6058508ba[team].var_5b0a48ecf5aa043d = 0;
      level.var_b2ab59e6058508ba[team].ondeathtotal = 0;
      level.var_b2ab59e6058508ba[team].purchasetotal = 0;
      level.var_b2ab59e6058508ba[team].var_e9f8d794d5cf30dd = 0;
    }

    level.var_b2ab59e6058508ba[team].cashtotal += totalcash;
    level.var_b2ab59e6058508ba[team].var_eeeb6393ec38fbf9 += self.var_c703d6eac6f0908d[0];
    level.var_b2ab59e6058508ba[team].contracttotal += self.var_c703d6eac6f0908d[1];
    level.var_b2ab59e6058508ba[team].var_5b0a48ecf5aa043d += self.var_c703d6eac6f0908d[2];
    level.var_b2ab59e6058508ba[team].ondeathtotal += self.var_c703d6eac6f0908d[3];
    level.var_b2ab59e6058508ba[team].purchasetotal += self.var_c703d6eac6f0908d[4];
    level.var_b2ab59e6058508ba[team].var_e9f8d794d5cf30dd += var_f12de9b8b9a151b2;
  }

  if(level.var_96a7927f3f03cabf) {
    logstring("Player Plunder Total: { Name: " + self.name + ", Team: " + self.team + ", Total Cash: " + totalcash + ", Looted: " + self.var_c703d6eac6f0908d[0] + ", Contracts: " + self.var_c703d6eac6f0908d[1] + ", Valuables: " + self.var_c703d6eac6f0908d[2] + ", Lost On Death: " + self.var_c703d6eac6f0908d[3] + ", Lost On Purchase: " + self.var_c703d6eac6f0908d[4] + ", Net Dropped: " + var_f12de9b8b9a151b2 + " }");
  }
}

function setuptimelimit() {
  level endon(#"game_ended");
  var_da985de47c1f142a = 120;
  flags::gameflagwait("prematch_done");

  if(!level.br_infils_disabled) {
    level waittill(#"br_ready_to_jump");
  }

  waitframe();
  missionhud = createhudelem(&"mp_br_ingame/extract_collect_plunder", undefined, "CENTER", "CENTER", 0, -170);
  missionhud.alpha = 1;
  timerhud = hud_util::createservertimer("default", 1.5);
  timerhud hud_util::setpoint("CENTER", "CENTER", 0, -150);
  collecttime = getdvarint(@ "hash_a718bf7355e667a3", 180);

  if(collecttime > 0) {
    setomnvar("ui_hardpoint_timer", gettime() + int(collecttime * 1000));
    timerhud settimer(collecttime);
    wait collecttime;
  }

  flags::gameflagset("collect_done");
  var_d28837ef056e59f7 = getdvarint(@ "hash_9fd551b851144f28", 180);

  if(var_d28837ef056e59f7 > 0) {
    missionhud.label = &"mp_br_ingame/extract_helipads_active";
    missionhud thread huddopulse();
    setomnvar("ui_hardpoint_timer", gettime() + int(var_d28837ef056e59f7 * 1000));
    timerhud settimer(var_d28837ef056e59f7);
    wait var_d28837ef056e59f7;
  }

  flags::gameflagset("helipad_wait_done");
  var_3a7eae1556c12376 = getdvarint(@ "hash_db683ed24a430594", 840);
  missionhud.label = &"mp_br_ingame/extract_helipad";
  missionhud thread huddopulse();
  setomnvar("ui_hardpoint_timer", gettime() + int(var_3a7eae1556c12376 * 1000));
  timerhud settimer(var_3a7eae1556c12376);
  var_cdf264f65c550524 = max(var_3a7eae1556c12376 - var_da985de47c1f142a, 0);
  wait var_cdf264f65c550524;
  timeleft = max(var_3a7eae1556c12376 - var_cdf264f65c550524, 0);
  timerhud.color = (1, 0, 0);
  timerhud thread huddopulse();
  thread clocksounds(timeleft);
  wait timeleft;
  timerhud destroy();
  thread brendgame();
}

function clocksounds(timeleft) {
  level endon(#"game_ended");

  while(timeleft > 0) {
    dosound = 0;
    clocksoundalias = gamelogic_mp::getclocksoundaliasfortimeleft(timeleft);

    if(timeleft > 60 && timeleft % 10 == 0 || timeleft <= 60 && timeleft > 30 && timeleft % 2 == 0 || timeleft <= 30) {
      dosound = 1;
    }

    if(dosound) {
      foreach(player in level.players) {
        player playlocalsound(clocksoundalias);
      }
    }

    timeleft -= 1;
    wait 1;
  }
}

function function_f14b3f437f2e6acd(timeleft) {
  level endon(#"game_ended");
  wait 2;

  while(timeleft > 0) {
    dosound = 0;
    clocksoundalias = gamelogic_mp::getclocksoundaliasfortimeleft(timeleft);

    if(timeleft <= 10) {
      dosound = 1;
    }

    if(dosound) {
      foreach(player in level.players) {
        player playlocalsound(clocksoundalias);
      }
    }

    timeleft -= 1;
    wait 1;
  }
}

function setupteamplunderhud() {
  var_6c648c52c67d1fdb = 155;
  var_6bb7a8e1043d2d6e = 15;
  var_81d6f167db0051a6 = -3;
  var_561e709ca7f19e05 = 3;

  if(level.teamplunderscoremechanic) {
    cost = getwincost();
    text = &"hash_2269cc85fcfaca9a";
    hudcost = cost;
  } else {
    cost = getcost();
    text = &"mp_br_ingame/extract_cost_text";
    hudcost = cost * 10;
  }

  level.brgametype.hudcoststring = createhudelem(text, undefined, "LEFT", "CENTER", var_561e709ca7f19e05, var_6c648c52c67d1fdb, undefined, undefined, 1);
  level.brgametype.hudcost = createhudelem(&"mp_br_ingame/extract_cost_million", undefined, "LEFT", "CENTER", 65 + var_561e709ca7f19e05, var_6c648c52c67d1fdb, undefined, undefined, 1);
  level.brgametype.hudplunderstring = createhudelem(&"mp_br_ingame/your_team_plunder_text", undefined, "RIGHT", "CENTER", 5 + var_81d6f167db0051a6, var_6c648c52c67d1fdb, undefined, undefined, 1);
  var_e796d18090d7f46b = 0;
  level.brgametype.leaderplunderstring = createhudelem(&"mp_br_ingame/leader_plunder_text", var_e796d18090d7f46b, "CENTER", "CENTER", 0, var_6c648c52c67d1fdb + var_6bb7a8e1043d2d6e, undefined, undefined, 1);

  foreach(team in level.teamnamelist) {
    hudplunder = createhudelem(&"mp_br_ingame/extract_plunder", 0, "RIGHT", "CENTER", 70 + var_81d6f167db0051a6, var_6c648c52c67d1fdb, undefined, team, 1);
    hudplacement = createhudelem(&"mp_br_ingame/st_place", undefined, "RIGHT", "CENTER", -65 + var_81d6f167db0051a6, var_6c648c52c67d1fdb, undefined, team, 1);
    hudplacement setvalue(1);
    hudplunder.placement = hudplacement;
    setteamplunderhud(team, hudplunder);
  }

  flags::gameflagwait("prematch_done");

  if(!level.br_infils_disabled) {
    level waittill(#"br_ready_to_jump");
  }

  level.brgametype.hudcoststring.alpha = 1;
  level.brgametype.hudcost.alpha = 1;
  level.brgametype.hudplunderstring.alpha = 1;
  level.brgametype.leaderplunderstring.alpha = 1;

  foreach(team in level.teamnamelist) {
    hudplunder = getteamplunderhud(team);
    hudplunder.alpha = 1;
    hudplunder.placement.alpha = 1;
  }
}

function setteamplunderhud(team, hudelem) {
  level.teamdata[team]["hudPlunder"] = hudelem;
  hudelem.plundercount = 0;
  hudelem.plundercountroll = 0;
}

function getteamplunderhud(team) {
  return level.teamdata[team]["hudPlunder"];
}

function createhudelem(label, value, point, relativepoint, xoffset, yoffset, color, team, fontscale = 1.5, player) {
  if(isDefined(team)) {
    fontelem = newteamhudelem(team);
  } else if(isDefined(player)) {
    fontelem = newclienthudelem(player);
  } else {
    fontelem = newhudelem();
  }

  fontelem.elemtype = "font";
  fontelem.font = "default";
  fontelem.fontscale = fontscale;
  fontelem.basefontscale = fontscale;
  fontelem.x = 0;
  fontelem.y = 0;
  fontelem.width = 0;
  fontelem.height = int(level.fontheight * fontscale);
  fontelem.xoffset = 0;
  fontelem.yoffset = 0;
  fontelem.children = [];
  fontelem hud_util::setparent(level.uiparent);
  fontelem.hidden = 0;
  fontelem.alpha = 0;
  fontelem hud_util::setpoint(point, relativepoint, xoffset, yoffset);

  if(isDefined(label)) {
    fontelem.label = label;
  }

  if(isDefined(value)) {
    fontelem setvalue(value);
  }

  if(isDefined(color)) {
    fontelem.color = color;
  }

  return fontelem;
}

function sortplayerplunderscores(score1, score2) {
  return score1 > score2;
}

function hackclientomnvarclamp(omnvar, val) {
  valclamp = int(min(val, 131072));
  assert(val == valclamp, "<dev string:x3d>" + val);
  omnvar_utility::setcachedclientomnvar(omnvar, valclamp);
}

function hackomnvarclamp(omnvar, val) {
  valclamp = int(min(val, 131072));
  assert(val == valclamp, "<dev string:x3d>" + val);
  omnvar_utility::setcachedgameomnvar(omnvar, valclamp);
}

function plunderrankupdate() {
  level endon(#"game_ended");
  var_27aac539cdead110 = 0;
  var_f45c2be7325ffe84 = [];
  var_c702970c854555ca = 0;
  var_811b691d7e566589 = 0;
  var_5d4cdb4ed9bea61d = 0;
  var_47e5a4cff64d480c = 0;
  var_dcebe3fe0a1d7d3b = 0;
  var_e2822cbf26804a80 = 0;
  var_37a08098fe75abf5 = level.hideleaderhashuntilpercent != 0;
  level.splashtime_vip = undefined;
  level.splashtime_lzs = undefined;
  level.splashtime_drops = undefined;
  level.splashtime_helis = undefined;

  while(true) {
    waittillframeend();
    var_f22c8f0f0772c6f8 = level.called50percentprogress && level.called75percentprogress && level.called90percentprogress;
    wincost = getwincost();
    var_27aac539cdead110 += level.framedurationseconds;

    if(level.usemilestonephases) {
      var_5c58b0b02fe77ca5 = flags::gameflag("placement_updates_allowed");
    } else {
      var_5c58b0b02fe77ca5 = var_27aac539cdead110 > level.secondsbeforeplacementupdates;
    }

    splashesallowed = level.showplacementsplashesandmusic && var_5c58b0b02fe77ca5;
    placements = gamescore::getteamscoreplacements();
    var_1ddc65377fbc06a1 = level.teamplunderscoremechanic;
    team90 = undefined;
    team75 = undefined;
    team50 = undefined;
    var_6989b73224d99e93 = [];
    playerscores = [];
    playerlookup = [];
    winningteam = "none";
    secondplaceteam = "none";
    highscore = -1;
    secondplacescore = -1;

    foreach(team in level.teamnamelist) {
      plundercount = br_plunder::getteamplunder(team);
      bankedplunder = br_plunder::getbankedplunder(team);
      delta = updateteamplunderscore(plundercount, team, level.brgametype.firstteam);
      previousplacement = getpreviousplacement(team);
      placement = placements[team];

      if(plundercount > highscore) {
        if(highscore > secondplacescore) {
          secondplacescore = highscore;
          secondplaceteam = winningteam;
        }

        highscore = plundercount;
        winningteam = team;
      } else if(winningteam != "none") {
        if(plundercount > secondplacescore) {
          secondplacescore = plundercount;
          secondplaceteam = team;
        }
      }

      pockets = (plundercount - bankedplunder) * 10;
      total = plundercount * 10;
      banked = total - pockets;

      if(pockets < 0) {
        println("<dev string:x72>" + plundercount + "<dev string:xc4>" + bankedplunder + "<dev string:xd9>" + pockets);
        pockets = 0;
      }

      if(total >= wincost * 0.9) {
        team90 = team;
      } else if(total >= wincost * 0.75) {
        team75 = team;
      } else if(total >= wincost * 0.5) {
        team50 = team;
      }

      level thread music_br::function_62cd7abed575c794(total, wincost);
      players = teams::getfriendlyplayers(team, 0);

      foreach(player in players) {
        placement = placements[player.team];

        if(!var_dcebe3fe0a1d7d3b) {
          placement = 155;
        }

        player omnvar_utility::setcachedclientomnvar("ui_br_team_placement", placement);
        player omnvar_utility::setcachedclientomnvar("ui_br_player_position", placement);
        player hackclientomnvarclamp("ui_br_team_cash_banked", int(banked * 0.1));
        player hackclientomnvarclamp("ui_br_team_cash_pockets", int(pockets * 0.1));
        playerscores[player.guid] = player.plundercount;
        playerlookup[player.guid] = player;
      }

      if(splashesallowed) {
        if(placement == 1) {
          var_6989b73224d99e93[var_6989b73224d99e93.size] = team;
        } else if(placement <= 5) {
          if(previousplacement > 5) {
            if(getdvarint(@ "hash_eabb43d303ca5c9c", 0)) {
              hud_util::showsplashtoteam(team, "bm_top_5", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
            }
          }
        } else if(placement <= 10) {
          if(previousplacement > 10) {
            if(getdvarint(@ "hash_a245d6517f1b4f1c", 0)) {
              hud_util::showsplashtoteam(team, "bm_top_10", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
            }
          }
        }
      }

      if(total >= wincost) {
        autobankteamplunder(team);

        if(var_1ddc65377fbc06a1 && level.doendofmatchotsequence > 0 && !level.disablewinonscore) {
          level thread triggerovertimetimer(team, level.teamdata[team]["plunderBanked"] * 10 >= wincost);
          continue;
        }

        if(var_1ddc65377fbc06a1 && level.doendofmatchotsequence > 0 && level.disablewinonscore) {
          level.initialwinningteam = team;
          continue;
        }

        if(level.teamplunderexfil && !level.exfilactive) {
          level.exfilactive = 1;
          level thread startbmoexfilprocess(team);
          continue;
        }

        if(!level.teamplunderexfil && var_1ddc65377fbc06a1 && !level.disablewinonscore) {
          level thread givewincondition(team);
        }
      }
    }

    teamsorted = [];
    playersorted = [];

    if(level.lootleadermarksontopteams == 1) {
      teamsorted = tablesort(game["teamPlacements"]);
    } else {
      if(level.lootleadermarksontopteams == 2) {
        teamsorted[0] = winningteam;
      }

      playersorted = tablesort(playerscores, 1);
    }

    level.brgametype.firstteam = winningteam;

    if(winningteam == "none") {
      var_f45c2be7325ffe84 = [];
      waitframe();
      continue;
    }

    if(secondplaceteam != "none") {
      hackomnvarclamp("ui_br_cash_second", int(secondplacescore));
    }

    hackomnvarclamp("ui_br_cash_leader", int(highscore));

    if(!var_37a08098fe75abf5 && highscore * 10 >= wincost * level.hideleaderhashuntilpercent * 0.01) {
      setomnvar("ui_br_leader_hash_percentage_hit", 1);
      var_37a08098fe75abf5 = 1;
    }

    if(!var_e2822cbf26804a80 && level.usemilestonephases) {
      if(!var_c702970c854555ca && highscore * 10 >= wincost * level.milestonephasepercent_vips * 0.01) {
        var_c702970c854555ca = 1;
        level.splashtime_vip = gettime();
        flags::gameflagset("placement_updates_allowed");

        if(!br_public::function_379fb7b09f4ef13e()) {
          hud_util::showsplashtoall("bm_vips_marked", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
        }
      }

      if(!var_811b691d7e566589 && (level.scorerequiresbanking || highscore * 10 >= wincost * level.milestonephasepercent_lzs * 0.01)) {
        var_811b691d7e566589 = 1;
        level.splashtime_lzs = gettime();
        flags::gameflagset("activate_cash_lzs");

        if(!br_public::function_379fb7b09f4ef13e()) {
          br_public::brleaderdialog("extract_enabled", 0, undefined, undefined, undefined, "bm");
        }
      }

      if(!var_5d4cdb4ed9bea61d && highscore * 10 >= wincost * level.milestonephasepercent_drops * 0.01) {
        var_5d4cdb4ed9bea61d = 1;
        level.splashtime_drops = gettime();
        level.br_level.c130_speedoverride = 3044;
        flags::gameflagset("activate_cash_drops");

        if(!br_public::function_379fb7b09f4ef13e()) {
          br_public::brleaderdialog("event_airdrop", 0, undefined, undefined, undefined, "bm");
        }
      }

      if(!var_47e5a4cff64d480c && (level.bmoovertime || highscore * 10 >= wincost * level.milestonephasepercent_helis * 0.01)) {
        var_47e5a4cff64d480c = 1;
        level.splashtime_helis = gettime();
        flags::gameflagset("activate_cash_helis");

        if(!br_public::function_379fb7b09f4ef13e()) {
          br_public::brleaderdialog("event_chopper", 0, undefined, undefined, undefined, "bm");
        }
      }

      if(var_c702970c854555ca && var_811b691d7e566589 && var_5d4cdb4ed9bea61d && var_47e5a4cff64d480c) {
        var_e2822cbf26804a80 = 1;
      }
    }

    if(!var_dcebe3fe0a1d7d3b && highscore * 10 >= wincost * level.hideplacementuntilpercent * 0.01) {
      var_dcebe3fe0a1d7d3b = 1;
    }

    if(!splashesallowed || highscore == 0) {
      waitframe();
      continue;
    }

    if(level.lootleadermarksontopteams > 0) {
      if(level.dmzlootleaderupdateonpickup || level.plunderupdatelootleadermarks) {
        updatelootleadermarks(playerscores, playersorted, playerlookup, teamsorted);
        level.plunderupdatelootleadermarks = 0;
      }
    } else if(level.dmzlootleaderupdateonpickup || level.plunderupdatelootleadermarks) {
      updatelootleadermarks(playerscores, playersorted, playerlookup);
      level.plunderupdatelootleadermarks = 0;
    }

    foreach(team in var_6989b73224d99e93) {
      if(!arraycontains(var_f45c2be7325ffe84, team)) {
        if(level.topteamsever[team]) {
          if(getdvarint(@ "hash_fb39b1c02691c31b", 0)) {
            if(!br_public::function_379fb7b09f4ef13e()) {
              hud_util::showsplashtoteam(team, "br_plunder_took_the_lead", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
            }
          }

          continue;
        }

        if(!br_public::function_379fb7b09f4ef13e()) {
          hud_util::showsplashtoteam(team, "br_plunder_took_the_lead", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
        }

        level.topteamsever[team] = 1;
      }
    }

    if(getdvarint(@ "hash_7e82fb8d960e5fea", 0)) {
      if(var_6989b73224d99e93.size > 0) {
        foreach(team in var_f45c2be7325ffe84) {
          if(!arraycontains(var_6989b73224d99e93, team)) {
            hud_util::showsplashtoteam(team, "br_plunder_lead_lost", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
          }
        }
      }
    }

    var_f45c2be7325ffe84 = var_6989b73224d99e93;
    level.topteam = winningteam;
    level.previousplacements = placements;

    if(!var_f22c8f0f0772c6f8) {
      if(!level.called90percentprogress && isDefined(team90)) {
        level.called90percentprogress = 1;

        if(!br_public::function_379fb7b09f4ef13e()) {
          if(!level.disablepercentageannouncements) {
            hud_util::showsplashtoallexceptteam(team90, "bm_first_to_90_them", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
            hud_util::showsplashtoteam(team90, "bm_first_to_90_us", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");

            if(level.var_b4dae7254ca8ae64) {
              level thread br_public::brleaderdialogteam("gamestate_90_perc_first", team90, 1, undefined, "bm");

              foreach(entry in level.teamnamelist) {
                if(entry != team90) {
                  level thread br_public::brleaderdialogteam("gamestate_90_perc_enemy", entry, 1, undefined, "bm");
                }
              }
            }
          }
        }
      } else if(!level.called75percentprogress && isDefined(team75)) {
        level.called75percentprogress = 1;

        if(!br_public::function_379fb7b09f4ef13e()) {
          if(!level.disablepercentageannouncements) {
            hud_util::showsplashtoallexceptteam(team75, "bm_first_to_75_them", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
            hud_util::showsplashtoteam(team75, "bm_first_to_75_us", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");

            if(level.var_b4dae7254ca8ae64) {
              level thread br_public::brleaderdialogteam("gamestate_75_perc_first", team75, 1, undefined, "bm");

              foreach(entry in level.teamnamelist) {
                if(entry != team75) {
                  level thread br_public::brleaderdialogteam("gamestate_75_perc_enemy", entry, 1, undefined, "bm");
                }
              }
            }
          }
        }
      } else if(!level.called50percentprogress && isDefined(team50)) {
        level.called50percentprogress = 1;

        if(!br_public::function_379fb7b09f4ef13e()) {
          if(!level.disablepercentageannouncements) {
            hud_util::showsplashtoallexceptteam(team50, "bm_first_to_50_them", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
            hud_util::showsplashtoteam(team50, "bm_first_to_50_us", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");

            if(level.var_b4dae7254ca8ae64) {
              level thread br_public::brleaderdialogteam("gamestate_50_perc_first", team50, 1, undefined, "bm");

              foreach(entry in level.teamnamelist) {
                if(entry != team50) {
                  level thread br_public::brleaderdialogteam("gamestate_50_perc_enemy", entry, 1, undefined, "bm");
                }
              }
            }
          }
        }
      }
    }

    waitframe();
  }
}

function autobankteamplunder(team) {
  if(!level.var_9dab19ebbcb4fde2) {
    return;
  }

  if(!isDefined(level.autobankedteams)) {
    level.autobankedteams = [];
  }

  if(arraycontains(level.autobankedteams, team)) {
    return;
  }

  players = teams::getteamdata(team, "players");
  data = br_plunder::createplayerplundereventdata();
  data.playanimation = 0;

  foreach(player in players) {
    if(player.plundercount > 0) {
      player br_plunder::playerplunderbank(player.plundercount, undefined, data);
    }
  }

  level.autobankedteams[level.autobankedteams.size] = team;
}

function overtimecashmultiplier() {
  if(utility::callsharedfunc(#"game", #"iscommonitemenabled")) {
    level.var_cc7fbf029d5c894f = 1;

    foreach(name in level.br_plunder.names) {
      scriptables = getentitylessscriptablearray(name);

      foreach(scriptable in scriptables) {
        scriptable.count = int(scriptable.count * level.overtimecashmultiplier);
      }

      waitframe();
    }

    return;
  }

  level thread br_plunder::processcashpileovertimemultiplier(level.overtimecashmultiplier);
}

function placementupdatewait() {
  flags::gameflagwait("prematch_done");

  if(isDefined(level.secondsbeforeplacementupdates)) {
    wait level.secondsbeforeplacementupdates;
  }

  flags::gameflagset("placement_updates_allowed");
}

function getpreviousplacement(team) {
  if(isDefined(level.previousplacements)) {
    return level.previousplacements[team];
  }

  return -1;
}

function triggermatchendtimer(endtime) {
  gamelogic_mp::resumetimer();
  level.starttime = gettime();
  level.discardtime = 0;
  level.timerpausetime = 0;
  level.timelimit = getdvarfloat(@ "hash_4dcbff985e3e175e", 10);
}

function updateteamplunderhud(team) {
  hudplunder = getteamplunderhud(team);
  plundercount = br_plunder::getteamplunder(team);
  cost = getcost();

  if(plundercount >= cost && hudplunder.color != (0, 1, 0)) {
    hudplunder.color = (0, 1, 0);
    teammates = level.teamdata[team]["players"];

    foreach(player in teammates) {
      player playlocalsound("br_plunder_atm_deposit_gtr");
    }
  }
}

function dohudplunderrollsound(sign, team) {
  teammates = level.teamdata[team]["players"];

  foreach(player in teammates) {
    if(sign > 0) {
      if(isDefined(player.hudplunderstart)) {
        duration = gettime() - player.hudplunderstart;

        if(duration <= 6000) {
          break;
        }
      }

      player.hudplunderstart = gettime();

      if(isalive(player)) {
        player playlocalsound("br_plunder_atm_use");
      }

      continue;
    }

    player.hudplunderstart = undefined;
    player stoplocalsound("br_plunder_atm_use");
  }
}

function givewincondition(winteam) {
  if(level.triggeredwincondition) {
    return;
  }

  if(!level.triggeredwincondition) {
    level thread printallteamsplundercount();
  }

  level.triggeredwincondition = 1;
  function_442433a864199f3b();
  level thread gamelogic_mp::endgame(winteam, game["end_reason"]["plunder_win"], game["end_reason"]["plunder_loss"], 0, 1);
}

function playerdropplunderondeath(dropstruct, attacker) {
  if(isDefined(self.c130)) {
    return 1;
  }

  if(level.gameended) {
    return 1;
  }

  var_d0afd52d6704ca0c = 0;
  var_a6085d27206e04f0 = 0;
  var_f8cbc86c55703cf4 = 0;

  if(isDefined(self.plundercount)) {
    var_d0afd52d6704ca0c = self.plundercount;
  }

  if(self.isdisconnecting) {
    var_f8cbc86c55703cf4 = self.plundercount;
    var_dac2e3c322e90dd4 = self.plundercount;
    var_a6085d27206e04f0 = 0;

    if(!isDefined(var_f8cbc86c55703cf4)) {
      return;
    }
  } else {
    dropinfo = br_plunder::function_45807c0351387038();
    var_f8cbc86c55703cf4 = dropinfo.var_f8cbc86c55703cf4;
    var_a6085d27206e04f0 = dropinfo.var_a6085d27206e04f0;

    if(!isDefined(var_f8cbc86c55703cf4)) {
      return;
    }

    finalmod = 1;
    bonuscash = 0;
    var_5e3e1b0412a1cac8 = 1;

    if(self.wasexecuted && isDefined(level.executioncashmultiplier)) {
      var_5e3e1b0412a1cac8 *= level.executioncashmultiplier;
    }

    if(br_publicevents::ispubliceventoftypeactive(%"bloodmoney")) {
      if(self.wasexecuted) {
        var_5e3e1b0412a1cac8 *= level.br_pe_data[%"bloodmoney"].var_c2a36c673b8054d5;
      } else {
        var_5e3e1b0412a1cac8 *= level.br_pe_data[%"bloodmoney"].var_cbb382bf8ba8d81;
      }
    }

    if(isDefined(level.var_24ce2fa3f4e798ce)) {
      foreach(activity in level.var_24ce2fa3f4e798ce.var_cc0e4315eede2fec) {
        if(activity.type == "BR_PUBLIC_EVENT_BLOOD_MONEY") {
          if(self.wasexecuted) {
            var_5e3e1b0412a1cac8 *= activity.var_332f929de1894b2b.executedmultiplier;
          } else {
            var_5e3e1b0412a1cac8 *= activity.var_332f929de1894b2b.killmultiplier;
          }

          break;
        }
      }
    }

    var_f8cbc86c55703cf4 *= var_5e3e1b0412a1cac8;

    if(level.bmoovertime && (!isDefined(attacker) || self != attacker)) {
      finalmod *= level.overtimecashmultiplier;
    }

    var_f8cbc86c55703cf4 *= finalmod;
    var_f8cbc86c55703cf4 += bonuscash;
    var_b8bf6364701533 = level.minplunderdropondeath;
    var_2301240347760e05 = level.maxplunderdropondeath;

    if(level.bmoovertime) {
      if(isDefined(level.bonusdeathplunderot) && (!isDefined(var_b8bf6364701533) || level.bonusdeathplunderot > var_b8bf6364701533)) {
        var_b8bf6364701533 = level.bonusdeathplunderot;
      }

      if(isDefined(level.maxplunderdropinovertime)) {
        var_2301240347760e05 = level.maxplunderdropinovertime;
      }
    }

    if(!isDefined(var_b8bf6364701533)) {
      var_b8bf6364701533 = 0;
    }

    if(isDefined(var_2301240347760e05)) {
      var_f8cbc86c55703cf4 = int(clamp(var_f8cbc86c55703cf4, var_b8bf6364701533, var_2301240347760e05));
    } else {
      var_f8cbc86c55703cf4 = int(max(var_f8cbc86c55703cf4, var_b8bf6364701533));
    }
  }

  var_dac2e3c322e90dd4 = int(max(var_d0afd52d6704ca0c - var_a6085d27206e04f0, 0));
  self.plundercountondeath = var_a6085d27206e04f0;

  if(var_dac2e3c322e90dd4 > 0) {
    br_plunder::playerplunderdrop(var_dac2e3c322e90dd4);
  }

  if(var_f8cbc86c55703cf4 > 0) {
    pickupents = br_plunder::dropcondensedplunder(var_f8cbc86c55703cf4, dropstruct);

    if(!isarray(pickupents)) {
      pickupents = [pickupents];
    }

    foreach(ent in pickupents) {
      ent.lootsource = "combat";
    }
  }

  if(isDefined(level.lootleaders) && arraycontains(level.lootleaders, self)) {
    playFX(utility::getfx("money"), self.origin + (0, 0, 64));
  }

  if(self == attacker || !level.killcam) {
    self setclientomnvar("ui_cash_dropped", var_dac2e3c322e90dd4);
  } else {
    self.postkillcamplunderlost = var_dac2e3c322e90dd4;
  }

  br_analytics::trackcashevent(self, "combat", var_dac2e3c322e90dd4 * -1);
  br_plunder::function_d7efc5a9b599e020(3, var_dac2e3c322e90dd4);

  if(br_public::function_379fb7b09f4ef13e()) {
    level notify(#"victim_death_drop", self, attacker, pickupents);
  }

  var_b12a82a9f877d0f6 = string(max(var_d0afd52d6704ca0c - var_a6085d27206e04f0 + var_f8cbc86c55703cf4, 0));
  println("<dev string:xe4>" + var_d0afd52d6704ca0c + "<dev string:x102>" + var_a6085d27206e04f0 + "<dev string:x10b>" + var_f8cbc86c55703cf4 + "<dev string:x117>" + var_b12a82a9f877d0f6);

  return 1;
}

function onpostkillcamcallback() {
  if(isDefined(self.postkillcamplunderlost)) {
    self setclientomnvar("ui_cash_dropped", int(self.postkillcamplunderlost));
    self.postkillcamplunderlost = undefined;
  }
}

function dropplunderbyrarity(amount, dropstruct) {
  if(!level.br_plunder_enabled) {
    return;
  }

  pickupents = [];
  numspawns = [];
  totalcount = 0;

  for(i = level.br_plunder.quantity.size - 1; i >= 0; i--) {
    numspawns[i] = int(amount / level.br_plunder.quantity[i]);
    totalcount += numspawns[i];

    if(amount <= 0) {
      break;
    }

    var_5207e3416cc4640d = numspawns[i] * level.br_plunder.quantity[i];
    level.br_plunder.plunder_value_dropped += var_5207e3416cc4640d;
    amount -= var_5207e3416cc4640d;
  }

  spawnoptions = common_item::function_b5f9898fe07a29f9(self);
  var_d0e0ef33c53792f = 0;

  for(var_79616c3a40093ad0 = level.br_plunder.quantity.size - 1; var_79616c3a40093ad0 >= 0; var_79616c3a40093ad0--) {
    if(!isDefined(numspawns[var_79616c3a40093ad0])) {
      continue;
    }

    for(itemindex = 0; itemindex < numspawns[var_79616c3a40093ad0]; itemindex++) {
      dropinfo = common_item::function_d94b7cedcd3ae9d0(spawnoptions);
      itembundlename = common_item_database::function_ca9ca606e66b5911(level.br_plunder.names[var_79616c3a40093ad0]);
      level.br_plunder.plunder_items_dropped++;
      common_item::function_47324f290423b2d1(itembundlename, self.origin, dropinfo.finalorigin);
      var_d0e0ef33c53792f++;
    }
  }

  level thread br_plunder::dropplundersounds(self.origin, var_d0e0ef33c53792f);
  return pickupents;
}

function getcost() {
  if(level.dmzminextractcost > 0) {
    cost = int(max(level.dmzminextractcost, level.dmzextractcost - level.brgametype.numextractions * level.dmzextractcostdecrease));
  }

  return level.dmzextractcost;
}

function getwincost() {
  return level.dmzwincost;
}

function playertakeextractionplunder(amount) {
  if(self.plundercount < amount) {
    amount = self.plundercount;
  }

  if(!isDefined(self.plunderforextract)) {
    self.plunderforextract = 0;
  }

  self.plunderforextract += amount;
  br_plunder::playersetplundercount(self.plundercount - amount);
  return amount;
}

function teamclearextractplunder(team) {
  teammates = level.teamdata[team]["players"];

  foreach(player in teammates) {
    player.plunderforextract = 0;
  }
}

function teamrefundplunder(team) {
  teammates = level.teamdata[team]["players"];

  foreach(player in teammates) {
    if(isDefined(player.plunderforextract)) {
      player br_plunder::playerplunderpickup(player.plunderforextract, undefined, undefined, 1);
      player.plunderforextract = 0;
      player iprintlnbold("Extraction refunded, chopper shot down.");
    }
  }
}

function huddopulse() {
  self endon(#"death");

  if(self.pulsing) {
    return;
  }

  var_f97916dc25067a9 = 0.5;
  var_9b2390f9f47109f2 = 4;
  self.pulsing = 1;
  originalscale = self.fontscale;
  self changefontscaleovertime(var_f97916dc25067a9);
  self.fontscale = var_9b2390f9f47109f2;
  wait var_f97916dc25067a9;
  self changefontscaleovertime(var_f97916dc25067a9);
  self.fontscale = originalscale;
  self.pulsing = undefined;
}

function drophelicrate(heli) {
  crate = spawn("script_model", heli.origin);
  crate setModel("military_skyhook_backpack");
  startorg = heli.origin;
  end = (startorg[0], startorg[1], -12000);
  contents = trace::create_contents(0, 1, 1, 1, 1, 1, 0);
  trace = trace::ray_trace(startorg, end, heli, contents);
  groundorg = trace["position"];
  dist = startorg[2] - groundorg[2];

  if(dist > 0) {
    time = sqrt(2 * dist / 800);
    crate moveTo(groundorg, time, time, 0);
    wait time;
  }

  crate.origin = groundorg;
  playFX(utility::getfx("airdrop_crate_impact_ground"), groundorg);
  crate cratedropplunder();
  crate delete();
}

function cratedropplunder() {
  amount = getcost();
  dropstruct = pickups::function_f71dd588dc4f6288();
  br_plunder::dropplunderbyrarity(amount, dropstruct);
}

function calculatehelitimetoflysec(distinches, speedmph, accelmph) {
  distmiles = distinches * 1.57828e-05;
  a = 0.5 * accelmph;
  b = speedmph;
  c = -1 * distmiles;
  flytime = (-1 * b + sqrt(b * b - 4 * a * c)) / 2 * a;
  flytime *= 3600;
  flytime += 1.5;
  return flytime;
}

function calculatehelitimetoarrive(var_f4feabcd5c9f80b8) {
  arrivetime = calculatehelitimetoflysec(30000, 100, 125);
  descendtime = calculatehelitimetoflysec(var_f4feabcd5c9f80b8, 25, 31.25);
  totaltime = arrivetime + descendtime;
  return totaltime;
}

function helisetteamextractionhud(state, timesec) {
  endtimems = gettime() + int(timesec * 1000);
  teamplayers = level.teamdata[self.team]["alivePlayers"];

  foreach(player in teamplayers) {
    player omnvar_utility::setcachedclientomnvar("ui_br_plunder_extract_state", state);
    player omnvar_utility::setcachedclientomnvar("ui_br_timed_feature_end_time", endtimems);
  }
}

function helibankplunder() {
  if(!isDefined(self.plunder)) {
    return;
  }

  level thread br_public::brleaderdialogteam("plunder_extract_success", self.team, 1);
  var_5961320353845d87 = 0;
  contains_enemy_plunder = 0;

  foreach(item in self.plunder) {
    var_5961320353845d87 += item.plundercount;

    if(item.player.team != self.team) {
      contains_enemy_plunder = 1;
    }
  }

  br_analytics::branalytics_plunder_extraction_success(self.plunder.size, var_5961320353845d87, "little_bird", contains_enemy_plunder, self.endpoint);
  level.br_plunder.extraction_helicoptor_total_plunder += var_5961320353845d87;
  level.br_plunder.extraction_helicoptor_num_completed++;
  br_plunder::entityplunderbankalldeposited();
}

function heliusecleanup() {
  if(isDefined(self.usable)) {
    level.br_depots = arrayremove(level.br_depots, self.usable);
    self.usable = undefined;
  }
}

function helicleanupdepotonleaving(usable) {
  self.usable endon(#"death");
  utility::waittill_any("leaving", "death");
  heliusecleanup();
}

function helicreateextractvfx(position) {
  self.vfxent = spawn("script_model", position);
  self.vfxent setModel("scr_smoke_grenade");
  self.vfxent.angles = (0, 90, 90);
  self.vfxent playLoopSound("smoke_carepackage_smoke_lp");
  self.vfxent setscriptablepartstate("smoke", "on");
}

function helicleanupextract(enablesite) {
  if(isDefined(self.vfxent)) {
    self.vfxent stoploopsound();
    self.vfxent delete();
  }

  if(enablesite && isDefined(self.site)) {
    self.site setscriptablepartstate(self.site.type, self.site.activestate);
  }
}

function helidisapateextractvfx() {
  self endon(#"death");

  if(!isDefined(self.vfxent)) {
    return;
  }

  wait 5;
  self.vfxent endon(#"death");
  self.vfxent setscriptablepartstate("smoke", "dissipate");
  self.vfxent playSound("smoke_canister_tail_dissipate");
  wait 1;
  self.vfxent stoploopsound();
  wait 4.5;
  self.vfxent delete();
}

function spawnheli(owner, pathstart, pathgoal, pathexit) {
  angles = vectortoangles(pathgoal - pathstart);
  numflares = 99;
  modelname = "veh8_mil_air_mindia8_plunder_x";
  vehicle = "veh_apache_plunder_mp";

  if(level.var_b4c8dcabb0437344) {
    modelname = "veh9_mil_air_heli_blima_mp_x";
    vehicle = "veh9_mil_air_heli_blima_nophysics_br";
  }

  heli = vehicle_tracking::spawn_helicopter(owner, pathstart, angles, vehicle, modelname);

  if(!isDefined(heli)) {
    return;
  }

  endpoint = pathgoal * (1, 1, 0);
  heli.damagecallback = &callback_vehicledamage;
  heli.speed = 50;
  heli.accel = 99999;
  heli.health = 1000;
  heli.maxhealth = heli.health;
  heli.team = owner.team;
  heli.owner = owner;
  heli.defendloc = pathgoal;
  heli.lifeid = 0;
  heli.flaresreservecount = numflares;
  heli.pathgoal = pathgoal;
  heli.pathexit = pathexit;
  heli.endpoint = endpoint;
  heli.goalyaw = angles[1];
  heli.vehiclename = "magma_plunder_chopper";
  heli setCanDamage(1);
  heli setmaxpitchroll(10, 25);
  heli vehicle_setspeed(heli.speed, heli.accel);
  heli sethoverparams(50, 100, 50);
  heli setturningability(0.05);
  heli setyawspeed(45, 25, 25, 0.5);
  heli setotherent(owner);
  spawnrope(heli);
  heli thread flares::flares_handleincomingstinger(undefined, undefined);
  heli thread healdamage();
  heli thread handledestroydamage();
  heli thread helidestroyed();
  return heli;
}

function spawnrope(heli) {
  rope = spawn("script_model", (0, 0, 0));
  rope setModel("br_plunder_extraction_delivery_rope");
  rope linkTo(heli, "side_door_l_jnt", (11, 20, 42), (0, 180, 0));
  crate = spawn("script_model", (0, 0, 0));
  crate setModel("br_plunder_extraction_delivery_bag");
  crate linkTo(rope, "dyn_rope_end", (0, 0, 0), (0, 0, 0));
  heli.rope = rope;
  heli.crate = crate;
}

function helidestroyed() {
  self endon(#"heli_gone");
  self endon(#"swapped");
  owner = self.owner;
  team = self.team;
  self waittill(#"death", attacker, meansofdeath, weaponobject, damagelocation);
  teamrefundplunder(team);
  helicleanup();

  if(!isDefined(self)) {
    return;
  }

  if(!isDefined(self.largeprojectiledamage) && !self.isdepot) {
    self vehicle_setspeed(25, 5);
    thread helicrash(75);
    hostmigration::waitlongdurationwithhostmigrationpause(2.7);
  }

  heliexplode(attacker);
}

function helicleanup() {
  if(isDefined(self.rope)) {
    self.rope delete();
  }

  if(isDefined(self.crate)) {
    self.crate delete();
  }
}

function heliexplode(attacker) {
  explosionposition = self gettagorigin("tag_origin") + (0, 0, 40);
  self radiusdamage(explosionposition, 256, 140, 70, attacker, "MOD_EXPLOSIVE");
  playFX(utility::getfx("little_bird_explode"), explosionposition, anglesToForward(self.angles), anglestoup(self.angles));
  playsoundatpos(explosionposition, "veh_chopper_support_crash");
  earthquake(0.4, 800, explosionposition, 0.7);
  playrumbleonposition("grenade_rumble", explosionposition);
  physicsexplosionsphere(explosionposition, 500, 200, 1);
  self notify(#"explode");
  wait 0.35;
  level thread br::teamsplashbr("br_gametype_extract_heli_shot_down", self.owner, self.owner.team);
  helicleanupextract(1);
  helidelete();
}

function helidelete() {
  vehicle_tracking::delete_vehicle(self);
}

function helicrash(speed) {
  self endon(#"explode");
  self notify(#"hash_c80acaaca5e2e487");
  self setvehgoalpos(self.origin + (0, 0, 100), 1);
  hostmigration::waitlongdurationwithhostmigrationpause(1.5);
  self setyawspeed(speed, speed, speed);
  self settargetyaw(self.angles[1] + speed * 2.5);
}

function handledestroydamage() {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"swapped");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);
    objweapon = weapon::mapweapon(objweapon, inflictor);

    if((objweapon.basename == "aamissile_projectile_mp" || objweapon.basename == "nuke_mp") && meansofdeath == "MOD_EXPLOSIVE" && damage >= self.health) {
      callback_vehicledamage(attacker, attacker, 9001, 0, meansofdeath, objweapon, point, direction_vec, point, 0, 0, partname);
      helicleanupextract(1);
    }
  }
}

function callback_vehicledamage(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, partname, eventid) {
  if(isDefined(attacker)) {
    if(isDefined(attacker.owner)) {
      attacker = attacker.owner;
    }
  }

  if((attacker == self || isDefined(attacker.pers) && attacker.pers["team"] == self.team && !level.friendlyfire && level.teambased) && attacker != self.owner) {
    return;
  }

  if(self.health <= 0) {
    return;
  }

  damage = killstreak::getmodifiedantikillstreakdamage(attacker, objweapon, meansofdeath, damage, self.maxhealth, 3, 4, 5);
  killstreaks::killstreakhit(attacker, objweapon, self, meansofdeath, damage);
  attacker damagefeedback::updatedamagefeedback("");

  if(self.health - damage <= 900 && !self.smoking) {
    self.smoking = 1;
  }

  self vehicle_finishdamage(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, partname);
}

function helileave() {
  self endon(#"death");
  self notify(#"leaving");
  self.leaving = 1;
  self setvehgoalpos(self.pathgoal, 1);
  self settargetyaw(self.goalyaw);
  helisetteamextractionhud(3, self.flytime);
  self waittill(#"goal");
  self vehicle_setspeed(self.speed, self.accel);
  self setvehgoalpos(self.pathexit, 1);
  self settargetyaw(self.goalyaw);
  self waittill(#"goal");
  self stoploopsound();
  helibankplunder();
  helisetteamextractionhud(0, 0);
  self notify(#"heli_gone");
  helidelete();
}

function helidescend(location, groundz) {
  self endon(#"death");
  locationx = location[0];
  locationy = location[1];
  newpos = (locationx, locationy, groundz);
  self setvehgoalpos(newpos, 1);
  self settargetyaw(self.goalyaw);
  self vehicle_setspeed(25, 31.25);
  thread helidestroyvehiclestouchnotify();
  thread helidestroyvehiclestouchtrace();
  self waittill(#"goal");
  self sethoverparams(1, 1);
  wait 1;
  self sethoverparams(25, 20, 10);
}

function entisalivevehicle() {
  return isalive(self) && (vehicle::is_vehicle() || self.classname == "script_vehicle");
}

function helidestroyvehiclestouchnotify() {
  self endon(#"leaving");
  self endon(#"death");

  while(true) {
    self waittill(#"touch", vehicle);

    if(isDefined(vehicle) && vehicle entisalivevehicle()) {
      vehicle dodamage(vehicle.health, self.origin, vehicle, vehicle, "MOD_CRUSH");
    }
  }
}

function helidestroyvehiclestouchtrace() {
  self endon(#"leaving");
  self endon(#"death");
  radius = 70;
  offsetdown = -80;
  forward = 150;
  middle = 25;
  back = -100;

  while(true) {
    vehicles = getentarrayinradius("script_vehicle", #classname, self.origin, getdvarfloat(@ "test_radius", 400));

    if(vehicles.size <= 1) {
      wait 0.5;
      continue;
    }

    vehiclecontents = trace::create_vehicle_contents();
    dir = anglesToForward(self.angles);
    origin = self.origin + dir * getdvarfloat(@ "test_f", forward) + (0, 0, getdvarfloat(@ "test_d", offsetdown));
    trace = trace::sphere_trace(origin, origin + (0, 0, 1), radius, self, vehiclecontents);
    ent = trace["entity"];

    if(isDefined(ent) && ent entisalivevehicle()) {
      ent dodamage(ent.health, self.origin, ent, ent, "MOD_CRUSH");
      waitframe();
      continue;
    }

    origin = self.origin + dir * getdvarfloat(@ "test_m", middle) + (0, 0, getdvarfloat(@ "test_d", offsetdown));
    trace = trace::sphere_trace(origin, origin + (0, 0, 1), radius, self, vehiclecontents);
    ent = trace["entity"];

    if(isDefined(ent) && ent entisalivevehicle()) {
      ent dodamage(ent.health, self.origin, ent, ent, "MOD_CRUSH");
      waitframe();
      continue;
    }

    origin = self.origin + dir * getdvarfloat(@ "test_b", back) + (0, 0, getdvarfloat(@ "test_d", offsetdown));
    trace = trace::sphere_trace(origin, origin + (0, 0, 1), radius, self, vehiclecontents);
    ent = trace["entity"];

    if(isDefined(ent) && ent entisalivevehicle()) {
      ent dodamage(ent.health, self.origin, ent, ent, "MOD_CRUSH");
      waitframe();
      continue;
    }

    waitframe();
  }
}

function tracegroundheight(start) {
  offgroundheight = 125;
  groundpt = tracegroundpoint(start, 100, [self]);
  groundheight = groundpt[2];
  trueheight = groundheight + offgroundheight;
  return trueheight;
}

function tracegroundpoint(start, radius, ignorelist) {
  var_aa0d98a844610c90 = -99999;
  end = (start[0], start[1], var_aa0d98a844610c90);
  contents = trace::create_world_contents();
  trc = undefined;

  if(isDefined(radius)) {
    trc = trace::sphere_trace(start, end, radius, ignorelist, contents);
  } else {
    trc = trace::ray_trace(start, end, ignorelist, contents);
  }

  return trc["position"];
}

function heliwatchgameendleave() {
  self endon(#"death");
  self endon(#"leaving");
  level waittill(#"game_ended");
  thread helileave();
}

function initextractionlocations() {
  extractionlocations = [];

  if(game_utility::isdonetskmap()) {
    extractionlocations[extractionlocations.size] = (-33750, -36000, 155);
    extractionlocations[extractionlocations.size] = (-41550, -7950, 515);
    extractionlocations[extractionlocations.size] = (-37500, 15350, 1130);
    extractionlocations[extractionlocations.size] = (-31950, 52015, 2265);
    extractionlocations[extractionlocations.size] = (-18510, 64815, 1940);
    extractionlocations[extractionlocations.size] = (15565, 60050, 2680);
    extractionlocations[extractionlocations.size] = (44400, 39255, -50);
    extractionlocations[extractionlocations.size] = (59780, 13800, 555);
    extractionlocations[extractionlocations.size] = (61200, -8445, 30);
    extractionlocations[extractionlocations.size] = (59325, -38390, -210);
    extractionlocations[extractionlocations.size] = (8660, -36630, -640);
  } else {
    switch (level.mapname) {
      case #"hash_4aa5d6e97851bdbd":
        extractionlocations[extractionlocations.size] = (1500, 1500, 0);
        extractionlocations[extractionlocations.size] = (2500, 1500, 0);
        extractionlocations[extractionlocations.size] = (3500, 1500, 0);
        extractionlocations[extractionlocations.size] = (4500, 1500, 0);
        break;
      case #"hash_822ffed9bd418efc":
        break;
    }
  }

  level.extractionlocations = extractionlocations;
  level.extractingplayers = [];
  level thread monitorextractionlocations();
}

function createextractionlocation(origin) {}

function monitorextractionlocations() {
  flags::gameflagwait("prematch_done");

  foreach(location in level.extractionlocations) {
    objectiveiconid = objidpoolmanager::requestobjectiveid(1);
    assert(objectiveiconid != -1);

    if(objectiveiconid != -1) {
      objidpoolmanager::objective_add_objective(objectiveiconid, "active", location, "icon_waypoint_flag");
      objidpoolmanager::update_objective_setbackground(objectiveiconid, 0);
      objidpoolmanager::objective_playermask_hidefromall(objectiveiconid);
      objidpoolmanager::objective_playermask_showtoall(objectiveiconid);
    }

    level thread spawnextractsmoke(location);
  }

  while(true) {
    foreach(location in level.extractionlocations) {
      players = player_utility::script_getplayersinradius(location, 300);

      foreach(player in players) {
        if(!arraycontains(level.extractingplayers, player) && !player.extractioncomplete) {
          player extactionstart(location);
        }
      }
    }

    foreach(player in level.extractingplayers) {
      if(distancesquared(player.origin, player.extractionlocation) > 90000) {
        player extactioncancel();
        continue;
      }

      player.extractiontime -= level.framedurationseconds;

      if(player.extractiontime <= 0) {
        player extactioncomplete();
      }
    }

    waitframe();
  }
}

function spawnextractsmoke(location) {
  pos = br_public::droptogroundmultitrace(location, 50, -200);
  vfxent = spawn("script_model", pos + (0, 0, 3));
  vfxent setModel("scr_smoke_grenade");
  wait 1;
  playFXOnTag(utility::getfx("vfx_smk_signal_red"), vfxent, "tag_fx");
  vfxent playLoopSound("mp_flare_burn_lp");
}

function extactionstart(location) {
  self iprintlnbold("Extraction Start!");
  level.extractingplayers[level.extractingplayers.size] = self;
  self.extractionlocation = location;
  self.extractiontime = 10;
  thread showextractiontime();
}

function showextractiontime() {
  self endon(#"death_or_disconnect");
  self endon(#"extactioncancel");

  while(self.extractiontime > 0) {
    self iprintlnbold("Extracting in " + math::round_float(self.extractiontime, 1));
    waitframe();
  }
}

function extactioncancel() {
  self notify(#"extactioncancel");
  self iprintlnbold("Extraction Canceled!");
  level.extractingplayers = arrayremove(level.extractingplayers, self);
  self.extractionlocation = undefined;
  self.extractiontime = undefined;
}

function extactioncomplete() {
  self iprintlnbold("Extraction Complete!");
  level.extractingplayers = arrayremove(level.extractingplayers, self);
  self.extractioncomplete = 1;
  kick(self getentitynumber(), &"exe/playerkicked_extracted");
}

function autoassignquest(player) {
  if(!isDefined(level.questinfo.teamsonquests) || arraycontains(level.questinfo.teamsonquests, player.team)) {
    return;
  }

  var_1ff4ac96ae4fa6d6 = [];

  foreach(type in level.validautoassignquests) {
    var_1ff4ac96ae4fa6d6 = arraycombine(var_1ff4ac96ae4fa6d6, getlootscriptablearray("brloot_" + type + "_tablet"));
  }

  var_1ff4ac96ae4fa6d6 = utility::array_randomize(var_1ff4ac96ae4fa6d6);
  closesttablet = undefined;
  var_365104c7ab7a561d = undefined;

  foreach(questtablet in var_1ff4ac96ae4fa6d6) {
    dist = distance2dsquared(player.origin, questtablet.origin);

    if(dist <= 16777216 && dist >= 16384) {
      player br_contract_manager::function_9490728b1fe4323(questtablet);
      return;
    }

    if(!isDefined(closesttablet) || dist < var_365104c7ab7a561d) {
      closesttablet = questtablet;
      var_365104c7ab7a561d = dist;
    }
  }

  if(isDefined(closesttablet)) {
    player br_contract_manager::function_9490728b1fe4323(closesttablet);
  }
}

function missions_clearinappropriaterewards(rewards) {
  var_82d98fd8223b6e74 = [];

  foreach(key, reward in rewards) {
    if(reward == "circle_peek") {
      continue;
    }

    var_82d98fd8223b6e74[key] = reward;
  }

  return var_82d98fd8223b6e74;
}

function handleplunderendgamesplash(winner) {
  winnerplayers = [];

  if(isDefined(winner) && winner != "tie") {
    winnerplayers = teams::getteamdata(winner, "players");
  }

  var_ca079f0038cca1c5 = gamelogic_mp::getbrendsplashpostgamestate();

  foreach(player in level.players) {
    if(winnerplayers.size > 0 && arraycontains(winnerplayers, player)) {
      player omnvar_utility::setcachedclientomnvar("post_game_state", var_ca079f0038cca1c5);
      player omnvar_utility::setcachedclientomnvar("ui_br_end_game_splash_type", 11);
      continue;
    }

    player omnvar_utility::setcachedclientomnvar("post_game_state", var_ca079f0038cca1c5);
    player omnvar_utility::setcachedclientomnvar("ui_br_end_game_splash_type", 12);
  }
}

function updateteamplunderscore(var_af6d12ab15763faf, team, var_b24ab0ef98745bd8) {
  oldscore = gamescore::getteamscore(team);
  delta = var_af6d12ab15763faf - oldscore;

  if(delta != 0) {
    skipvo = br_public::function_379fb7b09f4ef13e() ? 1 : undefined;
    level thread gamescore::giveteamscoreforobjective(team, delta, 0, undefined, skipvo, var_b24ab0ef98745bd8);
  }

  return delta;
}

function updatelootleadersonfixedinterval() {
  level notify(#"restartlootleaders");
  level endon(#"restartlootleaders");
  level endon(#"game_ended");
  interval = getdvarfloat(@ "scr_plunder_loot_leader_update_interval", 15);
  blinkinterval = getdvarfloat(@ "hash_b82244f91b963437", 5);
  initialvalue = getdvarint(@ "hash_114aa0db563f4c19", 800);
  finalvalue = getdvarint(@ "hash_4f47f4bd5cfef308", 200);
  solidinterval = interval - blinkinterval;
  flags::gameflagwait("placement_updates_allowed");

  for(firstpass = 1; true; firstpass = 0) {
    level.plunderupdatelootleadermarks = 1;
    utility::waittill_notify_or_timeout("bmo_overtime_start", solidinterval);

    if(blinkinterval > 0) {
      function_4888e84484b4f7e5("Expired_");
      utility::waittill_notify_or_timeout("bmo_overtime_start", blinkinterval);
      function_4888e84484b4f7e5();
    }
  }
}

function function_4888e84484b4f7e5(indexprefix) {
  for(i = 0; i < level.lootleadermarkcount; i++) {
    if(level.lootleadermarksontopteams > 0 && i == 0) {
      idindex = "LootLeaderTop_Plunder";
    } else {
      idindex = "LootLeader_Plunder";
    }

    if(isDefined(indexprefix)) {
      idindex = indexprefix + idindex;
    }

    level.lootleadermarks[i] game_utility::function_27df4a8c168476e9(idindex);
  }
}

function updatecirclepulse(startval, endval, duration) {
  currenttime = gettime();
  duration *= 1000;
  endtime = int(currenttime + duration);
  diff = abs(startval - endval);

  while(true) {
    currenttime = gettime();
    t = clamp(1 - (endtime - currenttime) / duration, 0, 1);
    frac = startval < endval ? diff * t + startval : startval - diff * t;
    setDvar(@ "compassbrcirclepulseduration", frac);

    if(t == 1) {
      break;
    }

    waitframe();
  }
}

function updatelootleadermarks(playerscores, playersorted, playerlookup, teamsorted) {
  level.lootleadersprev = level.lootleaders;
  level.lootleaders = [];

  if(level.lootleaderoneperteam) {
    if(level.bmoovertime) {
      level.lootleadermarkcount = adjustlootleadermarkcount();

      foreach(mark in level.lootleadermarks) {
        mark game_utility::questcircle_hidefromall();
      }
    }
  }

  if(level.lootleadermarksontopteams == 1) {
    for(i = 0; i < level.lootleadermarkcount; i++) {
      var_470c5e5ad91a5b14 = getlootteamleader(i, playerscores, teamsorted);

      if(isDefined(var_470c5e5ad91a5b14)) {
        level.lootleaders[level.lootleaders.size] = playerlookup[var_470c5e5ad91a5b14];

        if(level.expiredlootleaderenabled) {
          if(isDefined(playerlookup[var_470c5e5ad91a5b14].expiredlootleaderinstance)) {
            removeplayerasexpiredlootleader(playerlookup[var_470c5e5ad91a5b14].expiredlootleaderinstance);
          }
        }
      }
    }
  } else if(level.lootleadermarksontopteams == 2) {
    var_470c5e5ad91a5b14 = getlootteamleader(0, playerscores, teamsorted);

    if(isDefined(var_470c5e5ad91a5b14)) {
      level.lootleaders[0] = playerlookup[var_470c5e5ad91a5b14];

      if(level.expiredlootleaderenabled) {
        if(isDefined(playerlookup[var_470c5e5ad91a5b14].expiredlootleaderinstance)) {
          removeplayerasexpiredlootleader(playerlookup[var_470c5e5ad91a5b14].expiredlootleaderinstance);
        }
      }
    }

    foreach(playerkey in playersorted) {
      player = playerlookup[playerkey];
      plunder = playerscores[playerkey];

      if(plunder == 0) {
        break;
      }

      if(arraycontains(level.lootleaders, player)) {
        continue;
      }

      level.lootleaders[level.lootleaders.size] = player;

      if(level.expiredlootleaderenabled) {
        if(isDefined(player.expiredlootleaderinstance)) {
          removeplayerasexpiredlootleader(player.expiredlootleaderinstance);
        }
      }

      if(level.lootleaders.size == level.lootleadermarkcount) {
        break;
      }
    }
  } else {
    foreach(player in playersorted) {
      plunder = playerscores[player];

      if(plunder == 0) {
        break;
      }

      level.lootleaders[level.lootleaders.size] = playerlookup[player];

      if(level.expiredlootleaderenabled) {
        if(isDefined(playerlookup[player].expiredlootleaderinstance)) {
          removeplayerasexpiredlootleader(playerlookup[player].expiredlootleaderinstance);
        }
      }

      if(level.lootleaders.size == level.lootleadermarkcount) {
        break;
      }
    }
  }

  foreach(player in level.lootleadersprev) {
    if(isDefined(player) && !arraycontains(level.lootleaders, player)) {
      removeplayeraslootleader(player);
    }
  }

  for(i = 0; i < level.lootleadermarkcount; i++) {
    instance = level.lootleadermarks[i];

    if(isDefined(level.lootleaders[i])) {
      instance.targetplayer = level.lootleaders[i];
      instance.targetplayer.lootleaderinstance = instance;
      location = (instance.targetplayer.origin[0], instance.targetplayer.origin[1], level.lootleadermarksize);

      if(!br_public::function_379fb7b09f4ef13e()) {
        location += math::random_vector_2d() * randomfloatrange(100, 1000);
      }

      instance game_utility::questcircle_move(location);

      if(level.lootleadermarksizedynamic) {
        updatelootleadercirclesize(instance);
      }

      newmark = arraycontains(level.lootleaders, instance.targetplayer) && !arraycontains(level.lootleadersprev, instance.targetplayer);
      showtoplayers = teams::getenemyplayers(instance.targetplayer.team, 0);

      foreach(player in showtoplayers) {
        instance game_utility::questcircle_showtoplayer(player);
      }

      hidefromplayers = teams::getfriendlyplayers(instance.targetplayer.team, 0);

      foreach(player in hidefromplayers) {
        instance game_utility::questcircle_hidefromplayer(player);
      }

      if(newmark) {
        addplayeraslootleader(instance);
      }

      continue;
    }

    instance.targetplayer = undefined;

    foreach(player in level.players) {
      instance game_utility::questcircle_hidefromplayer(player);
    }
  }
}

function getlootteamleader(index, playerscores, teamsorted) {
  team = teamsorted[index];
  var_f5f4fea7878889ae = 0;
  plunder = 0;

  if(level.teamdata[team]["players"].size == 0) {
    return;
  }

  var_470c5e5ad91a5b14 = level.teamdata[team]["players"][0].guid;

  foreach(player in level.teamdata[team]["players"]) {
    var_f5f4fea7878889ae = playerscores[player.guid];

    if(var_f5f4fea7878889ae > plunder) {
      plunder = var_f5f4fea7878889ae;
      var_470c5e5ad91a5b14 = player.guid;
    }
  }

  return var_470c5e5ad91a5b14;
}

function addplayeraslootleader(instance) {
  player = instance.targetplayer;

  if(player::isreallyalive(player)) {
    if(!br_public::function_379fb7b09f4ef13e()) {
      player hud_message::showsplash("br_plunder_you_are_marked", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
    }

    player cashleaderbag_attach();

    if(level.expiredlootleaderenabled) {
      player thread watchforplayerdeath(instance);
    }
  }
}

function removeplayeraslootleader(player) {
  if(isDefined(player.attached_bag)) {
    player cashleaderbag_detach();
  }

  if(isDefined(player.lootleaderinstance)) {
    foreach(entry in level.players) {
      player.lootleaderinstance game_utility::questcircle_hidefromplayer(entry);
    }

    circleorigin = player.lootleaderinstance game_utility::questcircle_getorigin();

    if(level.expiredlootleaderenabled) {
      addplayerasexpiredlootleader(player, circleorigin);
    }

    player.lootleaderinstance.targetplayer = undefined;
    player.lootleaderinstance = undefined;
  }

  level.lootleaders = arrayremove(level.lootleaders, player);
}

function watchforplayerdeath(instance) {
  self endon(#"disconnect");
  self waittill(#"death");
  circleorigin = self.lootleaderinstance game_utility::questcircle_getorigin();
  removeplayeraslootleader(self);
  addplayerasexpiredlootleader(self, circleorigin);
}

function addplayerasexpiredlootleader(player, circleorigin) {
  if(arraycontains(level.expiredlootleaders, player)) {
    return;
  }

  level.expiredlootleaders[level.expiredlootleaders.size] = player;
  instance = undefined;

  foreach(entry in level.expiredlootleadermarks) {
    if(!isDefined(entry.targetplayer)) {
      instance = entry;
      break;
    }
  }

  if(!isDefined(instance)) {
    oldesttime = undefined;

    foreach(entry in level.expiredlootleadermarks) {
      if(!isDefined(oldesttime) || entry.lastusedtime < oldesttime) {
        oldesttime = entry.lastusedtime;
        instance = entry;
      }
    }

    instance.targetplayer notify(#"stop_update");
  }

  instance.targetplayer = player;
  instance.lastusedtime = gettime();
  player.expiredlootleaderinstance = instance;

  if(isDefined(circleorigin)) {
    instance game_utility::questcircle_move(circleorigin);
  } else {
    location = (instance.targetplayer.origin[0], instance.targetplayer.origin[1], level.lootleadermarksize);
    location += math::random_vector_2d() * randomfloatrange(100, 1000);
    instance game_utility::questcircle_move(location);
  }

  if(level.lootleadermarksizedynamic) {
    updatelootleadercirclesize(instance);
  }

  showtoplayers = teams::getenemyplayers(instance.targetplayer.team, 0);

  foreach(entry in showtoplayers) {
    instance game_utility::questcircle_showtoplayer(entry);
  }

  hidefromplayers = teams::getfriendlyplayers(instance.targetplayer.team, 0);

  foreach(entry in hidefromplayers) {
    instance game_utility::questcircle_hidefromplayer(entry);
  }

  thread updateexpiredlootleader(instance);
}

function updateexpiredlootleader(instance) {
  instance.targetplayer endon(#"stop_update");
  wait 5;
  removeplayerasexpiredlootleader(instance);
}

function removeplayerasexpiredlootleader(instance) {
  player = instance.targetplayer;
  level.expiredlootleaders = arrayremove(level.expiredlootleaders, instance.targetplayer);
  instance.targetplayer.expiredlootleaderinstance = undefined;
  instance.targetplayer = undefined;

  foreach(entry in level.players) {
    instance game_utility::questcircle_hidefromplayer(entry);
  }

  player notify(#"stop_update");
}

function cashleaderbag_attach() {
  assert(isPlayer(self), "<dev string:x120>");
  assert(!isDefined(self.attached_bag), "<dev string:x166>");
  modeltype = getmatchrulesdata("brData", "plunderModelType");
  modelname = "accessory_money_bag_large_closed_player";

  switch (modeltype) {
    case #"hash_59b8e9d05b31ff9":
      modelname = "accessory_money_bag_large_closed_player_plunder";
      break;
  }

  self attach(modelname, "tag_stowed_back3", 1, 1);
  self.attached_bag = modelname;

  if(self tagexists("j_bag_left")) {
    playFXOnTag(level._effect["vfx_br_cashLeaderBag"], self, "j_bag_left");
  }

  thread cashleader_trackdeath();
}

function cashleaderbag_detach() {
  assert(isPlayer(self), "<dev string:x1af>");
  assert(isDefined(self.attached_bag), "<dev string:x1f5>");

  if(isDefined(self) && isDefined(self.attached_bag)) {
    if(self tagexists("j_bag_left")) {
      stopFXOnTag(level._effect["vfx_br_cashLeaderBag"], self, "j_bag_left");
    }

    self detach(self.attached_bag, "tag_stowed_back3");
    self.attached_bag = undefined;
  }

  self notify(#"killthread_bagmodelswap");
}

function cashleader_trackdeath() {
  self notify(#"hash_a1735dc615d26903");
  self endon(#"hash_a1735dc615d26903");
  self endon(#"killthread_bagmodelswap");
  self waittill(#"death");
  cashleaderbag_detach();
}

function packextrascore0(data) {
  if(!isbrgamemode()) {
    return;
  }

  if(game_utility::getgametype() == "kingslayer" || game_utility::getgametype() == "resurgence") {
    return;
  }

  packedvalue = 0;
  cashvalue = 0;

  if(isDefined(self.plundercount)) {
    cashvalue += self.plundercount;
  }

  if(isDefined(self.plunderbanked)) {
    cashvalue += self.plunderbanked;
  }

  cashvalue = int(cashvalue / 10);

  if(cashvalue > 4095) {
    cashvalue = 4095;
  }

  packedvalue = cashvalue;
  missionvalue = 0;

  if(isDefined(self.missionparticipation)) {
    missionvalue += self.missionparticipation;
  }

  if(missionvalue > 15) {
    missionvalue = 15;
  }

  packedvalue += missionvalue << 12;
  stats::setextrascore0(packedvalue);
}

function packclientmatchdata() {
  placements = gamescore::getteamscoreplacements();
  placement = placements[self.team];
  assert(isDefined(placement), "<dev string:x23c>" + self.team);

  if(isDefined(placement)) {
    setclientmatchdata("players", self.clientmatchdataid, "placement", placement);
  }

  packedvalue = 0;
  cashvalue = (self.plundercount ?? 0) + (self.plunderbanked ?? 0);
  cashvalue = minint(int(cashvalue / 10), 4095);
  packedvalue = cashvalue;
  missionvalue = minint(self.brmissionscompleted ?? 0, 15);
  packedvalue += missionvalue << 12;
  lootcachesopened = self.lootcachesopened ?? 0;
  setclientmatchdata("players", self.clientmatchdataid, "extrascore4", packedvalue);
  setclientmatchdata("players", self.clientmatchdataid, "extrascore5", lootcachesopened);
}

function playerlootleadervalidity(params) {
  self endon(#"disconnect");

  if(isDefined(level.lootleaders) && arraycontains(level.lootleaders, self)) {
    hud_message::showsplash("br_plunder_you_are_marked", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
    cashleaderbag_attach();
  }
}

function updatelootleadercirclesize(instance) {
  if(isDefined(instance.targetplayer.plundercount)) {
    playervalue = instance.targetplayer.plundercount;
  } else {
    playervalue = 0;
  }

  playervalue = clamp(playervalue, level.lootleadermarkweakvalue, level.lootleadermarkstrongvalue);
  range = level.lootleadermarkstrongvalue - level.lootleadermarkweakvalue;
  frac = (playervalue - level.lootleadermarkweakvalue) / range;
  circlerange = level.lootleadermarkweaksize - level.lootleadermarkstrongsize;
  circlesize = level.lootleadermarkweaksize - frac * circlerange;
  instance game_utility::function_d46d8731ed9d281(circlesize);
}

function adjustlootleadermarkcount(placements) {
  var_cb009476bb73b54c = 0;
  placements = gamescore::getteamscoreplacements();
  wintarget = getwincost();

  for(i = 1; i < level.maxlootleadermarkcount + 1; i++) {
    foreach(team in level.teamnamelist) {
      if(placements[team] != i) {
        continue;
      }

      teamplunder = br_plunder::getteamplunder(team) * 10;

      if(teamplunder >= wintarget || placements[team] == 1) {
        var_cb009476bb73b54c++;
      }
    }
  }

  if(var_cb009476bb73b54c > level.maxlootleadermarkcount) {
    var_cb009476bb73b54c = level.maxlootleadermarkcount;
  }

  return var_cb009476bb73b54c;
}

function displayplunderloss(player, delta) {
  var_e2f716502acb6b2f = 0;
  var_165724f822f8cc52 = 0;
  var_88dc19354b06054d = 20;
  delta *= 10;
  teamplunder = player.plundercount * 10;
  plunderstart = teamplunder + delta;
  current = plunderstart;
  target = teamplunder;
  diff = target - plunderstart;
  sign = utility::sign(diff);
  var_efbca750b1b21ec1 = diff / 2;
  var_2a68ac03192b2c69 = int(var_efbca750b1b21ec1 * 2 * level.framedurationseconds);

  if(var_2a68ac03192b2c69 == 0) {
    return;
  }

  plunderlost = createhudelem(&"mp_br_ingame/plunder_death_loss", delta, "RIGHT", "CENTER", var_e2f716502acb6b2f + 46, var_165724f822f8cc52, undefined, undefined, 1.25, player);
  plunderlost.alpha = 1;
  yourteam = createhudelem(&"mp_br_ingame/your_plunder_text", undefined, "RIGHT", "CENTER", var_e2f716502acb6b2f, var_165724f822f8cc52 + var_88dc19354b06054d, undefined, undefined, 1.25, player);
  yourteam.alpha = 1;
  var_637f3e4cc9bd8695 = createhudelem(&"mp_br_ingame/extract_plunder", plunderstart, "LEFT", "CENTER", var_e2f716502acb6b2f + 45, var_165724f822f8cc52 + var_88dc19354b06054d, undefined, undefined, 1.25, player);
  var_637f3e4cc9bd8695.alpha = 1;
  wait 1;

  while(current != target) {
    current += var_2a68ac03192b2c69;

    if(sign > 0 && current > target || sign < 0 && current < target) {
      current = target;
    }

    var_637f3e4cc9bd8695 setvalue(current);
    wait level.framedurationseconds;
  }

  wait 3;
  plunderlost destroy();
  yourteam destroy();
  var_637f3e4cc9bd8695 destroy();
}

function _getplunderextractlocations(var_d301a250866cda5a, maxlocations, var_e7e12097cc79f110) {
  if(var_d301a250866cda5a.size == 0 || maxlocations == 0) {
    return;
  }

  spawnstructs = [];
  newarraysize = [];

  if(var_d301a250866cda5a.size > 0) {
    var_d301a250866cda5a = utility::array_randomize(var_d301a250866cda5a);
    newarraysize = int(min(maxlocations, var_d301a250866cda5a.size));
  }

  if(level.setupevenlydistributedpads) {
    dist = 0;

    if(level.adjusteventdistributionpadding > 0 && var_e7e12097cc79f110) {
      siteindex = 0;

      for(i = 0; i < newarraysize; i++) {
        if(siteindex > level.paddedquadgridcenterpoints.size - 1) {
          siteindex = 0;
        }

        var_8fbcbba0acd2afbd = level.paddedquadgridcenterpoints[siteindex];

        foreach(exsite in var_d301a250866cda5a) {
          if(pointinsquare(exsite.origin, var_8fbcbba0acd2afbd, level.pointinsquarewidth)) {
            spawnstructs[spawnstructs.size] = exsite;
            var_d301a250866cda5a = arrayremove(var_d301a250866cda5a, exsite);
            break;
          }
        }

        siteindex++;
      }
    } else {
      foreach(exsite in var_d301a250866cda5a) {
        dist = 0;

        foreach(quad in level.quadgridcenterpoints) {
          newdist = distance2dsquared(quad, exsite.origin);

          if(dist == 0 || newdist < dist) {
            dist = newdist;
            exsite.closestquad = quad;
          }
        }
      }

      siteindex = 0;

      for(i = 0; i < newarraysize; i++) {
        if(siteindex > level.quadgridcenterpoints.size - 1) {
          siteindex = 0;
        }

        var_8fbcbba0acd2afbd = level.quadgridcenterpoints[siteindex];

        foreach(exsite in var_d301a250866cda5a) {
          if(exsite.closestquad == var_8fbcbba0acd2afbd) {
            spawnstructs[spawnstructs.size] = exsite;
            var_d301a250866cda5a = arrayremove(var_d301a250866cda5a, exsite);
            break;
          }
        }

        siteindex++;
      }
    }
  } else if(var_d301a250866cda5a.size > 0) {
    var_d301a250866cda5a = utility::array_randomize(var_d301a250866cda5a);
    newarraysize = int(min(maxlocations, var_d301a250866cda5a.size));

    for(i = 0; i < newarraysize; i++) {
      spawnstructs[spawnstructs.size] = var_d301a250866cda5a[i];
    }
  }

  if(level.hideallunselectedextractpads) {
    foreach(site in var_d301a250866cda5a) {
      if(!arraycontains(spawnstructs, site)) {
        site setscriptablepartstate(site.type, "hidden");
      }
    }
  }

  return spawnstructs;
}

function pointinsquare(point, center, width) {
  xmin = center[0] - width;
  xmax = center[0] + width;
  ymin = center[1] - width;
  ymax = center[1] + width;
  return point[0] >= xmin && point[0] <= xmax && point[1] >= ymin && point[1] <= ymax;
}

function _getsingleplunderextractlocations(var_d301a250866cda5a, maxlocations) {
  if(var_d301a250866cda5a.size == 0 || maxlocations == 0) {
    return;
  }

  site = undefined;

  if(var_d301a250866cda5a.size > 0) {
    var_d301a250866cda5a = utility::array_randomize(var_d301a250866cda5a);

    for(i = 0; i < var_d301a250866cda5a.size; i++) {
      if(!arraycontains(level.br_plunder_sites, var_d301a250866cda5a[i])) {
        site = var_d301a250866cda5a[i];
        break;
      }
    }
  }

  return site;
}

function findnewplunderextractsite(oldsite) {
  newsite = _getsingleplunderextractlocations(br_plunder::getallextractspawninstances(), level.maxplunderextractions);
  newsite.disabled = undefined;
  newsite.helidisabled = undefined;
  scriptablestate = level.showplunderextracticonsinworld && !level.shownonscriptableextracticons ? newsite.activecurrstate : newsite.activestate;
  newsite setscriptablepartstate(newsite.type, scriptablestate);

  if(level.showplunderextracticonsinworld && level.shownonscriptableextracticons) {
    objidpoolmanager::returnobjectiveid(oldsite.locale.objectiveiconid);
    oldsite.locale.objectiveiconid = -1;
    locale = spawnStruct();
    locale br_quest_util::createquestobjicon("ui_mp_br_mapmenu_icon_atm", "current", newsite.origin + (0, 0, 200));
    newsite.locale = locale;
  }

  level.br_plunder_sites = arrayremove(level.br_plunder_sites, oldsite);
  level.br_plunder_sites[level.br_plunder_sites.size] = newsite;
}

function startplunderextractiontimers() {
  flags::gameflagwait("prematch_done");
  waitframe();

  foreach(extract in level.br_plunder_sites) {
    extract.disabled = undefined;
    scriptablestate = level.showplunderextracticonsinworld && !level.shownonscriptableextracticons ? extract.activecurrstate : extract.activestate;
    extract setscriptablepartstate(extract.type, scriptablestate);
    extract thread runplunderextractsitetimer();

    if(level.showplunderextracticonsinworld && level.shownonscriptableextracticons) {
      extract.locale thread timeoutradialunfill();
    }
  }

  level thread runextractreroll();
}

function runplunderextractsitetimer() {
  wait level.timeoutplunderextractionsites;
  self.disabled = 1;
  self.helidisabled = 1;
  self setscriptablepartstate(self.type, self.disabledstate);
}

function runextractreroll() {
  wait level.timeoutplunderextractionsites + 1;
  level.br_plunder_sites = _getplunderextractlocations(br_plunder::getallextractspawninstances(), level.maxplunderextractions);

  if(level.showplunderextracticonsinworld && level.shownonscriptableextracticons) {
    level thread createheliextractobjectiveicons();
  }

  level thread startplunderextractiontimers();
}

function createheliextractobjectiveicons() {
  flags::gameflagwait("prematch_done");

  foreach(extract in level.br_plunder_sites) {
    locale = spawnStruct();
    locale br_quest_util::createquestobjicon("ui_mp_br_mapmenu_icon_atm", "current", extract.origin + (0, 0, 200));
    extract.locale = locale;
  }
}

function timeoutradialunfill() {
  timer = level.timeoutplunderextractionsites;
  updaterate = level.framedurationseconds;
  updateratems = updaterate * 1000;
  lockendtime = timer * 1000;
  subtime = lockendtime - updateratems;
  endtime = gettime() + lockendtime;

  while(gettime() < endtime) {
    var_d465b798933a400d = subtime / lockendtime;
    objidpoolmanager::objective_show_progress(self.objectiveiconid, 1);
    objidpoolmanager::objective_set_progress(self.objectiveiconid, var_d465b798933a400d);
    subtime = max(subtime - updateratems, 1);
    waitframe();
  }

  objidpoolmanager::returnobjectiveid(self.objectiveiconid);
  self.objectiveiconid = -1;
}

function createquestobjicon(iconref, state, var_e9c32dc17ce1bb57) {
  self.objectiveiconid = objidpoolmanager::requestobjectiveid(1);

  if(self.objectiveiconid != -1) {
    objidpoolmanager::objective_add_objective(self.objectiveiconid, state, (0, 0, 0), iconref);
    objidpoolmanager::update_objective_setbackground(self.objectiveiconid, 1);
    objective_showtoplayersinmask(self.objectiveiconid);
    objidpoolmanager::objective_set_play_intro(self.objectiveiconid, 1);

    if(isDefined(var_e9c32dc17ce1bb57)) {
      movequestobjicon(var_e9c32dc17ce1bb57);
    }

    return;
  }

  println(self.category + "<dev string:x263>");
}

function movequestobjicon(neworigin) {
  objidpoolmanager::update_objective_position(self.objectiveiconid, neworigin);
}

function showquestobjicontoplayer(player) {
  objective_addclienttomask(self.objectiveiconid, player);
}

function showquestobjicontoall(objid) {
  objective_addalltomask(objid);
}

function hidequestobjiconfromplayer(player) {
  objective_removeclientfrommask(self.objectiveiconid, player);
}

function deletequestobjicon() {
  objidpoolmanager::objective_playermask_hidefromall(self.objectiveiconid);
  objidpoolmanager::returnobjectiveid(self.objectiveiconid);
}

function startbmoexfilprocess(team) {
  level setexfiltimer();
  level thread showexfilstartsplash(team);

  if(level.teamplunderexfilvipuav) {
    level thread startvipteamuav(team);
  }

  if(level.teamplunderexfilshowviponly) {
    level thread removenonvipteamlocations();
  }

  level thread startexfilchoppers();
  level thread nuke_startexfilcountdown(team);
}

function setexfiltimer() {
  gamelogic_mp::resumetimer();
  level.starttime = gettime();
  level.discardtime = 0;
  level.timerpausetime = 0;
  level.timelimit = getdvarfloat(@ "hash_c655a0b01b13910a", 180);
}

function showexfilstartsplash(winningteam) {
  foreach(team in level.teamnamelist) {
    br_public::brleaderdialogteam("plunder_extract_requested", team);
  }

  foreach(player in level.players) {
    player thread hud_message::showsplash("callout_bmo_exfil_winners");
    player lower_message::setlowermessageomnvar("bmo_exfil_start", undefined, 20);
  }
}

function startvipteamuav(team) {
  level.radarmode[team] = "normal_radar";
  level.activeuavs[team] = 1;
  level.activeadvanceduavs[team] = 0;
  uav::uav_setteamradarstrength(team, 4);
}

function removenonvipteamlocations() {
  level.lootleadermarkcount = 1;

  if(getdvarint(@ "hash_9efdb377e7ae2dff", 0) == 1) {
    if(getdvarfloat(@ "scr_plunder_loot_leader_update_interval", 15) > 0) {
      level thread updatelootleadersonfixedinterval();
    }
  }
}

function startexfilchoppers() {
  foreach(site in level.br_plunder_sites) {
    site setscriptablepartstate(site.type, "inuse");
    groundorg = getgroundposition(site.origin, 1) + (0, 0, 2);
    var_738d82299a977713 = level.players[0];

    for(i = 0; i < 200; i++) {
      var_738d82299a977713 = findanyaliveplayer();

      if(isPlayer(var_738d82299a977713)) {
        break;
      }
    }

    groundorg = getgroundposition(site.origin, 1) + (0, 0, 2);
    heli = var_738d82299a977713 playerspawnexfilchopper(groundorg, site);

    if(isDefined(heli)) {
      heli.site = site;
      site.heli = heli;
      heli helicreateextractvfx(groundorg);
      heli thread extractplayers();
      level thread br_public::brleaderdialogteam("plunder_extract_requested", var_738d82299a977713.team, 1);
    }
  }
}

function playerspawnexfilchopper(position, site) {
  extractpos = position;
  descendpoint = extractpos + (0, 0, 2500);
  yaw = findclearflightyaw(descendpoint, site);
  angles = (0, yaw, 0);

  if(getdvarint(@ "hash_d5878ca9e558dd32", 1) == 1) {
    const_offset_forward = -100;
    const_offset_right = 60;
    dirfwd = anglesToForward(angles);
    dirright = anglestoright(angles);
    extractpos = extractpos + dirfwd * const_offset_forward + dirright * const_offset_right;
  }

  enterposition = descendpoint + -1 * anglesToForward(angles) * 30000;
  exitposition = descendpoint + anglesToForward(angles) * 30000;
  heli = spawnheli(self, enterposition, descendpoint, exitposition);
  return heli;
}

function extractplayers() {
  self endon(#"death");
  self endon(#"leaving");
  self setvehgoalpos(self.pathgoal, 1);
  self settargetyaw(self.goalyaw);
  groundz = tracegroundheightexfil(self.pathgoal);
  var_f4feabcd5c9f80b8 = self.pathgoal[2] - groundz;
  self.flytime = calculatehelitimetoarrive(var_f4feabcd5c9f80b8);
  helisetteamextractionhud(1, self.flytime);
  self waittill(#"goal");

  foreach(player in level.players) {
    player lower_message::setlowermessageomnvar("bmo_exfil_arrive", undefined, 20);
  }

  thread heliwatchgameendleave();
  thread helidisapateextractvfx();
  helidescend(self.endpoint, groundz);

  foreach(entry in level.teamnamelist) {
    level thread br_public::brleaderdialogteam("plunder_extract_chopper_arrive", entry, 1);
  }

  helimakeexfilwait();
  helicleanupextract();

  foreach(entry in level.teamnamelist) {
    level thread br_public::brleaderdialogteam("plunder_extract_chopper_leave", entry, 1);
  }

  thread helileave();
}

function helimakeexfilwait() {
  self.isdepot = 1;
  self.usable = self.crate;
  usable = self.usable;
  usable makeusable();
  usable setCursorHint("HINT_NOICON");
  usable setuseholdduration("duration_medium");
  usable sethintrequiresholding(1);
  usable setuserange(230);
  usable setHintString(&"mp/br_use_exfil_chopper");
  var_e78a3a0ba24df76c = level.br_depots.size;
  level.br_depots[var_e78a3a0ba24df76c] = usable;

  foreach(player in level.players) {
    if(!isDefined(player)) {}
  }

  thread helicleanupdepotonleaving();
  thread heliexfilthink(usable);
  helisetteamextractionhud(2, 300);
  wait 300;
  self.isdepot = 0;
  heliusecleanup();
}

function heliexfilthink(usable) {
  self endon(#"death");
  usable endon(#"death");

  while(true) {
    usable waittill(#"trigger", player);
    player hud_message::showsplash("callout_exfil_success");
    player player_utility::function_dbe5a52a6654a982();
    player player_utility::function_9d378d725bb4831e("br_gametype_plunder::heliExfilThink()");
    player sethidenameplate(0);
    player allowmovement(0);
    player allowfire(0);
    player disableoffhandprimaryweapons(0);
    player disableoffhandsecondaryweapons(0);
    player disableweapons(0);
    player disableweaponswitch(0);
    player setcamerathirdperson(1);
    player allowcrouch(0);
    player allowmelee(0);
    player allowjump(0);
    player allowprone(0);
    player val::set("heliExfil", "killstreaks", 0);
    player val::set("heliExfil", "supers", 0);
    player.safefromnuke = 1;
    usable disableplayeruse(player);
  }
}

function healdamage() {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"swapped");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);
    self.health = 99999;
  }
}

function tracegroundheightexfil(start) {
  offgroundheight = 256;
  groundpt = tracegroundpoint(start, 100, [self]);
  groundheight = groundpt[2];
  trueheight = groundheight + offgroundheight;
  return trueheight;
}

function findclearflightyaw(descendpoint, site) {
  if(isDefined(site) && isDefined(site.flightyaw)) {
    return site.flightyaw;
  }

  var_5dcd37deb66bc6d3 = 10;
  contents = trace::create_world_contents();
  yaw = 0;

  while(yaw < 360) {
    angles = (0, yaw, 0);
    start = descendpoint + -1 * anglesToForward(angles) * 30000;
    end = descendpoint + anglesToForward(angles) * 30000;
    trace = trace::sphere_trace(descendpoint, end, 100, undefined, contents, 1);

    if(trace["fraction"] == 1) {
      line(start, end, (0, 1, 0), 1, 0, 2000);

      if(isDefined(site)) {
        site.flightyaw = yaw;
      }

      return yaw;
    }

    line(start, end, (1, 0, 0), 1, 0, 2000);

    if(yaw % 3 == 0) {
      waitframe();
    }

    yaw += var_5dcd37deb66bc6d3;
  }

  yaw = randomfloat(360);

  if(isDefined(site)) {
    site.flightyaw = yaw;
  }

  return yaw;
}

function nuke_startexfilcountdown(winteam) {
  level notify(#"hash_f820681d2ed0d10f");
  level endon(#"mercy_ending_triggered");
  setomnvar("ui_nuke_timer_type", 1);
  setomnvar("ui_nuke_timer_time", level.teamplunderexfiltimer);
  setomnvar("ui_nuke_countdown_active", 1);
  starttime = gettime();
  endtime = level.teamplunderexfiltimer * 1000 + starttime;
  setomnvar("ui_nuke_end_milliseconds", level.teamplunderexfiltimer * 1000 + starttime);

  while(true) {
    waitframe();

    if(gettime() > endtime) {
      break;
    }
  }

  function_442433a864199f3b();
  level thread gamelogic_mp::endgame(winteam, game["end_reason"]["plunder_win"], game["end_reason"]["plunder_loss"], 0, 1);
  setomnvar("ui_nuke_countdown_active", 0);
}

function triggerovertimetimer(team, var_2f7ba2fb6ec6ba1a, ontimelimitot) {
  if(level.bmoovertime) {
    if(level.bankingoverlimitwillendot && var_2f7ba2fb6ec6ba1a) {
      level thread bmoendgameot();
    }

    return;
  }

  level.bmoovertime = 1;
  level notify(#"cancel_announcer_dialog");
  thread music_br::function_2b95e02fa518a0cb();
  br_publicevents::cancelupcomingpublicevents();
  level thread overtimecashmultiplier();
  splash = "bm_overtime_double_cash_2x";

  if(isDefined(team) && (level.disablewinonscore || !level.disableonemilannounce)) {
    level.initialwinningteam = team;
    hud_util::showsplashtoallexceptteam(team, "bm_overtime_start_them", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
    hud_util::showsplashtoteam(team, "bm_overtime_start_us", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
    level thread br_public::brleaderdialogteam("bm_gamestate_overtime", team);

    foreach(entry in level.teamnamelist) {
      if(entry != team) {
        level thread br_public::brleaderdialogteam("bm_gamestate_overtime_enemy", entry);
      }
    }
  } else {
    level.initialwinningteam = getinitialwinningteam();
  }

  if(!isDefined(ontimelimitot)) {
    gamelogic_mp::resumetimer();
    level.starttime = gettime();
    level.discardtime = 0;
    level.timerpausetime = 0;
    level.timelimit = level.disableonemilannounce || ontimelimitot ? 7 : 12;

    if(!level.disableonemilannounce) {
      wait 5;
    }

    hud_util::showsplashtoall(splash, undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
    wait 5;
    level.ontimelimitgraceperiod = level.doendofmatchotsequence;
    level.currenttimelimitdelay = 0;
    level.canprocessot = 1;
    level notify(#"bmo_overtime_start");
  } else {
    level.ontimelimitgraceperiod = level.doendofmatchotsequence;
    level.currenttimelimitdelay = 0;
    level.canprocessot = 1;
    level notify(#"bmo_overtime_start");
    level.forcehideottimer = 1;
    level.forceotlogictorun = 1;
    hud_util::showsplashtoall(splash, undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
    wait 5;
  }

  level.forcehideottimer = undefined;
  flags::gameflagwait("overtime_started");
  setomnvar("ui_br_circle_state", 7);

  if(!isDefined(ontimelimitot)) {
    timer = gettime() + int(level.doendofmatchotsequence * 1000);
    setomnvar("ui_hardpoint_timer", timer);
  }

  wait int(max(level.doendofmatchotsequence - 60, 0));
  setomnvar("ui_br_circle_state", 8);
}

function getinitialwinningteam() {
  winningteam = "";

  foreach(team in level.teamnamelist) {
    placement = game["teamPlacements"][team];

    if(placement == 1) {
      winningteam = team;
      break;
    }
  }

  return winningteam;
}

function ontimelimit() {
  if(level.teamplunderscoremechanic && level.doendofmatchotsequence > 0 && !level.bmoovertime) {
    if(!isDefined(level.initialwinningteam)) {
      level.initialwinningteam = getinitialwinningteam();
    }

    level thread triggerovertimetimer(level.initialwinningteam, level.teamdata[level.initialwinningteam]["plunderBanked"] * 10 >= getwincost());
    level waittill(#"bmo_overtime_start");

    while(level.currenttimelimitdelay < level.ontimelimitgraceperiod) {
      wait level.framedurationseconds;
    }
  }

  level thread bmoendgameot();
}

function bmoendgameot() {
  if(level.gameended) {
    return;
  }

  function_442433a864199f3b();
  level thread handlebmoendgamesplash();
  level thread gamelogic_mp::endgame(level.brgametype.firstteam, game["end_reason"]["plunder_win"], game["end_reason"]["plunder_loss"], 0, 1);
}

function handlebmoendgamesplash() {
  var_ca079f0038cca1c5 = gamelogic_mp::getbrendsplashpostgamestate();

  foreach(player in level.players) {
    player omnvar_utility::setcachedclientomnvar("post_game_state", var_ca079f0038cca1c5);
  }
}

function playerspawnendofgame() {
  if(level.var_d885f6a1e766b1ec) {
    return false;
  }

  if(!self.controlsfrozen) {
    player::_freezecontrols(1);
  }

  spawnpoint = spawnStruct();
  player = self getspectatingplayer();

  if(!isDefined(player)) {
    player = self;
  }

  spawnpoint.origin = player.origin;
  spawnpoint.angles = player.angles;

  if(!player isonground()) {
    tracecontents = trace::create_default_contents(1);
    spawnpoint.origin = br_public::droptogroundmultitrace(spawnpoint.origin, 0, -20000, tracecontents);
  }

  spawnpoint.origin += (0, 0, 100);

  if(!isDefined(level.endmatchcamerastriggered)) {
    level.endmatchcamerastriggered = 1;
    level thread triggerbloodmoneyendcameras();
  }

  return true;
}

function eomawardplayerxp() {
  level waittill(#"give_match_bonus");
  waitframe();
  var_1c54589b7332d705 = getdvarfloat(@ "hash_624dff063fdc19e4", 0.001);
  var_9148a6210e2ab1f5 = getdvarfloat(@ "hash_5776e92fc7e990f4", 0.05);
  var_dc69e59dbefd12a4 = getdvarint(@ "hash_a0c1b8638163484e", 10000);
  var_99c563bc16322d5 = getdvarint(@ "hash_7845f9181d5707ba", 7500);
  var_bc8c0cd3f01662ef = getdvarint(@ "hash_163aca343e614b6e", 5000);

  foreach(team in level.teamnamelist) {
    teamplunder = br_plunder::getteamplunder(team) * 10;
    var_6852db71ff10f7af = teamplunder >= getwincost();
    placement = game["teamPlacements"][team];
    placementscore = 0;

    if(var_6852db71ff10f7af) {
      placementscore = var_99c563bc16322d5;
    } else if(placement <= 10) {
      placementscore = var_bc8c0cd3f01662ef;
    }

    players = teams::getteamdata(team, "players");

    foreach(player in players) {
      if(!player game_utility_mp::rankingenabled() || !player hasplayerdata()) {
        continue;
      }

      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
        if(isDefined(player.leaderboarddata["cash"])) {
          player.leaderboarddata["cash"] = player.leaderboarddata["cash"] + int(teamplunder / 10000);
        }

        if(isDefined(level.leaderboardfunc["cash"])) {
          [[level.leaderboardfunc["cash"]]](player, int(teamplunder / 10000));
        }

        assert(isint(int(teamplunder / 10000)) || isfloat(int(teamplunder / 10000)), "<dev string:x27f>");

        if(isDefined(player.pers["cash"])) {
          player.pers["cash"] = player.pers["cash"] + int(teamplunder / 10000);
        }
      }

      combatxp = player.pers["combatXP"];

      if(!isDefined(combatxp)) {
        combatxp = 0;
      }

      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 0, combatxp);
      missionxp = player.pers["missionXP"];

      if(!isDefined(missionxp)) {
        missionxp = 0;
      }

      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 1, missionxp);
      lootingxp = player.pers["lootingXP"];

      if(!isDefined(lootingxp)) {
        lootingxp = 0;
      }

      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 2, lootingxp);
      heldscore = 0;

      if(isDefined(player.plundercount)) {
        heldscore = int(player.plundercount * var_1c54589b7332d705);
      }

      var_fc27070e3ca331fd = 0;

      if(isDefined(player.plunderbanked)) {
        var_fc27070e3ca331fd = int(player.plunderbanked * var_9148a6210e2ab1f5);
      }

      score = heldscore + var_fc27070e3ca331fd;

      if(score > 0) {
        player rank::giverankxp(#"cash_conversion_bonus", score, undefined, 1, 1);
      }

      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 3, score);
      reconxp = player.pers["reconXP"];

      if(!isDefined(reconxp)) {
        reconxp = 0;
      }

      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 4, reconxp);
      matchbonus = 0;

      if(isDefined(player.matchbonus)) {
        matchbonus = int(player.matchbonus);
      }

      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 5, matchbonus);

      if(placementscore > 0) {
        player rank::giverankxp(#"placement_bonus", placementscore, undefined, 1, 1);
      }

      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 6, placementscore);
      squadplayxp = player.pers["squadPlayXP"];
      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 7, squadplayxp ?? 0);
      initialxp = player getplayerdata(level.var_6f9b00680ed002d8, "aarValue", 8);
      finalxp = initialxp + player.pers["summary"]["xp"];
      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 9, finalxp);
      player function_178f2cb26287010a();
    }

    if(level.var_ff18bb5c2d801f3f && isDefined(level.var_b2ab59e6058508ba) && isDefined(level.var_b2ab59e6058508ba[team])) {
      logstring("Team Plunder Total: { Team: " + team + ", Placement: " + placement + ", Total Cash: " + level.var_b2ab59e6058508ba[team].cashtotal + ", Looted: " + level.var_b2ab59e6058508ba[team].var_eeeb6393ec38fbf9 + ", Contracts: " + level.var_b2ab59e6058508ba[team].contracttotal + ", Valuables: " + level.var_b2ab59e6058508ba[team].var_5b0a48ecf5aa043d + ", Lost On Death: " + level.var_b2ab59e6058508ba[team].ondeathtotal + ", Lost On Purchase: " + level.var_b2ab59e6058508ba[team].purchasetotal + ", Net Dropped: " + level.var_b2ab59e6058508ba[team].var_e9f8d794d5cf30dd + " }");
    }
  }
}

function function_d989976239d7d515(params) {
  if(params.currencytype != "cash") {
    return;
  }

  amount = params.amount ?? 0;
  br_plunder::function_d7efc5a9b599e020(0, amount);
}

function function_dca46c111b6db828(params) {
  item = params.item;

  if(level.var_cc7fbf029d5c894f) {
    item.count = int(item.count * level.overtimecashmultiplier);
  }
}

function devthink() {
  setdevdvarifuninitialized(@ "hash_73759683c80b1a3d", 0);
  setdevdvarifuninitialized(@ "hash_60ce22543dc3ff22", 0);
  setdevdvarifuninitialized(@ "plunder_win", 0);

  while(true) {
    if(getdvarint(@ "extract_victory", 0) != 0) {
      doteamextractedupdate();
      setDvar(@ "extract_victory", 0);
    }

    if(getdvarint(@ "plunder_win", 0) != 0) {
      setDvar(@ "plunder_win", 0);
      host = gamelogic_mp::gethostplayer();
      level.brgametype.firstteam = host.team;
      thread bmoendgameot();
    }

    if(getdvarint(@ "hash_73759683c80b1a3d", 0) != 0) {
      setDvar(@ "hash_73759683c80b1a3d", 0);
      wintarget = getwincost();
      wintarget = int(wintarget / 100);
      host = gamelogic_mp::gethostplayer();
      targetteam = "<dev string:x2a5>";

      foreach(player in level.players) {
        if(isalive(player) && player != host && player.team != host.team) {
          targetteam = player.team;
          level.teamdata[targetteam]["<dev string:x2a6>"] = int(wintarget - 100);
          break;
        }
      }

      wait 15;
      level.teamdata[targetteam]["<dev string:x2a6>"] = int(wintarget);
    }

    if(getdvarint(@ "hash_60ce22543dc3ff22", 0) != 0) {
      setDvar(@ "hash_60ce22543dc3ff22", 0);
      wintarget = getwincost();
      wintarget = int(wintarget / 100);
      host = gamelogic_mp::gethostplayer();
      targetteam = host.team;
      level.teamdata[targetteam]["<dev string:x2a6>"] = int(wintarget - 100);
      break;
    }

    waitframe();
  }
}

function initendcameralocations() {
  var_557fdd6aa92d5469 = [];
  level.endcameraorigins = [];
  level.endcameraangles = [];

  if(level.mapname == "mp_br_mechanics") {
    level.endcameraorigins[0] = (8682, -1036, 427);
    level.endcameraangles[0] = (14, 163, 0);
    level.endcameraorigins[1] = (-1139, -3425, 1116);
    level.endcameraangles[1] = (33, 75, 0);
    level.endcameraorigins[2] = (-5567, -4786, 1116);
    level.endcameraangles[2] = (37, 192, 0);
  } else {
    level.endcameraorigins[0] = (-36548, -31983, 2400);
    level.endcameraangles[0] = (12, 72, 0);
    level.endcameraorigins[1] = (-17592, -36440, 1379);
    level.endcameraangles[1] = (17, 90, 0);
    level.endcameraorigins[2] = (-3520, -34298, 1217);
    level.endcameraangles[2] = (11, 110, 0);
    level.endcameraorigins[3] = (-9577, -25957, 360);
    level.endcameraangles[3] = (357, 82, 0);
    level.endcameraorigins[4] = (23022, -26926, 1359);
    level.endcameraangles[4] = (16, 101, 0);
    level.endcameraorigins[5] = (31261, -29753, 1359);
    level.endcameraangles[5] = (27, 52, 0);
    level.endcameraorigins[6] = (44843, -41261, 3220);
    level.endcameraangles[6] = (16, 52, 0);
    level.endcameraorigins[7] = (44229, -15403, 1331);
    level.endcameraangles[7] = (13, 72, 0);
    level.endcameraorigins[8] = (44491, 3484, 1638);
    level.endcameraangles[8] = (23, 11, 0);
    level.endcameraorigins[9] = (16047, -3206, 2613);
    level.endcameraangles[9] = (27, 309, 0);
    level.endcameraorigins[10] = (5668, -5905, 1614);
    level.endcameraangles[10] = (23, 304, 0);
    level.endcameraorigins[11] = (-13412, -20443, 1033);
    level.endcameraangles[11] = (11, 109, 0);
    level.endcameraorigins[12] = (-30369, -7811, 1680);
    level.endcameraangles[12] = (31, 339, 0);
    level.endcameraorigins[13] = (-26278, 4081, 142);
    level.endcameraangles[13] = (6, 110, 0);
    level.endcameraorigins[14] = (-16429, 6021, 847);
    level.endcameraangles[14] = (21, 57, 0);
    level.endcameraorigins[15] = (-7525, 11672, 1082);
    level.endcameraangles[15] = (14, 46, 0);
    level.endcameraorigins[16] = (8356, 15296, 2021);
    level.endcameraangles[16] = (12, 38, 0);
    level.endcameraorigins[17] = (26010, 29975, 2716);
    level.endcameraangles[17] = (13, 68, 0);
    level.endcameraorigins[18] = (12043, 30910, 3081);
    level.endcameraangles[18] = (21, 88, 0);
    level.endcameraorigins[19] = (7127, 52592, 2100);
    level.endcameraangles[19] = (28, 241, 0);
    level.endcameraorigins[20] = (-6693, 56481, 4026);
    level.endcameraangles[20] = (16, 246, 0);
    level.endcameraorigins[21] = (-21394, 37175, 757);
    level.endcameraangles[21] = (2, 124, 0);
    level.endcameraorigins[22] = (-26151, 25577, 271);
    level.endcameraangles[22] = (357, 10, 0);
  }

  if(false) {
    endcameradebug_think();
  }
}

function triggerbloodmoneyendcameras() {
  playerscalculated = 0;

  foreach(player in level.players) {
    player thread playmatchendcamera(player, getbestcameraindex(player));
    playerscalculated++;

    if(playerscalculated == 5) {
      waitframe();
      playerscalculated = 0;
    }
  }
}

function endcameradebug_think() {
  while(true) {
    var_fa36569fa8e14ba9 = getdvarint(@ "hash_f91d2c0618ed9086", -1);

    if(var_fa36569fa8e14ba9 > -1) {
      playmatchendcamera(level.players[0], getbestcameraindex(level.players[0]));
      setDvar(@ "hash_f91d2c0618ed9086", -1);
    }

    waitframe();
  }
}

function getbestcameraindex(player) {
  var_871bd590a6a75d91 = undefined;
  shortestdist = undefined;

  foreach(index, origin in level.endcameraorigins) {
    dist = distance2dsquared(player.origin, origin);

    if(dist <= 9000000) {
      return index;
    }

    if(!isDefined(shortestdist) || shortestdist > dist) {
      shortestdist = dist;
      var_871bd590a6a75d91 = index;
    }
  }

  return var_871bd590a6a75d91;
}

function playmatchendcamera(player, cameraindex) {
  originstart = level.endcameraorigins[cameraindex];
  anglesstart = level.endcameraangles[cameraindex];
  originend = originstart + anglestoright(anglesstart) * 1000;
  anglesend = anglesstart;
  cament = spawn("script_model", originstart);
  cament setModel("tag_origin");
  cament.angles = anglesstart;
  player cameralinkTo(cament, "tag_origin");
  cament moveTo(originend, 60);
  cament rotateTo(anglesend, 60);

  if(false) {
    wait 5;
    player cameraunlink();
  }
}

function printallteamsplundercount() {
  wait 1;
  wintarget = getwincost();
  teamsorted = tablesort(game["<dev string:x2b7>"]);

  for(i = 0; i < teamsorted.size - 1; i++) {
    if(isDefined(level.teamdata[teamsorted[i]]["<dev string:x2a6>"])) {
      teamplunder = br_plunder::getteamplunder(teamsorted[i]) * 10;
      println("<dev string:x2c6>" + teamsorted[i] + "<dev string:x2cd>" + teamplunder);
    }
  }

}

function initdialog() {
  level endon(#"game_ended");
  waitframe();
  game["dialog"]["match_start"] = "bmlt_wzan_gmty";
  game["dialog"]["offense_obj"] = "bmol_wzan_boos";
  game["dialog"]["defense_obj"] = "bmol_wzan_boos";
  game["dialog"]["event_chopper"] = "chpp_wzan_bmev";
  game["dialog"]["event_airdrop"] = "ardr_wzan_bmev";
  game["dialog"]["extract_enabled"] = "nbld_wzan_bmxt";
  game["dialog"]["gamestate_25_perc"] = "25pf_wzan_bmgm";
  game["dialog"]["gamestate_50_perc"] = "50pf_wzan_bmgm";
  game["dialog"]["gamestate_75_perc"] = "75pf_wzan_bmgm";
  game["dialog"]["gamestate_90_perc"] = "90pf_wzan_bmgm";
  game["dialog"]["gamestate_25_perc_enemy"] = "25pn_wzan_bmgm";
  game["dialog"]["gamestate_50_perc_enemy"] = "50pn_wzan_bmgm";
  game["dialog"]["gamestate_75_perc_enemy"] = "75pn_wzan_bmgm";
  game["dialog"]["gamestate_90_perc_enemy"] = "90pn_wzan_bmgm";
  game["dialog"]["gamestate_25_perc_first"] = "25pf_wzan_bmgm";
  game["dialog"]["gamestate_50_perc_first"] = "50pf_wzan_bmgm";
  game["dialog"]["gamestate_75_perc_first"] = "75pf_wzan_bmgm";
  game["dialog"]["gamestate_90_perc_first"] = "90pf_wzan_bmgm";
  game["dialog"]["lead_lost"] = "ldls_wzan_bmgm";
  game["dialog"]["lead_taken"] = "ldtk_wzan_bmgm";
  game["dialog"]["mission_failure"] = "plnd_wzan_msnf";
  game["dialog"]["mission_success"] = "plnd_wzan_msnc";
  game["dialog"]["gamestate_top_5"] = "tp05_wzan_bmgm";
  game["dialog"]["gamestate_top_10"] = "tp10_wzan_gmst";
  game["dialog"]["bm_gamestate_overtime"] = "vrtm_wzan_bgvb";
  game["dialog"]["bm_gamestate_overtime_enemy"] = "vrtn_wzan_bmgm";
  game["dialog"]["team_loss"] = "lost_wzan_bmgm";
  game["dialog"]["team_victory"] = "win1_wzan_bmgm";
  game["dialog"]["event_bank"] = "event_bank";
  game["dialog"]["exfil_arrived"] = "exfil_arrived";
  game["dialog"]["exfil_failed"] = "exfil_failed";
  game["dialog"]["exfil_inbound"] = "exfil_inbound";
  game["dialog"]["exfil_leaving"] = "exfil_leaving";
  game["dialog"]["exfil_start_generic"] = "exfil_start_generic";
  game["dialog"]["exfil_start_win"] = "exfil_start_win";
  game["dialog"]["exfil_start_win_lz"] = "exfil_start_win_lz";
  game["dialog"]["exfil_success_full"] = "exfil_success_full";
  game["dialog"]["exfil_success_partial"] = "exfil_success_partial";
}

function function_e7e15909bea7cb5f() {
  if(br_gametypes::isfeaturedisabled(#"circle")) {
    return;
  }

  var_44e411c3470f5178 = getdvarfloat(@ "hash_ddfa90008c99da3c", 0.25) > randomfloat(1);

  if(!var_44e411c3470f5178) {
    br_gametypes::disablefeature(#"circle");
    return;
  }

  game["dialog"]["public_events_choke_hold_start"] = "chkh_wzan_name";
  br_gametypes::enablefeature(#"circleearlystart");
  level.var_7a18503625f05e2f = spawnStruct();
  level.var_7a18503625f05e2f.delaytime = getdvarint(@ "hash_9d3b9b1136287d59", 1500);
  level.var_7a18503625f05e2f.circleradius = getdvarint(@ "hash_7c47c81509bb5bef", 40000);
  level.var_7a18503625f05e2f.circleclosetime = getdvarint(@ "hash_76caafb421164ba8", 300);
  level.var_b30d3cfccd6d0b0f = 1;
  level thread function_77fcca507c5b94df();
}

function function_77fcca507c5b94df() {
  level endon(#"game_ended");
  level waittill(#"br_circle_started");
  br_publicevents::showsplashtoall("br_plunder_pe_choke_hold_active", "splash_list_br_plunder_iw9_mp");
  br_public::brleaderdialog("public_events_choke_hold_start");
  utility::flag_set("chokehold_started", 1);
  wait level.br_level.br_circleclosetimes[0] ?? 1500;
  utility::flag_set("chokehold_closed", 1);
}

function lootallowedinbackpack(scriptablename) {
  if(level.var_60c9593987ca2cd8) {
    return br_pickups::isvaluable(scriptablename);
  }

  return 1;
}

function markplayeraseliminatedonkilled() {
  return true;
}

function function_3f1b77968a90746d() {
  player = self;
  var_bb812f7965cba618 = level.contractmanager.var_b073c6c9822b3544 ? player.sessionsquadid : player.sessionteam;
  is_prematch = gamelogic_mp::inprematch();
  player dlog_recordplayerevent("dlog_event_plunder_player_match_end_supp", ["contracts_completed", level.contractmanager.var_eadfe43e300095f8[var_bb812f7965cba618] ?? 0, "loadouts_acquired", player.endmatchstats["loadoutsOpened"] ?? 0, "cash_spent", player.endmatchstats["cashSpent"] ?? 0, "cash_onhand", player.plundercount ?? 0, "cash_banked", player.plunderbanked ?? 0, "cash_looted", player.var_c703d6eac6f0908d[0] ?? 0, "cash_contracts", player.var_c703d6eac6f0908d[1] ?? 0, "cash_deathtax", player.var_c703d6eac6f0908d[3] ?? 0, "survival_time", isDefined(level.starttime) ? gettime() - level.starttime : 0, "is_prematch", is_prematch]);
}

function function_ba76d0967d44991c(instance, player) {
  br::function_779c052686ae8325(instance, player);
  player br_public::updatebrscoreboardstat("lootCachesOpened", player.var_e2fe680bc23fce68);
}

function function_b19c926df65d8586(data) {
  cashvalue = 0;

  if(isDefined(self.plunderbanked)) {
    cashvalue += self.plunderbanked;
  }

  cashvalue = int(cashvalue);

  if(cashvalue > 65535) {
    cashvalue = 65535;
  }

  br_public::updatebrscoreboardstat("cashBanked", cashvalue);
}

function function_7a025e7b6d4f94a(var_313fb092441483ee) {
  if(isalive(self)) {
    return;
  }

  self notify(#"hash_dba18c306850f932");
}

function private function_39cf227704a4656e(team) {
  return true;
}

function function_123038afad9e3dbc(var_313fb092441483ee, tokenused) {
  var_5bea94345faa3476 = self;
  var_5bea94345faa3476 thread br_gulag::playergulagautowin("plunderEarlyRevive", var_313fb092441483ee, tokenused);
  self notify(#"hash_dba18c306850f932");
}