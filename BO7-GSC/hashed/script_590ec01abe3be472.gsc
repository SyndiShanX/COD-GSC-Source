/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_590ec01abe3be472.gsc
**********************************************/

#using script_437ee0f94301721b;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_bdb08507b3b7b94;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\asm\asm;
#using scripts\common\devgui;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_8d759bae7ed7f14b;

function function_2b091127547f62bc(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("uranus_fireball_burning_vfx", settings.var_b132d11a51169f2);
  }

  devgui_init();
}

function function_9e99a130d38645c3() {
  thread function_7eb2a767be1d0347();
  zombie_uranus::function_13fe58fc3447964("uranus_skill_fireball", &function_571b331c1ff7f339);
  zombie_uranus::function_f3455f197a2babfe(#"hash_a04fd9398c184d66", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.fireballcooldown);
  level zombie_utils::function_dfae6a5bd222c586(&function_943d8dd3946c8611);

  if(function_fd8cf5519f853dcb()) {
    thread function_439cdbdae1d5db6c();
  }
}

function private function_7eb2a767be1d0347() {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_e629f6f5e1821cd = [];
  waitframe();
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  for(i = 0; i < 2; i++) {
    tag = i == 0 ? "tag_eye_fx_le" : "tag_eye_fx_ri";
    var_c696d7fa28d21b27 = i == 0 ? "eye_le" : "eye_ri";
    origin = self gettagorigin(tag, 1) ?? self.origin;
    angles = self gettagangles(tag, 1) ?? self.angles;
    eye = utility::spawn_model(settings.eyeballmodel, origin, angles);
    eye.tag = tag;
    eye.var_c696d7fa28d21b27 = var_c696d7fa28d21b27;

    if(utility::hastag(self.model, tag)) {
      eye linkTo(self, tag, (0, 0, 0), (0, 0, 0));
    }

    thread utility::delete_on_death(eye);
    self.var_e629f6f5e1821cd[self.var_e629f6f5e1821cd.size] = eye;
  }
}

function private function_d40a87ba769b0824() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_ef5024a5fbb12030");
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_1f94c920c21b44a0 = 1;
  function_f21ad2814bbffb10(1);
  utility::function_32b24db3127bff40("fireball", "charging");
  zombie_uranus::function_8b93ea0ccfb68fb6("uranus_fireball");
  zombie_uranus::function_e746cae7b301ec8f(#"hash_61ccd92bbf0ca313");
  zombie_uranus::function_e746cae7b301ec8f(#"hash_a04fd9398c184d66");
  var_e710619aa388161 = namespace_9cd089cdedbfd3bd::function_cda57855e80cbb23("fireball_attack_intro");
  var_5f21f017afdfa868 = max(0, settings.var_5b23edba0c7d706 - var_e710619aa388161);
  thread watch_interrupt();
  wait var_5f21f017afdfa868;
  self asmsetstate(self.asmname, "fireball_attack_intro");
  var_65eec6a195986c27 = settings.var_5b23edba0c7d706 - var_5f21f017afdfa868;
  self waittill(#"fire");
  function_a1601949a8a5bfaf();

  if(randomint(100) < 20) {
    level thread zm_quest::function_d5ef98341fd6a057([#"hash_3044598fbeb736d1"]);
  }
}

function function_a1601949a8a5bfaf() {
  positions = [];

  foreach(tgt in self.var_f653689e540abc5b) {
    positions[positions.size] = tgt.origin;
  }

  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  radius = settings.var_aaf26eb043de23c0 + 10;
  positions = function_63d777a889756429(positions, radius);
  function_d9fdaa0276421d28();

  for(i = 0; i < positions.size && i < self.var_e629f6f5e1821cd.size; i++) {
    thread function_1ea32792c990abd4(i, positions[i]);
  }

  wait 0.5;
  function_7bdb0376757bef66();
}

function private function_f21ad2814bbffb10(on) {
  foreach(eye in self.var_e629f6f5e1821cd) {
    eye utility::function_32b24db3127bff40("eye", on ? "activated" : "off");
  }
}

function private function_d9fdaa0276421d28() {
  foreach(eye in self.var_e629f6f5e1821cd) {
    eye utility::function_32b24db3127bff40("eye", "fire");
  }
}

function private watch_interrupt() {
  level endon(#"game_ended");
  self endon(#"death");
  utility::waittill_any("death", "uranus_damaged");
  asm::asm_fireevent(self.asmname, "exit_loop");

  if(self.var_1f94c920c21b44a0) {
    function_7bdb0376757bef66();
  }
}

function private function_7bdb0376757bef66() {
  self.var_1f94c920c21b44a0 = 0;
  self notify(#"hash_5832be480675e057");
  function_f21ad2814bbffb10(0);
  utility::function_32b24db3127bff40("fireball", "off");
  zombie_uranus::function_e340ac80ef36145a("uranus_fireball");
}

function private function_1ea32792c990abd4(var_6c140ec0a912f1e9, pos) {
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  eye = self.var_e629f6f5e1821cd[var_6c140ec0a912f1e9];
  from = self gettagorigin(eye.tag);
  Fireball = utility::spawn_model(settings.fireballmodel, from, eye.angles);
  Fireball.owner = self;
  Fireball utility::function_32b24db3127bff40("trail", "on");
  pos = utility::drop_to_ground(pos, 250, -1000);
  thread function_989fb54f38428e35(eye, Fireball, pos);
}

function function_989fb54f38428e35(eye, Fireball, pos) {
  level endon(#"game_ended");
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_8008c0c095690471 = utility::drop_to_ground(pos, 50, -1000);
  dir = vectorNormalize(var_8008c0c095690471 - eye.origin);
  dir2 = vectornormalize2(dir);
  right = vectorcross(dir2, (0, 0, 1));
  var_f43c1a02e2323cae = getdvarfloat(@ "hash_e73a4fde3801435b", 30);
  var_dcf43df9d099a2b9 = getdvarfloat(@ "hash_a1a678e828894893", 1500);
  var_752e3a0410243efe = rotatepointaroundvector(right, dir, var_f43c1a02e2323cae);
  var_83147204d6bfa29b = getdvarfloat(@ "hash_fff795cb67712eb5", 800);
  startpos = eye.origin + var_752e3a0410243efe * var_83147204d6bfa29b;
  marker = utility::spawn_model(settings.fireballmodel, var_8008c0c095690471);
  marker utility::function_32b24db3127bff40("marker", "on");
  thread utility::delete_on_death(marker);
  var_17a0e3e3bed1e3d8 = getdvarfloat(@ "hash_3da9ffa97ee9d177", 1);
  Fireball.angles = vectortoangles(var_752e3a0410243efe);

  if(var_17a0e3e3bed1e3d8 > 0 && var_dcf43df9d099a2b9 > 0) {
    var_974caac5174e66dd = getdvarfloat(@ "hash_b92a8ad75d58f475", 0.05);
    var_974ca9c5174e64aa = getdvarfloat(@ "hash_b92a89d75d58f242", 0.1);
    Fireball moveTo(Fireball.origin + var_752e3a0410243efe * var_dcf43df9d099a2b9, var_17a0e3e3bed1e3d8, var_974caac5174e66dd, var_974ca9c5174e64aa);
  }

  Fireball childthread function_ec48fd38d78d86f3(var_8008c0c095690471, eye, marker);

  if(var_17a0e3e3bed1e3d8 > 0) {
    wait var_17a0e3e3bed1e3d8;
  }

  distance2 = distance2d(var_8008c0c095690471, Fireball.origin);
  var_534289cabbb88ee9 = getdvarfloat(@ "hash_d95fb506b2f8f02", 0.5);
  var_96e81673dd3580eb = Fireball.origin + var_752e3a0410243efe * distance2 * var_534289cabbb88ee9;
  drawpath = 0;

  if(function_fd8cf5519f853dcb()) {
    drawpath = 1;
  }

  flytime = getdvarfloat(@ "hash_abcdc7a8a24e5e76", settings.var_461921d6e02df67d) - var_17a0e3e3bed1e3d8;
  Fireball thread utility::function_8001268940441423(Fireball.origin, var_8008c0c095690471, var_96e81673dd3580eb, flytime, drawpath);
  Fireball waittill(#"hash_3aaabdb590d2ac2a", hitpos);
  Fireball notify(#"off_bezier_curve");

  if(hitpos) {
    if(marker) {
      marker utility::function_32b24db3127bff40("marker", "off");
      marker delete();
    }

    Fireball function_741ea52e654410bd();
  }

  wait 1.5;

  if(Fireball) {
    Fireball delete();
  }
}

function function_741ea52e654410bd() {
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
  Fireball = self;
  attacker = Fireball.owner;
  Fireball utility::function_32b24db3127bff40("trail", "off");
  Fireball utility::function_32b24db3127bff40("explosion", "on");
  explodeorigin = utility::drop_to_ground(Fireball.origin, 150, -300) + (0, 0, 10);
  earthquake = settings.fireballearthquake;
  earthquakeadvanced(earthquake.magnitudemax, earthquake.magnitudemid, earthquake.magnitudemin, earthquake.duration, explodeorigin, earthquake.radiusmin, earthquake.radiusmid, earthquake.radiusmax);
  radiusdamage(explodeorigin, settings.fireballexplosionradius, settings.var_d2c5188320d0b583, settings.var_d2e80e8320f6e73d, attacker, "MOD_EXPLOSIVE");
  var_f946e1465b181103 = getaiarrayinradius(explodeorigin, settings.fireballexplosionradius, "team_two_hundred");

  foreach(zombie in var_f946e1465b181103) {
    if(isalive(zombie) && zombie.subclass == "zombie_base") {
      throttle::throttle_wait_in_queue(level.var_a883d7b6fcb3e35c.var_4def85738bdd9da6, zombie);

      if(isalive(zombie)) {
        zombie kill();
        corpse = zombie getcorpseentity();

        if(isDefined(corpse)) {
          var_854e30d98ebcc406 = corpse.origin - explodeorigin + (0, 0, 10);
          var_d9ecbf82ea45f4eb = max(settings.fireballexplosionradius - distance2d(corpse.origin, explodeorigin), 0);
          corpse startragdollfromimpact("torso_upper", var_854e30d98ebcc406 * var_d9ecbf82ea45f4eb);
        }
      }
    }
  }

  thread function_fcaf04936a2a1d35(Fireball);
}

function function_ec48fd38d78d86f3(var_8008c0c095690471, eye, marker) {
  Fireball = self;
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
  timeout = gettime() + utility::function_4b74c15943231980(10);

  while(self && gettime() < timeout) {
    dir = anglesToForward(Fireball.angles);

    if(function_fd8cf5519f853dcb()) {
      sphere(Fireball.origin, 50, (1, 0, 0), 0, 1);
      line(Fireball.origin, Fireball.origin + dir * 350, (1, 0, 0), 1, 0, 1);
    }

    lastpos = Fireball.origin;
    result = trace::sphere_trace(lastpos, Fireball.origin, 50, [Fireball, eye]);

    if(result["fraction"] < 1) {
      hitpos = result["position"];
      break;
    }

    waitframe();
    dir = vectorNormalize(Fireball.origin - lastpos);

    if(dir != (0, 0, 0)) {
      Fireball.angles = vectortoangles(dir);
    }
  }

  self notify(#"hash_3aaabdb590d2ac2a", hitpos);
}

function function_fcaf04936a2a1d35(Fireball) {
  level endon(#"game_ended");
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
  attacker = Fireball.owner;
  overridecontents = trace::create_contents(0, 1, 1);
  result = Fireball trace::ray_trace(Fireball.origin + (0, 0, 50), Fireball.origin + (0, 0, -1000), [Fireball], overridecontents);

  if(result["fraction"] < 1) {
    pos = result["position"];
  } else {
    pos = Fireball.origin;
  }

  fxobj = spawnfx(utility::getfx("uranus_fireball_burning_vfx"), pos);
  triggerfx(fxobj);

  if(function_fd8cf5519f853dcb()) {
    duration = utility::function_329f35afae907694(settings.var_7c408652d398064e);
    thread utility::draw_circle(pos, settings.var_aaf26eb043de23c0, (1, 0, 0), 1, 0, duration);
  }

  fxobj utility::delaycall(settings.var_7c408652d398064e + 1, &delete);
  tick = settings.var_c6394dffed9c5bb7 > 0 ? settings.var_c6394dffed9c5bb7 : 0.5;
  count = settings.var_7c408652d398064e / tick;

  for(i = 0; i < count; i++) {
    if(!attacker) {
      break;
    }

    radiusdamage(pos, settings.var_aaf26eb043de23c0, settings.var_586c8e60f01b77f, settings.var_586c8e60f01b77f, attacker, "MOD_FIRE");
    wait tick;
  }
}

function function_943d8dd3946c8611(params) {
  if(params.eattacker.animsetname != "zombie_uranus" || params.smeansofdeath != "MOD_FIRE") {
    return -1;
  }

  target = self;
  settings = params.eattacker.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  target effect_burn::burn(1, 0, settings.var_c6394dffed9c5bb7, params.eattacker, "uranus_fireball_burn");
  return -1;
}

function function_571b331c1ff7f339() {
  if(getdvarint(@ "hash_d0cde55542ca7360")) {
    return anim.failure;
  }

  if(!zombie_uranus::function_420be0b5922e064b()) {
    return 0;
  }

  if(zombie_uranus::function_56bba925f7e670ca() < 2) {
    return 0;
  }

  if(self.var_1f94c920c21b44a0) {
    return 0;
  }

  if(zombie_uranus::function_77fe61b379db2fef(#"hash_a04fd9398c184d66")) {
    return 0;
  }

  return 1;
}

function private function_63d777a889756429(positions, mindist) {
  if(mindist <= 0 || positions.size <= 1) {
    return positions;
  }

  while(true) {
    changed = 0;

    for(i = 0; i < positions.size; i++) {
      for(j = i + 1; j < positions.size; j++) {
        dist = distance2d(positions[i], positions[j]);

        if(dist < mindist) {
          if(dist == 0) {
            dir = rotatepointaroundvector((0, 0, 1), (1, 0, 0), randomfloatrange(0, 360));
          } else {
            dir = positions[i] - positions[j];
          }

          dir = vectornormalize2(dir);
          push = max(5, (mindist - dist) * 0.5);
          positions[i] += dir * push;
          positions[j] -= dir * push;
          changed = 1;
        }
      }
    }

    if(!changed) {
      break;
    }
  }

  return positions;
}

function function_69087bcdf65f1231(taskid, params) {
  self.var_f653689e540abc5b = zombie_uranus::function_976534a40ba39879(0, 2);

  if(self.var_f653689e540abc5b.size == 0) {
    return anim.failure;
  }

  if(self.var_f653689e540abc5b.size == 1) {
    self.var_f653689e540abc5b[self.var_f653689e540abc5b.size] = self.var_f653689e540abc5b[0];
  }

  return anim.success;
}

function function_a43ef8c59fa74174(taskid, params) {
  if(self.var_f653689e540abc5b.size == 0) {
    return anim.failure;
  }

  thread function_d40a87ba769b0824();
  return anim.success;
}

function function_e292a0efbab6f217(taskid, params) {
  return anim.success;
}

function private devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>" + "<dev string:x48>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x52>", "<dev string:x67>", &function_1a852e4eac6632a9, 1, 30);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x85>", "<dev string:x91>", &function_dee7214fddae820b, undefined, 31);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa7>", "<dev string:xb4>", &function_8528718b89494834, 1, 32);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc1>", "<dev string:xd3>", &function_e7d5558a52a65a83, 1, 33);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xee>", "<dev string:x104>", &function_96b56e250dde0ef6, 1, 34);
  devgui::function_77df7fe7dd273e10();
}

function private function_1a852e4eac6632a9() {
  devgui::function_3f8a26ec96988e80("<dev string:x11c>", @ "hash_d0cde55542ca7360");
}

function private function_e7d5558a52a65a83() {
  devgui::function_3f8a26ec96988e80("<dev string:x13e>", @ "hash_793ebc9378d65f8a");
  URANUS = level.var_144986768358085e;

  if(function_fd8cf5519f853dcb()) {
    URANUS thread function_439cdbdae1d5db6c();
    return;
  }

  URANUS notify(#"hash_352560f90d010c16");
}

function private function_fd8cf5519f853dcb() {
  return getdvarint(@ "hash_793ebc9378d65f8a");
}

function private function_dee7214fddae820b() {
  URANUS = level.var_144986768358085e;

  if(URANUS && URANUS function_69087bcdf65f1231()) {
    tgt = URANUS utility::callsharedfunc(#"zombie_uranus", #"hash_fddaede65cd5e4f5");
    var_231b2d914fed7408 = {
      #angles: (0, 0, 0), #origin: tgt
    };
    URANUS.var_f653689e540abc5b = [var_231b2d914fed7408, var_231b2d914fed7408];
    URANUS function_a43ef8c59fa74174();
  }
}

function private function_439cdbdae1d5db6c() {
  self notify(#"hash_dd12f69f68c275ae");
  self endon(#"hash_dd12f69f68c275ae");
  self endon(#"hash_352560f90d010c16");

  while(true) {
    foreach(eye in self.var_e629f6f5e1821cd) {
      sphere(self gettagorigin(eye.tag), 100, (1, 0, 0));
      fwd = anglesToForward(eye.angles);
      line(eye.origin, eye.origin + fwd * 500, (1, 0, 0), 1, 0, 1);
    }

    waitframe();
  }
}

function private function_8528718b89494834() {
  level endon(#"game_ended");
  URANUS = level.var_144986768358085e;
  URANUS endon(#"death");
  URANUS function_d9fdaa0276421d28();
  wait 1;
  URANUS function_f21ad2814bbffb10(0);
}

function private function_96b56e250dde0ef6() {
  level endon(#"game_ended");
  var_8008c0c095690471 = devgui::function_97024c0a6d1256a6();
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
  Fireball = utility::spawn_model(settings.fireballmodel, var_8008c0c095690471);
  Fireball.owner = level.var_144986768358085e;
  Fireball function_741ea52e654410bd();
  wait 1;
  Fireball delete();
}

# /