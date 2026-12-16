/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_24044d228e735dc0.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_180a3d9c63ac0435;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_318bf1750f5608d0;
#using script_38390664ae794177;
#using script_451a85c4240fcc59;
#using script_4ce55cfc81c444ad;
#using script_5cf687c0317fe818;
#using script_678806a161fee2b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_764cab28b23ab290;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\anim\shared;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\mp_agent_damage;

#namespace namespace_67b4f3df0e6da697;

function precache(classname, aitypescriptbundle) {}

function private function_cfbb84b3d7bc65b8(params) {
  zombie_melee::function_7919d25c0559f49a();
  namespace_245308063ee5298c::function_a4788d12c4ff81ef();
}

function function_c94fe648ad5b0806(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  callback::add("on_first_ai_init", &function_cfbb84b3d7bc65b8);
  zombie_melee::function_81d434ad7966b6f4();
  zombie_melee::function_2cc3729a3cdeadbf("walk", 85);
  zombie_melee::function_2cc3729a3cdeadbf("sprint", 175);
  return anim.success;
}

function function_dcbe8e8348b8ee0a(asmname, statename, params) {
  if(self.ignoreall) {
    return false;
  }

  if(self.var_b08bd953529081c8) {
    self.var_b08bd953529081c8 = 0;
    return isDefined(self.var_8f4989d3019a0ab5);
  }

  if(self.var_89bf4bbee44968ef || self.var_9f4fae59ff4e962a) {
    return false;
  }

  if(isDefined(self.var_8f4989d3019a0ab5)) {
    return true;
  }

  if(!isDefined(self.enemy)) {
    return false;
  }

  time = gettime();

  if(time < self.var_efb5487ff27de9aa) {
    return false;
  }

  if(randomint(100) > getdvarint(@ "hash_edd0b2f190ebd858", 90)) {
    self.var_efb5487ff27de9aa = time + self.var_432560390d1610f8;
    return false;
  }

  totalweight = self.var_82aec136c1f15915 + self.var_421016727bb9d576 + self.var_7ab9bf674d09ca62 + self.var_d1adaf357e2de3fe;

  if(self.ztron.var_8dca9ef6f5f61511) {
    totalweight += self.var_b6a628b8647c0e79;
  }

  result = randomint(totalweight);

  if(result < self.var_82aec136c1f15915) {
    self.var_8f4989d3019a0ab5 = "boostAttack";
  } else if(result < self.var_82aec136c1f15915 + self.var_421016727bb9d576) {
    self.var_8f4989d3019a0ab5 = "jumpAttack";
  } else if(result < self.var_82aec136c1f15915 + self.var_421016727bb9d576 + self.var_7ab9bf674d09ca62) {
    self.var_8f4989d3019a0ab5 = "throwAttack";
  } else if(result < self.var_82aec136c1f15915 + self.var_421016727bb9d576 + self.var_7ab9bf674d09ca62 + self.var_d1adaf357e2de3fe) {
    self.var_8f4989d3019a0ab5 = "pipeAttack";
  } else {
    self.var_8f4989d3019a0ab5 = "shootAttack";
  }

  if(self.var_28ab931e2c6aab98 && !self.ztron.BERSERK) {
    self.var_8f4989d3019a0ab5 = "<dev string:x24>";
  }

  return true;
}

function function_b547dc4b9295af7e(asmname, statename, params) {
  return self.var_8f4989d3019a0ab5 == "boostAttack";
}

function function_eb5961ff44ff1757(asmname, statename, params) {
  if(function_b547dc4b9295af7e()) {
    if(!self.Boosting) {
      thread function_3c15a6de5f25485c();
    }

    return anim.running;
  }

  return anim.success;
}

function private function_3c15a6de5f25485c() {
  self notify(#"hash_2266cf5806e35162");
  self endon(#"hash_2266cf5806e35162");
  self endon(#"death");
  self function_786bb6aa1b76c7ee("special_attack", 1);
  self.var_5821ced9648af815.origin = self.origin;
  self.var_5821ced9648af815.angles = self.angles;
  self.var_f0dfcc60343ec376 = randomintrange(4, 7);
  self.Boosting = 1;
  namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("bubble_message_papaback"));
  thread function_67fa6944b277df20(self.var_5821ced9648af815, self.var_f0dfcc60343ec376);
}

function private function_67fa6944b277df20(var_5821ced9648af815, var_1c92e1e8e7469e6f = 1) {
  if(!isDefined(self.enemy)) {
    return;
  }

  self endon(#"death");
  ang = vectortoangles(self.enemy.origin - self.origin);
  var_5821ced9648af815 rotateTo((0, ang[1], 0), 0.2);
  namespace_4f6b9f859d8abc98::function_7dc28713cb0d8d40(1, 0);
  playFXOnTag(utility::getfx(self.var_f36a2077f98605af), self.var_7b26214d245e5d29, "tag_origin");
  wait 1;
  self linkTo(self.var_5821ced9648af815);

  while(var_1c92e1e8e7469e6f > 0 && isDefined(self.enemy)) {
    var_1c92e1e8e7469e6f--;
    targetorigin = self.enemy.origin;
    ang = vectortoangles(targetorigin - self.origin);
    var_5821ced9648af815 rotateTo((0, ang[1], 0), 0.2);
    var_5821ced9648af815 waittill(#"rotatedone");
    wait 0.5;
    playrumbleonposition("grenade_rumble", self.origin);
    dist = distance(targetorigin, self.origin) + 256;
    forward = anglesToForward(var_5821ced9648af815.angles);
    var_f01995c652603d47 = var_5821ced9648af815.origin + forward * dist;
    trace = trace::ray_trace(var_5821ced9648af815.origin + (0, 0, 64), var_f01995c652603d47 + (0, 0, 64), [self], trace::create_solid_ai_contents(1));

    if(trace["hittype"] != "hittype_none") {
      var_f01995c652603d47 = trace["position"] + forward * -64;
    }

    var_f01995c652603d47 = namespace_52aba2f352ef9408::function_3fe38741460a4a49(var_f01995c652603d47, 80);

    if(var_1c92e1e8e7469e6f == 0) {
      var_f01995c652603d47 = getclosestpointonnavmesh(var_f01995c652603d47);
    }

    dist = distance(var_5821ced9648af815.origin, var_f01995c652603d47);
    slidespeed = var_1c92e1e8e7469e6f > 0 ? 1000 : 1800;
    traveltime = clamp(dist / slidespeed, 0.1, 1.6);
    var_5821ced9648af815 thread function_c93b15aab5177d4c(self.enemy);
    namespace_c6844df2197438db::function_877f67a87f79e14d("papaback_boost_attack_OS", undefined, self);
    var_5821ced9648af815 moveTo(var_f01995c652603d47, traveltime);
    var_5821ced9648af815 utility::waittill_any_timeout(traveltime + 2, "movedone");
    var_5821ced9648af815 notify(#"hash_5ca0a2786efd72b2");
  }

  stopFXOnTag(utility::getfx(self.var_f36a2077f98605af), self.var_7b26214d245e5d29, "tag_origin");
  self.Boosting = undefined;
  self unlink();
  namespace_4f6b9f859d8abc98::function_7dc28713cb0d8d40(0);
  self.var_a4d2e235ef544e1e = gettime() + self.var_ef738a1b9d2df5ec;
  self.var_efb5487ff27de9aa = gettime() + self.var_432560390d1610f8 + randomint(self.var_432560390d1610f8);
  self.var_8f4989d3019a0ab5 = undefined;
  self function_786bb6aa1b76c7ee("special_attack", 0);
}

function private function_c93b15aab5177d4c(target) {
  if(!isDefined(target)) {
    return;
  }

  self endon(#"death", #"hash_5ca0a2786efd72b2");
  target endon(#"death", #"disconnect");

  while(isDefined(target)) {
    ang = vectortoangles(target.origin - self.origin);
    self rotateTo((0, ang[1], 0), 0.5);
    self waittill(#"rotatedone");
  }
}

function function_cbc86771617a250b(asmname, statename, params) {
  return self.var_8f4989d3019a0ab5 == "jumpAttack";
}

function function_a8374033ecc71fec(asmname, statename, params) {
  if(function_cbc86771617a250b()) {
    if(!self.var_cb6f9e0db7ff845a) {
      thread function_5b3b4394ebea48a5();
    }

    return anim.running;
  }

  return anim.success;
}

function private function_5b3b4394ebea48a5() {
  self notify(#"hash_4d731d409729d451");
  self endon(#"hash_4d731d409729d451");
  self endon(#"death");
  self function_786bb6aa1b76c7ee("special_attack", 1);
  self.var_5821ced9648af815.origin = self.origin;
  self.var_5821ced9648af815.angles = self.angles;
  self.var_f0dfcc60343ec376 = randomintrange(2, 4);
  self.var_cb6f9e0db7ff845a = 1;
  namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("bubble_message_papaback"));
  waitframe();
  thread function_6f484f614b7348d7(self.var_5821ced9648af815, self.var_f0dfcc60343ec376);
}

function private function_f3b054d4d83cca6b() {
  foreach(var_2485465e2082f995 in level.ztron.var_d413a701800b94d2) {
    if(var_2485465e2082f995.var_41f3634dadf29a0a) {
      return false;
    }
  }

  var_84edec882afcee00 = namespace_40afcffdf53684a6::function_2ced03c47701383();
  var_312747fcf367afca = namespace_40afcffdf53684a6::function_a1d99739234e0c42();
  fuse = namespace_40afcffdf53684a6::function_4f00ab44ee2270b8();

  if(isDefined(var_84edec882afcee00) && isDefined(var_312747fcf367afca) && isDefined(fuse)) {
    if(fuse.ismoving || var_312747fcf367afca.ismoving) {
      return false;
    }

    if(var_84edec882afcee00.var_9b0b711498d8d1bf || var_84edec882afcee00.var_3549aec585a41b8a) {
      return false;
    }

    return true;
  }

  return false;
}

function private function_6f484f614b7348d7(var_5821ced9648af815, var_1c92e1e8e7469e6f = 1) {
  self notify(#"hash_abb801e3da0a5f3a");
  self endon(#"hash_abb801e3da0a5f3a");
  self endon(#"death");
  var_557a6127cdab9873 = 0;
  namespace_4f6b9f859d8abc98::function_7dc28713cb0d8d40(1, 0);
  self linkTo(var_5821ced9648af815);
  waitframe();

  if(self.var_882b25d39d0b41b4 && function_f3b054d4d83cca6b()) {
    var_557a6127cdab9873 = randomint(100) < 90;
  }

  if(self.var_28ab931e2c6aab98 && !self.ztron.BERSERK) {
    var_557a6127cdab9873 = 1;
  }

  if(var_557a6127cdab9873) {
    var_b75583eb2226ad95 = namespace_40afcffdf53684a6::function_a1d99739234e0c42();

    if(var_b75583eb2226ad95) {
      self.var_41f3634dadf29a0a = 1;
      targetpos = var_b75583eb2226ad95.origin + (-64, 0, 0);
      markerpos = namespace_52aba2f352ef9408::function_3fe38741460a4a49(var_b75583eb2226ad95.origin);
      function_e0fb9c0058ee761c(var_5821ced9648af815, targetpos, 0, markerpos);
      wait 0.5;
      ang = vectortoangles(var_b75583eb2226ad95.origin - self.origin);
      var_5821ced9648af815 rotateTo((0, ang[1], 0), 0.5);
      var_5821ced9648af815 waittill(#"rotatedone");
      var_c4ece2eab59b9e42 = utility::spawn_model("sat_zm_ztron_props_treasure_chest_small_02", var_b75583eb2226ad95.origin + (0, 0, 2), var_b75583eb2226ad95.angles ?? (0, 0, 0));
      var_c4ece2eab59b9e42.var_b75583eb2226ad95 = var_b75583eb2226ad95;
      var_c4ece2eab59b9e42 thread function_fc810408347e52a2(self);
      wait 1;
      self.var_41f3634dadf29a0a = undefined;
    }
  } else {
    while(var_1c92e1e8e7469e6f > 0) {
      var_1c92e1e8e7469e6f--;
      targetpos = undefined;
      self.favoriteenemy = level.players.size > 0 ? level.players[randomint(level.players.size)] : undefined;

      if(isDefined(self.favoriteenemy) && !isDefined(self.favoriteenemy.ztron.vehicle)) {
        targetpos = self.favoriteenemy.origin;
      } else {
        targetpos = level.ztron.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0[randomint(level.ztron.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0.size)].origin;
      }

      function_e0fb9c0058ee761c(var_5821ced9648af815, targetpos, 1);
      thread function_6e287fbf4615ea9c(level.players.size + 1);
      wait 1;
    }
  }

  self.var_cb6f9e0db7ff845a = undefined;
  self unlink();
  namespace_4f6b9f859d8abc98::function_7dc28713cb0d8d40(0);
  self.var_bd41719172c8ad13 = gettime() + self.var_41faafa177988527;
  self.var_efb5487ff27de9aa = gettime() + self.var_432560390d1610f8 + randomint(self.var_432560390d1610f8);
  self.var_8f4989d3019a0ab5 = undefined;
  self function_786bb6aa1b76c7ee("special_attack", 0);
}

function private function_e0fb9c0058ee761c(var_5821ced9648af815, targetpos, var_266aef5df9bf396e = 0, markerpos = undefined) {
  self endon(#"death");
  var_5821ced9648af815 endon(#"death");
  playFXOnTag(utility::getfx("ztron_papaback_launch"), self.var_7b26214d245e5d29, "tag_origin");
  playrumbleonposition("zm_cannon_rumble", self.origin);
  var_5b02018b974901b6 = utility::spawn_model("tag_origin", markerpos ?? targetpos);
  var_5b02018b974901b6 thread namespace_52aba2f352ef9408::function_f7544bfa701db406(self);
  playFXOnTag(utility::getfx("heavyZombie_land_hintMarker"), var_5b02018b974901b6, "tag_origin");
  height = 500;
  timems = height / 1000 * 3000;
  var_5821ced9648af815.angles = self.angles;
  var_5821ced9648af815.origin = self.origin;
  var_5821ced9648af815 thread function_c93b15aab5177d4c(self.favoriteenemy);

  if(var_266aef5df9bf396e) {
    thread function_37df85696b699e5a(var_5821ced9648af815, utility::function_6f5d2e1f1ff70482(timems / 2));
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("papaback_jump_attack_OS", self.origin);
  var_5821ced9648af815 function_1f0d8d844b8497c0(targetpos, timems, height);
  stopFXOnTag(utility::getfx("heavyZombie_land_hintMarker"), var_5b02018b974901b6, "tag_origin");
  var_5b02018b974901b6 delete();
  var_5821ced9648af815 notify(#"hash_5ca0a2786efd72b2");
  playFXOnTag(utility::getfx("ztron_papaback_land"), self.var_7b26214d245e5d29, "tag_origin");
  namespace_c6844df2197438db::function_877f67a87f79e14d("papaback_jump_attack_land_OS", self.origin);
  physicsexplosionsphere(self.origin, 200, 128, 2);
  earthquake(0.6, 0.75, self.origin, 200);
}

function function_1f0d8d844b8497c0(targetpos, timems, height) {
  self endon(#"death");
  framecount = timems / 50;
  framefrac = 1 / framecount;
  frac = 0;
  targetpos = namespace_52aba2f352ef9408::function_3fe38741460a4a49(targetpos);
  var_9273bee737c9de2a = utility::function_6f5d2e1f1ff70482(50);

  while(frac < 1) {
    neworigin = math::get_point_on_parabola(self.origin, targetpos, height, frac);
    self moveTo(neworigin, var_9273bee737c9de2a);
    frac += framefrac;
    wait var_9273bee737c9de2a;
  }

  self moveTo(targetpos, var_9273bee737c9de2a);
  self waittill(#"movedone");
  self notify(#"hash_27cda22584caf4de");
}

function private function_37df85696b699e5a(org, waittime) {
  self endon(#"death");
  org endon(#"death");
  wait waittime;

  if(!isDefined(org.var_1108c8f006eebf70)) {
    org.var_1108c8f006eebf70 = [];
  }

  var_d207e4f74ecbc892 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("parasite");

  for(i = 0; i < level.players.size + 1; i++) {
    targetplayer = level.players.size > 0 ? level.players[randomint(level.players.size)] : undefined;
    enemy = namespace_652a29c8f9370278::function_acee91c445fafd29(var_d207e4f74ecbc892, org.origin, targetplayer, undefined, 1, 1);
    enemy linkTo(org);
    org.var_1108c8f006eebf70[org.var_1108c8f006eebf70.size] = enemy;
    org thread function_e35f34b2b812f1aa(enemy);
  }

  org waittill(#"hash_27cda22584caf4de");

  foreach(enemy in org.var_1108c8f006eebf70) {
    if(isDefined(enemy)) {
      enemy unlink();
    }
  }

  org.var_1108c8f006eebf70 = [];
}

function private function_e35f34b2b812f1aa(enemy) {
  self endon(#"death");
  enemy waittill(#"death");
  self.var_1108c8f006eebf70 = arrayremove(self.var_1108c8f006eebf70, enemy);
}

function function_5cc5589ab2cfef81(asmname, statename, params) {
  return self.var_8f4989d3019a0ab5 == "throwAttack";
}

function function_f28164b93d39aac8(asmname, statename, params) {
  if(function_5cc5589ab2cfef81()) {
    if(!self.var_805b1f730df5c852) {
      thread function_fb4a1e20efb813f7();
    }

    return anim.running;
  }

  return anim.success;
}

function private function_fb4a1e20efb813f7() {
  self notify(#"hash_56eae1f6308221f3");
  self endon(#"hash_56eae1f6308221f3");
  self endon(#"death");
  self.var_805b1f730df5c852 = 1;
  var_bdd6b55b07536c4 = "ee_food_fruit_banana_big_01";
  self.var_5821ced9648af815.origin = self.origin;
  self.var_5821ced9648af815.angles = self.angles;
  waitframe();
  self linkTo(self.var_5821ced9648af815);
  waitframe();
  var_6e3d5d1154b83f93 = undefined;
  self.favoriteenemy = level.players.size > 0 ? level.players[randomint(level.players.size)] : undefined;

  if(isDefined(self.favoriteenemy)) {
    var_6e3d5d1154b83f93 = self.favoriteenemy.origin;
  } else {
    var_6e3d5d1154b83f93 = level.ztron.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0[randomint(level.ztron.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0.size)].origin;
  }

  ang = vectortoangles(var_6e3d5d1154b83f93 - self.origin);
  self.var_5821ced9648af815 rotateTo((0, ang[1], 0), 0.5);
  self.var_5821ced9648af815 waittill(#"rotatedone");
  self unlink();
  waitframe();
  self function_786bb6aa1b76c7ee("throw", 1);

  if(level.ztron.var_dd451b5b7fad08ef.size <= 6) {
    Banana = utility::spawn_model(var_bdd6b55b07536c4, self.origin + (0, 0, 15));

    if(isDefined(Banana)) {
      Banana enablelinkTo();
      Banana linkTo(self, "j_wrist_ri");
      Banana thread function_d704f75b523ef77d(self, 1);
    }
  }

  self waittill(#"hash_825e58964d378516");
  self.var_88ae5f3724191df9 = gettime() + self.var_4a67ce1a0cfcf16b;
  self.var_efb5487ff27de9aa = gettime() + self.var_432560390d1610f8 + randomint(self.var_432560390d1610f8);
  self.var_8f4989d3019a0ab5 = undefined;
  self.var_805b1f730df5c852 = undefined;
  self function_786bb6aa1b76c7ee("throw", 0);
}

function private function_d704f75b523ef77d(var_2485465e2082f995, offhand, angles) {
  level.ztron.var_dd451b5b7fad08ef[level.ztron.var_dd451b5b7fad08ef.size] = self;

  if(offhand && isDefined(var_2485465e2082f995.favoriteenemy)) {
    targetvelocity = var_2485465e2082f995.favoriteenemy getvelocity();
    targetpoint = var_2485465e2082f995.favoriteenemy.origin + targetvelocity * 1.5;
    var_2485465e2082f995 utility::waittill_any_timeout(2, "fire_banana", "death");
    self unlink();
    waitframe();
    height = 120;
    timems = height / 1000 * 6000;
    thread function_1f0d8d844b8497c0(targetpoint, timems, height);
  } else {
    vel = 256;

    if(!isDefined(angles)) {
      angles = var_2485465e2082f995.angles;
    }

    forward = anglesToForward(angles);
    targetpoint = var_2485465e2082f995.origin + 128 * forward + (randomfloatrange(-64, 64), randomfloatrange(-64, 64), 128);
    dir = vectorNormalize(targetpoint - var_2485465e2082f995.origin);
    var_af02fea131aa8ad9 = dir * vel;
    self solid();
    self physicslaunchserver(self.origin, var_af02fea131aa8ad9);
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("papaback_banana_attack_OS", undefined, self);
  wait 0.2;
  playFXOnTag(utility::getfx("ztron_explosive_warning_light"), self, "tag_origin");
  wait 3;
  stopFXOnTag(utility::getfx("ztron_explosive_warning_light"), self, "tag_origin");
  namespace_c6844df2197438db::function_877f67a87f79e14d("papaback_banana_explosion_OS", self.origin);
  waitframe();
  trigger = spawn("trigger_radius", self.origin, 0, 128, 64);
  trigger.fxent = utility::spawn_model("tag_origin", trigger.origin);
  trigger.fxent thread namespace_52aba2f352ef9408::function_f7544bfa701db406(trigger);
  level.ztron.var_dd451b5b7fad08ef = arrayremove(level.ztron.var_dd451b5b7fad08ef, self);
  thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(0.1);

  if(isDefined(trigger)) {
    playFXOnTag(utility::getfx("ztron_papaback_banana_explo"), trigger.fxent, "tag_origin");
    trigger thread function_8b0d8dc5b892e984();

    trigger thread function_c437554e6f0c8787();

    trigger thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(5.1);
    wait 5;
    killfxontag(utility::getfx("ztron_papaback_banana_explo"), trigger.fxent, "tag_origin");
  }
}

function function_c437554e6f0c8787() {
  self endon(#"death");

  while(true) {
    level thread namespace_9b1aa3bb57fcf203::drawcylinder(self.origin, 128, 64, level.framedurationseconds, (1, 0, 0));
    waitframe();
  }
}

function function_8b0d8dc5b892e984() {
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      if(!isDefined(ent.var_2cf12cccb82a2df0) || gettime() > ent.var_2cf12cccb82a2df0) {
        ent thread namespace_716664f8e46a5c3f::function_bc65bed6aed12009(5);
        ent.var_2cf12cccb82a2df0 = gettime() + 1000;
      }
    }
  }
}

function function_fc810408347e52a2(var_2485465e2082f995) {
  self endon(#"death");
  self setCanDamage(1);
  self.health = 1000 + level.players.size * 2000;
  self.maxhealth = 1000 + level.players.size * 2000;
  self solid();
  self enableaimassist();
  self disconnectPaths();
  self.var_d62ad5bfd64ba592 = "tag_origin";
  self.var_63c94fe1b2260b34 = 1;
  self.var_36dfdbd7ab796f0f = 4;
  self.var_818c06f9a89fb0ba = 2;
  thread function_5c5ef1629e732cf();
  thread function_5366aab91d2bf684();
}

function function_5c5ef1629e732cf() {
  self endon(#"death");

  while(true) {
    self waittill(#"damage", damage, attacker, dir, point, meansofdeath);

    if(isDefined(attacker) && damage >= 0) {
      mp_agent_damage::function_eb8ba16055d6da7c(attacker, self, "none", meansofdeath, undefined, damage, point, undefined, undefined, 0, 0);
    }
  }
}

function function_2ffe28ca4b3af3f5() {
  self notify(#"hash_ae82606fd3af7dfc");
  self endon(#"hash_ae82606fd3af7dfc");
  self endon(#"death");

  while(true) {
    var_84edec882afcee00 = namespace_40afcffdf53684a6::function_2ced03c47701383();

    if(!isDefined(var_84edec882afcee00)) {
      break;
    }

    msg = var_84edec882afcee00 utility::waittill_any_timeout(0.1, "rotatedoen");

    if(msg == "timeout" && var_84edec882afcee00.var_9b0b711498d8d1bf) {
      break;
    }
  }

  wait 0.5;
  self dodamage(self.maxhealth, self.origin);
}

function function_5366aab91d2bf684() {
  self notify(#"hash_186ad8725e8e4b6a");
  self endon(#"hash_186ad8725e8e4b6a");
  thread function_2ffe28ca4b3af3f5();
  self waittill(#"death");
  self setCanDamage(0);
  playFX(utility::getfx("ztron_explode_red_barrel"), self.origin);
  namespace_c6844df2197438db::function_877f67a87f79e14d("device_banana_explo", self.origin);
  thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(0.1);
}

function function_6e287fbf4615ea9c(var_b9e896fc52420ea6) {
  self endon(#"death");
  var_320123dad0f3587 = self.angles;
  increment = (0, 360 / (var_b9e896fc52420ea6 + 1), 80);

  while(var_b9e896fc52420ea6) {
    Banana = utility::spawn_model("ee_food_fruit_banana_big_01", self.origin);

    if(isDefined(Banana)) {
      Banana thread function_d704f75b523ef77d(self, undefined, var_320123dad0f3587);
      var_320123dad0f3587 += increment;
    }

    var_b9e896fc52420ea6--;
  }
}

function function_a31a91e983819253(asmname, statename, params) {
  return self.var_8f4989d3019a0ab5 == "pipeAttack";
}

function function_9a720369a72966a4(asmname, statename, params) {
  if(function_a31a91e983819253()) {
    if(!self.var_8a35cce2f5ac1196) {
      thread function_714836095a464851();
    }

    return anim.running;
  }

  return anim.success;
}

function private function_714836095a464851() {
  self endon(#"death");
  self.var_8a35cce2f5ac1196 = 1;
  self function_786bb6aa1b76c7ee("throw", 1);
  var_dc34cb8c846c8c4c = utility::spawn_model("ztron_c_rus_simianaut_smokingpipe", self.origin + (0, 0, 15));

  if(isDefined(var_dc34cb8c846c8c4c)) {
    var_81c4a2c9c3bbb902 = utility::spawn_model("tag_origin", var_dc34cb8c846c8c4c.origin, var_dc34cb8c846c8c4c.angles);
    var_81c4a2c9c3bbb902 linkTo(var_dc34cb8c846c8c4c);
    var_81c4a2c9c3bbb902 thread namespace_52aba2f352ef9408::function_f7544bfa701db406(var_dc34cb8c846c8c4c);
    self.var_dc34cb8c846c8c4c = var_dc34cb8c846c8c4c;
    var_dc34cb8c846c8c4c.var_7b26214d245e5d29 = var_81c4a2c9c3bbb902;
    var_dc34cb8c846c8c4c enablelinkTo();
    var_dc34cb8c846c8c4c linkTo(self, "j_wrist_ri");
    var_dc34cb8c846c8c4c thread function_eb178a332099b9bc(self);
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("papaback_pipe_attack_LP", undefined, var_dc34cb8c846c8c4c);
  self waittill(#"hash_825e58964d378516");
  self function_786bb6aa1b76c7ee("throw", 0);
  self setbtgoalstationary(1);
  utility::waittill_any_timeout(2.5, "pipe_boomerang_done");
  namespace_c6844df2197438db::function_2a988d7c8125b7f9("papaback_pipe_attack_LP", var_dc34cb8c846c8c4c);
  self clearbtgoal(1);
  self.var_b21f63aa5c4e7a2b = gettime() + self.var_2f91579ea953823f;
  self.var_efb5487ff27de9aa = gettime() + self.var_432560390d1610f8 + randomint(self.var_432560390d1610f8);
  self.var_8f4989d3019a0ab5 = undefined;
  self.var_8a35cce2f5ac1196 = undefined;
}

function private function_eb178a332099b9bc(var_2485465e2082f995) {
  var_2485465e2082f995 endon(#"death");
  var_2485465e2082f995 utility::waittill_any_timeout(2, "fire_banana", "death");
  self unlink();
  playFXOnTag(utility::getfx(var_2485465e2082f995.var_f36a2077f98605af), self.var_7b26214d245e5d29, "tag_origin");
  waitframe();
  self notsolid();
  trigger = spawn("trigger_radius", self.origin, 0, 32, 32);

  if(isDefined(trigger)) {
    trigger.owner = var_2485465e2082f995;
    trigger enablelinkTo();
    trigger linkTo(self);
    trigger thread function_ad71d3632dce589(var_2485465e2082f995);
  }

  function_41bcce94bf6617ed(var_2485465e2082f995);
  var_2485465e2082f995 notify(#"pipe_boomerang_done");
  trigger delete();
  stopFXOnTag(utility::getfx(var_2485465e2082f995.var_f36a2077f98605af), self.var_7b26214d245e5d29, "tag_origin");
  thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(0.1);
  wait 0.1;
  var_2485465e2082f995.var_dc34cb8c846c8c4c = undefined;
}

function function_ad71d3632dce589(var_2485465e2082f995) {
  var_2485465e2082f995 endon(#"death");
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      ent dodamage(ent.health, self.origin, self.owner, self.owner);
    }

    if(isai(ent)) {
      ent zombie_knockdown::function_6fc167d4a3590991(self.origin);
    }
  }
}

function private function_41bcce94bf6617ed(var_2485465e2082f995, timems = 2000) {
  self endon(#"death");
  var_2485465e2082f995 endon(#"death");
  framecount = timems / 50;
  framefrac = 1 / framecount;
  frac = 0;
  var_28dbfb632fde2236 = utility::function_6f5d2e1f1ff70482(50);
  dist = randomintrange(200, 400);
  r = randomintrange(int(dist / 2), dist);

  while(frac < 1) {
    neworigin = function_ca6bd65ce9dc648c(var_2485465e2082f995.origin, var_2485465e2082f995.angles, dist, r, frac);
    self moveTo(neworigin, var_28dbfb632fde2236);
    self rotateTo(self.angles + (0, 90, 0), var_28dbfb632fde2236);
    frac += framefrac;
    wait var_28dbfb632fde2236;
  }

  self moveTo(var_2485465e2082f995 gettagorigin("j_wrist_ri"), var_28dbfb632fde2236);
  self waittill(#"movedone");
}

function private function_ca6bd65ce9dc648c(origin, angles, dist, r, frac) {
  t = frac * 180;
  var_61b21206194adae6 = dist * pow(sin(t), 2);
  var_8dca6228556a2a93 = dist * dist / r * pow(sin(t) * -1, 3) * cos(t);
  offsetorigin = (var_61b21206194adae6, var_8dca6228556a2a93, origin[2] + 32);
  neworigin = coordtransform(offsetorigin, origin, angles);
  return neworigin;
}

function function_3331ccc5293e1eaa(asmname, statename, params) {
  return self.var_8f4989d3019a0ab5 == "shootAttack";
}

function function_8a4301fbfd40670b(asmname, statename, params) {
  if(function_3331ccc5293e1eaa()) {
    if(!self.var_90e3ef7eb5662b55) {
      thread function_6f92a7ff9437215c();
    }

    return anim.running;
  }

  return anim.success;
}

function function_6f92a7ff9437215c() {
  self endon(#"death");
  targetplayer = sortbydistance(level.players, self.origin, 1)[0];

  if(distance(targetplayer.origin, self.origin) < 172) {
    self.var_8f4989d3019a0ab5 = undefined;
    return;
  }

  self.var_90e3ef7eb5662b55 = 1;
  self.weapon = self.var_e3d03f74848be72d;
  self function_786bb6aa1b76c7ee("shoot_fire", 1);
  shared::forceuseweapon(self.weapon, "primary");
  self waittill(#"hash_f0aebcb49b370949");
  shared::detachweapon(self.weapon);
  self.weapon = nullweapon();
  self.var_270ad82a180377e6 = gettime() + self.var_92e1101ef3a515a8;
  self.var_efb5487ff27de9aa = gettime() + self.var_432560390d1610f8 + randomint(self.var_432560390d1610f8);
  self.var_8f4989d3019a0ab5 = undefined;
  self.var_90e3ef7eb5662b55 = undefined;
  self function_786bb6aa1b76c7ee("shoot_fire", 0);
}

function function_adbdc32de4c000f4(asmname, statename, params) {
  return istrue(self.var_89bf4bbee44968ef);
}

function function_d70e90507121abe0(asmname, statename, params) {
  if(function_adbdc32de4c000f4()) {
    if(!self.var_a39b67b666fad1bb) {
      thread function_e4528a2c51228e66();
    }

    return anim.running;
  }

  return anim.success;
}

function private function_e4528a2c51228e66() {
  if(self.var_a522a6157753d0f8) {
    return;
  }

  self endon(#"death");
  thread function_b4b58982a66b1358();
  self.var_a39b67b666fad1bb = 1;
  currenttarget = undefined;

  if(level.ztron.itemdef.spawneditems.size > 0) {
    namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash("textbubble_papaback_3"));
  }

  if(self.var_a522a6157753d0f8) {
    return;
  }

  while(level.ztron.itemdef.spawneditems.size > 0) {
    currenttarget = undefined;
    pickups = sortbydistance(level.ztron.itemdef.spawneditems, self.origin);

    foreach(pickup in pickups) {
      if(pickup.var_361f67459ea28fd3 || pickup.inuse) {
        continue;
      }

      currenttarget = pickup;
      break;
    }

    if(!isDefined(currenttarget)) {
      self notify(#"hash_9f36c2c8bd3ed6a8");
      level notify(#"hash_9f36c2c8bd3ed6a8");
      self.ignoreall = 0;
      self.var_e1fffd959391cd79 = undefined;
      self.var_89bf4bbee44968ef = undefined;
      return;
    }

    pos = namespace_52aba2f352ef9408::function_3fe38741460a4a49(currenttarget.origin);
    function_c2dcc40c67205012(pos);

    if(getdvarint(@ "hash_c9938cd1dfa0e8b8", 0) != 0) {
      thread function_81843e1da85d6ab2(currenttarget.origin);
    }

    if(isDefined(currenttarget) && !currenttarget.pickedup) {
      lastorigin = self.origin;
      msg = utility::waittill_any_timeout(5, "near_goal");

      if(msg == "near_goal") {
        if(isDefined(currenttarget)) {
          level thread namespace_bf36a39c10a995db::function_80170eb99c373718(currenttarget);
          continue;
        }
      }

      if(msg == "timeout" || isDefined(self.var_e1fffd959391cd79) && distancesquared(self.var_e1fffd959391cd79, self.origin) > squared(12) && distancesquared(lastorigin, self.origin) < squared(8)) {
        if(isDefined(currenttarget)) {
          currenttarget.var_361f67459ea28fd3 = 1;
        }
      }
    }
  }

  self notify(#"hash_9f36c2c8bd3ed6a8");
  level notify(#"hash_9f36c2c8bd3ed6a8");
  self.ignoreall = 0;
  self.var_e1fffd959391cd79 = undefined;
  self.var_a39b67b666fad1bb = undefined;
}

function private function_b4b58982a66b1358() {
  self notify(#"hash_8d85097d8e2356a4");
  self endon(#"hash_8d85097d8e2356a4");
  self endon(#"death", #"hash_9f36c2c8bd3ed6a8");
  wait 10;
  function_d83365fc911d2d8e("sprint");
}

function function_8f8d0aa7fe89b950(asmname, statename, params) {
  self.var_412a06d1704a8cd5 = gettime() + self.var_1b248d4046f47fc3 + randomint(6000);
  asm::asm_setstate(asmname);
}

function function_d83365fc911d2d8e(rate = "run") {
  if(rate == "next") {
    switch (self.var_361a087ab08adc1c) {
      case #"hash_bdea5e7441323370":
        rate = "run";
      case #"hash_9710f96c58beeaaa":
        rate = "sprint";
      case #"hash_eb06fed69a41dab5":
        rate = "super_sprint";
      default:
        break;
    }
  }

  self.var_11d7d50fb07ef00b = self.var_361a087ab08adc1c;
  self.var_361a087ab08adc1c = rate;
  zombie_utils::function_a8ce00e0448cb6f0(self.var_361a087ab08adc1c, "ztron", 4);
}

function function_c2dcc40c67205012(position) {
  self.var_e1fffd959391cd79 = getclosestpointonnavmesh(position);

  if(!isDefined(self.var_e1fffd959391cd79)) {
    self.var_e1fffd959391cd79 = position;
  }

  thread function_df51d11c1f29dbcb();
}

function private function_df51d11c1f29dbcb() {
  self endon(#"death");
  self endon(#"hash_9f36c2c8bd3ed6a8");

  while(isDefined(self.var_e1fffd959391cd79)) {
    utility::draw_circle(self.var_e1fffd959391cd79, 20, (0, 1, 0), 0.8);
    waitframe();
  }
}

function private function_81843e1da85d6ab2(origin) {
  self endon(#"death");
  self endon(#"hash_9f36c2c8bd3ed6a8");

  while(self.var_89bf4bbee44968ef) {
    utility::draw_circle(origin + (0, 0, 20), 30, (1, 0, 0), 0.6);
    line(self.origin + (0, 0, 20), origin + (0, 0, 20));
  }
}

# /