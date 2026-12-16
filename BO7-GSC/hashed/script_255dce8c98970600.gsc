/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_255dce8c98970600.gsc
**********************************************/

#using script_437ee0f94301721b;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_bdb08507b3b7b94;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\asm\asm;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_769ced9d80e09249;

function function_2b091127547f62bc(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    if(settings.beamvfx) {
      utility::add_fx("uranus_beam_vfx", settings.beamvfx);
    }
  }

  devgui_init();
}

function function_c07f28f550def456() {
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  model = settings.var_90cf7bf03220eeec ?? "tag_origin";
  self.var_c427a46a02eb5407 = [];

  for(i = 0; i < 4; i++) {
    var_d98cbdbf78dfd4ad = utility::spawn_model(model, self.origin);
    self.var_c427a46a02eb5407[self.var_c427a46a02eb5407.size] = var_d98cbdbf78dfd4ad;
    thread utility::delete_on_death(var_d98cbdbf78dfd4ad);
  }

  thread function_4cdde8ae9b84391f();
  namespace_bdf7104c266ba81d::function_f3455f197a2babfe(#"hash_93e3001c9613e202", settings.beamcooldown);
  namespace_bdf7104c266ba81d::function_13fe58fc3447964("uranus_skill_beam", &function_4331df0fcd03ce23);

  level.var_144986768358085e = self;
}

function private function_4cdde8ae9b84391f() {
  level endon(#"game_ended");
  self endon(#"death");
  waitframe();
  origin = self gettagorigin("tag_laser", 1) ?? self.origin;
  self.var_4a28d3c527b2e986 = utility::spawn_model("tag_origin", origin);

  if(utility::hastag(self.model, "tag_laser")) {
    self.var_4a28d3c527b2e986 linkTo(self, "tag_laser", (0, 0, 0), (0, 0, 0));
  }

  thread utility::delete_on_death(self.var_4a28d3c527b2e986);
}

function private function_6e866852257883f6(target, var_65eec6a195986c27) {
  self notify(#"hash_eb1db5438be23015");
  self endon(#"hash_eb1db5438be23015");
  level endon(#"game_ended");
  self endon(#"death");
  namespace_bdf7104c266ba81d::function_8b93ea0ccfb68fb6("uranus_beam");
  self.var_b0a4e88b9f3ff8de = 1;
  thread function_37c9c6af1e3f99e5();
  var_e710619aa388161 = namespace_9cd089cdedbfd3bd::function_cda57855e80cbb23("beam_attack_intro");
  var_5f21f017afdfa868 = max(0, var_65eec6a195986c27 - var_e710619aa388161);
  thread function_b96fc95130ccca70(var_5f21f017afdfa868);
  utility::function_32b24db3127bff40("beam", "charging");
  endtime = gettime() + var_65eec6a195986c27 * 1000;
  var_598eea12d4cedaae = self.var_c427a46a02eb5407[0];
  var_598eea12d4cedaae.origin = target getcentroid();
  var_4eb68ebd215ed4a4 = 1;
  thread namespace_bdf7104c266ba81d::function_4f207bbc7016596a(var_598eea12d4cedaae, var_4eb68ebd215ed4a4, "beam_charge_end");

  if(randomint(100) < 20) {
    level thread zm_quest::function_d5ef98341fd6a057([#"hash_cf2a4ccb4aa472cc"]);
  }

  while(isalive(target) && gettime() < endtime) {
    var_598eea12d4cedaae.origin = target getcentroid();
    waitframe();
  }

  beam_charge_end();

  if(!self.interrupted) {
    function_722da2bb68e35dd1();
    return;
  }

  beam_attack_end();
}

function private function_722da2bb68e35dd1() {
  thread namespace_bdf7104c266ba81d::function_4f207bbc7016596a(self.var_c427a46a02eb5407[0], 1, "beam_attack_end");
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_ec321071a4812eb3 = 1;

  switch (level.players.size) {
    case 2:
      var_ec321071a4812eb3 = maxint(settings.var_9155aac59f74d23c, 1);
      break;
    case 3:
      var_ec321071a4812eb3 = maxint(settings.var_fe6520c1e00ce2cf, 1);
      break;
    case 4:
      var_ec321071a4812eb3 = maxint(settings.var_4c106bcd6431326e, 1);
      break;
  }

  targets = namespace_bdf7104c266ba81d::function_976534a40ba39879(0, var_ec321071a4812eb3, 1);

  foreach(index, target in targets) {
    var_598eea12d4cedaae = self.var_c427a46a02eb5407[index];
    var_598eea12d4cedaae.origin = target getcentroid();
    thread beam_attack(target, var_598eea12d4cedaae);
  }
}

function function_b96fc95130ccca70(waittime) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"uranus_damaged");

  if(waittime > 0) {
    wait waittime;
  }

  self asmsetstate(self.asmname, "beam_attack_intro");
}

function private beam_charge_end() {
  utility::function_32b24db3127bff40("beam", "off");
  self.var_b0a4e88b9f3ff8de = 0;
  self notify(#"beam_charge_end");
}

function private function_37c9c6af1e3f99e5() {
  self notify(#"hash_d3a2086e77e9d2d2");
  self endon(#"hash_d3a2086e77e9d2d2");
  level endon(#"game_ended");
  self endon(#"beam_attack_end");
  utility::waittill_any("death", "uranus_damaged");

  if(self.asmname) {
    asm::asm_fireevent(self.asmname, "exit_loop");
  }

  if(self.var_b0a4e88b9f3ff8de) {
    beam_charge_end();
    return;
  }

  beam_attack_end();
}

function private beam_attack(target, var_598eea12d4cedaae) {
  level endon(#"game_ended");
  self endon(#"beam_attack_end");
  self endon(#"death");
  target_is_player = isPlayer(target);

  if(target_is_player && !namespace_bdf7104c266ba81d::function_3aab6cb71f474cb3(target)) {
    waitframe();

    while(!namespace_bdf7104c266ba81d::function_3aab6cb71f474cb3(target)) {
      if(!isalive(target)) {
        beam_attack_end(var_598eea12d4cedaae);
        return;
      }

      waitframe();
    }

    wait 1;

    if(!isalive(target)) {
      beam_attack_end(var_598eea12d4cedaae);
      return;
    }
  }

  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  if(!isDefined(var_598eea12d4cedaae)) {
    var_598eea12d4cedaae = self.var_c427a46a02eb5407[0];
  }

  var_598eea12d4cedaae.origin = function_ae0c9ceb81c9a9a0(self.var_4a28d3c527b2e986.origin, var_598eea12d4cedaae.origin);
  beamfx = playfxontagsbetweenclients(utility::getfx("uranus_beam_vfx"), self.var_4a28d3c527b2e986, "tag_origin", var_598eea12d4cedaae, "tag_origin");
  var_598eea12d4cedaae.beamfx = beamfx;
  var_598eea12d4cedaae utility::function_7c10ea82c1e305b8("beam", "beam_on");
  var_598eea12d4cedaae.active = 1;
  endtime = gettime() + settings.beamduration * 1000;
  damagetick = settings.var_c5b639bcb6641385;
  damagetime = 0;
  var_6a7a8979cf7218c9 = "uranus_beam_burn";
  var_a77a7baed79d52a2 = 0;
  var_5a9884ed05674567 = 1;
  var_d5bcc47692b14a2a = 0.5;
  self.var_b9c6eeb2c345de0f = 1;
  aimtarget = var_598eea12d4cedaae.origin;
  wait settings.var_c2941f23a40c83af;
  var_a7e29cb81df4dab6 = undefined;
  childthread function_105d5a9a648ba620(var_598eea12d4cedaae);

  while(gettime() < endtime) {
    if(target_is_player && !target) {
      beam_attack_end(var_598eea12d4cedaae);
      return;
    }

    dt = utility::function_6f5d2e1f1ff70482(getframeduration());
    start = self.var_4a28d3c527b2e986.origin;

    if(target.var_ec7e771b34ba50f4 && target.var_ec7e771b34ba50f4 >= gettime() || namespace_bdf7104c266ba81d::function_3aab6cb71f474cb3(target)) {
      if(isPlayer(target)) {
        current_pos = target getcentroid();
        var_a7e29cb81df4dab6 = function_d04925771d5d9441(start, current_pos, var_a7e29cb81df4dab6, target);
        target_pos = var_a7e29cb81df4dab6.target_pos;
      } else {
        target_pos = target.origin;
      }

      dir = target_pos - aimtarget;
      dis = length(dir);
      dir = vectorNormalize(dir);
      var_30f8e2c396c318a = settings.var_4efeb0dc1132b23;

      if(isdvardefined(@ "hash_3a022f345e64eedd")) {
        var_30f8e2c396c318a = getdvarfloat(@ "hash_3a022f345e64eedd");
      }

      speed = min(var_30f8e2c396c318a, dis);
      aimtarget += dir * speed * dt;
      var_598eea12d4cedaae.origin = aimtarget;
    } else if(!target.var_ec7e771b34ba50f4 || gettime() > target.var_ec7e771b34ba50f4) {
      target = namespace_bdf7104c266ba81d::function_976534a40ba39879(0, 1)[0];

      if(!target) {
        var_639794d3fec083a5 = getrandomnavpoint(var_598eea12d4cedaae.origin, 500);
        target = {
          #var_ec7e771b34ba50f4: gettime() + 2000, #origin: var_639794d3fec083a5
        };
      }
    }

    var_598eea12d4cedaae.origin = function_ae0c9ceb81c9a9a0(start, var_598eea12d4cedaae.origin);
    end = var_598eea12d4cedaae.origin;
    contents = trace::create_contents(1);
    beamradius = settings.beamradius;
    spherecasts = physics_spherecast(start, end, beamradius, contents, self, "physicsquery_all");

    foreach(spherecast in spherecasts) {
      ent = spherecast["entity"];

      if(isPlayer(ent)) {
        damage = settings.var_55508b53329e7d8c;
      } else if(isai(ent) && isalive(ent)) {
        damage = ent.maxhealth * settings.var_f9339acc6ff32da7;
      } else {
        continue;
      }

      if(ent utility::ent_flag("uranus_beam_hit")) {
        continue;
      }

      self.var_2a10eeffc2e8566e = 1;
      ent dodamage(damage, spherecast["position"], self, self, "MOD_PROJECTILE");
      self.var_2a10eeffc2e8566e = undefined;
      ent utility::ent_flag_set("uranus_beam_hit");
      ent thread utility::ent_flag_clear_delayed("uranus_beam_hit", damagetick);
      ent effect_burn::burn(var_5a9884ed05674567, var_a77a7baed79d52a2, var_d5bcc47692b14a2a, self, var_6a7a8979cf7218c9);
    }

    waitframe();
  }

  beam_attack_end(var_598eea12d4cedaae);
}

function private function_ae0c9ceb81c9a9a0(start, end) {
  var_c24ddc4df778888c = vectorNormalize(end - start);
  end += var_c24ddc4df778888c * 500;
  contents = trace::create_default_contents(1);
  result = trace::ray_trace(start, end, self, contents);

  if(result["fraction"] < 1) {
    return result["position"];
  }

  return end;
}

function private function_d04925771d5d9441(start, current_pos, var_9babf953f2de9ab2 = {
  #var_d8da4bca78a8014a: [], #var_ee8e66e0b65975a: 0, #target_pos: undefined, #var_6bb0cbaf7de22337: 0, #var_bc80ae1760d9ab2d: 0, #var_45c5a35b24049d16: undefined
}, target) {
  can_see = 0;

  if(sighttracepassed(start, current_pos, 0, self, target)) {
    var_9babf953f2de9ab2.var_45c5a35b24049d16 = current_pos;
    var_9babf953f2de9ab2.var_bc80ae1760d9ab2d = gettime();
    var_9babf953f2de9ab2.target_pos = current_pos;
    var_9babf953f2de9ab2.var_ee8e66e0b65975a = gettime();

    can_see = 1;

    var_9babf953f2de9ab2.var_d8da4bca78a8014a = [];
    var_9babf953f2de9ab2.var_d8da4bca78a8014a[var_9babf953f2de9ab2.var_d8da4bca78a8014a.size] = current_pos;
  } else {
    if(var_9babf953f2de9ab2.var_d8da4bca78a8014a.size < 5) {
      radius = undefined;
      var_83beaa896eded17a = undefined;
      pos = undefined;

      if(var_9babf953f2de9ab2.var_45c5a35b24049d16) {
        if(gettime() - var_9babf953f2de9ab2.var_bc80ae1760d9ab2d > 1000 && gettime() - var_9babf953f2de9ab2.var_6bb0cbaf7de22337 > 1000) {
          radius = 100;
          var_83beaa896eded17a = 10;
          pos = var_9babf953f2de9ab2.var_45c5a35b24049d16;
        }
      } else if(gettime() - var_9babf953f2de9ab2.var_6bb0cbaf7de22337 > 1000) {
        if(var_9babf953f2de9ab2.var_d8da4bca78a8014a.size > 0) {
          radius = 100;
          var_83beaa896eded17a = 10;
          pos = var_9babf953f2de9ab2.var_d8da4bca78a8014a[0];
        } else {
          radius = 200;
          var_83beaa896eded17a = 10;
          pos = current_pos;
        }
      }

      if(radius && var_83beaa896eded17a && pos) {
        var_4d7d4fdebb3384d2 = function_9893c17aac823dac(start, pos, radius, var_83beaa896eded17a, self, target);

        if(var_4d7d4fdebb3384d2) {
          var_9babf953f2de9ab2.var_6bb0cbaf7de22337 = gettime();
          var_9babf953f2de9ab2.var_d8da4bca78a8014a[var_9babf953f2de9ab2.var_d8da4bca78a8014a.size] = var_4d7d4fdebb3384d2;
        }
      }
    }

    if(var_9babf953f2de9ab2.target_pos && gettime() - var_9babf953f2de9ab2.var_ee8e66e0b65975a < 1000) {} else if(var_9babf953f2de9ab2.var_d8da4bca78a8014a.size) {
      if(var_9babf953f2de9ab2.var_d8da4bca78a8014a.size == 1) {
        var_9babf953f2de9ab2.target_pos = var_9babf953f2de9ab2.var_d8da4bca78a8014a[0];
      } else {
        var_9babf953f2de9ab2.target_pos = var_9babf953f2de9ab2.var_d8da4bca78a8014a[randomint(var_9babf953f2de9ab2.var_d8da4bca78a8014a.size)];
      }

      var_9babf953f2de9ab2.var_ee8e66e0b65975a = gettime();
    } else {
      var_9babf953f2de9ab2.target_pos = current_pos;
    }
  }

  if(getdvarint(@ "hash_c1f461426843072d", 0)) {
    color = can_see ? (0, 1, 0) : (1, 0, 0);
    debug::sphere(var_9babf953f2de9ab2.target_pos, 5, color, 0.5);
  }

  return var_9babf953f2de9ab2;
}

function private function_9893c17aac823dac(start, pos, radius, maxpoints, var_dac8f572c916ce9d, var_dac8f272c916c804) {
  navpoints = getrandomnavpoints(pos, radius, maxpoints);

  if(!navpoints || !navpoints.size) {
    return;
  }

  foreach(point in navpoints) {
    if(distancesquared(pos, point) <= 100) {
      continue;
    }

    if(sighttracepassed(start, point, 0, var_dac8f572c916ce9d, var_dac8f272c916c804)) {
      return point;
    }
  }
}

function function_105d5a9a648ba620(target) {
  level endon(#"game_ended");
  self endon(#"beam_attack_end");
  self endon(#"death");
  earthquake = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.beamearthquake;

  while(true) {
    earthquakeadvanced(earthquake.magnitudemax, earthquake.magnitudemid, earthquake.magnitudemin, earthquake.duration, target.origin, earthquake.radiusmin, earthquake.radiusmid, earthquake.radiusmax);
    wait earthquake.duration;
  }
}

function private beam_attack_end(var_598eea12d4cedaae) {
  if(var_598eea12d4cedaae) {
    var_598eea12d4cedaae utility::function_7c10ea82c1e305b8("beam", "beam_off");
    var_598eea12d4cedaae.active = 0;

    if(var_598eea12d4cedaae.beamfx) {
      var_598eea12d4cedaae.beamfx delete();
      var_598eea12d4cedaae.beamfx = undefined;
    }
  } else if(self.var_c427a46a02eb5407) {
    foreach(var_d98cbdbf78dfd4ad in self.var_c427a46a02eb5407) {
      var_d98cbdbf78dfd4ad utility::function_7c10ea82c1e305b8("beam", "beam_off");

      if(var_d98cbdbf78dfd4ad.beamfx) {
        var_d98cbdbf78dfd4ad.beamfx delete();
        var_d98cbdbf78dfd4ad.beamfx = undefined;
      }

      var_d98cbdbf78dfd4ad.active = 0;
    }
  }

  var_dc9701e5ec8e014a = 0;

  foreach(var_d98cbdbf78dfd4ad in self.var_c427a46a02eb5407) {
    if(var_d98cbdbf78dfd4ad.active) {
      var_dc9701e5ec8e014a++;
    }
  }

  if(isalive(self) && var_dc9701e5ec8e014a == 0) {
    namespace_bdf7104c266ba81d::function_e746cae7b301ec8f(#"hash_93e3001c9613e202");
    namespace_bdf7104c266ba81d::function_e746cae7b301ec8f(#"hash_61ccd92bbf0ca313");
    self.var_b9c6eeb2c345de0f = 0;
    asm::asm_fireevent(self.asmname, "exit_loop");
    namespace_bdf7104c266ba81d::function_e340ac80ef36145a("uranus_beam");
    self notify(#"beam_attack_end");
  }
}

function function_4331df0fcd03ce23() {
  if(getdvarint(@ "hash_3e917da7a30eaca2")) {
    return false;
  }

  if(!namespace_bdf7104c266ba81d::function_420be0b5922e064b()) {
    return false;
  }

  if(self.var_b0a4e88b9f3ff8de || self.var_b9c6eeb2c345de0f) {
    return false;
  }

  if(namespace_bdf7104c266ba81d::function_77fe61b379db2fef(#"hash_93e3001c9613e202")) {
    return false;
  }

  return true;
}

function function_413aab3dbef9d757(taskid, params) {
  targets = namespace_bdf7104c266ba81d::function_976534a40ba39879(0);

  if(targets.size == 0) {
    return anim.failure;
  }

  self.var_b9ccc2459bdce040 = targets[0];

  if(!self.var_b9ccc2459bdce040) {
    return anim.failure;
  }

  return anim.success;
}

function function_7c672c96bd082e1a(taskid, params) {
  if(!self.var_b9ccc2459bdce040) {
    return anim.failure;
  }

  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  thread function_6e866852257883f6(self.var_b9ccc2459bdce040, settings.var_805c58c776827370);
  return anim.success;
}

function function_30e91464a2e74e89(taskid, params) {
  if(!isalive(self.var_b9ccc2459bdce040)) {
    return anim.failure;
  }

  if(self.var_b0a4e88b9f3ff8de) {
    return anim.running;
  }

  return anim.success;
}

function function_6623732813443d3a(taskid, params) {
  thread beam_attack(self.var_b9ccc2459bdce040);
  return anim.success;
}

function function_23c8aa9574c946a9(taskid, params) {
  if(self.var_b9c6eeb2c345de0f) {
    return anim.running;
  }

  return anim.success;
}

function devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>" + "<dev string:x48>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4e>", "<dev string:x63>", &function_56929a5b8baa7273, 1, 20);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x76>", "<dev string:x82>", &function_4941ee280b223c0d, 0, 21);
  devgui::function_77df7fe7dd273e10();
}

function private function_56929a5b8baa7273(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x94>", @ "hash_3e917da7a30eaca2");
}

function private function_4941ee280b223c0d() {
  URANUS = level.var_144986768358085e;

  if(!URANUS) {
    return;
  }

  [URANUS.var_b9ccc2459bdce040] = URANUS namespace_bdf7104c266ba81d::function_976534a40ba39879(0);

  if(!URANUS.var_b9ccc2459bdce040) {
    return;
  }

  settings = URANUS.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  URANUS function_6e866852257883f6(URANUS.var_b9ccc2459bdce040, settings.var_805c58c776827370);
}

# /