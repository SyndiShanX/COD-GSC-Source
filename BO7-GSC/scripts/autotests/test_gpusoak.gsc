/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\test_gpusoak.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_player;

#namespace test_gpusoak;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/test_gpusoak.gsc", #"GP", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  autotests::function_5c8c87763724c132();
  return true;
}

function function_749fab9fb8e11de7() {
  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player found?", isDefined(player), "scripts/autotests/test_gpusoak.gsc", 29);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  adddebugcommand("<dev string:x24>");

  mapinfo = level.mapinfobundle;

  if(!isDefined(mapinfo)) {
    mapinfo = getmapscriptbundle();
  }

  assert(isDefined(mapinfo));
  minx = min(level.mapcorners[0].origin[0], level.mapcorners[1].origin[0]);
  maxx = max(level.mapcorners[0].origin[0], level.mapcorners[1].origin[0]);
  miny = min(level.mapcorners[0].origin[1], level.mapcorners[1].origin[1]);
  maxy = max(level.mapcorners[0].origin[1], level.mapcorners[1].origin[1]);

  while(true) {
    x = randomfloatrange(minx, maxx);
    y = randomfloatrange(miny, maxy);
    startpos = (x, y, 10000);
    endpos = (x, y, 10000 * -1);
    pos = physicstrace(startpos, endpos);
    player setOrigin((pos[0], pos[1], pos[2] + 6));
    wait 5;
  }
}