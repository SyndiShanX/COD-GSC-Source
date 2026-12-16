/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_75101949899dfa98.gsc
**********************************************/

#using script_562c77a4eda834c6;
#using script_76a9469bdb2c8bb1;
#using scripts\common\devgui;

#namespace sprays;

function sprays_init() {
  level lui_game_event_aggregator::registeronluieventcallback(&spray_watcher);

  thread function_f90bc49cc2a05799();

  function_fc29b5b25f5f4065();
}

function spray_watcher(notification, slotindex) {
  if(notification === "use_spray") {
    assert(slotindex < 5, "<dev string:x24>" + slotindex + "<dev string:x42>" + 5);
    spray = self.var_c9e5effa7d1a03b2[slotindex];

    if(isDefined(spray)) {
      gestures::watchradialgestureactivation("radial_menu_selection_spray", spray);
      return;
    }

    assertmsg("<dev string:x63>" + slotindex + "<dev string:x84>");
  }
}

function function_437b5f4224c76e05() {
  if(isDefined(self.var_c9e5effa7d1a03b2)) {
    return;
  }

  self.var_c9e5effa7d1a03b2 = [];

  for(i = 0; i < 5; i++) {
    self.var_c9e5effa7d1a03b2[i] = function_9474d4c4b0b747f2(i);
  }
}

function function_fc29b5b25f5f4065() {
  if(isDefined(level.var_679930d4b0668529)) {
    return;
  }

  level.var_679930d4b0668529 = [];
  level.var_94a2c7b2dea5f763 = [];
  gamemodebundle = level.gamemodebundle;

  if(!isDefined(gamemodebundle.spraylist)) {
    return;
  }

  var_cae8eb56187566ff = getscriptbundle(gamemodebundle.spraylist);

  if(!isDefined(var_cae8eb56187566ff)) {
    return;
  }

  spraylist = var_cae8eb56187566ff.var_10257c3c5cd3d2ff;

  for(i = 0; i < spraylist.size; i++) {
    if(!isDefined(spraylist[i].spraybundle)) {
      continue;
    }

    spraybundle = getscriptbundlefieldvalues(spraylist[i].spraybundle, [#"spray", #"lootid"]);
    sprayref = spraybundle.spray;

    if(!isDefined(sprayref)) {
      continue;
    }

    level.var_679930d4b0668529[sprayref] = spraybundle.lootid;
    level.var_94a2c7b2dea5f763[spraybundle.lootid] = sprayref;

    sourcename = getxhashsourcename(sprayref);
    devgui::add_devgui_command("<dev string:xd5>" + sourcename, "<dev string:xe8>" + sourcename, i + 1);
  }
}

function function_9474d4c4b0b747f2(slot) {
  if(level.gamemodebundle.var_38512d10cd15416d) {
    if(!self hasplayerdata()) {
      return;
    }
  } else if(!self hasplayerdata()) {
    return;
  }

  spray = undefined;

  if(isPlayer(self)) {
    var_b5dcfabaea4399f5 = undefined;

    if(level.gamemodebundle.var_38512d10cd15416d) {
      var_b5dcfabaea4399f5 = self getplayerdata(level.loadoutsgroup, "customizations", "sprays", slot);

      if(isDefined(var_b5dcfabaea4399f5)) {
        if(isxhashasset(var_b5dcfabaea4399f5)) {
          if(var_b5dcfabaea4399f5 != % "" && var_b5dcfabaea4399f5 != % "none") {
            return var_b5dcfabaea4399f5;
          }
        } else if(var_b5dcfabaea4399f5 != 0) {
          return function_5144f9fc9e4d0fbc(var_b5dcfabaea4399f5);
        }
      }
    } else {
      var_b5dcfabaea4399f5 = self getplayerdata(level.loadoutsgroup, "customizationSetup", "sprayCustomization", "sprays", slot);

      if(isDefined(var_b5dcfabaea4399f5) && var_b5dcfabaea4399f5 != 0) {
        spray = function_5144f9fc9e4d0fbc(var_b5dcfabaea4399f5);
      }
    }
  }

  return spray;
}

function function_9034df6e577a38e8(sprayref) {
  var_7237854e3be197ca = level.var_679930d4b0668529[sprayref];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return 0;
}

function function_5144f9fc9e4d0fbc(var_b12feebbde11dfdc) {
  var_7237854e3be197ca = level.var_94a2c7b2dea5f763[var_b12feebbde11dfdc];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return "defaultspray";
}

function function_f90bc49cc2a05799() {
  setdevdvarifuninitialized(@ "spray_use", "<dev string:xf7>");

  while(true) {
    spray = getDvar(@ "spray_use", "<dev string:xf7>");

    if(spray != "<dev string:xf7>") {
      level.player gestures::watchradialgestureactivation("<dev string:xf8>", getxhashasset(spray));
      setdevdvar(@ "spray_use", "<dev string:xf7>");
    }

    wait 1;
  }
}

# /