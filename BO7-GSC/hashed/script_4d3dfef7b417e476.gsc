/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4d3dfef7b417e476.gsc
**********************************************/

#using scripts\common\ai\aitypes\zombie_callisto\zombie_callisto_wound.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_5dc2c78e95ce5a77;
#using scripts\common\callbacks;
#using scripts\common\shellshock_utility;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_c03bf35905186301;

function function_f3e294e7b0c8a1b4() {
  callback::get_template(self.animsetname) callback::add("on_in_vehicle_mode_changed", &function_94abad4e4ce0ddd8);
}

function function_a68d8a3fe9797ed2() {
  function_13845d2df2ccf948();
  thread function_fd3137880ce9e5d3();
}

function private function_94abad4e4ce0ddd8(params) {
  function_13845d2df2ccf948();
}

function private function_13845d2df2ccf948() {
  featurearray = [];
  featurearray["vehicle_mode"] = istrue(self getaiblackboarddynamic("in_vehicle_attack_mode"));
  alias = self function_805ca5e408d630c0(self.animsetname, "charge_loop", featurearray, 0);

  if(isDefined(alias)) {
    self function_695b8e1b655c2796("charge_loop", alias);
  }
}

function private function_fd3137880ce9e5d3() {
  self endon(#"death");

  while(true) {
    msg = utility::waittill_any_return("start_charge_loop", "stop_charge_loop", "stop_charge");

    switch (msg) {
      case #"hash_e81ec9320281e1e7":
        start_charge_loop();
        break;
      case #"hash_d64e26569fa15bf1":
        stop_charge_loop();
        break;
      case #"hash_a8ea32669c6be46e":
        stop_charge();
        break;
    }
  }
}

function private start_charge_loop() {
  self.var_290f146632fdae68 = "gravity";
  self function_786bb6aa1b76c7ee("in_charge_loop", 1);
  thread function_c708f9d4c9a22254();
  thread function_14182bbdc0c97554();
  thread function_ecf055c7d55f40ae();
}

function private stop_charge_loop() {
  self notify(#"hash_909ecfc9d5a3c5d2");
  self.var_290f146632fdae68 = undefined;
  self notify(#"hash_22ebe3875c9d5d5b");
  self function_786bb6aa1b76c7ee("in_charge_loop", 0);
  self clearpath();
  self clearbtgoal(0);
  self setbtgoalstationary(0);
  self forceupdategoalpos();
}

function private stop_charge() {
  namespace_7bf9c7d90634c36f::stop_charge();
  self function_f2df0257c63f229("charge_hit_result");
}

function private function_c708f9d4c9a22254() {
  self endon(#"death");
  utility::function_32b24db3127bff40("charge_audio", "charge_audio_start");
  utility::function_32b24db3127bff40("charge_vfx", "charge_vfx_on");
  self waittill(#"hash_909ecfc9d5a3c5d2");
  utility::function_32b24db3127bff40("charge_audio", "charge_audio_stop");
  utility::function_32b24db3127bff40("charge_vfx", "charge_vfx_off");
}

function private function_ecf055c7d55f40ae() {
  self endon(#"death");
  self endon(#"hash_909ecfc9d5a3c5d2");

  while(true) {
    if(!isalive(self.var_d9fe9a0680f2a786)) {
      break;
    }

    var_3162bc5e0b3781cb = self.origin;
    wait 0.2;

    if(!isDefined(self.var_5f1aab4cdd94944c)) {
      break;
    }

    var_3f7d70e15c58bc23 = self.origin - var_3162bc5e0b3781cb;
    var_dbd53b984d119bfe = length2d(var_3f7d70e15c58bc23) / 0.2;

    if(var_dbd53b984d119bfe <= 7.5) {
      break;
    }

    var_4a479273d1280ba0 = self.origin - self.var_5f1aab4cdd94944c;
    var_1993d1a96c23530c = vectorNormalize(var_4a479273d1280ba0);
    var_2bcff36921b4d94c = vectordot(var_4a479273d1280ba0, var_1993d1a96c23530c);

    if(var_2bcff36921b4d94c < 100) {
      continue;
    }

    if(vectordot(var_1993d1a96c23530c, var_3f7d70e15c58bc23) < 0) {
      break;
    }

    if(isalive(self.var_d9fe9a0680f2a786)) {
      var_4c6b5564f4bf8f0e = var_2bcff36921b4d94c - vectordot(self.var_d9fe9a0680f2a786.origin - self.var_5f1aab4cdd94944c, var_1993d1a96c23530c);

      if(var_4c6b5564f4bf8f0e > self.var_8d3ea37f47898ea) {
        break;
      }
    }
  }

  namespace_7bf9c7d90634c36f::stop_charge();
}

function private function_981ed5bd71913a88(start_pos, distscale = 0.2, overridedistance) {
  if(overridedistance) {
    var_27514c40bc24c3a9 = start_pos + vectorNormalize(self.velocity) * overridedistance;
  } else {
    var_27514c40bc24c3a9 = start_pos + self.velocity * distscale;
  }

  return var_27514c40bc24c3a9;
}

function private function_a6fa419898ee6a5(flag, time) {
  self endon(#"death");
  utility::ent_flag_set(flag);
  self endon(flag);
  utility::ent_flag_clear_delayed(flag, time);
}

function private function_78ec4e714b52abc5(start_pos) {
  hit_vehicle = 0;
  end_pos = function_981ed5bd71913a88(start_pos, 1, 200);
  var_6048c5dc339de8d9 = vehicle_getarrayinradius(end_pos, 256, self.height);

  if(var_6048c5dc339de8d9.size > 0) {
    half_size = self getboundshalfsize();
    var_41e43e0c9ea8e15f = start_pos;
    var_6272ef81fed99bca = end_pos;
    var_b780695a1a999733 = half_size[2] * 0.4;
    right = anglestoright(self.angles);
    left = right * -1;
    hit_vehicle = function_4aebe7caba1b646d(var_41e43e0c9ea8e15f + right * var_b780695a1a999733, var_6272ef81fed99bca + right * var_b780695a1a999733);

    if(!hit_vehicle) {
      hit_vehicle = function_4aebe7caba1b646d(var_41e43e0c9ea8e15f + left * var_b780695a1a999733, var_6272ef81fed99bca + left * var_b780695a1a999733);
    }

    if(getdvarint(@ "hash_c87d626c9fd11123")) {
      debug_color = (0, 0, 1);
      cylinder(end_pos, end_pos + (0, 0, self.height), 256, debug_color, 1);
      print3d(end_pos, "<dev string:x24>" + var_6048c5dc339de8d9.size, debug_color);
    }
  }

  return hit_vehicle;
}

function private function_4aebe7caba1b646d(start, end, half_size) {
  var_8ef0a0e4b68d6d25 = trace::create_vehicle_contents();
  var_af49d80d8a28c084 = trace::ray_trace(start, end, self, var_8ef0a0e4b68d6d25);
  var_1ef51482890011ea = isDefined(var_af49d80d8a28c084) && isDefined(var_af49d80d8a28c084["entity"]) && var_af49d80d8a28c084["fraction"] < 1;

  if(var_1ef51482890011ea) {
    vehicle = var_af49d80d8a28c084["entity"];

    if(vehicle vehicle::is_vehicle() && isalive(vehicle) && vehicle.team != self.team) {
      if(!vehicle utility::ent_flag("callisto_charge_hit")) {
        vehicle thread function_a6fa419898ee6a5("callisto_charge_hit", 2);
        vehicle_damage = self.var_b234910aee44c0ed;

        if(isDefined(self.var_fe048a2106d8ef00[#"hash_718f77e8c1bd7049"])) {
          vehicle_damage *= self.var_fe048a2106d8ef00[#"hash_718f77e8c1bd7049"];
        }

        vehicle dodamage(vehicle_damage, self.origin, self, self, "MOD_MELEE");
        center = self getcentroid() + anglesToForward(self.angles) * 100;
        ai_array = getaiarrayinradius(center, 70);

        foreach(ai in ai_array) {
          ai notify(#"hash_a0c8fe3d0fbe8d85");
        }

        namespace_21febee0fcc93708::function_afb37cb1e8cf8ab8(center, vehicle);
      }

      return true;
    }
  }

  return false;
}

function private function_d28490011cd9f580(player, damage) {
  if(getdvarint(@ "hash_d8f381613441add0")) {
    damage = 999;
  }

  namespace_21febee0fcc93708::function_86914c233a243532(player);

  if(isDefined(self.var_fe048a2106d8ef00[#"hash_cac73cce7b9da22a"])) {
    damage *= self.var_fe048a2106d8ef00[#"hash_cac73cce7b9da22a"];
  }

  player dodamage(damage, self.origin, self, self, "MOD_IMPACT");
}

function private function_f4f1743998e5f1b6(damage_point, damage_radius, rumble_radius) {
  var_b171067dd5489f35 = 0;
  var_dfe461eeea9505b2 = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(damage_point, max(damage_radius, rumble_radius));

  if(var_dfe461eeea9505b2.size > 0) {
    foreach(player in var_dfe461eeea9505b2) {
      if(!isalive(player) || player.team == self.team) {
        continue;
      }

      if(player vehicle::is_in_vehicle()) {
        continue;
      }

      var_955a679f57c867b3 = distance(player.origin, damage_point);

      if(var_955a679f57c867b3 <= damage_radius) {
        var_82f0fb6dc1c89261 = player getcentroid();
        var_d7cf6f7ed31e5f4 = trace::ray_trace_passed(damage_point + (0, 0, self.height * 0.5), var_82f0fb6dc1c89261, [self, player]);

        if(var_d7cf6f7ed31e5f4) {
          if(!player utility::ent_flag("callisto_charge_hit")) {
            player thread function_a6fa419898ee6a5("callisto_charge_hit", 2);
            player utility::knockback_flat(player.origin - self.origin, 1200);
            player earthquakeforplayer(0.75, 0.75, damage_point, max(damage_radius, 300));
            player playRumbleOnEntity("heavy_1s");
            player thread shellshock_utility::bloodmeleeeffect();
            player shellshock_utility::_shellshock(%"zm_ai_callisto_stun_shock", #"stun", 2);
            player playSound(#"hash_75baefd1c5df2e82");
            player callback::callback(#"hash_a607d625d8520ea3");
            function_d28490011cd9f580(player, self.var_bd3d3ade9537726);
          }

          var_b171067dd5489f35 = 1;
          continue;
        }
      }

      if(var_955a679f57c867b3 <= rumble_radius && !player utility::ent_flag("callisto_charge_rumble")) {
        player thread function_a6fa419898ee6a5("callisto_charge_rumble", 2);
        player playRumbleOnEntity("light_1s");
        player earthquakeforplayer(0.4, 0.8, damage_point, max(rumble_radius, 300));
      }
    }
  }

  return var_b171067dd5489f35;
}

function private function_ba84752d9c066d02(damage_point, damage_radius, var_73ab0f5e7a91fe45) {
  var_2a3bf5d3583d847b = 0;
  var_54c59b5c9f12e05c = var_73ab0f5e7a91fe45 * var_73ab0f5e7a91fe45;
  var_cd1222864a31c491 = damage_radius * damage_radius;
  var_e280c8791d19bd6 = getaiarrayinradius(damage_point, max(damage_radius, var_73ab0f5e7a91fe45));

  if(isalive(self.enemy)) {
    if(issentient(self.enemy) && !isai(self.enemy)) {
      disttoenemy = distance(damage_point, self.enemy.origin);

      if(disttoenemy <= damage_radius) {
        var_e280c8791d19bd6[var_e280c8791d19bd6.size] = self.enemy;
      }
    }
  }

  if(var_e280c8791d19bd6.size > 0) {
    foreach(agent in var_e280c8791d19bd6) {
      if(!isalive(agent) || agent == self) {
        continue;
      }

      var_9c09404ed9f4c3ec = distancesquared(agent.origin, damage_point);

      if(var_9c09404ed9f4c3ec <= var_54c59b5c9f12e05c) {
        if(agent.type == "zombie") {
          if(!agent zombie_knockdown::function_19d6107cb6bdff5c()) {
            agent zombie_knockdown::function_6fc167d4a3590991(damage_point);
          }
        }
      }

      if(var_9c09404ed9f4c3ec <= var_cd1222864a31c491) {
        if(agent.aicategory == "elite" || agent.aicategory == "hvt") {
          agent zombie_stun::stun_ai(self.var_6f4ac70819d6c334);
          var_2a3bf5d3583d847b = 1;
        }

        if(agent.team != self.team && !agent utility::ent_flag("callisto_charge_hit")) {
          agent thread function_a6fa419898ee6a5("callisto_charge_hit", 2);
          var_2312aa2edb757e61 = self.var_bd3d3ade9537726;

          if(isDefined(self.var_fe048a2106d8ef00[#"hash_cac73cce7b9da22a"])) {
            var_2312aa2edb757e61 *= self.var_fe048a2106d8ef00[#"hash_cac73cce7b9da22a"];
          }

          agent dodamage(var_2312aa2edb757e61, damage_point);
        }
      }
    }
  }

  return var_2a3bf5d3583d847b;
}

function private function_14182bbdc0c97554() {
  self endon(#"death");
  self endon(#"hash_909ecfc9d5a3c5d2");

  while(true) {
    start_pos = self getcentroid();
    damage_point = function_981ed5bd71913a88(start_pos, 0.25);
    damage_radius = self.var_85b1f67a238d585;
    rumble_radius = self.var_ad41def0c5c03519;
    var_73ab0f5e7a91fe45 = self.var_52693a700154ae1a;
    hit_vehicle = function_78ec4e714b52abc5(start_pos);
    var_b171067dd5489f35 = function_f4f1743998e5f1b6(damage_point, damage_radius, rumble_radius);
    var_2a3bf5d3583d847b = function_ba84752d9c066d02(damage_point, damage_radius, var_73ab0f5e7a91fe45);
    var_ae194f870f400d1d = function_5b7100f80f253152(start_pos);

    if(var_2a3bf5d3583d847b) {
      self function_786bb6aa1b76c7ee("charge_hit_result", "hit_stun");
      function_b81a96f84a943e72();
      break;
    } else if(var_b171067dd5489f35) {
      self function_786bb6aa1b76c7ee("charge_hit_result", "hit");
      thread function_f9a6d43ca30d145a();
      break;
    } else if(hit_vehicle) {
      self function_786bb6aa1b76c7ee("charge_hit_result", "hit_vehicle");
      break;
    } else if(var_ae194f870f400d1d) {
      namespace_7bf9c7d90634c36f::stop_charge();
    }

    waitframe();
  }
}

function private function_b81a96f84a943e72() {
  var_899f13d46cd7e7c8 = 700;
  earthquake(0.5, 0.4, self.origin, var_899f13d46cd7e7c8);
  nearby_players = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(self.origin, var_899f13d46cd7e7c8);

  foreach(player in nearby_players) {
    player playRumbleOnEntity("artillery_rumble_heavy");
  }

  utility::delaythreadendon(0.1, "death", &utility::function_32b24db3127bff40, "charge_stun", "charge_stun");
}

function private function_f9a6d43ca30d145a() {
  self endon(#"death");
  self endon(#"stop_charge");
  self endon(#"charge_end");

  while(true) {
    start_pos = self getcentroid();
    var_ae194f870f400d1d = function_5b7100f80f253152(start_pos, 400);

    if(var_ae194f870f400d1d) {
      namespace_7bf9c7d90634c36f::stop_charge();
      break;
    }

    waitframe();
  }
}

function private function_5b7100f80f253152(start_pos, var_cdae13db3c4857b3) {
  var_ae194f870f400d1d = 0;
  var_70f83d0893b6973a = function_981ed5bd71913a88(start_pos, 0.55, var_cdae13db3c4857b3);
  var_5e1f2ab57fe77082 = utility::drop_to_ground(var_70f83d0893b6973a, 200, -200);
  move_direction = vectorNormalize(self.velocity);
  var_ca95aba406b0b283 = var_5e1f2ab57fe77082;
  var_b7ed01cdc20ed8cf = navtrace(self.origin, var_ca95aba406b0b283, self, 1);
  var_6c4d6ea47e0342f7 = var_b7ed01cdc20ed8cf["fraction"] < 1 && isDefined(var_b7ed01cdc20ed8cf["normal"]);

  if(var_6c4d6ea47e0342f7) {
    var_547b2f05f1c71840 = utility::ent_flag("callisto_charge_disable_ledge_drop");

    if(!var_547b2f05f1c71840 && isDefined(var_b7ed01cdc20ed8cf["area_usage_flags"])) {
      if(var_b7ed01cdc20ed8cf["area_usage_flags"] & 262144) {
        var_547b2f05f1c71840 = 1;
      }
    }

    if(!var_547b2f05f1c71840 && self.var_290f146632fdae68 == "gravity") {
      self animmode("gravity_off_nav");
      self.var_290f146632fdae68 = "gravity_off_nav";
    }

    hit_dot = vectordot(move_direction, var_b7ed01cdc20ed8cf["normal"]);
    var_9157e69c6a02fddd = hit_dot < -0.5;

    if(var_9157e69c6a02fddd) {
      var_6764373eb6188722 = start_pos;
      var_4ba5a2df5e9279c7 = var_70f83d0893b6973a;
      contents = ["physicscontents_itemclip", "physicscontents_water", "physicscontents_aiclip", "physicscontents_glass"];
      solid_ai_contents = physics_createcontents(contents);
      var_c88bdac480b0ab30 = trace::ray_trace(var_6764373eb6188722, var_4ba5a2df5e9279c7, self, solid_ai_contents);
      var_366edd6e2b5b1c8e = var_c88bdac480b0ab30["hittype"] == "hittype_world" && var_c88bdac480b0ab30["fraction"] < 1;

      if(getdvarint(@ "hash_c87d626c9fd11123")) {
        line(var_6764373eb6188722, var_4ba5a2df5e9279c7, (1, 0, 0), 1, 0, 30);
      }

      if(var_366edd6e2b5b1c8e) {
        var_ae194f870f400d1d = 1;
      }
    }
  } else if(self.var_290f146632fdae68 == "gravity_off_nav") {
    var_5c613caa0759e95d = self isonground() && ispointonnavmesh(self.origin, self, 1);

    if(var_5c613caa0759e95d || utility::ent_flag("callisto_charge_disable_ledge_drop")) {
      self animmode("gravity");
      self.var_290f146632fdae68 = "gravity";
    }
  }

  if(getdvarint(@ "hash_c87d626c9fd11123")) {
    debug_color = var_6c4d6ea47e0342f7 ? var_9157e69c6a02fddd ? (1, 0, 0) : (1, 1, 0) : (0, 1, 0);
    utility::draw_arrow(var_5e1f2ab57fe77082, var_ca95aba406b0b283, debug_color, 1, 0);
  }

  return var_ae194f870f400d1d;
}