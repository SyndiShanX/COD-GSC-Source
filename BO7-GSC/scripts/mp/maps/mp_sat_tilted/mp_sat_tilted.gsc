/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_tilted\mp_sat_tilted.gsc
***********************************************************/

#using script_16ea1b94f0f381b3;
#using script_1f0925d68f1e342a;
#using script_353e34c229ca1589;
#using script_49ad4836e54c2e6b;
#using scripts\common\active_env\utility;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_tilted\gen\mp_sat_tilted_art;
#using scripts\mp\maps\mp_sat_tilted\mp_sat_tilted_fx;
#using scripts\mp\maps\mp_sat_tilted\mp_sat_tilted_lighting;

#namespace mp_sat_tilted;

function main() {
  mp_sat_tilted_art::main();
  namespace_a34450371918e61a::main();
  namespace_35e53e3d518fcb80::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  compass::setupminimap("compass_map_mp_sat_tilted");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level.var_7f0aa6db090b81f = (0, 0, -1500);
  level.var_14829b28f9f3dab7 = [];
  level.var_f496666e7ee4a18f = [];
  var_e44768628f246aef = getEntArray("moving_platform", #script_noteworthy);

  foreach(var_d524bbdd7eeebf9e in var_e44768628f246aef) {
    if(var_d524bbdd7eeebf9e.script_objective == "pinball_scripted") {
      level.var_14829b28f9f3dab7[level.var_14829b28f9f3dab7.size] = var_d524bbdd7eeebf9e;
      continue;
    }

    if(issubstr(var_d524bbdd7eeebf9e.script_objective, "flipper_")) {
      var_1f2e99b089a7ecaf = getEntArray(var_d524bbdd7eeebf9e.targetname, #target);

      foreach(var_2b5727cebe7681b7 in var_1f2e99b089a7ecaf) {
        if(var_2b5727cebe7681b7.script_noteworthy == "hurt_zone") {
          var_d524bbdd7eeebf9e.var_3c7008a63aa56c2a = var_2b5727cebe7681b7;
        }
      }

      level.var_f496666e7ee4a18f[level.var_f496666e7ee4a18f.size] = var_d524bbdd7eeebf9e;
    }
  }

  level.var_def108ecb4d082c8 = getEnt("light_archie_head", #targetname);
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546();
  level thread function_f6eecedeacfca0ab();
  level thread function_8857ec0b86eb0a5f();
  level thread function_ced56aceaceb15b8();
  level thread function_b05c7ee36b778e5a();
  level thread function_217522cc982bf966();
  level thread function_41c9f597dc7aae90();
  dialog::function_192bd33a73576aca(#"mission_success", #"hash_4bbc857e7c53749e");
  dialog::function_192bd33a73576aca(#"gamestate_win_comeback", #"hash_4bbc857e7c53749e");
  dialog::function_192bd33a73576aca(#"mission_failure", #"hash_e0a4e2f016a48fbd");

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_d04c75f491bc2c87", &function_42eaec8662154808);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_a601b12f77cc2b7d", &function_207991c788a4b99c);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_cc3b0522a6cb285c", &function_ff8de05c99563d68);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_f1cdb1220524dce0", &function_e5616f7b6440df7d);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_30381db161e6f4cf", &namespace_35e53e3d518fcb80::function_170f9e1418db25f5);
}

function private function_ced56aceaceb15b8() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");

  if(level.prematchperiodend > 0 && game_utility_mp::isfirstround()) {
    level waittill(#"match_start_real_countdown");
    wait 4;
  }

  level.var_83a9c774f09e4b6 = getentitylessscriptablearray("tilted_backbox_screen", #script_noteworthy)[0];
  level thread function_230d819fa45c942();
  function_42eaec8662154808();
}

function private function_230d819fa45c942() {
  level endon(#"game_ended");

  foreach(var_5748a1f0b1137626 in ["dx_mp_tilt_startupseq1_arch", "dx_mp_tilt_startupseq2_arch", "dx_mp_tilt_startupseq3_arch"]) {
    var_880992b7826eac9a = lookupsoundlength(var_5748a1f0b1137626) / 1000;
    level thread function_e423e6ad3aaeb18a(0, var_5748a1f0b1137626, undefined, 1);
    wait var_880992b7826eac9a + 0.2;
  }
}

function private function_42eaec8662154808(params) {
  level thread namespace_35e53e3d518fcb80::function_eefaa8a1b597a4b3();
  level.var_83a9c774f09e4b6 setscriptablepartstate("moving_platform_anim", "bootup");
}

function private function_47cbee6c3d55d969(delay_s) {
  level endon(#"game_ended");
  wait delay_s;
  function_42eaec8662154808();
}

function private function_8857ec0b86eb0a5f() {
  level endon(#"game_ended");
  utility::flag_wait("moving_platforms_initialized");

  if(level.prematchperiodend > 0 && game_utility_mp::isfirstround()) {
    level waittill(#"match_start_real_countdown");
  }

  level.var_b4439af9254e20f9 = 0;

  foreach(var_87e9399c6b5eb78d in level.var_14829b28f9f3dab7) {
    var_87e9399c6b5eb78d thread function_54044b7257294fc8();
    var_87e9399c6b5eb78d thread function_fb30e256f827ddeb();
  }

  while(true) {
    wait 55;
    level thread namespace_35e53e3d518fcb80::function_ee8db67cf0cce54c();
    wait 20;
    function_207991c788a4b99c();
  }
}

function private function_207991c788a4b99c(params) {
  foreach(var_1884d65c05698434 in level.var_14829b28f9f3dab7) {
    if(var_1884d65c05698434.var_560954bf7c7084d7 != 1) {
      var_1884d65c05698434.var_560954bf7c7084d7 = 1;
      namespace_7f4016b1e5df5533::function_5dc510628c277e22(var_1884d65c05698434);
      var_1884d65c05698434 thread function_318671deb08492ea();
    }
  }

  level thread function_e423e6ad3aaeb18a(0, undefined, 2.5);
  level thread namespace_35e53e3d518fcb80::function_906efdae673be431();
  level thread namespace_35e53e3d518fcb80::function_eda7d6b7f7f9b838();
  level thread namespace_35e53e3d518fcb80::function_621ab01934993bfd();
  level thread function_e423e6ad3aaeb18a(7, "dx_mp_tilt_nkseqfn_arch", undefined, 2);
  level.var_b4439af9254e20f9 += 1;

  if(level.var_b4439af9254e20f9 >= 2) {
    level.var_b4439af9254e20f9 = 0;
    level thread function_47cbee6c3d55d969(8);
  }
}

function private function_318671deb08492ea() {
  level endon(#"game_ended");
  self waittill(#"move_ended");
  self.var_560954bf7c7084d7 = 0;
  function_e895bf9f1f775cf1();
}

function private function_e895bf9f1f775cf1() {
  var_6c45c07b562676d6 = getweaponarrayinradius(self.origin, self.script_radius * 2);

  foreach(var_f70f9231a1835149 in var_6c45c07b562676d6) {
    if(isDefined(var_f70f9231a1835149)) {
      var_f70f9231a1835149 delete();
    }
  }
}

function private function_f6eecedeacfca0ab() {
  level endon(#"game_ended");
  utility::flag_wait("moving_platforms_initialized");
  var_e44768628f246aef = getEntArray("moving_platform", #script_noteworthy);

  foreach(var_d524bbdd7eeebf9e in var_e44768628f246aef) {
    var_75a4690bff619f1a = getEntArray(var_d524bbdd7eeebf9e.script_objective, #script_noteworthy);

    foreach(var_e55836d848912859 in var_75a4690bff619f1a) {
      if(isDefined(var_e55836d848912859)) {
        var_e55836d848912859 thread function_9fb7dd663efe6f83(var_d524bbdd7eeebf9e);
      }
    }
  }

  foreach(var_ca50a3a78cdcc2d9 in level.var_f496666e7ee4a18f) {
    var_65130e5677ae0fb9 = getEnt(var_ca50a3a78cdcc2d9.script_objective + "_hurt_zone", #script_noteworthy);

    if(isDefined(var_65130e5677ae0fb9)) {
      var_ca50a3a78cdcc2d9 thread function_54044b7257294fc8("push_start_2");
      var_ca50a3a78cdcc2d9 thread function_de9dc167628da481(var_65130e5677ae0fb9);
    }
  }
}

function private function_9fb7dd663efe6f83(var_8f69fc5bf423921f) {
  level endon(#"game_ended");
  var_d2cb4979b25337d8 = getentitylessscriptablearray(self.target, #targetname)[0];

  while(true) {
    self waittill(#"trigger");

    if(var_8f69fc5bf423921f namespace_7f4016b1e5df5533::function_a17fe131b16589bc() === 0) {
      namespace_7f4016b1e5df5533::function_5dc510628c277e22(var_8f69fc5bf423921f);

      if(isDefined(var_d2cb4979b25337d8)) {
        var_d2cb4979b25337d8 setscriptablepartstate("base", "activate");
      }
    }
  }
}

function private function_ff8de05c99563d68(params) {
  var_e44768628f246aef = getEntArray("moving_platform", #script_noteworthy);

  foreach(var_d524bbdd7eeebf9e in var_e44768628f246aef) {
    if(var_d524bbdd7eeebf9e.script_objective == params[0]) {
      namespace_7f4016b1e5df5533::function_5dc510628c277e22(var_d524bbdd7eeebf9e);
    }
  }
}

function private function_54044b7257294fc8(var_f67c5af2ff15d482 = "move_started", var_cd2c663d6cf90927 = "move_ended") {
  level endon(#"game_ended");

  while(true) {
    self waittill(var_f67c5af2ff15d482);
    self.var_9bf247f77790f44b = 1;
    self.var_ae851f750dabfbc7 = [];
    self waittill(var_cd2c663d6cf90927);
    self.var_9bf247f77790f44b = 0;
  }
}

function private function_fb30e256f827ddeb() {
  level endon(#"game_ended");

  while(true) {
    if(self.var_9bf247f77790f44b) {
      foreach(e_player in level.players) {
        if(isalive(e_player) && e_player isnoclip() === 0 && !arraycontains(self.var_ae851f750dabfbc7, e_player)) {
          var_e4cecce5481df197 = distance(e_player.origin + (0, 0, 32), self.origin);

          if(var_e4cecce5481df197 < self.script_radius * 2) {
            thread deal_damage(e_player);
            level thread function_3db27e2aae72ea40();
            function_e895bf9f1f775cf1();
          }
        }
      }
    }

    waitframe();
  }
}

function private function_de9dc167628da481(var_3c7008a63aa56c2a) {
  level endon(#"game_ended");

  while(true) {
    var_3c7008a63aa56c2a waittill(#"trigger", e_player);

    if(self.var_9bf247f77790f44b) {
      if(isalive(e_player) && e_player isnoclip() === 0 && !arraycontains(self.var_ae851f750dabfbc7, e_player)) {
        thread deal_damage(e_player);
      }
    }
  }
}

function deal_damage(var_aed30715f33b9135) {
  level endon(#"game_ended");
  var_adbac5ed5088b381 = self.var_57dbb36cb6f37a9e ?? self;
  var_4a78634d7f5c42b = vectorNormalize(var_aed30715f33b9135.origin + (0, 0, 64) - self.origin);
  var_aed30715f33b9135 knockback(var_4a78634d7f5c42b, 750, 1);
  wait 0.08;
  var_aed30715f33b9135 dodamage(self.script_damage, self.origin, var_adbac5ed5088b381, self, "MOD_CRUSH", "<explicitweaponnone>");
  self.var_ae851f750dabfbc7[self.var_ae851f750dabfbc7.size] = var_aed30715f33b9135;
}

function private function_b05c7ee36b778e5a() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  scriptable::scriptable_addnotifycallback("drop_target_hit", &function_a03bc86e48672b65);
}

function private function_a03bc86e48672b65(e_instance, var_fbe21110104b5926, var_acc7ae5f813fa77e, var_533710b0b76c405a) {
  if(isDefined(e_instance.script_noteworthy) && e_instance getscriptableparthasstate("sound_feedback", e_instance.script_noteworthy)) {
    e_instance setscriptablepartstate("sound_feedback", e_instance.script_noteworthy);
  }
}

function private function_217522cc982bf966() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  scriptable::scriptable_addnotifycallback("pinball points", &function_3db27e2aae72ea40);
}

function private function_3db27e2aae72ea40(e_instance, var_fbe21110104b5926, var_acc7ae5f813fa77e, var_533710b0b76c405a) {
  level endon(#"game_ended");

  if(!level.var_577e2545f77bc64e) {
    level.var_577e2545f77bc64e = 1;
    level thread function_e423e6ad3aaeb18a(0, "dx_mp_tilt_tltamb_arch", undefined, 2.5);
    wait 30;
    level.var_577e2545f77bc64e = 0;
  }
}

function private function_41c9f597dc7aae90() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  var_a915ef1a97f14ba6 = getentitylessscriptablearray("ball_shooter", #script_noteworthy);

  foreach(var_5c8e5e03d0ae3285 in var_a915ef1a97f14ba6) {
    var_839ed5f85acd302e = getnoentvolumearray(var_5c8e5e03d0ae3285.target, #targetname);

    foreach(var_ebf10258cc3166 in var_839ed5f85acd302e) {
      if(var_ebf10258cc3166.script_noteworthy === "crush_zone") {
        var_5c8e5e03d0ae3285.var_d3062a97723f18dd = var_ebf10258cc3166;
        utility::function_9fc28d50a2652cd7(var_ebf10258cc3166);
      }
    }
  }

  scriptable::scriptable_addnotifycallback("crush_start", &crush_on_notify);
}

function private crush_on_notify(e_instance, var_fbe21110104b5926, var_acc7ae5f813fa77e, var_533710b0b76c405a) {
  level endon(#"game_ended");
  utility::function_3fcc72db54ef9ce(e_instance.var_d3062a97723f18dd);
}

function private function_e423e6ad3aaeb18a(n_delay, str_vo_alias, var_dfc0ba634a24b432 = 3, var_cecb49b2131fdbea) {
  level endon(#"game_ended");
  wait n_delay;

  if(isDefined(str_vo_alias)) {
    playsoundatpos((-1024, 0, 1280), str_vo_alias);
    var_dfc0ba634a24b432 = lookupsoundlength(str_vo_alias, 1) / 1000;
  }

  if(isDefined(var_cecb49b2131fdbea)) {
    var_dfc0ba634a24b432 -= var_cecb49b2131fdbea;
  }

  namespace_35e53e3d518fcb80::function_ae9dbcfa2fa9492d(var_dfc0ba634a24b432);
}

function private function_a0c268afecb6c08(var_dc4765586c7d090, var_a21f9b61147c35b6, n_delay) {
  level endon(#"game_ended");
  wait n_delay;
  playsoundatpos(var_dc4765586c7d090, var_a21f9b61147c35b6);
}

function private function_e5616f7b6440df7d(params) {
  namespace_35e53e3d518fcb80::function_c83267584553ecc(int(params[0]));
}

# /