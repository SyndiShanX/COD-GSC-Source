/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_68d473e709325c15.gsc
**********************************************/

#using scripts\mp\maps\mp_sat_barrel\mp_sat_barrel_fx.gsc;
#using scripts\mp\maps\mp_sat_barrel\mp_sat_barrel_lighting.gsc;
#using scripts\mp\maps\mp_sat_barrel\gen\mp_sat_barrel_art.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\animation_suite;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_983cd6df82a957c5;

function main() {
  namespace_5f67e743709a1d0b::main();
  namespace_70048abf189e93e0::main();
  namespace_b75cd873cb29afae::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_barrel");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level thread animation_suite::animationsuite();
  thread function_7cb6303f75084cc0();
  function_4e5ab2f37bcfee0f();
}

function private function_4e5ab2f37bcfee0f() {
  var_619d6a48f5a56867 = getEntArray("no_equipment_zone", #script_noteworthy);
  weaponfilter = [#"dart_mark_zero": 1, #"drone_launcher": 1];

  foreach(var_4f16c60769e4f39a in var_619d6a48f5a56867) {
    var_4f16c60769e4f39a.weaponfilter = weaponfilter;
  }

  callback::callback(#"hash_500e33f5505ca842", {
    #var_619d6a48f5a56867: var_619d6a48f5a56867
  });
}

function function_7cb6303f75084cc0() {
  level waittill(#"scriptables_ready");
  train_start = utility::getStruct("train_start", "targetname");
  train_end = utility::getStruct("train_end", "targetname");
  node = utility::getStruct("train_node", "script_noteworthy");

  if(!isDefined(node)) {
    return;
  }

  node.mover = spawn("script_origin", train_start.origin);
  node.var_6a9d06707eca9ac7 = [];
  segments = getEntArray(node.target, "targetname");

  if(segments.size <= 0) {
    return;
  }

  foreach(ent in segments) {
    if(ent.script_noteworthy == "train_front") {
      node.train_front = ent;
    }

    if(ent.script_noteworthy == "train_back") {
      node.train_back = ent;
    }

    if(ent.script_noteworthy == "train_cabin") {
      node.var_6a9d06707eca9ac7[node.var_6a9d06707eca9ac7.size] = ent;
    }
  }

  if(isDefined(node.var_6a9d06707eca9ac7)) {
    foreach(var_d260d2bbd00b377f in node.var_6a9d06707eca9ac7) {
      var_d260d2bbd00b377f linkTo(node.mover);
    }

    node.train_front enablelinkTo();
    node.train_front linkTo(node.mover);
    node.train_back enablelinkTo();
    node.train_back linkTo(node.mover);
  }

  level waittill(#"prematch_done");
  direction = "up";

  while(true) {
    if(direction == "up") {
      node.mover moveTo(train_end.origin, 15);
      node.train_front setscriptablepartstate("sfx", "on");
      node.train_back setscriptablepartstate("sfx", "off");
      direction = "down";
      wait randomintrange(45, 125);
    }

    if(direction == "down") {
      node.mover moveTo(train_start.origin, 15);
      node.train_front setscriptablepartstate("sfx", "off");
      node.train_back setscriptablepartstate("sfx", "on");
      direction = "up";
      wait randomintrange(45, 125);
    }
  }
}