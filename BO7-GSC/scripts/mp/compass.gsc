/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\compass.gsc
**************************************/

#using script_405f357b051e0bc8;
#using script_49e4a4c208f44b76;
#using scripts\common\callbacks;
#using scripts\common\minimap;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace compass;

function function_d876edab17bb774() {
  level.var_13fa4c3412019234 = getEntArray("trigger_multiple_set_minimap_floor", #classname);
  utility::array_levelthread(level.var_13fa4c3412019234, &function_9d3118c3b5ef8c4c);
  callback::add(#"player_death", &function_2623eda812fa7d73);
  level.var_d83d54ca5d051afa = getEntArray("minimap_stream_trigger", #script_noteworthy);
  utility::array_levelthread(level.var_d83d54ca5d051afa, &function_fb9493207db3d607);

  if(!getdvarint(@ "hash_9c2fd7d9bdd2bdba", 0) && level.var_d83d54ca5d051afa.size == 0) {
    level callback::add(#"player_connect", &function_47d24757bf76397a);
  }

  level utility::flag_set("flag_minimap_triggers_initialized");
}

function private function_9d3118c3b5ef8c4c(trigger) {
  level endon(#"game_ended");
  trigger endon(#"hash_d59c9b5cee7db337");
  minimap_floor = trigger.script_floor_number;
  assert(isDefined(minimap_floor), "<dev string:x24>");
  var_5269d98756c2f039 = undefined;

  if(isDefined(trigger.target)) {
    var_446c53515f292724 = getnoentvolumearray(trigger.target, #targetname);

    if(var_446c53515f292724.size > 0) {
      var_5269d98756c2f039 = var_446c53515f292724[0];
    }
  }

  while(true) {
    trigger waittill(#"trigger", ent);
    trigger thread minimap::trigger_set_floor(ent, &function_d397f80372a5b227, minimap_floor, var_5269d98756c2f039);
  }
}

function function_483843a0193811ed(location, var_b98894f2b7353534) {
  if(!var_b98894f2b7353534) {
    level utility::flag_wait("flag_minimap_triggers_initialized");
  }

  if(isarray(level.var_13fa4c3412019234)) {
    if(!isDefined(level.var_fb015deb4c030b5d)) {
      level.var_fb015deb4c030b5d = level utility::spawn_tag_origin(location);
    }

    level.var_fb015deb4c030b5d.origin = location;

    foreach(trigger in level.var_13fa4c3412019234) {
      if(level.var_fb015deb4c030b5d istouching(trigger)) {
        return trigger.script_floor_number;
      }
    }
  }
}

function function_63f039f18edc23e1(var_d7cacb88629e6a54) {
  assert(var_d7cacb88629e6a54 >= 1 && var_d7cacb88629e6a54 <= 32, "<dev string:x5c>" + var_d7cacb88629e6a54 + "<dev string:x6b>");
  return 1 << var_d7cacb88629e6a54 - 1;
}

function function_2623eda812fa7d73(params) {
  self.var_453cc22d848fa767 = [];
  self setclientomnvar("ui_minimap_stream_hint_layer_flags", 0);
}

function function_47d24757bf76397a(params) {
  player = self;
  source = player getentitynumber();
  var_200a246a11526c37 = function_63f039f18edc23e1(1);
  function_8de03c44dd7c14e4(source, var_200a246a11526c37);
}

function function_8de03c44dd7c14e4(source, var_200a246a11526c37) {
  assert(isPlayer(self));

  if(var_200a246a11526c37 == 0) {
    var_200a246a11526c37 = undefined;
  }

  if(!isDefined(self.var_453cc22d848fa767)) {
    self.var_453cc22d848fa767 = [];
  }

  if(self.var_453cc22d848fa767[source] === var_200a246a11526c37) {
    return;
  }

  self.var_453cc22d848fa767[source] = var_200a246a11526c37;
  var_27e1f04132c5c42c = 0;

  foreach(var_200a246a11526c37 in self.var_453cc22d848fa767) {
    var_27e1f04132c5c42c |= var_200a246a11526c37;
  }

  self setclientomnvar("ui_minimap_stream_hint_layer_flags", var_27e1f04132c5c42c);
}

function private function_fb9493207db3d607(trigger) {
  level endon(#"game_ended");
  source = trigger getentitynumber();
  event = "set_minimap_stream_hints_" + source;
  var_29194e07330912c3 = 0;
  var_77af3a72125d27e8 = utility::function_b104528d84ca3561(trigger.targetname, ",");

  foreach(var_d7cacb88629e6a54 in var_77af3a72125d27e8) {
    var_29194e07330912c3 |= function_63f039f18edc23e1(var_d7cacb88629e6a54);
  }

  while(true) {
    trigger waittill(#"trigger", ent);

    if(!isDefined(ent)) {
      continue;
    }

    if(isPlayer(ent)) {
      player = ent;
      player function_8de03c44dd7c14e4(source, var_29194e07330912c3);
      player utility::delaythreadendon(1, ["death_or_disconnect", event], &function_8de03c44dd7c14e4, 0);
      continue;
    }

    if(ent vehicle::is_vehicle()) {
      if(isDefined(ent.owners)) {
        foreach(player in ent.owners) {
          player function_8de03c44dd7c14e4(source, var_29194e07330912c3);
          player utility::delaythreadendon(1, ["death_or_disconnect", event], &function_8de03c44dd7c14e4, 0);
        }
      }
    }
  }
}

function function_38c54a117ec16a13(var_5269d98756c2f039, material, var_3d3bd5712f603aff) {
  requiredmapaspectratio = getdvarfloat(@ "scr_requiredmapaspectratio", 1);
  corners = [];
  defaultvolume = undefined;

  if(isDefined(var_5269d98756c2f039)) {
    minimapcorners = var_5269d98756c2f039 getboundscorners();
    corners[0] = {
      #angles: (0, 0, 0), #origin: minimapcorners[0]
    };
    corners[1] = {
      #angles: (0, 0, 0), #origin: minimapcorners[1]
    };
  } else {
    allvolumes = getnoentvolumearray("noent_volume_minimap", #classname);

    if(allvolumes.size > 0) {
      if(allvolumes.size != 1) {
        foreach(var_e24ef827a2fe93e3 in allvolumes) {
          if(namespace_6c750c29e7368686::is_enabled()) {
            if(getxhash(var_e24ef827a2fe93e3.script_noteworthy) == namespace_6c750c29e7368686::function_60f529ee14660726()) {
              defaultvolume = var_e24ef827a2fe93e3;
              break;
            }
          }

          if(isDefined(game_utility::getlocaleid()) && var_e24ef827a2fe93e3.script_noteworthy == game_utility::getlocaleid()) {
            defaultvolume = var_e24ef827a2fe93e3;
            break;
          }

          if(var_e24ef827a2fe93e3.script_noteworthy === "default") {
            assert(!isDefined(defaultvolume), "<dev string:xa4>");
            defaultvolume = var_e24ef827a2fe93e3;
          }
        }

        assert(isDefined(defaultvolume), "<dev string:xec>");
      }

      minimapcorners = defaultvolume ?? allvolumes[0] getboundscorners();
      corners[0] = {
        #angles: (0, 0, 0), #origin: minimapcorners[0]
      };
      corners[1] = {
        #angles: (0, 0, 0), #origin: minimapcorners[1]
      };
    } else {
      allcorners = getEntArray("minimap_corner", #targetname);
      var_49d7aeb9da49c4ae = game_utility::getgametype() == "war";

      if(!var_49d7aeb9da49c4ae && isDefined(game_utility::getlocaleid()) && !game_utility::isdonetskmap()) {
        if(level.localeid != "locale_6") {
          corners = getcornersfromarray(allcorners, 1);

          if(corners.size != 2) {
            corners = getcornersfromarray(allcorners, 0);
          }
        } else {
          corners = [];
          corners[0] = spawn("script_origin", (-1040, 12288, -136));
          corners[1] = spawn("script_origin", (44016, -32768, -136));
        }

        switch (game_utility::getgametype()) {
          case #"hash_ca6516c10db2c95":
          case #"hash_7f9c384a34cc392f":
          case #"hash_c065cef60f38490a":
          case #"hash_eb5e5f470e0c1dc2":
          case #"hash_ec086b911c1011ec":
          case #"hash_fa50b0f6bd82e972":
            material = material + "_" + level.localeid;
            var_3d3bd5712f603aff = var_3d3bd5712f603aff + "_" + level.localeid;
            break;
        }
      } else if(game_utility::isdonetskmap() || game_utility::getmapname() == "mp_br_quarry") {
        corners = [];
        corners[0] = spawn("script_origin", (-65536, 86016, 5400));
        corners[1] = spawn("script_origin", (81920, -61440, -2048));
      } else {
        corners = getcornersfromarray(allcorners, 0);
      }
    }
  }

  if(corners.size != 2) {
    println("<dev string:x129>");
    corners[0] = {
      #angles: (0, 0, 0), #origin: (-1000, 1000, 0)
    };
    corners[1] = {
      #angles: (0, 0, 0), #origin: (1000, -1000, 0)
    };
  }

  corner0 = (corners[0].origin[0], corners[0].origin[1], 0);
  corner1 = (corners[1].origin[0], corners[1].origin[1], 0);
  cornerdiff = corner1 - corner0;
  north = (cos(getnorthyaw()), sin(getnorthyaw()), 0);

  if(isDefined(var_5269d98756c2f039)) {
    north = (cos(var_5269d98756c2f039.angles[1]), sin(var_5269d98756c2f039.angles[1]), 0);
    var_e2b9323c964f96ea = var_5269d98756c2f039.angles[1];
  } else if(isDefined(defaultvolume)) {
    north = (cos(defaultvolume.angles[1]), sin(defaultvolume.angles[1]), 0);
    var_e2b9323c964f96ea = defaultvolume.angles[1];
  } else if(allvolumes.size > 0) {
    north = (cos(allvolumes[0].angles[1]), sin(allvolumes[0].angles[1]), 0);
    var_e2b9323c964f96ea = allvolumes[0].angles[1];
  }

  if(isDefined(var_e2b9323c964f96ea)) {
    if(isPlayer(self)) {
      self function_4380969309573a3a(var_e2b9323c964f96ea);
    } else {
      setnorthyaw(var_e2b9323c964f96ea);
    }
  }

  west = (0 - north[1], north[0], 0);

  if(vectordot(cornerdiff, west) > 0) {
    if(vectordot(cornerdiff, north) > 0) {
      northwest = corner1;
      southeast = corner0;
    } else {
      side = vecscale(north, vectordot(cornerdiff, north));
      northwest = corner1 - side;
      southeast = corner0 + side;
    }
  } else if(vectordot(cornerdiff, north) > 0) {
    side = vecscale(north, vectordot(cornerdiff, north));
    northwest = corner0 + side;
    southeast = corner1 - side;
  } else {
    northwest = corner0;
    southeast = corner1;
  }

  if(requiredmapaspectratio > 0) {
    northportion = vectordot(northwest - southeast, north);
    westportion = vectordot(northwest - southeast, west);
    mapaspectratio = westportion / northportion;

    if(mapaspectratio < requiredmapaspectratio) {
      incr = requiredmapaspectratio / mapaspectratio;
      addvec = vecscale(west, westportion * (incr - 1) * 0.5);
    } else {
      incr = mapaspectratio / requiredmapaspectratio;
      addvec = vecscale(north, northportion * (incr - 1) * 0.5);
    }

    northwest += addvec;
    southeast -= addvec;
  }

  corners[0].origin = northwest;
  corners[1].origin = southeast;
  level.mapsize = vectordot(northwest - southeast, north);
  level.mapcorners = corners;
  setomnvar("ui_map_bounds_nw_x", northwest[0]);
  setomnvar("ui_map_bounds_nw_y", northwest[1]);
  setomnvar("ui_map_bounds_se_x", southeast[0]);
  setomnvar("ui_map_bounds_se_y", southeast[1]);
  level.mapcorners[0].angles = generateaxisanglesfromforwardvector(vectorNormalize(level.mapcorners[1].origin - level.mapcorners[0].origin), (0, 0, 1));

  if(isent(level.mapcorners[0])) {
    level.mapcorners[0] addyaw(45);
  } else {
    level.mapcorners[0].angles += (0, 45, 0);
  }

  level.mapcorners[1].angles = generateaxisanglesfromforwardvector(vectorNormalize(level.mapcorners[0].origin - level.mapcorners[1].origin), (0, 0, 1));

  if(isent(level.mapcorners[1])) {
    level.mapcorners[1] addyaw(45);
    return;
  }

  level.mapcorners[1].angles += (0, 45, 0);
}

function setupminimap(material, var_3d3bd5712f603aff, var_57f48bd359c69d97, var_5269d98756c2f039, floornumber) {
  mapinfo = getmapscriptbundle();

  if(isDefined(mapinfo) && isDefined(mapinfo.var_97291df15e93d160)) {
    foreach(minimapversion in mapinfo.var_97291df15e93d160) {
      if(minimapversion.gametype == game_utility::getgametype()) {
        material = minimapversion.var_3f3aa9d0b3f56e38;
      }
    }
  }

  if(!isDefined(material)) {
    material = "";
  }

  if(!isDefined(var_3d3bd5712f603aff)) {
    var_3d3bd5712f603aff = material;
  }

  if(!isDefined(floornumber)) {
    floornumber = 0;
  }

  numtiles = mapinfo.var_dd9c815565e80d93[floornumber - 1].var_903bdb21f3a9fca4 ?? mapinfo.var_903bdb21f3a9fca4 ?? 1;

  if(var_57f48bd359c69d97 >= 1) {
    numtiles = var_57f48bd359c69d97;
  }

  level.minimapmaterial = material;

  function_38c54a117ec16a13(var_5269d98756c2f039, material, var_3d3bd5712f603aff);
  assert(isDefined(level.mapcorners));
  northwest = level.mapcorners[0].origin;
  southeast = level.mapcorners[1].origin;

  if(isPlayer(self)) {
    self function_15701c060002a36d(material, northwest[0], northwest[1], southeast[0], southeast[1], numtiles, var_3d3bd5712f603aff);
    return;
  }

  setminimap(material, northwest[0], northwest[1], southeast[0], southeast[1], numtiles, var_3d3bd5712f603aff);
}

function vecscale(vec, scalar) {
  return (vec[0] * scalar, vec[1] * scalar, vec[2] * scalar);
}

function getcornersfromarray(array, var_921f464690c83957) {
  corners = [];

  if(var_921f464690c83957) {
    foreach(corner in array) {
      if(corner.script_noteworthy == level.localeid) {
        corners[corners.size] = corner;
      }
    }
  } else {
    foreach(corner in array) {
      if(!isDefined(corner.script_noteworthy) || isDefined(corner.script_noteworthy) && !issubstr(corner.script_noteworthy, "locale")) {
        corners[corners.size] = corner;
      }
    }
  }

  return corners;
}

function function_d397f80372a5b227(floornumber, var_5269d98756c2f039) {
  assert(isPlayer(self));
  self setclientomnvar("ui_minimap_floor", floornumber);
  map_name = tolower(getDvar(@ "ui_mapname"));
  minimap_image = "compass_map_" + map_name + "_floor_" + floornumber;
  self.var_960f006bd6996332 = {
    #var_5997d48f8014791d: var_5269d98756c2f039, #var_6a81629284ab12f4: minimap_image
  };
  setupminimap(minimap_image, undefined, undefined, var_5269d98756c2f039, floornumber);
}

function function_a7fe4d42da59fc1b() {
  self notify(#"hash_e4f52ebb792d716e");
  self endon(#"hash_e4f52ebb792d716e");
  self endon(#"disconnect");

  while(true) {
    utility::waittill_any("joined_spectators", "spectating_cycle");
    waittillframeend();
    spectated_player = self getspectatingplayer();

    if(isDefined(spectated_player) && isDefined(spectated_player.var_960f006bd6996332)) {
      setupminimap(spectated_player.var_960f006bd6996332.var_6a81629284ab12f4, undefined, undefined, spectated_player.var_960f006bd6996332.var_5997d48f8014791d);
    }
  }
}

function function_8c888382369ffced(floor) {
  self notify(#"hash_d59c9b5cee7db337");
  self.script_floor_number = floor;
  function_9d3118c3b5ef8c4c(self);
}