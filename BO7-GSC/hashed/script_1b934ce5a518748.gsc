/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1b934ce5a518748.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_spit.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_toxic_gas.gsc;
#using scripts\asm\asm;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_5d8c8e7c63b470d5;

function function_54867ff0ab30fc90() {
  function_df8816bb4ca5a48d();
}

function function_57593f2c96dd64bc() {
  if(self.var_80527e900b54c4ec > gettime()) {
    self._blackboard.zombieunreachableisattacking = 0;
    return;
  }

  self.var_80527e900b54c4ec = gettime() + self.var_d6894f01a36b4ff3.var_7502a7ba1077f41a * 1000;
  thread function_d4b64178e350c924();
}

function private function_d4b64178e350c924() {
  self endon(#"death");
  self endon(#"spit_end");
  assert(!self._blackboard.var_99f794dc99944d15, "<dev string:x24>");
  assert(isDefined(self.var_d6894f01a36b4ff3.projectileattachtag), "<dev string:x5a>");
  thread function_eb0857bc6f481830();
  asm::function_7256f5ba459c840b("spit_in");
  thread function_6f56bb1d7a6d6918();

  if(isDefined(self.enemy)) {
    self.var_fa7eeb66d3adba54 = self.enemy;
  }

  thread function_f2e626749fa4bd25();
}

function private function_f2e626749fa4bd25() {
  self endon(#"death");
  self endon(#"spit_end");
  var_3719ca34eb2013f4 = self.grenadeweapon;
  thread function_19c8fffa6488eee6();
  utility::waittill_notify_or_timeout("launch_spit", 10);
  thread function_b7142a03331eed94();
  anglediff = -1 * self.angles[1];
  upvec = anglestoup(self.angles);
  var_8b712f5809f82032 = self gettagorigin(self.var_d6894f01a36b4ff3.projectileattachtag) - self.origin;
  var_8b712f5809f82032 = rotatepointaroundvector(upvec, var_8b712f5809f82032, anglediff);
  targetorigin = undefined;

  if(true) {
    forwardvec = anglesToForward(self.angles);
    var_92458e0eddc72285 = forwardvec * 500;
    targetorigin = getclosestpointonnavmesh(self.origin + var_92458e0eddc72285);
  } else {
    targetorigin = self.var_fa7eeb66d3adba54.origin;
    var_6c58ee8db6a76af5 = getclosestpointonnavmesh(targetorigin, self, 0, 1);

    if(isDefined(var_6c58ee8db6a76af5)) {
      tacpoint = function_5a577f4e6e89a130(self.origin, var_6c58ee8db6a76af5, 0, 500, 150);

      if(isDefined(tacpoint)) {
        targetorigin = tacpoint.origin;
      }
    }
  }

  self._blackboard.var_6d49dcff94e39d6a = targetorigin;
  var_ee6433c31961982d = targetorigin - self.origin;
  var_eab1a0cb19041ba2 = self function_d5e40e88a4ac1386(var_3719ca34eb2013f4, undefined, 0, 0, 300, 300, 0, var_8b712f5809f82032);

  if(!isDefined(var_eab1a0cb19041ba2)) {
    return;
  }

  startpos = self gettagorigin(self.var_d6894f01a36b4ff3.projectileattachtag);
  spit = magicgrenademanual(var_3719ca34eb2013f4, startpos, var_eab1a0cb19041ba2, self.var_d6894f01a36b4ff3.var_f3ce124063bf11bf, self);

  if(isDefined(spit)) {
    spit.angles = self gettagangles(self.var_d6894f01a36b4ff3.projectileattachtag);
    spit utility::function_32b24db3127bff40("projectile", "aerial");

    if(!isDefined(self.var_86c5033c7c02d454)) {
      self.var_86c5033c7c02d454 = [];
    }

    self.var_86c5033c7c02d454[self.var_86c5033c7c02d454.size] = spit;
    thread function_5089804af7b391e3(spit);
  }
}

function private function_5089804af7b391e3(spit) {
  self endon(#"death");
  spit endon(#"hash_f9b16b9a03ce09cd");
  var_962bca9b8744cf88 = anglestoright(spit.angles);
  spit waittill(#"explode", origin, var_4cd1a139c1b0c2b7);
  origin = getclosestpointonnavmesh(origin, self);
  normal = isvector(var_4cd1a139c1b0c2b7) ? var_4cd1a139c1b0c2b7 : undefined;
  var_261228b72ebe8a1d = undefined;
  impactangles = undefined;

  if(isDefined(normal)) {
    var_261228b72ebe8a1d = vectorcross(normal, var_962bca9b8744cf88);
    impactangles = axistoangles(var_261228b72ebe8a1d, var_962bca9b8744cf88, normal);
  } else {
    impactangles = self.angles;
  }

  radiusdamage(origin, 128, 50, 50, self);
  var_4076c1d294c9532b = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_212a351358be051d;
  thread namespace_c64d7b3dd0a8ccd6::function_406853fa76ebcedb(self, origin, (0, 0, 0), "from_spit", 5, 256, 64, "roar_end");
}

function private function_6f56bb1d7a6d6918() {
  self endon(#"death");
  self endon(#"spit_end");
  var_f94e939c3b787136 = 0;
  var_8a612f9a6c69999b = 0;

  if(self._blackboard.zombieattractoristarget) {
    var_4ed4c245d1c63455 = vectortoangles(self._blackboard.var_6d49dcff94e39d6a - self.origin);
    var_f94e939c3b787136 = var_4ed4c245d1c63455[0];
    var_8a612f9a6c69999b = var_4ed4c245d1c63455[1];
  } else if(isDefined(self.enemy)) {
    var_2ccf8c2380f88709 = vectortoangles(self.enemy.origin - self gettagorigin(self.var_d6894f01a36b4ff3.projectileattachtag));
    var_f94e939c3b787136 = var_2ccf8c2380f88709[0];
    var_8a612f9a6c69999b = var_2ccf8c2380f88709[1];
  }

  while(true) {
    if(isDefined(self.enemy)) {
      targetpitch = vectortopitch(self.enemy.origin - self gettagorigin(self.var_d6894f01a36b4ff3.projectileattachtag)) - var_f94e939c3b787136;
      targetpitch = angleclamp180(targetpitch);
      targetpitch = clamp(targetpitch, -45, 45);
      targetyaw = vectortoyaw(self.enemy.origin - self gettagorigin(self.var_d6894f01a36b4ff3.projectileattachtag)) - var_8a612f9a6c69999b;
      targetyaw = angleclamp180(targetyaw);
      targetyaw = clamp(targetyaw, -45, 45);

      function_83a501505f2ca440("<dev string:xb5>" + targetyaw, self.origin);
    }

    waitframe();
  }
}

function private function_eb0857bc6f481830() {
  msg = utility::waittill_any_return("spit_end", "death", "spit_end");
  self.var_fa7eeb66d3adba54 = undefined;
}

function private function_19c8fffa6488eee6() {
  self endon(#"death");
  utility::function_32b24db3127bff40("spit_charge", "mouth");
  wait 2;

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("spit_charge", "off");
  }
}

function private function_b7142a03331eed94() {
  self endon(#"death");
  utility::function_32b24db3127bff40("spit_spit", "mouth");
  wait 2;

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("spit_spit", "off");
  }
}

function private function_df8816bb4ca5a48d() {
  devgui::function_9082edeb5db93280("<dev string:xc2>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xdf>", "<dev string:xea>", &function_e2bd74f19ea8aebc);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xfc>", "<dev string:x107>", &function_97eadf002416e539);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x119>", "<dev string:x129>", &function_a4bc6f6a440af7f3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x140>", "<dev string:x15a>", &function_bc78c4f067b745a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x17b>", "<dev string:x18f>", &function_69377bf96069c739);
  devgui::function_77df7fe7dd273e10();
}

function private function_e2bd74f19ea8aebc(params) {
  phobos = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x1aa>");

  if(isDefined(phobos)) {
    phobos function_57593f2c96dd64bc();
  }
}

function private function_a4bc6f6a440af7f3() {
  var_e597a0a8ca4c056 = devgui::function_97024c0a6d1256a6();
  phobos = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x1aa>");

  if(isDefined(phobos)) {
    thread namespace_c64d7b3dd0a8ccd6::function_406853fa76ebcedb(phobos, var_e597a0a8ca4c056, (0, 0, 0), "<dev string:x1b8>", 5, 256, 64, "<dev string:x1c2>");
  }
}

function private function_bc78c4f067b745a() {
  var_e597a0a8ca4c056 = devgui::function_97024c0a6d1256a6();
  phobos = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x1aa>");

  if(isDefined(phobos)) {
    var_4076c1d294c9532b = phobos.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_212a351358be051d;
    thread namespace_c64d7b3dd0a8ccd6::function_406853fa76ebcedb(phobos, var_e597a0a8ca4c056, (0, 0, 0), "<dev string:x1b8>", undefined, 350, 64, "<dev string:x1c2>");
  }
}

function private function_69377bf96069c739() {
  phobos = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x1aa>");

  if(isDefined(phobos)) {
    namespace_fd2d2fbc48dff5d5::function_13c285f3a5c52573(phobos);
  }
}

function private function_97eadf002416e539() {
  devgui::function_3f8a26ec96988e80("<dev string:x1cb>", @ "hash_be2ddf6ebf01a118");
}

function private function_1741778453096c() {
  return getdvarint(@ "hash_be2ddf6ebf01a118", 0) > 0;
}

function private function_83a501505f2ca440(text, pos) {
  if(function_1741778453096c()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:x1dd>" + text, (1, 0, 0));
  }
}

# /