/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_294bdda953661ca4.gsc
**********************************************/

#using script_44d041e3f6378fc4;
#using script_530ac533f0eacf4c;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\ai_reinforcements;
#using scripts\mp\flags;

#namespace dmz_poi;

function function_787f252acfd39972() {
  utility::flag_init("poi_initialized");

  if(getdvarint(@ "hash_2cc531e644d4fdb3", 1) == 0) {
    return;
  }

  function_d79c21b4d7f89a67();
  level.var_6053799fc5292ab = getdvarint(@ "hash_ad89f1c2b195eda2", 90) * 1000;
  level.var_ca00a98f96729962 = getdvarint(@ "hash_c0a94085bd5d4c61", 1);
  level.areas = [];
  level.var_8851f2c94661cea1 = [];

  if(!isDefined(level.area_names)) {
    level.area_names = [];
  }

  function_b178e0c2aea77a36();
  function_4468f537ca70d2e();
  level.poi = [];
  level.var_e38f0af66eb58ff2 = [];

  if(!isDefined(level.poi_names)) {
    level.poi_names = [];
  }

  function_c31afa5a12002206();
  function_4395dac9d667841e();

  if(level.var_f3eb0389ef8ac178 && isDefined(level.var_c66dede5fc9610c2)) {
    [[level.var_c66dede5fc9610c2]]();
  }

  level.var_fe4133865228ae6c = getdvarint(@ "hash_d92efe924cc2086d", 0);
  areadefaultstate = 1;

  if(level.var_fe4133865228ae6c) {
    areadefaultstate = 0;
  }

  foreach(areaname in level.area_names) {
    dvarhash = hashcat(@ "area_", areaname);

    if(getdvarint(dvarhash, areadefaultstate) == 0) {
      level.var_8851f2c94661cea1[level.var_8851f2c94661cea1.size] = areaname;
    }

    function_162fe7d206185f80(areaname);
  }

  level.var_fc19dff9a7363347 = getdvarint(@ "scr_poi_disable_all", 0);
  poidefaultstate = 1;

  if(level.var_fc19dff9a7363347) {
    poidefaultstate = 0;
  }

  foreach(poiname in level.poi_names) {
    dvarhash = hashcat(@ "poi_", poiname);

    if(getdvarint(dvarhash, poidefaultstate) == 0) {
      level.var_e38f0af66eb58ff2[level.var_e38f0af66eb58ff2.size] = poiname;
    }

    function_b5987c44ff6c1e5f(poiname);
  }

  function_d3f5b02f17724858();
  function_d668ad6f3644a239();
  function_2c3eaca78b1b0944();
  function_49cf5b8ac86581fb();
  function_45a5b68630efe1a4();
  function_cb44b99431207e55();
  level thread function_5e31518dd9b5ee5f();
  level thread function_fa0bbbd89a928c48();
  disconnect_event_aggregator::registerondisconnecteventcallback(&function_69e2a1577a147a94);

  while(!isDefined(level.var_b40e8430c5d07a40)) {
    waitframe();
  }

  function_9990ef4b565fc06a();
  function_f97fac7cf82a782b();

  level thread function_271cfe9e46f18297();

  utility::registersharedfunc(#"hash_7160a636b947b0d", #"hash_f14c637523d65993", &function_151d17b02b1a1a54);
  utility::flag_set("poi_initialized");
}

function function_473b30c6018b7b8f(areaname, var_358e1cedbc5d335f) {
  utility::flag_wait("poi_initialized");

  if(!function_b078e6ac9ab6707b()) {
    return;
  }

  function_162fe7d206185f80(areaname);
  level.area_names[level.area_names.size] = areaname;
  struct = {
    #var_f69986e46c50ba53: 0, #agentdeaths: 0
  };
  function_17bbb7bf0dab18d0(areaname + "_orphan", "everybody");
  level.var_71a38c386291491e.areas[areaname] = [];
  level.var_71a38c386291491e.areas[areaname]["orphan"] = struct;
  function_56d1f269587ffc64(areaname);
  level.areas[areaname] = [];
  var_428f19f04224c431 = {
    #origin: (0, 0, 0), #skits: [], #spawnpackage_optional: [], #var_1926ea72d65cde1d: [], #var_78bcabc0658b4d55: [], #tuning: {
      #var_2fdda594ff89a52d: var_358e1cedbc5d335f, #var_ee14ca6e8181bd86: 0
    }, #var_d4b3247c36826678: 1, #var_fc6b0ef2b452122e: "orphan", #areaname: areaname
  };
  level.subareas[level.subareas.size] = var_428f19f04224c431;
  level.areas[areaname]["subAreas"] = [];
  level.areas[areaname]["subAreas"]["orphan"] = var_428f19f04224c431;
  level.areas[areaname]["name"] = areaname;
  return var_428f19f04224c431;
}

function function_d668ad6f3644a239() {
  foreach(poiname, poi in level.poi) {
    foreach(areaname, area in level.areas) {
      if(ispointinvolume(level.poi_origins[poiname], level.area_volumes[areaname])) {
        level.areas[areaname]["pois"][poiname] = poi;
      }
    }
  }
}

function function_2c3eaca78b1b0944() {
  foreach(subarea in level.subareas) {
    level.areas[subarea.areaname]["subAreas"][subarea.var_fc6b0ef2b452122e] = subarea;
  }
}

function function_49cf5b8ac86581fb() {
  foreach(subarea in level.subareas) {
    poiname = function_151d17b02b1a1a54(subarea.volume.origin, 1);

    if(!isDefined(poiname)) {
      continue;
    }

    subarea.poiname = poiname;

    if(isDefined(level.poi[poiname]) && !isDefined(level.poi[poiname]["subAreas"])) {
      level.poi[poiname]["subAreas"] = [];
    }

    level.poi[poiname]["subAreas"][subarea.var_fc6b0ef2b452122e] = subarea;
  }
}

function function_d79c21b4d7f89a67() {
  utility::registersharedfunc(#"poi", #"poi_ispoiactive", &function_e250ac84bbf29276);
  utility::registersharedfunc(#"poi", #"poi_issystemactive", &function_b078e6ac9ab6707b);
  utility::registersharedfunc(#"poi", #"poi_findpoioriginisin", &function_151d17b02b1a1a54);
  utility::registersharedfunc(#"poi", #"area_findoriginisin", &area_findoriginisin);
  utility::registersharedfunc(#"poi", #"hash_fc858bd1017130aa", &function_ba67fc7a4c927056);
  utility::registersharedfunc(#"poi", #"hash_a7fdd38a7b68c4cd", &function_d5e69d02d71ce881);
  utility::registersharedfunc(#"poi", #"hash_483ff42943707fbd", &function_8c9b089e4dd62123);
  utility::registersharedfunc(#"poi", #"hash_aef520fb6136be05", &function_4bc0b1ddf992be97);
}

function function_ca261f43aae5a517() {
  utility::registersharedfunc(#"poi", #"hash_8dbb0d45f903ae1c", &subarea_findfromorigin);
  utility::registersharedfunc(#"poi", #"hash_e8d82f43da156688", &subarea_getsubareanationality);
  utility::registersharedfunc(#"poi", #"hash_ae3b0323c778ab2f", &subarea_addfeaturearray);
  utility::registersharedfunc(#"poi", #"hash_e25b7a3716cc4f02", &subarea_registerfeatureelement);
  utility::registersharedfunc(#"poi", #"hash_dcbfeb472dfe6cc4", &subarea_getfeaturearray);
  utility::registersharedfunc(#"poi", #"subarea_spawnagentpackages", &subarea_spawnagentpackages);
  utility::registersharedfunc(#"poi", #"hash_f6d41e05b52f7915", &subarea_checkforreinforcementshutdown);
  utility::registersharedfunc(#"poi", #"hash_a69b270e722d53d2", &function_9bbe24421d6fb619);
  utility::registersharedfunc(#"poi", #"hash_c9d6c5f47427d6a7", &subarea_findandassignfordormancyid);
  utility::registersharedfunc(#"poi", #"hash_ff67e64a1cc4f956", &subarea_findandassignforagent);
  utility::registersharedfunc(#"poi", #"subarea_removeagentfrom", &subarea_removeagentfrom);
  utility::registersharedfunc(#"poi", #"subarea_orderagentarraysubareafirst", &subarea_orderagentarraysubareafirst);
  utility::registersharedfunc(#"poi", #"hash_e883651dbecf55b4", &tieroverride_checkorigin);
  utility::registersharedfunc(#"poi", #"subarea_getsubareadifficultyfromorigin", &subarea_getsubareadifficultyfromorigin);
  utility::registersharedfunc(#"poi", #"hash_9b17147de3c397e2", &area_isareaactive);
  utility::registersharedfunc(#"poi", #"hash_cd2758a499bb6be4", &function_de3865d18d2dc8e8);
}

function private function_c31afa5a12002206() {
  level.poi_volumes = [];
  poivolumes = [];

  foreach(volume in getnoentvolumearray("noent_volume_info", #classname)) {
    if(volume.variantname == "noent_poi_volume") {
      poivolumes[poivolumes.size] = volume;
    }
  }

  if(poivolumes.size > 0) {
    foreach(volume in poivolumes) {
      poiname = tolower(volume.targetname);

      if(!isDefined(level.poi_names)) {
        level.poi_names = [];
      }

      volume.script_poi = poiname;

      if(!arraycontains(level.poi_names, poiname)) {
        level.poi_names[level.poi_names.size] = poiname;
        level.poi_volumes[poiname] = volume;

        if(getdvarint(@ "hash_62cf1f12e3c0b4dd", 0) == 1) {
          print3d(volume.origin, poiname, (1, 0, 0), 1, 12, 10000, 1);
        }
      }
    }
  }
}

function private function_b178e0c2aea77a36() {
  level.area_volumes = [];
  areavolumes = [];

  foreach(volume in getnoentvolumearray("noent_volume_info", #classname)) {
    if(volume.variantname == "noent_area_volume") {
      areavolumes[areavolumes.size] = volume;
    }
  }

  if(areavolumes.size > 0) {
    foreach(volume in areavolumes) {
      areaname = tolower(volume.targetname);

      if(!isDefined(level.area_names)) {
        level.area_names = [];
      }

      volume.areaname = areaname;

      if(!arraycontains(level.area_names, areaname)) {
        level.area_names[level.area_names.size] = areaname;
        level.area_volumes[areaname] = volume;
      }
    }
  }
}

function private function_4395dac9d667841e() {
  level.poi_origins = [];

  if(level.poi_volumes.size > 0) {
    foreach(poiname, volume in level.poi_volumes) {
      level.poi_origins[poiname] = volume.origin;
    }
  }
}

function private function_4468f537ca70d2e() {
  level.area_origins = [];

  if(level.area_volumes.size > 0) {
    foreach(areaname, volume in level.area_volumes) {
      level.area_origins[areaname] = volume.origin;
    }
  }
}

function function_5960aa6eac9e8602() {
  if(!isDefined(level.var_71a3bcab21cdb6c0)) {
    return;
  }

  foreach(volume in level.var_71a3bcab21cdb6c0) {
    areaname = volume.script_noteworthy;
    var_fc6b0ef2b452122e = volume.targetname;

    if(isDefined(areaname) && isDefined(var_fc6b0ef2b452122e)) {
      struct = spawnStruct();
      struct.trigger = volume;
      struct.var_fc6b0ef2b452122e = var_fc6b0ef2b452122e;
      level.area[areaname]["subAreas"][var_fc6b0ef2b452122e] = struct;
    }
  }
}

function function_6e21f853056cafe2(name) {
  potentialindex = tablelookup("mp/map_callouts/" + level.mapname + "_callouts.csv", 1, name, 0);

  if(potentialindex) {
    return int(potentialindex);
  }
}

function function_8886edbe675b8c7a(name) {
  tablename = "mp/compass_regions/" + "compassregions_" + level.mapname + "_poi" + ".csv";
  regionCount = tablelookup(tablename, 0, "regions", 1);
  var_568ddfaaafec058 = level.var_88fe1dcea16ce1c8 ?? "MP_REX_TUMEN";
  var_831227438065fb8d = tablelookuprownum(tablename, 0, var_568ddfaaafec058 + "/CALLOUT_" + name);

  if(!isDefined(var_831227438065fb8d) || var_831227438065fb8d < 0) {
    if(level.var_728051eb2399405) {
      assertmsg("<dev string:x24>" + name);
    }

    return 0;
  }

  calloutIndex = int(var_831227438065fb8d) - int(regionCount) - 2;

  if(calloutIndex < 0) {
    if(level.var_728051eb2399405) {
      assertmsg("<dev string:x39>" + var_831227438065fb8d + "<dev string:x62>" + regionCount);
    }

    return 0;
  }

  return calloutIndex;
}

function function_bc9415740e0eeb69(poiindexes) {
  level.poiindexes = poiindexes;
}

function function_de3865d18d2dc8e8(poiname) {
  var_a72ac4dda42a6b4e = 0;

  if(isDefined(poiname)) {
    potentialindex = function_8886edbe675b8c7a(poiname);

    if(isDefined(potentialindex)) {
      var_a72ac4dda42a6b4e = potentialindex;
    }
  }

  return var_a72ac4dda42a6b4e;
}

function private function_cb44b99431207e55() {
  if(!isDefined(level.poi_volumes)) {
    return;
  }

  foreach(pname in level.poi_names) {
    if(!isDefined(level.poi[pname])) {
      continue;
    }

    level.poi[pname]["otherPoiByDist"] = [];
    curorigin = level.poi_origins[pname];
    var_60144497d4e98854 = sortbydistance(level.poi_volumes, curorigin);

    foreach(volume in var_60144497d4e98854) {
      if(isDefined(level.poi[volume.script_poi])) {
        level.poi[pname]["otherPoiByDist"][level.poi[pname]["otherPoiByDist"].size] = volume.script_poi;
      }
    }
  }
}

function function_b5987c44ff6c1e5f(poiname) {
  if(isDefined(level.poi[poiname])) {
    return level.poi[poiname];
  }

  if(!function_e250ac84bbf29276(poiname)) {
    return;
  }

  level.poi[poiname] = [];
  level.poi[poiname]["name"] = poiname;
  level.poi[poiname]["calloutIndex"] = function_8886edbe675b8c7a(poiname);
  level.poi[poiname]["priority"] = function_4ad4ea474657727f(poiname);
  level.poi[poiname]["country"] = function_198de25d2c6e3899(poiname);
  return level.poi[poiname];
}

function function_162fe7d206185f80(areaname) {
  if(isDefined(level.areas[areaname])) {
    return level.areas[areaname];
  }

  if(!area_isareaactive(areaname)) {
    return;
  }

  level.areas[areaname] = [];
  level.areas[areaname]["name"] = areaname;
  level.areas[areaname]["pois"] = [];
  level.areas[areaname]["subAreas"] = [];
  level.areas[areaname]["country"] = function_198de25d2c6e3899(areaname);
  level.areas[areaname]["calloutIndex"] = function_8886edbe675b8c7a(areaname);
  return level.areas[areaname];
}

function function_ba67fc7a4c927056(poiname) {
  if(isDefined(poiname) && isDefined(level.poi_origins)) {
    return level.poi_origins[poiname];
  }
}

function function_d5e69d02d71ce881(subarea) {
  origin = undefined;

  if(isDefined(subarea)) {
    if(isDefined(subarea.volume)) {
      origin = subarea.volume.origin;
    }
  }

  return origin;
}

function function_8c9b089e4dd62123(areaname) {
  origin = undefined;

  if(isDefined(areaname)) {
    origin = level.area_volumes[areaname].origin;
  }

  return origin;
}

function function_555354f7d26705ef(origin) {
  poi = function_151d17b02b1a1a54(origin, 1);
  return isDefined(poi) && (!isDefined(level.var_e38f0af66eb58ff2) || !arraycontains(level.var_e38f0af66eb58ff2, poi));
}

function function_a4891870d8e24df2(origin, poiname = function_151d17b02b1a1a54(origin, 1), areaname = area_findoriginisin(origin, 1)) {
  return area_isareaactive(areaname) && (!isDefined(poiname) || function_e250ac84bbf29276(poiname));
}

function function_151d17b02b1a1a54(origin, var_c6af19746fa74b39) {
  if(!function_b078e6ac9ab6707b()) {
    return;
  }

  poiname = function_e45d6764cba0c05e(origin, var_c6af19746fa74b39);
  return poiname;
}

function area_findoriginisin(origin, var_203430924a533062, var_e44426dd870f3753 = 0) {
  if(!function_b078e6ac9ab6707b()) {
    return;
  }

  if(!isDefined(origin)) {
    return;
  }

  if(!isDefined(var_203430924a533062)) {
    var_203430924a533062 = 0;
  }

  areanames = var_203430924a533062 ? level.area_names : arrayremove(level.area_names, level.var_8851f2c94661cea1);

  foreach(areaname in areanames) {
    if(isDefined(level.area_volumes[areaname])) {
      if(function_74a57110bedd6644(origin, areaname)) {
        return areaname;
      }
    }
  }

  if(var_e44426dd870f3753) {
    return function_53a3527a29352408(origin, var_203430924a533062);
  }
}

function function_dc4bba8faccdb520(areaname = area_findoriginisin(origin), origin) {
  foreach(subarea in level.areas[areaname]["subAreas"]) {
    if(isDefined(subarea.volume) && ispointinvolume(origin, subarea.volume)) {
      return subarea;
    }
  }
}

function private function_e45d6764cba0c05e(origin, var_c6af19746fa74b39) {
  if(!function_b078e6ac9ab6707b()) {
    return;
  }

  if(!isDefined(var_c6af19746fa74b39)) {
    var_c6af19746fa74b39 = 0;
  }

  pois = var_c6af19746fa74b39 ? level.poi_names : getarraykeys(level.poi);

  foreach(poiname in pois) {
    if(isDefined(level.poi_volumes[poiname])) {
      if(function_f95f10dafa92f26b(origin, poiname)) {
        if(level.poi[poiname]["priority"] == 0) {
          return poiname;
        }
      }
    }
  }
}

function private function_cf00cef14eac9fcd(origin, var_c6af19746fa74b39) {
  [var_acecc217377ee7c6, var_88e79ea6c7c3fa25] = function_b1034fac5c679c19(origin, var_c6af19746fa74b39);
  var_763dc6bd0b1cbbad = undefined;

  foreach(poiname in var_88e79ea6c7c3fa25) {
    if(!isDefined(var_763dc6bd0b1cbbad) || level.poi[poiname]["priority"] > level.poi[var_763dc6bd0b1cbbad]["priority"]) {
      var_763dc6bd0b1cbbad = poiname;
    }
  }

  return [var_acecc217377ee7c6, var_763dc6bd0b1cbbad];
}

function private function_7c74ea4d6f708720(origin, var_c6af19746fa74b39) {
  if(!function_b078e6ac9ab6707b()) {
    return;
  }

  if(!isDefined(var_c6af19746fa74b39)) {
    var_c6af19746fa74b39 = 0;
  }

  pois = var_c6af19746fa74b39 ? level.poi_names : getarraykeys(level.poi);
  var_88e79ea6c7c3fa25 = [];

  foreach(poiname in pois) {
    if(isDefined(level.poi_volumes[poiname])) {
      if(function_f95f10dafa92f26b(origin, poiname)) {
        var_88e79ea6c7c3fa25[var_88e79ea6c7c3fa25.size] = poiname;
      }
    }
  }

  return var_88e79ea6c7c3fa25;
}

function private function_b1034fac5c679c19(origin, var_c6af19746fa74b39) {
  if(!function_b078e6ac9ab6707b()) {
    return;
  }

  if(!isDefined(var_c6af19746fa74b39)) {
    var_c6af19746fa74b39 = 0;
  }

  pois = var_c6af19746fa74b39 ? level.poi_names : getarraykeys(level.poi);
  var_88e79ea6c7c3fa25 = [];
  var_acecc217377ee7c6 = undefined;

  foreach(poiname in pois) {
    if(isDefined(level.poi_volumes[poiname])) {
      if(function_f95f10dafa92f26b(origin, poiname)) {
        var_88e79ea6c7c3fa25[var_88e79ea6c7c3fa25.size] = poiname;

        if(level.poi[poiname]["priority"] == 0) {
          var_acecc217377ee7c6 = poiname;
        }
      }
    }
  }

  return [var_acecc217377ee7c6, var_88e79ea6c7c3fa25];
}

function private function_9c2e8f4e5bf5bac1(origin, var_203430924a533062) {
  if(!function_b078e6ac9ab6707b()) {
    return;
  }

  if(!isDefined(var_203430924a533062)) {
    var_203430924a533062 = 0;
  }

  areas = var_203430924a533062 ? level.area_names : getarraykeys(level.areas);

  foreach(areaname in areas) {
    if(isDefined(level.area_volumes[areaname])) {
      if(function_74a57110bedd6644(origin, areaname)) {
        return areaname;
      }
    }
  }
}

function private function_f95f10dafa92f26b(origin, poiname) {
  if(function_b078e6ac9ab6707b()) {
    var_f48b1422540291b7 = isDefined(level.poi_volumes[poiname]) && ispointinvolume(origin, level.poi_volumes[poiname]);
    return var_f48b1422540291b7;
  }
}

function function_74a57110bedd6644(origin, areaname) {
  if(function_b078e6ac9ab6707b()) {
    var_65037aeeca83b258 = isDefined(level.area_volumes[areaname]) && ispointinvolume(origin, level.area_volumes[areaname]);
    return var_65037aeeca83b258;
  }
}

function function_4bc0b1ddf992be97(origin, var_c6af19746fa74b39) {
  if(!isDefined(origin)) {
    return;
  }

  if(function_b078e6ac9ab6707b()) {
    var_712f3cd86a829de8 = undefined;
    var_b890a144673634d3 = undefined;

    if(!isDefined(var_c6af19746fa74b39)) {
      var_c6af19746fa74b39 = 0;
    }

    pois = var_c6af19746fa74b39 ? level.poi_names : getarraykeys(level.poi);

    foreach(poiname in pois) {
      if(!isDefined(level.poi_origins[poiname])) {
        continue;
      }

      var_314cd8b2e7efc4c6 = function_4ad4ea474657727f(poiname);

      if(var_314cd8b2e7efc4c6 != 0) {
        continue;
      }

      dist = distance2dsquared(level.poi_origins[poiname], origin);

      if(!isDefined(var_b890a144673634d3) || dist < var_b890a144673634d3) {
        var_712f3cd86a829de8 = poiname;
        var_b890a144673634d3 = dist;
      }
    }

    return var_712f3cd86a829de8;
  }
}

function function_630cf758cc471d31(origin, var_c6af19746fa74b39, var_9c681e8004678f7c, var_5041555eb50316c3) {
  if(!isDefined(origin)) {
    return;
  }

  if(function_b078e6ac9ab6707b()) {
    var_712f3cd86a829de8 = undefined;
    var_b890a144673634d3 = undefined;

    if(!isDefined(var_c6af19746fa74b39)) {
      var_c6af19746fa74b39 = 0;
    }

    if(!isDefined(var_9c681e8004678f7c)) {
      var_9c681e8004678f7c = 1;
    }

    if(!isDefined(var_5041555eb50316c3)) {
      var_5041555eb50316c3 = 0;
    }

    pois = var_c6af19746fa74b39 ? level.poi_names : getarraykeys(level.poi);

    foreach(poiname in pois) {
      if(!var_9c681e8004678f7c && issubstr(poiname, "suburb")) {
        continue;
      }

      if(!isDefined(level.poi_origins[poiname])) {
        continue;
      }

      if(var_5041555eb50316c3 && !isDefined(level.poi[poiname]["calloutIndex"])) {
        continue;
      }

      dist = distance2dsquared(level.poi_origins[poiname], origin);

      if(!isDefined(var_b890a144673634d3) || dist < var_b890a144673634d3) {
        var_712f3cd86a829de8 = poiname;
        var_b890a144673634d3 = dist;
      }
    }

    return var_712f3cd86a829de8;
  }
}

function function_53a3527a29352408(origin, var_203430924a533062) {
  if(!isDefined(origin)) {
    return;
  }

  if(function_b078e6ac9ab6707b()) {
    var_109dac3d8865a4c7 = undefined;
    var_42a207c6e42def8c = undefined;

    if(!isDefined(var_203430924a533062)) {
      var_203430924a533062 = 0;
    }

    areas = var_203430924a533062 ? level.area_names : getarraykeys(level.areas);

    foreach(areaname in areas) {
      if(!isDefined(level.area_origins[areaname])) {
        continue;
      }

      dist = distancesquared(level.area_origins[areaname], origin);

      if(!isDefined(var_42a207c6e42def8c) || dist < var_42a207c6e42def8c) {
        var_109dac3d8865a4c7 = areaname;
        var_42a207c6e42def8c = dist;
      }
    }

    return var_109dac3d8865a4c7;
  }
}

function function_83cceb65526c85bb(origin, var_203430924a533062 = 0, var_18e34abea5e5c61e) {
  if(!isDefined(origin)) {
    return;
  }

  if(!function_b078e6ac9ab6707b()) {
    return;
  }

  subareas = undefined;

  if(var_203430924a533062) {
    subareas = [];

    foreach(subarea in level.subareas) {
      if(var_18e34abea5e5c61e ? [[var_18e34abea5e5c61e]](subarea) : 1) {
        subareas[subareas.size] = subarea;
      }
    }
  } else {
    subareas = [];

    foreach(areaname, area in level.areas) {
      if(!isDefined(level.area_origins[areaname])) {
        continue;
      }

      if(area["subAreas"] && area["subAreas"].size > 0) {
        foreach(subarea in area["subAreas"]) {
          if(var_18e34abea5e5c61e ? [[var_18e34abea5e5c61e]](subarea) : 1) {
            subareas[subareas.size] = subarea;
          }
        }
      }
    }
  }

  if(subareas.size > 0) {
    var_8f6e7deef02b8afc = sortbydistance(subareas, origin);
    return var_8f6e7deef02b8afc[0];
  }
}

function function_4967c99211aed9fb(poiname, var_fc6b0ef2b452122e, validfunc, var_a4b32cb95d9dab56, maxagents) {
  activeagents = [];

  foreach(subarea in level.subareas) {
    foreach(agent in subarea.var_78bcabc0658b4d55) {
      if(activeagents.size >= maxagents) {
        return activeagents;
      }

      if(isagent(agent)) {
        if(isDefined(validfunc) && ![[validfunc]](agent)) {
          continue;
        }

        activeagents[activeagents.size] = agent;
      }
    }
  }

  return activeagents;
}

function function_83473e6b26c0ffaa(poiname, excludelist = [], validfunc, var_a4b32cb95d9dab56) {
  activeagents = [];

  foreach(subarea in level.poi[poiname]["subAreas"]) {
    if(arraycontains(excludelist, subarea.var_fc6b0ef2b452122e)) {
      continue;
    }

    foreach(agent in subarea.var_78bcabc0658b4d55) {
      if(isagent(agent)) {
        if(isDefined(validfunc) && ![[validfunc]](agent)) {
          continue;
        }

        activeagents[activeagents.size] = agent;
        continue;
      }

      if(isDefined(var_a4b32cb95d9dab56)) {
        [[var_a4b32cb95d9dab56]](agent);
      }
    }
  }

  return activeagents;
}

function function_c8bf5f520c1f3949(agent, poiname, origin) {
  if(!isDefined(poiname)) {
    poiname = undefined;
    var_16ba410437a14cd3 = agent.origin;

    if(isDefined(origin)) {
      var_16ba410437a14cd3 = origin;
    }

    poiname = function_151d17b02b1a1a54(var_16ba410437a14cd3);
  }

  agent.poiname = poiname;

  if(isDefined(poiname)) {
    agent.poiname = poiname;
  }

  return poiname;
}

function function_eefd028ceb893202(array, poiname) {
  temparray = [];

  foreach(item in array) {
    poi_definition = item.script_poi ?? item.poi;

    if(poi_definition == poiname) {
      temparray[temparray.size] = item;
    }
  }

  return temparray;
}

function function_b078e6ac9ab6707b() {
  return isDefined(level.poi) && isDefined(level.areas);
}

function function_420da976a63bd0f1() {
  return utility::flag("poi_initialized");
}

function function_1810c272ad5ea1e9(array) {
  level.poi_names = array;
}

function function_e250ac84bbf29276(poiname) {
  return isDefined(poiname) && function_b078e6ac9ab6707b() && arraycontains(level.poi_names, poiname) && !arraycontains(level.var_e38f0af66eb58ff2, poiname);
}

function area_isareaactive(areaname) {
  return isDefined(areaname) && function_b078e6ac9ab6707b() && arraycontains(level.area_names, areaname) && !arraycontains(level.var_8851f2c94661cea1, areaname);
}

function function_f4db430d7eba140() {
  return function_b078e6ac9ab6707b() && level.var_e38f0af66eb58ff2.size < level.poi_names.size;
}

function function_f3a8a94794b3ef93(poiname) {
  return issubstr(poiname, "suburb");
}

function private function_fa0bbbd89a928c48() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_done");

  while(!isDefined(level.players) || level.poi.size == 0) {
    waitframe();
  }

  wait 1;

  foreach(poiname, poi in level.poi) {
    if(!isDefined(level.poi[poiname]["players"])) {
      level.poi[poiname]["players"] = [];
    }
  }

  foreach(player in level.players) {
    poiname = function_151d17b02b1a1a54(player.origin);

    if(isDefined(poiname)) {
      function_4f261ea09b5a0d1c(player, poiname);

      if(getdvarint(@ "hash_57b012f2c429bcb9", 1) != 0) {
        difficulty = function_1dd6dbf27451788(poiname);
        player setclientomnvar("ui_dmz_poi_difficulty_rating", difficulty);
      }
    }
  }

  waitframe();

  while(true) {
    if(!level.players || level.players.size == 0) {
      wait 0.1;
    }

    foreach(player in level.players) {
      wait 0.1;

      if(!player || level.players.size == 0) {
        continue;
      }

      [poiname, var_6d451102c6aefbf6] = function_cf00cef14eac9fcd(player.origin);

      if(!isDefined(var_6d451102c6aefbf6)) {
        if(isDefined(player.var_6d451102c6aefbf6)) {
          if(isDefined(player.var_764fa622c95214e4)) {
            player.var_1ed8c0ebe86e2ffc[player.var_764fa622c95214e4].exittime = gettime();
            level.poi[player.var_764fa622c95214e4]["players"] = arrayremove(level.poi[player.var_764fa622c95214e4]["players"], player);
          }

          player.var_6d451102c6aefbf6 = undefined;
          player.var_764fa622c95214e4 = undefined;
          player setclientomnvar("ui_dmz_poi_difficulty_rating", 0);
          function_4f261ea09b5a0d1c(player, undefined, player.var_b455d67c77a883b0);
        }

        continue;
      } else if(player.var_6d451102c6aefbf6 != var_6d451102c6aefbf6) {
        player.var_6d451102c6aefbf6 = var_6d451102c6aefbf6;
        function_4f261ea09b5a0d1c(player, var_6d451102c6aefbf6);
        callback::callback(#"hash_b41cbbcb07bf5cd8", {
          #type: "poi", #locationname: var_6d451102c6aefbf6, #player: player
        });
      }

      var_c5c08bf14a13636c = player.var_764fa622c95214e4;

      if(!isDefined(poiname)) {
        if(isDefined(player.var_764fa622c95214e4)) {
          level.poi[var_c5c08bf14a13636c]["players"] = arrayremove(level.poi[var_c5c08bf14a13636c]["players"], player);
          player.var_764fa622c95214e4 = undefined;

          if(isDefined(var_c5c08bf14a13636c)) {
            player.var_1ed8c0ebe86e2ffc[var_c5c08bf14a13636c].exittime = gettime();
          }
        }

        continue;
      }

      if(var_c5c08bf14a13636c == poiname) {
        continue;
      }

      if(getdvarint(@ "hash_57b012f2c429bcb9", 1) != 0) {
        difficulty = function_1dd6dbf27451788(poiname);
        player setclientomnvar("ui_dmz_poi_difficulty_rating", difficulty);
      }

      level.poi[poiname]["players"][level.poi[poiname]["players"].size] = player;
      player.var_764fa622c95214e4 = poiname;

      if(!isDefined(player.var_1ed8c0ebe86e2ffc)) {
        player.var_1ed8c0ebe86e2ffc = [];
      }

      if(!isDefined(player.var_1ed8c0ebe86e2ffc[poiname])) {
        entry = spawnStruct();
        entry.exittime = -99999999;
        player.var_1ed8c0ebe86e2ffc[poiname] = entry;
        callback::callback(#"hash_c83e2ca66d54aa22", {
          #poi: poiname, #player: player
        });
      }

      if(isDefined(var_c5c08bf14a13636c) && var_c5c08bf14a13636c != player.var_764fa622c95214e4) {
        var_22e672392ff938cb = 1;
      }

      if(!isDefined(var_c5c08bf14a13636c) && isDefined(player.var_764fa622c95214e4)) {
        var_22e672392ff938cb = 1;
      }

      if(var_22e672392ff938cb) {
        timesinceexit = gettime() - player.var_1ed8c0ebe86e2ffc[poiname].exittime;

        if(timesinceexit > level.var_6053799fc5292ab) {
          if(level.poi[player.var_6d451102c6aefbf6]["country"] == level.areas[player.var_b455d67c77a883b0]["country"]) {
            player thread utility::callsharedfunc(#"splash", #"hash_1cdff8916d495428", "dmz_poi_enter", [player], poiname);
            continue;
          }

          player thread utility::callsharedfunc(#"splash", #"hash_1cdff8916d495428", "dmz_entering_country", [player], poiname);
        }
      }
    }
  }
}

function private function_5e31518dd9b5ee5f() {
  level utility::waittill_any("matchStartTimer_done", "br_ready_to_jump");

  while(!isDefined(level.players) || level.areas.size == 0) {
    waitframe();
  }

  wait 1;

  foreach(areaname, area in level.areas) {
    level.areas[areaname]["players"] = [];
  }

  foreach(player in level.players) {
    areaname = area_findoriginisin(player.origin);
    callback::callback(#"hash_b41cbbcb07bf5cd8", {
      #type: "area", #locationname: areaname, #player: player
    });

    if(isDefined(areaname)) {
      player.var_b455d67c77a883b0 = areaname;
    }
  }

  waitframe();
  level.var_ab48e6097528fea2 = 0;

  while(true) {
    for(var_12acd99620759318 = 0; var_12acd99620759318 < level.var_ca00a98f96729962 && level.players.size > 0; var_12acd99620759318++) {
      level.var_ab48e6097528fea2 %= level.players.size;
      player = level.players[level.var_ab48e6097528fea2];
      level.var_ab48e6097528fea2++;
      var_7d4926e95c5b2241 = area_findoriginisin(player.origin);

      if(var_7d4926e95c5b2241) {
        if(player.var_b455d67c77a883b0 && player.var_b455d67c77a883b0 != var_7d4926e95c5b2241) {
          level.areas[player.var_b455d67c77a883b0]["players"] = arrayremove(level.areas[player.var_b455d67c77a883b0]["players"], player);
        }

        level.areas[var_7d4926e95c5b2241]["players"] = arraycombineunique(level.areas[var_7d4926e95c5b2241]["players"], [player]);

        if(!level.poi[player.var_6d451102c6aefbf6]["country"] || level.poi[player.var_6d451102c6aefbf6]["country"] != level.areas[var_7d4926e95c5b2241]["country"]) {
          if(player.var_b455d67c77a883b0 && level.areas[var_7d4926e95c5b2241]["country"] && level.areas[player.var_b455d67c77a883b0]["country"] != level.areas[var_7d4926e95c5b2241]["country"]) {
            player thread utility::callsharedfunc(#"splash", #"hash_1cdff8916d495428", "dmz_entering_country", [player], var_7d4926e95c5b2241);
          }
        }

        player.var_b455d67c77a883b0 = var_7d4926e95c5b2241;
        continue;
      }

      if(player.var_b455d67c77a883b0) {
        level.areas[player.var_b455d67c77a883b0]["players"] = arrayremove(level.areas[player.var_b455d67c77a883b0]["players"], player);
      }
    }

    waitframe();
  }
}

function function_4f261ea09b5a0d1c(player, poiname, areaname) {
  potentialindex = undefined;

  if(isDefined(poiname)) {
    potentialindex = level.poi[poiname]["calloutIndex"];
  }

  if(isDefined(areaname) && !isDefined(player.var_6d451102c6aefbf6)) {
    potentialindex = level.areas[areaname]["calloutIndex"];
  }

  if(potentialindex >= 0) {
    player setclientomnvar("ui_callout_area_id", potentialindex);
  }
}

function function_8dcd6b7912fb1c44(poiname) {
  poi = level.poi[poiname];
  difficulty = function_1dd6dbf27451788(poiname);

  foreach(player in poi["players"]) {
    if(!isDefined(player)) {
      continue;
    }

    player setclientomnvar("ui_dmz_poi_difficulty_rating", difficulty);
  }
}

function function_1dd6dbf27451788(poiname) {
  starlevel = namespace_e4f074fad347a61a::function_8fb952c22d4cd3da(poiname);
  relativedifficulty = 0;

  if(isDefined(level.poi[poiname]["relativeDifficulty"])) {
    relativedifficulty = level.poi[poiname]["relativeDifficulty"];
  }

  return int(clamp(relativedifficulty + starlevel, 1, 4));
}

function private function_69e2a1577a147a94(player) {
  if(isDefined(player.var_764fa622c95214e4)) {
    level.poi[player.var_764fa622c95214e4]["players"] = arrayremove(level.poi[player.var_764fa622c95214e4]["players"], player);
  }
}

function private function_694d5a2db56d7630(poiname = self.var_764fa622c95214e4) {
  if(level.var_df50cf8761945a01) {
    return;
  }

  difficulty = function_1dd6dbf27451788(poiname);

  switch (difficulty) {
    case 1:
      utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_a97a9ca893f98c19", [self]);
      break;
    case 2:
      utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_a19d96a88fbfbaa1", [self]);
      break;
    case 3:
      utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_3072a596e7f421b5", [self]);
      break;
  }
}

function function_9990ef4b565fc06a() {
  while(!isDefined(level.var_b40e8430c5d07a40)) {
    waitframe();
  }

  table = level.var_b40e8430c5d07a40;
  numrows = tablelookupgetnumrows(table);
  var_2c3a1922dc55e038 = undefined;

  for(i = 0; i < numrows; i++) {
    poiname = tablelookupbyrow(table, i, 0);

    if(!arraycontains(level.poi_names, poiname)) {
      continue;
    }

    if(isDefined(level.poi[poiname]["relativeDifficulty"]) && poiname == var_2c3a1922dc55e038) {
      continue;
    }

    relativedifficulty = int(tablelookupbyrow(table, i, 10));

    if(relativedifficulty > 0 && relativedifficulty <= 3) {
      level.poi[poiname]["relativeDifficulty"] = relativedifficulty;
      var_2c3a1922dc55e038 = poiname;
    }
  }
}

function function_f97fac7cf82a782b() {
  while(!isDefined(level.var_b40e8430c5d07a40)) {
    waitframe();
  }

  table = level.var_b40e8430c5d07a40;
  numrows = tablelookupgetnumrows(table);
  var_2c3a1922dc55e038 = undefined;

  for(i = 0; i < numrows; i++) {
    poiname = tablelookupbyrow(table, i, 0);

    if(!arraycontains(level.poi_names, poiname)) {
      continue;
    }

    if(isDefined(level.poi[poiname]["minExtraBuyStations"]) && poiname == var_2c3a1922dc55e038) {
      continue;
    }

    tempnum = tablelookupbyrow(table, i, 11);

    if(tempnum == "") {
      continue;
    }

    minextrabuystations = int(tempnum);
    level.poi[poiname]["minExtraBuyStations"] = minextrabuystations;
    var_2c3a1922dc55e038 = poiname;
  }

  var_2c3a1922dc55e038 = undefined;

  for(i = 0; i < numrows; i++) {
    poiname = tablelookupbyrow(table, i, 0);

    if(!arraycontains(level.poi_names, poiname)) {
      continue;
    }

    if(isDefined(level.poi[poiname]["maxExtraBuyStations"]) && poiname == var_2c3a1922dc55e038) {
      continue;
    }

    tempnum = tablelookupbyrow(table, i, 12);

    if(tempnum == "") {
      continue;
    }

    maxextrabuystations = int(tempnum);
    level.poi[poiname]["maxExtraBuyStations"] = maxextrabuystations;
    var_2c3a1922dc55e038 = poiname;
  }
}

function function_d3f5b02f17724858() {
  level.var_389159cbf5c14ce2 = [];
  level.subareas = [];
  var_338e652b6ad9c21c = [];

  foreach(volume in getnoentvolumearray("noent_volume_info", #classname)) {
    if(volume.variantname == "noent_subarea_volume") {
      var_338e652b6ad9c21c[var_338e652b6ad9c21c.size] = volume;
    }
  }

  if(var_338e652b6ad9c21c.size > 0) {
    foreach(volume in var_338e652b6ad9c21c) {
      subarea = function_91d12f21ccd11629(volume);
      level.subareas[level.subareas.size] = subarea;
    }
  }
}

function function_91d12f21ccd11629(volume) {
  areaname = tolower(volume.script_noteworthy);
  var_fc6b0ef2b452122e = tolower(volume.targetname);
  volume.areaname = areaname;
  volume.var_fc6b0ef2b452122e = var_fc6b0ef2b452122e;
  subarea = spawnStruct();
  subarea.areaname = areaname;
  subarea.var_fc6b0ef2b452122e = var_fc6b0ef2b452122e;
  subarea.volume = volume;
  subarea.var_78bcabc0658b4d55 = [];
  subarea.var_1926ea72d65cde1d = [];
  subarea.spawnpackage_optional = [];
  subarea.origin = volume.origin;
  subarea = function_c22afa704a66436b(subarea);
  return subarea;
}

function private function_c22afa704a66436b(subarea) {
  if(!isDefined(subarea)) {
    return;
  }

  if(!isDefined(subarea.features)) {
    subarea.features = [];
  }

  foreach(featurename in level.var_389159cbf5c14ce2) {
    if(!isDefined(subarea.features[featurename])) {
      subarea.features[featurename] = [];
    }
  }

  return subarea;
}

function subarea_addfeaturearray(featurename) {
  if(!arraycontains(level.var_389159cbf5c14ce2, featurename)) {
    level.var_389159cbf5c14ce2[level.var_389159cbf5c14ce2.size] = featurename;
  }

  foreach(index, subarea in level.subareas) {
    level.subareas[index] = function_c22afa704a66436b(subarea);
  }
}

function subarea_getfeaturearray(areaname, var_fc6b0ef2b452122e, featurename) {
  if(!(isDefined(areaname) && isDefined(var_fc6b0ef2b452122e) && isDefined(featurename))) {
    return;
  }

  if(!arraycontains(level.var_389159cbf5c14ce2, featurename)) {
    return;
  }

  return level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].features[featurename];
}

function subarea_registerfeatureelement(areaname, var_fc6b0ef2b452122e, featurename, arrayelement, customkey) {
  if(!isDefined(areaname)) {
    return;
  }

  if(!isDefined(var_fc6b0ef2b452122e)) {
    return;
  }

  if(isDefined(customkey)) {
    level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].features[featurename][customkey] = arrayelement;
    return;
  }

  index = level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].features[featurename].size;
  level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].features[featurename][index] = arrayelement;
}

function function_45a5b68630efe1a4() {
  level.var_95a1a2ff25c5288c = [];

  while(!isDefined(level.var_b40e8430c5d07a40)) {
    waitframe();
  }

  if(!function_b078e6ac9ab6707b()) {
    return;
  }

  foreach(area in level.areas) {
    foreach(subarea in area["subAreas"]) {
      if(!isDefined(subarea.tuning)) {
        subarea.tuning = {
          #var_2fdda594ff89a52d: 0, #var_ee14ca6e8181bd86: 0
        };
      }
    }
  }

  function_dd5efdf9941d95c5();
  function_de87fd1842673438();
  function_df64f34d9873fda8();

  if(level.var_f8b1e9d1d264f480) {
    level thread function_c8ae8b6d9663472b();
  }

  level.var_156349d932aabc45 = 1;
}

function function_dd5efdf9941d95c5() {
  table = level.var_b40e8430c5d07a40;
  numrows = tablelookupgetnumrows(table);

  for(i = 0; i < numrows; i++) {
    areaname = tablelookupbyrow(table, i, 0);

    if(arraycontains(level.var_8851f2c94661cea1, areaname)) {
      continue;
    }

    var_fc6b0ef2b452122e = tolower(tablelookupbyrow(table, i, 1));

    if(issubstr(var_fc6b0ef2b452122e, "tieroverride") || var_fc6b0ef2b452122e == "minVehicleSpawns") {
      continue;
    }

    if(!isDefined(level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e])) {
      continue;
    }

    if(!isDefined(level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].tuning)) {
      level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].tuning = spawnStruct();
    }

    tuning = level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].tuning;
    var_22c3e564e5b0795d = tablelookupbyrow(table, i, 2);

    override = getDvar(hashcat(@ "hash_75e522c69b4383e4", var_fc6b0ef2b452122e));
    var_22c3e564e5b0795d = override == "<dev string:x71>" ? var_22c3e564e5b0795d : override;

    if(var_22c3e564e5b0795d) {
      tuning.var_22c3e564e5b0795d = float(var_22c3e564e5b0795d);
    }

    idealnum = int(tablelookupbyrow(table, i, 3));
    maxnum = int(tablelookupbyrow(table, i, 4));
    idealnum = getdvarint(hashcat(@ "hash_1a72d09f5e25a285", areaname, "_", var_fc6b0ef2b452122e), idealnum);
    maxnum = getdvarint(hashcat(@ "hash_9c04e5f4bb63d6c0", areaname, "_", var_fc6b0ef2b452122e), maxnum);
    tuning.var_ee14ca6e8181bd86 = idealnum;
    tuning.var_2fdda594ff89a52d = maxnum;

    if(!isDefined(tuning.var_ee14ca6e8181bd86)) {
      tuning.var_ee14ca6e8181bd86 = 1;
    }

    if(!isDefined(tuning.var_2fdda594ff89a52d)) {
      tuning.var_2fdda594ff89a52d = idealnum;
    }

    nationalityoverride = tablelookupbyrow(table, i, 8);

    if(nationalityoverride) {
      tuning.nationalityoverride = nationalityoverride;
    }

    var_93f25c84ef6c3e2b = tablelookupbyrow(table, i, 9);

    if(var_93f25c84ef6c3e2b) {
      tuning.var_93f25c84ef6c3e2b = var_93f25c84ef6c3e2b;
    }

    var_7489deca0416ca2f = tablelookupbyrow(table, i, 13);

    if(var_7489deca0416ca2f) {
      tuning.var_7489deca0416ca2f = int(var_7489deca0416ca2f);
    }

    var_e4a102c8066aaec9 = tablelookupbyrow(table, i, 14);

    if(var_e4a102c8066aaec9) {
      tuning.var_e4a102c8066aaec9 = int(var_e4a102c8066aaec9);
    }

    var_d5b0123080b69eb4 = tablelookupbyrow(table, i, 15);

    if(var_d5b0123080b69eb4) {
      tuning.var_d5b0123080b69eb4 = int(var_d5b0123080b69eb4);
    }

    var_d5d3003080dcbed6 = tablelookupbyrow(table, i, 16);

    if(var_d5d3003080dcbed6) {
      tuning.var_d5d3003080dcbed6 = int(var_d5d3003080dcbed6);
    }

    var_9f21e8ffde4930f = tablelookupbyrow(table, i, 17);

    if(var_9f21e8ffde4930f) {
      tuning.var_9f21e8ffde4930f = int(var_9f21e8ffde4930f);
    }

    var_f1abf29235565ad0 = tablelookupbyrow(table, i, 18);

    if(var_f1abf29235565ad0) {
      tuning.var_f1abf29235565ad0 = int(var_f1abf29235565ad0);
    }

    damagetypeoverride = tablelookupbyrow(table, i, 19);

    if(damagetypeoverride) {
      tuning.damagetypeoverride = damagetypeoverride;
    }
  }
}

function function_de87fd1842673438() {
  table = level.var_b40e8430c5d07a40;
  numrows = tablelookupgetnumrows(table);

  for(i = 0; i < numrows; i++) {
    areaname = tablelookupbyrow(table, i, 0);

    if(areaname == "minVehicleSpawns") {
      continue;
    }

    if(issubstr(areaname, "tieroverride")) {
      if(!isDefined(level.var_f2385d0e5feed948)) {
        level.var_f2385d0e5feed948 = [];
      }

      level.var_f2385d0e5feed948[areaname] = int(tablelookupbyrow(table, i, 5));
      continue;
    }

    var_fc6b0ef2b452122e = tolower(tablelookupbyrow(table, i, 1));
    difficultynum = int(tablelookupbyrow(table, i, 5));
    difficultynum = getdvarint(hashcat(@ "hash_f625ffaa374c134b", areaname, "_", var_fc6b0ef2b452122e), difficultynum);

    if(!isDefined(level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].tuning)) {
      if(!isDefined(level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e])) {
        continue;
      }

      level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].tuning = spawnStruct();
    }

    level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].tuning.var_81e486e1b0e9d93a = difficultynum;
  }
}

function function_df64f34d9873fda8() {
  table = level.var_b40e8430c5d07a40;
  numrows = tablelookupgetnumrows(table);

  for(i = 0; i < numrows; i++) {
    areaname = tolower(tablelookupbyrow(table, i, 0));
    var_fc6b0ef2b452122e = tolower(tablelookupbyrow(table, i, 1));

    if(!areaname || !var_fc6b0ef2b452122e) {
      continue;
    }

    if(!level.areas[areaname]) {
      continue;
    }

    var_537082301b44b948 = int(tablelookupbyrow(table, i, 20));
    level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].var_537082301b44b948 = var_537082301b44b948;
    var_98764618cb31924a = int(tablelookupbyrow(table, i, 21));
    level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].var_98764618cb31924a = var_98764618cb31924a;
  }
}

function function_2be526898bb23df4(subarea) {
  var_7237854e3be197ca = subarea.tuning.var_81e486e1b0e9d93a;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return 1;
}

function subarea_getsubareadifficultyfromorigin(origin) {
  poiname = function_151d17b02b1a1a54(origin);
  return function_2be526898bb23df4(subarea_findfromorigin(origin, poiname));
}

function subarea_getsubareanationality(origin, subarea) {
  if(!isDefined(subarea)) {
    if(!isDefined(origin)) {
      return ai_mp_controller::function_d8829485c05e8c1();
    } else {
      subarea = subarea_findfromorigin(origin);
    }
  }

  if(isDefined(subarea.tuning.nationalityoverride)) {
    return subarea.tuning.nationalityoverride;
  }

  return ai_mp_controller::function_d8829485c05e8c1();
}

function function_c8ae8b6d9663472b() {
  tieroverridevolumes = getnoentvolumearray("tierOverrideVolume", #targetname);

  foreach(volume in tieroverridevolumes) {
    areaname = area_findoriginisin(volume.origin, 0);

    if(!isDefined(areaname)) {
      continue;
    }

    if(!isDefined(level.areas[areaname]["tierOverrideVolumes"])) {
      level.areas[areaname]["tierOverrideVolumes"] = [];
    }

    level.areas[areaname]["tierOverrideVolumes"][level.areas[areaname]["tierOverrideVolumes"].size] = volume;
  }
}

function tieroverride_checkorigin(origin, areaname) {
  if(!area_isareaactive(areaname)) {
    return;
  }

  if(!isDefined(origin)) {
    return;
  }

  if(isDefined(level.areas[areaname]["tierOverrideVolumes"])) {
    foreach(volume in level.areas[areaname]["tierOverrideVolumes"]) {
      if(ispointinvolume(origin, volume)) {
        return level.var_f2385d0e5feed948[volume.script_label];
      }
    }
  }
}

function subarea_findfromorigin(origin, areaname, var_203430924a533062 = 1, var_e44426dd870f3753 = 0) {
  if(function_b078e6ac9ab6707b()) {
    if(!isDefined(areaname)) {
      areaname = area_findoriginisin(origin, var_203430924a533062);
    }

    if(!isDefined(areaname)) {
      return;
    }

    if(!var_203430924a533062 && arraycontains(level.var_8851f2c94661cea1, areaname)) {
      return;
    }

    if(isDefined(level.areas[areaname]["subAreas"])) {
      subarea = function_dc4bba8faccdb520(areaname, origin);

      if(isDefined(subarea)) {
        return subarea;
      }
    }

    if(var_e44426dd870f3753) {
      return function_f1f0cd70a0f224f7(origin, areaname, var_203430924a533062);
    }
  }
}

function function_f1f0cd70a0f224f7(origin, areaname, var_203430924a533062 = 1, var_3806025b1724b52a = 1) {
  if(!isDefined(origin)) {
    return;
  }

  if(function_b078e6ac9ab6707b()) {
    if(!var_3806025b1724b52a) {
      if(!isDefined(areaname)) {
        areaname = area_findoriginisin(origin, var_203430924a533062, 1);
      }

      var_8f6e7deef02b8afc = sortbydistance(level.areas[areaname]["subAreas"], origin);
      return var_8f6e7deef02b8afc[0];
    }

    var_8f6e7deef02b8afc = sortbydistance(level.subareas, origin);
    return var_8f6e7deef02b8afc[0];
  }
}

function subarea_findandassignforagent(agent, subarea, destination) {
  origin = agent.origin;

  if(isDefined(destination)) {
    origin = destination;
  }

  if(!isDefined(subarea)) {
    subarea = subarea_findfromorigin(origin, undefined, undefined, 1);
  }

  if(isDefined(subarea)) {
    subarea.var_78bcabc0658b4d55[subarea.var_78bcabc0658b4d55.size] = agent;
    agent.subarea = subarea;
  }
}

function subarea_findandassignfordormancyid(origin, subarea, destination, dormancyid) {
  if(!isDefined(level.var_87bd0b3632631717[dormancyid])) {
    return;
  }

  if(isDefined(destination)) {
    origin = destination;
  }

  if(!isDefined(subarea)) {
    subarea = subarea_findfromorigin(origin);
  }

  level.var_87bd0b3632631717[dormancyid].subarea = subarea;

  if(isDefined(subarea)) {
    subarea.var_78bcabc0658b4d55[subarea.var_78bcabc0658b4d55.size] = dormancyid;
  }
}

function subarea_removeagentfrom(agent, subarea) {
  if(!isDefined(subarea)) {
    subarea = agent.subarea;

    if(!isDefined(subarea)) {
      subarea = utility::callsharedfunc(#"poi", #"hash_8dbb0d45f903ae1c", agent.origin);
    }
  }

  if(!isDefined(subarea)) {
    return;
  }

  subarea.var_78bcabc0658b4d55 = arrayremove(subarea.var_78bcabc0658b4d55, agent);
}

function subarea_checkforreinforcementshutdown(subarea) {
  if(function_b078e6ac9ab6707b()) {
    if(!isDefined(subarea)) {
      return;
    }

    if(subarea.isshutdown) {
      return;
    }

    areaname = subarea.areaname;
    var_fc6b0ef2b452122e = subarea.var_fc6b0ef2b452122e;
    var_d57f6caea938a49 = level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e];
    var_93f25c84ef6c3e2b = subarea.tuning.var_93f25c84ef6c3e2b;

    if(isDefined(var_93f25c84ef6c3e2b)) {
      return;
    }

    if(!isDefined(var_d57f6caea938a49.shutdowndeathcount)) {
      var_d57f6caea938a49.shutdowndeathcount = var_d57f6caea938a49.shutdowninterval;
    }

    if(var_d57f6caea938a49.agentdeaths >= var_d57f6caea938a49.shutdowndeathcount) {
      subarea.var_8c14effb189f3c38 = 1;

      if(subarea.poiname) {
        function_192ee0377f119b53(subarea.poiname);
      } else {
        subarea.isshutdown = 1;
        var_d57f6caea938a49.shutdowntime = gettime();
      }

      utility::callsharedfunc(#"poi", #"hash_a69b270e722d53d2", subarea);
    }
  }
}

function function_192ee0377f119b53(poiname) {
  foreach(subarea in level.poi[poiname]["subAreas"]) {
    subarea.isshutdown = 1;
    areaname = subarea.areaname;
    var_fc6b0ef2b452122e = subarea.var_fc6b0ef2b452122e;
    var_d57f6caea938a49 = level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e];
    var_d57f6caea938a49.shutdowntime = gettime();
  }
}

function function_9bbe24421d6fb619(subarea) {
  if(function_b078e6ac9ab6707b()) {
    if(!isDefined(subarea)) {
      return;
    }

    areaname = subarea.areaname;
    var_fc6b0ef2b452122e = subarea.var_fc6b0ef2b452122e;
    var_d57f6caea938a49 = level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e];

    if(!isDefined(var_d57f6caea938a49.shutdowntime)) {
      return;
    }

    while(var_d57f6caea938a49.shutdowntime + level.var_f15ee21b463afe2b > gettime()) {
      wait 1;
    }

    if(subarea.poiname) {
      function_e646cc149329dec6(subarea.poiname);
      return;
    }

    subarea.isshutdown = 0;
    subarea.var_ee24fa1e4b6ae66 = 1;
    subarea.var_8c14effb189f3c38 = 0;
    var_d57f6caea938a49.shutdowndeathcount = var_d57f6caea938a49.agentdeaths + var_d57f6caea938a49.shutdowninterval;
  }
}

function function_e646cc149329dec6(poiname) {
  foreach(subarea in level.poi[poiname]["subAreas"]) {
    subarea.isshutdown = 0;
    subarea.var_ee24fa1e4b6ae66 = 1;
    subarea.var_8c14effb189f3c38 = 0;
    ai_reinforcements::function_45d15116d2acf1f8(subarea);
    areaname = subarea.areaname;
    var_fc6b0ef2b452122e = subarea.var_fc6b0ef2b452122e;
    var_d57f6caea938a49 = level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e];

    if(!isDefined(var_d57f6caea938a49.shutdowndeathcount)) {
      var_d57f6caea938a49.shutdowndeathcount = var_d57f6caea938a49.agentdeaths + var_d57f6caea938a49.shutdowninterval;
      continue;
    }

    var_d57f6caea938a49.shutdowndeathcount = var_d57f6caea938a49.agentdeaths + var_d57f6caea938a49.shutdowninterval;
  }
}

function subarea_orderagentarraysubareafirst(subarea, array) {
  var_e9e0d5c43d34731a = [];
  var_be26a9ae219540a2 = [];

  foreach(agent in array) {
    var_a9e0ab4fbf58a04e = undefined;

    if(!isagent(agent)) {
      var_a9e0ab4fbf58a04e = level.var_87bd0b3632631717[agent].subarea;
    } else {
      var_a9e0ab4fbf58a04e = agent.subarea;
    }

    if(!isDefined(var_a9e0ab4fbf58a04e)) {
      continue;
    }

    if(var_a9e0ab4fbf58a04e == subarea) {
      var_e9e0d5c43d34731a[var_e9e0d5c43d34731a.size] = agent;
      continue;
    }

    var_be26a9ae219540a2[var_be26a9ae219540a2.size] = agent;
  }

  newarray = arraycombine(var_e9e0d5c43d34731a, var_be26a9ae219540a2);
  return newarray;
}

function subarea_spawnagentpackages(subarea) {
  subarea.var_1926ea72d65cde1d = arrayrandomize(subarea.var_1926ea72d65cde1d);

  foreach(spawnpackage in subarea.var_1926ea72d65cde1d) {
    ai_mp_controller::spawnpackage_spawn(spawnpackage, "medium");
  }

  function_f15a5d2863270e18(subarea);
  function_16bd890047f115e0(subarea);
  subarea.spawnpackage_optional = arrayrandomize(subarea.spawnpackage_optional);

  foreach(spawnpackage in subarea.spawnpackage_optional) {
    if(subarea.var_78bcabc0658b4d55.size >= subarea.tuning.var_ee14ca6e8181bd86) {
      break;
    }

    if(spawnpackage.script_agent_noteworthy == "agent_spawnpackageselector") {
      spawnpackageselector = spawnpackage;
      var_f34013e54cf822d0 = [];

      foreach(spawnpackage in spawnpackageselector.spawnpackages) {
        if(spawnpackage.script_required) {
          ai_mp_controller::spawnpackage_spawn(spawnpackage);

          if(subarea.var_78bcabc0658b4d55.size >= subarea.tuning.var_ee14ca6e8181bd86) {
            break;
          }

          continue;
        }

        var_f34013e54cf822d0[var_f34013e54cf822d0.size] = spawnpackage;
      }

      spawnpackage = utility::array_random(var_f34013e54cf822d0);
      ai_mp_controller::spawnpackage_spawn(spawnpackage);
      continue;
    }

    if(isDefined(spawnpackage) && !spawnpackage.spawned) {
      ai_mp_controller::spawnpackage_spawn(spawnpackage);
      continue;
    }

    break;
  }
}

function function_f15a5d2863270e18(subarea) {
  if(!isDefined(subarea.var_4dd2465177822d5c)) {
    return;
  }

  if(level.var_15fb757c9b81d8c4) {
    var_f0ded3a315367145 = "guards|" + ai_mp_controller::function_23093472391d772f(subarea);
    var_65cf73bcbbfe372 = ai_mp_controller::function_194ab657916a88db(subarea);
  }

  numspawned = 0;
  index = 0;
  subarea.var_4dd2465177822d5c = arrayrandomize(subarea.var_4dd2465177822d5c);

  if(isDefined(subarea.tuning.var_7489deca0416ca2f)) {
    while(subarea.var_78bcabc0658b4d55.size < subarea.tuning.var_ee14ca6e8181bd86 && numspawned < subarea.tuning.var_7489deca0416ca2f) {
      spawnloc = subarea.var_4dd2465177822d5c[index];

      if(!isDefined(spawnloc)) {
        return;
      }

      spawnloc.aitype = "sniper";

      if(level.var_15fb757c9b81d8c4) {
        groupid = ai_mp_controller::function_29dc8dd695322183(subarea, var_f0ded3a315367145, spawnloc.origin, var_65cf73bcbbfe372);
      }

      agent = ai_mp_controller::spawnguard(spawnloc, undefined, "medium", "spawnPackage", undefined, subarea, groupid);

      if(isDefined(agent)) {
        numspawned++;
        index++;
        continue;
      }

      waitframe();
    }
  }

  numspawned = 0;

  if(isDefined(subarea.tuning.var_e4a102c8066aaec9)) {
    while(subarea.var_78bcabc0658b4d55.size < subarea.tuning.var_ee14ca6e8181bd86 && numspawned < subarea.tuning.var_e4a102c8066aaec9) {
      spawnloc = subarea.var_4dd2465177822d5c[index];

      if(!isDefined(spawnloc)) {
        return;
      }

      spawnloc.aitype = "rpg";

      if(level.var_15fb757c9b81d8c4) {
        groupid = ai_mp_controller::function_29dc8dd695322183(subarea, var_f0ded3a315367145, spawnloc.origin, var_65cf73bcbbfe372);
      }

      agent = ai_mp_controller::spawnguard(spawnloc, undefined, "medium", "spawnPackage", undefined, subarea, groupid);

      if(isDefined(agent)) {
        numspawned++;
        index++;
        continue;
      }

      waitframe();
    }
  }
}

function function_16bd890047f115e0(subarea) {
  if(!isDefined(subarea.var_173533fa4f4e7c30)) {
    return;
  }

  if(!(isDefined(subarea.tuning.var_d5b0123080b69eb4) && isDefined(subarea.tuning.var_d5d3003080dcbed6))) {
    return;
  }

  if(level.var_15fb757c9b81d8c4) {
    var_f0ded3a315367145 = "patrols|" + ai_mp_controller::function_23093472391d772f(subarea);
    var_65cf73bcbbfe372 = ai_mp_controller::function_194ab657916a88db(subarea);
  }

  var_9f44158845746285 = 0;
  index = 0;
  subarea.var_173533fa4f4e7c30 = arrayrandomize(subarea.var_173533fa4f4e7c30);
  var_f5bae713987b1d02 = randomintrange(subarea.tuning.var_d5b0123080b69eb4, subarea.tuning.var_d5d3003080dcbed6 + 1);

  while(subarea.var_78bcabc0658b4d55.size < subarea.tuning.var_ee14ca6e8181bd86 && var_9f44158845746285 < var_f5bae713987b1d02) {
    spawnloc = subarea.var_173533fa4f4e7c30[index];

    if(!isDefined(spawnloc)) {
      return;
    }

    patrolstruct = ai_mp_controller::function_ad7994ce0f8a6d54(spawnloc);

    if(!patrolstruct) {
      index++;
      continue;
    }

    patrolstruct.claimed = 1;

    if(level.var_15fb757c9b81d8c4) {
      var_599d450bd1f7dd3b = ai_mp_controller::function_29dc8dd695322183(patrolstruct, var_f0ded3a315367145, spawnloc.origin, var_65cf73bcbbfe372, 1);
    }

    agents = ai_mp_controller::spawnpatrol(patrolstruct, undefined, undefined, undefined, "medium", "spawnPackage", undefined, undefined, var_599d450bd1f7dd3b);

    if(isDefined(agents)) {
      var_9f44158845746285++;
      index++;
    }
  }
}

function private function_7b69e6ffc5588dbb(poiname, var_7c69e60a2cf8d8b3) {
  if(!isDefined(level.var_ce8a2269dc6b433d)) {
    level.var_ce8a2269dc6b433d = [];
  }

  if(!poiname || !level.mapinfobundle.calloutlist || level.var_ce8a2269dc6b433d[poiname]) {
    return;
  }

  level.var_ce8a2269dc6b433d[poiname] = var_7c69e60a2cf8d8b3;
}

function function_4ad4ea474657727f(poiname) {
  if(!isDefined(level.mapinfobundle)) {
    level.mapinfobundle = getmapscriptbundle();
  }

  if(!level.mapinfobundle.calloutlist) {
    return 0;
  }

  if(level.var_ce8a2269dc6b433d && level.var_ce8a2269dc6b433d[poiname]) {
    return level.var_ce8a2269dc6b433d[poiname].priority;
  }

  foreach(var_7c69e60a2cf8d8b3 in level.mapinfobundle.calloutlist) {
    if(issubstr(var_7c69e60a2cf8d8b3.variant_object.calloutref, poiname)) {
      function_7b69e6ffc5588dbb(poiname, var_7c69e60a2cf8d8b3.variant_object);
      return var_7c69e60a2cf8d8b3.variant_object.priority;
    }
  }

  return 0;
}

function function_198de25d2c6e3899(name) {
  if(!isDefined(level.mapinfobundle)) {
    level.mapinfobundle = getmapscriptbundle();
  }

  if(!level.mapinfobundle.calloutlist) {
    return;
  }

  if(level.var_ce8a2269dc6b433d && level.var_ce8a2269dc6b433d[name]) {
    if(!level.var_ce8a2269dc6b433d[name].var_d1b452b84e6aa684) {
      return;
    }

    return getscriptbundlefieldvalue(level.var_ce8a2269dc6b433d[name].var_d1b452b84e6aa684, #"hash_9b3925608db41a78");
  }

  foreach(var_7c69e60a2cf8d8b3 in level.mapinfobundle.calloutlist) {
    if(issubstr(var_7c69e60a2cf8d8b3.variant_object.calloutref, name)) {
      if(var_7c69e60a2cf8d8b3.variant_object.var_d1b452b84e6aa684) {
        function_7b69e6ffc5588dbb(name, var_7c69e60a2cf8d8b3.variant_object);
        return getscriptbundlefieldvalue(var_7c69e60a2cf8d8b3.variant_object.var_d1b452b84e6aa684, #"hash_9b3925608db41a78");
      }
    }
  }
}

function function_271cfe9e46f18297() {
  while(!utility::flag_exist("<dev string:x72>")) {
    waitframe();
  }

  utility::flag_wait("<dev string:x72>");
  setDvar(@ "hash_9df831bbc353dad7", 0);

  while(true) {
    wait 0.5;

    if(!level.players || level.players.size == 0) {
      continue;
    }

    dvarvalue = getdvarint(@ "hash_9df831bbc353dad7", 0);

    if(dvarvalue == 0) {
      if(level.players[0].var_d56844ef3555715d) {
        level.players[0].var_d56844ef3555715d setdevtext("<dev string:x71>");
      }

      continue;
    }

    origin = level.players[0].origin;
    data = function_dc4bba8faccdb520(undefined, origin);

    if(!data) {
      continue;
    }

    poiname = data.poiname;
    areaname = data.areaname;
    var_fc6b0ef2b452122e = data.var_fc6b0ef2b452122e;

    if(!level.players[0].var_d56844ef3555715d) {
      var_9af20cb332008870 = newhudelem();
      var_9af20cb332008870.x = 25;
      var_9af20cb332008870.y = 25;
      var_9af20cb332008870.color = (1, 0, 0.9);
      var_9af20cb332008870.alpha = 1;
      var_9af20cb332008870.hidden = 0;
      var_9af20cb332008870.var_3d413c404ce8bc30 = 0;
      var_9af20cb332008870.critical_damage = 0;
      var_9af20cb332008870.fontscale = 0.75;
      level.players[0].var_d56844ef3555715d = var_9af20cb332008870;
    }

    msg = "<dev string:x82>" + poiname + "<dev string:x8c>" + areaname + "<dev string:x9a>" + var_fc6b0ef2b452122e;
    level.players[0].var_d56844ef3555715d setdevtext(msg);
    level.players[0].var_d56844ef3555715d clearalltextafterhudelem();
  }
}

# /