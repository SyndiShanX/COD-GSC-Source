/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14f857806c1ea0cc.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_5d3960c405a24eb9;
#using script_640b69521097c6a5;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_cd8bbe65e9117660;

function function_6473f38b50cfcaf7() {
  function_145e15b58b7a5e82();
}

function function_5e0a2d597b8491cf() {
  self.var_bfec04d50947b318 = [];
  self.var_b4ef6b85d1b78ed4 = 0;
  callback::add("weyward_enter_immune_phase", &function_c2d564fa68251d13);
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_f2ef47102ea95ad = [settings.var_f421275748e3e347 ?? 1, settings.var_f421285748e3e57a ?? 2, settings.var_f421295748e3e7ad ?? 3, settings.var_c98c849aebdd954a ?? 4];
  self.var_3a061eee09619ff = settings.var_21ccac2b8fb5eeb9 ?? 1;
  self.var_16d08ed3fd35a2cd = settings.var_a582b5d5146b6c33 ?? 8;
  self.var_e401f7a6591812df = settings.var_987184c5ac9a7f6d ?? 500;
  self.var_a1be981d65934a4f = settings.var_cb49b6cefac542cb ?? 200;
  self.var_274756c0007192d6 = settings.var_325da88150d955a ?? 100;
  self.var_65cc93bd8f4e89ec = settings.var_e388312a76fb68b8 ?? 21.25;
  self.var_800e6ab463bc3282 = settings.var_5019009cba85e5c9 ?? 200;
  self.var_fd3250321e5d5963 = settings.var_75b3f9ed09a7e21e ?? 600;
  self.var_bc9657cd64bf84b1 = settings.var_f72a028b5420ef65 ?? 300;
  self.var_c22b410d21a907db = settings.var_f9d532f15f4fde42 ?? 0.3;
  self.var_43ce29244bc23ee3 = settings.var_9f4a13515c4ec4ae ?? 3;
  self.var_125bd6f218871034 = settings.var_8332ca343a768f4d ?? 1.5;
  self.var_7ef322d13cd33732 = settings.var_bd5aa990cc317171 ?? 300;
  self.var_77e0874502df83c4 = settings.var_c45f4c871287ec54 ?? 90;
  self.var_a98d26764590901c = settings.var_2b10db87e9b00880 ?? 15;
  self.var_ef13082eaadeb06c = settings.var_e4b7f9407d20ed90 ?? 0.4;
  self.var_e82e9f786dc70bce = settings.var_be32fdf56a1281e4 ?? 10;
  self.var_49529e4e7f055c3a = settings.var_7a1cacd5f416ec14 ?? 0.3;
  self.var_7aeafbfdcd60370e = settings.var_cccf5761d362d08c ?? 0.6;
  self.var_7582bb8fa4153ccd = settings.var_572b7c7c067041ea ?? 20;
  self.var_ba89dbfc67972f95 = settings.var_172065ff19a10e38 ?? 1;
  self.var_430a5e50a9fca0f2 = [settings.var_cde22b651aea8d1a ?? 15, settings.var_cde22a651aea8ae7 ?? 10, settings.var_cde229651aea88b4 ?? 8];
  self.var_469e8377c1bd7134 = settings.var_35fcdb9b4200abff ?? 0.15;
  self.var_3ba85a0e70506113 = settings.var_b4b2db0e7f40cc33 ?? 3;
  self.var_a1731a69bfd64a78 = settings.var_c5982c8a5104a277 ?? self.var_3ba85a0e70506113;
  self.var_11992c1f9218a502 = settings.var_20d895c5d848d322 ?? 10;
  self.var_31ad88819ce2c83f = settings.var_cee21a3640f92b7c ?? 0.4;
  self.var_fd85d970a2ca241c = settings.var_1e73ee477339f596 ?? 0;
  self.var_7cfde576cfb85922 = 0;
  self.var_2e74df3df468259f = 0;
  thread function_87996b133a32de62();
  thread function_6c173f94031f55d0();
  thread function_adc8117008944d9a();
  callback::add("new_weyward_phase", &function_7abcdab864fa43fe);
}

function function_4a4306933ef021b1() {
  function_12f95b6d27d22f55();
  return self.var_bfec04d50947b318.size;
}

function function_3321fee4b8702a40() {
  if(!self.var_7cfde576cfb85922 || !self.var_1516298348ea0b2b) {
    return;
  }

  foreach(var_82ea8e9c954842ad in self.var_bfec04d50947b318) {
    if(isalive(var_82ea8e9c954842ad)) {
      var_82ea8e9c954842ad.var_1516298348ea0b2b = 1;
      var_82ea8e9c954842ad utility::function_7c10ea82c1e305b8("boss_fight_shield", "shielded");
    }
  }
}

function function_9ca1d6c21ef9f3ac() {
  foreach(var_6fd95b8f4f5f8d63 in self.var_bfec04d50947b318) {
    if(isalive(var_6fd95b8f4f5f8d63)) {
      var_6fd95b8f4f5f8d63 utility::function_7c10ea82c1e305b8("wither_fx", "ambient_empowered");
    }
  }
}

function function_99d24b01ae59404f(var_39c1dcd4781b6659) {
  var_9ef50e35e9c3c9df = function_4f32d8364fba0b5f();
  function_12f95b6d27d22f55();

  while(self.var_bfec04d50947b318.size < var_9ef50e35e9c3c9df) {
    var_82ea8e9c954842ad = function_4e800d0561207d65(1, var_39c1dcd4781b6659);
    function_12f95b6d27d22f55();
    var_82ea8e9c954842ad utility::waittill_notify_or_timeout("decent_start", 0.5);
  }
}

function private function_4f32d8364fba0b5f() {
  if(self.var_f9e26f943ef4abc) {
    var_9ef50e35e9c3c9df = self.var_f2ef47102ea95ad[3];
  } else {
    var_9ef50e35e9c3c9df = self.var_f2ef47102ea95ad[self.var_96eb4eec60875abc - 1];
  }

  if(level.players.size > 1) {
    var_9ef50e35e9c3c9df += self.var_3a061eee09619ff;
  }

  return clamp(var_9ef50e35e9c3c9df, 1, 4);
}

function private function_7abcdab864fa43fe(params) {
  self.var_9d03bfa39f830704 = 0;
}

function private function_87996b133a32de62() {
  self endon(#"death");
  spawn_interval = getdvarfloat(@ "hash_1337f9cccb81e67b", self.var_16d08ed3fd35a2cd);

  while(true) {
    wait spawn_interval;

    if(!getdvarint(@ "hash_1c4a4eba9dccf683", self.var_ba89dbfc67972f95)) {
      continue;
    }

    if(self.shadow_soul_immune) {
      continue;
    }

    if(self.var_9d03bfa39f830704) {
      continue;
    }

    if(zombie_stun::is_stunned()) {
      continue;
    }

    function_12f95b6d27d22f55();
    var_9ef50e35e9c3c9df = function_4f32d8364fba0b5f();

    if(self.var_bfec04d50947b318.size >= var_9ef50e35e9c3c9df) {
      self.var_9d03bfa39f830704 = 1;
      continue;
    }

    if(utility::flag("playing_game_over_scene")) {
      function_108016ad3901d6d();
      continue;
    }

    utility::function_adae3a467e19ce3("scene_active");
    function_12f95b6d27d22f55();
    function_4e800d0561207d65();

    if(self.var_bfec04d50947b318.size >= var_9ef50e35e9c3c9df) {
      self.var_9d03bfa39f830704 = 1;
    }
  }
}

function private function_4e800d0561207d65(var_8fa8ea69887f11ce, var_39c1dcd4781b6659) {
  spawn_height = getdvarfloat(@ "hash_1d8da39d3dcd8895", self.var_e401f7a6591812df);
  spawn_pos = self.origin + (0, 0, spawn_height);
  var_82ea8e9c954842ad = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(function_b3988325430ce242("zombie_wither_boss_fight"), spawn_pos, (0, 0, 0), self.team);

  while(!var_82ea8e9c954842ad) {
    zombies = arrayrandomize(getaiarray("team_two_hundred"));

    foreach(zombie in zombies) {
      if(!isalive(zombie) || issubstr(zombie.subclass, "zombie_weyward") || issubstr(zombie.subclass, "zombie_wither") || issubstr(zombie.subclass, "hvt")) {
        continue;
      }

      zombie.nocorpse = 1;
      zombie kill();
      waitframe();
      waitframe();
      break;
    }

    var_82ea8e9c954842ad = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(function_b3988325430ce242("zombie_wither_boss_fight"), spawn_pos, (0, 0, 0), self.team);

    if(var_82ea8e9c954842ad) {
      break;
    }

    waitframe();
  }

  if(self.var_f9e26f943ef4abc && (var_39c1dcd4781b6659 || self.var_1516298348ea0b2b) || self.var_7cfde576cfb85922 && self.var_1516298348ea0b2b) {
    var_82ea8e9c954842ad.var_1516298348ea0b2b = 1;
    var_82ea8e9c954842ad utility::function_7c10ea82c1e305b8("boss_fight_shield", "shielded");
  }

  var_82ea8e9c954842ad.var_a61c638a37189973 = self;
  var_82ea8e9c954842ad.var_4588ea8540bd3a44 = 0;
  var_82ea8e9c954842ad.var_990324c31d3215c5 = 1;
  var_82ea8e9c954842ad callback::add("on_zombie_ai_killed", &function_14f03f5b08346c19);

  if(getdvarint(@ "hash_d11acbd5d09538a", 0)) {
    var_82ea8e9c954842ad.var_627f5127c574a750 = utility::spawn_model("sat_zm_armored_cage", spawn_pos, self.angles);
  } else {
    var_82ea8e9c954842ad.var_627f5127c574a750 = utility::function_1808878d1c511ce8(spawn_pos, self.angles);
  }

  var_82ea8e9c954842ad thread utility::delete_on_death(var_82ea8e9c954842ad.var_627f5127c574a750);
  var_82ea8e9c954842ad linktomoveoffset(var_82ea8e9c954842ad.var_627f5127c574a750);
  var_82ea8e9c954842ad.var_f226599e9cf6c76f = (0, 0, 0);
  var_82ea8e9c954842ad.var_88ee6d8a6bb9a204 = gettime();
  var_82ea8e9c954842ad.var_3603dc80b0ba795c = 0;
  var_82ea8e9c954842ad.var_6f4879abfd998738 = getdvarfloat(@ "hash_8b7bda7210b63a89", self.var_a1be981d65934a4f);
  self.var_bfec04d50947b318[self.var_bfec04d50947b318.size] = var_82ea8e9c954842ad;
  callback::callback("on_summoned_by_weyward", {
    #ent: var_82ea8e9c954842ad
  });
  thread function_cdf683317ab84184(var_82ea8e9c954842ad, var_8fa8ea69887f11ce);
  thread function_6341c392a7f7383c(var_82ea8e9c954842ad);

  if(function_f26e79c9cd1e8587()) {
    println("<dev string:x24>" + spawn_pos + "<dev string:x40>" + self.var_bfec04d50947b318.size);
  }

  return var_82ea8e9c954842ad;
}

function private function_14f03f5b08346c19(params) {
  var_82ea8e9c954842ad = self;

  if(var_82ea8e9c954842ad.var_a61c638a37189973) {
    var_82ea8e9c954842ad.var_a61c638a37189973 thread function_67c522936317aa();
  }
}

function private function_67c522936317aa() {
  if(self.var_ff54e8028dad17ce || !self.var_9d03bfa39f830704) {
    return;
  }

  self.var_ff54e8028dad17ce = 1;
  self endon(#"death");
  cooldown_time = self.var_430a5e50a9fca0f2[self.var_96eb4eec60875abc - 1];

  if(self.var_469e8377c1bd7134 && level.players.size > 1) {
    cooldown_time -= cooldown_time * (level.players.size - 1) * self.var_469e8377c1bd7134;
  }

  cooldown_time = max(cooldown_time, 0);
  wait cooldown_time;
  self.var_9d03bfa39f830704 = 0;
  self.var_ff54e8028dad17ce = 0;
}

function private function_cdf683317ab84184(var_82ea8e9c954842ad, var_8fa8ea69887f11ce) {
  self endon(#"death");
  var_82ea8e9c954842ad endon(#"death");
  wait var_8fa8ea69887f11ce ? 0.1 : 1;
  var_ddd43270c63c85c1 = getdvarfloat(@ "hash_8b7bda7210b63a89", self.var_a1be981d65934a4f);
  var_54878ce5e465278b = var_ddd43270c63c85c1 * getdvarfloat(@ "hash_e962d57fec2b2d7e", self.var_125bd6f218871034);
  var_956c1fab341d0053 = getdvarfloat(@ "hash_3d94097072911264", var_8fa8ea69887f11ce ? self.var_800e6ab463bc3282 * 1.75 : self.var_800e6ab463bc3282);
  max_speed = getdvarfloat(@ "hash_323459e6e5bcf381", self.var_fd3250321e5d5963);
  accel = getdvarfloat(@ "hash_4a8f4321dd396137", self.var_bc9657cd64bf84b1);
  var_913034dd2a3a074c = getdvarfloat(@ "hash_8cdb97e58aa73799", self.var_c22b410d21a907db);
  var_21ee8b7a0c67b3e8 = getdvarfloat(@ "hash_53ae02a19778bec", self.var_7aeafbfdcd60370e);
  var_8edebe4370f844e = getdvarfloat(@ "hash_3d2da83d4baf1915", self.var_43ce29244bc23ee3);
  var_6356760867c4dd9c = getdvarfloat(@ "hash_db3a73aeebddaf04", self.var_274756c0007192d6);
  goal_pos = self.origin + (0, 0, var_6356760867c4dd9c);
  total_dist = distance(var_82ea8e9c954842ad.var_627f5127c574a750.origin, goal_pos);
  var_82ea8e9c954842ad.var_f226599e9cf6c76f = (0, 0, 0);
  var_48ee71281f56f926 = gettime();

  while(true) {
    current_time = gettime();
    dt = (current_time - var_48ee71281f56f926) / 1000;
    var_48ee71281f56f926 = current_time;

    if(dt <= 0) {
      waitframe();
      continue;
    }

    goal_pos = self.origin + (0, 0, var_6356760867c4dd9c);

    if(distance(var_82ea8e9c954842ad.var_627f5127c574a750.origin, self.origin) <= var_54878ce5e465278b) {
      break;
    }

    var_d400165710de8af = goal_pos - var_82ea8e9c954842ad.var_627f5127c574a750.origin;
    var_bc49bdf2afb2cba8 = length(var_d400165710de8af);

    if(var_bc49bdf2afb2cba8 > 0.1) {
      var_d400165710de8af = vectorNormalize(var_d400165710de8af);
    } else {
      var_d400165710de8af = (0, 0, -1);
    }

    progress = clamp(1 - var_bc49bdf2afb2cba8 / total_dist, 0, 1);
    target_speed = math::lerp(var_956c1fab341d0053, max_speed, sin(progress * 180));
    var_fdc8936b1e6a1588 = accel * var_8edebe4370f844e;
    var_90fe1c096fd7b4a3 = target_speed * target_speed / 2 * var_fdc8936b1e6a1588;

    if(var_bc49bdf2afb2cba8 < var_90fe1c096fd7b4a3 && var_90fe1c096fd7b4a3 > 0) {
      target_speed *= max(sqrt(var_bc49bdf2afb2cba8 / var_90fe1c096fd7b4a3), 0.15);
    }

    var_24795e5bce344006 = var_d400165710de8af * target_speed;
    var_684bb82bc01c0a99 = var_24795e5bce344006 - var_82ea8e9c954842ad.var_f226599e9cf6c76f;
    current_speed = length(var_82ea8e9c954842ad.var_f226599e9cf6c76f);
    var_95cbbbbec11b82a1 = target_speed < current_speed;
    var_eb0aa50480cabe82 = (var_95cbbbbec11b82a1 ? var_fdc8936b1e6a1588 : accel) * dt;

    if(length(var_684bb82bc01c0a99) <= var_eb0aa50480cabe82) {
      var_82ea8e9c954842ad.var_f226599e9cf6c76f = var_24795e5bce344006;
    } else {
      var_82ea8e9c954842ad.var_f226599e9cf6c76f += vectorNormalize(var_684bb82bc01c0a99) * var_eb0aa50480cabe82;
    }

    current_speed = length(var_82ea8e9c954842ad.var_f226599e9cf6c76f);

    if(current_speed > 0.1) {
      var_f9799ea0b30393bf = vectorNormalize(var_82ea8e9c954842ad.var_f226599e9cf6c76f);
      var_8c41ceb327043734 = lerp(var_f9799ea0b30393bf, var_d400165710de8af, var_913034dd2a3a074c);
      var_82ea8e9c954842ad.var_f226599e9cf6c76f = vectorNormalize(var_8c41ceb327043734) * current_speed;
    }

    new_pos = var_82ea8e9c954842ad.var_627f5127c574a750.origin + var_82ea8e9c954842ad.var_f226599e9cf6c76f * dt;
    var_ea486d5f57ea6b66 = function_15658def388ba1f6(var_82ea8e9c954842ad, var_82ea8e9c954842ad.var_627f5127c574a750.origin, new_pos, var_21ee8b7a0c67b3e8);
    new_pos = var_ea486d5f57ea6b66.position;

    if(var_ea486d5f57ea6b66.bounced) {
      var_82ea8e9c954842ad.var_f226599e9cf6c76f = var_ea486d5f57ea6b66.velocity;
    }

    var_82ea8e9c954842ad.var_627f5127c574a750.origin = new_pos;

    if(function_f26e79c9cd1e8587()) {
      line(var_82ea8e9c954842ad.var_627f5127c574a750.origin, goal_pos, (1, 0.5, 0));
      sphere(var_82ea8e9c954842ad.var_627f5127c574a750.origin, 10, (1, 0.5, 0));
    }

    waitframe();
  }

  var_82ea8e9c954842ad notify(#"decent_start");
  var_82ea8e9c954842ad.var_4588ea8540bd3a44 = 1;
  var_82ea8e9c954842ad.var_3603dc80b0ba795c = function_ca02418f282ead1d();
  thread function_b081e41d95a397f8(var_82ea8e9c954842ad);
}

function private function_6c173f94031f55d0() {
  self endon(#"death");

  while(true) {
    var_45014f590a46000e = getdvarfloat(@ "hash_899630af00893856", self.var_65cc93bd8f4e89ec);
    self.var_b4ef6b85d1b78ed4 += var_45014f590a46000e * level.framedurationseconds;

    if(self.var_b4ef6b85d1b78ed4 >= 360) {
      self.var_b4ef6b85d1b78ed4 -= 360;
    }

    waitframe();
  }
}

function private function_b081e41d95a397f8(var_82ea8e9c954842ad) {
  self endon(#"death");
  var_82ea8e9c954842ad endon(#"death");
  var_48ee71281f56f926 = gettime();
  var_42c8c98cd389e2f8 = gettime();
  var_200985a4ee0c1633 = 2000;

  while(true) {
    current_time = gettime();
    dt = (current_time - var_48ee71281f56f926) / 1000;
    var_48ee71281f56f926 = current_time;

    if(dt <= 0) {
      waitframe();
      continue;
    }

    var_ddd43270c63c85c1 = getdvarfloat(@ "hash_8b7bda7210b63a89", self.var_a1be981d65934a4f);
    var_6356760867c4dd9c = getdvarfloat(@ "hash_db3a73aeebddaf04", self.var_274756c0007192d6);
    var_e5bcedf0231124f = getdvarfloat(@ "hash_d7019060ca5f6d78", self.var_7ef322d13cd33732);
    var_79d22206ce133203 = getdvarfloat(@ "hash_21aaa0299430c316", self.var_77e0874502df83c4);
    var_166d22af66fb94e5 = getdvarfloat(@ "hash_78509ccd25d5abc3", self.var_7582bb8fa4153ccd);
    var_fd81d75339fe0e29 = function_c269ef9bf6797bcc(var_82ea8e9c954842ad);
    var_a36670845c627b12 = function_6fa028124c7bc85f();

    if(var_a36670845c627b12 > 0) {
      var_c111eb2b6ae3b4c7 = 360 * var_fd81d75339fe0e29 / var_a36670845c627b12;
    } else {
      var_c111eb2b6ae3b4c7 = 0;
    }

    var_fae68131a5fdd2c7 = self.var_b4ef6b85d1b78ed4 + var_c111eb2b6ae3b4c7;

    if(var_fae68131a5fdd2c7 >= 360) {
      var_fae68131a5fdd2c7 -= 360;
    }

    angle_diff = var_fae68131a5fdd2c7 - var_82ea8e9c954842ad.var_3603dc80b0ba795c;

    while(angle_diff > 180) {
      angle_diff -= 360;
    }

    while(angle_diff < -180) {
      angle_diff += 360;
    }

    var_65892f0cb898eee3 = var_79d22206ce133203 * dt;

    if(abs(angle_diff) <= var_65892f0cb898eee3) {
      var_82ea8e9c954842ad.var_3603dc80b0ba795c = var_fae68131a5fdd2c7;
    } else if(angle_diff > 0) {
      var_82ea8e9c954842ad.var_3603dc80b0ba795c += var_65892f0cb898eee3;
    } else {
      var_82ea8e9c954842ad.var_3603dc80b0ba795c -= var_65892f0cb898eee3;
    }

    if(var_82ea8e9c954842ad.var_3603dc80b0ba795c >= 360) {
      var_82ea8e9c954842ad.var_3603dc80b0ba795c -= 360;
    }

    if(var_82ea8e9c954842ad.var_3603dc80b0ba795c < 0) {
      var_82ea8e9c954842ad.var_3603dc80b0ba795c += 360;
    }

    angle = var_82ea8e9c954842ad.var_3603dc80b0ba795c;
    var_dd3ba05489eb3371 = cos(angle) * var_ddd43270c63c85c1;
    var_dd3b9f5489eb313e = sin(angle) * var_ddd43270c63c85c1;
    target_pos = self.origin + (var_dd3ba05489eb3371, var_dd3b9f5489eb313e, var_6356760867c4dd9c);
    trace_start = self.origin + (0, 0, var_6356760867c4dd9c);
    trace_contents = trace::create_contents(0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0);
    trace_result = trace::ray_trace(trace_start, target_pos, undefined, trace_contents);
    var_1cf3463bf72a8a8c = var_ddd43270c63c85c1;

    if(trace_result["fraction"] < 1) {
      var_1cf3463bf72a8a8c = var_ddd43270c63c85c1 * trace_result["fraction"] - var_166d22af66fb94e5;
      var_1cf3463bf72a8a8c = max(var_1cf3463bf72a8a8c, 30);
    }

    var_1807360948900970 = 5 * dt;
    var_82ea8e9c954842ad.var_6f4879abfd998738 += (var_1cf3463bf72a8a8c - var_82ea8e9c954842ad.var_6f4879abfd998738) * clamp(var_1807360948900970, 0, 1);
    var_1624c1b527262152 = var_82ea8e9c954842ad.var_6f4879abfd998738;

    if(var_1624c1b527262152 != var_ddd43270c63c85c1) {
      var_dd3ba05489eb3371 = cos(angle) * var_1624c1b527262152;
      var_dd3b9f5489eb313e = sin(angle) * var_1624c1b527262152;
      target_pos = self.origin + (var_dd3ba05489eb3371, var_dd3b9f5489eb313e, var_6356760867c4dd9c);
    }

    if(isDefined(var_82ea8e9c954842ad.var_ac12d458518518e6)) {
      target_pos = var_82ea8e9c954842ad.var_ac12d458518518e6;
    }

    var_82ea8e9c954842ad.var_627f5127c574a750.angles = self.angles;
    var_ea40e0af76de736d = target_pos - var_82ea8e9c954842ad.var_627f5127c574a750.origin;
    dist_to_target = length(var_ea40e0af76de736d);

    if(gettime() - var_42c8c98cd389e2f8 < var_200985a4ee0c1633) {
      var_e5bcedf0231124f *= getdvarfloat(@ "hash_dde3967bbfe90ce", 0.5);
    }

    if(dist_to_target > 0.1) {
      var_424b4352e9bc81d6 = clamp(var_e5bcedf0231124f * dt / dist_to_target, 0, 0.5);
      movement = var_ea40e0af76de736d * var_424b4352e9bc81d6;
    } else {
      movement = var_ea40e0af76de736d;
    }

    var_9b6964675145d117 = function_4ca355a9377b620e(var_82ea8e9c954842ad, current_time) * dt;
    var_c818623cd33b9a99 = function_1006013d1e5dbaa2(var_82ea8e9c954842ad, current_time) * dt;

    if(isDefined(var_82ea8e9c954842ad.var_ac12d458518518e6) || var_82ea8e9c954842ad.var_175f2edcb822a477) {
      var_9b6964675145d117 = (0, 0, 0);
      var_c818623cd33b9a99 = (0, 0, 0);
    }

    if(var_82ea8e9c954842ad.var_b4a2ac2812cf870e) {
      var_82ea8e9c954842ad.var_627f5127c574a750 dontinterpolate();
      var_82ea8e9c954842ad.var_627f5127c574a750.origin = target_pos;
      var_82ea8e9c954842ad.var_b4a2ac2812cf870e = undefined;
    } else {
      var_82ea8e9c954842ad.var_627f5127c574a750.origin = var_82ea8e9c954842ad.var_627f5127c574a750.origin + movement + var_9b6964675145d117 + var_c818623cd33b9a99;
    }

    if(function_f26e79c9cd1e8587()) {
      line(self.origin + (0, 0, var_6356760867c4dd9c), target_pos, (0, 1, 1));
      line(var_82ea8e9c954842ad.var_627f5127c574a750.origin, target_pos, (0.2, 0.5, 1));
      sphere(target_pos, 15, (0, 1, 0));
      sphere(var_82ea8e9c954842ad.var_627f5127c574a750.origin, 10, (1, 1, 0));
      sphere(var_82ea8e9c954842ad.origin, 10, (1, 0, 0));
      print3d(target_pos + (0, 0, 30), "<dev string:x4a>" + int(angle) + "<dev string:x52>" + int(var_1624c1b527262152), (0, 1, 1), 0.5, 0.5);
    }

    waitframe();
  }
}

function private function_5615cc72320a705b(closest_player, n_time = 0.25) {
  self notify(#"hash_3c5acbed88592b04");
  self endon(#"hash_3c5acbed88592b04");
  self endon(#"death");
  self.var_fea53606bc2a770f = 1;
  var_2ad6b6b3efa85db7 = vectortoyaw(closest_player.origin - self.var_627f5127c574a750.origin);
  self.var_627f5127c574a750 rotateTo((self.var_627f5127c574a750.angles[0], var_2ad6b6b3efa85db7, self.var_627f5127c574a750.angles[2]), n_time);
  self.var_627f5127c574a750 waittill(#"rotatedone");
  self.var_fea53606bc2a770f = undefined;
}

function private function_15658def388ba1f6(var_82ea8e9c954842ad, old_pos, new_pos, var_21ee8b7a0c67b3e8) {
  result = spawnStruct();
  result.position = new_pos;
  result.velocity = var_82ea8e9c954842ad.var_f226599e9cf6c76f;
  result.bounced = 0;
  trace_contents = trace::create_contents(0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0);
  trace_result = trace::ray_trace(old_pos, new_pos, undefined, trace_contents);

  if(trace_result["fraction"] < 1) {
    result.bounced = 1;
    hit_pos = trace_result["position"];
    var_3cb607c143ecc1a3 = trace_result["normal"];

    if(!isDefined(var_3cb607c143ecc1a3) || length(var_3cb607c143ecc1a3) < 0.1) {
      result.velocity = var_82ea8e9c954842ad.var_f226599e9cf6c76f * var_21ee8b7a0c67b3e8 * -1;
      result.position = old_pos;
      return result;
    }

    var_4b93e11d422da79d = vectordot(var_82ea8e9c954842ad.var_f226599e9cf6c76f, var_3cb607c143ecc1a3);
    var_57df1391be852456 = var_82ea8e9c954842ad.var_f226599e9cf6c76f - var_3cb607c143ecc1a3 * 2 * var_4b93e11d422da79d;
    result.velocity = var_57df1391be852456 * var_21ee8b7a0c67b3e8;
    result.position = hit_pos + var_3cb607c143ecc1a3 * 10;

    if(function_f26e79c9cd1e8587()) {
      println("<dev string:x57>");
    }
  }

  return result;
}

function private function_4ca355a9377b620e(var_82ea8e9c954842ad, current_time) {
  var_c0aeb8a1d574589a = getdvarfloat(@ "hash_c28cf43c78bbdf52", self.var_a98d26764590901c);
  var_ff43c7a4095b1666 = getdvarfloat(@ "hash_78b9a4b873a84afe", self.var_ef13082eaadeb06c);
  time_s = (current_time - var_82ea8e9c954842ad.var_88ee6d8a6bb9a204) / 1000;
  var_867abd4486f03443 = time_s * var_ff43c7a4095b1666 * 360;
  return (sin(var_867abd4486f03443) * var_c0aeb8a1d574589a, cos(var_867abd4486f03443 * 1.3) * var_c0aeb8a1d574589a * 0.7, 0);
}

function private function_1006013d1e5dbaa2(var_82ea8e9c954842ad, current_time) {
  var_d01c4288a5cfc760 = getdvarfloat(@ "hash_f878c576bc7fc62c", self.var_e82e9f786dc70bce);
  var_fc8a9fde36f240f0 = getdvarfloat(@ "hash_a0e78632e99789fc", self.var_49529e4e7f055c3a);
  time_s = current_time / 1000;
  var_32592ae204e65ab5 = time_s * var_fc8a9fde36f240f0 * 360;
  return (0, 0, sin(var_32592ae204e65ab5) * var_d01c4288a5cfc760);
}

function private function_920a58cb6d4483ba(var_82ea8e9c954842ad) {
  for(i = 0; i < self.var_bfec04d50947b318.size; i++) {
    if(self.var_bfec04d50947b318[i] == var_82ea8e9c954842ad) {
      return i;
    }
  }

  return 0;
}

function private function_6fa028124c7bc85f() {
  count = 0;

  foreach(w in self.var_bfec04d50947b318) {
    if(isalive(w) && w.var_4588ea8540bd3a44) {
      count++;
    }
  }

  return count;
}

function private function_c269ef9bf6797bcc(var_82ea8e9c954842ad) {
  index = 0;

  foreach(w in self.var_bfec04d50947b318) {
    if(isalive(w) && w.var_4588ea8540bd3a44) {
      if(w == var_82ea8e9c954842ad) {
        return index;
      }

      index++;
    }
  }

  return 0;
}

function private function_ca02418f282ead1d() {
  angles = [];

  foreach(w in self.var_bfec04d50947b318) {
    if(isalive(w) && w.var_4588ea8540bd3a44) {
      angles[angles.size] = int(w.var_3603dc80b0ba795c);
    }
  }

  if(angles.size == 0) {
    return 0;
  }

  arraysort(angles);
  var_f12fe651f842a55f = 0;
  var_45e8ec5235838155 = 0;

  for(i = 0; i < angles.size; i++) {
    var_dead7ea708a7fd0b = (i + 1) % angles.size;

    if(var_dead7ea708a7fd0b == 0) {
      var_e5b48c558227b89a = angles[0] + 360 - angles[i];
    } else {
      var_e5b48c558227b89a = angles[var_dead7ea708a7fd0b] - angles[i];
    }

    if(var_e5b48c558227b89a > var_f12fe651f842a55f) {
      var_f12fe651f842a55f = var_e5b48c558227b89a;
      mid = angles[i] + var_e5b48c558227b89a * 0.5;

      if(mid >= 360) {
        mid -= 360;
      }

      var_45e8ec5235838155 = mid;
    }
  }

  return var_45e8ec5235838155;
}

function private function_6341c392a7f7383c(var_82ea8e9c954842ad) {
  self endon(#"death");
  self endon(#"begin_fake_death");
  self endon(#"begin_real_death");
  var_82ea8e9c954842ad waittill(#"death");

  if(isDefined(var_82ea8e9c954842ad.var_627f5127c574a750)) {
    var_82ea8e9c954842ad.var_627f5127c574a750 delete();
  }

  playworldsound(var_82ea8e9c954842ad.origin, #"hash_ce836a53a47fe5ac");
  function_12f95b6d27d22f55();

  if(self.var_bfec04d50947b318 && self.var_bfec04d50947b318.size > 0 && !utility::flag("playing_game_over_scene")) {
    utility::function_7c10ea82c1e305b8("empowerment_status", "level_4");
  } else {
    utility::function_7c10ea82c1e305b8("empowerment_status", "off");
  }

  if(!self.shadow_soul_immune) {
    var_386a001c0cd38c36 = getdvarfloat(@ "hash_75439b7d4995847c", self.var_11992c1f9218a502);
    var_aab6eaacaae295db = self.var_31ad88819ce2c83f;

    if(var_aab6eaacaae295db && level.players.size > 1) {
      var_386a001c0cd38c36 += var_386a001c0cd38c36 * (level.players.size - 1) * var_aab6eaacaae295db;
    }

    if(self.var_bfec04d50947b318.size == 0 && utility::time_has_passed(self.var_2e74df3df468259f, var_386a001c0cd38c36)) {
      function_a3bd693e43c9a008();
    } else {
      var_5a06556a07c1279 = vectortoyaw(var_82ea8e9c954842ad.origin - self.origin);
      yaw_diff = angleclamp180(var_5a06556a07c1279 - self.angles[1]);
      namespace_fc8170c245b5da82::function_ba47976c06174596(self, yaw_diff > 0);
    }
  }

  if(function_f26e79c9cd1e8587()) {
    println("<dev string:x78>" + self.var_bfec04d50947b318.size);
  }
}

function private function_a3bd693e43c9a008() {
  if(utility::flag("playing_game_over_scene") || self getaiblackboarddynamic("in_real_death") || self getaiblackboarddynamic("in_fake_death")) {
    return;
  }

  stun_duration = getdvarfloat(@ "hash_40025e2f8a950bc1", self.var_3ba85a0e70506113);

  if(self.var_96eb4eec60875abc >= 3 || self.var_f9e26f943ef4abc) {
    stun_duration = getdvarfloat(@ "hash_70ca992a539d2676", self.var_a1731a69bfd64a78);
  }

  var_aa78596e524ae9c0 = getdvarfloat(@ "hash_e654dc802379c2fe", self.var_fd85d970a2ca241c);
  self.var_2e74df3df468259f = gettime();
  self._blackboard.zombieinstun = 1;
  self._blackboard.zombieStunEndTime = gettime() + int(stun_duration * 1000);
  asm::function_7256f5ba459c840b("stun_in");
  namespace_140942239b05f315::function_995b6dfb3ab95f0c();

  if(var_aa78596e524ae9c0 > 0) {
    self dodamage(var_aa78596e524ae9c0, self.origin, self, self, "MOD_UNKNOWN");
  }

  if(function_f26e79c9cd1e8587()) {
    println("<dev string:x9a>" + stun_duration + "<dev string:xcc>" + var_aa78596e524ae9c0);
  }
}

function private function_12f95b6d27d22f55() {
  var_108e06f117a45608 = [];

  foreach(var_82ea8e9c954842ad in self.var_bfec04d50947b318) {
    if(isalive(var_82ea8e9c954842ad)) {
      var_108e06f117a45608[var_108e06f117a45608.size] = var_82ea8e9c954842ad;
    }
  }

  self.var_bfec04d50947b318 = var_108e06f117a45608;
}

function private function_adc8117008944d9a() {
  level endon(#"game_ended");
  self waittill(#"death");
  function_108016ad3901d6d();
}

function private function_108016ad3901d6d() {
  foreach(var_82ea8e9c954842ad in self.var_bfec04d50947b318) {
    if(isalive(var_82ea8e9c954842ad)) {
      if(isDefined(var_82ea8e9c954842ad.var_627f5127c574a750)) {
        var_82ea8e9c954842ad unlink();
        var_82ea8e9c954842ad.var_627f5127c574a750 delete();
      }

      var_82ea8e9c954842ad.forceannihilate = 1;
      var_82ea8e9c954842ad kill(self.origin, self);
    }
  }

  self.var_bfec04d50947b318 = [];
}

function private function_c2d564fa68251d13(params) {
  function_108016ad3901d6d();
}

function private function_145e15b58b7a5e82() {
  devgui::function_9082edeb5db93280("<dev string:xde>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xfd>", "<dev string:x110>", &function_b18b04a69b4f8699);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12a>", "<dev string:x13b>", &function_a7ab2e443487c141);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x154>", "<dev string:x160>", &function_227df69fdd0cfa94);
  devgui::function_77df7fe7dd273e10();
}

function private function_b18b04a69b4f8699(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x17b>");

  if(isDefined(var_e6691189e2b9db57)) {
    var_e6691189e2b9db57 function_4e800d0561207d65();
  }
}

function private function_a7ab2e443487c141(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x17b>");

  if(isDefined(var_e6691189e2b9db57)) {
    foreach(var_82ea8e9c954842ad in var_e6691189e2b9db57.var_bfec04d50947b318) {
      if(isalive(var_82ea8e9c954842ad)) {
        if(isDefined(var_82ea8e9c954842ad.var_627f5127c574a750)) {
          var_82ea8e9c954842ad unlink();
          var_82ea8e9c954842ad.var_627f5127c574a750 delete();
        }

        var_82ea8e9c954842ad.forceannihilate = 1;
        var_82ea8e9c954842ad kill(var_e6691189e2b9db57.origin, var_e6691189e2b9db57);
      }
    }

    var_e6691189e2b9db57.var_bfec04d50947b318 = [];
  }
}

function private function_227df69fdd0cfa94(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x18a>", @ "hash_9908fcb8b41e3af1");
}

function private function_f26e79c9cd1e8587() {
  return getdvarint(@ "hash_9908fcb8b41e3af1", 0) > 0;
}

# /