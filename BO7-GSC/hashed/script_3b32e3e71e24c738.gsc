/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3b32e3e71e24c738.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using script_242cf49dd9ae59e0;
#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_3401cf8ba2ee045;
#using script_34480588ab049163;
#using scripts\mp\agents\agent_utils.gsc;
#using script_4752051716e28258;
#using script_5151aa1c43d055dc;
#using script_52b2d6abd048104c;
#using script_e63b80d41b999c8;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_725ac80c95cdb365;

function private autoexec __init__system__() {
  system::register(#"hash_a043c2d3cb8f3642", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"magic_hat", #"use", &function_b8b007152feddbcf);
}

function function_b8b007152feddbcf(params) {
  player = params.player;
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  player thread function_550ae9a8369eea25(player, itemdata.duration);
}

function function_550ae9a8369eea25(player, duration) {
  self notify(#"hash_1f9b7a1873d98d9a");
  self endon(#"hash_1f9b7a1873d98d9a");
  player endon(#"disconnect");
  player thread function_574ebb5f66e36d00(duration);
}

function function_d659821fc549f8f7(player) {
  if(isDefined(player.ztron.var_cef01b9cee8ef5e8)) {
    foreach(clone in player.ztron.var_cef01b9cee8ef5e8) {
      if(isDefined(clone)) {
        clone notify(#"clone_shutdown");
      }
    }
  }

  player.ztron.var_cef01b9cee8ef5e8 = [];
}

function function_5e3dbdf900b0cf6d(origin, angles, var_48a32ace6d80a93e) {
  player = self;
  start_angles = (0, angles[1], 0);
  var_b2d39bfeb8d29bd1 = [];
  var_d04bdc5e36349d6c = [];
  var_d04bdc5e36349d6c[0] = 5;
  var_d04bdc5e36349d6c[1] = 0;

  foreach(var_bd5c70c194c22995 in var_d04bdc5e36349d6c) {
    var_1383f742171d68b4 = 0;

    while(var_1383f742171d68b4 < 180) {
      var_812bdd2f4f7a583b = -1;

      while(var_812bdd2f4f7a583b <= 1) {
        if(var_812bdd2f4f7a583b == -1 && (var_1383f742171d68b4 == 0 || var_1383f742171d68b4 == 180)) {} else {
          current_angles = start_angles + (0, var_1383f742171d68b4 * var_812bdd2f4f7a583b, 0);
          namespace_9b1aa3bb57fcf203::debugmsg(" Player " + self.ztron.color + " Magic Hat Current Clone Spawn Angles Yaw:" + current_angles[1]);
          start_point = origin + anglesToForward(current_angles) * var_48a32ace6d80a93e;
          start_point += (0, 0, var_bd5c70c194c22995);
          trace = trace::ray_trace(origin + (0, 0, var_bd5c70c194c22995), start_point, [self], trace::create_all_contents());

          if(trace["hittype"] != "hittype_none") {
            start_point = trace["position"] + anglesToForward(current_angles) * -60;
          }

          closestnavmeshpoint = getclosestpointonnavmesh(start_point, 500);

          if(isDefined(closestnavmeshpoint)) {
            start_point = closestnavmeshpoint;
            ground_pos = getgroundposition(start_point, 15, 24, 24);

            if(isDefined(ground_pos)) {
              start_point = ground_pos;
            }
          }

          spawn_point = {
            #angles: current_angles, #origin: start_point
          };
          var_b2d39bfeb8d29bd1[var_b2d39bfeb8d29bd1.size] = spawn_point;

          if(var_b2d39bfeb8d29bd1.size == 3) {
            return var_b2d39bfeb8d29bd1;
          }
        }

        var_812bdd2f4f7a583b += 2;
      }

      var_1383f742171d68b4 += 30;
    }
  }

  return var_b2d39bfeb8d29bd1;
}

function function_89e9058d8281ce83(clone) {
  if(!isDefined(self.ztron.var_cef01b9cee8ef5e8)) {
    self.ztron.var_cef01b9cee8ef5e8 = [];
  }

  if(isPlayer(self)) {
    self.ztron.var_cef01b9cee8ef5e8[self.ztron.var_cef01b9cee8ef5e8.size] = clone;
  }
}

function function_574ebb5f66e36d00(var_225ec0c3b7803797) {
  self endon(#"disconnect", #"death", #"last_stand_enter");
  function_d659821fc549f8f7(self);
  var_225ec0c3b7803797 = namespace_5dacfe5e65973b06::function_10777122eee28fa8(var_225ec0c3b7803797);
  velocity = self getvelocity();
  velocity += (0, 0, velocity[2] * -1);
  velocity = vectorNormalize(velocity);
  origin = self.origin + velocity * 17 + anglesToForward(self.angles) * 17;
  var_56489aff5be59416 = function_5e3dbdf900b0cf6d(origin, self.angles, 300);

  if(var_56489aff5be59416.size < 3) {
    var_3243f7b4dd259cb0 = function_5e3dbdf900b0cf6d(origin, self.angles, 900);

    for(index = 0; index < var_3243f7b4dd259cb0.size && var_56489aff5be59416.size < 3; index++) {
      var_56489aff5be59416[var_56489aff5be59416.size] = var_3243f7b4dd259cb0[index];
    }
  }

  var_282df296791f4d91 = self gettagorigin("j_spine4");

  foreach(spawn_point in var_56489aff5be59416) {
    var_d5ed6f930af01489 = distance(spawn_point.origin, self.origin);
    var_dc6807cf4afc4897 = var_d5ed6f930af01489 / 200;
    clone = agent_manager::spawn_agent("sat_ally_ar", spawn_point.origin, spawn_point.angles, self.team);

    if(!isDefined(clone)) {
      continue;
    }

    clone.ztron = spawnStruct();
    clone.ztron.var_2588c7465d7536b2 = 0;
    clone.team = self.team;
    clone.var_2cc97010b0905848 = 1;
    thread function_4965bf93598f05d6(clone, self, anglesToForward(spawn_point.angles), var_225ec0c3b7803797, var_dc6807cf4afc4897);
    function_89e9058d8281ce83(clone);
    var_44619e9a19e7f74 = spawn_point.origin;
    clone thread function_b21aed0f0bbd10ac(var_282df296791f4d91, var_44619e9a19e7f74, var_dc6807cf4afc4897);
  }
}

function private function_c46dd7aaa5fb5ab8(player) {
  self endon(#"death");

  while(true) {
    if(isDefined(player)) {
      self.var_50c8ab97200bdc46 = player.origin;
    }

    distance = 0;

    if(isDefined(self.var_50c8ab97200bdc46)) {
      distance = distancesquared(self.var_50c8ab97200bdc46, self.origin);
    }

    if(distance < 14400 || self pathdisttogoal() == 0) {
      if(isDefined(player)) {
        forward = anglesToForward(player.angles);
      } else {
        forward = anglesToForward(self.angles);
      }

      searchorigin = self.origin + forward * 256;
      thread function_c111eca69d5a9b4c(searchorigin, 128, 256);
    }

    wait 1.5;
  }
}

function private function_4965bf93598f05d6(clone, player, forward, timeout, var_dc6807cf4afc4897) {
  if(!isDefined(clone)) {
    return;
  }

  player endon(#"disconnect");
  clone.var_e404556cbd0d36fd = &function_9a965449c7d56d59;
  clone.spawntime = gettime();
  clone.color = player.ztron.color;
  clone enableavoidance(0, 0);
  clone pushplayer(0);
  clone thread function_832fa8c31640949b(player, timeout + var_dc6807cf4afc4897);
  clone thread function_54188b9fe4d658d8();
  clone val::set("clone_team", "ignoreall", 1);
  clone.owner = player;
  clone.team = player.team;
  clone setentityowner(player);
  clone.noragdoll = 1;
  clone val::set("ztron_top_hat", "death", 0);
  clone val::set("ztron_top_hat", "damageshield", 1);
  clone val::set("ztron_top_hat", "hide", 1);
  clone thread function_23332c8c052047b1(var_dc6807cf4afc4897);
  msg = clone utility::waittill_any_timeout(var_dc6807cf4afc4897 + 0.5, "clone_reveal", "clone_shutdown");

  if(msg != "clone_shutdown") {
    var_d2333c193f6671d = forward * 1000 + clone.origin;
    clone thread function_c111eca69d5a9b4c(var_d2333c193f6671d, 0, 450);
    clone thread function_43fd97ecdbb91af3(timeout);
    clone thread function_c46dd7aaa5fb5ab8(player);
    attractor = zombie_attractor_manager::add_attractor(clone, 0, 500, 1, undefined, &function_a7e6e33936b79f9f, 0, undefined, 1);
    clone thread function_1dc0f495ed8b3313(attractor);
  }
}

function private function_c111eca69d5a9b4c(var_d2333c193f6671d, var_9b6d65a7465af9ea, var_aed70b9d755c0b14) {
  self.var_aca219a6e231a681 = var_d2333c193f6671d;
  var_13ce45ad77af723f = var_9b6d65a7465af9ea * var_9b6d65a7465af9ea;
  var_6177d6b1b6211d71 = getrandomnavpoints(var_d2333c193f6671d, var_aed70b9d755c0b14, 64);

  foreach(point in var_6177d6b1b6211d71) {
    if(distance2dsquared(self.origin, point) >= var_13ce45ad77af723f) {
      var_aa26cba92542869c = point;
      break;
    }
  }

  if(!isDefined(var_aa26cba92542869c)) {
    var_aa26cba92542869c = getrandomnavpoint(self.origin, var_aed70b9d755c0b14);
  }

  if(isDefined(var_aa26cba92542869c)) {
    self setgoalpos(var_aa26cba92542869c, 50);
    self.var_50c8ab97200bdc46 = var_aa26cba92542869c;
  }
}

function private function_23332c8c052047b1(var_dc6807cf4afc4897) {
  self endon(#"death", #"clone_shutdown");
  wait var_dc6807cf4afc4897;
  val::set("ztron_top_hat", "hide", 0);
  self notify(#"clone_reveal");
}

function private function_43fd97ecdbb91af3(timeout) {
  self endon(#"death", #"clone_shutdown");
  waitframe();
  roll = randomint(6);

  var_d8b8206414bad19d = getdvarint(@ "hash_9a953e2c8cf68fe1", -1);

  if(var_d8b8206414bad19d >= 0) {
    roll = var_d8b8206414bad19d;
  }

  switch (roll) {
    case 0:
      thread namespace_37fc6eb0d4ca3c9d::function_39f806f311a52dfd(self, timeout);
      break;
    case 1:
      thread namespace_c9144136d44580e6::function_b92c24c0c07a31bd(self, timeout);
      break;
    case 2:
      thread namespace_69e425310f27a5::function_2a83da4220c51669(self);
      break;
    case 3:
      params = spawnStruct();
      params.duration = timeout;
      thread namespace_3b4a83e58739c229::function_5255819465a67973(self, params);
      break;
    case 4:
      thread namespace_73e2c42fdcce1e90::function_d8da23372f28695b(self, timeout);
      break;
    case 5:
      thread namespace_a1597a4eb2463645::function_721df7eaf25a912e(self, timeout);
      break;
  }
}

function function_9a965449c7d56d59(einflictor, eattacker, idamage, idflags, smeansofdeath, weapon, var_1791e13d07fb32af, vpoint, vdir, shitloc, var_fb456defff49bb87, timeoffset, var_34df9789ee8e27b8, modelindex, surfacetype, surfacenormal) {
  if(isDefined(eattacker) && eattacker.team != self.team) {
    self notify(#"clone_shutdown");
  }

  return false;
}

function private function_b21aed0f0bbd10ac(var_282df296791f4d91, var_44619e9a19e7f74, var_60f8f83ce93dd094) {
  var_c16e8946d253c0ce = spawn("script_model", var_282df296791f4d91);
  var_c16e8946d253c0ce setModel("ztron_magic_hat_fx");
  var_567144f79cece815 = var_44619e9a19e7f74 + (0, 0, 35);
  var_c16e8946d253c0ce setscriptablepartstate("magic_fx", "before_appear");
  var_c16e8946d253c0ce moveTo(var_567144f79cece815, var_60f8f83ce93dd094);
  wait var_60f8f83ce93dd094;

  if(isalive(self)) {
    var_c16e8946d253c0ce linkTo(self, "tag_origin", (0, 0, 0), (0, 0, 0));
    var_c16e8946d253c0ce setscriptablepartstate("magic_fx", "appear");
    color = self.color ?? self.owner.ztron.color;

    if(color) {
      var_c16e8946d253c0ce setscriptablepartstate("player_trail_fx", color);
    }

    utility::waittill_any("clone_shutdown", "death");
    var_c16e8946d253c0ce unlink();
  }

  var_c16e8946d253c0ce setscriptablepartstate("player_trail_fx", "no_trail");
  var_c16e8946d253c0ce setscriptablepartstate("magic_fx", "vanish");
  wait 3;
  var_c16e8946d253c0ce delete();
}

function function_a7e6e33936b79f9f(attractor, zombie) {
  if(zombie.var_840153567385cc6b) {
    return 0;
  }

  if(zombie.aicategory == "normal" || zombie.aicategory == "special") {
    if(zombie.team != attractor.source.team) {
      return 1;
    } else {
      return 0;
    }

    return;
  }

  return 0;
}

function private function_832fa8c31640949b(player, timeout) {
  self notify(#"hash_13053318fd3c13f2");
  self endon(#"hash_13053318fd3c13f2");
  clone = self;
  clone endon(#"clone_shutdown");
  utility::waittill_any_ents_or_timeout_return(timeout, level, "ztron_exit_taken", level, "ztron_teleporter_taken", level, "deactivate_bonus_room", level, "arena_completed", level, "ztron_game_is_over", player, "disconnect");

  if(isDefined(clone)) {
    clone notify(#"clone_shutdown");
  }
}

function private function_1dc0f495ed8b3313(attractor) {
  msg = utility::waittill_any_return("clone_shutdown", "death");
  zombie_attractor_manager::remove_attractor(attractor);
}

function private function_54188b9fe4d658d8() {
  clone = self;
  msg = clone utility::waittill_any_return("clone_shutdown", "death");
  clone notify(#"boxing_done");
  clone notify(#"barrel_done");

  if(isDefined(clone.ztron.var_ba3fa9db1128c069)) {
    clone.ztron.var_ba3fa9db1128c069 notify(#"expired");
  }

  waitframe();

  if(isDefined(clone)) {
    clone val::set("ztron_top_hat", "hide", 1);
    wait 3;
    clone val::set("ztron_top_hat", "damageshield", 0);
    clone val::set("ztron_top_hat", "death", 1);
    clone agent_utils::despawnagent();
  }
}