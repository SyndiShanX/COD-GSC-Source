/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6161d8375e1280e.gsc
*********************************************/

#using script_5560f3066718e34c;
#using script_5fead3bc6567669a;
#using script_6549c4611bbb9960;
#using scripts\asm\shared\mp\utility;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\ob;

#namespace namespace_d627e841259e0b5c;

function private autoexec __init__system__() {
  system::register(#"razor", undefined, &precache, undefined);
}

function private precache() {
  utility::add_fx("razor_overcharge_trail", "vfx_sat_light_doa_pickup_glow_green_ztron");
  utility::add_fx("razor_overcharge_target", "vfx_sat_light_doa_pickup_glow_green_ztron");

  level thread function_a337c4abeb072549();
}

function private function_a337c4abeb072549() {
  var_a650b985ec45a7ad = 0.5;
  var_aa8f698ea5c73184 = max(int(20 * var_a650b985ec45a7ad), 1);

  while(true) {
    if(isDefined(level.var_4c46eae4ddd9b960)) {
      level.var_4c46eae4ddd9b960 = utility::array_removedead_or_dying(level.var_4c46eae4ddd9b960);
      var_b9521f381a37ab36 = getdvarint(@ "hash_de02cd7650c08906", 0);

      if(var_b9521f381a37ab36) {
        foreach(RAZOR in level.var_4c46eae4ddd9b960) {
          if(isalive(RAZOR)) {
            RAZOR kill();
          }
        }

        setDvar(@ "hash_de02cd7650c08906", 0);
      }

      if(getdvarint(@ "hash_374b878d8d65bb08", 0)) {
        foreach(RAZOR in level.var_4c46eae4ddd9b960) {
          if(isalive(RAZOR)) {
            print3d(RAZOR.origin + (0, 0, 72), "<dev string:x24>", (1, 1, 0), 1, 0.8, var_aa8f698ea5c73184, 0);
          }
        }
      }

      if(getdvarint(@ "hash_7d6ca17d496048e1", 0)) {
        foreach(RAZOR in level.var_4c46eae4ddd9b960) {
          if(isalive(RAZOR)) {
            print3d(RAZOR.origin + (0, 0, 60), "<dev string:x36>", (1, 1, 0), 1, 0.8, var_aa8f698ea5c73184, 0);
          }
        }
      }
    }

    wait var_a650b985ec45a7ad;
  }
}

function init(taskid) {
  RAZOR = self;
  level callback::callback(#"hash_9a299cdcfc8a796a", {
    #RAZOR: RAZOR
  });
  RAZOR function_b69170f93fd1bb45();

  if(!isDefined(level.var_4c46eae4ddd9b960)) {
    level.var_4c46eae4ddd9b960 = [];
  }

  level.var_4c46eae4ddd9b960[level.var_4c46eae4ddd9b960.size] = RAZOR;

  return anim.success;
}

function shouldteleport(taskid, params) {
  RAZOR = self;

  if(getdvarint(@ "hash_374b878d8d65bb08", 0)) {
    return anim.failure;
  }

  if(isDefined(RAZOR.callbacks[#"hash_20f2195a792fe267"])) {
    var_78b9f658d7f1e5fc = RAZOR getaiblackboarddynamic("last_teleport_start_time") ?? 0;
    shouldteleport = RAZOR callback::response(0, #"hash_20f2195a792fe267", {
      #var_78b9f658d7f1e5fc: var_78b9f658d7f1e5fc
    });
  } else {
    var_4b207d5f289915d9 = RAZOR getaiblackboarddynamic("teleport_debounce_end") ?? 0;
    shouldteleport = gettime() >= var_4b207d5f289915d9;
  }

  if(!shouldteleport) {
    return anim.failure;
  }

  return anim.success;
}

function private function_b69170f93fd1bb45() {
  RAZOR = self;
  RAZOR.var_4351894026b8ad18 = {
    #teleportdistance: 400, #var_c4c8e715e8cef74b: 5
  };
}

function private function_649c3493f949541e() {
  RAZOR = self;
  angles = RAZOR getplayerangles();
  pitch = angleclamp180(angles[0]);
  pitch = clamp(pitch, RAZOR.var_4351894026b8ad18.var_c4c8e715e8cef74b * -1, RAZOR.var_4351894026b8ad18.var_c4c8e715e8cef74b);
  angles = (pitch, angles[1], 0);
  forward = anglesToForward(angles);
  var_fda6f8fcad6fd904 = randomintrange(60, 120);

  if(utility::cointoss()) {
    var_fda6f8fcad6fd904 *= -1;
  }

  direction = rotatevector(forward, (0, var_fda6f8fcad6fd904, 0));
  capsule = RAZOR getcollision("stand");
  radius = capsule.capsule_radius;
  height = capsule.capsule_halfheight + capsule.capsule_midpoint_height + capsule.capsule_radius;
  heightoffset = (0, 0, height / 2);
  tracestart = RAZOR.origin + heightoffset;
  traceend = tracestart + direction * RAZOR.var_4351894026b8ad18.teleportdistance;
  var_855a1c95c8f87d5c = teleport::function_c33d160170c4d03(traceend);

  if(var_855a1c95c8f87d5c) {
    var_855a1c95c8f87d5c += heightoffset;
    contents = teleport::function_fecaa5985cc1ba5f();
    traceresult = trace::sphere_trace(tracestart, var_855a1c95c8f87d5c, radius, RAZOR, contents);

    if(traceresult["fraction"] < 1) {
      var_855a1c95c8f87d5c = traceresult["shape_position"];
    }
  }

  var_4713618a1528edce = {
    #var_43718e5d70973abe: var_855a1c95c8f87d5c
  };
  var_84375a2858ae0a57 = RAZOR callback::response(0, #"hash_77581cf1ebaf5f7b", var_4713618a1528edce);

  if(var_84375a2858ae0a57) {
    assert(isDefined(var_4713618a1528edce.var_75279a674dedfdeb));
    var_855a1c95c8f87d5c = var_4713618a1528edce.var_75279a674dedfdeb;
    RAZOR.var_ace4896b0731607 = var_4713618a1528edce;
  } else if(var_855a1c95c8f87d5c) {
    if(getdvarint(@ "hash_e9b0e88454e8bf21", 0)) {
      var_aeb146048c3847dc = RAZOR.origin + (0, 0, 5);
      var_d3105908209476a5 = var_aeb146048c3847dc + forward * 20;
      line(var_aeb146048c3847dc, var_d3105908209476a5, (1, 1, 1), 1, 0, 400);
      var_9d82b07af62d74b9 = var_aeb146048c3847dc + direction * 20;
      line(var_aeb146048c3847dc, var_9d82b07af62d74b9, (0, 1, 0), 1, 0, 400);
      sphere(var_855a1c95c8f87d5c, 3, (1, 1, 0), 0, 400);
      line(RAZOR.origin, var_855a1c95c8f87d5c, (1, 1, 0), 1, 0, 400);
      print3d(var_855a1c95c8f87d5c, "<dev string:x4a>", (1, 1, 0), 1, 0.75, 400, 0);
    }
  }

  return var_855a1c95c8f87d5c;
}

function private function_354465f71f91a7c5(var_56217c131fbd83ea) {
  self notify(#"hash_260fb73603e37686");
  self endon(#"hash_260fb73603e37686");
  RAZOR = self;
  RAZOR endon(#"death");
  RAZOR setscriptablepartstate("teleport_fx", "teleport_finish");
  wait 1;
  RAZOR setscriptablepartstate("teleport_fx", "off");
}

function private function_a7c6495f347b732d(location, duration) {
  self notify(#"hash_3fa45c695db4f0a8");
  self endon(#"hash_3fa45c695db4f0a8");
  RAZOR = self;
  RAZOR endon(#"death");
  RAZOR setbtgoalpos(3, location);
  RAZOR setbtgoalRadius(3, 16);
  RAZOR.fixednode = 1;
  wait duration;
  RAZOR.fixednode = 0;
  RAZOR clearbtgoal(3);
}

function private function_74807152cbcc81c(var_56217c131fbd83ea, var_4d61da830e8bc79e) {
  RAZOR = self;
  RAZOR endon(#"death");
  RAZOR val::set("razor_teleport", "damage", 0);
  RAZOR function_786bb6aa1b76c7ee("last_teleport_start_time", gettime());
  RAZOR function_786bb6aa1b76c7ee("teleport_done", 0);
  RAZOR thread function_a7c6495f347b732d(RAZOR.origin, level.framedurationseconds);
  RAZOR setscriptablepartstate("teleport_fx", "teleport_start");
  waitframe();
  RAZOR thread function_a7c6495f347b732d(var_56217c131fbd83ea, var_4d61da830e8bc79e);
  RAZOR teleport::function_39fb9b6876d9527d(var_56217c131fbd83ea, 1);
  RAZOR thread function_354465f71f91a7c5(var_56217c131fbd83ea);
  RAZOR function_786bb6aa1b76c7ee("teleport_done", 1);
  RAZOR val::reset_all("razor_teleport");
}

function function_1fc8402d751d89c3(taskid) {
  RAZOR = self;
  RAZOR.var_ace4896b0731607 = undefined;
  var_56217c131fbd83ea = RAZOR function_649c3493f949541e();

  if(!var_56217c131fbd83ea) {
    return anim.failure;
  }

  if(!RAZOR.var_ace4896b0731607) {
    var_1a6c9b1e8a0bc922 = 65536;

    if(distancesquared(var_56217c131fbd83ea, RAZOR.origin) < var_1a6c9b1e8a0bc922) {
      return anim.failure;
    }
  }

  RAZOR function_786bb6aa1b76c7ee("teleport_start_success", 1);
  RAZOR callback::callback(#"hash_ea491f8bd85b22e0");
  RAZOR thread function_74807152cbcc81c(var_56217c131fbd83ea, randomfloatrange(0.5, 1));
  return anim.success;
}

function function_9fb947a92bc560b0(taskid, params) {
  RAZOR = self;
  teleport_done = RAZOR getaiblackboarddynamic("teleport_done") ?? 0;

  if(teleport_done) {
    return anim.success;
  }

  return anim.running;
}

function function_643eced8d9376256(taskid) {
  RAZOR = self;
  RAZOR function_786bb6aa1b76c7ee("teleport_done", 0);

  if(RAZOR.var_ace4896b0731607) {
    assert(RAZOR getaiblackboarddynamic("<dev string:x5f>"));
  }

  if(RAZOR getaiblackboarddynamic("teleport_start_success")) {
    RAZOR function_786bb6aa1b76c7ee("teleport_start_success", 0);
    var_ace252447b09b3d3 = randomintrange(3000, 5000);
    RAZOR function_786bb6aa1b76c7ee("teleport_debounce_end", gettime() + var_ace252447b09b3d3);
    var_c1bc5b0978436a70 = RAZOR getaiblackboarddynamic("overcharge_debounce_end") ?? 0;
    var_5b00534a9cafb4ec = gettime() + 1000;

    if(var_c1bc5b0978436a70 < var_5b00534a9cafb4ec) {
      RAZOR function_786bb6aa1b76c7ee("overcharge_debounce_end", var_5b00534a9cafb4ec);
    }

    RAZOR callback::callback(#"hash_743a17b5d2cdff27");
  }

  RAZOR.var_ace4896b0731607 = undefined;
  return anim.success;
}

function function_dda5c6f6cbfc210a(taskid) {
  RAZOR = self;

  if(getdvarint(@ "hash_7d6ca17d496048e1", 0)) {
    return anim.failure;
  }

  var_4b207d5f289915d9 = RAZOR getaiblackboarddynamic("overcharge_debounce_end") ?? 0;

  if(gettime() < var_4b207d5f289915d9) {
    return anim.failure;
  }

  if(RAZOR.armorhealth < RAZOR.maxarmorhealth * 0.5) {
    return anim.success;
  }

  return anim.failure;
}

function function_e026a9e378929a9c(taskid) {
  RAZOR = self;
  RAZOR.var_f60dbf61db635d0b = [];
  RAZOR function_786bb6aa1b76c7ee("overcharge_update_end", gettime() + 1500);
  RAZOR function_786bb6aa1b76c7ee("overcharge_ally_debounce_end", gettime() + 500);
  RAZOR.armorhealth = RAZOR.maxarmorhealth;
  RAZOR thread function_627e0fe3e0ece17d();
  return anim.success;
}

function function_488ae8ed6b213a41(taskid, params) {
  RAZOR = self;
  var_ae48f0f8fb8f14eb = RAZOR getaiblackboarddynamic("overcharge_update_end") ?? 0;

  if(gettime() > var_ae48f0f8fb8f14eb) {
    return anim.success;
  }

  var_16854df95a998d64 = RAZOR getaiblackboarddynamic("overcharge_ally_debounce_end") ?? 0;

  if(gettime() < var_16854df95a998d64) {
    return anim.running;
  }

  friendlies = getaiarrayinradius(RAZOR.origin, 2000, RAZOR.team);

  foreach(teammate in friendlies) {
    if(teammate == RAZOR || !isalive(teammate)) {
      continue;
    }

    if(!teammate.maxarmorhealth || teammate.armorhealth == teammate.maxarmorhealth) {
      continue;
    }

    if(arraycontains(RAZOR.var_f60dbf61db635d0b, teammate)) {
      continue;
    }

    RAZOR thread function_76f5b7624f27d5ee(teammate);
    var_1186da92f39ef7df = gettime() + 100;
    RAZOR function_786bb6aa1b76c7ee("overcharge_ally_debounce_end", var_1186da92f39ef7df);
    break;
  }

  return anim.running;
}

function function_5cc43a445e085b65(taskid) {
  RAZOR = self;
  RAZOR notify(#"overcharge_end");
  RAZOR function_786bb6aa1b76c7ee("overcharge_debounce_end", gettime() + 15000);
  RAZOR.var_f60dbf61db635d0b = undefined;
  return anim.success;
}

function private function_627e0fe3e0ece17d() {
  RAZOR = self;

  if(isDefined(RAZOR.var_c945a9da69d2fc6e)) {
    return;
  }

  var_c16e8946d253c0ce = RAZOR utility::function_1808878d1c511ce8();

  if(!isDefined(var_c16e8946d253c0ce)) {
    return;
  }

  RAZOR.var_c945a9da69d2fc6e = var_c16e8946d253c0ce;
  var_c16e8946d253c0ce linkTo(RAZOR, "j_head", (0, 0, 0), (0, 0, 0));
  playFXOnTag(utility::getfx("razor_overcharge_target"), var_c16e8946d253c0ce, "tag_origin");
  RAZOR utility::waittill_any("death", "overcharge_end");
  stopFXOnTag(utility::getfx("razor_overcharge_target"), var_c16e8946d253c0ce, "tag_origin");
  var_c16e8946d253c0ce utility::delaycall(0.5, &delete);

  if(isDefined(RAZOR)) {
    RAZOR.var_c945a9da69d2fc6e = undefined;
  }
}

function private function_76f5b7624f27d5ee(var_726a3daa179c0c69) {
  RAZOR = self;
  RAZOR.var_f60dbf61db635d0b[RAZOR.var_f60dbf61db635d0b.size] = var_726a3daa179c0c69;
  var_c16e8946d253c0ce = utility::function_1808878d1c511ce8(RAZOR getcentroid(), (0, 0, 0));

  if(!isDefined(var_c16e8946d253c0ce)) {
    return;
  }

  playFXOnTag(utility::getfx("razor_overcharge_trail"), var_c16e8946d253c0ce, "tag_origin");
  timeout = gettime() + 10000;

  while(isalive(var_726a3daa179c0c69) && gettime() < timeout) {
    target_origin = var_726a3daa179c0c69 getcentroid();
    dist_to_target = distance(var_c16e8946d253c0ce.origin, target_origin);

    if(dist_to_target < 25) {
      stopFXOnTag(utility::getfx("razor_overcharge_trail"), var_c16e8946d253c0ce, "tag_origin");
      var_726a3daa179c0c69 thread function_2f727e5b10fdede9(var_c16e8946d253c0ce);
      return;
    } else {
      travel_time = dist_to_target / 1000;
      var_c16e8946d253c0ce moveTo(target_origin, travel_time);
    }

    waitframe();
  }

  if(!isalive(var_726a3daa179c0c69)) {
    killfxontag(utility::getfx("razor_overcharge_trail"), var_c16e8946d253c0ce, "tag_origin");
    wait 0.1;
  }

  var_c16e8946d253c0ce delete();
}

function private function_2f727e5b10fdede9(fxent) {
  var_b608d30f5672b7ce = self;

  if(var_b608d30f5672b7ce.maxarmorhealth) {
    var_b608d30f5672b7ce.armorhealth = var_b608d30f5672b7ce.maxarmorhealth;
    playFXOnTag(utility::getfx("razor_overcharge_target"), fxent, "tag_origin");
    fxent linkTo(var_b608d30f5672b7ce, "j_head", (0, 0, 0), (0, 0, 0));
    var_b608d30f5672b7ce utility::waittill_notify_or_timeout("death", 0.5);
    stopFXOnTag(utility::getfx("razor_overcharge_target"), fxent, "tag_origin");
    wait 0.5;
  }

  fxent delete();
}

function function_7144b18f8b209443(taskid, params) {
  RAZOR = self;

  if(isDefined(RAZOR.callbacks[#"hash_d1496b2ebd724dcb"])) {
    var_3b0e88701692e2de = RAZOR getaiblackboarddynamic("last_mega_jump_start_time") ?? 0;
    shouldteleport = RAZOR callback::response(0, #"hash_d1496b2ebd724dcb", {
      #var_3b0e88701692e2de: var_3b0e88701692e2de
    });
  } else {
    var_4b207d5f289915d9 = RAZOR getaiblackboarddynamic("mega_jump_debounce_end") ?? 0;
    shouldteleport = gettime() >= var_4b207d5f289915d9;
  }

  if(!shouldteleport) {
    return anim.failure;
  }

  return anim.success;
}

function private function_19868ac59bb3314c() {
  RAZOR = self;
  var_2153df3b05bab27 = RAZOR.origin;
  var_7cf552a045ec4772 = randomintrange(128, 1800);
  var_5fd01385bde60e8c = rotatevector(anglesToForward(RAZOR.angles), (0, randomint(360), 0));
  var_4e1ff885afc47f22 = RAZOR.origin + var_5fd01385bde60e8c * var_7cf552a045ec4772;
  var_4e1ff885afc47f22 = getclosestpointonnavmesh(var_4e1ff885afc47f22);
  var_b647018b2d624684 = var_4e1ff885afc47f22 + (0, 0, 650);
  var_de1ccfa13154a3fd = var_4e1ff885afc47f22 + (0, 0, -100);
  trace_result = RAZOR trace::ai_trace(var_b647018b2d624684, var_de1ccfa13154a3fd);

  if(trace_result["fraction"] <= 0.95) {
    var_4e1ff885afc47f22 = trace_result["shape_position"];
    return [var_2153df3b05bab27, var_4e1ff885afc47f22];
  }
}

function function_5b924c5d8846748c(taskid, params) {
  RAZOR = self;
  RAZOR thread function_220f3d2693b19a45();
  return anim.success;
}

function function_488131ed389df4e3(taskid, params) {
  RAZOR = self;
  var_eb67133f6d0e1057 = RAZOR getaiblackboarddynamic("preparing_for_mega_jump") ?? 0;

  if(var_eb67133f6d0e1057) {
    return anim.running;
  }

  return anim.success;
}

function private function_aac5123df254ce1d() {
  self notify(#"hash_73ea505909d7fcf0");
  self endon(#"hash_73ea505909d7fcf0");
  RAZOR = self;
  RAZOR endon(#"death");
  RAZOR setscriptablepartstate("super_mega_jump", "takeoff");
  RAZOR waittill(#"razor_mega_jump_land");
  RAZOR setscriptablepartstate("super_mega_jump", "impact");
  wait 1;
  RAZOR setscriptablepartstate("super_mega_jump", "off");
}

function private function_67245da2263c6cfc(end, movetime, gravity, var_84bc1be24c8853e7) {
  delta = end - self.origin;
  drop = 0.5 * gravity * squared(movetime);
  drop *= var_84bc1be24c8853e7;
  vel = (delta - drop) / movetime;
  return vel;
}

function private function_c1bca5539c2151e(RAZOR, jump_end) {
  mover = self;
  var_25214b3188d90aee = (0, 0, -1);
  gravity = getgravity();
  move_time = 2.5;
  var_65d2a35b6552bbbe = mover function_67245da2263c6cfc(jump_end, move_time, gravity, var_25214b3188d90aee);
  start = mover.origin;
  start_time_ms = gettime();
  end_time_ms = start_time_ms + move_time * 1000;
  var_7df0fd988275fbdb = 1;
  var_fd3f92881518a94a = 0.95;
  var_ee8257e5c548d01e = 3;
  var_5fe2c5971e2d42c1 = level.framedurationseconds * var_ee8257e5c548d01e;

  while(gettime() <= end_time_ms) {
    var_779faf0c0e1b92ba = (gettime() - start_time_ms) * 0.001;
    var_85cb95fe8d3ce3a2 = var_25214b3188d90aee * 0.5 * gravity * squared(var_779faf0c0e1b92ba);
    mover.origin = start + var_779faf0c0e1b92ba * var_65d2a35b6552bbbe + var_85cb95fe8d3ce3a2;

    if(var_7df0fd988275fbdb % var_ee8257e5c548d01e == 0) {
      var_ac42b2aff462619a = var_779faf0c0e1b92ba + var_5fe2c5971e2d42c1 + level.framedurationseconds;
      var_85cb95fe8d3ce3a2 = var_25214b3188d90aee * 0.5 * gravity * squared(var_ac42b2aff462619a);
      var_8ea5229724e16786 = start + var_ac42b2aff462619a * var_65d2a35b6552bbbe + var_85cb95fe8d3ce3a2;
      var_f2c61c5d3b0ac3d1 = trace::create_solid_ai_contents(1);
      trace_result = RAZOR trace::ai_trace(mover.origin, var_8ea5229724e16786, undefined, RAZOR, var_f2c61c5d3b0ac3d1);

      if(trace_result["fraction"] < var_fd3f92881518a94a) {
        var_5f4122cdc192ea5c = trace_result["shape_position"];
        var_6bf3ffd3c453a09b = distance(mover.origin, var_5f4122cdc192ea5c);
        var_188a7928257f66f = distance(mover.origin, var_8ea5229724e16786);
        var_3a3b3f477f7200be = var_6bf3ffd3c453a09b / var_188a7928257f66f * var_5fe2c5971e2d42c1;

        if(var_3a3b3f477f7200be > 0) {
          mover moveTo(var_5f4122cdc192ea5c, var_3a3b3f477f7200be, 0, 0);
          mover waittill(#"movedone");
        }

        break;
      }
    }

    var_7df0fd988275fbdb++;
    waitframe();
  }
}

function private function_8f9fb1dd44016f35() {
  RAZOR = self;
  var_a5fab10f9055a0f1 = 256;

  if(ob::nightmare()) {
    radiusdamage(RAZOR.origin, 128, 1000, 500, RAZOR);
  } else {
    radiusdamage(RAZOR.origin, var_a5fab10f9055a0f1, 30, 5, RAZOR);
  }

  var_fc34ba2af1bf33a4 = getplayersinradius(RAZOR.origin, var_a5fab10f9055a0f1);

  foreach(player in var_fc34ba2af1bf33a4) {
    if(!RAZOR cansee(player)) {
      continue;
    }

    var_f33f8b9259fbb7e9 = vectorNormalize(player.origin - RAZOR.origin);
    player knockback(var_f33f8b9259fbb7e9, 600, 1);
    stun_duration = 2;
    player utility::setplayerstunned();
    player thread weapon_utility::cleanupconcussionstun(stun_duration);
    player thread shellshock_utility_cpmp::_shellshock(%"sat_ob_razor_mega_jump_impact", #"stun", stun_duration, 1, 1500);
    player playRumbleOnEntity("damage_heavy");
  }

  earthquake(0.65, 0.95, RAZOR.origin, 800);
}

function private function_220f3d2693b19a45() {
  RAZOR = self;
  RAZOR endon(#"death");
  RAZOR function_786bb6aa1b76c7ee("preparing_for_mega_jump", 1);
  var_887c61941305730d = undefined;
  jump_end = undefined;
  var_cfe799b3f8098a69 = {
    #var_eb4fa5ef492fcbeb: 0
  };

  while(RAZOR callback::response(0, #"hash_c6a9aa40faded202", var_cfe799b3f8098a69)) {
    if(isDefined(var_cfe799b3f8098a69.var_c32f1dabd0a40652) && isDefined(var_cfe799b3f8098a69.var_61eb9e7b72b14237)) {
      var_887c61941305730d = var_cfe799b3f8098a69.var_c32f1dabd0a40652;
      jump_end = var_cfe799b3f8098a69.var_61eb9e7b72b14237;
      break;
    } else if(!var_cfe799b3f8098a69.var_eb4fa5ef492fcbeb) {
      RAZOR function_786bb6aa1b76c7ee("preparing_for_mega_jump", 0);
      return;
    }

    waitframe();
  }

  if(!(isDefined(var_887c61941305730d) && isDefined(jump_end))) {
    var_160a6154a3b3dbc9 = RAZOR function_19868ac59bb3314c();

    if(!var_160a6154a3b3dbc9) {
      RAZOR function_786bb6aa1b76c7ee("preparing_for_mega_jump", 0);
      return;
    }

    var_887c61941305730d = var_160a6154a3b3dbc9[0];
    jump_end = var_160a6154a3b3dbc9[1];
  }

  RAZOR enabletraversals(0);
  var_7d8e2e147d98fcea = distancesquared(RAZOR.origin, var_887c61941305730d);
  var_8b85425a7273abe5 = 8;

  if(var_7d8e2e147d98fcea > var_8b85425a7273abe5 * var_8b85425a7273abe5) {
    RAZOR callback::callback(#"hash_ea491f8bd85b22e0");
    var_e6d991eeadf17aa3 = randomfloatrange(1, 2);
    RAZOR function_74807152cbcc81c(var_887c61941305730d, var_e6d991eeadf17aa3);
    wait var_e6d991eeadf17aa3;
  }

  RAZOR function_786bb6aa1b76c7ee("preparing_for_mega_jump", 0);
  RAZOR function_786bb6aa1b76c7ee("last_mega_jump_start_time", gettime());
  var_dd2a2d1f98740710 = vectorNormalize(jump_end - RAZOR.origin);
  var_fe77d3d43a66bc97 = vectortoangles(var_dd2a2d1f98740710);
  var_a1986bbc32c0436a = utility::function_1808878d1c511ce8(RAZOR.origin, (0, var_fe77d3d43a66bc97[1], 0));
  RAZOR thread utility::delete_on_death(var_a1986bbc32c0436a);

  while(ai::function_4dfef669cb588e3f(RAZOR)) {
    waitframe();
  }

  RAZOR motionwarpcancel();
  RAZOR linkTo(var_a1986bbc32c0436a, "tag_origin", (0, 0, 0), (0, 0, 0));
  RAZOR utility::animscripted_single("mega_jump", 1);
  RAZOR thread function_aac5123df254ce1d();
  RAZOR callback::callback(#"hash_f095f31175704c94", {
    #jump_end: jump_end, #var_887c61941305730d: var_887c61941305730d
  });

  if(ob::nightmare()) {
    level thread function_ba77161cc021d53e(jump_end + (0, 0, 8), (0, 0, 0), 0, "razor_mega_jump_land");
  }

  var_a1986bbc32c0436a function_c1bca5539c2151e(RAZOR, jump_end);
  RAZOR notify(#"razor_mega_jump_land");
  RAZOR thread function_8f9fb1dd44016f35();
  wait 0.1;
  RAZOR utility::animscripted_clear();
  RAZOR unlink();
  var_a1986bbc32c0436a delete();
  RAZOR enabletraversals(1);
  RAZOR thread function_a7c6495f347b732d(RAZOR.origin, randomfloatrange(1, 2));
  var_ace252447b09b3d3 = randomintrange(5000, 10000);
  RAZOR function_786bb6aa1b76c7ee("mega_jump_debounce_end", gettime() + var_ace252447b09b3d3);
  var_ace252447b09b3d3 = randomintrange(3000, 5000);
  RAZOR function_786bb6aa1b76c7ee("teleport_debounce_end", gettime() + var_ace252447b09b3d3);
  RAZOR callback::callback(#"hash_e77d2088d2c8e47b");
}

function function_ba77161cc021d53e(origin, angles, duration, flag) {
  tag = level utility::function_1808878d1c511ce8(origin, angles);

  if(!isDefined(level._effect["razor_land_target"])) {
    utility::add_fx("razor_land_target", "vfx_sat_wc_vgo_boss_attack_target_01_nm");
  }

  waitframe();
  playFXOnTag(level._effect["razor_land_target"], tag, "tag_origin");

  if(isDefined(flag)) {
    level.RAZOR waittill(flag);
  } else {
    wait duration;
  }

  killfxontag(level._effect["razor_land_target"], tag, "tag_origin");
  tag delete();
}