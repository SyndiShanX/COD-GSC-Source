/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_521d03fc877a39d5.gsc
**********************************************/

#using script_1f0925d68f1e342a;
#using scripts\mp\maps\mp_sat_sm_blackheart\mp_sat_sm_blackheart_fx.gsc;
#using scripts\mp\maps\mp_sat_sm_blackheart\mp_sat_sm_blackheart_lighting.gsc;
#using scripts\mp\maps\mp_sat_sm_blackheart\gen\mp_sat_sm_blackheart_art.gsc;
#using scripts\common\active_env\utility;
#using scripts\common\utility;
#using scripts\mp\animation_suite;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_74c3e213f50138ab;

function main() {
  namespace_c27a42c0b921be21::main();
  namespace_23884d86ef732f42::main();
  namespace_41284cfee24b6ee8::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_sm_blackheart");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level thread animation_suite::animationsuite();
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546();
  level thread function_b5a1830ba071cd6e();
  level thread function_50465d3ceef5a8e1();
  level thread function_bcd02f3e49364a6c();
  weaponfilter = [#"drone_launcher": 1];
  utility::function_4e5ab2f37bcfee0f(weaponfilter);
}

function function_b5a1830ba071cd6e() {
  var_27936881f6260659 = getEntArray("drill_org", "targetname");

  foreach(controller in var_27936881f6260659) {
    controller thread function_47e97d05fae04227();
  }

  drill_vac = getEntArray("drill_vac", "targetname");

  foreach(var_7f4b7b2d8e8d3b97 in drill_vac) {
    var_7f4b7b2d8e8d3b97 thread function_6a14488aa9b2f6ef();
  }
}

function function_47e97d05fae04227() {
  rotate_angle = 18;
  rotate_time = 1.4;
  parts = getEntArray(self.target, "targetname");
  utility::array_call(parts, &linkto, self);

  while(true) {
    self rotateroll(rotate_angle, rotate_time);
    wait rotate_time;
  }
}

function function_6a14488aa9b2f6ef() {
  rotate_angle = 18;
  rotate_time = 1.4;

  while(true) {
    self rotatepitch(rotate_angle, rotate_time);
    self waittill(#"rotatedone");
  }
}

function function_50465d3ceef5a8e1() {
  var_9259692e2b4b537b = getEnt("crane_part", "targetname");
  crane_decals = getEnt("crane_decals", "targetname");
  pivot = getEnt("crane_part_pivot", "targetname");

  if(isDefined(var_9259692e2b4b537b) && isDefined(crane_decals) && isDefined(pivot)) {
    crane_decals linkTo(var_9259692e2b4b537b);
    var_9259692e2b4b537b linkTo(pivot);
    pivot rotateby((0, 0, 1.5), 1.5, 0.25, 0.25);
    wait 1.5;

    while(true) {
      pivot rotateby((0, 0, -3), 3, 0.25, 0.25);
      wait 3;
      pivot rotateby((0, 0, 3), 3, 0.25, 0.25);
      wait 3;
    }
  }
}

function function_bcd02f3e49364a6c() {
  sub_body = getEnt("sub_body", "targetname");
  pivot = getEnt("sub_crane_pivot", "targetname");
  sub_parts = getEntArray("sub_parts", "targetname");
  var_273a75f31028ba0f = utility::getStructArray("sub_water_fx", "targetname");

  foreach(loc in var_273a75f31028ba0f) {
    loc thread function_b13776c9a731d111(pivot);
  }

  if(isDefined(sub_body) && isDefined(sub_parts) && isDefined(pivot)) {
    foreach(part in sub_parts) {
      part linkTo(sub_body);
    }

    sub_body linkTo(pivot);
    pivot rotateby((0.25, 0, 0), 1, 0.1, 0.1);
    wait 1;

    while(true) {
      pivot rotateby((-0.5, 0, 0), 2, 0.25, 0.25);
      wait 2;
      pivot rotateby((0.5, 0, 0), 2, 0.25, 0.25);
      wait 2;
    }
  }
}

function function_b13776c9a731d111(sub_body) {
  water_vfx = level._effect["water_vfx"];
  fx_tag = "tag_origin";
  var_c5e4c225d83e9ffa = utility::spawn_tag_origin(self.origin, self.angles);
  var_c5e4c225d83e9ffa show();
  var_c5e4c225d83e9ffa linkTo(sub_body);
  playFXOnTag(water_vfx, var_c5e4c225d83e9ffa, fx_tag);
}