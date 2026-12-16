/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_371e927366c209e7.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\agents\agent_utils.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_7af4b8f37e520205;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\weapons;

#namespace aether_blade;

function private autoexec __init__system__() {
  system::register(#"aether_blade", undefined, undefined, &post_main);
}

function private post_main() {
  weapons::registerusedcallback("aether_blade", &function_e9c18bef8d39033e);
  zombie_utils::function_dfae6a5bd222c586(&function_dc74ffd3df2f7a80);
  agent_utils::function_168d65b5587f8d40(&function_dc74ffd3df2f7a80);
}

function private function_e9c18bef8d39033e(grenade) {
  grenade endon(#"death");

  if(false) {
    grenade waittill(#"missile_stuck");
  } else {
    grenade utility::waittill_notify_or_timeout("missile_stuck", 0.2);
  }

  equipmentbundle = equipment_mp::getequipmenttableinfo(grenade.equipmentref).bundle;
  assert(equipmentbundle, "<dev string:x24>" + grenade.equipmentref);

  if(!level._effect["aether_blade_trail"]) {
    level._effect["aether_blade_trail"] = loadfxasset(equipmentbundle.var_7d3f0ac761e2d080 ?? "vfx_jup_ob_gameplay_zm_weapons_dark_aether_blade_trail");
    level._effect["aether_blade_impact"] = loadfxasset(equipmentbundle.var_ba85f91b9f86b2d8 ?? "vfx_jup_ob_gameplay_zm_weapons_dark_aether_blade_impact");
    level._effect["aether_blade_ambient"] = loadfxasset(equipmentbundle.var_7adc2fab41515b44 ?? "vfx_jup_ob_gameplay_zm_weapons_dark_aether_blade_ambient");
  }

  if(equipmentbundle.var_7bc4a05e34130f64) {
    level._effect["aether_blade_fx_on_collision"] = loadfxasset(equipmentbundle.var_7bc4a05e34130f64);
  }

  var_36246edd212eee6d = equipmentbundle.var_aca6e47f1a44ceca ?? 1;

  if(var_36246edd212eee6d) {
    self radiusdamage(grenade.origin, 10, 10, 10, self, "MOD_UNKNOWN", grenade.weapon_name);
  }

  grenade hide();
  grenade utility::delaycallendon(3, "death", &delete);
  config = {
    #var_a99ddbc25fc2557: equipmentbundle.var_693c64b7c4f59d27, #var_aad13ff0b4645859: equipmentbundle.var_d674f0756146b118 ?? 0, #var_e467d178d0515647: equipmentbundle.var_4165f1aa805d7088, #var_c60872c6b35c3de8: equipmentbundle.var_273cabe756748679 ?? 0, #var_33885a3a80c153a9: equipmentbundle.var_d868a87e762eb462 ?? [{
      #targettag: "J_SpineUpper"}], #var_99c9632bcab2edee: equipmentbundle.var_aa4b306db13896dd ?? 0, #var_5ad799431b0aa091: equipmentbundle.var_6e02095fb880be60 ?? 0, #var_68471d07d5fcf38f: equipmentbundle.var_acffd36cfa4bc02e ?? 0, #var_2a45c3901e9e8b92: equipmentbundle.var_fcae3e525e2b0f82 ?? [], #var_b3fccf95a8debd85: equipmentbundle.var_a67b5d8d0db7f188 ?? "eqp_aether_blade_plr_cooldown_end", #var_8baa5c644ccac428: equipmentbundle.var_c697fb5f95c7c17d ?? "eqp_aether_blade_plr_return", #var_a8b0cddebb6f8dfd: equipmentbundle.var_1eaad54c4d4fb9f2 ?? 1, #var_b3093f0db5ff944f: equipmentbundle.var_d6d18c87fd4874fa ?? 0, #var_dcc6e05fbb4286e7: equipmentbundle.var_20dfd3122aee9de8 ?? 1250, #next_targets: {
      #var_c30b7e4a4f644d20: equipmentbundle.var_4ec0bd191dcec820 ?? 0, #var_ed4021c11bfd3ab9: equipmentbundle.var_59d4d02c8de36ede ?? 0, #var_e93d1d04553b34c5: equipmentbundle.var_7a30e54247f5679b ?? 0, #target_radius: equipmentbundle.var_55c35a18055c9902 ?? 300
    }, #var_2ea6f6a47df28978: {
      #var_c30b7e4a4f644d20: equipmentbundle.var_ff3ac537e302c9ee ?? 0, #var_ed4021c11bfd3ab9: equipmentbundle.var_1851b7c5b63c0048 ?? 0, #var_e93d1d04553b34c5: equipmentbundle.var_469cdae1e7f3a9 ?? 0, #target_radius: equipmentbundle.var_cfe700c9655e1144 ?? 300
    }
  };
  var_83e3debba79e4480 = equipmentbundle.var_3a211eb8ac5f748d ?? 3;
  var_4c6497e2cf537e4 = spawn("script_model", grenade.origin);
  model_name = equipmentbundle.var_8f8e7c2b40151c6e ?? "jup_2h_zmb_aether_knife";
  var_4c6497e2cf537e4 setModel(model_name);
  var_4c6497e2cf537e4 show();
  outline_asset = equipmentbundle.var_16cf7eee6798d61c;

  if(outline_asset) {
    var_4c6497e2cf537e4.outlineid = outline::outlineenableforplayer(var_4c6497e2cf537e4, self, outline_asset, #"equipment");
  }

  var_4c6497e2cf537e4.owner = self;
  var_4c6497e2cf537e4.equipmentref = grenade.equipmentref;
  var_4c6497e2cf537e4.weaponobj = grenade.weapon_object;
  var_4c6497e2cf537e4.var_c517aba5080c5c45 = [];
  var_4c6497e2cf537e4.hit_count = 0;
  var_4c6497e2cf537e4 thread function_fa1b3cb46c4d0d23();

  if(equipmentbundle.var_f26d31e1d3c517f4) {
    var_4c6497e2cf537e4.var_5e05300e95e52dc1 = {
      #var_5acc2585d2268511: equipmentbundle.var_138e1a9ab57fb313 * 1000, #var_c9c0352b4d431ba9: squared(equipmentbundle.var_c57a8a91e86c82d9), #var_edbe145c363397ef: equipmentbundle.var_7bc4a05e34130f64, #var_7bdbff20e2e299bd: equipmentbundle.var_cf5946c1b78fca98
    };
  }

  playFXOnTag(level._effect["aether_blade_trail"], var_4c6497e2cf537e4, "tag_origin");
  playFXOnTag(level._effect["aether_blade_ambient"], var_4c6497e2cf537e4, "tag_origin");
  var_82a3d7d2f4fa3efe = equipmentbundle.var_ed753793b5ef9363 ?? "eqp_aether_blade_travel_lp";
  var_4c6497e2cf537e4 playLoopSound(var_82a3d7d2f4fa3efe);
  var_6b0ff39e7d4f5b5e = equipmentbundle.issuper;
  callback::callback(#"hash_b5501fde792e8950", {
    #config: config, #issuper: var_6b0ff39e7d4f5b5e, #Blade: var_4c6497e2cf537e4
  });
  var_64c23c58b8d5a25c = vectornormalize2(var_4c6497e2cf537e4.origin - self.origin);
  var_4c6497e2cf537e4 thread function_5f6ff75db37a433a(var_83e3debba79e4480, config, undefined, self.team, var_64c23c58b8d5a25c, var_64c23c58b8d5a25c, var_6b0ff39e7d4f5b5e);
}

function private function_deea4bc1d5e2289c(owner, outline_asset, duration_seconds) {
  self notify(#"aether_blade_target_outline_start");
  waitframe();
  outline_id = outline::outlineenableforplayer(self, owner, outline_asset, #"equipment");

  if(!outline_id) {
    return;
  }

  utility::waittill_any_timeout(duration_seconds, "aether_blade_target_outline_start");
  outline::outlinedisable(outline_id, self);
}

function private function_3c5543bd93aa88dc() {
  if(self.outlineid) {
    outline::outlinedisable(self.outlineid, self);
    self.outlineid = undefined;
  }
}

function private function_fa1b3cb46c4d0d23() {
  self endon(#"death");

  while(true) {
    self rotatepitch(self.angles[0] + 180, 0.25);
    wait 0.25;
  }
}

function private function_ae9eefe07c890321(var_a9adc45b7dd9be05, var_dcc6e05fbb4286e7) {
  var_a8c7bd29fd414e6c = var_dcc6e05fbb4286e7;
  current_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  var_badf3969c180f704 = isalive(self) ? zombie_utils::function_4bf8f8029470b1a() : undefined;

  if(isDefined(var_badf3969c180f704)) {
    var_4feed796664d10af = int(max(current_round, var_badf3969c180f704));
  } else {
    var_4feed796664d10af = current_round;
  }

  var_bf311a89c929edce = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", var_4feed796664d10af);

  if(isDefined(var_bf311a89c929edce)) {
    var_a8c7bd29fd414e6c = max(var_bf311a89c929edce * 1.25, var_a8c7bd29fd414e6c);
  }

  return var_a8c7bd29fd414e6c;
}

function private function_b3307fd3bde0d19a(var_a9adc45b7dd9be05, var_dcc6e05fbb4286e7, var_a8b0cddebb6f8dfd) {
  if(isPlayer(self)) {
    return getdvarint(@ "hash_cbebae73e53fc3c1", 40);
  }

  if(var_a8b0cddebb6f8dfd) {
    return function_ae9eefe07c890321(var_a9adc45b7dd9be05, var_dcc6e05fbb4286e7);
  }

  return var_dcc6e05fbb4286e7;
}

function private function_8c4e7ac8e06a7214(var_593d7801c16db565, var_d9318d5180092788, var_88fb636b3bb5bc3, config, target_radius) {
  if(getdvarint(@ "hash_9344145b737556eb", 0)) {
    thread function_7a0a17f1f5fd1061(var_d9318d5180092788, var_88fb636b3bb5bc3, config.var_5ad799431b0aa091, target_radius);
  }

  assert(config.var_5ad799431b0aa091 > 0 && config.var_5ad799431b0aa091 <= 180, "<dev string:x6a>");
  var_ac85b8066db97b35 = cos(config.var_5ad799431b0aa091 * 0.5);
  var_d6381c1385ca12c0 = [];

  foreach(data in var_593d7801c16db565) {
    target_pos = function_32638b6ad669f64e(data.target, config);
    var_bd19fa47d2ea4a32 = utility::within_fov(var_d9318d5180092788, vectortoangles(var_88fb636b3bb5bc3), target_pos, var_ac85b8066db97b35);

    if(getdvarint(@ "hash_9344145b737556eb", 0)) {
      duration = int(2 / level.framedurationseconds);
      color = var_bd19fa47d2ea4a32 ? (0, 1, 0) : (1, 0, 0);
      line(var_d9318d5180092788, target_pos, color, 0.5, 0, duration);
      sphere(target_pos, 1, color, 0, duration);
    }

    if(var_bd19fa47d2ea4a32) {
      var_d6381c1385ca12c0[var_d6381c1385ca12c0.size] = data;
    }
  }

  return var_d6381c1385ca12c0;
}

function private function_a2f0894d0dd2f332(config, var_9ae359081d5dd751) {
  phase = var_9ae359081d5dd751 ? config.var_2ea6f6a47df28978 : config.next_targets;
  return {
    #var_d9318d5180092788: phase.var_c30b7e4a4f644d20 && self.owner ? self.owner.origin : self.origin, #var_3c7a51b78adc6a9d: phase.var_ed4021c11bfd3ab9 && self.owner ? self.owner.origin : self.origin, #var_41b7a8f7469e631b: phase.var_e93d1d04553b34c5 * phase.var_e93d1d04553b34c5, #var_e93d1d04553b34c5: phase.var_e93d1d04553b34c5, #target_radius: phase.target_radius
  };
}

function private function_5f6ff75db37a433a(var_5aac5c598afd7205, config, var_a9690b26964ab57a, player_team, var_e01865d0d4eebd12, var_66ffc29074c5cb24, var_6b0ff39e7d4f5b5e) {
  if(var_5aac5c598afd7205 == 0) {
    thread function_ff4101c3ff89f4f6(config, var_6b0ff39e7d4f5b5e);
    return;
  }

  var_9ae359081d5dd751 = !isDefined(var_a9690b26964ab57a);
  var_636a3c8871d30fdd = function_a2f0894d0dd2f332(config, var_9ae359081d5dd751);
  var_706a3288de5538f3 = function_5ef52c228cecf8b5(config, var_a9690b26964ab57a, player_team, var_66ffc29074c5cb24, var_e01865d0d4eebd12, var_636a3c8871d30fdd);
  var_12d6422e678506b6 = var_706a3288de5538f3.target;
  damage = var_706a3288de5538f3.damage;

  if(isDefined(var_12d6422e678506b6)) {
    end_point = function_32638b6ad669f64e(var_12d6422e678506b6, config);
    var_dd5c91422e61d737 = distance(self.origin, end_point);
    var_9d633f5b88e24159 = vectornormalize2(end_point - self.origin);
    self moveTo(end_point, var_dd5c91422e61d737 / 1000);

    if(self.var_5e05300e95e52dc1) {
      thread function_9e28fc8cdb534043(end_point);
    }

    if(config.var_e467d178d0515647 && isent(var_12d6422e678506b6) && !var_12d6422e678506b6.var_8cb233e9d21a1bdc) {
      var_12d6422e678506b6 thread function_deea4bc1d5e2289c(self.owner, config.var_e467d178d0515647, config.var_aad13ff0b4645859);
    }

    self waittill(#"movedone");

    if(!var_12d6422e678506b6) {
      var_db9651a672b7e9e7 = var_5aac5c598afd7205;
    } else {
      playFXOnTag(level._effect["aether_blade_impact"], self, "tag_origin");

      if(isent(var_12d6422e678506b6)) {
        var_12d6422e678506b6 dodamage(damage, self.origin, self.owner, self, "MOD_ELEMENTAL_ELEC", self.weaponobj, "none");
      } else if(var_12d6422e678506b6 isscriptableinstance()) {
        var_12d6422e678506b6 scriptabledodamage(damage, self, self.owner, undefined, undefined, "MOD_ELEMENTAL_ELEC", self.weaponobj);
      } else {
        assertmsg("<dev string:x9e>");
      }

      self.hit_count++;
      var_db9651a672b7e9e7 = var_5aac5c598afd7205 - 1;

      if(var_706a3288de5538f3.id) {
        self.var_c517aba5080c5c45[var_706a3288de5538f3.id] = (self.var_c517aba5080c5c45[var_706a3288de5538f3.id] ?? 0) + 1;
      }

      self.owner callback::callback(#"hash_ea663131e462d68a", {
        #issuper: var_6b0ff39e7d4f5b5e, #target: var_12d6422e678506b6, #Blade: self
      });
    }
  } else {
    thread function_ff4101c3ff89f4f6(config, var_6b0ff39e7d4f5b5e);
    return;
  }

  thread function_5f6ff75db37a433a(var_db9651a672b7e9e7, config, var_12d6422e678506b6, player_team, var_9d633f5b88e24159, var_66ffc29074c5cb24, var_6b0ff39e7d4f5b5e);
}

function private function_9e28fc8cdb534043(var_f370b69d0d8846ba) {
  self endon(#"death");
  self endon(#"movedone");
  prev_origin = self.origin;

  while(true) {
    var_e6ef1231966449aa = self.origin;

    if(distancesquared(prev_origin, var_e6ef1231966449aa) > self.var_5e05300e95e52dc1.var_c9c0352b4d431ba9) {
      trace_start = prev_origin;
      trace_end = var_e6ef1231966449aa;
      prev_origin = var_e6ef1231966449aa;
      var_617f2876f4b4344e = [self, self.owner];
      contents = trace::create_default_contents(1);
      forward_trace = trace::ray_trace(trace_start, trace_end, var_617f2876f4b4344e, contents, undefined, undefined, 1);
      var_bd70968183869e31 = trace::ray_trace(trace_end, trace_start, var_617f2876f4b4344e, contents, undefined, undefined, 1);
      function_485386eb22fcde9b(forward_trace);
      function_485386eb22fcde9b(var_bd70968183869e31);
    }

    waitframe();
  }
}

function private function_485386eb22fcde9b(trace) {
  if(trace["hittype"] == "hittype_none") {
    return;
  }

  current_time = gettime();

  if(self.var_3e8e8d9d8322e453) {
    var_8d09712e549057c1 = current_time - self.var_3e8e8d9d8322e453;

    if(var_8d09712e549057c1 < self.var_5e05300e95e52dc1.var_5acc2585d2268511) {
      return;
    }
  }

  self.var_3e8e8d9d8322e453 = current_time;
  self.var_a36f15517f082288 = trace["position"];

  if(self.var_5e05300e95e52dc1.var_edbe145c363397ef) {
    playFX(level._effect["aether_blade_fx_on_collision"], self.var_a36f15517f082288);
  }

  if(self.var_5e05300e95e52dc1.var_7bdbff20e2e299bd) {
    self.owner playsoundtoplayer(self.var_5e05300e95e52dc1.var_7bdbff20e2e299bd, self.owner);
  }
}

function private function_5ef52c228cecf8b5(config, var_a9690b26964ab57a, player_team, var_66ffc29074c5cb24, var_e01865d0d4eebd12, var_636a3c8871d30fdd) {
  var_66733dbb74deb831 = function_4df6404bf66acdb5(config, var_a9690b26964ab57a, player_team, var_66ffc29074c5cb24, var_e01865d0d4eebd12, var_636a3c8871d30fdd);
  filtered_targets = function_ceb1e812fa373018(config, var_66733dbb74deb831, var_636a3c8871d30fdd, var_66ffc29074c5cb24, var_e01865d0d4eebd12);
  var_f3ccf635b7c4f106 = arraysort(filtered_targets, var_636a3c8871d30fdd.var_3c7a51b78adc6a9d, &function_2a4139be406bdc5c);

  if(var_f3ccf635b7c4f106.size == 0) {
    return;
  }

  return var_f3ccf635b7c4f106[0];
}

function private function_4df6404bf66acdb5(config, var_a9690b26964ab57a, player_team, var_66ffc29074c5cb24, var_e01865d0d4eebd12, var_636a3c8871d30fdd) {
  var_593d7801c16db565 = [];
  var_dfd77553add43241 = function_99fb8c7007247437(player_team, config, var_a9690b26964ab57a, var_66ffc29074c5cb24, var_e01865d0d4eebd12, var_636a3c8871d30fdd);

  foreach(target in var_dfd77553add43241) {
    var_786baafee0050f49 = target function_b3307fd3bde0d19a(0, config.var_dcc6e05fbb4286e7, config.var_a8b0cddebb6f8dfd);
    var_868e37a07a449c7f = {
      #damage: var_786baafee0050f49, #target: target
    };
    var_593d7801c16db565[var_593d7801c16db565.size] = var_868e37a07a449c7f;
  }

  if(level.var_53e40963495d2f98) {
    var_187680ae35fe0639 = function_be8aeb2a9ff1293d(self, player_team, var_a9690b26964ab57a, var_636a3c8871d30fdd.target_radius);

    foreach(target in var_187680ae35fe0639) {
      var_786baafee0050f49 = target function_b3307fd3bde0d19a(0, config.var_dcc6e05fbb4286e7, config.var_a8b0cddebb6f8dfd);
      var_868e37a07a449c7f = {
        #damage: var_786baafee0050f49, #target: target
      };
      var_593d7801c16db565[var_593d7801c16db565.size] = var_868e37a07a449c7f;
    }
  }

  foreach(var_620c2a22befe63ab in config.var_2a45c3901e9e8b92) {
    if(!var_620c2a22befe63ab.damage) {
      continue;
    }

    category = var_620c2a22befe63ab.var_e5fd8a7061f978aa;
    assert(category, "<dev string:xe4>");
    var_250bc7e336dba17 = var_620c2a22befe63ab.var_8dd4b6e8229f3b7d;

    if(var_250bc7e336dba17 && (self.var_c517aba5080c5c45[category] ?? 0) >= var_250bc7e336dba17) {
      continue;
    }

    var_2c7447d7fe3cfd01 = structcombine(var_620c2a22befe63ab.var_2810b8cd4dcd42a2[0].variant_object, {
      #var_4a30f4e7673a9038: self.owner
    });
    candidates = utility::callsharedfunc(category, #"hash_68c86563573d840e", self.origin, var_636a3c8871d30fdd.target_radius, var_2c7447d7fe3cfd01) ?? [];

    foreach(candidate in candidates) {
      if(candidate == var_a9690b26964ab57a || candidate.var_1b42fde5e2f63855) {
        continue;
      }

      var_868e37a07a449c7f = {
        #id: category, #damage: var_620c2a22befe63ab.damage, #target: candidate
      };
      var_593d7801c16db565[var_593d7801c16db565.size] = var_868e37a07a449c7f;
    }
  }

  return var_593d7801c16db565;
}

function private function_99fb8c7007247437(player_team, config, var_a9690b26964ab57a, var_66ffc29074c5cb24, var_e01865d0d4eebd12, var_636a3c8871d30fdd) {
  ai_targets = getaiarrayinradius(self.origin, var_636a3c8871d30fdd.target_radius);
  var_a3c3c02fef9353b5 = [];

  foreach(ai in ai_targets) {
    if(ai.team == player_team || ai.var_1b42fde5e2f63855 || ai == var_a9690b26964ab57a) {
      continue;
    }

    var_a3c3c02fef9353b5[var_a3c3c02fef9353b5.size] = ai;
  }

  return var_a3c3c02fef9353b5;
}

function private function_ceb1e812fa373018(config, var_66733dbb74deb831, var_636a3c8871d30fdd, var_66ffc29074c5cb24, var_e01865d0d4eebd12) {
  if(config.var_68471d07d5fcf38f) {
    var_7254f8631fe6c3ee = 1;

    if(var_636a3c8871d30fdd.var_e93d1d04553b34c5 > 0) {
      if(getdvarint(@ "hash_9344145b737556eb", 0)) {
        duration = int(2 / level.framedurationseconds);
        color = (1, 1, 1);
        sphere(self.origin, var_636a3c8871d30fdd.var_e93d1d04553b34c5, color, 0, duration);
      }

      var_a5c0e0d448eac5a3 = [];

      foreach(data in var_66733dbb74deb831) {
        target = data.target;

        if(distancesquared(self.origin, target.origin) <= var_636a3c8871d30fdd.var_41b7a8f7469e631b) {
          var_a5c0e0d448eac5a3[var_a5c0e0d448eac5a3.size] = data;
        }
      }

      if(var_a5c0e0d448eac5a3.size) {
        var_66733dbb74deb831 = var_a5c0e0d448eac5a3;
        var_7254f8631fe6c3ee = 0;
      }
    }

    if(var_7254f8631fe6c3ee) {
      var_88fb636b3bb5bc3 = config.var_99c9632bcab2edee ? var_66ffc29074c5cb24 : var_e01865d0d4eebd12;
      var_66733dbb74deb831 = function_8c4e7ac8e06a7214(var_66733dbb74deb831, var_636a3c8871d30fdd.var_d9318d5180092788, var_88fb636b3bb5bc3, config, var_636a3c8871d30fdd.target_radius);
    }
  }

  return var_66733dbb74deb831;
}

function private function_2a4139be406bdc5c(var_7c7fcea48f8df5e6, var_7c7fcda48f8df3b3, origin) {
  var_72239a95a71d5f4d = distancesquared(origin, var_7c7fcea48f8df5e6.target.origin);
  var_72239795a71d58b4 = distancesquared(origin, var_7c7fcda48f8df3b3.target.origin);
  return var_72239a95a71d5f4d < var_72239795a71d58b4;
}

function private function_3e2c99e172995675(config) {
  if(config.var_a99ddbc25fc2557 && self.hit_count > 0 && self.hit_count < config.var_a99ddbc25fc2557) {
    return false;
  }

  if(config.var_6786de64b82133b6 && !self.owner[[config.var_6786de64b82133b6]](self.hit_count)) {
    return false;
  }

  return true;
}

function private function_ec306b5d6546fcda() {
  function_3c5543bd93aa88dc();
  self delete();
}

function private function_ff4101c3ff89f4f6(config, var_6b0ff39e7d4f5b5e) {
  end_point = function_663c0256aeaf0a70();

  if(!isDefined(end_point)) {
    function_ec306b5d6546fcda();
  } else if(!function_3e2c99e172995675(config)) {
    self.owner callback::callback(#"hash_f3f0984b507a9abf", {
      #issuper: var_6b0ff39e7d4f5b5e, #Blade: self
    });
    function_ec306b5d6546fcda();
    return;
  }

  var_dd5c91422e61d737 = distance(self.origin, end_point);
  var_d524330523e6df2d = var_dd5c91422e61d737 / 1000;
  self moveTo(end_point, var_d524330523e6df2d);

  if(self.var_5e05300e95e52dc1) {
    thread function_9e28fc8cdb534043(end_point);
  }

  thread function_645f2b1bdcce4dcb(var_d524330523e6df2d);
  self waittill(#"movedone");

  if(isDefined(self.owner)) {
    self.owner playsoundtoplayer(config.var_8baa5c644ccac428, self.owner);
    self.owner function_879aef0a5fef56b5();

    if(config.var_b3093f0db5ff944f) {
      self.owner thread function_841d2b4e075390db(self.equipmentref, config.var_b3fccf95a8debd85);
    }

    self.owner callback::callback(#"hash_f3f0984b507a9abf", {
      #issuper: var_6b0ff39e7d4f5b5e, #Blade: self
    });
  }

  function_ec306b5d6546fcda();
}

function private function_879aef0a5fef56b5() {
  utility::function_7c10ea82c1e305b8("aether_blade_fx", "on");
  thread function_b8fff6f117b863ca();
}

function private function_b8fff6f117b863ca() {
  msg = utility::waittill_any_timeout(1, "death");

  if(isDefined(self)) {
    utility::function_7c10ea82c1e305b8("aether_blade_fx", "off");
  }
}

function private function_645f2b1bdcce4dcb(var_d524330523e6df2d) {
  self endon(#"death");
  self endon(#"movedone");
  frame_duration = level.framedurationseconds ?? 0.05;
  var_d2f2e2bc1f91f993 = var_d524330523e6df2d - frame_duration;

  while(var_d2f2e2bc1f91f993 > 0) {
    waitframe();
    end_point = function_663c0256aeaf0a70();

    if(!isDefined(end_point)) {
      function_3c5543bd93aa88dc();
      self delete();
    }

    self moveTo(end_point, var_d2f2e2bc1f91f993);
    var_d2f2e2bc1f91f993 -= frame_duration;
  }
}

function private function_663c0256aeaf0a70() {
  if(!isalive(self.owner)) {
    return;
  }

  var_82f0fb6dc1c89261 = self.owner gettagorigin("j_spineupper");

  if(!isDefined(var_82f0fb6dc1c89261)) {
    var_82f0fb6dc1c89261 = self.owner getcentroid();
  }

  return var_82f0fb6dc1c89261;
}

function private function_aa2c8c826e715283(player) {
  if(!isPlayer(player)) {
    return false;
  }

  if(utility::issharedfuncdefined(#"game", #"iscommonitemenabled")) {
    if(!utility::callsharedfunc(#"game", #"iscommonitemenabled")) {
      return false;
    }

    if(!(utility::issharedfuncdefined(#"game", #"hash_6a1940cb87219089") && utility::issharedfuncdefined(#"game", #"getitembundlenamefromref"))) {
      return false;
    }

    return true;
  }

  return false;
}

function private function_fc0a6fce020512e6(equipmentref, var_b3fccf95a8debd85) {
  if(!isDefined(equipmentref) || !isalive(self)) {
    return;
  }

  if(function_aa2c8c826e715283(self)) {
    itembundlename = utility::callsharedfunc(#"game", #"getitembundlenamefromref", equipmentref);

    if(!isDefined(itembundlename)) {
      return;
    }

    itembundle = getscriptbundle(itembundlename);
    fakeitem = spawnStruct();
    fakeitem.count = 1;
    fakeitem.type = itembundle.scriptable;
    self playsoundtoplayer(var_b3fccf95a8debd85, self);
    utility::callsharedfunc(#"game", #"hash_6a1940cb87219089", fakeitem, 0, 1);
  }
}

function private function_32638b6ad669f64e(ai_target, config) {
  if(!isent(ai_target)) {
    return ai_target.origin;
  }

  foreach(entry in config.var_33885a3a80c153a9) {
    assert(entry.targettag, "<dev string:x115>");
    end_point = ai_target gettagorigin(entry.targettag, 1);

    if(end_point) {
      break;
    }
  }

  if(!end_point) {
    end_point = config.var_c60872c6b35c3de8 ? ai_target getcentroid() : ai_target.origin;
  }

  return end_point;
}

function private function_841d2b4e075390db(equipmentref, var_b3fccf95a8debd85) {
  self endon(#"death");
  wait 3;

  while(self.isjuggernaut) {
    wait 1;
  }

  function_fc0a6fce020512e6(equipmentref, var_b3fccf95a8debd85);
}

function private function_dc74ffd3df2f7a80(params) {
  if(isDefined(params.objweapon) && isPlayer(params.eattacker) && params.objweapon.basename == "iw9_knifestab_mp" && params.objweapon.variantid == 3) {
    return function_b3307fd3bde0d19a(1, 1250, 1);
  }

  return -1;
}

function private function_7a0a17f1f5fd1061(var_d9318d5180092788, var_88fb636b3bb5bc3, var_244e33c25ff537e5, radius) {
  self endon(#"death");
  duration = int(2 / level.framedurationseconds);
  half_angle = var_244e33c25ff537e5 * 0.5;
  var_619ba3ed87436aba = radius;
  var_e6aff4471376f49 = var_d9318d5180092788 + var_88fb636b3bb5bc3 * var_619ba3ed87436aba;
  line(var_d9318d5180092788, var_e6aff4471376f49, (0, 1, 1), 0.75, 0, duration);
  var_63af0897fc76cdf = rotatevector(var_88fb636b3bb5bc3, (0, half_angle, 0));
  var_924b0911bd795087 = var_d9318d5180092788 + var_63af0897fc76cdf * var_619ba3ed87436aba;
  line(var_d9318d5180092788, var_924b0911bd795087, (1, 1, 0), 1, 0, duration);
  var_f416ac269568cd0e = rotatevector(var_88fb636b3bb5bc3, (0, half_angle * -1, 0));
  var_11769481694dbb4e = var_d9318d5180092788 + var_f416ac269568cd0e * var_619ba3ed87436aba;
  line(var_d9318d5180092788, var_11769481694dbb4e, (1, 1, 0), 1, 0, duration);
}

function private function_be8aeb2a9ff1293d(var_4473dc4711666f16, player_team, var_a9690b26964ab57a, target_radius) {
  var_7038c7cd7298e8d6 = getplayersinradius(var_4473dc4711666f16.origin, target_radius, 1000);
  var_187680ae35fe0639 = [];

  foreach(target in var_7038c7cd7298e8d6) {
    if(target.team == player_team || !player::isreallyalive(target)) {
      continue;
    }

    if(target == var_a9690b26964ab57a) {
      continue;
    }

    var_187680ae35fe0639[var_187680ae35fe0639.size] = target;
  }

  return var_187680ae35fe0639;
}