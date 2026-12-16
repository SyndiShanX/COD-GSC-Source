/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_436886a63de79372.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;

#namespace namespace_da9b9485be27dd57;

function private autoexec __init__system__() {
  system::register(#"hash_c2438f19b02dcaab", undefined, undefined, &init);
}

function init() {
  level callback::add(#"player_weapon_change", &function_f0665845595f415b);
  level._effect["plasmagun_trail"] = [];
  level._effect["plasmagun_trail_pap"] = [];

  for(i = 0; i < 6; i++) {
    level._effect["plasmagun_trail"][i] = loadfxasset("vfx_jup_ob_gameplay_zm_weapons_zmb_dark_aether_plasma_hit_lvl" + i);
    level._effect["plasmagun_trail_pap"][i] = loadfxasset("vfx_jup_ob_gameplay_zm_weapons_zmb_dark_aether_plasma_hit_pap_lvl" + i);
  }

  level._effect["plasmagun_air_launch_explosion"] = loadfxasset("vfx_jup_ob_gameplay_zm_weapons_zmb_dark_aether_plasma_fiy_loop_camera_1p");
  level callback::add("on_zombie_ai_killed", &function_174f9ecb70db7898);
  var_3943160a1b032c37 = makeweapon("jup_la_plasmagun_mp");
  assert(isDefined(var_3943160a1b032c37.weaponcustomsettings), "<dev string:x24>");
  level.var_be039f8328019989 = var_3943160a1b032c37.weaponcustomsettings;
  level.var_c8f465d982d9413 = throttle::throttle_initialize("plasmagun_damage", 5, 0.05);
}

function function_f0665845595f415b(params) {
  if(!isDefined(params.weapon) || isbot(self)) {
    return;
  }

  if(params.weapon.basename == "jup_la_plasmagun_mp") {
    thread function_88a0612caea789f4();
    thread function_3106333c385f0699();
    thread function_ec92016700deafa2(params.weapon);
    thread function_90ab03c268d0f833();
    thread function_462729c6829c7c47(params.weapon);
  } else {
    self notify(#"hash_1a382afd769dfd34");
    self notify(#"hash_b3612db351d290d9");
    self notify(#"hash_25cefd647a339e06");
    self notify(#"hash_c78fc8c49770ecaf");
    utility::function_7c10ea82c1e305b8("PlasmaLauncherAmbientVFX", "off");
    self.var_e6a1d692cc44e815 = 0;
  }

  if(hasomnvar("ui_plasma_launcher_charge_time")) {
    var_dd6388d314818e53 = function_5cb2832230a593de();
    charge_time = var_dd6388d314818e53 ? 2 : 3;
    self setclientomnvar("ui_plasma_launcher_charge_time", charge_time);
  }
}

function private function_88a0612caea789f4() {
  self endon(#"death");
  self notify(#"hash_1a382afd769dfd34");
  self endon(#"hash_1a382afd769dfd34");

  while(true) {
    self waittill(#"hash_69562b0de38a064f", param);

    switch (param) {
      case 0:
        function_b2c83d2091cfe711();
        break;
      case 1:
        function_f6d1932414e98f6c();
        break;
      case 2:
        function_dbc1e4519f00dc1();
        break;
      default:
        break;
    }
  }
}

function private function_3106333c385f0699() {
  self endon(#"death");
  self notify(#"hash_b3612db351d290d9");
  self endon(#"hash_b3612db351d290d9");

  while(true) {
    self waittill(#"weapon_fired", objweapon);

    if(isDefined(objweapon) && objweapon.basename == "jup_la_plasmagun_mp") {
      if(self.var_307cf94605682d86 && isDefined(self.var_745ad09a6cb6ee01)) {
        thread function_37395268dd2975b3(objweapon);
      } else if(self.var_6b7516b1b93ba687 && isDefined(self.var_c43ce0bcf98b9936)) {
        function_6a96ab8b717bbaa8(objweapon);
      }

      self.var_9351bccb7fe0e1b3 = 1;
    }
  }
}

function private function_b2c83d2091cfe711() {
  val::set("plasma_charge", "mantle", 0);
  val::set("plasma_charge", "sprint", 0);
  val::set("plasma_charge", "equipment_primary", 0);
  val::set("plasma_charge", "equipment_secondary", 0);
  val::set("plasma_charge", "gesture", 0);
  paped = 0;
  state_name = "fire_charge";

  if(function_5cb2832230a593de() > 0) {
    paped = 1;
    state_name = "fire_charge_pap";
  }

  thread function_5e8584c85bdb696f(state_name, paped);

  if(hasomnvar("ui_plasma_launcher_light_color")) {
    self setclientomnvar("ui_plasma_launcher_light_color", 0);
  }

  utility::function_7c10ea82c1e305b8("PlasmaLauncherStates", state_name);
  self.var_745ad09a6cb6ee01 = gettime();
  self.var_307cf94605682d86 = 1;
  self.var_c43ce0bcf98b9936 = undefined;
  self.var_6b7516b1b93ba687 = 0;
  self.var_9351bccb7fe0e1b3 = 0;
  self notify(#"hash_a6991f682f9f5cf9");
}

function private function_f6d1932414e98f6c() {
  val::set("plasma_charge", "mantle", 0);
  val::set("plasma_charge", "sprint", 0);
  val::set("plasma_charge", "equipment_primary", 0);
  val::set("plasma_charge", "equipment_secondary", 0);
  val::set("plasma_charge", "gesture", 0);
  paped = 0;
  state_name = "launch_charge";

  if(function_5cb2832230a593de() > 0) {
    paped = 1;
    state_name = "launch_charge_pap";
  }

  thread function_5e8584c85bdb696f(state_name, paped);

  if(hasomnvar("ui_plasma_launcher_light_color")) {
    self setclientomnvar("ui_plasma_launcher_light_color", 1);
  }

  utility::function_7c10ea82c1e305b8("PlasmaLauncherStates", state_name);
  self.var_745ad09a6cb6ee01 = undefined;
  self.var_307cf94605682d86 = 0;
  self.var_c43ce0bcf98b9936 = gettime();
  self.var_6b7516b1b93ba687 = 1;
  self.var_9351bccb7fe0e1b3 = 0;
  self notify(#"hash_a6991f682f9f5cf9");
}

function private function_5e8584c85bdb696f(state_name, paped) {
  self endon(#"death");
  self notify(#"hash_c78fc8c49770ecaf");
  self endon(#"hash_c78fc8c49770ecaf");
  wait_time = 3;

  if(paped) {
    wait_time = 2;
  }

  msg = utility::waittill_any_timeout(wait_time + 0.1, "skydive_deployparachute");

  if(msg == "skydive_deployparachute") {
    function_dbc1e4519f00dc1();
  }

  if(utility::function_9f2c41c1dcc8c94("PlasmaLauncherStates", state_name)) {
    utility::function_7c10ea82c1e305b8("PlasmaLauncherStates", "off");
    thread function_462729c6829c7c47(self getcurrentweapon());
  }
}

function private function_dbc1e4519f00dc1() {
  val::set("plasma_charge", "mantle", 1);
  val::set("plasma_charge", "sprint", 1);
  val::set("plasma_charge", "equipment_primary", 1);
  val::set("plasma_charge", "equipment_secondary", 1);
  val::set("plasma_charge", "gesture", 1);

  if(self.var_9351bccb7fe0e1b3) {
    return;
  }

  if(hasomnvar("ui_plasma_launcher_light_color")) {
    self setclientomnvar("ui_plasma_launcher_light_color", 0);
  }

  utility::function_7c10ea82c1e305b8("PlasmaLauncherStates", "off");
  self.var_745ad09a6cb6ee01 = undefined;
  self.var_307cf94605682d86 = 0;
  self.var_c43ce0bcf98b9936 = undefined;
  self.var_6b7516b1b93ba687 = 0;
  thread function_462729c6829c7c47(self getcurrentweapon());
}

function private function_c6c6e2dcc957f1a1(var_9d057753e642107c, var_c789f2103624309e) {
  if(var_9d057753e642107c) {
    if(var_c789f2103624309e) {
      utility::function_7c10ea82c1e305b8("PlasmaLauncherStates", "weapon_launch_fired_full");
    } else {
      utility::function_7c10ea82c1e305b8("PlasmaLauncherStates", "weapon_launch_fired");
    }
  } else if(var_c789f2103624309e) {
    utility::function_7c10ea82c1e305b8("PlasmaLauncherStates", "weapon_fired_full");
  } else {
    utility::function_7c10ea82c1e305b8("PlasmaLauncherStates", "weapon_fired");
  }

  thread function_9c6c5eaa9653213a();
  thread function_462729c6829c7c47(self getcurrentweapon());
}

function private function_9c6c5eaa9653213a() {
  self endon(#"death");
  waitframe();
  utility::function_7c10ea82c1e305b8("PlasmaLauncherStates", "off");
}

function private function_90ab03c268d0f833() {
  self endon(#"death");
  self endon(#"hash_25cefd647a339e06");

  while(true) {
    result = utility::waittill_any_return("weapon_switch_started", "skydive_deployparachute", "weapon_switch_canceled", "offhand_end", "skydive_end");

    if(!isDefined(result)) {
      continue;
    }

    if(result == "weapon_switch_started" || result == "skydive_deployparachute") {
      self.var_e6a1d692cc44e815 = 1;
      continue;
    }

    self.var_e6a1d692cc44e815 = 0;
  }
}

function private function_ec92016700deafa2(current_weapon) {
  self endon(#"death");
  self notify(#"hash_25cefd647a339e06");
  self endon(#"hash_25cefd647a339e06");
  var_71809289cd25bfef = "off";

  if(!self.var_f659eb0640652044) {
    wait 1;
    self.var_f659eb0640652044 = 1;
  }

  while(true) {
    if(self.var_e6a1d692cc44e815) {
      fx_state = "off";
    } else {
      fx_state = "on";
    }

    if(fx_state != var_71809289cd25bfef) {
      if(fx_state == "on" && function_5cb2832230a593de() > 0) {
        fx_state = "on_pap";
      }

      utility::function_7c10ea82c1e305b8("PlasmaLauncherAmbientVFX", fx_state);
      var_71809289cd25bfef = fx_state;
    }

    waitframe();
  }
}

function private function_5cb2832230a593de() {
  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level")) {
    current_weapon = self getcurrentweapon();

    if(current_weapon.basename != "jup_la_plasmagun_mp") {
      return 0;
    }

    return namespace_9d8e359c3b1041e5::function_1d4087075103b248(current_weapon);
  }

  return 0;
}

function private function_1c133666017faf5f(var_dcce08f97e5d5a69, charge_time, var_f02dcbbb028482e0) {
  var_d828624348c12a3e = 0;
  var_f16242e2bbeeee40 = var_dcce08f97e5d5a69 ? 2 : 3;

  if(hasomnvar("ui_plasma_launcher_charge_time")) {
    self setclientomnvar("ui_plasma_launcher_charge_time", var_f16242e2bbeeee40);
  }

  if(charge_time >= var_f16242e2bbeeee40) {
    var_d828624348c12a3e = 5;
  } else {
    var_d828624348c12a3e = int(charge_time / var_f16242e2bbeeee40 * 5);
  }

  var_d828624348c12a3e = max(var_d828624348c12a3e, 1);
  current_ammo = self getweaponammoclip(var_f02dcbbb028482e0);
  var_d828624348c12a3e = int(min(var_d828624348c12a3e, current_ammo + 1));
  return var_d828624348c12a3e;
}

function private function_eccaaa5f62d0d940(var_5454f57201136c19, ai_target, var_28b2111b72fc4c8a) {
  if(isDefined(ai_target) && ai_target vehicle::is_vehicle()) {
    var_5454f57201136c19 = 100;
  }

  var_299c4d5ce04470ab = 1;

  if(var_28b2111b72fc4c8a > 0) {
    var_299c4d5ce04470ab = 2 + 0.5 * (var_28b2111b72fc4c8a - 1);
  }

  return var_5454f57201136c19 * var_299c4d5ce04470ab;
}

function private function_37395268dd2975b3(objweapon) {
  self endon(#"death");
  var_dcce08f97e5d5a69 = 0;
  var_df3c9906edf0ae19 = function_5cb2832230a593de();

  if(var_df3c9906edf0ae19 > 0) {
    var_dcce08f97e5d5a69 = 1;
  }

  time_now = gettime();
  var_6fcdacea48315f1c = utility::function_6f5d2e1f1ff70482(time_now - self.var_745ad09a6cb6ee01);
  var_c789f2103624309e = 0;
  var_c98c890d58d17ee5 = function_1c133666017faf5f(var_dcce08f97e5d5a69, var_6fcdacea48315f1c, objweapon);
  function_8203fdeb5d1005ec(objweapon, var_c98c890d58d17ee5);

  if(var_c98c890d58d17ee5 == 5) {
    var_c789f2103624309e = 1;
  }

  function_c6c6e2dcc957f1a1(0, var_c789f2103624309e);
  self.var_745ad09a6cb6ee01 = undefined;

  function_dcce990d320fd22a("<dev string:x54>" + var_c98c890d58d17ee5);

  var_150a7f0b79ade8b5 = level.var_be039f8328019989.var_e6b5e8f262e35ca8 + level.var_be039f8328019989.var_fc66915816e331ab * var_c98c890d58d17ee5;
  var_681d2a4da21e61a = level.var_be039f8328019989.var_9e663c93d9a5f8e7 + level.var_be039f8328019989.var_f69b0bac0d645ef4 * var_c98c890d58d17ee5;
  var_3f679de523f08e73 = var_681d2a4da21e61a / 2;
  start_point = self getvieworigin();
  player_angles = self getplayerangles();
  var_aa89fb2d0a564d2a = vectorNormalize(anglesToForward(player_angles));
  var_89914d45229544be = self gettagorigin("tag_flash");
  end_point = start_point + var_aa89fb2d0a564d2a * var_150a7f0b79ade8b5;
  mid_point = (start_point + end_point) / 2;
  var_a96d25c40d2852a3 = function_a0b47157701061ca(start_point, player_angles);
  var_6dec1a3b58f9fea6 = level.var_be039f8328019989.var_396030c91ac2c0e5 + level.var_be039f8328019989.var_176e6a3135a662d2 * var_c98c890d58d17ee5;
  contentoverride = trace::create_contents(0, 1, 0, 0, 0, 0, 0);
  ignoreents = [self];
  trace = trace::ray_trace(start_point, end_point, ignoreents, contentoverride);
  end_point = trace["position"];
  var_60c465adf69e4c75 = utility::spawn_tag_origin(var_a96d25c40d2852a3, vectortoangles(vectorNormalize(end_point - var_a96d25c40d2852a3)));
  var_60c465adf69e4c75 show();
  var_60c465adf69e4c75 function_5eba01d3b844fcaf(trace["position"], var_c98c890d58d17ee5, 0.3, var_df3c9906edf0ae19);
  var_25f086ddb9573780 = utility::spawn_tag_origin(var_a96d25c40d2852a3, vectortoangles(vectorNormalize(end_point - var_a96d25c40d2852a3)));
  var_25f086ddb9573780 thread function_7ff2eaeb0137682b(var_c98c890d58d17ee5, var_6dec1a3b58f9fea6);

  function_7e2e6ec5418720a1(start_point, end_point, var_3f679de523f08e73, (0, 1, 0), 0, 240);

  ai_targets = function_ee25087f64986e9e(start_point, end_point, mid_point, var_150a7f0b79ade8b5, var_3f679de523f08e73, var_aa89fb2d0a564d2a);

  foreach(ai_target in ai_targets) {
    ai_target function_fdbcb9086029bbb(var_dcce08f97e5d5a69);
    ai_target thread function_2e21a141cc88c345(function_eccaaa5f62d0d940(level.var_be039f8328019989.plasmaimpactdamage, ai_target, var_df3c9906edf0ae19), self, objweapon);
  }

  thread function_e2f48fdfccbf1a2c(objweapon, var_6dec1a3b58f9fea6, var_df3c9906edf0ae19, start_point, end_point, mid_point, var_150a7f0b79ade8b5, var_3f679de523f08e73, var_aa89fb2d0a564d2a);
}

function function_e2f48fdfccbf1a2c(objweapon, var_6dec1a3b58f9fea6, var_df3c9906edf0ae19, start_point, end_point, mid_point, var_150a7f0b79ade8b5, var_3f679de523f08e73, var_aa89fb2d0a564d2a) {
  self endon(#"death");
  var_ecb7db0d6f9fd0c9 = 0;

  while(var_ecb7db0d6f9fd0c9 < var_6dec1a3b58f9fea6) {
    wait 0.5;
    ai_targets = function_ee25087f64986e9e(start_point, end_point, mid_point, var_150a7f0b79ade8b5, var_3f679de523f08e73, var_aa89fb2d0a564d2a);

    foreach(ai_target in ai_targets) {
      ai_target thread function_2e21a141cc88c345(function_eccaaa5f62d0d940(level.var_be039f8328019989.var_c88d6be3a8122c21, ai_target, var_df3c9906edf0ae19), self, objweapon);
    }

    var_ecb7db0d6f9fd0c9 += 0.5;
  }
}

function function_2e21a141cc88c345(var_e8ac27af5d079440, player, objweapon) {
  self endon(#"death");
  throttle::throttle_wait_in_queue(level.var_c8f465d982d9413, self);
  self dodamage(var_e8ac27af5d079440, player.origin, player, undefined, "MOD_UNKNOWN", objweapon, "upper_torso");
}

function function_fdbcb9086029bbb(var_dcce08f97e5d5a69) {
  var_121ffc335c173108 = "plasma_hit_vfx";

  if(var_dcce08f97e5d5a69) {
    var_121ffc335c173108 += "_pap";
  }

  if(self.aicategory == "normal" && randomint(10) < 5) {
    var_121ffc335c173108 += "a";
  }

  utility::function_7c10ea82c1e305b8("plasma_hit", var_121ffc335c173108);
}

function function_a0b47157701061ca(var_c085dbb8ff070c53, player_angles) {
  var_da3959ce92379897 = getdvarint(@ "hash_cb8683d34d92d83", 100);
  var_5daf71431dd688bf = getdvarint(@ "hash_6c6825ac08c7934b", -2);
  offset_up = getdvarint(@ "hash_625b2aec934211f3", -3);
  target_position = rotatevector((var_da3959ce92379897, var_5daf71431dd688bf, offset_up), player_angles);
  return var_c085dbb8ff070c53 + target_position;
}

function function_5eba01d3b844fcaf(end_point, var_aacfab76370f55b3, var_d524330523e6df2d, var_28b2111b72fc4c8a) {
  level endon(#"game_ended");
  self endon(#"death");

  if(var_28b2111b72fc4c8a > 0) {
    playFXOnTag(level._effect["plasmagun_trail_pap"][var_aacfab76370f55b3], self, "tag_origin");
  } else {
    playFXOnTag(level._effect["plasmagun_trail"][var_aacfab76370f55b3], self, "tag_origin");
  }

  thread utility::play_loop_sound_on_entity("proj_plasmagun_lp");
  self moveTo(end_point, var_d524330523e6df2d);
  wait var_d524330523e6df2d;
  utility::stop_loop_sound_on_entity("proj_plasmagun_lp");
  playsoundatpos(self.origin, "proj_plasmagun_lp_end");
  self delete();
}

function function_7ff2eaeb0137682b(var_aacfab76370f55b3, var_92cbbb61b386ebb0) {
  level endon(#"game_ended");
  self endon(#"death");
  thread utility::play_loop_sound_on_entity("proj_plasmagun_lp");
  wait var_92cbbb61b386ebb0;
  utility::stop_loop_sound_on_entity("proj_plasmagun_lp");
  playsoundatpos(self.origin, "proj_plasmagun_lp_end");
  self delete();
}

function function_ee25087f64986e9e(start_point, end_point, mid_point, var_150a7f0b79ade8b5, var_3f679de523f08e73, var_aa89fb2d0a564d2a) {
  var_97596283017867a5 = var_3f679de523f08e73 * var_3f679de523f08e73;
  var_f3c16aa9bfd121ad = (var_3f679de523f08e73 + 30) * (var_3f679de523f08e73 + 30);
  var_ac987f67691e888e = getaiarrayinradius(mid_point, var_150a7f0b79ade8b5 / 2);
  ai_targets = [];

  foreach(var_b3b29873397ad349 in var_ac987f67691e888e) {
    trace_pos = var_b3b29873397ad349 getcentroid();

    function_653a2bc21e186b46(trace_pos, 20, (1, 0, 0), 0, 240);

    if(math::pointvscylinder(trace_pos, var_97596283017867a5, var_150a7f0b79ade8b5, start_point, var_aa89fb2d0a564d2a)) {
      ai_targets = arraycombineunique(ai_targets, [var_b3b29873397ad349]);
    }
  }

  var_798ed7937cd81225 = getentarrayinradius("script_vehicle", "classname", mid_point, var_150a7f0b79ade8b5 / 2 + 30);

  foreach(var_8de261906770b234 in var_798ed7937cd81225) {
    trace_pos = var_8de261906770b234 getcentroid();

    if(math::pointvscylinder(trace_pos, var_f3c16aa9bfd121ad, var_150a7f0b79ade8b5 + 30, start_point, var_aa89fb2d0a564d2a)) {
      ai_targets = arraycombineunique(ai_targets, [var_8de261906770b234]);
    }
  }

  return ai_targets;
}

function private function_6a96ab8b717bbaa8(objweapon) {
  var_dcce08f97e5d5a69 = 0;
  var_df3c9906edf0ae19 = function_5cb2832230a593de();
  time_now = gettime();
  var_549211284a490d9b = utility::function_6f5d2e1f1ff70482(time_now - self.var_c43ce0bcf98b9936);

  if(var_df3c9906edf0ae19 > 0) {
    var_dcce08f97e5d5a69 = 1;
  }

  var_c789f2103624309e = 0;
  var_717765cf4b84b198 = function_1c133666017faf5f(var_dcce08f97e5d5a69, var_549211284a490d9b, objweapon);
  function_8203fdeb5d1005ec(objweapon, var_717765cf4b84b198);

  if(var_717765cf4b84b198 == 5) {
    var_c789f2103624309e = 1;
  }

  function_c6c6e2dcc957f1a1(1, var_c789f2103624309e);
  self.var_c43ce0bcf98b9936 = undefined;

  function_dcce990d320fd22a("<dev string:x66>" + var_717765cf4b84b198);

  if(var_717765cf4b84b198 > 0) {
    self radiusdamage(self.origin, level.var_be039f8328019989.var_59f582cab1f5c02c, level.var_be039f8328019989.var_1c8fcfe38a390af6 * var_717765cf4b84b198, level.var_be039f8328019989.var_1c8fcfe38a390af6 * var_717765cf4b84b198, self, "MOD_EXPLOSIVE", "jup_la_plasmagun_mp");
    var_a5bb4037db96d8f8 = utility::spawn_tag_origin(self.origin, (0, 0, 0));
    var_a5bb4037db96d8f8 show();
    playFXOnTag(level._effect["plasmagun_air_launch_explosion"], var_a5bb4037db96d8f8, "tag_origin");
    var_a5bb4037db96d8f8 utility::delaycall(2, &delete);

    if(function_d909b2915484b0f7()) {
      neworigin = (self.origin[0], self.origin[1], self.origin[2] + 20);
      self setOrigin(neworigin);
      self setvelocity((1, 1, level.var_be039f8328019989.var_1e65ff5d1a797d25 * var_717765cf4b84b198));
    }
  }
}

function private function_d909b2915484b0f7() {
  contentoverride = trace::create_contents(0, 1, 0, 0, 0, 0, 0);
  ignoreents = [self];
  trace = trace::ray_trace(self.origin, self.origin + (0, 0, 80), ignoreents, contentoverride);

  if(trace["fraction"] < 0.99) {
    return false;
  }

  return true;
}

function private function_174f9ecb70db7898(params) {
  if(isDefined(params.objweapon) && params.objweapon.basename == "jup_la_plasmagun_mp") {
    var_951c89546ec50477 = 0;

    if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isDefined(params.eattacker)) {
      var_951c89546ec50477 = params.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.objweapon);
    }

    if(var_951c89546ec50477 > 0) {
      utility::ent_flag_set("plasma_death_pap");
      return;
    }

    utility::ent_flag_set("dissolve_purple");
  }
}

function private function_462729c6829c7c47(var_3943160a1b032c37) {
  self endon(#"death_or_disconnect");
  self notify(#"hash_a6991f682f9f5cf9");
  self endon(#"hash_a6991f682f9f5cf9");

  if(!isDefined(var_3943160a1b032c37) || var_3943160a1b032c37.basename != "jup_la_plasmagun_mp") {
    return;
  }

  if(!isDefined(var_3943160a1b032c37) || var_3943160a1b032c37.basename != "jup_la_plasmagun_mp") {
    return;
  }

  wait 2;
  clip_size = weaponclipsize(var_3943160a1b032c37);

  while(true) {
    wait 0.6;
    current_ammo = self getweaponammoclip(var_3943160a1b032c37);

    if(current_ammo >= clip_size) {
      break;
    }

    self setweaponammoclip(var_3943160a1b032c37, current_ammo + 1);
  }
}

function private function_8203fdeb5d1005ec(var_3943160a1b032c37, var_aacfab76370f55b3) {
  current_ammo = self getweaponammoclip(var_3943160a1b032c37);
  new_ammo = int(max(0, current_ammo - var_aacfab76370f55b3 + 1));
  self setweaponammoclip(var_3943160a1b032c37, new_ammo);
}

function private function_dcce990d320fd22a(string) {
  if(getdvarint(@ "hash_6c4707e681bb2aa5", 0) == 0) {
    return;
  }

  iprintlnbold(string);
}

function private function_7e2e6ec5418720a1(start, end, radius, color, depthtest, duration) {
  if(getdvarint(@ "hash_6c4707e681bb2aa5", 0) == 0) {
    return;
  }

  cylinder(start, end, radius, color, depthtest, duration);
}

function private function_653a2bc21e186b46(origin, radius, color, depthtest, duration) {
  if(getdvarint(@ "hash_6c4707e681bb2aa5", 0) == 0) {
    return;
  }

  sphere(origin, radius, color, depthtest, duration);
}

# /