/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\callouts.gsc
**************************************/

#using script_353e34c229ca1589;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;

#namespace callouts;

function init() {
  if(!level.gametypebundle.var_e71d2fb08c4ca448) {
    return;
  }

  level.calloutglobals = spawnStruct();
  var_581dd667f45f2d16 = getdvarint(@ "bg_compassregions_enabled", 1);

  if(var_581dd667f45f2d16) {
    var_7155b217356dab2d = game_utility_mp::function_3e2a0e4a5bf03624();
    var_46671f231be8e83f = "mp/compass_regions/" + "compassregions_" + level.mapname + "_poi_regions" + ".csv";
    var_4c977f609fc71e95 = "mp/compass_regions/" + "compassregions_" + level.mapname + "_" + var_7155b217356dab2d + "_poi_regions" + ".csv";
    function_d451ed5980378d2(var_4c977f609fc71e95, var_46671f231be8e83f, 1);
  }

  level.calloutglobals.var_e3610645ced210b2 = var_581dd667f45f2d16 && function_989729b41cc7d6f7(1);

  if(!level.calloutglobals.var_e3610645ced210b2) {
    mapinfo = getmapscriptbundle();

    if(isDefined(mapinfo)) {
      level.calloutglobals.calloutlist = [];

      for(idx = 0; idx < mapinfo.calloutlist.size; idx++) {
        level.calloutglobals.calloutlist[level.calloutglobals.calloutlist.size] = mapinfo.calloutlist[idx].variant_object;
      }
    } else {
      println("<dev string:x24>");
    }
  }

  function_2e65ecb10b555546();

  if(!level.calloutglobals.var_e3610645ced210b2 && !isDefined(level.calloutglobals.calloutlist) && !isDefined(level.calloutglobals.callouttable)) {
    return;
  }

  function_2878d3deabf9e83d();

  if(isbrgamemode() && getdvarint(@ "hash_e4187d1543c7477e", 0) == 0) {
    return;
  }

  function_e015e9eaea91880c();
  thread monitorplayers();
}

function private function_2e65ecb10b555546() {
  globals = level.calloutglobals;
  globals.var_53e9af0664d65512 = [];
  globals.areaidmap = [];
  globals.areaidmap["none"] = -1;
}

function private function_2878d3deabf9e83d() {
  globals = level.calloutglobals;

  if(globals.var_e3610645ced210b2) {
    sitecount = function_fd6ceee336caaf26(1);

    for(siteidx = 0; siteidx < sitecount; siteidx++) {
      site = function_e1b7d58d23ea03ff(1, siteidx);
      region = function_ba8494ae1c952908(1, site.region);
      ref = region.name + " site_" + siteidx;
      assert(!isDefined(globals.areaidmap[ref]), "<dev string:x54>" + ref + "<dev string:x62>" + level.mapname);
      globals.areaidmap[ref] = site.region;
      globals.var_53e9af0664d65512[siteidx] = ref;
    }

    return;
  }

  if(isDefined(level.calloutglobals.calloutlist)) {
    for(idx = 0; idx < level.calloutglobals.calloutlist.size; idx++) {
      type = level.calloutglobals.calloutlist[idx].type;

      if(type != "area") {
        continue;
      }

      ref = level.calloutglobals.calloutlist[idx].calloutref;
      assert(!isDefined(globals.areaidmap[ref]), "<dev string:x54>" + ref + "<dev string:x62>" + level.mapname);
      globals.areaidmap[ref] = idx;
    }

    return;
  }

  if(isDefined(level.calloutglobals.callouttable) && tableexists(level.calloutglobals.callouttable)) {
    for(row = 0; true; row++) {
      id = tablelookupbyrow(level.calloutglobals.callouttable, row, 0);

      if(!isDefined(id) || id == "") {
        break;
      }

      id = int(id);
      type = tablelookupbyrow(level.calloutglobals.callouttable, row, 3);

      if(type != "area") {
        continue;
      }

      ref = tablelookupbyrow(level.calloutglobals.callouttable, row, 1);
      assert(!isDefined(globals.areaidmap[ref]), "<dev string:x54>" + ref + "<dev string:x7a>" + level.calloutglobals.callouttable);
      globals.areaidmap[ref] = id;
    }
  }
}

function private function_e015e9eaea91880c() {
  if(!level.calloutglobals.var_e3610645ced210b2) {
    level.calloutglobals.areatriggers = getEntArray("callout_area", #targetname);

    foreach(areatrigger in level.calloutglobals.areatriggers) {
      areatrigger thread function_ed9f34b1194d2b5();
    }
  }
}

function private monitorplayers() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"connected", player);
    player thread clearcalloutareaondeath();
    player setplayercalloutarea("none");

    if(level.gamemodebundle.var_ab0f3380d917e074) {
      player callback::add("zone_changed", &function_50102e6d6b9832c9);
    }

    if(level.calloutglobals.var_e3610645ced210b2) {
      player thread function_b3589f847de7bf06();
    }
  }
}

function private function_ed9f34b1194d2b5() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger", player);

    if(isPlayer(player.owner)) {
      player = player.owner;
    }

    if(!isPlayer(player)) {
      continue;
    }

    player setplayercalloutarea(self.script_noteworthy, self);
  }
}

function private function_b3589f847de7bf06() {
  assert(level.calloutglobals.var_e3610645ced210b2);
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  player = self;
  globals = level.calloutglobals;
  clientnum = player getentitynumber();

  while(gettime() / level.frameduration % 5 != clientnum % 5) {
    waitframe();
  }

  while(true) {
    siteidx = function_2d6761e072b4e500(1, player.origin);
    ref = "none";

    if(isDefined(siteidx)) {
      ref = globals.var_53e9af0664d65512[siteidx];
    }

    areaid = globals.areaidmap[ref];

    if(!isDefined(player.calloutarea) || areaid != globals.areaidmap[player.calloutarea]) {
      player setplayercalloutarea(ref);
    }

    wait level.framedurationseconds * 5;
  }
}

function setplayercalloutarea(calloutref, trigger) {
  if(!isDefined(self)) {
    return;
  }

  if(!isDefined(calloutref)) {
    return;
  }

  if(self.calloutarea == calloutref) {
    return;
  }

  if(!isbrgamemode()) {
    if(isDefined(self.calloutarea) && calloutref != "none" && self.calloutarea != "none") {
      return;
    }
  }

  self.calloutarea = calloutref;

  if(isDefined(trigger)) {
    thread watchplayerleavingcalloutarea(trigger, trigger.script_noteworthy);
  }

  areaid = level.calloutglobals.areaidmap[calloutref];

  if(isDefined(areaid)) {
    self setclientomnvar("ui_callout_area_id", areaid);

    if(level.codcasterenabled) {
      spectators = player::get_players_watching(1, 0);

      foreach(spectator in spectators) {
        if(spectator iscodcaster()) {
          spectator setclientomnvar("ui_callout_area_id", areaid);
        }
      }
    }

    return;
  }

  if(calloutref != "none") {
    assertmsg("<dev string:x8d>" + calloutref + "<dev string:x9c>" + level.mapname);
  }
}

function private watchplayerleavingcalloutarea(areatrigger, calloutref) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(true) {
    if(self.calloutarea != calloutref) {
      return;
    }

    if(!self istouching(areatrigger)) {
      setplayercalloutarea("none");
      return;
    }

    wait 0.5;
  }
}

function private clearcalloutareaondeath() {
  self endon(#"disconnect");

  while(true) {
    self waittill(#"death");
    setplayercalloutarea("none");
  }
}

function function_50102e6d6b9832c9(params) {
  if(isDefined(params.zone_struct) && isDefined(params.zone_struct.display_name)) {
    setplayercalloutarea("none");
    setplayercalloutarea(params.zone_struct.display_name);
  }
}

function function_69298682a76ef6c5(object) {
  assert(isDefined(object.origin));
  globals = level.calloutglobals;
  ref = "none";

  if(globals.var_e3610645ced210b2) {
    siteidx = function_2d6761e072b4e500(1, object.origin);

    if(isDefined(siteidx)) {
      ref = globals.var_53e9af0664d65512[siteidx];
    }
  } else if(isDefined(level.calloutglobals.areatriggers)) {
    var_275d609c68e26c32 = 3.40282e+38;

    foreach(areatrigger in level.calloutglobals.areatriggers) {
      if(object istouching(areatrigger)) {
        distance_squared = distancesquared(object.origin, areatrigger.origin);

        if(var_275d609c68e26c32 > distance_squared) {
          var_275d609c68e26c32 = distance_squared;
          ref = areatrigger.script_noteworthy;
        }
      }
    }
  }

  return globals.areaidmap[ref];
}

function function_9a41f54921665d99(position) {
  globals = level.calloutglobals;
  ref = "none";

  if(globals.var_e3610645ced210b2) {
    siteidx = function_2d6761e072b4e500(1, position);

    if(isDefined(siteidx)) {
      ref = globals.var_53e9af0664d65512[siteidx];
    }
  } else if(isDefined(level.calloutglobals.areatriggers)) {
    var_275d609c68e26c32 = 3.40282e+38;

    foreach(areatrigger in level.calloutglobals.areatriggers) {
      if(!isent(areatrigger) || areatrigger istouchingpoint(position)) {
        distance_squared = distancesquared(position, areatrigger.origin);

        if(var_275d609c68e26c32 > distance_squared) {
          var_275d609c68e26c32 = distance_squared;
          ref = areatrigger.script_noteworthy;
        }
      }
    }
  }

  return globals.areaidmap[ref];
}