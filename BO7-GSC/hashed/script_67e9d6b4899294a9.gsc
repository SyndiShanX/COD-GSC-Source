/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_67e9d6b4899294a9.gsc
**********************************************/

#using scripts\mp\supers\supers.gsc;
#using scripts\mp\equipment\haywire.gsc;
#using scripts\common\functionals_utility.gsc;
#using scripts\common\ae_utility;
#using scripts\common\elevators;
#using scripts\common\interactive;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\challenges;
#using scripts\mp\emp_debuff;
#using scripts\mp\entityheadicons;
#using scripts\mp\playerhealth;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\weapons;

#namespace med_box;

function autoexec main() {
  utility::registersharedfunc(#"super_med_box", #"init", &medbox_init);
}

function medbox_init() {
  setdvarifuninitialized(@ "hash_f0fb5d0ed88ab0c1", 0.2);
  setdvarifuninitialized(@ "hash_8421e297e070a231", 15);
  setdvarifuninitialized(@ "hash_aab0b04330cc870b", 0);
  setdvarifuninitialized(@ "hash_8ed5cff8032a5943", 0);
  level.var_3a033a1118284ae2 = [];
  interactive::interactive_addusedcallback(&medbox_usedcallback, "equip_medbox");

  if(utility::issharedfuncdefined(#"team_utility", #"hash_5de02d9395de8621")) {
    [[utility::getsharedfunc(#"team_utility", #"hash_5de02d9395de8621")]](&function_c516833a2533dec4);
  }

  level._effect["vfx_iw9_fieldupgrades_ammobox_timeout"] = loadfxasset("vfx_iw9_fieldupgrades_ammobox_timeout");
  level._effect["vfx_jup_equip_medcrate_vignette"] = loadfxasset("vfx_jup_equip_medcrate_vignette");
  weapons::registerusedcallback("med_box", &medbox_used);
  utility::registersharedfunc(#"super_med_box", #"hash_90c3f112c54369ea", &medbox_used);
  utility::registersharedfunc(#"super_med_box", #"hash_215504b71852c2e7", &function_fdf8c421413d15cc);
  utility::registersharedfunc(#"super_med_box", #"hash_99bbb77633bdc9e1", &function_4d9e17f21dca6a58);
  utility::registersharedfunc(#"super_med_box", #"hash_1012369e7583af9a", &function_3078635e613294f7);
  level.super_med_box_initialized = 1;
}

function function_c516833a2533dec4(player) {
  foreach(medbox in level.var_3a033a1118284ae2) {
    if(isDefined(medbox)) {
      medbox function_8c3bf535fe0ce3c0(player);
    }
  }
}

function box_used_common_setup(grenade, equipmentname, superid, headicon) {
  grenade.var_2d412ee32d4a8a86 = 0;
  grenade endon(#"death");
  grenade.issuper = 1;
  staticsuperdata = level.superglobals.staticsuperdata[superid];
  grenade.superid = staticsuperdata.id;
  grenade.lifetime = staticsuperdata.bundle.lifetime;

  if(grenade.lifetime > 0) {
    grenade thread function_9052fd333c080033();
  }

  grenade thread function_7410bc998f46df51();
  grenade thread function_c94c670243b3222c(self);
  grenade waittill(#"missile_stuck", stuckto);

  if(isDefined(level.var_59abd25eeb5b2fed)) {
    canplant = grenade[[level.var_59abd25eeb5b2fed]]();

    if(!canplant) {
      if(utility::issharedfuncdefined(#"supers", #"refundsuper")) {
        self[[utility::getsharedfunc(#"supers", #"refundsuper")]]();
      }

      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"equipment/plant_failed");
      }

      grenade delete();
      return;
    }
  }

  grenade medbox_handlemovingplatforms(stuckto);
  grenade.bundle = supers::function_5ffd3dfa9cc1e8de(superid);

  if(utility::issharedfuncdefined(#"weapons", #"onequipmentplanted")) {
    self[[utility::getsharedfunc(#"weapons", #"onequipmentplanted")]](grenade, equipmentname, &medbox_destroy);
  }

  level.var_3a033a1118284ae2[grenade getentitynumber()] = grenade;
  grenade emp_debuff::set_apply_emp_callback(&medbox_empapplied);

  if(utility::issharedfuncdefined(#"emp", #"setemp_applied_callback")) {
    grenade[[utility::getsharedfunc(#"emp", #"setemp_applied_callback")]](&medbox_empapplied);
  }

  self.var_1f65e3259549ac47 = grenade;
  grenade haywire::function_7f69a1eb3d590f76(&function_8fda90a92adcc132);
  grenade function_a4ebfb83ec0621b9(&medbox_destroy);

  if(isDefined(level.elevators)) {
    foreach(elevators in level.elevators) {
      elevators thread elevators::isentitytouchingdoortrigger(grenade);
    }
  }

  if(!grenade.madedamageable) {
    grenade function_4eeb6c995433a1ed();
  }

  grenade.makedamageable = undefined;
  grenade setscriptablepartstate("visibility", "show", 0);
  wait 0;

  if(!game_utility::function_d3f8957534dc62af()) {
    grenade function_8188f901103a1b12(headicon);
  }

  wait 0.75;
  grenade setscriptablepartstate("effects", "plant", 0);
  grenade setscriptablepartstate("anims", "open", 0);
  wait grenade function_4fc3bd0b13939144();
  grenade setscriptablepartstate("beacon", "active", 0);
  grenade setscriptablepartstate("anims", "openIdle", 0);
}

function function_c94c670243b3222c(player) {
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

function medbox_used(grenade) {
  grenade endon(#"death");
  vfxtimeout = "vfx_iw9_fieldupgrades_ammobox_timeout";
  vfxbuff = "vfx_jup_equip_medcrate_vignette";
  equipname = "equip_medbox";
  supername = "super_med_box";
  headicon = "jup_hud_icon_equipment_med_box";
  usehint = self usinggamepad() ? &"equipment_hints/med_box_hold_use" : &"equipment_hints/med_box_press_use";

  if(isDefined(self.var_1f65e3259549ac47)) {
    self.var_1f65e3259549ac47 thread medbox_destroy(0);
  }

  grenade.timeoutvfxname = vfxtimeout;
  grenade.var_6df28cb7d62e41ae = vfxbuff;
  box_used_common_setup(grenade, equipname, supername, headicon);
  grenade medbox_makeusable(equipname, usehint);

  if(getdvarint(@ "hash_8ed5cff8032a5943") >= 1) {
    thread medbox_usedcallback(grenade, self);
  }

  challenges::function_a0936b0e5b4550f3(supername, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
}

function function_7410bc998f46df51(time) {
  self endon(#"death");
  self endon(#"missile_stuck");
  hideduration = getdvarfloat(@ "scr_support_box_proj_hide_duration", 0);
  self setscriptablepartstate("visibility", "hide", 0);
  wait hideduration;
  self.madedamageable = 1;
  function_4eeb6c995433a1ed();
  self setscriptablepartstate("visibility", "show", 0);
}

function medbox_unset() {
  if(true) {
    foreach(superequip in self.plantedsuperequip) {
      if(superequip.equipmentref == "equip_medbox") {
        superequip thread medbox_destroy(1);

        if(utility::issharedfuncdefined(#"weapons", #"removeequip")) {
          self[[utility::getsharedfunc(#"weapons", #"removeequip")]](superequip);
        }
      }
    }
  }
}

function medbox_destroy(immediate = !self.planted, wasdestroyed, var_4f1331fa70f48a8d) {
  timeoutvfxname = "vfx_iw9_fieldupgrades_ammobox_timeout";

  if(isDefined(self.timeoutvfxname)) {
    timeoutvfxname = self.timeoutvfxname;
  }

  closetime = 0;

  if(var_4f1331fa70f48a8d) {
    closetime = function_5735118eafc41473();
  }

  deletiondelay = 0;

  if(!immediate) {
    deletiondelay = 0.1;
  }

  thread medbox_delete(deletiondelay, wasdestroyed);
  moving_platform = undefined;
  fxoriginoffset = undefined;

  if(isDefined(self)) {
    fxorigin = self.origin;
    var_6978ba6f62479219 = self getlinkedparent();

    if(isDefined(var_6978ba6f62479219)) {
      moving_platform = var_6978ba6f62479219;
      fxoriginoffset = moving_platform.origin - fxorigin;
    }

    self setscriptablepartstate("beacon", "neutral", 0);
    self setscriptablepartstate("hacked", "neutral", 0);

    if(var_4f1331fa70f48a8d) {
      self setscriptablepartstate("anims", "close", 0);
      wait closetime;
      self setscriptablepartstate("anims", "closedIdle", 0);
      wait 1;
    }

    if(isent(moving_platform)) {
      fxorigin = moving_platform.origin - fxoriginoffset;
    }

    self setscriptablepartstate("effects", "destroy", 0);
  }
}

function medbox_delete(deletiondelay, wasdestroyed) {
  self notify(#"death");
  self.isdestroyed = 1;
  self setCanDamage(0);

  if(isDefined(self.owner)) {
    if(utility::issharedfuncdefined(#"weapons", #"removeequip")) {
      self.owner[[utility::getsharedfunc(#"weapons", #"removeequip")]](self);
    }
  }

  function_b25e90c0a1e6069d();
  medbox_makeunusable();
  supername = "super_med_box";

  if(supername == "super_med_box") {
    self.owner challenges::function_a0936b0e5b4550f3(supername, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), self.usedcount);
  }

  if(utility::issharedfuncdefined(#"dlog", #"hash_b3a02403c5fa01b2")) {
    [[utility::getsharedfunc(#"dlog", #"hash_b3a02403c5fa01b2")]](self.owner, self.superid, self.usedcount, istrue(wasdestroyed));
  }

  wait deletiondelay;
  self delete();
}

function medbox_makeusable(equipmentname, hintstring) {
  interactive::interactive_addusedcallbacktoentity(equipmentname);
  self.playersused = [];
  self.usedcount = 0;
  self makeusable();
  self setusepriority(-1);
  self enablemissilehint(1);
  self setCursorHint("HINT_NOICON");
  self setHintString(hintstring);
  self setuserange(128);
  self setuseholdduration("duration_short");
  self sethintrequiresholding(0);
  self sethinttag("tag_use");
  thread function_350f9cbde3706e30();
}

function medbox_makeunusable() {
  self notify(#"hash_80d33821bafdb90a");
  interactive::interactive_removeusedcallbackfromentity();
  self makeunusable();
  self.playersused = undefined;
}

function function_350f9cbde3706e30() {
  self endon(#"death");
  self endon(#"hash_80d33821bafdb90a");
  var_d94c20f799b7a19a = gettime();

  while(true) {
    if(gettime() >= var_d94c20f799b7a19a) {
      function_cece69a1c0545b1();
      var_d94c20f799b7a19a = gettime() + 150;
    }

    waitframe();
  }
}

function function_cece69a1c0545b1() {
  nearplayers = utility::playersnear(self.origin, 300);

  foreach(player in nearplayers) {
    if(isDefined(player)) {
      if(!function_cd5e2ab9ec5cfcb2(player)) {
        self disableplayeruse(player);
        continue;
      }

      self enableplayeruse(player);
    }
  }
}

function function_822df065063c813e() {
  foreach(player in self.playersused) {
    if(isDefined(player)) {
      entnum = player getentitynumber();

      if(!player::isreallyalive(player) && isDefined(self.playersused[entnum])) {
        self.playersused[entnum] = undefined;
        function_8c3bf535fe0ce3c0(player);
      }
    }
  }
}

function function_cd5e2ab9ec5cfcb2(player) {
  if(!player::isreallyalive(player)) {
    return false;
  }

  if(!player val::get("crate_use")) {
    return false;
  }

  if(isDefined(self.playersused[player getentitynumber()])) {
    return false;
  }

  if(player_utility::playersareenemies(player, self.owner)) {
    return false;
  }

  return true;
}

function function_a62b702bfc41b5b9(player) {
  if(!isDefined(self.equipmentref)) {
    assertmsg("<dev string:x24>");
    return;
  }

  function_a249cef3cca5e1da(player);
  thread function_c7407fb30d65b44();
  self.var_e372bc89347f7dfc = 1;
  return 1;
}

function function_a249cef3cca5e1da(player) {
  if(isDefined(player)) {
    player playsoundtoplayer("jup_med_box_use", player);
  }
}

function function_c7407fb30d65b44() {
  self endon(#"death");

  if(self.onuseanimplaying) {
    return;
  }

  self setscriptablepartstate("anims", "openUse", 0);
  self.onuseanimplaying = 1;
  wait function_98912d5378cbbe00();
  self setscriptablepartstate("anims", "openIdle", 0);
  self.onuseanimplaying = undefined;
}

function function_4eeb6c995433a1ed() {
  bundle = self.bundle;
  boxmaxhealth = 100;

  if(isDefined(bundle)) {
    boxmaxhealth = bundle.var_6053eea3c52fe381 ?? 100;
  }

  if(utility::issharedfuncdefined(#"damage", #"monitordamage")) {
    self thread[[utility::getsharedfunc(#"damage", #"monitordamage")]](boxmaxhealth, "hitequip", &function_509c020c895d3037, &functionals_utility::function_cdfa6ea614436cc);
  }
}

function function_509c020c895d3037(data) {
  function_43128b9b33c3ce1f(data.attacker);
  thread medbox_destroy(0, 1, 0);
}

function function_9009bd87a491eb85() {
  if(isDefined(self.outlineid)) {
    if(utility::issharedfuncdefined(#"outline", #"outlinedisable")) {
      [[utility::getsharedfunc(#"outline", #"outlinedisable")]](self.outlineid, self);
    }
  }
}

function function_8188f901103a1b12(headicon) {
  self.headiconbox = entityheadicons::setheadicon_singleimage([], headicon, 20, 1, 1000, 100, undefined, 1);
  self.headiconfaction = entityheadicons::setheadicon_equipment(self);
  function_a00cb8fac9d83923();
}

function function_b25e90c0a1e6069d() {
  if(isDefined(self.headiconbox)) {
    entityheadicons::setheadicon_deleteicon(self.headiconbox);
    self.headiconbox = undefined;
  }

  if(isDefined(self.headiconfaction)) {
    entityheadicons::setheadicon_deleteicon(self.headiconfaction);
    self.headiconfaction = undefined;
  }
}

function function_43128b9b33c3ce1f(attacker, fromemp) {
  if(!isDefined(self.owner) || player_utility::playersareenemies(self.owner, attacker)) {
    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](#"destroyed_equipment");

      if(fromemp) {
        var_c9f5190087459c78 = 1;
      }

      attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](#"destroyed_equipment", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, var_c9f5190087459c78);
    }
  }
}

function function_7b8479e2e41c8eb5(player, eventname, persstat, supername) {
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

function function_901a675cd7173094(data) {
  medbox_destroy(0);
}

function function_e0964d1539421305(data) {
  owner = self.owner;

  if(!isDefined(owner)) {
    return;
  }

  if(utility::issharedfuncdefined(#"player", #"getcurrentsuper")) {
    superinfo = owner[[utility::getsharedfunc(#"player", #"getcurrentsuper")]]();

    if(isDefined(superinfo) && level.allowsupers) {
      if(!self.var_e372bc89347f7dfc) {
        superinfo.wasrefunded = 1;

        if(utility::issharedfuncdefined(#"supers", #"setsuperbasepoints") && utility::issharedfuncdefined(#"supers", #"getsuperpointsneeded")) {
          owner[[utility::getsharedfunc(#"supers", #"setsuperbasepoints")]](owner[[utility::getsharedfunc(#"supers", #"getsuperpointsneeded")]]());
        }
      }
    }
  }

  medbox_destroy(0);
}

function medbox_handlemovingplatforms(stuckto) {
  data = spawnStruct();
  data.linkparent = stuckto;
  data.deathoverridecallback = &function_901a675cd7173094;
  data.invalidparentoverridecallback = &function_e0964d1539421305;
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

function function_9052fd333c080033() {
  self endon(#"death");
  function_d7f332ee4e7b9e62();

  if(isDefined(self) && !self.isdestroyed) {
    thread medbox_destroy(0);
  }
}

function function_d7f332ee4e7b9e62() {
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");
  self.owner endon(#"joined_spectators");
  level endon(#"game_ended");

  if(self.lifetime > 0) {
    if(utility::issharedfuncdefined(#"hostmigration", #"waitlongdurationwithpause")) {
      [[utility::getsharedfunc(#"hostmigration", #"waitlongdurationwithpause")]](self.lifetime);
    }
  }
}

function medbox_empapplied(data) {
  attacker = data.attacker;
  function_43128b9b33c3ce1f(attacker, 1);
  thread medbox_destroy(0);
}

function function_8fda90a92adcc132(data) {
  attacker = data.attacker;
  function_43128b9b33c3ce1f(attacker);
  thread medbox_destroy(0);
}

function function_a00cb8fac9d83923() {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      return;
    }

    function_8c3bf535fe0ce3c0(player);
  }
}

function function_8c3bf535fe0ce3c0(player) {
  if(!isDefined(self)) {
    return;
  }

  if(!isDefined(self.owner)) {
    return;
  }

  if(!isDefined(player)) {
    return;
  }

  idbox = self.headiconbox;

  if(!isDefined(idbox)) {
    return;
  }

  idfaction = self.headiconfaction;

  if(!isDefined(idfaction)) {
    return;
  }

  isfriendly = player_utility::isfriendly(self.owner.team, player);
  isused = isDefined(self.playersused) && isDefined(self.playersused[player getentitynumber()]);

  if(isfriendly && !isused) {
    entityheadicons::setheadicon_addclienttomask(idbox, player);
    entityheadicons::setheadicon_removeclientfrommask(idfaction, player);
    return;
  }

  if(isfriendly) {
    entityheadicons::setheadicon_removeclientfrommask(idbox, player);
    entityheadicons::setheadicon_addclienttomask(idfaction, player);
    return;
  }

  entityheadicons::setheadicon_removeclientfrommask(idbox, player);
  entityheadicons::setheadicon_removeclientfrommask(idfaction, player);
}

#using_animtree("scriptables");

function function_4fc3bd0b13939144() {
  return getanimlength(%wm_support_box_ground_open);
}

function function_98912d5378cbbe00() {
  return getanimlength(%wm_support_box_ground_idle_open_use);
}

function function_5735118eafc41473() {
  return getanimlength(%wm_support_box_ground_close);
}

function medbox_usedcallback(entity, player) {
  if(player.isjuggernaut && !isbrgamemode()) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/jugg_cannot_be_used");
    }

    return;
  }

  if(entity function_cd5e2ab9ec5cfcb2(player)) {
    usesuccessful = 0;
    eventname = undefined;
    persstat = undefined;
    supername = undefined;

    if(isDefined(entity.equipmentref)) {
      eventname = #"hash_7ebcf978472ab1f4";
      persstat = "medBoxUsed";
      supername = "super_med_box";

      if(getdvarint(@ "hash_aab0b04330cc870b") >= 1) {
        if(!entity.var_2d412ee32d4a8a86) {
          thread function_4b9c663e099cee85(entity, player);
          entity.var_2d412ee32d4a8a86 = 1;
        }
      }

      player.var_2fa0b0aec130a5f1 = getdvarfloat(@ "hash_f0fb5d0ed88ab0c1");
      player thread function_1387e137f6a33e62();
      usesuccessful = entity function_a62b702bfc41b5b9(player);

      if(usesuccessful) {
        entity.playersused[player getentitynumber()] = player;
        entity function_8c3bf535fe0ce3c0(player);
        entity function_7b8479e2e41c8eb5(player, eventname, persstat, supername);
      }
    }
  }
}

function function_a4ebfb83ec0621b9(callbackfunction) {
  self.elevatordoorsclosecallback = callbackfunction;
}

function function_1387e137f6a33e62() {
  self endon(#"medboxhealed");

  if(isDefined(self.var_2fa0b0aec130a5f1)) {
    self waittill(#"death_or_disconnect");
    self setscriptablepartstate("medBoxVfx", "off", 0);
    self.var_2fa0b0aec130a5f1 = undefined;
    self.var_34ef1f0b170c89ce = undefined;

    if(isDefined(self.var_6dbd23fe2dd5b33b)) {
      regendelay = getdvarfloat(@ "hash_f7ec6896361f0e48");
      playerhealth::function_fd91e6d94cab77e7("battleRage_beginSuper", regendelay);
    }

    self notify(#"medboxhealed");
  }
}

function function_3078635e613294f7() {
  self.var_34ef1f0b170c89ce = undefined;
  self setscriptablepartstate("medBoxVfx", "off", 0);
}

function function_4d9e17f21dca6a58() {
  if(isDefined(self.medboxhealed)) {
    var_6df28cb7d62e41ae = "vfx_jup_equip_medcrate_vignette";

    if(isDefined(self.var_6df28cb7d62e41ae)) {
      var_6df28cb7d62e41ae = self.var_6df28cb7d62e41ae;
    }

    self setclientomnvar("ui_med_box_effect_end", 0);
    self.medboxhealed = undefined;
  }
}

function function_fdf8c421413d15cc() {
  self setscriptablepartstate("medBoxVfx", "vfx_start", 0);
  self.var_34ef1f0b170c89ce = 1;
}

function function_4b9c663e099cee85(grenade, player) {
  teammates = player_utility::script_getplayersinradius(grenade.origin, 600, player.team, player);

  foreach(teammate in teammates) {
    if(isalive(teammate)) {
      teammate.var_2fa0b0aec130a5f1 = getdvarfloat(@ "hash_f0fb5d0ed88ab0c1");
      teammate thread function_1387e137f6a33e62();
      usesuccessful = grenade function_a62b702bfc41b5b9(teammate);

      if(usesuccessful) {
        grenade.playersused[teammate getentitynumber()] = teammate;
        grenade function_8c3bf535fe0ce3c0(teammate);
      }
    }
  }
}