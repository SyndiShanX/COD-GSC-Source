/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ai_fortress.gsc
**************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_strongholds.gsc;
#using script_30a611dc97bb45c;
#using scripts\mp\agents\agent_utils.gsc;
#using script_47921c3b43f0ab85;
#using script_49e4a4c208f44b76;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\flags;
#using scripts\mp\locksandkeys;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\poi;

#namespace ai_fortress;

function fortress_init() {
  level endon(#"game_ended");

  if(getdvarint(@ "hash_64d5a12998e68c07", 1) != 1) {
    return;
  }

  setDvar(@ "hash_43ab4ce9faa45add", 0);

  while(!isDefined(level.struct_class_names)) {
    waitframe();
  }

  while(!utility::flag_exist("create_script_initialized")) {
    if(!utility::flag_exist("poi_initialized")) {
      waitframe();
      continue;
    }

    break;
  }

  while(!utility::flag_exist("poi_initialized")) {
    utility::flag_wait("create_script_initialized");
  }

  utility::registersharedfunc(#"hash_5d54e1705b88815c", #"hash_52dba1b85cf38a4", &function_aa6a893e932e7e72);
  waitframe();

  if(!level.var_1395680c28bfd693) {
    level.var_1395680c28bfd693 = "fortress_scriptable_props";
  }

  level.lockedvolumes = [];
  level.var_13f258417276805a = [];
  level.var_df22daa69acc2d5 = spawnStruct();
  level.var_df22daa69acc2d5.var_db1aefa5b9c86d7e = [];
  function_834f23887347e96c();
  function_b87abf909b8645fe();
  function_25705913cbce22ba();
  flags::gameflaginit("fortresses_spawned", 0);

  if(utility::issharedfuncdefined(#"fortress", #"ACKNOWLEDGE")) {
    [[utility::getsharedfunc(#"fortress", #"ACKNOWLEDGE")]]();
  } else {
    function_2bf958ce8acd32b0();
  }

  function_fb0496a23c311eba();

  if(!isDefined(level.var_71a38c386291491e)) {
    level.var_71a38c386291491e = spawnStruct();
  }

  if(!isDefined(level.var_71a38c386291491e.fortresses)) {
    level.var_71a38c386291491e.fortresses = [];
  }

  level.var_df22daa69acc2d5.var_cc840119c283f99c["small"] = getdvarint(@ "hash_44c6b04f31cd85c2", 4);
  level.var_df22daa69acc2d5.var_cc840119c283f99c["medium"] = getdvarint(@ "hash_153cef3a49bced1c", 7);
  level.var_df22daa69acc2d5.var_cc840119c283f99c["large"] = getdvarint(@ "hash_b5a2dce30d58a61e", 9);
  level.var_df22daa69acc2d5.var_cc840119c283f99c["hero"] = getdvarint(@ "hash_489d69be23c1889f", 20);
  level.var_df22daa69acc2d5.var_cc840119c283f99c["hero_epic"] = getdvarint(@ "hash_d951db3ddbc5f88d", 20);
  level.var_df22daa69acc2d5.var_cc840119c283f99c["hero_disabled"] = getdvarint(@ "hash_489d69be23c1889f", 7);
  level.var_df22daa69acc2d5.var_f7f64677aa3274ad["small"] = getdvarint(@ "hash_d058080352ecc66b", 1);
  level.var_df22daa69acc2d5.var_f7f64677aa3274ad["medium"] = getdvarint(@ "hash_bdf93d46f026ff4b", 2);
  level.var_df22daa69acc2d5.var_f7f64677aa3274ad["large"] = getdvarint(@ "hash_8318724c082ee73", 2);
  level.var_df22daa69acc2d5.var_f7f64677aa3274ad["hero"] = getdvarint(@ "hash_8318724c082ee73", 2);
  level.var_df22daa69acc2d5.var_f7f64677aa3274ad["hero_epic"] = getdvarint(@ "hash_8318724c082ee73", 2);
  level.var_df22daa69acc2d5.var_f7f64677aa3274ad["hero_disabled"] = getdvarint(@ "hash_8318724c082ee73", 1);
  level.var_df22daa69acc2d5.var_965a551489d6fcd5["small"] = getmatchrulesdata("fortressData", "numRiotshieldSmall") ?? 1;
  level.var_df22daa69acc2d5.var_965a551489d6fcd5["medium"] = getmatchrulesdata("fortressData", "numRiotshieldMedium") ?? 2;
  level.var_df22daa69acc2d5.var_965a551489d6fcd5["large"] = getmatchrulesdata("fortressData", "numRiotshieldLarge") ?? 2;
  level.var_df22daa69acc2d5.var_965a551489d6fcd5["hero"] = getmatchrulesdata("fortressData", "numRiotshieldHero") ?? 2;
  level.var_df22daa69acc2d5.var_965a551489d6fcd5["hero_epic"] = getmatchrulesdata("fortressData", "numRiotshieldHeroEpic") ?? 3;
  level.var_df22daa69acc2d5.var_965a551489d6fcd5["hero_disabled"] = 0;
  level.var_83060e4064407d85 = getmatchrulesdata("fortressData", "spawnTraps") ?? 1;
  setDvar(@ "hash_9d95d1671eeaf942", 0);
  level.var_3a951f5b8d4ab9c7 = spawnStruct();
  level.var_3a951f5b8d4ab9c7.var_66ed919d586cec20 = &function_be2642b94f737075;
  level.var_3a951f5b8d4ab9c7.ondeath = &function_4487a94e9ab1367;

  if(isDefined(level.var_c4303b727f0cc395)) {
    [[level.var_c4303b727f0cc395]]();
  }

  foreach(fortress in level.var_df22daa69acc2d5.chosenfortresses) {
    function_d9f4f0632c1968e(fortress);
  }

  foreach(fortress in level.var_df22daa69acc2d5.var_e69db0a1b545892c) {
    function_d9f4f0632c1968e(fortress);
  }

  level.var_df22daa69acc2d5.gatheredvolumes = 1;
  ai_mp_controller::function_7f833bacb64445a6();

  if(utility::issharedfuncdefined(#"fortress", #"spawn")) {
    [[utility::getsharedfunc(#"fortress", #"spawn")]]();
  } else {
    function_863bcb5459ab457d();
  }

  flags::gameflagset("fortresses_spawned");
  level thread function_8a52ff7b928bd67b();
  level.var_df22daa69acc2d5.var_6dc29464d93d3edd = 1;
  flags::gameflaginit("fortress_init", 1);
  callback::add(#"hash_98b734f452d7891e", &function_b333d0a695e2b937);

  level thread function_65bb1a4a5da15a56();
  level thread function_6ea41bc157949f11();
}

function private function_b333d0a695e2b937(params) {
  agent = self;

  if(!flags::gameflag("prematch_done") && !isDefined(agent.insidegoalvolume)) {
    agent.insidegoalvolume = function_aa6a893e932e7e72(agent.origin);
  }
}

function function_863bcb5459ab457d() {
  foreach(fortress in level.var_df22daa69acc2d5.chosenfortresses) {
    if(fortress.isactive) {
      continue;
    }

    if(isDefined(fortress.poiname) && isDefined(fortress.subarea.var_fc6b0ef2b452122e) && isDefined(level.poi[fortress.poiname]["subAreas"][fortress.subarea.var_fc6b0ef2b452122e].tuning)) {
      fortress.tieroverride = level.poi[fortress.poiname]["subAreas"][fortress.subarea.var_fc6b0ef2b452122e].tuning.var_81e486e1b0e9d93a;
    }

    fortress.script_poi = poi::poi_findpoioriginisin(fortress.origin);

    if(!utility::callsharedfunc(#"poi", #"isactive", fortress.origin, fortress.script_poi)) {
      continue;
    }

    if(!function_c4cc2f9a17167e1b(fortress)) {
      fortress_lockdown(fortress);
    }
  }

  function_c75d278f58491fe6();
}

function function_3e50d47832ee4d97(fortress) {
  if(!isDefined(level.var_71a38c386291491e.fortresses)) {
    level.var_71a38c386291491e.fortresses = [];
  }

  index = level.var_71a38c386291491e.fortresses.size;
  level.var_71a38c386291491e.fortresses[index] = spawnStruct();
  level.var_71a38c386291491e.fortresses[index].var_870c8b3b94ff78f6 = 0;
  fortress.var_cbe40b22f0067262 = level.var_71a38c386291491e.fortresses[index];
}

function function_b87abf909b8645fe() {
  var_341271dc5cf4bb3a = utility::getStructArray("outpost", "targetname");
  var_24b793d53a88c25e = utility::getStructArray("fortress", "targetname");
  var_341271dc5cf4bb3a = arraycombine(var_341271dc5cf4bb3a, var_24b793d53a88c25e);
  var_1f188729b140132e = [];

  foreach(fortress in var_341271dc5cf4bb3a) {
    if(isnavmeshloaded()) {
      navpoint = getclosestpointonnavmesh(fortress.origin);
    } else {
      navpoint = fortress.origin;
    }

    onnavmesh = distance2dsquared(navpoint, fortress.origin) < 1048576;

    if(level.mapname == "mp_rex_dmz_freshstart" && !onnavmesh) {
      continue;
    }

    assert(onnavmesh, "<dev string:x24>" + fortress.origin + "<dev string:x31>");

    if(distance2dsquared(navpoint, fortress.origin) < 1048576) {
      fortress.flags = strtok(tolower(fortress.script_noteworthy), "|");

      foreach(flag in fortress.flags) {
        if(issubstr(flag, "hero")) {
          if(arraycontains(fortress.flags, "notacmap")) {
            fortress.var_36b98792086e5abc = 1;
            fortress.var_dad95299e4b325fd = "medium";
          } else {
            fortress.ishero = 1;
            fortress.var_dad95299e4b325fd = "hero";
          }

          function_a33ba50e0733f6fe(fortress);
          continue;
        }

        if(issubstr(flag, "small")) {
          fortress.var_dad95299e4b325fd = "small";
          continue;
        }

        if(issubstr(flag, "medium")) {
          fortress.var_dad95299e4b325fd = "medium";
          continue;
        }

        if(issubstr(flag, "large")) {
          fortress.var_dad95299e4b325fd = "large";
          continue;
        }

        if(flag == "hostage") {
          fortress.var_e839f2c4ca21a691 = 1;
        }
      }

      if(!isDefined(fortress.var_dad95299e4b325fd)) {
        println("<dev string:x4a>" + fortress.origin);
        fortress.var_dad95299e4b325fd = "small";
      }

      if(!isDefined(fortress.target)) {
        fortress.var_71306f493bf13a77 = 1;
      }

      if(!isDefined(fortress.area)) {
        fortress.areaname = utility::callsharedfunc(#"poi", #"area_findoriginisin", fortress.origin, undefined, 1);
      }

      if(!isDefined(fortress.poiname)) {
        fortress.poiname = utility::callsharedfunc(#"poi", #"poi_findpoioriginisin", fortress.origin, 1);
      }

      if(!isDefined(fortress.poiname)) {
        fortress.subarea = utility::callsharedfunc(#"poi", #"hash_8dbb0d45f903ae1c", fortress.origin, fortress.areaname, undefined, 1);
      }

      fortress.noteworthy = function_bc6ca17f884fb790(fortress);
      var_1f188729b140132e[var_1f188729b140132e.size] = fortress;
    }
  }

  level.var_df22daa69acc2d5.var_1f188729b140132e = var_1f188729b140132e;
  level.var_df22daa69acc2d5.var_a9ebedf0eab50c7 = [];
}

function function_fa4b28e564486a6a(target) {
  foreach(fortress in level.var_df22daa69acc2d5.var_1f188729b140132e) {
    if(fortress.target == target) {
      return fortress;
    }
  }
}

function function_2bf958ce8acd32b0() {
  level.var_df22daa69acc2d5.chosenfortresses = [];
  level.var_df22daa69acc2d5.unusedfortresses = [];
  level.var_df22daa69acc2d5.var_e69db0a1b545892c = [];
  level.var_df22daa69acc2d5.var_1f188729b140132e = arrayrandomize(level.var_df22daa69acc2d5.var_1f188729b140132e);
  var_f7551e333b6feae2 = 3;
  level.var_df22daa69acc2d5.unusedfortresses = level.var_df22daa69acc2d5.var_1f188729b140132e;
  fortresslistall = function_1cd7d9f75ac6271f() ?? [];
  fortresslistmain = function_a4cb275d513c0521() ?? [];

  foreach(target in fortresslistall) {
    fortress = function_fa4b28e564486a6a(target);

    if(isDefined(fortress)) {
      if(fortress.var_e839f2c4ca21a691 && !arraycontains(fortresslistmain, target)) {
        level.var_df22daa69acc2d5.var_e69db0a1b545892c[level.var_df22daa69acc2d5.var_e69db0a1b545892c.size] = fortress;
        level.var_df22daa69acc2d5.unusedfortresses = arrayremove(level.var_df22daa69acc2d5.unusedfortresses, fortress);
        continue;
      }

      fortress.var_1b1265fd87bc3e4c = "mainFortress";
      level.var_df22daa69acc2d5.chosenfortresses[level.var_df22daa69acc2d5.chosenfortresses.size] = fortress;
      level.var_df22daa69acc2d5.unusedfortresses = arrayremove(level.var_df22daa69acc2d5.unusedfortresses, fortress);
    }
  }
}

function function_5750ae701598bca0(corenode) {
  corenode.guardnodes = [];
  corenode.patrolpaths = [];
  corenode.lockeddoors = [];
  corenode.var_c6ae840b3c497571 = [];
  corenode.lockeddoors_interior = [];
  corenode.firebarrels = [];
  corenode.gaspuddles = [];
  corenode.propflags = [];
  corenode.props = [];
  corenode.var_67ae1adb7415c310 = [];
  corenode.var_b88b2430b2749438 = [];
  corenode.var_ae809545725a5038 = [];
  corenode.var_9868c7cc5ff35d7f = [];
  corenode.var_8e2bf9f56174615d = [];
  corenode.var_8e2bf9f56174615d["default"] = [];
  corenode.var_8e2bf9f56174615d["hostage"] = [];
  corenode.spawnzones = [];
  corenode.spawnzones["high"] = [];
  corenode.spawnzones["medium"] = [];
  corenode.spawnzones["low"] = [];
  corenode.allzones = [];
  corenode.var_f09146bdfc65287d = [];
  corenode.var_72a8bdabe181c6f9 = [];
}

function function_2a92b0d526c70806(corenode, keynameoverride) {
  if(corenode.var_71306f493bf13a77) {
    return;
  }

  var_c80350a9c4cbb449 = arraycombine(utility::getStructArray(corenode.target, "targetname"), getEntArray(corenode.target, #targetname), getnoentvolumearray(corenode.target, #targetname));
  function_5750ae701598bca0(corenode);
  corenode.defenselevel = function_77dda672e0ff3625();
  subarea = utility::callsharedfunc(#"poi", #"hash_8dbb0d45f903ae1c", corenode.origin);
  corenode.subarea = subarea;
  corenode.script_poi = poi::poi_findpoioriginisin(corenode.origin);
  corenode.var_5f15528aa0b89a = undefined;

  if(!(isDefined(corenode.ishero) && isDefined(corenode.var_36b98792086e5abc))) {
    if(issubstr(corenode.script_noteworthy, "hero")) {
      if(issubstr(corenode.script_noteworthy, "noTacMap")) {
        corenode.var_36b98792086e5abc = 1;
      } else {
        corenode.ishero = 1;
      }
    }
  }

  function_4e403ddb91a1c58(corenode, var_c80350a9c4cbb449, keynameoverride);
  var_331696182a56dd15 = 256;
  var_c300a493217bee56 = squared(var_331696182a56dd15);
  strongholdpackages = [];
  var_61e2a31dd8cd0b28 = [];
  var_8434b687b10ed2be = utility::getStructArray("agent_strongholdselector", "script_agent_noteworthy");
  var_8434b687b10ed2be = sortbydistancecullbyradius(var_8434b687b10ed2be, corenode.origin, var_331696182a56dd15);

  if(isDefined(var_8434b687b10ed2be[0])) {
    closestselector = var_8434b687b10ed2be[0];
    corenode.var_8e2bf9f56174615d["default"][corenode.var_8e2bf9f56174615d["default"].size] = closestselector;
    selectornodes = utility::getStructArray(closestselector.target, "targetname");

    foreach(node in selectornodes) {
      if(node.script_agent_noteworthy == "agent_strongholdpackage") {
        strongholdpackages[strongholdpackages.size] = node;
        continue;
      }

      if(node.script_noteworthy == "hostage_strongholdselector") {
        corenode.var_8e2bf9f56174615d["hostage"][corenode.var_8e2bf9f56174615d["hostage"].size] = node;
      }
    }

    foreach(package in strongholdpackages) {
      if(isDefined(package) && isDefined(closestselector)) {
        if(package.disabled == "0" || !isDefined(package.disabled)) {
          if(isDefined(level.var_6c32e5d8baac049b) && isDefined(package.groupid) && tolower(level.var_6c32e5d8baac049b) != tolower(package.groupid)) {
            continue;
          }

          if(isDefined(package.script_required) && int(package.script_required) == 1) {
            if(!isDefined(var_61e2a31dd8cd0b28)) {
              var_61e2a31dd8cd0b28 = [];
            }

            var_61e2a31dd8cd0b28[var_61e2a31dd8cd0b28.size] = package;
            strongholdpackages = arrayremove(strongholdpackages, package);
          }

          continue;
        }

        strongholdpackages = arrayremove(strongholdpackages, package);
      }
    }
  } else {
    strongholdpackages = utility::getStructArray("agent_strongholdpackage", "script_agent_noteworthy");
    strongholdpackages = sortbydistance(strongholdpackages, corenode.origin);

    foreach(package in strongholdpackages) {
      if(isDefined(package)) {
        if(package.disabled == "0" || !isDefined(package.disabled)) {
          var_796124f3a5e4fa2e = distance2dsquared(corenode.origin, package.origin);

          if(var_796124f3a5e4fa2e < var_c300a493217bee56) {
            if(!isDefined(var_61e2a31dd8cd0b28)) {
              var_61e2a31dd8cd0b28 = [];
            }

            var_61e2a31dd8cd0b28[var_61e2a31dd8cd0b28.size] = package;
            strongholdpackages = [];
            break;
          }

          strongholdpackages = [];
          break;
        }
      }
    }
  }

  if(isDefined(strongholdpackages[0])) {
    if(isDefined(level.var_6c32e5d8baac049b)) {
      strongholdpackages = arrayrandomize(strongholdpackages);

      foreach(package in strongholdpackages) {
        if(isDefined(level.var_6c32e5d8baac049b) && isDefined(package.groupid) && tolower(level.var_6c32e5d8baac049b) != tolower(package.groupid)) {
          continue;
        }

        activepackages = arraycombine(var_61e2a31dd8cd0b28 ?? [], [package]);
        break;
      }
    } else {
      randompackage = utility::array_random(strongholdpackages);
      activepackages = arraycombine(var_61e2a31dd8cd0b28 ?? [], [randompackage]);
    }
  } else {
    activepackages = var_61e2a31dd8cd0b28;
  }

  var_1a7561fa8432c34d = [];

  foreach(package in activepackages) {
    var_293bed0afc63f909 = utility::getStructArray(package.target, "targetname");
    var_1a7561fa8432c34d = arraycombine(var_1a7561fa8432c34d, var_293bed0afc63f909);
  }

  function_4e403ddb91a1c58(corenode, var_1a7561fa8432c34d, keynameoverride);

  if(!isDefined(corenode.var_9868c7cc5ff35d7f) || corenode.var_9868c7cc5ff35d7f.size == 0) {
    corenode.var_9868c7cc5ff35d7f = level.var_8ea6e2a4c9dc0cf6;
    vol = function_47c86977a18df38b(corenode.var_9868c7cc5ff35d7f, corenode.origin);

    if(isDefined(vol.targetname)) {
      corenode.var_9868c7cc5ff35d7f = arraycombine(getEntArray(vol.targetname, #targetname), getnoentvolumearray(vol.targetname, #targetname));
      return;
    }

    corenode.var_9868c7cc5ff35d7f = [vol];
  }
}

function function_4e403ddb91a1c58(corenode, targetarray, keynameoverride) {
  var_9e9a236b162bc567 = [];

  if(!isarray(targetarray)) {
    targetarray = [targetarray];
  }

  foreach(node in targetarray) {
    if(isDefined(node.script_agent_noteworthy)) {
      if(node.script_agent_noteworthy == "agent_strongholdselector" || node.script_agent_noteworthy == "agent_strongholdpackage") {
        continue;
      }
    }

    script_noteworthy = tolower(node.script_noteworthy);

    if(!isDefined(node.angles)) {
      node.angles = (0, 0, 0);
    }

    if(issubstr(node.script_noteworthy, "flag") || issubstr(node.script_noteworthy, "banner")) {
      corenode.propflags[corenode.propflags.size] = node;
      continue;
    }

    if(node.script_agent_noteworthy == "agent_spawnnode_guard") {
      corenode.guardnodes[corenode.guardnodes.size] = node;
      continue;
    } else if(issubstr(script_noteworthy, "spawnzone")) {
      struct = spawnStruct();
      struct.volume = node;
      struct.guardnodes = [];
      struct.agenttarget = 0;

      if(issubstr(script_noteworthy, "high")) {
        corenode.spawnzones["high"][corenode.spawnzones["high"].size] = struct;
      } else if(issubstr(script_noteworthy, "medium")) {
        corenode.spawnzones["medium"][corenode.spawnzones["medium"].size] = struct;
      } else if(issubstr(script_noteworthy, "low")) {
        corenode.spawnzones["low"][corenode.spawnzones["low"].size] = struct;
      }

      continue;
    }

    switch (script_noteworthy) {
      case #"hash_b7da16f051f10de8":
        break;
      case #"hash_2f55af2a3f68d894":
        pathstruct = ai_mp_controller::function_ad7994ce0f8a6d54(node);
        corenode.patrolpaths[corenode.patrolpaths.size] = pathstruct;
        break;
      case #"hash_cd0ffa281c8e3a8":
        shouldlock = undefined;

        if(isDefined(node.var_6f5274b58684eec8)) {
          shouldlock = istrue(int(node.var_6f5274b58684eec8));
        }

        keyname = "fortress";

        if(isDefined(keynameoverride)) {
          keyname = keynameoverride;
        } else if(isDefined(node.script_keynameoverride)) {
          keyname = node.script_keynameoverride;
        }

        var_66c59db8aa0c38e5 = undefined;

        if(!node.var_45492c22e66aac80) {
          var_66c59db8aa0c38e5 = corenode.script_noteworthy;
        }

        corenode.lockeddoors = locksandkeys::function_f4d67875159a0119(node, corenode.lockeddoors, keyname, 0, shouldlock, var_66c59db8aa0c38e5);
        break;
      case #"hash_82d4ca2cd6f8385e":
        if(isDefined(node.script_keynameoverride)) {
          keyname = node.script_keynameoverride;
        } else {
          break;
        }

        doors = locksandkeys::function_f4d67875159a0119(node, [], keyname, 0);

        foreach(door in doors) {
          door.var_e582bbdce07db643 = 1;
        }

        corenode.lockeddoors = arraycombine(doors, corenode.lockeddoors);
        break;
      case #"hash_5f38efa839d14045":
        corenode.var_f09146bdfc65287d[corenode.var_f09146bdfc65287d.size] = node;
        break;
      case #"hash_a0a74a8a22d1d16":
        keyname = "stuck";
        corenode.var_c6ae840b3c497571 = locksandkeys::function_f4d67875159a0119(node, corenode.var_c6ae840b3c497571, keyname, 0);
        break;
      case #"hash_800a6d0437386f09":
        corenode.laddercovers[corenode.laddercovers.size] = node;
        break;
      case #"hash_32d78286d133011e":
        corenode.var_9868c7cc5ff35d7f[corenode.var_9868c7cc5ff35d7f.size] = node;
        break;
      case #"hash_44424dd83e5be405":
        corenode.firebarrels[corenode.firebarrels.size] = node;
        break;
      case #"hash_a84e8c7c29718ade":
        corenode.gaspuddles[corenode.gaspuddles.size] = node;
        break;
      case #"hash_8756bee9b861200":
        break;
      case #"hash_d33f462c9ac49ccb":
        corenode.var_5f15528aa0b89a = node;
        break;
      case #"hash_ade45bf37140e568":
        corenode.var_67ae1adb7415c310[corenode.var_67ae1adb7415c310.size] = node;
        break;
      case #"hash_ae3be6cce12c848e":
        corenode.var_ae809545725a5038[corenode.var_ae809545725a5038.size] = node;
        break;
      default:
        corenode.props[corenode.props.size] = node;
        break;
    }
  }
}

function function_fb0496a23c311eba() {
  foreach(var_7de89c0bc99310a3 in level.var_df22daa69acc2d5.unusedfortresses) {
    function_4eae7a70e05936af(var_7de89c0bc99310a3);
  }
}

function function_4eae7a70e05936af(corenode) {
  if(corenode.var_71306f493bf13a77) {
    return;
  }

  var_331696182a56dd15 = 512;
  var_c300a493217bee56 = squared(var_331696182a56dd15);
  strongholdpackages = [];
  var_8434b687b10ed2be = utility::getStructArray("agent_strongholdselector", "script_agent_noteworthy");
  var_8434b687b10ed2be = sortbydistancecullbyradius(var_8434b687b10ed2be, corenode.origin, var_331696182a56dd15);

  if(isDefined(var_8434b687b10ed2be[0])) {
    closestselector = var_8434b687b10ed2be[0];
  }

  if(isDefined(closestselector)) {
    selectornodes = utility::getStructArray(closestselector.target, "targetname");

    foreach(node in selectornodes) {
      if(node.script_agent_noteworthy == "agent_strongholdpackage") {
        strongholdpackages[strongholdpackages.size] = node;
      }
    }
  } else {
    var_fb7fbc8eda563e61 = utility::getStructArray("agent_strongholdpackage", "script_agent_noteworthy");
    var_fb7fbc8eda563e61 = sortbydistance(var_fb7fbc8eda563e61, corenode.origin);

    foreach(package in var_fb7fbc8eda563e61) {
      if(isDefined(package)) {
        if(package.disabled == "0" || !isDefined(package.disabled)) {
          var_796124f3a5e4fa2e = distance2dsquared(corenode.origin, package.origin);

          if(var_796124f3a5e4fa2e < var_c300a493217bee56) {
            if(!isDefined(strongholdpackages)) {
              strongholdpackages = [];
            }

            strongholdpackages[strongholdpackages.size] = package;
          }
        }
      }
    }
  }

  var_1a7561fa8432c34d = [];

  foreach(package in strongholdpackages) {
    var_293bed0afc63f909 = utility::getStructArray(package.target, "targetname");
    var_1a7561fa8432c34d = arraycombine(var_1a7561fa8432c34d, var_293bed0afc63f909);
  }

  var_aba1f0c16799dd78 = [];

  foreach(node in var_1a7561fa8432c34d) {
    if(!node.script_agent_noteworthy) {
      continue;
    }

    if(node.script_agent_noteworthy == "agent_spawnnode_guard") {
      var_aba1f0c16799dd78[var_aba1f0c16799dd78.size] = node;
    }
  }

  if(!isDefined(corenode.var_9868c7cc5ff35d7f) || corenode.var_9868c7cc5ff35d7f.size == 0) {
    corenode.var_9868c7cc5ff35d7f = [];
    vol = function_47c86977a18df38b(level.var_8ea6e2a4c9dc0cf6, corenode.origin);

    if(isDefined(vol.targetname)) {
      corenode.var_9868c7cc5ff35d7f = arraycombine(getEntArray(vol.targetname, #targetname), getnoentvolumearray(vol.targetname, #targetname));
    } else {
      corenode.var_9868c7cc5ff35d7f = [vol];
    }
  }

  foreach(node in var_aba1f0c16799dd78) {
    if(function_b503355797d23e54(node.origin, corenode)) {
      if(!isDefined(corenode.spawnclosetnodes)) {
        corenode.spawnclosetnodes = [];
      }

      corenode.spawnclosetnodes[corenode.spawnclosetnodes.size] = node;
    }
  }
}

function function_dfa24e61d67c313d() {
  var_c26a5fcf7c11be6a = getdvarint(@ "hash_fc146a67ce24927c", 3);

  if(var_c26a5fcf7c11be6a <= 0) {
    return;
  }

  var_c749eb918e1b9a2f = getdvarint(@ "hash_a12a51b8c9c5fafb", 8);
  var_39a030cd5dde889a = 0;

  foreach(var_7de89c0bc99310a3 in level.var_df22daa69acc2d5.unusedfortresses) {
    var_7de89c0bc99310a3.var_becf1c8f802be0c3 = arrayrandomize(var_7de89c0bc99310a3.var_becf1c8f802be0c3);

    for(i = 0; i < var_c26a5fcf7c11be6a; i++) {
      if(isDefined(var_7de89c0bc99310a3.var_becf1c8f802be0c3[i])) {
        glassradiusdamage(var_7de89c0bc99310a3.var_becf1c8f802be0c3[i].origin, 100, 64, 0);
        var_39a030cd5dde889a++;
      }

      if(var_39a030cd5dde889a == var_c749eb918e1b9a2f) {
        waitframe();
        var_39a030cd5dde889a = 0;
      }
    }
  }
}

function function_25705913cbce22ba() {
  if(!isDefined(level.var_8ea6e2a4c9dc0cf6)) {
    level.var_8ea6e2a4c9dc0cf6 = arraycombine(getEntArray("fortress_volume", #script_noteworthy), getnoentvolumearray("fortress_volume", #script_noteworthy));
    function_d2fd34fa19849398();
  }
}

function function_76e09768ae83f2cf(origin, poiname, subarea, var_a877681a49f04afe) {
  spawnpackages = [];
  var_b50b3e2b0c620359 = [];

  if(isDefined(subarea) && subarea.var_fc6b0ef2b452122e != "orphan") {
    var_b50b3e2b0c620359 = subarea.spawnpackage_optional;
  }

  if(var_a877681a49f04afe) {
    if(poi::poi_issystemactive()) {
      var_b50b3e2b0c620359 = arraycombine(var_b50b3e2b0c620359, level.poi[poiname]["subAreas"]["orphan"].spawnpackage_optional);
    }
  }

  foreach(package in var_b50b3e2b0c620359) {
    if(!package.spawned && distance2dsquared(origin, package.origin) < 4000000) {
      spawnpackages[spawnpackages.size] = package;
    }
  }

  return sortbydistance(spawnpackages, origin);
}

function function_997810f29cc3f923(origin, var_79131c08459a1ca8, var_37b0e5827b3bef94, poiname) {
  sorted = function_2ca05298e27ede3a(origin, var_79131c08459a1ca8, var_37b0e5827b3bef94, poiname);
  return sorted[0];
}

function function_2ca05298e27ede3a(origin, var_79131c08459a1ca8, var_37b0e5827b3bef94, poiname) {
  if(var_79131c08459a1ca8) {
    var_1f188729b140132e = level.var_df22daa69acc2d5.unusedfortresses;
  } else {
    var_1f188729b140132e = level.var_df22daa69acc2d5.var_1f188729b140132e;
  }

  var_28b9e8b22d6b8d58 = [];

  if(var_37b0e5827b3bef94) {
    if(!isDefined(poiname)) {
      poiname = poi::poi_findpoioriginisin(origin);
    }

    foreach(fortress in var_1f188729b140132e) {
      if(fortress.script_poi == poiname) {
        var_28b9e8b22d6b8d58[var_28b9e8b22d6b8d58.size] = fortress;
      }
    }

    if(var_28b9e8b22d6b8d58.size > 0) {
      var_1f188729b140132e = var_28b9e8b22d6b8d58;
    }
  }

  var_1f188729b140132e = sortbydistance(var_1f188729b140132e, origin);
  return var_1f188729b140132e;
}

function function_a342bb675c7cb16e(origin, poolname, var_79131c08459a1ca8) {
  var_ee721755b4c9bdfa = function_65dc0e2ce675b239(poolname);

  if(!isDefined(var_ee721755b4c9bdfa)) {
    return;
  }

  var_c80350a9c4cbb449 = [];

  foreach(target in function_65dc0e2ce675b239(poolname)) {
    fortress = function_fa4b28e564486a6a(target);

    if(isDefined(fortress)) {
      if(var_79131c08459a1ca8) {
        continue;
      }

      var_c80350a9c4cbb449[var_c80350a9c4cbb449.size] = fortress;
    }
  }

  if(var_c80350a9c4cbb449.size < 1) {
    return;
  }

  var_c80350a9c4cbb449 = sortbydistance(var_c80350a9c4cbb449, origin);
  return var_c80350a9c4cbb449[0];
}

function function_61241fa0070d0658(fortress) {
  if(!isDefined(level.var_489f1cb45676268c)) {
    level.var_489f1cb45676268c = 0;
  }

  name = "fortressUniqueName" + level.var_489f1cb45676268c;
  fortress.uniquename = name;
  namespace_287664c3b016b734::register(fortress.uniquename);
  level.var_489f1cb45676268c++;
}

function function_cc571b4d616709f5(fortress) {
  if(issubstr(tolower(fortress.script_noteworthy), "compound") && !issubstr(tolower(fortress.script_noteworthy), "notacmap")) {
    return 1;
  }

  var_734b56cd2b18dfbe = utility::callsharedfunc(#"fortress", #"hash_7dbf01364d7c67b2", fortress);

  if(var_734b56cd2b18dfbe) {
    return var_734b56cd2b18dfbe;
  }

  return 0;
}

function function_a8dca32afe1a2ca7(var_4391cb6d0c1e5c03, zone) {
  if(zone.spawned) {
    return;
  }

  zone.spawned = 1;
  zone.guardnodes = arrayrandomize(zone.guardnodes);
  var_3ee1bdead9dcfea1 = utility::array_slice(zone.guardnodes, 0, zone.agenttarget);
  var_4391cb6d0c1e5c03.var_8d0b746f2a2942e4 = arraycombine(var_4391cb6d0c1e5c03.var_8d0b746f2a2942e4, var_3ee1bdead9dcfea1);

  if(zone.guardnodes.size < zone.agenttarget) {
    println("<dev string:xb1>" + zone.origin + "<dev string:xeb>");
  }
}

function fortress_spawnagents(fortress, insideignore) {
  function_c2398b37d07b2740(fortress);
  function_61241fa0070d0658(fortress);
  var_c8a785b883026c5f = fortress.ishero || issubstr(fortress.script_noteworthy, "compound");

  if(fortress.var_fdb073af515f95a9 || var_c8a785b883026c5f || !fortress.var_9baca00f8f7d859a) {
    var_785fce9d323e44b1 = arraycombine(fortress.guardnodes, fortress.patrolpaths);
    var_785fce9d323e44b1 = arrayrandomize(var_785fce9d323e44b1);

    foreach(node in var_785fce9d323e44b1) {
      if(fortress.subarea.var_78bcabc0658b4d55.size > fortress.subarea.tuning.var_ee14ca6e8181bd86) {
        break;
      }

      if(node.script_agent_noteworthy == "agent_spawnnode_guard") {
        function_f31d7ff082c1bb0e(node, issubstr(node.script_noteworthy, "stationary"), fortress);
        continue;
      }

      fortressagent_spawnpatrol(node, fortress);
    }
  } else {
    fortress.spawnzones["high"] = arrayrandomize(fortress.spawnzones["high"]);
    fortress.spawnzones["medium"] = arrayrandomize(fortress.spawnzones["medium"]);
    fortress.spawnzones["low"] = arrayrandomize(fortress.spawnzones["low"]);
    var_4391cb6d0c1e5c03 = spawnStruct();
    var_4391cb6d0c1e5c03.var_8d0b746f2a2942e4 = [];

    foreach(zone in fortress.allzones) {
      function_a8dca32afe1a2ca7(var_4391cb6d0c1e5c03, zone);
    }

    var_6ed4079c6e33c93 = level.var_df22daa69acc2d5.var_965a551489d6fcd5[fortress.var_dad95299e4b325fd];
    var_8d0b746f2a2942e4 = arrayrandomize(var_4391cb6d0c1e5c03.var_8d0b746f2a2942e4);

    foreach(node in var_8d0b746f2a2942e4) {
      if(var_6ed4079c6e33c93 > 0 && function_b503355797d23e54(node.origin, fortress)) {
        node.script_noteworthy = "guard_riotshield";
        var_6ed4079c6e33c93--;
      }

      agent = function_f31d7ff082c1bb0e(node, issubstr(node.script_noteworthy, "stationary"), fortress);

      if(isDefined(agent)) {
        if(insideignore && function_b503355797d23e54(node.origin, fortress)) {
          function_8a04999d523cf31(agent);
        }
      }
    }
  }

  foreach(door in fortress.lockeddoors) {
    if(isDefined(door.keyname) && door.keyname != "fortress" && door.var_e582bbdce07db643) {
      if(!arraycontains(fortress.var_72a8bdabe181c6f9, door.keyname)) {
        keyspawn = utility::array_random(fortress.var_f09146bdfc65287d);

        if(isDefined(keyspawn)) {
          spawnoptions = common_item::function_bc5ff2958b71a708(keyspawn.origin, keyspawn.angles);
          spawnoptions.var_fd47e835523b473f = 1;
          scriptable = common_item::items_spawnitemfromscriptable(door.keyname, 1, spawnoptions);
          fortress.var_f09146bdfc65287d = arrayremove(fortress.var_f09146bdfc65287d, keyspawn);
          fortress.var_72a8bdabe181c6f9 = arraycombineunique(fortress.var_72a8bdabe181c6f9, [door.keyname]);
        }
      }
    }
  }

  fortress utility::ent_flag_set("spawned_agents");
}

function function_be2642b94f737075(agent, dormancyid) {
  agent.agentstruct.dormancyid = dormancyid;

  if(issubstr(agent.agent_type, "riotshield") && !agent.agentstruct.fortress.unlocked) {
    function_219125326672d385(agent);
  }
}

function fortress_agentpostdormancy(agent) {
  if(issubstr(agent.agent_type, "riotshield")) {
    agent thread function_8a2e50e624b6a234(agent);
  }
}

function function_4487a94e9ab1367(agent, killer) {
  if(isagent(agent)) {
    agentstruct = agent.agentstruct;

    if(isDefined(agentstruct.fortress)) {
      if(isPlayer(killer) && isDefined(agentstruct.fortress.contributingplayers) && !arraycontains(agentstruct.fortress.contributingplayers, killer)) {
        agentstruct.fortress.contributingplayers[agentstruct.fortress.contributingplayers.size] = killer;
      }
    }

    return;
  }

  if(isint(agent)) {
    agent_utils::function_e1d61d098684f944(agent, undefined);
    agent_utils::function_50bb14a8f7b54037(agent, "fortress_agentPostDormancy", &fortress_agentpostdormancy);
  }
}

function function_c2398b37d07b2740(fortress) {
  if(fortress.allzones.size <= 0) {
    return;
  }

  fortress.var_9baca00f8f7d859a = 1;

  foreach(zone in fortress.allzones) {
    zone.tier = function_8e0d46e398131991(zone.volume);
    zone.origin = zone.volume.origin;
  }

  foreach(guardnode in fortress.guardnodes) {
    zoneassigned = 0;

    foreach(zone in fortress.allzones) {
      if(ispointinvolume(guardnode.origin, zone.volume)) {
        guardnode.var_c939b08c1c2d5df = zone.tier;
        zone.guardnodes[zone.guardnodes.size] = guardnode;
        zoneassigned = 1;
        break;
      }
    }

    if(zoneassigned) {
      continue;
    }

    closestzone = undefined;
    closestdist = undefined;

    foreach(zone in fortress.allzones) {
      dist = distance2dsquared(guardnode.origin, zone.volume.origin);

      if(!isDefined(closestzone)) {
        closestzone = zone;
        closestdist = dist;
        continue;
      }

      if(dist < closestdist) {
        closestzone = zone;
        closestdist = dist;
      }
    }

    guardnode.var_c939b08c1c2d5df = closestzone.tier;
    closestzone.guardnodes[closestzone.guardnodes.size] = guardnode;
  }

  foreach(zone in fortress.allzones) {
    zone.volume delete();
  }

  fortress.spawnzones["high"] = arrayrandomize(fortress.spawnzones["high"]);
  fortress.spawnzones["medium"] = arrayrandomize(fortress.spawnzones["medium"]);
  fortress.spawnzones["low"] = arrayrandomize(fortress.spawnzones["low"]);

  if(isDefined(fortress.var_59142a37e7a89a2a)) {
    var_14c4a44c13b56edc = fortress.var_59142a37e7a89a2a;
  } else {
    var_14c4a44c13b56edc = level.var_df22daa69acc2d5.var_cc840119c283f99c[fortress.var_dad95299e4b325fd];
  }

  var_48a103b484390f7a = var_14c4a44c13b56edc / fortress.allzones.size;
  totaladjusted = 0;

  foreach(spawnzone in fortress.spawnzones["high"]) {
    spawnzone.agenttarget = var_48a103b484390f7a + 1;
    totaladjusted++;
  }

  foreach(spawnzone in fortress.spawnzones["low"]) {
    spawnzone.agenttarget = var_48a103b484390f7a - 1;
    totaladjusted--;
  }

  if(totaladjusted > 0) {
    foreach(spawnzone in fortress.spawnzones["medium"]) {
      if(totaladjusted > 0) {
        spawnzone.agenttarget = var_48a103b484390f7a - 0.5;
        totaladjusted -= 0.5;
        continue;
      }

      spawnzone.agenttarget = var_48a103b484390f7a;
    }
  }

  lowesthigh = undefined;
  var_40ac6f6ebd9873d4 = 0;

  foreach(spawnzone in fortress.spawnzones["high"]) {
    spawnzone.agenttarget = int(ceil(spawnzone.agenttarget));
    var_40ac6f6ebd9873d4 += spawnzone.agenttarget;

    if(!isDefined(lowesthigh) || spawnzone.agenttarget < lowesthigh) {
      lowesthigh = spawnzone.agenttarget;
    }
  }

  foreach(spawnzone in fortress.spawnzones["low"]) {
    spawnzone.agenttarget = int(floor(spawnzone.agenttarget));

    if(spawnzone.agenttarget <= 0) {
      spawnzone.agenttarget = 1;
    }

    var_40ac6f6ebd9873d4 += spawnzone.agenttarget;
  }

  highestmedium = undefined;

  foreach(spawnzone in fortress.spawnzones["medium"]) {
    potentialmedium = int(ceil(spawnzone.agenttarget));

    if(potentialmedium < lowesthigh) {
      spawnzone.agenttarget = potentialmedium;
    } else {
      spawnzone.agenttarget = int(spawnzone.agenttarget);
    }

    if(!isDefined(highestmedium) || spawnzone.agenttarget > highestmedium) {
      highestmedium = spawnzone.agenttarget;
    }

    var_40ac6f6ebd9873d4 += spawnzone.agenttarget;
  }

  if(var_40ac6f6ebd9873d4 > var_14c4a44c13b56edc) {
    foreach(spawnzone in fortress.spawnzones["high"]) {
      if(spawnzone.agenttarget - 1 > highestmedium) {
        spawnzone.agenttarget -= 1;
        var_40ac6f6ebd9873d4--;
      }

      if(var_40ac6f6ebd9873d4 <= var_14c4a44c13b56edc) {
        return;
      }
    }
  }
}

function function_8e0d46e398131991(volume) {
  if(issubstr(volume.script_noteworthy, "tier3")) {
    return 3;
  }

  if(issubstr(volume.script_noteworthy, "tier2")) {
    return 2;
  }

  if(issubstr(volume.script_noteworthy, "tier1")) {
    return 1;
  }

  return -1;
}

function function_8a04999d523cf31(agent) {
  if(!isDefined(agent)) {
    return;
  }

  if(isagent(agent)) {
    agent.ignoreall = 1;
    return;
  }

  if(isint(agent)) {
    agent_utils::function_3d1ccb7ed2f7c332(agent, "fortressAgent_setIgnoreAgentPostSpawn", &fortressagent_setignoreagentpostspawn);
  }
}

function fortressagent_setignoreagentpostspawn() {
  agent = self;
  agent.ignoreall = 1;
}

function function_f31d7ff082c1bb0e(node, isstationary, fortress) {
  node.var_e9dd8ef46fd3005b = 1;
  priority = "medium";

  if(function_c4cc2f9a17167e1b(fortress)) {
    priority = "high";
  }

  if(!isDefined(node.script_tier) && fortress.tieroverride) {
    node.script_tier = fortress.tieroverride;
  }

  if(node.var_c939b08c1c2d5df > 0) {
    node.script_tier = node.var_c939b08c1c2d5df;
  }

  if(fortress.nationalityoverride) {
    node.script_nationality_override = fortress.nationalityoverride;
  }

  groupname = ai_mp_controller::function_8d299531f8485be9(node);

  if(level.var_15fb757c9b81d8c4) {
    var_65cf73bcbbfe372 = ai_mp_controller::function_194ab657916a88db(undefined, node.origin);
    var_599d450bd1f7dd3b = ai_mp_controller::function_29dc8dd695322183(fortress, fortress.var_2edd2e78a94cd514, node.origin, var_65cf73bcbbfe372);
  }

  agent = ai_mp_controller::spawnguard(node, undefined, priority, fortress.uniquename, undefined, undefined, var_599d450bd1f7dd3b);

  if(!isDefined(agent)) {
    return;
  }

  if(level.var_8532cd02459840d2) {
    level thread debug::drawsphere(node.origin, 128, 500, (0, 1, 0));
  }

  fortress.var_cbe40b22f0067262.var_870c8b3b94ff78f6++;
  function_9d353b87a0ea9ced(agent, fortress, node);

  if(!isint(agent) && node.script_noteworthy == "guard_riotshield") {
    agent.agentstruct.fortress = fortress;
    agent thread function_8a2e50e624b6a234(agent);
  }

  return agent;
}

function fortressagent_spawnpatrol(pathstruct, fortress) {
  if(!isDefined(pathstruct.path[0])) {
    return;
  }

  if(!isDefined(pathstruct.script_poi)) {
    pathstruct.script_poi = fortress.script_poi;
  }

  nationalityoverride = fortress.nationalityoverride;

  if(!isDefined(nationalityoverride)) {
    nationalityoverride = level.var_9e5e5355ebbee37a;
  }

  if(!isDefined(pathstruct.path[0].script_nationality_override) || isDefined(pathstruct.path[0].script_nationality_override) && issubstr(pathstruct.path[0].script_nationality_override, "<nationality")) {
    pathstruct.path[0].script_nationality_override = nationalityoverride;
  }

  if(level.var_15fb757c9b81d8c4) {
    var_65cf73bcbbfe372 = ai_mp_controller::function_194ab657916a88db(undefined, pathstruct.path[0].origin);
    var_599d450bd1f7dd3b = ai_mp_controller::function_29dc8dd695322183(fortress, fortress.var_9d6446c266195ec7, pathstruct.path[0].origin, var_65cf73bcbbfe372, 1);
  }

  agents = ai_mp_controller::spawnpatrol(pathstruct, level.var_df22daa69acc2d5.var_962c97feafeead0d, level.var_df22daa69acc2d5.var_a5af60fbe5a82e8b, fortress, "medium", fortress.uniquename, undefined, undefined, var_599d450bd1f7dd3b);

  if(!isDefined(agents)) {
    return agents;
  }

  if(fortress.uniquename) {
    foreach(agent in agents) {
      function_9d353b87a0ea9ced(agent, fortress, pathstruct.path[0]);
    }
  }

  fortress.var_cbe40b22f0067262.var_870c8b3b94ff78f6 += agents.size;
}

function function_9d353b87a0ea9ced(agent, fortress, node) {
  agentstruct = spawnStruct();
  agentstruct.fortress = fortress;
  agentstruct.var_66ed919d586cec20 = &function_be2642b94f737075;
  agentstruct.ondeath = &function_4487a94e9ab1367;

  if(isint(agent)) {
    agentstruct.dormancyid = agent;
  }

  agent_utils::function_e1d61d098684f944(agent, agentstruct);

  if(isDefined(node.var_ef5c1d36f4119efa)) {
    var_ef5c1d36f4119efa = strtok(node.var_ef5c1d36f4119efa, ",");

    if(!isarray(var_ef5c1d36f4119efa)) {
      var_ef5c1d36f4119efa = [var_ef5c1d36f4119efa];
    }

    foreach(lootitem in var_ef5c1d36f4119efa) {
      if(locksandkeys::function_9bc16d6d18aa192a(lootitem)) {
        namespace_c42c14c8b3506c17::function_452f7cba22550779(agent, lootitem);
        fortress.var_72a8bdabe181c6f9 = arraycombineunique(fortress.var_72a8bdabe181c6f9, [lootitem]);
        continue;
      }

      namespace_c42c14c8b3506c17::function_452f7cba22550779(agent, lootitem);
    }
  }

  agent_utils::function_3d1ccb7ed2f7c332(agent, "fortress_agentPostDormancy", &fortress_agentpostdormancy);
}

function fortress_lockdown(fortress) {
  function_a40880395f853edc(fortress);
}

function function_a33ba50e0733f6fe(fortress) {
  fortress.script_noteworthy = tolower(fortress.script_noteworthy);

  if(!isDefined(fortress.script_poi) && poi::poi_issystemactive()) {
    fortress.script_poi = poi::poi_findpoioriginisin(fortress.origin, 1);
  } else {
    fortress.script_poi = "none";
  }

  if(utility::issharedfuncdefined(#"fortress", #"hash_4b38df225761e067")) {
    fortress = utility::callsharedfunc(#"fortress", #"hash_4b38df225761e067", fortress);
  }

  if(!isDefined(fortress.name) || issubstr(fortress.name, "main_node")) {
    fortress.name = "unnamed";
  }

  level.var_df22daa69acc2d5.var_db1aefa5b9c86d7e[fortress.script_noteworthy] = fortress;
}

function function_d9f4f0632c1968e(fortress, keynameoverride) {
  if(!isDefined(fortress.var_1b1265fd87bc3e4c)) {
    fortress.var_1b1265fd87bc3e4c = "nonMainFortress";

    if(!isDefined(level.var_df22daa69acc2d5.var_a9ebedf0eab50c7)) {
      level.var_df22daa69acc2d5.var_a9ebedf0eab50c7 = [];
    }

    level.var_df22daa69acc2d5.var_a9ebedf0eab50c7[level.var_df22daa69acc2d5.var_a9ebedf0eab50c7.size] = fortress;
  }

  function_2a92b0d526c70806(fortress, keynameoverride);
  function_3e50d47832ee4d97(fortress);
}

function function_a40880395f853edc(fortress, lockdoors, var_3855f7510eb00a94, var_ca0dc6322bae4f04, spawnagents, keynameoverride, var_82b0e6e112291fdf, var_1a2088c589064e62, spawntraps, var_338cc4d19cab0569, trackclearing) {
  level.var_df22daa69acc2d5.unusedfortresses = arrayremove(level.var_df22daa69acc2d5.unusedfortresses, fortress);

  if(!arraycontains(level.var_df22daa69acc2d5.chosenfortresses, fortress)) {
    level.var_df22daa69acc2d5.chosenfortresses[level.var_df22daa69acc2d5.chosenfortresses.size] = fortress;
  }

  fortress.isactive = 1;

  if(level.var_15fb757c9b81d8c4) {
    subname = fortress.subarea.var_fc6b0ef2b452122e ?? fortress.script_poi ?? "none";
    var_f0ded3a315367145 = fortress.var_1b1265fd87bc3e4c + "|" + fortress.areaname + "|" + subname;
    fortress.var_2edd2e78a94cd514 = "guards|" + var_f0ded3a315367145;
    fortress.var_9d6446c266195ec7 = "patrols|" + var_f0ded3a315367145;
  }

  if(!isDefined(lockdoors) || lockdoors) {
    function_39b5f3f3ab7d820b(fortress, keynameoverride, var_82b0e6e112291fdf);
  }

  function_cf5ef24f85e09a66(fortress);

  if(!br_strongholds::function_15f893a51b7d6d7c()) {
    if(!issubstr(fortress.script_noteworthy, "noTacMap") && (!isDefined(var_ca0dc6322bae4f04) || var_ca0dc6322bae4f04)) {
      function_79d9eca9e180767a(fortress);
    }

    if(!isDefined(spawnagents) || spawnagents) {
      if(isfunction(var_1a2088c589064e62)) {
        [[var_1a2088c589064e62]](fortress);
      } else {
        thread fortress_spawnagents(fortress, undefined);
      }
    }
  }

  if(level.var_83060e4064407d85 && (!isDefined(spawntraps) || spawntraps)) {
    function_b1546ff296521ffb(fortress);
    function_a9e180e55eb44b65(fortress);
    thread function_dbacfbf9f6b9e570(fortress);
  }

  if((!isDefined(trackclearing) || trackclearing) && fortress.uniquename) {
    thread fortress_trackclearing(fortress);
  }

  function_fefc18d15b49ee39(fortress, var_338cc4d19cab0569);
  thread function_c0155c35315a1021(fortress);
}

function function_276efad9cd97ee6f(fortress) {
  fortress.var_b7b3dcd72e41aa32 = 1;
  function_a40880395f853edc(fortress, 0, undefined, 1, 1, undefined, undefined, undefined, undefined, undefined, undefined);
}

function function_b11f7255b6708613(origin, lockdoors, var_3855f7510eb00a94, var_ca0dc6322bae4f04, spawnagents, keynameoverride, var_82b0e6e112291fdf, var_1a2088c589064e62) {
  fortress = function_997810f29cc3f923(origin);

  if(!isDefined(fortress) || fortress.var_71306f493bf13a77) {
    return;
  }

  function_d9f4f0632c1968e(fortress);

  if(!isDefined(lockdoors)) {
    lockdoors = 1;
  }

  if(!isDefined(var_3855f7510eb00a94)) {
    var_3855f7510eb00a94 = 1;
  }

  if(!isDefined(var_ca0dc6322bae4f04)) {
    var_ca0dc6322bae4f04 = 1;
  }

  if(!isDefined(spawnagents)) {
    spawnagents = 1;
  }

  function_a40880395f853edc(fortress, lockdoors, var_3855f7510eb00a94, var_ca0dc6322bae4f04, spawnagents, keynameoverride, var_82b0e6e112291fdf, var_1a2088c589064e62, undefined, undefined, 0);
}

function function_e71f78419c88477e(origin, poolname, lockdoors, var_3855f7510eb00a94, var_ca0dc6322bae4f04, spawnagents, keynameoverride, var_82b0e6e112291fdf, var_1a2088c589064e62) {
  fortress = function_a342bb675c7cb16e(origin, poolname);

  if(!isDefined(fortress) || fortress.var_71306f493bf13a77) {
    return;
  }

  function_d9f4f0632c1968e(fortress);

  if(!isDefined(lockdoors)) {
    lockdoors = 1;
  }

  if(!isDefined(var_3855f7510eb00a94)) {
    var_3855f7510eb00a94 = 1;
  }

  if(!isDefined(var_ca0dc6322bae4f04)) {
    var_ca0dc6322bae4f04 = 1;
  }

  if(!isDefined(spawnagents)) {
    spawnagents = 1;
  }

  function_a40880395f853edc(fortress, lockdoors, var_3855f7510eb00a94, var_ca0dc6322bae4f04, spawnagents, keynameoverride, var_82b0e6e112291fdf, var_1a2088c589064e62, undefined, undefined, 0);
}

function function_bcf3ec24f76d8ca0(fortress, keyname) {
  foreach(door in fortress.lockeddoors) {
    if(door.script_noteworthy == "lockme" || door.node.script_noteworthy == "lockMe") {
      door.keyname = keyname;
    }
  }
}

function fortress_lockdoors(fortress, var_48aa31f0038f1538, var_93853c97bda753a6 = 0) {
  foreach(door in fortress.lockeddoors) {
    if(function_c4cc2f9a17167e1b() || door.keyname != "fortress") {
      if(door.shouldlock || var_93853c97bda753a6) {
        locksandkeys::function_52e797fa8b9c3016(door);
      }

      door.fortress = fortress;

      if(isDefined(var_48aa31f0038f1538)) {
        door.var_de79f5d2971427a8 = var_48aa31f0038f1538;
        continue;
      }

      if(!isDefined(door.var_de79f5d2971427a8)) {
        door.var_de79f5d2971427a8 = &function_af2a187f419e7b2f;
      }
    }
  }

  foreach(door in fortress.var_c6ae840b3c497571) {
    locksandkeys::function_52e797fa8b9c3016(door);
    door.fortress = fortress;
  }
}

function function_e4c2e0626ef7819a(fortress) {
  foreach(door in fortress.lockeddoors) {
    locksandkeys::function_b26544f8905e3a11(door);
  }
}

function function_39b5f3f3ab7d820b(fortress, keyname, var_82b0e6e112291fdf, var_93853c97bda753a6 = 0) {
  if(isDefined(keyname)) {
    function_bcf3ec24f76d8ca0(fortress, keyname);
  }

  fortress_lockdoors(fortress, var_82b0e6e112291fdf, var_93853c97bda753a6);
}

function function_216b657de5c2cf33(var_48aa31f0038f1538) {
  if(!level.var_dae6f5205e9624f7) {
    return;
  }

  fortress = self;

  foreach(door in fortress.lockeddoors_interior) {
    locksandkeys::function_52e797fa8b9c3016(door);
    door.fortress = fortress;

    if(isDefined(var_48aa31f0038f1538)) {
      door.var_de79f5d2971427a8 = var_48aa31f0038f1538;
      continue;
    }

    door.var_de79f5d2971427a8 = &function_cbb62c6f3589edf;
  }
}

function function_79d9eca9e180767a(fortress, teamplayers) {
  if(level.br_strongholds) {
    if(level.var_d3a332406b780208 && isDefined(level.var_df22daa69acc2d5.var_2605c4a80c1ae66) && arraycontains(level.var_df22daa69acc2d5.var_2605c4a80c1ae66, fortress)) {
      var_aebd0acd31690008 = "ui_map_icon_loot_cache";
      fortress.var_3fe94b69c43ce3d5 = objidpoolmanager::requestobjectiveid(99);
      objidpoolmanager::objective_add_objective(fortress.var_3fe94b69c43ce3d5, "active", fortress.origin + (0, -350, 0), var_aebd0acd31690008);
      objidpoolmanager::update_objective_setbackground(fortress.var_3fe94b69c43ce3d5, 8);
      objidpoolmanager::function_c34959a44b376957(fortress.var_3fe94b69c43ce3d5, 14);
      objidpoolmanager::function_586b631e7bbb592a(fortress.var_3fe94b69c43ce3d5, 1);
      objidpoolmanager::objective_showdistance(fortress.var_3fe94b69c43ce3d5, 1);
      objective_setlabel(fortress.var_3fe94b69c43ce3d5, &"mp_br_ingame/abandonedcache");

      if(getdvarint(@ "bruselegacyiconcolors", 1) == 0) {
        objective_settint(fortress.var_3fe94b69c43ce3d5, 114, 226, 112, 1);
      }

      return;
    }

    fortress br_contract_manager::createquestobjicon(fortress.var_cdddf79dec017a2e, "active", fortress.origin + (0, -350, 0));
    objidpoolmanager::update_objective_setbackground(fortress.objectiveiconid, 1);
    objidpoolmanager::function_586b631e7bbb592a(fortress.objectiveiconid, 1);
    objidpoolmanager::objective_showdistance(fortress.objectiveiconid, 1);

    if(fortress.isblacksite && isDefined(teamplayers)) {
      objidpoolmanager::function_47538e88c008b84b(fortress.objectiveiconid);
      objidpoolmanager::function_8aca17b6b24b886e(fortress.objectiveiconid, 18);
      objective_setlabel(fortress.objectiveiconid, &"mp_br_ingame/black_site");
    } else {
      objidpoolmanager::function_261f4cc9892df3d3(fortress.objectiveiconid);
      objidpoolmanager::function_8aca17b6b24b886e(fortress.objectiveiconid, 17);
      objective_setlabel(fortress.objectiveiconid, &"mp_br_ingame/fortress");
    }

    if(getdvarint(@ "bruselegacyiconcolors", 1) == 0) {
      objective_settint(fortress.objectiveiconid, 114, 226, 112, 1);
    }

    thread function_739073660e3ae00a(fortress);
    return;
  }

  offset = (0, 0, 0);
  scriptable = undefined;
  tacorigin = fortress.origin;

  if(isDefined(fortress.var_5f15528aa0b89a)) {
    tacorigin = fortress.var_5f15528aa0b89a.origin;
  }

  if(!isDefined(fortress.script_noteworthy) || !issubstr(tolower(fortress.script_noteworthy), "notacmap")) {
    if(function_c4cc2f9a17167e1b(fortress)) {
      if(isDefined(fortress.name) && fortress.name != "unnamed") {
        scriptable = spawnscriptable("fortress_hero_tacmap_location_" + fortress.name, tacorigin + offset);

        if(fortress.var_b7b3dcd72e41aa32) {
          scriptable setscriptablepartstate("fortress_hero_tacmap_location", "disabled");
        } else if(fortress.var_dad95299e4b325fd == "hero_epic") {
          scriptable setscriptablepartstate("fortress_hero_tacmap_location", "epic");
        }
      } else {
        scriptable = spawnscriptable("fortress_tacmap_location_scriptable", tacorigin + offset);
      }
    } else if(issubstr(fortress.script_noteworthy, "medical")) {
      switch (fortress.var_dad95299e4b325fd) {
        case #"hash_4bf33d595d8f4894":
          scriptable = spawnscriptable("fortress_tacmap_location_scriptable_medical", tacorigin + offset);
          break;
        case #"hash_c71b112fe04823d6":
          scriptable = spawnscriptable("fortress_tacmap_location_scriptable_medical", tacorigin + offset);
          break;
        case #"hash_5971965ed985a26c":
          scriptable = spawnscriptable("fortress_tacmap_location_scriptable_medical", tacorigin + offset);
          break;
        default:
          scriptable = spawnscriptable("fortress_tacmap_location_scriptable", tacorigin + offset);
          break;
      }
    } else if(issubstr(fortress.script_noteworthy, "compound")) {
      scriptable = spawnscriptable("fortress_tacmap_location_scriptable_compound", tacorigin + offset);
    } else if(issubstr(fortress.script_noteworthy, "police")) {
      switch (fortress.var_dad95299e4b325fd) {
        case #"hash_4bf33d595d8f4894":
          scriptable = spawnscriptable("fortress_tacmap_location_scriptable_police", tacorigin + offset);
          break;
        case #"hash_c71b112fe04823d6":
          scriptable = spawnscriptable("fortress_tacmap_location_scriptable_police", tacorigin + offset);
          break;
        case #"hash_5971965ed985a26c":
          scriptable = spawnscriptable("fortress_tacmap_location_scriptable_police", tacorigin + offset);
          break;
        default:
          scriptable = spawnscriptable("fortress_tacmap_location_scriptable", tacorigin + offset);
          break;
      }
    } else if(issubstr(fortress.script_noteworthy, "firestation")) {
      switch (fortress.var_dad95299e4b325fd) {
        case #"hash_4bf33d595d8f4894":
          scriptable = spawnscriptable("fortress_tacmap_location_scriptable_firestation", tacorigin + offset);
          break;
        case #"hash_c71b112fe04823d6":
          scriptable = spawnscriptable("fortress_tacmap_location_scriptable_firestation", tacorigin + offset);
          break;
        case #"hash_5971965ed985a26c":
          scriptable = spawnscriptable("fortress_tacmap_location_scriptable_firestation", tacorigin + offset);
          break;
        default:
          scriptable = spawnscriptable("fortress_tacmap_location_scriptable", tacorigin + offset);
          break;
      }
    } else if(issubstr(fortress.script_noteworthy, "mamistory")) {
      scriptable = spawnscriptable("fortress_tacmap_location_scriptable_mamistory", tacorigin + offset);
    } else if(issubstr(fortress.script_noteworthy, "cluster")) {} else {
      scriptable = spawnscriptable("fortress_tacmap_location_scriptable", tacorigin + offset);
    }
  }

  if(scriptable && fortress.var_9868c7cc5ff35d7f.size) {
    if(level.gamemodebundle.var_fb64d8e570987612) {
      scriptable.var_42ad2e0f6b95770c = arraycombineunique(scriptable.var_42ad2e0f6b95770c ?? [], fortress.var_9868c7cc5ff35d7f);
    }
  }

  fortress.var_aaf8cd4623b96e6b = scriptable;
}

function function_d5d56b78a89307f4(fortress) {
  fortress.var_aaf8cd4623b96e6b setscriptablepartstate("fortress_tacmap_location_scriptable", "hidden");
}

function function_d744396943e61a4d() {
  fortress = self;
  fortress br_contract_manager::deletequestobjicon();

  if(isDefined(fortress.var_c4d00148c2fde9ec)) {
    objidpoolmanager::function_47538e88c008b84b(fortress.var_c4d00148c2fde9ec);
    objidpoolmanager::returnobjectiveid(fortress.var_c4d00148c2fde9ec);
  }
}

function function_739073660e3ae00a(fortress) {
  function_6afabfde369e039c(fortress, 0);
  var_9060a615f7c95162 = getdvarint(@ "hash_5633ae4f34076c54", 0);

  if(fortress.var_dad95299e4b325fd == "large" && var_9060a615f7c95162) {
    flags::gameflagwait("br_ready_to_jump");
    br_contract_manager::showquestobjicontoall(fortress.objectiveiconid);
  }
}

function function_6afabfde369e039c(fortress, active) {
  if(isDefined(fortress.task) && isDefined(fortress.task.holdpoint) && fortress.task.holdpoint.tempdisabled) {
    objidpoolmanager::update_objective_icon(fortress.objectiveiconid, fortress.var_cdddf79dec017a2e);
    return;
  }

  if(active) {
    objidpoolmanager::update_objective_icon(fortress.objectiveiconid, fortress.var_700aac3a76dcef08);
    return;
  }

  objidpoolmanager::update_objective_icon(fortress.objectiveiconid, fortress.var_cdddf79dec017a2e);
  objidpoolmanager::function_261f4cc9892df3d3(fortress.objectiveiconid);

  if(isDefined(fortress.var_c4d00148c2fde9ec)) {
    objidpoolmanager::function_47538e88c008b84b(fortress.var_c4d00148c2fde9ec);
  }
}

function function_5b84b41b9159ad3f(fortress) {
  objidpoolmanager::update_objective_icon(fortress.objectiveiconid, fortress.var_5e3abf6f08b50be3);
}

function function_5c4950ffd6422e84(fortress, captured, player) {
  if(captured) {
    if(level.var_4a5de2a2eae8e2b0 && isDefined(fortress.var_c4d00148c2fde9ec)) {
      objidpoolmanager::function_47538e88c008b84b(fortress.var_c4d00148c2fde9ec);
      objidpoolmanager::function_261f4cc9892df3d3(fortress.objectiveiconid);

      foreach(teammember in teams::getteamdata(player.team, "players")) {
        objidpoolmanager::objective_playermask_addshowplayer(fortress.var_c4d00148c2fde9ec, teammember);
        objidpoolmanager::objective_playermask_hidefrom(fortress.objectiveiconid, teammember);
      }
    } else {
      fortress.var_c4d00148c2fde9ec = objidpoolmanager::requestobjectiveid(1);

      if(fortress.var_c4d00148c2fde9ec == -1) {
        assert(fortress.var_c4d00148c2fde9ec != -1, "<dev string:x11c>");
        return;
      }

      objidpoolmanager::objective_add_objective(fortress.var_c4d00148c2fde9ec, "active", fortress.origin + (0, -350, 0), fortress.var_174c0b26e92d1d58);
      objidpoolmanager::function_586b631e7bbb592a(fortress.var_c4d00148c2fde9ec, 1);
      objidpoolmanager::objective_showdistance(fortress.var_c4d00148c2fde9ec, 1);
      objidpoolmanager::function_47538e88c008b84b(fortress.var_c4d00148c2fde9ec);
      objidpoolmanager::update_objective_icon(fortress.objectiveiconid, fortress.var_5e3abf6f08b50be3);
      objidpoolmanager::function_261f4cc9892df3d3(fortress.objectiveiconid);

      foreach(teammember in teams::getteamdata(player.team, "players")) {
        objidpoolmanager::objective_playermask_addshowplayer(fortress.var_c4d00148c2fde9ec, teammember);
        objidpoolmanager::objective_playermask_hidefrom(fortress.objectiveiconid, teammember);
      }
    }

    return;
  }

  function_5b84b41b9159ad3f(fortress);
}

function function_e3a02b21079aef7b(fortress, player) {
  objidpoolmanager::objective_playermask_hidefrom(fortress.objectiveiconid, player);
  objidpoolmanager::objective_playermask_addshowplayer(fortress.var_c4d00148c2fde9ec, player);
}

function function_c723a1684d8f42e(fortress, player) {
  if(!isDefined(fortress)) {
    return;
  }

  if(isDefined(fortress.var_c4d00148c2fde9ec)) {
    objidpoolmanager::objective_playermask_hidefrom(fortress.var_c4d00148c2fde9ec, player);
  }

  if(isDefined(fortress.objectiveiconid)) {
    objidpoolmanager::objective_playermask_addshowplayer(fortress.objectiveiconid, player);
  }
}

function function_17a15917ce6217a(fortress, player) {
  objidpoolmanager::objective_playermask_hidefrom(fortress.var_c4d00148c2fde9ec, player);
  objidpoolmanager::objective_playermask_hidefrom(fortress.objectiveiconid, player);
}

function function_cf5ef24f85e09a66(fortress) {
  foreach(node in fortress.props) {
    if(isDefined(node.script_noteworthy) && node.script_noteworthy != "<custom") {
      scriptable = spawnscriptable(level.var_1395680c28bfd693, node.origin, node.angles);

      if(scriptable getscriptableparthasstate("scriptable_prop", node.script_noteworthy)) {
        scriptable setscriptablepartstate("scriptable_prop", node.script_noteworthy);
      }
    }
  }

  if(isDefined(fortress.propflags)) {
    foreach(node in fortress.propflags) {
      scriptable = spawnscriptable("fortress_scriptable_flags", node.origin, node.angles);
      scriptable setscriptablepartstate("scriptable_flag", node.script_noteworthy);
    }
  }
}

function function_77dda672e0ff3625() {
  return false;
}

function function_ba6fd9c61c79fe85(agent, fortress, origin) {
  agent.goalradius = 10;
  agent setgoalpos(getclosestpointonnavmesh(origin + (10000, 0, 0)));
  waitframe();

  if(isDefined(fortress.inside_goalvolume)) {
    if(ispointinvolume(origin, fortress.inside_goalvolume)) {
      agent setgoalvolume(fortress.inside_goalvolume);
    }

    return;
  }

  if(isDefined(fortress.outside_goalvolume)) {
    if(ispointinvolume(origin, fortress.outside_goalvolume)) {
      agent setgoalvolume(fortress.outside_goalvolume);
    }
  }
}

function function_af2a187f419e7b2f(door, player) {
  if(isDefined(door.fortress) && !door.fortress.unlocked) {
    door.fortress.unlocked = 1;
    callback::callback(#"hash_5fa234691d1496fa", {
      #player: player, #door: door
    });

    if(isDefined(door.var_1e332e7db94be59b)) {
      self thread[[door.var_1e332e7db94be59b]](player);
    }

    wait randomfloatrange(5, 9);
    level thread function_54731d740af47e29(door.fortress);
  }
}

function function_cbb62c6f3589edf(door, player) {
  if(isDefined(door.fortress) && !door.fortress.unlocked) {
    door.fortress.unlocked = 1;
  }
}

function function_f96df72675d7e8c6(origin) {
  return isDefined(function_386da8b7d1afe346(origin));
}

function function_aa6a893e932e7e72(origin) {
  if(!isDefined(level.var_8ea6e2a4c9dc0cf6)) {
    return;
  }

  if(!isvector(origin)) {
    return;
  }

  tempvolumes = sortbydistance(level.var_8ea6e2a4c9dc0cf6, origin);
  var_4ed5c669580fd7a = undefined;
  var_d1a65e0faa108d2c = 3;
  var_264ac7761daaa74a = 0;

  foreach(volume in tempvolumes) {
    if(var_4ed5c669580fd7a) {
      var_264ac7761daaa74a++;
    }

    if(ispointinvolume(origin, volume)) {
      if(volume.targetname) {
        linkednode = utility::getStruct(volume.targetname, "target");

        if(!var_4ed5c669580fd7a && issubstr(linkednode.script_noteworthy, "cluster")) {
          var_4ed5c669580fd7a = volume;
        } else {
          return volume;
        }
      } else {
        return volume;
      }
    }

    if(var_4ed5c669580fd7a && var_264ac7761daaa74a >= var_d1a65e0faa108d2c) {
      return var_4ed5c669580fd7a;
    }
  }
}

function function_d2fd34fa19849398() {
  foreach(volume in level.var_8ea6e2a4c9dc0cf6) {
    if(!isDefined(volume.targetname)) {
      continue;
    }

    linkednode = utility::getStruct(volume.targetname, "target");

    if(linkednode.script_noteworthy) {
      if(issubstr(linkednode.script_noteworthy, "|compound") || issubstr(linkednode.script_noteworthy, "compound|") || issubstr(linkednode.script_noteworthy, "|checkpoint") || issubstr(linkednode.script_noteworthy, "checkpoint|") || issubstr(linkednode.script_noteworthy, "|outside") || issubstr(linkednode.script_noteworthy, "outside|") || issubstr(linkednode.script_noteworthy, "hunttower")) {
        volume.var_feaf3a15592bdcb2 = 1;
      }
    }
  }
}

function function_a38917c33bb50ae3(origin, var_ac8ce162f4b38f08 = 3) {
  tempvolumes = sortbydistance(level.var_8ea6e2a4c9dc0cf6, origin);

  foreach(index, volume in tempvolumes) {
    if(!isDefined(volume.targetname)) {
      if(ispointinvolume(origin, volume)) {
        return true;
      }

      continue;
    }

    if(volume.var_feaf3a15592bdcb2) {
      continue;
    }

    if(index >= var_ac8ce162f4b38f08) {
      return false;
    }

    if(ispointinvolume(origin, volume)) {
      return true;
    }
  }

  return false;
}

function function_5428359c3c1916ac(origin) {
  if(isDefined(level.lockedvolumes) && level.lockedvolumes.size > 0) {
    foreach(volume in level.lockedvolumes) {
      if(!isDefined(volume)) {
        continue;
      }

      if(ispointinvolume(origin, volume)) {
        return true;
      }
    }
  }

  return false;
}

function function_fd527fe79c5d43e8(origin, ignoreheight) {
  if(isDefined(level.var_df22daa69acc2d5)) {
    foreach(fortress in level.var_df22daa69acc2d5.chosenfortresses) {
      foreach(volume in fortress.var_9868c7cc5ff35d7f) {
        if(game_utility::getgametype() == "aladdin" && !isDefined(volume)) {
          continue;
        }

        if(ignoreheight) {
          var_fd59b1097c9c1d9f = (origin[0], origin[1], volume.origin[2]);

          if(ispointinvolume(var_fd59b1097c9c1d9f, volume)) {
            return true;
          }

          continue;
        }

        if(ispointinvolume(origin, volume)) {
          return true;
        }
      }
    }
  }

  return false;
}

function function_f45832ffece5dbb(origin) {
  if(isDefined(level.var_13f258417276805a) && level.var_13f258417276805a.size > 0) {
    foreach(volume in level.var_13f258417276805a) {
      if(ispointinvolume(origin, volume)) {
        return true;
      }
    }
  }

  return false;
}

function function_386da8b7d1afe346(origin) {
  if(!(isDefined(level.var_df22daa69acc2d5) && isDefined(level.var_df22daa69acc2d5.chosenfortresses))) {
    return;
  }

  foreach(fortress in level.var_df22daa69acc2d5.chosenfortresses) {
    if(function_b503355797d23e54(origin, fortress)) {
      return fortress;
    }
  }
}

function function_b503355797d23e54(origin, fortress) {
  if(!(isDefined(fortress) && isDefined(fortress.var_9868c7cc5ff35d7f)) || fortress.var_9868c7cc5ff35d7f.size == 0) {
    return false;
  }

  if(!isDefined(fortress.var_9868c7cc5ff35d7f) || fortress.var_9868c7cc5ff35d7f.size == 0) {
    return false;
  }

  foreach(volume in fortress.var_9868c7cc5ff35d7f) {
    if(isDefined(volume) && ispointinvolume(origin, volume)) {
      return true;
    }
  }

  return false;
}

function function_227fd362aaa3252c() {
  if(!fortress_issystemactive()) {
    return;
  }

  return level.var_df22daa69acc2d5.chosenfortresses;
}

function function_772c336fece80a53(name) {
  if(!fortress_issystemactive()) {
    return;
  }

  foreach(fortress in level.var_df22daa69acc2d5.chosenfortresses) {
    if(name == fortress.script_noteworthy) {
      return fortress;
    }
  }
}

function function_44762f8a5f59d806() {
  return utility::array_random(function_227fd362aaa3252c());
}

function fortress_issystemactive() {
  return isDefined(level.var_df22daa69acc2d5);
}

function function_1d4c7c521dd6fe83(fortress) {
  return !fortress.unlocked && !isDefined(fortress.ishero) && !isDefined(fortress.var_36b98792086e5abc);
}

function function_b1546ff296521ffb(fortress) {
  tripwires = getentitylessscriptablearray("scriptable_dmz_tripwire", #classname);
  tripwires = arrayrandomize(tripwires);

  foreach(tripwire in tripwires) {
    if(!isDefined(tripwire.target)) {
      continue;
    }

    var_16ba410437a14cd3 = tripwire.origin + anglesToForward(tripwire.angles) * 45;

    if(function_b503355797d23e54(var_16ba410437a14cd3, fortress)) {
      if(!isDefined(fortress.tripwires)) {
        fortress.tripwires = [];
      }

      fortress.tripwires[fortress.tripwires.size] = tripwire;
      tripwire.var_6a2da4ae9aeed5fd = 1;
    }
  }
}

function function_a9e180e55eb44b65(fortress) {
  if(!isDefined(fortress.tripwires)) {
    return;
  }

  mintraps = 0;
  maxtraps = 0;

  if(isDefined(fortress.var_455a44201e409a8b)) {
    mintraps = fortress.var_455a44201e409a8b - 1;
    maxtraps = fortress.var_455a44201e409a8b;
  } else {
    switch (fortress.var_dad95299e4b325fd) {
      case #"hash_5971965ed985a26c":
        mintraps = 1;
        maxtraps = 2;
        break;
      case #"hash_c71b112fe04823d6":
        mintraps = 2;
        maxtraps = 3;
        break;
      case #"hash_4bf33d595d8f4894":
        mintraps = 2;
        maxtraps = 4;
        break;
      case #"hash_b0cb9e547c45dab9":
        mintraps = 3;
        maxtraps = 6;
        break;
      case #"hash_d243059de5613193":
        mintraps = 6;
        maxtraps = 8;
        break;
      case #"hash_102d658881a66d2a":
        mintraps = 0;
        maxtraps = 1;
        break;
    }
  }

  var_9d319f61ff9900ba = randomintrange(mintraps, maxtraps);
  fortress.tripwires = arrayrandomize(fortress.tripwires);

  foreach(index, tripwire in fortress.tripwires) {
    if(index < var_9d319f61ff9900ba) {
      if(isDefined(level.var_c0402a9389a09e35)) {
        [[level.var_c0402a9389a09e35]](tripwire);
      }

      continue;
    }

    if(isDefined(level.var_4e09347566c3e902)) {
      [[level.var_4e09347566c3e902]](tripwire);
    }
  }
}

function function_dbacfbf9f6b9e570(fortress) {
  if(!isDefined(level.firetraps)) {
    return;
  }

  var_4e750a5f7f526e0f = 0;

  foreach(barrel in fortress.firebarrels) {
    if(var_4e750a5f7f526e0f >= 5) {
      break;
    }

    if(!isDefined(level.firetraps.traps["fireBarrel"].spawnfunction)) {
      break;
    }

    var_bef5fedfe96bb3e9 = [[level.firetraps.traps["fireBarrel"].spawnfunction]](barrel);

    if(isDefined(var_bef5fedfe96bb3e9)) {
      var_bef5fedfe96bb3e9.fortress = fortress;
      var_4e750a5f7f526e0f++;
    }
  }

  foreach(gaspuddle in fortress.gaspuddles) {
    if(!isDefined(level.firetraps.traps["fireBarrel"].spawnfunction)) {
      break;
    }

    var_44bb493ea0b0d014 = [[level.firetraps.traps["gasPuddle"].spawnfunction]](gaspuddle);

    if(isDefined(var_44bb493ea0b0d014)) {
      var_44bb493ea0b0d014.fortress = fortress;
    }
  }
}

function fortress_trackclearing(fortress) {
  level endon(#"game_ended");
  fortress.contributingplayers = [];
  fortress utility::ent_flag_wait("spawned_agents");
  fortress.cleared = 0;

  while(!fortress.cleared) {
    fortress.var_852cf2e2a116519 = function_7c7f41d3fd5028a5(fortress.uniquename);

    if(fortress.var_852cf2e2a116519 == 0) {
      fortress.cleared = 1;
    }

    wait 1;
  }
}

function function_fefc18d15b49ee39(fortress, var_338cc4d19cab0569) {
  foreach(volume in fortress.var_9868c7cc5ff35d7f) {
    level.lockedvolumes[level.lockedvolumes.size] = volume;
  }

  if(var_338cc4d19cab0569) {
    foreach(volume in fortress.var_9868c7cc5ff35d7f) {
      level.var_13f258417276805a[level.var_13f258417276805a.size] = volume;
    }
  }
}

function function_c75d278f58491fe6() {
  var_ae472884afadc17a = getdvarint(@ "hash_f2a7d1ed476ed0e1", 4);
  arraykeys = getarraykeys(level.var_df22daa69acc2d5.var_db1aefa5b9c86d7e);
  arraykeys = arrayrandomize(arraykeys);

  foreach(key in arraykeys) {
    if(level.var_df22daa69acc2d5.var_db1aefa5b9c86d7e[key].name != "unnamed") {
      level.var_df22daa69acc2d5.var_db1aefa5b9c86d7e[key].var_dad95299e4b325fd = "hero_epic";
      var_ae472884afadc17a--;
    }

    if(var_ae472884afadc17a <= 0) {
      break;
    }
  }

  foreach(var_9ab17f0e9feabe69 in level.var_df22daa69acc2d5.var_db1aefa5b9c86d7e) {
    if(var_9ab17f0e9feabe69.isactive) {
      continue;
    }

    if(var_9ab17f0e9feabe69.name == "unnamed") {
      continue;
    }

    if(!level.var_9f2170873bfef08d) {
      ispoiactive = utility::callsharedfunc(#"poi", #"isactive", var_9ab17f0e9feabe69.origin, var_9ab17f0e9feabe69.script_poi);

      if(!ispoiactive) {
        continue;
      }
    }

    function_d9f4f0632c1968e(var_9ab17f0e9feabe69);

    if(!level.var_9f2170873bfef08d) {
      if(isDefined(var_9ab17f0e9feabe69.poiname) && isDefined(var_9ab17f0e9feabe69.subarea.var_fc6b0ef2b452122e) && isDefined(level.poi[var_9ab17f0e9feabe69.poiname]["subAreas"][var_9ab17f0e9feabe69.subarea.var_fc6b0ef2b452122e].tuning)) {
        var_9ab17f0e9feabe69.tieroverride = level.poi[var_9ab17f0e9feabe69.poiname]["subAreas"][var_9ab17f0e9feabe69.subarea.var_fc6b0ef2b452122e].tuning.var_81e486e1b0e9d93a;
      }
    }

    if(getdvarint(@ "hash_90f8afdf2703a2ff", 0) > 0) {
      level.var_df22daa69acc2d5.chosenfortresses = level.var_df22daa69acc2d5.var_db1aefa5b9c86d7e;
    }

    if(!arraycontains(level.var_df22daa69acc2d5.chosenfortresses, var_9ab17f0e9feabe69)) {
      var_9ab17f0e9feabe69.var_dad95299e4b325fd = "hero_disabled";
      level thread function_276efad9cd97ee6f(var_9ab17f0e9feabe69);
      continue;
    }

    level thread function_a40880395f853edc(var_9ab17f0e9feabe69, 1, 1, 1, 1, undefined, undefined, undefined, 1, 0, 1);

    if(var_9ab17f0e9feabe69.var_dad95299e4b325fd == "hero_epic") {
      function_6463efa3fcc13599(var_9ab17f0e9feabe69.origin);
    }
  }
}

function function_c4cc2f9a17167e1b(fortress) {
  return fortress.ishero || fortress.var_36b98792086e5abc;
}

function function_bc6ca17f884fb790(fortress) {
  var_b159abc2383274f1 = 0;

  if(issubstr(fortress.script_noteworthy, "police")) {
    var_b159abc2383274f1 = 1;
  }

  return var_b159abc2383274f1;
}

function function_8a52ff7b928bd67b() {
  while(!flags::gameflagexists("prematch_done") || flags::gameflagexists("prematch_done") && !flags::gameflag("prematch_done")) {
    waitframe();
  }

  var_7ddcb55e9c189cff = [];

  foreach(var_3c06eb6b9cc4cbe0 in level.var_df22daa69acc2d5.unusedfortresses) {
    closestvolume = function_47c86977a18df38b(level.var_8ea6e2a4c9dc0cf6, var_3c06eb6b9cc4cbe0.origin);

    if(distance2dsquared(closestvolume.origin, var_3c06eb6b9cc4cbe0.origin) > 2359296) {
      println("<dev string:x142>" + var_3c06eb6b9cc4cbe0.origin);
      continue;
    }

    volumes = [closestvolume];

    if(isDefined(closestvolume.targetname)) {
      volumes = getEntArray(closestvolume.targetname, #targetname);
    }

    var_7ddcb55e9c189cff = arraycombine(var_7ddcb55e9c189cff, volumes);
  }

  utility::array_delete(var_7ddcb55e9c189cff);
}

function function_249e166848acc7a2(fortress) {
  if(getdvarint(@ "hash_a13f3213c557f5fd", 1) == 0) {
    return;
  }

  foreach(volume in fortress.var_9868c7cc5ff35d7f) {
    volume.name = fortress.name;
    volume.script_poi = fortress.script_poi;
    level thread function_836b5dc2da6a5037(volume, fortress);
  }
}

function function_836b5dc2da6a5037(volume, fortress) {
  volume.var_92d07dbcc2b0b73e = [];
  volume.playersplashlist = [];

  while(true) {
    wait 1;

    if(!isDefined(volume.script_poi)) {
      playerstocheck = level.players;
    } else {
      playerstocheck = level.poi[volume.script_poi]["players"];
    }

    if(!isDefined(playerstocheck) || playerstocheck.size == 0) {
      continue;
    }

    foreach(player in playerstocheck) {
      if(!isDefined(player.origin)) {
        continue;
      }

      if(distance2dsquared(volume.origin, player.origin) < 25000000) {
        playerid = player getentitynumber();

        if(ispointinvolume(player.origin, volume)) {
          if(isDefined(volume.onplayerenter) && !isDefined(volume.var_92d07dbcc2b0b73e[playerid])) {
            volume thread[[volume.onplayerenter]](player);
          }

          if(function_aaff6d83d6c91f4(playerid, volume)) {
            player thread function_25d02ce5088e5a64(player, fortress.splashname);
          }

          continue;
        }

        if(isDefined(volume.onplayerexit) && isDefined(volume.var_92d07dbcc2b0b73e[playerid])) {
          volume thread[[volume.onplayerexit]](player);
        }

        volume.var_92d07dbcc2b0b73e[playerid] = undefined;
      }
    }
  }
}

function function_aaff6d83d6c91f4(playerid, volume) {
  time = gettime();

  if(volume.var_92d07dbcc2b0b73e[playerid]) {
    volume.playersplashlist[playerid] = time;
    return 0;
  } else {
    volume.var_92d07dbcc2b0b73e[playerid] = 1;
  }

  var_a05e2f2ef2d50ed2 = 45000;

  if(isDefined(volume.playersplashlist[playerid])) {
    if(volume.playersplashlist[playerid] + var_a05e2f2ef2d50ed2 < time) {
      volume.playersplashlist[playerid] = time;
      return 1;
    }

    return 0;
  }

  volume.playersplashlist[playerid] = time;
  return 1;
}

function function_25d02ce5088e5a64(player, splashname) {
  if(!(isDefined(player) && isDefined(splashname))) {
    return;
  }

  playerarray = [player];
  player thread utility::callsharedfunc(#"splash", #"hash_1cdff8916d495428", splashname, playerarray);
  thread utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_cc03a2e418cbf0bf", playerarray);
}

function function_834f23887347e96c() {
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7 = [];
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"] = [];
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"] = [];
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"] = [];
  level.var_df22daa69acc2d5.var_6a6bb07203e05edf = [];
  level.var_df22daa69acc2d5.var_6a6bb07203e05edf["valuables"] = 60;
  level.var_df22daa69acc2d5.var_6a6bb07203e05edf["rare"] = 35;
  level.var_df22daa69acc2d5.var_6a6bb07203e05edf["epic"] = 5;
  level.var_df22daa69acc2d5.var_b3c91b5ad9433b7d = [];
  level.var_df22daa69acc2d5.var_b3c91b5ad9433b7d["valuables"] = "consumable";
  level.var_df22daa69acc2d5.var_b3c91b5ad9433b7d["rare"] = "weapon";
  level.var_df22daa69acc2d5.var_b3c91b5ad9433b7d["epic"] = "weapon";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"].size] = "brloot_plunder_cash_epic_1";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"].size] = "brloot_plunder_cash_epic_2";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"].size] = "brloot_plunder_cash_legendary_1";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"].size] = "brloot_plate_carrier_3";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"].size] = "brloot_killstreak_clusterstrike";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"].size] = "brloot_killstreak_precision_airstrike";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"].size] = "brloot_killstreak_uav";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["valuables"].size] = "brloot_valuable_goldbar";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"].size] = "brloot_weapon_br_msecho_epic";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"].size] = "brloot_weapon_la_rpapa7_epic";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"].size] = "brloot_weapon_dm_pgolf1_epic";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"].size] = "brloot_weapon_dm_la700_epic";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"].size] = "brloot_weapon_br_soscar14_epic";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"].size] = "brloot_weapon_sh_charlie725_epic";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"].size] = "brloot_weapon_sh_mviktor_epic";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"].size] = "brloot_weapon_pi_golf17_epic";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"].size] = "brloot_weapon_lm_ahotel_epic";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"].size] = "brloot_weapon_lm_kilo21_epic";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"].size] = "brloot_weapon_ar_mike4_epic";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"].size] = "brloot_weapon_ar_kilo53_epic";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["rare"].size] = "brloot_weapon_sm_papa90_epic";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"].size] = "brloot_weapon_ar_golf3_lege";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"].size] = "brloot_weapon_br_msecho_lege";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"].size] = "brloot_weapon_dm_mike14_lege";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"].size] = "brloot_weapon_dm_sa700_lege";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"].size] = "brloot_weapon_dm_scromeo_lege";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"].size] = "brloot_weapon_sh_mbravo_lege";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"].size] = "brloot_weapon_pi_decho_lege";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"].size] = "brloot_weapon_lm_foxtrot_lege";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"].size] = "brloot_weapon_lm_rkilo_lege";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"].size] = "brloot_weapon_ar_kilo53_lege";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"].size] = "brloot_weapon_ar_augolf_epic";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"].size] = "brloot_weapon_ar_akilo_lege";
  level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"][level.var_df22daa69acc2d5.var_e7f5e44895b34df7["epic"].size] = "brloot_weapon_sm_victor_lege";
}

function function_459a5e99cca4ad92() {
  totaltickets = 0;

  foreach(categorytickets in level.var_df22daa69acc2d5.var_6a6bb07203e05edf) {
    totaltickets += categorytickets;
  }

  roll = randomint(totaltickets);
  var_7468dae6c2b387f9 = 0;
  var_222c040335b4137f = undefined;

  foreach(category, categorytickets in level.var_df22daa69acc2d5.var_6a6bb07203e05edf) {
    var_7468dae6c2b387f9 += categorytickets;

    if(roll <= var_7468dae6c2b387f9) {
      var_222c040335b4137f = category;
      break;
    }
  }

  if(!isDefined(var_222c040335b4137f)) {
    return [undefined, undefined];
  }

  item = utility::array_random(level.var_df22daa69acc2d5.var_e7f5e44895b34df7[var_222c040335b4137f]);
  itemtable = level.var_df22daa69acc2d5.var_b3c91b5ad9433b7d[var_222c040335b4137f];
  return [item, itemtable];
}

function function_6463efa3fcc13599(var_469d7efa091f2aee) {
  var_46567b05dbd1dabe = getlootscriptablearrayinradius("br_loot_cache_lege", undefined, var_469d7efa091f2aee, 2048);
  var_1b6220c458c3aad1 = getentitylessscriptablearray("dmz_crate_wood", undefined, var_469d7efa091f2aee, 2048);
  cachearray = arraycombine(var_46567b05dbd1dabe, var_1b6220c458c3aad1);

  foreach(cache in cachearray) {
    if(cache.var_2a54a0d09c47a115) {
      continue;
    }

    items = getscriptablelootcachecontents(cache);
    cache.containertype = 3;
    common_cache::function_a09e7cf5bad99b64(cache, items);
    [lootitem, itemtable] = function_459a5e99cca4ad92();

    if(!isDefined(lootitem)) {
      return;
    }

    if(itemtable == "weapon") {
      count = 1;
    } else if(level.var_bfa750d9db209a4b) {
      count = "";

      if(isDefined(level.br_pickups.counts[lootitem])) {
        count = level.br_pickups.counts[lootitem];
      }
    } else {
      count = tablelookup(level.brloottablename, 1, lootitem, 4);

      if(count == "") {
        count = tablelookup(level.brloottablename, 1, lootitem, 4);
      }
    }

    itembundlename = common_item_database::function_ca9ca606e66b5911(lootitem);
    common_cache::cache_additem(cache, itembundlename, count);
  }
}

function function_8a2e50e624b6a234(agent) {
  agent endon(#"death");

  while(!isDefined(agent.agentstruct.fortress)) {
    waitframe();
  }

  fortress = agent.agentstruct.fortress;

  if(fortress.unlocked) {
    return;
  }

  agent.var_ee914ad666562200 = 1;

  if(!isDefined(fortress.var_8edaa896400302a3)) {
    fortress.var_8edaa896400302a3 = [];
  }

  fortress.var_8edaa896400302a3[fortress.var_8edaa896400302a3.size] = agent;
}

function function_219125326672d385(agent) {
  agent.agentstruct.fortress.var_8edaa896400302a3 = arrayremove(agent.agentstruct.fortress.var_8edaa896400302a3, agent);
}

function function_54731d740af47e29(fortress) {
  if(!isDefined(fortress.var_8edaa896400302a3) || fortress.var_8edaa896400302a3.size <= 0) {
    return;
  }

  foreach(agent in fortress.var_8edaa896400302a3) {
    if(isagent(agent) && isalive(agent)) {
      agent thread function_970208393faa30b(agent);
    }
  }
}

function function_970208393faa30b(agent, delaymin, delaymax) {
  agent endon(#"death");

  if(!isDefined(delaymin)) {
    delaymin = 2;
  }

  if(!isDefined(delaymax)) {
    delaymax = 8;
  }

  wait randomintrange(delaymin, delaymax);

  if(isalive(agent)) {
    agent.var_ee914ad666562200 = 0;
  }
}

function function_68e153fcac60daff(origin1, origin2, tolerance) {
  return distancesquared(origin1, origin2) <= tolerance * tolerance;
}

function function_c0155c35315a1021(fortress) {
  if(!isDefined(fortress)) {
    return;
  }

  level endon(#"game_ended");
  areaname = fortress.subarea.areaname;
  var_35900358b608a5a1 = [];
  var_6709d91deef45851 = [];
  cooldowntime = 60000;

  while(true) {
    if(isDefined(level.areas[areaname]["players"])) {
      foreach(player in level.areas[areaname]["players"]) {
        if(!isDefined(player)) {
          continue;
        }

        var_6aae07e96f2ec785 = player getentitynumber();

        if(function_b503355797d23e54(player.origin, fortress)) {
          if(!var_35900358b608a5a1[var_6aae07e96f2ec785]) {
            setplayerobscured(player, 1);
            var_35900358b608a5a1[var_6aae07e96f2ec785] = 1;
            player thread utility::callsharedfunc(#"hash_5df2d15eef04f666", #"hash_5384b6d3e37af71e", {
              #timeout: 180, #var_5e71ad89a39b802c: "leave_fortress", #name: "fortress"});
            player.var_e7fae2aee1504843 = fortress.script_noteworthy;
            callback::callback(#"hash_b41cbbcb07bf5cd8", {
              #type: "fortress", #locationname: player.var_e7fae2aee1504843, #player: player
            });

            if(!var_6709d91deef45851[var_6aae07e96f2ec785] || gettime() - var_6709d91deef45851[var_6aae07e96f2ec785] > cooldowntime) {
              var_6709d91deef45851[var_6aae07e96f2ec785] = gettime();

              if(fortress.splashname) {
                function_53953f18d6231cd4(player, fortress.splashname, fortress.poiname);
              }

              if(isDefined(fortress.var_d55503182782806)) {
                [[fortress.var_d55503182782806]](player, fortress);
              }
            }
          }
        } else if(var_35900358b608a5a1[var_6aae07e96f2ec785]) {
          var_35900358b608a5a1[var_6aae07e96f2ec785] = 0;
          player.var_e7fae2aee1504843 = undefined;
          setplayerobscured(player, 0);
        }

        if(isDefined(var_35900358b608a5a1[var_6aae07e96f2ec785]) && !var_35900358b608a5a1[var_6aae07e96f2ec785] && var_6709d91deef45851[var_6aae07e96f2ec785]) {
          player notify(#"leave_fortress");
          var_35900358b608a5a1 = arrayremove(var_35900358b608a5a1, var_35900358b608a5a1[var_6aae07e96f2ec785]);
        }
      }
    }

    wait 1;
  }
}

function function_53953f18d6231cd4(player, splashname, poiname) {
  player thread utility::callsharedfunc(#"splash", #"hash_1cdff8916d495428", splashname, [player], poiname);
}

function function_65bb1a4a5da15a56() {
  hotzones = function_e2a061fcb85d84b5();

  while(true) {
    if(getdvarint(@ "hash_43ab4ce9faa45add", 0) == 1) {
      foreach(fortress in level.var_df22daa69acc2d5.var_1f188729b140132e) {
        color = (0, 0, 1);

        if(fortress.var_71306f493bf13a77) {
          color = (1, 0, 0);
        } else if(arraycontains(level.var_df22daa69acc2d5.chosenfortresses, fortress)) {
          color = (0, 1, 0);
        }

        thread debug::drawsphere(fortress.origin, 256, 1, color);
        print3d(fortress.origin, fortress.script_noteworthy, (1, 1, 1), 1, 3, 10);
      }

      foreach(hotzone in hotzones) {
        var_1afebf27d6edb298 = function_4e52a812b6d1d965(hotzone);
        var_32283fcc9d0a965d = (var_1afebf27d6edb298.midpoint[0], var_1afebf27d6edb298.midpoint[1], var_1afebf27d6edb298.midpoint[2] * 1.5);
        print3d(var_32283fcc9d0a965d, getxhashsourcename(var_1afebf27d6edb298.name), (0, 0, 1), 1, 3, 10);
      }

      foreach(fortress in level.var_df22daa69acc2d5.var_a9ebedf0eab50c7) {
        thread debug::drawsphere(fortress.origin, 512, 1, (0, 1, 1));
      }
    }

    wait 1;
  }
}

function function_6ea41bc157949f11() {
  while(true) {
    value = getdvarint(@ "hash_9d95d1671eeaf942", 0);

    if(value == 1) {
      if(function_f96df72675d7e8c6(level.players[0].origin)) {
        printtoscreen2d(350, 100, "<dev string:x193>", (0, 0, 1), 2);
      } else if(function_5428359c3c1916ac(level.players[0].origin)) {
        printtoscreen2d(350, 100, "<dev string:x19f>", (0, 0, 1), 2);
      } else {
        printtoscreen2d(350, 100, "<dev string:x1b0>", (0, 0, 1), 2);
      }
    }

    if(value == 2) {
      if(function_a38917c33bb50ae3(level.players[0].origin, 1000)) {
        printtoscreen2d(350, 100, "<dev string:x1c0>", (0, 0, 1), 2);
      } else {
        printtoscreen2d(350, 100, "<dev string:x1c7>", (0, 0, 1), 2);
      }
    }

    waitframe();
  }
}

# /