/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4e131720d70aa378.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_abom\zombie_abom_metabones;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_ce58d65bf2615c99;

function function_c3efc774d7b1d266(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("abom_beam_fx", settings.beamfx);
  }
}

function function_6fa5f0b47cc14ae0() {
  callback::add(#"on_ai_killed", &function_db44c39fad9647);
  thread function_9da93a97dd825327();
  thread function_84a4867977a3607b();
  self.var_7cd2a9178d92be44 = [];

  for(var_e8b483d049d7276b = 0; var_e8b483d049d7276b <= 2; var_e8b483d049d7276b++) {
    self.var_7cd2a9178d92be44[var_e8b483d049d7276b] = spawn("script_model", (0, 0, 0));
    self.var_7cd2a9178d92be44[var_e8b483d049d7276b] setModel(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5a6e0a21bfa8935d);
    self.var_7cd2a9178d92be44[var_e8b483d049d7276b] utility::function_7c10ea82c1e305b8("beam_tip", "off");
    thread utility::delete_on_death(self.var_7cd2a9178d92be44[var_e8b483d049d7276b]);
  }

  self.var_7510382f5bd18e6e = [];
  self.var_80a2b3edd3d43109 = [];
  self.var_80a2b3edd3d43109[0] = "tag_fx_head_le_throat";
  self.var_80a2b3edd3d43109[1] = "tag_fx_head_center_throat";
  self.var_80a2b3edd3d43109[2] = "tag_fx_head_ri_throat";
  self.var_ad197ca11c039e90 = [];
  self.aimyawspeed = 10;
  self.var_e834bac54dd3efaa = 10;
  self.var_4bce31da81afb507 = 20;
  var_a532b7321c6f7d24 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_44c46d9db2a65ba8 * 1000;
  self function_786bb6aa1b76c7ee("beam_attack_cooldown", var_a532b7321c6f7d24);
  self function_786bb6aa1b76c7ee("beam_unreachable_cooldown", 5000);

  function_d0a88666aaee23d4();
}

function private function_b893a9e913cea804(entity, var_90ec0886f9ccf215, var_29a127c04ade1da1, var_a0684ccb4c773bce) {
  var_f170b524015f6863 = 9 + var_29a127c04ade1da1 * 2;

  if(isai(var_90ec0886f9ccf215) && isDefined(var_90ec0886f9ccf215.maxhealth)) {
    var_f170b524015f6863 = max(var_90ec0886f9ccf215.maxhealth * 0.1, var_f170b524015f6863 * 2);

    if(var_a0684ccb4c773bce) {
      if(!self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ffb9d09ce59952d3) {
        var_f170b524015f6863 *= 3;
      }
    }

    if(var_90ec0886f9ccf215.aicategory == "boss") {
      return 0;
    }

    if(self.var_e2fce82443c7cf79 && var_90ec0886f9ccf215.aicategory == "hvt") {
      return 0;
    }
  } else if(isPlayer(var_90ec0886f9ccf215)) {
    var_f170b524015f6863 = int(var_f170b524015f6863 * getdvarfloat(@ "hash_801a4981ce836d30", 1) * self.var_ced508e717e4c5d7);
  }

  return var_f170b524015f6863;
}

function function_6a45376d254099c2(asmname, statename, tostatename, params) {
  if(!isalive(self.enemy)) {
    return true;
  }

  if(!math::is_point_in_front(self.enemy.origin)) {
    function_4f22c055483197a2();

    function_ba3b0c32f8e1d7a1("<dev string:x24>");

    return true;
  }

  if(distance2dsquared(self.enemy.origin, self.origin) < squared(self.melee_range)) {
    function_ba3b0c32f8e1d7a1("<dev string:x40>");

    self.var_7635bb4a20511dc2 = 1;
    return true;
  }

  var_d1bc21baf5f18f5d = gettime() - (self.var_bd9ea91ada6cf30e ?? 0);
  var_dbd9297690831d63 = getdvarint(@ "hash_7c663c1d1f1b1fab", 6000);

  if(var_dbd9297690831d63 > 0 && var_d1bc21baf5f18f5d > var_dbd9297690831d63) {
    function_ba3b0c32f8e1d7a1("<dev string:x65>");

    return true;
  }

  var_6d6c4722e727c7d2 = gettime() - (self.var_a9983e721f3b21c2 ?? 0);
  var_21f91b943e9027a5 = getdvarint(@ "hash_5a02ebc4afef300d", 3000);

  if(var_21f91b943e9027a5 > 0 && var_6d6c4722e727c7d2 > var_21f91b943e9027a5) {
    function_ba3b0c32f8e1d7a1("<dev string:x82>");

    if(!isDefined(self.var_a9983e721f3b21c2) || self.var_a9983e721f3b21c2 < self.var_bd9ea91ada6cf30e) {
      self.var_7635bb4a20511dc2 = 1;
    }

    return true;
  }

  var_3270f9ea5133e8e4 = self function_7d4e091be39f0a40();

  if(function_de2fd9123b8c2eaa() && isDefined(var_3270f9ea5133e8e4)) {
    function_ba3b0c32f8e1d7a1("<dev string:xa3>", var_3270f9ea5133e8e4);
    line(self.origin, self function_7d4e091be39f0a40(), (1, 1, 0));
  }

  if(isDefined(var_3270f9ea5133e8e4) && !math::is_point_in_front(var_3270f9ea5133e8e4)) {
    function_ba3b0c32f8e1d7a1("<dev string:xab>");

    return true;
  }

  return false;
}

function private function_9da93a97dd825327() {
  self endon(#"death");

  while(true) {
    self waittill(#"beam_attack_intro_start");
    utility::function_32b24db3127bff40("beam_tell", "beam_tell_on");
    self waittill(#"beam_attack_intro_end");
    utility::function_32b24db3127bff40("beam_tell", "beam_tell_off");
  }
}

function private function_84a4867977a3607b() {
  self endon(#"death");

  while(true) {
    self waittill(#"beam_attack_loop_start");

    if(self getaiblackboarddynamic("in_beam_attack")) {
      self.var_bd9ea91ada6cf30e = gettime();
      self function_786bb6aa1b76c7ee("beam_unreachable_cooldown", 5000);
      self.var_7635bb4a20511dc2 = undefined;

      if(isDefined(self.enemy)) {
        self getenemyinfo(self.enemy);
      }

      thread beam_attack_loop();
      thread function_c0141e7b7dc00fa4();
    }
  }
}

function private beam_attack_loop() {
  self endon(#"death");
  self endon(#"beam_attack_loop_finished");
  var_4d1ae168acdc2749 = 0;
  var_7a3fe8de34f6cc00 = self.enemy;
  var_edc8166d4b6fb9a7 = 0;
  var_a1abee9062687674 = [(0, 0, 0), (0, 0, 0), (0, 0, 0)];
  var_7a8c168bf4869367 = [(0, 0, 0), (0, 0, 0), (0, 0, 0)];
  round_number = zombie_utils::function_4bf8f8029470b1a();
  var_255fcf4526cbba4e = 10 + clamp(math::remap(round_number, 20, 30, 0, 25), 0, 25);
  var_84ddbccc7b4142cf = 90;
  var_1eba9c6d8c04574e = [];

  while(true) {
    var_7a3fe8de34f6cc00 = self.enemy;
    var_23a7ec979fd4a84c = var_84ddbccc7b4142cf;

    if(isDefined(self.var_72df982c7ce5d440)) {
      var_23a7ec979fd4a84c = self.var_72df982c7ce5d440;
    }

    round_number = zombie_utils::function_4bf8f8029470b1a();
    var_24a955ee1b17ef8d = math::remap(round_number, 20, 50, 0, 1);
    var_2315701dfa5d6fa = gettime() - (self.var_a9983e721f3b21c2 ?? 0);
    var_1a62a844e13541e2 = 5000;

    if(var_2315701dfa5d6fa > var_1a62a844e13541e2) {
      var_24a955ee1b17ef8d = 1;
    }

    self.aimyawspeed = 10 + clamp(var_24a955ee1b17ef8d, 0, 1) * 150;
    var_273d51c17a5acf2 = self.var_89cc06fcebe201a1;
    var_ff29647ec96056ce = self.var_80a2b3edd3d43109[1];
    var_cbae022e329d2a51 = self gettagangles(var_ff29647ec96056ce);
    var_cbae022e329d2a51 = (0, var_cbae022e329d2a51[1], 0);
    var_f06c3d8143b76949 = self gettagorigin(var_ff29647ec96056ce);
    var_9caf1b67e1505c8b = anglesToForward(var_cbae022e329d2a51);
    var_110dce6d38f582a6 = function_35c19e0bf9b095b8();
    var_16af507c59384dee = [];

    for(var_e5df84b3a2ddf25a = 1; var_e5df84b3a2ddf25a < var_110dce6d38f582a6.size; var_e5df84b3a2ddf25a++) {
      var_16af507c59384dee[var_16af507c59384dee.size] = var_110dce6d38f582a6[var_e5df84b3a2ddf25a];
    }

    var_255e71c65c58ca89 = [];

    if(var_16af507c59384dee.size > 0 && isDefined(var_7a3fe8de34f6cc00)) {
      var_f5a54be6309fdc1a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_76982f709c010e9 ?? 250;
      var_1ecb4d67846f3df8 = physics_querypoint(var_7a3fe8de34f6cc00.origin, var_f5a54be6309fdc1a, physics_createcontents(["physicscontents_characterproxy"]), [self, var_7a3fe8de34f6cc00], "physicsquery_all");

      foreach(potential_target in var_1ecb4d67846f3df8) {
        if(var_16af507c59384dee.size <= 0) {
          break;
        }

        target_ent = potential_target["entity"];

        if(!isalive(target_ent) || target_ent.team == self.team) {
          continue;
        }

        var_92f1d2ef5d2607 = math::function_84e592007021cc09(target_ent.origin - self.origin, var_9caf1b67e1505c8b);

        if(var_92f1d2ef5d2607) {
          if(arraycontains(var_16af507c59384dee, 2)) {
            var_16af507c59384dee = arrayremove(var_16af507c59384dee, 2);
            var_255e71c65c58ca89[2] = target_ent;
          }
        } else if(arraycontains(var_16af507c59384dee, 0)) {
          var_16af507c59384dee = arrayremove(var_16af507c59384dee, 0);
          var_255e71c65c58ca89[0] = target_ent;
        }

        function_ba3b0c32f8e1d7a1("<dev string:xc9>" + (var_92f1d2ef5d2607 ? "<dev string:xd3>" : "<dev string:xd9>"), target_ent.origin + (0, 0, 70));
      }
    }

    var_f95ec756d83d87c8 = var_110dce6d38f582a6[0];

    foreach(var_e8b483d049d7276b in var_110dce6d38f582a6) {
      var_dc69dd01be7a0cd6 = undefined;
      var_52fb69a88bc5c9b3 = var_e8b483d049d7276b == var_f95ec756d83d87c8;

      if(var_52fb69a88bc5c9b3 || isDefined(var_255e71c65c58ca89[var_e8b483d049d7276b])) {
        target_ent = var_52fb69a88bc5c9b3 ? var_7a3fe8de34f6cc00 : var_255e71c65c58ca89[var_e8b483d049d7276b];
        var_dc69dd01be7a0cd6 = function_67b74f762e331631(var_a1abee9062687674[var_e8b483d049d7276b], target_ent, var_e8b483d049d7276b, var_52fb69a88bc5c9b3, var_cbae022e329d2a51, var_f06c3d8143b76949, var_23a7ec979fd4a84c, var_255fcf4526cbba4e);
      } else {
        var_dc69dd01be7a0cd6 = var_a1abee9062687674[var_f95ec756d83d87c8];
      }

      var_a1abee9062687674[var_e8b483d049d7276b] = function_760bace0ade9b0b0(var_a1abee9062687674[var_e8b483d049d7276b], var_dc69dd01be7a0cd6);
      var_7a8c168bf4869367[var_e8b483d049d7276b] = function_fd2c98f631ee19f9(var_a1abee9062687674[var_e8b483d049d7276b], var_cbae022e329d2a51, var_f06c3d8143b76949, var_273d51c17a5acf2);
    }

    var_d19284fb67f3e09b = [];
    var_3a13dbe5f9e2617a = [];
    var_f643d05a1eb01ec0 = [];
    current_time = gettime();
    assert(isDefined(self.var_7cd2a9178d92be44));

    for(var_c2bc3198f340a103 = 0; var_c2bc3198f340a103 <= 2; var_c2bc3198f340a103++) {
      if(zombie_abom_metabones::function_a8e3c474f908cbab(self, var_c2bc3198f340a103)) {
        source_pos = self gettagorigin(self.var_80a2b3edd3d43109[var_c2bc3198f340a103]);
        end_pos = undefined;
        var_42d66caabe0b20db = trace::ray_trace(self getcentroid(), source_pos);
        var_925c7adfed1216b4 = var_42d66caabe0b20db["fraction"] < 1;

        if(var_925c7adfed1216b4) {
          end_pos = source_pos;
        } else {
          var_42d66caabe0b20db = trace::ray_trace(source_pos, var_7a8c168bf4869367[var_c2bc3198f340a103]);
          end_pos = var_7a8c168bf4869367[var_c2bc3198f340a103];
          var_e87806c43847a66b = physics_getsurfacetypefromflags(var_42d66caabe0b20db["surfaceflags"]);
          stringsurfacename = var_e87806c43847a66b["name"];

          if(isstartstr(stringsurfacename, "surftype_water")) {
            var_42d66caabe0b20db = trace::ray_trace(var_42d66caabe0b20db["position"], var_7a8c168bf4869367[var_c2bc3198f340a103]);
          }

          var_925c7adfed1216b4 = var_42d66caabe0b20db["fraction"] < 1;

          if(var_925c7adfed1216b4) {
            end_pos = var_42d66caabe0b20db["position"];
          }
        }

        var_d608a6a96dfb440 = self.var_7cd2a9178d92be44[var_c2bc3198f340a103] getscriptablepartstate("beam_tip") == "off";

        if(var_d608a6a96dfb440 || var_925c7adfed1216b4 != self.var_ad197ca11c039e90[var_c2bc3198f340a103]) {
          if(var_925c7adfed1216b4) {
            self.var_7cd2a9178d92be44[var_c2bc3198f340a103] utility::function_7c10ea82c1e305b8("beam_tip", "hit");
          } else {
            self.var_7cd2a9178d92be44[var_c2bc3198f340a103] utility::function_7c10ea82c1e305b8("beam_tip", "hit_nothing");
          }
        }

        var_90ec0886f9ccf215 = var_42d66caabe0b20db["entity"];

        if(isDefined(var_90ec0886f9ccf215)) {
          self.var_a9983e721f3b21c2 = current_time;
          entnum = var_90ec0886f9ccf215 getentitynumber();

          if(!isDefined(var_3a13dbe5f9e2617a[entnum])) {
            var_3a13dbe5f9e2617a[entnum] = 1;
          }

          var_f643d05a1eb01ec0[entnum] = var_90ec0886f9ccf215;
        }

        self.var_ad197ca11c039e90[var_c2bc3198f340a103] = var_925c7adfed1216b4;
        var_d19284fb67f3e09b[var_c2bc3198f340a103] = end_pos;

        if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_986a17b1124ae7b1) {
          var_ad9d8ca78535f0c6 = 5;
          var_2a51ba6ec942e424 = end_pos - source_pos;
          var_273d51c17a5acf2 = length(var_2a51ba6ec942e424);
          var_61738d6e36d76ebd = vectorNormalize(var_2a51ba6ec942e424);
          var_3f82a913d4fd93c3 = var_ad9d8ca78535f0c6;
          var_53ee1d63dbf83a50 = var_273d51c17a5acf2 - var_ad9d8ca78535f0c6;
          var_7707abb2b8096f8e = var_ad9d8ca78535f0c6 * 2;
          var_a4d7ccdceaa16d1e = var_3f82a913d4fd93c3;

          while(var_a4d7ccdceaa16d1e <= var_53ee1d63dbf83a50) {
            var_526ab22d759a55e5 = source_pos + var_61738d6e36d76ebd * var_a4d7ccdceaa16d1e;
            radiusdamage(var_526ab22d759a55e5, var_ad9d8ca78535f0c6, 1000, 1000, self, undefined, undefined, 1);
            var_a4d7ccdceaa16d1e += var_7707abb2b8096f8e;
          }
        }
      }
    }

    for(var_c2bc3198f340a103 = 0; var_c2bc3198f340a103 <= 2; var_c2bc3198f340a103++) {
      if(zombie_abom_metabones::function_a8e3c474f908cbab(self, var_c2bc3198f340a103)) {
        target_ent = self.var_7cd2a9178d92be44[var_c2bc3198f340a103];
        target_ent.origin = var_d19284fb67f3e09b[var_c2bc3198f340a103];

        if(!var_4d1ae168acdc2749) {
          target_ent dontinterpolate();
          self.var_7510382f5bd18e6e[var_c2bc3198f340a103] = playfxontagsbetweenclients(utility::getfx("abom_beam_fx"), self, self.var_80a2b3edd3d43109[var_c2bc3198f340a103], target_ent, "tag_origin");

          if(isDefined(self.var_7510382f5bd18e6e[var_c2bc3198f340a103])) {
            self.var_7510382f5bd18e6e[var_c2bc3198f340a103] namespace_9d8e359c3b1041e5::forcenetfieldhighlod_sharedfunc(1);
          }

          utility::function_32b24db3127bff40(self.var_885001fb6c6706f8[var_c2bc3198f340a103] + "_weakpoint", "weakpoint_off");
          utility::function_32b24db3127bff40(self.var_885001fb6c6706f8[var_c2bc3198f340a103] + "_beam", "beam_on");
        }
      }
    }

    var_4d1ae168acdc2749 = 1;

    if(!var_edc8166d4b6fb9a7) {
      var_a00e1026570d5f6a = 0;

      for(var_c2bc3198f340a103 = 0; var_c2bc3198f340a103 <= 2; var_c2bc3198f340a103++) {
        if(zombie_abom_metabones::function_a8e3c474f908cbab(self, var_c2bc3198f340a103)) {
          var_a00e1026570d5f6a++;
        }
      }

      if(var_a00e1026570d5f6a > 0) {
        utility::function_32b24db3127bff40("beam_audio", "beam_audio_on_" + var_a00e1026570d5f6a);
      }

      var_edc8166d4b6fb9a7 = 1;
    }

    foreach(entnum, var_29a127c04ade1da1 in var_3a13dbe5f9e2617a) {
      var_90ec0886f9ccf215 = var_f643d05a1eb01ec0[entnum];

      if(!isDefined(var_90ec0886f9ccf215)) {
        continue;
      }

      assert(var_29a127c04ade1da1 > 0);

      if(!var_90ec0886f9ccf215 utility::ent_flag("abom_beam_attack_hit")) {
        var_a0684ccb4c773bce = isai(var_90ec0886f9ccf215) && isDefined(var_90ec0886f9ccf215.subclass) && issubstr(var_90ec0886f9ccf215.subclass, "zombie_base");

        if(var_a0684ccb4c773bce && self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ffb9d09ce59952d3) {
          var_90ec0886f9ccf215 utility::ent_flag_set("dissolve");

          if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b290380b8f8d1c67 > 0) {
            kill_info = spawnStruct();
            kill_info.ent = var_90ec0886f9ccf215;
            kill_info.time = current_time + self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b290380b8f8d1c67;
            var_1eba9c6d8c04574e[var_1eba9c6d8c04574e.size] = kill_info;
          } else {
            var_90ec0886f9ccf215 kill(self.origin, self, self, "MOD_PROJECTILE");
          }
        } else {
          damage = function_b893a9e913cea804(self, var_90ec0886f9ccf215, var_29a127c04ade1da1, var_a0684ccb4c773bce);
          var_90ec0886f9ccf215 dodamage(damage, self.origin, self, self, "MOD_PROJECTILE");

          if(var_a0684ccb4c773bce && damage > var_90ec0886f9ccf215.health) {
            var_90ec0886f9ccf215 utility::ent_flag_set("dissolve");
          }

          function_ba3b0c32f8e1d7a1("<dev string:xde>" + var_90ec0886f9ccf215 getentitynumber() + "<dev string:xec>" + damage, var_90ec0886f9ccf215.origin + (0, 0, 72));

          if(isPlayer(var_90ec0886f9ccf215)) {
            var_90ec0886f9ccf215 playsoundevent(%"sndevent_abom_beam_hit_player");
          }
        }

        if(isDefined(var_90ec0886f9ccf215)) {
          var_90ec0886f9ccf215 utility::ent_flag_set("abom_beam_attack_hit");
          var_90ec0886f9ccf215 thread utility::ent_flag_clear_delayed("abom_beam_attack_hit", 0.2);
        }
      }
    }

    for(var_2fc4b03d55e6ccad = var_1eba9c6d8c04574e.size - 1; var_2fc4b03d55e6ccad >= 0; var_2fc4b03d55e6ccad--) {
      if(current_time >= var_1eba9c6d8c04574e[var_2fc4b03d55e6ccad].time) {
        if(isalive(var_1eba9c6d8c04574e[var_2fc4b03d55e6ccad].ent)) {
          var_1eba9c6d8c04574e[var_2fc4b03d55e6ccad].ent kill(self.origin, self, self, "MOD_PROJECTILE");
        }

        var_1eba9c6d8c04574e[var_2fc4b03d55e6ccad] = var_1eba9c6d8c04574e[var_1eba9c6d8c04574e.size - 1];
        var_1eba9c6d8c04574e[var_1eba9c6d8c04574e.size - 1] = undefined;
      }
    }

    if(function_de2fd9123b8c2eaa()) {
      for(var_c2bc3198f340a103 = 0; var_c2bc3198f340a103 <= 2; var_c2bc3198f340a103++) {
        sphere(var_7a8c168bf4869367[var_c2bc3198f340a103], 50, (1, 0, 0));

        if(isDefined(var_d19284fb67f3e09b[var_c2bc3198f340a103])) {
          sphere(var_d19284fb67f3e09b[var_c2bc3198f340a103], 20, (1, 0, 0));
          line(self gettagorigin(self.var_80a2b3edd3d43109[var_c2bc3198f340a103]), var_d19284fb67f3e09b[var_c2bc3198f340a103], (1, 0, 0));
        }
      }
    }

    waitframe();
  }
}

function private function_35c19e0bf9b095b8() {
  var_cefde9e1993dd369 = [];
  var_b02a270bacb499db = [1, 0, 2];

  foreach(var_e8b483d049d7276b in var_b02a270bacb499db) {
    if(zombie_abom_metabones::function_a8e3c474f908cbab(self, var_e8b483d049d7276b)) {
      var_cefde9e1993dd369[var_cefde9e1993dd369.size] = var_e8b483d049d7276b;
    }
  }

  return var_cefde9e1993dd369;
}

function private function_67b74f762e331631(var_340b7107c0229bd, var_7a3fe8de34f6cc00, var_e8b483d049d7276b, var_e87432e957afcdcd, var_cbae022e329d2a51, var_f06c3d8143b76949, var_23a7ec979fd4a84c, var_dfd81338b20e87b1) {
  if(isDefined(var_7a3fe8de34f6cc00)) {
    var_44dc9fcddc629a5d = var_7a3fe8de34f6cc00 getcentroid();
    var_8a8157493bb7b59a = (var_44dc9fcddc629a5d[2] - var_7a3fe8de34f6cc00.origin[2]) * 2;
    var_2315701dfa5d6fa = gettime() - (self.var_a9983e721f3b21c2 ?? 0);
    var_1a62a844e13541e2 = 1000;
    var_3e4189ec543f514c = clamp(math::remap(var_2315701dfa5d6fa, 0, var_1a62a844e13541e2, 0, 1), 0, 0.8);
    target_z_offset = (0, 0, var_8a8157493bb7b59a * var_3e4189ec543f514c);

    function_ba3b0c32f8e1d7a1("<dev string:xf3>" + var_3e4189ec543f514c, var_7a3fe8de34f6cc00.origin);

    target_pos = var_7a3fe8de34f6cc00.origin + target_z_offset;

    if(var_e87432e957afcdcd) {
      self.var_e62205491dc1bcdb = target_pos;
    }

    var_3bf998aa277085da = vectortoangles(target_pos - var_f06c3d8143b76949);
    pitch_clamped = int(clamp(angleclamp180(var_3bf998aa277085da[0] - var_cbae022e329d2a51[0]), -1 * var_23a7ec979fd4a84c, var_23a7ec979fd4a84c));
    yaw_clamped = int(clamp(angleclamp180(var_3bf998aa277085da[1] - var_cbae022e329d2a51[1]), -1 * var_dfd81338b20e87b1, var_dfd81338b20e87b1));
    var_62ed609f2ef3fd46 = (pitch_clamped, yaw_clamped, 0);
    return var_62ed609f2ef3fd46;
  }

  return var_340b7107c0229bd;
}

function private function_760bace0ade9b0b0(var_340b7107c0229bd, var_27e885a684bcea95) {
  var_507dd18728f48ddc = getdvarfloat(@ "hash_f3c398f445ce88db", self.var_e834bac54dd3efaa) * level.framedurationseconds;
  var_91dd9f063f60182d = getdvarfloat(@ "hash_829b91a5ea9d859a", self.var_4bce31da81afb507) * level.framedurationseconds;
  new_yaw = math::function_27800ff2fd4867c6(var_340b7107c0229bd[1], var_27e885a684bcea95[1], var_507dd18728f48ddc);
  var_915a422f3224a895 = math::function_27800ff2fd4867c6(var_340b7107c0229bd[0], var_27e885a684bcea95[0], var_91dd9f063f60182d);
  return (var_915a422f3224a895, new_yaw, var_27e885a684bcea95[2]);
}

function private function_fd2c98f631ee19f9(var_340b7107c0229bd, var_cbae022e329d2a51, var_f06c3d8143b76949, var_273d51c17a5acf2) {
  var_3683cc2d363befaa = angleclamp(var_cbae022e329d2a51 + var_340b7107c0229bd);
  var_6a684e76001b35ab = anglesToForward(var_3683cc2d363befaa);
  end_point = var_f06c3d8143b76949 + var_6a684e76001b35ab * var_273d51c17a5acf2;
  return end_point;
}

function private function_c0141e7b7dc00fa4() {
  self endon(#"death");
  self waittill(#"beam_attack_loop_finished");

  for(var_c2bc3198f340a103 = 0; var_c2bc3198f340a103 <= 2; var_c2bc3198f340a103++) {
    if(isDefined(self.var_7510382f5bd18e6e[var_c2bc3198f340a103])) {
      self.var_7510382f5bd18e6e[var_c2bc3198f340a103] delete();
    }

    if(isDefined(self.var_7cd2a9178d92be44[var_c2bc3198f340a103])) {
      self.var_7cd2a9178d92be44[var_c2bc3198f340a103] utility::function_7c10ea82c1e305b8("beam_tip", "end");
    }

    utility::function_32b24db3127bff40(self.var_885001fb6c6706f8[var_c2bc3198f340a103] + "_beam", "beam_off");
    utility::function_32b24db3127bff40("beam_audio", "beam_audio_end");
  }

  self clearpath();
  self clearbtgoal(0);
  self setbtgoalstationary(0);

  if(utility::ent_flag("no_beam_attack_cooldown")) {
    self function_786bb6aa1b76c7ee("beam_attack_next", 0);
    utility::ent_flag_clear("no_beam_attack_cooldown");
  }
}

function private function_db44c39fad9647(params) {
  for(var_c2bc3198f340a103 = 0; var_c2bc3198f340a103 <= 2; var_c2bc3198f340a103++) {
    if(isDefined(self.var_7510382f5bd18e6e[var_c2bc3198f340a103])) {
      self.var_7510382f5bd18e6e[var_c2bc3198f340a103] delete();
    }
  }
}

function private function_4f22c055483197a2() {
  if(!self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ef4c94e8dddcdc5b) {
    return;
  }

  if(utility::ent_flag("on_followup_beam_cooldown")) {
    return;
  }

  utility::ent_flag_set("on_followup_beam_cooldown");
  var_4c86d9880653f245 = 20;
  thread utility::ent_flag_clear_delayed("on_followup_beam_cooldown", var_4c86d9880653f245);
  utility::ent_flag_set("no_beam_attack_cooldown");
}

function function_d0a88666aaee23d4() {
  devgui::function_9082edeb5db93280("<dev string:x105>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x122>", "<dev string:x134>", &function_d6f17b5d67bf4dda);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x14b>", "<dev string:x15d>", &function_1a3b3a6ad2d7ea45);
  devgui::function_77df7fe7dd273e10();
}

function private function_d6f17b5d67bf4dda() {
  var_a4acf6c520b26c3d = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x174>");

  if(!isDefined(var_a4acf6c520b26c3d)) {
    var_a4acf6c520b26c3d = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x180>");
  }

  if(!isDefined(var_a4acf6c520b26c3d)) {
    return;
  }

  var_a4acf6c520b26c3d function_786bb6aa1b76c7ee("<dev string:x191>", 1);
}

function private function_de2fd9123b8c2eaa() {
  return getdvarint(@ "hash_e89dc8c72b8a01da", 0) > 0;
}

function private function_1a3b3a6ad2d7ea45() {
  devgui::function_3f8a26ec96988e80("<dev string:x1a0>", @ "hash_e89dc8c72b8a01da");
}

function private function_ba3b0c32f8e1d7a1(text, pos) {
  if(function_de2fd9123b8c2eaa()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:x1b7>" + text, (1, 0, 0));
  }
}

# /