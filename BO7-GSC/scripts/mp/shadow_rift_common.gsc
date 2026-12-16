/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\shadow_rift_common.gsc
*********************************************/

#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vortex;

#namespace namespace_6aaa7d28b5034da8;

function load_fx(var_8dfd54391863af7e) {
  foreach(key, ref in var_8dfd54391863af7e) {
    level._effect[key] = loadfxasset(ref);
  }
}

function function_cbc3615eabf02728(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_e5e377349bdef1e4, var_fb01fe2bccef07e4, var_d0cdbed8690f0d14, var_2cc6012f973d76e8, var_31389415574c377f) {
  ai_tier = function_47b6f4af90994bb5(var_31389415574c377f);
  validtarget = ai_tier == 1 || ai_tier == 2 || function_88a7be98d80a32bb(attacker, var_31389415574c377f);

  if(isPlayer(attacker) && validtarget) {
    vortex_origin = self.origin;
    var_64358a828c52e037 = self.angles;
    level thread function_259eadb8cbb1422f(vortex_origin, var_64358a828c52e037, attacker, var_e5e377349bdef1e4, var_fb01fe2bccef07e4, var_d0cdbed8690f0d14, var_2cc6012f973d76e8, sweapon, self, var_31389415574c377f);
  }
}

function function_e6b7819ffce8e058(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_e5e377349bdef1e4, var_fb01fe2bccef07e4, var_d0cdbed8690f0d14, var_2cc6012f973d76e8, var_31389415574c377f) {
  vortex_origin = self.origin;
  var_64358a828c52e037 = self.angles;
  level thread function_3eadf2eaa292354(attacker, vortex_origin, var_64358a828c52e037, var_2cc6012f973d76e8, self, var_31389415574c377f, sweapon, var_e5e377349bdef1e4, var_fb01fe2bccef07e4);
}

function private function_dfbb94c411dbcae2(center, radius, deg) {
  x = cos(deg);
  x *= radius;
  x += center[0];
  y = sin(deg);
  y *= radius;
  y += center[1];
  z = center[2];
  return (x, y, z);
}

function private function_8e94cb708ba5ef56(var_31389415574c377f) {
  level endon(#"game_ended");
  self endon(#"hash_95c75b5fe9fb6fb2");
  scriptable = var_31389415574c377f.scriptable;
  var_df5f60380da98403 = var_31389415574c377f.var_72a90f364689c62e;
  var_32aa288cd0a54198 = 5;

  if(var_df5f60380da98403 == 0) {
    return;
  }

  if(scriptable) {
    self.vortex = spawnscriptable(scriptable, self.origin);
  }

  if(isDefined(self.vortex)) {
    if(isDefined(var_df5f60380da98403)) {
      self.vortex setscriptablepartstate("vortex", "loop");
    } else {
      self.vortex setscriptablepartstate("vortex", "implode");
    }
  }

  wait var_df5f60380da98403 ?? var_32aa288cd0a54198;

  if(isDefined(self.vortex)) {
    if(isDefined(var_df5f60380da98403)) {
      self.vortex setscriptablepartstate("vortex", "implode");
      wait var_32aa288cd0a54198;
    }
  }

  function_5917f9e49a5b0e13();
}

function function_3eadf2eaa292354(attacker, vortex_origin, var_64358a828c52e037, var_2cc6012f973d76e8, zombie, var_31389415574c377f, sweapon, var_e5e377349bdef1e4, var_fb01fe2bccef07e4) {
  var_be3ddb862deb0056 = spawnStruct();
  var_be3ddb862deb0056.origin = vortex_origin + (0, 0, 8);
  var_be3ddb862deb0056.vortex_center = vortex_origin + (0, 0, 8);
  var_be3ddb862deb0056.var_acefecea26e4c38d = vortex_origin;
  var_be3ddb862deb0056.angles = var_64358a828c52e037;
  var_be3ddb862deb0056.team = attacker.team;
  var_be3ddb862deb0056.attacker = attacker;
  var_be3ddb862deb0056.var_85f453af14d029c0 = sweapon;
  var_be3ddb862deb0056.owner = attacker;
  var_be3ddb862deb0056.id = var_31389415574c377f.var_69a6c84e9f55233f;
  var_be3ddb862deb0056.var_ee5c5f437fddb22e = 0;
  var_be3ddb862deb0056.var_1463ab6a4d79a773 = [];
  var_be3ddb862deb0056 thread function_8e94cb708ba5ef56(var_31389415574c377f);
  var_be3ddb862deb0056.var_6920e7234e859622 = 1;
  var_be3ddb862deb0056.var_278fa0e078307ea6 = 0;
  var_be3ddb862deb0056 thread function_c8e78ddfdf12776e(var_e5e377349bdef1e4, var_fb01fe2bccef07e4, 0, var_2cc6012f973d76e8, var_31389415574c377f, zombie);
  var_be3ddb862deb0056 thread function_b4a5e0240aaef9c9(var_2cc6012f973d76e8, var_31389415574c377f, var_e5e377349bdef1e4, var_fb01fe2bccef07e4);
}

function private function_65ec162f2edcd053(agent, is_pulled, var_31389415574c377f) {
  if(agent.var_a030c596845bf88f && gettime() < agent.var_a030c596845bf88f) {
    return 0;
  }

  ai_tier = agent function_47b6f4af90994bb5(var_31389415574c377f);

  if(agent.type == "human") {
    if(!var_31389415574c377f.var_1e10035c05af2275 && ai_tier != 1 && ai_tier != 2 || ai_tier > var_31389415574c377f.var_f85a69b9c91db75c) {
      is_pulled = 0;
    }
  } else if(!agent.var_19238dbcc969affa || !agent.var_5927d2279779cec0 || !agent val::get("allow_secondary_attack_damage")) {
    is_pulled = 0;
  }

  agent thread function_8a0e4d915f64425c(self, is_pulled);
  return is_pulled;
}

function private function_2a53a7d6af18643c(starttime, var_2cc6012f973d76e8, var_31389415574c377f, var_e5e377349bdef1e4 = 0, var_fb01fe2bccef07e4 = 0) {
  level endon(#"game_ended");
  self endon(#"hash_5df81d1d7039dcbd");
  var_13beb1c9ed47c866 = ["normal", "special"];
  var_56dcfffcb0ddcd3f = var_31389415574c377f.var_72a90f364689c62e * 1000;
  var_b2dd3f86af2d2115 = var_31389415574c377f.var_b2dd3f86af2d2115 ?? 0;
  var_b2dd3f86af2d2115 += var_31389415574c377f.var_b066533f67522edb ?? 0;
  var_b2dd3f86af2d2115 += var_e5e377349bdef1e4;

  while(gettime() - starttime < var_56dcfffcb0ddcd3f) {
    foreach(agent in self.var_1463ab6a4d79a773) {
      if(!isalive(agent)) {
        continue;
      }

      if(isDefined(var_b2dd3f86af2d2115)) {
        if(self.var_6920e7234e859622 < var_b2dd3f86af2d2115) {
          if(agent function_980314e6f2b553fd(var_31389415574c377f, self, var_13beb1c9ed47c866, self.attacker) && (agent vortex::function_9fe39de8aadab2b9("blackhole", self) || distancesquared(agent.origin, self.origin) < 1024)) {
            agent thread function_c421bc7468f607df(self);
            thread function_c8e78ddfdf12776e(var_e5e377349bdef1e4, var_fb01fe2bccef07e4, 0, var_2cc6012f973d76e8, var_31389415574c377f, agent);
            self.var_6920e7234e859622++;
          }
        }

        continue;
      }

      if(!agent.var_1dad73b45c2c9459 && !agent.var_b9b6fe510dcc3093 && self.var_278fa0e078307ea6 < var_31389415574c377f.var_5971e13c19dcfb76) {
        if(agent vortex::function_9fe39de8aadab2b9("blackhole", self) || distancesquared(agent.origin, self.origin) < 1024) {
          agent thread function_c421bc7468f607df(self);
          thread function_d6f795e57c8c0636(0, var_2cc6012f973d76e8, var_31389415574c377f, agent);
          agent.var_1dad73b45c2c9459 = 1;
          self.var_278fa0e078307ea6++;
        }
      }
    }

    self.var_1463ab6a4d79a773 = function_46f9072493651dc9(self.var_1463ab6a4d79a773);
    waitframe();
  }
}

function private function_c421bc7468f607df(var_be3ddb862deb0056) {
  var_6badcf985ecff301 = vortex::function_e21a69b0888bd12a("blackhole", var_be3ddb862deb0056);
  return var_6badcf985ecff301;
}

function function_8a0e4d915f64425c(var_be3ddb862deb0056, is_pulled) {
  assert(isagent(self));

  if(is_pulled) {
    pull_origin = var_be3ddb862deb0056.var_acefecea26e4c38d;

    if(!vortex::is_pulled()) {
      if(self._blackboard.onTheWall) {
        pull_origin = var_be3ddb862deb0056.vortex_center ?? var_be3ddb862deb0056.var_acefecea26e4c38d;
      }
    } else if(self.var_507d3f5433b78f74) {
      pull_origin = var_be3ddb862deb0056.vortex_center ?? var_be3ddb862deb0056.var_acefecea26e4c38d;
    }

    vortex_height = max(var_be3ddb862deb0056.origin[2] - var_be3ddb862deb0056.var_acefecea26e4c38d[2], 0);
    vortex_payload = {
      #mode: "blackhole", #height: vortex_height
    };
    is_new = vortex::function_34fd2b2cf9be7c91("blackhole", var_be3ddb862deb0056, pull_origin, var_be3ddb862deb0056.death_range, vortex_payload, var_be3ddb862deb0056.id);

    if(is_new) {
      var_be3ddb862deb0056.var_1463ab6a4d79a773[var_be3ddb862deb0056.var_1463ab6a4d79a773.size] = self;
      self.var_4489c3598c4d53e4 = var_be3ddb862deb0056.owner;
    }

    return;
  }

  var_6badcf985ecff301 = function_c421bc7468f607df(var_be3ddb862deb0056);

  if(var_6badcf985ecff301) {
    var_be3ddb862deb0056.var_1463ab6a4d79a773 = arrayremove(var_be3ddb862deb0056.var_1463ab6a4d79a773, self);
  }
}

function function_b4a5e0240aaef9c9(var_2cc6012f973d76e8, var_31389415574c377f, var_e5e377349bdef1e4 = 0, var_fb01fe2bccef07e4 = 0) {
  level endon(#"game_ended");
  starttime = gettime();
  thread function_2a53a7d6af18643c(starttime, var_2cc6012f973d76e8, var_31389415574c377f, var_e5e377349bdef1e4, var_fb01fe2bccef07e4);
  var_56dcfffcb0ddcd3f = var_31389415574c377f.var_72a90f364689c62e * 1000;
  var_f5b7538cf8c3d162 = 0;
  var_7525425de19f712 = var_31389415574c377f.var_8c067c10e669edaa ?? 10;
  var_7525425de19f712 = var_e5e377349bdef1e4 ? var_7525425de19f712 + var_e5e377349bdef1e4 : var_7525425de19f712;
  var_6e8122ee135967a5 = var_31389415574c377f.var_675add54f325c39d ?? 120;
  var_6e8122ee135967a5 = var_fb01fe2bccef07e4 ? var_6e8122ee135967a5 + var_fb01fe2bccef07e4 : var_6e8122ee135967a5;

  while(gettime() - starttime < var_56dcfffcb0ddcd3f) {
    nearby_ai = getaiarrayinradius(self.origin, var_6e8122ee135967a5);

    foreach(agent in nearby_ai) {
      if(!isalive(agent)) {
        continue;
      }

      if(agent.team == self.team) {
        continue;
      }

      if(self.owner && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
        if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](self.owner, agent)) {
          continue;
        }
      }

      if(var_f5b7538cf8c3d162 < var_7525425de19f712 && (agent.unittype == "zombie" || agent.unittype == "soldier" || agent.unittype == "juggernaut") && !agent vortex::is_pulled()) {
        var_70e10d625dcf7d56 = function_65ec162f2edcd053(agent, 1, var_31389415574c377f);

        if(var_70e10d625dcf7d56) {
          var_f5b7538cf8c3d162++;
        }

        thread function_aade1111b17cbbc7(agent, var_31389415574c377f);
      }
    }

    wait 0.25;
  }

  foreach(agent in self.var_1463ab6a4d79a773) {
    agent function_c421bc7468f607df(self);
  }

  self notify(#"hash_5df81d1d7039dcbd");
}

function private function_aade1111b17cbbc7(agent, var_31389415574c377f) {
  damage_amount = var_31389415574c377f.var_9fda953f6a78a6e9;
  var_af20df805aa22681 = var_31389415574c377f.var_80d8746f96740494;

  if(!damage_amount || !var_af20df805aa22681) {
    return;
  }

  self endon(#"hash_5df81d1d7039dcbd");
  agent endon(#"death");
  level endon(#"game_ended");
  meansofdeath = var_31389415574c377f.var_f5087d70f1b7e827 ?? "MOD_ELEMENTAL_DARK";

  while(true) {
    if(!function_e7523d3855a04364(agent)) {
      wait var_af20df805aa22681;
      continue;
    }

    agent dodamage(damage_amount, agent.origin, self.attacker, self.attacker, meansofdeath, self.var_85f453af14d029c0, "none", undefined);
    wait var_af20df805aa22681;
  }
}

function function_259eadb8cbb1422f(vortex_origin, var_64358a828c52e037, attacker, var_e5e377349bdef1e4, var_fb01fe2bccef07e4, var_d0cdbed8690f0d14, var_2cc6012f973d76e8, sweapon, zombie, var_31389415574c377f) {
  var_be3ddb862deb0056 = spawnStruct();
  var_be3ddb862deb0056.origin = vortex_origin + (0, 0, 8);
  var_be3ddb862deb0056.angles = var_64358a828c52e037;
  var_be3ddb862deb0056.team = attacker.team;
  var_be3ddb862deb0056.attacker = attacker;
  var_be3ddb862deb0056.var_85f453af14d029c0 = sweapon;
  var_be3ddb862deb0056.zombie = zombie;
  var_be3ddb862deb0056.var_ee5c5f437fddb22e = 0;
  var_be3ddb862deb0056 thread function_8e94cb708ba5ef56(var_31389415574c377f);
  var_be3ddb862deb0056 thread function_c8e78ddfdf12776e(var_e5e377349bdef1e4, var_fb01fe2bccef07e4, var_d0cdbed8690f0d14, var_2cc6012f973d76e8, var_31389415574c377f);
  var_be3ddb862deb0056 thread function_d6f795e57c8c0636(var_d0cdbed8690f0d14, var_2cc6012f973d76e8, var_31389415574c377f);

  if(isPlayer(attacker)) {
    attacker callback::callback("player_shadowvortex_started", var_be3ddb862deb0056);
  }

  return var_be3ddb862deb0056;
}

function private function_d6f795e57c8c0636(var_d0cdbed8690f0d14 = 0, var_2cc6012f973d76e8, var_31389415574c377f, var_804e00a0a815fb25) {
  level endon(#"game_ended");
  wait 0.2;

  if(!isPlayer(self.attacker)) {
    return;
  }

  playerorigin = self.attacker.origin;
  var_28e455bb877720ee = level.zombie_augments[#"shadowvortex_topple_danger"].var_28e455bb877720ee ?? 3;
  var_16f497ab21cef70 = level.zombie_augments[#"shadowvortex_topple_danger"].var_2710706fb4978b5c ?? 0;
  var_d8db9ee46aa8824e = var_31389415574c377f.var_16689710f73bec72;
  var_c78bc7419d98ebef = var_31389415574c377f.var_545df25427f28e6f ?? 0;
  var_f7ee62c54cc9896e = var_31389415574c377f.teleportdistance;
  var_51b481f28a11f096 = getaiarrayinradius(self.origin, var_c78bc7419d98ebef);
  var_5ab9536edccec064 = self.attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shadowvortex_big_game");

  if(var_d0cdbed8690f0d14) {
    var_d8db9ee46aa8824e += var_16f497ab21cef70;
  }

  if(isDefined(var_804e00a0a815fb25)) {
    var_51b481f28a11f096 = [var_804e00a0a815fb25];
  }

  var_ce76fc631bb3fafb = 0;

  foreach(zombie in var_51b481f28a11f096) {
    if(zombie.magic_bullet_shield || zombie.damageshield) {
      continue;
    }

    if(zombie zombie_utils::function_bf1464d09f4e4b40()) {
      continue;
    }

    if(zombie.aisettings.var_eb0346702e39f265 || zombie.var_eb92c31552620100) {
      continue;
    }

    if(self.attacker && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
      if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](self.attacker, zombie)) {
        continue;
      }
    }

    if(zombie.var_75df36ef28a0d2cc && !zombie.var_9686e1897a9ce028) {
      continue;
    }

    if(zombie ai::get_ignoreme()) {
      continue;
    }

    if(zombie.var_b9b6fe510dcc3093) {
      continue;
    }

    if(isalive(zombie) && var_ce76fc631bb3fafb < var_d8db9ee46aa8824e) {
      ai_tier = zombie function_47b6f4af90994bb5(var_31389415574c377f);
      var_eeec6b132754ef16 = var_5ab9536edccec064 && ai_tier == 3;
      var_a488f29c0eca439b = var_eeec6b132754ef16 || ai_tier == 1 || ai_tier == 2;

      if(var_a488f29c0eca439b) {
        var_9eae09d64026502d = utility::getfx(var_31389415574c377f.var_ea11f196c7e0e9a4);

        if(isDefined(var_9eae09d64026502d) && !var_d0cdbed8690f0d14) {
          var_29417a53cf35bfcf = (zombie.origin[0], zombie.origin[1], zombie.origin[2] + 48);
          playFX(var_9eae09d64026502d, var_29417a53cf35bfcf);
        }

        if(!var_d0cdbed8690f0d14) {
          var_228e2bfec72bdbf9 = 0;

          if(isDefined(self.attacker.angles)) {
            var_228e2bfec72bdbf9 = self.attacker.angles[1];
          }

          if(isDefined(var_228e2bfec72bdbf9)) {
            if(utility::cointoss()) {
              var_228e2bfec72bdbf9 += randomintrange(0, 35);
            } else {
              var_228e2bfec72bdbf9 -= randomintrange(0, 35);
            }
          } else {
            var_228e2bfec72bdbf9 = 0;
          }

          var_366a13b083936e31 = self.origin;

          if(isPlayer(self.attacker)) {
            var_366a13b083936e31 = self.attacker.origin;
          }

          randompoint = function_dfbb94c411dbcae2(var_366a13b083936e31, var_f7ee62c54cc9896e, var_228e2bfec72bdbf9);
          randompoint = getclosestpointonnavmesh(randompoint);

          if(function_d3d81b6230917c26(randompoint)) {
            var_a61de25e34f780b8 = var_228e2bfec72bdbf9 - 90;
            randompoint = function_dfbb94c411dbcae2(var_366a13b083936e31, var_f7ee62c54cc9896e, var_a61de25e34f780b8);
            randompoint = getclosestpointonnavmesh(randompoint);
          }

          if(function_d3d81b6230917c26(randompoint)) {
            var_bcf5a0adc145ec4b = var_228e2bfec72bdbf9 + 90;
            randompoint = function_dfbb94c411dbcae2(var_366a13b083936e31, var_f7ee62c54cc9896e, var_bcf5a0adc145ec4b);
            randompoint = getclosestpointonnavmesh(randompoint);
          }

          if(function_d3d81b6230917c26(randompoint)) {
            var_228e2bfec72bdbf9 += 180;
            randompoint = function_dfbb94c411dbcae2(var_366a13b083936e31, var_f7ee62c54cc9896e, var_228e2bfec72bdbf9);
            randompoint = getclosestpointonnavmesh(randompoint);
          }

          if(!function_d3d81b6230917c26(randompoint) && !var_d0cdbed8690f0d14) {
            zombie forceteleport(randompoint, zombie.angles, var_f7ee62c54cc9896e, 1);
            waitframe();

            if(var_31389415574c377f.var_f032212aab7d207b) {
              zombie vortex::function_a86aacc424c1cece();
            }

            if(isDefined(var_9eae09d64026502d)) {
              var_29417a53cf35bfcf = (zombie.origin[0], zombie.origin[1], zombie.origin[2] + 48);
              playFX(var_9eae09d64026502d, var_29417a53cf35bfcf);
            }

            zombie.var_1dad73b45c2c9459 = undefined;

            if(self.attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shadowvortex_reload")) {
              self.attacker function_cb6fbf007bbdb7b6();
            }

            var_ce76fc631bb3fafb++;
            function_dd38b076abd20919(zombie, var_31389415574c377f);
            self.var_ee5c5f437fddb22e++;

            if(self.var_ee5c5f437fddb22e == 5) {
              if(isPlayer(self.attacker)) {
                self.attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_graviton");

                if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
                  self.attacker utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_graviton");
                }
              }
            }
          }
        }

        if(var_d0cdbed8690f0d14) {
          round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.attacker.origin);
          var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
          var_8d2325a3c1b80415 = level.zombie_augments[#"shadowvortex_topple_danger"].var_81ef84674f0f7ae3 ?? 0.5;
          var_2f015c89b1727ac9 = int(var_1a1c333cb875e7e1 * var_8d2325a3c1b80415);
          var_2f015c89b1727ac9 += 1;

          if(ai_tier == 2) {
            zombie zombie_stun::stun_ai(var_28e455bb877720ee);
          } else if(ai_tier == 1) {
            zombie zombie_knockdown::function_6fc167d4a3590991(self.origin);
          }

          waitframe();

          if(isalive(zombie)) {
            zombie.var_e797f68de73ece4e = "_svortex";
            zombie.var_ac25c83cc83c04c5 = 1;
            zombie.var_c13640c265c43c23 = 1;

            if(!zombie.magic_bullet_shield && !zombie.damageshield) {
              zombie dodamage(var_2f015c89b1727ac9, zombie.origin, self.attacker, self.attacker, "MOD_ELEMENTAL_DARK", self.var_85f453af14d029c0, "none", undefined, 1073807360);
            }

            if(isalive(zombie)) {
              if(zombie.var_e797f68de73ece4e == "_svortex") {
                zombie.var_e797f68de73ece4e = undefined;
              }

              zombie.var_ac25c83cc83c04c5 = 0;
              zombie.var_c13640c265c43c23 = 0;
            }
          }
        }
      }
    }
  }
}

function function_dd38b076abd20919(agent, var_31389415574c377f) {
  if(!agent || !var_31389415574c377f.var_35b3d42b2ec17530) {
    return;
  }

  agent.var_a030c596845bf88f = gettime() + var_31389415574c377f.var_35b3d42b2ec17530 * 1000;
}

function private function_c8e78ddfdf12776e(var_e5e377349bdef1e4 = 0, var_fb01fe2bccef07e4 = 0, var_d0cdbed8690f0d14 = 0, var_2cc6012f973d76e8 = 0, var_31389415574c377f, var_804e00a0a815fb25) {
  level endon(#"game_ended");
  self endon(#"hash_95c75b5fe9fb6fb2");

  if(!isPlayer(self.attacker)) {
    return;
  }

  var_b2dd3f86af2d2115 = var_31389415574c377f.var_b2dd3f86af2d2115 ?? 0;

  if(var_31389415574c377f.var_6df9f9ad99fe80b7) {
    var_b2dd3f86af2d2115 += var_31389415574c377f.var_b066533f67522edb ?? 0;
  }

  if(var_d0cdbed8690f0d14) {
    var_16f497ab21cef70 = level.zombie_augments[#"shadowvortex_topple_danger"].var_2710706fb4978b5c ?? 0;
    var_b2dd3f86af2d2115 -= var_16f497ab21cef70;
  }

  var_b2dd3f86af2d2115 += var_e5e377349bdef1e4;
  var_50e8690d7b5bc3ae = var_31389415574c377f.var_777af2c647c3599e ?? 0;
  var_50e8690d7b5bc3ae += var_50e8690d7b5bc3ae * var_fb01fe2bccef07e4;
  nearbyai = getaiarrayinradius(self.origin, var_50e8690d7b5bc3ae);
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
  var_ad5d8364fc4272f = var_31389415574c377f.var_ad5d8364fc4272f ?? var_31389415574c377f.var_689497f14fbdff16 ?? 0;
  var_1553227ca5278f0a = int(zombie_base_health * var_ad5d8364fc4272f);
  var_ef42dddd4158dd1 = [];
  var_13beb1c9ed47c866 = ["normal", "special"];
  var_ced9c38ef674d412 = 0;

  if(isagent(var_804e00a0a815fb25)) {
    nearbyai = [var_804e00a0a815fb25];
  }

  foreach(agent in nearbyai) {
    if(!function_8e7c887f9cb0acbf(var_31389415574c377f) && var_ced9c38ef674d412 >= var_b2dd3f86af2d2115) {
      break;
    }

    if(!agent function_980314e6f2b553fd(var_31389415574c377f, self, var_13beb1c9ed47c866, self.attacker)) {
      continue;
    }

    if(self.attacker && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
      if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](self.attacker, agent)) {
        continue;
      }
    }

    if(self.attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shadowvortex_reload")) {
      self.attacker function_cb6fbf007bbdb7b6();
    }

    var_ced9c38ef674d412++;
    function_dd38b076abd20919(agent, var_31389415574c377f);

    if(!isDefined(var_31389415574c377f.var_6e746602bc0b018) || randomfloat(1) <= var_31389415574c377f.var_6e746602bc0b018) {
      var_9eae09d64026502d = utility::getfx(var_31389415574c377f.var_ea11f196c7e0e9a4);

      if(isDefined(var_9eae09d64026502d)) {
        var_29417a53cf35bfcf = (agent.origin[0], agent.origin[1], agent.origin[2] + 48);
        playFX(var_9eae09d64026502d, var_29417a53cf35bfcf);
      }

      agent.var_b9b6fe510dcc3093 = 1;
      agent.var_fad926dc8ac76bc5 = 1;
      agent.ignore_enemy_count = 1;
      agent.ignoreme = 1;
      agent val::set("shadow_vortex", "ignore_cleanup", 1);
      agent val::set("shadow_vortex", "pain", 0);
      agent val::set("shadow_vortex", "special_pain", 0);
      agent.ignoreall = 1;
      agent notify(#"hash_487a1cd6015d7f82");
      agent val::set("shadow_vortex", "hide", 1);
      agent function_f06eab3041962b77(self.attacker, 0.5);

      if(var_31389415574c377f.var_7e920a3a1c9817ff) {
        agent val::set("shadow_vortex", "damage", 0);
      }

      self.var_ee5c5f437fddb22e++;

      if(var_31389415574c377f.var_12f51ba01dc7e6b7 && self.var_ee5c5f437fddb22e == 5 && isPlayer(self.attacker)) {
        self.attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_graviton");

        if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
          self.attacker utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_graviton");
        }
      }

      if(isDefined(var_31389415574c377f.var_b021334587371013)) {
        self.attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_31389415574c377f.var_b021334587371013);
      }

      if(agent.var_fad926dc8ac76bc5) {
        agent.var_ac25c83cc83c04c5 = 1;
      }

      var_ef42dddd4158dd1[var_ef42dddd4158dd1.size] = agent;
    }
  }

  wait 1;

  if(var_ef42dddd4158dd1.size > 0) {
    var_897b5456e28e1ffc = var_31389415574c377f.var_e20efab7b51bd48c;
    var_5f401c2d1bf9702 = var_31389415574c377f.var_20de0b221fc3e282;
    var_5d0ebc2d1991ee8 = var_31389415574c377f.var_20baf5221f9d6a68;
    tracecontents = trace::create_contents(0, 1, 1, 1, 1, 1, 1, 0, 1, 0, 1);
    droppoint = (0, 0, 0);
    var_dfaf5ea0de9deccb = spawn("script_model", droppoint);
    var_dfaf5ea0de9deccb setModel("tag_origin");

    if(!isDefined(self.var_6edfc3ea4d5bf1ca)) {
      self.var_6edfc3ea4d5bf1ca = [];
    }

    self.var_6edfc3ea4d5bf1ca[self.var_6edfc3ea4d5bf1ca.size] = var_dfaf5ea0de9deccb;
    self.var_1d5644f532a9c8d3 = var_ef42dddd4158dd1;

    foreach(agent in var_ef42dddd4158dd1) {
      if(!function_e7523d3855a04364(agent)) {
        continue;
      }

      var_d3fc9491ba62a4fc = randomintrange(var_5f401c2d1bf9702, var_5d0ebc2d1991ee8);
      var_366a13b083936e31 = self.origin;
      var_228e2bfec72bdbf9 = 0;
      ai_tier = agent function_47b6f4af90994bb5(var_31389415574c377f);

      if(isPlayer(self.attacker)) {
        if(isDefined(self.attacker.angles)) {
          var_228e2bfec72bdbf9 = self.attacker.angles[1];
        }

        if(isDefined(var_228e2bfec72bdbf9)) {
          if(utility::cointoss()) {
            var_228e2bfec72bdbf9 += randomintrange(0, 35);
          } else {
            var_228e2bfec72bdbf9 -= randomintrange(0, 35);
          }
        } else {
          var_228e2bfec72bdbf9 = 0;
        }

        var_366a13b083936e31 = self.attacker.origin;
      }

      finalpoint = function_dfbb94c411dbcae2(var_366a13b083936e31, var_897b5456e28e1ffc, var_228e2bfec72bdbf9);

      if(var_2cc6012f973d76e8 && isPlayer(self.attacker)) {
        var_da240dd623954f38 = getaiarrayinradius(self.attacker.origin, var_897b5456e28e1ffc);
        var_da240dd623954f38 = arrayremove(var_da240dd623954f38, agent);
        var_650eadbc4f4339ed = var_da240dd623954f38;

        foreach(var_e28102573ab86b9b in var_650eadbc4f4339ed) {
          if(var_e28102573ab86b9b.var_fad926dc8ac76bc5) {
            var_da240dd623954f38 = arrayremove(var_da240dd623954f38, var_e28102573ab86b9b);
          }
        }

        foreach(var_e28102573ab86b9b in var_650eadbc4f4339ed) {
          if(var_e28102573ab86b9b.var_75df36ef28a0d2cc && !var_e28102573ab86b9b.var_9686e1897a9ce028) {
            var_da240dd623954f38 = arrayremove(var_da240dd623954f38, var_e28102573ab86b9b);
          }
        }

        if(isPlayer(self.attacker)) {
          if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
            var_da240dd623954f38 = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](var_da240dd623954f38, self.attacker);
          }
        }

        if(var_da240dd623954f38.size >= 1) {
          var_da240dd623954f38 = sortbydistance(var_da240dd623954f38, self.attacker.origin);
          var_5ee8186680a16125 = var_da240dd623954f38[0];
          targetvelocity = var_5ee8186680a16125 getentityvelocity();
          var_713d696103797cb9 = 1 * targetvelocity;
          finalpoint = var_5ee8186680a16125.origin + var_713d696103797cb9;
          var_1b93e63d065af3a3 = var_5ee8186680a16125 function_47b6f4af90994bb5(var_31389415574c377f);

          if(var_1b93e63d065af3a3 == 2 || var_1b93e63d065af3a3 == 3) {
            finalpoint = getclosestpointonnavmesh(finalpoint);
          }
        } else {
          finalpoint = getclosestpointonnavmesh(finalpoint);
        }
      } else {
        finalpoint = getclosestpointonnavmesh(finalpoint);
      }

      if(function_d3d81b6230917c26(finalpoint)) {
        var_a61de25e34f780b8 = var_228e2bfec72bdbf9 - 90;
        finalpoint = function_dfbb94c411dbcae2(var_366a13b083936e31, var_897b5456e28e1ffc, var_a61de25e34f780b8);
        finalpoint = getclosestpointonnavmesh(finalpoint);
      }

      if(function_d3d81b6230917c26(finalpoint)) {
        var_bcf5a0adc145ec4b = var_228e2bfec72bdbf9 + 90;
        finalpoint = function_dfbb94c411dbcae2(var_366a13b083936e31, var_897b5456e28e1ffc, var_bcf5a0adc145ec4b);
        finalpoint = getclosestpointonnavmesh(finalpoint);
      }

      if(function_d3d81b6230917c26(finalpoint)) {
        var_228e2bfec72bdbf9 += 180;
        finalpoint = function_dfbb94c411dbcae2(var_366a13b083936e31, var_897b5456e28e1ffc, var_228e2bfec72bdbf9);
        finalpoint = getclosestpointonnavmesh(finalpoint);

        if(function_d3d81b6230917c26(finalpoint)) {
          finalpoint = getclosestpointonnavmesh(self.origin);
        }
      }

      droppoint = (finalpoint[0], finalpoint[1], finalpoint[2] + var_d3fc9491ba62a4fc);
      var_33bc801eccfa2774 = var_d3fc9491ba62a4fc * var_d3fc9491ba62a4fc;
      var_9348ab4b28e58ab8 = 0;
      traceresults = trace::ray_trace(finalpoint, droppoint, level.players, tracecontents);

      if(traceresults["fraction"] < 1) {
        droppoint = traceresults["position"] + (0, 0, -32);
        var_9348ab4b28e58ab8 = 1;
      }

      if(var_9348ab4b28e58ab8) {
        var_33bc801eccfa2774 = distancesquared(droppoint, finalpoint);
      }

      var_dfaf5ea0de9deccb.origin = droppoint;
      var_397b25b754138098 = utility::getfx(var_31389415574c377f.var_75653cbca1a6c623);

      if(isDefined(var_397b25b754138098)) {
        playFX(var_397b25b754138098, droppoint);
      }

      if(ai::function_4dfef669cb588e3f(agent)) {
        agent finishtraverse();
      }

      if(agent islinked()) {
        agent motionwarpcancel();
        agent unlink(1);
        waitframe();

        if(!function_e7523d3855a04364(agent)) {
          continue;
        }
      }

      agent animmode("noclip");
      agent forceteleport(droppoint, agent.angles);
      agent val::reset("shadow_vortex", "hide");

      if(var_31389415574c377f.var_6b095645e9b1c002) {
        agent.var_9124acfff1db61fc = 1;
      }

      waitframe();

      if(function_e7523d3855a04364(agent)) {
        if(ai_tier == 1) {
          agent zombie_vox::function_5ac4bed4a907abf5("pain_electric_vox");
          agent zombie_knockdown::function_6fc167d4a3590991(droppoint);
        } else if(ai_tier == 2 || ai_tier == 3) {
          agent zombie_stun::stun_ai(0.5);
        }

        var_32fb29e75e025144 = undefined;
        var_a33bdecf7c6e7da9 = utility::getfx(var_31389415574c377f.var_e085937a3498110c);

        if(isDefined(var_a33bdecf7c6e7da9)) {
          var_32fb29e75e025144 = playFXOnTag(var_a33bdecf7c6e7da9, agent, "tag_origin");
        }

        if(isent(agent)) {
          agent motionwarpcancel();
          agent linkTo(var_dfaf5ea0de9deccb, "tag_origin");
        } else {
          continue;
        }

        droptime = var_33bc801eccfa2774 / 360000;
        droptime *= droptime;
        droptime = clamp(droptime, 0.2, 2);
        var_15ec1da330890eb8 = droptime + 0.15;
        var_dfaf5ea0de9deccb moveTo(finalpoint, droptime, 0.2);
        wait var_15ec1da330890eb8;

        if(!function_e7523d3855a04364(agent, 1)) {
          continue;
        }

        if(var_31389415574c377f.var_f032212aab7d207b) {
          agent vortex::function_a86aacc424c1cece();
        }

        var_8aa959f473df5188 = var_31389415574c377f.var_8aa959f473df5188 ?? 512;
        var_33a64f87796575e0 = var_31389415574c377f.var_33a64f87796575e0 ?? 0.5;
        var_cffd95997102c756 = var_31389415574c377f.var_cffd95997102c756 ?? 0.75;

        if(var_8aa959f473df5188 && var_33a64f87796575e0 && var_cffd95997102c756) {
          nearbyplayers = getplayersinradius(finalpoint, var_8aa959f473df5188);

          foreach(player in nearbyplayers) {
            player earthquakeforplayer(var_33a64f87796575e0, var_cffd95997102c756, finalpoint, var_8aa959f473df5188);
          }
        }

        var_2b50ab2e6fdd4512 = ai_tier == 2 || ai_tier == 3;

        if(var_2b50ab2e6fdd4512) {
          agent playSound("prj_ammomod_shadowvortex_biggame_land");
          var_6734a8a0fda72d7f = utility::getfx(var_31389415574c377f.var_224f265fd5efc9ff);

          if(isDefined(var_6734a8a0fda72d7f)) {
            playFX(var_6734a8a0fda72d7f, finalpoint);
          }
        }

        if(isDefined(var_32fb29e75e025144)) {
          killfxontag(var_32fb29e75e025144, agent, "tag_origin");
        }

        agent motionwarpcancel();
        agent unlink();
        var_3a0b7cb9ee0ec955 = 0;
        damagetype = var_31389415574c377f.var_f5087d70f1b7e827 ?? "MOD_ELEMENTAL_DARK";

        if(ai_tier == 1) {
          if(!isDefined(var_31389415574c377f.var_689497f14fbdff16) || var_31389415574c377f.var_689497f14fbdff16 >= 1) {
            if(var_31389415574c377f.var_3dd9bd4460531c30 && isPlayer(self.attacker) && self.attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shadowvortex_explosive_rain")) {
              agent.forceannihilate = 1;
            } else if(utility::percent_chance(30)) {
              agent thread namespace_b76ff2659823e89d::function_ea9f5a702fae84ee();
              agent thread namespace_b76ff2659823e89d::function_6903092d09bd9aa8();
            } else if(utility::cointoss()) {
              agent thread namespace_b76ff2659823e89d::function_ea9f5a702fae84ee();
            } else {
              agent thread namespace_b76ff2659823e89d::function_6903092d09bd9aa8();
            }

            if(agent.magic_bullet_shield) {
              agent ai::stop_magic_bullet_shield();
            }

            if(isPlayer(self.attacker)) {
              params = spawnStruct();
              params.agent = agent;
              params.attacker = self.attacker;
              level callback::callback("inc_dark_kill", params);

              if(function_ee0f88d8bc33bb80()) {
                level callback::callback("shadowvortex_kill", params);
                agent.var_e797f68de73ece4e = "_svortex";
              }

              agent.var_ac25c83cc83c04c5 = 1;
              var_3a0b7cb9ee0ec955 = 1;
              var_cbfa9122d492f18f = agent.var_65de3f7c461c1611;

              if(function_e7523d3855a04364(agent)) {
                agent kill(agent.origin, self.attacker, undefined, undefined, self.var_85f453af14d029c0);
              }
            } else if(function_e7523d3855a04364(agent)) {
              agent kill(agent.origin, undefined, undefined, undefined, self.var_85f453af14d029c0);
            }
          } else {
            agent function_904754997e4e9e13();
            damage = var_1553227ca5278f0a;
            damageflags = 65536;

            if(agent.type == "zombie") {
              damageflags |= 1073741824;
            } else if(agent.type == "human") {
              damage = agent.maxhealth * var_ad5d8364fc4272f;
            }

            if(function_e7523d3855a04364(agent)) {
              var_3a0b7cb9ee0ec955 = agent dodamage(damage, agent.origin, self.attacker, self.attacker, damagetype, self.var_85f453af14d029c0, "none", undefined, damageflags);
            }
          }
        } else {
          agent function_904754997e4e9e13();

          if(isPlayer(self.attacker)) {
            if(var_2b50ab2e6fdd4512) {
              if(!isDefined(var_31389415574c377f.var_9aac268dc1b55d9b)) {
                if(ai_tier == 3) {
                  var_1553227ca5278f0a *= 5;
                }

                if(agent.health <= var_1553227ca5278f0a) {
                  agent.var_e797f68de73ece4e = "_svortex";
                  agent.var_ac25c83cc83c04c5 = 1;
                }

                idflags = 65536;
                idflags |= 536870912;
                idflags |= 1073741824;

                if(function_e7523d3855a04364(agent)) {
                  var_3a0b7cb9ee0ec955 = agent dodamage(var_1553227ca5278f0a, self.origin, self.attacker, self.attacker, damagetype, self.var_85f453af14d029c0, "none", undefined, idflags);
                }
              } else {
                agent.var_dcf8da1beef94913 = 1;
                agent function_f06eab3041962b77(self.attacker, var_31389415574c377f.var_9aac268dc1b55d9b);
                agent thread function_ffe99fcccf45abe7(var_31389415574c377f.var_9aac268dc1b55d9b);
              }
            }
          }
        }

        if(var_2cc6012f973d76e8 && isPlayer(self.attacker) && !self.attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shadowvortex_explosive_rain")) {
          var_132d05ec67515bd5 = getaiarrayinradius(agent.origin, 64);

          foreach(var_68f35c9afc52ae25 in var_132d05ec67515bd5) {
            if(isalive(var_68f35c9afc52ae25)) {
              if(var_68f35c9afc52ae25.health - zombie_base_health <= 0) {
                var_68f35c9afc52ae25.var_e797f68de73ece4e = "_svortex";
                agent.var_ac25c83cc83c04c5 = 1;
              }

              if(!var_68f35c9afc52ae25.magic_bullet_shield && !var_68f35c9afc52ae25.damageshield) {
                var_68f35c9afc52ae25 dodamage(zombie_base_health, agent.origin, self.attacker, self.attacker, damagetype, self.var_85f453af14d029c0, "none", undefined, 65536);
              }
            }

            waitframe();
          }
        }

        if(var_3a0b7cb9ee0ec955) {
          if(!isalive(agent)) {
            if(var_31389415574c377f.killscoreevent) {
              self.attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_31389415574c377f.killscoreevent);
            }
          } else if(var_31389415574c377f.var_9ea8fb6ead11365d && var_31389415574c377f.var_2101e57676b23dff) {
            self.attacker[[var_31389415574c377f.var_9ea8fb6ead11365d]](agent, var_31389415574c377f.var_2101e57676b23dff, var_31389415574c377f.var_1727c27c7fb52001);
          }
        }

        var_5f9ed310c8592ec0 = spawnStruct();
        var_5f9ed310c8592ec0.agent = agent;
        var_5f9ed310c8592ec0.player = self.attacker;
        var_5f9ed310c8592ec0.sweapon = self.var_85f453af14d029c0;
        var_5f9ed310c8592ec0.var_cbfa9122d492f18f = var_cbfa9122d492f18f;
        level callback::callback("shadowvortex_zombiedropped", var_5f9ed310c8592ec0);
      }

      self.var_1d5644f532a9c8d3 = arrayremove(self.var_1d5644f532a9c8d3, agent);

      if(!var_31389415574c377f.var_349d07d5a721454c) {
        waittime = randomfloatrange(1, 2);
        wait waittime;
      }
    }

    if(isDefined(var_dfaf5ea0de9deccb)) {
      if(isDefined(self.var_6edfc3ea4d5bf1ca)) {
        self.var_6edfc3ea4d5bf1ca = arrayremove(self.var_6edfc3ea4d5bf1ca, var_dfaf5ea0de9deccb);
      }

      var_dfaf5ea0de9deccb delete();
    }
  }
}

function private function_ffe99fcccf45abe7(duration) {
  self endon(#"death");
  wait duration;
  self.var_dcf8da1beef94913 = undefined;
}

function function_99944af57c3d2c54(zone_name) {
  if(!isDefined(level.var_626b7543bcb27cac)) {
    level.var_626b7543bcb27cac = [];
  }

  level.var_626b7543bcb27cac[level.var_626b7543bcb27cac.size] = zone_name;
}

function function_4ad7dc3777476127(zone_name) {
  zones = level.var_626b7543bcb27cac;
  level.var_626b7543bcb27cac = arrayremove(zones, zone_name);
}

function private function_d3d81b6230917c26(v_destination) {
  waterz = getwaterheightatlocation(v_destination);

  if(isDefined(waterz)) {
    if(waterz + 24 >= v_destination[2]) {
      return true;
    }
  }

  if(utility::issharedfuncdefined(#"zombie", #"hash_bad01cbc996e3dba")) {
    if(!utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", v_destination)) {
      return true;
    } else if(isDefined(level.var_626b7543bcb27cac) && utility::issharedfuncdefined(#"zombie", #"hash_907ea089ee1bd681")) {
      foreach(zone_name in level.var_626b7543bcb27cac) {
        if(utility::callsharedfunc(#"zombie", #"hash_907ea089ee1bd681", v_destination, zone_name)) {
          return true;
        }
      }
    }
  }

  return false;
}

function private function_8e7c887f9cb0acbf(var_31389415574c377f) {
  return var_31389415574c377f.var_b2dd3f86af2d2115 < 0;
}

function private function_904754997e4e9e13() {
  self.var_fad926dc8ac76bc5 = undefined;
  self.ignore_enemy_count = 0;
  self.ignoreme = 0;
  val::reset("shadow_vortex", "ignore_cleanup");
  val::reset("shadow_vortex", "pain");
  val::reset("shadow_vortex", "special_pain");
  self.ignoreall = 0;
  val::reset("shadow_vortex", "damage");
}

function private function_c8c2d5747e017083(attacker, duration) {
  self notify(#"flashbang", self.origin, 1, undefined, attacker, attacker.team, duration);
}

function private function_f06eab3041962b77(attacker, duration) {
  if(self.type == "zombie") {
    zombie_stun::stun_ai(duration);
    return;
  }

  if(self.type == "human") {
    function_c8c2d5747e017083(attacker, duration);
  }
}

function private function_ee0f88d8bc33bb80() {
  return isDefined(self.var_85f453af14d029c0) && !isstring(self.var_85f453af14d029c0) && !isxhash(self.var_85f453af14d029c0) && !isxhashasset(self.var_85f453af14d029c0) && self.var_85f453af14d029c0.basename != "t10_inc_dark_zm";
}

function private function_980314e6f2b553fd(var_31389415574c377f, vortex, var_684a8d8f1d914997, var_270a384b8393fe0e) {
  if(!isPlayer(var_270a384b8393fe0e)) {
    return false;
  }

  if(self.magic_bullet_shield || self.damageshield) {
    return false;
  }

  if(self.var_fad926dc8ac76bc5) {
    return false;
  }

  if(!utility::callsharedfunc(#"player", #"playersareenemies", self, vortex)) {
    return false;
  }

  if(zombie_utils::function_bf1464d09f4e4b40()) {
    return false;
  }

  if(val::get("shadow_rift_lethal_tele_immune")) {
    return false;
  }

  if(self.aisettings.var_eb0346702e39f265 || self.var_eb92c31552620100) {
    return false;
  }

  if(self.var_75df36ef28a0d2cc && !self.var_9686e1897a9ce028) {
    return false;
  }

  if(ai::get_ignoreme()) {
    return false;
  }

  if(self.var_9124acfff1db61fc && var_31389415574c377f.var_6b095645e9b1c002) {
    return false;
  }

  if(var_31389415574c377f.var_4ffaa10c855d8342 && self.ridingvehicle) {
    return false;
  }

  ai_tier = function_47b6f4af90994bb5(var_31389415574c377f);

  if(!var_31389415574c377f.var_f85a69b9c91db75c && ai_tier != 1 && ai_tier != 2 && !function_88a7be98d80a32bb(vortex.attacker, var_31389415574c377f)) {
    return false;
  } else if(ai_tier > var_31389415574c377f.var_f85a69b9c91db75c) {
    return false;
  }

  if(var_31389415574c377f.var_e3fd399dcc0598da && !var_270a384b8393fe0e[[var_31389415574c377f.var_e3fd399dcc0598da]](self, vortex, var_31389415574c377f)) {
    return false;
  }

  foreach(var_9e16d60d58da566d in var_31389415574c377f.var_31dfe1fbbd9a619d) {
    if(var_9e16d60d58da566d.assetref == self.subclass) {
      return false;
    }
  }

  return true;
}

function private function_88a7be98d80a32bb(attacker, var_31389415574c377f) {
  ai_tier = function_47b6f4af90994bb5(var_31389415574c377f);
  var_5f7b7d57ebbd7e6 = ai_tier == 3;
  var_17551b58c393ec01 = var_5f7b7d57ebbd7e6 && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shadowvortex_big_game");
  return var_17551b58c393ec01;
}

function private function_e7cb4b73736f595c(categories) {
  return isDefined(self.aicategory) ? arraycontains(categories, self.aicategory) : 0;
}

function private function_cb6fbf007bbdb7b6() {
  if(isPlayer(self)) {
    var_72a3a898934945d4 = level.zombie_augments[#"shadowvortex_reload"].var_d5c85dfae62e1610;
    var_24f648f4139117d7 = level.zombie_augments[#"shadowvortex_reload"].var_88384f310a506dab ?? 15;
    currentweapon = self getcurrentweapon();
    maxclipammo = weaponclipsize(currentweapon);
    var_bbc21d630608de47 = int(maxclipammo * var_72a3a898934945d4);
    currentclipammo = self getweaponammoclip(currentweapon);
    currentstockammo = self getweaponammostock(currentweapon);
    var_bbc21d630608de47 = var_bbc21d630608de47 > var_24f648f4139117d7 ? var_24f648f4139117d7 : var_bbc21d630608de47;

    if(currentstockammo > 0 && !function_fbb6adbc1a89658a(currentweapon)) {
      if(currentweapon.isdualwield) {
        var_506693b2ebc6da6a = self getweaponammoclip(currentweapon, "left");

        if(var_506693b2ebc6da6a < maxclipammo) {
          if(var_bbc21d630608de47 > currentstockammo) {
            var_bbc21d630608de47 = currentstockammo;
          }

          var_8cff50d6bfe75d6a = maxclipammo - var_506693b2ebc6da6a;

          if(var_506693b2ebc6da6a + var_bbc21d630608de47 > maxclipammo) {
            var_bbc21d630608de47 = var_8cff50d6bfe75d6a;
          }

          var_3bfcf90943caa6b3 = currentstockammo - var_bbc21d630608de47;
          self setweaponammoclip(currentweapon, var_506693b2ebc6da6a + var_bbc21d630608de47, "left");
          self setweaponammostock(currentweapon, currentstockammo - var_bbc21d630608de47);
        }

        if(var_3bfcf90943caa6b3 > 0) {
          var_bbc21d630608de47 = int(maxclipammo * var_72a3a898934945d4);
          var_bbc21d630608de47 = var_bbc21d630608de47 > var_24f648f4139117d7 ? var_24f648f4139117d7 : var_bbc21d630608de47;

          if(var_bbc21d630608de47 > var_3bfcf90943caa6b3) {
            var_bbc21d630608de47 = var_3bfcf90943caa6b3;
          }

          if(currentclipammo < maxclipammo) {
            var_8cff50d6bfe75d6a = maxclipammo - currentclipammo;

            if(currentclipammo + var_bbc21d630608de47 > maxclipammo) {
              var_bbc21d630608de47 = var_8cff50d6bfe75d6a;
            }

            self setweaponammoclip(currentweapon, currentclipammo + var_bbc21d630608de47);
            self setweaponammostock(currentweapon, var_3bfcf90943caa6b3 - var_bbc21d630608de47);
          }
        }

        return;
      }

      if(var_bbc21d630608de47 > currentstockammo) {
        var_bbc21d630608de47 = currentstockammo;
      }

      if(currentclipammo < maxclipammo) {
        var_8cff50d6bfe75d6a = maxclipammo - currentclipammo;

        if(currentclipammo + var_bbc21d630608de47 > maxclipammo) {
          var_bbc21d630608de47 = var_8cff50d6bfe75d6a;
        }

        self setweaponammoclip(currentweapon, currentclipammo + var_bbc21d630608de47);
        self setweaponammostock(currentweapon, currentstockammo - var_bbc21d630608de47);
      }
    }
  }
}

function function_69287c66c1bbed9b() {
  self notify(#"hash_95c75b5fe9fb6fb2");
  function_5917f9e49a5b0e13();
  function_40976eb11a890682();

  foreach(agent in self.var_1d5644f532a9c8d3) {
    if(function_e7523d3855a04364(agent)) {
      agent function_904754997e4e9e13();
      agent.skipdeathcount = 1;
      agent.nocorpse = 1;
      agent kill();
    }
  }
}

function private function_5917f9e49a5b0e13() {
  if(self.vortex) {
    self.vortex freescriptable();
  }
}

function private function_40976eb11a890682() {
  if(isDefined(self.var_6edfc3ea4d5bf1ca)) {
    foreach(var_dfaf5ea0de9deccb in self.var_6edfc3ea4d5bf1ca) {
      if(isDefined(var_dfaf5ea0de9deccb)) {
        var_dfaf5ea0de9deccb delete();
      }
    }

    self.var_6edfc3ea4d5bf1ca = undefined;
  }
}

function private function_e7523d3855a04364(agent, var_d5a0b16c335fa049 = 0) {
  if(!agent || !isalive(agent)) {
    return false;
  }

  if(var_d5a0b16c335fa049) {
    return true;
  }

  return !agent.magic_bullet_shield && !agent.damageshield;
}

function private function_47b6f4af90994bb5(var_31389415574c377f) {
  return var_31389415574c377f.var_2a910b69b3bb40ff ? self[[var_31389415574c377f.var_2a910b69b3bb40ff]]() : namespace_56c17948148b183f::function_feef09f91455fd5a();
}