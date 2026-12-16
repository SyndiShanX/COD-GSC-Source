/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2097ba89a07c57e4.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;

#namespace intel;

function private autoexec __init__system__() {
  system::register(#"intel", undefined, &preinit, &function_8e6f42288af40642);
}

function preinit() {
  if(!function_9667aa0d2bf114bb()) {
    return;
  }

  utility::registersharedfunc(#"intel", #"collect_intel", &collect_intel);
  utility::registersharedfunc(#"intel", #"hash_ae79a668b3bc0aeb", &function_7bdd201f26261cbe);
  scene::function_85b13b837056bc8b(&function_1aec23f3358ebed7);
  scene::function_53de0775d8452750(&function_6633400a9a724c82);
}

function function_1aec23f3358ebed7() {
  if(!isDefined(level.var_bb461868542d6ed3)) {
    return;
  }

  foreach(mdl_intel in level.var_bb461868542d6ed3) {
    if(mdl_intel utility::function_9f2c41c1dcc8c94(mdl_intel.type, "visible")) {
      mdl_intel utility::function_7c10ea82c1e305b8(mdl_intel.type, "hidden");
      mdl_intel.var_f6fb87fac0412713 = 1;
    }
  }
}

function function_6633400a9a724c82() {
  if(!isDefined(level.var_bb461868542d6ed3)) {
    return;
  }

  foreach(mdl_intel in level.var_bb461868542d6ed3) {
    if(mdl_intel.var_f6fb87fac0412713) {
      mdl_intel utility::function_7c10ea82c1e305b8(mdl_intel.type, "visible");
      mdl_intel.var_f6fb87fac0412713 = undefined;
    }
  }
}

function function_8e6f42288af40642() {
  if(!function_9667aa0d2bf114bb()) {
    return;
  }

  utility::flag_wait("scriptables_ready");
  var_d981cebbe5db0ec0 = level.gametypebundle.var_a71d509872cb6ef2;

  if(!isDefined(var_d981cebbe5db0ec0)) {
    var_d981cebbe5db0ec0 = "zombie_intel";
  }

  level.var_d269a296de42db6b = utility::getStructArray(var_d981cebbe5db0ec0, "script_noteworthy");
  scriptables = getentitylessscriptablearray(var_d981cebbe5db0ec0, "script_noteworthy");

  foreach(scriptable in scriptables) {
    assert(!scriptable isscriptable(), "<dev string:x24>");
    assert(scriptable isscriptableinstance(), "<dev string:x7b>");
    assert(!scriptable getscriptableisreserved(), "<dev string:xc7>");
    scriptable.script_string = scriptable.type;
  }

  level.var_d269a296de42db6b = arraycombine(level.var_d269a296de42db6b, scriptables);
  level.var_1929d52bee550c97 = 0;
  level.var_5e8c1b99eb6194bb = [];
  level.var_bb461868542d6ed3 = [];
  level.var_6a8cdd5424fe2710 = getarraykeys(level.var_b15dba0426867c77);
  level.var_34153452a8dfb6e2 = level.var_6a8cdd5424fe2710.size;
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_f3b5cabd9ba10c27", &function_facdfefc1c0f0318);
}

function private function_9667aa0d2bf114bb() {
  if(level.gametypebundle.var_e6dcd9048a0034b) {
    return true;
  }

  return false;
}

function private function_facdfefc1c0f0318(params) {
  level.var_bb461868542d6ed3 = function_5713d46873b29625(level.var_bb461868542d6ed3);
  logstring("====INTEL ITEM SCRIPTABLE SPAWNS");

  foreach(i, var_9440440b88a2f6fb in level.var_bb461868542d6ed3) {
    if(isDefined(var_9440440b88a2f6fb.owningplayer)) {
      var_e8871f801a9f5539 = var_9440440b88a2f6fb.owningplayer getentitynumber();
    } else {
      var_e8871f801a9f5539 = "none";
    }

    var_7a0f0020cf8738fc = var_9440440b88a2f6fb.s_intel.ref ?? var_9440440b88a2f6fb.type;
    logstring(i + " " + var_7a0f0020cf8738fc + " ($c" + var_9440440b88a2f6fb.index + "): owner entnum " + var_e8871f801a9f5539);
  }

  logstring("====INTEL ITEM SCRIPTABLE SPAWNS TOTAL: " + level.var_bb461868542d6ed3.size);
}

function private function_c1df74e26817e678(mapname) {
  level.var_6a1a92d6efc02e19 = [];
  level.var_b15dba0426867c77 = [];
  var_fec0fa8977e5d160 = getscriptbundlenames(#"hash_5fd1077d1e5323f");

  foreach(var_beb9a551ec550967 in var_fec0fa8977e5d160) {
    var_a47ed4d2752104ce = getscriptbundle(var_beb9a551ec550967);

    foreach(var_c52b2024e0ba4581 in var_a47ed4d2752104ce.intellists) {
      foreach(var_bd6ae3e300271d53 in var_c52b2024e0ba4581.var_d73805fd604a8152) {
        if(!isDefined(var_bd6ae3e300271d53.var_cc001be3cd715922)) {
          continue;
        }

        s_intel = getscriptbundle(var_bd6ae3e300271d53.var_cc001be3cd715922);
        assert(isDefined(s_intel.ref), "<dev string:x133>" + getxhashsourcename(var_bd6ae3e300271d53.var_cc001be3cd715922));

        if(!function_2f537c7b0d64b082(s_intel)) {
          continue;
        }

        var_adba5072dd768c86 = 1;

        if(isDefined(s_intel.mapname)) {
          var_adba5072dd768c86 = s_intel.mapname == mapname;

          if(isDefined(s_intel.var_2bb7b345bd283a5)) {
            foreach(var_d8494dec96a7a259 in s_intel.var_2bb7b345bd283a5) {
              if(var_d8494dec96a7a259.altmapname == mapname) {
                var_adba5072dd768c86 = 1;
                break;
              }
            }
          }
        }

        if(!var_adba5072dd768c86) {
          continue;
        }

        var_b5a21eea1e8f8c07 = utility::getsharedfunc(#"intel", #"hash_f21e61b24dd07f00");

        if(var_b5a21eea1e8f8c07) {
          var_f673df30cce7d085 = [[var_b5a21eea1e8f8c07]](s_intel);

          if(var_f673df30cce7d085) {
            continue;
          }
        }

        if(!isDefined(level.var_6a1a92d6efc02e19[var_c52b2024e0ba4581.var_4c8d63ab855aaef6])) {
          level.var_6a1a92d6efc02e19[var_c52b2024e0ba4581.var_4c8d63ab855aaef6] = [];
        }

        level.var_6a1a92d6efc02e19[var_c52b2024e0ba4581.var_4c8d63ab855aaef6][getxhash(s_intel.ref)] = s_intel;
        level.var_b15dba0426867c77[getxhash(s_intel.ref)] = s_intel;
      }
    }
  }
}

function function_5ae39d4fc4cb05d0(var_7a0f0020cf8738fc) {
  return isDefined(var_7a0f0020cf8738fc) && arraycontains(level.var_6a8cdd5424fe2710, getxhash(var_7a0f0020cf8738fc));
}

function private function_54b709e97f690761() {
  var_34153452a8dfb6e2 = 0;
  var_b77051a4f72b5b81 = getarraykeys(level.var_b15dba0426867c77);

  foreach(var_7a0f0020cf8738fc in var_b77051a4f72b5b81) {
    if(function_fdcc9f225c17a22f(var_7a0f0020cf8738fc)) {
      var_34153452a8dfb6e2++;
    }
  }

  return var_34153452a8dfb6e2;
}

function private function_2f537c7b0d64b082(s_intel) {
  if(!isDefined(s_intel.season) || s_intel.season <= level.var_1929d52bee550c97) {
    return true;
  }

  return false;
}

function function_26a590a81bb1e5af(player) {
  if(player.interactions_disabled) {
    return;
  }

  switch (self.s_intel.inteltype) {
    case #"audiolog":
      break;
    case #"document":
      break;
    case #"artifact":
      break;
  }

  if(!isDefined(var_7a0f0020cf8738fc)) {
    var_7a0f0020cf8738fc = self.s_intel.ref;
  }

  player thread utility::callsharedfunc(#"intel", #"collect_intel", var_7a0f0020cf8738fc, self);
}

function collect_intel(var_7a0f0020cf8738fc, mdl_intel, var_33772b9667e1f2ab, var_a5152c5330adb9e3) {
  assert(0);
}

function function_fdcc9f225c17a22f(var_7a0f0020cf8738fc) {
  assert(isDefined(var_7a0f0020cf8738fc), "<dev string:x14b>");

  if(!function_9667aa0d2bf114bb()) {
    return false;
  }

  if(isxhash(var_7a0f0020cf8738fc)) {
    var_7a0f0020cf8738fc = level.var_b15dba0426867c77[var_7a0f0020cf8738fc].ref;
  }

  if(function_d402db54cb5bee5c() && utility::callsharedfunc(#"intel", #"hash_76f07314b4b9a458", var_7a0f0020cf8738fc)) {
    return true;
  }

  return false;
}

function function_7cbc58e95af2300c(var_7a0f0020cf8738fc) {
  if(function_d402db54cb5bee5c()) {
    utility::callsharedfunc(#"intel", #"hash_17eca9ecf2f99e4c", var_7a0f0020cf8738fc, 1);
  }
}

function function_d402db54cb5bee5c() {
  if(level.var_e5411e6e4bed8600 || getdvarint(@ "hash_5042b2386a2d3296", 0)) {
    return false;
  }

  return true;
}

function function_e5b0fcaefcd28f1e(var_7dd7438ecf1ee987) {
  var_81aba5590d5d1644 = level.var_6a1a92d6efc02e19[var_7dd7438ecf1ee987] ?? [];
  return var_81aba5590d5d1644;
}

function function_5ac74c7d9763e7d7(var_7dd7438ecf1ee987) {
  if(isDefined(level.var_a2d1850dcd377888)) {
    var_7a0f0020cf8738fc = level.var_a2d1850dcd377888;
    level.var_a2d1850dcd377888 = undefined;
    return var_7a0f0020cf8738fc;
  }

  var_81aba5590d5d1644 = function_e5b0fcaefcd28f1e(var_7dd7438ecf1ee987);

  if(!isarray(var_81aba5590d5d1644) || !var_81aba5590d5d1644.size) {
    println("<dev string:x185>" + getxhashsourcename(var_7dd7438ecf1ee987) + "<dev string:x1a4>");
    return;
  }

  foreach(s_intel in var_81aba5590d5d1644) {
    if(!function_fdcc9f225c17a22f(s_intel.ref)) {
      return s_intel.ref;
    }
  }
}

function function_39bf7a56e562b1d4(var_7dd7438ecf1ee987) {
  var_81aba5590d5d1644 = function_e5b0fcaefcd28f1e(var_7dd7438ecf1ee987);

  foreach(s_intel in var_81aba5590d5d1644) {
    if(!function_fdcc9f225c17a22f(s_intel.ref)) {
      return false;
    }
  }

  return true;
}

function function_1ba3132f2aafe8cc(var_7a0f0020cf8738fc) {
  foreach(player in level.players) {
    if(!player function_fdcc9f225c17a22f(var_7a0f0020cf8738fc)) {
      return false;
    }
  }

  return true;
}

function function_7bdd201f26261cbe(player, intel, map, game_type, playlist_id, playlist_name, matchtime_ms) {
  if(!isPlayer(player)) {
    return;
  }

  client_uno_id = player getplayerunoid();
  intel_name = isDefined(intel.var_7a0f0020cf8738fc) ? getxhash(intel.var_7a0f0020cf8738fc) : #"";
  intel_type = intel.s_intel.inteltype ?? #"";
  origin = isDefined(intel.mdl_intel) ? intel.mdl_intel.origin : player.origin;
  dlog_recordevent("dlog_event_zm_intel_collected", ["map", map, "game_type", game_type, "playlist_id", playlist_id, "playlist_name", playlist_name, "matchtime_ms", matchtime_ms, "client_uno_id", client_uno_id, "intel_name", intel_name, "intel_type", intel_type, "pos_x", origin[0], "pos_y", origin[1], "pos_z", origin[2]]);
}