/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_22b6a37515112f37.gsc
**********************************************/

#using script_3ee737e622a49ddb;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_4243d25bae855713;

function execute(params) {
  function_fff8803f7fcc8087(params);
  function_2b6df93f9fa14944(params);
  var_985da84c1a3a2aa0 = anglestoright(self.angles) * params.var_aafb05c6ff3acb99.x;
  var_e3eb0afdf490177f = anglesToForward(self.angles) * params.var_aafb05c6ff3acb99.y;
  var_980aaf00e75507bf = anglestoup(self.angles) * params.var_aafb05c6ff3acb99.z;
  self.var_e86e368773d70ace = params.var_c1323fa407fe1f78;
  self.var_95e4b849d64b36ca = params.var_23e6090432ea91cc;
  self.var_56a124efdb9ad8db = var_985da84c1a3a2aa0 + var_e3eb0afdf490177f + var_980aaf00e75507bf;
  self.var_30c3cb60795e9abc = self.var_30c3cb60795e9abc > 0 ? self.var_30c3cb60795e9abc : params.var_7591c7d0cc33e4d;

  if(!isDefined(self.var_e3ced565c2db8a3e)) {
    self.var_e3ced565c2db8a3e = params.radius;
  }

  if(!isDefined(self.var_f1254bfe6aa67aa4)) {
    self.var_f1254bfe6aa67aa4 = params.var_a18892d9b725c20e;
  }

  if(!isDefined(self.var_8e8e1704c530bc3f)) {
    self.var_8e8e1704c530bc3f = {
      #params: params, #destructible: self
    };
  }

  if(self.var_e86e368773d70ace && !level callback::exists(#"on_ai_killed", &function_8c5e06ee1e60aeb7, self.var_8e8e1704c530bc3f)) {
    level callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7, self.var_8e8e1704c530bc3f);
  }

  if(self.var_95e4b849d64b36ca && !level callback::exists(#"player_death", &function_8c5e06ee1e60aeb7, self.var_8e8e1704c530bc3f)) {
    level callback::add(#"player_death", &function_8c5e06ee1e60aeb7, self.var_8e8e1704c530bc3f);
  }
}

function private function_fff8803f7fcc8087(params) {
  if(!utility::fxexists(#"hash_604cfaa80b608b89") && isDefined(params.var_c47e604197899c10) && params.var_c47e604197899c10 != "") {
    utility::add_fx(#"hash_604cfaa80b608b89", params.var_c47e604197899c10);
  }

  if(!utility::fxexists(#"hash_88f6d1ad054f367a") && isDefined(params.var_734bd925083510d5) && params.var_734bd925083510d5 != "") {
    utility::add_fx(#"hash_88f6d1ad054f367a", params.var_734bd925083510d5);
  }

  if(!utility::fxexists(#"hash_929c5a896f6cb634") && isDefined(params.var_885330eefe2c947) && params.var_885330eefe2c947 != "") {
    utility::add_fx(#"hash_929c5a896f6cb634", params.var_885330eefe2c947);
  }

  self.var_be660d5924a1eaaf = params.var_f07b39699a5482de;
  self.var_8522d40367bee98b = params.var_cef840be81ac44d4;
}

function private function_2b6df93f9fa14944(params) {
  self.var_5aeac251bf8e959d = params.var_77fb28a8d2d1b0b8;
  self.var_51f5e4bbe463ed23 = params.var_33bd62a0a5137f71;
}

function private function_8c5e06ee1e60aeb7(var_b19ce51dfc12b7f8, var_711ded5f47cb3781) {
  if(!var_711ded5f47cb3781 || !var_711ded5f47cb3781.destructible) {
    return;
  }

  destructible = var_711ded5f47cb3781.destructible;
  attacker = var_b19ce51dfc12b7f8.eattacker ?? var_b19ce51dfc12b7f8.attacker;
  params = var_711ded5f47cb3781.params;

  if(destructible function_2b1d7974f9c50ccc(self, destructible.var_e3ced565c2db8a3e, attacker)) {
    destructible thread function_964378bebf28e413(self, params.travelspeed, attacker);
  }
}

function private function_2b1d7974f9c50ccc(var_74ef24ae7dede8b, max_radius, attacker) {
  var_e4ba46cad2ad82b = distance2d(self.origin, var_74ef24ae7dede8b.origin) < max_radius;
  var_31ba46fce3c9ee93 = self getscriptablepartstate("body") == "hidden";
  var_5cb02c50848550b2 = attacker.classname != "worldspawn";

  if(!var_e4ba46cad2ad82b || var_31ba46fce3c9ee93 || !var_5cb02c50848550b2) {
    return 0;
  }

  trace = trace::ray_trace(self.origin + self.var_56a124efdb9ad8db * 2, var_74ef24ae7dede8b.origin, attacker);
  var_e9740970690c2376 = self.var_f1254bfe6aa67aa4 || trace["hittype"] == "hittype_entity" && trace["entity"] == var_74ef24ae7dede8b;
  return var_e9740970690c2376;
}

function private function_964378bebf28e413(var_579d142925d33b08, speed, eattacker) {
  if(self.var_30c3cb60795e9abc <= 0) {
    return;
  }

  var_ea53ea8e1746f725 = var_579d142925d33b08 gettagorigin("j_spineupper", 1) ?? var_579d142925d33b08.origin;
  var_76ff015046c9aa1 = utility::spawn_model("tag_origin", var_ea53ea8e1746f725);
  waitframe();

  if(utility::fxexists(#"hash_604cfaa80b608b89")) {
    playFX(utility::getfx(#"hash_604cfaa80b608b89"), var_ea53ea8e1746f725);
  }

  if(isDefined(self.var_5aeac251bf8e959d)) {
    var_76ff015046c9aa1 utility::playsoundontag(self.var_5aeac251bf8e959d, "tag_origin", 1);
  }

  var_e33b070fac613f7b = isDefined(self.var_56a124efdb9ad8db) ? self.origin + self.var_56a124efdb9ad8db : self.origin;
  var_76ff015046c9aa1 thread function_70d5c0528c1c3303(var_76ff015046c9aa1.origin, var_e33b070fac613f7b, #"hash_88f6d1ad054f367a", 0, undefined, 0, speed, undefined, undefined, 0);
  var_76ff015046c9aa1 waittill(#"curve_done");

  if(utility::fxexists(#"hash_604cfaa80b608b89")) {
    playFXOnTag(utility::getfx(#"hash_929c5a896f6cb634"), var_76ff015046c9aa1, "tag_origin");
  }

  var_76ff015046c9aa1 delete();

  if(isDefined(self.var_be660d5924a1eaaf) && isDefined(self.var_8522d40367bee98b) && self getscriptablepartstate(self.var_be660d5924a1eaaf) != self.var_8522d40367bee98b) {
    self setscriptablepartstate(self.var_be660d5924a1eaaf, self.var_8522d40367bee98b);
  }

  if(isDefined(self.var_51f5e4bbe463ed23)) {
    playsoundatpos(self.origin, self.var_51f5e4bbe463ed23);
  }

  self.var_30c3cb60795e9abc--;

  if(self.var_30c3cb60795e9abc <= 0 && !destructible::is_destroyed()) {
    destructible::destroy();
    is_destroyed = 1;
  }

  params = {
    #is_destroyed: is_destroyed, #lastattacker: eattacker, #var_3a1268e67977d4e0: var_579d142925d33b08
  };
  callback::callback(#"hash_9789f5483d638c9", params);
}

function function_70d5c0528c1c3303(original_pos, targetpos, var_521d025b303e59da, var_fcd1c04fd78692bc, var_45b9225d3dbef0f2, var_99dfa1bd6d86270a, var_bb08488146c540f, var_abb9bf56d9a02e67, var_c813105f9c7e6ffc, var_f071a0344c75277a) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"delete");
  self.angles = vectortoangles((0, 0, 1));
  waitframe();

  if(isDefined(var_521d025b303e59da) && level._effect[var_521d025b303e59da] && level._effect[var_521d025b303e59da] != 0) {
    playFXOnTag(level._effect[var_521d025b303e59da], self, "tag_origin");
  }

  var_8be655dc8f7fe6fd = isDefined(var_abb9bf56d9a02e67) && var_abb9bf56d9a02e67.size >= 2;

  if(var_8be655dc8f7fe6fd) {
    self playSound(var_abb9bf56d9a02e67[0]);
    waitframe();
    self playLoopSound(var_abb9bf56d9a02e67[1]);
  }

  wait var_99dfa1bd6d86270a ?? 1;

  if(!isDefined(var_fcd1c04fd78692bc)) {
    var_fcd1c04fd78692bc = 100;
  }

  if(var_fcd1c04fd78692bc > 0) {
    self movez(var_fcd1c04fd78692bc, 1);
    self waittill(#"movedone");
  }

  if(!isDefined(var_45b9225d3dbef0f2)) {
    var_45b9225d3dbef0f2 = 0.02;
  }

  fly_speed = var_bb08488146c540f ?? 10;
  angles_blend = 0;
  var_5ac817c2a85f559b = var_c813105f9c7e6ffc ?? 100;

  while(isDefined(targetpos)) {
    v_destination = isent(targetpos) ? targetpos.origin : targetpos;
    face_angles = vectortoangles(v_destination - self.origin);
    self.angles = anglelerpquatfrac(self.angles, face_angles, angles_blend);
    self.origin = anglesToForward(self.angles) * fly_speed + self.origin;

    if(angles_blend < 1) {
      angles_blend += var_45b9225d3dbef0f2;
      angles_blend = clamp(angles_blend, 0, 1);
    }

    if(distancesquared(v_destination, self.origin) <= var_5ac817c2a85f559b) {
      break;
    }

    waitframe();
  }

  self notify(#"curve_done");
  level utility::flag_set("curve_done");

  if(isDefined(var_abb9bf56d9a02e67) && var_abb9bf56d9a02e67.size >= 3) {
    self playSound(var_abb9bf56d9a02e67[2]);
    waitframe();
    self stoploopsound();
  }

  waitframe();

  if(!isDefined(var_f071a0344c75277a)) {
    var_f071a0344c75277a = 1;
  }

  if(var_f071a0344c75277a) {
    self delete();
  }
}