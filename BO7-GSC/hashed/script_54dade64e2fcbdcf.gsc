/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_54dade64e2fcbdcf.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_16ea1b94f0f381b3;
#using scripts\mp\agents\agent_utils.gsc;
#using script_44d041e3f6378fc4;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_762e73cd6088bff;
#using script_7af4b8f37e520205;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\hud_util;
#using scripts\mp\supers;

#namespace namespace_c8ef18bd7439d510;

function private autoexec main() {
  level callback::add(#"register_super", &register);
  utility::registersharedfunc(#"vision_pulse", #"hash_73baeda3c430f3b3", &function_60fc5db51617d1ba);
  utility::registersharedfunc(#"vision_pulse", #"hash_38470c19fcaf5542", &function_40ca10dce82de0f);
  utility::registersharedfunc(#"vision_pulse", #"hash_acb62b42896db66d", &function_475202a861cfbc70);
}

function private register(params) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_vision_pulse");

  if(!bundle) {
    return;
  }

  level callback::add(#"player_death", &onplayerkilled);
  level callback::add(#"on_ai_killed", &onagentkilled);
  supers_mp::function_48aaa60b2ce7b8a1("super_vision_pulse", undefined, undefined, &beginuse, &function_44fb742853607576);
  supers_mp::function_19492daedcf2689a("super_vision_pulse", &getusetime);
  disconnect_event_aggregator::function_f460203966e88ab0(&function_ce323339907d05fa);
}

function private function_ce323339907d05fa(player) {
  if(player.var_56c65bfb13ade932) {
    player function_44fb742853607576(0, undefined);
  }
}

function private beginuse() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_vision_pulse");
  assert(isDefined(bundle), "<dev string:x24>");
  var_ccb0b54ebec8e385 = function_48ecc1b3dc185dc7(bundle);

  if(!var_ccb0b54ebec8e385) {
    return false;
  }

  function_35e825bc77bc5909(bundle);
  var_1f018d5ffd81d419 = {
    #var_2a4350fe4b336a6f: 0, #var_d281a94dd26554e0: function_fbebfe56d1685008(bundle), #var_76dc9f4e34f789a5: function_b4cee80f5a9fbd65(bundle), #var_e6c6ac2a4bdb06a: function_950865278cddc52a(bundle), #var_1bdc8b080965b6ae: function_93b8e3fa942deb63(bundle), #var_925272fffda6ab2e: function_f4108b8557b2e8e7(bundle), #origin: undefined, #var_f297bf80f27279a9: 0, #currentradius: 0, #var_69bf4441da46d8c: 0, #var_f6e9adc3ecc6f9b7: []
  };
  self.var_56c65bfb13ade932 = var_1f018d5ffd81d419;
  function_e85c939967a798e2(var_1f018d5ffd81d419);
  function_7249848af9a0bd8f();
  function_de063961dbf0b0c7(bundle);
  function_f0d64ffe0dc95355(bundle);
  thread function_9d9ecdcace5ec03b(bundle, var_1f018d5ffd81d419);

  if(bundle.var_8b9eade13fbfb044) {
    assert(!callback::exists(#"hash_c01295ba6fceedef", &cancel));
    callback::add(#"hash_c01295ba6fceedef", &cancel);
  }

  zombie_utils::function_dfae6a5bd222c586(&function_63bd8f24b3cf6ce3);
  agent_utils::function_bc89b9076dd93902(&function_63bd8f24b3cf6ce3);
  assert(!callback::exists(#"hash_2346898712859996", &onplayerdamaged));
  callback::add(#"hash_2346898712859996", &onplayerdamaged);
  squadmates = squad_utility::getsquadmembers(self.team, 1);

  foreach(ally in squadmates) {
    if(ally != self) {
      ally zombie_utils::function_dfae6a5bd222c586(&function_eedc44033d765d3b);
      ally agent_utils::function_bc89b9076dd93902(&function_eedc44033d765d3b);
    }
  }

  callback::add(#"hash_e8b4ec317feca9a8", &function_610fe043d1b5d3a);
  return true;
}

function private cancel(params) {
  self notify(#"cancel_vision_pulse");
  supers_mp::reducesuperusepercent(1);
}

function private function_35e825bc77bc5909(bundle) {
  self.var_f547ec965235d71a = {
    #var_b5f2b371930434fa: bundle.var_c7342a78c0c92f1, #var_6086d3a2d535eb59: bundle.var_3b87be1ed8574bc6, #var_d0e792802af67048: bundle.var_414af98ea5ae561f, #var_c6cabf9b368038db: bundle.var_b4125743e608ff40
  };
}

function private function_ffee69d037f04239() {
  self.var_f547ec965235d71a = undefined;
}

function private function_48ecc1b3dc185dc7(bundle) {
  var_684b7e79ccecbcc9 = getdvarint(@ "hash_f8ce3eeb71a4cba3", 0);
  var_49091b3d622abe34 = 1;

  if(var_684b7e79ccecbcc9) {
    var_947bb4706c5ccfaa = hud_util::function_cd054751d2d5b5c5("black");
    var_49091b3d622abe34 = var_947bb4706c5ccfaa hud_util::function_d69ae82e9a4716aa(self, 0.1, 0, 0.1, 1);
  } else if(bundle.var_fd08451c352d749b) {
    utility::callsharedfunc(#"fullscreenfx", #"hash_382df7654f0561bd", {
      #postfxbundlename: bundle.var_fd08451c352d749b
    }, 1, 1);
  }

  return var_49091b3d622abe34;
}

function private function_f4108b8557b2e8e7(superbundle) {
  return superbundle.var_5b7cebab30152661 ?? 0;
}

function private function_93b8e3fa942deb63(superbundle) {
  return superbundle.var_d017655b472f8ca1 ?? 0;
}

function private function_950865278cddc52a(superbundle) {
  return utility::callsharedfunc("super_vision_pulse", #"hash_4dde45b2dd2ee40b") ?? superbundle.var_30ce8da72c0745ef;
}

function private function_b4cee80f5a9fbd65(superbundle) {
  return utility::callsharedfunc("super_vision_pulse", #"hash_295417749f5b26a0") ?? superbundle.var_992ef2a56274244;
}

function private function_fbebfe56d1685008(superbundle) {
  return superbundle.var_3adbcaed001bfc55;
}

function private function_e85c939967a798e2(var_1f018d5ffd81d419) {
  if(var_1f018d5ffd81d419.var_925272fffda6ab2e) {
    perk::giveperk("specialty_tracker_pro");

    if(var_1f018d5ffd81d419.var_1bdc8b080965b6ae) {
      perk::giveperk("specialty_tracker_pro_short");
    }
  }
}

function private function_7249848af9a0bd8f() {
  if(function_4a5d35da42987281()) {
    perk::giveperk("specialty_ads_ping");
    self.var_6c5652205888d74 = &function_2d151a6a490ae745;
    self.var_c008b0c65e668f56 = &function_f92200e3b6eb7b53;
  }
}

function private function_dc1df824f81948c4(isvisible, bundle) {
  if(!isDefined(self)) {
    return;
  }

  if(!self isscriptable() || !self getscriptablehaspart(bundle.var_8221dbb081dc2d88)) {
    return;
  }

  statename = isvisible ? bundle.var_701eeddd458c42d2 : bundle.var_f6f24cf075e78522;
  self setscriptablepartstate(bundle.var_8221dbb081dc2d88, statename, 0);
}

function private function_6dd7636e375b189a() {
  return false;
}

function private function_67dbee5f55f0f6af(var_f11aa40d352e7cf0, var_bfad811bac7c2ef3, var_dcdee59330786db9, var_253099ab2d108015) {
  var_d1dbfb20b50d69d4 = level.var_b72c376264827891["super_vision_pulse"];
  var_a45c5f4e38a548d5 = function_43b5ed5a14a56573(#"hash_eb796ed9db9e075a", var_d1dbfb20b50d69d4);
  self setclientomnvar("radar_ping", var_a45c5f4e38a548d5);
  self.var_913aa50f84b8b2f = 0;
  var_379ea78c49a48f21 = function_6dd7636e375b189a();

  if(var_379ea78c49a48f21) {
    function_8f96afa046010e4f(self.origin, self.sessionsquadid, var_f11aa40d352e7cf0, var_bfad811bac7c2ef3, -1, var_dcdee59330786db9, var_253099ab2d108015, 1);
    return;
  }

  triggerportableradarping(self.origin, self, var_f11aa40d352e7cf0, var_bfad811bac7c2ef3, "", var_dcdee59330786db9, 1, 0);
}

function private function_9d9ecdcace5ec03b(bundle, var_1f018d5ffd81d419) {
  self endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"hash_441ddcaf3a5dbee5");
  var_55f737824f63b536 = function_f46d2e810f2aee9a(bundle);
  var_43cb1c27a49e2dd3 = function_303e6b18a2f71917(bundle);
  var_5d9c56c30dd9182c = function_e911f2e7ce476e39(bundle) * 1000;
  radius = int(function_7cbbfccbdab9bba9(bundle));
  var_bfad811bac7c2ef3 = int(function_fd474d27ea3c9a54(bundle) * 1000);
  var_dcdee59330786db9 = function_e911f2e7ce476e39(bundle);
  var_a8a83d8297274b1b = function_8f523f8d90944ef5(bundle);
  var_bf65d77a77feb319 = bundle.var_8977a5bcd893f18e ?? 1;
  var_38c55b0a82a388ac = utility::getfx("vision_pulse_radius_fx");
  var_553c6ec8945a0edd = 1;
  var_42ee2cbea1b50cbf = 0;
  thread function_bc0a2b02ce56ec0b(var_1f018d5ffd81d419, bundle);

  while(true) {
    if(var_553c6ec8945a0edd) {
      var_553c6ec8945a0edd = 0;
    } else {
      self waittill(#"hash_ac9044f9a88a2c1a", var_119f333652c2daf9);
      var_42ee2cbea1b50cbf++;
      function_c1893fb18cb4a23f(bundle, var_119f333652c2daf9);
    }

    for(pulseindex = 0; pulseindex < var_55f737824f63b536; pulseindex++) {
      var_1f018d5ffd81d419.var_69bf4441da46d8c = pulseindex + var_42ee2cbea1b50cbf * var_55f737824f63b536;
      var_1f018d5ffd81d419.origin = self.origin;
      thread function_b4a300287bfd7aec(var_38c55b0a82a388ac, 2);
      thread function_2a29f136d9023c51(var_1f018d5ffd81d419, radius, var_a8a83d8297274b1b, var_bfad811bac7c2ef3);
      thread function_7aa2e337112ed115(var_1f018d5ffd81d419, bundle, var_5d9c56c30dd9182c);
      thread function_209aa5a362be812c(var_5d9c56c30dd9182c);

      if(var_bf65d77a77feb319) {
        function_67dbee5f55f0f6af(radius, var_bfad811bac7c2ef3, var_dcdee59330786db9, radius);
      }

      if(false) {
        thread function_a8a58a663a3ad567(var_1f018d5ffd81d419);
        thread function_333b0e312c16a7(var_1f018d5ffd81d419);
      }

      wait var_43cb1c27a49e2dd3;
      self notify(#"hash_e88df886d8c5f653");
    }
  }
}

function private function_b4a300287bfd7aec(effectid, timeout) {
  var_ca6c7dcca4b19056 = getdvarint(@ "hash_471fbc1aeee6111a", 0);

  if(var_ca6c7dcca4b19056) {
    self setscriptablepartstate(#"vision_pulse_fx", #"super_fx_on", 0);
    return;
  }

  level endon(#"game_ended");

  if(!isDefined(effectid)) {
    return;
  }

  playFXOnTag(effectid, self, "tag_origin");
  utility::waittill_any_in_array_or_timeout(["death", "disconnect", "cancel_vision_pulse"], timeout);

  if(self) {
    stopFXOnTag(effectid, self, "tag_origin");
  }
}

function private function_f46d2e810f2aee9a(superbundle) {
  return superbundle.var_692911c4a24c33 ?? 0;
}

function private function_7cbbfccbdab9bba9(superbundle) {
  return superbundle.visionpulseradius ?? 0;
}

function private function_fd474d27ea3c9a54(superbundle) {
  return superbundle.var_eefeeff1266c63ee ?? 0;
}

function private function_8f523f8d90944ef5(superbundle) {
  return superbundle.visionpulsehalfheight ?? 0;
}

function private function_e911f2e7ce476e39(superbundle) {
  return superbundle.var_47669d6c5cf054c3 ?? 0;
}

function private function_303e6b18a2f71917(superbundle) {
  return superbundle.var_8263c8acc3f6a060 ?? 0;
}

function private function_aa2661b79093e3a7(superbundle) {
  var_9645b6dbee53ee20 = function_e911f2e7ce476e39(superbundle);
  sweeptime = function_fd474d27ea3c9a54(superbundle);
  var_43cb1c27a49e2dd3 = function_303e6b18a2f71917(superbundle);
  var_19e8183685f4c5f5 = max(0, sweeptime - var_43cb1c27a49e2dd3);
  var_afee8a14b990c156 = max(0, var_9645b6dbee53ee20 - var_43cb1c27a49e2dd3);
  return max(var_19e8183685f4c5f5, var_afee8a14b990c156);
}

function private getusetime(superinfo) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_vision_pulse");
  pulseduration = function_63234f6ab190a60f(bundle);
  var_ffcca173f2fcb1d4 = function_aa2661b79093e3a7(bundle);
  totalduration = pulseduration + var_ffcca173f2fcb1d4;
  return totalduration;
}

function private function_63234f6ab190a60f(bundle) {
  var_55f737824f63b536 = function_f46d2e810f2aee9a(bundle);
  var_43cb1c27a49e2dd3 = function_303e6b18a2f71917(bundle);
  return var_55f737824f63b536 * var_43cb1c27a49e2dd3;
}

function private function_c1893fb18cb4a23f(bundle, var_dcbd3ad044159431) {
  if(!var_dcbd3ad044159431) {
    return;
  }

  superinfo = supers_mp::getcurrentsuper();
  pulseduration = function_63234f6ab190a60f(bundle);
  var_ffcca173f2fcb1d4 = function_aa2661b79093e3a7(bundle);
  var_fbf1e8bd8c3ecacd = pulseduration + var_ffcca173f2fcb1d4;
  var_d48808af52033596 = superinfo.usepercent * var_fbf1e8bd8c3ecacd;
  var_a6abe16f329e2c15 = pulseduration + var_ffcca173f2fcb1d4 * var_dcbd3ad044159431;

  if(var_d48808af52033596 > var_a6abe16f329e2c15) {
    return;
  }

  totalduration = var_a6abe16f329e2c15 - var_d48808af52033596;
  supers_mp::function_55f1ba3202014e0b(totalduration);
}

function private function_44fb742853607576(fromdeath, attacker) {
  self notify(#"hash_441ddcaf3a5dbee5");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_vision_pulse");
  cleanup(self.var_56c65bfb13ade932, bundle);
  self.var_56c65bfb13ade932 = undefined;
  self.var_913aa50f84b8b2f = undefined;
  thread function_3d7428c1f2d0dfce(bundle);
  function_5a7cc3a5bb0ea46f(0);
  function_575d46a1be312d63();
  function_ffee69d037f04239();

  if(bundle.var_8b9eade13fbfb044) {
    assert(callback::exists(#"hash_c01295ba6fceedef", &cancel));
    callback::remove(#"hash_c01295ba6fceedef", &cancel);
  }

  zombie_utils::function_10c0c35c21e3ed9d(&function_63bd8f24b3cf6ce3);
  agent_utils::function_def5273cfe3c9109(&function_63bd8f24b3cf6ce3);
  assert(callback::exists(#"hash_2346898712859996", &onplayerdamaged));
  callback::remove(#"hash_2346898712859996", &onplayerdamaged);
  squadmates = squad_utility::getsquadmembers(self.team, 1);

  foreach(ally in squadmates) {
    if(ally != self) {
      ally zombie_utils::function_10c0c35c21e3ed9d(&function_eedc44033d765d3b);
      ally agent_utils::function_def5273cfe3c9109(&function_eedc44033d765d3b);
    }
  }

  callback::remove(#"hash_e8b4ec317feca9a8", &function_610fe043d1b5d3a);
}

function private function_2a29f136d9023c51(var_1f018d5ffd81d419, goalradius, var_a8a83d8297274b1b, var_bfad811bac7c2ef3) {
  self endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"hash_e88df886d8c5f653");
  self endon(#"hash_441ddcaf3a5dbee5");
  var_d6caa41129dd6cb1 = gettime();
  var_1f018d5ffd81d419.var_ed8c4a01365a816 = 1;

  while(true) {
    currenttimems = gettime();
    elapsedtimems = clamp(currenttimems - var_d6caa41129dd6cb1, 0, var_bfad811bac7c2ef3);
    var_31078e9a0e866c25 = elapsedtimems / var_bfad811bac7c2ef3;
    var_1f018d5ffd81d419.currentradius = math::lerp(0, goalradius, var_31078e9a0e866c25);
    var_1f018d5ffd81d419.var_f297bf80f27279a9 = math::lerp(0, var_a8a83d8297274b1b, var_31078e9a0e866c25);
    function_e37ec34bd8c266e8(var_1f018d5ffd81d419.currentradius);

    if(elapsedtimems >= var_bfad811bac7c2ef3) {
      break;
    }

    waitframe();
  }

  var_1f018d5ffd81d419.var_ed8c4a01365a816 = undefined;
  self notify(#"hash_33aa3999e3cd8ad7");
}

function private function_7aa2e337112ed115(var_1f018d5ffd81d419, superbundle, var_9645b6dbee53ee20) {
  self endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"hash_33aa3999e3cd8ad7");
  self endon(#"hash_e88df886d8c5f653");
  self endon(#"hash_441ddcaf3a5dbee5");
  var_61806c7d352bf8d5 = function_17478a06da5996d2();

  while(true) {
    function_f9af6e34a0bf0867(var_1f018d5ffd81d419, var_9645b6dbee53ee20, superbundle.var_44b331d6dc67d47e, superbundle.var_2891955a880f6313, superbundle);
    function_1acdbbfc90244459(var_1f018d5ffd81d419, var_9645b6dbee53ee20, superbundle.var_e0de652c5755aa82, superbundle.var_bbc271b409da31fd, superbundle);
    function_b45599de31fd1a3f(var_1f018d5ffd81d419, var_9645b6dbee53ee20, superbundle.var_d93dcc613a97701c, superbundle.var_cf826b1ab9b6d66b, superbundle);

    if(var_61806c7d352bf8d5) {
      function_509f98d24f4795b4(var_1f018d5ffd81d419);
    }

    wait 0.2;
  }
}

function private function_f9af6e34a0bf0867(var_1f018d5ffd81d419, var_9645b6dbee53ee20, outlineasset, var_7abf2830c5af64ad, superbundle) {
  playersinrange = function_7e5143f935847484(var_1f018d5ffd81d419);
  var_1f018d5ffd81d419.var_f6e9adc3ecc6f9b7 = function_5972ac9c59591a0c(var_1f018d5ffd81d419.var_69bf4441da46d8c, playersinrange, var_1f018d5ffd81d419.var_f6e9adc3ecc6f9b7, var_9645b6dbee53ee20, outlineasset, var_7abf2830c5af64ad, superbundle, var_1f018d5ffd81d419.var_d281a94dd26554e0);
}

function private function_7e5143f935847484(var_1f018d5ffd81d419) {
  var_66c542c324b6cb43 = self getclientomnvar("ui_hide_hud") == 1;

  if(var_66c542c324b6cb43) {
    return [];
  }

  enemyplayersinrange = utility::playersincylinder(var_1f018d5ffd81d419.origin, var_1f018d5ffd81d419.currentradius, self, var_1f018d5ffd81d419.var_f297bf80f27279a9, self.team);

  foreach(idx, enemy in enemyplayersinrange) {
    if(!player::isreallyalive(enemy)) {
      enemyplayersinrange[idx] = undefined;
    }
  }

  return enemyplayersinrange;
}

function private function_1acdbbfc90244459(var_1f018d5ffd81d419, var_9645b6dbee53ee20, outlineasset, var_7abf2830c5af64ad, superbundle) {
  aiinrange = function_cad7493f234c9c(var_1f018d5ffd81d419);
  var_1f018d5ffd81d419.var_f6e9adc3ecc6f9b7 = function_5972ac9c59591a0c(var_1f018d5ffd81d419.var_69bf4441da46d8c, aiinrange, var_1f018d5ffd81d419.var_f6e9adc3ecc6f9b7, var_9645b6dbee53ee20, outlineasset, var_7abf2830c5af64ad, superbundle, var_1f018d5ffd81d419.var_d281a94dd26554e0);
}

function private function_cad7493f234c9c(var_1f018d5ffd81d419) {
  var_66c542c324b6cb43 = self getclientomnvar("ui_hide_hud") == 1;

  if(var_66c542c324b6cb43) {
    return [];
  }

  aiinrange = getaiarrayinradius(var_1f018d5ffd81d419.origin, var_1f018d5ffd81d419.currentradius);

  foreach(idx, ai in aiinrange) {
    isenemy = ai.team != self.team && ai.team != "neutral";
    var_791aea9c11cc0a83 = ai utility::ent_flag("spawn_animating");

    if(!isenemy || var_791aea9c11cc0a83) {
      aiinrange[idx] = undefined;
    }

    var_1ab61fcd44b13acd = abs(ai.origin[2] - var_1f018d5ffd81d419.origin[2]);

    if(var_1ab61fcd44b13acd > var_1f018d5ffd81d419.var_f297bf80f27279a9) {
      aiinrange[idx] = undefined;
    }
  }

  aiinrange = function_5713d46873b29625(aiinrange);
  return aiinrange;
}

function private function_b45599de31fd1a3f(var_1f018d5ffd81d419, var_9645b6dbee53ee20, outlineasset, var_7abf2830c5af64ad, superbundle) {
  var_90d80f874514e662 = function_1d22f865063b74fa(var_1f018d5ffd81d419);
  var_1f018d5ffd81d419.var_f6e9adc3ecc6f9b7 = function_5972ac9c59591a0c(var_1f018d5ffd81d419.var_69bf4441da46d8c, var_90d80f874514e662, var_1f018d5ffd81d419.var_f6e9adc3ecc6f9b7, var_9645b6dbee53ee20, outlineasset, var_7abf2830c5af64ad, superbundle);
}

function private function_1d22f865063b74fa(var_1f018d5ffd81d419) {
  var_90d80f874514e662 = [];
  playerorigin = self.origin;
  var_dc0316782de20078 = [self.var_3f3b99223d20a25d, level.var_3f3b99223d20a25d];

  foreach(var_271719a8e8e435db in var_dc0316782de20078) {
    foreach(entity in var_271719a8e8e435db) {
      var_f301e7854da18e2f = distance(playerorigin, entity.origin);

      if(var_f301e7854da18e2f <= var_1f018d5ffd81d419.currentradius) {
        var_90d80f874514e662[var_90d80f874514e662.size] = entity;
      }
    }
  }

  return var_90d80f874514e662;
}

function private function_5972ac9c59591a0c(var_69bf4441da46d8c, var_28b5dc6233f595f3, var_7291f375f3d22b1c, var_9645b6dbee53ee20, outlineasset, var_7abf2830c5af64ad, superbundle, var_d281a94dd26554e0) {
  var_d9f524b49b6b73b9 = var_7291f375f3d22b1c;
  var_70747d9716f4cec6 = var_7291f375f3d22b1c.size;
  var_ce338aed9e7dc539 = 0;

  foreach(entity in var_28b5dc6233f595f3) {
    entitynumber = entity getentitynumber();
    var_fb5c1ccc247d556f = var_d9f524b49b6b73b9[entitynumber];

    if(!var_fb5c1ccc247d556f && function_987e4f417167c089(var_d281a94dd26554e0, var_70747d9716f4cec6)) {
      var_70747d9716f4cec6++;
      squadmates = squad_utility::getsquadmembers(self.team, 1);

      foreach(ally in squadmates) {
        if(!entity.var_a11d8ac76c2a441e || arraycontains(entity.var_a11d8ac76c2a441e, ally)) {
          ally enableoutline(entity, outlineasset);
        }
      }

      function_6b6e6a35c012d8d2(entity, var_7abf2830c5af64ad, superbundle.var_27ddfa9510bb32c5);

      if(superbundle.var_4a3cc06ad373afbb) {
        entity function_dc1df824f81948c4(1, superbundle);
      }

      var_e4721a15f3c11043 = {
        #var_97034014d6af8b16: gettime() + var_9645b6dbee53ee20, #var_e5bb3801710ecd9a: var_69bf4441da46d8c, #entity: entity
      };
      var_d9f524b49b6b73b9[entitynumber] = var_e4721a15f3c11043;

      if(!isDefined(entity.var_b52498c11832e4ea)) {
        entity.var_b52498c11832e4ea = [];
      }

      entity.var_b52498c11832e4ea[entity.var_b52498c11832e4ea.size] = self getentitynumber();
      entity.var_8bf8675d01bdec8b = 1;
      function_d661cabfe52392b0(entity);
      thread function_20beaf9a482b51f7(entity, var_e4721a15f3c11043);
    } else if(var_fb5c1ccc247d556f) {
      var_fb5c1ccc247d556f = var_d9f524b49b6b73b9[entitynumber];

      if(var_fb5c1ccc247d556f.var_e5bb3801710ecd9a < var_69bf4441da46d8c) {
        function_6b6e6a35c012d8d2(entity, var_7abf2830c5af64ad, superbundle.var_27ddfa9510bb32c5);
        var_fb5c1ccc247d556f.var_e5bb3801710ecd9a = var_69bf4441da46d8c;
        var_fb5c1ccc247d556f.var_97034014d6af8b16 = gettime() + var_9645b6dbee53ee20;
      }
    }

    var_ce338aed9e7dc539++;

    if(var_ce338aed9e7dc539 % 10 == 0) {
      var_ce338aed9e7dc539 = 0;
      waitframe();

      if(!isDefined(self)) {
        return;
      }
    }
  }

  return var_d9f524b49b6b73b9;
}

function private function_987e4f417167c089(var_d281a94dd26554e0, var_70747d9716f4cec6) {
  if(!var_d281a94dd26554e0) {
    return true;
  }

  if(var_70747d9716f4cec6 < var_d281a94dd26554e0) {
    return true;
  }

  return false;
}

function private function_6b6e6a35c012d8d2(entity, var_7abf2830c5af64ad, scoreevent) {
  function_ffa0ae985d6ca43a(entity, var_7abf2830c5af64ad);
  namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(scoreevent);
}

function private function_ffa0ae985d6ca43a(entity, soundid) {
  if(soundid) {
    self playsoundtoplayer(soundid, self, entity);
  }
}

function private function_bc0a2b02ce56ec0b(var_1f018d5ffd81d419, bundle) {
  self endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"hash_441ddcaf3a5dbee5");
  var_61806c7d352bf8d5 = function_17478a06da5996d2();

  while(true) {
    foreach(entitynumber, var_b56d7513c17407e0 in var_1f018d5ffd81d419.var_f6e9adc3ecc6f9b7) {
      if(function_7ec4f440570d67b0(var_b56d7513c17407e0)) {
        function_7836361bee97dd7(var_b56d7513c17407e0.entity, entitynumber, var_1f018d5ffd81d419, var_61806c7d352bf8d5, bundle);
      }
    }

    wait 0.2;
  }
}

function private function_7ec4f440570d67b0(var_b56d7513c17407e0) {
  currenttime = gettime();

  if(currenttime > var_b56d7513c17407e0.var_97034014d6af8b16) {
    return true;
  }

  entity = var_b56d7513c17407e0.entity;

  if(isPlayer(entity) && !player::isreallyalive(entity)) {
    return true;
  }

  return false;
}

function private function_7836361bee97dd7(entity, entitynumber, var_1f018d5ffd81d419, var_61806c7d352bf8d5, superbundle) {
  if(var_61806c7d352bf8d5) {
    function_c55ecad643dbb3e3(var_1f018d5ffd81d419);
  }

  var_1f018d5ffd81d419.var_f6e9adc3ecc6f9b7[entitynumber] = undefined;

  if(entity.var_b52498c11832e4ea) {
    entity.var_b52498c11832e4ea = arrayremove(entity.var_b52498c11832e4ea, self getentitynumber());

    if(entity.var_b52498c11832e4ea.size == 0) {
      entity.var_b52498c11832e4ea = undefined;
    }
  }

  if(!entity.var_b52498c11832e4ea) {
    var_3fcf53625e9d890e = function_e547d40bdae197a6(entity, superbundle);
    squadmates = squad_utility::getsquadmembers(self.team, 1);

    foreach(ally in squadmates) {
      ally disableoutline(entity, var_3fcf53625e9d890e);
    }

    if(superbundle.var_4a3cc06ad373afbb) {
      entity function_dc1df824f81948c4(0, superbundle);
    }

    function_172933ed8acca90f(entity);
  }
}

function private function_20beaf9a482b51f7(entity, var_e4721a15f3c11043) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"hash_441ddcaf3a5dbee5");
  entity endon(#"death");
  entity waittill(#"hash_dc4359f8a6eb1cab");
  var_e4721a15f3c11043.var_97034014d6af8b16 = gettime();
}

function private function_d661cabfe52392b0(entity) {
  if(!isagent(entity)) {
    return;
  }

  if(entity.var_b52498c11832e4ea.size == 1) {
    entity callback::add("on_turned", &function_cb2203e9d122a1d4);
  }
}

function private function_172933ed8acca90f(entity) {
  if(!isagent(entity)) {
    return;
  }

  assert(!entity.var_b52498c11832e4ea);
  entity callback::remove("on_turned", &function_cb2203e9d122a1d4);
}

function private function_cb2203e9d122a1d4(params) {
  self notify(#"hash_dc4359f8a6eb1cab");
}

function private function_e547d40bdae197a6(entity, superbundle) {
  if(!superbundle.var_e4c01304d26401e) {
    return;
  }

  if(isPlayer(entity)) {
    return superbundle.var_86c490cd71bfb82c;
  } else if(isagent(entity)) {
    return superbundle.var_879f98e2701f4b68;
  }

  return superbundle.var_2db6680f9c17020e;
}

function private function_2d151a6a490ae745(entity) {
  var_1f018d5ffd81d419 = self.var_56c65bfb13ade932;

  foreach(var_b56d7513c17407e0 in var_1f018d5ffd81d419.var_f6e9adc3ecc6f9b7) {
    if(var_b56d7513c17407e0.entity == entity) {
      return true;
    }
  }

  return false;
}

function private enableoutline(entity, outlineasset) {
  if(outlineasset) {
    entnum = entity getentitynumber();

    if(self.var_35c4b20f8d18d70b[entnum]) {
      return;
    }

    outlineid = outline::outlineenableforplayer(entity, self, outlineasset, "killstreak_personal");
    self.var_35c4b20f8d18d70b[entnum] = outlineid;
  }
}

function private disableoutline(entity, var_3fcf53625e9d890e) {
  if(!isDefined(entity)) {
    return;
  }

  entnum = entity getentitynumber();
  outlineid = self.var_35c4b20f8d18d70b[entnum];

  if(outlineid) {
    thread function_5daf922b5483c793(entity, var_3fcf53625e9d890e);
    outline::outlinedisable(outlineid, entity);
    self.var_35c4b20f8d18d70b[entnum] = undefined;
  }
}

function private function_5daf922b5483c793(entity, var_3fcf53625e9d890e) {
  self endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(var_3fcf53625e9d890e) {
    var_718b4ff65a767415 = outline::outlineenableforplayer(entity, self, var_3fcf53625e9d890e, "killstreak_personal");

    if(var_718b4ff65a767415) {
      utility::waittill_notify_or_timeout("cancel_vision_pulse", 5);
      outline::outlinedisable(var_718b4ff65a767415, entity);
    }
  }
}

function private cleanup(var_1f018d5ffd81d419, bundle) {
  var_61806c7d352bf8d5 = function_17478a06da5996d2();

  foreach(entitynumber, var_b56d7513c17407e0 in var_1f018d5ffd81d419.var_f6e9adc3ecc6f9b7) {
    function_7836361bee97dd7(var_b56d7513c17407e0.entity, entitynumber, var_1f018d5ffd81d419, var_61806c7d352bf8d5, bundle);
  }

  var_1f018d5ffd81d419.var_f6e9adc3ecc6f9b7 = undefined;
  function_beaf85b923e22148(var_1f018d5ffd81d419);
  function_bc6466c204450c05();
}

function private function_beaf85b923e22148(var_1f018d5ffd81d419) {
  if(var_1f018d5ffd81d419.var_925272fffda6ab2e) {
    perk::removeperk("specialty_tracker_pro");

    if(var_1f018d5ffd81d419.var_1bdc8b080965b6ae) {
      perk::removeperk("specialty_tracker_pro_short");
    }
  }
}

function private function_bc6466c204450c05() {
  if(function_4a5d35da42987281()) {
    perk::removeperk("specialty_ads_ping");
    self.var_c30ac7c20e23e0f7 = undefined;
    self.var_c008b0c65e668f56 = undefined;
  }
}

function private function_f0d64ffe0dc95355(superbundle) {
  var_684b7e79ccecbcc9 = getdvarint(@ "hash_8e7b5a6758a07295", 0);

  if(var_684b7e79ccecbcc9) {
    var_5af856171d273251 = hud_util::function_cd054751d2d5b5c5(superbundle.var_2c596ee98b25e71c);
    var_5af856171d273251.alpha = 0;
    var_5af856171d273251 fadeovertime(superbundle.var_67712f09e051d97d);
    var_5af856171d273251.alpha = 1;
    self.var_5af856171d273251 = var_5af856171d273251;
    return;
  }

  if(superbundle.var_6e4005bd76449699) {
    utility::callsharedfunc(#"fullscreenfx", #"hash_382df7654f0561bd", {
      #postfxbundlename: superbundle.var_6e4005bd76449699
    }, 1, 1);
  }
}

function private function_3d7428c1f2d0dfce(superbundle) {
  if(self.var_5af856171d273251) {
    self.var_5af856171d273251 fadeovertime(superbundle.var_70f9c53c162172e0);
    self.var_5af856171d273251.alpha = 0;
    utility::waittill_any_in_array_or_timeout(["death", "disconnect", "cancel_vision_pulse"], superbundle.var_70f9c53c162172e0);
    self.var_5af856171d273251 destroy();
    self.var_5af856171d273251 = undefined;
    return;
  }

  if(superbundle.var_6e4005bd76449699) {
    utility::callsharedfunc(#"fullscreenfx", #"hash_494b07757cd511a5", {
      #postfxbundlename: superbundle.var_6e4005bd76449699
    });
  }

  if(superbundle.var_fd08451c352d749b) {
    utility::callsharedfunc(#"fullscreenfx", #"hash_494b07757cd511a5", {
      #postfxbundlename: superbundle.var_fd08451c352d749b
    });
  }
}

function private function_de063961dbf0b0c7(superbundle) {
  if(isDefined(level._effect["vision_pulse_radius_fx"])) {
    return;
  }

  if(isDefined(superbundle.var_73470ef97070ad52)) {
    level._effect["vision_pulse_radius_fx"] = loadfxasset(superbundle.var_73470ef97070ad52);
  }
}

function private function_209aa5a362be812c(var_9645b6dbee53ee20) {
  self endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"hash_441ddcaf3a5dbee5");
  function_5a7cc3a5bb0ea46f(1);
  wait var_9645b6dbee53ee20 * 0.001;
  function_5a7cc3a5bb0ea46f(0);
  function_575d46a1be312d63();
}

function private function_e37ec34bd8c266e8(radius) {
  foreach(value in ["entity_mark_equipment", "entity_mark_killstreak", "entity_mark_air_killstreak"]) {
    val::set("super_vision_pulse", value, radius);
  }
}

function private function_575d46a1be312d63() {
  foreach(value in ["entity_mark_equipment", "entity_mark_killstreak", "entity_mark_air_killstreak"]) {
    val::reset("super_vision_pulse", value);
  }
}

function private function_5a7cc3a5bb0ea46f(status) {
  foreach(value in ["entity_mark_origin_equipment", "entity_mark_origin_killstreak", "entity_mark_origin_air_killstreak"]) {
    if(status) {
      val::set("super_vision_pulse", value, 1);
      continue;
    }

    val::reset("super_vision_pulse", value);
  }
}

function private function_4a5d35da42987281() {
  return false;
}

function private function_f92200e3b6eb7b53() {
  return false;
}

function private function_17478a06da5996d2() {
  return false;
}

function private function_568a31bc8f674b20(var_1f018d5ffd81d419) {
  var_238c14ec4bd4acbc = [];

  foreach(data in var_1f018d5ffd81d419.var_f6e9adc3ecc6f9b7) {
    var_238c14ec4bd4acbc[var_238c14ec4bd4acbc.size] = data.entity;
  }

  return sortbydistance(var_238c14ec4bd4acbc, self.origin, 1);
}

function private function_509f98d24f4795b4(var_1f018d5ffd81d419) {
  if(var_1f018d5ffd81d419.var_f6e9adc3ecc6f9b7.size == 0) {
    return;
  }

  if(isDefined(var_1f018d5ffd81d419.Nameplates)) {
    return;
  }

  var_238c14ec4bd4acbc = function_568a31bc8f674b20(var_1f018d5ffd81d419);

  foreach(entity in var_238c14ec4bd4acbc) {
    if(isDefined(var_1f018d5ffd81d419.Nameplates)) {
      return;
    }

    if(!function_86617683e08eef95(entity)) {
      continue;
    }

    var_1f018d5ffd81d419.Nameplates = entity;
    function_192d292203f0c351(entity);
  }
}

function private function_86617683e08eef95(entity) {
  if(entity.classname == "player") {
    return (entity.team != self.team);
  } else {
    var_f45c5779ffb4b55 = 0;

    if(isDefined(entity.aicategory)) {
      var_f45c5779ffb4b55 = level.var_69ca1da6a51846f1[entity.aicategory] ?? var_f45c5779ffb4b55;
    }

    return (var_f45c5779ffb4b55 >= 3);
  }

  return false;
}

function private function_192d292203f0c351(entity) {
  players = level.players;

  if(utility::issharedfuncdefined(#"game", #"getteamdata")) {
    players = [[utility::getsharedfunc(#"game", #"getteamdata")]](self.team, "players");
  }

  foreach(player in players) {
    player function_6377d5d587b16dd1(entity);
  }
}

function private function_c55ecad643dbb3e3(var_1f018d5ffd81d419) {
  if(!isDefined(var_1f018d5ffd81d419.Nameplates)) {
    return;
  }

  players = level.players;

  if(utility::issharedfuncdefined(#"game", #"getteamdata")) {
    players = [[utility::getsharedfunc(#"game", #"getteamdata")]](self.team, "players");
  }

  foreach(player in players) {
    player function_9a10590a664f365b();
  }

  var_1f018d5ffd81d419.Nameplates = undefined;
}

function private function_6377d5d587b16dd1(entity) {
  self[[utility::getsharedfunc(#"hash_c3b495b702a9a954", #"show_health_bar")]](entity, self);
}

function private function_9a10590a664f365b() {
  self[[utility::getsharedfunc(#"hash_c3b495b702a9a954", #"hash_7a0370e47321eb4e")]]();
}

function private onplayerkilled(params) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_vision_pulse");
  params.attacker function_72757833aff0c581(params.victim, params, bundle.var_c929773e13ee5f19, bundle.var_dd30a7f20fa6072a);
}

function private onagentkilled(params) {
  if(isDefined(params.eattacker) && self.var_b6fba264632f0984 != "despawn") {
    bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_vision_pulse");
    params.eattacker function_72757833aff0c581(params.victim, params, bundle.var_fcdfad194b9446d3, bundle.var_6cb8a26946de1b48);
  }
}

function private function_610fe043d1b5d3a(params) {
  if(self.var_56c65bfb13ade932.var_ed8c4a01365a816) {
    bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_vision_pulse");
    params.var_c51019672dba8767 function_6b6e6a35c012d8d2(params.targetent, bundle.var_cf826b1ab9b6d66b, bundle.var_8d3181bb3140df33);
  }
}

function private function_72757833aff0c581(victim, params, var_3a7a02b0aaebd4a4, var_50d8c32e1d9ae7b3) {
  if(!victim.var_b52498c11832e4ea) {
    return;
  }

  var_b5254294b138ae4e = self getentitynumber();

  foreach(entnum in victim.var_b52498c11832e4ea) {
    var_ef748e149cfdf376 = getentbynum(entnum);

    if(entnum == var_b5254294b138ae4e) {
      if(var_3a7a02b0aaebd4a4) {
        namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_3a7a02b0aaebd4a4);
      }
    } else if(!player_utility::playersareenemies(self, var_ef748e149cfdf376)) {
      if(var_50d8c32e1d9ae7b3) {
        var_ef748e149cfdf376 namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_50d8c32e1d9ae7b3);
      }
    }

    var_4414124ccf55031e = var_ef748e149cfdf376 utility::callsharedfunc("super_vision_pulse", #"hash_8ae2ea78813ee0dd");

    if(var_4414124ccf55031e) {
      var_ef748e149cfdf376 function_91a98a0d19e9826a(var_4414124ccf55031e);
    }
  }

  victim.var_b52498c11832e4ea = undefined;
}

function private function_91a98a0d19e9826a(var_4414124ccf55031e) {
  var_1f018d5ffd81d419 = self.var_56c65bfb13ade932;
  var_1f018d5ffd81d419.var_2a4350fe4b336a6f++;

  if(var_1f018d5ffd81d419.var_2a4350fe4b336a6f >= var_4414124ccf55031e.var_65af1664bc038dfe) {
    self notify(#"hash_ac9044f9a88a2c1a", var_4414124ccf55031e.var_fe58711e0713af45);
    var_1f018d5ffd81d419.var_2a4350fe4b336a6f = 0;
  }
}

function private function_63bd8f24b3cf6ce3(params) {
  if(!isPlayer(params.eattacker)) {
    return;
  }

  return function_ae6c76b392cc6c3(params, params.eattacker);
}

function private function_eedc44033d765d3b(params) {
  var_ef748e149cfdf376 = params.eattacker function_bff1589f31799b82();

  if(!var_ef748e149cfdf376) {
    return;
  }

  return function_ae6c76b392cc6c3(params, var_ef748e149cfdf376);
}

function private function_ae6c76b392cc6c3(params, var_ef748e149cfdf376) {
  damage = params.idamage;
  agents = var_ef748e149cfdf376.var_56c65bfb13ade932.var_f6e9adc3ecc6f9b7;
  damagemultiplier = var_ef748e149cfdf376.var_56c65bfb13ade932.var_e6c6ac2a4bdb06a;

  if(!agents || !damagemultiplier || params.var_754388dc3c8ae2de) {
    return damage;
  }

  foreach(agent in agents) {
    if(agent.entity == self) {
      damage *= damagemultiplier;
      params.var_754388dc3c8ae2de = 1;
    }
  }

  return damage;
}

function private onplayerdamaged(params) {
  if(!function_2d151a6a490ae745(params.victim)) {
    return;
  }

  params.idamage *= self.var_56c65bfb13ade932.var_76dc9f4e34f789a5;
}

function private function_bff1589f31799b82() {
  squadmates = squad_utility::getsquadmembers(self.team, 1);

  foreach(ally in squadmates) {
    if(ally.var_56c65bfb13ade932) {
      return ally;
    }
  }
}

function private function_a8a58a663a3ad567(var_1f018d5ffd81d419) {
  self endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"hash_33aa3999e3cd8ad7");
  self endon(#"hash_e88df886d8c5f653");
  self endon(#"hash_441ddcaf3a5dbee5");
  var_1f018d5ffd81d419.debugcircle = {};
  var_1f018d5ffd81d419.debugcircle game_utility::questcircle_create("<dev string:x80>", var_1f018d5ffd81d419.origin, var_1f018d5ffd81d419.currentradius);
  var_1f018d5ffd81d419.debugcircle game_utility::questcircle_showtoplayer(self);

  while(true) {
    var_1f018d5ffd81d419.debugcircle game_utility::function_d46d8731ed9d281(var_1f018d5ffd81d419.currentradius);
    waitframe();
  }
}

function private function_333b0e312c16a7(var_1f018d5ffd81d419) {
  utility::waittill_any("<dev string:x8b>", "<dev string:xaf>", "<dev string:xcc>", "<dev string:xe1>");

  if(var_1f018d5ffd81d419.debugcircle) {
    var_1f018d5ffd81d419.debugcircle game_utility::questcircle_delete();
    var_1f018d5ffd81d419.debugcircle = undefined;
  }
}

function private function_60fc5db51617d1ba(scriptable, var_1f8b5103710d81e7) {
  if(var_1f8b5103710d81e7 && isPlayer(self)) {
    if(!isDefined(scriptable.var_a11d8ac76c2a441e)) {
      scriptable.var_a11d8ac76c2a441e = [];
    }

    scriptable.var_a11d8ac76c2a441e[scriptable.var_a11d8ac76c2a441e.size] = self;
  }

  if(scriptable.var_a11d8ac76c2a441e && isPlayer(self) && !var_1f8b5103710d81e7) {
    assertmsg("<dev string:xf5>" + scriptable getentitynumber() + "<dev string:x112>");
  }

  if(!isDefined(self.var_3f3b99223d20a25d)) {
    self.var_3f3b99223d20a25d = [];
  }

  self.var_3f3b99223d20a25d[self.var_3f3b99223d20a25d.size] = scriptable;
}

function private function_40ca10dce82de0f(scriptable) {
  if(scriptable.var_a11d8ac76c2a441e) {
    scriptable.var_a11d8ac76c2a441e = arrayremove(scriptable.var_a11d8ac76c2a441e, self);

    if(scriptable.var_a11d8ac76c2a441e.size == 0) {
      scriptable.var_a11d8ac76c2a441e = undefined;
    }
  }

  self.var_3f3b99223d20a25d = arrayremove(self.var_3f3b99223d20a25d, scriptable);
}

function private function_475202a861cfbc70(entity) {
  squadmates = squad_utility::getsquadmembers(self.team, 1);

  foreach(ally in squadmates) {
    var_1f018d5ffd81d419 = ally.var_56c65bfb13ade932;

    if(!isDefined(var_1f018d5ffd81d419)) {
      continue;
    }

    if(!isDefined(var_1f018d5ffd81d419.var_f6e9adc3ecc6f9b7[entity getentitynumber()])) {
      continue;
    }

    bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_vision_pulse");
    var_3fcf53625e9d890e = function_e547d40bdae197a6(entity, bundle);
    disableoutline(entity, var_3fcf53625e9d890e);
    break;
  }
}