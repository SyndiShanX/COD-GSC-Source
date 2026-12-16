/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\equipment\tactical_cover.gsc
***************************************************/

#using script_13865ca76df87ea;
#using scripts\mp\supers\supers.gsc;
#using script_74b851b7aa1ef32d;
#using scripts\common\ae_utility;
#using scripts\common\elevator;
#using scripts\common\elevators;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\analyticslog;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\ent_manager;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\gametypes\br_pickups;
#using scripts\mp\loot\common_item;
#using scripts\mp\movers;
#using scripts\mp\perks\perk_equipmentping;
#using scripts\mp\supers;
#using scripts\mp\utility\debug;
#using scripts\mp\utility\debug_utility;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\points;
#using scripts\mp\utility\scriptable_door_utility;
#using scripts\mp\utility\weapon;
#using scripts\mp\weapons;

#namespace tactical_cover;

function autoexec main() {
  tac_cover_init();
}

function tac_cover_init() {
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_tac_cover", undefined, &tac_cover_on_take_super, &tac_cover_on_fired_super, undefined, undefined, undefined, undefined, &function_c5543a31fbf65b6, &supers_mp::function_484ca0a545e40e20);

  if(!isDefined(level.taccovercollision)) {
    collisionarr = getEntArray("tactical_cover_col", #targetname);

    if(isDefined(collisionarr)) {
      level.taccovercollision = collisionarr[0];
    }
  }

  if(false) {
    level.taccovertriggerblockers = getEntArray("dcover_blocker", #targetname);
  }

  if(true) {
    if(!isDefined(level.var_d29d934032eafa1f)) {
      level.var_d29d934032eafa1f = utility::getStructArray("dcover_blocker_struct", "targetname");

      foreach(var_3af19e334405046c in level.var_d29d934032eafa1f) {
        level function_44b75c6a85a44271(var_3af19e334405046c);
      }
    } else {
      foreach(var_3af19e334405046c in level.var_d29d934032eafa1f) {
        level function_44b75c6a85a44271(var_3af19e334405046c);
      }

      level.var_d29d934032eafa1f = arraycombine(level.var_d29d934032eafa1f, getEntArray("dcover_blocker_struct", #targetname));
    }
  }

  bundle = supers::function_5ffd3dfa9cc1e8de("super_tac_cover");
  level.taccover_timeout = getdvarfloat(@ "hash_fdeb104ec6908df8", 150);
  level.var_d0db8920ef2e9762 = getdvarint(@ "hash_b2324a0894ed035f", 1);
  level.var_67024f288fe6e88 = getdvarint(hashcat(@ "hash_2798c84281925605", game_utility::getgametype(), "_damagedScoreLimit"), 0) == 1;
  level.taccover_destroy = &tac_cover_destroy;

  setdevdvarifuninitialized(@ "hash_a5a0ca488a1da730", 0);

  weapons::registerusedcallback("tac_cover", &tac_cover_used);
  function_8d8713d52d006b82("super_tac_cover", 58, 48, 5, "projectile_deployable_cover_opened_v0", &tac_cover_destroy, &tac_cover_fire_failed, &tac_cover_spawn_internal);
  utility::registersharedfunc(#"tactical_cover", #"destroy", &tac_cover_destroy);
}

function function_8d8713d52d006b82(type, coverwidth, coverheight, coverdepth, modelname, destroyfunc, failfunc, onspawnfunc) {
  if(!isDefined(level.var_4faa553d1def66f6)) {
    level.var_4faa553d1def66f6 = [];
  }

  coverdata = spawnStruct();
  coverdata.coverwidth = coverwidth;
  coverdata.coverheight = coverheight;
  coverdata.coverdepth = coverdepth;
  coverdata.var_46a6bfa6d1b2bd04 = coverwidth;
  coverdata.var_1433d7c867eea6f7 = coverdepth / 2;
  coverdata.destroyfunc = destroyfunc;
  coverdata.failfunc = failfunc;
  coverdata.superid = level.superglobals.staticsuperdata[type].id;
  coverdata.modelname = modelname;
  coverdata.onspawnfunc = onspawnfunc;
  level.var_4faa553d1def66f6[type] = coverdata;
}

function function_311c5721c8f0b0c9(type) {
  assert(isDefined(level.var_4faa553d1def66f6), "<dev string:x24>");
  assert(isDefined(level.var_4faa553d1def66f6[type]), "<dev string:x72>" + type + "<dev string:x9a>");
  return level.var_4faa553d1def66f6[type];
}

function tac_cover_on_give(ref, slot, variantid) {
  self notify(#"tac_cover_given");

  if(!isDefined(level.taccovercollision)) {
    self iprintlnbold("<dev string:x9c>");
  }
}

function tac_cover_on_take(ref, slot, issuper) {}

function tac_cover_used(grenade) {
  if(isDefined(grenade)) {
    grenade hide();
  }

  waitframe();

  if(isDefined(grenade)) {
    grenade delete();
  }
}

function function_833ed4e3d5304b27(issuper = 1, covertype = "super_tac_cover") {
  coverdata = function_311c5721c8f0b0c9(covertype);
  failfunc = coverdata.failfunc;
  var_8a7dc6563bbd97fb = coverdata.var_1433d7c867eea6f7;
  var_5f32cb638b508e88 = coverdata.var_46a6bfa6d1b2bd04;

  if(self isswimming() || !self isonground() || self.var_c9a013e7f1aa33fa) {
    self[[failfunc]](0);
    return 0;
  }

  if(isDefined(level.var_7bac13b446aa7fc9)) {
    foreach(callback in level.var_7bac13b446aa7fc9) {
      if(![[callback]](self)) {
        self[[failfunc]](0);
        return 0;
      }
    }
  }

  contents = physics_createcontents(["physicscontents_characterproxy", "physicscontents_playerclip", "physicscontents_vehicle"]);
  ignorelist = tac_cover_ignore_list(self);

  if(ignorelist.size > 128) {
    logstring("count,entNum,birthtime,origin,classname,code_classname,model,targetname,script_noteworthy,ownerNum");

    foreach(i, ent in ignorelist) {
      str = string(i);

      if(isent(ent)) {
        fields = [ent getentitynumber(), ent.birthtime, ent.origin, ent.classname, ent.code_classname, ent.model, ent.targetname, ent.script_noteworthy];

        if(isDefined(ent.owner)) {
          fields[fields.size] = ent.owner getentitynumber();
        } else {
          fields[fields.size] = -1;
        }

        foreach(value in fields) {
          if(!isDefined(value)) {
            value = "<undefined>";
          }

          str += "," + value;
        }
      } else {
        str += ",not an ent";
      }

      logstring(str);
    }
  }

  playerforward = anglesToForward(self.angles);
  targetpos = self.origin + playerforward * 32;
  nearbydoors = scriptable_door_utility::scriptable_door_get_in_radius(targetpos, 140, 20);
  closestdoor = undefined;
  closestdistsqrd = 0;

  if(tac_cover_blocked_by_turret(targetpos)) {
    self[[failfunc]](0);
    return 0;
  }

  if(function_e83e0149fc5e45ea(targetpos) || function_c5748aa5603956d6(targetpos) || function_3ccdda4fe319f948(targetpos)) {
    self[[failfunc]](0);
    return 0;
  }

  traceresults = undefined;
  contents = undefined;
  radius = getdvarfloat(@ "hash_9fa5c4d28ec05069", 40);

  if(level.var_d0db8920ef2e9762) {
    contents = physics_createcontents(["physicscontents_playerclip", "physicscontents_glass"]);
    traceresults = trace::sphere_trace_get_all_results(targetpos, targetpos + (0, 0, 10), radius, undefined, contents, 1);
  } else {
    contents = trace::function_d436792385c352aa();
    traceresults = trace::sphere_trace_get_all_results(targetpos, targetpos + (0, 0, 10), radius, level.players, contents, 1);
  }

  var_a767cdd8703b2482 = getdvarint(@ "hash_ba3865db9b93a55a", 0);

  foreach(trace in traceresults) {
    if(isDefined(trace["surfaceflags"])) {
      var_f8b7be086f0e687e = 19;
      invalidsurface = 0;
      invalidsurface |= trace["surfaceflags"] == 8;
      invalidsurface |= trace["surfaceflags"] == 2048;
      invalidsurface |= trace["surfaceflags"] == 9 << var_f8b7be086f0e687e;

      if(var_a767cdd8703b2482) {
        invalidsurface |= trace["surfaceflags"] == 39 << var_f8b7be086f0e687e;
      }

      if(invalidsurface) {
        self[[failfunc]](0);
        return 0;
      }
    }
  }

  foreach(door in nearbydoors) {
    distsqrd = distancesquared(door.origin, targetpos);

    if(isDefined(closestdoor) && closestdistsqrd <= distsqrd) {
      continue;
    }

    closestdoor = door;
    closestdistsqrd = distsqrd;
  }

  if(isDefined(closestdoor)) {
    doordegrees = closestdoor scriptabledoorangle();
    isdooropen = abs(doordegrees) > 65;
    doubledoor = undefined;

    foreach(otherdoor in nearbydoors) {
      if(closestdoor scriptable_door_utility::scriptable_door_is_double_door_pair(otherdoor)) {
        doubledoor = otherdoor;
        break;
      }
    }

    var_7750be92dfb3f4f = 1;

    if(isDefined(doubledoor)) {
      var_185fb9332864e3a4 = doubledoor scriptabledoorangle();
      var_7750be92dfb3f4f = abs(var_185fb9332864e3a4) > 65;
    }

    if(closestdistsqrd < 1600 && isdooropen && var_7750be92dfb3f4f) {
      startpos = self gettagorigin("j_spinelower");
      endpos = closestdoor function_50ddcb729a6c2820() + (0, 0, 24);
      castresult = physics_raycast(startpos, endpos, contents, ignorelist, 0, "physicsquery_any", 1);

      if(castresult > 0) {
        errormessage = 1;

        if(isDefined(closestdoor.origin)) {
          data = function_a680e3b82b80ea2a(closestdoor.origin);
          errormessage = data[1];
        }

        self[[failfunc]](errormessage);
        return 0;
      }

      closestdoor.isblocked = 1;
      thread tac_cover_spawn_with_door(closestdoor, doubledoor, issuper, contents, covertype);

      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
        if(isDefined(self.leaderboarddata["deployableCoverUsed"])) {
          self.leaderboarddata["deployableCoverUsed"] = self.leaderboarddata["deployableCoverUsed"] + 1;
        }

        if(isDefined(level.leaderboardfunc["deployableCoverUsed"])) {
          [[level.leaderboardfunc["deployableCoverUsed"]]](self, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:xbb>");

        if(isDefined(self.pers["deployableCoverUsed"])) {
          self.pers["deployableCoverUsed"] = self.pers["deployableCoverUsed"] + 1;
        }
      }

      return 1;
    } else if(closestdistsqrd < 6400) {
      self[[failfunc]](!isdooropen);
      return 0;
    }
  }

  var_77a42ed4e9857394 = self getplayerangles() * (0, 1, 0);
  caststart = self.origin + (0, 0, 24);
  castdir = anglesToForward(var_77a42ed4e9857394);
  castdist = 32 - var_8a7dc6563bbd97fb;
  frontcastend = caststart + castdir * castdist;
  castresult = physics_raycast(caststart, frontcastend, contents, ignorelist, 0, "physicsquery_closest", 1);

  if(castresult.size > 0) {
    tac_cover_fire_failed();
    return 0;
  }

  rightfraction = undefined;
  leftfraction = undefined;
  caststart = frontcastend;
  castdir = anglestoright(var_77a42ed4e9857394);
  castdist = var_5f32cb638b508e88 - var_8a7dc6563bbd97fb;
  castend = caststart + castdir * castdist;
  castresult = physics_spherecast(caststart, castend, var_8a7dc6563bbd97fb, contents, ignorelist, "physicsquery_closest");

  if(castresult.size > 0) {
    foreach(trace in castresult) {
      if(isDefined(trace["surfaceflags"])) {
        invalidsurface = 0;
        invalidsurface |= trace["surfaceflags"] == 8;

        if(invalidsurface) {
          tac_cover_fire_failed(0);
          return 0;
        }
      }
    }

    rightfraction = castresult[0]["fraction"];
  } else {
    rightfraction = 1;
  }

  caststart = frontcastend;
  castdir = -1 * anglestoright(var_77a42ed4e9857394);
  castdist = coverdata.var_46a6bfa6d1b2bd04 - coverdata.var_1433d7c867eea6f7;
  castend = caststart + castdir * castdist;
  castresult = physics_spherecast(caststart, castend, coverdata.var_1433d7c867eea6f7, contents, ignorelist, "physicsquery_closest");

  if(castresult.size > 0) {
    foreach(trace in castresult) {
      if(isDefined(trace["surfaceflags"])) {
        invalidsurface = 0;
        invalidsurface |= (trace["surfaceflags"] & 8) > 0;

        if(invalidsurface) {
          tac_cover_fire_failed(0);
          return 0;
        }
      }
    }

    leftfraction = castresult[0]["fraction"];
  } else {
    leftfraction = 1;
  }

  if(leftfraction + rightfraction < 1) {
    self[[coverdata.failfunc]](0);
    return 0;
  } else if(rightfraction < 0.5) {
    frontcastend += castdir * castdist * (0.5 - rightfraction);
  } else if(leftfraction < 0.5) {
    frontcastend += castdir * castdist * (0.5 - leftfraction) * -1;
  }

  castangles = var_77a42ed4e9857394;
  return function_7389707b3775a997(frontcastend, castangles, issuper, covertype);
}

function function_81ce766528080691(issuper = 1, covertype = "super_tac_cover", closestdoor, doubledoor, dooropen) {
  if(!isDefined(closestdoor)) {
    return;
  }

  coverdata = function_311c5721c8f0b0c9(covertype);
  failfunc = coverdata.failfunc;
  ignorelist = tac_cover_ignore_list(self);
  contents = undefined;
  var_77a42ed4e9857394 = self getplayerangles() * (0, 1, 0);

  if(level.var_d0db8920ef2e9762) {
    contents = physics_createcontents(["physicscontents_playerclip", "physicscontents_glass"]);
  } else {
    contents = trace::function_d436792385c352aa();
  }

  if(dooropen) {
    startpos = self gettagorigin("j_spinelower");
    endpos = closestdoor function_50ddcb729a6c2820() + (0, 0, 24);
    castresult = physics_raycast(startpos, endpos, contents, ignorelist, 0, "physicsquery_any", 1);

    if(castresult > 0) {
      errormessage = 1;

      if(isDefined(closestdoor.origin)) {
        data = function_a680e3b82b80ea2a(closestdoor.origin);
        errormessage = data[1];
      }

      self[[failfunc]](errormessage);
      return 0;
    }

    closestdoor.isblocked = 1;
    thread tac_cover_spawn_with_door(closestdoor, doubledoor, issuper, contents, covertype);

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
      if(isDefined(self.leaderboarddata["deployableCoverUsed"])) {
        self.leaderboarddata["deployableCoverUsed"] = self.leaderboarddata["deployableCoverUsed"] + 1;
      }

      if(isDefined(level.leaderboardfunc["deployableCoverUsed"])) {
        [[level.leaderboardfunc["deployableCoverUsed"]]](self, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:xbb>");

      if(isDefined(self.pers["deployableCoverUsed"])) {
        self.pers["deployableCoverUsed"] = self.pers["deployableCoverUsed"] + 1;
      }
    }

    return 1;
  }

  errormessage = 1;

  if(isDefined(closestdoor.origin)) {
    data = function_a680e3b82b80ea2a(closestdoor.origin);
    errormessage = data[1];
  }

  self[[failfunc]](errormessage);
  return 0;
}

function function_7389707b3775a997(frontcastend, castangles, issuper = 1, covertype = "super_tac_cover") {
  coverdata = function_311c5721c8f0b0c9(covertype);
  failfunc = coverdata.failfunc;
  ignorelist = tac_cover_ignore_list(self);
  contents = undefined;
  var_77a42ed4e9857394 = self getplayerangles() * (0, 1, 0);

  if(level.var_d0db8920ef2e9762) {
    contents = physics_createcontents(["physicscontents_playerclip", "physicscontents_glass"]);
  } else {
    contents = trace::function_d436792385c352aa();
  }

  caststart = frontcastend;
  castdir = (0, 0, -1);
  castdist = 60;
  castend = caststart + castdir * castdist;
  var_e959feb57eb71b6e = combineangles(castangles, (0, 0, 90));
  castresult = physics_capsulecast(caststart, castend, 2.5, 16.8, var_e959feb57eb71b6e, contents, ignorelist, "physicsquery_closest");

  if(!isDefined(castresult) || castresult.size <= 0) {
    self[[coverdata.failfunc]](0);
    return 0;
  }

  hitent = castresult[0]["entity"];
  var_6ea92893eb613ee8 = castresult[0]["shape_position"];
  hitpos = castresult[0]["position"];

  if(isDefined(hitent) && !tac_cover_can_place_on(hitent)) {
    self[[coverdata.failfunc]](0);
    return 0;
  }

  var_59f28bc546c68ddc = tac_cover_get_stuck_to_ent(hitent, coverdata);
  var_6cca41f14b6ef0e = 25.025;
  var_eae8053dbf85439f = pow(var_6cca41f14b6ef0e * 0.14, 2);
  caststartcenter = var_6ea92893eb613ee8;
  var_3f28010b4920d3f8 = distance2dsquared(caststartcenter, hitpos);
  caststartright = var_6ea92893eb613ee8 + anglestoright(var_77a42ed4e9857394) * 14.3 * 1.75;
  var_c1cde688a5fa013b = distance2dsquared(caststartright, hitpos);
  caststartleft = var_6ea92893eb613ee8 + anglestoright(var_77a42ed4e9857394) * 14.3 * 1.75 * -1;
  var_2c4e0e732e70c634 = distance2dsquared(caststartleft, hitpos);

  if(self function_41bfe14190ca96e7(caststartleft, 32) || self function_41bfe14190ca96e7(caststartright, 32)) {
    self[[coverdata.failfunc]](0);
    return 0;
  }

  caststarts = [];
  var_142ab7af8c65fb74 = 0;

  if(var_c1cde688a5fa013b <= var_eae8053dbf85439f && var_c1cde688a5fa013b < var_3f28010b4920d3f8 && var_c1cde688a5fa013b < var_2c4e0e732e70c634) {
    var_142ab7af8c65fb74++;
    caststarts = [caststartcenter, caststartleft];
  } else if(var_2c4e0e732e70c634 <= var_eae8053dbf85439f && var_2c4e0e732e70c634 < var_3f28010b4920d3f8 && var_2c4e0e732e70c634 < var_c1cde688a5fa013b) {
    var_142ab7af8c65fb74++;
    caststarts = [caststartcenter, caststartright];
  } else if(var_3f28010b4920d3f8 <= var_eae8053dbf85439f) {
    var_142ab7af8c65fb74++;
    caststarts = [caststartleft, caststartright];
  } else {
    caststarts = [caststartcenter, caststartleft, caststartright];
  }

  castdir = (0, 0, -1);
  castdist = 8.5;

  foreach(caststart in caststarts) {
    castend = caststart + castdir * castdist;
    castresult = physics_raycast(caststart, castend, contents, ignorelist, 0, "physicsquery_all", 1);

    if(!isDefined(castresult) || castresult.size <= 0) {
      if(false) {
        thread debug::drawline(caststart, castend, 10, (1, 0, 0));
      }

      continue;
    }

    hitent = castresult[0]["entity"];

    if(isDefined(hitent) && !tac_cover_can_place_on(hitent)) {
      self[[coverdata.failfunc]]();
      return 0;
    }

    var_142ab7af8c65fb74++;

    if(var_142ab7af8c65fb74 >= 2) {
      break;
    }
  }

  if(var_142ab7af8c65fb74 < 2) {
    self[[coverdata.failfunc]]();
    return 0;
  }

  spawnpos = var_6ea92893eb613ee8 - (0, 0, 2.5);

  if(getdvarint(@ "hash_5d62431d49087f8a", 0)) {
    caststart = spawnpos + (0, 0, 45);
    castdist = 20;
    castdir = (0, 0, 1);
    castend = caststart + castdir * castdist;
    castresult = physics_raycast(caststart, castend, contents, ignorelist, 0, "physicsquery_all", 1);

    if(castresult.size > 0) {
      self[[coverdata.failfunc]]();
      return 0;
    }
  }

  return tac_cover_spawn(spawnpos, castangles, var_59f28bc546c68ddc, issuper, contents, undefined, undefined, covertype);
}

function function_e9f6df5958b2ad7b() {}

function tac_cover_get_stuck_to_ent(hitent, coverdata) {
  if(isDefined(hitent)) {
    if(killstreak_utility::function_947e7b15331fd6e3(hitent)) {
      return hitent;
    }

    if(coverdata.var_b1e197b670cbb18e && elevator::function_193f6a2bf2851074(hitent)) {
      return hitent;
    }
  }
}

function function_a680e3b82b80ea2a(spawnpos) {
  newspawnpos = spawnpos;
  var_98962e3f953a5e03 = 1;
  var_8c8afcebfa104adc = 6;
  var_9a71042f003d60a = 0;

  foreach(blockerstruct in level.var_d29d934032eafa1f) {
    if(true) {
      duration = level.framedurationseconds * 60 * 10;
      colorred = (1, 0, 0);
      colorblue = (0, 0, 1);
      colorgreen = (0, 1, 0);

      if(blockerstruct.var_648d0c8837ac2c4d) {
        level thread debug_utility::drawcylinder(blockerstruct.origin - var_8c8afcebfa104adc, blockerstruct.radius, blockerstruct.height + var_8c8afcebfa104adc, duration, colorred);
      } else {
        level thread debug_utility::drawcylinder(blockerstruct.origin - var_8c8afcebfa104adc, blockerstruct.radius, blockerstruct.height + var_8c8afcebfa104adc, duration, colorblue);
      }

      level thread debug_utility::drawsphere(newspawnpos, 5, duration, colorgreen);
    }

    if(var_9a71042f003d60a) {
      continue;
    }

    var_48607cfdb87ffbae = distance2dsquared(blockerstruct.origin, newspawnpos);
    rad_sq = squared(blockerstruct.radius);
    z_min = blockerstruct.origin[2] - var_8c8afcebfa104adc;
    z_max = z_min + var_8c8afcebfa104adc + (blockerstruct.height ?? 96);
    var_5c2c7f82d6fa9220 = newspawnpos[2] >= z_min && newspawnpos[2] <= z_max;

    if(var_48607cfdb87ffbae < rad_sq && var_5c2c7f82d6fa9220) {
      if(isvector(blockerstruct.offset)) {
        newspawnpos += blockerstruct.offset;
        var_9a71042f003d60a = 1;
      } else {
        newspawnpos += (0, 0, -6);
        var_9a71042f003d60a = 1;
      }

      if(blockerstruct.var_648d0c8837ac2c4d) {
        var_98962e3f953a5e03 = 0;
      }
    }
  }

  return [newspawnpos, var_98962e3f953a5e03];
}

function tac_cover_adjust_for_player_space(spawnpos, spawnangles, contents, var_98962e3f953a5e03) {
  newspawnpos = spawnpos;
  var_98962e3f953a5e03 = 1;
  var_9a71042f003d60a = 0;

  if(false) {
    foreach(trigger in level.taccovertriggerblockers) {
      if(var_9a71042f003d60a) {
        continue;
      }

      if(ispointinvolume(newspawnpos + (0, 0, 20), trigger)) {
        newspawnpos += (0, 0, -6);
        var_9a71042f003d60a = 1;
        break;
      }
    }
  }

  if(true) {
    var_baf31c7c81d83860 = function_a680e3b82b80ea2a(newspawnpos);
    newspawnpos = var_baf31c7c81d83860[0];
    var_98962e3f953a5e03 = var_baf31c7c81d83860[1];
  }

  frontspace = tac_cover_get_free_space(1, newspawnpos, spawnangles, contents, 30);

  if(!isDefined(frontspace)) {
    return [newspawnpos, var_98962e3f953a5e03];
  }

  backspace = tac_cover_get_free_space(0, newspawnpos, spawnangles, contents, 30);

  if(!isDefined(backspace)) {
    return [newspawnpos, var_98962e3f953a5e03];
  }

  var_695f569f2fbb289f = min(frontspace, 15);
  forwarddir = anglesToForward(spawnangles);
  newspawnpos += forwarddir * var_695f569f2fbb289f;
  return [newspawnpos, var_98962e3f953a5e03];
}

function tac_cover_get_free_space(isfrontcheck, spawnpos, spawnangles, contents, maxcheckdist) {
  forwarddir = anglesToForward(spawnangles);
  backwarddir = -1 * forwarddir;
  endoffset = undefined;

  if(isfrontcheck) {
    endoffset = forwarddir * maxcheckdist;
  } else {
    endoffset = backwarddir * maxcheckdist;
  }

  topcenterpos = spawnpos + (0, 0, 48);
  start = topcenterpos;
  end = topcenterpos + endoffset;
  radius = 2.5;
  halfheight = 29 + maxcheckdist;
  angles = combineangles(spawnangles, (0, 0, 90));
  contents = contents;
  ignorelist = [self];
  collectiontype = "physicsquery_closest";
  results = physics_capsulecast(start, end, radius, halfheight, angles, contents, ignorelist, collectiontype);
  isclear = results.size == 0;

  if(getdvarint(@ "hash_a5a0ca488a1da730", 0)) {
    hasanyspace = isclear || results[0]["<dev string:xe1>"] > 0;
    colorstart = hasanyspace ? (0, 1, 0) : (1, 0, 0);
    colorend = isclear ? (0, 1, 0) : (1, 0, 0);
    leftdir = anglestoleft(spawnangles);
    topleftpos = topcenterpos + leftdir * (29 + maxcheckdist);
    drawstart = topleftpos;
    drawend = topleftpos + endoffset;
    utility::draw_capsule(drawstart, radius, halfheight * 2, angles, colorstart, 0, 500);
    utility::draw_capsule(drawend, radius, halfheight * 2, angles, colorend, 0, 500);
  }

  if(isclear) {
    return;
  }

  shapepos = results[0]["shape_position"];
  dist = distance(shapepos, topcenterpos);
  return dist;
}

function tac_cover_blocked_by_turret(targetpos) {
  if(isDefined(level.turrets)) {
    foreach(turret in level.turrets) {
      if(!isDefined(turret)) {
        continue;
      }

      distsqrd = distancesquared(turret.origin, targetpos);

      if(6400 >= distsqrd) {
        return true;
      }
    }
  }

  return false;
}

function tac_cover_fire_failed(isdoorblocked) {
  errormessage = isdoorblocked ? % "mp/tac_cover_place_in_doorway" : % "mp/tac_cover_cannot_place";

  if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
    self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](errormessage);
  }

  self playsoundtoplayer(#"iw9_deployable_cover_plant_fail", self);
  function_759d7270fe5c66ab();
}

function function_759d7270fe5c66ab() {
  if(equipment_mp::hasequipment("equip_tac_cover")) {
    equipment_mp::incrementequipmentammo("equip_tac_cover", 1);
    thread function_8ee7755a63976bfb();
  }
}

function function_8ee7755a63976bfb() {
  self endon(#"death_or_disconnect");
  self notify(#"hash_a08191e2ccb63429");
  self endon(#"hash_a08191e2ccb63429");
  level endon(#"game_ended");
  self waittill(#"hash_2be773c1e7788cde");

  if(equipment_mp::hasequipment("equip_tac_cover")) {
    equipment_mp::decrementequipmentammo("equip_tac_cover", 1);
  }
}

function tac_cover_entmanagerdelete() {
  thread tac_cover_delete(0);
}

function tac_cover_spawn_with_door(door, doubledoor, issuper, contents, covertype) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_ae221898b4ce1473");
  level endon(#"game_ended");
  assert(isDefined(door), "<dev string:xea>");
  playerforward = anglesToForward(self.angles);
  var_cf158cacf2543eff = door function_9ae4daa2a11c58bd() + (0, 90, 0);
  doorforward = anglesToForward(var_cf158cacf2543eff);
  var_fd82ffbda0b82b2a = vectordot(playerforward, doorforward);
  issamedirection = var_fd82ffbda0b82b2a > 0;
  door val::set("tac_cover_door", "door_frozen", 1);

  if(isDefined(doubledoor)) {
    doubledoor val::set("tac_cover_door", "door_frozen", 1);
  }

  offsetangles = issamedirection ? (0, 90, 0) : (0, -90, 0);
  offsetpos = (0, 0, -1);
  doorpos = door function_50ddcb729a6c2820() + offsetpos;
  doorangles = combineangles(door function_9ae4daa2a11c58bd(), offsetangles);
  var_f980f5247ca5f3ab = undefined;
  tac_cover_spawn(doorpos, doorangles, var_f980f5247ca5f3ab, issuper, contents, door, doubledoor, covertype);
}

function function_a4ebfb83ec0621b9(callbackfunction) {
  self.elevatordoorsclosecallback = callbackfunction;
}

function tac_cover_spawn(position, angles, stuckto, issuper, contents, door, doubledoor, covertype) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_ae221898b4ce1473");
  level endon(#"game_ended");
  coverdata = function_311c5721c8f0b0c9(covertype);
  adjustreturn = tac_cover_adjust_for_player_space(position, angles, contents);
  issuper = istrue(issuper);

  if(!adjustreturn[1]) {
    self[[coverdata.failfunc]](0);

    if(issuper) {
      supers_mp::refundsuper();
    }

    return false;
  }

  position = adjustreturn[0];
  self notify(#"tac_cover_spawned");
  cover = spawn("script_model", position);
  cover.angles = angles;
  cover.owner = self;
  cover.team = self.team;
  cover.slot = equipment_mp::findequipmentslot("equip_tac_cover");
  cover.exploding = 1;
  cover.issuper = issuper ? 1 : undefined;
  cover.superid = coverdata.superid;

  if(isDefined(level.var_59abd25eeb5b2fed)) {
    canplant = cover[[level.var_59abd25eeb5b2fed]]();

    if(!canplant) {
      self[[coverdata.failfunc]](0);
      cover delete();

      if(issuper) {
        if(covertype == "super_tac_cover") {
          supers_mp::refundsuper();
        }
      }

      return false;
    }
  }

  cover ent_manager::registerspawn(2, &tac_cover_entmanagerdelete);
  superinfo = supers_mp::getcurrentsuper();
  superbundle = supers::function_5ffd3dfa9cc1e8de("super_tac_cover");
  cover setentityowner(self);
  cover setotherent(self);
  hasblueprint = 0;

  if(isDefined(superbundle) && isDefined(superinfo) && level.allowsupers && superinfo.staticdata.ref == "super_tac_cover") {
    genericblueprintname = namespace_de7b719e85d98dcc::function_9800c005d17e1d42(superbundle, superinfo.blueprintindex);

    if(isDefined(genericblueprintname)) {
      cover setgenericblueprintmodel(genericblueprintname, #"worldmodel");
      hasblueprint = 1;
    }
  }

  if(!hasblueprint) {
    cover setModel(coverdata.modelname);
  }

  if(cover getscriptablehaspart("allowPing")) {
    cover setscriptablepartstate("allowPing", "on", 0);
  }

  if(isDefined(stuckto)) {
    cover.moving_platform = stuckto;

    if(!isDefined(stuckto.var_348fd0d69ef0920a)) {
      stuckto.var_348fd0d69ef0920a = [];
    }

    stuckto.var_348fd0d69ef0920a = arraycombineunique(stuckto.var_348fd0d69ef0920a, [cover]);
    data = spawnStruct();
    data.linkparent = cover.moving_platform;
    data.deathoverridecallback = &tac_cover_on_destroyed_by_mover;
    data.validateaccuratetouching = 1;
    cover thread movers::handle_moving_platforms(data);
    cover thread tac_cover_destroy_on_unstuck(coverdata);
  } else {
    data = spawnStruct();
    data.deathoverridecallback = &tac_cover_on_destroyed_by_mover;
    data.validateaccuratetouching = 1;
    cover thread movers::handle_moving_platforms(data);
  }

  if(isDefined(door)) {
    if(isDefined(door.blockingcover)) {
      door.blockingcover[[coverdata.destroyfunc]]();
    }

    cover.blockeddoor = door;
    door.blockingcover = cover;
  }

  if(isDefined(doubledoor)) {
    cover.blockeddoubledoor = doubledoor;
    doubledoor.blockingcover = cover;
  }

  thread weapons::monitordisownedequipment(self, cover);

  if(issuper) {
    cover thread tac_cover_destroy_on_disowned(self, coverdata);
    cover thread tac_cover_destroy_on_timeout(coverdata);
    cover thread function_242f6f62b81b6158(self, coverdata);
  }

  cover function_a4ebfb83ec0621b9(&tac_cover_destroy);

  if(isDefined(level.elevators)) {
    foreach(elevators in level.elevators) {
      elevators thread elevators::deployablecover_isentitytouchingdoortrigger(cover);
    }
  }

  cover thread tac_cover_destroy_on_game_end(coverdata);

  if(isDefined(coverdata.onspawnfunc)) {
    self thread[[coverdata.onspawnfunc]](cover);
  }

  cover.superref = "super_tac_cover";
  cover.headiconid = entityheadicons::setheadicon_fieldupgrade(cover);
  thread weapons::outlineequipmentforowner(cover);
  cover thread perk_equipmentping::runequipmentping();
  challenges::function_a0936b0e5b4550f3("super_tac_cover", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["deployableCoverUsed"])) {
      self.leaderboarddata["deployableCoverUsed"] = self.leaderboarddata["deployableCoverUsed"] + 1;
    }

    if(isDefined(level.leaderboardfunc["deployableCoverUsed"])) {
      [[level.leaderboardfunc["deployableCoverUsed"]]](self, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:xbb>");

    if(isDefined(self.pers["deployableCoverUsed"])) {
      self.pers["deployableCoverUsed"] = self.pers["deployableCoverUsed"] + 1;
    }
  }

  if(superbundle.var_67296742aaa265f9) {
    cover thread supers_mp::function_24bd67c384c2e606(level.taccover_timeout);
    cover thread supers_mp::function_3a21005bdaf91ac2(superbundle);
    cover thread supers_mp::function_e7c245e9675fdabb(level.taccover_timeout, &tac_cover_destroy);
  }

  self notify(#"hash_2be773c1e7788cde");
  return true;
}

function function_c5543a31fbf65b6(super) {
  superowner = super.owner;
  refname = super.superref ?? super.equipmentref;
  superowner supers_mp::function_8cb3b4861e05f17(refname, super.damagetaken, super.timeremaining);
  superowner br_pickups::forcegivesuper("super_tac_cover", 1, 0, 0, 0);
  super supers_mp::function_e2c263f3ee5d2d92(super.damagetaken, level.taccover_timeout);
  level thread common_item::function_e8dfe5e68a7a03b4(superowner, supers::function_5ffd3dfa9cc1e8de("super_tac_cover"));
  superowner thread supers_mp::function_5c28588f733c7388(super.timeremaining, level.taccover_timeout);
  super tac_cover_destroy(1, 0, 0);
  return true;
}

function tac_cover_spawn_internal(cover) {
  cover endon(#"death");
  collision = tac_cover_spawn_collision(cover);
  cover validatecollision(collision, level.taccovercollision);
  cover.collision = collision;
  collision.cover = cover;
  collision.moverdoesnotkill = 1;
  var_f82f6cda7a84783a = 1;
  weapons::onequipmentplanted(cover, "equip_tac_cover", &tac_cover_destroy, undefined, var_f82f6cda7a84783a);
  utility::function_969f9f5596dba07a(collision, &function_2894eaa7000e4283);

  if(false) {
    cover tac_cover_set_can_damage(1);
  }

  if(isDefined(cover.blockeddoor)) {
    cover setscriptablepartstate("effects", "plantStartDoor", 0);
  } else {
    cover setscriptablepartstate("effects", "plantStart", 0);
  }

  wait tac_cover_get_deploy_anim_dur();

  if(true) {
    cover tac_cover_set_can_damage(1);
  }

  if(isDefined(cover.blockeddoor)) {
    cover setscriptablepartstate("effects", "plantEndDoor", 0);
    return;
  }

  cover setscriptablepartstate("effects", "plantEnd", 0);
}

function tac_cover_spawn_collision(cover) {
  if(!isDefined(level.taccovercollision)) {
    return;
  }

  collision = spawn("script_model", cover.origin);
  collision dontinterpolate();
  collision.angles = cover.angles;
  collision clonebrushmodeltoscriptmodel(level.taccovercollision);
  collision linkTo(cover);
  collision setentityowner(cover);
  collision disconnectPaths();
  coverdir = anglesToForward(cover.angles);
  var_72425a4a8d49ae02 = cover.origin + coverdir * 25;
  var_7242594a8d49abcf = cover.origin + coverdir * -25;
  createnavlink("tacCover1", var_72425a4a8d49ae02, var_7242594a8d49abcf, "traverse_warp_across", 1920);
  createnavlink("tacCover2", var_7242594a8d49abcf, var_72425a4a8d49ae02, "traverse_warp_across", 1920);
  return collision;
}

function tac_cover_destroy(immediate, wasdestroyed, killedbyexplosive = 0) {
  deletiondelay = 0;

  if(!immediate) {
    deletiondelay = 0.2 + tac_cover_get_destroy_anim_dur();
  }

  dmg = self.maxhealth;

  if(self.damagetaken < self.maxhealth) {
    dmg = self.damagetaken;
  }

  if(!isDefined(dmg)) {
    dmg = 1250;
  }

  self.owner challenges::function_a0936b0e5b4550f3("super_tac_cover", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), int(dmg));
  analyticslog::logevent_fieldupgradeexpired(self.owner, self.superid, int(dmg), istrue(wasdestroyed));

  if(isDefined(self.moving_platform)) {
    index = function_f02c63b99c9614c9(self.moving_platform.var_348fd0d69ef0920a, self);

    if(isDefined(index)) {
      self.moving_platform.var_348fd0d69ef0920a = arrayremove(self.moving_platform.var_348fd0d69ef0920a, self);

      if(self.moving_platform.var_348fd0d69ef0920a.size == 0) {
        self.moving_platform.var_348fd0d69ef0920a = undefined;
      }
    }
  }

  thread tac_cover_destroy_internal(deletiondelay, killedbyexplosive);
  thread tac_cover_delete(deletiondelay);
}

function tac_cover_destroy_internal(deletiondelay, killedbyexplosive) {
  if(isDefined(self.headiconid)) {
    entityheadicons::setheadicon_deleteicon(self.headiconid);
    self.headiconid = undefined;
  }

  if(!isDefined(killedbyexplosive)) {
    killedbyexplosive = 0;
  }

  if(isDefined(self.blockeddoor)) {
    self.blockeddoor val::reset_all("tac_cover_door");
    self.blockeddoor.blockingcover = undefined;
  }

  if(isDefined(self.blockeddoubledoor)) {
    self.blockeddoubledoor val::reset_all("tac_cover_door");
    self.blockeddoubledoor.blockingcover = undefined;
  }

  if(deletiondelay > 0) {
    if(killedbyexplosive >= 1) {
      if(killedbyexplosive == 1) {
        self setscriptablepartstate("effects", "destroyStartExplosive");
      } else {
        self setscriptablepartstate("effects", "destroyStartExplosiveBehind");
      }
    } else {
      self setscriptablepartstate("effects", "destroyStart");
    }

    wait tac_cover_get_destroy_anim_dur();
    self setscriptablepartstate("effects", "destroyEnd");
  }

  if(isDefined(self.collision)) {
    self.collision connectpaths();
    self.collision delete();
  }

  destroynavlink("tacCover1");
  destroynavlink("tacCover2");
}

function tac_cover_delete(deletiondelay) {
  if(self.isdestroyed) {
    return;
  }

  self.isdestroyed = 1;
  self notify(#"death");
  weapon::deregistermine();
  owner = self.owner;

  if(isDefined(owner)) {
    owner weapons::removeequip(self);
  }

  if(true) {
    damage::monitordamageend();
    self thermaldrawdisable();
  }

  if(isDefined(self.collision)) {
    self.collision connectpaths();
    self.collision delete();
  }

  wait deletiondelay;
  self delete();
}

function function_2894eaa7000e4283() {
  self.cover tac_cover_destroy(0, 0, 0);
}

function tac_cover_destroy_on_timeout(coverdata) {
  self endon(#"death");
  wait level.taccover_timeout;
  self thread[[coverdata.destroyfunc]](undefined, 0, 0);
}

function tac_cover_destroy_on_game_end(coverdata) {
  self endon(#"death");
  level waittill(#"game_ended");
  self[[coverdata.destroyfunc]](undefined, 0, 0);
}

function tac_cover_destroy_on_unstuck(coverdata) {
  self endon(#"death");

  while(isDefined(self getlinkedparent())) {
    waitframe();
  }

  self[[coverdata.destroyfunc]](undefined, 0, 0);
}

function tac_cover_set_can_damage(bool) {
  if(true) {
    if(bool) {
      var_780303e63ea9cec8 = isDefined(self.perks["specialty_rugged_eqp"]);
      maxhealth = var_780303e63ea9cec8 ? 1250 : 1000;
      maxhealth = isDefined(self.perks["specialty_mod_health_max"]) ? 1250 : 1000;
      damagefeedback = "hitequip";
      thread damage::monitordamage(maxhealth, damagefeedback, &tac_cover_handle_fatal_damage, &tac_cover_handle_damage, 0);
      self thermaldrawenable();
      return;
    }

    damage::monitordamageend();
    self thermaldrawdisable();
  }
}

function tac_cover_handle_damage(data) {
  damage = tac_cover_adjust_damage(data);

  if(isDefined(self.owner)) {
    remaininghealth = max(self.maxhealth - self.damagetaken, 0);
    var_c94500eca0d51dcc = int(min(remaininghealth, damage));
    self.owner supers_mp::combatrecordsupermisc("super_tac_cover", var_c94500eca0d51dcc);
    blockscoreevent = level.var_67024f288fe6e88 && self.var_aec62f8d7bb2e199;

    if(data.attacker != self.owner && data.attacker.team != self.owner.team && !blockscoreevent) {
      self.var_aec62f8d7bb2e199 = 1;
      self.owner namespace_5f4bb62dbf67ff87::doonactionscoreevent(1, "tacCoverShot", 3);
    }
  }

  return damage;
}

function tac_cover_adjust_damage(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  meansofdeath = data.meansofdeath;
  damage = data.damage;

  if(objweapon.basename == "thermite_av_mp") {
    return 200;
  }

  if(damage::issmallsplashdamage(data.objweapon)) {
    return 0;
  }

  if(objweapon.basename == "thermite_bolt_mp") {
    return 83.3333;
  }

  if(objweapon.basename == "thermite_xmike109_mp") {
    return 62.5;
  }

  if(weapon::isthrowingknife(objweapon) || weapon::isthrowingstar(objweapon.basename)) {
    return 0;
  }

  if(meansofdeath == "MOD_MELEE" || meansofdeath == "MOD_IMPACT") {
    if(meansofdeath == "MOD_IMPACT" && objweapon.classname == "grenade") {
      return damage;
    }

    return 333.333;
  }

  if(objweapon.basename == "iw9_dm_crossbow_mp" && meansofdeath != "MOD_MELEE") {
    return 0;
  }

  if(meansofdeath == "MOD_CRUSH" && isDefined(data.inflictor) && data.inflictor.classname == "script_vehicle") {
    if(isDefined(attacker) && !weapons::friendlyfirecheck(self.owner, attacker)) {
      return damage;
    }
  }

  if(isexplosivedamagemod(data.meansofdeath)) {
    if(objweapon.basename == "semtex_xmike109_mp") {
      return 333.333;
    }

    if(damage >= 9999) {
      return damage;
    }

    return 700;
  }

  damage = damage::handleapdamage(objweapon, meansofdeath, damage, attacker);
  damage = damage::handleshotgundamage(objweapon, meansofdeath, damage);
  return damage;
}

function tac_cover_handle_fatal_damage(data) {
  attacker = data.attacker;
  killedbyexplosive = 0;

  if(data.meansofdeath == "MOD_EXPLOSIVE") {
    killedbyexplosive = 1;
    var_5516b7dbe4fa4804 = anglesToForward(self.angles);
    var_5516b7dbe4fa4804 = vectorNormalize(var_5516b7dbe4fa4804);
    var_7a69be9e5585ab0d = vectortoangles(self.origin - data.point);
    var_7a69be9e5585ab0d = anglesToForward(var_7a69be9e5585ab0d);
    var_7a69be9e5585ab0d = vectorNormalize(var_7a69be9e5585ab0d);
    var_767886f991ac2024 = vectordot(var_5516b7dbe4fa4804, var_7a69be9e5585ab0d);

    if(var_767886f991ac2024 >= 0) {
      killedbyexplosive = 2;
    }
  }

  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker thread points::doscoreevent(#"destroyed_equipment");
  }

  thread tac_cover_destroy(undefined, 1, killedbyexplosive);
}

function tac_cover_deploy_freeze_controls() {
  if(!isDefined(self.taccoverfrozecontrols)) {
    slot = equipment_mp::findequipmentslot("equip_tac_cover");

    if(slot == "primary") {
      val::set("tac_cover_deploy", "equipment_primary", 0);
    } else {
      val::set("tac_cover_deploy", "equipment_secondary", 0);
    }

    val::set("tac_cover_deploy", "usability", 0);
    val::set("tac_cover_deploy", "gesture", 0);
    self.taccoverfrozecontrols = slot;
  }
}

function tac_cover_deploy_unfreeze_controls() {
  if(isDefined(self.taccoverfrozecontrols)) {
    slot = self.taccoverfrozecontrols;
    val::reset_all("tac_cover_deploy");
    self.taccoverfrozecontrols = undefined;
  }
}

function tac_cover_ignore_list(player) {
  ignorelist = [player];
  game_utility::createprojectilepartition();

  foreach(array in level.projectilepartition utility::function_92fef8fe5211a388(player.origin)) {
    foreach(projectile in array) {
      if(!isDefined(projectile)) {
        continue;
      }

      isowner = projectile.owner == player;
      istaccover = projectile.equipmentref == "equip_tac_cover";
      isweapondrop = projectile.equipmentref == "equip_ammo_box";

      if(!isowner && (istaccover || isweapondrop)) {
        continue;
      }

      ignorelist[ignorelist.size] = projectile;
    }
  }

  return ignorelist;
}

function tac_cover_can_place_on(ent) {
  if(isPlayer(ent)) {
    return false;
  }

  if(ent getnonstick()) {
    return false;
  }

  if(ent.mountmantlemodel) {
    return false;
  }

  if(isDefined(ent.cover) && ent.cover.equipmentref == "equip_tac_cover") {
    return false;
  }

  if(ent.classname == "misc_turret") {
    return false;
  }

  if(ent.classname == "script_vehicle") {
    return false;
  }

  return true;
}

#using_animtree("scriptables");

function tac_cover_get_deploy_anim_dur() {
  return getanimlength(%wm_spawn_2h_deployable_cover_fire);
}

function tac_cover_get_destroy_anim_dur() {
  return false;
}

function tac_cover_on_fired_super() {
  return function_833ed4e3d5304b27(1, "super_tac_cover");
}

function tac_cover_on_take_super() {
  tac_cover_on_take(undefined, undefined, 1);
}

function tac_cover_destroy_on_disowned(owner, coverdata) {
  self endon(#"death");
  owner endon(#"hash_ae221898b4ce1473");
  owner utility::waittill_any("joined_team", "disconnect");
  self[[coverdata.destroyfunc]](undefined, 0, 0);
}

function function_242f6f62b81b6158(owner, coverdata) {
  self endon(#"death");
  owner endon(#"hash_ae221898b4ce1473");
  owner endon(#"joined_team");
  owner endon(#"disconnect");
  owner waittill(#"tac_cover_spawned");
  self thread[[coverdata.destroyfunc]](undefined, 0, 0);
}

function tac_cover_on_destroyed_by_mover(data) {
  tac_cover_destroy(undefined, 0, 0);
}

function private function_31b04984cfb67897(blockerorigin, blockerrad, blockerheight, blockeroffset, var_648d0c8837ac2c4d) {
  if(!isDefined(level.var_d29d934032eafa1f)) {
    level.var_d29d934032eafa1f = [];
  }

  outblocker = spawnStruct();
  outblocker.targetname = "dcover_blocker_struct";
  outblocker.origin = blockerorigin;
  outblocker.radius = blockerrad;
  outblocker.height = blockerheight;
  outblocker.offset = (0, 0, blockeroffset);
  outblocker.var_648d0c8837ac2c4d = var_648d0c8837ac2c4d;
  level.var_d29d934032eafa1f[level.var_d29d934032eafa1f.size] = outblocker;
  return outblocker;
}

function private function_253ea80d7aa89506(blockerorigin) {
  outblocker = function_31b04984cfb67897(blockerorigin, 80, 96, -6, undefined);
  return outblocker;
}

function private function_36894ebef78e1312(blockerorigin) {
  outblocker = function_31b04984cfb67897(blockerorigin, 140, 96, -6, undefined);
  return outblocker;
}

function private function_44b75c6a85a44271(var_b9b6c809a621407f) {
  assert(var_b9b6c809a621407f.targetname == "<dev string:x105>", "<dev string:x11b>");
  assert(isvector(var_b9b6c809a621407f.origin), "<dev string:x15d>");
  assert(isnumber(var_b9b6c809a621407f.radius), "<dev string:x1b1>");
  assert(isnumber(var_b9b6c809a621407f.height), "<dev string:x205>");

  if(!isDefined(var_b9b6c809a621407f.offset)) {
    var_b9b6c809a621407f.offset = -6;
  }
}

function function_b62286be6e7bd5ea(fixuporigin, var_1d2504499b240272) {
  switch (var_1d2504499b240272) {
    case 0:
      function_253ea80d7aa89506(fixuporigin);
      break;
    case 1:
      function_36894ebef78e1312(fixuporigin);
      break;
    default:
      assertmsg("<dev string:x259>");
      break;
  }
}

function function_392c0c103478e629(var_1d2504499b240272) {
  outrad = undefined;

  switch (var_1d2504499b240272) {
    case 0:
      outrad = 80;
      break;
    case 1:
      outrad = 140;
      break;
    default:
      break;
  }

  return outrad;
}

function function_889276bc68f5c2b1(blockerorigin, blockerrad, blockerheight, blockeroffset, var_648d0c8837ac2c4d) {
  assert(isDefined(blockerorigin), "<dev string:x2a2>");
  assert(isDefined(blockerrad), "<dev string:x2ec>");

  if(!isDefined(blockerheight)) {
    blockerheight = 96;
  }

  if(!isDefined(blockeroffset)) {
    blockeroffset = -6;
  }

  function_31b04984cfb67897(blockerorigin, blockerrad, blockerheight, blockeroffset, var_648d0c8837ac2c4d);
}

function function_3ccdda4fe319f948(targetpos) {
  if(0 || !isDefined(level.var_9dbe78d9b5f80d49)) {
    return false;
  }

  foreach(invalidtrigger in level.var_9dbe78d9b5f80d49) {
    if(ispointinvolume(targetpos + (0, 0, 8), invalidtrigger)) {
      return true;
    }
  }

  return false;
}

function function_c5748aa5603956d6(targetpos) {
  if(0 || !isDefined(level.var_afb53c07201a0e37)) {
    return false;
  }

  foreach(invalidvolume in level.var_afb53c07201a0e37) {
    if(ispointinvolume(targetpos + (0, 0, 8), invalidvolume)) {
      return true;
    }
  }

  return false;
}

function function_e83e0149fc5e45ea(targetpos) {
  if(0 || !isDefined(level.var_207b1809714309a)) {
    return false;
  }

  foreach(invalidstruct in level.var_207b1809714309a) {
    var_3bf1b5fdc73588b2 = squared(32);

    if(isDefined(invalidstruct.radius)) {
      var_3bf1b5fdc73588b2 = squared(invalidstruct.radius);
    }

    zmin = invalidstruct.origin[2] - 8;
    zmax = zmin + (invalidstruct.height ?? 96);
    var_5c2c7f82d6fa9220 = targetpos[2] >= zmin && targetpos[2] <= zmax;

    if(distance2dsquared(invalidstruct.origin, targetpos) < var_3bf1b5fdc73588b2 && var_5c2c7f82d6fa9220) {
      return true;
    }
  }

  return false;
}

function function_fe56b777eaef1846(org, rad, height) {
  if(false) {
    return 0;
  }

  if(!isDefined(level.var_207b1809714309a)) {
    level.var_207b1809714309a = [];
  }

  invalidstruct = spawnStruct();
  invalidstruct.targetname = "dcover_invalid_struct";
  invalidstruct.origin = org;
  invalidstruct.radius = rad;
  invalidstruct.height = height;
  level.var_207b1809714309a[level.var_207b1809714309a.size] = invalidstruct;
  return invalidstruct;
}