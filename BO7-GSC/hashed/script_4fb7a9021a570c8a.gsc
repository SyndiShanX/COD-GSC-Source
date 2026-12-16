/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4fb7a9021a570c8a.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_c88bf786cf91c1f0;

function function_78c0a88763d5eef() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_a38bc494a40d08f4);

  function_8b74e66a370845d5();
}

function function_3d9b11761474c0f7() {
  self.var_c3cf35bf363a00b = [];
  utility::ent_flag_set("look_for_burst_damage_target");
  thread function_5a5780e9883b44d1();
}

function function_380a323f0e968785() {
  return self.var_19df53b70a9bef0f ?? self.var_b14209598a0140ab.origin;
}

function function_1c1a1c058945c19() {
  return function_380a323f0e968785() - self.var_b14209598a0140ab.origin;
}

function function_63056c67b91ac873(var_802bbf7b3ed24454) {
  self.var_6380b39e8a224568 = var_802bbf7b3ed24454;
}

function function_bf6cf9f8510c6816(targetent) {
  self notify(#"hash_1c7497811225b60b");
  self.var_b14209598a0140ab = targetent;
  thread function_e5aa317c447d5c3f();
}

function function_add0a0a21a4ab5a2() {
  return self.var_b14209598a0140ab;
}

function function_cd0c3150f82d77eb(targetent) {
  utility::ent_flag_clear("look_for_burst_damage_target", 1);
  self.var_2e75165fcf2e4f84 = targetent;
  self notify(#"hash_305e489cb15eeb6");
  thread function_3b0a3ad5c9e80c99(targetent);
}

function function_4a4e274ca2ca4f97() {
  return self.var_2e75165fcf2e4f84;
}

function function_f84be701d1a07953() {
  if(self.var_2e75165fcf2e4f84) {
    return self.var_2e75165fcf2e4f84;
  }

  if(!self.var_c3cf35bf363a00b || self.var_c3cf35bf363a00b.size == 0) {
    return;
  }

  var_87eb6b8a41214e20 = getarraykey(self.var_c3cf35bf363a00b, 0);
  var_ddc982744cbf2870 = getentbynum(var_87eb6b8a41214e20);
  return var_ddc982744cbf2870;
}

function function_5604e602ee0499f(targetent, var_62648d68a3466dcb) {
  self.var_e216086757da7be6 = targetent;
  thread function_d187fdc893cfd475(targetent, var_62648d68a3466dcb);
}

function function_fcacd4ea338a0533() {
  return self.var_e216086757da7be6;
}

function function_1b8b00a924346b36() {
  self.var_c3cf35bf363a00b = undefined;
  utility::ent_flag_clear("look_for_burst_damage_target", 1);
  callback::get_template(self.animsetname) callback::remove("on_zombie_ai_damaged", &function_a38bc494a40d08f4);
}

function function_2477c9e1c078ed6b(player, startingpos) {
  result = trace::ray_trace(startingpos ?? self gettagorigin("tag_mouth_fx"), player getEye(), [self, player], trace::create_default_contents());
  return result["fraction"] == 1;
}

function function_a38bc494a40d08f4(params) {
  self endon(#"death");

  if(!utility::ent_flag_exist("look_for_burst_damage_target")) {
    return;
  }

  if(self._blackboard.var_606bf8ea1f70975d == 0) {
    return;
  }

  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb), "<dev string:x24>");
  var_5921ea6a7beaf7b9 = utility::function_4b74c15943231980(getdvarfloat(@ "hash_f20071b5c1034654", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7c49c1b8cacfbcf8));

  if(gettime() - params.timehit >= var_5921ea6a7beaf7b9) {
    return;
  }

  if(isDefined(params.eattacker)) {
    var_d70e9d6742fce163 = params.eattacker getentitynumber();

    if(!isPlayer(params.eattacker)) {
      if(isDefined(self.var_c3cf35bf363a00b[var_d70e9d6742fce163])) {
        self.var_c3cf35bf363a00b[var_d70e9d6742fce163] = undefined;
        self.var_c3cf35bf363a00b[var_d70e9d6742fce163] = undefined;
      }

      return;
    }

    var_c962ec5b95a1cf0 = getdvarint(@ "hash_710214172cd8c65d", 1);

    if(var_c962ec5b95a1cf0 && (params.eattacker.ignoreme && !params.eattacker.var_f468cf5c9e75db1 || params.eattacker.notarget || params.eattacker.var_1136ead1ffb2b240 || params.eattacker getthreatbiasgroup() == "ignored_by_zombies" || params.eattacker.inlaststand)) {
      if(isDefined(self.var_c3cf35bf363a00b[var_d70e9d6742fce163])) {
        self.var_c3cf35bf363a00b[var_d70e9d6742fce163] = undefined;
        self.var_c3cf35bf363a00b[var_d70e9d6742fce163] = undefined;
      }

      return;
    }

    if(!isDefined(self.var_c3cf35bf363a00b[var_d70e9d6742fce163])) {
      self.var_c3cf35bf363a00b[var_d70e9d6742fce163] = spawnStruct();
      self.var_c3cf35bf363a00b[var_d70e9d6742fce163].var_1e552358f8a271be = [];
    }

    var_3799c3813662860b = 0;
    var_86b494bfb6e92287 = [];

    foreach(var_e33d8e412e5df539 in self.var_c3cf35bf363a00b[var_d70e9d6742fce163].var_1e552358f8a271be) {
      if(params.timehit - var_e33d8e412e5df539.timehit <= var_5921ea6a7beaf7b9) {
        var_86b494bfb6e92287[var_86b494bfb6e92287.size] = var_e33d8e412e5df539;
        var_3799c3813662860b += var_e33d8e412e5df539.damage;
      }
    }

    var_3799c3813662860b += params.idamage;
    var_9a83a452be1e6e71 = var_3799c3813662860b / self.maxhealth;
    var_9a83a452be1e6e71 *= 100;

    if(var_9a83a452be1e6e71 >= getdvarfloat(@ "hash_c8ed8699dcc92d55", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_fcdef0c560686be7)) {
      function_cd0c3150f82d77eb(params.eattacker);
      return;
    }

    self.var_c3cf35bf363a00b[var_d70e9d6742fce163].var_1e552358f8a271be = var_86b494bfb6e92287;
    var_e33d8e412e5df539 = spawnStruct();
    var_e33d8e412e5df539.timehit = params.timehit;
    var_e33d8e412e5df539.damage = params.idamage;
    self.var_c3cf35bf363a00b[var_d70e9d6742fce163].var_1e552358f8a271be[self.var_c3cf35bf363a00b[var_d70e9d6742fce163].var_1e552358f8a271be.size] = var_e33d8e412e5df539;
    self.var_c3cf35bf363a00b[var_d70e9d6742fce163].var_9a83a452be1e6e71 = var_9a83a452be1e6e71;
    self.var_c3cf35bf363a00b = arraysort(self.var_c3cf35bf363a00b, undefined, &function_364e22185b34ec5);
  }
}

function private function_e5aa317c447d5c3f() {
  self endon(#"death");
  self endon(#"hash_1c7497811225b60b");
  targetent = self.var_b14209598a0140ab;

  if(!targetent) {
    self.var_19df53b70a9bef0f = undefined;
    return;
  }

  if(!isent(targetent)) {
    self.var_19df53b70a9bef0f = undefined;
    return;
  }

  while(targetent && isalive(targetent)) {
    var_802bbf7b3ed24454 = self.var_6380b39e8a224568 ?? getdvarfloat(@ "hash_efdbf9332b514be8", 0.5);
    self.var_19df53b70a9bef0f = targetent.origin + targetent getvelocity() * var_802bbf7b3ed24454;
    waitframe();
  }

  self.var_19df53b70a9bef0f = undefined;
}

function private function_3b0a3ad5c9e80c99(targetent) {
  self endon(#"death");
  utility::ent_flag_set("currently_holding_burst_target");
  var_58484bfab39b6513 = gettime();
  var_5f4c37474c256dbe = utility::function_4b74c15943231980(getdvarfloat(@ "hash_376bb3ab4c5804d9", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_36ecb1277ddef13d));

  while(gettime() - var_58484bfab39b6513 <= var_5f4c37474c256dbe) {
    if(!isDefined(self.var_14ac7f76b960e009) || self.var_14ac7f76b960e009.inlaststand || !isalive(self.var_14ac7f76b960e009)) {
      break;
    }

    if(self.var_14ac7f76b960e009.ignoreme && !self.var_14ac7f76b960e009.var_f468cf5c9e75db1 || self.var_14ac7f76b960e009.notarget || self.var_14ac7f76b960e009.var_1136ead1ffb2b240 || self.var_14ac7f76b960e009 getthreatbiasgroup() == "ignored_by_zombies") {
      break;
    }

    waitframe();
  }

  self.var_c3cf35bf363a00b = [];
  self.var_14ac7f76b960e009 = undefined;
  utility::ent_flag_clear("currently_holding_burst_target");
  utility::ent_flag_set("look_for_burst_damage_target");
}

function private function_d187fdc893cfd475(targetent, var_62648d68a3466dcb) {
  self endon(#"death");
  utility::ent_flag_set("currently_holding_armor_breaker_target");
  var_58484bfab39b6513 = gettime();
  var_5f4c37474c256dbe = utility::function_4b74c15943231980(getdvarfloat(@ "hash_8adb1166d197f063", var_62648d68a3466dcb));

  while(gettime() - var_58484bfab39b6513 <= var_5f4c37474c256dbe) {
    if(!isDefined(self.var_e216086757da7be6) || self.var_e216086757da7be6.inlaststand || !isalive(self.var_e216086757da7be6)) {
      break;
    }

    if(self.var_e216086757da7be6.ignoreme && !self.var_e216086757da7be6.var_f468cf5c9e75db1 || self.var_e216086757da7be6.notarget || self.var_e216086757da7be6.var_1136ead1ffb2b240 || self.var_e216086757da7be6 getthreatbiasgroup() == "ignored_by_zombies") {
      break;
    }

    waitframe();
  }

  self.var_e216086757da7be6 = undefined;
  utility::ent_flag_clear("currently_holding_armor_breaker_target");
}

function private function_364e22185b34ec5(a, b) {
  return a.var_9a83a452be1e6e71 > b.var_9a83a452be1e6e71;
}

function private function_5a5780e9883b44d1() {
  self endon(#"death");
  utility::ent_flag_wait_or_timeout("zombie_asm_init_finished", 1);

  while(true) {
    var_c962ec5b95a1cf0 = getdvarint(@ "hash_710214172cd8c65d", 1);
    self function_786bb6aa1b76c7ee("can_see_enemy", 0);
    self.var_6e49f7b694f29bf1 = [];
    self.var_5a45f7892b21bf46 = [];
    self.var_c15224f047a275e5 = [];
    self.var_8f07f1045f74e12e = [];
    self.var_72a0e559b86a40ea = 0;
    var_698515660f2946d8 = 0;
    var_3e6f079ed54c173e = 0;

    foreach(player in level.players) {
      var_bbdc2572f9834a6a = self.var_4827856486127f11 && distance2dsquared(player.origin, self.var_4827856486127f11.var_8b6823e8677d5878) < squared(self.var_4827856486127f11.tetherradius);
      var_294f88b3d6eefbf = var_c962ec5b95a1cf0 && (!var_bbdc2572f9834a6a || !isalive(player) || player.inlaststand || player.ignoreme && !player.var_f468cf5c9e75db1 || player.notarget || player.var_1136ead1ffb2b240 || player getthreatbiasgroup() == "ignored_by_zombies" || player.inlaststand || player.sessionstate != "playing" || player.sessionstate == "spectator");
      var_9d5337d69cd556c6 = !var_294f88b3d6eefbf;

      if(var_9d5337d69cd556c6 && function_2477c9e1c078ed6b(player)) {
        if(!self getaiblackboarddynamic("can_see_enemy")) {
          self function_786bb6aa1b76c7ee("can_see_enemy", 1);
        }

        self.var_6e49f7b694f29bf1[self.var_6e49f7b694f29bf1.size] = player;
      }

      var_3a5a5159ab71f121 = vectortoyaw(player.origin - self.origin);
      var_1952035eafbbafae = rotatepointaroundvector(anglestoup(self.angles), (-164.943, 1874.28, 467.953), var_3a5a5159ab71f121);

      if(var_9d5337d69cd556c6 && function_2477c9e1c078ed6b(player, self.origin + var_1952035eafbbafae)) {
        self.var_8f07f1045f74e12e[self.var_8f07f1045f74e12e.size] = player;
      }

      if(function_2477c9e1c078ed6b(player, self gettagorigin("j_spine1"))) {
        self.var_5a45f7892b21bf46[self.var_5a45f7892b21bf46.size] = player;
      }

      if(var_bbdc2572f9834a6a) {
        self.var_c15224f047a275e5[self.var_c15224f047a275e5.size] = player;
        var_698515660f2946d8++;
      }

      if(player.var_1136ead1ffb2b240) {
        var_3e6f079ed54c173e++;
      }
    }

    if(var_3e6f079ed54c173e == var_698515660f2946d8) {
      self.var_72a0e559b86a40ea = 1;
    }

    waitframe();
  }
}

function function_f90aee62f1529bd9(taskid, params) {
  if(function_4a4e274ca2ca4f97() && arraycontains(self.var_6e49f7b694f29bf1, function_4a4e274ca2ca4f97())) {
    self.var_5852d1bf7680339e = function_4a4e274ca2ca4f97();
    function_bf6cf9f8510c6816(function_4a4e274ca2ca4f97());
    return anim.success;
  }

  if(function_fcacd4ea338a0533() && self.var_5852d1bf7680339e != function_fcacd4ea338a0533() && arraycontains(self.var_6e49f7b694f29bf1, function_fcacd4ea338a0533())) {
    self.var_5852d1bf7680339e = function_fcacd4ea338a0533();
    function_bf6cf9f8510c6816(function_fcacd4ea338a0533());
    return anim.success;
  }

  foreach(var_ded1ff766358eaed in self.var_6e49f7b694f29bf1) {
    if(var_ded1ff766358eaed == function_f84be701d1a07953() && self.var_5852d1bf7680339e != function_f84be701d1a07953()) {
      self.var_5852d1bf7680339e = function_f84be701d1a07953();
      function_bf6cf9f8510c6816(function_f84be701d1a07953());
      return anim.success;
    }

    if(var_ded1ff766358eaed.var_f468cf5c9e75db1 && self.var_5852d1bf7680339e != var_ded1ff766358eaed) {
      self.var_5852d1bf7680339e = var_ded1ff766358eaed;
      function_bf6cf9f8510c6816(var_ded1ff766358eaed);
      return anim.success;
    }
  }

  if(!self.var_6e49f7b694f29bf1 || self.var_6e49f7b694f29bf1.size == 0) {
    randompoint = utility::getrandompointincircle(self.var_4827856486127f11.var_8b6823e8677d5878, self.var_4827856486127f11.tetherradius);
    navpoint = getclosestpointonnavmesh(randompoint);

    if(!navpoint) {
      navpoint = utility::drop_to_ground(self.var_4827856486127f11.var_8b6823e8677d5878);
    }

    targetplayer = {
      #origin: navpoint
    };
  } else {
    targetplayer = utility::array_random(self.var_6e49f7b694f29bf1);
  }

  self.var_5852d1bf7680339e = targetplayer;
  function_bf6cf9f8510c6816(targetplayer);
  return anim.success;
}

function function_4a0d0827a4aeb335(taskid, params) {
  if(function_4a4e274ca2ca4f97() && arraycontains(self.var_8f07f1045f74e12e, function_4a4e274ca2ca4f97())) {
    self.var_5852d1bf7680339e = function_4a4e274ca2ca4f97();
    function_bf6cf9f8510c6816(function_4a4e274ca2ca4f97());
    return anim.success;
  }

  if(function_fcacd4ea338a0533() && self.var_5852d1bf7680339e != function_fcacd4ea338a0533() && arraycontains(self.var_8f07f1045f74e12e, function_fcacd4ea338a0533())) {
    self.var_5852d1bf7680339e = function_fcacd4ea338a0533();
    function_bf6cf9f8510c6816(function_fcacd4ea338a0533());
    return anim.success;
  }

  foreach(var_ded1ff766358eaed in self.var_8f07f1045f74e12e) {
    if(var_ded1ff766358eaed == function_f84be701d1a07953() && self.var_5852d1bf7680339e != function_f84be701d1a07953()) {
      self.var_5852d1bf7680339e = function_f84be701d1a07953();
      function_bf6cf9f8510c6816(function_f84be701d1a07953());
      return anim.success;
    }

    if(var_ded1ff766358eaed.var_f468cf5c9e75db1 && self.var_5852d1bf7680339e != var_ded1ff766358eaed) {
      self.var_5852d1bf7680339e = var_ded1ff766358eaed;
      function_bf6cf9f8510c6816(var_ded1ff766358eaed);
      return anim.success;
    }
  }

  if(!self.var_8f07f1045f74e12e || self.var_8f07f1045f74e12e.size == 0) {
    randompoint = utility::getrandompointincircle(self.var_4827856486127f11.var_8b6823e8677d5878, self.var_4827856486127f11.tetherradius);
    navpoint = getclosestpointonnavmesh(randompoint);

    if(!navpoint) {
      navpoint = utility::drop_to_ground(self.var_4827856486127f11.var_8b6823e8677d5878);
    }

    targetplayer = {
      #origin: navpoint
    };
  } else {
    targetplayer = utility::array_random(self.var_8f07f1045f74e12e);
  }

  self.var_5852d1bf7680339e = targetplayer;
  function_bf6cf9f8510c6816(targetplayer);
  return anim.success;
}

function function_10d6f02505095c17(taskid, params) {
  if(!self.var_6e49f7b694f29bf1 || self.var_6e49f7b694f29bf1.size == 0 && !self.var_8f07f1045f74e12e || self.var_8f07f1045f74e12e.size == 0) {
    return 1.5;
  }

  return 1;
}

function function_2b33707ad8c5ac95(taskid, params) {
  return self.var_8f07f1045f74e12e && self.var_8f07f1045f74e12e.size > 0;
}

function function_b7c73a02d9ed9751(taskid, params) {
  return self.var_6e49f7b694f29bf1 && self.var_6e49f7b694f29bf1.size > 0;
}

function function_91f519746203686d(taskid, params) {
  return !self.var_6e49f7b694f29bf1 || self.var_6e49f7b694f29bf1.size == 0;
}

function function_ea46d558f26ddbdd(taskid, params) {
  return function_4a4e274ca2ca4f97() ? 1.5 : 1;
}

function function_5f58749846f33a09(taskid, params) {
  return function_fcacd4ea338a0533() ? 1.5 : 1;
}

function function_78f078359188e6c7(taskid, params) {
  return self.var_72a0e559b86a40ea ? 1.5 : 1;
}

function function_2f460c8a53065b7f(taskid, params) {
  return self.var_72a0e559b86a40ea ? 0 : 1;
}

function function_8b74e66a370845d5() {
  devgui::function_9082edeb5db93280("<dev string:x97>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb8>", "<dev string:xe1>", &function_c7e28d7c265f134, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x10a>", "<dev string:x117>", &function_9651d61160ff070, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_c7e28d7c265f134() {
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x132>");

  if(isDefined(var_50ae732bcc047b35)) {
    iprintlnbold("<dev string:x13f>" + !var_50ae732bcc047b35 utility::ent_flag_exist("<dev string:x166>"));
    var_50ae732bcc047b35.var_c3cf35bf363a00b = [];

    if(var_50ae732bcc047b35 utility::ent_flag_exist("<dev string:x166>")) {
      var_50ae732bcc047b35 utility::ent_flag_clear("<dev string:x166>", 1);
    }
  }
}

function private function_9651d61160ff070(params) {
  if(!isDefined(level.var_7bd26040d8978c33)) {
    level.var_7bd26040d8978c33 = 0;
  }

  level.var_7bd26040d8978c33 = !level.var_7bd26040d8978c33;
  iprintln("<dev string:x183>" + (level.var_7bd26040d8978c33 ? "<dev string:x19b>" : "<dev string:x19e>"));

  if(!level.var_7bd26040d8978c33) {
    return;
  }

  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x132>");

  if(isDefined(var_50ae732bcc047b35)) {
    var_50ae732bcc047b35 thread function_8f7d123772c50cd4();
    return;
  }

  iprintln("<dev string:x1a2>");
  level.var_7bd26040d8978c33 = 0;
}

function private function_8f7d123772c50cd4() {
  self endon(#"death");
  var_6766950e8fb16dc6 = (1, 1, 0);
  var_d526f82bf767e602 = (1, 1, 1);
  var_46f80a9e6eca7e30 = (1, 0.3, 0);
  var_31375cf1b8fd89fe = (0.3, 0.6, 1);
  var_c4956b9be298b064 = (0, 1, 0);

  while(level.var_7bd26040d8978c33) {
    assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb), "<dev string:x24>");
    var_103616073b00c03b = getdvarfloat(@ "hash_c8ed8699dcc92d55", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_fcdef0c560686be7);
    var_337cc78bd5a0df16 = getdvarfloat(@ "hash_f20071b5c1034654", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7c49c1b8cacfbcf8);
    var_ad707ec52285270d = utility::function_4b74c15943231980(var_337cc78bd5a0df16);
    var_a6638a73a15aeb1f = getdvarfloat(@ "hash_376bb3ab4c5804d9", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_36ecb1277ddef13d);
    var_8a5da0cb66fb9282 = utility::ent_flag_exist("<dev string:x166>");
    var_fa373f38858ed3c9 = function_4a4e274ca2ca4f97();
    var_1374734d064f3023 = function_fcacd4ea338a0533();
    var_22b65f6dbdf06919 = function_f84be701d1a07953();
    level debug::function_298a6c4895b8935d((400, 600, 0));
    level debug::function_ce323c1a383e915("<dev string:x1cf>" + self.var_aaa137c3d26e323e + "<dev string:x1f1>" + self._blackboard.var_606bf8ea1f70975d + "<dev string:x200>", var_6766950e8fb16dc6);
    level debug::function_ce323c1a383e915("<dev string:x206>" + var_103616073b00c03b + "<dev string:x218>" + var_337cc78bd5a0df16 + "<dev string:x230>" + var_a6638a73a15aeb1f + "<dev string:x23b>", var_6766950e8fb16dc6);
    level debug::function_ce323c1a383e915("<dev string:x23d>" + var_8a5da0cb66fb9282, var_d526f82bf767e602);

    if(isDefined(var_fa373f38858ed3c9)) {
      level debug::function_ce323c1a383e915("<dev string:x25a>" + var_fa373f38858ed3c9 getentitynumber(), var_46f80a9e6eca7e30);
      level thread utility::draw_entity_bounds(var_fa373f38858ed3c9, 1, var_46f80a9e6eca7e30, 1, 0.2);
    } else {
      level debug::function_ce323c1a383e915("<dev string:x274>", var_d526f82bf767e602);
    }

    if(isDefined(var_1374734d064f3023)) {
      level debug::function_ce323c1a383e915("<dev string:x28e>" + var_1374734d064f3023 getentitynumber(), var_31375cf1b8fd89fe);
      level thread utility::draw_entity_bounds(var_1374734d064f3023, 1, var_31375cf1b8fd89fe, 1, 0.2);
    } else {
      level debug::function_ce323c1a383e915("<dev string:x2a9>", var_d526f82bf767e602);
    }

    if(isDefined(var_22b65f6dbdf06919)) {
      level debug::function_ce323c1a383e915("<dev string:x2c4>" + var_22b65f6dbdf06919 getentitynumber(), var_c4956b9be298b064);
    } else {
      level debug::function_ce323c1a383e915("<dev string:x2e0>", var_d526f82bf767e602);
    }

    if(isDefined(self.var_c3cf35bf363a00b) && self.var_c3cf35bf363a00b.size > 0) {
      level debug::function_ce323c1a383e915("<dev string:x2fc>" + var_103616073b00c03b + "<dev string:x32d>" + var_337cc78bd5a0df16 + "<dev string:x33a>", var_6766950e8fb16dc6);

      foreach(entnumber, var_f305f4ecb2db5dd1 in self.var_c3cf35bf363a00b) {
        recentdamage = 0;
        hitcount = 0;

        foreach(var_e33d8e412e5df539 in var_f305f4ecb2db5dd1.var_1e552358f8a271be) {
          if(gettime() - var_e33d8e412e5df539.timehit <= var_ad707ec52285270d) {
            recentdamage += var_e33d8e412e5df539.damage;
            hitcount++;
          }
        }

        pct = recentdamage / self.maxhealth * 100;
        player = getentbynum(entnumber);
        isleading = isDefined(var_22b65f6dbdf06919) && isDefined(player) && var_22b65f6dbdf06919 == player;
        linecolor = isleading ? var_c4956b9be298b064 : var_d526f82bf767e602;
        level debug::function_ce323c1a383e915("<dev string:x341>" + entnumber + "<dev string:x348>" + recentdamage + "<dev string:x34b>" + pct + "<dev string:x353>" + var_103616073b00c03b + "<dev string:x358>" + hitcount + "<dev string:x362>" + (isleading ? "<dev string:x364>" : "<dev string:x36f>"), linecolor);
      }
    } else {
      level debug::function_ce323c1a383e915("<dev string:x370>", var_d526f82bf767e602);
    }

    level debug::function_9de8db536c079b2d();
    waitframe();
  }
}

# /