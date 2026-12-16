/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2345a75c9a066520.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\doorbuy.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_5ce9a33f888d9be5;

function private autoexec init() {
  if(!getdvarint(@ "hash_fad294eacb78070c", 1)) {
    return;
  }

  level thread function_493e443a817ce401();
}

function private function_493e443a817ce401() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_sat_firefly_script_zone_unlocks_cs_completed");
  level.var_e5ccbf542c55e9dd = [];
  var_e5ccbf542c55e9dd = getnoentvolumearray("zone_unlock_trig", #targetname);
  var_c226516d84c30fb5 = utility::getStructArray("zone_unlock_barrier", "targetname");

  foreach(struct in var_c226516d84c30fb5) {
    var_332e3744433bf2a = getEntArray(struct.target, #targetname);

    foreach(mdl in var_332e3744433bf2a) {
      var_a128fefc914016a3 = function_b599e26a924c173b(mdl);

      foreach(trig in var_e5ccbf542c55e9dd) {
        var_ed7447cc1a106ad8 = getEnt(trig.target, #target);
        var_ed7447cc1a106ad8.var_a0d364b16ee53ab6 = &"zm_sat_firefly/pluto_wood_barrier_hint";

        if(trig.target == struct.target) {
          trig.center_struct = struct;

          if(!isDefined(trig.var_80b057e698a00a7f)) {
            trig.var_80b057e698a00a7f = [];
          }

          trig.var_80b057e698a00a7f[trig.var_80b057e698a00a7f.size] = var_a128fefc914016a3;
        }
      }
    }
  }

  foreach(trig in var_e5ccbf542c55e9dd) {
    trig thread function_df3e922a3b922edf();

    trig thread function_d850fff2db81e7e();
    level.var_e5ccbf542c55e9dd[level.var_e5ccbf542c55e9dd.size] = trig;
  }

  level utility::flag_wait("doorbuy_init_complete");
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("begin_round_logic");
  var_4f65b38bbcd2bd86 = getEntArray("zombie_door", #targetname);

  foreach(trig in var_4f65b38bbcd2bd86) {
    a_doors = getEntArray(trig.target, "targetname");

    foreach(door in a_doors) {
      if(door.model == "sat_zm_gate_frame_metal_01" || door.model == "sat_zm_gate_frame_metal_02") {
        if(!door.var_954ab25ca7274839) {
          if(game_utility::function_21211f3255f8ea58() || game_utility::getgametype() == "zm_rb_echo") {
            trig.var_df00f5fbf4a6d195 = 1;
            continue;
          }

          door.var_954ab25ca7274839 = spawnscriptable(%"zm_sat_firefly_power_gate_icon", door.origin, door.angles);
        }

        if(!trig.var_be02046fb805072f) {
          trig.var_be02046fb805072f = &function_29bf967b42f910c5;
        }
      }
    }
  }

  level utility::flag_set("firefly_zone_unlocks_init");
}

function private function_29bf967b42f910c5() {
  if(getdvarint(@ "hash_af9f3b894ff6a556", 0) && level utility::flag("power_on3")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(game_utility::function_21211f3255f8ea58() || game_utility::getgametype() == "zm_rb_echo") {
    string = &"";
  } else {
    string = &"shared_hintstrings/doorbuy_power_hint";
  }

  return {
    #string: string, #type: "HINT_NOBUTTON"};
}

function function_b599e26a924c173b(mdl) {
  if(issubstr(mdl.model, "01_left")) {
    var_a128fefc914016a3 = spawnscriptable(%"zm_sat_firefly_pap_wood_barrier_01_left", mdl.origin, mdl.angles);
  } else if(issubstr(mdl.model, "02_left")) {
    var_a128fefc914016a3 = spawnscriptable(%"zm_sat_firefly_pap_wood_barrier_02_left", mdl.origin, mdl.angles);
  } else if(issubstr(mdl.model, "01_right")) {
    var_a128fefc914016a3 = spawnscriptable(%"zm_sat_firefly_pap_wood_barrier_01_right", mdl.origin, mdl.angles);
  } else if(issubstr(mdl.model, "02_right")) {
    var_a128fefc914016a3 = spawnscriptable(%"zm_sat_firefly_pap_wood_barrier_02_right", mdl.origin, mdl.angles);
  }

  return var_a128fefc914016a3;
}

function function_d850fff2db81e7e() {
  level endon(#"game_ended");
  self endon(#"death");

  while(!isDefined(level.wonder_veh)) {
    waitframe();
  }

  level.wonder_veh endon(#"death");

  while(true) {
    if(!isDefined(level.wonder_veh)) {
      waitframe();
      continue;
    }

    if(distance2dsquared(self.origin, level.wonder_veh.origin) <= squared(300)) {
      if(level.wonder_veh vehicle_getspeed() >= 10) {
        if(function_a2b9582b3beece5e()) {
          var_ed55259e8a7b6ff3 = anglesToForward(level.wonder_veh.angles);
          var_6fcf1fb212d6f401 = vectordot2(var_ed55259e8a7b6ff3, level.wonder_veh vehicle_getvelocity()) > 0;
          var_e7405bf7d62c89d7 = getplayersandaiarrayinradius(level.wonder_veh.origin, 200);

          if(var_e7405bf7d62c89d7.size > 0) {
            foreach(ent in var_e7405bf7d62c89d7) {
              if(ent.var_c2244a336e1c23aa) {
                if(var_6fcf1fb212d6f401 && ent._blackboard.var_ce36df28fb6b0481 == 0) {
                  var_af94811e55c2de9d = -1 * var_ed55259e8a7b6ff3;
                } else if(!var_6fcf1fb212d6f401 && ent._blackboard.var_ce36df28fb6b0481 == 1) {
                  var_af94811e55c2de9d = var_ed55259e8a7b6ff3;
                }

                ent notify(#"hash_7ceb250625402d74", ent.origin, -1 * var_ed55259e8a7b6ff3);
              }
            }
          }

          function_e9ce319c844ea8b7();
          return;
        }
      }
    }

    waitframe();
  }
}

function private function_a2b9582b3beece5e() {
  if(!self.center_struct) {
    return;
  }

  var_fb1f13f131dc7497 = vectorNormalize(utility::flatten_vector(anglestoright(self.center_struct.angles)));
  var_8d482f34e2ef679f = (self.center_struct.origin[0], self.center_struct.origin[1], 0);
  var_8a1a402fb80d764d = var_8d482f34e2ef679f + var_fb1f13f131dc7497 * 130;
  var_8a1a3d2fb80d6fb4 = var_8d482f34e2ef679f - var_fb1f13f131dc7497 * 130;
  var_3be82e4bf7f43357 = (level.wonder_veh.origin[0], level.wonder_veh.origin[1], 0);

  if(level.wonder_veh function_141a0b921cd37703()) {
    var_fbd8618d7fbedb7f = vectorNormalize(utility::flatten_vector(anglesToForward(level.wonder_veh.angles) * -1));
  } else {
    var_fbd8618d7fbedb7f = vectorNormalize(utility::flatten_vector(anglesToForward(level.wonder_veh.angles)));
  }

  var_22cd2228443e6ee5 = var_3be82e4bf7f43357;
  var_22cd1f28443e684c = var_3be82e4bf7f43357 + var_fbd8618d7fbedb7f * 250;

  if(getdvarint(@ "hash_ce2e2b508ff03974", 0)) {
    thread utility::draw_line_for_time(var_8a1a402fb80d764d + (0, 0, self.center_struct.origin[2]), var_8a1a3d2fb80d6fb4 + (0, 0, self.center_struct.origin[2]), 1, 1, 1, 10);
    thread utility::draw_line_for_time(var_22cd2228443e6ee5 + (0, 0, level.wonder_veh.origin[2]), var_22cd1f28443e684c + (0, 0, level.wonder_veh.origin[2]), 1, 1, 1, 10);
  }

  var_fce8eb1003cc21d0 = utility::closestdistancebetweensegments(var_8a1a402fb80d764d, var_8a1a3d2fb80d6fb4, var_22cd2228443e6ee5, var_22cd1f28443e684c);

  if(var_fce8eb1003cc21d0[2] < 1) {
    return 1;
  }

  return 0;
}

function function_e9ce319c844ea8b7(var_9682afafe2425248 = 0) {
  var_e59b0cd96e885bb6 = getEntArray(self.target, #targetname);

  if(isDefined(var_e59b0cd96e885bb6)) {
    foreach(doorbuy in var_e59b0cd96e885bb6) {
      doorbuy thread doorbuy::function_f3160e450543b4f1();
    }
  }

  foreach(sbl in self.var_80b057e698a00a7f) {
    sbl thread function_73ba2be5062379b4();
  }

  params = spawnStruct();
  params.var_9682afafe2425248 = var_9682afafe2425248;
  callback::callback("wood_barrier_broken", params);
  self delete();
}

function private function_73ba2be5062379b4() {
  level endon(#"game_ended");

  if(!isDefined(level.wonder_veh)) {
    self freescriptable();
    return;
  } else {
    var_b3a04cdfdc227668 = level.wonder_veh.origin - self.origin;
    var_3cf58b8ec0f50b07 = anglesToForward(self.angles);
    var_4f49b58718e93fb7 = vectordot(var_b3a04cdfdc227668, var_3cf58b8ec0f50b07);
  }

  if(var_4f49b58718e93fb7 > 0) {
    self setscriptablepartstate("body", "bash_xneg");
  } else {
    self setscriptablepartstate("body", "bash_xpos");
  }

  var_d4406c0ac6fa9f28 = getplayersinradius(self.origin, 350);
  var_d4406c0ac6fa9f28 = arraycombineunique(var_d4406c0ac6fa9f28, level.wonder_veh.occupants);

  foreach(player in var_d4406c0ac6fa9f28) {
    player playRumbleOnEntity("heavy_1s");
    player earthquakeforplayer(0.5, 1, self.origin, 350);
  }

  wait 0.2;
  self freescriptable();
}

function function_d897dbe501977ee4() {
  level endon(#"game_ended");
  level utility::flag_wait("firefly_zone_unlocks_init");

  foreach(trig in level.var_e5ccbf542c55e9dd) {
    trig function_e9ce319c844ea8b7();
  }
}

function private function_df3e922a3b922edf() {
  self endon(#"death");

  while(true) {
    if(!getdvarint(@ "hash_b2a03725aa1e2ff5", 0)) {
      waitframe();
      continue;
    }

    drawtrigger(self);
    waitframe();
  }
}

# /