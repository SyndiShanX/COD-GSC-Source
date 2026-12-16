/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_callouts.gsc
***************************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace br_callouts;

function init() {
  level.calloutglobals.namelocations = [];

  if(!level.calloutglobals.var_e3610645ced210b2 && !isDefined(level.calloutglobals.calloutlist) && (!isDefined(level.calloutglobals.callouttable) || !tableexists(level.calloutglobals.callouttable))) {
    return;
  }

  minx = level.mapcorners[0].origin[0];
  maxx = level.mapcorners[1].origin[0];
  sizex = maxx - minx;
  miny = level.mapcorners[0].origin[1];
  maxy = level.mapcorners[1].origin[1];
  sizey = maxy - miny;

  if(level.calloutglobals.var_e3610645ced210b2) {
    level.calloutglobals.var_6c351155c27cf4ac = [];
    sitecount = function_fd6ceee336caaf26(1);

    for(siteidx = 0; siteidx < sitecount; siteidx++) {
      site = function_e1b7d58d23ea03ff(1, siteidx);
      region = function_ba8494ae1c952908(1, site.region);
      ref = region.name + " site_" + siteidx;
      assert(!isDefined(level.calloutglobals.namelocations[ref]), "<dev string:x24>" + ref + "<dev string:x32>" + level.mapname);
      namedlocation = spawnStruct();
      namedlocation.origin = site.origin;
      level.calloutglobals.namelocations[ref] = namedlocation;
      level.calloutglobals.var_6c351155c27cf4ac[siteidx] = ref;
    }
  } else if(isDefined(level.calloutglobals.calloutlist)) {
    foreach(callout in level.calloutglobals.calloutlist) {
      if(!callout.var_5259e19e2e2307fd) {
        continue;
      }

      x = callout.xfrac;
      x = float(x);
      x = x * sizex + minx;
      y = callout.yfrac;
      y = float(y);
      y = y * sizey + miny;
      radius = callout.radius;
      radius = float(radius);
      ref = callout.calloutref;
      namedlocation = spawnStruct();
      namedlocation.origin = (x, y, 0);
      namedlocation.radius = radius;
      level.calloutglobals.namelocations[ref] = namedlocation;
    }
  } else {
    for(row = 0; true; row++) {
      var_5259e19e2e2307fd = tablelookupbyrow(level.calloutglobals.callouttable, row, 5);

      if(!isDefined(var_5259e19e2e2307fd) || var_5259e19e2e2307fd == "") {
        break;
      }

      if(var_5259e19e2e2307fd != "1") {
        continue;
      }

      x = tablelookupbyrow(level.calloutglobals.callouttable, row, 6);
      x = float(x);
      x = x * sizex + minx;
      y = tablelookupbyrow(level.calloutglobals.callouttable, row, 7);
      y = float(y);
      y = y * sizey + miny;
      radius = tablelookupbyrow(level.calloutglobals.callouttable, row, 8);
      radius = float(radius);
      ref = tablelookupbyrow(level.calloutglobals.callouttable, row, 1);
      namedlocation = spawnStruct();
      namedlocation.origin = (x, y, 0);
      namedlocation.radius = radius;
      level.calloutglobals.namelocations[ref] = namedlocation;
    }
  }

  callback::callback(#"hash_86e3c1e73a4b02c6");
}

function getlocationnameforpoint(point) {
  locname = "";

  if(level.calloutglobals.var_e3610645ced210b2) {
    siteidx = function_2d6761e072b4e500(1, point);

    if(isDefined(siteidx)) {
      locname = level.calloutglobals.var_6c351155c27cf4ac[siteidx];
    }
  } else {
    foreach(name, info in level.calloutglobals.namelocations) {
      if(distance2dsquared(point, info.origin) <= info.radius * info.radius) {
        locname = name;
        break;
      }
    }
  }

  return locname;
}

function private function_a7e49ff4f379c07c() {
  if(level.calloutglobals.var_e3610645ced210b2) {
    function_25f710938c304f4b(0, 1);
    return;
  }

  foreach(ref, loc in level.calloutglobals.namelocations) {
    utility::draw_circle(loc.origin, loc.radius, (1, 1, 0), 1, 0, 1);
    debugstar(loc.origin, (1, 1, 0), 1, ref, 1);
  }
}

function private function_b04b6df53b0ffc7() {
  showtablets = isDefined(level.questinfo) && isDefined(level.questinfo.debuginfo) && isDefined(level.questinfo.debuginfo.locationtablets);

  foreach(ref, loc in level.calloutglobals.namelocations) {
    if(showtablets && isDefined(level.questinfo.debuginfo.locationtablets[ref])) {
      foreach(tablet in level.questinfo.debuginfo.locationtablets[ref]) {
        sphere(tablet.origin, 30, (1, 0, 0));
        line(tablet.origin, loc.origin, (1, 0, 0));
      }
    }
  }
}

function function_ba35b32b217357da() {
  if(level.var_975cf749ad8eb88c) {
    level.var_975cf749ad8eb88c = 0;
    level notify(#"hash_2885e1088e6de365");
    return;
  }

  level endon(#"hash_2885e1088e6de365");
  level.var_975cf749ad8eb88c = 1;

  while(true) {
    function_a7e49ff4f379c07c();
    function_b04b6df53b0ffc7();
    waitframe();
  }
}

# /