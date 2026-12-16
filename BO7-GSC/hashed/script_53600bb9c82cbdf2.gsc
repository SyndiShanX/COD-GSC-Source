/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_53600bb9c82cbdf2.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_16ea1b94f0f381b3;
#using script_2d59c90cd0791757;
#using script_3aa124d2660239e3;
#using script_44c033c00a89e56d;
#using script_4714f11e284c32a4;
#using script_4f9ce8d249a99f4a;
#using script_63715c31ee91a2d9;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\anim\dialogue;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\calloutmarkerping;

#namespace namespace_1fa982e622ce60e2;

function private function_7198bda0f5479fd6(params) {
  namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_f585ea798525ec7);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_e76af6e14d194699);
  callback::get_template(self.animsetname) callback::add(#"hash_7059ddcfb435dc40", &function_6df5a7a51085918e);
  callback::get_template(self.animsetname) callback::add(#"hash_f2c8f928efab90f9", &function_5018d8bc61c39553);
}

function function_a4ec5bc6cd9af548(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  utility::function_32b24db3127bff40("base", "base_on");
  callback::add("on_first_ai_init", &function_7198bda0f5479fd6);
  zombie_utils::function_dfae6a5bd222c586(&function_769484be7fa6ac48);
  self function_43a971093c992365(1);
  self forcenetfieldhighlod(1);
  function_828bcd5d0f47f465();
  return anim.success;
}

function function_c0e77c8f500f805c() {
  namespace_2993b3e0251e6f2d::function_b141cfb0f4d0e0c1();
  level.var_d97ebc36a705650f = {
    #var_16c64e122a6102eb: getdvarint(@ "hash_8f76ddf8a3028c34", 1), #var_3690edf18d4e412a: getdvarfloat(@ "hash_afdb3f86b18e268b", 5), #var_898d4faf41e71641: undefined, #var_3145efa13b9ea0ad: getdvarfloat(@ "hash_f2d5c6c46336a9a6", 5), #var_56593fb6bce36aab: getdvarfloat(@ "hash_16d0b8e1d71f17c4", 0.2), #var_d262acb091cc9e9a: getdvarfloat(@ "hash_aaeb54aa36e63151", 0.55), #var_7a25467d794fb6e5: getdvarfloat(@ "hash_9f038efde7bdb6be", 0.9), #var_67112de8432da461: getdvarint(@ "hash_a9f3d1aa4dc1ffca", 3), #var_371f3d04673c9fd5: getdvarfloat(@ "hash_ee14dd6fde6fd0fa", 0.65), #var_8a617bf5d4b2a75e: getdvarfloat(@ "hash_a4d93d4f4a717fef", 0.4), #var_6accc728a611eea7: getdvarfloat(@ "hash_98f90b672f9a1bb8", 0.35), #var_3423ba8fd874cca1: getdvarfloat(@ "hash_4b90e9f2631962b8", 1.15), #var_e5942c2dd24dfd55: getdvarfloat(@ "hash_8b012a94d5e118e8", 1.25), #var_ca5179cf4553503c: getdvarfloat(@ "hash_3cb99bfbf83d4f9b", 0.4), #var_433acd5df547113b: getdvarfloat(@ "hash_5cf79f56b86508ba", 0.6), #var_dac0773073c0d144: getdvarfloat(@ "hash_6871b80ff35232d", 0.2), #var_ba8185050d3c183f: getdvarfloat(@ "hash_760816259d8f9ea6", 0.14), #var_98dbd659d6ef0838: getdvarfloat(@ "hash_9403b1e4d090eb39", 0.35), #var_c0702ace07dad427: getdvarfloat(@ "hash_a8ba4467ef0cb8bc", 0.5), #var_78e09839951fd1c4: getdvarfloat(@ "hash_7936534961877c1f", 0.35), #var_512dd71778c047fa: getdvarfloat(@ "hash_2278e14d82efe9d2", 0.4), #var_68a39af6810a21ee: getdvarfloat(@ "hash_76f2ff47d69d0e35", 0.25), #var_554c15204980dcc3: getdvarfloat(@ "hash_71068c2dcd83043c", 1), #var_e77533599d878c5: getdvarfloat(@ "hash_5bf5efb3cd287b40", 0.25), #var_cf1d2ec7a66696b4: getdvarfloat(@ "hash_2f587026e5f79729", 1), #var_b41c6a9f1f5e9286: getdvarfloat(@ "hash_a3dabf085460bf9", 0.5), #var_aaee806ec7b190e7: getdvarfloat(@ "hash_2d857b677627909a", 0.15), #var_3d971eb8540066fe: getdvarfloat(@ "hash_68c64f58f9654461", 1.2), #var_56a48b6e48f362c9: getdvarfloat(@ "hash_c38fa5c94db07d8e", 0.1), #var_da29476bbf4d6a0e: getdvarint(@ "hash_ded76ef1cc191fe7", 2), #var_1d1b105d59990439: getdvarfloat(@ "hash_ca8e01ed021ce34a", 1.6), #var_7f5b0eabe2991f0d: getdvarint(@ "hash_bcd86971e1679446", 30), #var_4d7eb5c5650a48f8: getdvarint(@ "hash_376a3f7a689b6897", 14), #var_db7ebce433f006fa: getdvarint(@ "hash_4bf0189fab12ece5", 1), #var_549b8b51bd0962a7: getdvarfloat(@ "hash_d83f0137abfef28c", 0.15), #var_358e66f1dc806ba2: getdvarfloat(@ "hash_a7e474b92686cedf", 5), #var_5d0adf841779b7f2: undefined, #var_ced4275e5d862301: getdvarfloat(@ "hash_79b8b7a5a9a6aace", 0.7), #var_a2237e4000b17fec: getdvarfloat(@ "hash_914484021b04a151", 45), #var_a114d85a2c12418e: getdvarfloat(@ "hash_baa33faff543db89", 2), #var_d4196fed65acc3be: getdvarfloat(@ "hash_764b8f6d1a3421b5", 0.6), #var_724b96d61cf792d: getdvarfloat(@ "hash_7aebc39b4513985c", 1), #var_5e2272cce8431cfa: utility::getStruct("bossSceneScriptStruct03", "targetname"), #var_5e2273cce8431f2d: utility::getStruct("bossSceneScriptStruct02", "targetname"), #var_5e2270cce8431894: utility::getStruct("bossSceneScriptStruct01", "targetname"), #var_523071ed022bda99: 0, #var_60c99a09945a608e: 0
  };
  level.var_d97ebc36a705650f.var_912b91f2467f9b42 = ["torso_lower": ["virgil_pain_plyr_facing_lower_01", "virgil_pain_plyr_facing_lower_02"], "torso_upper": ["virgil_pain_plyr_facing_upper_01", "virgil_pain_plyr_facing_upper_02"], "arm_right": ["virgil_pain_plyr_facing_r_arm"], "arm_left": ["virgil_pain_plyr_facing_l_arm"], "head": ["virgil_pain_plyr_facing_head", "virgil_pain_plyr_facing_head_02"]];
  level.var_d97ebc36a705650f.var_e75378df8574a44f = ["torso_lower": ["virgil_pain_bttl_lower_01", "virgil_pain_bttl_lower_02"], "torso_upper": ["virgil_pain_bttl_upper_01", "virgil_pain_bttl_upper_02"], "arm_right": ["virgil_pain_bttl_r_arm"], "arm_left": ["virgil_pain_bttl_l_arm"], "head": ["virgil_pain_bttl_head", "virgil_pain_bttl_head_02"]];
  level.var_d97ebc36a705650f.var_e78a9ab7bb7782ab = ["torso_lower": ["weakspot_stomach_left"], "torso_upper": ["weakspot_chest_right"], "arm_right": ["weakspot_forearm_right", "weakspot_elbow_right"], "arm_left": ["weakspot_armpit_left", "weakspot_elbow_left", "weakspot_forearm_left"]];
  level.var_d97ebc36a705650f.var_d9dce600db48ced7 = ["weakspot_stomach_left": "torso_lower", "weakspot_chest_right": "torso_upper", "weakspot_elbow_right": "arm_right", "weakspot_forearm_right": "arm_right", "weakspot_forearm_left": "arm_left", "weakspot_elbow_left": "arm_left", "weakspot_armpit_left": "arm_left"];
  namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  var_2de9031f0bd6faa9 = getdvarfloat(@ "hash_94d946a9eda6643d", 1);

  if(var_2de9031f0bd6faa9 < 1) {
    ai::function_38dbe69f03da5207(int(self.maxhealth * var_2de9031f0bd6faa9));
    self.var_9dd11279d5e371c7 *= var_2de9031f0bd6faa9;
    self.health = self.maxhealth;
  }

  level.var_d97ebc36a705650f.var_a2e3bab552f04c2b = {
    #var_da29476bbf4d6a0e: level.var_d97ebc36a705650f.var_da29476bbf4d6a0e, #var_7f5b0eabe2991f0d: level.var_d97ebc36a705650f.var_7f5b0eabe2991f0d, #var_5275d938754b334c: 1, #var_4d7eb5c5650a48f8: level.var_d97ebc36a705650f.var_4d7eb5c5650a48f8, #var_1d1b105d59990439: level.var_d97ebc36a705650f.var_1d1b105d59990439, #var_549b8b51bd0962a7: level.var_d97ebc36a705650f.var_549b8b51bd0962a7, #var_35e16c5719638f4c: level.var_d97ebc36a705650f.var_db7ebce433f006fa
  };
  self.var_dbec0c08b8bd55ff = ["head", "arm_left", "arm_right", "torso_lower", "torso_upper"];
  self.var_51a2edb1edd063ea = [];
  self.var_83dea56ff1287a89 = 0;
  self.var_887c7621f818de31 = [];
  self.var_d0e40a9ffd3f59c1 = level.var_d97ebc36a705650f.var_a2e3bab552f04c2b;
  self.var_d57b4cdc9d0f329c = gettime();
  self.var_47b1ede9795b4cc8 = 0;
  self.var_a3e72f2b6e328966 = 7;
  self.var_317816f65dd8fd6c = 2;
  self.var_2fc3a5fb762afb6e = 1;
  namespace_fd7b16d2452999a9::init();
  namespace_589ae4efe3ba85ad::init();
  namespace_668b9bad66abe04d::init();
  namespace_dba99780c141b678::init();
  metabone::function_169ab69956ed127("head", 0);
  utility::add_fx("virgil_wp_impact", "vfx_sat_zm_locust_virgil_fight_weak_point_bullet_impacts");
  utility::add_fx("virgil_wp_impact_pap", "vfx_sat_zm_locust_virgil_fight_weak_point_bullet_impacts_pap");
  function_db659122c7d4cf1e(#"hash_2e9f29390cc85f8c", #"hash_23c8705a2ff1d926", #"bc_flavor_player_positive", 1, 60);
  function_db659122c7d4cf1e(#"hash_ba6f0bee080b6d87", #"hash_64344740877ece2c", #"bc_flavor_player_negative", 0, undefined, 1);
  function_db659122c7d4cf1e(#"hash_b0fa710794e3e284", #"hash_279ae0e183e3bc4b", #"bc_flavor_player_positive", 0, undefined, 1);
  function_db659122c7d4cf1e(#"hash_f97707d9b2c60f0", #"hash_a6ec0551a01d120d", undefined, 1, undefined, 1);
  function_db659122c7d4cf1e(#"hash_6cb37c3368099316", #"hash_bfa4495ba8e65154", undefined, 1, undefined, 1);
  function_db659122c7d4cf1e(#"hash_3e0f3d3b3eb51b", #"hash_8f0bdeeef98d32f6", undefined, 1, 60, 1);
  function_db659122c7d4cf1e(#"hash_d86403afb0b514e5", #"hash_1f1abfae8afecd9d", undefined, 0, 60, 1);
  function_db659122c7d4cf1e(#"hash_86909eb757109d3b", #"hash_3b1bf0a90b24ba00", undefined, 1, 60);
  function_db659122c7d4cf1e(#"hash_eb58dc52e70d6047", #"hash_eb108780c3e85113", undefined, 1, 60, 1);
  function_db659122c7d4cf1e(#"hash_4a42d13c47b19218", #"hash_50aeb4599ec50263", undefined, 1, undefined, 1);
  function_db659122c7d4cf1e(#"hash_c92603fbad70b904", #"hash_2014ccc3da9a019f", #"bc_flavor_player_positive", 0, undefined, 1);
  function_db659122c7d4cf1e(#"hash_5d0a23a82944e0ef", #"hash_e6f2fb63c6f4eba0", undefined, 1, undefined, 1);
  function_db659122c7d4cf1e(#"hash_4321c006db0e88ca", #"hash_c15530621ddd676c", #"bc_flavor_player_positive", 0, undefined, 1);
  function_19f64f9d62809674(#"hash_e6d831382ad87bc6", "dx_zm_lobf_bfp1_sslo_lbf1bfst", 7.5, 1);
  function_19f64f9d62809674(#"hash_52ed3f3dd6bdc017", "dx_locust_virgil_exert_pain", undefined, 0, 5);
  function_19f64f9d62809674(#"hash_69bc375f561d97b9", "dx_zm_lobf_bfp1_sslo_lbf1ssrt1t", undefined, 1);
  function_19f64f9d62809674(#"hash_3e0f3d3b3eb51b", "dx_zm_lobf_bfp1_sslo_lbf1rncvl1t", undefined, 1);
  function_19f64f9d62809674(#"hash_39688815465c9d6f", "dx_zm_lobf_bflo_sslo_lbfph2st", undefined, 1);
  function_19f64f9d62809674(#"hash_cdebe382dbef4e86", "dx_zm_lobf_bflo_sslo_lbfrbfldet", undefined, 1);
  function_19f64f9d62809674(#"hash_e7564cd0438f9e82", "dx_zm_lobf_bflo_sslo_lbfph3st", undefined, 1);

  function_b2825369a45212d9();

  thread function_972ccc97adb5b626();
}

function function_a2b913f96098a098() {
  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("zombie_boss_virgil_healthbar", self);
  }

  level.var_d97ebc36a705650f.var_523071ed022bda99 = 1;
}

function function_9cc2b48802345520() {
  foreach(player in level.players) {
    if(isalive(level.var_99042256ee32a16d)) {
      if(!self.var_60c99a09945a608e && level.var_d97ebc36a705650f.var_523071ed022bda99) {
        player namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("zombie_boss_virgil_healthbar", self);
      } else {
        player namespace_83b3fe93c7a4b9b4::function_e5a4de300c61a650();
      }

      continue;
    }

    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
  }
}

function function_b99db0dccbb3054e() {
  self.var_d57b4cdc9d0f329c = gettime();
  self.var_47b1ede9795b4cc8++;
}

function function_3f2e530d6e2c76c0() {
  return clamp(level.var_99042256ee32a16d.health / level.var_99042256ee32a16d.maxhealth * 100, 0, 100);
}

function function_ca4558c8ac3fa9f7(params) {
  damage = params.idamage * level.var_d97ebc36a705650f.var_cf1d2ec7a66696b4;

  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    paplevel = params.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.sweapon);

    if(paplevel >= level.var_d97ebc36a705650f.var_67112de8432da461) {
      if(paplevel >= 4) {
        damage *= level.var_d97ebc36a705650f.var_d262acb091cc9e9a;
      } else {
        damage *= level.var_d97ebc36a705650f.var_7a25467d794fb6e5;
      }
    }
  }

  if(arraycontains(["rocketlauncher"], params.sweapon.classname)) {
    damage *= level.var_d97ebc36a705650f.var_e77533599d878c5;
  }

  if(arraycontains(["spread"], params.sweapon.classname)) {
    damage *= level.var_d97ebc36a705650f.var_554c15204980dcc3;
  }

  if(arraycontains(["turret"], params.sweapon.classname)) {
    damage *= level.var_d97ebc36a705650f.var_68a39af6810a21ee;

    if(params.biscritical && isexplosivedamagemod(params.smeansofdeath)) {
      damage *= level.var_d97ebc36a705650f.var_512dd71778c047fa;
    }
  } else if(params.biscritical && isexplosivedamagemod(params.smeansofdeath) && params.sweapon.damagemodcategory != #"lethal") {
    damage *= level.var_d97ebc36a705650f.var_78e09839951fd1c4;
  }

  if(issubstr(params.sweapon.basename, "warmachine")) {
    damage *= level.var_d97ebc36a705650f.var_c0702ace07dad427;
  }

  if(params.smeansofdeath == "MOD_MELEE" || params.sweapon.ismelee) {
    damage *= level.var_d97ebc36a705650f.var_98dbd659d6ef0838;
  }

  if(params.objweapon.basename == "sat_zm_wunderbarrage_missile_proj") {
    damage *= level.var_d97ebc36a705650f.var_aaee806ec7b190e7;
  }

  if(isDefined(function_f02c63b99c9614c9([%"sat_pi_timir_mp", %"sat_dm_kara_mp"], params.objweapon.basenamehash))) {
    damage *= level.var_d97ebc36a705650f.var_b41c6a9f1f5e9286;
  } else if(params.objweapon.basenamehash == % "sat_pi_alcor_mp") {
    damage *= level.var_d97ebc36a705650f.var_ba8185050d3c183f;
  } else if(params.objweapon.basenamehash == % "sat_ks_deathmachine") {
    damage *= level.var_d97ebc36a705650f.var_dac0773073c0d144;
  } else if(params.objweapon.basenamehash == % "sat_ks_warmachine") {
    damage *= level.var_d97ebc36a705650f.var_433acd5df547113b;
  } else if(params.objweapon.basenamehash == % "sat_ks_handcannon") {
    damage *= level.var_d97ebc36a705650f.var_ca5179cf4553503c;
  } else if(params.objweapon.basenamehash == % "sat_ww_raygun_mp") {
    damage *= level.var_d97ebc36a705650f.var_e5942c2dd24dfd55;
  } else if(params.objweapon.basenamehash == % "sat_sm_mammoth_mp") {
    damage *= level.var_d97ebc36a705650f.var_3423ba8fd874cca1;
  } else if(params.objweapon.basenamehash == % "sat_sh_shepherd_mp") {
    damage *= level.var_d97ebc36a705650f.var_6accc728a611eea7;
  } else if(params.objweapon.basenamehash == % "sat_sh_corso_mp") {
    damage *= level.var_d97ebc36a705650f.var_8a617bf5d4b2a75e;
  } else if(params.objweapon.basenamehash == % "sat_sn_baltic_mp") {
    damage *= level.var_d97ebc36a705650f.var_371f3d04673c9fd5;
  }

  if(params.metabonename && level.var_99042256ee32a16d metabone::function_81906360882441d4(params.metabonename) == "exposed_enabled") {
    if(params.metabonename == "head") {
      damage *= level.var_d97ebc36a705650f.var_3d971eb8540066fe;
    } else {
      damage *= level.var_99042256ee32a16d.var_d0e40a9ffd3f59c1.var_1d1b105d59990439;
    }
  } else {
    damage *= level.var_d97ebc36a705650f.var_56a48b6e48f362c9;
  }

  if(damage > 0) {
    damage = function_b25817cae82671d3(damage);
  }

  if(getdvarint(@ "hash_99a3633430407ed0", 0) && isPlayer(params.eattacker) && params.eattacker == level.players[0]) {
    damage *= 3.5;
  }

  return damage;
}

function function_be62689fc9735cc8(var_b0fb0169d6923562) {
  damage = var_b0fb0169d6923562 * level.var_99042256ee32a16d.maxhealth;
  level.var_99042256ee32a16d dodamage(damage, level.var_99042256ee32a16d.origin, undefined, undefined, undefined, undefined, "none", undefined, 65536);
}

function function_682e7757f916b296(shot_name, var_5c44c1aa14d92ce7 = undefined, var_4e0e1dd8f8a93e4d = 1, var_4e7b169f0a9cb0cc = 1) {
  level endon(#"game_ended");
  self endon(#"death", #"hash_7ffd9295d37efbf1");

  if(var_4e7b169f0a9cb0cc) {
    utility::ent_flag_set("flag_virgil_busy_scene");
  }

  var_5c44c1aa14d92ce7 = var_5c44c1aa14d92ce7 ?? level.var_d97ebc36a705650f.var_5e2272cce8431cfa;
  var_5c44c1aa14d92ce7 scene::play(self, shot_name);

  if(var_4e0e1dd8f8a93e4d) {
    level.var_d97ebc36a705650f.var_5e2270cce8431894 thread scene::play(self, "virgil_player_facing_idle");
  }

  if(var_4e7b169f0a9cb0cc) {
    utility::ent_flag_clear("flag_virgil_busy_scene");
  }
}

function function_2b79335e72dee6bf(var_3a02ce5668067f90 = undefined, var_1690b984ea8c634a = 1, var_4e0e1dd8f8a93e4d = 1) {
  if(!utility::ent_flag("flag_virgil_in_pain") && !utility::ent_flag("flag_virgil_busy_scene")) {
    utility::ent_flag_set("flag_virgil_in_pain");
    self notify(#"hash_7ffd9295d37efbf1");
    utility::ent_flag_clear("flag_virgil_attack_charge_bomb");
    utility::ent_flag_clear("flag_virgil_attack_runic_volley");
    var_d0f3f1aa4f5c2941 = var_1690b984ea8c634a ? level.var_d97ebc36a705650f.var_912b91f2467f9b42 : level.var_d97ebc36a705650f.var_e75378df8574a44f;

    if(!isDefined(var_3a02ce5668067f90)) {
      shot_name = utility::array_random(var_d0f3f1aa4f5c2941["torso_upper"]);
      function_682e7757f916b296(shot_name, undefined, var_4e0e1dd8f8a93e4d);
    } else {
      shot_name = utility::array_random(var_d0f3f1aa4f5c2941[var_3a02ce5668067f90]);
      function_682e7757f916b296(shot_name, undefined, var_4e0e1dd8f8a93e4d);
    }

    utility::ent_flag_clear("flag_virgil_in_pain");
  }
}

function function_31854a9e29e8d2d() {
  return utility::ent_flag("flag_virgil_attack_runic_volley") || utility::ent_flag("flag_virgil_attack_charge_bomb");
}

function function_8fc422943bc5c65a() {
  if(function_31854a9e29e8d2d() || utility::ent_flag("flag_virgil_in_pain") || utility::ent_flag("flag_virgil_busy_scene") || utility::ent_flag("flag_virgil_hidden")) {
    return false;
  }

  return true;
}

function private function_972ccc97adb5b626() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    if(!function_8fc422943bc5c65a()) {
      if(utility::ent_flag("flag_virgil_is_ready")) {
        utility::ent_flag_clear("flag_virgil_is_ready");
      }
    } else if(!utility::ent_flag("flag_virgil_is_ready")) {
      utility::ent_flag_set("flag_virgil_is_ready");
    }

    waitframe();
  }
}

function private function_7967b606bd03ebf0(params) {
  if(isDefined(params.body)) {
    params.body delete();
  }
}

function private function_769484be7fa6ac48(params) {
  if(!isalive(self)) {
    return 0;
  }

  if(!isDefined(level.var_d97ebc36a705650f)) {
    return 0;
  }

  if(self.var_60c99a09945a608e) {
    return 0;
  }

  if(params.metabonename && level.var_99042256ee32a16d metabone::function_81906360882441d4(params.metabonename) == "exposed_enabled") {
    params.biscritical = 1;
  }

  return function_ca4558c8ac3fa9f7(params);
}

function function_db659122c7d4cf1e(key, var_d9a98ad3b14f016a, fallback, var_630921b3485bbabf = 0, cooldown, var_95b86e61b2c6a7 = 0) {
  data = {
    #var_95b86e61b2c6a7: var_95b86e61b2c6a7, #players: [], #var_2cda4fec82ac854c: 0, #cooldown: cooldown, #var_630921b3485bbabf: var_630921b3485bbabf, #fallback: fallback, #var_d9a98ad3b14f016a: var_d9a98ad3b14f016a, #key: key
  };

  if(!isDefined(level.var_d97ebc36a705650f.var_fedd688ef0bf69fb)) {
    level.var_d97ebc36a705650f.var_fedd688ef0bf69fb = [];
  }

  assert(!level.var_d97ebc36a705650f.var_fedd688ef0bf69fb[key], "<dev string:x24>" + key);
  level.var_d97ebc36a705650f.var_fedd688ef0bf69fb[key] = data;
}

function function_19f64f9d62809674(key, dialogue, delay, var_704dd4c41c0b6db8, cooldown) {
  data = {
    #var_2cda4fec82ac854c: 0, #cooldown: cooldown, #var_704dd4c41c0b6db8: var_704dd4c41c0b6db8, #delay: delay, #dialogue: dialogue, #key: key
  };

  if(!isDefined(level.var_d97ebc36a705650f.dialogues)) {
    level.var_d97ebc36a705650f.dialogues = [];
  }

  assert(!level.var_d97ebc36a705650f.dialogues[key], "<dev string:x3f>" + key);
  level.var_d97ebc36a705650f.dialogues[key] = data;
}

function function_9c386609d0280bef(key, player, forced) {
  if(!isxhash(key)) {
    key = getxhash(key);
  }

  data = level.var_d97ebc36a705650f.var_fedd688ef0bf69fb[key];
  assert(data, "<dev string:x5c>" + key);

  if(!player && data.var_95b86e61b2c6a7) {
    player = function_b2822cff1ec00ff0(1);
  }

  if(!player || !isalive(player)) {
    return;
  }

  if(!forced) {
    if(data.var_630921b3485bbabf) {
      if(arraycontains(data.players, player)) {
        return;
      }

      if(data.cooldown && !utility::time_has_passed(data.var_2cda4fec82ac854c, data.cooldown)) {
        return;
      }

      data.players[data.players.size] = player;
    } else if(data.var_2cda4fec82ac854c) {
      return;
    }
  }

  data.var_2cda4fec82ac854c = gettime();
  player thread zm_vo::function_8c1a12974bd11f01(data.var_d9a98ad3b14f016a, data.fallback);
}

function function_d6cf55dbb78f41c8(key, var_234ccfd63dde9a76, forced = 0) {
  level.var_99042256ee32a16d endon(#"death");
  function_a52f4e48df1c61e1(key, forced);
  level.var_99042256ee32a16d waittill(key);
  function_9c386609d0280bef(var_234ccfd63dde9a76);
}

function function_a52f4e48df1c61e1(key, forced = 0) {
  if(!isxhash(key)) {
    key = getxhash(key);
  }

  data = level.var_d97ebc36a705650f.dialogues[key];
  assert(data, "<dev string:x7a>" + key);

  if(!forced) {
    if(data.dialogue && !utility::time_has_passed(data.var_2cda4fec82ac854c, data.cooldown)) {
      return;
    }

    if(data.var_704dd4c41c0b6db8 && data.var_2cda4fec82ac854c) {
      return;
    }

    delay = data.delay;
  } else {
    delay = undefined;
  }

  data.var_2cda4fec82ac854c = gettime();

  if(isarray(data.dialogue)) {
    dialogue = utility::array_random(data.dialogue);
  } else {
    dialogue = data.dialogue;
  }

  level.var_99042256ee32a16d thread function_74dc96e871b3e0ea(key, dialogue, delay);
}

function private function_74dc96e871b3e0ea(key, dialogue, delay) {
  level.var_99042256ee32a16d endon(#"death");
  level.var_99042256ee32a16d dialogue::say_self(dialogue, undefined, undefined, undefined, delay);
  level.var_99042256ee32a16d notify(key);
}

function private function_f585ea798525ec7(params) {
  if(self.var_60c99a09945a608e || params.idamage == 0) {
    return;
  }

  if(params.metabonename && level.var_99042256ee32a16d metabone::function_81906360882441d4(params.metabonename) == "exposed_enabled") {
    function_9c386609d0280bef(#"hash_2e9f29390cc85f8c", params.eattacker);

    if(params.metabonename != "head") {
      var_f211aa29a6951dcd = level.var_99042256ee32a16d.var_887c7621f818de31[params.metabonename];
      assert(isDefined(var_f211aa29a6951dcd), "<dev string:x9a>" + params.metabonename + "<dev string:xae>");
      var_f211aa29a6951dcd.damage_taken += params.idamage;

      if(var_f211aa29a6951dcd.damage_taken >= var_f211aa29a6951dcd.health) {
        thread function_2815efddaced005a(var_f211aa29a6951dcd);
      }
    }

    if(level.var_d97ebc36a705650f.var_16c64e122a6102eb) {
      var_c910bf3474005992 = gettime();
      var_ed2fa69dcee2078a = !isDefined(self.var_278b5a44b66e9c43) || self.var_278b5a44b66e9c43 <= var_c910bf3474005992;

      if(var_ed2fa69dcee2078a) {
        if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
          paplevel = params.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.sweapon);

          if(paplevel > 0) {
            playFX(utility::getfx("virgil_wp_impact_pap"), params.vpoint);
          } else {
            playFX(utility::getfx("virgil_wp_impact"), params.vpoint);
          }
        } else if(isDefined(params.sweapon)) {
          playFX(utility::getfx("virgil_wp_impact"), params.vpoint);
        }

        self.var_278b5a44b66e9c43 = var_c910bf3474005992 + level.var_d97ebc36a705650f.var_56593fb6bce36aab * 1000;
      }
    }
  }
}

function private function_e76af6e14d194699(params) {
  logstring("[LOCUST BOSS] Virgil has been killed");
}

function private function_828bcd5d0f47f465() {
  val::set("virgil", "trigger_hurt_damage", 0);
  val::set("virgil", "ignore_cleanup", 1);
  self.var_772c1d46c61305f8 = 1;
  self.var_825b17c932865df = 1;
  self.var_15598d8e493afe88 = 1;
  self.var_e85287a13ff33eba = 1;
  self.var_f4fe407b99f5aa39 = 1;
  self.var_1dee334bf7b8a2d9 = 1;
  self.var_dfe404a5b854dd0c = 1;
  self.var_1bc1a37495c8ca04 = 1;
  self.var_bfa7ca2a8740bf7b = 1;
  self.ignore_enemy_count = 1;
  self.var_190f8e8daa83f8c = 1;
  self.var_7ee152b43c7188e1 = 1;
  self.var_5a9c952260ab1cf = 1;
  self.no_powerups = 1;
  self.var_33d9fb83f023e633 = 1;
  self.var_425a86b0db1d86c1 = [1, 1, 1];
}

function function_6df5a7a51085918e(params) {
  foreach(var_66620511f17b7d2e in level.var_99042256ee32a16d getlinkedchildren()) {
    var_66620511f17b7d2e hide();
  }

  level.var_99042256ee32a16d hide();
  level.var_99042256ee32a16d setCanDamage(0);
  level.var_d97ebc36a705650f.var_31ba46fce3c9ee93 = 1;
}

function function_5018d8bc61c39553(params) {
  level.var_99042256ee32a16d show();
  level.var_99042256ee32a16d setCanDamage(1);
  level.var_d97ebc36a705650f.var_31ba46fce3c9ee93 = 0;
}

function function_f045e7a90b276444() {
  foreach(player in level.players) {
    function_8c7b9b9da0fc6edf(player);
  }
}

function function_8c7b9b9da0fc6edf(player) {
  self notify(#"hash_f420738cdbdf2141");
  self endon(#"hash_f420738cdbdf2141");

  if(player.var_e5557a1483620915) {
    return;
  }

  if(function_23321ff001c537b(player)) {
    return;
  }

  player thread utility::callsharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_c8960e5656177e86");
  player thread function_c0d35977ab8f9789();
  player thread function_65bad44c9d8592fb();
  player.var_975bf7fd8d79d1c7 = gettime();
  player.var_e5557a1483620915 = 1;
}

function function_23321ff001c537b(player) {
  return player utility::callsharedfunc(#"hash_4ec2f0575cdb9a26", #"hash_5f2e6769ea79096e") || player utility::ent_flag("blizzard_immune") || player utility::ent_flag("wiley_fox_active");
}

function function_1c0102bd87cded9() {
  foreach(player in level.players) {
    function_a09504af23da06b0(player);
  }
}

function function_a09504af23da06b0(player) {
  self notify(#"hash_a98e8a329fab70d3");
  self endon(#"hash_a98e8a329fab70d3");

  if(!player.var_e5557a1483620915) {
    return;
  }

  player thread utility::callsharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_6bb3b928d432c637");
  player thread utility::callsharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_f95768c13efc10ab", 1, 1);
  player setscriptablepartstate(#"snow_fx", #"all_vfx_off", 0);
  player.var_975bf7fd8d79d1c7 = undefined;
  player.var_e5557a1483620915 = 0;
  player notify(#"hash_91fc19c2e16b1604");
}

function private function_c0d35977ab8f9789() {
  self notify(#"hash_91bd8321660d9f74");
  self endon(#"hash_91bd8321660d9f74");
  self endon(#"death_or_disconnect");
  self endon(#"hash_91fc19c2e16b1604");
  wait level.var_d97ebc36a705650f.var_724b96d61cf792d;

  while(true) {
    var_6de0dad2d7531eb9 = level.var_d97ebc36a705650f.var_5d0adf841779b7f2 ?? level.var_d97ebc36a705650f.var_ced4275e5d862301;
    thread utility::callsharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_d983e6f4b1564c28", 0.05, var_6de0dad2d7531eb9);
    wait level.var_d97ebc36a705650f.var_d4196fed65acc3be;
  }
}

function private function_65bad44c9d8592fb() {
  self notify(#"hash_cc6256970d5305a6");
  self endon(#"hash_cc6256970d5305a6");
  self endon(#"death_or_disconnect");
  level.var_99042256ee32a16d endon(#"death");
  self endon(#"hash_91fc19c2e16b1604");
  wait level.var_d97ebc36a705650f.var_724b96d61cf792d;

  while(true) {
    var_1c7d0d75248d7fb1 = namespace_589ae4efe3ba85ad::function_7ed660c91ba7ca82(self) || level.var_99042256ee32a16d utility::ent_flag("flag_virgil_freeze_periodic_damage_active");

    if(var_1c7d0d75248d7fb1 && isalive(self) && !player::isinlaststand(self)) {
      var_ed2fa69dcee2078a = (gettime() - self.var_975bf7fd8d79d1c7) * 0.001 >= level.var_d97ebc36a705650f.var_358e66f1dc806ba2;

      if(var_ed2fa69dcee2078a) {
        self dodamage(level.var_d97ebc36a705650f.var_a2237e4000b17fec, self.origin, level.var_99042256ee32a16d, undefined, "MOD_UNKNOWN", undefined, "torso_upper", undefined, 0);
        self playsoundevent("zm_locust_boss_virgil_cold_damage");
        pbgpostfxbundlestart(self, %"sat_zm_virgil_freeze");
      }
    }

    wait level.var_d97ebc36a705650f.var_a114d85a2c12418e;
  }
}

function function_3b6570c25cc5176e() {
  level.var_99042256ee32a16d utility::ent_flag_set("flag_virgil_freeze_effects_active");
  function_f045e7a90b276444();
}

function function_b3044af60fb9ebb7() {
  level.var_99042256ee32a16d utility::ent_flag_clear("flag_virgil_freeze_effects_active");
  function_1c0102bd87cded9();
}

function function_20fbfb695885d7be(var_2038791d0289c708) {
  level.var_d97ebc36a705650f.var_5d0adf841779b7f2 = var_2038791d0289c708;
}

function function_76653291ef09c793() {
  level.var_d97ebc36a705650f.var_5d0adf841779b7f2 = undefined;
}

function function_70ce2c6d958a5c6b() {
  var_7727ba3c71133889 = ["arm_left", "arm_right", "torso_lower", "torso_upper"];

  foreach(var_6337887a136ec510 in var_7727ba3c71133889) {
    if(level.var_99042256ee32a16d getscriptablepartstate(getxhash(var_6337887a136ec510)) == #"armored") {
      return true;
    }
  }

  return false;
}

function function_1c3066df3a64ff1b(var_6337887a136ec510) {
  level.var_99042256ee32a16d setscriptablepartstate(getxhash(var_6337887a136ec510), #"exposed");
  callback::callback(#"hash_5edc11f1ffe674ff", {
    #var_6337887a136ec510: var_6337887a136ec510
  });
}

function function_dab167edcd6162fa() {
  foreach(var_6337887a136ec510 in ["head", "arm_left", "arm_right", "torso_lower", "torso_upper"]) {
    if(!level.var_99042256ee32a16d.var_51a2edb1edd063ea[var_6337887a136ec510]) {
      level.var_99042256ee32a16d thread function_1c3066df3a64ff1b(var_6337887a136ec510);
    }
  }
}

function function_333e5267a078290c(var_6337887a136ec510) {
  level.var_99042256ee32a16d.var_51a2edb1edd063ea[var_6337887a136ec510] = var_6337887a136ec510;
}

function function_c825c4732d518a50() {
  level.var_99042256ee32a16d.var_60c99a09945a608e = 1;
  function_760120540374bc8d();
  level.var_99042256ee32a16d thread function_9cc2b48802345520();
}

function function_e4412fe713438709() {
  level.var_99042256ee32a16d.var_60c99a09945a608e = 0;
  level.var_99042256ee32a16d thread function_9cc2b48802345520();
}

function function_c4ae98a0008f75(var_f211aa29a6951dcd) {
  level.var_99042256ee32a16d metabone::set_metabone_state(var_f211aa29a6951dcd.name, "exposed_enabled");
  level.var_99042256ee32a16d setscriptablepartstate(function_8195043c6dbcfb6(var_f211aa29a6951dcd.name), #"spawned");
  function_135c65b25c342aab(var_f211aa29a6951dcd.name);
}

function function_481890a987a20ee6(var_f211aa29a6951dcd) {
  level.var_99042256ee32a16d metabone::set_metabone_state(var_f211aa29a6951dcd.name, "exposed_disabled");

  if(level.var_99042256ee32a16d.var_887c7621f818de31[var_f211aa29a6951dcd.name]) {
    level.var_99042256ee32a16d setscriptablepartstate(function_8195043c6dbcfb6(var_f211aa29a6951dcd.name), #"despawned");
  } else {
    level.var_99042256ee32a16d setscriptablepartstate(function_8195043c6dbcfb6(var_f211aa29a6951dcd.name), #"inactive");
  }

  function_6742c1294d78f32e(var_f211aa29a6951dcd.name);
}

function function_7b87ea5cec2388a6() {
  foreach(var_f211aa29a6951dcd in level.var_99042256ee32a16d.var_887c7621f818de31) {
    function_c4ae98a0008f75(var_f211aa29a6951dcd);
  }

  level.var_99042256ee32a16d.var_83dea56ff1287a89 = 0;
}

function function_64ecba8d40b7f9d7() {
  foreach(var_f211aa29a6951dcd in level.var_99042256ee32a16d.var_887c7621f818de31) {
    function_481890a987a20ee6(var_f211aa29a6951dcd);
  }

  level.var_99042256ee32a16d.var_83dea56ff1287a89 = 1;
}

function function_1293b0a7911132cb(var_f211aa29a6951dcd) {
  return !(level.var_99042256ee32a16d metabone::function_81906360882441d4(var_f211aa29a6951dcd.name) == "exposed_enabled");
}

function function_2815efddaced005a(var_f211aa29a6951dcd) {
  level.var_99042256ee32a16d metabone::set_metabone_state(var_f211aa29a6951dcd.name, "exposed_disabled");

  if(level.var_99042256ee32a16d.var_887c7621f818de31[var_f211aa29a6951dcd.name]) {
    level.var_99042256ee32a16d setscriptablepartstate(function_8195043c6dbcfb6(var_f211aa29a6951dcd.name), #"destroyed");
    function_a52f4e48df1c61e1(#"hash_52ed3f3dd6bdc017");
  }

  function_6742c1294d78f32e(var_f211aa29a6951dcd.name);
  level.var_99042256ee32a16d thread callback::callback(#"hash_89720860d7fd7978", {
    #was_killed: 1, #var_f211aa29a6951dcd: var_f211aa29a6951dcd
  });
  level.var_99042256ee32a16d.var_887c7621f818de31 = function_a5c1175d3ea3c25a(level.var_99042256ee32a16d.var_887c7621f818de31, var_f211aa29a6951dcd);
}

function function_4b4f9bf72efa9688(var_f211aa29a6951dcd) {
  level.var_99042256ee32a16d metabone::set_metabone_state(var_f211aa29a6951dcd.name, "exposed_disabled");

  if(level.var_99042256ee32a16d.var_887c7621f818de31[var_f211aa29a6951dcd.name]) {
    level.var_99042256ee32a16d setscriptablepartstate(function_8195043c6dbcfb6(var_f211aa29a6951dcd.name), #"despawned");
  }

  function_6742c1294d78f32e(var_f211aa29a6951dcd.name);
  level.var_99042256ee32a16d thread callback::callback(#"hash_89720860d7fd7978", {
    #was_killed: 0, #var_f211aa29a6951dcd: var_f211aa29a6951dcd
  });
  level.var_99042256ee32a16d.var_887c7621f818de31 = function_a5c1175d3ea3c25a(level.var_99042256ee32a16d.var_887c7621f818de31, var_f211aa29a6951dcd);
}

function function_760120540374bc8d() {
  foreach(var_f211aa29a6951dcd in level.var_99042256ee32a16d.var_887c7621f818de31) {
    function_4b4f9bf72efa9688(var_f211aa29a6951dcd);
  }
}

function private function_135c65b25c342aab(var_d6d3483d771b9235) {
  if(level.var_99042256ee32a16d.var_efaac172cb50caf4[var_d6d3483d771b9235] && !level.var_d97ebc36a705650f.var_31ba46fce3c9ee93) {
    level.var_99042256ee32a16d.var_efaac172cb50caf4[var_d6d3483d771b9235] setscriptablepartstate(#"icon", #"exposed");
    level.var_99042256ee32a16d.var_efaac172cb50caf4[var_d6d3483d771b9235] enableaimassist();
    level.var_99042256ee32a16d.var_efaac172cb50caf4[var_d6d3483d771b9235] show();
  }
}

function private function_6742c1294d78f32e(var_d6d3483d771b9235) {
  if(level.var_99042256ee32a16d.var_efaac172cb50caf4[var_d6d3483d771b9235]) {
    level.var_99042256ee32a16d.var_efaac172cb50caf4[var_d6d3483d771b9235] setscriptablepartstate(#"icon", #"off");
    level.var_99042256ee32a16d.var_efaac172cb50caf4[var_d6d3483d771b9235] disableaimassist();
    level.var_99042256ee32a16d.var_efaac172cb50caf4[var_d6d3483d771b9235] calloutmarkerping::function_608710c894185549();
    level.var_99042256ee32a16d.var_efaac172cb50caf4[var_d6d3483d771b9235] hide();
  }
}

function function_7962cd4502850b79() {
  level.var_99042256ee32a16d.var_d0e40a9ffd3f59c1 = level.var_d97ebc36a705650f.var_a2e3bab552f04c2b;
}

function function_f8a229a16991533c() {
  return level.var_d97ebc36a705650f.var_a2e3bab552f04c2b;
}

function function_e98db53ef14e7235(var_34694cfdaed96437) {
  return isDefined(level.var_99042256ee32a16d.var_887c7621f818de31[var_34694cfdaed96437]);
}

function function_47ace89835155156(var_34694cfdaed96437) {
  return level.var_99042256ee32a16d.var_887c7621f818de31[var_34694cfdaed96437];
}

function function_3d52547cf27e2d36(var_d0e40a9ffd3f59c1) {
  level.var_99042256ee32a16d.var_d0e40a9ffd3f59c1 = var_d0e40a9ffd3f59c1;
}

function function_b7a39a9bf03c92b7(var_3d971eb8540066fe) {
  level.var_d97ebc36a705650f.var_3d971eb8540066fe = var_3d971eb8540066fe;
}

function function_3719639b6a7c555c(var_1cf895e78817818c) {
  self notify(#"hash_400ff6c4f268794e");
  self endon(#"hash_400ff6c4f268794e");
  level endon(#"game_ended");
  level.var_99042256ee32a16d endon(#"death", #"hash_5f9ee8213c68708a");
  var_fe00330d4794f6f3 = [];

  foreach(var_34694cfdaed96437 in var_1cf895e78817818c) {
    info = {
      #var_ab4304f9b22654a6: gettime(), #name: var_34694cfdaed96437
    };
    var_fe00330d4794f6f3[var_34694cfdaed96437] = info;
  }

  while(true) {
    if(level.var_99042256ee32a16d.var_887c7621f818de31.size < level.var_99042256ee32a16d.var_d0e40a9ffd3f59c1.var_35e16c5719638f4c) {
      var_c38a96b0f64fde30 = [];

      foreach(var_624405115a0613f2 in var_fe00330d4794f6f3) {
        if(gettime() >= var_624405115a0613f2.var_ab4304f9b22654a6) {
          var_c38a96b0f64fde30[var_c38a96b0f64fde30.size] = var_624405115a0613f2;
        }
      }

      var_bc7554894b03494a = utility::array_random(var_c38a96b0f64fde30);

      if(isDefined(var_bc7554894b03494a)) {
        function_a932949ce780a22d(var_bc7554894b03494a.name);

        while(function_e98db53ef14e7235(var_bc7554894b03494a.name)) {
          waitframe();
        }

        wait level.var_99042256ee32a16d.var_d0e40a9ffd3f59c1.var_da29476bbf4d6a0e;
        var_fe00330d4794f6f3[var_bc7554894b03494a.name].var_ab4304f9b22654a6 = gettime() + level.var_99042256ee32a16d.var_d0e40a9ffd3f59c1.var_7f5b0eabe2991f0d * 1000;
      }
    }

    waitframe();
  }
}

function function_ed45e41507b1667d() {
  level.var_99042256ee32a16d notify(#"hash_5f9ee8213c68708a");
}

function function_89bf535f25340cde() {
  foreach(var_b0455d5abc42e6f8 in level.var_d97ebc36a705650f.var_e78a9ab7bb7782ab) {
    foreach(var_34694cfdaed96437 in var_b0455d5abc42e6f8) {
      function_a932949ce780a22d(var_34694cfdaed96437);
    }
  }
}

function function_a50623b6d9857886(var_a1e68778bc9c18b9) {
  var_69ea5ae3efc01ed4 = [];

  foreach(location in var_a1e68778bc9c18b9) {
    foreach(var_34694cfdaed96437 in level.var_d97ebc36a705650f.var_e78a9ab7bb7782ab[location]) {
      if(!level.var_99042256ee32a16d.var_887c7621f818de31[var_34694cfdaed96437]) {
        var_69ea5ae3efc01ed4[var_69ea5ae3efc01ed4.size] = var_34694cfdaed96437;
      }
    }
  }

  if(var_69ea5ae3efc01ed4.size > 0) {
    var_6e8b4fa8206aedf9 = utility::array_random(var_69ea5ae3efc01ed4);
    return function_a932949ce780a22d(var_6e8b4fa8206aedf9);
  }
}

function function_a932949ce780a22d(var_34694cfdaed96437) {
  if(!level.var_99042256ee32a16d.var_887c7621f818de31[var_34694cfdaed96437]) {
    level.var_99042256ee32a16d.var_887c7621f818de31[var_34694cfdaed96437] = function_90a8de08b5348a96(var_34694cfdaed96437);

    if(level.var_99042256ee32a16d.var_83dea56ff1287a89) {
      level.var_99042256ee32a16d metabone::set_metabone_state(var_34694cfdaed96437, "exposed_disabled");
      level.var_99042256ee32a16d setscriptablepartstate(function_8195043c6dbcfb6(var_34694cfdaed96437), #"inactive");
    } else {
      level.var_99042256ee32a16d metabone::set_metabone_state(var_34694cfdaed96437, "exposed_enabled");
      level.var_99042256ee32a16d setscriptablepartstate(function_8195043c6dbcfb6(var_34694cfdaed96437), #"spawned");
      function_135c65b25c342aab(var_34694cfdaed96437);
    }

    if(level.var_99042256ee32a16d.var_d0e40a9ffd3f59c1.var_5275d938754b334c) {
      level thread function_2b6eb339a14f9db1(var_34694cfdaed96437);
    }

    return level.var_99042256ee32a16d.var_887c7621f818de31[var_34694cfdaed96437];
  }
}

function private function_2b6eb339a14f9db1(var_34694cfdaed96437) {
  level endon(#"game_ended");
  level.var_99042256ee32a16d endon(#"death", #"hash_5f9ee8213c68708a");
  wait level.var_99042256ee32a16d.var_d0e40a9ffd3f59c1.var_4d7eb5c5650a48f8;

  if(function_e98db53ef14e7235(var_34694cfdaed96437)) {
    function_4b4f9bf72efa9688(level.var_99042256ee32a16d.var_887c7621f818de31[var_34694cfdaed96437]);
  }
}

function private function_90a8de08b5348a96(var_34694cfdaed96437) {
  return {
    #health: level.var_99042256ee32a16d.var_d0e40a9ffd3f59c1.var_549b8b51bd0962a7 * level.var_99042256ee32a16d.maxhealth, #damage_taken: 0, #location: level.var_d97ebc36a705650f.var_d9dce600db48ced7[var_34694cfdaed96437], #name: var_34694cfdaed96437
  };
}

function private function_8195043c6dbcfb6(var_34694cfdaed96437) {
  return getxhash(var_34694cfdaed96437);
}

function function_86ea0d4221766f6() {
  return level.var_99042256ee32a16d.var_887c7621f818de31;
}

function function_3ab1eacb268ed911() {
  return self.var_1136ead1ffb2b240 || self.var_568623dc77af5450;
}

function function_b2822cff1ec00ff0(fallback = 0) {
  var_ebc5d3bc56525846 = function_37b904fec1cb707b();

  if(var_ebc5d3bc56525846.size > 0) {
    return utility::array_random(var_ebc5d3bc56525846);
  }

  if(fallback) {
    return utility::array_random(utility::get_alive_players(0));
  }
}

function function_5446559f4762b2c3(origin, max_radius) {
  var_ebc5d3bc56525846 = function_37b904fec1cb707b();

  if(var_ebc5d3bc56525846.size > 0) {
    return function_47c86977a18df38b(var_ebc5d3bc56525846, origin, max_radius);
  }
}

function function_37b904fec1cb707b() {
  var_fca87048cad63609 = [];
  players = utility::get_alive_players(0);

  foreach(player in players) {
    if(player zm_vo::function_c8eac744bb525580()) {
      var_fca87048cad63609[var_fca87048cad63609.size] = player;
    }
  }

  return var_fca87048cad63609;
}

function private function_b2825369a45212d9() {
  devgui::function_9082edeb5db93280("<dev string:xd8>");
  devgui::function_cd4e263c1f3018ae("<dev string:x108>", "<dev string:x118>" + "<dev string:x125>", &deal_damage);
  devgui::function_cd4e263c1f3018ae("<dev string:x129>", "<dev string:x118>" + "<dev string:x139>", &deal_damage);
  devgui::function_cd4e263c1f3018ae("<dev string:x13e>", "<dev string:x118>" + "<dev string:x14e>", &deal_damage);
  devgui::function_cd4e263c1f3018ae("<dev string:x153>", "<dev string:x118>" + "<dev string:x163>", &deal_damage);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x168>", "<dev string:x174>", &function_aea29586ea4784f0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x18a>", "<dev string:x198>", &function_3a4ad91f1dfd6c55);

  foreach(var_420e29aaa28ee73b in ["<dev string:x1af>", "<dev string:x1c6>", "<dev string:x1db>", "<dev string:x1f0>", "<dev string:x206>", "<dev string:x21b>", "<dev string:x22f>"]) {
    devgui::function_cd4e263c1f3018ae("<dev string:x245>" + var_420e29aaa28ee73b, "<dev string:x25b>" + var_420e29aaa28ee73b, &function_252c12946ceec965);
    devgui::function_cd4e263c1f3018ae("<dev string:x276>" + var_420e29aaa28ee73b, "<dev string:x28e>" + var_420e29aaa28ee73b, &function_d9614ea187d3f114);
    devgui::function_cd4e263c1f3018ae("<dev string:x2a8>" + var_420e29aaa28ee73b, "<dev string:x2ba>" + var_420e29aaa28ee73b, &function_82e5f2363bbb115e);
  }

  devgui::function_502a7d5e4d9dfa5b("<dev string:x2d1>", "<dev string:x2e3>", &function_dab167edcd6162fa);

  foreach(var_6337887a136ec510 in ["<dev string:x2f5>", "<dev string:x2fa>", "<dev string:x303>", "<dev string:x30d>", "<dev string:x319>"]) {
    devgui::function_cd4e263c1f3018ae("<dev string:x325>" + var_6337887a136ec510, "<dev string:x334>" + var_6337887a136ec510, &function_ff040b83ad8325fb);
  }

  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x353>");

  foreach(key, value in level.var_d97ebc36a705650f.var_fedd688ef0bf69fb) {
    name = getxhashsourcename(key);
    devgui::function_cd4e263c1f3018ae(name, "<dev string:x36e>" + name, &function_21a3d45d8846e62f);
  }

  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x383>");

  foreach(key, value in level.var_d97ebc36a705650f.dialogues) {
    name = getxhashsourcename(key);
    devgui::function_cd4e263c1f3018ae(name, "<dev string:x3a7>" + name, &function_b2b2cdcb0447bf65);
  }

  devgui::function_77df7fe7dd273e10();
  level thread function_7767a28b34c55fd1();
}

function private function_252c12946ceec965(params) {
  function_a932949ce780a22d(params[0]);
}

function private function_82e5f2363bbb115e(params) {
  function_2815efddaced005a(level.var_99042256ee32a16d.var_887c7621f818de31[params[0]]);
}

function private function_d9614ea187d3f114(params) {
  function_4b4f9bf72efa9688(level.var_99042256ee32a16d.var_887c7621f818de31[params[0]]);
}

function private function_aea29586ea4784f0() {
  level.var_99042256ee32a16d function_c825c4732d518a50();
}

function private function_3a4ad91f1dfd6c55() {
  level.var_99042256ee32a16d function_e4412fe713438709();
}

function private deal_damage(params) {
  var_8d2325a3c1b80415 = float(params[0]);
  function_be62689fc9735cc8(var_8d2325a3c1b80415);
}

function private function_21a3d45d8846e62f(params) {
  function_9c386609d0280bef(params[0], level.player, 1);
}

function private function_b2b2cdcb0447bf65(params) {
  function_a52f4e48df1c61e1(params[0], 1);
}

function private function_7767a28b34c55fd1() {
  self notify(#"hash_fb3843ffb1b870aa");
  self endon(#"hash_fb3843ffb1b870aa");
  level endon(#"game_ended");

  while(true) {
    level.var_d97ebc36a705650f.var_724b96d61cf792d = getdvarfloat(@ "hash_7aebc39b4513985c", 1);
    level.var_d97ebc36a705650f.var_d4196fed65acc3be = getdvarfloat(@ "hash_764b8f6d1a3421b5", 0.6);
    level.var_d97ebc36a705650f.var_a114d85a2c12418e = getdvarfloat(@ "hash_baa33faff543db89", 2);
    level.var_d97ebc36a705650f.var_a2237e4000b17fec = getdvarfloat(@ "hash_914484021b04a151", 45);
    wait 0.5;
  }
}

function function_ff040b83ad8325fb(params) {
  level.var_99042256ee32a16d thread function_1c3066df3a64ff1b(params[0]);
}

# /