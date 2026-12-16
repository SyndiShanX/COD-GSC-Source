/********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_projectile_attack.gsc
********************************************************************************/

#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_9de97735f5f4d7e7;

function precache(aitypescriptbundle) {
  var_22e5e17527a4b653 = getscriptbundle("zombieaisettings:" + aitypescriptbundle.zombieaisetting);

  if(var_22e5e17527a4b653) {
    if(var_22e5e17527a4b653.var_8ca359012dd4e83d) {
      utility::add_fx("projectile_attack_impact_fx_" + (aitypescriptbundle.subclass ?? ""), var_22e5e17527a4b653.var_8ca359012dd4e83d);
    }

    if(var_22e5e17527a4b653.var_c8c53c9a16abe639) {
      utility::add_fx("player_hit_by_projectile_attack_fx_" + (aitypescriptbundle.subclass ?? ""), var_22e5e17527a4b653.var_c8c53c9a16abe639);
    }

    if(var_22e5e17527a4b653.var_330ddc30033da030) {
      utility::add_fx("projectile_attack_aoe_fx_" + (aitypescriptbundle.subclass ?? ""), var_22e5e17527a4b653.var_330ddc30033da030);
    }
  }
}

function function_dac9152f7581d586() {
  callback::get_template(self.animsetname) callback::add("out_playable_space", &out_playable_space);
  callback::get_template(self.animsetname) callback::add("in_playable_space", &in_playable_space);
}

function init(var_c51df670a8ae88e4) {
  thread function_b2edde8c99b8fffc();
  self._blackboard.var_3c7d7ae944556d92 = int(self.var_d6894f01a36b4ff3.var_26c04115883926d8 * 1000);
  self._blackboard.var_3c5a84e9442f3bd8 = int(self.var_d6894f01a36b4ff3.var_26e35715885f9ef2 * 1000);
  self._blackboard.var_d751dec818290f98 = self.var_d6894f01a36b4ff3.var_9d909c03fc59c1b1;
  self.var_7f8ab9bb9f4957fc = &function_2408adb3cab0c16c;

  if(!isDefined(self.var_577dec43cf1caedf)) {
    self.var_577dec43cf1caedf = 1;
  }

  self function_786bb6aa1b76c7ee("ranged_max_target_count", self.var_577dec43cf1caedf);
  self function_786bb6aa1b76c7ee("max_ranged_attack_dist", self.var_d6894f01a36b4ff3.var_d075c035f7081d2a);
  self function_786bb6aa1b76c7ee("max_ranged_attack_yaw", self.var_d6894f01a36b4ff3.var_8ffb67aee9307b70);

  if(isfunction(var_c51df670a8ae88e4)) {
    self.var_79254237aa6a1620 = var_c51df670a8ae88e4;
  }

  thread function_1c9c7adb7e3e3f69();
}

function function_156d3dd545c921f6(var_f1fbc291f2430b1e) {
  if(var_f1fbc291f2430b1e && (!isDefined(self.var_79254237aa6a1620) || self[[self.var_79254237aa6a1620]]())) {
    self function_f2df0257c63f229("disable_ranged_attack");
    return;
  }

  self function_786bb6aa1b76c7ee("disable_ranged_attack", 1);
}

function private out_playable_space(params) {
  function_156d3dd545c921f6(0);
}

function private in_playable_space(params) {
  function_156d3dd545c921f6(1);
}

function function_e6ba265070477d9c(target_ent) {
  assert(isDefined(self.grenadeweapon), "<dev string:x24>");
  self.var_acf8b972ccf4d256 = target_ent;
  asm::function_7256f5ba459c840b("ranged_attack_in");
}

function private function_b2edde8c99b8fffc() {
  self endon(#"death");

  while(true) {
    var_a9da764ea9556786 = utility::waittill_any_return("ranged_attack_enemy_start", "ranged_attack_point_start");
    function_e6ba265070477d9c(var_a9da764ea9556786 == "ranged_attack_enemy_start" ? self.enemy : undefined);
  }
}

function private function_1c9c7adb7e3e3f69() {
  self notify(#"hash_6807114a7bfe04c5");
  self endon(#"hash_6807114a7bfe04c5");
  self endon(#"death");

  while(true) {
    msg = utility::waittill_any_return("cancel_ranged_attack", "attach_projectile", "attach_projectile_left", "attach_projectile_right", "attach_projectile_left_right", "launch_projectile", "launch_projectile_left", "launch_projectile_right", "launch_projectile_left_right");

    if(msg == "cancel_ranged_attack") {
      continue;
    }

    if(self.var_d6894f01a36b4ff3.var_4d1ea9cb46a12ea6.size > 0) {
      var_d75eaefe66066143 = utility::array_random(self.var_d6894f01a36b4ff3.var_4d1ea9cb46a12ea6).modelname;
    }

    assert(var_d75eaefe66066143, "<dev string:x52>");
    var_2d27742912cc383c = undefined;
    var_eba7e04c672197f4 = undefined;
    var_53343bafd2f01581 = undefined;

    if(msg == "attach_projectile") {
      var_2d27742912cc383c = self.var_d6894f01a36b4ff3.projectileattachtag;
      self attach(var_d75eaefe66066143, var_2d27742912cc383c);
    } else if(msg == "attach_projectile_left") {
      var_eba7e04c672197f4 = self.var_d6894f01a36b4ff3.projectileattachtagleft;
      self attach(var_d75eaefe66066143, var_eba7e04c672197f4);
    } else if(msg == "attach_projectile_right") {
      var_53343bafd2f01581 = self.var_d6894f01a36b4ff3.projectileattachtagright;
      self attach(var_d75eaefe66066143, var_53343bafd2f01581);
    } else if(msg == "attach_projectile_left_right") {
      var_eba7e04c672197f4 = self.var_d6894f01a36b4ff3.projectileattachtagleft;
      var_53343bafd2f01581 = self.var_d6894f01a36b4ff3.projectileattachtagright;
      self attach(var_d75eaefe66066143, var_eba7e04c672197f4);
      self attach(var_d75eaefe66066143, var_53343bafd2f01581);
    }

    if(var_2d27742912cc383c || var_eba7e04c672197f4 || var_53343bafd2f01581) {
      msg = utility::waittill_any_return("cancel_ranged_attack", "launch_projectile", "launch_projectile_left", "launch_projectile_right", "launch_projectile_left_right");
    }

    if(msg == "cancel_ranged_attack") {
      if(var_2d27742912cc383c) {
        self detach(var_d75eaefe66066143, var_2d27742912cc383c);
      }

      if(var_eba7e04c672197f4) {
        self detach(var_d75eaefe66066143, var_eba7e04c672197f4);
      }

      if(var_53343bafd2f01581) {
        self detach(var_d75eaefe66066143, var_53343bafd2f01581);
      }

      continue;
    }

    if(msg == "launch_projectile") {
      fire_projectile(self.var_d6894f01a36b4ff3.projectileattachtag, var_d75eaefe66066143, isDefined(var_2d27742912cc383c));
      continue;
    }

    if(msg == "launch_projectile_left") {
      fire_projectile(self.var_d6894f01a36b4ff3.projectileattachtagleft, var_d75eaefe66066143, isDefined(var_eba7e04c672197f4));
      continue;
    }

    if(msg == "launch_projectile_right") {
      fire_projectile(self.var_d6894f01a36b4ff3.projectileattachtagright, var_d75eaefe66066143, isDefined(var_53343bafd2f01581));
      continue;
    }

    if(msg == "launch_projectile_left_right") {
      fire_projectile(self.var_d6894f01a36b4ff3.projectileattachtagleft, var_d75eaefe66066143, isDefined(var_eba7e04c672197f4));
      fire_projectile(self.var_d6894f01a36b4ff3.projectileattachtagright, var_d75eaefe66066143, isDefined(var_53343bafd2f01581));
    }
  }
}

function private fire_projectile(var_2d27742912cc383c, var_d75eaefe66066143, var_649f7b559d196c45) {
  start_pos = self gettagorigin(var_2d27742912cc383c);
  var_8e8fd07295c44b43 = coordtransformtranspose(start_pos, self.origin, self.angles);
  var_e1b150b361aa0993 = isent(self.var_acf8b972ccf4d256) ? self.var_acf8b972ccf4d256 : undefined;
  var_b72bd3384fc872f5 = self.grenadeweapon.var_4b34df4cbe697f89;
  var_267d01d2be2d145 = self function_d5e40e88a4ac1386(self.grenadeweapon, var_e1b150b361aa0993, 0, 0, self.var_d6894f01a36b4ff3.var_119fef101c0ce9fd, self.var_d6894f01a36b4ff3.var_aa57d9825605b34b, self.var_d6894f01a36b4ff3.var_5e7bfcf78c63144b, var_8e8fd07295c44b43, self.var_d6894f01a36b4ff3.var_b5ff4d8a226be5fc, var_b72bd3384fc872f5);

  if(!isDefined(var_267d01d2be2d145)) {
    var_267d01d2be2d145 = self._blackboard.var_c894b0896ac6f7d;
  }

  projectile = magicgrenademanual(self.grenadeweapon, start_pos, var_267d01d2be2d145, self.var_d6894f01a36b4ff3.var_f3ce124063bf11bf, self);
  projectile.angles = self gettagangles(var_2d27742912cc383c);
  projectile.owner = self;

  if(var_649f7b559d196c45) {
    self detach(var_d75eaefe66066143, var_2d27742912cc383c);
  }

  if(var_d75eaefe66066143) {
    projectile setModel(var_d75eaefe66066143);
  }

  params = spawnStruct();
  params.var_e1b150b361aa0993 = var_e1b150b361aa0993;
  params.projectile = projectile;
  callback::callback("projectile_fired", params);

  if(self.var_d6894f01a36b4ff3.var_8ca359012dd4e83d) {
    projectile thread function_d6377d7a67814321(self);
  }

  if(self.var_d6894f01a36b4ff3.var_c8c53c9a16abe639 || callback::exists_any("on_projectile_player_impact")) {
    projectile thread function_29494a18bd3990aa(self);
  }

  if(self.var_d6894f01a36b4ff3.var_18fc8730079bfe71 || callback::exists_any("on_projectile_world_impact")) {
    projectile thread function_ca4a8f0725d5788e(self);
  }

  if(callback::exists_any("on_projectile_ai_impact")) {
    projectile thread function_9015f6bc352ca61b(self);
  }

  if(self.var_d6894f01a36b4ff3.var_a5fe8b20361922d9) {
    projectile thread function_5420da72358c8f49(self);
  }

  var_ad1efe5e8f84b51c = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_7502a7ba1077f41a));
  self function_786bb6aa1b76c7ee("ranged_attack_time", gettime() + var_ad1efe5e8f84b51c);

  if(isPlayer(var_e1b150b361aa0993)) {
    var_e1b150b361aa0993 function_884711fc94b10261();
    var_e1b150b361aa0993 function_a58e1bd7ca9f6222("ranged_attack");
    projectile thread function_b56b9dc4beab6efc(var_e1b150b361aa0993);
  }
}

function private function_d6377d7a67814321(ai) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  fx_id = "projectile_attack_impact_fx_" + (ai.subclass ?? "");
  self waittill(#"explode", position, var_4cd1a139c1b0c2b7);
  var_c8c8646dd475f0d5 = utility::getfx(fx_id);

  if(var_c8c8646dd475f0d5) {
    normal = isvector(var_4cd1a139c1b0c2b7) ? var_4cd1a139c1b0c2b7 : undefined;
    playFX(var_c8c8646dd475f0d5, position, undefined, normal);
  }

  if(isDefined(self) && self isscriptable() && self getscriptablehaspart("projectile") && self getscriptableparthasstate("projectile", "explode")) {
    self setscriptablepartstate("projectile", "explode");
  }
}

function private function_29494a18bd3990aa(ai) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");

  if(self.var_d6894f01a36b4ff3.var_18fc8730079bfe71) {
    fx_id = "player_hit_by_projectile_attack_fx_" + (ai.subclass ?? "");
  }

  self waittill(#"projectile_impact_player", hitent);

  if(isPlayer(hitent)) {
    if(isalive(ai)) {
      params = spawnStruct();
      params.player = hitent;
      ai callback::callback("on_projectile_player_impact", params);
    }

    if(fx_id) {
      var_8ab1075a0b3d7327 = utility::getfx(fx_id);

      if(isDefined(var_8ab1075a0b3d7327)) {
        playfxontagforclients(var_8ab1075a0b3d7327, hitent, "j_head", hitent);
      }
    }
  }
}

function private function_9015f6bc352ca61b(ai) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  self waittill(#"hash_e50b8c40b03d37fc", hitent);

  if(isai(hitent)) {
    if(isalive(ai)) {
      params = spawnStruct();
      params.ai = hitent;
      ai callback::callback("on_projectile_ai_impact", params);
    }
  }
}

function private function_ca4a8f0725d5788e(ai) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  self endon(#"projectile_impact_player");
  weapon = ai.grenadeweapon;
  impact_radius = ai.var_d6894f01a36b4ff3.var_2e336f378c709a8c;
  impact_damage = ai.var_d6894f01a36b4ff3.var_597b49917a1fdb2b;
  var_343a3af8e080d16 = ai.var_d6894f01a36b4ff3.var_18fc8730079bfe71;
  self waittill(#"explode", position);

  if(function_9a54967c9bcaecfe()) {
    sphere(position, impact_radius, (1, 0, 1));
  }

  if(isalive(ai)) {
    params = spawnStruct();
    params.position = position;
    ai callback::callback("on_projectile_world_impact", params);
  }

  if(var_343a3af8e080d16) {
    nearby_players = getplayersinradius(position, impact_radius, impact_radius, 1);

    foreach(player in nearby_players) {
      if(isalive(player) && player.team != ai.team) {
        if(player.var_b6f2224be9ed1a1b) {
          continue;
        }

        player dodamage(impact_damage, position, ai, self, "MOD_GRENADE_SPLASH", weapon);

        if(function_9a54967c9bcaecfe()) {
          print3d(position, "<dev string:x88>" + distance(player.origin, position), (1, 0, 1));
          line(position, player.origin, (1, 0, 1));
        }
      }
    }
  }
}

function private function_5420da72358c8f49(ai) {
  var_214c3172c38db1f0 = undefined;

  if(isDefined(ai.var_d6894f01a36b4ff3.var_330ddc30033da030)) {
    var_214c3172c38db1f0 = utility::getfx("projectile_attack_aoe_fx_" + (ai.subclass ?? ""));
  }

  var_7d43ccfa569e3184 = ai.var_d6894f01a36b4ff3.var_d056f76334001aa2;
  var_3729646e316982f = ai.var_d6894f01a36b4ff3.var_3146511ad5c396b4 * 1000;
  var_9281b47469dec227 = ai.var_d6894f01a36b4ff3.var_9290db4e037c4d68;
  var_5e1384407d4ff629 = ai.var_d6894f01a36b4ff3.var_939025f7b9733f30 ?? 0;
  var_5b62822556e32f3d = ai.var_d6894f01a36b4ff3.var_9cb5633420c55892 ?? 0;
  var_1fa92d6012a155f9 = ai.var_d6894f01a36b4ff3.var_84cc0e75d887688 ?? 0;
  var_801c6fe01369ad7b = ai.var_d6894f01a36b4ff3.var_7cfca8430001e89a ?? 0;
  var_afecf3b1b8736f27 = ai.var_d6894f01a36b4ff3.var_88172cbbe1d769d9;
  var_fe1bc007faaf6a7e = ai.var_d6894f01a36b4ff3.var_113ba715ab2b17fb * 1000;
  var_f91dc04f9778c66b = ai.var_d6894f01a36b4ff3.var_ba9c84f836d77c58;
  ai_team = ai.team;

  if(var_5e1384407d4ff629 > 0) {
    var_3a1a36f27eaef261 = 1000;
    var_5e1384407d4ff629 /= 1000;
    var_1fa92d6012a155f9 *= 1000;
  } else {
    var_3a1a36f27eaef261 = (var_9281b47469dec227 - 0.2) * 1000;
  }

  self waittill(#"explode", position);
  var_c1d267c4624f01e6 = getclosestpointonnavmesh(position);

  if(isDefined(var_c1d267c4624f01e6) && distance2dsquared(position, var_c1d267c4624f01e6) < squared(50)) {
    height_delta = position[2] - var_c1d267c4624f01e6[2];

    if(height_delta < 100 && height_delta > -20) {
      curr_time = gettime();

      if(!isDefined(ai.var_fa2831c7ae90426)) {
        ai.var_fa2831c7ae90426 = [];
      }

      if(!isDefined(ai.var_b217c3c0f5102061)) {
        ai.var_b217c3c0f5102061 = 0;
      }

      var_ac174c69d31e27ff = squared(var_7d43ccfa569e3184 * 0.5);
      var_99722385af344175 = 0;

      foreach(aoe in ai.var_fa2831c7ae90426) {
        if(curr_time - aoe.time < 500 && distancesquared(aoe.pos, var_c1d267c4624f01e6) < var_ac174c69d31e27ff) {
          return;
        }
      }

      ai.var_b217c3c0f5102061++;
      id = ai.var_b217c3c0f5102061;
      ai.var_fa2831c7ae90426[ai.var_fa2831c7ae90426.size] = {
        #pos: var_c1d267c4624f01e6, #time: curr_time, #id: id
      };

      if(isDefined(var_214c3172c38db1f0)) {
        playFX(var_214c3172c38db1f0, var_c1d267c4624f01e6);
      }

      if(isDefined(ai.var_d6894f01a36b4ff3.var_a927c04769ac2a83) && isDefined(ai.var_d6894f01a36b4ff3.var_ecc588f801488bbd)) {
        var_34152118ab3ec135 = spawnscriptable(ai.var_d6894f01a36b4ff3.var_a927c04769ac2a83, var_c1d267c4624f01e6);
        var_ca486f123d98111b = ai.var_d6894f01a36b4ff3.var_ecc588f801488bbd;
        var_34152118ab3ec135 setscriptablepartstate(var_ca486f123d98111b, "on");
      }

      if(isDefined(ai)) {
        attacker = ai;
      } else {
        script_origin = utility::spawn_script_origin(var_c1d267c4624f01e6);
        script_origin.team = ai_team;
        attacker = script_origin;
      }

      if(var_801c6fe01369ad7b > 0 && utility::issharedfuncdefined(#"shockstick", #"shockstick_applyhaywire")) {
        shockdata = function_327197455e717e13(var_801c6fe01369ad7b, attacker, var_c1d267c4624f01e6);
      }

      if(var_5e1384407d4ff629 > 0) {
        var_14a2aaf14e9a5fe2 = var_c1d267c4624f01e6 + (0, 0, var_5b62822556e32f3d);
      }

      if(function_9a54967c9bcaecfe()) {
        cylinder(var_c1d267c4624f01e6 - (0, 0, 50), var_c1d267c4624f01e6 + (0, 0, 50), var_7d43ccfa569e3184, (1, 1, 0), 0, int(var_3729646e316982f / getframeduration()));
      }

      end_time = curr_time + var_3729646e316982f;

      while(true) {
        var_48ee71281f56f926 = curr_time;
        curr_time = gettime();

        if(curr_time > end_time) {
          break;
        }

        affected_players = function_d63fe6a4c08ba6f5(var_c1d267c4624f01e6, var_7d43ccfa569e3184, 50, 1);
        var_cfa9f54569c2398a = vehicle_getarrayinradius(var_c1d267c4624f01e6, var_7d43ccfa569e3184, 50);
        var_de06b7f0de9e70e4 = arraycombine(affected_players, var_cfa9f54569c2398a);

        if(var_5e1384407d4ff629 > 0) {
          if(!isDefined(var_e15fe39f8e92dd68)) {
            var_e15fe39f8e92dd68 = 0;
          }

          delta_time = curr_time - var_48ee71281f56f926;

          if(delta_time > 0 && curr_time >= var_99722385af344175) {
            var_e15fe39f8e92dd68 += var_5e1384407d4ff629 * delta_time;

            if(var_e15fe39f8e92dd68 > var_7d43ccfa569e3184) {
              var_e15fe39f8e92dd68 = 0;
              var_99722385af344175 = curr_time + var_1fa92d6012a155f9;
            }
          }

          if(function_9a54967c9bcaecfe()) {
            cylinder(var_c1d267c4624f01e6, var_14a2aaf14e9a5fe2, var_e15fe39f8e92dd68, (1, 0, 0));
          }

          var_de06b7f0de9e70e4 = function_76f94c57be994d1b(var_de06b7f0de9e70e4, var_14a2aaf14e9a5fe2, var_e15fe39f8e92dd68, var_48ee71281f56f926);
        }

        if(!isDefined(var_e15fe39f8e92dd68) || var_e15fe39f8e92dd68 > 0) {
          foreach(ent in var_de06b7f0de9e70e4) {
            if(isalive(ent) && ent.team != ai_team && (!isDefined(ent.var_d0bb07a3110d2207) || curr_time - ent.var_d0bb07a3110d2207 > var_3a1a36f27eaef261)) {
              if(ent.var_b6f2224be9ed1a1b) {
                continue;
              }

              if(!isDefined(ent.var_d0bb07a3110d2207) || ent.var_d0bb07a3110d2207 + var_fe1bc007faaf6a7e < curr_time) {
                ent.var_3153de7deda6913 = curr_time;
              }

              var_f5083990158cc8b = curr_time - ent.var_3153de7deda6913;
              var_69bfe2e847e6040b = undefined;

              foreach(pair in var_afecf3b1b8736f27) {
                if((!isDefined(pair.var_a95ee436898b4a2f) || pair.var_a95ee436898b4a2f * 1000 <= var_f5083990158cc8b) && (!isDefined(var_69bfe2e847e6040b.var_a95ee436898b4a2f) || pair.var_a95ee436898b4a2f > var_69bfe2e847e6040b.var_a95ee436898b4a2f)) {
                  var_69bfe2e847e6040b = pair;
                }
              }

              var_7e4b9f5c15199a83 = var_69bfe2e847e6040b.damagetick;
              ent.var_d0bb07a3110d2207 = curr_time;

              if(var_7e4b9f5c15199a83 > 0) {
                ent dodamage(var_7e4b9f5c15199a83, var_c1d267c4624f01e6, attacker, undefined, "MOD_GRENADE_SPLASH", "<explicitweaponnone>", undefined, undefined, 2);
              }

              if(isPlayer(ent)) {
                if(isDefined(shockdata)) {
                  shockdata thread[[utility::getsharedfunc(#"shockstick", #"shockstick_applyhaywire")]](ent, shockdata.weapon, 0);
                }

                if(isDefined(var_f91dc04f9778c66b)) {
                  pbgpostfxbundlestart(ent, var_f91dc04f9778c66b);
                }
              }

              if(function_9a54967c9bcaecfe()) {
                print3d(position, "<dev string:x88>" + distance(ent.origin, var_c1d267c4624f01e6), (1, 0, 0));
                line(var_c1d267c4624f01e6, ent.origin, (1, 0, 0), 0, int(var_3729646e316982f / getframeduration()));
              }
            }
          }
        }

        if(var_5e1384407d4ff629 > 0) {
          waitframe();
          continue;
        }

        wait var_9281b47469dec227;
      }

      if(isDefined(script_origin)) {
        script_origin delete();
        script_origin = undefined;
      }

      if(isDefined(var_34152118ab3ec135) && isDefined(var_ca486f123d98111b)) {
        var_34152118ab3ec135 setscriptablepartstate(var_ca486f123d98111b, "off");
        var_34152118ab3ec135 freescriptable();
      }

      if(isDefined(ai)) {
        if(ai.var_fa2831c7ae90426.size == 1) {
          ai.var_fa2831c7ae90426 = [];
          return;
        }

        var_201c9795333e6092 = -1;

        foreach(idx, aoe in ai.var_fa2831c7ae90426) {
          if(aoe.id == id) {
            var_201c9795333e6092 = idx;
          }
        }

        if(var_201c9795333e6092 >= 0) {
          ai.var_fa2831c7ae90426[var_201c9795333e6092] = undefined;

          if(isint(var_201c9795333e6092)) {
            function_cdc669dbc8ea2101(ai.var_fa2831c7ae90426);
          }
        }
      }
    }
  }
}

function private function_76f94c57be994d1b(entities, var_a210b94b62c1b99b, var_e15fe39f8e92dd68, var_48ee71281f56f926) {
  var_de06b7f0de9e70e4 = [];

  foreach(ent in entities) {
    if(ent.var_d0bb07a3110d2207 == var_48ee71281f56f926) {
      continue;
    }

    var_ee7375312c0cb1f = ent getboundshalfsize();
    var_829db0e0eb1bd6ca = var_a210b94b62c1b99b - ent.origin;

    if(var_829db0e0eb1bd6ca[2] < 0 || var_829db0e0eb1bd6ca[2] > var_ee7375312c0cb1f[2] * 2) {
      continue;
    } else {
      var_9612e55d981ec3c6 = length2d(var_829db0e0eb1bd6ca);

      if(abs(var_9612e55d981ec3c6 - var_e15fe39f8e92dd68) > var_ee7375312c0cb1f[0]) {
        continue;
      }
    }

    var_de06b7f0de9e70e4[var_de06b7f0de9e70e4.size] = ent;
  }

  return var_de06b7f0de9e70e4;
}

function private function_327197455e717e13(shockduration, owner, pos) {
  shockdata = spawnStruct();

  if(utility::issharedfuncdefined(#"equipment", #"getequipmenttableinfo")) {
    shockdata.tableinfo = [[utility::getsharedfunc(#"equipment", #"getequipmenttableinfo")]]("equip_shockstick");
  }

  shockdata.owner = owner;
  shockdata.team = isDefined(self.var_bd22ba6c600a23a3) ? self.var_bd22ba6c600a23a3.team : self.team;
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

function private function_b56b9dc4beab6efc(player) {
  self waittill(#"death");

  if(isDefined(player)) {
    player function_88a6736ac53d2a25();
    player function_31d0b50675d9d6e("ranged_attack");
  }
}

function private delay_endon(string) {
  self waittill(string);
  waitframe();
  self notify("delay_" + string);
}

function private function_2408adb3cab0c16c(idamage, eattacker, objweapon, smeansofdeath, vpoint) {
  if(eattacker.grenadeweapon && objweapon == eattacker.grenadeweapon) {
    if(eattacker.var_d6894f01a36b4ff3.var_794ee7b60b0d8ed5 && isDefined(eattacker.var_ced508e717e4c5d7)) {
      idamage = int(ceil(idamage * eattacker.var_ced508e717e4c5d7));

      if(eattacker.var_7977644af14eab4e) {
        idamage = minint(idamage, eattacker.maxdamagecap);
      }
    } else if(isDefined(eattacker.var_ed7e32b499cce4e0)) {
      idamage = eattacker.var_ed7e32b499cce4e0;
    }
  }

  return idamage;
}

function private function_9a54967c9bcaecfe() {
  if(getdvarint(@ "hash_44138f06f812e1f7", 0) > 0) {
    return 1;
  }

  return 0;
}

# /