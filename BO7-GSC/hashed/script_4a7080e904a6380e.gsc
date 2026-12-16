/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4a7080e904a6380e.gsc
**********************************************/

#using script_26ccbfe3954cacf4;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_weapons.gsc;
#using scripts\common\utility;
#using scripts\mp\bots\bots_gametype_br_super;
#using scripts\mp\bots\bots_util;
#using scripts\mp\class;
#using scripts\mp\spawnlogic;

#namespace super_bot;

function function_71585fa0eb269a5f(var_7dc27bc9fa62c763, var_d094491947d7985, var_5b5614b49b66a9b6, spawnangle = (0, 60, 0)) {
  if(level.var_935a32375dac97bf) {
    assertmsg("<dev string:x24>");
    return;
  }

  level.var_935a32375dac97bf = 1;
  defaultpos = namespace_c54aa8935cdfac9f::function_1882f18076610076(level.br_level.br_mapcenter ?? (0, 0, 0));

  if(!isDefined(var_7dc27bc9fa62c763)) {
    activatelocation = utility::getStruct("br_bot_activate_location", "script_noteworthy");

    if(!isDefined(activatelocation.origin)) {
      println("<dev string:x55>" + defaultpos + "<dev string:xa7>");
    }

    var_7dc27bc9fa62c763 = activatelocation.origin ?? defaultpos;
  }

  if(!isDefined(var_d094491947d7985)) {
    var_d094491947d7985 = defaultpos;
  }

  if(isDefined(level.var_3db2463af78badf7)) {
    [[level.var_3db2463af78badf7]](var_7dc27bc9fa62c763, var_d094491947d7985);
    return;
  }

  function_785f590f229eae81(var_7dc27bc9fa62c763, var_d094491947d7985, var_5b5614b49b66a9b6, spawnangle);
}

function private function_785f590f229eae81(var_7dc27bc9fa62c763, var_d094491947d7985, var_5b5614b49b66a9b6, spawnangle) {
  function_58e0d490b945efe(var_d094491947d7985);
  manager::initialize(var_7dc27bc9fa62c763);
  function_f1fe54955f1a92d9();
  level.br_standard_loadout = getdefaultloadout();

  if(var_5b5614b49b66a9b6 > 0) {
    function_42d531708b7617f3(var_5b5614b49b66a9b6);
  }

  level thread bots_gametype_br_super::function_91ad800039e8b01d();
}

function function_58e0d490b945efe(var_d094491947d7985) {
  skiptype = getdvarint(@ "hash_25ad2925d6075c8f", 0);

  if(skiptype != 0) {
    level.skipprematch = 1;

    if(skiptype == 2) {
      level.skipprematchdropspawn = 1;
      level.br_infils_disabled = 1;
      level thread function_8820f463f7e4b06a();
      assert(isDefined(var_d094491947d7985));

      if(!isDefined(spawnangle)) {
        spawnangle = (0, 60, 0);
      }

      spawns = [];
      spawns[spawns.size] = spawnlogic::createscriptedspawnpoint("mp_dm_spawn_start", var_d094491947d7985, spawnangle);
      spawnlogic::addscriptedspawnpoints(spawns);
    }

    return;
  }

  var_6c8cad110159fdc1 = 150;
  var_6771b2a17f2e4024 = br::function_c01db5f0551dc1ac();
  var_565053182d58a1ac = var_6c8cad110159fdc1 / var_6771b2a17f2e4024;
  var_1f5db2d8f00e0650 = manager::function_9228d096a2ad4d4e();
  level.var_a7b65f5a37e3ba00 = ceil(var_1f5db2d8f00e0650 / var_565053182d58a1ac);
}

function function_f1fe54955f1a92d9() {
  if(!level.br_level) {
    return;
  }

  if(!level.br_level.var_d334191fe4252ac) {
    var_b1a7266aebcde612 = ["casual", "recruit", "regular", "hardened", "veteran", "elite", "master"];
    level.br_level.var_90935020921adca4 = [];

    for(var_f335c7605b3a6a48 = 0; var_f335c7605b3a6a48 < 3; var_f335c7605b3a6a48++) {
      level.br_level.var_90935020921adca4[var_f335c7605b3a6a48] = [];

      foreach(botdifficulty in var_b1a7266aebcde612) {
        var_b432d2927b7e0b57 = function_476daf2eb840b7ca(var_f335c7605b3a6a48, botdifficulty);
        level.br_level.var_90935020921adca4[var_f335c7605b3a6a48][botdifficulty] = var_b432d2927b7e0b57;
      }
    }

    level.br_level.var_d334191fe4252ac = 1;
  }
}

function private function_476daf2eb840b7ca(var_f335c7605b3a6a48, botdifficulty) {
  loadouts = class::function_8cc2758f17a3d70a(#"bot", 1, var_f335c7605b3a6a48, botdifficulty);
  bundle = loadouts[0].bundle;

  if(isbrgamemode() && !isDefined(bundle)) {
    return;
  }

  classtablebundle = undefined;

  if(isDefined(bundle)) {
    classtablebundle = bundle;
  } else {
    classtablebundle = level.classtablename;
  }

  return classtablebundle;
}

function getdefaultloadout() {
  return br::initstandardloadout(level.classtablename, 0);
}

function private function_8820f463f7e4b06a() {
  level waittill(#"player_spawned", player);
  player setclientomnvar("ui_br_infiled", 1);
  level waittill(#"hash_c5b02a04adb4ecce");
  level.br_c130spawndone = 1;
  player br_weapons::br_ammo_player_clear();
  player skydive_setdeploymentstatus(1);
  player skydive_setbasejumpingstatus(1);
}

function function_7af21960125481f9(landingspots) {
  if(!isDefined(level.landingspots)) {
    level.landingspots = [];
  }

  foreach(landingspot in landingspots) {
    spot = {
      #script_parameters: 1, #origin: landingspot, #target: "spot" + level.landingspots.size + 1
    };
    level.landingspots[level.landingspots.size] = spot;
  }
}

function private loginternal(loglevel, isglobal, var_e8c1eb3de8a0ecdf, functionname = "undefined", message = "", var_b2617ca1cf78104a = "") {
  if(loglevel < level.uibotmanager.loglevel) {
    return;
  }

  if(!isglobal) {
    if(var_e8c1eb3de8a0ecdf) {
      name = var_e8c1eb3de8a0ecdf.name ?? "undefined";
      team = var_e8c1eb3de8a0ecdf.team ?? "undefined";
      xuid = var_e8c1eb3de8a0ecdf.xuid ?? "undefined";
      bba_id = var_e8c1eb3de8a0ecdf.bba_id ?? "undefined";
      message = "name=" + name + " team=" + team + " xuid=" + xuid + " BBA_Id=" + bba_id + " " + message;
    } else {
      message = "bot is undefined! " + message;
    }
  }

  levelstr = level.uibotmanager.var_6ba0b05a074ecd1d[loglevel] ?? "";
  str = "[Super Bots]" + levelstr + var_b2617ca1cf78104a + " " + functionname + ": " + message;

  if(loglevel == 2) {
    assertmsg(str);
    logstring(str);
    return;
  }

  if(loglevel == 3) {
    throw (str);
    return;
  }

  logstring(str);
}

function function_cb27523a07bf9c83(loglevel, var_e8c1eb3de8a0ecdf, functionname = "undefined", message = "", var_b2617ca1cf78104a = "") {
  loginternal(loglevel, 0, var_e8c1eb3de8a0ecdf, functionname, message, var_b2617ca1cf78104a);
}

function lograw(loglevel, functionname = "undefined", message = "", var_b2617ca1cf78104a = "") {
  loginternal(loglevel, 1, undefined, functionname, message, var_b2617ca1cf78104a);
}

function function_7b74a5d32df070f8(context, var_51ebd08c927b2d8c, functionname, var_7b5caaa2a63c71ed) {
  if(!isDefined(context)) {
    context = "<dev string:xfa>";
  }

  level endon(#"game_ended");
  level.var_b345e58e92744c1d.var_a663c9d8d5984403[var_7b5caaa2a63c71ed] = 0;

  while(isDefined(var_51ebd08c927b2d8c)) {
    waitframe();
  }

  if(!level.var_b345e58e92744c1d.var_a663c9d8d5984403[var_7b5caaa2a63c71ed]) {
    lograw(2, functionname, "<dev string:xfb>" + context);
  } else {
    errorcode = level.var_b345e58e92744c1d.var_a663c9d8d5984403[var_7b5caaa2a63c71ed].errorcode ?? 0;
    message = level.var_b345e58e92744c1d.var_a663c9d8d5984403[var_7b5caaa2a63c71ed].message ?? "<dev string:xfa>";

    if(errorcode != 0) {
      lograw(1, functionname, "<dev string:x125>" + context + "<dev string:x13c>" + errorcode + "<dev string:x148>" + message);
    } else {
      lograw(0, functionname, "<dev string:x125>" + context + "<dev string:x148>" + message);
    }
  }

  level.var_b345e58e92744c1d.var_a663c9d8d5984403[var_7b5caaa2a63c71ed] = undefined;
}

# /