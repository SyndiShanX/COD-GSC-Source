/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14d95c611b71b01.gsc
*********************************************/

#using scripts\mp\ai\ai_category.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_f2acdc78e71b81d5;

function autoexec function_baf18f11c21f1a20() {
  utility::registersharedfunc(#"hash_c3b495b702a9a954", #"init", &function_b7e3895443f3d6fc);
  utility::registersharedfunc(#"hash_c3b495b702a9a954", #"show_health_bar", &function_762dc064c80edd48);
  utility::registersharedfunc(#"hash_c3b495b702a9a954", #"hash_7a0370e47321eb4e", &function_2161b36ca0020a97);
}

function function_b7e3895443f3d6fc(var_939bf28f6913716d, var_7d08054f2298e92a) {
  if(level.gametypebundle.var_2b2b2b9d474b70a) {
    return;
  }

  level.var_69ca1da6a51846f1 = [];

  if(isDefined(level.projectbundle.aicategorylist)) {
    categorybundle = getscriptbundle(level.projectbundle.aicategorylist);

    if(isDefined(categorybundle)) {
      foreach(i, category in categorybundle.aicategorylist) {
        level.var_69ca1da6a51846f1[category.ref] = i + 1;
      }
    }
  }

  level callback::add(#"player_connect", &function_4948b481d67eb32e);
  level callback::add(#"hash_cc06eb1d45f33a0c", &function_775d799654b9b10b);
  level callback::add(#"hash_cef9136f9b434dc1", &function_775d799654b9b10b);
  level callback::add("killed_body_cloned", &function_7054cbfc2446423c);
  level.var_e24ae894c9026032 = throttle::throttle_initialize("zombie_health_bar_update", getdvarint(@ "hash_f1e6f827c6b38d", 2));
  level.var_a7f34ec531059e61 = var_939bf28f6913716d ?? createentitytypemask(["etype_ai", "etype_vehicle", "etype_turret"]);
  level.var_846781221226ddae = istrue(var_7d08054f2298e92a);

  if(!isDefined(level.var_d903fb657b446a4e)) {
    level.var_d903fb657b446a4e = [];
  }

  level.var_6f2140de0ab899a7["difficulty_undefined"] = 0;
  level.var_6f2140de0ab899a7["difficulty_easy"] = 1;
  level.var_6f2140de0ab899a7["difficulty_normal"] = 2;
  level.var_6f2140de0ab899a7["difficulty_hard"] = 3;
  level.var_6f2140de0ab899a7["difficulty_darkaether"] = 4;
  level.var_6f2140de0ab899a7["difficulty5"] = 5;
  level.var_6f2140de0ab899a7["difficulty6"] = 6;
}

function private function_4948b481d67eb32e(params) {
  thread function_20005c77e96e4bae();
}

function private function_775d799654b9b10b(params) {
  thread function_2161b36ca0020a97();
}

function function_7054cbfc2446423c(params) {
  playerattacker = params.eattacker;

  if(isDefined(playerattacker) && !isPlayer(playerattacker) && isPlayer(playerattacker.owner)) {
    playerattacker = playerattacker.owner;
  }

  if(isPlayer(playerattacker)) {
    var_f8c8d8dc36ccd59 = self getentitynumber();

    if(var_f8c8d8dc36ccd59 == playerattacker.var_e53b7c492f1d1a8c) {
      var_3bc73cc045a63be = 0;

      if(isDefined(self.last_dmg_struct)) {
        var_3bc73cc045a63be = istrue(self.last_dmg_struct.biscritical);
      }

      playerattacker function_c67975f4a693a431("ui_target_last_dmg_crit", var_3bc73cc045a63be);
      corpse = zombie_utils::function_4e99fb1239980783(params);

      if(isDefined(corpse)) {
        var_dd450b05ffe139f7 = corpse getentitynumber();
        playerattacker setclientomnvar("ui_target_corpse_entity_num", var_dd450b05ffe139f7);
      }
    }
  }
}

function function_c67975f4a693a431(omnvarname, value, var_19a5cea8a0b3d684, var_ced12ecbfca36840) {
  if(!isDefined(value)) {
    return;
  }

  value = int(clamp(value, -1, 2147483646));
  var_667b7d0ae074fc0f = isDefined(self.targethealthinfo[omnvarname]);
  var_abaebd714af3eb68 = var_667b7d0ae074fc0f && value != self.targethealthinfo[omnvarname];

  if(!var_667b7d0ae074fc0f || var_abaebd714af3eb68) {
    self setclientomnvar(omnvarname, value);

    if(isDefined(var_19a5cea8a0b3d684) && var_abaebd714af3eb68 && var_ced12ecbfca36840 == self.targethealthinfo["ui_target_entity_num"]) {
      self setclientomnvar(var_19a5cea8a0b3d684, gettime());
    }

    self.targethealthinfo[omnvarname] = value;
  }
}

function function_20005c77e96e4bae() {
  self endon(#"disconnect");
  self.var_e53b7c492f1d1a8c = -1;
  self.targethealthinfo = [];
  self.var_75e1facf90094025 = 0;
  var_dd07a0d9238b357f = 0;
  var_292167189b7dd1b9 = 0;
  var_d676e0de706f7b87 = 0;
  var_cdaf81e9972abf82 = undefined;
  var_900454972682a76a = -1;
  var_380f1c80ff1ed6e3 = 0;
  var_a988e6cf13b77a02 = 0;
  setdvarifuninitialized(@ "hash_6d6c52eb3ebea9e6", 1000);
  var_69740f67c85d2915 = getdvarint(@ "hash_6d6c52eb3ebea9e6");
  tracecontents = trace::create_contents(1, 0, 0, 0, 1, 1, 0, 1, 0, 0, 0, 0);

  while(true) {
    if(self.sessionstate != "playing") {
      waitframe();
      continue;
    }

    viewer = self;
    tracestart = undefined;
    var_30736d696a032221 = cos(30);

    if(isPlayer(viewer) && viewer getcamerathirdperson()) {
      tracestart = viewer getcamerathirdpersonorigin();
      var_30736d696a032221 = cos(80);
    } else if(issentient(self.vehicle)) {
      viewer = self.vehicle;
      tracestart = viewer getEye() + (0, 0, self getplayerviewheight() / 2);
    } else {
      tracestart = viewer getvieworigin();
    }

    playerangles = self getplayerangles();
    playerlookdir = anglesToForward(playerangles);
    tracedist = 2500;

    if(self playerads() || isDefined(var_cdaf81e9972abf82) && var_cdaf81e9972abf82.var_7191d4cef2584a89) {
      tracedist = 7500;
    }

    traceend = tracestart + playerlookdir * tracedist;
    traceradius = distance(tracestart, traceend);
    var_413c0caeb58e4e10 = 0;
    var_aabe89fe02c4b1ef = getentitiesinradiusfrompartitiongrid(tracestart, traceradius, level.var_a7f34ec531059e61, [self]);
    hitentity = undefined;

    foreach(var_37ade511f18e2f35 in level.var_d903fb657b446a4e) {
      if(isalive(var_37ade511f18e2f35)) {
        var_aabe89fe02c4b1ef = arraycombineunique(var_aabe89fe02c4b1ef, [var_37ade511f18e2f35]);
      }
    }

    foreach(ent in var_aabe89fe02c4b1ef) {
      if(!ent.var_24954f14e27b448d || !ent val::get("show_healthbar")) {
        continue;
      }

      var_c527272f7a17e566 = vectordot(playerlookdir, vectorNormalize(ent.origin - viewer.origin));

      if(var_c527272f7a17e566 > var_30736d696a032221) {
        var_413c0caeb58e4e10 = 1;
        var_10906dc66b1c7aaf = ent.var_10906dc66b1c7aaf;

        if(var_10906dc66b1c7aaf > 0 && distancesquared(ent.origin, viewer.origin) < squared(var_10906dc66b1c7aaf)) {
          if(isDefined(ent.var_67509ae578e4ed55) && ent[[ent.var_67509ae578e4ed55]](var_c527272f7a17e566)) {
            hitentity = ent;
            break;
          }

          point = tracestart + playerlookdir * distance(ent getcentroid(), tracestart);
          var_f9ce72cecd9e7223 = ent getcentroid() + ent getboundshalfsize();
          var_f9f168cecdc4a3dd = ent getcentroid() - ent getboundshalfsize();
          var_42d8a0ae3cde96c4 = math::function_47d0ed373b25c699(point, var_f9f168cecdc4a3dd, var_f9ce72cecd9e7223);

          if(var_42d8a0ae3cde96c4) {
            hitentity = ent;
          }
        }

        break;
      }
    }

    waitframe();

    if(var_413c0caeb58e4e10) {
      ignoreents = [];
      ignoreents[ignoreents.size] = self;
      var_6fe8e27e7e659e6e = self isvehicleactive();
      results = physics_raycast(tracestart, traceend, tracecontents, ignoreents, var_6fe8e27e7e659e6e, "physicsquery_closest", 0, 1);

      if(results.size) {
        results = results[0];
      } else {
        results = ["hittype": "hittype_none", "contact_normal": (0, 0, 0), "normal": (0, 0, 0), "shape_position": traceend, "position": traceend, "distance": 0, "surfaceflags": 0, "fraction": 1];
      }

      var_7510e3d4e7162779 = isDefined(results["entity"]) && results["entity"].var_24954f14e27b448d && results["entity"] val::get("show_healthbar");
      hitentity = var_7510e3d4e7162779 ? results["entity"] : hitentity;
      frametime = gettime();
      ShowEntity = hitentity.var_24954f14e27b448d && hitentity val::get("show_healthbar") && !(level.var_846781221226ddae && hitentity.team == self.team);

      if(!isbrgamemode() && ShowEntity && hitentity.team != self.team) {
        var_9c8c3ee485dcac7a = utility::iszm() ? "zmHealthbarVisible" : "obHealthbarVisible";
        var_7cd92d16f7860a84 = self.pers["sharedGamerProfiles"][var_9c8c3ee485dcac7a];

        if(var_7cd92d16f7860a84) {
          switch (var_7cd92d16f7860a84) {
            case 0:
              ShowEntity = 0;
              break;
            case 1:
              ShowEntity = 1;
              break;
          }

          if(hitentity.type == "zombie") {
            switch (var_7cd92d16f7860a84) {
              case 2:
                ShowEntity = hitentity.aicategory == "normal";
                break;
              case 3:
                ShowEntity = hitentity.aicategory != "normal";
                break;
            }
          } else if(ai_category::function_e6e323e14b12152e(hitentity) != #"unknown") {
            var_b26255e96e371089 = ai_category::function_4c80eeabb07939c1(hitentity.kiastring) || ai_category::function_76252ef8d8fa6517(hitentity.kiastring);

            switch (var_7cd92d16f7860a84) {
              case 2:
                ShowEntity = !var_b26255e96e371089;
                break;
              case 3:
                ShowEntity = var_b26255e96e371089;
                break;
            }
          } else {
            assert("<dev string:x24>");
          }
        }
      }

      if(ShowEntity) {
        var_dd07a0d9238b357f = 1;
        self.var_75e1facf90094025 = 0;
      } else if(self.var_75e1facf90094025) {
        var_cdaf81e9972abf82 = undefined;
        var_900454972682a76a = -1;
        self.var_75e1facf90094025 = 0;
      } else if(isDefined(var_cdaf81e9972abf82)) {
        if(var_dd07a0d9238b357f) {
          var_380f1c80ff1ed6e3 = frametime;
          var_dd07a0d9238b357f = 0;
          var_292167189b7dd1b9 = 1;
        }

        if(var_380f1c80ff1ed6e3 + var_69740f67c85d2915 > frametime && (!isDefined(var_cdaf81e9972abf82.var_7f36f7ec71efe8b1) || !var_a988e6cf13b77a02)) {
          hitentity = var_cdaf81e9972abf82;
          ShowEntity = 1;
        } else {
          var_cdaf81e9972abf82.var_ec7fc0485821787b = 0;
          var_cdaf81e9972abf82 = undefined;
          var_900454972682a76a = -1;
        }
      }

      if(ShowEntity) {
        function_762dc064c80edd48(hitentity, viewer);
        entitynum = hitentity getentitynumber();

        if(entitynum != var_900454972682a76a) {
          if(isDefined(var_cdaf81e9972abf82)) {
            var_cdaf81e9972abf82.var_ec7fc0485821787b = 0;
          }

          var_cdaf81e9972abf82 = hitentity;
          var_900454972682a76a = entitynum;
          var_cdaf81e9972abf82 thread function_45f5232348145a3f(self);
        }
      } else if(var_292167189b7dd1b9) {
        function_2161b36ca0020a97();
        var_292167189b7dd1b9 = 0;
      }

      if(isDefined(hitentity) && hitentity.var_80bfd8beda20e707) {
        function_b17c0db957526b2b(hitentity);
        var_d676e0de706f7b87 = 1;
      } else if(var_d676e0de706f7b87) {
        function_c67975f4a693a431("ui_target_nameplate_vis", 0);
        var_d676e0de706f7b87 = 0;
      }
    } else if(isDefined(self.targethealthinfo["ui_target_entity_num"]) && self.targethealthinfo["ui_target_entity_num"] != -1) {
      function_2161b36ca0020a97();
    }

    throttle::throttle_wait_in_queue(level.var_e24ae894c9026032, self);
  }
}

function function_762dc064c80edd48(hitentity, viewer) {
  if(isDefined(hitentity.var_7f36f7ec71efe8b1)) {
    assert(!isDefined(hitentity.var_cce7c67ea2da8902) || hitentity.var_cce7c67ea2da8902 <= 2147483646);
    assert(!isDefined(hitentity.var_d165d33ad4f00e17) || hitentity.var_d165d33ad4f00e17 <= 2147483646);
  } else {
    assert(!isDefined(hitentity.health) || hitentity.health <= 2147483646);
    assert(!isDefined(hitentity.maxhealth) || hitentity.maxhealth <= 2147483646);
  }

  stateid = 0;

  if(hitentity zombie_utils::function_bf1464d09f4e4b40() && self.team == hitentity.team && !hitentity.var_6298584c895e2be0) {
    stateid = 1;
  } else if(hitentity.var_6298584c895e2be0) {
    stateid = 2;
  }

  categoryid = 0;

  if(isDefined(hitentity.aicategory)) {
    categoryid = level.var_69ca1da6a51846f1[hitentity.aicategory] ?? categoryid;
  }

  var_9b6e47c336e3ded2 = hitentity.nameindex ?? 0;
  var_c0b41c3b7cbc8196 = hitentity.healthbarsettingsid ?? -1;
  entitynum = undefined;

  if(isDefined(hitentity.var_b172bab8389c0589)) {
    entitynum = hitentity.var_b172bab8389c0589;
  } else {
    entitynum = hitentity getentitynumber();
  }

  self.var_e53b7c492f1d1a8c = entitynum;
  var_e7b67b42155f71ee = -1;

  if(!utility::iszm() && (ai_category::function_e6e323e14b12152e(hitentity) == #"elite" || ai_category::function_e6e323e14b12152e(hitentity) == #"hvt")) {
    var_e7b67b42155f71ee = 7;
  } else if(isDefined(hitentity.difficulty) && isDefined(level.var_6f2140de0ab899a7)) {
    var_e7b67b42155f71ee = level.var_6f2140de0ab899a7[hitentity.difficulty];
  }

  if(hitentity.classname == "player") {
    if(hitentity.team == viewer.team) {
      stateid = 2;
    } else {
      stateid = 3;
    }
  }

  var_fd441ecec31b0171 = hitentity function_b298b131bb7eb258();
  clientid = -1;

  if(isDefined(hitentity.clientid) && hitentity.classname == "player") {
    clientid = entitynum;
  }

  armorplatecount = 0;

  if(isDefined(hitentity.platecarrierlevel)) {
    armorplatecount = hitentity.platecarrierlevel;
  }

  function_c67975f4a693a431("ui_target_settings", var_c0b41c3b7cbc8196);
  function_c67975f4a693a431("ui_target_category", categoryid);
  function_c67975f4a693a431("ui_target_difficulty", var_e7b67b42155f71ee);
  function_c67975f4a693a431("ui_target_plate_count", armorplatecount);
  function_c67975f4a693a431("ui_target_name_index", var_9b6e47c336e3ded2);
  function_c67975f4a693a431("ui_target_state", stateid, "ui_target_state_notify", entitynum);
  function_c67975f4a693a431("ui_target_client_id", clientid);
  function_c67975f4a693a431("ui_target_status_effects", var_fd441ecec31b0171);
  var_c02cd57f54a78ed2 = -1;
  var_8fe7cea4f46aa16c = -1;

  if(isDefined(hitentity.armorhealth)) {
    var_c02cd57f54a78ed2 = hitentity.armorhealth;
    var_8fe7cea4f46aa16c = hitentity.maxarmorhealth;
  }

  function_c67975f4a693a431("ui_target_armor_health", var_c02cd57f54a78ed2, "ui_target_armor_notify", entitynum);
  function_c67975f4a693a431("ui_target_max_armor_health", var_8fe7cea4f46aa16c, "ui_target_armor_notify", entitynum);
  var_3bc73cc045a63be = 0;

  if(isDefined(hitentity.last_dmg_struct)) {
    var_3bc73cc045a63be = istrue(hitentity.last_dmg_struct.biscritical);
  }

  function_c67975f4a693a431("ui_target_last_dmg_crit", var_3bc73cc045a63be);

  if(isDefined(hitentity.var_7f36f7ec71efe8b1)) {
    function_c67975f4a693a431("ui_target_max_health", hitentity.var_d165d33ad4f00e17, "ui_target_health_notify", entitynum);
    function_c67975f4a693a431("ui_target_health", hitentity.var_cce7c67ea2da8902, "ui_target_health_notify", entitynum);
    var_a988e6cf13b77a02 = hitentity.var_cce7c67ea2da8902 <= 0;
  } else {
    function_c67975f4a693a431("ui_target_max_health", hitentity.maxhealth, "ui_target_health_notify", entitynum);
    function_c67975f4a693a431("ui_target_health", hitentity.health, "ui_target_health_notify", entitynum);
  }

  function_c67975f4a693a431("ui_target_entity_num", entitynum);
}

function function_b298b131bb7eb258() {
  flags = 0;

  if(self.var_7d107b7503b87ff5) {
    flags |= 1;
  }

  return flags;
}

function function_2161b36ca0020a97() {
  function_c67975f4a693a431("ui_target_entity_num", -1);
  function_c67975f4a693a431("ui_target_client_id", -1);
}

function function_45f5232348145a3f(var_7ec3d3be60a69589) {
  self.var_ec7fc0485821787b = 1;
  var_ef15f021280b9404 = function_456e9715230ed8fe(var_7ec3d3be60a69589);

  if(!isDefined(var_ef15f021280b9404) && isDefined(var_7ec3d3be60a69589)) {
    var_7ec3d3be60a69589.var_75e1facf90094025 = 1;
  }
}

function function_456e9715230ed8fe(var_7ec3d3be60a69589) {
  self endon(#"death");

  while(isDefined(var_7ec3d3be60a69589) && self.var_ec7fc0485821787b && isalive(self)) {
    waitframe();
  }

  if(!isalive(self)) {
    return;
  }

  return 1;
}

function function_b17c0db957526b2b(hitentity) {
  var_c0b41c3b7cbc8196 = hitentity.healthbarsettingsid ?? -1;
  var_9b6e47c336e3ded2 = hitentity.nameindex ?? 0;
  entitynum = hitentity getentitynumber();
  function_c67975f4a693a431("ui_target_settings", var_c0b41c3b7cbc8196);
  function_c67975f4a693a431("ui_target_name_index", var_9b6e47c336e3ded2);
  function_c67975f4a693a431("ui_target_entity_num", entitynum);
  function_c67975f4a693a431("ui_target_nameplate_vis", 1);
}

function function_fe8a1246b153d8d9(var_f4c3b461b46544d9) {
  if(!isDefined(level.var_d903fb657b446a4e)) {
    level.var_d903fb657b446a4e = [];
  }

  if(isai(var_f4c3b461b46544d9)) {
    assertmsg("<dev string:x61>");
    return;
  } else if(!var_f4c3b461b46544d9.var_24954f14e27b448d && !var_f4c3b461b46544d9 val::get("show_healthbar")) {
    assertmsg("<dev string:xd6>");
    return;
  }

  level.var_d903fb657b446a4e = arraycombineunique(level.var_d903fb657b446a4e, [var_f4c3b461b46544d9]);
  assert(level.var_d903fb657b446a4e.size < 50, "<dev string:x151>");
}

function function_4e46258837da5995(var_219551171afba3f6) {
  level.var_d903fb657b446a4e = arrayremove(level.var_d903fb657b446a4e, var_219551171afba3f6);
}