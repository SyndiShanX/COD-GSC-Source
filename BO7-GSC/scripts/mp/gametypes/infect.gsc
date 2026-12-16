/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\infect.gsc
*******************************************/

#using script_11083f13727030d8;
#using script_194f8050b4a6d3a1;
#using script_19aec99df234f03a;
#using script_26f5997b01261edd;
#using script_2ad7dff7e51218da;
#using script_2b51dca51198db31;
#using script_2bf5529af94c9a0;
#using script_30a611dc97bb45c;
#using script_353e34c229ca1589;
#using script_37a945f9ae16cee7;
#using script_3c8ea7f78632414c;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_596b87215f1ff115;
#using script_5c71abbf7c9f54bc;
#using script_629fd7d4479d556d;
#using script_6995a3eb7d571a9f;
#using script_734dce84c468439b;
#using script_762e73cd6088bff;
#using script_7af4b8f37e520205;
#using script_7b1e082b2533e255;
#using script_7c5632db7555b4f5;
#using script_9b5f893c39bde3a;
#using script_d661692006989e6;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_spawn;
#using scripts\common\weapon;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\class;
#using scripts\mp\equipment;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\arm;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hostmigration;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\juggernaut;
#using scripts\mp\matchdata;
#using scripts\mp\menus;
#using scripts\mp\operator;
#using scripts\mp\parachute;
#using scripts\mp\persistence;
#using scripts\mp\playerhealth;
#using scripts\mp\playerlogic;
#using scripts\mp\playerstats_interface;
#using scripts\mp\rank;
#using scripts\mp\spawnlogic;
#using scripts\mp\supers;

#namespace infect;

function main() {
  globallogic::init();
  globallogic::setupcallbacks();
  matchmakingmatch = getdvarint(@ "onlinegame") && !getdvarint(@ "xblive_privatematch");

  if(matchmakingmatch) {
    level.isgroundwarinfected = getdvarint(@ "scr_infect_groundwarinfect", 0);
  }

  level.isgroundwarinfected = getdvarint(@ "scr_infect_groundwarinfect", 0);

  allowed[0] = game_utility::getgametype();
  allowed[allowed.size] = "grnd";

  if(level.isgroundwarinfected) {
    allowed[allowed.size] = "arm";
  }

  gameobjects::main(allowed);
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  updategametypedvars();
  thread function_cc40307425c48140();
  level.var_630af5570a2e84f0 = 0;
  level.var_c99a314222b66718 = getdvarint(@ "hash_12925902a8e3c314", 20);
  level.ignorekdrstats = 1;
  level.didhalfscorevoboost = 0;
  level.var_7adc552c43621a2d = 0;
  thread waitthensetstatgroupreadonly();
  callback::add(#"game_ended", &ongameended);
  callback::add(#"grenade_fire", &function_bae757b92b999235);
  callback::add(#"player_death", &function_1a0112191e3eb679);
  callback::add(#"player_spawned", &function_e8e092da245a4406);

  if(level.gametypebundle.var_bd8c24ff7eaf506) {
    callback::add(#"hash_d4bbb4278ed1fcab", &function_e8330199e3be6ed7);
  }

  level.teambased = 1;
  level.supportintel = 0;
  level.disableforfeit = 1;
  level.nobuddyspawns = 1;
  level.var_c998633bab11f3f8 = 1;
  level.onstartgametype = &onstartgametype;
  level.onplayerconnect = &onplayerconnect;
  level.modeonspawnplayer = &onspawnplayer;
  level.getspawnpoint = &getspawnpoint;
  level.onplayerkilled = &onplayerkilled;
  level.onnormaldeath = &onnormaldeath;
  level.ondeadevent = &ondeadevent;
  level.ontimelimit = &ontimelimit;
  level.forceteamassignmentoverride = &function_4edd66f3e43a1aa3;
  level.var_a36865ea27883563 = &function_d6a9567b8cac0fa4;
  level.bypassclasschoicefunc = &class::alwaysgamemodeclass;
  level.var_4a236ad5127e311f = &function_b491a9663b287bce;
  level.gamemodespawnprotectedcallback = &gamemodespawnprotectedcallback;
  level.var_d0594eb464c4d6ee = &function_558b081106d8c6e8;

  if(isDefined(level.gametypebundle.var_991982d965bdf89d)) {
    level callback::add("on_zombie_ai_killed", &function_6ed4bb386145f46);
  }

  level.disablecopycatloadout = 1;
  setomnvar("ui_killcam_copycat", 0);
  level.var_1066ae35d4e6be17 = getdvarint(@ "scr_infect_nvgmode", 0);
  level.var_1d746722ec33305b = getdvarint(@ "hash_b236732b505b9983", 0);
  level.var_62f5eb7a4b517079 = getdvarint(@ "scr_infect_onlineprimaryoverride", 0);
  utility::registersharedfunc(#"game", #"roundnumberdifficulty", &function_660652a095953ef7);
  utility::registersharedfunc(#"damage", #"hash_7f94b6a02e13629f", &function_f3e5f008e97aa938);

  if(getdvarint(@ "scr_snowball_pile_enabled", 0)) {
    level.var_43f317b13b746709 = &function_2b3b88a70165417f;
  }

  utility::registersharedfunc(#"tac_insert", #"hash_3a8e8197efa33bc1", &function_93ab72f2ed0af45d);
  utility::registersharedfunc(#"powerups", #"checkShouldDrop", &function_f6b0aca81fd1fec4);
  level.var_43fdf3329a92c06c = {};
  level.var_f616fa52ba357b3 = isDefined(level.gametypebundle.awardtiers);
  level.var_206b7613991179e2 = isDefined(level.gametypebundle.var_95af438b170b17d0);
  thread function_91f5a744be64c1ee();
}

function function_2b3b88a70165417f() {
  return !arraycontains(level.var_c0691512e6403dce, self);
}

function waitthensetstatgroupreadonly() {
  self endon(#"game_ended");
  wait 1;

  if(isDefined(level.playerstats)) {
    playerstats_interface::makeplayerstatgroupreadonly("kdr");
    playerstats_interface::makeplayerstatgroupreadonly("losses");
    playerstats_interface::makeplayerstatgroupreadonly("winLoss");
  }
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  setdynamicdvar(@ "scr_infect_numinitialinfected", getmatchrulesdata("infectData", "numInitialInfected"));
  setdynamicdvar(@ "hash_f86609bf7337dbc", getmatchrulesdata("infectData", "infectedEnableInitialLoadouts"));
  setdynamicdvar(@ "scr_infect_weaponsurvivorprimary", getmatchrulesdata("infectData", "weaponSurvivorPrimary"));
  setdynamicdvar(@ "scr_infect_weaponsurvivorsecondary", getmatchrulesdata("infectData", "weaponSurvivorSecondary"));
  setdynamicdvar(@ "scr_infect_lethalsurvivor", getmatchrulesdata("infectData", "lethalSurvivor"));
  setdynamicdvar(@ "scr_infect_tacticalsurvivor", getmatchrulesdata("infectData", "tacticalSurvivor"));
  setdynamicdvar(@ "scr_infect_supersurvivor", getmatchrulesdata("infectData", "superSurvivor"));
  setdynamicdvar(@ "scr_infect_supersurvivortwo", getmatchrulesdata("infectData", "superSurvivorTwo"));
  setdynamicdvar(@ "scr_infect_weaponinfectprimary", getmatchrulesdata("infectData", "weaponInfectPrimary"));
  setdynamicdvar(@ "scr_infect_weaponinfectsecondary", getmatchrulesdata("infectData", "weaponInfectSecondary"));
  setdynamicdvar(@ "scr_infect_lethalinfect", getmatchrulesdata("infectData", "lethalInfect"));
  setdynamicdvar(@ "scr_infect_tacticalinfect", getmatchrulesdata("infectData", "tacticalInfect"));
  setdynamicdvar(@ "scr_infect_weaponinitialprimary", getmatchrulesdata("infectData", "weaponInitialPrimary"));
  setdynamicdvar(@ "scr_infect_weaponinitialsecondary", getmatchrulesdata("infectData", "weaponInitialSecondary"));
  setdynamicdvar(@ "scr_infect_superinfect", getmatchrulesdata("infectData", "superInfect"));
  setdynamicdvar(@ "hash_bfad61c7edf9ba5b", getmatchrulesdata("infectData", "superInfectTwo"));
  setdynamicdvar(@ "scr_infect_infectextratimeperkill", getmatchrulesdata("infectData", "infectExtraTimePerKill"));
  setdynamicdvar(@ "scr_infect_survivoralivescore", getmatchrulesdata("infectData", "survivorAliveScore"));
  setdynamicdvar(@ "scr_infect_survivorscoretime", getmatchrulesdata("infectData", "survivorScoreTime"));
  setdynamicdvar(@ "scr_infect_survivorscorepertick", getmatchrulesdata("infectData", "survivorScorePerTick"));
  setdynamicdvar(@ "scr_infect_infectstreakbonus", getmatchrulesdata("infectData", "infectStreakBonus"));
  setdynamicdvar(@ "scr_infect_enableinfectedtracker", getmatchrulesdata("infectData", "enableInfectedTracker"));
  setdynamicdvar(@ "scr_infect_enableping", getmatchrulesdata("infectData", "enablePing"));
  setdynamicdvar(@ "scr_infect_givetkontispawn", getmatchrulesdata("infectData", "giveTKOnTISpawn"));
  setdynamicdvar(@ "scr_infect_promode", 0);
  level.var_291b2797554d69c3 = getmatchrulesdata("commonOption", "roundLimit") ?? 1;
}

function onstartgametype() {
  setclientnamemode("auto_change");

  foreach(entry in level.teamnamelist) {
    game_utility_mp::setobjectivetext(entry, &"objectives/infect");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/infect");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/infect_score");
    }

    game_utility_mp::setobjectivehinttext(entry, &"objectives/infect_hint");
  }

  if(game_utility::islargemap()) {
    parachute::initparachutedvars();

    if(!isDefined(level.var_f49e119ce25800d3)) {
      level.var_f49e119ce25800d3 = getdvarint(@ "hash_ddee91e1cb8a1829", 1);
    }

    level.infectparachuteheightoffset = getdvarint(@ "hash_11c720f90b371e56", 3000);
    level.alwaysdoskyspawnontacinsert = getdvarint(@ "hash_9f8c0b29c8fb3bef", 0);
    level.var_e38467289f8b87cc = getdvarint(@ "hash_497acc345b08a223", 0);
    level.var_6f64855f4e897aed = getdvarint(@ "hash_756dcd63dd986f4c", 0);
    level.var_da12a3c2d9ba0ce2 = getdvarfloat(@ "hash_ae7ec88a72783b3e", 2);
    level.perkpackage_checkifready_callback = &perkpackage_checkifready_callback;
    level.tacinsert_gamemode_callback = &tacinsert_gamemode_callback;
    level.var_55e3eacb4bfeaea6 = &function_48aa21419a10c983;
  }

  initspawns();
  level.quickmessagetoall = 1;
  level.var_5018dba5f0828abf = 0;
  level.var_71f6d7a6813367cb = 0;
  level.var_d64319ee4166cc74 = 0;
  level.infect_chosefirstinfected = 0;
  level.var_2cf4e7124934cf50 = 0;
  level.var_9d11bb38ac606962["axis"] = 0;
  level.var_9d11bb38ac606962["allies"] = 0;
  level.var_c0691512e6403dce = [];

  if(level.isgroundwarinfected) {
    arm::emergency_cleanupents();
    thread function_756d1f51ba2b0e8a();
  }

  thread function_b3a6cd6d75d47d21();

  if(isDefined(level.var_2c037101e01c3dfb)) {
    level thread[[level.var_2c037101e01c3dfb]]();
  }

  if(isDefined(level.gametypebundle.powerup_list) && isDefined(level.sharedfuncs[#"powerups"][#"hash_4ca007fc716f1af9"])) {
    level.var_56f90d470cc6babe = &function_9235f31157cec5bc;
    utility::callsharedfunc(#"powerups", #"hash_4ca007fc716f1af9", &function_115e178ce87d08b1);
  }

  function_703efd797e085ac1();
}

function function_4edd66f3e43a1aa3(params) {
  return "allies";
}

function updategametypedvars() {
  common::updatecommongametypedvars();
  level.numInitialInfected = dvars::dvarintvalue("numInitialInfected", 1, 1, 9);
  level.infectedEnableInitialLoadouts = getdvarint(@ "hash_f86609bf7337dbc", 0);
  level.var_82dd64620fa023be = getDvar(@ "scr_infect_weaponsurvivorprimary", "iw9_sh_mbravo_mp");
  level.var_d794e179f1f186a2 = getDvar(@ "scr_infect_weaponsurvivorsecondary", "iw9_pi_golf17_mp");
  level.var_587831f6894e7aa = getDvar(@ "scr_infect_lethalsurvivor", "equip_claymore");
  level.var_be4d30947d9f249d = getDvar(@ "scr_infect_tacticalsurvivor", "equip_concussion");
  level.var_bd856ae89ded6c3b = getDvar(@ "scr_infect_supersurvivor", "super_tac_cover");
  level.var_4d665d01ddbbff23 = getDvar(@ "scr_infect_supersurvivortwo", "none");
  level.var_872c7d27d6c3a078 = getDvar(@ "scr_infect_weaponinfectprimary", "iw9_me_knife_mp");
  level.var_b79652e791e36850 = getDvar(@ "scr_infect_weaponinfectsecondary", "iw9_me_fists_mp");
  level.var_3e5b4ee8477ce33c = getDvar(@ "scr_infect_weaponinitialprimary", "iw9_sh_mbravo_mp");
  level.var_5addd32ac549934c = getDvar(@ "scr_infect_weaponinitialsecondary", "iw9_pi_golf17_mp");
  level.var_4899f99be47a6f4c = getDvar(@ "scr_infect_lethalinfect", "equip_throwing_knife");
  level.infectedtactical = getDvar(@ "scr_infect_tacticalinfect", "equip_tac_insert");
  level.var_32739343654a9fa1 = getDvar(@ "scr_infect_superinfect", "super_deadsilence");
  level.var_ba71a37eee037445 = getDvar(@ "hash_bfad61c7edf9ba5b", "none");
  level.infectExtraTimePerKill = dvars::dvarfloatvalue("infectExtraTimePerKill", 30, 0, 60);
  level.survivorAliveScore = dvars::dvarintvalue("survivorAliveScore", 25, 0, 100);
  level.survivorScoreTime = dvars::dvarfloatvalue("survivorScoreTime", 30, 0, 60);
  level.survivorScorePerTick = dvars::dvarintvalue("survivorScorePerTick", 50, 0, 100);
  level.infectStreakBonus = dvars::dvarintvalue("infectStreakBonus", 50, 0, 100);
  level.enableInfectedTracker = dvars::dvarintvalue("enableInfectedTracker", 0, 0, 1);
  level.enableping = dvars::dvarintvalue("enablePing", 0, 0, 1);
  level.giveTKOnTISpawn = dvars::dvarintvalue("giveTKOnTISpawn", 0, 0, 1);
  level.var_c1bf7c3eae8ec624 = getdvarint(@ "scr_infect_infectbonusscore", 150);
  level.var_6e2ce081118be337 = getdvarint(@ "hash_3cf02ba1288e7934", 0);
  level.var_4eba8e13ed1ddec1 = getdvarint(@ "hash_21521abc03c44042", 0);
  level.var_97836b1ed9f70149 = getdvarint(@ "hash_79432649c9607465", 20);
  level.var_7e7e3ab67614fdb6 = getdvarint(@ "hash_e72561acfdea085a", 3);
  level.var_ce114035f4529cfa = getdvarint(@ "hash_b577c0842850bf7e", 24);
  level.var_35c64b9e1c2b3798 = getdvarint(@ "hash_2748c18c28569b64", 1);
  level.var_a4df78e351b0f34a = [];
  var_a4df78e351b0f34a = getDvar(@ "scr_infect_survivorstreakoverride", "");

  if(var_a4df78e351b0f34a != "") {
    level.var_a4df78e351b0f34a = strtok(var_a4df78e351b0f34a, ",");
  }

  mapname = game_utility::getmapname();

  if(issubstr(mapname, "mp_m_") && mapname != "mp_m_speed") {
    level.var_bd856ae89ded6c3b = fixupsupersandtacticalsforgunfightmaps(0, 0);
    level.var_4d665d01ddbbff23 = fixupsupersandtacticalsforgunfightmaps(0, 1);
    level.var_32739343654a9fa1 = fixupsupersandtacticalsforgunfightmaps(1, 0);
    level.var_ba71a37eee037445 = fixupsupersandtacticalsforgunfightmaps(1, 1);
  }

  if(level.var_bd856ae89ded6c3b == level.var_4d665d01ddbbff23) {
    level.var_4d665d01ddbbff23 = "none";
  } else if(level.var_bd856ae89ded6c3b == "none" && level.var_4d665d01ddbbff23 != "none") {
    level.var_bd856ae89ded6c3b = level.var_4d665d01ddbbff23;
    level.var_4d665d01ddbbff23 = "none";
  }

  if(level.var_32739343654a9fa1 == level.var_ba71a37eee037445) {
    level.var_ba71a37eee037445 = "none";
    return;
  }

  if(level.var_32739343654a9fa1 == "none" && level.var_ba71a37eee037445 != "none") {
    level.var_32739343654a9fa1 = level.var_ba71a37eee037445;
    level.var_ba71a37eee037445 = "none";
  }
}

function function_4b05b50c19e5c81e() {
  if(isDefined(level.gametypebundle.infectedpbgpostfxbundle)) {
    pbgpostfxbundlekill(#"all", level.gametypebundle.infectedpbgpostfxbundle);
  }

  waitframe();

  if(isDefined(level.gametypebundle.survivorpbgpostfxbundle)) {
    pbgpostfxbundlestart(#"all", level.gametypebundle.survivorpbgpostfxbundle);
  }
}

function ongameended(winner) {
  if(isDefined(level.gametypebundle.powerup_list) && isDefined(level.sharedfuncs[#"powerups"][#"hash_aeb891e72a415957"])) {
    foreach(player in level.players) {
      player utility::callsharedfunc(#"powerups", #"hash_aeb891e72a415957");
    }
  }

  foreach(player in teams::getteamdata("axis", "players")) {
    player thread function_ee3cb25d978080f8();
  }

  level thread function_4b05b50c19e5c81e();
  function_d668b7424493c625();
  return false;
}

function function_d668b7424493c625() {
  if(!isDefined(level.var_43fdf3329a92c06c)) {
    level.var_43fdf3329a92c06c = {};
  }

  if(!isDefined(level.var_43fdf3329a92c06c.var_51fe5850b33d62b4)) {
    level.var_43fdf3329a92c06c.var_51fe5850b33d62b4 = [];
  }

  game_type = game_utility::getgametype() ?? "";
  map_name = game_utility::getmapname() ?? "";
  playlist_id = getplaylistid() ?? 0;
  playlist_name = getplaylistname() ?? "";
  time = matchdata::gettimefrommatchstart(gettime());
  time = int(clamp(time, 0, 2147483647));
  var_e02dffc3fde19f8 = teams::getteamdata("axis", "players");
  kills = 0;
  deaths = 0;

  foreach(player in var_e02dffc3fde19f8) {
    kills += player.pers["kills"] ?? 0;
    deaths += player.pers["deaths"] ?? 0;
  }

  deaths = max(deaths, 1);
  var_dd9467ceee66951d = kills / deaths;
  dlog_recordevent("dlog_event_infect_match_end", ["game_type", game_type, "map_name", map_name, "playlist_id", playlist_id, "playlist_name", playlist_name, "matchtime_ms", time, "total_infected_killed", level.var_43fdf3329a92c06c.var_1d9c2a454567cd37 ?? 0, "total_fix_up_dropped", level.var_43fdf3329a92c06c.var_51fe5850b33d62b4["fix_up"] ?? 0, "total_maxammo_dropped", level.var_43fdf3329a92c06c.var_51fe5850b33d62b4["full_ammo"] ?? 0, "total_fullpower_dropped", level.var_43fdf3329a92c06c.var_51fe5850b33d62b4["full_power"] ?? 0, "total_instakill_dropped", level.var_43fdf3329a92c06c.var_51fe5850b33d62b4["insta_kill"] ?? 0, "infected_k_d", var_dd9467ceee66951d ?? 0]);
}

function function_660652a095953ef7(v_origin) {
  return true;
}

function function_fd8c7d5bca6b5400() {
  for(i = 0; i < level.allweapons.size; i++) {
    weaponname = level.allweapons[i];

    if(weaponname == "none") {
      continue;
    }

    if(getsubstr(weaponname, weaponname.size - 3) != "_mp") {
      level.allweapons[i] += "_mp";
    }
  }
}

function getrandomweapon() {
  if(isDefined(level.gametypebundle.var_4c97c92db2cf655a)) {
    return utility::array_random(level.gametypebundle.var_7e0699c7fe2f3355);
  }
}

function function_5a85540822dd168a() {
  classtables = [];
  classtables[#"infected"] = [];
  classtables[#"survivor"] = [];
  classtables[#"hash_ac6663420a5cc558"] = [];
  var_51b719d5f13179ff = level.gametypebundle.var_14a374941dd4696c;

  foreach(loadoutentry in var_51b719d5f13179ff) {
    if(!isDefined(loadoutentry.bundle)) {
      continue;
    }

    classtablebundle = getscriptbundle(loadoutentry.bundle);
    assert(isDefined(classtablebundle), "<dev string:x24>");
    classtables[loadoutentry.weapon_type][classtables[loadoutentry.weapon_type].size] = classtablebundle;
  }

  return classtables;
}

function function_cc40307425c48140() {
  waitframe();

  if(level.gametypebundle.var_8ae861913d1c7284) {
    function_9b3ffd0cd7cace4b();
    return;
  }

  if(level.var_62f5eb7a4b517079) {
    switch (level.var_82dd64620fa023be) {
      case #"hash_68a11d587d71608f":
        level.arenaloadouts = 10;
        break;
      case #"hash_173baf947ad402b":
        level.arenaloadouts = 7;
        break;
      case #"hash_daf5a16da560ec6d":
        level.arenaloadouts = 9;
        break;
      case #"hash_fe5820862a460ef4":
        level.arenaloadouts = 8;
        break;
      case #"hash_5d48fa913e5b8a2f":
        level.arenaloadouts = 11;
        break;
      default:
        level.arenaloadouts = 7;
        break;
    }

    game["arenaRandomLoadout"] = utility::callsharedfunc(#"arena", #"hash_3c2ca61cdb958434");
    level.var_82dd64620fa023be = game["arenaRandomLoadout"][0]["loadoutPrimary"];

    if(game["arenaRandomLoadout"][0]["loadoutSecondary"] != "none") {
      level.var_d794e179f1f186a2 = game["arenaRandomLoadout"][0]["loadoutSecondary"];
    }

    level.var_3e5b4ee8477ce33c = game["arenaRandomLoadout"][0]["loadoutPrimary"];

    if(game["arenaRandomLoadout"][0]["loadoutSecondary"] != "none") {
      level.var_5addd32ac549934c = game["arenaRandomLoadout"][0]["loadoutSecondary"];
    }
  }

  level.allweapons = [];
  level.allweapons[level.allweapons.size] = level.var_82dd64620fa023be;
  level.allweapons[level.allweapons.size] = level.var_d794e179f1f186a2;
  level.allweapons[level.allweapons.size] = level.var_872c7d27d6c3a078;
  level.allweapons[level.allweapons.size] = level.var_b79652e791e36850;
  level.allweapons[level.allweapons.size] = level.var_3e5b4ee8477ce33c;
  level.allweapons[level.allweapons.size] = level.var_5addd32ac549934c;
  level.allweapons = arrayremoveduplicates(level.allweapons);
  function_fd8c7d5bca6b5400();

  foreach(weapon in level.allweapons) {
    if(weapon != "none") {
      rootname = weapon::getweaponrootname(weapon);
      var_ab188fd49ed41b9a = [];

      if(level.var_62f5eb7a4b517079) {
        if(weapon == level.allweapons[0] || weapon == level.allweapons[4]) {
          for(i = 1; i < 6; i++) {
            concat = i;

            if(i == 1) {
              concat = "";
            }

            attachment = game["arenaRandomLoadout"][0]["loadoutPrimaryAttachment" + concat];

            if(attachment != "none") {
              var_ab188fd49ed41b9a[var_ab188fd49ed41b9a.size] = attachment;
            }
          }
        }

        if(weapon == level.allweapons[1] || weapon == level.allweapons[5]) {
          for(i = 1; i < 6; i++) {
            concat = i;

            if(i == 1) {
              concat = "";
            }

            attachment = game["arenaRandomLoadout"][0]["loadoutSecondaryAttachment" + concat];

            if(attachment != "none") {
              var_ab188fd49ed41b9a[var_ab188fd49ed41b9a.size] = attachment;
            }
          }
        }
      }

      if(level.var_1066ae35d4e6be17) {
        game["arenaRandomLoadout"][0]["loadoutPrimaryAttachment"] = function_e43b18ca22623f66();
      }

      camoindex = "camo_none";
      reticleindex = "none";
      newweaponobject = weapon::buildweapon(rootname, var_ab188fd49ed41b9a, camoindex, reticleindex);
      newweapon = getcompleteweaponname(newweaponobject);
    }
  }

  level thread setspecialloadouts();
}

function function_e43b18ca22623f66() {
  weapon = game["arenaRandomLoadout"][0]["loadoutPrimary"] + "_mp";
  weapon_class = weaponclass(weapon);
  level.weapon_class = weapon_class;
  attachment = game["arenaRandomLoadout"][0]["loadoutPrimaryAttachment"];

  switch (weapon_class) {
    case #"hash_8cdaf2e4ecfe5b51":
    case #"hash_900cb96c552c5e8e":
    case #"hash_fa24dff6bd60a12d":
      var_42c348892189299b = randomintrange(0, 3);

      if(var_42c348892189299b == 0) {
        attachment = "thermal";
      } else if(var_42c348892189299b == 0) {
        attachment = "thermal2";
      } else {
        attachment = "hybrid3";
      }

      break;
    case #"hash_6191aaef9f922f96":
      var_42c348892189299b = randomintrange(0, 3);

      if(var_42c348892189299b == 0) {
        attachment = "thermal";
      } else if(var_42c348892189299b == 0) {
        attachment = "thermal2";
      } else {
        attachment = "thermalvz";
      }

      break;
    case #"hash_690c0d6a821b42e":
      attachment = "thermal";
    case #"hash_61e969dacaaf9881":
      break;
    case #"hash_719417cb1de832b6":
      break;
    default:
      break;
  }

  return attachment;
}

function function_f9f119d27de24530(weaponname) {
  if(issubstr(weaponname, "mpr")) {
    weaponname = script::strip_suffix(weaponname, "_mpr");
  } else if(issubstr(weaponname, "mpl")) {
    weaponname = script::strip_suffix(weaponname, "_mpl");
  } else {
    weaponname = script::strip_suffix(weaponname, "_mp");
  }

  return weaponname;
}

function fixupsupersandtacticalsforgunfightmaps(infected, var_7ae416210e6d573d) {
  if(var_7ae416210e6d573d) {
    super = infected ? level.var_ba71a37eee037445 : level.var_4d665d01ddbbff23;
  } else {
    super = infected ? level.var_32739343654a9fa1 : level.var_bd856ae89ded6c3b;
  }

  switch (super) {
    case #"hash_699e6c3e460adde4":
    case #"hash_7266a252f51150e9":
    case #"hash_ac520bae8aaba66b":
      super = "super_ammo_drop";
      break;
    case #"hash_16577b244953e989":
      if(infected && level.infectedtactical == "equip_tac_insert") {
        level.infectedtactical = "none";
      } else if(level.var_be4d30947d9f249d == "equip_tac_insert") {
        level.var_be4d30947d9f249d = "none";
      }

      break;
    case #"hash_b17ed5514d85b71b":
      if(infected && level.infectedtactical == "equip_trophy") {
        level.infectedtactical = "none";
      } else if(level.var_be4d30947d9f249d == "equip_trophy") {
        level.var_be4d30947d9f249d = "none";
      }

      break;
  }

  return super;
}

function onplayerconnect(player) {
  player.var_5c4e691fcb41ebb6 = 1;
  player.var_ee109d7f38871441 = 1;
  player.var_310c7cabd9bed4ee = 0;
  player.var_d877dec17c6c24e2 = 0;

  if(!flags::gameflag("prematch_done") || level.var_a6199add4bc98527) {
    player.var_d877dec17c6c24e2 = 1;
  }

  player class::function_e84a99f0f4904c66();
  player loadweaponsforplayer(level.allweapons, 1);

  if(flags::gameflag("prematch_done")) {
    player.var_ee109d7f38871441 = 0;

    if(level.infect_chosefirstinfected) {
      player.var_310c7cabd9bed4ee = 1;
    }
  }

  if(arraycontains(level.var_c0691512e6403dce, player)) {
    player.var_310c7cabd9bed4ee = 1;
  }

  player function_7e327065c667c609();
  player thread function_9f307a008c15e68b();

  if(level.isgroundwarinfected && level.var_f49e119ce25800d3) {
    player thread function_6e55f905329a7231();
  }
}

function function_7e327065c667c609() {
  if(isDefined(self.var_cc2577e030f91c82)) {
    self.pers["gamemodeLoadout"] = level.var_1fe7e9a776485a9d["axis_initial"];
    return;
  }

  if(self.var_310c7cabd9bed4ee) {
    self.pers["gamemodeLoadout"] = level.var_1fe7e9a776485a9d["axis"];
    return;
  }

  function_9efe0a0a4a484d88();
}

function function_9efe0a0a4a484d88() {
  var_10ffd8fcb285600 = level.var_1fe7e9a776485a9d["allies"];

  if(level.gametypebundle.var_7edf0d63e82bf925) {
    var_10ffd8fcb285600 = utility::array_random(level.var_1fe7e9a776485a9d["allies"]);
  } else if(isDefined(level.var_1fe7e9a776485a9d["allies"][0])) {
    var_10ffd8fcb285600 = level.var_1fe7e9a776485a9d["allies"][0];
  }

  self.pers["gamemodeLoadout"] = var_10ffd8fcb285600;
}

function function_8b05b9a52157ee9a() {
  level endon(#"game_ended");

  while(true) {
    wait level.survivorScoreTime;

    foreach(player in level.players) {
      if(player.team == "allies") {
        player thread points::doscoreevent(#"survivor", undefined, level.survivorScorePerTick);
      }
    }
  }
}

function initspawns() {
  spawnlogic::setactivespawnlogic(#"default");
  spawnlogic::function_6dbabb72223a4bca();
  spawnkey = spawnlogic::function_d5c160a4110b573e();
  level.var_96d0868b3b64b0a1 = spawnlogic::function_5cf82e30c52a895d(spawnkey);

  if(level.var_96d0868b3b64b0a1) {
    spawnlogic::function_3cdbb94b81729d5f(spawnkey);
  } else if(game_utility::islargemap()) {
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_attackers", "mp_gw_spawn_allies_start", game["attackers"]);
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_defenders", "mp_gw_spawn_axis_start", game["defenders"]);
    spawnlogic::function_17e08e497a9b4136(#"primary", #"primary", "mp_tdm_spawn");
    spawnlogic::function_17e08e497a9b4136(#"fallback", #"fallback", "mp_tdm_spawn_secondary", 1);
  } else {
    spawnlogic::function_17e08e497a9b4136(#"primary", #"primary", "mp_tdm_spawn");
    spawnlogic::function_17e08e497a9b4136(#"fallback", #"fallback", "mp_tdm_spawn_secondary", 1);
  }

  spawnlogic::finalizemap();
}

function getspawnpoint() {
  if(isPlayer(self) && self.var_5c4e691fcb41ebb6) {
    self.var_5c4e691fcb41ebb6 = 0;
    class::function_e84a99f0f4904c66();
    var_34ffaf6178703fe4 = "allies";

    if(self.var_310c7cabd9bed4ee) {
      var_34ffaf6178703fe4 = "axis";
    }

    menus::addtoteam(var_34ffaf6178703fe4);
    thread monitordisconnect();
  }

  if(level.ingraceperiod) {
    spawnpoint = spawnlogic::function_ae052a703385152c(self);
  } else {
    spawnpoint = spawnlogic::function_3f9d5fcfb93d4190(self);
  }

  return spawnpoint;
}

function onspawnplayer(revivespawn) {
  self.teamchangedthisframe = undefined;
  self.var_de1914cca667a4bb = self.origin;
  self.var_be728e02e8972075 = 0;

  if(self.pers["team"] == "axis") {
    if(!isDefined(level.gametypebundle.var_ced21cc5bcb72482)) {
      battlechatter_mp::disablebattlechatter(self);
    }

    if(level.isgroundwarinfected) {
      self.var_48fe61030a581373 = 1;
    }

    if(level.var_6f64855f4e897aed) {
      self skydive_cutparachuteon();
    } else {
      self skydive_cutparachuteoff();
    }
  }

  function_703efd797e085ac1();

  if(!level.var_2cf4e7124934cf50) {
    level.var_2cf4e7124934cf50 = 1;
    level thread function_c6b5d9dde367a2f3();
  }

  if(!flags::gameflag("prematch_done") || level.var_a6199add4bc98527) {
    self.var_d877dec17c6c24e2 = 0;
  }

  if(self.var_310c7cabd9bed4ee) {
    if(!level.var_5018dba5f0828abf) {
      level notify(#"infect_stopcountdown");
      level.infect_chosefirstinfected = 1;
      level.var_5018dba5f0828abf = 1;

      foreach(player in level.players) {
        if(isDefined(player.var_587542ea79e37991)) {
          player.var_587542ea79e37991 = undefined;
        }
      }
    }

    foreach(player in level.players) {
      if(isDefined(player.var_cc2577e030f91c82)) {
        player thread function_82ca004678f63f44();
      }
    }

    if(level.var_9d11bb38ac606962["axis"] == 1) {
      self.var_cc2577e030f91c82 = 1;
    }

    function_ca1679d8ef3214ef(1);
  }

  thread onspawnfinished();
  thread updatematchstatushintonspawn();
  level notify(#"spawned_player");
}

function function_bae757b92b999235(grenadedata) {
  if(self.pers["team"] == "axis") {
    return;
  }

  if(!isDefined(self.var_cd2bd63d770231b5)) {
    self.var_cd2bd63d770231b5 = [];
  }

  self.var_cd2bd63d770231b5 = function_5713d46873b29625(self.var_cd2bd63d770231b5);
  self.var_cd2bd63d770231b5 = arraycombineunique(self.var_cd2bd63d770231b5, [grenadedata.grenade]);
}

function function_3dffa79132b96a46() {
  playerweapons = self getweaponslistprimaries();
  playercurrentweapon = self getcurrentprimaryweapon();

  if(playerweapons.size > 1) {
    if(weapon_utility::isknifeonly(playercurrentweapon)) {
      foreach(weapon in playerweapons) {
        if(weapon != playercurrentweapon) {
          self setspawnweapon(weapon);
        }
      }
    }
  }
}

function function_27b4dc27d084e227(team) {
  var_27b4dc27d084e227 = 1;

  if(isDefined(self.var_cc2577e030f91c82)) {
    if(game_utility_mp::isusingdefaultclass(team, 1)) {
      var_27b4dc27d084e227 = 0;
    }
  } else if(game_utility_mp::isusingdefaultclass(team, 0)) {
    var_27b4dc27d084e227 = 0;
  }

  return var_27b4dc27d084e227;
}

function onspawnfinished() {
  self endon(#"death_or_disconnect");
  self waittill(#"giveloadout");

  if(self.var_d877dec17c6c24e2) {
    self.var_d877dec17c6c24e2 = 0;
    self.var_a8959471cd594ae4 = 1;
    wait 0.1;
    self suicide();
  }

  self.last_infected_class = self.infected_class;

  if(self.pers["team"] == "allies") {
    if(level.enableping) {
      perk::giveperk("specialty_boom");
    }

    if(level.isgroundwarinfected) {
      thread function_ae112a9e60f73c5a();
    }

    function_3dffa79132b96a46();

    if(level.var_1066ae35d4e6be17 && !level.var_1d746722ec33305b && !isbot(self)) {
      thread nvgWatcher();
    }

    if(isDefined(level.gametypebundle.survivorpbgpostfxbundle)) {
      pbgpostfxbundlestart(self, level.gametypebundle.survivorpbgpostfxbundle);
    }

    self.var_4c85e0abc60e914a = 0;
  } else if(self.pers["team"] == "axis") {
    if(level.var_6f64855f4e897aed) {
      self skydive_cutparachuteon();
    } else {
      self.var_48fe61030a581373 = 1;
      self skydive_cutparachuteoff();
    }

    if(level.enableping) {
      perk::giveperk("specialty_boom");
    }

    if(level.gametypebundle.infectedmaxhealth) {
      function_26e6c7f95861d7d7(level.gametypebundle.infectedmaxhealth, 1);
    }

    self.allowfriendlyfire = level.gametypebundle.var_f8a25ff843aed0e;

    if(level.gametypebundle.var_95af438b170b17d0.spawnchance > 0 && !self.var_94b5dbf11cafc171 && !self.var_cc2577e030f91c82) {
      roll = randomfloatrange(0, 1);
      var_2fa4e13353ea45c0 = roll < level.gametypebundle.var_95af438b170b17d0.spawnchance;

      if(getdvarint(@ "hash_7e6e4fb12e97f612", 0)) {
        var_2fa4e13353ea45c0 = 1;
      }

      if(var_2fa4e13353ea45c0) {
        if(isDefined(level.sharedfuncs[#"hash_324313b377c09f26"][#"setSpecialProperties"])) {
          utility::callsharedfunc(#"hash_324313b377c09f26", #"setSpecialProperties");
        }

        if(dialog_utility::function_51c8a1c4bba55ed2("infect_special_spawned", "allies")) {
          dialog::statusdialog("infect_special_spawned", "allies", "survivorWarning", undefined, undefined, 10000);
        }
      }
    } else if(self.var_cc2577e030f91c82 && level.gametypebundle.var_95af438b170b17d0 && isDefined(level.sharedfuncs[#"hash_324313b377c09f26"][#"setSpecialProperties"])) {
      utility::callsharedfunc(#"hash_324313b377c09f26", #"setSpecialProperties");
      waitframe();
    }

    self.var_4c85e0abc60e914a = level.gametypebundle.var_b0388bdf8e7c8546;

    if(!self.var_94b5dbf11cafc171) {
      if(level.gametypebundle.var_c1becf8091cb0499) {
        self setscriptablepartstate(#"infected_vfx", #"super_fx_on");
      }

      if(isDefined(level.gametypebundle.infectedpbgpostfxbundle)) {
        pbgpostfxbundlestart(self, level.gametypebundle.infectedpbgpostfxbundle);
      }
    }

    var_6cb76273b04e3aba = self.var_2e83c20b5dc7c13b ?? 1.05;

    if(!level.isgroundwarinfected) {
      var_4f5cd0a8797b75d2 = int(floor(level.var_9d11bb38ac606962["axis"] / 3));
      var_4f5cd0a8797b75d2 *= 0.01;
      var_6cb76273b04e3aba = max(1, var_6cb76273b04e3aba - var_4f5cd0a8797b75d2);
    }

    self.overrideweaponspeed_speedscale = var_6cb76273b04e3aba;
    thread function_5ab737dd1bff637b();

    if(level.infectedtactical == "equip_tac_insert" && !self.var_cc2577e030f91c82) {
      if(level.giveTKOnTISpawn || !level.giveTKOnTISpawn && !self.ti_spawn) {
        equipment_mp::giveequipment(level.var_4899f99be47a6f4c, "primary");
      } else {
        equipment_mp::decrementequipmentammo(level.var_4899f99be47a6f4c, 1);
      }
    }

    if(level.infectedtactical != "equip_tac_insert" || level.infectedtactical == "none") {
      equipment_mp::giveequipment(level.infectedtactical, "secondary");
    } else {
      perk::giveperk("specialty_tacticalinsertion");
    }

    thread function_ee3cb25d978080f8();

    if(level.gametypebundle.var_981033e04d37200c) {
      self setcamerathirdperson(1);
    }

    if(isDefined(level.gametypebundle.powerup_list) && isDefined(level.sharedfuncs[#"powerups"][#"hash_a25fdc7ee24539fb"])) {
      root = utility::callsharedfunc(#"powerups", #"hash_a25fdc7ee24539fb");

      foreach(powerup in root.active_powerups) {
        powerup function_dd8378dbd3013c27(self);
        waitframe();
      }
    }

    if(level.gametypebundle.var_3a0e5ccce3e62fbd) {
      function_e32d5d848857d200(self.loadoutprimary, self.loadoutsecondary);
    }

    self function_3181733c19782bcc(0);
  }

  if(level.gametypebundle.var_ad057d62cc415f5b || level.gametypebundle.var_644b9fb84285876 || level.gametypebundle.var_d8d63dca1fcb80db) {
    function_185dd9d840c22988();
  }

  if(self.movedtoinfected) {
    if(!level.isgroundwarinfected || level.isgroundwarinfected && level.mapname == "mp_aniyah") {
      self.movedtoinfected = undefined;
    }

    thread supers_mp::givesuperpoints(350, undefined, 1);
    dialog::leaderdialogonplayer(#"infected");
  }

  if(!level.gametypebundle.var_8598807754a1d1d3) {
    rootname = weapon::getweaponrootname(self.loadoutprimary);

    if(rootname != "iw9_me_knife") {
      self giveweapon(level.defaultknifestab);
      self assignweaponmeleeslot(level.defaultknifestab);

      if(self.loadoutsecondary == "iw9_me_knife_mp") {
        inventory_utility::takeweaponwhensafe("iw9_me_knife_mp");
        self giveweapon("iw9_me_knife_mp");
      }
    }
  }

  if(self.faux_spawn_infected) {
    if(isDefined(supers_mp::getcurrentsuper()) && supers_mp::getcurrentsuperref() == "super_deadsilence") {
      thread function_757bd721c45e566f();
    }
  }

  self.faux_spawn_infected = undefined;

  if(self.isparachutespawning) {
    waitframe();
    self.isparachutespawning = undefined;
    thread parachute::startfreefall(level.var_da12a3c2d9ba0ce2, 0, undefined, undefined, 1);
  }

  if(level.var_6e2ce081118be337 > 0) {
    thread supers_mp::givesuperpoints(level.var_6e2ce081118be337, undefined, 1);
  }

  thread function_e00997a36d605667();
}

function function_d86d634b2129d342() {
  currentsuper = supers_mp::getcurrentsuper(#"default");
  var_b1914c0014747fb8 = supers_mp::getsuperpointsneeded(currentsuper);
  thread supers_mp::givesuperpoints(var_b1914c0014747fb8, undefined, 1);
}

function function_6ed4bb386145f46(params) {
  attacker = params.eattacker;

  if(!isDefined(attacker)) {
    return;
  }

  var_9bc09bc79f28a18e = 1;

  if(level.gametypebundle.var_92a68a8dcbe7314c && attacker.team == "axis") {
    var_9bc09bc79f28a18e = 0;
    attacker.var_a19349c578e7b61 = attacker.var_a19349c578e7b61 ?? 0;

    if(attacker.var_a19349c578e7b61 < level.gametypebundle.var_92a68a8dcbe7314c) {
      var_9bc09bc79f28a18e = 1;
    }

    attacker.var_a19349c578e7b61++;
  }

  if(var_9bc09bc79f28a18e) {
    attacker thread points::doscoreevent(level.gametypebundle.var_991982d965bdf89d);
  }
}

function function_f3e5f008e97aa938(victim) {
  if(victim.team == "allies") {
    return true;
  }

  return false;
}

function function_9235f31157cec5bc(pickupplayer, var_80666b216a7f972) {
  isinfected = arraycontains(level.var_c0691512e6403dce, pickupplayer);

  if(var_80666b216a7f972.var_ea83f93d1d359224 && isinfected) {
    return 0;
  }

  return isinfected;
}

function function_115e178ce87d08b1(var_d4f688fae868f147) {
  level thread function_cdb3a9727d697caf(var_d4f688fae868f147);
}

function function_cdb3a9727d697caf(var_d4f688fae868f147) {
  waitframe();
  var_bde93b870aa42ced = level.var_c0691512e6403dce;

  if(isDefined(level.sharedfuncs[#"powerups"][#"hash_a25fdc7ee24539fb"])) {
    root = utility::callsharedfunc(#"powerups", #"hash_a25fdc7ee24539fb");
    var_7e6429656ae89659 = root.powerups[var_d4f688fae868f147.str_powerup];

    if(var_7e6429656ae89659.var_ea83f93d1d359224) {
      var_bde93b870aa42ced = teams::getteamdata("allies", "players");
    }
  }

  foreach(player in var_bde93b870aa42ced) {
    if(isDefined(player) && isDefined(var_d4f688fae868f147)) {
      var_d4f688fae868f147 function_dd8378dbd3013c27(player);
      waitframe();
    }
  }
}

function function_dd8378dbd3013c27(player) {
  self hidefromplayer(player);

  if(isDefined(self.mesh_mdl)) {
    self.mesh_mdl hidefromplayer(player);
  }

  if(isDefined(self.n_powerup_fx)) {
    stopfxontagforclients(self.n_powerup_fx, self, "tag_origin", player);
  }
}

function function_e00997a36d605667() {
  self endon(#"death_or_disconnect");
  wait 0.2;

  if(self.operatorcustomization.gender == "female") {
    self setclientgender("female");
    return;
  }

  self setclientgender("");
}

function function_ae112a9e60f73c5a() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  flags::gameflagwait("prematch_done");

  if(!isDefined(level.var_a6199add4bc98527) || level.var_a6199add4bc98527) {
    level waittill(#"hash_10bce3ea93692ce3");
  }

  thread supers_mp::givesuperpoints(200, undefined, 1);
}

function function_e32d5d848857d200(primary, secondary) {
  if(primary != weapon::getweaponrootname(level.defaultfist) || secondary != weapon::getweaponrootname(level.defaultfist)) {
    if(primary == "none" && secondary == "none") {
      return;
    }

    inventory_utility::takeweaponwhensafe(level.defaultfist);
  }
}

function function_185dd9d840c22988() {
  if(self.pers["team"] == "allies") {
    extraperks = level.gametypebundle.var_ad057d62cc415f5b;
  } else {
    extraperks = level.gametypebundle.var_644b9fb84285876;

    if(self.var_cc2577e030f91c82 && !level.gametypebundle.var_eedb2f4cad2abe34) {
      var_b2704c491606a630 = level.gametypebundle.var_d8d63dca1fcb80db;
      extraperks = arraycombine(extraperks, var_b2704c491606a630);
    }
  }

  foreach(perk in extraperks) {
    if(isDefined(perk)) {
      perk::giveperk(perk.extraperk);
    }
  }
}

function function_31725f5036584fd2() {
  menus::addtoteam("axis");

  if(isDefined(level.gametypebundle.var_ced21cc5bcb72482)) {
    battlechatter_mp::function_1faea47bf380fcff(level.gametypebundle.var_ced21cc5bcb72482);
  }

  if(!self.var_88bb12e9468ce4fc) {
    self.var_88bb12e9468ce4fc = 1;
    namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hash_a90f1482e08eda16", teams::getteamdata("axis", "players"));
  }

  if(!isDefined(self.var_cd2bd63d770231b5)) {
    self.var_cd2bd63d770231b5 = [];
  }

  foreach(var_dea24aa44354139a in self.var_cd2bd63d770231b5) {
    if(isDefined(var_dea24aa44354139a)) {
      var_dea24aa44354139a delete();
    }
  }

  self.var_cd2bd63d770231b5 = function_5713d46873b29625(self.var_cd2bd63d770231b5);
  hud_message::showsplash("infected");
}

function function_93ab72f2ed0af45d() {
  if(self.var_cc2577e030f91c82) {
    return false;
  }

  return true;
}

function function_26e6c7f95861d7d7(newmaxhealth, var_8d6017cd69685ec9) {
  if(self.health >= newmaxhealth) {
    self.health = newmaxhealth;
  }

  self.maxhealth = newmaxhealth;

  if(var_8d6017cd69685ec9) {
    self.health = newmaxhealth;
  }
}

function function_ee3cb25d978080f8() {
  if(isDefined(level.gametypebundle.var_ed4ee37d8e5d6445) && isDefined(level.gametypebundle.var_48be32eeff875d04)) {
    operatorref = operator::isfemale() ? level.gametypebundle.var_ed4ee37d8e5d6445 : level.gametypebundle.var_48be32eeff875d04;
    operatorbundle = getoperatorscriptbundle(operatorref);
    skinindex = operator::isfemale() ? level.gametypebundle.var_29ed4b11caaefa1 : level.gametypebundle.var_97e6299c1523b262;
    var_16b1d09e3f9d5e94 = isDefined(skinindex) && isDefined(operatorbundle.skins[skinindex].skin);
    var_2106ff72782c3841 = var_16b1d09e3f9d5e94 ? operatorbundle.skins[skinindex].skin : operatorbundle.defaultskin;
    operator::createoperatorcustomization(operatorref, var_2106ff72782c3841);
  }
}

function function_5ab737dd1bff637b() {
  if(isDefined(self.var_cc2577e030f91c82)) {
    if(!self.var_778c007919fdcc97) {
      namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hash_7271a2a5f163e289", level.players);
      thread rank::scoreeventpopup(#"first_infected");
      self.var_778c007919fdcc97 = 1;
    }

    return;
  }

  if(isDefined(self.var_6bc98861788ebd64)) {
    self.var_6bc98861788ebd64 = undefined;

    if(isDefined(self.var_ee39a322fd813385)) {
      self.var_ee39a322fd813385 = undefined;
      thread points::doscoreevent(#"first_infected");
    }

    return;
  }

  if(!self.var_778c007919fdcc97) {
    thread rank::scoreeventpopup(#"got_infected");
    self.var_778c007919fdcc97 = 1;
  }
}

function function_c6b5d9dde367a2f3() {
  level endon(#"game_ended");
  level endon(#"infect_stopcountdown");
  level endon(#"force_end");
  level.var_5018dba5f0828abf = 0;
  flags::gameflagwait("prematch_done");
  wait level.gametypebundle.var_646829ef0234c942 ?? 0;
  level.var_a6199add4bc98527 = 1;
  musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_c8dca22fcbb35087");
  hostmigration::waitlongdurationwithhostmigrationpause(1);

  if(!level.gametypebundle.var_1452b6c0208a13cc) {
    setomnvar("ui_match_start_text", "first_infected_in");
  }

  counttime = 15;

  counttime = getdvarint(@ "hash_9e3fc499001686d8", 15);

  var_97319638b1aceea6 = level.gametypebundle.var_1452b6c0208a13cc ? "ui_infect_start_countdown" : "ui_match_start_countdown";
  var_9e0a434b4fd59003 = gettime() + counttime * 1000;
  setomnvar(o "ui_infect_start_countdown_endtime", var_9e0a434b4fd59003);

  while(counttime > 0 && !level.gameended) {
    foreach(p in level.players) {
      p setclientomnvar(var_97319638b1aceea6, counttime);
    }

    counttime--;
    hostmigration::waitlongdurationwithhostmigrationpause(1);
  }

  setomnvar(o "ui_infect_start_countdown_endtime", 0);
  setomnvar("ui_match_start_text", "match_starting_in");

  foreach(p in level.players) {
    p setclientomnvar(var_97319638b1aceea6, 0);
  }

  level.var_a6199add4bc98527 = 0;
  level notify(#"hash_10bce3ea93692ce3");
  var_2c59ed2a2caf6a81 = [];

  foreach(player in level.players) {
    if(game_utility_mp::matchmakinggame() && level.players.size > 1 && player ishost()) {
      continue;
    }

    if(player.team == "spectator") {
      continue;
    }

    if(!player.hasspawned) {
      continue;
    }

    if(player.pers["firstInfected"] >= 1) {
      continue;
    }

    if(player == level.player && level.players.size > 1 && getdvarint(@ "hash_3f727adfddd97073", 0)) {
      continue;
    }

    var_2c59ed2a2caf6a81[var_2c59ed2a2caf6a81.size] = player;
  }

  if(getdvarint(@ "hash_c1f08d488a289c6b", 0) == 1) {
    var_2c59ed2a2caf6a81 = [];
    var_2c59ed2a2caf6a81[var_2c59ed2a2caf6a81.size] = level.players[0];
  } else if(getdvarint(@ "hash_e5c19264131c5355", 0) == 1) {
    var_2c59ed2a2caf6a81 = arrayremove(var_2c59ed2a2caf6a81, level.players[0]);
  }

  if(var_2c59ed2a2caf6a81.size <= 0) {
    if(level.players.size <= level.var_291b2797554d69c3 && level.players.size > 1) {
      var_2c59ed2a2caf6a81 = level.players;
    } else {
      level thread gamelogic_mp::endgame("allies", game["end_reason"]["mp_faction_eliminated"]);
      return;
    }
  }

  level.var_538acbf0c5f17363 = 0;

  if(var_2c59ed2a2caf6a81.size <= level.numInitialInfected && var_2c59ed2a2caf6a81.size > 1) {
    level.numInitialInfected = var_2c59ed2a2caf6a81.size - 1;
  }

  var_c4f654606e2f55b6 = [];

  for(i = 0; i < level.numInitialInfected; i++) {
    var_c38dc708a1fd365b = var_2c59ed2a2caf6a81[randomint(var_2c59ed2a2caf6a81.size)];
    var_c4f654606e2f55b6[var_c4f654606e2f55b6.size] = var_c38dc708a1fd365b;
    var_2c59ed2a2caf6a81 = arrayremove(var_2c59ed2a2caf6a81, var_c38dc708a1fd365b);
  }

  if(getdvarint(@ "hash_aeb3c90d77a88b5c", 0)) {
    var_c4f654606e2f55b6 = [];
    var_c4f654606e2f55b6[var_c4f654606e2f55b6.size] = level.player;
  }

  foreach(var_c38dc708a1fd365b in var_c4f654606e2f55b6) {
    var_c38dc708a1fd365b function_971f952ed207d8f8(1);
  }

  level.var_5018dba5f0828abf = 1;

  foreach(player in level.players) {
    if(player.var_cc2577e030f91c82) {
      player thread hud_message::showsplash("first_infected");
      player dialog::leaderdialogonplayer("infected_first");
      continue;
    }

    player thread hud_message::showsplash("first_survivor");
    player.var_2e79e54862ebd29 = gettime();
    player dialog::leaderdialogonplayer("infected_first_survivor");
  }
}

function function_971f952ed207d8f8(var_da9c174ea782e94d) {
  self endon(#"death_or_disconnect");

  if(var_da9c174ea782e94d) {
    self.var_587542ea79e37991 = 1;
  }

  while(!player::isreallyalive(self) || utility::isusingremote() || isDefined(self.vehiclereserved)) {
    waitframe();
  }

  if(self.iscarrying == 1) {
    self notify(#"force_cancel_placement");
    waitframe();
  }

  vehicle = vehicle::get_vehicle();

  if(isDefined(vehicle)) {
    data = spawnStruct();
    data.allowairexit = 1;
    data.exittype = "INVOLUNTARY";
    thread vehicle_occupancy::exit(vehicle, undefined, self, data, 1);

    while(vehicle::is_in_vehicle()) {
      waitframe();
    }
  }

  while(self ismantling()) {
    waitframe();
  }

  while(!isalive(self)) {
    waitframe();
  }

  while(self.usingascender) {
    waitframe();
  }

  if(var_da9c174ea782e94d) {
    menus::addtoteam("axis", undefined, 1);
    thread monitordisconnect();
    level.infect_chosefirstinfected = 1;
    self.var_587542ea79e37991 = undefined;
    self.var_48fe61030a581373 = 1;
    self.var_c61a2f885a280013 = 1;

    if(level.var_6f64855f4e897aed) {
      self skydive_cutparachuteon();
    } else {
      self skydive_cutparachuteoff();
    }

    function_703efd797e085ac1();

    if(operator::isfemale()) {
      self playlocalsound("Fem_breathing_better");
    } else {
      self playlocalsound("breathing_better");
    }

    function_31725f5036584fd2();
  }

  self.var_cc2577e030f91c82 = 1;

  if(!isDefined(self.pers["firstInfected"])) {
    self.pers["firstInfected"] = 0;
  }

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["firstInfected"])) {
      self.leaderboarddata["firstInfected"] = self.leaderboarddata["firstInfected"] + 1;
    }

    if(isDefined(level.leaderboardfunc["firstInfected"])) {
      [[level.leaderboardfunc["firstInfected"]]](self, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x66>");

    if(isDefined(self.pers["firstInfected"])) {
      self.pers["firstInfected"] = self.pers["firstInfected"] + 1;
    }
  }

  self.pers["gamemodeLoadout"] = level.var_1fe7e9a776485a9d["axis_initial"];
  playerlogic::spawnpoint_setspawnpoint(self.origin, self.angles);
  self notify(#"faux_spawn");
  self.faux_spawn_stance = self getstance();
  self.faux_spawn_infected = 1;
  perkpackage::function_a921047acdb4eb1f();
  waittillframeend();
  thread playerlogic::spawnplayer(1);

  if(level.isgroundwarinfected) {
    thread supers_mp::givesuperpoints(350, undefined, 1);
  }

  if(var_da9c174ea782e94d) {
    level.var_c0691512e6403dce[level.var_c0691512e6403dce.size] = self;
  }

  level.var_538acbf0c5f17363 = 1;

  if(!level.var_538acbf0c5f17363) {
    level thread hud_util::teamplayercardsplash("callout_first_infected", self);
  }

  if(!level.var_71f6d7a6813367cb) {
    level.var_71f6d7a6813367cb = 1;
  }

  thread function_6e2429ab71bd6cb3();
  function_ca1679d8ef3214ef(1);
}

function function_6e2429ab71bd6cb3() {
  self endon(#"death_or_disconnect");
  wait 4;
  self iprintlnbold(&"splashes/infect_all");
}

function function_757bd721c45e566f() {
  thread supers_mp::givesuperpoints(4000, undefined, 1);
  wait 0.5;
  thread perkpackage::perkpackage_forceusesuper();
}

function function_82ca004678f63f44(var_390a2dfd4a69a098, smeansofdeath) {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_cc2577e030f91c82 = undefined;
  self.var_6bc98861788ebd64 = 1;

  if(isDefined(var_390a2dfd4a69a098)) {
    self.var_ee39a322fd813385 = 1;
  }

  if(level.gametypebundle.var_9081ce67cc558b96 && level.var_9d11bb38ac606962["axis"] == 1) {
    return;
  }

  while(!player::isreallyalive(self)) {
    waitframe();
  }

  if(self.iscarrying == 1) {
    self notify(#"force_cancel_placement");
    waitframe();
  }

  while(self ismantling()) {
    waitframe();
  }

  while(self ismeleeing()) {
    waitframe();
  }

  while(!player::isreallyalive(self)) {
    waitframe();
  }

  self.pers["gamemodeLoadout"] = level.var_1fe7e9a776485a9d["axis"];
  playerlogic::spawnpoint_setspawnpoint(self.origin, self.angles);
  self notify(#"faux_spawn");
  self.faux_spawn_stance = self getstance();
  self.faux_spawn_infected = 1;

  if(isDefined(supers_mp::getcurrentsuper()) && supers_mp::getcurrentsuper().isinuse) {
    thread supers_mp::superusefinished(0);
  }

  perkpackage::function_a921047acdb4eb1f();
  waitframe();
  thread playerlogic::spawnplayer(1);
}

function function_e8330199e3be6ed7(params) {
  if(!isPlayer(params.attacker) && params.attacker.team == "axis" && params.victim.team == "allies") {
    params.attacker thread points::doscoreevent(#"hash_a165f7bf4737d52f");
  }
}

function onplayerkilled(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, lifeid) {
  if(level.gameended) {
    return;
  }

  var_42fe020bf4d4c3c3 = 0;
  wassuicide = 0;
  self.var_a19349c578e7b61 = 0;
  level thread function_a08db43fb6e7c7de();

  if(self.team == "allies" && isDefined(attacker)) {
    if(isPlayer(attacker) && attacker != self) {
      var_42fe020bf4d4c3c3 = 1;
    } else if(level.var_5018dba5f0828abf && (attacker == self || !isPlayer(attacker))) {
      var_42fe020bf4d4c3c3 = 1;
      wassuicide = 1;
    }

    namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hash_2a918c751ebf0136", teams::getteamdata("allies", "players"));
  }

  if(self.team == "allies" && level.nukeinfo.incoming) {
    if(self == level.nukeinfo.player) {
      var_42fe020bf4d4c3c3 = 0;
      wassuicide = 0;
    }
  }

  if(isPlayer(attacker) && attacker.team == "allies" && attacker != self) {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
      if(isDefined(attacker.leaderboarddata["killsAsSurvivor"])) {
        attacker.leaderboarddata["killsAsSurvivor"] = attacker.leaderboarddata["killsAsSurvivor"] + 1;
      }

      if(isDefined(level.leaderboardfunc["killsAsSurvivor"])) {
        [[level.leaderboardfunc["killsAsSurvivor"]]](attacker, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x66>");

      if(isDefined(attacker.pers["killsAsSurvivor"])) {
        attacker.pers["killsAsSurvivor"] = attacker.pers["killsAsSurvivor"] + 1;
      }
    }

    attacker persistence::statsetchild("round", "killsAsSurvivor", attacker.pers["killsAsSurvivor"]);
  } else if(isPlayer(attacker) && attacker.team == "axis" && attacker != self) {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
      if(isDefined(attacker.leaderboarddata["killsAsInfected"])) {
        attacker.leaderboarddata["killsAsInfected"] = attacker.leaderboarddata["killsAsInfected"] + 1;
      }

      if(isDefined(level.leaderboardfunc["killsAsInfected"])) {
        [[level.leaderboardfunc["killsAsInfected"]]](attacker, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x66>");

      if(isDefined(attacker.pers["killsAsInfected"])) {
        attacker.pers["killsAsInfected"] = attacker.pers["killsAsInfected"] + 1;
      }
    }

    attacker persistence::statsetchild("round", "killsAsInfected", attacker.pers["killsAsInfected"]);

    if(isPlayer(attacker)) {
      attacker stats::setextrascore1(attacker.pers["killsAsInfected"], "killsAsInfected");
    }
  }

  if(var_42fe020bf4d4c3c3) {
    thread function_6809b0c3eaeb7d89(attacker, wassuicide);

    if(wassuicide) {
      foreach(player in level.players) {
        if(isDefined(player.var_cc2577e030f91c82)) {
          player thread function_82ca004678f63f44();
        }
      }
    } else {
      if(!isDefined(attacker.var_be728e02e8972075)) {
        attacker.var_be728e02e8972075 = 1;
      } else {
        attacker.var_be728e02e8972075++;
      }

      if(attacker.var_be728e02e8972075 == 3) {
        attacker thread points::doscoreevent(#"triple_infect");
      }

      if(isDefined(attacker.var_cc2577e030f91c82)) {
        foreach(player in level.players) {
          if(isDefined(player.var_cc2577e030f91c82)) {
            player thread function_82ca004678f63f44(1);
          }
        }
      }

      if(einflictor.var_7ad2b0799b4c6a09) {
        attacker thread[[einflictor.var_7ad2b0799b4c6a09]]();
      } else if(attacker.var_7ad2b0799b4c6a09) {
        attacker thread[[attacker.var_7ad2b0799b4c6a09]]();
      } else if(level.infectStreakBonus > 0) {
        attacker thread points::doscoreevent(#"infected_survivor", undefined, level.infectStreakBonus * attacker.var_be728e02e8972075);
      } else if(level.gamemodebundle.var_2fc669d4ccb1f63e) {
        foreach(player in self.attackers) {
          if(!isPlayer(player)) {
            continue;
          }

          player thread points::doscoreevent(#"infected_survivor");
        }
      } else {
        attacker thread points::doscoreevent(#"infected_survivor");
      }
    }

    if(level.timelimit != 0) {
      var_588edf9e162beb3e = 1;

      if(game_utility_mp::matchmakinggame()) {
        level.var_630af5570a2e84f0++;
        var_588edf9e162beb3e = level.var_630af5570a2e84f0 <= level.var_c99a314222b66718;
      }

      if(var_588edf9e162beb3e) {
        if(!isDefined(level.extratime)) {
          level.extratime = level.gametypebundle.var_e4ecfd1ce6458352 ?? level.infectExtraTimePerKill;
        } else {
          level.extratime += level.infectExtraTimePerKill;
        }
      }
    }

    function_69f1994b7d6c2f45(1);
    return;
  }

  if(isbot(self)) {
    self.classcallback = "gamemode";
  }

  self.infected_class = self.pers["team"];

  if(isDefined(self.var_cc2577e030f91c82)) {
    self.pers["gamemodeLoadout"] = level.var_1fe7e9a776485a9d["axis_initial"];
    self.infected_class = "axis_initial";
  } else if(self.pers["team"] == "axis") {
    self.pers["gamemodeLoadout"] = level.var_1fe7e9a776485a9d[self.pers["team"]];
  }

  if(level.gametypebundle.var_c1becf8091cb0499) {
    self setscriptablepartstate(#"infected_vfx", #"super_fx_deactivate");
  }
}

function function_6809b0c3eaeb7d89(attacker, wassuicide) {
  self.movedtoinfected = 1;
  waitframe();
  self.teamchangedthisframe = 1;
  function_31725f5036584fd2();

  if(level.isgroundwarinfected && level.mapname != "mp_aniyah") {
    function_184b456a4be85327();
  }

  function_703efd797e085ac1();
  level.var_c0691512e6403dce[level.var_c0691512e6403dce.size] = self;
  thread monitordisconnect();

  if(level.var_9d11bb38ac606962["allies"] > 1) {
    if(level.isgroundwarinfected) {
      level.var_d64319ee4166cc74++;

      if(level.var_d64319ee4166cc74 > 3) {
        level.var_d64319ee4166cc74 = 1;
      }
    }

    if(level.var_35c64b9e1c2b3798) {
      if(level.var_9d11bb38ac606962["allies"] <= level.var_ce114035f4529cfa) {
        level notify(#"hash_4fafa72ecca45fdd");
        thread function_cd9c759f82852d3();
      }
    }

    if(level.var_d64319ee4166cc74 == 1) {
      thread hud_util::teamplayercardsplash("callout_got_infected", self, "allies");
    }

    if(!wassuicide) {
      thread hud_util::teamplayercardsplash("callout_infected", attacker, "axis");

      if(!isDefined(level.var_97dd2f310f28f1ee)) {
        var_e1105a3050bdc71e = getdvarint(@ "scr_infect_survivorinitialscore", 50);

        if(var_e1105a3050bdc71e > 0) {
          level.var_97dd2f310f28f1ee = var_e1105a3050bdc71e;
        } else {
          level.var_97dd2f310f28f1ee = rank::getscoreinfovalue(#"survivor");
        }
      } else {
        level.var_97dd2f310f28f1ee += level.survivorAliveScore;
      }

      foreach(player in level.players) {
        if(!player::isreallyalive(player) || self.sessionstate == "spectator") {
          continue;
        }

        if(player.team == "allies" && player != self && distance(player.var_de1914cca667a4bb, player.origin) > 32) {
          player thread points::doscoreevent(#"survivor", undefined, level.var_97dd2f310f28f1ee);
        }

        if(player.team == "axis" && player != attacker && player != self) {
          player thread points::doscoreevent(#"assist", undefined, level.var_c1bf7c3eae8ec624);
        }
      }
    }
  } else if(level.var_9d11bb38ac606962["allies"] == 1) {
    function_c22b5b66b9d0fa47();
  } else if(level.var_9d11bb38ac606962["allies"] == 0) {
    function_b1d4eb5cd9f1790a();
  }

  if(isbot(self)) {
    self.classcallback = "gamemode";
  }

  self.infected_class = self.pers["team"];

  if(isDefined(self.var_cc2577e030f91c82)) {
    self.pers["gamemodeLoadout"] = level.var_1fe7e9a776485a9d["axis_initial"];
    self.infected_class = "axis_initial";
    return;
  }

  if(self.pers["team"] == "axis") {
    self.pers["gamemodeLoadout"] = level.var_1fe7e9a776485a9d[self.pers["team"]];
  }
}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  if(isDefined(victim) && level.matchmakingmatch && isPlayer(attacker)) {
    fireteammembers = attacker getfireteammembers();

    if(isDefined(fireteammembers) && fireteammembers.size > 0) {
      foreach(member in fireteammembers) {
        if(victim == member) {
          attacker killstreaks::givestreakpoints(#"kill", -1, 0);
          attacker.nukepoints = attacker.nukepoints > 0 ? attacker.nukepoints - 1 : 0;
          break;
        }
      }
    }
  }
}

function function_c22b5b66b9d0fa47() {
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_6bedcd45e22bff5b");

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    player namespace_26d230c726563961::playlocalsoundfx(#"hash_1dc0a13ab6a14912");

    if(player.team == "allies") {
      player dialog::leaderdialogonplayer("infected_lastalive");
      player thread points::doscoreevent(#"final_survivor");

      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
        if(isDefined(player.leaderboarddata["lastSurvivor"])) {
          player.leaderboarddata["lastSurvivor"] = player.leaderboarddata["lastSurvivor"] + 1;
        }

        if(isDefined(level.leaderboardfunc["lastSurvivor"])) {
          [[level.leaderboardfunc["lastSurvivor"]]](player, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x66>");

        if(isDefined(player.pers["lastSurvivor"])) {
          player.pers["lastSurvivor"] = player.pers["lastSurvivor"] + 1;
        }
      }

      player thread function_30abe90e031bf17(6, 500);

      if(game_utility_mp::matchmakinggame() && !player killstreak::isjuggernaut()) {
        player.maxhealth = 200;
        playerhealth::forcehealthregen(player);
      }

      thread hud_util::teamplayercardsplash("callout_final_survivor", player);
      player hud_message::showsplash("infected_last_survivor");

      if(level.var_1066ae35d4e6be17) {} else if(game_utility_mp::matchmakinggame() && !player killstreak::isjuggernaut()) {
        level thread function_9570460cda91d246(player);
      }

      break;
    }
  }
}

function function_9570460cda91d246(var_3e8696a759965f87) {
  level endon(#"game_ended");
  var_3e8696a759965f87 endon(#"disconnect");
  var_3e8696a759965f87 endon(#"eliminated");

  while(true) {
    if(level.var_9d11bb38ac606962["allies"] > 1) {
      var_3e8696a759965f87.health = var_3e8696a759965f87.health > 100 ? 100 : var_3e8696a759965f87.health;
      var_3e8696a759965f87.maxhealth = 100;
      break;
    }

    waitframe();
  }
}

function private function_b3a6cd6d75d47d21() {
  level notify(#"hash_195fcc989f12f794");
  level endon(#"game_ended");
  level endon(#"hash_195fcc989f12f794");
  flags::gameflagwait("prematch_done");

  if(!isDefined(level.var_a6199add4bc98527) || level.var_a6199add4bc98527) {
    level waittill(#"hash_10bce3ea93692ce3");
  }

  if(level.var_35c64b9e1c2b3798) {
    level waittill(#"hash_4fafa72ecca45fdd");
    setteamradar("axis", 1);
    return;
  }

  while(true) {
    foreach(player in level.players) {
      if(player.team == "axis") {
        triggeroneoffradarsweep(player);
      }
    }

    if(level.var_9d11bb38ac606962["allies"] > level.var_ce114035f4529cfa) {
      wait level.var_97836b1ed9f70149;
      continue;
    }

    wait level.var_7e7e3ab67614fdb6;
  }
}

function private function_cd9c759f82852d3() {
  level notify(#"hash_b9d83b12ddafa34");
  level endon(#"game_ended");
  level endon(#"hash_b9d83b12ddafa34");

  while(level.var_9d11bb38ac606962["allies"] <= level.var_ce114035f4529cfa) {
    waitframe();
  }

  setteamradar("axis", 0);
  thread function_b3a6cd6d75d47d21();
}

function monitordisconnect() {
  level endon(#"game_ended");
  self endon(#"eliminated");
  self notify(#"hash_60b1bcbd9aa67d4");
  self endon(#"hash_60b1bcbd9aa67d4");
  team = self.team;

  if(!isDefined(team) && isDefined(self.bot_team)) {
    team = self.bot_team;
  }

  self waittill(#"disconnect");
  function_703efd797e085ac1();

  if(isDefined(self.var_587542ea79e37991) || level.infect_chosefirstinfected) {
    if(level.var_9d11bb38ac606962["axis"] && level.var_9d11bb38ac606962["allies"]) {
      if(team == "allies" && level.var_9d11bb38ac606962["allies"] == 1) {
        function_c22b5b66b9d0fa47();
      } else if(team == "axis" && level.var_9d11bb38ac606962["axis"] == 1) {
        foreach(player in level.players) {
          if(player != self && player.team == "axis") {
            player function_971f952ed207d8f8(0);
          }
        }
      }
    } else if(level.var_9d11bb38ac606962["allies"] == 0) {
      if(level.hostmigration) {
        hostmigration::waittillhostmigrationdone();
      }

      function_b1d4eb5cd9f1790a();
    } else if(level.var_9d11bb38ac606962["axis"] == 0) {
      if(level.var_9d11bb38ac606962["allies"] == 1) {
        level thread gamelogic_mp::endgame("allies", game["end_reason"]["mp_faction_eliminated"]);
      } else if(level.var_9d11bb38ac606962["allies"] > 1) {
        level.infect_chosefirstinfected = 0;
        level thread function_c6b5d9dde367a2f3();
      }
    }
  } else if(level.var_a6199add4bc98527 && level.var_9d11bb38ac606962["allies"] == 0 && level.var_9d11bb38ac606962["axis"] == 0) {
    level notify(#"infect_stopcountdown");
    level.var_2cf4e7124934cf50 = 0;

    foreach(p in level.players) {
      p setclientomnvar("ui_match_start_countdown", 0);
    }
  }

  self.var_cc2577e030f91c82 = undefined;
}

function ondeadevent(team) {}

function ontimelimit() {
  if(level.var_291b2797554d69c3) {
    gamescore::setteamscore("allies", game["roundsWon"]["allies"], 0);
    gamescore::setteamscore("axis", game["roundsWon"]["axis"], 0);
    thread gamescore::giveteamscoreforobjective("allies", 1);
  }

  level thread gamelogic_mp::endgame("allies", game["end_reason"]["time_limit_reached"]);
}

function function_b1d4eb5cd9f1790a() {
  if(level.var_291b2797554d69c3) {
    gamescore::setteamscore("allies", game["roundsWon"]["allies"], 0);
    gamescore::setteamscore("axis", game["roundsWon"]["axis"], 0);
    thread gamescore::giveteamscoreforobjective("axis", 1);
  }

  level thread gamelogic_mp::endgame("axis", game["end_reason"]["survivors_eliminated"]);
}

function function_2a93d0d9f4182aaa(team) {
  size = 0;

  foreach(player in level.players) {
    if(player.sessionstate == "spectator" && !player.spectatekillcam && !player.inspawncamera) {
      continue;
    }

    if(player.team == team) {
      size++;
    }
  }

  return size;
}

function function_703efd797e085ac1() {
  level.var_9d11bb38ac606962["allies"] = function_2a93d0d9f4182aaa("allies");
  game["teamScores"]["allies"] = level.var_9d11bb38ac606962["allies"];
  setteamscore("allies", level.var_9d11bb38ac606962["allies"]);
  level.var_9d11bb38ac606962["axis"] = function_2a93d0d9f4182aaa("axis");
  game["teamScores"]["axis"] = level.var_9d11bb38ac606962["axis"];
  setteamscore("axis", level.var_9d11bb38ac606962["axis"]);
  totalplayers = level.var_9d11bb38ac606962["axis"] + level.var_9d11bb38ac606962["allies"];

  if(totalplayers > 0) {
    var_36e6402564cdcd09 = level.var_9d11bb38ac606962["allies"] / totalplayers;

    if(var_36e6402564cdcd09 < 0.3) {
      dialog::statusdialog(#"team_low_lives", "allies");
      dialog::statusdialog(#"enemy_low_lives", "axis");
    }

    if(!level.nojip) {
      if(!level.var_7345d8449cdc16ae) {
        var_a0936fcdc6c1a947 = level.var_9d11bb38ac606962["axis"] / totalplayers;

        if(var_a0936fcdc6c1a947 > level.scorepercentagecutoff) {
          setnojipscore(1, 1);
          level.nojip = 1;
        }
      }
    }
  }

  if(isPlayer(self)) {
    self setclientomnvar("ui_infect_player_infected", self.team == "axis");
  }

  setomnvar("ui_allies_alive", level.var_9d11bb38ac606962["allies"]);
  setomnvar("ui_axis_alive", level.var_9d11bb38ac606962["axis"]);
  setomnvar("ui_allies_lives_remaining", level.var_9d11bb38ac606962["allies"]);
  setomnvar("ui_axis_lives_remaining", level.var_9d11bb38ac606962["axis"]);
}

function function_9b3ffd0cd7cace4b() {
  var_5f6de800d5148786 = function_5a85540822dd168a();
  var_968168563555a3c1 = #"asset";
  level.allweapons = [];
  level.var_1fe7e9a776485a9d["allies"] = [];

  foreach(classtable in var_5f6de800d5148786[#"survivor"][0].classlist) {
    var_e724e2113d4c148 = hashcat(%"classtableentry:", classtable.entry);
    var_2470d8532276a6d0 = getscriptbundle(var_e724e2113d4c148);
    assert(isDefined(var_2470d8532276a6d0), "<dev string:x8c>");
    var_10ffd8fcb285600 = class::function_79947c7814a64d0e(var_2470d8532276a6d0);
    level.var_1fe7e9a776485a9d["allies"][level.var_1fe7e9a776485a9d["allies"].size] = var_10ffd8fcb285600;
    var_a00300b55cfe4f8e = weapon::function_c37ac3c4f987e506(var_10ffd8fcb285600["loadoutPrimary"], var_968168563555a3c1);
    var_c71368738ee9dfbe = weapon::function_c37ac3c4f987e506(var_10ffd8fcb285600["loadoutSecondary"], var_968168563555a3c1);
    level.allweapons[level.allweapons.size] = var_a00300b55cfe4f8e;
    level.allweapons[level.allweapons.size] = var_c71368738ee9dfbe;
  }

  if(level.gametypebundle.var_1d0a455960df8e73 && isDefined(level.gametypebundle.var_c9cef8b6f515ffb)) {
    var_70d8619fd769eae4 = getscriptbundle(level.gametypebundle.var_c9cef8b6f515ffb);
    var_473df8fbdda4d469 = utility::array_random(var_70d8619fd769eae4.weapons).weapondata;
    var_2296ac2f3f33a717 = weapon::function_c37ac3c4f987e506(var_473df8fbdda4d469, var_968168563555a3c1);
    defaultattachments = getweapondefaultattachments(var_2296ac2f3f33a717);
    defaultattachments = utility::array_random_slice(defaultattachments, 5);

    for(i = 0; i < level.var_1fe7e9a776485a9d["allies"].size; i++) {
      level.var_1fe7e9a776485a9d["allies"][i]["loadoutPrimaryAttachment"] = defaultattachments[0];
      level.var_1fe7e9a776485a9d["allies"][i]["loadoutPrimaryAttachment2"] = defaultattachments[1];
      level.var_1fe7e9a776485a9d["allies"][i]["loadoutPrimaryAttachment3"] = defaultattachments[2];
      level.var_1fe7e9a776485a9d["allies"][i]["loadoutPrimaryAttachment4"] = defaultattachments[3];
      level.var_1fe7e9a776485a9d["allies"][i]["loadoutPrimaryAttachment5"] = defaultattachments[4];
      level.var_1fe7e9a776485a9d["allies"][i]["loadoutPrimary"] = var_473df8fbdda4d469;
      level.allweapons[level.allweapons.size] = var_2296ac2f3f33a717;
    }
  }

  var_12941ee4be674e6 = hashcat(%"classtableentry:", var_5f6de800d5148786[#"infected"][0].classlist[0].entry);
  var_82083d8c1999ac9e = getscriptbundle(var_12941ee4be674e6);
  assert(isDefined(var_82083d8c1999ac9e), "<dev string:xba>");
  level.var_1fe7e9a776485a9d["axis"] = class::function_79947c7814a64d0e(var_82083d8c1999ac9e);
  var_aa7879d8f4889588 = weapon::function_c37ac3c4f987e506(level.var_1fe7e9a776485a9d["axis"]["loadoutPrimary"], var_968168563555a3c1);
  var_f9d624d30df5ac18 = weapon::function_c37ac3c4f987e506(level.var_1fe7e9a776485a9d["axis"]["loadoutSecondary"], var_968168563555a3c1);
  level.allweapons[level.allweapons.size] = var_aa7879d8f4889588;
  level.allweapons[level.allweapons.size] = var_f9d624d30df5ac18;

  if(level.infectedEnableInitialLoadouts) {
    var_704470fb47592b3a = hashcat(%"classtableentry:", var_5f6de800d5148786[#"hash_ac6663420a5cc558"][0].classlist[0].entry);
    var_8ecb1daabaf4946a = getscriptbundle(var_704470fb47592b3a);
    assert(isDefined(var_82083d8c1999ac9e), "<dev string:xba>");
    level.var_1fe7e9a776485a9d["axis_initial"] = class::function_79947c7814a64d0e(var_8ecb1daabaf4946a);
  } else {
    level.var_1fe7e9a776485a9d["axis_initial"] = level.var_1fe7e9a776485a9d["axis"];
  }

  level.allweapons = arrayremoveduplicates(level.allweapons);
}

function setspecialloadouts() {
  waitframe();

  if(!isDefined(level.var_82dd64620fa023be) || level.var_82dd64620fa023be == "") {
    level.var_82dd64620fa023be = "iw9_sh_mbravo_mp";
  }

  if(!isDefined(level.var_d794e179f1f186a2) || level.var_d794e179f1f186a2 == "") {
    level.var_d794e179f1f186a2 = "iw9_pi_golf17_mp";
  }

  if(!isDefined(level.var_872c7d27d6c3a078) || level.var_872c7d27d6c3a078 == "") {
    level.var_872c7d27d6c3a078 = "iw9_me_knife_mp";
  }

  if(!isDefined(level.var_b79652e791e36850) || level.var_b79652e791e36850 == "") {
    level.var_b79652e791e36850 = level.defaultfist;
  }

  if(!isDefined(level.var_3e5b4ee8477ce33c) || level.var_3e5b4ee8477ce33c == "") {
    level.var_3e5b4ee8477ce33c = "iw9_sh_mbravo_mp";
  }

  if(level.var_872c7d27d6c3a078 == "iw9_me_knife_mp") {
    level.var_872c7d27d6c3a078 = "iw9_me_knife_mp";

    if(level.var_b79652e791e36850 == "iw9_me_knife_mp") {
      level.var_b79652e791e36850 = "none";
    }
  }

  if(!isDefined(level.var_5addd32ac549934c) || level.var_5addd32ac549934c == "") {
    level.var_5addd32ac549934c = "iw9_pi_golf17_mp";
  }

  if(!isDefined(level.var_587831f6894e7aa) || level.var_587831f6894e7aa == "") {
    level.var_587831f6894e7aa = "equip_claymore";
  }

  if(!isDefined(level.var_be4d30947d9f249d) || level.var_be4d30947d9f249d == "") {
    level.var_be4d30947d9f249d = "equip_concussion";
  }

  if(!isDefined(level.var_4899f99be47a6f4c) || level.var_4899f99be47a6f4c == "") {
    level.var_4899f99be47a6f4c = "equip_throwing_knife";
  }

  if(!isDefined(level.infectedtactical) || level.infectedtactical == "") {
    level.infectedtactical = "equip_tac_insert";
  }

  level.var_ee0493e84b4194e5 = [];
  level.var_ee0493e84b4194e5[level.var_ee0493e84b4194e5.size] = "archetype_assault";

  if(game_utility_mp::isusingdefaultclass("allies", 0)) {
    level.var_1fe7e9a776485a9d["allies"] = game_utility_mp::getmatchrulesspecialclass("allies", 0);
  } else if(level.var_62f5eb7a4b517079) {
    level.var_1fe7e9a776485a9d["allies"]["loadoutPrimary"] = level.var_82dd64620fa023be;
    level.var_1fe7e9a776485a9d["allies"]["loadoutPrimaryAttachment"] = game["arenaRandomLoadout"][0]["loadoutPrimaryAttachment"];
    level.var_1fe7e9a776485a9d["allies"]["loadoutPrimaryAttachment2"] = game["arenaRandomLoadout"][0]["loadoutPrimaryAttachment2"];
    level.var_1fe7e9a776485a9d["allies"]["loadoutPrimaryAttachment3"] = game["arenaRandomLoadout"][0]["loadoutPrimaryAttachment3"];
    level.var_1fe7e9a776485a9d["allies"]["loadoutPrimaryAttachment4"] = game["arenaRandomLoadout"][0]["loadoutPrimaryAttachment4"];
    level.var_1fe7e9a776485a9d["allies"]["loadoutPrimaryAttachment5"] = game["arenaRandomLoadout"][0]["loadoutPrimaryAttachment5"];
    level.var_1fe7e9a776485a9d["allies"]["loadoutPrimaryCamo"] = "none";
    level.var_1fe7e9a776485a9d["allies"]["loadoutPrimaryReticle"] = "none";
    level.var_1fe7e9a776485a9d["allies"]["loadoutPrimaryVariantID"] = 0;
    level.var_1fe7e9a776485a9d["allies"]["loadoutSecondary"] = level.var_d794e179f1f186a2;
    level.var_1fe7e9a776485a9d["allies"]["loadoutSecondaryAttachment"] = level.var_ba4bcbf2503d953d;
    level.var_1fe7e9a776485a9d["allies"]["loadoutSecondaryAttachment2"] = level.var_d3b4377d6da0cd21;
    level.var_1fe7e9a776485a9d["allies"]["loadoutSecondaryCamo"] = "none";
    level.var_1fe7e9a776485a9d["allies"]["loadoutSecondaryReticle"] = "none";
    level.var_1fe7e9a776485a9d["allies"]["loadoutSecondaryVariantID"] = 0;
    level.var_1fe7e9a776485a9d["allies"]["loadoutEquipmentPrimary"] = level.var_587831f6894e7aa;
    level.var_1fe7e9a776485a9d["allies"]["loadoutEquipmentSecondary"] = level.var_be4d30947d9f249d;
    level.var_1fe7e9a776485a9d["allies"]["loadoutSuper"] = "none";
    level.var_1fe7e9a776485a9d["allies"]["loadoutStreakType"] = "assault";

    if(level.var_a4df78e351b0f34a.size > 0) {
      level.var_1fe7e9a776485a9d["allies"]["loadoutKillstreak1"] = level.var_a4df78e351b0f34a[0];
      level.var_1fe7e9a776485a9d["allies"]["loadoutKillstreak2"] = level.var_a4df78e351b0f34a[1];
      level.var_1fe7e9a776485a9d["allies"]["loadoutKillstreak3"] = level.var_a4df78e351b0f34a[2];
      level.var_1fe7e9a776485a9d["allies"]["loadoutPerks"] = ["specialty_warhead", "specialty_scavenger_plus", "specialty_restock"];
    } else {
      level.var_1fe7e9a776485a9d["allies"]["loadoutKillstreak1"] = "none";
      level.var_1fe7e9a776485a9d["allies"]["loadoutKillstreak2"] = "none";
      level.var_1fe7e9a776485a9d["allies"]["loadoutKillstreak3"] = "none";
      level.var_1fe7e9a776485a9d["allies"]["loadoutUsingSpecialist"] = 1;
      level.var_1fe7e9a776485a9d["allies"]["loadoutPerks"] = ["specialty_hardline"];
      level.var_1fe7e9a776485a9d["allies"]["loadoutExtraPerks"] = ["specialty_scavenger_plus", "specialty_warhead", "specialty_restock"];
    }

    level.var_1fe7e9a776485a9d["allies"]["loadoutGesture"] = "playerData";
    level.var_1fe7e9a776485a9d["allies"]["loadoutFieldUpgrade1"] = level.var_bd856ae89ded6c3b;
    level.var_1fe7e9a776485a9d["allies"]["loadoutFieldUpgrade2"] = level.var_4d665d01ddbbff23;
  } else {
    level.var_1fe7e9a776485a9d["allies"]["loadoutPrimary"] = level.var_82dd64620fa023be;
    level.var_1fe7e9a776485a9d["allies"]["loadoutPrimaryAttachment"] = level.var_1cab57384039105d;
    level.var_1fe7e9a776485a9d["allies"]["loadoutPrimaryAttachment2"] = "none";
    level.var_1fe7e9a776485a9d["allies"]["loadoutPrimaryCamo"] = "none";
    level.var_1fe7e9a776485a9d["allies"]["loadoutPrimaryReticle"] = "none";
    level.var_1fe7e9a776485a9d["allies"]["loadoutPrimaryVariantID"] = 0;
    level.var_1fe7e9a776485a9d["allies"]["loadoutSecondary"] = level.var_d794e179f1f186a2;
    level.var_1fe7e9a776485a9d["allies"]["loadoutSecondaryAttachment"] = level.var_ba4bcbf2503d953d;
    level.var_1fe7e9a776485a9d["allies"]["loadoutSecondaryAttachment2"] = level.var_d3b4377d6da0cd21;
    level.var_1fe7e9a776485a9d["allies"]["loadoutSecondaryCamo"] = "none";
    level.var_1fe7e9a776485a9d["allies"]["loadoutSecondaryReticle"] = "none";
    level.var_1fe7e9a776485a9d["allies"]["loadoutSecondaryVariantID"] = 0;
    level.var_1fe7e9a776485a9d["allies"]["loadoutEquipmentPrimary"] = level.var_587831f6894e7aa;
    level.var_1fe7e9a776485a9d["allies"]["loadoutEquipmentSecondary"] = level.var_be4d30947d9f249d;
    level.var_1fe7e9a776485a9d["allies"]["loadoutSuper"] = "none";
    level.var_1fe7e9a776485a9d["allies"]["loadoutStreakType"] = "assault";

    if(level.var_a4df78e351b0f34a.size > 0) {
      level.var_1fe7e9a776485a9d["allies"]["loadoutKillstreak1"] = level.var_a4df78e351b0f34a[0];
      level.var_1fe7e9a776485a9d["allies"]["loadoutKillstreak2"] = level.var_a4df78e351b0f34a[1];
      level.var_1fe7e9a776485a9d["allies"]["loadoutKillstreak3"] = level.var_a4df78e351b0f34a[2];
      level.var_1fe7e9a776485a9d["allies"]["loadoutPerks"] = ["specialty_warhead", "specialty_scavenger_plus", "specialty_restock"];
    } else {
      level.var_1fe7e9a776485a9d["allies"]["loadoutKillstreak1"] = "none";
      level.var_1fe7e9a776485a9d["allies"]["loadoutKillstreak2"] = "none";
      level.var_1fe7e9a776485a9d["allies"]["loadoutKillstreak3"] = "none";
      level.var_1fe7e9a776485a9d["allies"]["loadoutUsingSpecialist"] = 1;
      level.var_1fe7e9a776485a9d["allies"]["loadoutPerks"] = ["specialty_hardline"];
      level.var_1fe7e9a776485a9d["allies"]["loadoutExtraPerks"] = ["specialty_scavenger_plus", "specialty_warhead", "specialty_restock"];
    }

    level.var_1fe7e9a776485a9d["allies"]["loadoutGesture"] = "playerData";
    level.var_1fe7e9a776485a9d["allies"]["loadoutFieldUpgrade1"] = level.var_bd856ae89ded6c3b;
    level.var_1fe7e9a776485a9d["allies"]["loadoutFieldUpgrade2"] = level.var_4d665d01ddbbff23;
  }

  var_5ea05d685b769d1b = [];

  if(level.isgroundwarinfected) {
    var_5ea05d685b769d1b[var_5ea05d685b769d1b.size] = "specialty_restock";
  }

  if(game_utility_mp::isusingdefaultclass("axis", 1)) {
    level.var_1fe7e9a776485a9d["axis_initial"] = game_utility_mp::getmatchrulesspecialclass("axis", 1);
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutStreakType"] = "assault";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutKillstreak1"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutKillstreak2"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutKillstreak3"] = "none";
  } else if(level.var_62f5eb7a4b517079) {
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutPrimary"] = level.var_3e5b4ee8477ce33c;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutPrimaryAttachment"] = game["arenaRandomLoadout"][0]["loadoutPrimaryAttachment"];
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutPrimaryAttachment2"] = game["arenaRandomLoadout"][0]["loadoutPrimaryAttachment2"];
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutPrimaryAttachment3"] = game["arenaRandomLoadout"][0]["loadoutPrimaryAttachment3"];
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutPrimaryAttachment4"] = game["arenaRandomLoadout"][0]["loadoutPrimaryAttachment4"];
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutPrimaryAttachment5"] = game["arenaRandomLoadout"][0]["loadoutPrimaryAttachment5"];
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutPrimaryVariantID"] = 0;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutSecondary"] = level.var_5addd32ac549934c;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutSecondaryAttachment"] = level.var_3139b2684beab611;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutSecondaryAttachment2"] = level.var_f57493e72b4364d5;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutSecondaryCamo"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutSecondaryReticle"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutSecondaryVariantID"] = 0;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutEquipmentPrimary"] = level.var_4899f99be47a6f4c;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutEquipmentSecondary"] = level.infectedtactical;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutSuper"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutStreakType"] = "assault";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutKillstreak1"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutKillstreak2"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutKillstreak3"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutPerks"] = var_5ea05d685b769d1b;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutGesture"] = "playerData";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutFieldUpgrade1"] = level.var_32739343654a9fa1;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutFieldUpgrade2"] = level.var_ba71a37eee037445;
  } else {
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutPrimary"] = level.var_3e5b4ee8477ce33c;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutPrimaryAttachment"] = level.var_4e50eca2155039f9;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutPrimaryAttachment2"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutPrimaryCamo"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutPrimaryReticle"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutPrimaryVariantID"] = 0;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutSecondary"] = level.var_5addd32ac549934c;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutSecondaryAttachment"] = level.var_3139b2684beab611;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutSecondaryAttachment2"] = level.var_f57493e72b4364d5;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutSecondaryCamo"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutSecondaryReticle"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutSecondaryVariantID"] = 0;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutEquipmentPrimary"] = level.var_4899f99be47a6f4c;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutEquipmentSecondary"] = level.infectedtactical;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutSuper"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutStreakType"] = "assault";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutKillstreak1"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutKillstreak2"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutKillstreak3"] = "none";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutPerks"] = var_5ea05d685b769d1b;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutGesture"] = "playerData";
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutFieldUpgrade1"] = level.var_32739343654a9fa1;
    level.var_1fe7e9a776485a9d["axis_initial"]["loadoutFieldUpgrade2"] = level.var_ba71a37eee037445;
  }

  var_5d49028ab862ee6a = [];

  if(level.isgroundwarinfected) {
    var_5d49028ab862ee6a[var_5d49028ab862ee6a.size] = "specialty_restock";
  }

  if(game_utility_mp::isusingdefaultclass("axis", 0)) {
    level.var_1fe7e9a776485a9d["axis"] = game_utility_mp::getmatchrulesspecialclass("axis", 0);
    level.var_1fe7e9a776485a9d["axis"]["loadoutStreakType"] = "assault";
    level.var_1fe7e9a776485a9d["axis"]["loadoutKillstreak1"] = "none";
    level.var_1fe7e9a776485a9d["axis"]["loadoutKillstreak2"] = "none";
    level.var_1fe7e9a776485a9d["axis"]["loadoutKillstreak3"] = "none";
  } else {
    level.var_1fe7e9a776485a9d["axis"]["loadoutPrimary"] = level.var_872c7d27d6c3a078;
    level.var_1fe7e9a776485a9d["axis"]["loadoutPrimaryAttachment"] = "none";
    level.var_1fe7e9a776485a9d["axis"]["loadoutPrimaryAttachment2"] = "none";
    level.var_1fe7e9a776485a9d["axis"]["loadoutPrimaryCamo"] = "none";
    level.var_1fe7e9a776485a9d["axis"]["loadoutPrimaryReticle"] = "none";
    level.var_1fe7e9a776485a9d["axis"]["loadoutPrimaryVariantID"] = 0;
    level.var_1fe7e9a776485a9d["axis"]["loadoutSecondary"] = level.var_b79652e791e36850;
    level.var_1fe7e9a776485a9d["axis"]["loadoutSecondaryAttachment"] = "none";
    level.var_1fe7e9a776485a9d["axis"]["loadoutSecondaryAttachment2"] = "none";
    level.var_1fe7e9a776485a9d["axis"]["loadoutSecondaryCamo"] = "none";
    level.var_1fe7e9a776485a9d["axis"]["loadoutSecondaryReticle"] = "none";
    level.var_1fe7e9a776485a9d["axis"]["loadoutSecondaryVariantID"] = -1;
    level.var_1fe7e9a776485a9d["axis"]["loadoutEquipmentPrimary"] = level.var_4899f99be47a6f4c;
    level.var_1fe7e9a776485a9d["axis"]["loadoutEquipmentSecondary"] = level.infectedtactical;
    level.var_1fe7e9a776485a9d["axis"]["loadoutSuper"] = level.var_32739343654a9fa1;
    level.var_1fe7e9a776485a9d["axis"]["loadoutStreakType"] = "assault";
    level.var_1fe7e9a776485a9d["axis"]["loadoutKillstreak1"] = "none";
    level.var_1fe7e9a776485a9d["axis"]["loadoutKillstreak2"] = "none";
    level.var_1fe7e9a776485a9d["axis"]["loadoutKillstreak3"] = "none";
    level.var_1fe7e9a776485a9d["axis"]["loadoutPerks"] = var_5d49028ab862ee6a;
    level.var_1fe7e9a776485a9d["axis"]["loadoutGesture"] = "playerData";
    level.var_1fe7e9a776485a9d["axis"]["loadoutFieldUpgrade1"] = level.var_32739343654a9fa1;
    level.var_1fe7e9a776485a9d["axis"]["loadoutFieldUpgrade2"] = level.var_ba71a37eee037445;
  }

  level.var_1fe7e9a776485a9d["allies"] = finalizeloadout(level.var_1fe7e9a776485a9d["allies"]);
  level.var_1fe7e9a776485a9d["axis"] = finalizeloadout(level.var_1fe7e9a776485a9d["axis"]);
  level.var_1fe7e9a776485a9d["axis_initial"] = finalizeloadout(level.var_1fe7e9a776485a9d["axis_initial"]);
}

function private finalizeloadout(loadout) {
  if(!isDefined(loadout)) {
    return;
  }

  switch (loadout["loadoutFieldUpgrade1"]) {
    case #"hash_16577b244953e989":
      if(loadout["loadoutEquipmentSecondary"] == "equip_tac_insert") {
        loadout["loadoutEquipmentSecondary"] = "none";
      }

      break;
    case #"hash_b17ed5514d85b71b":
      if(loadout["loadoutEquipmentSecondary"] == "equip_trophy") {
        loadout["loadoutEquipmentSecondary"] = "none";
      }

      break;
    default:
      break;
  }

  switch (loadout["loadoutFieldUpgrade2"]) {
    case #"hash_16577b244953e989":
      if(loadout["loadoutEquipmentSecondary"] == "equip_tac_insert") {
        loadout["loadoutEquipmentSecondary"] = "none";
      }

      break;
    case #"hash_b17ed5514d85b71b":
      if(loadout["loadoutEquipmentSecondary"] == "equip_trophy") {
        loadout["loadoutEquipmentSecondary"] = "none";
      }

      break;
    default:
      break;
  }

  return loadout;
}

function function_20c5232a5d10f2f(weapon) {
  level.var_1cab57384039105d = "none";
  group = weapon::getweapongroup(weapon);

  if(group == "weapon_shotgun") {
    level.var_1cab57384039105d = "barrelrange";
    return;
  }

  if(group == "weapon_assault" || group == "weapon_battle" || group == "weapon_smg" || group == "weapon_lmg" || group == "weapon_pistol" || weapon == "iw7_m1c") {
    level.var_1cab57384039105d = "highcal";
  }
}

function function_2f0a0f14cda8c91b(weapon) {
  level.var_4e50eca2155039f9 = "none";
  group = weapon::getweapongroup(weapon);

  if(group == "weapon_shotgun") {
    level.var_4e50eca2155039f9 = "barrelrange";
    return;
  }

  if(group == "weapon_assault" || group == "weapon_battle" || group == "weapon_smg" || group == "weapon_lmg" || group == "weapon_pistol" || weapon == "iw7_m1c") {
    level.var_4e50eca2155039f9 = "highcal";
  }
}

function function_47e591e81abd012b(weapon) {
  level.var_ba4bcbf2503d953d = "none";
  level.var_d3b4377d6da0cd21 = "none";
  group = weapon::getweapongroup(weapon);

  if(group == "weapon_pistol") {
    level.var_ba4bcbf2503d953d = "highcal";
  }

  if(game_utility_mp::matchmakinggame()) {
    if(weapon == "iw7_g18c") {
      level.var_ba4bcbf2503d953d = "akimbo";
      level.var_d3b4377d6da0cd21 = "highcal";
    }
  }
}

function function_7b1ce55a233562df(weapon) {
  level.var_3139b2684beab611 = "none";
  level.var_f57493e72b4364d5 = "none";
  group = weapon::getweapongroup(weapon);

  if(group == "weapon_pistol") {
    level.var_3139b2684beab611 = "highcal";
  }

  if(game_utility_mp::matchmakinggame()) {
    if(weapon == "iw7_g18c") {
      level.var_3139b2684beab611 = "akimbo";
      level.var_f57493e72b4364d5 = "highcal";
    }
  }
}

function function_9f307a008c15e68b() {
  self endon(#"death_or_disconnect");
  self endon(#"infected");
  level endon(#"game_ended");

  while(true) {
    if(!level.infect_chosefirstinfected || !isDefined(self.var_2e79e54862ebd29) || !isalive(self)) {
      waitframe();
      continue;
    }

    function_69f1994b7d6c2f45(0);
    wait 1;
  }
}

function function_ca1679d8ef3214ef(infected) {
  stats::setextrascore0(0, "survivalTime");

  if(infected) {
    self notify(#"infected");
  }
}

function function_69f1994b7d6c2f45(infected) {
  if(!isDefined(self.var_2e79e54862ebd29)) {
    self.var_2e79e54862ebd29 = self.spawntime;
  }

  var_fc860937dd42f775 = int((gettime() - self.var_2e79e54862ebd29) / 1000);

  if(var_fc860937dd42f775 > 999) {
    var_fc860937dd42f775 = 999;
  }

  stats::setextrascore0(var_fc860937dd42f775);

  if(var_fc860937dd42f775 == 180) {
    thread points::doscoreevent(#"infected_long_survival");
  }

  if(infected) {
    self notify(#"infected");
  }
}

function function_a08db43fb6e7c7de() {
  if(!level.didhalfscorevoboost && level.var_c0691512e6403dce.size >= int(level.players.size - level.players.size / 2)) {
    team = "axis";
    dialog::leaderdialog("halfway_friendly_score", team, "status");
    enemyteams = team_utility::getenemyteams(team);

    foreach(entry in enemyteams) {
      dialog::leaderdialog("halfway_enemy_score", entry, "status");
    }

    level.didhalfscorevoboost = 1;
  }
}

function updatematchstatushintonspawn() {
  level endon(#"game_ended");

  if(self.team == "allies") {
    hud_message::function_ef4318a0090caa0f(#"infect_survive");
    return;
  }

  hud_message::function_ef4318a0090caa0f(#"infect_all");
}

function nvgWatcher() {
  self endon(#"death");
  self endon(#"spawned");
  flags::gameflagwait("prematch_done");
  timer = 0;
  var_903bdf24da6b1053 = 0;

  while(true) {
    if(self isnightvisionon()) {
      timer += level.framedurationseconds;

      if(timer >= 1 && !var_903bdf24da6b1053) {
        hud_message::showerrormessage(%"mp_ingame_only/low_battery");
        var_903bdf24da6b1053 = 1;
      }

      if(timer >= 2) {
        self nightvisionviewoff();
        self setclientomnvar("ui_infect_nvg_hud_icon", 1);
        val::set("nvgWatcher", "nvg", 0);
        function_ea14c67db0c27ef0();
        val::reset_all("nvgWatcher");
        var_903bdf24da6b1053 = 0;
        self setclientomnvar("ui_infect_nvg_hud_icon", 0);
        timer = 0;
      }
    }

    wait level.framedurationseconds;
  }
}

function function_ea14c67db0c27ef0() {
  timer = 0;

  while(timer < 5) {
    timer += level.framedurationseconds;

    if(self isnightvisionon()) {
      self nightvisionviewoff();
    }

    wait level.framedurationseconds;
  }
}

function perkpackage_checkifready_callback() {
  if(self.team == "axis") {
    if(isDefined(self.perks["specialty_tacticalinsertion"])) {
      perk::removeperk("specialty_tacticalinsertion");
    }

    if(!isDefined(self.perks["specialty_tacticalinsertion"])) {
      perk::giveperk("specialty_tacticalinsertion");
    }

    equipment_mp::giveequipment(level.infectedtactical, "secondary");
  }
}

function tacinsert_gamemode_callback() {
  thread function_d5d2e86ea2d3e21f();
}

function private function_48aa21419a10c983(spawnposition) {
  if(isDefined(level.var_a2df9322146498cb)) {
    foreach(volume in level.var_a2df9322146498cb) {
      if(ispointinvolume(spawnposition, volume)) {
        return false;
      }
    }
  }

  return true;
}

function private function_8d6fdd1081307bd(var_53fa554256a17b42) {
  if(isDefined(var_53fa554256a17b42) && var_53fa554256a17b42.size > 0) {
    foreach(spawnpoint in var_53fa554256a17b42) {
      if(!function_48aa21419a10c983(spawnpoint.origin)) {
        var_53fa554256a17b42 = arrayremove(var_53fa554256a17b42, spawnpoint);
      }
    }
  }

  return var_53fa554256a17b42;
}

function function_d5d2e86ea2d3e21f() {
  self.setspawnpoint.issuper = 1;
  self.loadoutfieldupgrade1 = "none";
  self.loadoutfieldupgrade2 = "none";
  self.loadoutfieldupgrade1 = level.var_32739343654a9fa1;
  self.loadoutfieldupgrade2 = level.var_ba71a37eee037445;
  wait 0.1;

  if(!isDefined(self.setspawnpoint) || !level.var_f49e119ce25800d3) {
    return;
  }

  if(level.var_e38467289f8b87cc) {
    if(player::isreallyalive(self)) {
      self notify(#"giveLoadout_start");
      supers_mp::clearsuper();
      perkpackage::perkpackage_reset();
      self.perkpackagedata.istwomode = 1;
      perkpackage::perkpackage_setstate(0);
      self.perkpackagedata.super = "super_select";
      class = "gamemode";
      globalstruct = class::loadout_getglobalclassstruct();
      globalstruct = class::loadout_updateglobalclass(globalstruct, class);
      class::loadout_updatefieldupgrades(globalstruct, class);

      if(isDefined(self.perks["specialty_tacticalinsertion"])) {
        perk::removeperk("specialty_tacticalinsertion");
      }

      if(!isDefined(self.perks["specialty_tacticalinsertion"])) {
        perk::giveperk("specialty_tacticalinsertion");
      }

      equipment_mp::giveequipment(level.infectedtactical, "secondary");
      thread supers_mp::givesuperpoints(level.var_4eba8e13ed1ddec1, undefined, 1);
    }

    thread function_22ca2d88485075ee();
  }
}

function function_22ca2d88485075ee() {
  if(player::isreallyalive(self)) {
    self.skipdeathicon = 1;
    self suicide();
    waitframe();

    if(isDefined(self)) {
      self.deaths -= 1;
      self.pers["deaths"] = self.pers["deaths"] - 1;
    }
  }

  wait 1;

  if(isDefined(self)) {
    self.skipdeathicon = undefined;
  }
}

function registervehicletype(refname, spawnvehiclecallback) {
  assert(isDefined(refname));
  vehicleinfo = spawnStruct();
  vehicleinfo.refname = refname;
  vehicleinfo.spawncallback = spawnvehiclecallback;
  vehicleinfo.vehiclespawns = vehicle_spawn::function_8edce56318b85be7(refname);
  assert(isDefined(vehicleinfo.vehiclespawns));

  if(!isDefined(level.vehicleinfo)) {
    level.vehicleinfo = [];
  }

  level.vehicleinfo[refname] = vehicleinfo;
}

function function_756d1f51ba2b0e8a() {
  registervehicletype(%"hash_21df6558fa3c728b", &vehiclespawn_atv);
  level.vehiclespawnlocs = [];

  foreach(vehicleinfo in level.vehicleinfo) {
    if(vehicleinfo.refname == % "hash_21df6558fa3c728b") {
      if(level.mapname == "mp_farms2_gw" && level.localeid == "locale_9") {
        overrideorigin = [];
        overrideangles = [];
        overrideorigin[0] = (46022, 1039, 56);
        overrideangles[0] = (7, 289, 0);
        overrideorigin[1] = (47881, -1404, 115);
        overrideangles[1] = (8, 294, 0);
        overrideorigin[2] = (47970, -22545, -320);
        overrideangles[2] = (9, 105, 0);

        for(i = 0; i < overrideorigin.size; i++) {
          var_c413b6f6ae2492a3 = spawnStruct();
          var_c413b6f6ae2492a3.origin = overrideorigin[i];
          var_c413b6f6ae2492a3.angles = overrideangles[i];
          var_c413b6f6ae2492a3.script_noteworthy = "locale_9";
          var_c413b6f6ae2492a3.vehicletype = "veh9_mil_lnd_atv_physics_mp";
          vehicleinfo.vehiclespawns[vehicleinfo.vehiclespawns.size] = var_c413b6f6ae2492a3;
        }

        foreach(spawnpoint in vehicleinfo.vehiclespawns) {
          if(distancesquared(spawnpoint.origin, (53109, -8400, -710)) < 16384) {
            spawnpoint.origin = (46868, -457, 18);
            spawnpoint.angles = (11, 252, 0);
            continue;
          }

          if(distancesquared(spawnpoint.origin, (48215, -1671, 56)) < 16384) {
            spawnpoint.origin = (47906, -676, 55);
            spawnpoint.angles = (11, 309, 0);
          }
        }
      } else if(level.mapname == "mp_downtown_gw" && level.localeid == "locale_6") {
        overrideorigin = [];
        overrideangles = [];
        overrideorigin[0] = (17806, -20823, -110);
        overrideangles[0] = (11, 358, 0);
        overrideorigin[1] = (16109, -24057, -144);
        overrideangles[1] = (1, 90, 0);
        overrideorigin[2] = (18227, -704, -448);
        overrideangles[2] = (7, 266, 0);
        overrideorigin[3] = (19180, 332, -447);
        overrideangles[3] = (6, 298, 0);

        for(i = 0; i < overrideorigin.size; i++) {
          var_c413b6f6ae2492a3 = spawnStruct();
          var_c413b6f6ae2492a3.origin = overrideorigin[i];
          var_c413b6f6ae2492a3.angles = overrideangles[i];
          var_c413b6f6ae2492a3.script_noteworthy = "locale_6";
          var_c413b6f6ae2492a3.vehicletype = "veh9_mil_lnd_atv_physics_mp";
          vehicleinfo.vehiclespawns[vehicleinfo.vehiclespawns.size] = var_c413b6f6ae2492a3;
        }

        foreach(spawnpoint in vehicleinfo.vehiclespawns) {
          if(distancesquared(spawnpoint.origin, (18368, -21157, -107)) < 16384) {
            spawnpoint.origin = (16572, -19828, 86);
            spawnpoint.angles = (2, 55, 0);
            continue;
          }

          if(distancesquared(spawnpoint.origin, (19526, -15475, -97)) < 16384) {
            spawnpoint.origin = (19177, -15490, -116);
            spawnpoint.angles = (2, 64, 0);
          }
        }
      }
    }

    foreach(spawnpoint in vehicleinfo.vehiclespawns) {
      if(isDefined(game_utility::getlocaleid()) && isDefined(spawnpoint.script_noteworthy) && spawnpoint.script_noteworthy == level.localeid) {
        index = level.vehiclespawnlocs.size;
        level.vehiclespawnlocs[index] = spawnpoint;
        level.vehiclespawnlocs[index].refname = vehicleinfo.refname;
      }
    }
  }

  if(false) {
    foreach(loc in level.vehiclespawnlocs) {
      thread debug::drawline(loc.origin, loc.origin + (0, 0, 1500), 1000, (1, 0, 0));
    }
  }

  level.vehiclespawnlocs = arrayrandomize(level.vehiclespawnlocs);
  numtospawn = level.numnonrallyvehicles;

  if(!isDefined(level.numnonrallyvehicles)) {
    numtospawn = 25;
  }

  if(false) {
    for(i = 0; i < numtospawn; i++) {
      loc = level.vehiclespawnlocs[i];
      thread debug::drawline(loc.origin + (0, 0, 1500), loc.origin + (0, 0, 2500), 1000, (0, 1, 0));
    }
  }

  for(i = 0; i < numtospawn; i++) {
    loc = level.vehiclespawnlocs[i];

    if(isDefined(loc)) {
      vehicleinfo = level.vehicleinfo[loc.refname];
      [[vehicleinfo.spawncallback]](loc);
    }
  }
}

function vehiclespawn_atv(loc, faildata) {
  if(!isDefined(loc.angles)) {
    loc.angles = (0, randomfloat(360), 0);
  }

  spawndata = vehiclespawn_getspawndata(loc);
  return vehicle::spawn(%"hash_21df6558fa3c728b", spawndata, faildata);
}

function vehiclespawn_getspawndata(loc) {
  spawndata = spawnStruct();
  spawndata.origin = loc.origin;
  spawndata.angles = loc.angles;
  spawndata.spawntype = "GAME_MODE";
  spawndata.showheadicon = 1;
  return spawndata;
}

function function_b491a9663b287bce() {
  config = juggernaut::jugg_createconfig(level.streakglobals.streakbundles["juggernaut"].var_b35bb5546fa92f2c);
  health = getdvarint(@ "hash_be3134dff20f353a", 2000);
  config.maxhealth = health;
  config.startinghealth = health;
  juggernaut::function_2ef6e7bd444b89ea(config);
  return config;
}

function gamemodespawnprotectedcallback(eattacker, victim, idamage, objweapon, smeansofdeath, streakname) {
  spawnprotected = 0;

  if(eattacker.team == "axis" && weapon::iskillstreakweapon(objweapon.basename) && !weapon::weaponbypassspawnprotection(objweapon, streakname) && smeansofdeath != "MOD_MELEE") {
    spawnprotected = 1;
  }

  return spawnprotected;
}

function function_184b456a4be85327() {
  spawnpoint = getspawnpoint();
  setspawnpoint = spawn("script_model", spawnpoint.origin);
  setspawnpoint.playerspawnpos = spawnpoint.origin;
  setspawnpoint.playerspawnangles = spawnpoint.angles;
  setspawnpoint.notti = 0;
  setspawnpoint.issuper = 1;
  setspawnpoint.skipscriptable = 1;
  self.setspawnpoint = setspawnpoint;
}

function function_6e55f905329a7231() {
  self endon(#"disconnect");
  self notify(#"hash_4e2339ba7cd72cc3");
  self endon(#"hash_4e2339ba7cd72cc3");
  var_352816ba80788846 = 0;
  firstspawn = 1;

  while(true) {
    if(firstspawn) {
      self waittill(#"giveloadout");
    } else {
      self waittill(#"spawned");
    }

    if(self.pers["team"] == "allies") {
      continue;
    }

    if(var_352816ba80788846 < 2) {
      if(!var_352816ba80788846) {
        wait 5;
      }

      lower_message::setlowermessageomnvar("infect_super_tac_hint");
      wait 5;
      lower_message::setlowermessageomnvar("clear_lower_msg");
      var_352816ba80788846++;
      continue;
    }

    break;
  }
}

function function_558b081106d8c6e8() {
  var_80e3f99b37e0667c = getdvarint(@ "hash_71ea7a20ebc4487e", 0);
  return var_80e3f99b37e0667c;
}

function function_30abe90e031bf17(timer, dist) {
  self endon(#"death_or_disconnect");
  self endon(#"eliminated");
  level endon(#"game_ended");

  while(true) {
    var_b14d9eb55e3b14a5 = physics_spherecast(self.origin, self.origin, dist, physics_createcontents(["physicscontents_characterproxy"]), self, "physicsquery_any");

    if(var_b14d9eb55e3b14a5 == 1) {
      self playlocalsound("jup_infected_player_death_pulse");
      wait timer;
      continue;
    }

    wait 1;
  }
}

function function_d6a9567b8cac0fa4() {
  return false;
}

function function_91f5a744be64c1ee() {
  level flags::function_2f3408423ccc9b2e("prematch_done");
  level waittill(#"hash_10bce3ea93692ce3");

  if(isDefined(level.sharedfuncs[#"hash_324313b377c09f26"][#"hash_9f0b30c4b78eda59"])) {
    utility::callsharedfunc(#"hash_324313b377c09f26", #"hash_9f0b30c4b78eda59");
  }

  if(isDefined(level.gametypebundle.var_c9962eac7977bd0e)) {
    level thread function_938ca7d8adebbdb0();
  }

  if(isDefined(level.gametypebundle.var_56251b38df117440)) {
    level thread function_b5ced5bec219e3fe();
  }

  if(level.var_206b7613991179e2) {
    level._effect["specialExplosion"] = loadfxasset(level.gametypebundle.var_95af438b170b17d0.var_91b6e3fa51745266 ?? "");

    if(!isDefined(level.sharedfuncs[#"hash_324313b377c09f26"]["setSpecialProperties"])) {
      utility::registersharedfunc(#"hash_324313b377c09f26", #"setSpecialProperties", &function_8aa7fa570e6af4c0);
    }

    if(!isDefined(level.sharedfuncs[#"hash_324313b377c09f26"]["clearSpecialInfectedProperties"])) {
      utility::registersharedfunc(#"hash_324313b377c09f26", #"hash_a737b6f01ae79050", &clearSpecialInfectedProperties);
    }
  }

  utility::registersharedfunc(#"powerups", #"hash_e7549e3ca545d5cd", &function_635c76943270ed6f);
}

function function_938ca7d8adebbdb0() {
  self notify(#"hash_8a4a2a426050575b");
  self endon(#"hash_8a4a2a426050575b");
  self endon(#"game_ended");

  if(getdvarint(@ "hash_849a75fd426a67a6", 0)) {
    return;
  }

  level.var_5f281371b34720a5 = 1;
  wait level.gametypebundle.var_c9962eac7977bd0e;
  level.var_5f281371b34720a5 = 0;
}

function function_b5ced5bec219e3fe() {
  self notify(#"hash_a19c36f8a5678b3c");
  self endon(#"hash_a19c36f8a5678b3c");
  self endon(#"game_ended");
  wait level.gametypebundle.var_56251b38df117440;
  function_703efd797e085ac1();

  if(level.var_9d11bb38ac606962["axis"] == 1) {
    ontimelimit();
  }
}

function function_f6b0aca81fd1fec4(powerup_ref, victim) {
  if(level.var_5f281371b34720a5) {
    return false;
  }

  if(isDefined(level.sharedfuncs[#"hash_324313b377c09f26"]["checkShouldDrop"])) {
    if(!utility::callsharedfunc(#"hash_324313b377c09f26", #"checkShouldDrop")) {
      return false;
    }
  }

  if(isDefined(level.sharedfuncs[#"powerups"][#"hash_a25fdc7ee24539fb"])) {
    root = utility::callsharedfunc(#"powerups", #"hash_a25fdc7ee24539fb");
    var_80666b216a7f972 = root.powerups[powerup_ref];

    if(victim.team == "axis" && var_80666b216a7f972.var_ea83f93d1d359224) {
      return false;
    }
  }

  if(!isDefined(level.var_43fdf3329a92c06c.var_51fe5850b33d62b4[powerup_ref])) {
    level.var_43fdf3329a92c06c.var_51fe5850b33d62b4[powerup_ref] = 0;
  }

  level.var_43fdf3329a92c06c.var_51fe5850b33d62b4[powerup_ref]++;
  return true;
}

function function_1a0112191e3eb679(params) {
  victim = params.victim;

  if(victim.var_94b5dbf11cafc171) {
    if(!self.var_cc2577e030f91c82) {
      clearSpecialInfectedProperties();
    }

    if(level.gametypebundle.var_95af438b170b17d0.var_5b2ae8f75db98c79) {
      var_ef8fc5d47f6777a0 = getplayersinradius(victim.origin, level.gametypebundle.var_95af438b170b17d0.explosionradius ?? 500);

      foreach(player in var_ef8fc5d47f6777a0) {
        if(player.team == "axis" || !player::isreallyalive(player)) {
          continue;
        }

        player dodamage(level.gametypebundle.var_95af438b170b17d0.var_5b2ae8f75db98c79, victim.origin, victim, undefined, "MOD_EXPLOSIVE");
      }
    }

    if(level.gametypebundle.var_95af438b170b17d0.var_91b6e3fa51745266) {
      playFX(level._effect["specialExplosion"], victim.origin);
    }

    if(level.gametypebundle.var_95af438b170b17d0.var_e68c01e87fc73718) {
      namespace_26d230c726563961::function_28103d3430792dce(victim.origin, level.gametypebundle.var_95af438b170b17d0.var_e68c01e87fc73718);
    }
  }

  if(victim.team == "axis") {
    if(level.var_f616fa52ba357b3) {
      foreach(attacker in victim.attackers ?? [params.attacker]) {
        if(isalive(attacker) && attacker.team == "allies") {
          attacker function_e673953550ec21e1();
        }
      }
    }

    if(!isDefined(level.var_43fdf3329a92c06c.var_1d9c2a454567cd37)) {
      level.var_43fdf3329a92c06c.var_1d9c2a454567cd37 = 0;
    }

    level.var_43fdf3329a92c06c.var_1d9c2a454567cd37++;
  }

  victim.var_91fa21e6b0699c65 = 0;
}

function function_e673953550ec21e1() {
  if(self.var_91fa21e6b0699c65 >= 5) {
    return;
  }

  self.var_91fa21e6b0699c65++;

  if(self.var_91fa21e6b0699c65 - self.var_4896c8dd2a0bdbaa > 0) {
    namespace_69e3a436b5d8370e::function_65899efd82f98479(level.gametypebundle.awardtiers[self.var_91fa21e6b0699c65 - self.var_4896c8dd2a0bdbaa - 1]);
    self playlocalsound(#"hash_5c02a6742019f27c");
  }
}

function function_75fdd2a583e6271f() {
  for(i = 1; i <= level.gametypebundle.bonusitems.size; i++) {
    namespace_69e3a436b5d8370e::function_323d8c9159939a6d(i);
  }
}

function function_e8e092da245a4406(params) {
  if(level.var_f616fa52ba357b3) {
    if(self.var_91fa21e6b0699c65 > 0) {
      for(i = 0; i < self.var_91fa21e6b0699c65; i++) {
        namespace_69e3a436b5d8370e::function_70ef60e541542fcb(level.gametypebundle.awardtiers[i], 1);
      }
    }

    self.var_91fa21e6b0699c65 = 0;
    self.var_4896c8dd2a0bdbaa = 0;
    self setclientomnvar("ui_hide_bonus_widget", 0);

    if(self.var_94b5dbf11cafc171) {
      function_75fdd2a583e6271f();
      return;
    }
  }

  if(self.team == "axis") {
    if(level.var_f616fa52ba357b3) {
      self setclientomnvar("ui_hide_bonus_widget", 1);
    }

    function_d86d634b2129d342();
    return;
  }

  self.var_e8c071e4abe4facf = 0;
}

function function_635c76943270ed6f() {
  function_261c0421dd672b91();
}

function function_261c0421dd672b91() {
  if(self.team == "allies") {
    return;
  }

  if(self.var_94b5dbf11cafc171) {
    clearSpecialInfectedProperties();
  }

  menus::addtoteam("allies");
  function_9efe0a0a4a484d88();
  playerlogic::spawnpoint_setspawnpoint(self.origin, self.angles);
  self notify(#"faux_spawn");
  self.faux_spawn_stance = self getstance();
  perkpackage::function_a921047acdb4eb1f();
  waittillframeend();
  thread playerlogic::spawnplayer(1);
  level.var_c0691512e6403dce = arrayremove(level.var_c0691512e6403dce, self);
  self.movedtoinfected = undefined;
  function_ca1679d8ef3214ef(0);
  thread function_9f307a008c15e68b();
  level function_703efd797e085ac1();
  hud_message::showsplash("fix_up_powerup_pickup_splash");
}

function function_8aa7fa570e6af4c0() {
  self.var_94b5dbf11cafc171 = 1;
  properties = level.gametypebundle.var_95af438b170b17d0;
  self setclientomnvar("ui_use_alt_bonus_items", 1);

  if(properties.var_308ea6553e1810f1) {
    pbgpostfxbundlestart(self, properties.var_308ea6553e1810f1);
  }

  self.var_4a17c312a3e4a9f9 = properties.var_4c85e0abc60e914a ?? 0;
  self.var_75e9852ae1d2345f = properties.var_75e9852ae1d2345f ?? 0;

  if(self.var_75e9852ae1d2345f && !callback::exists(#"hash_2346898712859996", &function_fa0e6ab5ccfef701)) {
    callback::add(#"hash_2346898712859996", &function_fa0e6ab5ccfef701);
  }

  self.var_af6f88510527f004 = properties.outline;
  function_6b425b46cd07e841();

  if(properties.playerpart) {
    self setscriptablepartstate(properties.playerpart, properties.playerstate);
  }

  self.maxhealth = properties.maxhealth ?? self.maxhealth;
  function_26e6c7f95861d7d7(properties.maxhealth ?? self.maxhealth, 1);
  self.var_50937fdcf29f8297 = properties.headshotscalar ?? 1;

  if(!callback::exists(#"hash_652eb614ba902b3d", &function_50ff4ab83f650f10)) {
    callback::add(#"hash_652eb614ba902b3d", &function_50ff4ab83f650f10);
  }

  self.var_2e83c20b5dc7c13b = properties.movespeedscalar ?? 1;
}

function clearSpecialInfectedProperties() {
  self.var_94b5dbf11cafc171 = 0;
  properties = level.gametypebundle.var_95af438b170b17d0;
  self setclientomnvar("ui_use_alt_bonus_items", 0);
  self.var_4a17c312a3e4a9f9 = 0;
  self.var_75e9852ae1d2345f = 0;

  if(callback::exists(#"hash_2346898712859996", &function_fa0e6ab5ccfef701)) {
    callback::remove(#"hash_2346898712859996", &function_fa0e6ab5ccfef701);
  }

  self.var_af6f88510527f004 = undefined;
  outline::outlinedisable(self.friendlyoutlineid, self);
  outline::outlinedisable(self.var_e82835bccfbadc6d, self);

  if(properties.playerpart) {
    self setscriptablepartstate(properties.playerpart, #"super_fx_deactivate");
  }

  function_26e6c7f95861d7d7(level.gametypebundle.infectedmaxhealth, 1);
  self.var_50937fdcf29f8297 = undefined;

  if(callback::exists(#"hash_652eb614ba902b3d", &function_50ff4ab83f650f10)) {
    callback::remove(#"hash_652eb614ba902b3d", &function_50ff4ab83f650f10);
  }

  self.var_2e83c20b5dc7c13b = undefined;
}

function function_6b425b46cd07e841() {
  if(self.var_af6f88510527f004) {
    outline::_hudoutlineviewmodelenable(self.var_af6f88510527f004, 0);
    self.friendlyoutlineid = outline::outlineenableforteam(self, self.team, self.var_af6f88510527f004, "level_script", undefined, 1);
    self.var_e82835bccfbadc6d = outline::outlineenableforteam(self, team_utility::getotherteam(self.team), self.var_af6f88510527f004, "level_script", undefined, 1);
  }
}

function function_50ff4ab83f650f10(params) {
  attacker = params.eattacker;
  victim = params.victim;
  meansofdeath = params.smeansofdeath;
  damage = params.idamage;
  hitlocation = params.shitloc;

  if(!isDefined(attacker) || !isDefined(victim) || !isDefined(meansofdeath) || !isDefined(victim.var_50937fdcf29f8297)) {
    return;
  }

  if(attacker == victim || level.teambased && attacker.team == victim.team) {
    return;
  }

  if(!damage_utility::isheadshot(hitlocation, meansofdeath, attacker)) {
    return;
  }

  damage *= victim.var_50937fdcf29f8297;
  params.idamage = damage;
}

function function_fa0e6ab5ccfef701(params) {
  attacker = params.eattacker;
  victim = params.victim;
  damage = params.idamage;
  meansofdeath = params.smeansofdeath;

  if(!isDefined(attacker) || !isDefined(victim) || !isDefined(attacker.var_75e9852ae1d2345f)) {
    return;
  }

  if(meansofdeath == "MOD_MELEE" && attacker.var_75e9852ae1d2345f && player_utility::playersareenemies(attacker, victim)) {
    damage = victim.maxhealth;
  }

  params.idamage = damage;
}