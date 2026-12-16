/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_49e4a4c208f44b76.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_353e34c229ca1589;
#using script_596b87215f1ff115;
#using scripts\common\ae_utility;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\events;
#using scripts\mp\operator;

#namespace game_utility;

function private autoexec init() {
  level.var_12c9f0afb279b0c4 = getdvarfloat(@ "hash_d11b505a097056cf", 0);
  level.var_12c9f1afb279b2f7 = getdvarfloat(@ "hash_d11b4f5a0970549c", 0);
  level.var_9f41e4edef0a25e2 = getdvarfloat(@ "hash_233f233fe59ce656", 0);
  level.var_75eb11c5521aec04 = getdvarfloat(@ "hash_b678e6b5a972d764", 0);
  level.var_75eb12c5521aee37 = getdvarfloat(@ "hash_b678e7b5a972d997", 0);
  level.var_464c2753225e9622 = getdvarfloat(@ "hash_f6606a515c264687", 0);
  level.var_48d978555dd5643e = getdvarfloat(@ "hash_ccbcc43256294106", 0);
  level.var_48d979555dd56671 = getdvarfloat(@ "hash_ccbcc53256294339", 0);
  level.var_7ca8c63b5b1e7b64 = getdvarfloat(@ "hash_ff6c6fb49f512849", 0);
  level.var_b3047f71baa5ddfc = getdvarfloat(@ "hash_23afb2011b6bbe3b", 0);
  level.var_9c764a991b12ce33 = getdvarfloat(@ "hash_8baf136f90ca01c5", 0);
  level.var_6e773116db9931c = getdvarfloat(@ "hash_edda3d403bf1cea0", 0);
  level.var_edd4a79d616d3d53 = getdvarfloat(@ "hash_85f40fedb4275aa4", 0);
  level.var_6f6bbb94bbeb9d6 = getdvarfloat(@ "hash_7468b2cc0f86cc02", 0);
  level.var_2c52fb1b3a3d7929 = getdvarfloat(@ "hash_170c7e08f2a119a2", 0);
}

function getmapname() {
  if(!isDefined(level.mapname)) {
    level.mapname = getDvar(@ "g_mapname");
  }

  return level.mapname;
}

function getgametype() {
  var_7237854e3be197ca = level.gametype;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(isbrgamemode()) {
    level.gametype = level.gametypebundle.brsubgametype ?? "br";
  } else {
    level.gametype = level.gametypebundle.var_53486d8d1bcaeac7;
  }

  return level.gametype;
}

function function_3fcf31cf168b10ea() {
  if(!isDefined(level.var_3fd543e4c07ef98e)) {
    if(isbrgamemode()) {
      subgametype = level.gametypebundle.brsubgametype;

      if(isDefined(subgametype)) {
        level.var_3fd543e4c07ef98e = subgametype;
      } else {
        level.var_3fd543e4c07ef98e = "br";
      }
    } else {
      gametype = function_67138bc0fb9151ff();

      if(isDefined(gametype)) {
        level.var_3fd543e4c07ef98e = gametype;
      }
    }
  }

  return level.var_3fd543e4c07ef98e;
}

function function_e9de4eeab29754c3() {
  if(!isDefined(level.var_12470b65e788ab5f)) {
    level.var_12470b65e788ab5f = getgametypenamekey();
  }

  if(!isDefined(level.var_7ca18ab899076acf)) {
    level.var_7ca18ab899076acf = level.gametypebundle.isltm ? "ltm-" + level.var_12470b65e788ab5f : level.var_12470b65e788ab5f;
  }

  return level.var_12470b65e788ab5f;
}

function function_43ddc64d3640063() {
  if(!isDefined(level.var_12470b65e788ab5f)) {
    level.var_12470b65e788ab5f = getgametypenamekey();
  }

  if(!isDefined(level.var_7ca18ab899076acf)) {
    level.var_7ca18ab899076acf = level.gametypebundle.isltm ? "ltm-" + level.var_12470b65e788ab5f : level.var_12470b65e788ab5f;
  }

  return level.var_7ca18ab899076acf;
}

function function_17b847c55b0c74af(var_e6b046d0ebd9a9a, var_8d034281b17a2953) {
  var_9c968bdc5830d9f1 = var_8d034281b17a2953 ?? #"unknown";

  if(isxhash(var_e6b046d0ebd9a9a)) {
    var_9c968bdc5830d9f1 = var_e6b046d0ebd9a9a;
  } else {
    if(isstring(var_e6b046d0ebd9a9a)) {
      var_9c968bdc5830d9f1 = getxhash(var_e6b046d0ebd9a9a);
    }

    assert(isxhash(var_9c968bdc5830d9f1), "<dev string:x24>" + var_e6b046d0ebd9a9a);
  }

  return var_9c968bdc5830d9f1;
}

function getbasegametype() {
  var_7237854e3be197ca = level.var_9e4587c28c553fa9;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  gametype = getgametype();
  tokens = strtok(gametype, "_");

  if(tokens[0] == "hc" || tokens[0] == "cdl" || tokens[0] == "lp") {
    gametype = tokens[tokens.size - 1];
  }

  if(tokens[1] == "snipers" || tokens[1] == "horde" || tokens[1] == "jugg") {
    gametype = tokens[0];
  }

  if(!isDefined(level.var_9e4587c28c553fa9)) {
    level.var_9e4587c28c553fa9 = gametype;
  }

  return level.var_9e4587c28c553fa9;
}

function isinfectedgametype() {
  return level.gametype == "infect" || level.gametype == "infect_holiday";
}

function function_36ce69a7be195555() {
  return level.gametype == "bm";
}

function function_d60ba5ade32ddb31() {
  if(getdvarint(@ "hash_b8d9798018c73d95", 0)) {
    return true;
  }

  return level.gametype == "bm_pvp";
}

function function_affd501b220b03c5() {
  return function_36ce69a7be195555() || function_d60ba5ade32ddb31();
}

function function_55d5a3f03692e118() {
  return level.gametype == "koth_horde";
}

function function_245a95d184375f25() {
  return level.gametype == "wm";
}

function function_bfa35a7c6234a9ad() {
  return function_245a95d184375f25() && game["roundsPlayed"];
}

function function_8d8af1d3e14d5c3b() {
  return level.gametype == "arm" || level.gametype == "gwtdm" || level.gametype == "conflict";
}

function function_7cceeebf2891ed68() {
  return getsubstr(getgametypenamekey(), 0, 4) == "cdl_";
}

function function_8ab57c66926af6b9() {
  return getsubstr(getgametypenamekey(), 0, 3) == "lp_";
}

function function_a81fd80bdb4f6ab1() {
  return function_7cceeebf2891ed68() || function_8ab57c66926af6b9();
}

function function_4904a96c7ddaa5e4() {
  return level.gametype == "zxp";
}

function function_c446c60d2979dbfe() {
  return getdvarint(@ "hash_2412efa8e306b1c4", 0) != 0;
}

function function_ece5a05594bcd651() {
  var_56043d66c29080bc = getgametype() == "ob";
  return var_56043d66c29080bc && level.var_d661a9efc2ea9245;
}

function registerlargemap() {
  level.largemap = 1;
}

function islargemap() {
  return istrue(level.largemap);
}

function islargebrmap() {
  return isbrgamemode() && islargemap();
}

function registerdonetskmap() {
  registerlargemap();
  level.isdonetskmap = 1;
}

function isdonetskmap() {
  return istrue(level.isdonetskmap);
}

function registerdonetsksubmap() {
  level.donetsksubmap = 1;
}

function isdonetsksubmap() {
  return istrue(level.donetsksubmap);
}

function function_efda72482ec75bb0() {
  registerlargemap();
  level.var_87c1e942653b7c63 = 1;
}

function function_87c1e942653b7c63() {
  return istrue(level.var_87c1e942653b7c63);
}

function function_f28f2feeec35ecba() {
  level.var_e7f3acdc3c09e527 = 1;
}

function function_1ab42ace647394d7() {
  return istrue(level.var_e7f3acdc3c09e527);
}

function function_a51509344bce43ad() {
  registerlargemap();
  level.var_ef189b2abdd2c870 = 1;
}

function function_ef189b2abdd2c870() {
  return istrue(level.var_ef189b2abdd2c870);
}

function function_e6a415fabca0704d() {
  level.var_124b8bcc24c4230a = 1;
}

function function_35644a4bd796417a() {
  return istrue(level.var_124b8bcc24c4230a);
}

function function_a06dc8a752105932() {
  registerlargemap();
  level.var_238d71fc76232bef = 1;
}

function function_238d71fc76232bef() {
  return istrue(level.var_238d71fc76232bef);
}

function function_be3150667ede9958() {
  level.var_35a854a7e421fc73 = 1;
}

function function_35a854a7e421fc73() {
  return istrue(level.var_35a854a7e421fc73);
}

function function_8a12fc3b9f2b42f3() {
  registerlargemap();
  level.var_36de887ad1f5532e = 1;
}

function function_36de887ad1f5532e() {
  return istrue(level.var_36de887ad1f5532e);
}

function function_bf26e6313436d447() {
  level.var_b9bb3382c71fbe54 = 1;
}

function function_b9bb3382c71fbe54() {
  return istrue(level.var_b9bb3382c71fbe54);
}

function function_8bfce22ffc2f2676() {
  registerlargemap();
  level.var_d2460960855e0301 = 1;
}

function function_d2460960855e0301() {
  return istrue(level.var_d2460960855e0301);
}

function function_db7f11d666accdda() {
  level.var_c0c7a9d2f13dd549 = 1;
}

function function_bb0791b80031ccdd() {
  return istrue(level.var_c0c7a9d2f13dd549);
}

function function_71778c032c09f03f() {
  return level.mapname == "mp_bio_lab";
}

function function_67dc374c04e4d121() {
  return level.mapname == "mp_biobunker";
}

function function_ee6c5a6c2de518e1() {
  return level.mapname == "mp_bio_lab" || level.mapname == "mp_biobunker";
}

function function_45eeca70eae8ad8c() {
  registerlargemap();
  level.var_2429ac8a30a088eb = 1;
}

function function_10193d1919573767() {
  level.var_468ee22314c73612 = 1;
}

function function_468ee22314c73612() {
  return level.var_468ee22314c73612 || isdonetsksubmap() || function_1ab42ace647394d7() || function_35644a4bd796417a() || function_35a854a7e421fc73() || function_bb0791b80031ccdd();
}

function function_a65a0bbb95c5d54a() {
  return level.mapname == "mp_saba_pm" || level.mapname == "mp_delta_pm";
}

function function_3f43b9ae1e48e83f() {
  return getdvarint(@ "hash_430db1e3f28366e1", 0);
}

function function_5a38ee99f49f73eb() {
  return level.gametype == "push_zone";
}

function registernightmap(usenvgs = 1) {
  level.nightmap = 1;
  visionsetkillcamthirdpersonnight("killcam_night");

  if(usenvgs) {
    function_6661717dd02ea9ce();
  }
}

function function_6661717dd02ea9ce() {
  level.var_e54aa9fc8f17d734 = 1;
}

function registerarenamap() {
  level.arenamap = 1;
  level.disablespawncamera = 1;
  level.skipfirstraise = 1;
  level.requiresminstartspawns = 0;
}

function registersmallmap() {
  level.disablespawncamera = 1;
  level.skipfirstraise = 1;
}

function isarenamap() {
  return istrue(level.arenamap);
}

function function_c564dc42fbb871d5() {
  return !level.var_f0f4fdb2281e1851;
}

function function_cd3e55b03ffd725e() {
  return !level.var_b283366dbadcd89a;
}

function function_5519236e1327ae3c() {
  if(utility::issharedfuncdefined(#"game", #"hash_d29df7993be117ab")) {
    return [[utility::getsharedfunc(#"game", #"hash_d29df7993be117ab")]]();
  }

  return 0;
}

function function_6131f69cfe56ed90() {
  return level.gamemodebundle.aegamemode == "ZM" || level.gamemodebundle.aegamemode == "OB";
}

function function_83cacac0964585da() {
  return level.gamemodebundle.aegamemode == "WC";
}

function function_d68874417f3eea5c() {
  return getgametype() == "zm_rb_r_mod" || getgametype() == "zm_rb_r_mod_survival" || getgametype() == "zm_rb_rh_mod";
}

function function_21211f3255f8ea58() {
  return getgametype() == "zm_rb_survival" || getgametype() == "zm_rb_r_mod_survival" || getgametype() == "zm_rb_cranked_team";
}

function function_194a17c8979659a5() {
  return getgametype() == "zm_rb_r_mod" || getgametype() == "zm_rb_rh_mod" || getgametype() == "zm_rb";
}

function function_d3590d4c71dbeae8(player) {
  if(function_5519236e1327ae3c()) {
    gametypenumlives = game_utility_mp::getgametypenumlives();

    if(player.pers["deaths"] >= gametypenumlives) {
      return true;
    }
  }

  return false;
}

function function_a43ada404e8c591f() {
  return istrue(level.var_a43ada404e8c591f);
}

function function_f24780eadd3fb772() {
  if(!isDefined(level.maxteamsize)) {
    level.maxteamsize = getmatchrulesdata("commonOption", "teamSize");
  }

  return level.maxteamsize;
}

function function_bf2984e0278cf917(var_9f9e01506b6cd1ee) {
  assert(isDefined(var_9f9e01506b6cd1ee), "<dev string:x48>");
  mapname = getmapname();
  bestmatch = var_9f9e01506b6cd1ee.defaultconfig;

  if((var_9f9e01506b6cd1ee.var_890c1e8e51c81252 ?? 0) == 0) {
    return bestmatch;
  }

  foreach(kvp in var_9f9e01506b6cd1ee.mapoverrides ?? []) {
    if(isDefined(kvp.key.mapasset)) {
      mapinfobundle = getmapinfobundle(kvp.key.mapasset);

      if(mapinfobundle.mapname == mapname) {
        bestmatch = function_8786ad5f972ef5df(bestmatch, kvp.value);
        break;
      }
    }
  }

  return bestmatch;
}

function getlocaleid() {
  if(!level.var_a560b91335c50ea8) {
    localeid = getDvar(@ "scr_localeid", "0");

    if(level.gametypebundle.var_baece7bc78d6fcdd) {
      if(!isDefined(game["round_locales"])) {
        poinames = strtok(localeid, " ");

        if(level.gametypebundle.var_d34fcb233751455e) {
          game["round_locales"] = arrayrandomize(poinames);
        } else {
          game["round_locales"] = poinames;
        }
      }

      localeid = game["round_locales"][game["roundsPlayed"] ?? 0];
    }

    println("<dev string:x76>" + localeid);

    if(localeid == "0") {
      level.localeid = undefined;
    } else {
      level.localeid = "locale_" + localeid;
    }

    level.var_a560b91335c50ea8 = 1;
  }

  return level.localeid;
}

function function_33a642aee9a5cf15(value) {
  setDvar(@ "scr_localeid", value);
  level.var_a560b91335c50ea8 = 0;
  getlocaleid();
}

function getlocaleent(entname, var_61db3ae80e737603, var_841ba9408554d996) {
  possibleents = getEntArray(entname, #targetname);
  var_f30c7c43aaa28638 = undefined;

  if(isDefined(getlocaleid()) && !var_841ba9408554d996) {
    foreach(ent in possibleents) {
      if(ent.script_noteworthy == level.localeid) {
        var_f30c7c43aaa28638 = ent;
        continue;
      }

      if(level.mapname == "mp_port2_gw" && entname == "airstrikeheight") {
        if(ent.origin == (34880, -26944, 3072)) {
          var_f30c7c43aaa28638 = ent;
        }

        continue;
      }

      ent delete();
    }
  } else {
    foreach(ent in possibleents) {
      if(!isDefined(var_f30c7c43aaa28638)) {
        var_f30c7c43aaa28638 = ent;
        continue;
      }

      ent delete();
    }
  }

  var_7237854e3be197ca = var_f30c7c43aaa28638;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(isDefined(level.localeid)) {
    println("<dev string:x91>" + entname + "<dev string:xa7>" + level.localeid + "<dev string:xc1>");
  }

  if(var_61db3ae80e737603) {
    assertmsg("<dev string:xe3>");
  }
}

function function_b89bc4390dd5787a(entname, var_61db3ae80e737603, var_841ba9408554d996 = 0) {
  possibleents = getEntArray(entname, #targetname);
  entarray = [];

  if(isDefined(getlocaleid()) && !var_841ba9408554d996) {
    foreach(ent in possibleents) {
      if(!isDefined(ent.script_noteworthy) || ent.script_noteworthy == level.localeid) {
        entarray[entarray.size] = ent;
        continue;
      }

      ent delete();
    }
  } else {
    foreach(ent in possibleents) {
      if(isDefined(ent.script_noteworthy) && issubstr(ent.script_noteworthy, "locale")) {
        ent delete();
        continue;
      }

      entarray[entarray.size] = ent;
    }
  }

  var_7237854e3be197ca = entarray;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(isDefined(level.localeid)) {
    println("<dev string:x118>" + entname + "<dev string:xa7>" + level.localeid + "<dev string:xc1>");
  }

  if(var_61db3ae80e737603) {
    assertmsg("<dev string:xe3>");
  }
}

function getlocalestruct(structname, var_61db3ae80e737603) {
  possibleents = utility::getStructArray(structname, "targetname");
  var_f30c7c43aaa28638 = undefined;

  if(isDefined(getlocaleid())) {
    foreach(ent in possibleents) {
      if(ent.script_noteworthy == level.localeid) {
        var_f30c7c43aaa28638 = ent;
      }
    }
  } else {
    foreach(ent in possibleents) {
      if(!isDefined(var_f30c7c43aaa28638)) {
        var_f30c7c43aaa28638 = ent;
        break;
      }
    }
  }

  var_7237854e3be197ca = var_f30c7c43aaa28638;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(isDefined(level.localeid)) {
    println("<dev string:x91>" + structname + "<dev string:xa7>" + level.localeid + "<dev string:xc1>");
  }

  if(var_61db3ae80e737603) {
    assertmsg("<dev string:xe3>");
  }
}

function getlocalestructarray(structname, var_61db3ae80e737603) {
  possibleents = utility::getStructArray(structname, "targetname");
  var_235eed643deff9f5 = [];

  if(isDefined(getlocaleid())) {
    foreach(ent in possibleents) {
      if(getmapname() == "mp_quarry2") {
        var_235eed643deff9f5[var_235eed643deff9f5.size] = ent;
        continue;
      }

      if(ent.script_noteworthy == level.localeid) {
        var_235eed643deff9f5[var_235eed643deff9f5.size] = ent;
      }
    }

    return var_235eed643deff9f5;
  }

  if(possibleents.size == 0) {
    if(isDefined(level.localeid)) {
      println("<dev string:x91>" + structname + "<dev string:xa7>" + level.localeid + "<dev string:xc1>");
    }

    if(var_61db3ae80e737603) {
      assertmsg("<dev string:xe3>");
    }

    return;
  }

  return possibleents;
}

function function_d3f8957534dc62af() {
  return istrue(level.tier1modeenabled);
}

function function_ae97372c83da7acc() {
  return level.hardcoremodeenabled || istrue(level.tier1modeenabled);
}

function fadetoblackforplayerkeepui(player, fadetoblack, fadetime, var_a8c80c8156ac9bef) {
  utility::fadetoblackforplayerkeepui(player, fadetoblack, fadetime, var_a8c80c8156ac9bef);
}

function function_d4ba0aa63f12e375(bool) {
  self.var_3948c60099a64112 = bool;
}

function fadetoblackforplayer(player, fadetoblack, fadetime, var_951f14d75c38443d, var_a8c80c8156ac9bef) {
  utility::fadetoblackforplayer(player, fadetoblack, fadetime, var_951f14d75c38443d, var_a8c80c8156ac9bef);
}

function gettimesincegamestart() {
  return [[utility::getsharedfunc(#"game_utility", #"gettimesincegamestart")]]();
}

function private function_b1fbc84469f0b440() {
  self notify(#"hash_d2f8acd35c5c082a");
  self endon(#"hash_d2f8acd35c5c082a");
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(self.var_6755a3663898b873)) {
    return;
  }

  if(!level.gametypebundle.var_5bbee11d9a5c8dea) {
    return;
  }

  self endon(#"hash_f49600676ac5d679");
  interval = level.gametypebundle.var_89b63c84c2fe704a;
  aeeventname = #"mid_match";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  eventparams = [];
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gamemode")] = challenges::getchallengegamemode();
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gametype")] = challenges::function_9edd00e9e48c0821();
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"version")] = 1;
  self.var_6755a3663898b873 = 1;

  while(true) {
    wait interval;

    if(self && !challenges::challengesenabledforplayer()) {
      continue;
    }

    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"pause_time_cumulative")] = function_e3cd85eead6e1fc7();

    if(!isDefined(self)) {
      return;
    }

    self function_2e45314624fdfdb8(aeeventid, eventparams);
  }
}

function function_d3d1455624159b8() {
  if(!self.var_6755a3663898b873) {
    return;
  }

  self notify(#"hash_f49600676ac5d679");
  self.var_6755a3663898b873 = 0;
}

function startkeyearning() {
  var_d8532653c158fbcd = 0;

  if(getdvarint(@ "hash_455ed09fe13bd89d", 0) > 0) {
    var_d8532653c158fbcd = 1;
  }

  if(!var_d8532653c158fbcd && isbot(self)) {
    return;
  }

  if(isDefined(self.pers[#"hash_728cbcbfbe4a7f9c"])) {
    return;
  }

  if(!level.playerxpenabled) {
    return;
  }

  if(utility::callsharedfunc(#"br", #"hash_9947f4b8a5f9cc9c")) {
    return;
  }

  var_5093ea7e15ccbd79 = int(function_6e5351c7174b32b4() * 100);
  gamemode = challenges::getchallengegamemode();
  aeeventname = #"start_match";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  eventparams = [];
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"version")] = 1;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"playlist_id")] = getplaylistid();
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"battlepass_xp_scalar")] = var_5093ea7e15ccbd79;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"lobby_id")] = getlobbyid();
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"match_id")] = getonlinematchid();
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gamemode")] = gamemode;
  self function_2e45314624fdfdb8(aeeventid, eventparams);
  self.pers[#"hash_728cbcbfbe4a7f9c"] = #"started";
  thread function_b1fbc84469f0b440();
}

function stopkeyearning(winner, additionaleventparams) {
  if(!isDefined(self)) {
    return;
  }

  var_d8532653c158fbcd = 0;

  if(getdvarint(@ "hash_455ed09fe13bd89d", 0) > 0) {
    var_d8532653c158fbcd = 1;
  }

  if(isbot(self) && !var_d8532653c158fbcd) {
    return;
  }

  var_f7841df344e8d433 = self.pers[#"hash_728cbcbfbe4a7f9c"];

  if(!isDefined(var_f7841df344e8d433)) {
    return;
  }

  if(var_f7841df344e8d433 == #"stopped") {
    return;
  }

  function_d3d1455624159b8();

  if(self.disconnecting && !isDefined(self.connectedpostgame)) {
    result = ae_utility::function_14b0b5e8696534b6(#"matchresult", #"match_result_loss");
  } else {
    result = ae_utility::function_14b0b5e8696534b6(#"matchresult", #"match_result_none");
  }

  var_964bb3199b020e24 = getgametype() == "zm_rb_battle" || getgametype() == #"dmz";

  if(!isDefined(winner) && !var_964bb3199b020e24) {
    assertmsg("<dev string:x134>");
  } else if(level.teambased && getgametype() != "zm_rb_battle") {
    if(winner == "eliminated") {
      result = ae_utility::function_14b0b5e8696534b6(#"matchresult", #"match_result_br_team_eliminated");
    } else if(winner == "tie") {
      result = ae_utility::function_14b0b5e8696534b6(#"matchresult", #"match_result_draw");
    } else if(isDefined(self.pers["team"])) {
      if(self.pers["team"] == winner) {
        result = ae_utility::function_14b0b5e8696534b6(#"matchresult", #"match_result_win");
      } else if(self.pers[#"hash_47bf97fb56ab9eaf"] == #"hash_8446c3646ff494c") {
        result = ae_utility::function_14b0b5e8696534b6(#"matchresult", #"match_result_loss_forgiven");
        self.var_3b5b3090cbfd6e82 = 1;
      } else {
        result = ae_utility::function_14b0b5e8696534b6(#"matchresult", #"match_result_loss");
      }
    }
  } else if(isDefined(self.connectedpostgame)) {
    result = ae_utility::function_14b0b5e8696534b6(#"matchresult", #"match_result_none");
    self.var_3b5b3090cbfd6e82 = 1;
  } else if(!isDefined(self.timeplayed) || self.timeplayed["total"] < 1 || self.pers["participation"] < 1) {
    result = ae_utility::function_14b0b5e8696534b6(#"matchresult", #"match_result_none");
    self.var_3b5b3090cbfd6e82 = 1;
  } else if(!self.pers["hasDoneAnyCombat"]) {
    result = ae_utility::function_14b0b5e8696534b6(#"matchresult", #"match_result_none");
    self.var_3b5b3090cbfd6e82 = 1;
  } else if(!isDefined(level.placement)) {
    result = ae_utility::function_14b0b5e8696534b6(#"matchresult", #"match_result_none");
    self.var_3b5b3090cbfd6e82 = 1;
  } else if(!isPlayer(winner) && winner == "eliminated") {
    result = ae_utility::function_14b0b5e8696534b6(#"matchresult", #"match_result_br_team_eliminated");
  } else {
    if(getgametype() == "zm_rb_battle") {
      iswinner = isPlayer(winner) && winner == self;
    } else {
      iswinner = 0;

      for(pidx = 0; pidx < min(level.placement["all"].size, 3); pidx++) {
        if(level.placement["all"][pidx] != self) {
          continue;
        }

        iswinner = 1;
      }
    }

    if(iswinner) {
      result = ae_utility::function_14b0b5e8696534b6(#"matchresult", #"match_result_win");
    } else if(self.pers[#"hash_47bf97fb56ab9eaf"] == #"hash_8446c3646ff494c") {
      result = ae_utility::function_14b0b5e8696534b6(#"matchresult", #"match_result_loss_forgiven");
      self.var_3b5b3090cbfd6e82 = 1;
    } else {
      result = ae_utility::function_14b0b5e8696534b6(#"matchresult", #"match_result_loss");
    }
  }

  events::function_34bd3d332f10855a(1);
  thread challenges::function_24412890e8abf7dd(self, result, winner, additionaleventparams);

  if(!level.leagueplaymatch && !level.var_309e3d9dac389de6 && !level.var_7f85d8c232d790ed) {
    thread challenges::function_21b5f21603591966(self);
  }

  self.pers[#"hash_728cbcbfbe4a7f9c"] = #"stopped";
}

function _visionsetnakedforplayer(visionset, transitionduration) {
  assert(isDefined(visionset), "<dev string:x17c>");

  if(visionset == "") {
    self visionsetnakedforplayer(visionset, transitionduration);

    if(isDefined(self.activevisionsetlist)) {
      self.activevisionsetlist = undefined;
    }

    return;
  }

  if(!isDefined(transitionduration)) {
    transitionduration = 0;
  }

  if(!isDefined(self.activevisionsetlist)) {
    self.activevisionsetlist = [];
  }

  if(!isDefined(self.activevisionsetlist[visionset])) {
    self.activevisionsetlist[visionset] = 1;
  } else {
    self.activevisionsetlist[visionset]++;
  }

  if(self.activevisionsetlist[visionset] == 1) {
    self visionsetnakedforplayer(visionset, transitionduration);
  }
}

function _visionunsetnakedforplayer(visionset) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  assert(isDefined(self.activevisionsetlist[visionset]), "<dev string:x1b8>");
  self.activevisionsetlist[visionset]--;

  if(self.activevisionsetlist[visionset] == 0) {
    var_8ea03e48c409079c = [];

    foreach(visionindex, visionsetcount in self.activevisionsetlist) {
      if(visionindex == visionset) {
        continue;
      }

      var_8ea03e48c409079c[visionindex] = visionsetcount;
    }

    self.activevisionsetlist = var_8ea03e48c409079c;
    self visionsetnakedforplayer("", 0);

    foreach(visionindex, visionsetcount in var_8ea03e48c409079c) {
      waitframe();
      self visionsetnakedforplayer(visionindex, level.framedurationseconds);
    }
  }
}

function removematchingents_bymodel(name, var_56144cf216112482) {
  ents = getEntArray();

  foreach(ent in ents) {
    if(ent.model == name) {
      if(var_56144cf216112482 && isDefined(ent.target)) {
        removematchingents_bykey(ent.target, "targetname");
      }

      ent delete();
    }
  }
}

function removematchingents_bycodeclassname(name) {
  ents = getEntArray();

  foreach(ent in ents) {
    if(ent.code_classname == name) {
      ent delete();
    }
  }
}

function removematchingents_byclassname(name) {
  ents = getEntArray();

  foreach(ent in ents) {
    if(ent.classname == name) {
      ent delete();
    }
  }
}

function removematchingents_bykey(name, key) {
  ents = getEntArray(name, key);

  foreach(ent in ents) {
    ent delete();
  }
}

function initchallengeandeventglobals() {
  globals = {};
  level.challengeandeventglobals = globals;
  globals.game_type_col = [];
  globals.game_type_col["missions"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_cp_missions");
  globals.game_type_col["dm"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_283088392650cf49");
  globals.game_type_col["war"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_27a9511c6b561209");
  globals.game_type_col["sd"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_28716139268823f9");
  globals.game_type_col["dom"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_9b3fa11c1b49e24a");
  globals.game_type_col["conf"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_ef25fedf53b657bc");
  globals.game_type_col["sr"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_287173392688428f");
  globals.game_type_col["grind"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_grind");
  globals.game_type_col["ball"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_cfecd0d34f64445f");
  globals.game_type_col["infect"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_infect");
  globals.game_type_col["tjugg"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_dc39a236526e4509");
  globals.game_type_col["gun"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_gun");
  globals.game_type_col["grnd"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_8be52fbbc7559ed1");
  globals.game_type_col["siege"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_siege");
  globals.game_type_col["koth"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_e72de898a6de98ec");
  globals.game_type_col["ctf"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_b7b1431c2c18d7ed");
  globals.game_type_col["dd"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_dd");
  globals.game_type_col["tdef"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_bae2324a6357ff25");
  globals.game_type_col["front"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_9596002d37fafad9");
  globals.game_type_col["cmd"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_b7ff231c2c5ac2de");
  globals.game_type_col["arena"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_b6b155127486c1e9");
  globals.game_type_col["cyber"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_cyber");
  globals.game_type_col["rush"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_a237b75bff436418");
  globals.game_type_col["esc"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_a595c41c219e743f");
  globals.game_type_col["vip"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_1572e41c60c50539");
  globals.game_type_col["btm"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_ace80f1c2562eb87");
  globals.game_type_col["rugby"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_rugby");
  globals.game_type_col["arm"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_arm");
  globals.game_type_col["mtmc"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_4083828bb7543117");
  globals.game_type_col["snatch"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_7cad9b981acb29d");
  globals.game_type_col["hq"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_28236c3926461559");
  globals.game_type_col["defcon"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_155388b4618596b");
  globals.game_type_col["pill"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_cb35b96938bb6729");
  globals.game_type_col["blitz"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_400b8b2cb23f693d");
  globals.game_type_col["brm"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_acfbf31c257364fd");
  globals.game_type_col["hvt"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_7a4a101c0919e0e8");
  globals.game_type_col["trial"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_637597fbdf194e7a");
  globals.game_type_col["cp_survival"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_cp_survival");
  globals.game_type_col["cp_wave_sv"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_cp_wave_sv");
  globals.game_type_col["brtdm"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_67c1df9e3d5023ed");
  globals.game_type_col["oic"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_oic");
  globals.game_type_col["ko"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_281f8639264258b0");
  globals.game_type_col["risk"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_94545e5c8846c395");
  globals.game_type_col["hstg"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_c8df63a365d0db66");
  globals.game_type_col["fr"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_282a7939264c4a1e");
  globals.game_type_col["gwbomb"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_gwbomb");
  globals.game_type_col["rescue"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_rescue");
  globals.game_type_col["zm_rb"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_ee1508011908d6f0");
  globals.game_type_col["gwai"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_a51fa5bbd5689172");
  globals.game_type_col["control"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_control");
  globals.game_type_col["ob"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_28127b392637bba3");
  globals.game_type_col["elim"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_e6c4c0cda5869e65");
  globals.game_type_col["benchmark"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_benchmark");
  globals.game_type_col["ballmode"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_ballmode");
  globals.game_type_col["dungeons"] = 10;
  globals.game_type_col["zm_turned"] = 6;
  globals.game_type_col["bounty"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_bounty");
  globals.game_type_col["training_course"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_mp_training_course");
  globals.game_type_col["wm"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_28638839267c28e2");
  globals.game_type_col["war_cranked"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_5da6de525b828211");
  globals.game_type_col["battleroyale_ftue"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"gametype_br_battleroyale_ftue");
  globals.game_type_col["prop"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_6daade69043e19bf");
  globals.game_type_col["gold"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_d6c2bcbb60f4662c");
  globals.game_type_col["sugar"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_590c34b46d60a7c");
  globals.game_type_col["ctdm"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_3b068cdeee31c99e");
  globals.game_type_col["landgrab"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_cd6f6b841b71085d");
  globals.game_type_col["escort"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_2c2fff1df30e716");
  globals.game_type_col["multi"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_884340616e136e57");
  globals.game_type_col["stop_and_go"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_1660b4311a6816ff");
  globals.game_type_col["sabattack"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_34c9f4471729026c");
  globals.game_type_col["sharp"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_72799f3391af97a6");
  globals.game_type_col["cparty"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_a2c715e04cfd72a9");
  globals.game_type_col["zm_rb_survival"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_eccc1680f33f8847");
  globals.game_type_col["slash"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_4828dd14ad92dc63");
  globals.game_type_col["sticks"] = ae_utility::function_14b0b5e8696534b6(#"gametype", #"hash_21de291eea6e1a9f");
  var_c518e25f8f07d61 = function_67138bc0fb9151ff();

  if(isDefined(level.gametypebundle.var_f1f566628cf3f54e)) {
    var_75da502f9432cf4d = getscriptbundlefieldvalue(hashcat(%"hash_1f262b85a18b69c7", level.gametypebundle.var_f1f566628cf3f54e), #"id");

    if(isDefined(var_75da502f9432cf4d)) {
      globals.game_type_col[var_c518e25f8f07d61] = var_75da502f9432cf4d;
    }
  }

  if(!isDefined(globals.game_type_col["dungeons"])) {
    globals.game_type_col["dungeons"] = 10;
  }

  if(!isDefined(globals.game_type_col["zm_turned"])) {
    globals.game_type_col["zm_turned"] = 6;
  }

  if(!isDefined(globals.game_type_col[var_c518e25f8f07d61])) {
    globals.game_type_col[var_c518e25f8f07d61] = ae_utility::function_14b0b5e8696534b6(#"gametype", hashcat(#"hash_e4539b110505a9ee", var_c518e25f8f07d61));
  }
}

function function_67138bc0fb9151ff() {
  var_c518e25f8f07d61 = level.gametypebundle.var_53486d8d1bcaeac7;

  if(!isDefined(var_c518e25f8f07d61)) {
    if(isbrgamemode()) {
      assertmsg("<dev string:x20c>");
      var_c518e25f8f07d61 = "br";
    } else {
      assertmsg("<dev string:x256>");
      var_c518e25f8f07d61 = "war";
    }
  }

  return var_c518e25f8f07d61;
}

function questcircle_create(var_897dae3075ed501f, origin, radius, entityowner) {
  assert(isDefined(self), "<dev string:x2a1>");
  self.mapcircle = spawnquestcircle(var_897dae3075ed501f, origin[0], origin[1], radius, entityowner);
  questcircle_hidefromall();
}

function questcircle_move(neworigin) {
  if(function_985c90b550503e0d()) {
    self.mapcircle.origin = (neworigin[0], neworigin[1], self.mapcircle.origin[2]);
    return;
  }

  assertmsg("<dev string:x300>");
}

function function_46937702faf2b20d(neworigin, newradius, time) {
  if(function_985c90b550503e0d()) {
    if(!isDefined(newradius)) {
      newradius = self.mapcircle.origin[2];
    }

    var_93ea7a66175e78e1 = (neworigin[0], neworigin[1], newradius);
    self.mapcircle moveTo(var_93ea7a66175e78e1, time);
    return;
  }

  assertmsg("<dev string:x364>");
}

function function_27df4a8c168476e9(newindex) {
  if(function_985c90b550503e0d()) {
    self.mapcircle setquestcircleindex(newindex);
    return;
  }

  assertmsg("<dev string:x3ca>");
}

function function_339633e26ca732ea(coloroverride) {
  if(function_985c90b550503e0d()) {
    if(isDefined(coloroverride)) {
      self.mapcircle function_8de31a167f12c673(coloroverride);
    } else {
      self.mapcircle function_8de31a167f12c673();
    }

    return;
  }

  assertmsg("<dev string:x432>");
}

function questcircle_showtoall() {
  if(function_985c90b550503e0d()) {
    self.mapcircle show();
    return;
  }

  assertmsg("<dev string:x4a2>");
}

function function_5b1f02a1690aa24c(teamname) {
  foreach(player in teams::getteamdata(teamname, "players")) {
    questcircle_showtoplayer(player);
  }
}

function questcircle_hidefromall() {
  if(function_985c90b550503e0d()) {
    self.mapcircle hide();
    return;
  }

  assertmsg("<dev string:x50b>");
}

function questcircle_showtoplayer(player) {
  if(function_985c90b550503e0d()) {
    self.mapcircle showtoplayer(player);
    return;
  }

  assertmsg("<dev string:x576>");
}

function questcircle_hidefromplayer(player) {
  if(function_985c90b550503e0d()) {
    self.mapcircle hidefromplayer(player);
    return;
  }

  assertmsg("<dev string:x5e2>");
}

function function_1f7fc1f084e4ee44(teamname) {
  foreach(player in teams::getteamdata(teamname, "players")) {
    questcircle_hidefromplayer(player);
  }
}

function function_c6672ab2d442f695(fadetime) {
  if(function_985c90b550503e0d()) {
    self.mapcircle questcirclefadeout(fadetime);
    return;
  }

  assertmsg("<dev string:x650>");
}

function function_12b83090e6a63b86() {
  if(function_985c90b550503e0d()) {
    self.mapcircle function_e0574b99a7acea79();
    return;
  }

  assertmsg("<dev string:x6b7>");
}

function function_d46d8731ed9d281(newradius) {
  if(function_985c90b550503e0d()) {
    self.mapcircle.origin = (self.mapcircle.origin[0], self.mapcircle.origin[1], newradius);
    return;
  }

  assertmsg("<dev string:x720>");
}

function questcircle_delete() {
  if(function_985c90b550503e0d()) {
    self.mapcircle delete();
    self.mapcircle = undefined;
  }
}

function questcircle_getorigin() {
  return self.mapcircle.origin ?? (0, 0, 0);
}

function function_985c90b550503e0d() {
  return isDefined(self.mapcircle);
}

function function_4879dfc7047f9668() {
  if(!function_985c90b550503e0d()) {
    return [];
  }

  circleorigin = questcircle_getorigin();
  return getplayersinradius(circleorigin, circleorigin[2]);
}

function function_50dcc41281a10ae6(var_897dae3075ed501f, origin, radius, var_af69f71c1f9d97a4) {
  assert(isDefined(self), "<dev string:x2a1>");
  self.var_ff099728517fe06 = spawnquestcircle(var_897dae3075ed501f, origin[0], origin[1], radius, var_af69f71c1f9d97a4);
  function_2197b380878e7ce5();
}

function function_97e255c843f6d72f(neworigin) {
  if(function_d1278c8f8c4819da()) {
    self.var_ff099728517fe06.origin = (neworigin[0], neworigin[1], self.var_ff099728517fe06.origin[2]);
    return;
  }

  assertmsg("<dev string:x789>");
}

function function_62882a3ac23ea349() {
  if(function_d1278c8f8c4819da()) {
    self.var_ff099728517fe06 show();
    return;
  }

  assertmsg("<dev string:x7ee>");
}

function function_2197b380878e7ce5() {
  if(function_d1278c8f8c4819da()) {
    self.var_ff099728517fe06 hide();
    return;
  }

  assertmsg("<dev string:x858>");
}

function function_a876d3dd7d7b002b(player) {
  if(function_d1278c8f8c4819da()) {
    self.var_ff099728517fe06 showtoplayer(player);
    return;
  }

  assertmsg("<dev string:x8c4>");
}

function function_167207183beca56f(player) {
  if(function_d1278c8f8c4819da()) {
    self.var_ff099728517fe06 hidefromplayer(player);
    return;
  }

  assertmsg("<dev string:x931>");
}

function function_c320a0eb32354330(newradius) {
  if(function_d1278c8f8c4819da()) {
    self.var_ff099728517fe06.origin = (self.var_ff099728517fe06.origin[0], self.var_ff099728517fe06.origin[1], newradius);
    return;
  }

  assertmsg("<dev string:x9a0>");
}

function function_b67daf7bb752a06d() {
  if(function_d1278c8f8c4819da()) {
    self.var_ff099728517fe06 delete();
  }
}

function function_30d947695364f2a8() {
  return self.var_ff099728517fe06.origin ?? (0, 0, 0);
}

function function_d1278c8f8c4819da() {
  return isDefined(self.var_ff099728517fe06);
}

function function_5ed1978667757cd0(var_897dae3075ed501f, origin, radius, var_af69f71c1f9d97a4) {
  assert(isDefined(self), "<dev string:x2a1>");
  self.var_ff09a7285180039 = spawnquestcircle(var_897dae3075ed501f, origin[0], origin[1], radius, var_af69f71c1f9d97a4);
  function_7360dc19b06fe117();
}

function function_a2f6f0090613fc51(neworigin) {
  if(function_bfe35129316b29d4()) {
    self.var_ff09a7285180039.origin = (neworigin[0], neworigin[1], self.var_ff09a7285180039.origin[2]);
    return;
  }

  assertmsg("<dev string:xa0a>");
}

function function_469602506da73e37() {
  if(function_bfe35129316b29d4()) {
    self.var_ff09a7285180039 show();
    return;
  }

  assertmsg("<dev string:xa6f>");
}

function function_7360dc19b06fe117() {
  if(function_bfe35129316b29d4()) {
    self.var_ff09a7285180039 hide();
    return;
  }

  assertmsg("<dev string:xad9>");
}

function function_29a8d129125011c1(player) {
  if(function_bfe35129316b29d4()) {
    self.var_ff09a7285180039 showtoplayer(player);
    return;
  }

  assertmsg("<dev string:xb45>");
}

function function_fa7bd46fb69fa021(player) {
  if(function_bfe35129316b29d4()) {
    self.var_ff09a7285180039 hidefromplayer(player);
    return;
  }

  assertmsg("<dev string:xbb2>");
}

function function_2c965632b33985b2(newradius) {
  if(function_bfe35129316b29d4()) {
    self.var_ff09a7285180039.origin = (self.var_ff09a7285180039.origin[0], self.var_ff09a7285180039.origin[1], newradius);
    return;
  }

  assertmsg("<dev string:xc21>");
}

function function_3bc63264eca52a8f() {
  if(function_bfe35129316b29d4()) {
    self.var_ff09a7285180039 delete();
  }
}

function function_4964d08dd46b5c82() {
  return self.var_ff09a7285180039.origin ?? (0, 0, 0);
}

function function_bfe35129316b29d4() {
  return isDefined(self.var_ff09a7285180039);
}

function function_de7fe184eb0e834c(var_5df2d410e3102a87) {
  self.mapcircle endon(#"death");
  circle_origin = self.origin;

  if(!isDefined(var_5df2d410e3102a87)) {
    var_5df2d410e3102a87 = level.players;
  }

  if(!isDefined(minimap_floor)) {
    minimap_floor = function_2c377fe2754d7b3c(circle_origin);
  }

  while(true) {
    foreach(player in var_5df2d410e3102a87) {
      if(isDefined(player)) {
        if(player.var_1e8e6d27dc0e62a2 == minimap_floor) {
          questcircle_showtoplayer(player);
          continue;
        }

        questcircle_hidefromplayer(player);
      }
    }

    wait 0.5;
  }
}

function function_2c377fe2754d7b3c(location) {
  if(!isDefined(level.var_13fa4c3412019234)) {
    level.var_13fa4c3412019234 = getEntArray("trigger_multiple_set_minimap_floor", #classname);
  }

  if(!isDefined(level.var_fb015deb4c030b5d)) {
    level.var_fb015deb4c030b5d = utility::spawn_script_origin();
  }

  level.var_fb015deb4c030b5d.origin = location;

  foreach(var_16dfeeed09abfc2f in level.var_13fa4c3412019234) {
    if(level.var_fb015deb4c030b5d istouching(var_16dfeeed09abfc2f)) {
      return var_16dfeeed09abfc2f.script_floor_number;
    }
  }
}

function trackprojectiles() {
  if(!isDefined(level.projectilekillstreaks)) {
    level.projectilekillstreaks = [];
  }

  if(!isDefined(level.var_4043363bc821bd45)) {
    level.var_4043363bc821bd45 = 0;
  }

  while(true) {
    level.grenades = getEntArray("grenade", #classname);
    level.missiles = getEntArray("rocket", #classname);
    level.projectilepartition = undefined;
    level.smallprojectilepartition = undefined;
    waitframe();
  }
}

function createprojectilepartition() {
  if(isDefined(level.projectilepartition)) {
    return;
  }

  projectiles = function_be0dd53539a68b65(level.grenades, level.missiles, weapon::function_3aafcaf7ff6dea9e(), level.projectilekillstreaks);
  level.projectilepartition = utility::create_partition(projectiles, 400, 1);
}

function game_utility_init() {
  utility::issharedfuncdefined(#"game_utility", #"init", 1);

  [[utility::getsharedfunc(#"game_utility", #"init")]]();

  utility::issharedfuncdefined(#"game_utility", #"gettimesincegamestart", 1);

  battlepassxpscale = function_846dc4e6907bc44b();
  var_2af1a539e6721515 = function_e4e11cbe904e34f5();

  if(var_2af1a539e6721515 && (battlepassxpscale > 4 || battlepassxpscale < 0)) {
    exitlevel(0);
  }

  level addbattlepassxpmultiplier(battlepassxpscale, "online_global_battle_xpscale");
}

function values_init() {
  val::register("player_for_spawn_logic", 1, 0, "$self", &function_7ede3430a7d69ad3, "$value");
  val::register("cg_drawcrosshair", 1, 0, "$self", &set_allow_crosshair, "$value");
  val::register("show_hud_names", 1, 0, "$self", &function_5708680129e26f47, "$value");
  val::register("show_legs_and_shadow", 1, 0, "$self", &function_548cb1b3212dac11, "$value");
}

function private function_7ede3430a7d69ad3(b_value = 1) {
  self ignorecharacterduringspawnselection(!b_value);
}

function function_6e5351c7174b32b4() {
  xpmodifier = level getbattlepassxpmultiplier();
  var_6ac9fec241bedac1 = 1;
  var_b1cc56b8b3c10c20 = getdvarint(@ "hash_a429ab6edb6e3023", 0) == 0;

  if(var_b1cc56b8b3c10c20) {
    var_b1cc56b8b3c10c20 = function_e4e11cbe904e34f5();
  }

  if((xpmodifier > 4 || xpmodifier < 0) && var_b1cc56b8b3c10c20) {
    exitlevel(0);
  }

  if(self isbnetigrplayer()) {
    var_6ac9fec241bedac1 = getbnetigrbattlepassxpmultiplier();
  }

  returnval = xpmodifier * var_6ac9fec241bedac1;
  return returnval;
}

function getbattlepassxpmultiplier() {
  if(!isDefined(self.battlepassxpmultipliers)) {
    return 1;
  }

  modifiertotal = 1;

  foreach(modifier in self.battlepassxpmultipliers) {
    if(!isDefined(modifier)) {
      continue;
    }

    modifiertotal *= modifier;
  }

  return modifiertotal;
}

function addbattlepassxpmultiplier(multiplier, ref) {
  maxmultiplier = 4 / level getbattlepassxpmultiplier();

  if(!function_e4e11cbe904e34f5()) {
    maxmultiplier = 2147483647;
  }

  if(multiplier > maxmultiplier) {
    return;
  }

  if(!isDefined(self.battlepassxpmultipliers)) {
    self.battlepassxpmultipliers = [];
  }

  if(isDefined(self.battlepassxpmultipliers[ref])) {
    self.battlepassxpmultipliers[ref] = max(self.battlepassxpmultipliers[ref], multiplier);
    return;
  }

  self.battlepassxpmultipliers[ref] = multiplier;
}

function function_2616809fffa8657f() {
  return function_815e978748e52d97() ? getglobalxpscale() : 1;
}

function function_9bfaf55b1b68d20d() {
  return function_b5d06ecc3a6bfdf() ? function_d4ae9dc77d0f0da9() : 1;
}

function function_1312a7e835f15b66() {
  playlistid = getplaylistid();
  playlistxpscale = 1;

  if(playlistid != 0 && function_5d1f7cc0b3c22614(playlistid)) {
    playlistxpscale = getplaylistxpscale(playlistid);
  }

  return playlistxpscale;
}

function function_c6e89e9bd38dba2c() {
  var_5fc6bf356ccd0cbd = function_2616809fffa8657f();
  var_d31a8a5329fb6ff7 = function_9bfaf55b1b68d20d();
  playlistxpscale = function_1312a7e835f15b66();
  return int(max(max(var_5fc6bf356ccd0cbd, playlistxpscale), var_d31a8a5329fb6ff7));
}

function function_52f600c9a675164c() {
  playlistid = getplaylistid();
  xpscale = 1;
  playlistxpscale = 1;
  var_d31a8a5329fb6ff7 = 1;

  if(function_9f6eff9c1ddd8433()) {
    xpscale = function_387bbf731f6e5c95();
  }

  if(function_ff364161d2dfddbb()) {
    var_d31a8a5329fb6ff7 = function_310db1dca96cc9ed();
  }

  if(!isDefined(playlistid) || playlistid == 0) {
    return int(max(xpscale, var_d31a8a5329fb6ff7));
  }

  if(function_5d1f7cc0b3c22614(playlistid)) {
    playlistxpscale = function_e038053365acb66a(playlistid);
  }

  return int(max(max(xpscale, playlistxpscale), var_d31a8a5329fb6ff7));
}

function function_846dc4e6907bc44b() {
  playlistid = getplaylistid();
  xpscale = 1;
  playlistxpscale = 1;
  var_d31a8a5329fb6ff7 = 1;

  if(function_c5a506dc6361acf6()) {
    xpscale = function_9f6d574c59cedd68();
  }

  if(function_a1513c1d2de192ce()) {
    var_d31a8a5329fb6ff7 = function_50ee0432d3da51b0();
  }

  if(!isDefined(playlistid) || playlistid == 0) {
    return int(max(xpscale, var_d31a8a5329fb6ff7));
  }

  if(function_5d1f7cc0b3c22614(playlistid)) {
    playlistxpscale = function_32260acebced62e7(playlistid);
  }

  return int(max(max(xpscale, playlistxpscale), var_d31a8a5329fb6ff7));
}

function function_de67813d104116b6() {
  playlistid = getplaylistid();
  xpscale = 1;
  playlistxpscale = 1;

  if(function_6dde6d8a9c8392df()) {
    xpscale = function_94663004267ca0d9();
  }

  if(!isDefined(playlistid) || playlistid == 0) {
    return xpscale;
  }

  if(function_5d1f7cc0b3c22614(playlistid)) {
    playlistxpscale = function_25cb024cd49198de(playlistid);
  }

  return int(max(xpscale, playlistxpscale));
}

function function_9780a6a356d5aa72() {
  playlistid = getplaylistid();
  xpscale = 1;
  playlistxpscale = 1;

  if(function_2edac182960c6ef()) {
    xpscale = function_fa9fd5cf61790039();
  }

  if(!isDefined(playlistid) || playlistid == 0) {
    return xpscale;
  }

  if(function_5d1f7cc0b3c22614(playlistid)) {
    playlistxpscale = function_417418fbe704c382(playlistid);
  }

  return int(max(xpscale, playlistxpscale));
}

function private set_allow_crosshair(b_value = 0) {}

function gettimepassed() {
  if(!(isDefined(level.starttime) && isDefined(level.discardtime))) {
    return 0;
  }

  if(level.timerstopped) {
    return (level.timerpausetime - level.starttime - level.discardtime - level.overtimetotal);
  }

  return gettime() - level.starttime - level.discardtime - level.overtimetotal;
}

function private function_19529f93bc3bc417() {
  assert(isDefined(self));
  assert(isPlayer(self));
  player = self;

  if(!isDefined(player.var_445b97b81bcc1707)) {
    var_445b97b81bcc1707 = spawnStruct();
    var_445b97b81bcc1707.var_ba540e558e110552 = 0;

    if(!isDefined(player.operatorcustomization)) {
      if(isDefined(player.team) && team_utility::isgameplayteam(player.team)) {
        player utility::callsharedfunc(#"game", #"getoperatorcustomization");
      }
    }

    if(isDefined(player.operatorcustomization) && isDefined(player.operatorcustomization.skinlootid)) {
      var_445b97b81bcc1707.var_a92b9b2513205ee6 = operator::function_647772866281c051(player.operatorcustomization.skinlootid);
    }

    var_aa1a608286de80e = utility::ismp() && !isbrgamemode() && getgametype() != "ob" && getgametype() != "ob_rift_run" && getgametype() != "ob_pvpve";

    if(var_aa1a608286de80e) {
      var_7a7f7d66f297edf7 = player operator::function_d24f366ea9117af1();

      if(isDefined(var_7a7f7d66f297edf7)) {
        var_445b97b81bcc1707.var_8e3fc0f51217cd3f = operator::function_647772866281c051(var_7a7f7d66f297edf7);
      }

      var_7d1157c4b4b08b6d = player operator::function_ef2efa78a5ae293f();

      if(isDefined(var_7d1157c4b4b08b6d)) {
        var_445b97b81bcc1707.var_9fee9ed88db6b5ed = operator::function_647772866281c051(var_7d1157c4b4b08b6d);
      }
    }

    player.var_445b97b81bcc1707 = var_445b97b81bcc1707;
  }

  return player.var_445b97b81bcc1707;
}

function private function_71298cc395fc1b5a(var_689e96c1f3c97dcd) {
  assert(isPlayer(self));
  var_2185dfe521d70bc2 = function_19529f93bc3bc417();
  var_2185dfe521d70bc2.var_ba540e558e110552 = 0;

  if(!isDefined(self.var_3e7c96b4c1dd9367)) {
    self.var_3e7c96b4c1dd9367 = 0;
  }

  if(isDefined(var_2185dfe521d70bc2.var_a92b9b2513205ee6) || isDefined(var_2185dfe521d70bc2.var_8e3fc0f51217cd3f) || isDefined(var_2185dfe521d70bc2.var_9fee9ed88db6b5ed)) {
    var_2185dfe521d70bc2.var_ba540e558e110552++;

    foreach(other in self getfireteammembers()) {
      if(other == var_689e96c1f3c97dcd) {
        continue;
      }

      var_2185dee521d7098f = other function_19529f93bc3bc417();
      var_dba75470e8db80f8 = var_2185dfe521d70bc2.var_a92b9b2513205ee6 == var_2185dee521d7098f.var_a92b9b2513205ee6;
      var_9403ce97a67de6fd = var_2185dfe521d70bc2.var_8e3fc0f51217cd3f == var_2185dee521d7098f.var_8e3fc0f51217cd3f;
      var_df337730bd717e8b = var_2185dfe521d70bc2.var_9fee9ed88db6b5ed == var_2185dee521d7098f.var_9fee9ed88db6b5ed;

      if(var_dba75470e8db80f8 || var_9403ce97a67de6fd || var_df337730bd717e8b) {
        var_2185dfe521d70bc2.var_ba540e558e110552++;
      }
    }
  }

  self.var_3e7c96b4c1dd9367 = max(self.var_3e7c96b4c1dd9367, var_2185dfe521d70bc2.var_ba540e558e110552);
}

function function_f3b8c430e6514f98(playeractive) {
  assert(isPlayer(self));

  if(!level.onlinegame) {
    return;
  }

  if(!isDefined(self)) {
    return;
  }

  if(playeractive) {
    function_71298cc395fc1b5a();

    foreach(member in self getfireteammembers()) {
      member function_71298cc395fc1b5a();
    }

    return;
  }

  self.var_445b97b81bcc1707 = undefined;

  foreach(member in self getfireteammembers()) {
    member function_71298cc395fc1b5a(self);
  }
}

function function_b3da48d8b8bfe95b() {
  assert(isPlayer(self));

  if(!isDefined(self.var_445b97b81bcc1707)) {
    return 0;
  }

  return self.var_445b97b81bcc1707.var_ba540e558e110552;
}

function function_5af8fb9297d3a787(var_57784071e81385f, radarstate, var_dafd45f39f6ec87) {
  if(!function_6bf4f7f554c07a7f(var_57784071e81385f)) {
    return false;
  }

  if(!isDefined(radarstate)) {
    return false;
  }

  var_57784071e81385f setscriptablepartstate("radar", radarstate, 0);

  if(var_dafd45f39f6ec87) {
    if(radarstate == "on") {
      self.owner function_d35b7b585d7fc266(var_dafd45f39f6ec87, 1);
    } else {
      self.owner function_2c796b5cbe343df3(var_dafd45f39f6ec87);
    }
  }

  return true;
}

function function_6bf4f7f554c07a7f(var_57784071e81385f) {
  if(!getcodegate(#"hash_ecef4482de4a4fa2")) {
    return false;
  }

  if(!var_57784071e81385f.bundle.var_5768d12e53aefe9a) {
    return false;
  }

  if(!var_57784071e81385f getscriptablehaspart("radar")) {
    return false;
  }

  if(utility::function_9e8f69121ec4b65d(#"hash_ea8fecbd6f019225")) {
    return false;
  }

  return true;
}

function function_da5d11dbc396e28a(xptype, basexp) {
  assert(isPlayer(self));

  if(!isxhash(xptype)) {
    assert(0, "<dev string:xc8b>");
    xptype = getxhash(xptype);
  }

  modifier = 0;

  if(!isDefined(self.var_100e04866d097e0)) {
    self.var_100e04866d097e0 = 0;
  }

  partysize = self getprivatepartysize();
  self.var_100e04866d097e0 = max(self.var_100e04866d097e0, partysize);

  if(partysize == 2) {
    switch (xptype) {
      case #"account":
        modifier = level.var_12c9f0afb279b0c4;
        break;
      case #"weapon":
        modifier = level.var_75eb11c5521aec04;
        break;
      case #"bp":
        modifier = level.var_48d978555dd5643e;
        break;
    }
  } else if(partysize == 3) {
    switch (xptype) {
      case #"account":
        modifier = level.var_12c9f1afb279b2f7;
        break;
      case #"weapon":
        modifier = level.var_75eb12c5521aee37;
        break;
      case #"bp":
        modifier = level.var_48d979555dd56671;
        break;
    }
  } else if(partysize >= 4) {
    switch (xptype) {
      case #"account":
        modifier = level.var_9f41e4edef0a25e2;
        break;
      case #"weapon":
        modifier = level.var_464c2753225e9622;
        break;
      case #"bp":
        modifier = level.var_7ca8c63b5b1e7b64;
        break;
    }
  }

  return int(basexp * modifier);
}

function function_7c41bb821a58f0a2(xptype, basexp) {
  assert(isPlayer(self));

  if(!isxhash(xptype)) {
    assert(0, "<dev string:xc8b>");
    xptype = getxhash(xptype);
  }

  modifier = 0;
  var_2fd90b4e413c7d56 = function_b3da48d8b8bfe95b();

  if(var_2fd90b4e413c7d56 == 2) {
    switch (xptype) {
      case #"account":
        modifier = level.var_b3047f71baa5ddfc;
        break;
      case #"weapon":
        modifier = level.var_6e773116db9931c;
        break;
      case #"bp":
        modifier = level.var_6f6bbb94bbeb9d6;
        break;
    }
  } else if(var_2fd90b4e413c7d56 >= 3) {
    switch (xptype) {
      case #"account":
        modifier = level.var_9c764a991b12ce33;
        break;
      case #"weapon":
        modifier = level.var_edd4a79d616d3d53;
        break;
      case #"bp":
        modifier = level.var_2c52fb1b3a3d7929;
        break;
    }
  }

  return int(basexp * modifier);
}

function private function_5708680129e26f47(b_value) {}

function private function_548cb1b3212dac11(b_value = 1) {
  if(b_value) {
    self showlegsandshadow();
    return;
  }

  self hidelegsandshadow();
}

function function_c4ff84a7288ed707() {
  assert(!level.var_13b70b3b5724494f, "<dev string:xca5>");

  if(!isDefined(level.var_c4ff84a7288ed707)) {
    level.var_c4ff84a7288ed707 = 0;
  }

  level.var_c4ff84a7288ed707++;
}

function function_48cf7b776b9642d3() {
  if(!level.var_c4ff84a7288ed707) {
    return;
  }

  level.var_c4ff84a7288ed707--;

  if(!level.var_c4ff84a7288ed707) {
    level.var_c4ff84a7288ed707 = undefined;
  }
}