/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6d3c1ad56e1b625d.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using script_208a12cbcccbfa63;
#using scripts\mp\interaction.gsc;
#using script_44d041e3f6378fc4;
#using scripts\mp\shadow_rift_common.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\hud_util;
#using scripts\mp\outofbounds;
#using scripts\mp\supers;

#namespace shadow_break;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  var_1987c7099916574e = supers_mp::function_5ffd3dfa9cc1e8de("super_shadow_break");

  if(!var_1987c7099916574e) {
    return;
  }

  level callback::add(#"on_ai_killed", &function_169d1ccb4f276163);
  level callback::add(#"player_death", &function_169d1ccb4f276163);
  var_8dfd54391863af7e = ["shadow_break_dot_damage_hit": var_1987c7099916574e.var_760fb430bcfde58e, "shadow_break_special_impact_fx": var_1987c7099916574e.var_c71aca4d7c07cae3, "shadow_break_teleport_trail": var_1987c7099916574e.var_3f79173a34ea6faa, "shadow_break_warp_air_fx": var_1987c7099916574e.var_13a8d5204da27653, "shadow_break_warp_ground_fx": var_1987c7099916574e.var_3f026a0850bf565c];
  namespace_6aaa7d28b5034da8::load_fx(var_8dfd54391863af7e);
  supers_mp::function_48aaa60b2ce7b8a1("super_shadow_break", undefined, undefined, &begin_use, &function_42b8ffb39222aa83);
  disconnect_event_aggregator::function_f460203966e88ab0(&function_afb772a4db682a6c);
}

function private function_afb772a4db682a6c(player) {}

function private begin_use() {
  var_1987c7099916574e = supers_mp::function_5ffd3dfa9cc1e8de("super_shadow_break");
  assert(isDefined(var_1987c7099916574e), "<dev string:x24>");

  if(!function_61ba81c33c6e9524()) {
    return false;
  }

  var_9014f1d8e7bc7b9e = namespace_9d8e359c3b1041e5::getsuperweaponsharedfunc("super_shadow_break");
  var_92833472b674c242 = function_9176a79ef0421ec3(var_1987c7099916574e, self.origin);

  if(!var_92833472b674c242) {
    return false;
  }

  var_6a188e30b2349ea1 = function_7d4cbec6461c98d();
  var_846f2b7bec7a0035 = utility::callsharedfunc("super_shadow_break", #"hash_fdc83a83ca08d8d0");
  function_824cd260a73affad(var_6a188e30b2349ea1, var_1987c7099916574e, var_92833472b674c242, var_9014f1d8e7bc7b9e, var_846f2b7bec7a0035);
  var_fced992fa1f41189 = var_1987c7099916574e.usetime * 1000;

  if(getdvarint(@ "hash_5c583fb610051f12", 0)) {
    sphere(var_92833472b674c242, function_452ff650cb6aeb8d(var_1987c7099916574e), (1, 0, 0), 1, int(var_fced992fa1f41189 * 0.001 / level.framedurationseconds));
  }

  function_6af07300f43fb5da(var_1987c7099916574e, var_fced992fa1f41189, var_92833472b674c242, var_9014f1d8e7bc7b9e, var_6a188e30b2349ea1);
  thread function_43b6168dd9e55c19(var_92833472b674c242, function_452ff650cb6aeb8d(var_1987c7099916574e));

  if(var_1987c7099916574e.var_9113ee8655ab2e8f.var_dc024082f1dcc55) {
    var_2ab9ed5f59c446f4 = hud_util::function_cd054751d2d5b5c5(var_1987c7099916574e.var_9113ee8655ab2e8f.var_dc024082f1dcc55);
    var_2ab9ed5f59c446f4 thread hud_util::function_d69ae82e9a4716aa(self, var_1987c7099916574e.var_9113ee8655ab2e8f.var_6d4142ef4a0d61ff ?? 0, var_1987c7099916574e.var_9113ee8655ab2e8f.var_f91136c05c56c867 ?? 0, var_1987c7099916574e.var_9113ee8655ab2e8f.fadeoutduration ?? 0, 1);
  }

  if(var_1987c7099916574e.var_8b9eade13fbfb044) {
    assert(!callback::exists(#"hash_c01295ba6fceedef", &cancel));
    callback::add(#"hash_c01295ba6fceedef", &cancel);
  }

  return true;
}

function private function_61ba81c33c6e9524() {
  if(!self isonground()) {
    return false;
  }

  return true;
}

function private cancel(params) {
  assert(self.var_835d0ded06aa3f49, "<dev string:x80>");
  self.var_835d0ded06aa3f49 namespace_6aaa7d28b5034da8::function_69287c66c1bbed9b();
  supers_mp::reducesuperusepercent(1);
}

function private function_f51f8817f81e3689(var_1987c7099916574e) {
  if(!isalive(self)) {
    return;
  }

  var_f69199bb7f53cef8 = var_1987c7099916574e.var_8ae79b73be63644c;

  if(var_f69199bb7f53cef8) {
    self setscriptablepartstate(var_f69199bb7f53cef8, #"off", 0);
  }
}

function private function_666e9effcbd58be0(var_1987c7099916574e) {
  var_f69199bb7f53cef8 = var_1987c7099916574e.var_8ae79b73be63644c;
  var_2f4bd97fdfdf6ade = var_1987c7099916574e.var_788285949dd3c600;

  if(var_f69199bb7f53cef8 && var_2f4bd97fdfdf6ade) {
    self setscriptablepartstate(var_f69199bb7f53cef8, var_2f4bd97fdfdf6ade);
  }
}

function private function_824cd260a73affad(var_6a188e30b2349ea1, var_1987c7099916574e, origin, var_9014f1d8e7bc7b9e, var_846f2b7bec7a0035) {
  assert(!self.var_835d0ded06aa3f49, "<dev string:xd8>");
  self.var_835d0ded06aa3f49 = namespace_6aaa7d28b5034da8::function_259eadb8cbb1422f(origin, (0, 0, 0), self, 0, 0, 0, 0, var_9014f1d8e7bc7b9e, undefined, var_6a188e30b2349ea1);
  function_666e9effcbd58be0(var_1987c7099916574e);
  var_836e02b5a3131c17 = utility::callsharedfunc("super_shadow_break", #"hash_a180efbdefec2fb5");

  if(var_836e02b5a3131c17) {
    if(function_ffc3fd87196b69b3()) {
      thread function_cab5585ec0a4cfe1(var_836e02b5a3131c17, self.var_835d0ded06aa3f49, var_1987c7099916574e);
    } else {
      function_641ecec13382d3ff(var_836e02b5a3131c17, self.var_835d0ded06aa3f49);
    }
  }

  if(var_846f2b7bec7a0035) {
    function_457571f05301cfe8(var_846f2b7bec7a0035, origin, var_9014f1d8e7bc7b9e, var_1987c7099916574e);
  }
}

function private function_641ecec13382d3ff(var_836e02b5a3131c17, var_96e16b98257eeabf) {
  var_5514408904c733f8 = var_96e16b98257eeabf.vortex;
  assert(var_5514408904c733f8);
  var_5514408904c733f8.owner = self;
  var_5514408904c733f8.var_fe57973d0e2c3652 = function_7af9daf4e3e7f7f2(var_836e02b5a3131c17);
  var_5514408904c733f8 setscriptablepartstate(#"interact", #"usable");
  var_5514408904c733f8 function_7653c765b6c7b815();
  squadmates = squad_utility::getsquadmembers(self.team, 1);

  foreach(player in squadmates) {
    var_5514408904c733f8 enablescriptableplayeruse(player);
  }

  interaction::function_2558ae94964fd952(var_5514408904c733f8, &function_e9e7e66ea944febd);
  var_96e16b98257eeabf.interaction = 1;
}

function private function_ffc3fd87196b69b3() {
  dvar_value = getdvarint(@ "hash_20156213e16e62cf", 1);
  return dvar_value == 1;
}

function private function_cab5585ec0a4cfe1(var_836e02b5a3131c17, var_96e16b98257eeabf, var_1987c7099916574e) {
  var_5514408904c733f8 = var_96e16b98257eeabf.vortex;
  assert(var_5514408904c733f8);
  var_5514408904c733f8.owner = self;
  var_5514408904c733f8.var_fe57973d0e2c3652 = function_7af9daf4e3e7f7f2(var_836e02b5a3131c17);
  distance = var_836e02b5a3131c17.var_abe7fba23e36da55;
  height = var_836e02b5a3131c17.var_b253ab2de9e9a305;
  assert(distance > 0, "<dev string:x13e>");
  assert(height > 0, "<dev string:x188>");
  var_5514408904c733f8.trigger = spawn("trigger_radius", var_96e16b98257eeabf.origin, 0, distance, height);
  var_96e16b98257eeabf.interaction = 1;

  duration = var_1987c7099916574e.usetime;
  cylinder(var_96e16b98257eeabf.origin, var_96e16b98257eeabf.origin + (0, 0, height), distance, (1, 0, 0), 1, int(duration / level.framedurationseconds));

  payload = {
    #var_5514408904c733f8: var_5514408904c733f8, #owner: self
  };
  trigger::makeenterexittrigger(var_5514408904c733f8.trigger, &function_387c01180f655e01, undefined, undefined, undefined, &function_b68181ed23c40975, payload);
  var_af5c76996dfbf298 = var_836e02b5a3131c17.var_97657c3f9690ba18;
  var_44625d90540796e4 = var_836e02b5a3131c17.var_42308b4598c33164;

  if(var_af5c76996dfbf298 && var_44625d90540796e4) {
    var_5514408904c733f8 setscriptablepartstate(var_44625d90540796e4, var_af5c76996dfbf298);
  }
}

function private function_b68181ed23c40975(ent, trigger, payload) {
  if(!isPlayer(ent)) {
    return true;
  }

  owner = payload.owner;

  if(!squad_utility::function_6a77a8d0f8eb25b5(owner, ent)) {
    return true;
  }

  if(ent.var_5caa2f40ab40f79) {
    return true;
  }

  return false;
}

function private function_387c01180f655e01(ent, trigger, payload) {
  var_5514408904c733f8 = payload.var_5514408904c733f8;
  var_5514408904c733f8 thread function_e9e7e66ea944febd(ent);
}

function private function_7af9daf4e3e7f7f2(var_836e02b5a3131c17) {
  return {
    #fx: {
      #var_ef70ce6b97d70fdb: var_836e02b5a3131c17.var_e563b07b0abdc68e, #var_e50e4b0f3f98ae80: var_836e02b5a3131c17.var_98bbc540a20bdef3, #partname: var_836e02b5a3131c17.scriptablepartname
    }, #fov: {
      #var_df98c2109d367f6c: var_836e02b5a3131c17.var_19abb9f9fe11422d, #var_ade6b2dc8efaaef: var_836e02b5a3131c17.var_4e6445fce7deec45, #var_982f049e655990c9: var_836e02b5a3131c17.var_f05410d0a0682850, #var_f2f22d9149e9fd5c: var_836e02b5a3131c17.var_711385a67f4f5a30
    }, #delay: var_836e02b5a3131c17.var_44c84d5e4144e704, #height: var_836e02b5a3131c17.teleportheight
  };
}

function private function_2be557503ba4a710() {
  var_5514408904c733f8 = self.var_835d0ded06aa3f49.vortex;
  assert(var_5514408904c733f8);
  var_5514408904c733f8 setscriptablepartstate(#"interact", #"unusable");
  var_5514408904c733f8 function_7653c765b6c7b815();

  if(var_5514408904c733f8.trigger) {
    var_5514408904c733f8.trigger delete();
  }
}

function private function_e9e7e66ea944febd(player) {
  vortex = self;

  if(!isPlayer(player)) {
    return;
  }

  if(!isDefined(vortex.owner)) {
    return;
  }

  if(player.var_5caa2f40ab40f79) {
    return;
  }

  teleport_height = vortex.var_fe57973d0e2c3652.height;
  var_d6e9f8613c8c1ef5 = self.origin + (0, 0, teleport_height);
  contents = physics_createcontents(["physicscontents_playerclip"]);
  hitresult = physics_raycast(self.origin, var_d6e9f8613c8c1ef5, contents, undefined, 0, "physicsquery_all");

  if(hitresult.size > 0) {
    function_9b0065d6803f0742(player, &"hash_d4b2cd6a21eea6a");
    return;
  }

  var_66dabc5048809725 = vortex.var_fe57973d0e2c3652.fx;

  if(var_66dabc5048809725.partname && var_66dabc5048809725.var_e50e4b0f3f98ae80) {
    player setscriptablepartstate(var_66dabc5048809725.partname, var_66dabc5048809725.var_e50e4b0f3f98ae80);
  }

  player thread function_9acbc1d2dc914b5c(vortex.var_fe57973d0e2c3652);
  player.var_5caa2f40ab40f79 = 1;
  var_7de55bbc9fa0892d = vortex.var_fe57973d0e2c3652.delay;

  if(var_7de55bbc9fa0892d) {
    wait var_7de55bbc9fa0892d;
  }

  player setOrigin(var_d6e9f8613c8c1ef5);
  player skydive_setdeploymentstatus(1);
  player skydive_deployparachute();

  if(var_66dabc5048809725.partname && var_66dabc5048809725.var_ef70ce6b97d70fdb) {
    player setscriptablepartstate(var_66dabc5048809725.partname, var_66dabc5048809725.var_ef70ce6b97d70fdb);
  }

  player.var_5caa2f40ab40f79 = 0;
}

function private function_9acbc1d2dc914b5c(var_61457431556687c4) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  fov = var_61457431556687c4.fov;
  delay = var_61457431556687c4.delay;

  if(!fov || !delay) {
    return;
  }

  var_beb5e69dd84d9931 = getdvarfloat(@ "cg_targetbasefov", 65);
  self lerpfov(fov.var_ade6b2dc8efaaef, fov.var_df98c2109d367f6c);
  wait fov.var_df98c2109d367f6c;
  self lerpfov(fov.var_f2f22d9149e9fd5c, fov.var_982f049e655990c9);
  wait delay - fov.var_df98c2109d367f6c;
  self lerpfov(var_beb5e69dd84d9931, fov.var_982f049e655990c9);
}

function private function_457571f05301cfe8(var_846f2b7bec7a0035, var_92833472b674c242, var_9014f1d8e7bc7b9e, var_1987c7099916574e) {
  var_96e16b98257eeabf = {
    #var_f5087d70f1b7e827: var_1987c7099916574e.shadowbreakdamagetype ?? "MOD_UNKNOWN", #var_80d8746f96740494: var_846f2b7bec7a0035.var_e71d288804f74563, #var_9fda953f6a78a6e9: var_846f2b7bec7a0035.var_afa1292b0d50210a, #var_69a6c84e9f55233f: "super_shadow_break", #var_2a910b69b3bb40ff: &namespace_56c17948148b183f::function_93ea8042dfa88681, #var_1e10035c05af2275: var_846f2b7bec7a0035.var_d96a6d2b1d7ef957, #var_8c067c10e669edaa: var_846f2b7bec7a0035.var_4d7b7bc1f5299574, #var_675add54f325c39d: var_846f2b7bec7a0035.radius, #var_72a90f364689c62e: var_1987c7099916574e.usetime
  };
  level thread namespace_6aaa7d28b5034da8::function_3eadf2eaa292354(self, var_92833472b674c242, (0, 0, 0), undefined, undefined, var_96e16b98257eeabf, var_9014f1d8e7bc7b9e, undefined, undefined);
}

function private function_e97aed70b407e912(var_e66b1c4777199e5) {
  return utility::callsharedfunc(#"player", #"playersareenemies", self, var_e66b1c4777199e5) && !var_e66b1c4777199e5 vehicle::is_in_vehicle();
}

function private function_c5d95ddef4b880e1(var_d70e6a86b0b3767e) {
  return utility::callsharedfunc(#"player", #"playersareenemies", self, var_d70e6a86b0b3767e) && !var_d70e6a86b0b3767e.ridingvehicle && !var_d70e6a86b0b3767e.immune && !zombie_utils::function_bf1464d09f4e4b40();
}

function private function_757c395aa58c4c6c(origin, radius) {
  return getaiarrayinradius(origin, radius);
}

function private function_c0de9120279ed23c(origin, radius) {
  return getplayersinradius(origin, radius);
}

function private function_6af07300f43fb5da(var_1987c7099916574e, duration_ms, origin, weapon, var_6a188e30b2349ea1) {
  if(!isDefined(self.var_4b2c92a85825c7a7)) {
    self.var_4b2c92a85825c7a7 = [];
  }

  var_dbf68f32b2274fb5 = utility::callsharedfunc("super_shadow_break", #"hash_ad810e4e9a8ee69b") ?? 1;
  thread function_2ab1a1919426d5ce(var_1987c7099916574e, duration_ms, origin, var_1987c7099916574e.var_4141b4bb7f3a7ad3, var_1987c7099916574e.var_81901bf3795ecbbb, weapon, var_6a188e30b2349ea1, &function_757c395aa58c4c6c, &function_c5d95ddef4b880e1);
  thread function_2ab1a1919426d5ce(var_1987c7099916574e, duration_ms, origin, var_1987c7099916574e.var_4f28b247b3de0824, var_1987c7099916574e.var_1c4ed87072a030dc, weapon, var_6a188e30b2349ea1, &function_c0de9120279ed23c, &function_e97aed70b407e912);
  thread function_2ab1a1919426d5ce(var_1987c7099916574e, duration_ms, origin, var_1987c7099916574e.var_64be34588b64d4cf, var_1987c7099916574e.var_df8fec74558f1e27 * var_dbf68f32b2274fb5, weapon, var_6a188e30b2349ea1, &function_58ec2d2f2ecbcddb);
}

function private function_43b6168dd9e55c19(var_92833472b674c242, search_radius) {
  self notify(#"hash_8df0bc2b6cac618e");
  self endon(#"hash_8df0bc2b6cac618e");
  level endon(#"game_ended");
  self endon(#"hash_fd83424fb4940dcb");

  while(true) {
    var_9948bbe3554ab7fa = utility::waittill_notify_or_timeout_return("disconnect", 0.1);

    if(var_9948bbe3554ab7fa != "timeout") {
      function_42b8ffb39222aa83();
      break;
    }

    function_146063a68731c4a4(var_92833472b674c242, search_radius);
  }
}

function private function_42b8ffb39222aa83(fromdeath, attacker) {
  function_d56b425f52a4f462();
  var_1987c7099916574e = supers_mp::function_5ffd3dfa9cc1e8de("super_shadow_break");
  function_f51f8817f81e3689(var_1987c7099916574e);
  self notify(#"hash_fd83424fb4940dcb");

  if(self.var_835d0ded06aa3f49.interaction) {
    function_2be557503ba4a710();
  }

  self.var_4b2c92a85825c7a7 = undefined;
  self.var_835d0ded06aa3f49 = undefined;

  if(var_1987c7099916574e.var_8b9eade13fbfb044) {
    assert(callback::exists(#"hash_c01295ba6fceedef", &cancel));
    callback::remove(#"hash_c01295ba6fceedef", &cancel);
  }
}

function private function_7d4cbec6461c98d() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_shadow_break");
  var_31389415574c377f = {
    #var_f032212aab7d207b: 1, #var_2a910b69b3bb40ff: &namespace_56c17948148b183f::function_93ea8042dfa88681, #var_4ffaa10c855d8342: 1, #var_31dfe1fbbd9a619d: bundle.var_faeb5f659292390, #var_f5087d70f1b7e827: bundle.shadowbreakdamagetype ?? "MOD_UNKNOWN", #var_8aa959f473df5188: bundle.var_46d0015821b8153d ?? 0, #var_cffd95997102c756: bundle.var_9a7cf26c2ddf649b ?? 0, #var_33a64f87796575e0: bundle.var_eb30e848142cf55f ?? 0, #var_ce0fea5da8881e40: bundle.var_73ce837f654b45f7 ?? 0, #var_e3fd399dcc0598da: bundle.var_a9bde03870c14535 ? &function_b122cd15e5ff4f85 : undefined, #var_f85a69b9c91db75c: bundle.var_dd9fbb77ee570fa, #var_6e746602bc0b018: bundle.var_8cee35bb13a90e07, #var_7e920a3a1c9817ff: 1, #var_9ea8fb6ead11365d: &function_f1b7525beb8d5a71, #var_1727c27c7fb52001: bundle.var_ce354d9e022f2b90 ?? 0, #var_2101e57676b23dff: bundle.var_6be9720356a07814, #var_b021334587371013: bundle.var_bc745b07e4a39764, #var_72a90f364689c62e: bundle.usetime, #var_e085937a3498110c: "shadow_break_teleport_trail", #var_224f265fd5efc9ff: "shadow_break_special_impact_fx", #var_75653cbca1a6c623: "shadow_break_warp_air_fx", #var_ea11f196c7e0e9a4: "shadow_break_warp_ground_fx", #var_6b095645e9b1c002: 0, #var_689497f14fbdff16: bundle.var_77f1d9eb1bf83f43 ?? 0, #var_349d07d5a721454c: 1, #var_9aac268dc1b55d9b: bundle.var_c0fd46ececa7fafb ?? 0, #teleportdistance: 0, #var_545df25427f28e6f: 0, #var_16689710f73bec72: 0, #var_20baf5221f9d6a68: bundle.var_5e8f85402f9bbf89 ?? 0, #var_20de0b221fc3e282: bundle.var_5e6c97402f759f67 ?? 0, #var_e20efab7b51bd48c: bundle.var_34b9d3824b6d5c4c ?? 0, #var_777af2c647c3599e: function_452ff650cb6aeb8d(bundle), #var_b2dd3f86af2d2115: bundle.var_75c72db548aa9239 ?? 0, #scriptable: bundle.shadowbreakscriptable ?? "ammomod_proc_shadow_vortex"};
  return var_31389415574c377f;
}

function private function_2ab1a1919426d5ce(var_1987c7099916574e, duration_ms, origin, var_b3f9a15996bb1d7d, var_cdb4b38b10e215cd, weapon, var_6a188e30b2349ea1, var_72a857be791dda92, var_5a3af0317bc8c03) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_fd83424fb4940dcb");
  search_radius = function_452ff650cb6aeb8d(var_1987c7099916574e);
  end_time_ms = gettime() + duration_ms;

  while(end_time_ms >= gettime()) {
    wait var_b3f9a15996bb1d7d;

    if(end_time_ms < gettime()) {
      break;
    }

    nearby_targets = self[[var_72a857be791dda92]](origin, search_radius);

    foreach(entity in nearby_targets) {
      if(var_5a3af0317bc8c03 && !self[[var_5a3af0317bc8c03]](entity)) {
        continue;
      }

      function_1cd558f5ee1691d4(entity, var_cdb4b38b10e215cd, weapon, var_1987c7099916574e, var_6a188e30b2349ea1);
    }
  }
}

function private function_b122cd15e5ff4f85(target_entity, target_scriptable, vortex, var_6a188e30b2349ea1) {
  target = target_entity ?? target_scriptable;
  var_86e0013705e6bfc5 = isai(target) || isPlayer(target) ? target getEye() : target.origin;
  var_85763ab5192d21ac = (0, 0, var_6a188e30b2349ea1.var_ce0fea5da8881e40);
  contents = trace::create_default_contents(1) - trace::function_bbd81e56529ef225();
  var_617f2876f4b4344e = [target_entity];
  var_f2716b310a97eb1d = function_ed493f19c9f2846c(target_entity);

  if(var_f2716b310a97eb1d) {
    var_617f2876f4b4344e = arraycombine(var_617f2876f4b4344e, var_f2716b310a97eb1d);
  }

  var_1588a520ea41a591 = trace::ray_trace(var_86e0013705e6bfc5, vortex.origin + var_85763ab5192d21ac, var_617f2876f4b4344e, contents, undefined, undefined, undefined, target_scriptable, self.team);
  return var_1588a520ea41a591["fraction"] == 1;
}

function private function_407685630f91fa62(entity) {
  return entity && entity.subclass == #"dawg";
}

function private function_ed493f19c9f2846c(target_entity) {
  var_f2716b310a97eb1d = [];

  if(function_407685630f91fa62(target_entity)) {
    turret = target_entity.turret;

    if(turret) {
      var_f2716b310a97eb1d = arraycombineunique(var_f2716b310a97eb1d, [turret]);
    }
  }

  return var_f2716b310a97eb1d;
}

function private function_404e6f4bc62584b4(target_entity, target_scriptable, var_6a188e30b2349ea1) {
  assert(self.var_835d0ded06aa3f49);
  target = target_entity ?? target_scriptable;
  return (!target.var_d82747ac6d877424 || target.var_d82747ac6d877424 == self) && function_b122cd15e5ff4f85(target_entity, target_scriptable, self.var_835d0ded06aa3f49, var_6a188e30b2349ea1) && !target.var_fad926dc8ac76bc5 && !target ai::get_ignoreme();
}

function private function_c30c17c613e92c31(ent, var_1987c7099916574e, var_87dcc787aeed85dc, var_d336a6419dc47f5c) {
  if(var_87dcc787aeed85dc) {
    var_3e98315ce519724d = isPlayer(ent) || isagent(ent) ? var_1987c7099916574e.var_901b9de6207fc619 : var_1987c7099916574e.var_bb2a3ca324a3d796;

    if(var_3e98315ce519724d && ent tagexists(var_3e98315ce519724d)) {
      spawn_tag = var_3e98315ce519724d;
    }

    playFXOnTag(var_87dcc787aeed85dc, ent, spawn_tag ?? #"tag_origin");
  }

  if(var_d336a6419dc47f5c) {
    ent playSound(var_d336a6419dc47f5c);
  }
}

function private function_1edf16145b9c8aa9(ent, var_87dcc787aeed85dc, var_d336a6419dc47f5c) {
  if(var_87dcc787aeed85dc) {
    playFX(var_87dcc787aeed85dc, ent.origin);
  }

  if(var_d336a6419dc47f5c) {
    playsoundatpos(ent.origin, var_d336a6419dc47f5c);
  }
}

function private function_1cd558f5ee1691d4(ent, damage, weapon, var_1987c7099916574e, var_6a188e30b2349ea1) {
  if(isent(ent)) {
    target_entity = ent;
  } else if(ent.classname == "scriptable") {
    target_scriptable = ent;
  } else {
    assertmsg("<dev string:x1d0>");
    return;
  }

  if(!function_404e6f4bc62584b4(target_entity, target_scriptable, var_6a188e30b2349ea1)) {
    return;
  }

  self.var_4b2c92a85825c7a7 = arraycombineunique(self.var_4b2c92a85825c7a7, [ent]);
  ent.var_d82747ac6d877424 = self;
  var_87dcc787aeed85dc = utility::getfx("shadow_break_dot_damage_hit");
  damage_type = var_1987c7099916574e.shadowbreakdamagetype ?? "MOD_UNKNOWN";
  var_d336a6419dc47f5c = var_1987c7099916574e.var_5cd8e7bbc561ede7;

  if(target_entity) {
    function_c30c17c613e92c31(ent, var_1987c7099916574e, var_87dcc787aeed85dc, var_d336a6419dc47f5c);
    ent dodamage(damage, ent.origin, self, self, damage_type, weapon, "none", undefined, 1);
  } else if(target_scriptable) {
    function_1edf16145b9c8aa9(ent, var_87dcc787aeed85dc, var_d336a6419dc47f5c);
    ent scriptabledodamage(damage, self, self, undefined, undefined, damage_type, weapon);
  }

  if(var_1987c7099916574e.var_6be9720356a07814) {
    function_f1b7525beb8d5a71(ent, var_1987c7099916574e.var_6be9720356a07814, var_1987c7099916574e.var_ce354d9e022f2b90);
  }
}

function private function_146063a68731c4a4(origin, radius) {
  foreach(ent in self.var_4b2c92a85825c7a7) {
    if(isDefined(ent) && distancesquared(ent.origin, origin) > squared(radius)) {
      if(isalive(self)) {
        self.var_4b2c92a85825c7a7 = arrayremove(self.var_4b2c92a85825c7a7, ent);
      }

      ent.var_d82747ac6d877424 = undefined;
    }
  }
}

function private function_d56b425f52a4f462() {
  function_146063a68731c4a4((0, 0, 0), -1);
}

function private function_169d1ccb4f276163(params) {
  attacker = params.eattacker ?? params.attacker;

  if(!isDefined(attacker) || !isDefined(self.var_dd955bdd08bad92)) {
    return;
  }

  foreach(var_e76928d50416fbf3 in self.var_dd955bdd08bad92) {
    if(attacker != var_e76928d50416fbf3.attacker && var_e76928d50416fbf3.var_4276f1a61c2bfd70 >= gettime() && isalive(var_e76928d50416fbf3.attacker)) {
      assert(var_e76928d50416fbf3.var_db8955efdb797c70);

      if(var_e76928d50416fbf3.var_db8955efdb797c70) {
        var_e76928d50416fbf3.attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_e76928d50416fbf3.var_db8955efdb797c70);
      }
    }
  }

  self.var_dd955bdd08bad92 = undefined;
}

function private function_f1b7525beb8d5a71(ent, var_ea33cb2793f15299, var_68b7de129e07b5bf) {
  var_e76928d50416fbf3 = {
    #attacker: self, #var_4276f1a61c2bfd70: gettime() + var_68b7de129e07b5bf * 1000, #var_db8955efdb797c70: var_ea33cb2793f15299
  };
  ent.var_dd955bdd08bad92[self getentitynumber()] = var_e76928d50416fbf3;
}

function private function_58ec2d2f2ecbcddb(origin, radius) {
  killstreakarray = level.activekillstreaks;
  equipmentarray = [[level.getactiveequipmentarray]]();
  turrets = getEntArray("misc_turret", #classname);
  mines = weapon::function_3aafcaf7ff6dea9e();
  var_884b7eb044deece0 = level.aisentryturrets.spawnedturrets;
  var_39d723349679a97b = [];
  var_39d723349679a97b = arraycombineunique(var_39d723349679a97b, killstreakarray, equipmentarray, turrets, mines, var_884b7eb044deece0);
  var_8b55843332ef58bd = function_98d066e899de07f3(origin, radius, var_39d723349679a97b);
  return var_8b55843332ef58bd;
}

function private function_98d066e899de07f3(origin, radius, var_ee97a6b3551cbaf8) {
  radius_sq = radius * radius;
  var_3bb76653241dfeb9 = [];

  foreach(var_551a793df8743ea in var_ee97a6b3551cbaf8) {
    if(!utility::callsharedfunc(#"player", #"playersareenemies", self, var_551a793df8743ea)) {
      continue;
    }

    dist = distancesquared(origin, var_551a793df8743ea.origin);

    if(dist <= radius_sq) {
      var_3bb76653241dfeb9[var_3bb76653241dfeb9.size] = var_551a793df8743ea;
    }
  }

  return var_3bb76653241dfeb9;
}

function private function_452ff650cb6aeb8d(var_1987c7099916574e) {
  return var_1987c7099916574e.var_fa9138a88fa31eaa ?? 0;
}

function private function_9176a79ef0421ec3(var_1987c7099916574e, var_64a229a956be18a2) {
  if(!var_1987c7099916574e.var_dfaa9a2f86b6031f) {
    return var_64a229a956be18a2;
  }

  player_forward = anglesToForward(self getplayerangles(1));
  var_a90be86df0d73c17 = self getEye();
  var_2ceac83731b51b43 = var_a90be86df0d73c17 + player_forward * var_1987c7099916574e.var_dfaa9a2f86b6031f;
  var_499a89dac9f65e5a = trace::create_contents(0, 1, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 1);
  var_1588a520ea41a591 = trace::ray_trace(var_a90be86df0d73c17, var_2ceac83731b51b43, self, var_499a89dac9f65e5a, 0, 1, 1);
  var_109460261caa1aa5 = var_1987c7099916574e.var_f9baa99aa9267e67 ?? 0;

  if(var_1588a520ea41a591["fraction"] < 1) {
    var_5a32dd5646356dcd = var_1588a520ea41a591["normal"] * (var_109460261caa1aa5 + 15);
    var_2ceac83731b51b43 = var_1588a520ea41a591["position"] + var_5a32dd5646356dcd;
  } else if(var_109460261caa1aa5) {
    var_ffe7f32d3fb3096e = trace::sphere_trace(var_2ceac83731b51b43, var_2ceac83731b51b43, var_109460261caa1aa5, self, var_499a89dac9f65e5a, 0, 1);

    if(var_ffe7f32d3fb3096e["hittype"] != "hittype_none") {
      if(var_ffe7f32d3fb3096e["normal"] == (0, 0, -1)) {
        var_bd2ef4a675d91c67 = vectorNormalize(self.origin - var_ffe7f32d3fb3096e["position"]);
      }

      var_5a32dd5646356dcd = var_bd2ef4a675d91c67 * (var_109460261caa1aa5 + 15);
      var_2ceac83731b51b43 = var_ffe7f32d3fb3096e["shape_position"] + var_5a32dd5646356dcd;
    }
  }

  if(var_109460261caa1aa5) {
    var_ffe7f32d3fb3096e = trace::sphere_trace(var_2ceac83731b51b43, var_2ceac83731b51b43, var_109460261caa1aa5, self, var_499a89dac9f65e5a, 0, 1);

    if(var_ffe7f32d3fb3096e["hittype"] != "hittype_none") {
      return var_64a229a956be18a2;
    }
  }

  var_6eaf3577186eb6d7 = var_1987c7099916574e.var_2aecde8cdf3a963a;

  if(var_6eaf3577186eb6d7) {
    drop_end = var_2ceac83731b51b43 + (0, 0, var_6eaf3577186eb6d7);
    var_40994a84aeb8eba = utility::drop_to_ground(var_2ceac83731b51b43, 5, var_6eaf3577186eb6d7);

    if(var_40994a84aeb8eba == drop_end) {
      return var_64a229a956be18a2;
    }

    var_2ceac83731b51b43 = var_40994a84aeb8eba;
  }

  if(var_1987c7099916574e.var_9323e0853a239c5a) {
    var_ccfa2af346f600c4 = math::point_in_fov(var_2ceac83731b51b43);

    if(!var_ccfa2af346f600c4) {
      return var_64a229a956be18a2;
    }
  }

  if(var_1987c7099916574e.var_5d37147ea7cc0a16) {
    var_406e5e7ccfdd1c8f = trace::ray_trace(var_2ceac83731b51b43, var_2ceac83731b51b43 + (0, 0, var_1987c7099916574e.var_d80ca202a85a3298), self, var_499a89dac9f65e5a, 0, 1, 1);

    if(var_406e5e7ccfdd1c8f["fraction"] < 1) {
      return var_64a229a956be18a2;
    }
  }

  var_7aee24f83316d659 = outofbounds::ispointinoutofbounds(var_2ceac83731b51b43);
  var_bc5a5db3663e6268 = utility::ispointinwater(var_2ceac83731b51b43);
  var_b11cbfcc4f9a9229 = getwaterheightatlocation(var_2ceac83731b51b43);
  var_7f1335b8e9f5739c = var_1987c7099916574e.var_ba3582a05518b624 ?? 0;
  var_25e2ee65a85cdeac = var_bc5a5db3663e6268 && var_b11cbfcc4f9a9229 && var_b11cbfcc4f9a9229 - var_2ceac83731b51b43[2] > var_7f1335b8e9f5739c;

  if(var_7aee24f83316d659 || var_25e2ee65a85cdeac) {
    return var_64a229a956be18a2;
  }

  return var_2ceac83731b51b43;
}