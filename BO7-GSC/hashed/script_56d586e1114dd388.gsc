/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_56d586e1114dd388.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;

#namespace zombie_weyward_stinger;

function private function_498159e8be1ea685(params) {
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);

  function_d4e5be5048f0164b();
}

function function_3cf2f7937a6dab9b(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  callback::add("on_first_ai_init", &function_498159e8be1ea685);
  callback::add("on_zombie_ai_spawned", &function_a415b9401279a420);
  zombie_utils::function_dfae6a5bd222c586(&function_b614d278d9251e7e);
  self.nocorpse = undefined;
  self.noragdoll = 1;
  self.script_noragdoll = 1;
  self.allowstrafe = 0;
  self.var_13518fb33ec73cc = 30;
  self.prevent_knockdown = 1;
  self function_10006c8216ad87fd("focus_behaviors", "fsm", "no_focus");
  self enableavoidance(0, 0);
  self enabletraversals(0);
  self function_66dc8b6ae969f66d(1);
  function_86b3c02494b6af01(0, "stinger_spawn");
  function_86b3c02494b6af01(1, "stinger_spawn", 1.5);
  val::set("zombie_weyward_stinger_init", "high_net_lod", 1);
  self function_43a971093c992365(1);
  self function_7f8988ce63c1623d(0);
  utility::delaycallendon(3, "death", &function_7f8988ce63c1623d, 1);
  self.var_e1adedc4a4a5146d = function_aafd9c2a00b86dba(self, "custom_default_on");
  self.var_2d150737fde501b0 = 1;
  self.var_30b5e6fc9ca7628e = 0;
  self function_dc61b81ec6b63cc4(1);
  self.var_bfbdd882fff3fed0 = 1;
  function_ce5679ebd142f7dc();
  thread function_772be7adaff22671();
  return anim.success;
}

function private function_b614d278d9251e7e(params) {
  var_fa73e4e06a81b041 = 0.8;
  var_cee395575559ddb9 = 3;
  var_66f4771e76a64f91 = 0.6;
  var_c5e0225cba147a92 = 0.8;
  var_d572e4d281047f87 = getdvarfloat(@ "hash_94075972f5f6b3ee", 1);
  var_91cfcc98a64c39a2 = getdvarfloat(@ "hash_5916a23daf02ed15", 0.75);
  var_b631402aa8a16af1 = getdvarfloat(@ "hash_514c5538cf96596e", 1);
  var_f8365038e8bfe78a = getdvarfloat(@ "hash_49c50ed78513bafd", 1);
  var_a49aaaef48e2de2b = getdvarfloat(@ "hash_fdd46bdcb209dd33", 1.25);
  var_f0edd71928ca1b53 = getdvarfloat(@ "hash_a2a12c2ce2dc300f", 1.25);
  var_4a0cd941a5b615d1 = getdvarfloat(@ "hash_3dcc1421964e38a4", 1);
  var_23861e4bdfd87d52 = getdvarfloat(@ "hash_6eddb2db8816e90b", 1);
  var_5ed48d2a95f6cd41 = getdvarfloat(@ "hash_12e072680b6b0074", 1);
  var_a3793f5fff89354d = getdvarfloat(@ "hash_4e53cc711234ec60", 1);
  var_aae5e4d2b6570d56 = getdvarfloat(@ "hash_6993290bb10c3cdf", 1.5);
  var_3f56cee67435a21e = getdvarfloat(@ "hash_601ba2c837559fb7", 1);
  var_1b8b28636737013e = getdvarfloat(@ "hash_75796915dd64df2b", 1);
  var_b614da05a3be6674 = getdvarfloat(@ "hash_226d0d9e4a594b4f", 1);
  var_34c2c73f8deec447 = getdvarfloat(@ "hash_338a39113d1610cb", 1);
  var_3eb6b6a42968b839 = getdvarfloat(@ "hash_df79382d2e270573", 1);
  var_807588323e023bd7 = getdvarfloat(@ "hash_b7ed0a8b3485a063", 1);
  var_522a1d4abc62ce0f = getdvarfloat(@ "hash_6dfc008fda240afb", 1);
  var_eea9c218978c30f4 = getdvarfloat(@ "hash_31bb50d1e6f3fb4c", 1);
  var_b82b77be4fcfee13 = getdvarfloat(@ "hash_d15e83076b227cd3", 1);
  var_9e7bf7adf451bc2d = getdvarfloat(@ "hash_67a19d321dff5e97", 1);
  var_2557bd56e76450f8 = getdvarfloat(@ "hash_fd8135d9b3f62d2c", 1);
  var_68e86b21c8631912 = getdvarfloat(@ "hash_dcae17070b24f130", 1);
  var_29e58edec3b15252 = getdvarfloat(@ "hash_9a804e2f16c85710", 1);
  var_566f0c1cb686681a = getdvarfloat(@ "hash_4a9ca93cf9910814", 1);
  var_a431e097af9691a3 = getdvarfloat(@ "hash_af171e21cd117cdf", 1);
  var_c17444b1160dee5e = getdvarfloat(@ "hash_c583ed9da9bf39f4", 1);
  var_ca89c2ac79d513bd = getdvarfloat(@ "hash_c6cd3d2269d9d57", 1);
  var_83e7914eb22dcac7 = getdvarfloat(@ "hash_1b7fc80b5b715173", 1);
  var_2067935b2ea13ba = getdvarfloat(@ "hash_48f2d4bb3dcf11dc", 1);
  var_3b1f952caa88011e = getdvarfloat(@ "hash_44b9b6b44c842486", 1);
  var_49066afb05046adf = getdvarfloat(@ "hash_111cfc842b86367b", 1.15);
  damage = params.idamage;
  var_b7efce88c325c6ee = metabone::function_ae1fbe819833ff94(params.metabonename, "Types_Weakspot");
  var_a403464d6a6ce941 = metabone::function_ae1fbe819833ff94(params.metabonename, "Types_Armor");
  var_463a0a075d25ab80 = weapon::iswonderweapon(params.sweapon);

  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    paplevel = params.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.sweapon);

    if(paplevel >= var_cee395575559ddb9) {
      damage *= var_fa73e4e06a81b041;
    }

    if(paplevel >= 4) {
      damage *= var_66f4771e76a64f91;
    }
  }

  if(utility::issharedfuncdefined(#"zombie", #"getplayerweaponrarity") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    rarity = params.eattacker namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(params.sweapon);

    if(rarity == 5 && !var_463a0a075d25ab80) {
      damage *= var_c5e0225cba147a92;
    }
  }

  if(var_463a0a075d25ab80) {
    damage *= var_d572e4d281047f87;
    var_b2d0da2695d9094c = issubstr(params.sweapon.basename, "sat_ww_scarab");

    if(var_b2d0da2695d9094c) {
      damage *= var_91cfcc98a64c39a2;

      if(var_a403464d6a6ce941) {
        damage *= var_b631402aa8a16af1;
      } else if(var_b7efce88c325c6ee) {
        damage *= var_f8365038e8bfe78a;
      }
    }

    var_4e091729df7acf5d = issubstr(params.sweapon.basename, "raygun") && !issubstr(params.sweapon.basename, "raygunmark2");

    if(var_4e091729df7acf5d) {
      damage *= var_a49aaaef48e2de2b;
    }

    var_6afa0b0478dd143c = isDefined(params.sweapon.basename) && issubstr(params.sweapon.basename, "raygunmark2");

    if(var_6afa0b0478dd143c) {
      damage *= var_f0edd71928ca1b53;
    }
  }

  if(arraycontains(["mg"], params.sweapon.classname)) {
    damage *= var_a3793f5fff89354d;
  } else if(arraycontains(["rifle"], params.sweapon.classname)) {
    damage *= var_5ed48d2a95f6cd41;
    var_a0df86d8bc58209c = issubstr(params.sweapon.basename, "remote_robot_arm_gun");

    if(var_a0df86d8bc58209c) {
      damage *= var_29e58edec3b15252;
    }
  } else if(arraycontains(["sniper"], params.sweapon.classname)) {
    damage *= var_aae5e4d2b6570d56;
  } else if(arraycontains(["smg"], params.sweapon.classname)) {
    damage *= var_3f56cee67435a21e;
    var_a0793264c690be57 = issubstr(params.sweapon.attachments, "akimbo_sm");

    if(var_a0793264c690be57) {
      damage *= var_1b8b28636737013e;
    }
  } else if(arraycontains(["rocketlauncher"], params.sweapon.classname)) {
    damage *= var_4a0cd941a5b615d1;
    var_7a37c47ccd17a049 = issubstr(params.sweapon.basename, "ks_m202");

    if(var_7a37c47ccd17a049) {
      damage *= var_68e86b21c8631912;
    }

    ismanglercannon = issubstr(params.sweapon.basename, "mangler_cannon");

    if(ismanglercannon) {
      damage *= var_2557bd56e76450f8;
    }

    var_7fdedb034882a3ec = issubstr(params.sweapon.basename, "zm_dinj");

    if(var_7fdedb034882a3ec) {
      damage *= var_9e7bf7adf451bc2d;
    }
  } else if(arraycontains(["grenade"], params.sweapon.classname)) {
    damage *= var_2067935b2ea13ba;
  } else if(arraycontains(["turret"], params.sweapon.classname)) {
    damage *= var_b82b77be4fcfee13;
  } else if(arraycontains(["spread"], params.sweapon.classname)) {
    damage *= var_23861e4bdfd87d52;
  }

  if(params.smeansofdeath == "MOD_MELEE" || params.sweapon.ismelee) {
    damage *= getdvarfloat(@ "hash_bbb2abe1a3014b6d", var_b614da05a3be6674);
  }

  if(issubstr(params.sweapon.basename, "ks_smartgun")) {
    damage *= var_566f0c1cb686681a;
  }

  if(issubstr(params.sweapon.basename, "warmachine")) {
    damage *= var_807588323e023bd7;
  } else if(issubstr(params.sweapon.basename, "deathmachine")) {
    damage *= var_522a1d4abc62ce0f;
  } else if(issubstr(params.sweapon.basename, "handcannon")) {
    damage *= var_eea9c218978c30f4;
  }

  if(issubstr(params.sweapon.basename, "rcxd")) {
    damage *= var_34c2c73f8deec447;
  }

  if(issubstr(params.sweapon.basename, "remote_turret")) {
    damage *= var_3eb6b6a42968b839;
  }

  if(issubstr(params.sweapon.basename, "dark_flare")) {
    damage *= var_a431e097af9691a3;
  }

  if(issubstr(params.sweapon.basename, "energy_mine")) {
    damage *= var_c17444b1160dee5e;
  }

  if(issubstr(params.sweapon.basename, "tesla_storm")) {
    damage *= var_ca89c2ac79d513bd;
  }

  if(issubstr(params.sweapon.basename, "wiley_fox_zm")) {
    damage *= var_83e7914eb22dcac7;
  }

  if(issubstr(params.sweapon.basename, "blackhole_bomb")) {
    damage *= var_3b1f952caa88011e;
  }

  if(self.empowered && params.biscritical) {
    damage *= var_49066afb05046adf;
  }

  return int(damage);
}

function private function_a415b9401279a420(params) {
  self endon(#"death");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");
  ai::function_38dbe69f03da5207(int(self.maxhealth * level.var_4630353ece991c26.var_74e6b568b8bac135));
  self.health = self.maxhealth;
  function_207a49d4d497b14a();
}

function private function_207a49d4d497b14a() {
  var_717e7d7adcd301d0 = getdvarfloat(@ "hash_e452695bffc039d5", 200);

  if(var_717e7d7adcd301d0 <= 0) {
    return;
  }

  targets = getplayersandaiarrayinradius(self.origin, var_717e7d7adcd301d0);

  foreach(target in targets) {
    if(target == self || !isalive(target)) {
      continue;
    }

    if(isPlayer(target)) {
      if(target.team == self.team) {
        continue;
      }

      function_cc9f789658cc0d4d(target, self.origin, 1);
      continue;
    }

    if(isai(target) && target.team === self.team && target.aicategory === "normal") {
      target zombie_knockdown::function_6fc167d4a3590991(self.origin);
    }
  }
}

function function_b68de76bebee01f6() {
  animindex = asm::asm_lookupanimfromalias("death", "death");
  xanim = asm::asm_getxanim("death", animindex);
  animlength = getanimlength(xanim);
  return animlength;
}

function function_8c8c9dd855c9b17d() {
  animindex = asm::asm_lookupanimfromalias("retract_intro", "0");
  xanim = asm::asm_getxanim("retract_intro", animindex);
  animlength = getanimlength(xanim);
  return animlength;
}

function private function_7967b606bd03ebf0(params) {
  if(self.var_e1adedc4a4a5146d) {
    destroynavobstacle(self.var_e1adedc4a4a5146d);
  }

  var_82a2c08adb268702 = 0.5;

  if(isDefined(params.body)) {
    params.body utility::function_7c10ea82c1e305b8("death", "on");
    params.body setcorpseforceremovetimer(var_82a2c08adb268702);
    wait var_82a2c08adb268702;

    if(isDefined(params.body)) {
      params.body delete();
    }
  }
}

function private function_ce5679ebd142f7dc() {
  self.var_c3c906c6957218ef = 0;
  self.var_1ca24f7b7ffaf88f = 0;
  thread function_1b3cd5747492d586();
}

function private function_1b3cd5747492d586() {
  self endon(#"death");
  waitframe();

  while(true) {
    if(asm_bb::bb_isanimScripted() || utility::ent_flag("in_retract")) {
      waitframe();
      continue;
    }

    if(self getaiblackboarddynamic("in_wipe_attack_charge") > 0) {
      waitframe();
      continue;
    }

    if(gettime() < self.var_c3c906c6957218ef) {
      waitframe();
      continue;
    }

    var_2d99ff95c3de658d = getdvarfloat(@ "hash_f7374a826663813e", 320);

    if(!self.var_3a6d16d8f8d2db33) {
      var_77752db708129f6f = var_2d99ff95c3de658d * 2.5;
      var_a973697b8fe90e80 = getplayersinradius(self.origin, var_77752db708129f6f);
      var_95ea2e1b79f04ba4 = [];

      foreach(player in var_a973697b8fe90e80) {
        if(function_aa85f2a29a7f2e28(player)) {
          var_95ea2e1b79f04ba4[var_95ea2e1b79f04ba4.size] = player;
        }
      }

      var_49605f8a1c83819f = utility::get_array_of_closest(self.origin, var_95ea2e1b79f04ba4)[0];

      if(isDefined(var_49605f8a1c83819f)) {
        function_2e7b6991afc0f89(var_49605f8a1c83819f);
      }
    }

    target = function_bb8747343be689b8(var_2d99ff95c3de658d);

    if(!isDefined(target)) {
      waitframe();
      continue;
    }

    function_2e7b6991afc0f89(target);
    target_yaw = vectortoangles(target.origin - self.origin)[1];
    yaw_diff = abs(angleclamp180(target_yaw - self.angles[1]));

    if(yaw_diff > 90) {
      waitframe();
      continue;
    }

    thread function_d848296f923141f5(target);
    waitframe();
  }
}

function private function_aa85f2a29a7f2e28(player) {
  return isalive(player) && !player.inlaststand && !player.ignoreme && !player.notarget && !player.var_1136ead1ffb2b240 && player getthreatbiasgroup() != "ignored_by_zombies" && player.sessionstate == "playing" && player.sessionstate != "spectator";
}

function private function_d848296f923141f5(target) {
  self endon(#"death");

  if(!isalive(target)) {
    return;
  }

  self.var_3a6d16d8f8d2db33 = 1;
  asm::function_7256f5ba459c840b("slam");
  thread function_3772f20f9e5c0679();
  thread function_3f79e45e9af9653d(target);
  cooldown_s = getdvarfloat(@ "hash_58cde7d06fb63a66", 5);
  self.var_c3c906c6957218ef = gettime() + cooldown_s * 1000;
  self.var_3a6d16d8f8d2db33 = undefined;
}

function private function_3f79e45e9af9653d(target) {
  self endon(#"death");
  self endon(#"hash_13c425d7c11e5f01");
  self endon(#"hash_d5e4796ec1057329");

  while(isalive(target)) {
    if(!function_aa85f2a29a7f2e28(target)) {
      return;
    }

    function_2e7b6991afc0f89(target);
    waitframe();
  }
}

function private function_bb8747343be689b8(range) {
  if(!isalive(self.enemy)) {
    return;
  }

  predicted_pos = function_3c81a6f0731c35a4(self.enemy);
  in_range = distancesquared(self.origin, predicted_pos) <= squared(range);

  if(function_9565b678ad16444b()) {
    var_8bd8ba138091beff = in_range ? (1, 0, 0) : (0, 1, 0);
    sphere(self.origin, range, var_8bd8ba138091beff);
    line(self.enemy.origin, predicted_pos, (1, 1, 0));
    sphere(predicted_pos, 8, (1, 1, 0));
    print3d(predicted_pos + (0, 0, 20), "<dev string:x24>" + int(distance(self.origin, predicted_pos)) + "<dev string:x2e>" + int(range), var_8bd8ba138091beff);
  }

  if(!in_range) {
    return;
  }

  return self.enemy;
}

function private function_2e7b6991afc0f89(target) {
  if(!isalive(target)) {
    decel = getdvarfloat(@ "hash_6eb3aa188c1db6e8", 3000) * level.framedurationseconds;

    if(abs(self.var_1ca24f7b7ffaf88f) <= decel) {
      self.var_1ca24f7b7ffaf88f = 0;
    } else if(self.var_1ca24f7b7ffaf88f > 0) {
      self.var_1ca24f7b7ffaf88f -= decel;
    } else {
      self.var_1ca24f7b7ffaf88f += decel;
    }

    self.angles = (self.angles[0], self.angles[1] + self.var_1ca24f7b7ffaf88f * level.framedurationseconds, self.angles[2]);
    return;
  }

  var_ea40e0af76de736d = vectornormalize2(target.origin - self.origin);
  target_yaw = vectortoangles(var_ea40e0af76de736d)[1];
  yaw_diff = angleclamp180(target_yaw - self.angles[1]);
  accel = getdvarfloat(@ "hash_eab3b23f1608f7dd", 3000) * level.framedurationseconds;
  decel = getdvarfloat(@ "hash_6eb3aa188c1db6e8", 3000) * level.framedurationseconds;
  max_speed = getdvarfloat(@ "hash_cf17a05be0fe07d7", 8000);
  var_dadef40e0fb16632 = self.var_1ca24f7b7ffaf88f * self.var_1ca24f7b7ffaf88f / 2 * getdvarfloat(@ "hash_6eb3aa188c1db6e8", 3000);
  var_7a8ec623a5d6c6b5 = abs(yaw_diff) <= var_dadef40e0fb16632 && self.var_1ca24f7b7ffaf88f * yaw_diff >= 0;

  if(var_7a8ec623a5d6c6b5) {
    if(abs(self.var_1ca24f7b7ffaf88f) <= decel) {
      self.var_1ca24f7b7ffaf88f = 0;
    } else if(self.var_1ca24f7b7ffaf88f > 0) {
      self.var_1ca24f7b7ffaf88f -= decel;
    } else {
      self.var_1ca24f7b7ffaf88f += decel;
    }
  } else if(yaw_diff > 0) {
    self.var_1ca24f7b7ffaf88f = min(self.var_1ca24f7b7ffaf88f + accel, max_speed);
  } else {
    self.var_1ca24f7b7ffaf88f = max(self.var_1ca24f7b7ffaf88f - accel, max_speed * -1);
  }

  new_yaw = self.angles[1] + self.var_1ca24f7b7ffaf88f * level.framedurationseconds;
  var_858a207e9e859736 = angleclamp180(target_yaw - new_yaw);

  if(var_858a207e9e859736 * yaw_diff < 0 && abs(yaw_diff) < abs(self.var_1ca24f7b7ffaf88f * level.framedurationseconds)) {
    new_yaw = target_yaw;
    self.var_1ca24f7b7ffaf88f = 0;
  }

  self.angles = (self.angles[0], new_yaw, self.angles[2]);
  self forceteleport(self.origin, self.angles);
}

function private function_3c81a6f0731c35a4(target) {
  var_6532959275db392a = getdvarfloat(@ "hash_2c9aa787c0e3fb28", 320) * 1.25;
  distance_to_target = distance(self.origin, target.origin);
  prediction_time = math::remap(distance_to_target, getdvarfloat(@ "hash_2c9aa787c0e3fb28", 320), var_6532959275db392a, getdvarfloat(@ "hash_ab9e4aa30af47a3f", 0.25), getdvarfloat(@ "hash_ab7b58a30ace5151", 1));
  var_df9adb69b75ff5f3 = target getvelocity();
  return target.origin + var_df9adb69b75ff5f3 * prediction_time;
}

function private function_3772f20f9e5c0679() {
  self endon(#"death");
  self waittill(#"hash_13c425d7c11e5f01");
  thread function_7b66dd66f7d362b0();
}

function private function_7b66dd66f7d362b0() {
  self endon(#"death");
  self endon(#"hash_adf061c41f1fd1e0");
  var_7f9e9ba73482b73c = [];
  damage_radius = getdvarfloat(@ "hash_9034e851d1ac47f5", 75);
  var_2d8ce00cc632fb07 = squared(damage_radius);
  var_a84ea51d48cc9d89 = getdvarfloat(@ "hash_3b9b25cf1b535ee2", 120);

  if(self.empowered) {
    var_a84ea51d48cc9d89 *= getdvarfloat(@ "hash_f55b35ca1d502308", 1.35);
  }

  var_9db663ab7fdf5548 = getdvarfloat(@ "hash_59559eeea71d01fb", 20);
  var_76eb532b6667b01e = getdvarfloat(@ "hash_a30ede6da98504e8", 0.75);

  while(true) {
    var_94e70c5a9d51d9ea = self gettagorigin("j_tail_11", 0, 0, 0);

    if(!isDefined(var_94e70c5a9d51d9ea)) {
      var_94e70c5a9d51d9ea = self.origin;
    }

    var_ad1f57ff99cac9d0 = self.origin[2] - var_9db663ab7fdf5548;
    var_e1fee19f7ac6f3b8 = max(var_94e70c5a9d51d9ea[2], self.origin[2]) + var_9db663ab7fdf5548;
    half_height = (var_e1fee19f7ac6f3b8 - var_ad1f57ff99cac9d0) * 0.5;
    var_495f952cb29d6809 = (var_94e70c5a9d51d9ea[0], var_94e70c5a9d51d9ea[1], var_ad1f57ff99cac9d0 + half_height);
    var_9cff2b44814a3249 = damage_radius + half_height;
    potential_targets = getplayersandaiarrayinradius(var_495f952cb29d6809, var_9cff2b44814a3249);

    foreach(target in potential_targets) {
      if(target == self) {
        continue;
      }

      if(distance2dsquared(target.origin, var_94e70c5a9d51d9ea) > var_2d8ce00cc632fb07) {
        continue;
      }

      if(target.origin[2] < var_ad1f57ff99cac9d0 || target.origin[2] > var_e1fee19f7ac6f3b8) {
        continue;
      }

      var_3d414b0d148d2b2b = isPlayer(target) && target.team != self.team;

      if(!target.var_1f6bb197e1cf23a0 || utility::time_has_passed(target.var_1f6bb197e1cf23a0, var_76eb532b6667b01e)) {
        target.var_1f6bb197e1cf23a0 = gettime();

        if(var_3d414b0d148d2b2b) {
          function_cc9f789658cc0d4d(target, self.origin);
        } else if(isai(target) &target.team === self.team && target.aicategory === "normal") {
          target zombie_knockdown::function_6fc167d4a3590991(self.origin);
        }
      }

      if(var_3d414b0d148d2b2b && !var_7f9e9ba73482b73c[target getentitynumber()]) {
        var_7f9e9ba73482b73c[target getentitynumber()] = 1;
        target dodamage(var_a84ea51d48cc9d89, var_94e70c5a9d51d9ea, self, self, "MOD_MELEE");
      }
    }

    if(function_9565b678ad16444b()) {
      ground_pos = (var_94e70c5a9d51d9ea[0], var_94e70c5a9d51d9ea[1], var_ad1f57ff99cac9d0);
      var_878aeb488a850ac8 = (var_94e70c5a9d51d9ea[0], var_94e70c5a9d51d9ea[1], var_e1fee19f7ac6f3b8);
      line(ground_pos, var_878aeb488a850ac8, (1, 0.5, 0));
      sphere(ground_pos, damage_radius, (1, 0.5, 0));
      sphere(var_878aeb488a850ac8, damage_radius, (1, 0.5, 0));
      print3d(var_94e70c5a9d51d9ea + (0, 0, 30), "<dev string:x32>", (1, 0.5, 0));
    }

    waitframe();
  }
}

function private function_cc9f789658cc0d4d(player, from_origin, var_2eb73c75c99bba5f) {
  if(player.inlaststand) {
    return;
  }

  if(var_2eb73c75c99bba5f) {
    var_8207c73267ff8baf = getdvarfloat(@ "hash_81f7d6d93671727e", 250);
  } else {
    var_8207c73267ff8baf = getdvarfloat(@ "hash_36171dae1ec136c2", 450);
  }

  var_c51215b779b5fe59 = vectornormalize2(player.origin - from_origin);
  var_5353cc84fc825d3 = anglestoright(vectortoangles(var_c51215b779b5fe59));
  var_f33f8b9259fbb7e9 = rotatepointaroundvector(var_5353cc84fc825d3, var_c51215b779b5fe59, getdvarfloat(@ "hash_f2a6ca8c23ae05c3", 30));
  player knockback(var_f33f8b9259fbb7e9, var_8207c73267ff8baf, 1);
}

function private function_772be7adaff22671() {
  self endon(#"death");
  childthread function_b70a11697639a541();

  while(true) {
    self waittill(#"hash_6bcd0cd607684237");
    utility::ent_flag_set("in_retract");

    if(self.var_e1adedc4a4a5146d) {
      destroynavobstacle(self.var_e1adedc4a4a5146d);
      self.var_e1adedc4a4a5146d = undefined;
    }

    if(self.var_99ecd27334f0c7c0.var_caa78a711562a0f1) {
      utility::function_7c10ea82c1e305b8("wipe_attack", "off");
    }

    childthread function_abd0e71da44ffc99();
    function_86b3c02494b6af01(0, "stinger_retract_healthbar");
    self waittill(#"hash_84a29acd648a7372");
    utility::ent_flag_clear("in_retract");
    function_207a49d4d497b14a();
    function_86b3c02494b6af01(1, "stinger_retract_healthbar");
    asm::function_d82cb83c9c260d49(1);
    self.var_2d150737fde501b0 = 1;
    self.var_30b5e6fc9ca7628e = 0;

    if(!self.var_e1adedc4a4a5146d) {
      self.var_e1adedc4a4a5146d = function_aafd9c2a00b86dba(self, "custom_default_on");
    }
  }
}

function private function_86b3c02494b6af01(enabled, str_id = "stinger", var_76c389cf7e30b489 = 0) {
  self notify(#"endon_stinger_toggle_health_and_icon");

  if(enabled) {
    utility::delaythreadendon(var_76c389cf7e30b489, ["endon_stinger_toggle_health_and_icon", "death"], &val::reset, str_id, "show_healthbar");
    utility::delaythreadendon(var_76c389cf7e30b489, ["endon_stinger_toggle_health_and_icon", "death"], &utility::function_7c10ea82c1e305b8, "objective", "on");
    return;
  }

  val::set(str_id, "show_healthbar", 0);
  utility::function_7c10ea82c1e305b8("objective", "off");
}

function private function_eaca57831d877042() {
  if(!isalive(self.var_99ecd27334f0c7c0)) {
    return 1;
  }

  var_3516259d8b318a4a = squared(getdvarfloat(@ "hash_b7e908a2b26bd5b", 200));
  var_68683cd0fec692e1 = squared(getdvarfloat(@ "hash_9716106dff59c352", 1000));
  var_4d37ca0a05ac327 = getdvarfloat(@ "hash_2a10a1ca64b26908", 1);
  var_4f66aa0a080e349 = getdvarfloat(@ "hash_2a3397ca64d89ac2", 3);
  dist_sq = clamp(distancesquared(self.origin, self.var_99ecd27334f0c7c0.origin), var_3516259d8b318a4a, var_68683cd0fec692e1);
  return math::remap(dist_sq, var_3516259d8b318a4a, var_68683cd0fec692e1, var_4f66aa0a080e349, var_4d37ca0a05ac327);
}

function function_3da53aa581367f79() {
  self.var_2d150737fde501b0 = function_eaca57831d877042();
  asm::function_d82cb83c9c260d49(self.var_2d150737fde501b0);
  self function_786bb6aa1b76c7ee("in_stinger_retract", 1);
}

function private function_abd0e71da44ffc99() {
  self waittill(#"hash_4c41e7dd3cd7b4ec");
  asm::function_d82cb83c9c260d49(1);
  self.var_2d150737fde501b0 = 1;
  val::set("stinger_retract", "hide", 1);
  self waittill(#"hash_6c75bedd4e631b61");
  val::reset_all("stinger_retract");
}

function private function_b70a11697639a541() {
  while(true) {
    wait 0.1;

    if(self getaiblackboarddynamic("in_wipe_attack_charge")) {
      waitframe();
      continue;
    }

    if(utility::ent_flag("in_retract")) {
      if(getdvarint(@ "hash_b9958e3d9eac7ddc", 0)) {
        continue;
      }

      if(!isalive(self.var_99ecd27334f0c7c0)) {
        self function_f2df0257c63f229("in_stinger_retract");
        continue;
      }

      var_8456b86683a3c12a = self.var_99ecd27334f0c7c0 utility::ent_flag("in_charge") || self.var_99ecd27334f0c7c0 utility::ent_flag("in_dash");

      if(self.var_30b5e6fc9ca7628e && var_8456b86683a3c12a && !function_7896a9bcae1d6a80()) {
        waitframe();
        continue;
      }

      self.var_30b5e6fc9ca7628e = 0;
      var_a7d5c6b941d26ec = getdvarfloat(@ "hash_9751b881666bc7e5", 500);

      if(self.var_99ecd27334f0c7c0 utility::ent_flag("in_charge")) {
        var_a7d5c6b941d26ec *= 2;
      }

      if(distance(self.origin, self.var_99ecd27334f0c7c0.origin) > var_a7d5c6b941d26ec) {
        self function_f2df0257c63f229("in_stinger_retract");
      }

      continue;
    }

    if(getdvarint(@ "hash_b9958e3d9eac7ddc", 0)) {
      function_3da53aa581367f79();
      continue;
    }

    if(self.var_99ecd27334f0c7c0.var_caa78a711562a0f1) {
      waitframe();
      continue;
    }

    var_8456b86683a3c12a = isalive(self.var_99ecd27334f0c7c0) && (self.var_99ecd27334f0c7c0 utility::ent_flag("in_charge") || self.var_99ecd27334f0c7c0 utility::ent_flag("in_dash"));

    if(var_8456b86683a3c12a) {
      waitframe();
      continue;
    }

    if(isalive(self.var_99ecd27334f0c7c0) && distance(self.origin, self.var_99ecd27334f0c7c0.origin) <= getdvarfloat(@ "hash_d2c6ae458b32e139", 500)) {
      function_3da53aa581367f79();
    }
  }
}

function private function_7896a9bcae1d6a80() {
  var_6d6874a616211111 = self.var_99ecd27334f0c7c0 getvelocity();
  var_93c7485a00cfef76 = self.origin - self.var_99ecd27334f0c7c0.origin;
  var_54c8b28c07e49694 = squared(getdvarfloat(@ "hash_4724801c89bafdbd", 50));

  if(lengthsquared(var_93c7485a00cfef76) < var_54c8b28c07e49694) {
    return false;
  }

  if(lengthsquared(var_6d6874a616211111) <= 0) {
    return false;
  }

  return vectordot(var_6d6874a616211111, var_93c7485a00cfef76) < 0;
}

function private function_d4e5be5048f0164b() {
  devgui::function_9082edeb5db93280("<dev string:x38>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x59>", "<dev string:x64>", &function_a7bce9f1730d375b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7f>", "<dev string:x8a>", &function_862113195b9b7aea);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xac>", "<dev string:xbb>", &function_c5ea0fe8978604c4);
  devgui::function_77df7fe7dd273e10();
}

function private function_a7bce9f1730d375b(params) {
  stinger = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xda>");

  if(isDefined(stinger)) {
    stinger.var_c3c906c6957218ef = 0;
    stinger function_2e7b6991afc0f89(level.players[0]);
    stinger asm::function_7256f5ba459c840b("<dev string:xf1>");
    stinger thread function_3772f20f9e5c0679();
  }
}

function private function_862113195b9b7aea(params) {
  devgui::function_3f8a26ec96988e80("<dev string:xf6>", @ "hash_59c2a4ccdbc797ba");
}

function private function_c5ea0fe8978604c4(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x111>", @ "hash_b9958e3d9eac7ddc");
}

function private function_9565b678ad16444b() {
  return getdvarint(@ "hash_59c2a4ccdbc797ba", 0) > 0;
}

# /