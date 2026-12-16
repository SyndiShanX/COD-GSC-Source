/*************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_mangler\zombie_mangler_ranged_attack.gsc
*************************************************************************************/

#using scripts\mp\common\weapons\manglercannon_torpedo.gsc;
#using scripts\common\callbacks;

#namespace namespace_aef48b18f1c4d84c;

function function_20fe09ffbe284aa() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_65ef2588132992c0);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_a0994569ff29c8e1);
  callback::get_template(self.animsetname) callback::add("out_playable_space", &out_playable_space);
  callback::get_template(self.animsetname) callback::add("in_playable_space", &in_playable_space);
}

function function_d52e82ec8be8e104() {
  thread function_2915e61c4aab7f74();
  thread function_fdc1569b61cab0b6();
  self.var_b3e22725548b81d3 = &function_b3e22725548b81d3;
  function_56896f88f1cb71fe();
  self.var_a3145f2b16adc64 = 0;
  self.var_22679ec68e9c55c0 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.staggerdamagethreshold * self.health;
  self.var_727f4a2566bea620 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b2cbfd0d1258985e;
  self.torpedo_cooldown = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.torpedocooldown;
  self.var_4b5f78b3c499bc27 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ef0b8a60fbe0d2ab;
  self.var_551bb7bf3d177de9 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6fa7ba2577bc6bee;
  self.var_acdcb2f336cfc9 = 0;
  self.var_60b09a57827d2eca = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5fd24c4c5397f36f;

  if(!isDefined(self.var_577dec43cf1caedf)) {
    self.var_577dec43cf1caedf = 1;
  }

  self function_786bb6aa1b76c7ee("torpedo_cooldown", int(self.torpedo_cooldown * 1000));
  self function_786bb6aa1b76c7ee("can_interrupt_cannon", 0);
  self function_786bb6aa1b76c7ee("torpedo_min_attack_range", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.torpedominrange);
  self function_786bb6aa1b76c7ee("torpedo_max_attack_range", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.torpedomaxrange);
  self function_786bb6aa1b76c7ee("torpedo_max_target_count", self.var_577dec43cf1caedf);
  self.var_5234da73eeab6e09 = 10;
  self.var_fd762e426e638cda = cos(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_93a88173ded27359);
}

function function_2685f4f10e1b1b49(var_f1fbc291f2430b1e) {
  if(var_f1fbc291f2430b1e && !self.var_d54138bfd4334f7d && !self.var_66f3cbed3259b86f) {
    self function_786bb6aa1b76c7ee("can_ranged_attack", 1);
    return;
  }

  self function_786bb6aa1b76c7ee("can_ranged_attack", 0);
}

function function_56896f88f1cb71fe() {
  function_2685f4f10e1b1b49(!self.var_66f3cbed3259b86f);
}

function private out_playable_space(params) {
  function_2685f4f10e1b1b49(0);
}

function private in_playable_space(params) {
  function_2685f4f10e1b1b49(1);
}

function private function_65ef2588132992c0(params) {
  if(self getaiblackboarddynamic("can_interrupt_cannon")) {
    if(params.metabonename == "j_weapon_spin") {
      self.var_a3145f2b16adc64 += params.idamage;
      self setscriptablepartstate("cannon_weakpoint", "hit");

      if(self.var_a3145f2b16adc64 >= self.var_22679ec68e9c55c0 && !self.var_d54138bfd4334f7d) {
        self setscriptablepartstate("cannon_charge", "interrupt");
        self function_786bb6aa1b76c7ee("torpedo_cooldown", int(self.var_60b09a57827d2eca * 1000));
        self function_786bb6aa1b76c7ee("can_interrupt_cannon", 0);
        self function_786bb6aa1b76c7ee("torpedo_attack_interrupted", 1);
      }

      self setscriptablepartstate("cannon_weakpoint", "default");
    }
  }
}

function private function_fdc1569b61cab0b6() {
  self endon(#"death");

  while(true) {
    self waittill(#"enter_ranged_attack");
    self.var_7db4a2db403fa485 = undefined;
    function_6fd1ef5a500103ad();
    self setbtgoalstationary(2);
    self clearpath();
    self setscriptablepartstate("cannon_charge", "charge");
    self setscriptablepartstate("cannon_glow", "cannon_glow_on");
    childthread function_cb963e9e08673d4f();
    self waittill(#"exit_ranged_attack");

    if(!self.var_7db4a2db403fa485) {
      function_ff3db6553561bf1(self.var_4c747d5dc39bcb72);
    }

    self setscriptablepartstate("cannon_charge", "default");
    self setscriptablepartstate("cannon_glow", "cannon_glow_off");
    self clearbtgoal(2);
  }
}

function private function_a0994569ff29c8e1(params) {
  if(!self.var_7db4a2db403fa485) {
    function_ff3db6553561bf1(self.var_4c747d5dc39bcb72);
  }
}

function private function_6fd1ef5a500103ad() {
  if(isPlayer(self.enemy)) {
    self.enemy function_a58e1bd7ca9f6222("torpedo_attack");
    self.var_4c747d5dc39bcb72 = self.enemy;
  }
}

function private function_ff3db6553561bf1(torpedo_target) {
  if(isPlayer(torpedo_target)) {
    torpedo_target function_31d0b50675d9d6e("torpedo_attack");
  }
}

function private function_cb963e9e08673d4f() {
  self endon(#"enter_ranged_attack");
  self endon(#"exit_ranged_attack");
  self.var_a3145f2b16adc64 = 0;
  self waittill(#"interrupt_window_start");
  self function_786bb6aa1b76c7ee("can_interrupt_cannon", 1);
}

function private function_b3e22725548b81d3() {
  self setscriptablepartstate("cannon_charge", "shoot");
  self setscriptablepartstate("cannon_glow", "cannon_glow_off");

  if(self._blackboard.zombieattractoristarget) {
    target = undefined;
    target_pos = self._blackboard.var_aead9ff2aa3beb9f;
  } else if(isDefined(self.enemy)) {
    target = self.enemy;
    target_pos = self.enemy.origin;
  } else {
    target = undefined;
    target_pos = function_5afc2b1caf30744c(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.torpedomaxrange);
  }

  torpedo_pos = self gettagorigin("j_weapon_spin");
  self function_786bb6aa1b76c7ee("torpedo_cooldown", int(self.torpedo_cooldown * 1000));

  if(self.var_4b5f78b3c499bc27) {
    if(self.var_acdcb2f336cfc9 < gettime()) {
      self.var_acdcb2f336cfc9 = gettime() + int(self.var_551bb7bf3d177de9 * 1000);
      self function_786bb6aa1b76c7ee("torpedo_cooldown", 0);
    }
  }

  self function_786bb6aa1b76c7ee("can_interrupt_cannon", 0);
  launch_direction = function_8de76ab53d6cfa9a(anglesToForward(self.angles), torpedo_pos, target_pos, self.var_fd762e426e638cda);
  projectilemodel = "tag_origin_mangler_torpedo";

  if(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.projectilemodel)) {
    if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.projectilemodel != "") {
      projectilemodel = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.projectilemodel;
    }
  }

  var_34e101b1b41c9927 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e1eaf1c261d15387;
  var_8c0fda59c3d221cc = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3d7fca6a765d052c;

  if(isDefined(self.var_ced508e717e4c5d7)) {
    var_34e101b1b41c9927 = max(var_34e101b1b41c9927 * self.var_ced508e717e4c5d7, 0);
    var_8c0fda59c3d221cc = max(var_8c0fda59c3d221cc * self.var_ced508e717e4c5d7, 0);
  }

  if(isPlayer(target) && !(self.var_4c747d5dc39bcb72 === target)) {
    function_ff3db6553561bf1(self.var_4c747d5dc39bcb72);
    function_6fd1ef5a500103ad();
  }

  self.var_7db4a2db403fa485 = isPlayer(target);
  manglercannon_torpedo::mangler_cannon_shoot_torpedo(torpedo_pos, launch_direction, target, target_pos, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.torpedodetonationdist, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.torpedovelocity, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.torpedomoveintervaltime, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.torpedomaxrange, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f33c9afdc4ae8b93, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.torpedoradius, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.torpedoblastradius, var_34e101b1b41c9927, var_8c0fda59c3d221cc, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7a2fb685dc8df39c, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7a0ca485dc67844e, 0, 0, 0, 1, "none", projectilemodel, &function_ff3db6553561bf1);
}

function private function_8de76ab53d6cfa9a(forward_dir, torpedo_pos, torpedo_target_pos, max_angle) {
  if(torpedo_target_pos == torpedo_pos) {
    return (0, 0, 0);
  }

  vec_to_enemy = torpedo_target_pos - torpedo_pos;
  var_bf9be6ca555a2813 = vectorNormalize(vec_to_enemy);
  var_42bc920b1ad08524 = vectordot(forward_dir, var_bf9be6ca555a2813);

  if(var_42bc920b1ad08524 >= max_angle) {
    return var_bf9be6ca555a2813;
  }

  plane_normal = vectorcross(forward_dir, var_bf9be6ca555a2813);
  var_e9e743d7c88feb38 = vectorcross(plane_normal, forward_dir);
  var_89b28876240a912d = forward_dir * cos(max_angle) + var_e9e743d7c88feb38 * sin(max_angle);
  return var_89b28876240a912d;
}

function private function_2915e61c4aab7f74() {
  self endon(#"death");

  while(true) {
    self waittill(#"bshoottorpedostarted");
    thread function_36be823944d2ed1c();
  }
}

function private function_36be823944d2ed1c() {
  self notify(#"hash_e17c99792e9ad709");
  self endon(#"hash_e17c99792e9ad709");
  self endon(#"death");
  self endon(#"hash_36e06f5a5d81d945");
  self endon(#"bshoottorpedostarted");
  waitframe();
  self waittill(#"hash_2d0be06705f91632");

  if(isDefined(self.var_b3e22725548b81d3)) {
    [[self.var_b3e22725548b81d3]]();
  }
}

function private function_5afc2b1caf30744c(maxrange) {
  start = self getEye();
  dir = anglesToForward(self.angles);
  end = start + maxrange * dir;
  return end;
}