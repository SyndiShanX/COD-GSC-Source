/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_sm_sora\mp_sat_sm_sora.gsc
*************************************************************/

#using script_1f0925d68f1e342a;
#using scripts\common\active_env\utility;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_sm_sora\gen\mp_sat_sm_sora_art;
#using scripts\mp\maps\mp_sat_sm_sora\mp_sat_sm_sora_fx;
#using scripts\mp\maps\mp_sat_sm_sora\mp_sat_sm_sora_lighting;

#namespace mp_sat_sm_sora;

function main() {
  mp_sat_sm_sora_art::main();
  namespace_5c77a6248feb63ac::main();
  namespace_c6db11192842cd1a::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_sm_sora");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546();
  weaponfilter = [#"drone_launcher": 1];
  utility::function_4e5ab2f37bcfee0f(weaponfilter);
  function_d7f9958b36b16eff();
}

function private function_d7f9958b36b16eff() {
  var_98c5c0a7dc9ff235 = getdvarint(@ "hash_7bd6b0ac8e8cbff3", 0);
  var_2841da555ff965e = getEntArray("sora_damage_trigger", #script_noteworthy);
  var_5acd2f6fd6c4c28b = getEnt("damage_trigger_model", #targetname);

  if(!isDefined(var_5acd2f6fd6c4c28b)) {
    return;
  }

  var_5acd2f6fd6c4c28b hide();
  var_5acd2f6fd6c4c28b notsolid();

  if(var_98c5c0a7dc9ff235) {
    foreach(var_e49e01b230f55732 in var_2841da555ff965e) {
      var_e49e01b230f55732 hide();
    }

    return;
  }

  foreach(var_e49e01b230f55732 in var_2841da555ff965e) {
    var_e49e01b230f55732 show();
    var_e49e01b230f55732.b_used = 0;
    var_e49e01b230f55732 thread function_9fb7dd663efe6f83(var_5acd2f6fd6c4c28b);
  }
}

function private function_9fb7dd663efe6f83(var_5acd2f6fd6c4c28b) {
  level endon(#"game_ended");

  while(self.b_used === 0) {
    self waittill(#"trigger");
    self.b_used = 1;
    function_3f355b996a287ff7(var_5acd2f6fd6c4c28b);
  }
}

function private function_3f355b996a287ff7(var_5acd2f6fd6c4c28b) {
  level endon(#"game_ended");
  var_db62c449abc52bea = spawn("script_model", var_5acd2f6fd6c4c28b.origin);
  var_db62c449abc52bea.angles = var_5acd2f6fd6c4c28b.angles;
  var_db62c449abc52bea setscale(10);
  var_db62c449abc52bea setModel(var_5acd2f6fd6c4c28b.model);
  var_db62c449abc52bea notsolid();
  var_db62c449abc52bea linkTo(var_5acd2f6fd6c4c28b);
  namespace_7f4016b1e5df5533::function_5dc510628c277e22(var_5acd2f6fd6c4c28b);
  wait 9;
  var_db62c449abc52bea hide();
}