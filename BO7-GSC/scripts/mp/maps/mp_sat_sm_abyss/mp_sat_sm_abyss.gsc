/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_sm_abyss\mp_sat_sm_abyss.gsc
***************************************************************/

#using script_120d6a96df692f34;
#using script_1f0925d68f1e342a;
#using script_208a12cbcccbfa63;
#using script_4592670a60fb0195;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_sm_abyss\gen\mp_sat_sm_abyss_art;
#using scripts\mp\maps\mp_sat_sm_abyss\mp_sat_sm_abyss_fx;
#using scripts\mp\maps\mp_sat_sm_abyss\mp_sat_sm_abyss_lighting;

#namespace mp_sat_sm_abyss;

function main() {
  mp_sat_sm_abyss_art::main();
  namespace_989c54215da7739d::main();
  namespace_118268cd86dbf8eb::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  compass::setupminimap("compass_map_mp_sat_sm_abyss");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level thread namespace_b3087bd586139a5a::function_7b5b0ace3857f472();
  level thread namespace_251f60dfc1779177::function_48a0bf7069c2fe8d();
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546();
  level thread function_6f86e9e5f1a96877();
}

function private function_eea98f0d82d41451(var_73000a9a933f3e88, trigger) {
  if(isPlayer(var_73000a9a933f3e88)) {
    if(isalive(var_73000a9a933f3e88)) {
      var_73000a9a933f3e88 function_184f53ac053b0b15();
    }
  }
}

function private function_e90486c19cd25171(var_73000a9a933f3e88, trigger) {}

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
  self.var_b1147892811890e7 = 1;
  self.var_4bfcff2b7dbb34ac = 3;
  self.var_4bc4244463213448 = 0;
  self.var_26d93423a6e37631 = "reset";
  function_aeaeba94d70d29a8(self, "reset");
}

function private function_f1db480eddaacea1() {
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
  level endon(#"hash_ee6c6cbce51ca4db");
  level waittill(#"prematch_started");
  level.var_c4186935e13c29bf = [];
  level.var_e8e5881c6875584a = getEnt("trigger_hurt_custom", #script_noteworthy);

  if(isDefined(level.var_e8e5881c6875584a)) {
    trigger::makeenterexittrigger(level.var_e8e5881c6875584a, &function_eea98f0d82d41451, &function_e90486c19cd25171);
  }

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
            } else if(player.var_b1147892811890e7 <= 1) {
              player.var_b1147892811890e7 += 7.5;
            } else {
              player function_c0bb24bd300d7565();
            }

            if(player.var_4bfcff2b7dbb34ac <= 3) {
              player.var_4bfcff2b7dbb34ac += 7.5;
            }
          }

          clamp(player.var_b1147892811890e7, 0, 1);
          clamp(player.var_4bfcff2b7dbb34ac, 0, 3);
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