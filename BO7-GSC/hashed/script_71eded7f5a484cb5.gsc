/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_71eded7f5a484cb5.gsc
**********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\common\equipment\haywire.gsc;
#using scripts\common\functionals_utility.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\ae_utility;
#using scripts\common\game_utility;
#using scripts\common\math;
#using scripts\common\omnvar_utility;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\emp_debuff;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\gametypes\common;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace capture_bot;

function autoexec main() {
  utility::registersharedfunc("super_capture_bot", #"init", &capturebot_init);
}

function capturebot_init() {
  level.var_c49c3986a3d5ca3f = [];

  if(utility::issharedfuncdefined(#"team_utility", #"hash_5de02d9395de8621")) {
    [[utility::getsharedfunc(#"team_utility", #"hash_5de02d9395de8621")]](&function_c24ba7299076f450);
  }

  capturebot_initdvars();

  if(level.var_e733d6b1c5d24799) {
    if(!isDefined(level.var_92f18b2d64c2fd53)) {
      level.var_92f18b2d64c2fd53 = [];
    }

    level.var_92f18b2d64c2fd53["capture_bot"] = &function_f9cb70d107a958cc;
  }

  utility::registersharedfunc("super_capture_bot", #"capturebot_used", &capturebot_used);
  utility::registersharedfunc("super_capture_bot", #"hash_baaacacdb1374929", &capturebot_setclaimants);
  utility::registersharedfunc("super_capture_bot", #"hash_d5e247f64c800e4c", &capturebot_getteamindex);
  utility::registersharedfunc("super_capture_bot", #"hash_b9b58f59fafcebed", &capturebot_getteamindex);
  utility::registersharedfunc("super_capture_bot", #"hash_c8ec3419268fe49e", &capturebot_getallcapturebotsforteam);
  weapons::registerusedcallback("capture_bot", &capturebot_used);
}

function capturebot_initdvars() {
  setdvarifuninitialized(@ "hash_df5f30944ffffafd", 1);
  level.var_e733d6b1c5d24799 = getdvarint(@ "hash_c5dbbc4cf9126008", 0) == 1;
}

function function_c24ba7299076f450(player) {
  foreach(capturebot in level.var_c49c3986a3d5ca3f) {
    if(isDefined(capturebot)) {
      capturebot function_50cf274cfbb31334(player);
    }
  }
}

function capturebot_used(grenade) {
  grenade endon(#"death");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self.var_14d2606cadb8941 = gettime();
  equipname = "equip_capture_bot";
  supername = "super_capture_bot";
  grenade.var_20fb6d9e02a1d35 = 1;
  grenade.var_b5ff937ea7459936 = &capturebot_shouldcaptureobjective;
  grenade endon(#"death");
  grenade thread function_c6d3bd05c6ce1b17();
  grenade setscriptablepartstate("visibility", "show", 0);
  grenade thread function_90f8f55ea7bbb508(self);
  grenade waittill(#"missile_stuck", stuckto);
  grenade capturebot_handlemovingplatforms(stuckto);
  grenade.issuper = 1;
  grenade.superid = level.superglobals.staticsuperdata[supername].id;
  grenade.bundle = supers_mp::function_5ffd3dfa9cc1e8de(supername);

  if(utility::issharedfuncdefined(#"weapons", #"onequipmentplanted")) {
    self[[utility::getsharedfunc(#"weapons", #"onequipmentplanted")]](grenade, equipname, &capturebot_destroy);
  }

  level.var_c49c3986a3d5ca3f[grenade getentitynumber()] = grenade;
  grenade emp_debuff::set_apply_emp_callback(&function_3b1804dd7ff5bbdf);

  if(level.killstreak_emp_initialized) {
    grenade.ksempapplycallback = &capturebot_empapplied;
  }

  if(level.killstreak_emp_initialized) {
    grenade.ksempclearcallback = &capturebot_empcleared;
  }

  grenade haywire::function_7f69a1eb3d590f76(&function_5aa7f11e47db9f9e);

  if(!grenade.madedamageable) {
    grenade function_82e11eac8d901951();
  }

  grenade.makedamageable = undefined;
  grenade function_c037f8c36323872a();
  grenade.var_f51e4f29526c7a57 = 0;
  grenade.var_d2b15d607da99c9c = 0;
  grenade.isempd = 0;
  grenade.hacksremaining = getdvarint(@ "hash_5aa813bbab6ce3", grenade.bundle.var_6650eb222ac96256);
  grenade thread function_7c980443abf00d84(getdvarfloat(@ "hash_553f589c514d1d1f", grenade.bundle.var_4c176e88258532c1) * getdvarfloat(@ "hash_553f589c514d1d1f", grenade.bundle.var_4c176e88258532c1));

  if(function_c4b3bc9d383c4c63()) {
    grenade thread function_d3c3766f5c989327();
  }

  challenges::function_a0936b0e5b4550f3("super_capture_bot", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
  grenade.headiconid = grenade entityheadicons::setheadicon_factionimage(0, 20, undefined, undefined, undefined, undefined, 1);
}

function function_90f8f55ea7bbb508(player) {
  self endon(#"death");
  self endon(#"missile_stuck");
  player endon(#"disconnect");
  msg = utility::waittill_any_timeout(2, "touching_platform");

  if(msg == "timeout") {
    return;
  }

  groundentity = undefined;
  ignoreents = vehicle_getarrayinradius(self.origin, 500, 500);
  ignoreents[ignoreents.size] = self;
  tracecontents = trace::create_contents(0, 1, 1, 1, 0, 1, 1, 0, 1);
  tracestart = self.origin;
  var_fbaf852c9cb6dff8 = -2000;
  traceend = self.origin + (0, 0, var_fbaf852c9cb6dff8);
  traceresults = trace::ray_trace(tracestart, traceend, ignoreents, tracecontents);

  if(traceresults["fraction"] < 1) {
    groundentity = traceresults["entity"];

    if(isDefined(groundentity)) {
      if(utility::function_c88d082fda96f51b(groundentity)) {
        self.origin = player.origin;
      }
    }
  }
}

function capturebot_unset() {
  if(false) {
    foreach(superequip in self.plantedsuperequip) {
      if(superequip.equipmentref == "equip_capture_bot") {
        superequip thread capturebot_destroy(1);

        if(utility::issharedfuncdefined(#"weapons", #"removeequip")) {
          self[[utility::getsharedfunc(#"weapons", #"removeequip")]](superequip);
        }
      }
    }
  }
}

function capturebot_destroy(immediate = !self.planted, wasdestroyed) {
  closetime = 0;
  deletiondelay = 0;

  if(!immediate) {
    closetime = function_8ee999f6b8054f5f() + function_a1fe20c045d914b9();
    deletiondelay = closetime + 0.1;
  } else {
    deletiondelay = 0.1;
  }

  if(isDefined(self.var_909df34646e279f6)) {
    if(utility::issharedfuncdefined(#"robj", #"hash_ed9ed634b7443e47")) {
      self.var_909df34646e279f6[[utility::getsharedfunc(#"robj", #"hash_ed9ed634b7443e47")]](self);
    }

    self.var_909df34646e279f6 = undefined;
  }

  moving_platform = undefined;
  fxoriginoffset = undefined;
  thread capturebot_delete(deletiondelay, wasdestroyed);

  if(isDefined(self)) {
    fxorigin = self.origin;
    fxforward = anglesToForward(self.angles);
    var_6978ba6f62479219 = self getlinkedparent();

    if(isDefined(var_6978ba6f62479219)) {
      moving_platform = var_6978ba6f62479219;
      fxoriginoffset = moving_platform.origin - fxorigin;
    }

    if(!immediate) {
      function_aa02fb0d7e02865f();
    }

    self setscriptablepartstate("destroy", "active", 0);

    if(isent(moving_platform)) {
      fxorigin = moving_platform.origin - fxoriginoffset;
    }
  }
}

function capturebot_delete(deletiondelay, wasdestroyed) {
  self notify(#"death");
  self.var_918f5731d316cbc = 1;
  wait deletiondelay;
  self.isdestroyed = 1;
  level.var_c49c3986a3d5ca3f[self getentitynumber()] = undefined;
  self setCanDamage(0);
  function_ce6a2c68079fa1db();

  if(isDefined(self.owner)) {
    if(utility::issharedfuncdefined(#"weapons", #"removeequip")) {
      self.owner[[utility::getsharedfunc(#"weapons", #"removeequip")]](self);
    }
  }

  self.exploding = 1;
  function_fa578f05f9df5a19();
  supername = "super_capture_bot";

  if(utility::issharedfuncdefined(#"dlog", #"hash_b3a02403c5fa01b2")) {
    [[utility::getsharedfunc(#"dlog", #"hash_b3a02403c5fa01b2")]](self.owner, self.superid, self.usedcount, istrue(wasdestroyed));
  }

  self.owner challenges::function_a0936b0e5b4550f3(supername, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), self.usedcount);
  self delete();
}

function capturebot_getteamindex(team) {
  assert(isDefined(team), "<dev string:x24>");
  teamindex = 0;

  if(level.teambased) {
    switch (team) {
      case #"hash_7c2d091e6337bf54":
        teamindex = 1;
        break;
      case #"hash_5f54b9bf7583687f":
        teamindex = 2;
        break;
      case #"hash_11f9d28d306ceab7":
        teamindex = 3;
        break;
    }
  }

  return teamindex;
}

function capturebot_setclaimants(team, var_e515a0ae4b64c0f, objidnum) {
  if(function_5631d1fdc1acf45()) {
    var_1f050dea06a149e1 = function_d122d55c7e42c221(objidnum);
    objectiveteamcount = "ui_objective_" + var_1f050dea06a149e1 + "_capture_bot_team_count";
    omnvar_utility::function_8b206c75cb7ad548(objectiveteamcount, 0, 8, var_e515a0ae4b64c0f[1]);
    omnvar_utility::function_8b206c75cb7ad548(objectiveteamcount, 8, 8, var_e515a0ae4b64c0f[2]);
    omnvar_utility::function_8b206c75cb7ad548(objectiveteamcount, 16, 8, var_e515a0ae4b64c0f[3]);
  }
}

function function_3d12880c8d315059(capturebotindex) {
  return capturebotindex == -1;
}

function function_d122d55c7e42c221(currindex) {
  var_30d8110b518fce06 = getomnvar("ui_objective_1_capture_bot_index");
  var_51dfeb74e094c8 = getomnvar("ui_objective_2_capture_bot_index");
  var_5f13c115bb60e4d7 = getomnvar("ui_objective_3_capture_bot_index");
  var_b803bf92f12794f4 = getomnvar("ui_objective_4_capture_bot_index");
  var_3681d2edcf6965bf = getomnvar("ui_objective_5_capture_bot_index");
  var_d79453323fb28898 = getomnvar("ui_objective_6_capture_bot_index");

  if(currindex == var_30d8110b518fce06 || function_3d12880c8d315059(var_30d8110b518fce06)) {
    if(function_3d12880c8d315059(var_30d8110b518fce06)) {
      setomnvar("ui_objective_1_capture_bot_index", currindex);
    }

    return 1;
  }

  if(currindex == var_51dfeb74e094c8 || function_3d12880c8d315059(var_51dfeb74e094c8)) {
    if(function_3d12880c8d315059(var_51dfeb74e094c8)) {
      setomnvar("ui_objective_2_capture_bot_index", currindex);
    }

    return 2;
  }

  if(currindex == var_5f13c115bb60e4d7 || function_3d12880c8d315059(var_5f13c115bb60e4d7)) {
    if(function_3d12880c8d315059(var_5f13c115bb60e4d7)) {
      setomnvar("ui_objective_3_capture_bot_index", currindex);
    }

    return 3;
  }

  if(currindex == var_b803bf92f12794f4 || function_3d12880c8d315059(var_b803bf92f12794f4)) {
    if(function_3d12880c8d315059(var_b803bf92f12794f4)) {
      setomnvar("ui_objective_4_capture_bot_index", currindex);
    }

    return 4;
  }

  if(currindex == var_3681d2edcf6965bf || function_3d12880c8d315059(var_3681d2edcf6965bf)) {
    if(function_3d12880c8d315059(var_3681d2edcf6965bf)) {
      setomnvar("ui_objective_5_capture_bot_index", currindex);
    }

    return 5;
  }

  if(currindex == var_d79453323fb28898 || function_3d12880c8d315059(var_d79453323fb28898)) {
    if(function_3d12880c8d315059(var_d79453323fb28898)) {
      setomnvar("ui_objective_6_capture_bot_index", currindex);
    }

    return 6;
  }

  assertmsg("<dev string:x45>");
  return;
}

function function_7c980443abf00d84(hackingdistsqr) {
  self endon(#"death");
  self endon(#"hash_ed533c7e3d14a71d");
  self.owner endon(#"death_or_disconnect");
  self.var_3a8327a8ee0d42ab = [];

  if(isDefined(self.bundle.var_2ce19badd1a04fc1)) {
    self.var_2ce19badd1a04fc1 = self.bundle.var_2ce19badd1a04fc1;
  } else {
    self.var_2ce19badd1a04fc1 = 0;
  }

  if(isDefined(self.bundle.var_3c946c644c7e42d2)) {
    self.var_3c946c644c7e42d2 = self.bundle.var_3c946c644c7e42d2;
  } else {
    self.var_3c946c644c7e42d2 = 0;
  }

  if(isDefined(self.bundle.var_9107b6642c837bf)) {
    self.var_9107b6642c837bf = self.bundle.var_9107b6642c837bf;
  } else {
    self.var_9107b6642c837bf = 0;
  }

  if(isDefined(self.var_d2b15d607da99c9c)) {
    while(!self.var_d2b15d607da99c9c) {
      equipmentarray = [[level.getactiveequipmentarray]]();
      killstreakarray = level.activekillstreaks;
      cameraarray = [];

      if(isDefined(level.deployable_cameras["tacticalCameraList"])) {
        foreach(team in level.teamnamelist) {
          if(team != self.owner.team) {
            cameraarray = arraycombineunique(cameraarray, level.deployable_cameras["tacticalCameraList"][team]);
          }
        }
      }

      activeobjects = arraycombineunique([], killstreakarray, equipmentarray, cameraarray);

      if(activeobjects.size == 0) {
        continue;
      }

      foreach(var_89b8fd06e1bf0064 in activeobjects) {
        if(!isDefined(var_89b8fd06e1bf0064)) {
          continue;
        }

        if(var_89b8fd06e1bf0064.exploding) {
          continue;
        }

        if(var_89b8fd06e1bf0064 == self) {
          continue;
        }

        if(function_c214be54ae46e3c4(var_89b8fd06e1bf0064)) {
          continue;
        }

        var_a3785fe74be4b403 = var_89b8fd06e1bf0064.owner;
        var_7abb8ea921e296dc = 1;

        if(var_7abb8ea921e296dc) {
          if(isDefined(var_a3785fe74be4b403) && !player_utility::playersareenemies(self.owner, var_a3785fe74be4b403)) {
            continue;
          }
        }

        if(distancesquared(var_89b8fd06e1bf0064.origin, self.origin) > hackingdistsqr) {
          continue;
        }

        var_96be281ac574cf5f = undefined;

        if(isDefined(var_89b8fd06e1bf0064.streakname)) {
          var_96be281ac574cf5f = var_89b8fd06e1bf0064.streakname;
        } else if(isDefined(var_89b8fd06e1bf0064.cameratype)) {
          var_96be281ac574cf5f = var_89b8fd06e1bf0064.cameratype;
        } else {
          if(isDefined(var_89b8fd06e1bf0064.weapon_name)) {
            var_96be281ac574cf5f = var_89b8fd06e1bf0064.weapon_name;
          }

          if(!isDefined(var_96be281ac574cf5f) && isDefined(var_89b8fd06e1bf0064.weapon_object)) {
            var_96be281ac574cf5f = var_89b8fd06e1bf0064.weapon_object.basename;
          }
        }

        if(isDefined(var_96be281ac574cf5f)) {
          switch (var_96be281ac574cf5f) {
            case #"hash_30c41b4430deef71":
              if(isDefined(var_89b8fd06e1bf0064.var_f51e4f29526c7a57)) {
                if(var_89b8fd06e1bf0064.isempd) {
                  if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
                    self.owner[[utility::getsharedfunc(#"player", #"doscoreevent")]]("capture_bot_unilateral_destruction");
                  }

                  var_89b8fd06e1bf0064 thread capturebot_destroy(1, 1);
                } else if(!var_89b8fd06e1bf0064.var_f51e4f29526c7a57) {
                  self.var_f51e4f29526c7a57 = 1;
                  self.var_d2b15d607da99c9c = 1;
                  var_89b8fd06e1bf0064.var_f51e4f29526c7a57 = 1;
                  var_89b8fd06e1bf0064.var_d2b15d607da99c9c = 1;
                  self.var_3a8327a8ee0d42ab[self.var_3a8327a8ee0d42ab.size] = var_89b8fd06e1bf0064.owner;
                  var_89b8fd06e1bf0064 thread function_e95f73f17d38caba(self.owner);
                }
              }

              break;
            case #"hash_14272647c44d6052":
            case #"hash_1a5a56a6fdfa6d6b":
            case #"hash_1e6066bc540fa0b1":
            case #"hash_435258fc47768fa7":
            case #"hash_4a85ee2b82965fe2":
            case #"hash_5e3fa526a48eaaa5":
            case #"hash_5e8f81314553dd36":
            case #"hash_6a2e4f9c54756dc7":
              if(var_89b8fd06e1bf0064 equipment_mp::function_15ea6ab148e09e8d(self)) {
                equipment_mp::function_c562b7d10b04136a(self);

                if(utility::issharedfuncdefined(#"equipment", #"hash_a31173b8db8c74c0")) {
                  self.hacksremaining--;
                  var_89b8fd06e1bf0064 thread[[utility::getsharedfunc(#"equipment", #"hash_a31173b8db8c74c0")]](self);

                  if(utility::issharedfuncdefined(#"outline", #"outlineenableforplayer")) {
                    [[utility::getsharedfunc(#"outline", #"outlineenableforplayer")]](var_89b8fd06e1bf0064, self.owner, "capture_bot", "equipment");
                  }
                }
              }

              break;
            case #"hash_d746f684beafad9f":
              if(utility::issharedfuncdefined(#"super_comm_scrambler", #"hash_82a81090faf777e0")) {
                self.hacksremaining--;
                onhackedcallback = utility::getsharedfunc(#"super_comm_scrambler", #"hash_82a81090faf777e0");
                var_89b8fd06e1bf0064 functionals_utility::function_763e09170b227f3(self.owner, "super_comm_scrambler", "capture_bot", onhackedcallback);
              }

              break;
            case #"hash_56ee829cc162271a":
            case #"hash_c46d19aa871781fa":
              if(getdvarint(@ "hash_497f584b55da1305", self.var_2ce19badd1a04fc1) == 1) {
                if(var_89b8fd06e1bf0064 equipment_mp::function_15ea6ab148e09e8d(self)) {
                  equipment_mp::function_c562b7d10b04136a(self);

                  if(utility::issharedfuncdefined(#"equipment", #"hash_a31173b8db8c74c0")) {
                    self.hacksremaining--;
                    var_89b8fd06e1bf0064 thread[[utility::getsharedfunc(#"equipment", #"hash_a31173b8db8c74c0")]](self);
                  }
                }
              }

              break;
            case #"hash_de91d496aad63a86":
              if(getdvarint(@ "hash_497f584b55da1305", self.var_2ce19badd1a04fc1) == 1) {
                if(utility::issharedfuncdefined(#"CAMERAS", #"hash_80de1f6532269c6d")) {
                  self.hacksremaining--;
                  var_89b8fd06e1bf0064 thread[[utility::getsharedfunc(#"CAMERAS", #"hash_80de1f6532269c6d")]](self.owner);
                }
              }

              break;
            case #"hash_b4a17c60413030e7":
              if(getdvarint(@ "hash_36d6aab0c3496454", self.var_3c946c644c7e42d2) == 1) {
                if(var_89b8fd06e1bf0064 equipment_mp::function_15ea6ab148e09e8d(self)) {
                  equipment_mp::function_c562b7d10b04136a(self);

                  if(utility::issharedfuncdefined(#"equipment", #"hash_a31173b8db8c74c0")) {
                    var_89b8fd06e1bf0064 thread[[utility::getsharedfunc(#"equipment", #"hash_a31173b8db8c74c0")]](self);
                    self.hacksremaining--;

                    if(utility::issharedfuncdefined(#"outline", #"outlineenableforplayer")) {
                      [[utility::getsharedfunc(#"outline", #"outlineenableforplayer")]](var_89b8fd06e1bf0064, self.owner, "capture_bot", "equipment");
                    }
                  }
                }
              }

              break;
            case #"hash_19dd9a3a4147e09e":
              if(getdvarint(@ "hash_97bedf9b3dc1501d", self.var_9107b6642c837bf) == 1) {
                if(utility::issharedfuncdefined(#"lrad", #"hash_94f5154f2f173a96")) {
                  self.hacksremaining--;
                  var_89b8fd06e1bf0064 thread[[utility::getsharedfunc(#"lrad", #"hash_94f5154f2f173a96")]](self.owner);

                  if(utility::issharedfuncdefined(#"outline", #"outlineenableforplayer")) {
                    [[utility::getsharedfunc(#"outline", #"outlineenableforplayer")]](var_89b8fd06e1bf0064, self.owner, "capture_bot", "equipment");
                  }
                }
              }

              break;
            case #"hash_b571a6187bf67f9e":
              if(getdvarint(@ "hash_97bedf9b3dc1501d", self.var_9107b6642c837bf) == 1) {
                if(utility::issharedfuncdefined(#"missile_turret", #"missile_turret_hack")) {
                  self.hacksremaining--;
                  var_89b8fd06e1bf0064 thread[[utility::getsharedfunc(#"missile_turret", #"missile_turret_hack")]](self.owner, var_89b8fd06e1bf0064.owner);

                  if(utility::issharedfuncdefined(#"outline", #"outlineenableforplayer")) {
                    [[utility::getsharedfunc(#"outline", #"outlineenableforplayer")]](var_89b8fd06e1bf0064, self.owner, "capture_bot", "equipment");
                  }
                }
              }

              break;
          }

          if(self.hacksremaining == 0) {
            self.var_d2b15d607da99c9c = 1;
          }
        }
      }

      if(isDefined(self.var_d2b15d607da99c9c)) {
        if(self.var_f51e4f29526c7a57) {
          thread function_f0487c54a7e5a53c(self.var_3a8327a8ee0d42ab);
        } else if(self.var_d2b15d607da99c9c) {
          thread capturebot_destroy(0);
        }
      }

      wait 0.25;
    }
  }
}

function function_d3c3766f5c989327() {
  self endon(#"death");

  switch (game_utility::getbasegametype()) {
    case #"hash_ca6516c10db2c95":
    case #"hash_6efb0f59a62300fb":
    case #"hash_a1313b745c17c07e":
    case #"hash_f4a9126c03d3385b":
    case #"hash_fa34c5f6bd6d4432":
    case #"hash_fa44d9f6bd7a2fa1":
      function_d69136dba7c866e8();
      self.var_57b273c971318b8f = 1;
      break;
    case #"hash_4d60179017f5a28a":
      if(isDefined(level.current_objectives)) {
        currobjs = level.current_objectives;

        foreach(currobj in currobjs) {
          if(utility::issharedfuncdefined(#"robj", #"hash_b2448f7c43494159")) {
            switch ([[utility::getsharedfunc(#"robj", #"hash_b2448f7c43494159")]](currobj)) {
              case #"hash_2daf318af0c70342":
              case #"hash_74d906400c48adf8":
                if(distancesquared(self.origin, currobj.curorigin) < 26406.2) {
                  if(getdvarint(@ "hash_df5f30944ffffafd") == 0) {
                    castcontents = physics_createcontents(["physicscontents_ainosight"]);
                    castresults = physics_raycast(self.origin, currobj.curorigin, castcontents, [self], 0, "physicsquery_closest", 1);

                    if(isDefined(castresults) && castresults.size > 0) {
                      if(isDefined(castresults[0]["entity"]) && isDefined(castresults[0]["entity"].script_gameobjectname) && castresults[0]["entity"].script_gameobjectname == "robj") {
                        function_603b96967a1a30f(currobj);
                        self.var_909df34646e279f6 = currobj;
                        self setscriptablepartstate("objective", "on_objective", 0);
                      } else {
                        self setscriptablepartstate("objective", "neutral", 0);
                      }
                    } else {
                      function_603b96967a1a30f(currobj);
                      self.var_909df34646e279f6 = currobj;
                      self setscriptablepartstate("objective", "on_objective", 0);
                    }
                  } else {
                    function_603b96967a1a30f(currobj);
                    self.var_909df34646e279f6 = currobj;
                    self setscriptablepartstate("objective", "on_objective", 0);
                  }
                } else {
                  self setscriptablepartstate("objective", "neutral", 0);
                  thread function_8d80ea95f03681d9();
                }

                break;
              case #"hash_fed0dfe3f74ac025":
                break;
              case #"hash_2916b409ed596650":
                break;
              default:
                break;
            }
          }
        }
      }

      self.var_57b273c971318b8f = 1;
      break;
    case #"hash_b9aaf1c4459d9a15":
      self.var_57b273c971318b8f = 1;
      break;
    default:
      break;
  }
}

function function_603b96967a1a30f(currentobjective) {
  if(utility::issharedfuncdefined(#"robj", #"setupnewcapturebot")) {
    currentobjective[[utility::getsharedfunc(#"robj", #"setupnewcapturebot")]](self);
  }
}

function function_281792bded1c21dc(obj) {
  self endon(#"death");
  wait(level.zoneendtime - gettime()) / 1000;

  while(function_3efc5453b97b55e6(obj)) {
    wait 0.2;
  }

  function_d69136dba7c866e8();
}

function function_d69136dba7c866e8() {
  aitype = undefined;

  if(level.var_e733d6b1c5d24799) {
    aitype_list = agent_utils::function_a1bcd6f672257d86("capture_bot");

    if(isDefined(aitype_list)) {
      assert(aitype_list.size == 1);

      if(aitype_list.size == 1) {
        aitype = aitype_list[0];
      }
    }
  }

  levelobjectives = level.objectives;

  if(isDefined(levelobjectives)) {
    foreach(obj in levelobjectives) {
      if(function_3efc5453b97b55e6(obj)) {
        if(game_utility::getbasegametype() == "koth" && obj.trigger getentitynumber() == level.futurezone.trigger getentitynumber() && function_639f70d28059dc72(obj)) {
          thread function_281792bded1c21dc(obj);
        }

        continue;
      }

      if(function_639f70d28059dc72(obj)) {
        function_eabbd598f631cd45(obj, aitype);
        break;
      }

      self.owner setclientomnvar("ui_owned_capture_bot_capturing", 0);
      self.owner setclientomnvar("ui_owned_capture_bot_index", 0);
      self setscriptablepartstate("objective", "neutral", 0);
    }
  }
}

function function_3efc5453b97b55e6(obj) {
  if(!isDefined(obj.trigger) || obj.trigger.trigger_off || isDefined(obj.cancontestclaim) && !obj.cancontestclaim) {
    return true;
  }

  return false;
}

function function_639f70d28059dc72(obj) {
  switch (game_utility::getbasegametype()) {
    case #"hash_f4a9126c03d3385b":
      if(isDefined(obj.flagmodel) && isDefined(obj.flagmodel.origin)) {
        domorigin = (obj.trigger.origin[0], obj.trigger.origin[1], obj.flagmodel.origin[2] - 10);
      } else {
        domorigin = obj.trigger.origin;
      }

      return math::pointvscylinder(self.origin, squared(obj.trigger.radius), obj.trigger.height + 10, domorigin, anglestoup(obj.trigger.angles));
    case #"hash_ca6516c10db2c95":
    case #"hash_6efb0f59a62300fb":
    case #"hash_a1313b745c17c07e":
    case #"hash_fa34c5f6bd6d4432":
    case #"hash_fa44d9f6bd7a2fa1":
      return self istouching(obj.trigger);
    default:
      return 0;
  }
}

function capturebot_shouldcaptureobjective(obj) {
  return !self.var_918f5731d316cbc && self.var_325b10d7c325f3b4 && !function_3efc5453b97b55e6(obj) && function_639f70d28059dc72(obj);
}

function function_eabbd598f631cd45(obj, aitype) {
  self.var_325b10d7c325f3b4 = 1;

  if(level.var_e733d6b1c5d24799) {
    if(utility::issharedfuncdefined(#"hash_b64337f6e6e7502f", #"hash_b0162154b29139b5")) {
      self.agent = self[[utility::getsharedfunc(#"hash_b64337f6e6e7502f", #"hash_b0162154b29139b5")]](aitype, self.origin, self.angles, self.owner.team);

      if(!isDefined(self.agent)) {
        return;
      }
    }

    if(utility::issharedfuncdefined(#"player", #"getuniqueid")) {
      self.agent.guid = self.agent[[utility::getsharedfunc(#"player", #"getuniqueid")]]();
    }

    self.agent.name = self.agent.guid;
    self.agent setentityowner(self.owner);
    self.agent.owner = self.owner;
    level notify(#"hash_84607bf4c2aa7767", self.agent);
  } else {
    if(!self.var_2b687e67457307) {
      self.pers = [];
      self.pers["team"] = self.owner.team;
      self.touchtriggers = [];
      self.guid = "CaptureBot" + self getentitynumber();
      self.objectivescaler = 1;
      self.clientid = self.owner.clientid;
      self.var_2b687e67457307 = 1;
    }

    thread capturebot_processtouchent(obj);
  }

  if(isDefined(obj.objectivekey)) {
    self.currenttargetobjid = obj.objectivekey;
    self.owner setclientomnvar("ui_owned_capture_bot_capturing", 1);
    self.owner setclientomnvar("ui_owned_capture_bot_index", obj.objidnum + 1);
    self.owner.var_e111c8f072108f5b = obj.objidnum;
  }

  self setscriptablepartstate("objective", "on_objective", 0);
}

function capturebot_processtouchent(obj) {
  self endon(#"death");
  self endon(#"hash_ded5d1246d00a0a1");

  while(capturebot_shouldcaptureobjective(obj)) {
    if(utility::issharedfuncdefined(#"game", #"processtouchent")) {
      obj utility::callsharedfunc(#"game", #"processtouchent", self, obj.entnum);
    }

    waitframe();
  }
}

function function_8d80ea95f03681d9() {
  self endon(#"death");
  level waittill(#"hash_bfa9f71bd4fcaa4d");

  if(isDefined(level.current_objectives)) {
    currobjs = level.current_objectives;

    foreach(currobj in currobjs) {
      if(utility::issharedfuncdefined(#"robj", #"hash_b2448f7c43494159")) {
        switch ([[utility::getsharedfunc(#"robj", #"hash_b2448f7c43494159")]](currobj)) {
          case #"hash_2daf318af0c70342":
          case #"hash_74d906400c48adf8":
            if(distancesquared(self.origin, currobj.trigger.origin) < 26406.2) {
              function_603b96967a1a30f(currobj);
              self.var_909df34646e279f6 = currobj;
              self setscriptablepartstate("objective", "on_objective", 0);
            } else {
              thread function_8d80ea95f03681d9();
              self setscriptablepartstate("objective", "neutral", 0);
            }

            break;
          case #"hash_fed0dfe3f74ac025":
            break;
          case #"hash_2916b409ed596650":
            break;
          default:
            break;
        }
      }
    }
  }
}

function function_c4b3bc9d383c4c63() {
  switch (game_utility::getbasegametype()) {
    case #"hash_ca6516c10db2c95":
    case #"hash_4d60179017f5a28a":
    case #"hash_6efb0f59a62300fb":
    case #"hash_a1313b745c17c07e":
    case #"hash_b9aaf1c4459d9a15":
    case #"hash_f4a9126c03d3385b":
    case #"hash_fa34c5f6bd6d4432":
    case #"hash_fa44d9f6bd7a2fa1":
      return 1;
    default:
      return 0;
  }
}

function function_5631d1fdc1acf45() {
  switch (game_utility::getbasegametype()) {
    case #"hash_ca6516c10db2c95":
    case #"hash_4d60179017f5a28a":
    case #"hash_6efb0f59a62300fb":
    case #"hash_a1313b745c17c07e":
    case #"hash_b9aaf1c4459d9a15":
    case #"hash_f4a9126c03d3385b":
    case #"hash_fa34c5f6bd6d4432":
    case #"hash_fa44d9f6bd7a2fa1":
      return 1;
    default:
      return 0;
  }
}

function function_c214be54ae46e3c4(var_89b8fd06e1bf0064) {
  var_96be281ac574cf5f = undefined;

  if(isDefined(var_89b8fd06e1bf0064.streakname)) {
    var_96be281ac574cf5f = var_89b8fd06e1bf0064.streakname;
  } else if(isDefined(var_89b8fd06e1bf0064.cameratype)) {
    var_96be281ac574cf5f = var_89b8fd06e1bf0064.cameratype;
  } else {
    if(isDefined(var_89b8fd06e1bf0064.weapon_name)) {
      var_96be281ac574cf5f = var_89b8fd06e1bf0064.weapon_name;
    }

    if(!isDefined(var_96be281ac574cf5f) && isDefined(var_89b8fd06e1bf0064.weapon_object)) {
      var_96be281ac574cf5f = var_89b8fd06e1bf0064.weapon_object.basename;
    }
  }

  if(isDefined(var_96be281ac574cf5f)) {
    switch (var_96be281ac574cf5f) {
      case #"hash_b4a17c60413030e7":
        if(getdvarint(@ "hash_36d6aab0c3496454", self.var_3c946c644c7e42d2) == 1) {
          return false;
        } else {
          return true;
        }

        break;
      case #"hash_56ee829cc162271a":
      case #"hash_c46d19aa871781fa":
        if(getdvarint(@ "hash_497f584b55da1305", self.var_2ce19badd1a04fc1) == 1) {
          return false;
        } else {
          return true;
        }

        break;
      case #"hash_de91d496aad63a86":
        if(getdvarint(@ "hash_497f584b55da1305", self.var_2ce19badd1a04fc1) == 1) {
          return false;
        } else {
          return true;
        }

        break;
      case #"hash_19dd9a3a4147e09e":
      case #"hash_b571a6187bf67f9e":
        if(getdvarint(@ "hash_97bedf9b3dc1501d", self.var_9107b6642c837bf) == 1) {
          return false;
        } else {
          return true;
        }

        break;
      default:
        return false;
    }
  }

  return true;
}

function function_82e11eac8d901951() {
  bundle = self.bundle;
  boxmaxhealth = 100;

  if(isDefined(bundle)) {
    boxmaxhealth = bundle.maxhealth ?? 100;
  }

  if(utility::issharedfuncdefined(#"damage", #"monitordamage")) {
    self thread[[utility::getsharedfunc(#"damage", #"monitordamage")]](boxmaxhealth, "hitequip", &function_24c4f7ef45e9537b, &functionals_utility::function_cdfa6ea614436cc);
  }
}

function function_24c4f7ef45e9537b(data) {
  function_418e73746ffce5cb(data.attacker);
  thread capturebot_destroy(1, 1);
}

function function_2ed99c35fecd32c1() {
  if(isDefined(self.outlineid)) {
    if(utility::issharedfuncdefined(#"outline", #"outlinedisable")) {
      [[utility::getsharedfunc(#"outline", #"outlinedisable")]](self.outlineid, self);
    }
  }
}

function function_fa578f05f9df5a19() {
  if(isDefined(self.headiconid)) {
    entityheadicons::setheadicon_deleteicon(self.headiconid);
    self.headiconid = undefined;
  }

  if(isDefined(self.headiconfaction)) {
    entityheadicons::setheadicon_deleteicon(self.headiconfaction);
    self.headiconfaction = undefined;
  }
}

function function_418e73746ffce5cb(attacker) {
  if(!isDefined(self.owner) || player_utility::playersareenemies(self.owner, attacker)) {
    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](#"destroyed_equipment");
    }
  }
}

function function_318a288a6d5fed21(player, eventname, persstat, supername) {
  if(isDefined(self.owner) && !player_utility::playersareenemies(self.owner, player)) {
    if(self.owner != player) {
      if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
        self.owner thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](eventname);
      }
    }

    if(utility::issharedfuncdefined(#"pers", #"incpersstat")) {
      self.owner[[utility::getsharedfunc(#"pers", #"incpersstat")]](persstat, 1);
    }

    if(utility::issharedfuncdefined(#"supers", #"hash_fc677b6b2e7fd6bf")) {
      self.owner[[utility::getsharedfunc(#"supers", #"hash_fc677b6b2e7fd6bf")]](supername);
    }

    self.usedcount++;
  }
}

function function_62983275dd2d5c38(data) {
  capturebot_destroy(1);
}

function function_76f26a0bf4280181(data) {
  owner = self.owner;

  if(!isDefined(owner)) {
    return;
  }

  superinfo = undefined;

  if(utility::issharedfuncdefined(#"player", #"getcurrentsuper")) {
    superinfo = owner[[utility::getsharedfunc(#"player", #"getcurrentsuper")]]();
  }

  if(isDefined(superinfo) && level.allowsupers) {
    superinfo.wasrefunded = 1;

    if(utility::issharedfuncdefined(#"supers", #"getsuperpointsneeded") && utility::issharedfuncdefined(#"supers", #"setsuperbasepoints")) {
      owner[[utility::getsharedfunc(#"supers", #"setsuperbasepoints")]](owner[[utility::getsharedfunc(#"supers", #"getsuperpointsneeded")]]());
    }
  }

  capturebot_destroy(1);
}

function capturebot_handlemovingplatforms(stuckto) {
  data = spawnStruct();
  data.linkparent = stuckto;
  data.deathoverridecallback = &function_62983275dd2d5c38;
  data.invalidparentoverridecallback = &function_76f26a0bf4280181;
  data.endonstring = "death";
  data.validateaccuratetouching = 1;

  if(isDefined(stuckto) && utility::function_c88d082fda96f51b(stuckto)) {
    data.var_f07590e06f628942 = 1;
    self setmissileantilagged(1);
  }

  if(utility::issharedfuncdefined(#"game", #"handlemovingplatforms")) {
    self thread[[utility::getsharedfunc(#"game", #"handlemovingplatforms")]](data);
  }
}

function function_c6d3bd05c6ce1b17() {
  self endon(#"death");
  function_f1012b4469e09fee();

  if(isDefined(self) && !self.isdestroyed) {
    thread capturebot_destroy(1);
  }
}

function function_f1012b4469e09fee() {
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");
  self.owner endon(#"joined_spectators");
  level endon(#"game_ended");

  if(utility::issharedfuncdefined(#"hostmigration", #"waitlongdurationwithpause")) {
    [[utility::getsharedfunc(#"hostmigration", #"waitlongdurationwithpause")]](getdvarfloat(@ "hash_68780fdf22059a6f", supers_mp::function_5ffd3dfa9cc1e8de("super_capture_bot").maxlifetime));
  }
}

function function_3b1804dd7ff5bbdf(data) {
  data.victim endon(#"death");
  data.victim endon(#"destroyed");
  function_ae8f95342f6a49c(data);
  wait getdvarfloat(@ "hash_c98fb670dab45239", self.bundle.var_26cc3f38c9195566);
  function_975495977932709f(data);
}

function capturebot_empapplied(data) {
  data.victim endon(#"death");
  data.victim endon(#"destroyed");
  function_ae8f95342f6a49c(data);
}

function capturebot_empcleared(data) {
  function_975495977932709f(data);
}

function function_ae8f95342f6a49c(data) {
  if(isDefined(data.attacker)) {
    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      data.attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]]("disabled_capture_bot", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, 1);
    }
  }

  self.isempd = 1;
  data.victim notify(#"hash_ed533c7e3d14a71d");
  function_ce6a2c68079fa1db();
  data.victim function_aa02fb0d7e02865f();
}

function function_975495977932709f(data) {
  data.victim function_c037f8c36323872a();
  self.isempd = 0;
  data.victim thread function_7c980443abf00d84(getdvarfloat(@ "hash_553f589c514d1d1f", self.bundle.var_4c176e88258532c1) * getdvarfloat(@ "hash_553f589c514d1d1f", self.bundle.var_4c176e88258532c1));

  if(function_c4b3bc9d383c4c63()) {
    data.victim thread function_d3c3766f5c989327();
  }
}

function function_5aa7f11e47db9f9e(data) {
  attacker = data.attacker;
  function_418e73746ffce5cb(attacker);
  thread capturebot_destroy(1);
}

function function_aa02fb0d7e02865f() {
  self setscriptablepartstate("objective", "neutral", 0);
  self setscriptablepartstate("activate", "neutral", 0);
  self setscriptablepartstate("active", "neutral", 0);
  self setscriptablepartstate("deactivate", "deactivate", 0);
  wait function_8ee999f6b8054f5f();
  self setscriptablepartstate("inactive", "inactive", 0);
  wait function_a1fe20c045d914b9();
}

function function_c037f8c36323872a() {
  self setscriptablepartstate("deactivate", "neutral", 0);
  self setscriptablepartstate("inactive", "neutral", 0);
  self setscriptablepartstate("activate", "activate", 0);
  wait function_9fbf769b9314499b();
  self setscriptablepartstate("active", "active", 0);
  wait function_39fda5abe05dcbdd();
}

function function_ce6a2c68079fa1db() {
  if(level.var_e733d6b1c5d24799 && isDefined(self.agent)) {
    if(utility::issharedfuncdefined(#"hash_b64337f6e6e7502f", #"deactivateagent")) {
      self.agent[[utility::getsharedfunc(#"hash_b64337f6e6e7502f", #"deactivateagent")]]();
    }

    self.agent.nocorpse = 1;
    self.agent kill();
    self.agent = undefined;
  }

  self notify(#"hash_ded5d1246d00a0a1");

  if(isDefined(self.var_325b10d7c325f3b4)) {
    self.var_325b10d7c325f3b4 = undefined;
  }

  if(isDefined(self.currenttargetobjid)) {
    self.currenttargetobjid = undefined;
  }

  if(self.var_57b273c971318b8f) {
    self.var_57b273c971318b8f = 0;
  }

  if(isDefined(self.owner)) {
    if(function_5631d1fdc1acf45()) {
      var_703b45cfa2c746c7 = self.owner getclientomnvar("ui_owned_capture_bot_index");

      if(var_703b45cfa2c746c7 > 0) {
        omnvarindex = function_d122d55c7e42c221(var_703b45cfa2c746c7);
        teamindex = capturebot_getteamindex(self.owner.team);

        if(teamindex > 0) {
          omnvar = "ui_objective_" + omnvarindex + "_capture_bot_team_count";
          oldval = omnvar_utility::function_764bc2ee92370f4c(omnvar, (omnvarindex - 1) * 8, 8);

          if(oldval > 0) {
            omnvar_utility::function_8b206c75cb7ad548(omnvar, (omnvarindex - 1) * 8, 8, oldval - 1);
          }
        }
      }

      self.owner setclientomnvar("ui_owned_capture_bot_index", 0);
      self.owner setclientomnvar("ui_owned_capture_bot_capturing", 0);
    }
  }
}

function function_e95f73f17d38caba(attacker) {
  if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
    attacker[[utility::getsharedfunc(#"player", #"doscoreevent")]]("capture_bot_mutual_destruction");
  }

  thread capturebot_destroy(0);
}

function function_f0487c54a7e5a53c(attackerlist) {
  foreach(attacker in attackerlist) {
    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      attacker[[utility::getsharedfunc(#"player", #"doscoreevent")]]("capture_bot_mutual_destruction");
    }
  }

  thread capturebot_destroy(0);
}

function function_528d53b0c3d34667() {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      return;
    }

    function_50cf274cfbb31334(player);
  }
}

function function_50cf274cfbb31334(player) {
  if(!isDefined(self)) {
    return;
  }

  if(!isDefined(self.owner)) {
    return;
  }

  if(!isDefined(player)) {
    return;
  }

  idfaction = self.headiconfaction;

  if(!isDefined(idfaction)) {
    return;
  }

  isfriendly = player_utility::isfriendly(self.owner.team, player);
  isused = isDefined(self.playersused) && isDefined(self.playersused[player getentitynumber()]);

  if(isfriendly && !isused) {
    entityheadicons::setheadicon_removeclientfrommask(idfaction, player);
    return;
  }

  if(isfriendly) {
    entityheadicons::setheadicon_addclienttomask(idfaction, player);
    return;
  }

  entityheadicons::setheadicon_removeclientfrommask(idfaction, player);
}

function function_f9cb70d107a958cc() {
  self.pers = [];
  self.hasdied = 0;
  self.isactive = 0;
  self.isagent = 1;
  self.movespeedscaler = undefined;

  if(common::function_8ff835bf23198a0("moveSpeedScaler")) {
    common::function_d85a92c557ea5a52("moveSpeedScaler");
  }

  self.avoidkillstreakonspawntimer = undefined;
  self.touchtriggers = undefined;
  self.carryobject = undefined;
  self.canpickupobject = undefined;
  self.guid = undefined;
  self.name = undefined;
  self.sessionteam = self.team;
  self.sessionstate = "playing";
  self.shieldbullethits = 0;
  self.recentshieldxp = 0;
  self.agent_gameparticipant = 1;
  self.agent_teamparticipant = 1;
  self.var_c6ac93c72ca9ad5e = 1;
  self.objectivescaler = 1;

  if(utility::issharedfuncdefined(#"player", #"hash_19068109bf82667c")) {
    self[[utility::getsharedfunc(#"player", #"hash_19068109bf82667c")]]();
  }

  namespace_e4660467b9c59405::addtoparticipantsarray();
  self setsolid(0);
  self hide();
  self.candamage = 0;
  self.ballowexecutions = 0;
  self.ignoreme = 1;
  self.candocombat = 0;
  self.canmove = 0;
  self.cannotmelee = 1;
  self.isvisible = 0;
}

function capturebot_getallcapturebotsforteam(team, var_e3fd0d48c967aea1) {
  result = [];

  if(isDefined(level.var_c49c3986a3d5ca3f)) {
    foreach(capturebot in level.var_c49c3986a3d5ca3f) {
      if(capturebot.owner.team == team) {
        if(!var_e3fd0d48c967aea1 || capturebot.var_57b273c971318b8f) {
          result = arraycombineunique(result, [capturebot]);
        }
      }
    }
  }

  return result;
}

#using_animtree("capture_bot");

function function_9fbf769b9314499b() {
  return getanimlength(%wm_capturebot_ground_open);
}

function function_8ee999f6b8054f5f() {
  return getanimlength(%wm_capturebot_ground_close);
}

function function_a1fe20c045d914b9() {
  return getanimlength(%wm_capturebot_ground_idle_closed);
}

function function_39fda5abe05dcbdd() {
  return getanimlength(%wm_capturebot_ground_idle_open);
}