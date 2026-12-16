/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5ce0088b9c98ef5.gsc
*********************************************/

#using scripts\mp\maps\mp_sat_enigma\mp_sat_enigma_fx.gsc;
#using scripts\common\active_env\portals.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\maps\mp_sat_enigma\gen\mp_sat_enigma_art.gsc;
#using scripts\mp\maps\mp_sat_enigma\mp_sat_enigma_lighting.gsc;
#using scripts\common\active_env\utility;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_3ca61062b48f1430;

function main() {
  namespace_f37e44731e139632::main();
  namespace_145704a8722b5d9b::main();
  namespace_98f5918ad0509451::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  level.var_1094bbb6422bd39a = 1;
  compass::setupminimap("compass_map_mp_sat_enigma");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  namespace_491847e095ef9a1d::function_4ff68ca81365cfbc();
  level thread function_38df477a9df93d0b();

  level thread function_2461c45c401d7e13();

  callback::add(#"player_death", &on_player_death);
  weaponfilter = [#"dawg": 1, #"missile_turret": 1, #"remote_turret": 1];
  utility::function_4e5ab2f37bcfee0f(weaponfilter);
}

function private function_2461c45c401d7e13() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarfloat(@ "hash_38dd5ea6c6100ebd", 0) > 0) {
      var_6a3a8db71dbfe9f4 = getdvarfloat(@ "hash_38dd5ea6c6100ebd");
      setDvar(@ "hash_38dd5ea6c6100ebd", 0);

      if(level.var_c8d6604369d16df5) {
        level thread function_38df477a9df93d0b(0, var_6a3a8db71dbfe9f4);
      }
    }

    waitframe();
  }
}

function private function_38df477a9df93d0b(var_608d0792d42ced87 = undefined, var_66a563ed6f8b36d1 = undefined) {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  level.var_c8d6604369d16df5 = 0;
  var_455207c226282e7a = level.prematchperiodend <= 0;

  if(game_utility_mp::isfirstround() && !var_455207c226282e7a && !(level.var_339ac09e83d0d5f0 === 1)) {
    level waittill(#"match_start_real_countdown");
    level.var_339ac09e83d0d5f0 = 1;
  }

  var_ace20596f693563e = getscriptablearray("machetefall", #targetname);
  InvalidOpCode(0x8f, 1);

  LOC_00000130:
    delay = isDefined(var_608d0792d42ced87) ? var_66a563ed6f8b36d1 : var_66a563ed6f8b36d1;
  InvalidOpCode(0x1a, randomint(4));

  LOC_0000014f:
    interval = var_66a563ed6f8b36d1 ?? var_66a563ed6f8b36d1;

  foreach(var_ca2a3c94f511feb9 in var_ace20596f693563e) {
    var_ca2a3c94f511feb9 function_bc3d7c98d9c2a54("default");
  }

  wait delay;

  foreach(var_ca2a3c94f511feb9 in var_ace20596f693563e) {
    wait interval;
    var_ca2a3c94f511feb9 function_bc3d7c98d9c2a54("anim");
  }

  level.var_c8d6604369d16df5 = 1;
}

function private function_bc3d7c98d9c2a54(new_state) {
  if(self getscriptablepartstate("base")) {
    self setscriptablepartstate("base", new_state);
  }
}

function private on_player_death(params) {
  thread function_beabcc9dd4496701();
}

function private function_beabcc9dd4496701() {
  var_8b17ee2294ae2a72 = self getcorpseentity();

  if(isDefined(var_8b17ee2294ae2a72)) {
    var_8b17ee2294ae2a72 thread function_ce9350287261d087();
  }
}

function private function_ce9350287261d087() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    wait 5;

    if(self.origin[2] < -350) {
      self delete();
    }
  }
}