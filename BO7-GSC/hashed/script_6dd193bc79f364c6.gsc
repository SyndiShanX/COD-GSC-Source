/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6dd193bc79f364c6.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_586012ca956f4f36;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\killstreaks\target_marker;
#using scripts\mp\supers;
#using scripts\mp\utility\points;

#namespace teleport;

function autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  staticdata = level.superglobals.staticsuperdata["super_teleport"];

  if(!isDefined(staticdata)) {
    assertmsg("<dev string:x24>");
    return;
  }

  bundle = staticdata.bundle;

  if(!isDefined(bundle)) {
    assertmsg("<dev string:x6d>");
    return;
  }

  supers_mp::function_48aaa60b2ce7b8a1("super_teleport", undefined, undefined, &beginuse, undefined, undefined, undefined, undefined);
  level callback::add(#"player_death", &onplayerdeath);
  level callback::add(#"on_ai_killed", &onplayerdeath);
  level callback::add(#"player_disconnect", &onplayerdisconnect);
}

function private beginuse() {
  assert(isPlayer(self));
  function_116eb7c3a679eab2();
  function_4635a02991dc73c2();

  if(self.var_4351894026b8ad18.bundle.var_8b9eade13fbfb044) {
    assert(!callback::exists(#"hash_c01295ba6fceedef", &cancel));
    callback::add(#"hash_c01295ba6fceedef", &cancel);
  }

  if(self.var_4351894026b8ad18.var_effd0a4b1e866524) {
    wait self.var_4351894026b8ad18.var_83fc88479f048ed7;
  }

  var_cfb5e270703a1579 = function_649c3493f949541e();

  if(self.var_4351894026b8ad18.bundle.var_8b9eade13fbfb044) {
    assert(callback::exists(#"hash_c01295ba6fceedef", &cancel));
    callback::remove(#"hash_c01295ba6fceedef", &cancel);
  }

  function_d73fd11402869c12();

  if(!var_cfb5e270703a1579) {
    cancel();
    return false;
  } else if(!function_32747d1cdfbcb6ce(var_cfb5e270703a1579)) {
    function_9b0065d6803f0742(self, &"hash_d4b2cd6a21eea6a");
    cancel();
    return false;
  }

  thread function_7fff8b408e085efc(var_cfb5e270703a1579);
  return true;
}

function private cancel(params) {
  self notify(#"equip_deploy_cancel");
  self freezecontrols(0);
  function_9d216e0a4cc27ddf();
  self lerpfov(self.var_4351894026b8ad18.var_3f073fc64763b109, self.var_4351894026b8ad18.var_83fc88479f048ed7);
  self.var_7e640f474fd755ae = undefined;
}

function private function_116eb7c3a679eab2() {
  staticdata = level.superglobals.staticsuperdata["super_teleport"];
  bundle = staticdata.bundle;
  self.var_4351894026b8ad18 = {
    #bundle: bundle
  };
  self.var_4351894026b8ad18.var_3f073fc64763b109 = 65;
  self.var_4351894026b8ad18.var_83fc88479f048ed7 = bundle.teleportdata.var_f88e05244ea6986a;
  self.var_4351894026b8ad18.var_a38582499709f1f3 = bundle.teleportdata.var_a767d1f41c1fffba;
  self.var_4351894026b8ad18.var_a3054b9437994878 = bundle.teleportdata.var_29d1fefa084ec035;
  self.var_4351894026b8ad18.targetfov = bundle.teleportdata.var_d9147370741a747;
  self.var_4351894026b8ad18.var_5755b7d6a9cf4422 = bundle.teleportdata.var_de96deb7c7a652e5;
  self.var_4351894026b8ad18.var_2be11a31f08c2e27 = bundle.teleportdata.var_d1e34faba7b1f715;
  self.var_4351894026b8ad18.var_9a423fdd12bc1cdf = bundle.teleportdata.var_154817ddcc07b2a1;
  self.var_4351894026b8ad18.var_77c3fcd83eaa668e = bundle.teleportdata.var_d9f8c887722584f;
  self.var_4351894026b8ad18.var_db956f760bc36830 = bundle.teleportdata.var_bc6c294ddf5bcf13;
  self.var_4351894026b8ad18.var_352816d9a3f8701a = utility::function_b720276ae54a4d70(bundle.teleportdata.var_352816d9a3f8701a, "No TraceGroundNormalThreshold is defined for Teleport Super");
  self.var_4351894026b8ad18.var_a32011326f3ffa8c = {
    #var_4f5f2e8fcdd7608d: bundle.teleportdata.var_cc9f71713546becc, #var_60fd44daef6f1af0: bundle.teleportdata.var_dea818363a8ecd95, #scriptablepart: bundle.teleportdata.var_e9af219182bc5eda, #xmodel: bundle.teleportdata.var_97b4a5ba6e770568
  };
  self.var_4351894026b8ad18.var_febcce0e80842c16 = {
    #var_ef70ce6b97d70fdb: bundle.teleportdata.var_68a4aa97da61d21, #var_e50e4b0f3f98ae80: bundle.teleportdata.var_6704d8746ad976d6, #var_aa91a2e1c53b2968: bundle.teleportdata.var_49cb1f00f92eaa92, #var_3282d6044bee2830: bundle.teleportdata.var_a86bc7f23125c802, #partname: bundle.teleportdata.var_d5e574520355e68e
  };
  self.var_4351894026b8ad18.var_effd0a4b1e866524 = getdvarint(@ "hash_c999cf01b738d2f5", 1) == 1;
  self.var_4351894026b8ad18.var_78958cd4560a98c0 = getdvarint(@ "hash_863f99a2028d82b1", 0) == 1;
  self.var_4351894026b8ad18.teleportdistance = getdvarfloat(@ "hash_1425b92a63faaf6d", 800);
  self.var_4351894026b8ad18.var_ca1571891d35bf74 = getdvarint(@ "hash_a91d44123ce59ee3", 1) == 1;
  self.var_4351894026b8ad18.var_cfa8095f2d93cd86 = getdvarfloat(@ "hash_a64c1887e9022347", 500);
  self.var_4351894026b8ad18.var_9c3a2da46495210 = atan(self.var_4351894026b8ad18.var_cfa8095f2d93cd86 / self.var_4351894026b8ad18.teleportdistance);
  self.var_4351894026b8ad18.var_8038f3553ca9e5c7 = getdvarint(@ "hash_f3811b8e59c504e1", 0) == 1;
  self.var_4351894026b8ad18.var_8901f76c3cec142d = getdvarfloat(@ "hash_2c6fe77ffd94bd83", -85);
  self.var_4351894026b8ad18.var_c4c8e715e8cef74b = getdvarfloat(@ "hash_e11418a9e6f24821", 85);
  self.var_4351894026b8ad18.var_64d2f0b4cddd6600 = getdvarint(@ "hash_37eb18bbc3b4e0ac", 1) == 1;
  self.var_4351894026b8ad18.var_c0f8266854da989d = getdvarint(@ "hash_b84935198eb59d48", 0) == 1;
  self.var_4351894026b8ad18.var_1427d0c97674adc3 = getdvarfloat(@ "hash_74a508b7f28a37ba", 2);
  self.var_4351894026b8ad18.var_6b8caa3cb6aad6c0 = getdvarint(@ "hash_c450f46a7de5e148", 2);
  self.var_4351894026b8ad18.var_bb2de854becf0809 = getdvarint(@ "hash_2f285295c201290f", 1) == 1;
  self.var_4351894026b8ad18.var_30358fc4ad8165b0 = getdvarint(@ "hash_54de4dac1a5d802b", 1) == 1;
  self.var_4351894026b8ad18.var_e010aed38652293d = getdvarfloat(@ "hash_199e96a2a487e15d", 2);
  self.var_4351894026b8ad18.var_1e2e54c3f9db6f5e = getdvarfloat(@ "hash_c187bb39202401ff", 0.75);
  self.var_4351894026b8ad18.var_ed286048a4fa6f8a = getdvarint(@ "hash_308aa4665d0b819f", 1) == 1;
  self.var_4351894026b8ad18.var_a64f1c5779d73bf7 = getdvarint(@ "hash_19a4c4bfa8ed1aea", 1) == 1;
}

function private function_4635a02991dc73c2() {
  if(self.var_4351894026b8ad18.var_febcce0e80842c16.partname && self.var_4351894026b8ad18.var_febcce0e80842c16.var_aa91a2e1c53b2968) {
    self setscriptablepartstate(self.var_4351894026b8ad18.var_febcce0e80842c16.partname, self.var_4351894026b8ad18.var_febcce0e80842c16.var_aa91a2e1c53b2968);
  }

  if(self.var_4351894026b8ad18.var_5755b7d6a9cf4422) {
    function_eb2a579d22bbc41d(self.var_4351894026b8ad18.var_9a423fdd12bc1cdf);
  }

  if(self.var_4351894026b8ad18.var_a3054b9437994878) {
    self lerpfov(self.var_4351894026b8ad18.targetfov, self.var_4351894026b8ad18.var_83fc88479f048ed7);
  }

  if(!isDefined(self.var_89b5823c0887e453) && self.var_4351894026b8ad18.var_a32011326f3ffa8c.xmodel) {
    self.var_89b5823c0887e453 = spawn("script_model", self.origin - (0, 0, 1000));
    self.var_89b5823c0887e453 hide();
    self.var_89b5823c0887e453 setModel(self.var_4351894026b8ad18.var_a32011326f3ffa8c.xmodel);
    self.var_89b5823c0887e453 setscriptablepartstate(self.var_4351894026b8ad18.var_a32011326f3ffa8c.scriptablepart, self.var_4351894026b8ad18.var_a32011326f3ffa8c.var_60fd44daef6f1af0);
    self.var_4c0a43faa8dfc7f8 = 1;
    self.var_89b5823c0887e453 showtoplayer(self);
  }
}

function private function_d73fd11402869c12() {
  if(self.var_4351894026b8ad18.var_5755b7d6a9cf4422) {
    function_4273846c3c0bc9ba(self.var_4351894026b8ad18.var_9a423fdd12bc1cdf);
  }

  if(self.var_89b5823c0887e453) {
    self.var_4c0a43faa8dfc7f8 = 0;
    self.var_89b5823c0887e453 delete();
  }
}

function private function_d1840fa22f1639a0() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_9c08d5f252cee90d");
  level endon(#"game_ended");

  while(!level.var_b7e70fa484e134dc && self superbuttonPressed() || level.var_b7e70fa484e134dc && self secondaryoffhandbuttonPressed()) {
    waitframe();
  }

  self function_bf275e94dacf9279(gettime());
}

function private function_6135c742e2536001() {
  thread function_d1840fa22f1639a0();
  streakinfo = {};
  val::set("super_teleport", "targetmarker_on_failed_stop", 1);
  val::set("super_teleport", "targetmarker_on_air_stop", 1);
  val::set("super_teleport", "targetmarker_on_obstruction_stop", 1);
  marker = target_marker::gettargetmarker(streakinfo);
  val::reset("super_teleport", "targetmarker_on_failed_stop");
  val::reset("super_teleport", "targetmarker_on_air_stop");
  val::reset("super_teleport", "targetmarker_on_obstruction_stop");
  self notify(#"turret_placement_finished");
  return marker.location;
}

function private function_649c3493f949541e() {
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  self endon(#"weapon_switch_started");
  self endon(#"hash_9c08d5f252cee90d");
  level endon(#"game_ended");
  var_12e2707d89474d8a = supers_mp::function_d46fc482bb0d0edd("super_teleport");
  self endon(supers_mp::function_cc6f5a44b1441e16(var_12e2707d89474d8a, "remove_super"));

  if(!self.var_4351894026b8ad18.var_78958cd4560a98c0) {
    while(!level.var_b7e70fa484e134dc && self superbuttonPressed() || level.var_b7e70fa484e134dc && self secondaryoffhandbuttonPressed()) {
      self.var_7e640f474fd755ae = function_498193057dcbe7e1();
      location = function_87e1fbaceba459f5();

      if(!function_992df614143b3bc8()) {
        cancel();
        return;
      }

      waitframe();
    }

    self.var_7e640f474fd755ae = function_498193057dcbe7e1();
    location = function_87e1fbaceba459f5();
  } else {
    location = function_6135c742e2536001();
  }

  return location;
}

function private function_992df614143b3bc8() {
  if(self iswingsuitdeployed()) {
    return false;
  }

  if(self isonascender()) {
    return false;
  }

  if(self isswimming()) {
    return false;
  }

  if(self.using_device) {
    return false;
  }

  return true;
}

function private function_91b0ee4ecf97a530() {
  if(!level.var_14288e4feec2324) {
    var_9a186136b62e4e40 = getdvarint(@ "hash_a7e3a9a465f1890b", 1) == 1;
    var_9afac63c9177fa45 = getdvarint(@ "hash_899509cabbd4254e", 1) == 1;
    var_e2fc900828aa122b = getdvarint(@ "hash_9aa3b454dc46908a", 1) == 1;
    level.var_14288e4feec2324 = trace::create_contents(!var_9a186136b62e4e40, 1, 1, 1, 0, !var_9afac63c9177fa45, 1, undefined, undefined, undefined, undefined, undefined, var_e2fc900828aa122b);
  }

  return level.var_14288e4feec2324;
}

function private function_d5c329bb1c424c94() {
  angles = self getplayerangles();

  if(self.var_c7b6c9bfdbf8d9fc) {
    angles = combineangles(self.var_c7b6c9bfdbf8d9fc.angles, angles);
  }

  pitch = angleclamp180(angles[0]);
  pitch = clamp(pitch, self.var_4351894026b8ad18.var_8901f76c3cec142d, self.var_4351894026b8ad18.var_c4c8e715e8cef74b);
  angles = (pitch, angles[1], 0);
  var_847de5cdf028c53b = anglesToForward(angles);

  if(self.var_4351894026b8ad18.var_8038f3553ca9e5c7) {
    var_3345c1d37f86cce0 = self getvelocity();

    if(length2d(var_3345c1d37f86cce0) > 10) {
      var_847de5cdf028c53b = vectornormalize2(var_3345c1d37f86cce0);
    }
  }

  if(getdvarint(@ "hash_2d7cb7c785350eaf", 0) == 1) {
    groundnormal = self getgroundnormal();

    if(groundnormal == (0, 0, 0)) {
      groundnormal = function_ea573f4da7c51469() ?? (0, 0, 1);
    }

    if(vectordot(groundnormal, (0, 0, 1)) > 0.99) {
      return var_847de5cdf028c53b;
    }

    var_1dbd02fb599bbfe1 = vectorNormalize(vectorcross(groundnormal, (0, 0, 1)));
    var_93a51d6ffb7363c6 = vectorNormalize(vectorcross(groundnormal, var_1dbd02fb599bbfe1));
    playerforward = var_847de5cdf028c53b;
    projection = vectorNormalize(playerforward - vectordot(playerforward, groundnormal) * groundnormal);
    var_2729b0e6f5988660 = vectordot(projection, var_93a51d6ffb7363c6);
    var_5c61cd1541eb9757 = vectordot(projection, var_1dbd02fb599bbfe1);
    var_847de5cdf028c53b = vectorNormalize(var_93a51d6ffb7363c6 * var_2729b0e6f5988660 + var_1dbd02fb599bbfe1 * var_5c61cd1541eb9757);

    if(getdvarint(@ "hash_faea3439d80efca3", 0) == 1) {
      var_a3e0c9a92f948a99 = axistoangles(var_93a51d6ffb7363c6, var_1dbd02fb599bbfe1, groundnormal);
      thread utility::draw_angles(var_a3e0c9a92f948a99, self.origin, (1, 1, 1), 400, 75);
      line(self.origin, self.origin + var_847de5cdf028c53b * 50, (1, 1, 1), 1, 0, 400);
    }
  }

  return var_847de5cdf028c53b;
}

function private function_ea573f4da7c51469() {
  tracestart = self.origin;
  traceend = tracestart - (0, 0, self.var_4351894026b8ad18.var_352816d9a3f8701a);
  contents = trace::create_contents(0, 1);
  traceresult = trace::ray_trace(tracestart, traceend, self, contents);

  if(getdvarint(@ "hash_ee0d8de562467793", 0) == 1) {
    line(tracestart, traceend, (1, 0, 0), 1, 1, 400);
  }

  if(traceresult["fraction"] < 1) {
    return traceresult["normal"];
  }
}

function private function_a86cb0cc0bf4051f() {
  direction = function_d5c329bb1c424c94();
  capsule = self getcollision("stand");
  radius = capsule.capsule_radius;
  height = capsule.capsule_halfheight + capsule.capsule_midpoint_height + capsule.capsule_radius;
  heightoffset = (0, 0, height / 2);
  tracestart = self.origin + heightoffset;
  traceend = tracestart + direction * self.var_4351894026b8ad18.teleportdistance;
  var_855a1c95c8f87d5c = function_3fe38741460a4a49(traceend);
  var_855a1c95c8f87d5c += heightoffset;

  if(getdvarint(@ "hash_bb49dee0383c2cf", 0) == 1) {
    sphere(var_855a1c95c8f87d5c, radius, (1, 0, 0), 1, 400);
  }

  contents = function_91b0ee4ecf97a530();
  traceresult = trace::sphere_trace(tracestart, var_855a1c95c8f87d5c, radius, self, contents, undefined, undefined, self.var_7e640f474fd755ae);

  if(traceresult["fraction"] < 1) {
    var_855a1c95c8f87d5c = traceresult["shape_position"];
  }

  if(getdvarint(@ "hash_bb49dee0383c2cf", 0) == 1) {
    line(tracestart, traceend, (1, 1, 1), 1, 1, 400);
    line(tracestart, var_855a1c95c8f87d5c, (1, 1, 0), 1, 1, 400);
    sphere(tracestart, radius, (0, 1, 1), 1, 400);
    sphere(traceend, radius, (0, 1, 1), 1, 400);
    utility::draw_capsule(var_855a1c95c8f87d5c - (0, 0, height / 2), radius, height, (0, 0, 0), (1, 1, 1), 1, 400);
  }

  return var_855a1c95c8f87d5c;
}

function private function_8c1bef03962996cb(tracestart, traceend, var_1ebfe9d200d6c187, physicscontents) {
  var_a13bcd3e57d3350c = tracestart;
  traceresult = trace::sphere_trace(tracestart, traceend, var_1ebfe9d200d6c187 * 2, self, physicscontents, undefined, undefined, self.var_7e640f474fd755ae);
  var_8debe0254306d39f = getdvarfloat(@ "hash_1f17e6ed163d0a35", 0.7);

  if(traceresult["fraction"] < var_8debe0254306d39f) {
    var_a13bcd3e57d3350c = traceresult["position"];
    var_a13bcd3e57d3350c += traceresult["normal"] * var_1ebfe9d200d6c187 * 1;
  }

  if(getdvarint(@ "hash_bb49dee0383c2cf", 0) == 1) {
    sphere(tracestart, var_1ebfe9d200d6c187 * 2, (1, 0, 1), 1, 300);
    sphere(traceend, var_1ebfe9d200d6c187 * 2, (1, 0, 1), 1, 300);
    line(tracestart, traceend, (1, 0, 1), 1, 1, 300);
    print3d((tracestart + traceend) * 0.5, "<dev string:x87>", (1, 0, 1), 1, 0.1, 300, 1);
    sphere(var_a13bcd3e57d3350c, var_1ebfe9d200d6c187 * 2, (1, 0, 0), 1, 300);
  }

  return var_a13bcd3e57d3350c;
}

function private function_f4070d1702e5394a(tracestart, var_1ebfe9d200d6c187, physicscontents) {
  var_f82ce0e9683c213e = getdvarfloat(@ "hash_8fa8f2a740a5123d", 500);
  groundtracestart = tracestart + (0, 0, 5);
  groundtraceend = groundtracestart - (0, 0, var_f82ce0e9683c213e);
  traceresult = trace::sphere_trace(groundtracestart, groundtraceend, 1, self, physicscontents, undefined, undefined, self.var_7e640f474fd755ae);

  if(traceresult["fraction"] < 1) {
    groundtraceend = traceresult["shape_position"];
    groundtraceend += traceresult["normal"] * (var_1ebfe9d200d6c187 + 1.5);
  }

  return groundtraceend;
}

function private function_8cf8d093a498a07a(tracestart, direction, traceresult, radius, height, contents) {
  var_1e6ac553decd744a = traceresult["normal"];
  var_24f12a9d513ebc61 = vectordot(var_1e6ac553decd744a, (0, 0, 1));

  if(abs(var_24f12a9d513ebc61) > sin(15)) {
    if(self.var_4351894026b8ad18.var_ed286048a4fa6f8a) {
      var_1e6ac553decd744a = vectorNormalize((direction[0] * -1, direction[1] * -1, 0));
      tracestart += var_1e6ac553decd744a * radius * 1;

      if(getdvarint(@ "hash_a2c87fd54857ae74", 0) == 1) {
        line(traceresult["<dev string:x92>"], traceresult["<dev string:x92>"] + var_1e6ac553decd744a * 50, (0, 0, 1), 1, 1, 1);
      }
    } else {
      return tracestart;
    }
  }

  var_ffd452d8823d297d = tracestart + var_1e6ac553decd744a * radius * self.var_4351894026b8ad18.var_e010aed38652293d;

  if(self.var_4351894026b8ad18.var_a64f1c5779d73bf7) {
    var_4bcf9cceec50cb6d = getdvarfloat(@ "hash_529d5ad98016490f", 0);
    var_58f280ac43d2d423 = getdvarfloat(@ "hash_f9cbc083f8a847a1", -45);
    var_124fd82293dd8eeb = getdvarfloat(@ "hash_99e2c21c07c57bd9", 0.75);
    var_115135e9f6c2593d = getdvarfloat(@ "hash_9928adbbdbdd1d2f", 1.5);
    [pitch] = self getplayerangles();
    var_92580e02e12ce9e9 = math::remap(clamp(pitch, var_58f280ac43d2d423, var_4bcf9cceec50cb6d), var_58f280ac43d2d423, var_4bcf9cceec50cb6d, var_115135e9f6c2593d, var_124fd82293dd8eeb);
    var_7eb293f99986fc1e = self.var_4351894026b8ad18.var_1e2e54c3f9db6f5e;

    if(pitch > 0) {
      var_cbc3f3576bdab30 = (0, 0, height * var_92580e02e12ce9e9);
      var_c9159ae0c3739260 = function_e906e4412952bc2c(var_cbc3f3576bdab30, var_ffd452d8823d297d, var_1e6ac553decd744a, radius, height, contents);
    } else {
      var_cbc3f3576bdab30 = (0, 0, height * var_7eb293f99986fc1e);
      var_c9159ae0c3739260 = function_e906e4412952bc2c(var_cbc3f3576bdab30, var_ffd452d8823d297d, var_1e6ac553decd744a, radius, height, contents);

      if(!var_c9159ae0c3739260) {
        if(var_92580e02e12ce9e9 > var_7eb293f99986fc1e) {
          var_cbc3f3576bdab30 = (0, 0, height * var_92580e02e12ce9e9);
          var_c9159ae0c3739260 = function_e906e4412952bc2c(var_cbc3f3576bdab30, var_ffd452d8823d297d, var_1e6ac553decd744a, radius, height, contents);
        }
      }
    }
  } else {
    var_1f88147aff6cd22c = self.var_4351894026b8ad18.var_1e2e54c3f9db6f5e;
    var_cbc3f3576bdab30 = (0, 0, height * var_1f88147aff6cd22c);
    var_c9159ae0c3739260 = function_e906e4412952bc2c(var_cbc3f3576bdab30, var_ffd452d8823d297d, var_1e6ac553decd744a, radius, height, contents);
  }

  if(!var_c9159ae0c3739260) {
    return tracestart;
  }

  var_3e6a00b4236b575a = var_c9159ae0c3739260 - var_cbc3f3576bdab30;
  traceresult = trace::sphere_trace(var_c9159ae0c3739260, var_3e6a00b4236b575a, radius, self, contents, undefined, undefined, self.var_7e640f474fd755ae);

  if(getdvarint(@ "hash_a2c87fd54857ae74", 0) == 1) {
    sphere(var_c9159ae0c3739260, radius, (0, 1, 0), 1, 1);
    sphere(var_3e6a00b4236b575a, radius, (0, 1, 0), 1, 1);
    line(var_c9159ae0c3739260, var_3e6a00b4236b575a, (0, 1, 0), 1, 1, 1);
    print3d((var_c9159ae0c3739260 + var_3e6a00b4236b575a) * 0.5, "<dev string:xa1>", (0, 1, 0), 1, 0.1, 1, 1);
  }

  if(traceresult["fraction"] == 1) {
    return tracestart;
  }

  var_3e6a00b4236b575a = traceresult["shape_position"];
  var_3e6a00b4236b575a += traceresult["normal"] * (radius + 1.5);

  if(getdvarint(@ "hash_a2c87fd54857ae74", 0) == 1) {
    sphere(var_3e6a00b4236b575a, radius, (1, 1, 1), 1, 1);
    print3d(var_3e6a00b4236b575a, "<dev string:xb1>", (1, 1, 1), 1, 0.1, 1, 1);
  }

  return var_3e6a00b4236b575a;
}

function private function_e906e4412952bc2c(var_cbc3f3576bdab30, var_ffd452d8823d297d, var_1e6ac553decd744a, radius, height, contents) {
  var_c41dca80a038f238 = var_ffd452d8823d297d + var_cbc3f3576bdab30;
  traceresult = trace::sphere_trace(var_ffd452d8823d297d, var_c41dca80a038f238, radius, self, contents, undefined, undefined, self.var_7e640f474fd755ae);

  if(getdvarint(@ "hash_a2c87fd54857ae74", 0) == 1) {
    sphere(var_ffd452d8823d297d, radius, (1, 0, 0), 1, 1);
    sphere(var_c41dca80a038f238, radius, (1, 0, 0), 1, 1);
    line(var_ffd452d8823d297d, var_c41dca80a038f238, (1, 0, 0), 1, 1, 1);
    print3d((var_ffd452d8823d297d + var_c41dca80a038f238) * 0.5, "<dev string:xc0>", (1, 0, 0), 1, 0.1, 1, 1);
  }

  if(traceresult["fraction"] < 1) {
    return;
  }

  var_c41dca80a038f238 = traceresult["shape_position"];
  var_6cc40f43622a4ba3 = self.var_4351894026b8ad18.var_e010aed38652293d + 1 + 1;
  var_c9159ae0c3739260 = var_c41dca80a038f238 + var_1e6ac553decd744a * -1 * radius * var_6cc40f43622a4ba3;
  traceresult = trace::sphere_trace(var_c41dca80a038f238, var_c9159ae0c3739260, radius, self, contents, undefined, undefined, self.var_7e640f474fd755ae);

  if(getdvarint(@ "hash_a2c87fd54857ae74", 0) == 1) {
    sphere(var_c41dca80a038f238, radius, (0, 0, 1), 1, 1);
    sphere(var_c9159ae0c3739260, radius, (0, 0, 1), 1, 1);
    line(var_c41dca80a038f238, var_c9159ae0c3739260, (0, 0, 1), 1, 1, 1);
    print3d((var_c41dca80a038f238 + var_c9159ae0c3739260) * 0.5, "<dev string:xcb>", (0, 0, 1), 1, 0.1, 1, 1);
  }

  if(traceresult["fraction"] < 1) {
    return;
  }

  return traceresult["shape_position"];
}

function private function_a58c457912d7a94b() {
  var_f89d6c2408bf2d29 = 5;

  do {
    var_ccd70caa2afdcc63 = self playermount();
    waitframe();

    if(var_ccd70caa2afdcc63 == self playermount()) {
      var_f89d6c2408bf2d29--;

      if(var_f89d6c2408bf2d29 <= 0) {
        return false;
      }
    }
  }
  while(var_ccd70caa2afdcc63 >= 0.1);

  return true;
}

function private function_87e1fbaceba459f5() {
  if(self playermount() >= 0.1) {
    var_1ef64414d85e9e7d = function_a58c457912d7a94b();

    if(!var_1ef64414d85e9e7d) {
      return;
    }
  }

  direction = function_d5c329bb1c424c94();
  capsule = self getcollision("stand");
  radius = capsule.capsule_radius;
  height = capsule.capsule_halfheight + capsule.capsule_midpoint_height + capsule.capsule_radius;
  heightoffset = (0, 0, height / 2);
  contents = function_91b0ee4ecf97a530();
  tracestart = self.var_4351894026b8ad18.var_bb2de854becf0809 ? self getvieworigin() : self.origin + heightoffset;
  teleportdistance = self.var_4351894026b8ad18.teleportdistance;

  if(self.var_4351894026b8ad18.var_ca1571891d35bf74) {
    angles = self getplayerangles();
    pitch = abs(angleclamp180(angles[0]));

    if(pitch < self.var_4351894026b8ad18.var_9c3a2da46495210) {
      cospitch = cos(pitch);
      var_fb80b1a3ef574afd = teleportdistance / (cospitch ?? 1);
    } else {
      var_5e3d5e380a1f6302 = sin(pitch);
      var_fb80b1a3ef574afd = self.var_4351894026b8ad18.var_cfa8095f2d93cd86 / (var_5e3d5e380a1f6302 ?? 1);
    }

    traceend = tracestart + direction * var_fb80b1a3ef574afd;
  } else {
    traceend = tracestart + direction * teleportdistance;
  }

  traceresult = trace::sphere_trace(tracestart, traceend, 5, self, contents, undefined, 1, self.var_7e640f474fd755ae);
  traceend = traceresult["shape_position"];
  var_b1b52e4e0ca0ba91 = 0;

  if(traceresult["fraction"] <= 0) {
    return;
  } else if(traceresult["fraction"] < 1) {
    traceend += traceresult["normal"] * radius * 1;

    if(self.var_4351894026b8ad18.var_30358fc4ad8165b0) {
      var_b02b8365439a369b = traceend;
      traceend = function_8cf8d093a498a07a(traceend, direction, traceresult, radius, height, contents);

      if(traceend != var_b02b8365439a369b) {
        var_b1b52e4e0ca0ba91 = 1;
      }
    }

    if(getdvarint(@ "hash_bb49dee0383c2cf", 0) == 1) {
      sphere(tracestart, 5, (1, 0, 1), 1, 300);
      sphere(traceend, 5, (1, 0, 1), 1, 300);
      line(tracestart, traceend, (1, 0, 1), 1, 1, 300);
    }
  } else if(self.var_4351894026b8ad18.var_6b8caa3cb6aad6c0 == 1) {
    traceend = function_8c1bef03962996cb(tracestart + direction * teleportdistance, tracestart, radius, contents);
  }

  groundtraceend = function_f4070d1702e5394a(traceend, radius, contents);

  if(self.var_4351894026b8ad18.var_6b8caa3cb6aad6c0 == 2 && !var_b1b52e4e0ca0ba91 && !function_32747d1cdfbcb6ce(groundtraceend)) {
    groundtraceend = function_8c1bef03962996cb(tracestart + direction * teleportdistance, tracestart, radius, contents);
    groundtraceend = function_f4070d1702e5394a(groundtraceend, radius, contents);
  }

  if(self.var_89b5823c0887e453) {
    self.var_89b5823c0887e453.origin = groundtraceend - (0, 0, radius);
    var_9db57ec8b48f9875 = function_32747d1cdfbcb6ce(groundtraceend);
    function_bb103fd8787fdc2a(var_9db57ec8b48f9875);
  }

  if(getdvarint(@ "hash_bb49dee0383c2cf", 0) == 1) {
    sphere(tracestart, radius, (1, 1, 1), 1, 1);
    sphere(groundtraceend, radius, (0, 1, 1), 1, 1);
  }

  return groundtraceend;
}

function private function_bb103fd8787fdc2a(var_9db57ec8b48f9875) {
  assert(self.var_89b5823c0887e453);

  if(self.var_4c0a43faa8dfc7f8 && !var_9db57ec8b48f9875) {
    self.var_89b5823c0887e453 setscriptablepartstate(self.var_4351894026b8ad18.var_a32011326f3ffa8c.scriptablepart, self.var_4351894026b8ad18.var_a32011326f3ffa8c.var_4f5f2e8fcdd7608d);
    self.var_4c0a43faa8dfc7f8 = 0;
    return;
  }

  if(!self.var_4c0a43faa8dfc7f8 && var_9db57ec8b48f9875) {
    self.var_89b5823c0887e453 setscriptablepartstate(self.var_4351894026b8ad18.var_a32011326f3ffa8c.scriptablepart, self.var_4351894026b8ad18.var_a32011326f3ffa8c.var_60fd44daef6f1af0);
    self.var_4c0a43faa8dfc7f8 = 1;
  }
}

function private function_498193057dcbe7e1() {
  var_91b5e03a7005bf3 = [];
  var_deb180b177fe5b43 = getentitylessscriptablearray(undefined, undefined, self.origin, self.var_4351894026b8ad18.teleportdistance);

  foreach(scriptable in var_deb180b177fe5b43) {
    if(scriptable function_9c6277f3d28901d5(#"hash_6e69d25330391e7f")) {
      var_91b5e03a7005bf3[var_91b5e03a7005bf3.size] = scriptable;
    }
  }

  return var_91b5e03a7005bf3;
}

function private function_32747d1cdfbcb6ce(var_56217c131fbd83ea) {
  if(getdvarint(@ "hash_838f9e4dbe7cade6", 1) == 0) {
    return true;
  }

  capsule = self getcollision("stand");
  radius = capsule.capsule_radius;
  viewheight = self getplayerviewheight();
  ground_pos = function_3fe38741460a4a49(var_56217c131fbd83ea);

  if(ground_pos) {
    tracestart = self getvieworigin();
    traceend = ground_pos + (0, 0, viewheight);
    traceresult = trace::sphere_trace(tracestart, traceend, 1, self, function_91b0ee4ecf97a530(), undefined, undefined, self.var_7e640f474fd755ae);

    if(getdvarint(@ "hash_bb49dee0383c2cf", 0) == 1) {
      sphere(tracestart, radius, (1, 1, 0), 1, 400);
      sphere(traceend, radius, (1, 1, 0), 1, 400);
      line(tracestart, traceend, (1, 1, 0), 1, 1, 400);
    }

    return (traceresult["fraction"] >= 1);
  }

  return false;
}

function private function_7fff8b408e085efc(var_56217c131fbd83ea) {
  if(self.var_4351894026b8ad18.var_77c3fcd83eaa668e) {
    thread function_416c02fb0f690fca();
  }

  self.var_e3481f14200a6c7d = gettime();
  function_bcb0ebecce438476();
  self freezecontrols(1);
  function_74807152cbcc81c(var_56217c131fbd83ea);
  self.var_cf8af0d0f209d2bb = gettime();
  thread function_25bbde846342f300();
  function_d7f6f237e63935c6();
  function_44fb742853607576();

  if(level.var_b7e70fa484e134dc) {
    thread supers_mp::superusefinished(undefined, undefined, undefined, undefined, undefined, undefined, #"tactical");
  }

  return true;
}

function private function_bcb0ebecce438476() {
  if(self.var_4351894026b8ad18.var_5755b7d6a9cf4422) {
    function_eb2a579d22bbc41d(self.var_4351894026b8ad18.var_2be11a31f08c2e27);
  }

  if(self.var_4351894026b8ad18.var_febcce0e80842c16.partname && self.var_4351894026b8ad18.var_febcce0e80842c16.var_e50e4b0f3f98ae80) {
    self setscriptablepartstate(self.var_4351894026b8ad18.var_febcce0e80842c16.partname, self.var_4351894026b8ad18.var_febcce0e80842c16.var_e50e4b0f3f98ae80);
    waitframe();
  }
}

function private function_d7f6f237e63935c6() {
  if(self.var_4351894026b8ad18.var_5755b7d6a9cf4422) {
    function_4273846c3c0bc9ba(self.var_4351894026b8ad18.var_2be11a31f08c2e27);
  }

  if(self.var_4351894026b8ad18.var_a3054b9437994878) {
    self lerpfov(self.var_4351894026b8ad18.var_3f073fc64763b109, self.var_4351894026b8ad18.var_a38582499709f1f3);
  }

  if(self.var_4351894026b8ad18.var_febcce0e80842c16.partname && self.var_4351894026b8ad18.var_febcce0e80842c16.var_ef70ce6b97d70fdb) {
    self setscriptablepartstate(self.var_4351894026b8ad18.var_febcce0e80842c16.partname, self.var_4351894026b8ad18.var_febcce0e80842c16.var_ef70ce6b97d70fdb);
  }
}

function private function_3fe38741460a4a49(location) {
  capsule = self getcollision("stand");
  playerradius = capsule.capsule_radius;
  var_75f1cb4221b1e78b = getdvarfloat(@ "hash_df22bb83f8bd77a8", 50);
  var_f82ce0e9683c213e = getdvarfloat(@ "hash_8fa8f2a740a5123d", 500);
  tracestart = location + (0, 0, var_75f1cb4221b1e78b);
  traceend = location - (0, 0, var_f82ce0e9683c213e);
  trace = trace::sphere_trace(tracestart, traceend, playerradius, undefined, function_91b0ee4ecf97a530(), undefined, undefined, self.var_7e640f474fd755ae);
  groundpos = undefined;

  if(trace["fraction"] > 0 && trace["fraction"] < 1) {
    groundpos = trace["shape_position"] - (0, 0, playerradius);
  }

  return groundpos;
}

function private function_74807152cbcc81c(var_56217c131fbd83ea, var_2d0ab720d9af4c9d) {
  var_42223ea0267b3e2b = 1;

  if(var_2d0ab720d9af4c9d.var_a9439e2cf5e4b13d) {
    var_42223ea0267b3e2b = 0;
  }

  var_f5661efe10a6d8d5 = getdvarint(@ "hash_d5d0093c423f1235", 0) == 1;

  if(var_2d0ab720d9af4c9d.var_f5661efe10a6d8d5) {
    var_f5661efe10a6d8d5 = 1;
  }

  startpos = self.origin;
  endpos = var_f5661efe10a6d8d5 ? getclosestpointonnavmesh(var_56217c131fbd83ea, self, 0, 0, 1, var_42223ea0267b3e2b) : var_56217c131fbd83ea;
  var_3814ea19631a512f = function_18387330678e0c20(startpos, endpos);

  if(var_3814ea19631a512f) {
    endpos = var_f5661efe10a6d8d5 ? getclosestpointonnavmesh(var_3814ea19631a512f, self, 0, 0, 1, var_42223ea0267b3e2b) : var_3814ea19631a512f;
  }

  ground_pos = function_3fe38741460a4a49(endpos);

  if(ground_pos) {
    if(getdvarint(@ "hash_3dd403fb3de0b6a5", 0) == 1) {
      thread function_173dc5404559527c();
    }

    if(getdvarint(@ "hash_bb49dee0383c2cf", 0) == 1) {
      capsule = self getcollision("<dev string:xdc>");
      playerradius = capsule.capsule_radius;
      var_75f1cb4221b1e78b = getdvarfloat(@ "hash_df22bb83f8bd77a8", 50);
      var_f82ce0e9683c213e = getdvarfloat(@ "hash_8fa8f2a740a5123d", 500);
      sphere(endpos + var_75f1cb4221b1e78b * (0, 0, 1), 1, (0, 1, 1), 1, 400);
      line(endpos + var_75f1cb4221b1e78b * (0, 0, 1), endpos - var_f82ce0e9683c213e * 2 * (0, 0, 1), (1, 0, 1), 1, 1, 400);
      sphere(endpos - var_f82ce0e9683c213e * (0, 0, 1), 1, (0, 1, 1), 1, 400);
      sphere(ground_pos, playerradius, (0, 0, 1), 1, 400);
      sphere(endpos, playerradius, (0, 1, 0), 1, 400);
    }
  } else {
    if(isPlayer(self)) {
      function_9b0065d6803f0742(self, &"hash_d4b2cd6a21eea6a");
    }

    return;
  }

  if(isagent(self)) {
    assert(isDefined(var_2d0ab720d9af4c9d.var_a140402d90c7afff));
    self forceteleport(ground_pos, self.angles, var_2d0ab720d9af4c9d.var_a140402d90c7afff, 1);
    self dontinterpolate();
  } else {
    self setOrigin(ground_pos);
  }

  waitframe();
  function_9f6dbd4d3be549da(startpos, ground_pos);
  function_453f7f4cdee3edfa(startpos, ground_pos);
}

function private function_9f6dbd4d3be549da(start_pos, end_pos) {
  utility::callsharedfunc("super_teleport", #"hash_548a96a46473e85f", {
    #end_pos: end_pos, #start_pos: start_pos
  });
}

function private function_25bbde846342f300() {
  self notify("225658f5c35f76ec");
  self endon("225658f5c35f76ec");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!self.var_4351894026b8ad18.var_64d2f0b4cddd6600) {
    return;
  }

  ai::function_924749876ac28aae("super_teleport", 1);

  if(self.var_4351894026b8ad18.var_c0f8266854da989d) {
    thread Active_Camo::function_32ebebc1e0f4707f();
  }

  wait self.var_4351894026b8ad18.var_1427d0c97674adc3;
  ai::function_924749876ac28aae("super_teleport", 0);

  if(self.var_4351894026b8ad18.var_c0f8266854da989d) {
    thread Active_Camo::function_f16b8461b9bade83();
  }
}

function private function_7df9666e6f0f41f8(startpos, endpos) {
  contents = physics_createcontents(["physicscontents_trigger"]);
  return physics_raycast(startpos, endpos, contents, undefined, 0, "physicsquery_all");
}

function private function_18387330678e0c20(startpos, endpos) {
  hitresult = function_7df9666e6f0f41f8(startpos, endpos);

  foreach(var_76cb1c25df2eca09 in hitresult) {
    entity = var_76cb1c25df2eca09["entity"];

    if(!entity) {
      continue;
    }

    if(entity.script_noteworthy == "no_teleport") {
      return getgroundposition(var_76cb1c25df2eca09["position"], 1);
    }
  }
}

function private function_453f7f4cdee3edfa(startpos, endpos) {
  hitresult = function_7df9666e6f0f41f8(startpos, endpos);

  foreach(var_76cb1c25df2eca09 in hitresult) {
    if(var_76cb1c25df2eca09["entity"]) {
      entity = var_76cb1c25df2eca09["entity"];

      if(entity.script_noteworthy == "no_teleport") {
        assertmsg("<dev string:xe2>" + entity.name + "<dev string:xec>" + "<dev string:xff>" + "<dev string:x10b>");
        return;
      }

      entity notify(#"trigger", self);
      continue;
    }

    if(var_76cb1c25df2eca09["noentvolume"]) {
      volume = var_76cb1c25df2eca09["noentvolume"];
      volume notify(#"trigger", self);
    }
  }
}

function private function_416c02fb0f690fca() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.falldamageprotection = 1;
  wait self.var_4351894026b8ad18.var_db956f760bc36830;
  self.falldamageprotection = 0;
}

function private function_eb2a579d22bbc41d(overlayasset) {
  utility::callsharedfunc(#"fullscreenfx", #"hash_382df7654f0561bd", {
    #postfxbundlename: overlayasset
  }, 1, 1);
}

function private function_4273846c3c0bc9ba(overlayasset) {
  utility::callsharedfunc(#"fullscreenfx", #"hash_494b07757cd511a5", {
    #postfxbundlename: overlayasset
  });
}

function private function_44fb742853607576(fromdeath, attacker) {
  self notify(#"hash_9c08d5f252cee90d");
  self freezecontrols(0);
  function_9d216e0a4cc27ddf();
  self.var_7e640f474fd755ae = undefined;
}

function private function_9d216e0a4cc27ddf() {
  if(self.var_4351894026b8ad18.var_febcce0e80842c16.partname && self.var_4351894026b8ad18.var_febcce0e80842c16.var_3282d6044bee2830) {
    self setscriptablepartstate(self.var_4351894026b8ad18.var_febcce0e80842c16.partname, self.var_4351894026b8ad18.var_febcce0e80842c16.var_3282d6044bee2830);
  }
}

function private onplayerspawned(params) {
  function_44fb742853607576();
}

function private onplayerdeath(params) {
  if(!isPlayer(params.eattacker)) {
    return;
  }

  if(!isDefined(params.eattacker.var_e3481f14200a6c7d)) {
    return;
  }

  staticdata = level.superglobals.staticsuperdata["super_teleport"];

  if(!isDefined(staticdata)) {
    return;
  }

  bundle = staticdata.bundle;

  if(!isDefined(bundle)) {
    return;
  }

  if(!isDefined(bundle.teleportdata)) {
    return;
  }

  var_56bce9257505bb68 = gettime() - params.eattacker.var_e3481f14200a6c7d;
  var_73e040f97dfad343 = (bundle.teleportdata.var_73e040f97dfad343 ?? 3) * 1000;

  if(var_56bce9257505bb68 <= var_73e040f97dfad343) {
    params.eattacker points::doscoreevent(#"super_teleport_kill");
  }
}

function private onplayerdisconnect(params) {
  function_44fb742853607576();
}

function private function_173dc5404559527c() {
  self endon(#"hash_9c08d5f252cee90d");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_78396cd6dac6797 = 120;
  var_7869a900a62ca77e = 50;
  var_290ba0b087973044 = 100;
  damageamount = 250;
  earthquakescale = 0.4;
  var_cdcf53282586a036 = 0.5;
  earthquakeradius = 120;
  self radiusdamage(self.origin, var_290ba0b087973044, damageamount, damageamount, self, "MOD_EXPLOSIVE");
  physicsexplosionsphere(self.origin, var_78396cd6dac6797, var_290ba0b087973044, 1);

  sphere(self.origin, var_78396cd6dac6797, (1, 1, 1), 1, 200);

  potentialtargets = utility::function_f754506ecfae9afb(self.origin, var_78396cd6dac6797, undefined, var_7869a900a62ca77e, 0);

  if(!isDefined(potentialtargets)) {
    return;
  }

  var_24f3cafb643a7aed = 0;

  foreach(ent in potentialtargets) {
    if(!isalive(ent) || ent.team == self.team) {
      continue;
    }

    var_24f3cafb643a7aed = 1;
  }

  if(var_24f3cafb643a7aed) {
    earthquake(earthquakescale, var_cdcf53282586a036, self.origin, earthquakeradius);
  }
}

function private function_80a24a48ee0e1684(var_4b99dee09acac8e) {
  if(isDefined(var_4b99dee09acac8e)) {
    tiernumber = namespace_56c17948148b183f::function_93ea8042dfa88681();
    return (var_4b99dee09acac8e >= tiernumber);
  }

  return true;
}

function private function_b6780d5f0b557b4c(ent) {
  var_f5d7d7fcbf4c51b8 = ent.origin - self.origin;
  var_f5d7d7fcbf4c51b8 = vectorNormalize(var_f5d7d7fcbf4c51b8);
  return var_f5d7d7fcbf4c51b8;
}

function function_fecaa5985cc1ba5f() {
  return function_91b0ee4ecf97a530();
}

function function_c33d160170c4d03(location) {
  assert(isagent(self));
  return function_3fe38741460a4a49(location);
}

function function_39fb9b6876d9527d(var_56217c131fbd83ea, var_a9439e2cf5e4b13d) {
  assert(isagent(self));
  var_2d0ab720d9af4c9d = {
    #var_a9439e2cf5e4b13d: var_a9439e2cf5e4b13d, #var_f5661efe10a6d8d5: 1, #var_a140402d90c7afff: 10000
  };
  function_74807152cbcc81c(var_56217c131fbd83ea, var_2d0ab720d9af4c9d);
}

function function_29441fcf4c563596() {
  if(isPlayer(self) && self.var_e3481f14200a6c7d) {
    if(gettime() - self.var_e3481f14200a6c7d < 1000) {
      return true;
    }
  }

  return false;
}