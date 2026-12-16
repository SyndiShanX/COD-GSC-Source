/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_homestead\mp_sat_homestead.gsc
*****************************************************************/

#using script_16ea1b94f0f381b3;
#using script_208a12cbcccbfa63;
#using script_353e34c229ca1589;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_homestead\gen\mp_sat_homestead_art;
#using scripts\mp\maps\mp_sat_homestead\mp_sat_homestead_fx;
#using scripts\mp\maps\mp_sat_homestead\mp_sat_homestead_lighting;

#namespace mp_sat_homestead;

function main() {
  mp_sat_homestead_art::main();
  namespace_95b2d1688e5efc68::main();
  namespace_8862c41fd0878876::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_homestead");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  setDvar(@ "hash_1673bfd92c93a024", 320);
  callback::add(#"player_spawned", &on_player_spawned);
  level.var_c4186935e13c29bf = [];
  level.var_e8e5881c6875584a = getEnt("trigger_hurt_custom", #script_noteworthy);

  if(isDefined(level.var_e8e5881c6875584a)) {
    trigger::makeenterexittrigger(level.var_e8e5881c6875584a, &function_eea98f0d82d41451, &function_e90486c19cd25171);
  }

  level thread function_6f86e9e5f1a96877();
  level thread function_437f7b5fc91eb8fa();

  function_9c457e926dedece0();

  if(getdvarint(@ "hash_e452c497af332827", 0)) {
    level thread function_35841caae92e7141();
  }
}

function private on_player_spawned(params) {
  if(!utility::function_cfcadadaf7557e6b(self)) {
    player::_setsuit("sat_defaultsuit_mp_snow_deep");
  }
}

function private function_eea98f0d82d41451(var_fd3a9f9e9a2a06c2, trigger) {
  if(isPlayer(var_fd3a9f9e9a2a06c2)) {
    if(!isalive(var_fd3a9f9e9a2a06c2) || var_fd3a9f9e9a2a06c2 isonground()) {
      return;
    }

    var_fd3a9f9e9a2a06c2 function_184f53ac053b0b15();
  }
}

function private function_e90486c19cd25171(var_cfc19047cc2d028c, trigger) {}

function private function_184f53ac053b0b15() {
  if(!arraycontains(level.var_c4186935e13c29bf, self)) {
    function_dc035b6d9bb172fd();
    level.var_c4186935e13c29bf[level.var_c4186935e13c29bf.size] = self;
  }
}

function private function_c0bb24bd300d7565() {
  if(arraycontains(level.var_c4186935e13c29bf, self)) {
    self.var_b7fd3ebe9ccfa0fd = 0;
    function_dc035b6d9bb172fd();
    level.var_c4186935e13c29bf = arrayremove(level.var_c4186935e13c29bf, self);
  }
}

function private function_aeaeba94d70d29a8(e_player, str_state) {
  e_player setscriptablepartstate("ice_build_FX", str_state);
}

function private function_dc035b6d9bb172fd() {
  self.var_5d5df496d5cf8b43 = 0;
  self.var_b1147892811890e7 = 5;
  self.var_4bfcff2b7dbb34ac = 15;
  self.var_4bc4244463213448 = 0;
  self.var_26d93423a6e37631 = "reset";
  function_aeaeba94d70d29a8(self, "reset");
}

function private function_f1db480eddaacea1() {
  var_58a63c2bf5a14c95 = 0;

  if(self isswimming()) {
    self.var_b7fd3ebe9ccfa0fd = 1;
    return true;
  } else if(self isjumping() && self.var_b7fd3ebe9ccfa0fd) {
    self.var_b7fd3ebe9ccfa0fd = 0;
    return true;
  } else if(self isonground() || self ismantling()) {
    if(self istouching(level.var_e8e5881c6875584a)) {
      self.var_b7fd3ebe9ccfa0fd = 1;
      return true;
    } else {
      self.var_b7fd3ebe9ccfa0fd = 0;
      return false;
    }
  }

  return false;
}

function private function_6f86e9e5f1a96877() {
  level endon(#"game_ended");

  if(level.prematchperiodend > 0) {
    level waittill(#"matchStartTimer_done");
  }

  while(true) {
    var_4a531313ea3ec7d = level.var_c4186935e13c29bf;

    foreach(player in var_4a531313ea3ec7d) {
      if(isalive(player)) {
        if(player.var_5d5df496d5cf8b43 < 1) {
          player.var_5d5df496d5cf8b43 += 0.21;
        }

        if(player.var_5d5df496d5cf8b43 >= 1) {
          player.var_5d5df496d5cf8b43 = 0;

          if(player function_f1db480eddaacea1()) {
            if(player.var_b1147892811890e7 > 0) {
              player.var_b1147892811890e7 -= 1;
            } else if(player.var_4bc4244463213448 < 10) {
              if(player.var_26d93423a6e37631 != "forward") {
                player.var_26d93423a6e37631 = "forward";
                function_aeaeba94d70d29a8(player, "forward");
              }

              player.var_4bc4244463213448 += 1;
            }

            if(player.var_4bfcff2b7dbb34ac > 0) {
              player.var_4bfcff2b7dbb34ac -= 1;
            } else if(!isingodmode(player) && !player isnoclip()) {
              player dodamage(10, player.origin, player, level.var_e8e5881c6875584a, "MOD_FIRE");
              player playsoundtoplayer("chr_ice_freeze_dmg", player);
            }
          } else {
            if(player.var_4bc4244463213448 > 0) {
              if(player.var_26d93423a6e37631 != "reverse") {
                player.var_26d93423a6e37631 = "reverse";
                var_44ebe474a4173728 = int(round(player.var_4bc4244463213448 / 10, 0.25) * 100);

                if(var_44ebe474a4173728 == 0) {
                  function_aeaeba94d70d29a8(player, "reset");
                } else {
                  function_aeaeba94d70d29a8(player, "reverse_" + var_44ebe474a4173728);
                }
              }

              player.var_4bc4244463213448 -= 1;
            } else if(player.var_b1147892811890e7 <= 5) {
              player.var_b1147892811890e7 += 7.5;
            } else {
              player function_c0bb24bd300d7565();
            }

            if(player.var_4bfcff2b7dbb34ac <= 15) {
              player.var_4bfcff2b7dbb34ac += 7.5;
            }
          }

          clamp(player.var_b1147892811890e7, 0, 5);
          clamp(player.var_4bfcff2b7dbb34ac, 0, 15);
          clamp(player.var_4bc4244463213448, 0, 10);
        }
      }

      if(!isalive(player)) {
        player function_c0bb24bd300d7565();
      }
    }

    wait 0.21;
  }
}

function private function_437f7b5fc91eb8fa() {
  level endon(#"game_ended");
  level utility::flag_wait("rockable_cars_init");
  var_cd1b8250379777d0 = [];
  var_cd1b8250379777d0 = arraycombine(var_cd1b8250379777d0, getscriptablearray("lights_controller", #script_noteworthy));

  foreach(var_8ce7fbab49151727 in var_cd1b8250379777d0) {
    var_8ce7fbab49151727 setscriptablepartstate("lights_controller", "on", 1);
  }
}

function private function_35841caae92e7141() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  var_455207c226282e7a = level.prematchperiodend <= 0;

  if(!var_455207c226282e7a) {
    if(game_utility_mp::isfirstround()) {
      level waittill(#"match_start_real_countdown");
      wait 14;
    } else {
      level waittill(#"match_start_real_countdown");
      wait 5;
    }
  }

  activateworldevent("we_vfx_sleigh");
}

function private function_9c457e926dedece0() {
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_b93a5a44ebe40ba8", &function_dee7f852fbfea865);
}

function private function_dee7f852fbfea865(params) {
  iprintlnbold("<dev string:x24>");

  deactivateworldevent("we_vfx_sleigh");
  activateworldevent("we_vfx_sleigh");
}