/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\weaponrank.gsc
**************************************/

#using script_26f5997b01261edd;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using scripts\common\progression_utility;
#using scripts\common\weapon;

#namespace weaponrank;

function init() {
  if(getdvarint(@ "hash_e6afce2cf5cf7515", 0)) {
    return;
  }

  if(!isDefined(level.var_431d3dd6b0605770)) {
    level.var_431d3dd6b0605770 = getdvarint(@ "hash_bd2bb9f10c3af5e8", 1);
  }

  loadweaponranktable();
  level.activearmoryenabled = getdvarint(@ "hash_53b03e37a92e4ce8", 1) == 1;
  level.var_c772be8094b38181 = getdvarfloat(@ "hash_ca4ce52ff089426", 0.2);
  level.var_8b100e8162654a78 = game_utility::function_52f600c9a675164c();
  addglobalweaponrankxpmultiplier(level.var_8b100e8162654a78, "online_global_weapon_xpscale");
  level.var_bf6e0b80d2cc59ae = getgametypeweaponxpmultiplier();
  level thread onplayerconnect();
}

function onplayerconnect() {
  for(;;) {
    level waittill(#"connected", player);

    if(!isai(player)) {
      if(level.weaponxpenabled) {
        var_94ac59e71acb4c18 = getdvarint(@ "online_mp_party_weapon_xpscale");
        isinparty = player getprivatepartysize() > 1;

        if(isinparty) {
          player addweaponrankxpmultiplier(var_94ac59e71acb4c18, "online_mp_party_weapon_xpscale");
        }
      }
    }
  }
}

function private function_a7ffebf6a96595a0(projectref, weaponranktablebundle) {
  assert(isDefined(level.var_d7d85d1113d7d3d2));
  assert(!isDefined(level.var_d7d85d1113d7d3d2[projectref]));
  maxrank = weaponranktablebundle.maxrank;
  var_d52103b73d570051 = weaponranktablebundle.var_d52103b73d570051;
  var_2ac50a0e4ba913c0 = weaponranktablebundle.var_2ac50a0e4ba913c0;
  level.var_d7d85d1113d7d3d2[projectref] = spawnStruct();
  level.var_d7d85d1113d7d3d2[projectref].maxrank = maxrank;
  level.var_d7d85d1113d7d3d2[projectref].var_d52103b73d570051 = var_d52103b73d570051;
  level.var_d7d85d1113d7d3d2[projectref].var_2ac50a0e4ba913c0 = var_2ac50a0e4ba913c0;
  level.var_d7d85d1113d7d3d2[projectref].rankinfo = [];

  for(rankid = 0; rankid <= maxrank; rankid++) {
    weaponranktableentry = progression_utility::function_7602a04bc7c08c34(weaponranktablebundle.weaponranklist[rankid].rank);
    rankinfo = spawnStruct();
    rankinfo.minxp = weaponranktableentry.minxp;
    rankinfo.xptonextrank = weaponranktableentry.xptonext;
    rankinfo.maxxp = weaponranktableentry.maxxp;
    level.var_d7d85d1113d7d3d2[projectref].rankinfo[rankid] = rankinfo;
    assert(rankinfo.minxp + rankinfo.xptonextrank == rankinfo.maxxp, "<dev string:x24>" + rankid + "<dev string:x3b>" + projectref + "<dev string:x49>");
  }
}

function loadweaponranktable() {
  if(!isDefined(level.var_d7d85d1113d7d3d2) && game[#"levelcache"].var_d7d85d1113d7d3d2) {
    level.var_d7d85d1113d7d3d2 = game[#"levelcache"].var_d7d85d1113d7d3d2;
    level.var_3c549d90fbff3cd0 = game[#"levelcache"].var_3c549d90fbff3cd0;
    level.var_dc1abb305baf0c52 = game[#"levelcache"].var_dc1abb305baf0c52;
    return;
  }

  level.var_d7d85d1113d7d3d2 = [];
  level.var_dc1abb305baf0c52 = 0;
  var_8dfdaabeb8f5f04a = progression_utility::function_7bde1faea3e37e6();

  if(isDefined(var_8dfdaabeb8f5f04a)) {
    assert(isDefined(var_8dfdaabeb8f5f04a.var_d7d85d1113d7d3d2));
    level.var_dc1abb305baf0c52 = 1;

    foreach(entry in var_8dfdaabeb8f5f04a.var_d7d85d1113d7d3d2) {
      projectref = entry.projectref;
      weaponranktablebundle = getscriptbundle(entry.weaponranktable);
      function_a7ffebf6a96595a0(projectref, weaponranktablebundle);
    }
  } else {
    projectref = "all";
    weaponranktablebundle = progression_utility::getweaponranktablebundle();
    function_a7ffebf6a96595a0(projectref, weaponranktablebundle);
  }

  level.var_3c549d90fbff3cd0 = spawnStruct();
  level.var_3c549d90fbff3cd0.maxweaponranks = [];
  level.var_3c549d90fbff3cd0.var_f8df7d5afd1ff391 = [];
  level.var_3c549d90fbff3cd0.var_1b3b791551432906 = [];
  var_f72de877ddcf00b7 = function_6964cf29cc187092();
  weaponsscriptbundle = weapon::function_16ff7d597f441100();

  if(weaponsscriptbundle) {
    bundlevalues = [#"ref", #"weaponprogression", #"hash_a9dd520c2fca5b", #"hash_8fda8cc8830728a4"];

    foreach(weaponname in weaponsscriptbundle) {
      if(getdvarint(@ "hash_76b61b42484b128f", 0) == 1) {
        println("<dev string:x82>" + weaponname);
      }

      weaponscriptbundle = weapon::function_659a3e10e8d1c91c(weaponname, bundlevalues);

      if(weaponscriptbundle) {
        rootname = weaponscriptbundle.ref;
        maxrank = weaponscriptbundle.weaponprogression.size;
        var_3a85739023e3cf42 = weaponscriptbundle.var_3a85739023e3cf42;

        if(level.var_431d3dd6b0605770 && weaponscriptbundle.var_a1ce61685bb64675) {
          var_aecb159d1aa94bae = getscriptbundlefieldvalues(weaponscriptbundle.var_a1ce61685bb64675, bundlevalues);

          if(var_aecb159d1aa94bae.ref) {
            var_8926f72ffef912e5 = var_aecb159d1aa94bae.ref;
            maxrank = var_aecb159d1aa94bae.weaponprogression.size;
            var_3a85739023e3cf42 = var_aecb159d1aa94bae.var_3a85739023e3cf42;
          }
        }

        if(!isDefined(rootname) || rootname == "" || maxrank == 0) {
          continue;
        }

        projectname = var_f72de877ddcf00b7[rootname];

        if(!isDefined(projectname)) {
          println("<dev string:xa3>" + rootname + "<dev string:xba>");
        }

        level.var_3c549d90fbff3cd0.var_1b3b791551432906[rootname] = var_f72de877ddcf00b7[rootname];
        maxrank = int(maxrank);
        var_312b04b0a9d6b25 = getmaxweaponrank(var_8926f72ffef912e5 ?? rootname);
        assert(maxrank <= var_312b04b0a9d6b25, "<dev string:xd6>" + rootname + "<dev string:xe2>" + maxrank + "<dev string:xf7>" + var_312b04b0a9d6b25);
        level.var_3c549d90fbff3cd0.maxweaponranks[rootname] = maxrank;
        var_63d82eecabc68b79 = int(var_3a85739023e3cf42.size - 1);

        if(var_63d82eecabc68b79 > 0) {
          level.var_3c549d90fbff3cd0.var_f8df7d5afd1ff391[rootname] = var_3a85739023e3cf42[var_63d82eecabc68b79].prestige;
        }
      }
    }
  }

  assert(level.var_3c549d90fbff3cd0.maxweaponranks.size > 0, "<dev string:x124>" + getxhashsourcename(level.gamemodebundle.weaponlist) + "<dev string:x153>");

  if(!isDefined(game[#"levelcache"])) {
    game[#"levelcache"] = {};
  }

  game[#"levelcache"].var_d7d85d1113d7d3d2 = level.var_d7d85d1113d7d3d2;
  game[#"levelcache"].var_3c549d90fbff3cd0 = level.var_3c549d90fbff3cd0;
  game[#"levelcache"].var_dc1abb305baf0c52 = level.var_dc1abb305baf0c52;
}

function getplayerweaponrank(rootweapon) {
  assert(weaponhasranks(rootweapon));
  weaponxp = getplayerweaponrankxp(rootweapon);
  var_52b957f061170f2b = function_537a18f0105123c2(rootweapon);
  rank = getweaponrankforxp(rootweapon, weaponxp, var_52b957f061170f2b);
  return rank;
}

function getplayerweaponrankxp(rootweapon, type) {
  assert(weaponshouldgetxp(rootweapon), "<dev string:x16d>");

  if(!isDefined(type)) {
    type = "all";
  }

  switch (type) {
    case #"hash_fa24c8f6bd607cf8":
      mpxp = self getplayerdata("common", "sharedProgression", "weaponLevel", rootweapon, "mpXP");
      return mpxp;
    case #"hash_fa1ebcf6bd5bece6":
      cpxp = self getplayerdata("common", "sharedProgression", "weaponLevel", rootweapon, "cpXP");
      return cpxp;
    case #"hash_c482c6c109150a4":
      mpxp = self getplayerdata("common", "sharedProgression", "weaponLevel", rootweapon, "mpXP");
      cpxp = self getplayerdata("common", "sharedProgression", "weaponLevel", rootweapon, "cpXP");
      return (mpxp + cpxp);
  }
}

function function_537a18f0105123c2(rootweapon) {
  assert(weaponshouldgetxp(rootweapon), "<dev string:x16d>");
  prestige = self getplayerdata("common", "sharedProgression", "weaponLevel", rootweapon, "prestige");
  return prestige;
}

function isplayerweaponatmaxxp(rootweapon) {
  assert(weaponhasranks(rootweapon));
  currentxp = getplayerweaponrankxp(rootweapon);
  maxxp = getweaponmaxrankxp(rootweapon);
  var_f8df7d5afd1ff391 = function_58b1211fcca8cea9(rootweapon);

  if(var_f8df7d5afd1ff391 > 0) {
    maxxp *= var_f8df7d5afd1ff391;
  }

  var_a908114816db725b = function_dd221186b9c65113(rootweapon);
  return currentxp >= maxxp + var_a908114816db725b;
}

function weaponshouldgetxp(weapon) {
  var_e899a72722c9f941 = getdvarint(@ "hash_39c5e2e95ae3c2e6", 1) == 1;

  if(!var_e899a72722c9f941 && self.pers["rank"] < 3 && !getdvarint(@ "force_challenges")) {
    return 0;
  }

  rootname = weapon::getweaponrootname(weapon);
  return weaponhasranks(rootname);
}

function weaponhasranks(rootname) {
  if(!isDefined(level.var_3c549d90fbff3cd0.maxweaponranks[rootname])) {
    return 0;
  }

  hasranks = level.var_3c549d90fbff3cd0.maxweaponranks[rootname] > 0;
  assert(!hasranks || isenumvaluevalid("<dev string:x1af>", "<dev string:x1b6>", rootname) || level.weaponmapdata[rootname].var_a1ce61685bb64675 && isenumvaluevalid("<dev string:x1af>", "<dev string:x1b6>", level.weaponmapdata[rootname].var_a1ce61685bb64675), "<dev string:x1c4>" + rootname + "<dev string:x1c6>");
  return hasranks;
}

function getweaponmaxrankxp(rootweapon) {
  assert(weaponhasranks(rootweapon));
  maxrank = getmaxweaponrankforrootweapon(rootweapon);
  return getweaponrankinfomaxxp(rootweapon, maxrank);
}

function function_d470ca0f7e34f679(rootweapon) {
  var_ed14923ecdf258af = function_30f0a3aa3c1905ea(rootweapon);
  return level.var_d7d85d1113d7d3d2[var_ed14923ecdf258af].var_d52103b73d570051 ?? 0;
}

function function_d5b701bc5ecb8f40(rootweapon) {
  var_ed14923ecdf258af = function_30f0a3aa3c1905ea(rootweapon);
  return level.var_d7d85d1113d7d3d2[var_ed14923ecdf258af].var_2ac50a0e4ba913c0 ?? 0;
}

function function_dd221186b9c65113(rootweapon) {
  var_e3e9e55c4665e27d = function_d470ca0f7e34f679(rootweapon);
  var_52ee9cac2b1371f7 = function_d5b701bc5ecb8f40(rootweapon);
  return var_e3e9e55c4665e27d * var_52ee9cac2b1371f7;
}

function getweaponrankforxp(rootweapon, xpval, prestige) {
  if(xpval == 0) {
    return 0;
  }

  var_fbca620bb9b3e67 = getmaxweaponrankforrootweapon(rootweapon) - 1;
  var_ffe8c20bbe39ed2 = getweaponrankinfominxp(rootweapon, var_fbca620bb9b3e67);
  var_665da3b1829660cd = function_58b1211fcca8cea9(rootweapon);
  var_26023108040f1d01 = function_d5b701bc5ecb8f40(rootweapon);

  if(isDefined(prestige)) {
    if(prestige > 0) {
      xpval -= prestige * var_ffe8c20bbe39ed2;
    }
  } else {
    prestige = 0;

    while(xpval > var_ffe8c20bbe39ed2 && prestige < var_665da3b1829660cd) {
      xpval -= var_ffe8c20bbe39ed2;
      prestige += 1;
    }
  }

  for(rankid = var_fbca620bb9b3e67; rankid >= 0; rankid--) {
    if(xpval >= getweaponrankinfominxp(rootweapon, rankid)) {
      if(var_fbca620bb9b3e67 == rankid && prestige == var_665da3b1829660cd && var_26023108040f1d01 > 0) {
        xpval -= var_ffe8c20bbe39ed2;
        var_384cf7750a017ef0 = int(xpval / var_26023108040f1d01);
        var_80d3cb3a68e9bbdc = rankid + var_384cf7750a017ef0;
        var_e3e9e55c4665e27d = function_d470ca0f7e34f679(rootweapon);

        if(var_e3e9e55c4665e27d && var_80d3cb3a68e9bbdc > var_e3e9e55c4665e27d) {
          assertmsg("<dev string:x22c>" + rootweapon + "<dev string:x250>" + var_80d3cb3a68e9bbdc);
          var_80d3cb3a68e9bbdc = var_e3e9e55c4665e27d;
        }

        return var_80d3cb3a68e9bbdc;
      }

      return rankid;
    }
  }

  return rankid;
}

function getmaxweaponrankforrootweapon(rootweapon) {
  assert(weaponhasranks(rootweapon));
  return level.var_3c549d90fbff3cd0.maxweaponranks[rootweapon] ?? 0;
}

function function_58b1211fcca8cea9(rootweapon) {
  return level.var_3c549d90fbff3cd0.var_f8df7d5afd1ff391[rootweapon] ?? 0;
}

function function_30f0a3aa3c1905ea(rootweapon) {
  if(!level.var_dc1abb305baf0c52) {
    return "all";
  }

  var_ed14923ecdf258af = level.var_3c549d90fbff3cd0.var_1b3b791551432906[rootweapon];

  if(!isDefined(var_ed14923ecdf258af)) {
    assertmsg("<dev string:x257>" + rootweapon + "<dev string:x25f>");
    var_ed14923ecdf258af = getarraykey(level.var_d7d85d1113d7d3d2, 0);
  }

  return var_ed14923ecdf258af;
}

function getmaxweaponrank(rootweapon) {
  var_ed14923ecdf258af = function_30f0a3aa3c1905ea(rootweapon);
  assert(isDefined(level.var_d7d85d1113d7d3d2[var_ed14923ecdf258af]));
  return level.var_d7d85d1113d7d3d2[var_ed14923ecdf258af].maxrank;
}

function getweaponrankinfominxp(rootweapon, rankid) {
  var_ed14923ecdf258af = function_30f0a3aa3c1905ea(rootweapon);
  assert(isDefined(level.var_d7d85d1113d7d3d2[var_ed14923ecdf258af]));
  return level.var_d7d85d1113d7d3d2[var_ed14923ecdf258af].rankinfo[rankid].minxp;
}

function getweaponrankinfoxptonextrank(rootweapon, rankid) {
  var_ed14923ecdf258af = function_30f0a3aa3c1905ea(rootweapon);
  assert(isDefined(level.var_d7d85d1113d7d3d2[var_ed14923ecdf258af]));
  return level.var_d7d85d1113d7d3d2[var_ed14923ecdf258af].rankinfo[rankid].xptonextrank;
}

function getweaponrankinfomaxxp(rootweapon, rankid) {
  var_ed14923ecdf258af = function_30f0a3aa3c1905ea(rootweapon);
  assert(isDefined(level.var_d7d85d1113d7d3d2[var_ed14923ecdf258af]));
  return level.var_d7d85d1113d7d3d2[var_ed14923ecdf258af].rankinfo[rankid].maxxp;
}

function remapscoreeventforweapon(event) {
  switch (event) {
    case #"hash_611825599f1b56f9":
      event = "kill_weapon";
      break;
    case #"hash_5b8ea26626b7f31e":
      event = "weapon_challenge";
      break;
  }

  return event;
}

function addglobalweaponrankxpmultiplier(multiplier, ref) {
  level addweaponrankxpmultiplier(multiplier, ref);
}

function getglobalweaponrankxpmultiplier() {
  return level getweaponrankxpmultiplier();
}

function getplatformweaponrankxpmultiplier() {
  return true;
}

function function_48fb6ab05088b01f(objweapon) {
  if(!level.activearmoryenabled) {
    return 1;
  }

  if(!isDefined(objweapon)) {
    return 1;
  }

  rootweapon = weapon::getweaponrootname(objweapon);

  if(isDefined(rootweapon) && isDefined(level.weaponmapdata[rootweapon]) && level.weaponmapdata[rootweapon].activearmoryenabled) {
    return (1 + level.var_c772be8094b38181);
  }

  return 1;
}

function addweaponrankxpmultiplier(multiplier, ref) {
  if(!isDefined(self.weaponrankxpmultipliers)) {
    self.weaponrankxpmultipliers = [];
  }

  if(isDefined(self.weaponrankxpmultipliers[ref])) {
    self.weaponrankxpmultipliers[ref] = max(self.weaponrankxpmultipliers[ref], multiplier);
    return;
  }

  self.weaponrankxpmultipliers[ref] = multiplier;
}

function function_812f8acae19b656a(ref) {
  return self.weaponrankxpmultipliers[ref] ?? 1;
}

function getweaponrankxpmultiplier() {
  modifiertotal = 1;

  if(isarray(self.weaponrankxpmultipliers)) {
    foreach(modifier in self.weaponrankxpmultipliers) {
      if(!isDefined(modifier)) {
        continue;
      }

      modifiertotal *= modifier;
    }
  }

  if(isDefined(self.var_cbb73538dc6fd584)) {
    modifiertotal *= self.var_cbb73538dc6fd584;
  }

  return modifiertotal;
}

function removeglobalweaponrankxpmultiplier(ref) {
  level removeweaponrankxpmultiplier(ref);
}

function removeweaponrankxpmultiplier(ref) {
  if(!isDefined(self.weaponrankxpmultipliers)) {
    assertmsg("<dev string:x2a9>" + ref + "<dev string:x2d5>");
    return;
  }

  if(!isDefined(self.weaponrankxpmultipliers[ref])) {
    assertmsg("<dev string:x2a9>" + ref + "<dev string:x2fd>");
    return;
  }

  self.rankxpmultipliers[ref] = undefined;
}

function getweaponrankxpmultipliertotal(objweapon) {
  playermodifier = getweaponrankxpmultiplier();
  globalmodifier = getglobalweaponrankxpmultiplier();
  platformmodifier = getplatformweaponrankxpmultiplier();
  var_8a93663eb67f017b = function_48fb6ab05088b01f(objweapon);
  return playermodifier * globalmodifier * platformmodifier * var_8a93663eb67f017b;
}

function getgametypeweaponxpmultiplier() {
  var_1c85e92165640b45 = dvars::function_80a5871795f1cd82("weapon_xp_scalar_override", 0);

  if(var_1c85e92165640b45 > 0) {
    return var_1c85e92165640b45;
  }

  mapoverrides = level.gametypebundle.mapoverrides;

  if(mapoverrides.size) {
    var_2fdeeb266e218e37 = getxhashasset(level.mapname);

    foreach(override in mapoverrides) {
      if(override.map == var_2fdeeb266e218e37 && isDefined(override.weaponxpscale) && override.weaponxpscale != 1) {
        return override.weaponxpscale;
      }
    }
  }

  mapsizeoverrides = level.gametypebundle.mapsizeoverrides;
  mapinfobundle = level.mapinfobundle;

  if(mapsizeoverrides.size > 0 && isDefined(mapinfobundle.var_1b14f43d4ab06413) && mapinfobundle.var_1b14f43d4ab06413 != #"hash_9bfbc4397583e387") {
    var_1b14f43d4ab06413 = mapinfobundle.var_1b14f43d4ab06413;

    foreach(override in mapsizeoverrides) {
      if(override.var_1b14f43d4ab06413 == var_1b14f43d4ab06413 && isDefined(override.weaponxpscale) && override.weaponxpscale != 1) {
        return override.weaponxpscale;
      }
    }
  }

  return level.gametypebundle.var_ed58346ebaf593ae ?? 1;
}

function getgametypekillsperhouravg() {
  return level.gametypebundle.var_db4f76e2f612b980 ?? 0;
}

function getgametypekillspermatchmaximum() {
  if(!isDefined(level.gametypekillspermatchmax)) {
    timelimit = game_utility_mp::function_82e3606d184524fe() ?? 0;
    winlimit = dvars::function_13909a5327c395b9("winlimit");

    if(winlimit > 0) {
      timelimit *= winlimit * 2 - 1;
    }

    level.gametypekillspermatchmax = getgametypekillsperhouravg() / 60 * timelimit / 60;
  }

  return level.gametypekillspermatchmax;
}