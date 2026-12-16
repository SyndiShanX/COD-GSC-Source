/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\havoc.gsc
******************************************/

#using script_26f5997b01261edd;
#using script_2bf5529af94c9a0;
#using script_2ca476d6cde2b048;
#using script_353e34c229ca1589;
#using script_400030cfadc03f31;
#using scripts\mp\common\equipment\snapshot_grenade.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_5c71abbf7c9f54bc;
#using script_6995a3eb7d571a9f;
#using script_734dce84c468439b;
#using script_762e73cd6088bff;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\class;
#using scripts\mp\cranked;
#using scripts\mp\damagefeedback;
#using scripts\mp\equipment;
#using scripts\mp\flags;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\common;
#using scripts\mp\gametypes\gun;
#using scripts\mp\gametypes\war;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\spawnlogic;

#namespace havoc;

function main() {
  if(getDvar(@ "g_mapname") == "mp_background") {
    return;
  }

  level.var_47e4ed2b82915eb9 = [];
  level.var_60c87baf3b4ac24f = getdvarint(@ "hash_229f46b375f83420", 75);
  globallogic::init();
  globallogic::setupcallbacks();
  allowed[0] = game_utility::getgametype();
  gameobjects::main(allowed);
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  updategametypedvars();
  function_4b6050ac3dba7698();
  level.teambased = 1;
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &getspawnpoint;
  level.onnormaldeath = &onnormaldeath;
  level.onsuicidedeath = &onsuicidedeath;
  level.onteamchangedeath = &onsuicidedeath;
  level.modeonspawnplayer = &onspawnplayer;
  level.var_f5062c36d13e920c = 1;
  level.var_d448c1abfcfe4987 = [];

  setdevdvarifuninitialized(@ "hash_97c9e7f247669d0a", 0);
  setdevdvarifuninitialized(@ "hash_20d78d09742ab023", "<dev string:x24>");
  setdevdvarifuninitialized(@ "hash_d3324e2adafbcfa9", "<dev string:x24>");

  if(game_utility_mp::matchmakinggame()) {
    level.shouldgamelobbyremainintact = &shouldgamelobbyremainintact;
  }
}

function function_4b6050ac3dba7698() {
  game["dialog"]["gametype"] = "iw9_havc_mode_uktl_name";
  game["dialog"]["mod_incoming"] = "havoc_mod_incoming";
  game["dialog"]["mod_activated"] = "havoc_mod_activated";
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  gun::initializematchrules();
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
    game_utility_mp::setobjectivetext(entry, &"objectives/havoc");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/havoc");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/havoc_score");
    }

    game_utility_mp::setobjectivehinttext(entry, &"objectives/havoc_hint");
  }

  initspawns();
  level.disablepersonalnuke = 1;
  level.var_f4b0dd42d71621b2 = 1;
  function_cfb1584acb49187f();
  function_37d1d5d3603a7d0a();
  function_6b68cf03592aad87();
  function_efcd437a52923547();
  function_d1144775d35b0934();
  level thread function_20c971997f98a297();
  level thread function_4f86079f1b03c068();

  level thread function_8c0fe4d63de67ac0();
  level thread function_9897970f39db0ebd();
}

function function_cfb1584acb49187f() {
  level.havoc_tweakables = [];
  function_dbdd98eefc6fc87c(@ "scr_loadoutperksoff", 1);
  function_dbdd98eefc6fc87c(@ "perk_package_enabled", 0);
  function_dbdd98eefc6fc87c(@ "scr_showperksonspawn", 0);
  function_dbdd98eefc6fc87c(@ "bg_falldamageminheight", 225, 1);
  function_dbdd98eefc6fc87c(@ "hash_f1b2bd0a1fa58a73", 0, 1);
  function_dbdd98eefc6fc87c(@ "hash_e24449fefa8b30ab", 1, 1);
  function_dbdd98eefc6fc87c(@ "hash_c0f3f80ec94308d1", 0, 1);
  function_dbdd98eefc6fc87c(@ "bg_bristotallynormal", 0, 1);
  function_dbdd98eefc6fc87c(@ "hash_2f4cf62df1af9a6", 125, 1);
  function_dbdd98eefc6fc87c(@ "hash_622ac697efdc8f3c", 80, 1);
  function_dbdd98eefc6fc87c(@ "scr_team_fftype", 0, 1);
  function_dbdd98eefc6fc87c(@ "scr_team_teamkillspawndelay", 0, 1);
}

function function_37d1d5d3603a7d0a() {
  level.havoc_mods = [];
  level.var_86d6e1ec36e8fb2f = [];
  level.var_f645d9b684d3e6b7 = [];
  level.var_b501209bd3051482 = 0;
  level.var_75978f9847d35d93 = [];
  level.var_647932689977f384 = getdvarint(@ "hash_2f01a491b1940657", 5);
  level.var_ef0eba2b6ea271b0 = int(level.var_60c87baf3b4ac24f - level.var_60c87baf3b4ac24f / level.var_647932689977f384);
  level.var_cbe866d88e2eb4d9 = getdvarint(@ "hash_c8f0ab916692bfbb", int(level.var_ef0eba2b6ea271b0 / level.var_647932689977f384));
  newscorethreshold = level.var_cbe866d88e2eb4d9;

  for(i = 0; i < function_efd9c3d8e10b92a5(); i++) {
    level.var_75978f9847d35d93[level.var_75978f9847d35d93.size] = newscorethreshold;
    newscorethreshold += level.var_cbe866d88e2eb4d9;
  }

  setomnvar("ui_havoc_show_mod", -1);
  setomnvar("ui_havoc_threshold_progress", 0);
  setomnvar("ui_havoc_score_threshold", level.var_b501209bd3051482);
  setomnvar("ui_havoc_mod_status_1", -1);
  setomnvar("ui_havoc_mod_status_2", -1);
  setomnvar("ui_havoc_mod_status_3", -1);
  setomnvar("ui_havoc_mod_status_4", -1);
  setomnvar("ui_havoc_mod_status_5", -1);
  var_ab5d3617134061a2 = getscriptbundle(level.projectbundle.havocmods);

  foreach(moditem in var_ab5d3617134061a2.mods) {
    modindex = moditem.index;
    modcategory = moditem.type;
    modref = moditem.ref;
    modrestore = moditem.restoreonspawn;
    var_e9c97bf8dd06d6d5 = moditem.requiredmod;
    var_d402ad2078f87ce = moditem.incompatiblemod;
    function_b2f0931a44d9d566(modindex, modcategory, modref, modrestore, var_e9c97bf8dd06d6d5, var_d402ad2078f87ce);
  }
}

function function_6b68cf03592aad87() {
  level.havoc_perks = [];
  level.havoc_perks["havoc_flame_on"] = "specialty_fastreload";
  level.havoc_perks["havoc_third_person"] = "specialty_third_person";
  level.havoc_perks["havoc_silent_assassin"] = "specialty_commando";
}

function function_efcd437a52923547() {
  level.ladderindex = dvars::dvarintvalue("ladderIndex", 1, 1, 6);
  gun::function_a412f4ddef3cec7d();
  level.var_eabbce8e397da42d = [];

  for(i = 0; i < 50; i++) {
    var_7ed3352b779bf81e = function_9b3be6217248651e();

    if(var_7ed3352b779bf81e.size == 0) {
      break;
    }

    randomcategory = var_7ed3352b779bf81e[randomint(var_7ed3352b779bf81e.size)];
    weapondata = gun::function_a2141e5b0ed7b293(randomcategory);
    weaponobj = gun::function_d3f34a8855cf982f(weapondata);

    if(isnullweapon(weaponobj)) {
      iprintln("<dev string:x25>" + randomcategory);

      continue;
    }

    level.var_eabbce8e397da42d[level.var_eabbce8e397da42d.size] = weaponobj;
  }
}

function function_9b3be6217248651e() {
  validcategories = [];

  foreach(categoryref, category in level.weaponcategories) {
    if(category.size > 0 && categoryref != "rand_knife_end") {
      validcategories[validcategories.size] = categoryref;
    }
  }

  return validcategories;
}

function function_d1144775d35b0934() {
  function_504d7c104be18991("havoc_ammo_feeder", &function_d38aabff4aae6aef);
  function_504d7c104be18991("havoc_cranked", &function_b034f40fc41d92f1);
  function_504d7c104be18991("havoc_equip_mayhem", &function_ed1ace92fd9c8cf2);
  function_504d7c104be18991("havoc_kill_snap", &function_5f92eb592f21f43d);
  function_504d7c104be18991("havoc_lucky_killstreak", &function_456db43372e96319);
  function_504d7c104be18991("havoc_semtex_surprise", &function_25d9fcc52827bad2);
  function_504d7c104be18991("havoc_hero_drop", &function_aad7e37c72ef9bdc);
  function_504d7c104be18991("havoc_eyes_on", &function_823256be6dc72442);
  function_504d7c104be18991("havoc_headshot_only", &function_1d1bd489d3f74d81);
  function_504d7c104be18991("havoc_low_gravity", &function_2ebf20822ef4abbb);
  function_504d7c104be18991("havoc_third_person", &function_64022f3936807b6f);
  function_504d7c104be18991("havoc_gun_cycle", &function_41d679b983b5a3b5);
  function_504d7c104be18991("havoc_flame_on", &function_cf2f37e8112686bd);
  function_504d7c104be18991("havoc_system_reroll", &function_279862931f58f52a);

  foreach(modcategoryindex, modcategory in level.havoc_mods) {
    foreach(var_b02d949976f272ad, modstruct in modcategory) {
      if(isDefined(modstruct.func)) {
        continue;
      }

      level.havoc_mods[modcategoryindex][var_b02d949976f272ad] = undefined;
    }
  }
}

function function_504d7c104be18991(ref, triggerfunc) {
  if(function_ba4668892322fc69(ref)) {
    return;
  }

  category = function_370db118a2f12f36(ref);

  if(!isDefined(category)) {
    iprintln("<dev string:x5f>" + ref + "<dev string:x76>");

    function_b2f0931a44d9d566(level.havoc_mods[category][ref].size, "player", ref, 0, "none");
  }

  level.havoc_mods[category][ref].func = triggerfunc;
}

function function_ba4668892322fc69(modref) {
  var_9ff75b0295603c03 = getDvar(@ "hash_d3324e2adafbcfa9", "");

  if(var_9ff75b0295603c03 != "") {
    modtokens = strtok(var_9ff75b0295603c03, ",");

    foreach(mod in modtokens) {
      if(issubstr(modref, mod)) {
        return true;
      }
    }
  }

  return false;
}

function function_9a28bb4641d07aec(category, ref, modinfo) {
  if(!(isDefined(category) && isDefined(ref))) {
    iprintln("<dev string:x98>");

    return;
  }

  function_bf2c0abc3839b3ad(modinfo);

  if(category == "weapon" || category == "end") {
    level.havoc_mods[category] = [];
    return;
  }

  level.havoc_mods[category][ref] = undefined;
}

function function_9cde914b41c4a109(modinfo) {
  if(!modinfo.restoreonspawn) {
    return;
  }

  level.var_86d6e1ec36e8fb2f[modinfo.id] = modinfo;
}

function function_bf2c0abc3839b3ad(modinfo) {
  if(level.var_b501209bd3051482 > 0) {
    setomnvar("ui_havoc_mod_status_" + level.var_b501209bd3051482, modinfo.id);
  }

  level.var_f645d9b684d3e6b7[modinfo.id] = modinfo;
  level.var_d448c1abfcfe4987[level.var_b501209bd3051482] = modinfo.id;
}

function function_20c971997f98a297() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_done");
  wait 5;
  function_8bc2d2f627bbd5a3(0, 0, 1);
  previoushighscore = 0;
  scorecounter = 0;

  while(true) {
    [highestteam, highestscore] = gamescore::gethighestscore();

    if(highestscore > previoushighscore) {
      scorediff = highestscore - previoushighscore;
      scorecounter += scorediff;
      previoushighscore = highestscore;
    }

    thresholdprogress = scorecounter / function_507bae43cb6da3c3();
    setomnvar("ui_havoc_threshold_progress", thresholdprogress);
    thresholdlimit = function_507bae43cb6da3c3();

    if(scorecounter >= thresholdlimit) {
      scorediff = scorecounter - thresholdlimit;
      scorecounter = scorediff;
      function_8bc2d2f627bbd5a3(0, 1, 0);

      if(function_597a01e3492331ac() >= function_efd9c3d8e10b92a5()) {
        break;
      }
    }

    waitframe();
  }
}

function function_efd9c3d8e10b92a5() {
  return level.var_647932689977f384;
}

function function_507bae43cb6da3c3() {
  return level.var_cbe866d88e2eb4d9;
}

function function_cbb7ee582c063248() {
  return level.var_75978f9847d35d93[level.var_b501209bd3051482];
}

function function_e2b807d1a5e07a1() {
  return level.var_ef0eba2b6ea271b0;
}

function function_597a01e3492331ac() {
  return level.var_b501209bd3051482;
}

function function_dc5f8062cae8be24(settodefault) {
  level.var_b501209bd3051482++;

  if(settodefault) {
    level.var_b501209bd3051482 = 0;
  }

  setomnvar("ui_havoc_score_threshold", level.var_b501209bd3051482);
}

function function_6f9b1142f02872b5(curscore) {
  nextscorethreshold = level.var_75978f9847d35d93[level.var_b501209bd3051482];
  return curscore >= nextscorethreshold;
}

function function_8bc2d2f627bbd5a3(var_7e2513067b7934d7, var_ec3969962fc058b, var_250c2d367b4b81e1) {
  function_dc5f8062cae8be24();
  function_da5e08e9c16677ce(var_7e2513067b7934d7, var_ec3969962fc058b, var_250c2d367b4b81e1);
}

function function_da5e08e9c16677ce(var_7e2513067b7934d7, var_ec3969962fc058b, var_250c2d367b4b81e1) {
  modcategory = function_e7f4cad8bbef70e7();

  if(isDefined(modcategory)) {
    modlist = level.havoc_mods[modcategory];
    modref = undefined;

    if(isDefined(modlist)) {
      modref = function_54e0f44abbf21de1(modcategory);
    } else {
      iprintln("<dev string:xb5>");
    }

    level thread function_8de8ab29bff91d30(modcategory, modref, var_7e2513067b7934d7, var_ec3969962fc058b, var_250c2d367b4b81e1);
    return;
  }

  iprintln("<dev string:xdb>");
}

function function_8de8ab29bff91d30(modcategory, modref, var_7e2513067b7934d7, var_ec3969962fc058b, var_250c2d367b4b81e1) {
  level endon(#"game_ended");

  if(!(isDefined(modcategory) && isDefined(modref))) {
    iprintln("<dev string:x105>");

    return;
  }

  var_ce7066ae79f50ec5 = function_c1563b805481e930(modcategory, modref);

  if(isDefined(var_ce7066ae79f50ec5)) {
    modid = function_1606c590748f685d(modref);
    function_9a28bb4641d07aec(modcategory, modref, var_ce7066ae79f50ec5);
    function_9cde914b41c4a109(var_ce7066ae79f50ec5);
    currentthreshold = level.var_b501209bd3051482;

    iprintln("<dev string:x123>" + modcategory + "<dev string:x14a>" + modref);

    var_e1d082ebd0c16d76 = spawn("script_origin", (0, 0, 0));
    var_e1d082ebd0c16d76 hide();

    if(!var_7e2513067b7934d7) {
      timer = 3;

      if(var_ec3969962fc058b) {
        function_67044ff6d050f86d("mod_incoming");
      }

      setomnvar("ui_havoc_countdown_time", gettime() + timer * 1000);
      var_6cc99932f3d03adc = 0;
      var_da99ef1ad40a4fe9 = 0;
      var_e1d082ebd0c16d76 playSound("ui_mp_havoc_timer");

      while(var_da99ef1ad40a4fe9 < timer) {
        var_6cc99932f3d03adc += level.framedurationseconds;
        var_da99ef1ad40a4fe9 += level.framedurationseconds;
        progress = clamp(1 - var_da99ef1ad40a4fe9 / timer, 0, 1);
        setomnvar("ui_havoc_countdown_progress", progress);

        if(var_6cc99932f3d03adc >= 1) {
          var_6cc99932f3d03adc = 0;
          var_e1d082ebd0c16d76 playSound("ui_mp_havoc_timer");
        }

        waitframe();
      }
    }

    if(isDefined(var_e1d082ebd0c16d76)) {
      var_e1d082ebd0c16d76 delete();
    }

    setomnvar("ui_havoc_show_mod", modid);
    hud_util::showsplashtoall(modref);

    if(var_250c2d367b4b81e1) {
      function_67044ff6d050f86d("mod_activated");
    }

    switch (modcategory) {
      case #"hash_611825599f1b56f9":
        function_d42a672e0e60f64(modid, var_ce7066ae79f50ec5.func);
        break;
      case #"hash_27124c6c97ccffa1":
        if(modref == "havoc_gun_cycle") {
          function_d42a672e0e60f64(modid, var_ce7066ae79f50ec5.func);
          break;
        }
      case #"hash_87d1443ef2805760":
      case #"hash_e0788d0d9af05c73":
      case #"hash_ed49946bfff8e78a":
        level[[var_ce7066ae79f50ec5.func]]();
        break;
    }

    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      player setclientomnvar("ui_match_start_countdown", 0);
    }

    return;
  }

  iprintln("<dev string:x152>" + modcategory + "<dev string:x188>" + modref + "<dev string:x193>");
}

function function_8c0fe4d63de67ac0() {
  level endon(#"game_ended");

  while(true) {
    var_1e3844e12b196386 = getdvarint(@ "hash_97c9e7f247669d0a", 0);

    if(var_1e3844e12b196386) {
      level waittill(#"hash_9de884806afdacb6", attacker);
      function_da5e08e9c16677ce(0, 1, 0);
    }

    waitframe();
  }
}

function function_9897970f39db0ebd(modref) {
  level endon(#"game_ended");

  while(true) {
    var_944043dffb94b9db = getDvar(@ "hash_20d78d09742ab023", "<dev string:x24>");

    if(var_944043dffb94b9db != "<dev string:x24>") {
      modref = var_944043dffb94b9db;
      modcategory = function_370db118a2f12f36(modref);
      level thread function_8de8ab29bff91d30(modcategory, modref, 1, 0, 1);
      setdevdvar(@ "hash_20d78d09742ab023", "<dev string:x24>");
    }

    waitframe();
  }
}

function function_d42a672e0e60f64(modid, callbackfunc) {
  level.var_47e4ed2b82915eb9[modid] = callbackfunc;
}

function function_d38aabff4aae6aef(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  if(!isPlayer(attacker)) {
    return;
  }

  if(iskillstreakweapon) {
    return;
  }

  if(!weapon::isprimaryweapon(objweapon)) {
    return;
  }

  var_83a8675f9e45e80d = attacker getweaponammoclip(objweapon);
  var_28812d2df3fed49f = attacker getweaponammostock(objweapon);
  var_6021453cd8e527b4 = weaponclipsize(objweapon);
  var_2445818144778c8a = int(var_6021453cd8e527b4 - var_83a8675f9e45e80d);
  var_4422d3d54ebe5371 = int(min(var_28812d2df3fed49f, var_2445818144778c8a));

  if(getdvarint(@ "hash_da5503bd54dfb308") != 0) {
    logstring("havoc_mod_ammoFeed attacker:" + attacker.name + " victim:" + victim.name + " currentClipAmount:" + var_83a8675f9e45e80d + " currentStockAmount:" + var_28812d2df3fed49f + " refillClipAmount:" + var_6021453cd8e527b4 + " ammoFromStock:" + var_2445818144778c8a + " ammoToRefill:" + var_4422d3d54ebe5371);
  }

  if(var_4422d3d54ebe5371 > 0) {
    attacker setweaponammoclip(objweapon, var_6021453cd8e527b4);
    attacker setweaponammostock(objweapon, var_28812d2df3fed49f - var_4422d3d54ebe5371);
    attacker damagefeedback::hudicontype("ammofeeder");
    attacker playlocalsound("iw9_support_box_use");
  }
}

function function_28bea105496b9050(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  if(!isDefined(victim)) {
    return;
  }
}

function function_a00af0bffb9afbbc(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {}

function function_b034f40fc41d92f1(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  if(!isPlayer(attacker)) {
    return;
  }

  if(isDefined(attacker.cranked) && attacker.cranked) {
    attacker cranked::setcrankedplayerbombtimer(#"kill");
  } else {
    attacker cranked::oncranked(undefined, attacker);
  }

  attacker thread function_a6617fafa794beeb();
}

function function_a6617fafa794beeb() {
  self endon(#"disconnect");
  self notify(#"hash_591cd9dd87519958");
  self endon(#"hash_591cd9dd87519958");
  level endon(#"game_ended");
  utility::waittill_any("death", "last_stand_enter");
  cranked::cleanupcrankedplayertimer();
}

function function_ed1ace92fd9c8cf2(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  if(!isDefined(attacker)) {
    return;
  }

  primaryequip = attacker equipment_mp::getcurrentequipment("primary");
  secondaryequip = attacker equipment_mp::getcurrentequipment("secondary");

  if(isDefined(primaryequip)) {
    attacker equipment_mp::giveequipment(primaryequip, "primary");
  }

  if(isDefined(secondaryequip)) {
    attacker equipment_mp::giveequipment(secondaryequip, "secondary");
  }
}

function function_5f92eb592f21f43d(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  if(!(isDefined(victim) && isDefined(attacker))) {
    return;
  }

  equipmentbundle = equipment_mp::function_c90a9aa89b223dd7("equip_snapshot_grenade");
  attacker thread snapshot_grenade::snapshot_grenade_watch_flight(victim.origin, undefined, undefined, undefined, equipmentbundle);
}

function function_456db43372e96319(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  if(!isDefined(attacker)) {
    return;
  }

  if(!isDefined(attacker.var_6e0a1cd6811664bb)) {
    attacker.var_6e0a1cd6811664bb = 1;
  } else {
    attacker.var_6e0a1cd6811664bb++;
  }

  if(getdvarint(@ "hash_dbd2a5053cb970a0", 0) != 0) {
    logstring("havoc_mod_luckyKillstreak attack:" + attacker.name + " victim:" + victim.name + " havoc_kill_streak:" + attacker.var_6e0a1cd6811664bb);
  }

  if(attacker.var_6e0a1cd6811664bb < 3) {
    return;
  }

  var_cc2f146aee8a6479 = 0;

  if(isDefined(attacker.var_bb087992e69bbff3)) {
    attacker killstreaks::removekillstreak(var_cc2f146aee8a6479);
  }

  var_5abe547aea53662b = [];
  var_b8eb4c15aaa202f2 = getDvar(@ "hash_42131082bf36147", "");

  if(var_b8eb4c15aaa202f2 != "") {
    var_af972644045789e0 = strtok(var_b8eb4c15aaa202f2, ",");

    foreach(killstreakname in var_af972644045789e0) {
      var_5abe547aea53662b[var_5abe547aea53662b.size] = killstreakname;
    }
  }

  var_4df919eda4a9baa4 = airdrop::getrandomkillstreak();
  attacker killstreaks::awardkillstreak(var_4df919eda4a9baa4, "other", undefined, undefined, undefined, var_cc2f146aee8a6479);
  attacker hud_message::showkillstreaksplash(var_4df919eda4a9baa4, 4);
  attacker.var_6e0a1cd6811664bb = undefined;
  attacker.var_bb087992e69bbff3 = var_4df919eda4a9baa4;
  attacker thread function_a871abd2bf6991bc();

  if(getdvarint(@ "hash_dbd2a5053cb970a0", 0) != 0) {
    logstring("havoc_mod_luckyKillstreak attack:" + attacker.name + " streak:" + var_4df919eda4a9baa4);
  }
}

function function_a871abd2bf6991bc() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self notify(#"hash_eccccb0248d5d562");
  self endon(#"hash_eccccb0248d5d562");
  self waittill(#"streak_activated");
  self.var_bb087992e69bbff3 = undefined;
}

function function_25d9fcc52827bad2(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  if(!isDefined(victim) && !isDefined(attacker)) {
    return;
  }

  victim thread function_734e480168bce8ee(attacker);
}

function function_734e480168bce8ee(attacker) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  mindistance = 0;
  maxdistance = 300;
  grenadeorigin = self gettagorigin("j_mainroot");

  for(i = 0; i < 3; i++) {
    randdist = mindistance + randomint(maxdistance - mindistance);
    randangle = randomint(360);
    x = grenadeorigin[0] + randdist * cos(randangle);
    y = grenadeorigin[1] + randdist * sin(randangle);
    z = grenadeorigin[2];
    grenadegoal = (x, y, z);
    launchvelocity = grenadegoal - grenadeorigin;
    grenade = attacker utility::callsharedfunc(#"weapons", #"_launchgrenade", "equip_semtex", grenadeorigin, launchvelocity, randomfloatrange(2, 2.25));

    if(getdvarint(@ "hash_f8dd1815d5d00129", 0) != 0) {
      logstring("havoc_mod_semtexSurprise_internal grenade:" + grenade.origin);
    }

    wait 0.05;
  }
}

function function_41d679b983b5a3b5(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  if(!weapon_utility::isbulletweapon(objweapon) && !weapon_utility::function_c1972d0d01397a22(objweapon)) {
    return;
  }

  var_ba7d2b302d6ae466 = attacker function_d52239ddc61c9253();
  attacker inventory_utility::_giveweapon(var_ba7d2b302d6ae466, undefined, undefined, 1);
  curattackerweapon = attacker getcurrentweapon();

  if(!isnullweapon(curattackerweapon)) {
    attacker inventory_utility::_takeweapon(curattackerweapon);
  }

  attacker thread inventory_utility::domonitoredweaponswitch(var_ba7d2b302d6ae466);
}

function function_d52239ddc61c9253() {
  validweapons = [];

  foreach(weapon in level.var_eabbce8e397da42d) {
    if(weapon.basename == "none") {
      continue;
    }

    if(self getcurrentweapon() == weapon) {
      continue;
    }

    validweapons[validweapons.size] = weapon;
  }

  return validweapons[randomint(validweapons.size)];
}

function function_cf2f37e8112686bd(playeroverride) {
  if(isDefined(playeroverride)) {
    playeroverride function_8d8793e06deec19b();
    return;
  }

  foreach(player in level.players) {
    if(!isDefined(player) || !player::isreallyalive(player)) {
      continue;
    }

    player function_8d8793e06deec19b();
  }
}

function function_8d8793e06deec19b() {
  currentweapons = self getweaponslistprimaries();

  foreach(weapon in currentweapons) {
    if(isDefined(weapon)) {
      inventory_utility::_takeweapon(weapon);
    }
  }

  perk::giveperk("specialty_fastreload");
  thread function_6fe63b4d3b357a57();
}

function function_6fe63b4d3b357a57(weaponobj) {
  self endon(#"death_or_disconnect");
  weaponobj = weapon::buildweapon("iw9_dm_crossbow", ["ammo_bolt_mol"]);
  inventory_utility::_giveweapon(weaponobj);
  thread function_164f098c772f9b4f(weaponobj);
  thread havoc_switchtoweapon(weaponobj);
}

function function_164f098c772f9b4f(crossbowweapon) {
  self endon(#"death_or_disconnect");
  stockammo = self getweaponammostock(crossbowweapon);

  while(true) {
    self waittill(#"weapon_fired", objweapon);

    if(isDefined(objweapon) && objweapon != crossbowweapon) {
      continue;
    }

    self setweaponammostock(crossbowweapon, stockammo);
  }
}

function function_3c246b5ebea84a09(playeroverride) {
  if(isDefined(playeroverride)) {
    return;
  }

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    player perk::giveperk("specialty_commando");
  }
}

function function_6feef8f18826e9eb(playeroverride) {
  if(isDefined(playeroverride)) {
    playeroverride function_e7f889239b2b21c5();
    return;
  }

  level.blastshieldclamp = dvars::getfloatproperty(@ "perk_blastshieldclamphp", 0.8) * 30;
  level.maxallowedteamkills = -1;
  function_dbdd98eefc6fc87c(@ "scr_team_fftype", 1, 0, "havoc_fragile");
  function_dbdd98eefc6fc87c(@ "scr_team_teamkillspawndelay", 0, 0, "havoc_fragile");

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    player function_e7f889239b2b21c5();
  }
}

function function_e7f889239b2b21c5() {
  if(player::isreallyalive(self)) {
    currenthealth = self.health;

    if(self.health > 30) {
      self.health = 30;
    }

    self.maxhealth = 30;
  }
}

function function_aad7e37c72ef9bdc(playeroverride) {
  if(isDefined(playeroverride)) {
    playeroverride thread function_d169573eaa504cbc();
    return;
  }

  function_dbdd98eefc6fc87c(@ "bg_falldamageminheight", 50, 0, "havoc_hero_drop");
  function_dbdd98eefc6fc87c(@ "hash_f1b2bd0a1fa58a73", 1, 0, "havoc_hero_drop");
  function_dbdd98eefc6fc87c(@ "hash_e24449fefa8b30ab", 0, 0, "havoc_hero_drop");

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    player thread function_d169573eaa504cbc();
  }
}

function function_d169573eaa504cbc() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"hash_76158f9795c6f611");
    self radiusdamage(self.origin, 256, 100, 100, self, "MOD_CRUSH", "high_jump_mp");
    thread function_cb123f0f64c2bf98();
  }
}

function function_cb123f0f64c2bf98() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self setscriptablepartstate("heroDiveVfx", "impact", 0);
  utility::waittill_any_timeout(1, "death");
  self setscriptablepartstate("heroDiveVfx", "off", 0);
}

function function_5580551000373dd8() {}

function function_823256be6dc72442() {
  if(isbrgamemode()) {
    foreach(team in level.teamnamelist) {
      uav::uav_setteamradarstrength(team, level.uavdirectionalid);
      level.activeadvanceduavs[team]++;
    }

    return;
  }

  uav::uav_setteamradarstrength("allies", level.uavdirectionalid);
  level.activeadvanceduavs["allies"]++;
  uav::uav_setteamradarstrength("axis", level.uavdirectionalid);
  level.activeadvanceduavs["axis"]++;
}

function function_19559a30589013f8() {
  if(isbrgamemode()) {
    foreach(team in level.teamnamelist) {
      level.activeadvanceduavs[team]--;
      uav::uav_setteamradarstrength(team);
    }

    return;
  }

  level.activeadvanceduavs["allies"]--;
  uav::uav_setteamradarstrength("allies");
  level.activeadvanceduavs["axis"]--;
  uav::uav_setteamradarstrength("axis");
}

function function_1d1bd489d3f74d81() {
  function_dbdd98eefc6fc87c(@ "hash_c0f3f80ec94308d1", 1, 0, "havoc_headshot_only");
}

function function_2ebf20822ef4abbb() {
  var_342288e5df23fe53 = getdvarint(@ "hash_2eb4f85685c75984", 300);
  var_467aa067fb39a209 = getdvarint(@ "hash_9483f9faa1b9a281", 80);
  function_dbdd98eefc6fc87c(@ "bg_bristotallynormal", 1, 0, "havoc_low_gravity");
  function_dbdd98eefc6fc87c(@ "hash_2f4cf62df1af9a6", var_342288e5df23fe53, 0, "havoc_low_gravity");
  function_dbdd98eefc6fc87c(@ "hash_622ac697efdc8f3c", var_467aa067fb39a209, 0, "havoc_low_gravity");
}

function function_2dc6c8101f7de88a() {}

function function_64022f3936807b6f(playeroverride) {
  if(isDefined(playeroverride)) {
    playeroverride perk::giveperk("specialty_third_person");
    return;
  }

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    player perk::giveperk("specialty_third_person");
  }
}

function function_279862931f58f52a() {
  function_7b2945247d674319(1);
  level thread function_cc092942d28d53a6();
}

function function_cc092942d28d53a6() {
  level endon(#"game_ended");

  for(i = 0; i < 5; i++) {
    wait 4;
    function_8bc2d2f627bbd5a3(1, 0, 0);
  }
}

function function_b2f0931a44d9d566(modindex, modcategory, modref, modrestore, var_e9c97bf8dd06d6d5, var_d402ad2078f87ce) {
  newmod = spawnStruct();
  newmod.id = int(modindex);
  newmod.category = modcategory;
  newmod.ref = modref;
  newmod.restoreonspawn = isstring(modrestore) ? utility::string_to_bool(modrestore) : modrestore;
  newmod.threshold = function_1f35af4c7d97431e(modcategory, modref);
  newmod.var_ac5d3ac8f301a78b = var_e9c97bf8dd06d6d5;
  newmod.var_848e53215f9e5cde = var_d402ad2078f87ce;
  newmod.skip = 0;
  level.havoc_mods[modcategory][modref] = newmod;
}

function function_1f35af4c7d97431e(modcategory, modref) {
  modthreshold = 0;

  if(modref == "havoc_third_person") {
    return 4;
  }

  switch (modcategory) {
    case #"hash_611825599f1b56f9":
    case #"hash_87d1443ef2805760":
    case #"hash_e0788d0d9af05c73":
      modthreshold = 0;
      break;
    case #"hash_27124c6c97ccffa1":
      modthreshold = 4;
      break;
    case #"hash_ed49946bfff8e78a":
      modthreshold = 5;
      break;
  }

  return modthreshold;
}

function function_370db118a2f12f36(var_9602574c0ac7cd74) {
  var_fa24b2411676dc80 = undefined;
  modcategories = level.havoc_mods;

  foreach(categoryindex, category in modcategories) {
    modrefs = modcategories[categoryindex];

    foreach(modindex, ref in modrefs) {
      if(var_9602574c0ac7cd74 == modindex) {
        var_fa24b2411676dc80 = categoryindex;
        break;
      }
    }

    if(isDefined(var_fa24b2411676dc80)) {
      break;
    }
  }

  return var_fa24b2411676dc80;
}

function function_1606c590748f685d(var_9602574c0ac7cd74) {
  modcategory = function_370db118a2f12f36(var_9602574c0ac7cd74);

  if(!isDefined(modcategory)) {
    iprintln("<dev string:x1ca>");

    return;
  }

  return level.havoc_mods[modcategory][var_9602574c0ac7cd74].id;
}

function function_c1563b805481e930(modcategory, modref) {
  if(!(isDefined(modcategory) && isDefined(modref))) {
    return;
  }

  return level.havoc_mods[modcategory][modref];
}

function function_e7f4cad8bbef70e7() {
  modcategories = level.havoc_mods;
  var_188ca0fcfacf2964 = [];

  foreach(modcategoryindex, category in modcategories) {
    if(category.size > 0) {
      if(function_94b459f62070dfba(modcategoryindex)) {
        var_188ca0fcfacf2964[var_188ca0fcfacf2964.size] = modcategoryindex;
      }
    }
  }

  randomcategory = undefined;

  if(var_188ca0fcfacf2964.size > 0) {
    randomcategory = var_188ca0fcfacf2964[randomint(var_188ca0fcfacf2964.size)];
  }

  return randomcategory;
}

function function_94b459f62070dfba(modcategory) {
  modlist = level.havoc_mods[modcategory];
  var_3e6f1705aa78e0f1 = [];

  foreach(var_b02d949976f272ad, ref in modlist) {
    moddata = function_c1563b805481e930(modcategory, var_b02d949976f272ad);

    if(function_3486007cfd2aaefe(moddata)) {
      var_3e6f1705aa78e0f1[var_3e6f1705aa78e0f1.size] = moddata;

      if(moddata.skip) {
        moddata.skip = 0;
      }

      continue;
    }

    moddata.skip = 1;
  }

  return var_3e6f1705aa78e0f1.size > 0;
}

function function_54e0f44abbf21de1(modcategory) {
  modlist = level.havoc_mods[modcategory];
  var_37856df432fb38a2 = [];

  foreach(var_b02d949976f272ad, ref in modlist) {
    moddata = function_c1563b805481e930(modcategory, var_b02d949976f272ad);

    if(!moddata.skip) {
      var_37856df432fb38a2[var_37856df432fb38a2.size] = var_b02d949976f272ad;
    }
  }

  randommod = undefined;

  if(var_37856df432fb38a2.size > 0) {
    if(modcategory == "world") {
      if(var_37856df432fb38a2.size > 1 && arraycontains(var_37856df432fb38a2, "havoc_third_person")) {
        randommod = function_3f74d7b0f91f28c2(var_37856df432fb38a2);
      } else {
        randommod = var_37856df432fb38a2[randomint(var_37856df432fb38a2.size)];
      }
    } else {
      randommod = var_37856df432fb38a2[randomint(var_37856df432fb38a2.size)];
    }
  }

  return randommod;
}

function function_3f74d7b0f91f28c2(var_37856df432fb38a2) {
  minweight = 25;
  maxweight = 100;
  totalweight = 0;
  var_467cdb02ed27e541 = [];

  foreach(mod in var_37856df432fb38a2) {
    modweight = mod == "havoc_third_person" ? minweight : maxweight;
    totalweight += modweight;
    var_467cdb02ed27e541[mod] = totalweight;
  }

  randomweight = randomint(totalweight);
  weightedmod = undefined;

  foreach(var_b02d949976f272ad, modweight in var_467cdb02ed27e541) {
    if(modweight > randomweight) {
      weightedmod = var_b02d949976f272ad;
      break;
    }
  }

  return weightedmod;
}

function function_3486007cfd2aaefe(var_ce7066ae79f50ec5) {
  var_efac2288eee44800 = function_bb328eaad25b5c8b(var_ce7066ae79f50ec5);

  if(!var_efac2288eee44800) {
    return 0;
  }

  if(isDefined(level.var_d3c5fd0e15bbf0da[var_ce7066ae79f50ec5.ref])) {
    return 0;
  }

  if(var_ce7066ae79f50ec5.var_ac5d3ac8f301a78b == "none" && var_ce7066ae79f50ec5.var_848e53215f9e5cde == "none") {
    return 1;
  }

  if(var_ce7066ae79f50ec5.var_ac5d3ac8f301a78b != "none") {
    var_efac2288eee44800 = function_6b648ac4ecf1c19a(var_ce7066ae79f50ec5);
  }

  if(var_ce7066ae79f50ec5.var_848e53215f9e5cde != "none") {
    var_efac2288eee44800 = function_da11d3af2784abd1(var_ce7066ae79f50ec5);
  }

  return var_efac2288eee44800;
}

function function_bb328eaad25b5c8b(var_a61b323f6137ad4d) {
  return var_a61b323f6137ad4d.threshold <= level.var_b501209bd3051482;
}

function function_6b648ac4ecf1c19a(var_a61b323f6137ad4d) {
  if(level.var_f645d9b684d3e6b7.size > 0) {
    foreach(activemod in level.var_f645d9b684d3e6b7) {
      if(var_a61b323f6137ad4d.var_ac5d3ac8f301a78b == activemod.ref) {
        return true;
      }
    }
  }

  return false;
}

function function_da11d3af2784abd1(var_a61b323f6137ad4d) {
  if(level.var_f645d9b684d3e6b7.size > 0) {
    foreach(activemod in level.var_f645d9b684d3e6b7) {
      if(var_a61b323f6137ad4d.var_848e53215f9e5cde == activemod.ref) {
        return false;
      }
    }
  }

  return true;
}

function function_dbdd98eefc6fc87c(name, value, setonly, modref) {
  if(!setonly) {
    var_78e73ae51168d378 = spawnStruct();
    var_78e73ae51168d378.name = name;
    var_78e73ae51168d378.resetval = getDvar(name);
    var_78e73ae51168d378.modref = modref ?? "none";
    level.havoc_tweakables[level.havoc_tweakables.size] = var_78e73ae51168d378;
  }

  setDvar(name, value);
}

function function_f259644bfc07dff2(var_af18f9fc39947d9e) {
  if(level.havoc_tweakables.size > 0) {
    foreach(tweakable in level.havoc_tweakables) {
      if(var_af18f9fc39947d9e && (tweakable.name == @ "scr_loadoutperksoff" || tweakable.name == @ "perk_package_enabled" || tweakable.name == @ "scr_showperksonspawn")) {
        continue;
      }

      function_dbdd98eefc6fc87c(tweakable.name, tweakable.resetval, 1);
    }
  }
}

function function_55724daee75a8bf4() {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(!player::isreallyalive(player)) {
      continue;
    }

    foreach(perk in level.havoc_perks) {
      if(isDefined(player.perks[perk])) {
        player perk::removeperk(perk);
      }
    }
  }
}

function function_1502d98319fd3b34() {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(!player::isreallyalive(player)) {
      continue;
    }

    foreach(mod in level.var_f645d9b684d3e6b7) {
      var_6a26e59247b773e2 = player function_955da81137db3d40();

      if(mod.category == "weapon" && var_6a26e59247b773e2) {
        player inventory_utility::_takeweapon(player getcurrentweapon());
        player inventory_utility::_giveweapon(player.primaryweaponobj);
        player inventory_utility::_giveweapon(player.secondaryweaponobj);
        player thread inventory_utility::domonitoredweaponswitch(player.primaryweaponobj, 1);
        break;
      }
    }
  }
}

function function_76ecff9c2b2e4a81() {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    player cranked::cleanupcrankedplayertimer();
  }
}

function function_955da81137db3d40() {
  var_6a26e59247b773e2 = 0;
  var_fca4ef1b85bc6c03 = weapon::buildweapon("iw9_dm_crossbow", ["ammo_bolt_mol"]);
  return self hasweapon(var_fca4ef1b85bc6c03);
}

function function_7b2945247d674319(var_af18f9fc39947d9e) {
  setomnvar("ui_havoc_show_mod", -1);
  setomnvar("ui_havoc_mod_status_1", -1);
  setomnvar("ui_havoc_mod_status_2", -1);
  setomnvar("ui_havoc_mod_status_3", -1);
  setomnvar("ui_havoc_mod_status_4", -1);
  setomnvar("ui_havoc_mod_status_5", -1);

  if(level.var_f645d9b684d3e6b7.size > 0) {
    foreach(mod in level.var_f645d9b684d3e6b7) {
      if(mod.ref == "havoc_eyes_on") {
        function_19559a30589013f8();
        break;
      }
    }
  }

  function_dc5f8062cae8be24(1);
  function_f259644bfc07dff2(var_af18f9fc39947d9e);
  function_55724daee75a8bf4();
  function_1502d98319fd3b34();
  function_76ecff9c2b2e4a81();

  if(isDefined(level.var_6d30c715907eca66)) {
    [[level.var_6d30c715907eca66]]();
  }

  level.var_47e4ed2b82915eb9 = [];
  level.var_86d6e1ec36e8fb2f = [];
  level.var_f645d9b684d3e6b7 = [];
}

function function_4f86079f1b03c068() {
  level waittill(#"game_ended");
  function_7b2945247d674319();
}

function function_561c9c9dd6a654d5() {
  playerowner = undefined;

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    playerowner = player;
    break;
  }

  return playerowner;
}

function updategametypedvars() {
  common::updatecommongametypedvars();
}

function initspawns() {
  if(isDefined(level.initspawnsoverridefunc)) {
    [[level.initspawnsoverridefunc]]();
    return;
  }

  war::initspawns();
}

function getspawnpoint() {
  return spawnlogic::function_3f9d5fcfb93d4190(self);
}

function onspawnplayer(revivespawn) {
  hud_message::function_ef4318a0090caa0f(#"kill");
  thread function_48e1f5a850529caf();
  thread function_d7b36a7ca595b631();
}

function function_48e1f5a850529caf() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"hash_d3c2fc4c31a502ec");

    if(isPlayer(self) && !isbot(self)) {
      killstreaks::clearkillstreaks();

      if(isDefined(self.var_bb087992e69bbff3)) {
        killstreaks::awardkillstreak(self.var_bb087992e69bbff3, "other");
      }
    }
  }
}

function function_d7b36a7ca595b631() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"giveloadout");
    class::loadout_clearperks(1);
    defaultperks = class::function_c8d9816a5c9f1f97(self);

    foreach(perk in defaultperks) {
      class::loadout_giveperk(perk);
    }

    foreach(modstruct in level.var_86d6e1ec36e8fb2f) {
      if(!isDefined(modstruct.func)) {
        continue;
      }

      level[[modstruct.func]](self);
    }
  }
}

function havoc_switchtoweapon(weaponobj) {
  self endon(#"death_or_disconnect");

  while(true) {
    currentweapon = self getcurrentweapon();

    if(currentweapon != weaponobj) {
      inventory_utility::_switchtoweaponimmediate(weaponobj);
    } else {
      break;
    }

    wait 0.1;
  }
}

function function_67044ff6d050f86d(voref) {
  dialogstruct = function_ad117d7e5454b0b7(game["dialog"][voref], "allies");
  dialog_utility::function_7162cf91018ef73e(voref, "allies", "killstreak_earned", undefined, dialogstruct);
  dialogstruct = function_ad117d7e5454b0b7(game["dialog"][voref], "axis");
  dialog_utility::function_7162cf91018ef73e(voref, "axis", "killstreak_earned", undefined, dialogstruct);
}

function function_ad117d7e5454b0b7(event, team) {
  dialoginfo = spawnStruct();
  dialoginfo.mode = "mp";
  dialoginfo.map = "havc";
  dialoginfo.scene = "mode";
  dialoginfo.character = tolower(dialog_utility::function_d960812ed4930188(team));

  if(event == "havoc_mod_incoming") {
    dialoginfo.event = "havi";
  } else {
    dialoginfo.event = "hava";
  }

  return dialoginfo;
}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  level notify(#"hash_9de884806afdacb6", attacker);

  foreach(callbackfunc in level.var_47e4ed2b82915eb9) {
    [[callbackfunc]](victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);
  }

  victim.var_6e0a1cd6811664bb = undefined;
  common::oncommonnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);
}

function onsuicidedeath(victim) {
  victim.var_6e0a1cd6811664bb = undefined;
}

function shouldgamelobbyremainintact() {
  axisscore = int(game["teamScores"]["axis"]);
  alliesscore = int(game["teamScores"]["allies"]);
  differential = axisscore - alliesscore;
  return differential < 10;
}