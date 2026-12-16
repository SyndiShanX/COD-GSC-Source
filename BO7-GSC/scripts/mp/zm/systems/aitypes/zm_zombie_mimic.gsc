/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\aitypes\zm_zombie_mimic.gsc
*************************************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\ai\aitypes\zombie_mimic\zombie_mimic_prop_spawn.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7ebf3468c1644f46;
#using scripts\common\ai\aitypes\zombie_mimic\zombie_mimic;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace namespace_38521105d13003c8;

function precache(classname, aitypescriptbundle) {
  if(isDefined(level.var_747bbf448c211f92)) {
    return;
  }

  level.var_747bbf448c211f92 = 1;
  level thread namespace_a3764ff99ce0cd56::function_de819190b982b94e();
  level.var_29b254229e44041c = "mimicproplist:cer_mimic_prop_list_default";
  namespace_a3764ff99ce0cd56::function_e38030e0f56f312b(1, &namespace_a3764ff99ce0cd56::function_931cd02a834f49f7, &function_e96c30608d3170c9);

  if(!isDefined(level.var_35b49e9ab3037480)) {
    aitypes = agent_utils::function_a1bcd6f672257d86("zombie_mimic");
    level.var_35b49e9ab3037480 = utility::array_random(aitypes);
  }

  level callback::add("mimic_spawned", &function_59699288d27a589c);
  level callback::add("on_entity_hidden_in_prop", &function_99abf792b8a9194);
  zm_cleanup_manager::function_f4275f0bbf17cbf6("zombie_mimic", &function_ff4b5269695b08c2);
  zm_cleanup_manager::function_f4275f0bbf17cbf6("zombie_mimic_maraud", &function_ff4b5269695b08c2);
  zm_cleanup_manager::function_f4275f0bbf17cbf6("zombie_mimic_emp", &function_ff4b5269695b08c2);
  level.var_8939c433088c0f10 = &function_6f957c883e70736a;
  level.var_d2b3b21e766f477e = &function_63571152a4525c0f;
}

function function_59699288d27a589c(params) {
  self.ignore_enemy_count = 1;

  if(self.grenadeweapon.basename != "none") {
    weapon::registerkillstreakweaponmap(self.subclass, self.grenadeweapon.basename);
  }

  if(level.var_c7c8ff1d46d97ab8 && isDefined(self.spawn_loc) && utility::percent_chance(100)) {
    self.var_e1994f7442414a09 = 1;
  }
}

function function_e96c30608d3170c9(var_59c5d992491bc5c4) {
  if(self.var_b17113b985277e83) {
    return false;
  }

  if(!isDefined(var_59c5d992491bc5c4.zone)) {
    var_59c5d992491bc5c4.zone = zone_manager::function_90e5c3e2272b0130(var_59c5d992491bc5c4.origin);
  }

  if(!isDefined(var_59c5d992491bc5c4.zone) || !var_59c5d992491bc5c4.zone.is_active) {
    return false;
  }

  if(var_59c5d992491bc5c4.interact ishintinoperable() || !var_59c5d992491bc5c4.interact function_45c212dce7227aa7() || !var_59c5d992491bc5c4.interact isusable()) {
    return false;
  }

  if(var_59c5d992491bc5c4.interact isscriptable() && var_59c5d992491bc5c4.interact getscriptablehaspart("base") && var_59c5d992491bc5c4.interact getscriptablepartstate("base") == "power_off") {
    return false;
  }

  return true;
}

function function_6f957c883e70736a(origin, num_points) {
  player = utility::array_random(level.players);

  if(!isDefined(player)) {
    return [];
  }

  zone = player zone_manager::get_current_zone(1, 1);

  if(!isDefined(zone) && isDefined(origin)) {
    zone = zone_manager::function_90e5c3e2272b0130(origin);
  } else if(!isDefined(zone)) {
    active_zones = zone_manager::function_837775e52b9d5825();
    zone = active_zones[randomint(active_zones.size)];
  }

  spawn_points = [];

  if(isDefined(zone) && zone.nodes.size) {
    node = utility::array_random(zone.nodes);
    spawn_points = getrandomnavpoints(node.origin, 1000, num_points * 2);
    spawn_points = function_ec6dc363b1dae78(spawn_points, zone, num_points);
  }

  if(!spawn_points.size) {
    if(isDefined(zone) && !isDefined(origin)) {
      origin = zone.nodes[randomint(zone.nodes.size)].origin;
    }

    if(isDefined(origin)) {
      spawn_points = utility::function_4cf0c9c46de1da7d(origin, num_points * 2, 50, 1000, 0);
      spawn_points = function_ec6dc363b1dae78(spawn_points, zone, num_points);
    }
  }

  return spawn_points;
}

function function_ec6dc363b1dae78(points, zone, num) {
  var_24c2a895b0181308 = [];

  if(isDefined(zone)) {
    var_24c2a895b0181308 = utility::getStructArray(zone.zone_name + "_no_mimic_prop_node", "targetname");
  }

  var_32ddd74997c5712 = [];

  foreach(point in points) {
    if(isvector(point)) {
      var_5e7e0d506f2f29c5 = spawnStruct();
      var_5e7e0d506f2f29c5.origin = point;
      point = var_5e7e0d506f2f29c5;
    }

    if(utility::get_array_of_closest(point.origin, level.var_bdaf1d69422ab15b, undefined, undefined, 32).size > 0) {
      continue;
    }

    if(var_24c2a895b0181308.size > 0) {
      var_e9c7ab9f0c57df95 = 1;

      foreach(var_d4941902f0043103 in var_24c2a895b0181308) {
        if(abs(point.origin[2] - var_d4941902f0043103.origin[2]) < var_d4941902f0043103.halfheight && distance2d(var_d4941902f0043103.origin, point.origin) < var_d4941902f0043103.radius) {
          var_e9c7ab9f0c57df95 = 0;
          break;
        }
      }

      if(!var_e9c7ab9f0c57df95) {
        continue;
      }
    }

    var_32ddd74997c5712[var_32ddd74997c5712.size] = point;

    if(var_32ddd74997c5712.size >= num) {
      break;
    }
  }

  return var_32ddd74997c5712;
}

function function_99abf792b8a9194(params) {
  prop = params.prop;

  if(!isDefined(prop)) {
    return;
  }

  prop endon(#"death");
  self endon(#"death");

  if(!isDefined(prop.zone)) {
    prop.zone = zone_manager::function_90e5c3e2272b0130(prop.origin + (0, 0, 15));
  }

  if(isDefined(prop.zone)) {
    prop.var_39ce2fee55797172 = 1;

    while(!prop.zone.is_active) {
      wait 0.5;
    }

    prop.var_39ce2fee55797172 = undefined;
  }
}

function private function_ff4b5269695b08c2(var_5cb4f8bc8ebba77, var_46159e2772b2df4) {
  if(!level.var_c7c8ff1d46d97ab8 || !zombie_mimic::function_fd0636371f71d2e6()) {
    zm_cleanup_manager::function_e7f55a272f7de788(var_46159e2772b2df4, istrue(level.var_997e716c3f61f90));
  }

  return true;
}

function private function_63571152a4525c0f() {
  var_2e44b313ee5ad2d3 = zone_manager::get_current_zone();

  if(isDefined(var_2e44b313ee5ad2d3)) {
    var_bed120ec82983553 = undefined;

    foreach(var_f1d3ca407df86e3b, var_1c5646f3c5cecb1 in var_2e44b313ee5ad2d3.var_c96b1c3cfbbd6aac) {
      var_81e11197aaa4a631 = zone_manager::function_14488b22d0abde53(var_f1d3ca407df86e3b);

      if(!var_81e11197aaa4a631.is_enabled || !var_1c5646f3c5cecb1.var_3f0f2395ff496746) {
        continue;
      }

      if(self.var_b63bc1a2a918ba4b == var_81e11197aaa4a631.zone_name) {
        continue;
      }

      var_bed120ec82983553 = var_81e11197aaa4a631;

      if(var_81e11197aaa4a631.occupants.size == 0) {
        break;
      }
    }

    if(isDefined(var_bed120ec82983553)) {
      self.var_b63bc1a2a918ba4b = var_2e44b313ee5ad2d3.zone_name;
      return getrandomnavpoint(var_bed120ec82983553.origin, 128);
    }
  }

  all_zones = zone_manager::function_837775e52b9d5825();

  foreach(zone in all_zones) {
    if(zone.occupants.size == 0) {
      return getrandomnavpoint(zone.origin, 128);
    }
  }
}