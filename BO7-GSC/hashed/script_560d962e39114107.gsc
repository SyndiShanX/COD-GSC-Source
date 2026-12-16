/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_560d962e39114107.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;

#namespace namespace_a3f060681cdc8803;

function precache(aitypescriptbundle) {}

function function_dac9152f7581d586(aitypescriptbundle) {
  callback::get_template(self.animsetname) callback::add("on_projectile_player_impact", &on_projectile_player_impact);
  callback::get_template(self.animsetname) callback::add("on_projectile_world_impact", &on_projectile_world_impact);
  callback::get_template(self.animsetname) callback::add("projectile_fired", &function_5ef34beef7f225);
}

function init() {
  thread function_71ce0bfbff753674();
  thread function_6685cb1777a07f89();
  thread function_36ff1d13b76574f1();
  self function_786bb6aa1b76c7ee("slam_max_attack_dist", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9da13e3df52ad0ba);
  self function_786bb6aa1b76c7ee("move_slam_max_attack_dist", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a3fe8c097b1b8985);
  self function_786bb6aa1b76c7ee("min_ranged_attack_dist", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_c69175bb668b7c1e);
  var_3499fb72f866f07c = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4373c5231d5ced1));
  self function_786bb6aa1b76c7ee("call_lightning_cooldown", var_3499fb72f866f07c);
  self function_786bb6aa1b76c7ee("call_lightning_time", var_3499fb72f866f07c + gettime());

  function_ad90a8bbeb019e59();

  return anim.success;
}

function function_a3b7b9e86ecf69cc(taskid, params) {
  assert(self.enemy);

  if(isalive(self.enemy)) {
    var_ee6433c31961982d = self.enemy.origin - self.origin;
    dist_sqr = lengthsquared(var_ee6433c31961982d);

    if(dist_sqr < squared(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9da13e3df52ad0ba)) {
      string = distance(self.origin, self.enemy.origin);

      print3d(self.origin + (0, 0, 90), string, (1, 0, 0), 1, 1, 600);

      self function_f2df0257c63f229("lightning_slam_moving");
      return true;
    }

    if(self.enemy vehicle::is_vehicle()) {
      var_f69827bbfb33eb2b = self.enemy vehicle_getvelocity();
    } else {
      var_f69827bbfb33eb2b = self.enemy getentityvelocity();
    }

    var_3b798a9c7a34d562 = length2dsquared(var_f69827bbfb33eb2b);
    var_1a5ef5034e474516 = vectordot2(var_f69827bbfb33eb2b, var_ee6433c31961982d) > 0 && var_3b798a9c7a34d562 > 14400;

    if(var_1a5ef5034e474516 && dist_sqr < squared(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a3fe8c097b1b8985)) {
      string = sqrt(var_3b798a9c7a34d562) + " / " + distance(self.origin, self.enemy.origin) + " / " + (var_1a5ef5034e474516 ? "backing up" : "not backing up");

      print3d(self.origin + (0, 0, 90), string, (1, 0, 0), 1, 1, 600);

      self function_786bb6aa1b76c7ee("lightning_slam_moving", 1);
      return true;
    }
  }

  return false;
}

function private function_36ff1d13b76574f1() {
  self endon(#"death");

  while(true) {
    self waittill(#"ranged_attack_enemy_start");
    thread function_98a2f7d15aebc4bb();
  }
}

function private function_98a2f7d15aebc4bb() {
  self notify(#"hash_1d2f68e16df90ea");
  self endon(#"hash_1d2f68e16df90ea");
  self endon(#"death");
  self endon(#"terminate_ranged_attack");
  self endon(#"launch_projectile");
  self function_f2df0257c63f229("abort_ranged_attack");

  while(self.enemy) {
    if(!self cansee(self.enemy, 0)) {
      self function_786bb6aa1b76c7ee("abort_ranged_attack", 1);
      self notify(#"cancel_ranged_attack");
      break;
    }

    waitframe();
  }
}

function function_5ef34beef7f225(params) {
  if(params.projectile && params.var_e1b150b361aa0993) {
    self endon(#"death");
    params.projectile endon(#"death");
    params.var_e1b150b361aa0993 endon(#"death");

    if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_86d08f85bd39d734 > 0) {
      thread function_5c7e947c52329243(params.projectile, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7473d6fd1e3c66b2, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_86d08f85bd39d734);
    }

    last_pos = params.projectile.origin;

    while(true) {
      var_f9a588aae14110af = params.projectile.origin;
      var_ee6433c31961982d = params.var_e1b150b361aa0993.origin - var_f9a588aae14110af;
      var_5d2978d8465cb341 = (var_ee6433c31961982d[0], var_ee6433c31961982d[1], 0);
      var_a9909624aca55b2d = var_f9a588aae14110af - last_pos;
      var_fd08df3e4d6e9c41 = (var_a9909624aca55b2d[0], var_a9909624aca55b2d[1], 0);

      if(vectordot(var_5d2978d8465cb341, var_fd08df3e4d6e9c41) < 0) {
        var_19f32ce3cb8dbbbf = lengthsquared(var_5d2978d8465cb341);

        if(var_19f32ce3cb8dbbbf > 2500) {
          params.projectile detonate();
        }
      }

      last_pos = params.projectile.origin;
      waitframe();
    }
  }
}

function private function_5c7e947c52329243(projectile, var_afabf9652ba8dcec, var_4b675a6a1136897a) {
  self endon(#"death");
  projectile endon(#"death");
  last_pos = projectile.origin;

  while(true) {
    var_f9a588aae14110af = projectile.origin;
    nearby_ai = getaiarrayinradius(var_f9a588aae14110af, 200);

    foreach(ai in nearby_ai) {
      if(ai != self && (!isDefined(ai.aicategory) || ai.aicategory == "normal") && !ai.ishaywire) {
        closest_point = pointonsegmentnearesttopoint(last_pos, var_f9a588aae14110af, ai.origin);

        if(distance2dsquared(closest_point, ai.origin) < (ai.radius + 30) * (ai.radius + 30)) {
          if(closest_point[2] < ai.origin[2] + ai.height + 20 && closest_point[2] + 20 > ai.origin[2]) {
            if(utility::issharedfuncdefined(#"shockstick", #"shockstick_canbehaywire") && utility::issharedfuncdefined(#"shockstick", #"shockstick_applyhaywire")) {
              shockdata = function_327197455e717e13(randomfloatrange(var_afabf9652ba8dcec, var_4b675a6a1136897a), self, var_f9a588aae14110af);

              if(ai[[utility::getsharedfunc(#"shockstick", #"shockstick_canbehaywire")]](shockdata, 1)) {
                shockdata thread[[utility::getsharedfunc(#"shockstick", #"shockstick_applyhaywire")]](ai, shockdata.weapon, 0);
              }
            }
          }
        }
      }
    }

    last_pos = projectile.origin;
    wait 0.2;
  }
}

function private function_71ce0bfbff753674() {
  self endon(#"death");

  while(true) {
    self waittill(#"call_lightning_charge", outside);
    thread call_lightning(self.origin, outside);
  }
}

function private player_damage(player, damage, position, radius, var_b3f6335224ca6689) {
  assert(player);
  player dodamage(damage, position, self, undefined, "MOD_ELEMENTAL_ELEC", "<explicitweaponnone>");

  if(var_b3f6335224ca6689 > 0) {
    player playRumbleOnEntity(var_b3f6335224ca6689 >= 0.5 ? "heavy_1s" : "light_1s");
    player earthquakeforplayer(var_b3f6335224ca6689, min(var_b3f6335224ca6689 * 2, 1), position, radius);
  }
}

function private call_lightning(position, outside) {
  self notify(#"hash_7f3c280666d1b1c2");
  self endon(#"hash_7f3c280666d1b1c2");
  level endon(#"game_ended");
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self function_786bb6aa1b76c7ee("is_lightning_charged", 1);
  self.var_53ebbcc6037f133f = gettime();
  nearby_players = getplayersinradius(position, settings.var_f99132d1b6779051, 100, 1);

  foreach(player in nearby_players) {
    if(player.team != self.team && isalive(player)) {
      player_damage(player, settings.var_25138f63d9f8ae72 * (self.var_fe048a2106d8ef00[#"call_lightning"] ?? 1), position, settings.var_f99132d1b6779051, settings.var_38267e28662bde50);
    }
  }

  nearby_ai = getaiarrayinradius(position, settings.var_f99132d1b6779051);

  foreach(ai in nearby_ai) {
    if((!isDefined(ai.aicategory) || ai.aicategory == "normal") && !ai zombie_knockdown::function_19d6107cb6bdff5c()) {
      ai zombie_knockdown::function_6fc167d4a3590991(position);
    }
  }

  if(function_bf2a4eb30c919078()) {
    sphere(position, settings.var_f99132d1b6779051, (1, 0, 0));
    cylinder(position, position + (0, 0, 40), settings.var_f99132d1b6779051, (1, 0, 0), 0, 30);
  }

  utility::function_32b24db3127bff40("call_lightning", outside ? "on_outside" : "on");
  utility::waittill_any("release_lightning", "terminate_lightning_attack");

  if(self) {
    utility::function_32b24db3127bff40("call_lightning", "off");
    self function_786bb6aa1b76c7ee("is_lightning_charged", 0);
  }
}

function private function_6685cb1777a07f89() {
  self endon(#"death");

  while(true) {
    self waittill(#"lightning_slam_impact", position);

    if(!position) {
      position = self.origin + anglesToForward(self.angles) * 50;
    }

    thread lightning_slam_impact(position ?? self.origin);
  }
}

function private lightning_slam_impact(position) {
  level endon(#"game_ended");
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  nearby_players = getplayersinradius(position, settings.var_cd2ede1fb68a3836, 100, 1);

  foreach(player in nearby_players) {
    if(player.team != self.team && isalive(player)) {
      if(self cansee(player) || !navtrace(position, player.origin)) {
        player_damage(player, settings.var_76f8ed9bd9c80621 * (self.var_fe048a2106d8ef00[#"lightning_slam"] ?? 1), position, settings.var_cd2ede1fb68a3836, settings.var_8e18d86c5f30f1dd);
        thread function_75e69341600ea541(player, 1);

        if(settings.var_91f18b8b93127bc2 > 0) {
          var_f33f8b9259fbb7e9 = player.origin - position;
          var_f6203e9c1bc655f9 = self.origin - player.origin;

          if(vectordot(var_f33f8b9259fbb7e9, var_f6203e9c1bc655f9) > 0 || lengthsquared(var_f33f8b9259fbb7e9) < 0.001) {
            var_f33f8b9259fbb7e9 = player.origin - self.origin;
          }

          right_dir = vectorcross(var_f33f8b9259fbb7e9, (0, 0, 1));

          if(lengthsquared(right_dir) > 0.001) {
            var_f33f8b9259fbb7e9 = rotatepointaroundvector(right_dir, var_f33f8b9259fbb7e9, 22);
          }

          player knockback(var_f33f8b9259fbb7e9, settings.var_91f18b8b93127bc2, 1);
        }
      }
    }
  }

  nearby_ai = getaiarrayinradius(position, settings.var_cd2ede1fb68a3836);

  foreach(ai in nearby_ai) {
    if((!isDefined(ai.aicategory) || ai.aicategory == "normal") && !ai zombie_knockdown::function_19d6107cb6bdff5c()) {
      ai zombie_knockdown::function_6fc167d4a3590991(position);
    }
  }

  if(function_bf2a4eb30c919078()) {
    sphere(position, settings.var_cd2ede1fb68a3836, (1, 0, 0));
    cylinder(position, position + (0, 0, 40), settings.var_cd2ede1fb68a3836, (1, 0, 0), 0, 30);
  }

  if(settings.var_911a6ac4e3991681 && !utility::ent_flag("hvt_slam_done")) {
    thread function_cee5114a24292ae9();
  }

  if(settings.var_19960dda5c54aaca) {
    var_de4d9aa5fb7e1787 = spawnscriptable(settings.var_19960dda5c54aaca, position);
    part_name = settings.var_65d42a37d396d250;
    var_de4d9aa5fb7e1787 setscriptablepartstate(part_name, "on");
    wait settings.var_fd9a9269ba754da9;

    if(var_de4d9aa5fb7e1787) {
      var_de4d9aa5fb7e1787 setscriptablepartstate(part_name, "off");
      var_de4d9aa5fb7e1787 freescriptable();
    }
  }
}

function private on_projectile_player_impact(params) {
  if(isalive(self) && params.player) {
    thread function_6d76695372cad1ff(params.player.origin, undefined, issubstr(self.subclass, "_hvt"));
  }
}

function private on_projectile_world_impact(params) {
  if(isalive(self)) {
    contents = trace::create_contents(0, 1, 1, 1, 0, 0, 1);
    ground_pos = utility::drop_to_ground(params.position, 0, -2000, undefined, contents);
    thread function_6d76695372cad1ff(ground_pos ?? params.position);
  }
}

function private function_75e69341600ea541(player, var_6bc6fd1528242e73 = 0) {
  if(!isalive(player) || !isalive(self)) {
    return;
  }

  player endon(#"death_or_disconnect");
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  player utility::function_32b24db3127bff40("marked_by_lightning", "on");

  if(var_6bc6fd1528242e73 && settings.var_6c9117b1b8479b1d > 0) {
    num_ticks = settings.var_6c9117b1b8479b1d;
    var_b3f9a15996bb1d7d = settings.var_5b42981c7235059e;
    var_2cb9fba4482b9d09 = settings.var_eb9d4d0c06443a2e * (self.var_fe048a2106d8ef00[#"hash_51ca83be415976f5"] ?? 1);

    for(i = 0; i < num_ticks; i++) {
      if(isalive(player) && isalive(self)) {
        wait var_b3f9a15996bb1d7d;
        player player_damage(player, var_2cb9fba4482b9d09, player.origin);
        continue;
      }

      break;
    }
  } else {
    wait randomfloatrange(settings.var_e49eb006f54de66c, settings.var_2cdce511932e962a);
  }

  if(player) {
    player utility::function_32b24db3127bff40("marked_by_lightning", "off");
  }
}

function private function_6d76695372cad1ff(position, var_a1bb1460e610326e, var_7b5d75d06e4ebeaf) {
  level endon(#"game_ended");
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  if(isalive(self) && settings.var_7a2273bd506d71cd) {
    var_c41eef4c6fa4e8d2 = spawnscriptable(settings.var_7a2273bd506d71cd, position);
    part_name = settings.var_1f0e1f54fb3f34d7;
    var_c41eef4c6fa4e8d2 setscriptablepartstate(part_name, "strike");
    nearby_players = getplayersinradius(position, settings.var_179cdc5b5adfb847, 100, 1);

    foreach(player in nearby_players) {
      if(player.team != self.team && isalive(player)) {
        trace_passed = position == player.origin || !navtrace(position, player.origin);

        if(!trace_passed) {
          var_93f650f2a3c33413 = player utility::function_f02ebab438642e16();
          height = var_93f650f2a3c33413[2] - player.origin[2];
          var_cb4d865cc6ed9998 = position + (0, 0, height);
          trace_passed = trace::ray_trace_passed(var_cb4d865cc6ed9998, var_93f650f2a3c33413, undefined, trace::create_default_contents(1));
        }

        if(trace_passed) {
          player player_damage(player, settings.var_fa756ea9dc7b2a94 * (self.var_fe048a2106d8ef00[#"hash_87b6f59053ecba8"] ?? 1), position, settings.var_179cdc5b5adfb847, settings.var_c67d159cf08313b6);
          thread function_75e69341600ea541(player, var_7b5d75d06e4ebeaf);
        }
      }
    }

    nearby_ai = getaiarrayinradius(position, settings.var_179cdc5b5adfb847);

    foreach(ai in nearby_ai) {
      if(ai != var_a1bb1460e610326e && (!isDefined(ai.aicategory) || ai.aicategory == "normal") && !ai zombie_knockdown::function_19d6107cb6bdff5c()) {
        ai zombie_knockdown::function_6fc167d4a3590991(position);
      }
    }

    if(function_bf2a4eb30c919078()) {
      sphere(position, settings.var_179cdc5b5adfb847, (1, 0, 0));
      cylinder(position, position + (0, 0, 40), settings.var_179cdc5b5adfb847, (1, 0, 0), 0, 30);
    }

    wait settings.var_c16aa66d799b8580;

    if(var_c41eef4c6fa4e8d2) {
      var_c41eef4c6fa4e8d2 setscriptablepartstate(part_name, "off");
      var_c41eef4c6fa4e8d2 freescriptable();
    }
  }
}

function private function_327197455e717e13(shockduration, owner, pos, var_ea427b4d16e34605) {
  shockdata = spawnStruct();

  if(utility::issharedfuncdefined(#"equipment", #"getequipmenttableinfo")) {
    shockdata.tableinfo = [[utility::getsharedfunc(#"equipment", #"getequipmenttableinfo")]]("equip_shockstick");
  }

  shockdata.owner = owner;
  shockdata.team = var_ea427b4d16e34605 ? isDefined(self.var_bd22ba6c600a23a3) ? self.var_bd22ba6c600a23a3.team : self.team : undefined;
  shockdata.origin = pos;
  shockdata.weapon = makeweapon("none");
  shockdata.tableinfo.var_f3447a3874df563f = 0;
  shockdata.tableinfo.var_9891ed88bcd38fd2 = 1;
  shockdata.tableinfo.var_c6920ebeb7833310 = 1;
  shockdata.tableinfo.var_cd1e9f6afbf90d3a = 1;
  shockdata.tableinfo.bundle.var_f232776b54e76cfa = 0.3;
  shockdata.tableinfo.bundle.var_860545b754d7ecc0 = shockduration;
  shockdata.tableinfo.bundle.var_c8bb02c8c8cd0442 = shockduration + 0.25;
  shockdata.tableinfo.bundle.shockstick_tickinterval = 0.2;
  return shockdata;
}

function private function_cee5114a24292ae9() {
  level endon(#"game_ended");
  self endon(#"death");
  var_79519cd0babe272b = self.enemy;
  self clearpath();
  self setbtgoalstationary(0);
  self function_786bb6aa1b76c7ee("in_spawn_reveal", 1);
  val::set("hvt_slam", "damage", 0);
  utility::function_7c10ea82c1e305b8("reveal_out", "reveal_out_hvt_hide");
  namespace_9d8e359c3b1041e5::function_a0ae7f4d57eeafce(3, ["normal"]);
  wait 0.4;

  if(!isalive(self)) {
    return;
  }

  self hide();
  var_733411f32b8541b6 = self.angles[1] + 180;
  var_b65e3f5795a7d236 = var_733411f32b8541b6 - 90;
  max_yaw = var_733411f32b8541b6 + 90;
  spawn_points = getrandomnavpoints(self.origin, 100, 3, self, 0, 0, var_b65e3f5795a7d236, max_yaw);
  spawn_angles = self.angles;
  var_a62190792483a718 = function_b3988325430ce242("zombie_base");
  var_d0905d62662e6f10 = [];

  if(isDefined(spawn_points)) {
    for(i = 0; i < spawn_points.size; i++) {
      zombie = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(var_a62190792483a718, spawn_points[i], spawn_angles, self.team);

      if(zombie) {
        var_d0905d62662e6f10[var_d0905d62662e6f10.size] = zombie;
      }
    }
  }

  if(var_d0905d62662e6f10.size <= 0) {
    level thread function_b8efd95fe06996c7(self);
    return;
  }

  target = var_79519cd0babe272b ?? self.enemy;
  var_79315cc1692e13b = randomint(var_d0905d62662e6f10.size);
  var_f149e7c8643c6e0f = var_d0905d62662e6f10[var_79315cc1692e13b];
  var_f149e7c8643c6e0f.nocorpse = 1;
  thread function_87ddfb33cdfd3127(var_f149e7c8643c6e0f, var_d0905d62662e6f10, target);

  foreach(zombie in var_d0905d62662e6f10) {
    zombie thread function_b57cdd8802d0bc8d(self, target);
  }
}

function private function_87ddfb33cdfd3127(var_f149e7c8643c6e0f, var_d0905d62662e6f10, var_79519cd0babe272b) {
  while(isalive(self) && isalive(var_f149e7c8643c6e0f)) {
    if(isalive(var_f149e7c8643c6e0f.enemy)) {
      dist_sq = distancesquared(var_f149e7c8643c6e0f.origin, var_f149e7c8643c6e0f.enemy.origin);

      if(dist_sq <= 4096) {
        thread function_6d76695372cad1ff(var_f149e7c8643c6e0f.origin, var_f149e7c8643c6e0f);

        if(var_f149e7c8643c6e0f.magic_bullet_shield || var_f149e7c8643c6e0f.damageshield) {
          var_f149e7c8643c6e0f utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
        }

        var_f149e7c8643c6e0f kill();
        break;
      }
    }

    self forceteleport(var_f149e7c8643c6e0f.origin, var_f149e7c8643c6e0f.angles);
    waitframe();
  }

  level function_b8efd95fe06996c7(self, var_d0905d62662e6f10);
}

function private function_b8efd95fe06996c7(var_6733fcd03138d832, var_d0905d62662e6f10) {
  level endon(#"game_ended");

  if(isalive(var_6733fcd03138d832)) {
    var_6733fcd03138d832 show();
    var_6733fcd03138d832 utility::function_7c10ea82c1e305b8("spawn_reveal", "spawn_reveal_traverse_teleport");
  }

  if(var_d0905d62662e6f10) {
    foreach(zombie in var_d0905d62662e6f10) {
      if(isalive(zombie)) {
        if(zombie.magic_bullet_shield || zombie.damageshield) {
          zombie utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
        }

        zombie kill();
      }
    }
  }

  wait 0.5;

  if(isalive(var_6733fcd03138d832)) {
    var_6733fcd03138d832 utility::function_32b24db3127bff40("spawn_reveal", "off");
    var_6733fcd03138d832 function_f2df0257c63f229("in_spawn_reveal");
    var_6733fcd03138d832 val::reset_all("hvt_slam");
    var_6733fcd03138d832 utility::ent_flag_set("hvt_slam_done");
  }
}

function private function_b57cdd8802d0bc8d(Orion, target) {
  self endon(#"death");
  utility::ent_flag_wait("ai_init_complete");
  self.no_powerups = 1;
  self.ignore_enemy_count = Orion.ignore_enemy_count;
  self.var_825b17c932865df = Orion.var_825b17c932865df;
  self.var_772c1d46c61305f8 = 1;
  self.var_15598d8e493afe88 = 1;
  self.kiastring = #"zombie_kia_mission_kill";

  if(!self.nocorpse) {
    self.forceannihilate = 1;
  }

  val::set("hvt_slam_zombie", "ignore_cleanup", 1);

  if(isDefined(level.var_3e1f2c9181cb3691)) {
    round_number = [[level.var_3e1f2c9181cb3691]]();
    zombie_utils::function_b9f07a39b299f9d6(round_number);
  }

  self.maxhealth = int(self.maxhealth * 0.5);
  self.health = self.maxhealth;
  zombie_utils::function_a8ce00e0448cb6f0("run", "hvt_slam", 100);

  if(isalive(target)) {
    zombie_utils::function_943c4490a2b966c8(target, "hvt_slam", 100);
  }

  utility::function_32b24db3127bff40("base", "orion_eyes");
}

function function_ad90a8bbeb019e59() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x39>", "<dev string:x4e>", &function_35af4469c58b656f);
  devgui::function_77df7fe7dd273e10();
}

function private function_bf2a4eb30c919078() {
  return getdvarint(@ "hash_76fd16a62b33b82", 0) > 0;
}

function private function_35af4469c58b656f() {
  devgui::function_3f8a26ec96988e80("<dev string:x63>", @ "hash_76fd16a62b33b82");
}

# /