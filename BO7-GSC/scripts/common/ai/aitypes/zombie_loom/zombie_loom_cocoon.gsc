/************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_loom\zombie_loom_cocoon.gsc
************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\common\status_effects\effect_stun.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\common\ai\aitypes\zombie_loom\zombie_loom_web.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\mp_agent_damage;

#namespace namespace_d8b2e96388216f48;

function precache(aitypescriptbundle) {
  var_22e5e17527a4b653 = getscriptbundle("zombieaisettings:" + aitypescriptbundle.zombieaisetting);

  if(var_22e5e17527a4b653) {
    var_2239e8b9bfdd4e33 = getscriptbundlefieldvalue(var_22e5e17527a4b653.var_394d3c5e6fa40c50, #"hash_b3f24bff3c6b4f54");
    var_a1c507b3b4cbfe6b = getscriptbundlefieldvalue(var_22e5e17527a4b653.var_394d3c5e6fa40c50, #"hash_ffdb282c6fad936b");
  }

  if(var_2239e8b9bfdd4e33) {
    utility::add_fx("loom_cocoon_oneshot", var_2239e8b9bfdd4e33);
  }

  if(var_a1c507b3b4cbfe6b) {
    utility::add_fx("loom_cocoon_impact", var_a1c507b3b4cbfe6b);
  }
}

function function_dac9152f7581d586() {
  callback::get_template(self.animsetname) callback::add("out_playable_space", &out_playable_space);
  callback::get_template(self.animsetname) callback::add("in_playable_space", &in_playable_space);
}

function init() {
  self.var_99342d1bc5777121 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_99342d1bc5777121;
  self.var_e508d3d150ef12f3 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e508d3d150ef12f3;
  self.var_21ad7d10138bed0a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_21ad7d10138bed0a;
  self.var_10ff74dbc3145263 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_10ff74dbc3145263;
  self.var_ce84e974506d2c50 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ce84e974506d2c50;
  self.var_80bdd5b7339864bd = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_80bdd5b7339864bd;
  self.var_e3b354d56829a28e = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e3b354d56829a28e));
  self.var_d520bd594ad1bf27 = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d520bd594ad1bf27));
  self.var_4016a2314b839e98 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4016a2314b839e98;
  self.var_7e3f71d4e5078658 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7e3f71d4e5078658;
  self.var_117ffe14504a5d0d = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_117ffe14504a5d0d / 100;
  thread function_6074e272c793c33e();
  thread function_fb7caeb9049a7e6();
  thread function_486f2967d62b683d();
}

function private function_6949346401b6229c(var_f1fbc291f2430b1e) {
  if(var_f1fbc291f2430b1e) {
    self function_f2df0257c63f229("disable_cocoon_attack");
    return;
  }

  self function_786bb6aa1b76c7ee("disable_cocoon_attack", 1);
}

function private out_playable_space(params) {
  function_6949346401b6229c(0);
}

function private in_playable_space(params) {
  function_6949346401b6229c(1);
}

function function_fa06a29f1f56226a(taskid, params) {
  if(self.var_65b01ce7e518592 && !self.var_a19488f9eea377f6) {
    self.var_a19488f9eea377f6 = self.var_65b01ce7e518592;
    return anim.success;
  }

  return anim.failure;
}

function private function_6074e272c793c33e() {
  self endon(#"death");

  while(true) {
    self.var_65b01ce7e518592 = undefined;
    targets = getaiarrayinradius(self.origin, self.var_99342d1bc5777121, self.team);

    foreach(target in targets) {
      if(isalive(target) && target.subclass == self.var_e508d3d150ef12f3 && !self.var_8dd8207f122a4702 && !target namespace_b76ff2659823e89d::is_crawling()) {
        if(trace::ray_trace_passed(self.origin, target.origin, [self, target])) {
          self.var_65b01ce7e518592 = target;
        }
      }
    }

    wait 1;
  }
}

function private function_fb7caeb9049a7e6() {
  self endon(#"death");

  while(true) {
    self waittill(#"cocoon_attack_requested");
    dir = anglesToForward(self.angles);

    if(self.var_a19488f9eea377f6) {
      dir = self.var_a19488f9eea377f6.origin - self.origin;
    }

    self orientmode("face direction", dir);
    asm::function_7256f5ba459c840b("cocoon_attack_in");
  }
}

function private function_486f2967d62b683d() {
  self endon(#"death");

  while(true) {
    self waittill(#"cocoon_attack_launched");
    function_3456f47171a5a5b2();
  }
}

function private function_3456f47171a5a5b2() {
  if(!isDefined(self) || !isalive(self.var_a19488f9eea377f6)) {
    return;
  }

  start_pos = self gettagorigin("tag_spinneret", 1) ?? (0, 0, 0);
  projectile = spawn("script_model", start_pos);
  projectile setModel(self.var_80bdd5b7339864bd);
  projectile.owner = self;
  projectile utility::function_32b24db3127bff40("spit", "aerial");
  projectile thread function_57782c01f8d59cf7();
  self function_786bb6aa1b76c7ee("cocoon_attack_time", gettime() + self.var_e3b354d56829a28e);
}

function private function_57782c01f8d59cf7() {
  self endon(#"detonate");
  target = self.owner.var_a19488f9eea377f6;

  while(true) {
    if(!isalive(target) || !isalive(self.owner)) {
      thread function_d7d223a71e2bab40(0);
    }

    traveldist = 350;
    direction = target getcentroid() - self.origin;
    disttotarget = length(direction);
    traveltime = 0.5;

    if(disttotarget <= traveldist) {
      traveltime = disttotarget / 700;
      thread function_ed92d35667b7ca1e(self.owner, traveltime, target);
      thread function_d7d223a71e2bab40(traveltime);
    }

    endpoint = self.origin + vectorNormalize(direction) * 700 * traveltime;
    self moveTo(endpoint, traveltime);
    wait 0.5;
  }
}

function private function_d7d223a71e2bab40(delay) {
  if(delay) {
    wait delay;
  }

  if(self) {
    if(self.owner) {
      self.owner.var_a19488f9eea377f6 = undefined;
    }

    self notify(#"detonate");
    impactvfx = utility::getfx("loom_cocoon_impact");

    if(impactvfx) {
      playFX(impactvfx, self.origin);
    }

    self delete();
  }
}

function private function_ed92d35667b7ca1e(owner, delay, target) {
  target endon(#"death");

  if(delay) {
    wait delay;
  }

  target.var_8dd8207f122a4702 = 1;
  target namespace_f4f7019540228268::stun("cocoon", 2, owner);
  origin = target.origin;
  angles = target.angles;
  var_31f20456874b839 = utility::getfx("loom_cocoon_oneshot");

  if(var_31f20456874b839) {
    playFXOnTag(var_31f20456874b839, target, #"j_spine4");
  }

  target playSound(#"hash_f0f6c94693442887");
  wait 2;

  if(isalive(target) && isalive(owner) && owner.var_117ffe14504a5d0d) {
    var_88cf743b598f8024 = int(target.maxhealth * owner.var_117ffe14504a5d0d);
    function_a840d492e2d85efb(origin, angles, owner, var_88cf743b598f8024);
    target.nocorpse = 1;
    target kill();
  }
}

function function_a840d492e2d85efb(origin, angles, owner, health) {
  cocoon = spawn("script_model", origin);
  cocoon.angles = angles;
  cocoon setModel(owner.var_ce84e974506d2c50);
  cocoon setCanDamage(1);
  cocoon.var_2b5852f808241817 = health;
  cocoon.health = 1000000000;
  owner.cocoon = cocoon;
  cocoon thread function_53e7e1b92391e0(owner.var_7e3f71d4e5078658, owner.var_d520bd594ad1bf27, owner);
  cocoon thread function_74a7935515eb6ad7(owner);
  cocoon thread function_aaf0e8188a9e06ae(owner);
  cocoon.var_e24a95dc2c99cedb = createnavobstaclebyent(cocoon);
  owner.var_865aafa52f1e6798 = 1;
  return cocoon;
}

function private function_74a7935515eb6ad7(owner) {
  self endon(#"death");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);
    self.health = 1000000000;

    if(!isDefined(objweapon)) {
      objweapon = level.weaponnone;
    }

    element = zombie_damage::get_element(objweapon, attacker, meansofdeath);
    dmgstruct = zombie_damage::function_a587aa40426102e2(inflictor, attacker, damage, idflags, meansofdeath, objweapon, point, direction_vec, undefined, undefined, undefined, undefined, objweapon);
    dmgstruct.idamage = zombie_damage::function_881dfa87252ee0ea(dmgstruct);
    damage = zombie_damage::function_cef159ba09a96f98(dmgstruct);
    self.var_2b5852f808241817 -= int(damage);
    var_c57ed7c52106c0f3 = 0;

    if(self.var_2b5852f808241817 <= 0) {
      var_c57ed7c52106c0f3 = 1;
    }

    if(isPlayer(attacker)) {
      attacker namespace_9d8e359c3b1041e5::updatehitmarker_sharedfunc("standard", var_c57ed7c52106c0f3);

      if(mp_agent_damage::function_e7d118eb7b017fa4()) {
        namespace_9d8e359c3b1041e5::displaydamagenumber_sharedfunc(attacker, self, "none", meansofdeath, objweapon, int(damage), point ?? self.origin, 0, element, 0, 0);
      }
    }

    if(var_c57ed7c52106c0f3) {
      attacker callback::callback(#"hash_da77bbca464577cd", {
        #objweapon: objweapon, #meansofdeath: meansofdeath, #attacker: attacker, #owner: owner, #cocoon: self
      });
      thread function_f37d6e3cebd39826(1);
    }
  }
}

function private function_53e7e1b92391e0(radius, duration, owner) {
  self endon(#"death");

  if(owner.var_659578f5e8d63be4) {
    utility::ent_flag_wait(owner.var_659578f5e8d63be4);
  }

  starttime = gettime();
  endtime = starttime + duration;

  while(endtime > gettime()) {
    if(isai(owner)) {
      targets = owner function_f017e352a29a57a1(self.origin, radius);
    } else {
      targets = getplayersandaiarrayinradius(self.origin, radius, "allies");
    }

    if(targets.size) {
      break;
    }

    wait 0.2;
  }

  thread function_9551aa2302b0d36b(owner);
}

function private function_aaf0e8188a9e06ae(owner) {
  self endon(#"death");
  owner waittill(#"death");
  thread function_f37d6e3cebd39826(1);
}

function private function_9551aa2302b0d36b(owner) {
  self endon(#"death");
  utility::function_32b24db3127bff40("cocoon", "swell");
  wait owner.var_4016a2314b839e98 ?? 0.2;

  if(self && owner) {
    utility::function_32b24db3127bff40("cocoon", "explode");

    if(owner.var_ad4d2bf5a002f6b0) {
      owner thread namespace_c6084db90b8ef4fd::function_81d9b77dff26b441(self.origin);
    }

    spawnpoints = function_ca0a6c9ced68d3f1(self.origin, 8, owner.var_10ff74dbc3145263);

    for(i = 0; i < owner.var_10ff74dbc3145263; i++) {
      var_1e193eb0ea750f13 = zm_utility::function_cf67225ad7a03071();
      var_86b42637bd6a5ed6 = level.var_a009ab14ee0d3223.var_63a0ca44b877a390 - var_1e193eb0ea750f13;

      if(var_86b42637bd6a5ed6 > 0) {
        zombie = agent_manager::spawn_agent(owner.var_21ad7d10138bed0a, spawnpoints[i]);
      } else {
        continue;
      }

      waitframe();

      if(zombie && self.origin) {
        zombie zombie_knockdown::function_b67a1fd6a7969b8c(self.origin, 300);
      }
    }

    thread function_f37d6e3cebd39826(0);
  }
}

function private function_ca0a6c9ced68d3f1(center, radius, numpoints) {
  navpoints = [];
  var_f628112825c95834 = 360 / numpoints;

  for(i = 0; i < numpoints; i++) {
    var_4d9eee75dfab990e = var_f628112825c95834 * i;
    newPoint = (cos(var_4d9eee75dfab990e) * radius, sin(var_4d9eee75dfab990e) * radius, 0) + center;
    newPoint = getclosestpointonnavmesh(newPoint);
    navpoints[navpoints.size] = newPoint;
  }

  return navpoints;
}

function private function_f37d6e3cebd39826(changestate) {
  self notify(#"hash_e655b342b030b57a");
  self endon(#"hash_e655b342b030b57a");
  self notify(#"death");

  if(changestate && self) {
    utility::function_32b24db3127bff40("cocoon", "death");
  }

  if(self.var_e24a95dc2c99cedb) {
    destroynavobstacle(self.var_e24a95dc2c99cedb);
  }

  waitframe();
  self delete();
}