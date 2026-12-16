/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_18a87900fcfe1bc.gsc
*********************************************/

#using script_142c4b49b738e3d8;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\zombie_amalgam\zombie_amalgam_parts.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_traverse.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\metabone;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_93f06825aa3be410;

function function_813e8d5ae56f2a4b(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("player_grabbed_by_amalgam_fx", settings.var_c1e92924d2bff919);
    utility::add_fx("player_short_grabbed_by_amalgam_fx", settings.var_461d24676ef49ce1);
    utility::add_fx("player_grab_bite_amalgam_fx", settings.var_3b867a987c3e4097);
  }

  function_8798e4e1474748ff();
}

function function_acf2298db14eb020() {
  asm::function_7256f5ba459c840b("grab_in");
}

function function_41ea93b128c2a36a(asmname, statename, tostatename, var_aafd1b6ab842d219) {
  if(!self) {
    return false;
  }

  if(!namespace_ef593377fdc8b4e0::function_70dca028b76ae614() || effect_slow::function_6fab6266b5f636c3() || function_dc52e01d0fda9293(asmname, statename, tostatename, var_aafd1b6ab842d219)) {
    return false;
  }

  function_e0faae367f558324(asmname, statename, tostatename, var_aafd1b6ab842d219, 1);
  return true;
}

function function_e0faae367f558324(asmname, statename, tostatename, var_aafd1b6ab842d219, var_32ff12965de58db2) {
  if(!var_32ff12965de58db2 && function_dc52e01d0fda9293(asmname, statename, tostatename, var_aafd1b6ab842d219)) {
    return false;
  }

  if(isDefined(self.var_8cb3c9f5176399ed)) {
    return true;
  }

  if(namespace_ef593377fdc8b4e0::function_70dca028b76ae614()) {
    ai_settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
    var_b7767ddc4831bdce = self gettagorigin("tag_player");
    var_15455bbb16c7de47 = var_b7767ddc4831bdce - self.origin;
    var_13209ddc5a63d2e5 = length2d(var_15455bbb16c7de47) + 30;

    if(var_32ff12965de58db2 && function_af2f4170c8a8cf2(self.var_f683e0b4d38e6176)) {
      target = self.var_f683e0b4d38e6176;
    }

    if(getdvarint(@ "hash_1bebd89199db7cc3", 0) && isDefined(target)) {
      var_c13eb6c1440c8d74 = var_b7767ddc4831bdce - self.var_888f12c741775122;
      var_e1ba59334e283f90 = length2d(var_c13eb6c1440c8d74);
      var_23946e2da7ed974b = length2d(var_15455bbb16c7de47);
      var_80447287e693b568 = var_23946e2da7ed974b + 30;
      var_ee6433c31961982d = target.origin - self.origin;
      var_ea68e809986235ea = length2d(var_ee6433c31961982d);
      var_dc942a759036e5e9 = vectorNormalize(vectorcross(var_15455bbb16c7de47, (0, 0, 1)));
      var_db18fffb8e4e503a = abs(vectordot(var_dc942a759036e5e9, var_ee6433c31961982d));
      grab_attack_type = self getaiblackboarddynamic("<dev string:x24>");
      print3d(self.origin + (0, 0, 30), grab_attack_type + "<dev string:x35>" + var_e1ba59334e283f90 + "<dev string:x38>" + var_23946e2da7ed974b + "<dev string:x3a>" + var_ea68e809986235ea + "<dev string:x38>" + var_db18fffb8e4e503a, (1, 1, 1), 1, 0.5, 100, 1);
    }

    if(function_7e98ab4887c467b5(target, var_15455bbb16c7de47, var_13209ddc5a63d2e5)) {
      thread function_fcde6263fa4495a4(target, var_b7767ddc4831bdce, var_aafd1b6ab842d219);
      return true;
    }

    if(!var_32ff12965de58db2) {
      if(!zombie_utils::function_bf1464d09f4e4b40()) {
        target = utility::function_c8d94894e1fd8fc8(var_b7767ddc4831bdce, level.players, ai_settings.var_db5f0e09f2fcbdf5, &function_af2f4170c8a8cf2);
      }

      if(function_7e98ab4887c467b5(target, var_15455bbb16c7de47, var_13209ddc5a63d2e5)) {
        thread function_fcde6263fa4495a4(target, var_b7767ddc4831bdce, var_aafd1b6ab842d219);
        return true;
      }

      target = zombie_utils::function_ea00cf9d531b61bd(var_b7767ddc4831bdce, undefined, "zombie_base", ai_settings.var_db5f0e09f2fcbdf5, &function_af2f4170c8a8cf2);

      if(function_7e98ab4887c467b5(target, var_15455bbb16c7de47, var_13209ddc5a63d2e5)) {
        thread function_fcde6263fa4495a4(target, var_b7767ddc4831bdce, var_aafd1b6ab842d219);
        return true;
      }
    }
  }

  return false;
}

function private function_7e98ab4887c467b5(target, var_15455bbb16c7de47, var_13209ddc5a63d2e5) {
  if(isDefined(target)) {
    var_ee6433c31961982d = target.origin - self.origin;

    if(vectordot(var_15455bbb16c7de47, var_ee6433c31961982d) > 0 && lengthsquared(var_ee6433c31961982d) < squared(var_13209ddc5a63d2e5)) {
      var_dc942a759036e5e9 = vectorNormalize(vectorcross(var_15455bbb16c7de47, (0, 0, 1)));
      return (abs(vectordot(var_dc942a759036e5e9, var_ee6433c31961982d)) <= self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_852b544862ec86ca);
    }
  }

  return false;
}

function function_48acb5fdb6665020(asmname, statename, tostatename, var_aafd1b6ab842d219) {
  if(!isDefined(self.enemy)) {
    return false;
  }

  curr_time = gettime();

  if(self.var_3abb5f52e3ee492a === curr_time) {
    return (self.var_25d2eb5391587f4b == var_aafd1b6ab842d219);
  }

  self.var_3abb5f52e3ee492a = curr_time;
  max_dist = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_db5f0e09f2fcbdf5;
  var_f37e41d2b382dfa9 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9c107d76e655bcef;
  close_dist = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d41acb5777365049;
  var_1abdb13154028110 = function_e5b9d5865e560107(max_dist);

  if(isDefined(self.var_888f12c741775122)) {
    var_cfd0295905f670fa = distance(self.var_888f12c741775122, self.origin);
    var_1abdb13154028110 += var_cfd0295905f670fa;
  }

  var_dae30199e5c40196 = self.origin - self.enemy.origin;
  dist_sqr = lengthsquared(var_dae30199e5c40196);
  var_dc0335c4a52865b2 = dist_sqr;
  var_df9adb69b75ff5f3 = self.enemy getvelocity();

  if(vectordot(var_df9adb69b75ff5f3, var_dae30199e5c40196) < 0) {
    var_2b3d25876db0a7f = self.enemy.origin + var_df9adb69b75ff5f3 * 0.25;
    var_a442d1a1f056424d = var_2b3d25876db0a7f - self.origin;
    var_dc0335c4a52865b2 = lengthsquared(var_a442d1a1f056424d);
  }

  if(var_dc0335c4a52865b2 > var_f37e41d2b382dfa9 && var_1abdb13154028110 >= max_dist) {
    self.var_25d2eb5391587f4b = 2;
  } else if(var_dc0335c4a52865b2 > close_dist && var_1abdb13154028110 >= var_f37e41d2b382dfa9) {
    self.var_25d2eb5391587f4b = 1;
  } else {
    self.var_25d2eb5391587f4b = 0;
  }

  if(getdvarint(@ "hash_1bebd89199db7cc3", 0)) {
    print3d(self.origin + (0, 0, 60), "<dev string:x3e>" + self.var_25d2eb5391587f4b, (1, 1, 1), 1, 0.5, 100, 1);
  }

  return self.var_25d2eb5391587f4b == var_aafd1b6ab842d219;
}

function function_20eb079f03c310a8(asmname, statename, tostatename, params) {
  return isPlayer(self.var_8cb3c9f5176399ed);
}

function function_af2f4170c8a8cf2(target) {
  if(isalive(self) && isalive(target)) {
    if(!target val::get("allow_grab")) {
      callback::callback("on_target_disallow_grab", {
        #target: target
      });
      return false;
    }

    return (!isDefined(target.vehicle) && !isDefined(target getlinkedparent()) && !target val::get("ignoreme") && (function_86ad866bb43ad85f(target) || function_a9e2e5416877b9ba(target)));
  }

  return false;
}

function function_86ad866bb43ad85f(player) {
  return isPlayer(player) && player.sessionstate == "playing" && !player.inlaststand && !killstreak_shared::isremotekillstreakweapon(player getcurrentweapon());
}

function function_a9e2e5416877b9ba(target) {
  return isDefined(target.subclass) && isstartstr(target.subclass, "zombie_base") && !target namespace_b76ff2659823e89d::is_crawling() && (!isDefined(target.currentpose) || target.currentpose == "stand") && target val::get("death") && target val::get("damage") && !target zombie_traverse::is_traversing();
}

function function_dc52e01d0fda9293(asmname, statename, tostatename, var_aafd1b6ab842d219) {
  switch (var_aafd1b6ab842d219) {
    case 0:
      return 0;
    case 1:
      dist = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9c107d76e655bcef;
      break;
    case 2:
    default:
      dist = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_db5f0e09f2fcbdf5;
      break;
  }

  if(isDefined(self.var_888f12c741775122)) {
    var_cfd0295905f670fa = distance(self.var_888f12c741775122, self.origin);
    dist -= var_cfd0295905f670fa;
  }

  target = self.var_8cb3c9f5176399ed ?? self.var_f683e0b4d38e6176;

  if(isDefined(target)) {
    dist_to_target = distance2d(self.origin, target.origin);
    dist = min(dist, dist_to_target);
  }

  return function_ef05604c3ba9a8ff(dist);
}

function function_ef05604c3ba9a8ff(var_6966c01e0afc390e) {
  return function_e5b9d5865e560107(var_6966c01e0afc390e) < var_6966c01e0afc390e;
}

function function_e5b9d5865e560107(var_6966c01e0afc390e, var_bbb350f4bb4a1dc6) {
  var_8ca1e98f17986935 = var_6966c01e0afc390e;

  if(!isDefined(var_bbb350f4bb4a1dc6)) {
    var_bbb350f4bb4a1dc6 = anglesToForward(self.angles);
  }

  var_c03cb9c4b520f0f9 = var_bbb350f4bb4a1dc6 * var_6966c01e0afc390e;
  start_pos = self.origin + (0, 0, 30);
  end_pos = start_pos + var_c03cb9c4b520f0f9;
  contents = trace::create_contents(0, 1, 1, 1, 0, 1, 1);
  var_1abdb13154028110 = function_c7e8ea804c178b06(start_pos, end_pos, contents);
  var_8ca1e98f17986935 = var_1abdb13154028110 ?? var_8ca1e98f17986935;
  mid_point = self.origin + (0, 0, 50);
  right = anglestoright(self.angles);
  start_pos = mid_point + right * 18;
  end_pos = start_pos + var_c03cb9c4b520f0f9;
  var_1abdb13154028110 = function_c7e8ea804c178b06(start_pos, end_pos, contents);

  if(isDefined(var_1abdb13154028110) && var_1abdb13154028110 + 6 < var_6966c01e0afc390e) {
    var_8ca1e98f17986935 = min(var_8ca1e98f17986935, var_1abdb13154028110 + 6);
  }

  start_pos = mid_point - right * 18;
  end_pos = start_pos + var_c03cb9c4b520f0f9;
  var_1abdb13154028110 = function_c7e8ea804c178b06(start_pos, end_pos, contents);

  if(isDefined(var_1abdb13154028110) && var_1abdb13154028110 + 6 < var_6966c01e0afc390e) {
    var_8ca1e98f17986935 = min(var_8ca1e98f17986935, var_1abdb13154028110 + 6);
  }

  return var_8ca1e98f17986935;
}

function private function_c7e8ea804c178b06(start_pos, end_pos, contents) {
  trace_results = trace::ray_trace(start_pos, end_pos, undefined, contents);
  b_passed = trace_results["hittype"] == "hittype_none";

  var_2f385dafed4699c8 = getdvarint(@ "hash_1bebd89199db7cc3", 0) || getdvarint(@ "hash_7d0d25a85963bf41", 0);

  if(var_2f385dafed4699c8) {
    var_d4618b70ea2e3eee = !getdvarint(@ "hash_1bebd89199db7cc3", 0) ? 1 : 100;
    line(start_pos, end_pos, b_passed ? (0, 1, 0) : (1, 0, 0), 1, 0, var_d4618b70ea2e3eee);
    sphere(start_pos, 5, b_passed ? (0, 1, 0) : (1, 0, 0), 0, var_d4618b70ea2e3eee);

    if(!b_passed) {
      sphere(trace_results["<dev string:x4a>"], 5, (1, 1, 0), 0, var_d4618b70ea2e3eee);
    }
  }

  if(!b_passed) {
    return distance(start_pos, trace_results["position"]);
  }
}

function private function_fcde6263fa4495a4(target, var_b7767ddc4831bdce, var_aafd1b6ab842d219) {
  level endon(#"game_ended");
  namespace_22232c840a00551b::function_139e22b466a29d89();
  var_251d08059daeb006 = utility::spawn_model("tag_origin", var_b7767ddc4831bdce + (0, 0, -55), (0, angleclamp(self.angles[1] + 180), 0));
  thread utility::delete_on_death(var_251d08059daeb006);
  target thread utility::delete_on_death(var_251d08059daeb006);
  target val::set("ai_amalgam_grab", "allow_grab", 0);
  target val::set("ai_amalgam_grab", "freezecontrols", 1);
  target val::set("ai_amalgam_grab", "armor", 0);
  target val::set("ai_amalgam_grab", "killstreaks", 0);
  target val::set("ai_amalgam_grab", "weapon", 0);
  target val::set("ai_amalgam_grab", "ignoreme", 1);
  utility::ent_flag_set("amalgam_in_grab");
  target utility::ent_flag_set("ai_amalgam_grab");
  metabone::function_169ab69956ed127("grab_arm", 0);
  self.var_8cb3c9f5176399ed = target;
  self.var_2336e29d94bdb89f = 0;
  self.var_e366c5eecacfffe9 = 1;
  target_is_player = isPlayer(target);

  if(target_is_player) {
    target val::set("ai_amalgam_grab", "allow_melee_me", 0);
    target setstance("stand", 1, 1);

    if(target.insertingarmorplate) {
      target notify(#"try_armor_cancel", "amalgam_grab");
    }

    if(self.revivingteammate) {
      self.var_3ded14e19d81ef7e = 1;
    }

    thread function_cbc9a97ec155f5b3(target, var_251d08059daeb006, var_aafd1b6ab842d219);
    thread function_94df9ee25463a641(var_251d08059daeb006, target);
  } else {
    self.var_62730a584b1747d1 = self.team == "team_hundred_eighty_nine";
    target zombie_stun::stun_ai(5);
    thread function_95fe743ccb0bee92(target, var_251d08059daeb006);
  }

  event = utility::waittill_any_ents_return(target, "death_or_disconnect", self, "death", self, "amalgam_grab_end", self, "amalgam_grab_throw");

  if(isDefined(target)) {
    if(target islinked() && target getlinkedparent() === var_251d08059daeb006) {
      target unlink();
    }

    if(target_is_player && isalive(target) && target.sessionstate == "playing" && isDefined(self)) {
      var_977f5cf1897b0a92 = anglesToForward(self.angles);
      target setOrigin(target.origin + (0, 0, 5));

      if(isalive(self)) {
        var_7b5fe7751372f048 = tan(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_66f88079876921fe);
        target knockback((var_977f5cf1897b0a92[0], var_977f5cf1897b0a92[1], var_7b5fe7751372f048), self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d130e5c15768a1b6);
        target thread function_f8ef3671ec42ae8b(self);
        target utility::delaythread(0.5, &val::reset_all, "ai_amalgam_grab");
        target utility::delaythread(0.5, &utility::ent_flag_clear, "ai_amalgam_grab");
        var_d0e2b67a45c02785 = 1;
      } else {
        target knockback((var_977f5cf1897b0a92[0], var_977f5cf1897b0a92[1], 0.25), 100);
      }
    }

    if(!var_d0e2b67a45c02785) {
      target utility::ent_flag_clear("ai_amalgam_grab");
      target val::reset_all("ai_amalgam_grab");
    }
  }

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("grab_audio", "mouth_loop_off");
    self.var_8cb3c9f5176399ed = undefined;
    self.var_2336e29d94bdb89f = undefined;

    if(namespace_ef593377fdc8b4e0::function_70dca028b76ae614()) {
      metabone::function_169ab69956ed127("grab_arm", 1);
    }

    namespace_22232c840a00551b::function_3b5d2318de689d26();
    utility::ent_flag_clear("amalgam_in_grab");
  }

  if(isDefined(var_251d08059daeb006)) {
    var_251d08059daeb006 delete();
  }
}

function private function_94df9ee25463a641(var_251d08059daeb006, player) {
  player endon(#"death_or_disconnect");
  self endon(#"death");
  self endon(#"amalgam_grab_end");
  self endon(#"amalgam_grab_throw");
  contents = trace::create_contents(0, 1, 1, 1, 0, 1, 1);

  while(true) {
    dist_to_target = distance2d(self.origin, player.origin);

    if(effect_slow::function_6fab6266b5f636c3() || function_ef05604c3ba9a8ff(dist_to_target)) {
      trace = player trace::player_get_closest_point_static();

      if(trace["hittype"] == "hittype_none") {
        asm::function_7256f5ba459c840b("grab_miss");
        self notify(#"amalgam_grab_end");
        return;
      }
    }

    var_8e49ab98af81f4b1 = self gettagorigin("tag_player") + (0, 0, -55);
    grab_origin = (self.origin[0], self.origin[1], var_8e49ab98af81f4b1[2]);
    var_bbb350f4bb4a1dc6 = anglesToForward(self.angles);
    var_4e4f0250b1750f9c = var_8e49ab98af81f4b1 - grab_origin;
    var_13209ddc5a63d2e5 = vectordot(var_4e4f0250b1750f9c, var_bbb350f4bb4a1dc6);

    if(var_13209ddc5a63d2e5 > dist_to_target) {
      capsule = player getcollision("stand");
      halfheight = capsule.capsule_halfheight + capsule.capsule_radius;
      trace_height = capsule.capsule_midpoint_height - halfheight;
      var_e0e6e37f30f9cc5f = (0, 0, trace_height);
      trace_start = player.origin + var_e0e6e37f30f9cc5f;
      trace_end = var_8e49ab98af81f4b1 + var_e0e6e37f30f9cc5f;
      trace = trace::capsule_trace(trace_start, trace_end, capsule.capsule_radius, halfheight * 2, (0, 0, 0), player, contents);

      if(trace["hittype"] != "hittype_none") {
        var_9fd9faa702a37cf9 = distance2d(self.origin, trace["shape_position"]);
        var_13209ddc5a63d2e5 = max(dist_to_target, var_9fd9faa702a37cf9 - 6);
      }
    }

    var_317641fa5111f8f7 = grab_origin + var_bbb350f4bb4a1dc6 * var_13209ddc5a63d2e5;
    var_251d08059daeb006.origin = var_317641fa5111f8f7;
    var_251d08059daeb006.angles = (0, angleclamp(self.angles[1] + 180), 0);
    waitframe();
  }
}

function private function_f8ef3671ec42ae8b(Amalgam) {
  self endon(#"death_or_disconnect");

  while(true) {
    wait 0.1;
    a_zombies = getaiarrayinradius(self.origin, 64);

    foreach(zombie in a_zombies) {
      if(isalive(zombie) && zombie.aicategory == "normal" && !zombie zombie_knockdown::function_19d6107cb6bdff5c()) {
        zombie zombie_knockdown::function_6fc167d4a3590991(self.origin);
      }
    }

    if(self isonground()) {
      break;
    }
  }
}

function private function_cbc9a97ec155f5b3(var_44cf1dcd0ee0d919, var_251d08059daeb006, var_aafd1b6ab842d219) {
  var_44cf1dcd0ee0d919 endon(#"death");

  if(!isDefined(self.var_3230a3474933ee8)) {
    self.var_3230a3474933ee8 = 0;
  }

  self.var_3230a3474933ee8++;
  var_44cf1dcd0ee0d919 playerlinktoblend(var_251d08059daeb006, "tag_origin", 0.3, 0.1, 0.05);
  event = utility::waittill_any_timeout_no_endon_death(0, "death", "amalgam_grab_end");

  if(!(event == "timeout")) {
    return;
  }

  if(isalive(var_44cf1dcd0ee0d919)) {
    if(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7fcf76ca5f990199) && isnullweapon(var_44cf1dcd0ee0d919 gethighpriorityweapon())) {
      var_44cf1dcd0ee0d919 playviewmodelanim(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7fcf76ca5f990199.id, 1);
    }

    if(!var_44cf1dcd0ee0d919 getcamerathirdperson()) {
      if(var_aafd1b6ab842d219 === 0) {
        playfxontagforclients(utility::getfx("player_short_grabbed_by_amalgam_fx"), var_44cf1dcd0ee0d919, "j_head", var_44cf1dcd0ee0d919);
      } else {
        playfxontagforclients(utility::getfx("player_grabbed_by_amalgam_fx"), var_44cf1dcd0ee0d919, "j_head", var_44cf1dcd0ee0d919);
      }
    }

    if(var_aafd1b6ab842d219 === 0) {
      var_44cf1dcd0ee0d919 playanimscriptsceneevent("scripted_scene", "t10_mp_zm_amal_grab_01_hit_short");
    } else {
      var_44cf1dcd0ee0d919 playanimscriptsceneevent("scripted_scene", "t10_mp_zm_amal_grab_01_hit");
    }
  }

  event = utility::waittill_any_return("death", "amalgam_grab_end", "amalgam_grab_bite");

  if(!(event == "amalgam_grab_bite") || !isalive(self)) {
    if(isDefined(var_44cf1dcd0ee0d919)) {
      stopfxontagforclients(utility::getfx("player_grabbed_by_amalgam_fx"), var_44cf1dcd0ee0d919, "j_head", var_44cf1dcd0ee0d919);
      var_44cf1dcd0ee0d919 stopanimscriptsceneevent();

      if(var_44cf1dcd0ee0d919 isviewmodelanimplaying()) {
        var_44cf1dcd0ee0d919 stopviewmodelanim();
      }
    }

    return;
  }

  utility::function_32b24db3127bff40("grab_audio", "mouth_loop_off");

  if(isalive(var_44cf1dcd0ee0d919)) {
    var_44cf1dcd0ee0d919 playRumbleOnEntity("heavy_3s");
    var_44cf1dcd0ee0d919 earthquakeforplayer(0.5, 3, var_44cf1dcd0ee0d919.origin, 100);

    if(!var_44cf1dcd0ee0d919 getcamerathirdperson()) {
      playfxontagforclients(utility::getfx("player_grab_bite_amalgam_fx"), var_44cf1dcd0ee0d919, "j_head", var_44cf1dcd0ee0d919);
    }

    utility::function_32b24db3127bff40("grab_bite", "bite_human");
    var_44cf1dcd0ee0d919 utility::function_32b24db3127bff40("amalgamBiteVFX", "vfx_start");
    var_38b459cb835232cf = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.grabattackdamage;

    if(isDefined(self.var_fe048a2106d8ef00[#"grab"])) {
      var_38b459cb835232cf *= self.var_fe048a2106d8ef00[#"grab"];
    }

    namespace_22232c840a00551b::function_a254372ad2b4129f(0);
    var_44cf1dcd0ee0d919 dodamage(var_38b459cb835232cf, self.origin, self, self, "MOD_MELEE");
  }

  if(isalive(self)) {
    event = utility::waittill_any_return("death", "amalgam_grab_end", "amalgam_grab_throw");
  }

  if(isDefined(var_44cf1dcd0ee0d919)) {
    stopfxontagforclients(utility::getfx("player_grabbed_by_amalgam_fx"), var_44cf1dcd0ee0d919, "j_head", var_44cf1dcd0ee0d919);
    var_44cf1dcd0ee0d919 stopanimscriptsceneevent();

    if(var_44cf1dcd0ee0d919 isviewmodelanimplaying()) {
      var_44cf1dcd0ee0d919 stopviewmodelanim();
    }
  }
}

function private function_95fe743ccb0bee92(var_98698cf53d525fa2, var_251d08059daeb006, var_e23aa633570c3fa4) {
  self endon(#"death");
  self endon(#"amalgam_grab_end");
  var_98698cf53d525fa2 forceteleport(var_251d08059daeb006.origin, var_98698cf53d525fa2.angles);
  waitframe();

  if(isalive(var_98698cf53d525fa2)) {
    var_98698cf53d525fa2 linkTo(var_251d08059daeb006, "tag_origin");
  }

  self waittill(#"amalgam_grab_bite");

  if(isalive(var_98698cf53d525fa2)) {
    var_af1feabe896eff01 = var_98698cf53d525fa2.unittype == "zombie";

    if(var_af1feabe896eff01 && !zombie_utils::function_bf1464d09f4e4b40()) {
      var_32dbca3143d9c4a5 = level.sharedfuncs[#"zombie"][#"hash_6c2d9080e508d382"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        var_98698cf53d525fa2[[var_32dbca3143d9c4a5]]();
      }
    }

    var_98698cf53d525fa2.forceannihilate = 1;
    var_98698cf53d525fa2 kill();
    namespace_22232c840a00551b::function_a254372ad2b4129f(var_af1feabe896eff01);
  }
}

function private function_8798e4e1474748ff() {
  devgui::function_9082edeb5db93280("<dev string:x53>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6c>", "<dev string:x77>", &function_cfde99c153593b14);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x82>", "<dev string:x93>", &function_fcf30a4600c9b9cd);
  devgui::function_77df7fe7dd273e10();
}

function private function_cfde99c153593b14() {
  devgui::function_3f8a26ec96988e80("<dev string:xa4>", @ "hash_1bebd89199db7cc3");
}

function private function_fcf30a4600c9b9cd() {
  devgui::function_3f8a26ec96988e80("<dev string:xb7>", @ "hash_7d0d25a85963bf41");
}

# /