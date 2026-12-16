/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_37a945f9ae16cee7.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_26d230c726563961;

function private autoexec __init__system__() {
  system::register(#"hash_fbb958c981a70168", undefined, undefined, &init_gameplaysfx);
}

function init_gameplaysfx() {
  if(isDefined(game["gameplay_sfx"])) {
    callback::remove(#"hash_2c6900b738081103", #"all");
    utility::flag_set("gameplaySFX_initDone");
    return;
  }

  utility::flag_wait("shared_functions_initialized");
  game["gameplay_sfx"] = [];

  if(isDefined(level.gamemodebundle) && isDefined(level.gamemodebundle.gameplaysfx)) {
    gamemodesfxbundle = getscriptbundle(level.gamemodebundle.gameplaysfx);

    if(isDefined(gamemodesfxbundle)) {
      setgameplaysfx(gamemodesfxbundle, 1);
    }
  }

  mapinfo = getmapscriptbundle();
  var_459bd826ff0d51cd = 1;

  if(isDefined(mapinfo.var_9d6c6551df565b43)) {
    if(isDefined(level.sharedfuncs[#"game"][#"getgametype"])) {
      var_8f338c4f6b498c01 = [[level.sharedfuncs[#"game"][#"getgametype"]]]();

      foreach(var_aeac185cd6969cb1 in mapinfo.var_9d6c6551df565b43) {
        if(var_aeac185cd6969cb1.var_8f338c4f6b498c01 == var_8f338c4f6b498c01) {
          gametypesfxbundle = getscriptbundle(var_aeac185cd6969cb1.gameplaysfx);

          if(isDefined(gametypesfxbundle)) {
            var_459bd826ff0d51cd = 0;
            setgameplaysfx(gametypesfxbundle, 0);
          }
        }
      }
    }
  }

  if(var_459bd826ff0d51cd && isDefined(level.gametypebundle) && isDefined(level.gametypebundle.gameplaysfx)) {
    gametypesfxbundle = getscriptbundle(level.gametypebundle.gameplaysfx);

    if(isDefined(gametypesfxbundle)) {
      setgameplaysfx(gametypesfxbundle, 0);
    }
  }

  callback::callback(#"hash_2c6900b738081103");
  utility::flag_set("gameplaySFX_initDone");
}

function setgameplaysfx(bundlesfx, var_95481810089acb32 = 1) {
  if(utility::flag("gameplaySFX_initDone")) {
    assertmsg("<dev string:x24>");
    return;
  }

  foreach(event in bundlesfx.var_fdc02a9ef002a383) {
    if(!isDefined(event.soundref)) {
      continue;
    }

    if(isDefined(game["<dev string:x52>"][event.soundref])) {
      if(var_95481810089acb32) {
        assertmsg("<dev string:x5f>" + getxhashsourcename(event.soundref) + "<dev string:x7d>");
      } else {
        println("<dev string:x5f>" + getxhashsourcename(event.soundref) + "<dev string:xe1>");
      }
    }

    game["gameplay_sfx"][event.soundref] = event.alias;
  }
}

function getgameplaysfx(soundref) {
  soundhash = soundref;

  if(!isxhash(soundref)) {
    soundhash = getxhash(soundref);
  }

  if(!isDefined(game["<dev string:x52>"][soundhash])) {
    println("<dev string:x5f>" + getxhashsourcename(soundhash) + "<dev string:xee>");
  }

  return game["gameplay_sfx"][soundhash];
}

function playlocalsoundfx(soundref, notifystring, var_9f48de58c68fabb8, var_4e68b2357c02837f) {
  if(!isDefined(soundref)) {
    println("<dev string:x117>");
    return;
  }

  soundalias = getgameplaysfx(soundref);

  if(!isDefined(soundalias)) {
    return;
  }

  self playlocalsound(soundalias, notifystring, var_9f48de58c68fabb8);
}

function stoplocalsoundfx(soundref) {
  if(!isDefined(self) || self.isdisconnecting) {
    println("<dev string:x13f>");
    return;
  }

  if(!isDefined(soundref)) {
    println("<dev string:x173>");
    return;
  }

  soundalias = getgameplaysfx(soundref);

  if(!isDefined(soundalias)) {
    return;
  }

  self stoplocalsound(soundalias);
}

function function_e319dc8e16c85fcb(soundref, players, excludeplayer, notifystring, var_9f48de58c68fabb8, var_4e68b2357c02837f) {
  if(!isDefined(soundref)) {
    println("<dev string:x19b>");
    return;
  }

  soundalias = getgameplaysfx(soundref);

  if(!isDefined(soundalias)) {
    return;
  }

  if(isarray(players)) {
    foreach(player in players) {
      if(isPlayer(player) && !isagent(player) && player != excludeplayer) {
        player playlocalsound(soundalias, notifystring, var_9f48de58c68fabb8);
      }
    }

    return;
  }

  assertmsg("<dev string:x1cd>");
}

function function_6dac8db778849e61(soundref, team, ignoreplayer, soundsourceent) {
  if(!isDefined(soundref)) {
    println("<dev string:x202>");
    return;
  }

  soundalias = getgameplaysfx(soundref);

  if(!isDefined(soundalias)) {
    return;
  }

  self playsoundtoteam(soundalias, team, ignoreplayer, soundsourceent);
}

function function_28103d3430792dce(posorigin, soundref) {
  if(!isDefined(soundref)) {
    println("<dev string:x22b>");
    return;
  }

  if(!isDefined(posorigin)) {
    println("<dev string:x253>");
    return;
  }

  soundalias = getgameplaysfx(soundref);

  if(!isDefined(soundalias)) {
    return;
  }

  playsoundatpos(posorigin, soundalias);
}

function function_760dbc73d1362ab9(soundref, ignoreplayer, soundsourceent) {
  if(!isDefined(soundref)) {
    println("<dev string:x27c>");
    return;
  }

  soundalias = getgameplaysfx(soundref);

  if(!isDefined(soundalias)) {
    return;
  }

  self playSound(soundalias, ignoreplayer, soundsourceent);
}

function function_8b59cca80c6c2af(soundref) {
  if(!isDefined(soundref)) {
    println("<dev string:x2a4>");
    return;
  }

  soundalias = getgameplaysfx(soundref);

  if(!isDefined(soundalias)) {
    return;
  }

  self playsoundonmovingent(soundalias);
}

function function_8219c402fc8c37a3(soundref) {
  if(!isDefined(soundref)) {
    println("<dev string:x2d2>");
    return;
  }

  soundalias = getgameplaysfx(soundref);

  if(!isDefined(soundalias)) {
    return;
  }

  self playLoopSound(soundalias);
}

function function_9d2677406f9212a5(soundref) {
  if(!isDefined(soundref)) {
    println("<dev string:x2fe>");
    return;
  }

  soundalias = getgameplaysfx(soundref);

  if(!isDefined(soundalias)) {
    return;
  }

  self stoploopsound(soundalias, 1);
}

function function_1ef72f46669e3816(soundref, ent) {
  if(!isDefined(soundref)) {
    println("<dev string:x32a>");
    return;
  }

  soundalias = getgameplaysfx(soundref);

  if(!isDefined(soundalias)) {
    return;
  }

  self playsoundtoplayer(soundalias, self, ent);
}