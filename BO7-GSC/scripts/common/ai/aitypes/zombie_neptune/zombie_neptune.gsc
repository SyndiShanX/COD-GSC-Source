/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_neptune\zombie_neptune.gsc
***********************************************************************/

#using scripts\common\ai\aitypes\zombie_neptune\zombie_neptune_melee.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\mp\overlord.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_68af0df7ea34684e;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_fd54ba823d404ad;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\common\ai;
#using scripts\common\ai\aitypes\zombie_neptune\zombie_neptune_metabones;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\math;
#using scripts\common\shellshock_utility;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_neptune;

function function_2f461442ab5ed82a(var_8ebabdbe6230b14a) {
  self.var_359628f853423187 = var_8ebabdbe6230b14a;
}

function precache(classname, aitypescriptbundle) {
  var_35236e4fb58eb2e6 = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(var_35236e4fb58eb2e6) {
    utility::add_fx("ground_slam_ground_impact_vfx", var_35236e4fb58eb2e6.var_b34ca80287f28b13);
    utility::add_fx("ground_slam_concussive_wave_vfx", var_35236e4fb58eb2e6.var_cccced5706d662e7);
    utility::add_fx("ground_slam_impact_screen_vfx", var_35236e4fb58eb2e6.var_b683f3c2291a38f6);
  }
}

function private function_47ab8eee43cf9fca(params) {
  template = callback::get_template(self.animsetname);
  template callback::add(#"on_ai_killed", &function_13263ee1611d9147);
  template callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  template callback::add(#"hash_696b6f168d1d9c5c", &function_661647e972f0e686);
  namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1(&function_aa647407d5c4af0);
  namespace_67f369acff100b69::function_a38858e4f5328064();
  template callback::add(#"on_ai_damaged", &function_ce93de696bf1f34);
  utility::registersharedfunc(#"zombie_neptune", #"hash_eb8d89c8bd2c4362", &hibernation_start);
  utility::registersharedfunc(#"zombie_neptune", #"hash_cf482ff582551787", &function_fe583a3009a67df7);
  utility::registersharedfunc(#"zombie_neptune", #"hash_de07abc80a636fba", &function_2bb6d4b0c3fecc1a);
  utility::registersharedfunc(#"zombie_neptune", #"hash_5bde7c89509f5672", &function_889e134f2eb666f2);
}

function private function_13263ee1611d9147(params) {
  foreach(player in level.players) {
    if(isDefined(player)) {
      player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
    }
  }

  zombie_neptune_metabones::function_4b681aa0314b80e3();
  level utility::flag_set("boss_killed");
}

function function_3aab6cb71f474cb3(target) {
  return isalive(target) && !target.inlaststand && !target.ignoreme;
}

function function_2b29c3dcc52e96d8(taskid) {
  profilestart();
  assert(isDefined(self.zombieaisetting));
  callback::add("on_first_ai_init", &function_47ab8eee43cf9fca);
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  self.var_33d9fb83f023e633 = 1;
  self.var_cdf48282bb6d1237 = 100;
  self.allowstrafe = 0;
  self.var_c1a14ef3b76e22c5 = 1;
  self.var_13518fb33ec73cc = 30;
  self.var_317816f65dd8fd6c = 2;
  self.noragdoll = 1;
  self.script_noragdoll = 1;
  self.var_190f8e8daa83f8c = 1;
  self.var_7ee152b43c7188e1 = 1;
  self.nocorpse = undefined;
  self.allowfriendlyfire = 1;
  self pushplayer(1);
  self disableaimassist();
  thread function_a071100741971776();
  thread function_ded0c4bedb01f639();
  thread function_1f626596bfbcff38();
  function_6434c31e94f95648();
  thread function_4a475f19d779822a();
  namespace_67f369acff100b69::function_b3d022d1254d2fda();
  zombie_neptune_metabones::function_560e7a5677995fc2();
  profilestop();
  return anim.success;
}

function private function_a071100741971776() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();

  if(self.var_72a847bc385703e0) {
    return;
  }

  utility::function_32b24db3127bff40("base", "base_phase1");

  if(!self.var_aed908ffd655a777) {
    utility::function_32b24db3127bff40("boss_icon", "phase1");
  }

  utility::function_32b24db3127bff40("eye", "on_1");
  utility::function_32b24db3127bff40("movement", "on_1");
  utility::function_32b24db3127bff40("spawn", "on");
  thread function_81de786f9b4262c9();
}

function private function_81de786f9b4262c9() {
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    utility::waittill_any_in_array(["spawn_end", "neptune_hibernation_end"]);
    function_fb9c019daa354105("Common");

    if(self.var_c1a14ef3b76e22c5 >= 3) {
      return;
    }
  }
}

function private function_6434c31e94f95648() {
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_157122fd854d543d = [];
  self.var_157122fd854d543d["Common"] = function_45299cf5b695870a(settings.commoncooldown, undefined);
  self.var_157122fd854d543d["SpeedBoost"] = function_45299cf5b695870a(settings.speedboostcooldown, settings.speedboostduration);
  self.var_157122fd854d543d["GroundSlam"] = function_45299cf5b695870a(settings.var_c244b0bc3f1e4031, undefined);
  self.var_157122fd854d543d["GroundSlamMulti"] = function_45299cf5b695870a(settings.var_9cc82db0f518d78, undefined);
  self.var_157122fd854d543d["ThrowRocks"] = function_45299cf5b695870a(settings.var_deb702555f053bf5, undefined);
  self.var_157122fd854d543d["CheckForLargeRockAoe"] = function_45299cf5b695870a(settings.var_deb702555f053bf5 * 0.5, undefined);
}

function private function_4a475f19d779822a() {
  self.var_5fc3bc6bee1037a2 = 1;

  if(isDefined(level.var_1e1564f4cf6aa674) || getdvarint(@ "hash_b397850099975023", 0)) {
    switch (level.players.size) {
      case 1:
      case 2:
        var_3c6bbda7968697b = 0.35;
        break;
      default:
        var_3c6bbda7968697b = 0.25;
        break;
    }

    ai::function_38dbe69f03da5207(int(self.maxhealth * var_3c6bbda7968697b));
    self.var_9dd11279d5e371c7 *= var_3c6bbda7968697b;
    self.health = self.maxhealth;
    self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3f3464bd27e1fca5 *= getdvarfloat(@ "hash_26ad59e009f7cbfc", 1);
    self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_fd30fc2c42eaf0d2 *= getdvarfloat(@ "hash_543f72aff2340885", 1);
    self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3f736ab24483c153 *= getdvarfloat(@ "hash_d3bb24c3f10fbbae", 1);
    self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b954b4bb5b2ca820 *= getdvarfloat(@ "hash_ceda89f54295e7dc", 0.85);
    self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f5dff19e7e31971d *= getdvarfloat(@ "hash_366cf5faba94203b", 0.85);
    self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6b74d55315902350 *= getdvarfloat(@ "hash_f1b2179c07b70033", 0.85);
    self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5195a386770990a2 *= getdvarfloat(@ "hash_8ad65c10188ab975", 0.85);
    self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7dd6e862fc7ed6b5 *= getdvarfloat(@ "hash_34c5d70d0529c340", 0.85);
    self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7fbeda66536f327b *= getdvarfloat(@ "hash_6def65e949accd96", 0.85);
    self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_83b0766f821a32a *= getdvarfloat(@ "hash_a160596e2999ef9", 0.85);
    self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ff8be28c4f205768 *= getdvarfloat(@ "hash_3e18f842d4e6f9ff", 0.85);
    self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a1a411b0c824e59c *= getdvarfloat(@ "hash_fa9575d488b3ea17", 0.6);
    return;
  }

  round_difficulty = zombie_utils::function_4bf8f8029470b1a();

  if(round_difficulty >= 100) {
    self.var_5dcdf9e6531ec8a8 = 0;
    self.var_c4e05d5d2ab0f78f = 2;
    self.var_5fc3bc6bee1037a2 = 1.25;
  }
}

function private function_45299cf5b695870a(var_5e0cc036603c881d, var_919dd0b20808d248) {
  behavior = spawnStruct();
  behavior.var_5e0cc036603c881d = var_5e0cc036603c881d;
  behavior.var_919dd0b20808d248 = var_919dd0b20808d248;
  behavior.var_5a4e1b29b5d9d41a = 0;
  return behavior;
}

function private function_f6c349069f5e79ab(behavior) {
  if(self.var_157122fd854d543d[behavior].var_5a4e1b29b5d9d41a == 0) {
    return false;
  }

  if(gettime() - self.var_157122fd854d543d[behavior].var_5a4e1b29b5d9d41a < self.var_157122fd854d543d[behavior].var_5e0cc036603c881d * 1000) {
    return true;
  }

  return false;
}

function private function_fb9c019daa354105(behavior) {
  self.var_157122fd854d543d[behavior].var_5a4e1b29b5d9d41a = gettime();
}

function private function_7967b606bd03ebf0(params) {
  if(isDefined(params.body)) {
    params.body endon(#"corpse_deleted");
    animid = asm::asm_getanim(self.asmname, "death");
    deathanim = asm::asm_getxanim("death", animid);
    var_8f64c3b5edbd3f09 = getanimlength(deathanim);
    params.body function_dd258a3da9a2b4a1(var_8f64c3b5edbd3f09);
    wait var_8f64c3b5edbd3f09;
    params.body delete();
  }
}

function private function_ded0c4bedb01f639() {
  self endon(#"death");

  while(true) {
    var_7d83f520111c08a5 = isDefined(self._blackboard) && self._blackboard.zombieattractoristarget;
    var_82c44be158826209 = 0;

    if(!var_7d83f520111c08a5 && function_3aab6cb71f474cb3(self.enemy)) {
      var_3ed8ec071289b253 = self seerecently(self.enemy, 5);
      var_bcd935941a082859 = distancesquared(self.origin, self.enemy.origin) <= 2560000;
      var_82c44be158826209 = var_3ed8ec071289b253 && var_bcd935941a082859;
    }

    self.allowstrafe = var_82c44be158826209;
    self.var_cdf48282bb6d1237 = self aigetdesiredspeed() * (var_82c44be158826209 ? 2 : 1);
    wait 0.2;
  }
}

function private function_ce93de696bf1f34(params) {
  if(!utility::ent_flag("neptune_phase_disable")) {
    if(!self.var_8f1c21afe4877bb5 && self.var_c1a14ef3b76e22c5 < 3) {
      if(self.health < self.maxhealth - self.maxhealth / 3 * self.var_c1a14ef3b76e22c5) {
        self.var_8f1c21afe4877bb5 = 1;
        zombie_neptune_metabones::function_d286636322b37fb();
        asm::function_7256f5ba459c840b("special_pain_in");
        callback::callback(#"hash_b5e0b8a43edf3a0a");
        function_fb9c019daa354105("Common");
      }
    }
  }
}

function function_aa647407d5c4af0(params) {
  if(self.var_474e63113b850e5d) {
    var_47c35ddc0630df4 = self.maxhealth;
    var_e9fa6be18387434c = self.health;
  } else {
    var_47c35ddc0630df4 = self.maxhealth / 3;
    var_e9fa6be18387434c = self.health - var_47c35ddc0630df4 * (3 - self.var_c1a14ef3b76e22c5);
  }

  if(var_e9fa6be18387434c <= 0) {
    var_e9fa6be18387434c = 0;
  }

  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_d4d30f8437fafce1(var_e9fa6be18387434c, var_47c35ddc0630df4);
    player namespace_83b3fe93c7a4b9b4::function_db02000f515bd5c6(var_e9fa6be18387434c);
  }
}

function function_4368182cb92e1c8e(taskid, params) {
  if(isDefined(self.enemy) || isDefined(self.var_5c63f9b326faec9a)) {
    disttotargetsq = distancesquared(self.enemy.origin, self.origin);
    var_27de85286c20711b = namespace_45591fb25244d549::function_829e4133fa8fe7cd(self.var_5c63f9b326faec9a ?? self.enemy);

    if(var_27de85286c20711b && disttotargetsq <= squared(self.var_94e31772fab0c17b)) {
      return anim.success;
    } else if(!var_27de85286c20711b && disttotargetsq <= squared(self.var_abf0b408c96a796)) {
      return anim.success;
    }
  }

  return anim.failure;
}

function function_33bd46e1157defd8(taskid, params) {
  if(self function_88d2c65d5eed0e87() <= 0) {
    return anim.failure;
  }

  if(self.var_de0f7ff276508c57) {
    if(self._blackboard.zombieunreachableisattacking) {
      return anim.running;
    } else {
      function_fb9c019daa354105("Common");
      return anim.success;
    }
  }

  self.var_af954c6a58743ed = self.var_373e34e4a1fad173 ?? self.enemy;

  if(!function_3aab6cb71f474cb3(self.var_af954c6a58743ed)) {
    if(self.var_af954c6a58743ed == self.var_373e34e4a1fad173) {
      self.var_373e34e4a1fad173 = undefined;
    }

    return anim.failure;
  }

  if(!function_243f048b959c59f5(self.var_af954c6a58743ed)) {
    return anim.failure;
  }

  if(self.var_c1a14ef3b76e22c5 > 1) {
    var_9f98f9ebe2d06bf2 = 150;
    var_692061e5cc2c2314 = 70;
    var_ce54a50cafea24a5 = 200;
    var_75faae8630fd0687 = utility::drop_to_ground(self.origin + anglesToForward(self.angles) * var_692061e5cc2c2314, var_9f98f9ebe2d06bf2);

    if(abs(self.origin[2] - var_75faae8630fd0687[2]) > var_ce54a50cafea24a5) {
      return anim.failure;
    }
  }

  if(self.var_af954c6a58743ed == self.var_373e34e4a1fad173) {
    self notify(#"hash_83ee5e30f2584fb0");
    function_9ef4fec1ba8fd2f2();
    self.var_de0f7ff276508c57 = 1;
    return anim.running;
  }

  var_f4858b1e2608d933 = self.var_359628f853423187 ?? 2;
  var_5c3d84ae102f3d1b = 2;

  if(!isDefined(self.var_97e71e4e20536fd)) {
    self.var_97e71e4e20536fd = 0;
  }

  var_cfbc6efb306cf84a = namespace_b56942b1feb81bda::function_bd93562ccf39c7c8() && level.var_8171a2558d74c3e0.size > var_f4858b1e2608d933;

  if(!namespace_b56942b1feb81bda::function_bd93562ccf39c7c8() || var_cfbc6efb306cf84a || self.var_97e71e4e20536fd >= var_5c3d84ae102f3d1b) {
    if(function_f6c349069f5e79ab("Common")) {
      return anim.failure;
    }

    if(function_f6c349069f5e79ab("ThrowRocks")) {
      return anim.failure;
    }

    var_23b7c6513e4b95bc = 1;
  } else if(!var_cfbc6efb306cf84a && self.var_97e71e4e20536fd < var_5c3d84ae102f3d1b) {
    if(function_f6c349069f5e79ab("CheckForLargeRockAoe")) {
      return anim.failure;
    }

    self.var_97e71e4e20536fd++;
  }

  if(gettime() < self.var_fd6a8086655085f8) {
    return anim.failure;
  }

  var_b1c6801ab578e761 = 500;
  var_e0ddaaf6b1180c80 = 2;
  var_f141618f57c2f64 = self.var_abf0b408c96a796 * 1.5;

  if(distancesquared(self.origin, self.enemy.origin) < var_f141618f57c2f64 && self.var_13074e3f42234f07 <= var_e0ddaaf6b1180c80) {
    var_f94281509c5def5 = getdvarfloat(@ "hash_346bfd47215d456d", 250);
    var_c422220816ee0427 = isDefined(self.last_dmg_struct.timehit) && gettime() - self.last_dmg_struct.timehit < var_f94281509c5def5;

    if(var_c422220816ee0427) {
      self.var_13074e3f42234f07++;
      self.var_fd6a8086655085f8 = gettime() + getdvarfloat(@ "hash_acbbc7fe5eed359f", var_b1c6801ab578e761);
      return anim.failure;
    }
  }

  if(var_23b7c6513e4b95bc && self.var_97e71e4e20536fd >= var_5c3d84ae102f3d1b) {
    self.var_97e71e4e20536fd = 0;
  }

  function_fb9c019daa354105("ThrowRocks");
  self notify(#"hash_83ee5e30f2584fb0");
  function_9ef4fec1ba8fd2f2();
  self.var_de0f7ff276508c57 = 1;
  self.var_13074e3f42234f07 = 0;
  return anim.running;
}

function function_c4aff604d8aefb40(taskid, params) {
  if(self.var_af954c6a58743ed == self.var_373e34e4a1fad173) {
    self.var_373e34e4a1fad173 = undefined;
    self function_786bb6aa1b76c7ee("neptune_throw_faraway_enemy", 0);
  }

  self.var_af954c6a58743ed = undefined;
  function_1a965ed462607a1a();
  self.var_de0f7ff276508c57 = undefined;
}

function private function_243f048b959c59f5(target) {
  var_b3b6fd15e8ca737f = 30;
  var_257455908776e428 = 55;
  var_4a9c5bc83a480351 = 70;
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  switch (self.var_c1a14ef3b76e22c5) {
    case 1:
      var_1f211e61df818fdc = (0, 0, 150) + anglestoright(vectortoangles(target.origin - self.origin)) * 90;
      self.grenadeweapon = settings.var_5752d6ade6f9d0dc;
      var_5fe784492bbc09fe = var_b3b6fd15e8ca737f;
      break;
    case 2:
      var_1f211e61df818fdc = (0, 0, 300) + anglesToForward(vectortoangles(target.origin - self.origin)) * 50;
      self.grenadeweapon = settings.var_9954d6711e13b266;
      var_5fe784492bbc09fe = var_257455908776e428;
      break;
    case 3:
      var_1f211e61df818fdc = (0, 0, 320) + anglesToForward(vectortoangles(target.origin - self.origin)) * 50;
      self.grenadeweapon = settings.var_8521787d422f164;
      var_5fe784492bbc09fe = var_4a9c5bc83a480351;
      break;
  }

  var_2f09e7e98e793d30 = self.origin + var_1f211e61df818fdc;
  trace_result = trace::capsule_get_closest_point(var_2f09e7e98e793d30, var_5fe784492bbc09fe, var_5fe784492bbc09fe * 2, undefined, 0, [self], trace::create_solid_ai_contents());

  if(trace_result["hittype"] == "hittype_world") {
    return false;
  }

  gravity = self function_88d2c65d5eed0e87() * self.grenadeweapon.var_4b34df4cbe697f89;
  var_267d01d2be2d145 = namespace_b56942b1feb81bda::function_324e79d3fbab72f7(var_2f09e7e98e793d30, target.origin, gravity);
  var_11b18f1ac6dc624b = var_267d01d2be2d145[2];
  deltaz = squared(var_11b18f1ac6dc624b) / 2 * gravity;
  var_cdbee3e0b3f58c66 = var_2f09e7e98e793d30[2] + deltaz;
  var_2628fd2aed22397b = (target.origin - var_2f09e7e98e793d30) * 0.5;
  var_2628fd2aed22397b = var_2f09e7e98e793d30 + var_2628fd2aed22397b;
  var_2628fd2aed22397b = (var_2628fd2aed22397b[0], var_2628fd2aed22397b[1], var_cdbee3e0b3f58c66);

  if(getdvarfloat(@ "hash_9436a16f50968ec2", 0)) {
    line(var_2f09e7e98e793d30 + (0, 0, 10), var_2628fd2aed22397b, (0, 1, 0), 1, 0, 5);
    line(var_2628fd2aed22397b, target.origin + (0, 0, 10), (0, 1, 0), 1, 0, 5);
  }

  contents = trace::create_solid_ai_contents(1);
  result = trace::ray_trace(var_2f09e7e98e793d30 + (0, 0, 10), var_2628fd2aed22397b, [self, target], contents);

  if(result["fraction"] != 1) {
    return false;
  }

  if(self.var_c1a14ef3b76e22c5 == 1) {
    var_1f211e61df818fdc = (0, 0, 150) + anglestoleft(vectortoangles(target.origin - self.origin)) * 90;
    var_2f09e7e98e793d30 = self.origin + var_1f211e61df818fdc;

    if(getdvarfloat(@ "hash_9436a16f50968ec2", 0)) {
      line(var_2f09e7e98e793d30 + (0, 0, 10), var_2628fd2aed22397b, (0, 1, 0), 1, 0, 5);
    }

    result = trace::ray_trace(var_2f09e7e98e793d30 + (0, 0, 10), var_2628fd2aed22397b, [self, target], contents);

    if(result["fraction"] != 1) {
      return false;
    }
  }

  result = trace::ray_trace(var_2628fd2aed22397b, target.origin + (0, 0, 10), [self, target], contents);

  if(result["fraction"] != 1) {
    return false;
  }

  return true;
}

function function_b270f98dff02a3f4(taskid, params) {
  if(self.var_c1a14ef3b76e22c5 < 3) {
    return anim.failure;
  }

  if(self.var_a2890766f17296c6) {
    if(self getaiblackboarddynamic("in_speed_boost")) {
      return anim.running;
    } else {
      function_fb9c019daa354105("Common");
      return anim.success;
    }
  }

  if(function_f6c349069f5e79ab("Common")) {
    return anim.failure;
  }

  if(function_f6c349069f5e79ab("SpeedBoost")) {
    return anim.failure;
  }

  function_fb9c019daa354105("SpeedBoost");
  thread function_c1efdbb7a69bda1b();
  function_9ef4fec1ba8fd2f2();
  self.var_a2890766f17296c6 = 1;
  self function_786bb6aa1b76c7ee("in_speed_boost", 1);
  return anim.running;
}

function function_198961852929a784(taskid, params) {
  function_1a965ed462607a1a();
  self.var_a2890766f17296c6 = undefined;
}

function function_c1efdbb7a69bda1b() {
  level endon(#"game_ended");
  self endon(#"death");
  asm::function_7256f5ba459c840b("speed_boost_in");
  self waittill(#"speed_boost_end");

  if(!self.var_d1956a34643e2530) {
    self.var_d1956a34643e2530 = asm::function_27be172b46a89235();
  }

  self aisetdesiredspeed(130);
  self setscriptablepartstate("speed_boost", "on");
  self setscriptablepartstate("eye", "off");

  while(true) {
    if(gettime() - self.var_157122fd854d543d["SpeedBoost"].var_5a4e1b29b5d9d41a > self.var_157122fd854d543d["SpeedBoost"].var_919dd0b20808d248 * 1000) {
      self aisetdesiredspeed(70);
      self setscriptablepartstate("speed_boost", "to_eye_on_3");
      self.var_d1956a34643e2530 = undefined;
      return;
    }

    wait 0.1;
  }
}

function private function_1ee22348ced85e75(var_561f324df7f0c53f) {
  up_vec = (0, 0, 1);
  var_2f966e0c4cb4d21f = var_561f324df7f0c53f + up_vec * 150;
  var_4e3bbb991557ad9c = var_561f324df7f0c53f + -1 * up_vec * 150;
  var_c563b215b9d1ddb7 = trace::ray_trace(var_2f966e0c4cb4d21f, var_4e3bbb991557ad9c, [self], trace::create_solid_ai_contents(1));

  if(var_c563b215b9d1ddb7["hittype"] != "hittype_none") {
    var_561f324df7f0c53f = var_c563b215b9d1ddb7["position"];
  }

  return var_561f324df7f0c53f;
}

function function_b081bbdc2fcf5d1c(taskid, params) {
  if(self.var_c1a14ef3b76e22c5 <= (self.var_5dcdf9e6531ec8a8 ?? 1)) {
    return anim.failure;
  }

  if(self.var_cd91cb0b16997148) {
    if(self getaiblackboarddynamic("in_ground_slam")) {
      return anim.running;
    } else {
      function_fb9c019daa354105("Common");
      return anim.success;
    }
  }

  if(function_f6c349069f5e79ab("Common")) {
    return anim.failure;
  }

  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_e712924c3e6e72d9 = max(300, settings.var_e363b985435a2de6 - 100);
  var_34255da0ea5cb866 = var_e712924c3e6e72d9 * var_e712924c3e6e72d9;

  if(!function_d04162e094e615ac(var_34255da0ea5cb866)) {
    return anim.failure;
  }

  [var_5e6c943059841870, pitch] = function_453044a736fb459a();

  if(!var_5e6c943059841870) {
    return anim.failure;
  }

  self function_a8fe8d86843b9cee(pitch);
  thread function_eb795cc900b505bd();
  function_9ef4fec1ba8fd2f2();
  self.var_cd91cb0b16997148 = 1;
  self function_786bb6aa1b76c7ee("in_ground_slam", 1);
  return anim.running;
}

function function_453044a736fb459a() {
  forward = anglesToForward(self.angles);
  offset = (0, 0, 50);
  dist = 80;
  var_368a210eeb0d1c6e = cos(50);
  var_5375d9fd9ef73a20 = 0;
  var_1e711f43faf99457 = 0;

  if(self.var_c1a14ef3b76e22c5 == 3) {
    offset = (0, 0, 70);
    dist = 140;
    var_5375d9fd9ef73a20 = 1;
  }

  if(getdvarint(@ "hash_a09a75a71f415bee", 0)) {
    var_41c5aafc1fd04439 = 1;
  }

  if(getdvarint(@ "hash_b183403076c40e9e", 0) > 0) {
    offset = (0, 0, getdvarint(@ "hash_b183403076c40e9e", 0));
  }

  if(getdvarint(@ "hash_38d17a976081dab3", 0) > 0) {
    dist = getdvarint(@ "hash_38d17a976081dab3", 0);
  }

  if(getdvarint(@ "hash_70201637afb38ee2", 0) > 0) {
    var_eaeb9bed06067b79 = getdvarint(@ "hash_70201637afb38ee2", 0);
    var_368a210eeb0d1c6e = cos(var_eaeb9bed06067b79);
  }

  start = self.origin + offset;
  end = start + forward * dist;
  trace_result = trace::ray_trace(start, end, self, trace::create_solid_ai_contents(1));
  trace_passed = trace_result["fraction"] > 0.95;

  if(!trace_passed) {
    up_vector = (0, 0, 1);
    var_6f3f386a3d775f35 = trace_result["normal"];

    if(vectordot(var_6f3f386a3d775f35, up_vector) < var_368a210eeb0d1c6e) {
      if(var_41c5aafc1fd04439) {
        debug::line(start, end, (1, 0, 0), 5);
      }

      return [0, 0];
    }

    dist = trace_result["fraction"] * dist;
  }

  if(var_41c5aafc1fd04439) {
    debug::line(start, start + forward * dist, (0, 1, 0), 5);
  }

  var_485d386ca6e637b9 = 50;

  if(getdvarint(@ "hash_3f27ab58bd0c4ae8", 0) > 0) {
    var_485d386ca6e637b9 = getdvarint(@ "hash_3f27ab58bd0c4ae8", 0);
  }

  right = anglestoright(self.angles);
  var_2a40e0063f47037 = start + right * var_485d386ca6e637b9;
  end_right = var_2a40e0063f47037 + forward * dist;
  trace_passed = trace::ray_trace_passed(var_2a40e0063f47037, end_right, self, trace::create_solid_ai_contents(1));

  if(var_41c5aafc1fd04439) {
    debug::line(var_2a40e0063f47037, end_right, trace_passed ? (0, 1, 0) : (1, 0, 0), 5);
  }

  if(!trace_passed) {
    if(!var_5375d9fd9ef73a20) {
      return [0, 0];
    } else {
      var_1e711f43faf99457 |= 2;
    }
  }

  var_4f853fcbcf44e4ca = start - right * var_485d386ca6e637b9;
  var_49ee481c7e0e1aa1 = var_4f853fcbcf44e4ca + forward * dist;
  trace_passed = trace::ray_trace_passed(var_4f853fcbcf44e4ca, var_49ee481c7e0e1aa1, self, trace::create_solid_ai_contents(1));

  if(var_41c5aafc1fd04439) {
    debug::line(var_4f853fcbcf44e4ca, var_49ee481c7e0e1aa1, trace_passed ? (0, 1, 0) : (1, 0, 0), 5);
  }

  if(!trace_passed) {
    if(!var_5375d9fd9ef73a20) {
      return [0, 0];
    } else {
      var_1e711f43faf99457 |= 1;
    }
  }

  if(var_5375d9fd9ef73a20) {
    if(var_1e711f43faf99457 & 2 && var_1e711f43faf99457 & 1) {
      return [0, 0];
    }

    self function_786bb6aa1b76c7ee("ground_slam_dir", var_1e711f43faf99457);
  } else {
    self function_786bb6aa1b76c7ee("ground_slam_dir", 0);
  }

  var_f0683561707017d6 = 100;
  var_39466e549b32d294 = 200;
  var_bfd5f8bac6416bff = utility::drop_to_ground(self.origin + var_f0683561707017d6 * 0.5 * forward, var_39466e549b32d294, var_39466e549b32d294 * -1);
  var_bfd5f9bac6416e32 = utility::drop_to_ground(self.origin + var_f0683561707017d6 * forward, var_39466e549b32d294, var_39466e549b32d294 * -1);

  if(var_41c5aafc1fd04439) {
    debug::sphere(var_bfd5f8bac6416bff, 5, (0, 0, 1), 5);
    debug::sphere(var_bfd5f9bac6416e32, 5, (0, 0, 1), 5);
  }

  var_c13caadab138ea87 = angleclamp180(vectortopitch(var_bfd5f8bac6416bff - self.origin) * -1);
  var_c13cabdab138ecba = angleclamp180(vectortopitch(var_bfd5f9bac6416e32 - self.origin) * -1);

  if(self.var_c1a14ef3b76e22c5 == 3 && abs(var_c13caadab138ea87) < 5 && var_c13cabdab138ecba < -40) {
    return [0, 0];
  }

  if(var_c13caadab138ea87 > 0 && var_c13cabdab138ecba > 0) {
    pitch = max(var_c13caadab138ea87, var_c13cabdab138ecba);
  } else if(var_c13caadab138ea87 < 0 && var_c13cabdab138ecba < 0) {
    pitch = max(var_c13caadab138ea87, var_c13cabdab138ecba);
  } else {
    pitch = (var_c13caadab138ea87 + var_c13cabdab138ecba) * 0.5;
  }

  if(pitch > 45 || pitch < -50) {
    return [0, 0];
  }

  if(pitch > 15) {
    pitch += 10;
  } else if(pitch < -15) {
    pitch += 10;
  } else if(pitch < -10) {
    pitch += 5;
  }

  return [1, pitch];
}

function function_6da430daaaa506ec(taskid, params) {
  function_1a965ed462607a1a();
  self.var_cd91cb0b16997148 = undefined;
}

function private function_1f626596bfbcff38() {
  self endon(#"death");
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_4b0e4d3472495c2d = utility::function_4b74c15943231980(settings.var_7d40999167602189);

  while(true) {
    self waittill(#"ground_slam_end");

    foreach(player in level.players) {
      if(isDefined(player.var_71ef7e54d65ba63d) && gettime() - player.var_71ef7e54d65ba63d >= var_4b0e4d3472495c2d) {
        player.var_432977c006af3db0 = undefined;
        player.var_71ef7e54d65ba63d = undefined;
      }
    }
  }
}

function private function_fa64735d901c5196(var_fc6b2434765dc064, var_b5edb9d32db1f2e0, range_squared) {
  if(function_f6c349069f5e79ab("GroundSlam")) {
    return false;
  }

  if(self.enemy.inlaststand) {
    return false;
  }

  var_db0b462881225cb9 = squared(40);

  if(distancesquared(self.origin, var_fc6b2434765dc064) <= range_squared && distancesquared(var_fc6b2434765dc064, var_b5edb9d32db1f2e0) <= var_db0b462881225cb9) {
    function_fb9c019daa354105("GroundSlam");
    return true;
  }

  return false;
}

function private function_7133bf710a8d829d(target_pos, var_6487262c9ce1036, range_squared) {
  if(function_f6c349069f5e79ab("GroundSlamMulti")) {
    return false;
  }

  if(level.players.size <= 1) {
    return false;
  }

  var_db0b462881225cb9 = squared(40);

  if(distancesquared(self.origin, target_pos) <= range_squared && distancesquared(target_pos, var_6487262c9ce1036) <= var_db0b462881225cb9) {
    return true;
  }

  return false;
}

function private function_6a795f1692113518(target, range_squared, var_9f371f9593e9074a) {
  var_6388f3755349f1d1 = 2.5;
  targetvelocity = target getvelocity();
  var_53a1f4017c65ddad = target.origin + targetvelocity * var_6388f3755349f1d1;
  nav_trace_results = navtrace(target.origin, var_53a1f4017c65ddad, undefined, 1);

  if(isDefined(nav_trace_results["position"]) && nav_trace_results["fraction"] < 1) {
    var_53a1f4017c65ddad = nav_trace_results["position"];
  }

  var_d03a8cf681fcaa04 = utility::drop_to_ground(var_53a1f4017c65ddad, 250);

  if(getdvarfloat(@ "hash_9436a16f50968ec2", 0)) {
    sphere(target.origin, 5, (1, 0, 0), 0, 100);
    sphere(var_53a1f4017c65ddad, 5, (0, 0, 1), 0, 100);
    sphere(var_d03a8cf681fcaa04, 5, (0, 1, 0), 0, 100);
  }

  if(var_9f371f9593e9074a && function_fa64735d901c5196(var_53a1f4017c65ddad, var_d03a8cf681fcaa04, range_squared)) {
    return true;
  } else if(!var_9f371f9593e9074a && function_7133bf710a8d829d(var_53a1f4017c65ddad, var_d03a8cf681fcaa04, range_squared)) {
    return true;
  }

  return false;
}

function private function_d04162e094e615ac(range_squared) {
  var_af944def739663bf = 3000;
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_fd59212f9b3274c1 = 0;
  var_546d1eee960cd044 = self function_f017e352a29a57a1(self.origin, var_af944def739663bf, 1);

  foreach(enemy in var_546d1eee960cd044) {
    if(!isalive(enemy) || enemy.inlaststand) {
      continue;
    }

    var_99eb17e8c554eb15 = enemy == self.enemy;

    if(function_6a795f1692113518(enemy, range_squared, var_99eb17e8c554eb15)) {
      function_fb9c019daa354105("GroundSlam");
      return true;
    }

    if(function_6a795f1692113518(enemy, range_squared, !var_99eb17e8c554eb15)) {
      var_fd59212f9b3274c1++;
    }
  }

  if(var_fd59212f9b3274c1 >= settings.var_7aa7add610a23a2f) {
    function_fb9c019daa354105("GroundSlamMulti");
    return true;
  }

  return false;
}

function function_eb795cc900b505bd() {
  self endon(#"death");
  self endon(#"ground_slam_end");
  var_76735964bdab362a = 150;
  asm::function_7256f5ba459c840b("ground_slam_in");
  thread function_534b542aa5ccf22f(self.angles[1]);

  if(randomint(100) < 20) {
    level thread overlord::playconversation("ruby_boss_neptune_ground_slam");
  }

  self waittill(#"ground_slam_impact", var_194dba78f999ce6b);
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  if(isDefined(var_194dba78f999ce6b) && self tagexists(var_194dba78f999ce6b)) {
    var_561f324df7f0c53f = self gettagorigin(var_194dba78f999ce6b);
  } else {
    var_561f324df7f0c53f = self.origin;
  }

  var_1ee22348ced85e75 = utility::drop_to_ground(var_561f324df7f0c53f, var_76735964bdab362a);

  if(getdvarfloat(@ "hash_43623b8eade85d39", 0)) {
    sphere(var_561f324df7f0c53f, 25, (0, 0, 1), 0, 100);
    sphere(var_1ee22348ced85e75, 30, (0, 1, 0), 0, 100);
  }

  function_e74f6966d8d02489(var_1ee22348ced85e75, settings.var_e363b985435a2de6, "MOD_EXPLOSIVE", settings.var_b954b4bb5b2ca820, settings.var_f5dff19e7e31971d, settings.var_c5f498ecc084c28a, settings.var_7e7f1f5e93670598, settings.var_fe8dd3226c3899f6, 1);
}

function private function_534b542aa5ccf22f(angle) {
  self endon(#"death");
  self endon(#"ground_slam_impact");
  self endon(#"ground_slam_end");

  while(self) {
    self orientmode("face angle", angle);
    waitframe();
  }
}

function private function_e74f6966d8d02489(var_1ee22348ced85e75, var_ba486dcfc71692bd, means_of_death, var_bab023799132ce46, var_14ac138b2d79fe35, var_6714975730fbee24, var_4fe76d6acabc802a, var_6d7a2c149c8dd676, var_a913d11c9e8d362a) {
  function_700a81dca0bd312f(var_1ee22348ced85e75, var_ba486dcfc71692bd, means_of_death, var_bab023799132ce46, var_14ac138b2d79fe35, var_6714975730fbee24, var_4fe76d6acabc802a, var_6d7a2c149c8dd676);

  if(var_a913d11c9e8d362a) {
    if(!isDefined(var_729454fe9e5036be)) {
      var_729454fe9e5036be = 2800;
    }

    if(!isDefined(var_1488d5b0b0d8e0ea)) {
      var_1488d5b0b0d8e0ea = 0.34;
    }

    if(!isDefined(var_b7b08bd246ebbb38)) {
      var_b7b08bd246ebbb38 = 1.25;
    }

    playrumbleonposition("zombie_neptune_ground_slam_rumble", var_1ee22348ced85e75);
    earthquakeadvanced(var_1488d5b0b0d8e0ea, var_1488d5b0b0d8e0ea / 2, var_1488d5b0b0d8e0ea / 4, var_b7b08bd246ebbb38, var_1ee22348ced85e75, var_729454fe9e5036be / 4, var_729454fe9e5036be / 2, var_729454fe9e5036be);
  }
}

function private function_700a81dca0bd312f(var_1ee22348ced85e75, var_ba486dcfc71692bd, means_of_death, var_bab023799132ce46, var_14ac138b2d79fe35, var_6714975730fbee24, var_4fe76d6acabc802a, var_6d7a2c149c8dd676) {
  assert(var_14ac138b2d79fe35 >= var_bab023799132ce46, "<dev string:x24>");
  var_77eff4b64bee0803 = 3000;
  var_db0b462881225cb9 = squared(40);
  center = level.var_4cf3138664b652b6.origin ?? self.origin;
  var_e38f7d73c0498cbe = getplayersandaiarrayinradius(center, var_77eff4b64bee0803);
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_264798a7a3b439c1 = var_ba486dcfc71692bd / 2;
  var_1f8dfb1d55dbfc24 = getdvarfloat(@ "hash_69e6e5c5651658f1", 1);

  if(var_e38f7d73c0498cbe.size > 0) {
    foreach(potential_target in var_e38f7d73c0498cbe) {
      if(potential_target == self || !isalive(potential_target)) {
        continue;
      }

      if(potential_target.subclass == "zombie_galileo" || potential_target.subclass == "zombie_galileo_drone") {
        continue;
      }

      target_is_player = isPlayer(potential_target);
      var_673d0cac66f6df35 = distance2d(var_1ee22348ced85e75, potential_target.origin);

      if(var_673d0cac66f6df35 <= var_ba486dcfc71692bd) {
        var_88af99d81742be03 = math::lerp_fraction(0, var_ba486dcfc71692bd, var_673d0cac66f6df35);

        if(!target_is_player && var_673d0cac66f6df35 < var_264798a7a3b439c1) {
          var_d8c6d3d8a5d26dfc = namespace_b56942b1feb81bda::function_e7b2933ee390e524(var_88af99d81742be03, potential_target.aicategory, potential_target.maxhealth);

          if(var_d8c6d3d8a5d26dfc > potential_target.health) {
            dir = vectorNormalize(potential_target.origin - var_1ee22348ced85e75 + (0, 0, 10));
            power = math::lerp(settings.var_471fc8650c796c00, settings.var_46fcde650c5354aa, var_88af99d81742be03);
            potential_target.ragdollimpactvector = dir * power * var_1f8dfb1d55dbfc24;
            potential_target.ragdollhitloc = "torso_upper";
          } else {
            potential_target zombie_knockdown::function_6fc167d4a3590991(var_1ee22348ced85e75);
          }

          potential_target dodamage(var_d8c6d3d8a5d26dfc, self.origin, undefined, undefined, means_of_death, undefined, "torso_upper");
          continue;
        }

        if(target_is_player && !potential_target.inlaststand) {
          var_9a7b1aa99fa43005 = utility::drop_to_ground(potential_target.origin, 100);
          var_992152e003af2d7d = distancesquared(var_9a7b1aa99fa43005, potential_target.origin) < var_db0b462881225cb9;

          if(var_992152e003af2d7d) {
            potential_target.var_71ef7e54d65ba63d = gettime();

            if(!isDefined(potential_target.var_432977c006af3db0)) {
              potential_target.var_432977c006af3db0 = -1;
            }

            potential_target.var_432977c006af3db0 = min(potential_target.var_432977c006af3db0 + 1, settings.var_14471300da685722 - 1);
            var_8c9b3345c7faf48d = int(math::lerp(var_bab023799132ce46, var_14ac138b2d79fe35, var_88af99d81742be03) * self.var_5fc3bc6bee1037a2);
            var_8c9b3345c7faf48d += int(var_8c9b3345c7faf48d * settings.var_495bdd69d38154d2 * potential_target.var_432977c006af3db0);
            var_92c3a231c0cf9658 = var_4fe76d6acabc802a + var_4fe76d6acabc802a * settings.var_55caff2c89d412ce * potential_target.var_432977c006af3db0;
            thread function_7954493cecf568c6(potential_target);
            potential_target dodamage(var_8c9b3345c7faf48d, self.origin, self, self, means_of_death, undefined, "torso_upper");
            potential_target thread function_fbd6b0025ef6ba8d(var_6714975730fbee24, var_92c3a231c0cf9658);
            potential_target thread function_b831ea031f82655b(var_92c3a231c0cf9658);
          }
        }
      }
    }
  }

  function_16446293c4fe6111(var_1ee22348ced85e75);
  self notify(#"hash_c01b3baee08c531c");
}

function private function_7954493cecf568c6(target) {
  if(target.concussionimmune || !target val::get("stunned")) {
    return 0;
  }

  level endon(#"game_ended");
  target endon(#"death_or_disconnect");
  var_48bfdc95313d4804 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ae483f7c94ada120;
  shockduration = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ec8b1a98f83a546;

  shockduration = getdvarfloat(@ "hash_86f20dab831db524", shockduration);

  target shellshock_utility::_shellshock(var_48bfdc95313d4804, #"stun", shockduration, 1, 500);
  target notify(#"concussed", self);
  target utility::setplayerstunned();
  wait shockduration;

  if(!target || !isDefined(target.isstunned)) {
    return;
  }

  target utility::setplayerunstunned();
}

function private function_b831ea031f82655b(var_4fe76d6acabc802a) {
  var_910d2e78549b037f = "ground_slam_impact_screen_vfx";
  var_c8c8646dd475f0d5 = utility::getfx(var_910d2e78549b037f);

  if(var_c8c8646dd475f0d5) {
    playfxontagforclients(var_c8c8646dd475f0d5, self, "j_head", self);
  }

  wait var_4fe76d6acabc802a;

  if(self) {
    stopfxontagforclients(var_c8c8646dd475f0d5, self, "j_head", self);
  }
}

function private function_16446293c4fe6111(impact_pos) {
  var_28b24badf0c3edab = "ground_slam_ground_impact_vfx";
  var_fb32d098e492c8f9 = "ground_slam_concussive_wave_vfx";
  var_c8c8646dd475f0d5 = utility::getfx(var_28b24badf0c3edab);
  forward_vec = anglesToForward(self.angles);
  var_72e199fbe872a35a = (0, 0, 1);

  if(var_c8c8646dd475f0d5) {
    playFX(var_c8c8646dd475f0d5, impact_pos, forward_vec, var_72e199fbe872a35a);
  }

  if(isDefined(level._effect[var_fb32d098e492c8f9])) {
    var_f6e5fff437ec8d7b = utility::getfx(var_fb32d098e492c8f9);

    if(var_f6e5fff437ec8d7b) {
      playFX(var_f6e5fff437ec8d7b, impact_pos, forward_vec, var_72e199fbe872a35a);
    }
  }
}

function private function_fbd6b0025ef6ba8d(var_8f69c955fdeea3da, var_6e8fd9afd952a448) {
  self endon(#"death");
  level endon(#"game_ended");
  self setmovespeedscale(var_8f69c955fdeea3da);
  wait var_6e8fd9afd952a448;

  if(isDefined(self)) {
    self setmovespeedscale(1);
  }
}

function private function_9ef4fec1ba8fd2f2() {
  self setbtgoalpos(0, self.origin);
  self function_786bb6aa1b76c7ee("neptune_disable_move", 1);
}

function private function_1a965ed462607a1a() {
  self function_786bb6aa1b76c7ee("neptune_disable_move", 0);
}

function function_a0705ba4e9fcb31f(taskid, params) {
  if(self getaiblackboarddynamic("neptune_disable_move")) {
    return anim.success;
  }

  if(getdvarfloat(@ "hash_3f0d3a2d3b10d7ef", 0) > 0) {
    return anim.success;
  }

  var_d4e520db9bfb3a9c = squared(150);
  var_31939aa673b45135 = 1000;
  var_803df3ec502db250 = 100;

  if(!isDefined(self.var_38da254f19742dcf)) {
    self.var_38da254f19742dcf = gettime() + var_31939aa673b45135;
  }

  if(!isDefined(self.var_23389561adb09b19)) {
    self.var_23389561adb09b19 = self.origin;
  }

  if(gettime() > self.var_38da254f19742dcf) {
    if(distancesquared(self.origin, self.var_23389561adb09b19) <= var_803df3ec502db250) {
      if(isDefined(self.spawnpos) && distancesquared(self.origin, self.spawnpos) > var_d4e520db9bfb3a9c) {
        zombie_utils::function_578a4940ca2d03d0(self.spawnpos);
        self.var_aedd65e692a5fce3 = self.spawnpos;
      }
    }

    self.var_38da254f19742dcf = gettime() + var_31939aa673b45135;
    self.var_23389561adb09b19 = self.origin;
    return anim.success;
  }

  if(self.var_a0abce1d579b794d && distancesquared(self.origin, self.var_aedd65e692a5fce3) > var_d4e520db9bfb3a9c) {
    return anim.running;
  } else {
    self.var_a0abce1d579b794d = 0;
  }

  self.var_aedd65e692a5fce3 = function_c6861d04ef1fe32c();

  if(!isDefined(self.var_aedd65e692a5fce3)) {
    if(isDefined(self.spawnpos) && distancesquared(self.origin, self.spawnpos) > var_d4e520db9bfb3a9c) {
      zombie_utils::function_578a4940ca2d03d0(self.spawnpos);
      self.var_aedd65e692a5fce3 = self.spawnpos;
    }

    return anim.success;
  }

  zombie_utils::function_578a4940ca2d03d0(self.var_aedd65e692a5fce3);
  self.var_7ffcd22c2a1e2c76 = 0;
  self.var_a0abce1d579b794d = 1;
  return anim.success;
}

function private function_c6861d04ef1fe32c() {
  goal_pos = self getgoalpos();
  var_9681e16ac5bcc83a = asm_bb::bb_movetyperequested("run") ? 300 : 600;
  var_9681e16ac5bcc83a = getdvarfloat(@ "hash_d2aa6bb905670722", var_9681e16ac5bcc83a);

  if(isDefined(goal_pos) && self pathdisttogoal() > var_9681e16ac5bcc83a && !self.var_7ffcd22c2a1e2c76) {
    return;
  }

  goal_pos = function_290f8c14dbc57398(self);

  if(goal_pos == self.origin) {
    self.var_f9a759bcc48cca8f = gettime();
  }

  return goal_pos;
}

function function_290f8c14dbc57398(var_776bac28c7410da, var_cfb5dc6e8df2500f = asm_bb::bb_movetyperequested("run") ? 600 : 800) {
  var_cfb5dc6e8df2500f = getdvarfloat(@ "hash_9fc4dd1925ddc9a7", var_cfb5dc6e8df2500f);
  var_e1fee39f7ac6f81e = getdvarfloat(@ "hash_9c193f874738202e", 5);
  var_567c8ebab6562c2e = getdvarfloat(@ "hash_5eacbd87d3262aa3", 1);
  var_e6ef1231966449aa = var_776bac28c7410da.origin;
  base_angles = var_776bac28c7410da.angles;
  forward_dir = anglesToForward(base_angles);

  for(b = 0; b < var_567c8ebab6562c2e; b++) {
    trace_results = [];

    for(i = 0; i < 8; i++) {
      if(i == 3 || i == 5) {
        trace_results[i] = [var_e6ef1231966449aa, -999999, -999999];
        continue;
      }

      test_yaw = base_angles[1] + i * 45;
      var_57a8878354a1a96b = (base_angles[0], test_yaw, base_angles[2]);
      var_b5c649f4f0fa3832 = anglesToForward(var_57a8878354a1a96b);
      check_end = var_e6ef1231966449aa + var_b5c649f4f0fa3832 * var_cfb5dc6e8df2500f;
      var_7e3983c4ec570831 = getclosestpointonnavmesh(check_end, var_776bac28c7410da, 1, 1, 0, 0);

      if(!isDefined(var_7e3983c4ec570831) || distance(var_7e3983c4ec570831, var_e6ef1231966449aa) < 200) {
        trace_results[i] = [var_e6ef1231966449aa, -999999, -999999];
        continue;
      }

      var_59485b1eda8dd255 = distance(var_e6ef1231966449aa, var_7e3983c4ec570831);
      var_f12a7573e8eeca95 = vectordot(forward_dir, var_b5c649f4f0fa3832);
      trace_results[i] = [var_7e3983c4ec570831, var_59485b1eda8dd255, var_f12a7573e8eeca95];
    }

    var_b269b615691928de = arraysort(trace_results, undefined, &function_17d0c9b38758e5a8);
    var_e5eeb207c5f676da = var_e6ef1231966449aa;
    var_6b604a7c81e08b1f = 0;
    var_e989e64ecb1c4f0f = min(var_e1fee39f7ac6f81e, var_b269b615691928de.size);

    while(!var_6b604a7c81e08b1f) {
      var_e3eab751eefd3bd0 = -999999;
      var_77802bd6c1c74983 = -1;

      for(m = 0; m < var_e989e64ecb1c4f0f; m++) {
        var_f12a7573e8eeca95 = var_b269b615691928de[m][2];

        if(var_f12a7573e8eeca95 > var_e3eab751eefd3bd0) {
          var_e3eab751eefd3bd0 = var_f12a7573e8eeca95;
          var_77802bd6c1c74983 = m;
        }
      }

      if(var_77802bd6c1c74983 <= -1) {
        break;
      }

      var_35b8f54c259f8b32 = var_b269b615691928de[var_77802bd6c1c74983][0];
      var_e5eeb207c5f676da = var_35b8f54c259f8b32;
      var_6b604a7c81e08b1f = 1;
    }

    if(!var_6b604a7c81e08b1f || var_e5eeb207c5f676da == var_e6ef1231966449aa) {
      break;
    }

    var_e6ef1231966449aa = var_e5eeb207c5f676da;
  }

  return var_e6ef1231966449aa;
}

function private function_17d0c9b38758e5a8(a, b) {
  return a[1] >= b[1];
}

function hibernation_start() {
  if(level.var_4cf3138664b652b6.angles[1]) {
    self orientmode("face angle", level.var_4cf3138664b652b6.angles[1]);
  }

  self setbtgoalstationary(0);
  zombie_neptune_metabones::function_2d3088008b607d2e();
  zombie_neptune_metabones::function_4f4390eb16a079e7();
  self.var_69bdeb508231beb4 = 1;
  asm::function_7256f5ba459c840b("hibernation_in");
}

function function_fe583a3009a67df7() {
  self clearbtgoal(0);
  asm::asm_fireevent(self.asmname, "end_neptune_hibernation");
  self.var_69bdeb508231beb4 = 0;
  zombie_neptune_metabones::function_df24f103eff2798b();
}

function private function_661647e972f0e686(params) {
  switch (self.var_c1a14ef3b76e22c5) {
    case 1:
      self setnavlayer("zombie_large");
      break;
    case 2:
      utility::function_32b24db3127bff40("base", "base_phase2");

      if(!self.var_aed908ffd655a777) {
        utility::function_32b24db3127bff40("boss_icon", "phase2");
      }

      self setnavlayer("zombie_large");
      break;
    case 3:
      utility::function_32b24db3127bff40("base", "base_phase3");

      if(!self.var_aed908ffd655a777) {
        utility::function_32b24db3127bff40("boss_icon", "phase3");
      }

      self setnavlayer("zombie_large_wide");
      break;
  }
}

function private function_2bb6d4b0c3fecc1a() {
  level endon(#"game_ended");
  self endon(#"death");
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_7aeec95d122be7c7 = self tagexists("j_spine4") ? self gettagorigin("j_spine4") : self.origin;
  var_dd98ae64d97ba471 = level.var_4cf3138664b652b6 ?? self;
  var_f1a1a4bc5b700b47 = var_7aeec95d122be7c7[2] - self.origin[2];
  target_pos = var_dd98ae64d97ba471.origin + (0, 0, var_f1a1a4bc5b700b47);
  self.var_2f050223e0caa40b = [];
  var_cfee9884df2c539d = randomintrange(settings.var_144b932d5b3dd885, settings.var_146e9d2d5b64363b + 1);

  for(i = 0; i < var_cfee9884df2c539d; i++) {
    trail = utility::spawn_model("sat_zombie_neptune_trail", var_7aeec95d122be7c7);
    self.var_2f050223e0caa40b[self.var_2f050223e0caa40b.size] = trail;
    trail utility::function_32b24db3127bff40("transition_trail", "on");
  }

  var_dd0f62546f87db3d = 300;

  foreach(trail in self.var_2f050223e0caa40b) {
    control_pos = (target_pos + trail.origin) / 2 + (randomintrange(var_dd0f62546f87db3d * -1, var_dd0f62546f87db3d), randomintrange(var_dd0f62546f87db3d * -1, var_dd0f62546f87db3d), randomintrange(int(var_dd0f62546f87db3d / 2), var_dd0f62546f87db3d * 2));
    trail thread utility::function_8001268940441423(trail.origin, target_pos, control_pos, settings.var_8a231135c1e3eac7, 0, 1, 1);
  }

  wait settings.var_8a231135c1e3eac7;

  foreach(trail in self.var_2f050223e0caa40b) {
    trail utility::function_32b24db3127bff40("transition_trail", "off");
    trail delete();
  }

  self notify(#"transition_trails_done");
}

function function_889e134f2eb666f2() {
  level endon(#"game_ended");
  self endon(#"death");
  self waittill(#"transition_explode");
  utility::function_32b24db3127bff40("transition_explode", "on_" + self.var_c1a14ef3b76e22c5);
}