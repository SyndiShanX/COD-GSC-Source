/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\perks\zombie\perk_phd_flopper.gsc
***************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\equipmentroundscaling.gsc;
#using script_629fd7d4479d556d;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\damage;
#using scripts\mp\equipment;
#using scripts\mp\outofbounds;

#namespace perk_phd_flopper;

function private autoexec __init__system__() {
  system::register("specialty_phd_flopper", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_16516e61016b4475();
}

function function_16516e61016b4475() {
  if(!level.var_c86b662f976464a8) {
    return;
  }

  level endon(#"game_ended");
  level utility::flag_init("specialty_phd_flopper" + "init_complete");
  level utility::flag_wait_all("StartGameTypeCallbackFinished", "zombie_perks_init_complete");
  str_currency = currency::function_445f3db498a93435("specialty_phd_flopper");
  var_fcb7626c79b3c98f = currency::get_perk_machine_cost("specialty_phd_flopper");
  level thread zombie_perks::function_a01321e09bcca843("specialty_phd_flopper", str_currency, var_fcb7626c79b3c98f, &function_fab4f1a891d1f478, &function_ff957ad430e7cbea);
  level._effect["perk_phd_explode_sm"] = loadfxasset("vfx_jup_ob_gameplay_zm_weapons_perk_pdh_explo");
  level._effect["perk_phd_explode_md"] = loadfxasset("vfx_jup_ob_gameplay_zm_weapons_perk_pdh_explo_med");
  level._effect["perk_phd_explode_lg"] = loadfxasset("vfx_jup_ob_gameplay_zm_weapons_perk_pdh_explo_lg");
  damage::function_53c615e576394a8e(&function_9b9d8e1b4d2f5db6);
  level.var_3a9db71e3ab2a473 = throttle::throttle_initialize("perk_phd_flopper", 2);
  level utility::flag_set("specialty_phd_flopper" + "init_complete");
  utility::registersharedfunc("specialty_phd_flopper", #"hash_6740cbe62b8dfc98", &function_58ec2d2f2ecbcddb);
}

function function_fab4f1a891d1f478(params) {
  zombie_perks::function_5d65c3d58cc084ec("specialty_phd_flopper");
  childthread function_fb78d8c794488295(params);
}

function function_ff957ad430e7cbea(var_d93428f5ff5cb05d, str_perk, str_result, var_e97a4f4962bc3f25) {
  function_fd9f97bb31254487();
}

function function_fd9f97bb31254487() {
  self notify(#"hash_2e591495c8718b75");
  zombie_perks::function_25539251d02082("specialty_phd_flopper");
}

function function_9b9d8e1b4d2f5db6(einflictor, eattacker, idamage, idflags, smeansofdeath, objweapon, vpoint, vdir, shitloc, psoffsettime) {
  if(zombie_perks::has_perk("specialty_phd_flopper") && !eattacker.var_a7339c2c551e2788) {
    var_cf6abaccafe3cfbe = istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"phdflopper_safe_slide"));
    var_5454f57201136c19 = 0;
    return function_bcaee79e28ebd4bf(var_5454f57201136c19, var_cf6abaccafe3cfbe, einflictor, eattacker, idamage, smeansofdeath, objweapon);
  }
}

function function_bcaee79e28ebd4bf(var_acab4b4ccc64dea8, var_cf6abaccafe3cfbe, einflictor, eattacker, idamage, smeansofdeath, objweapon) {
  switch (smeansofdeath) {
    case #"hash_b15027ffbdc0ecb":
      if(self isdiving() || self isactiverolling()) {
        return var_acab4b4ccc64dea8;
      }

      break;
    case #"hash_3c20f39c73a1422b":
    case #"hash_571e46e17a3cf2e3":
    case #"hash_66cb246f3e55fbe2":
    case #"hash_a86d8c43482948a4":
    case #"hash_c22b13f81bed11f0":
      if(eattacker === self) {
        return var_acab4b4ccc64dea8;
      }

      break;
    case #"hash_a911a1880d996edb":
      equipref = equipment_mp::function_fdc4a655fbde0dec(objweapon.basename);

      if(isDefined(equipref)) {
        switch (equipref) {
          case #"hash_142a787e36d7d7ce":
          case #"hash_311ee0f6295873c1":
          case #"hash_4320d77f90725183":
          case #"hash_4b6ab8d07b349016":
            return var_acab4b4ccc64dea8;
        }
      }

      killstreakref = killstreak::getkillstreaknamefromweapon(objweapon);

      if(isDefined(killstreakref)) {
        switch (killstreakref) {
          case #"hash_4d2e080857f4ddbe":
          case #"hash_b4ac3581c343a029":
            return var_acab4b4ccc64dea8;
        }
      }

      if(eattacker.owner === self && eattacker.streakname == "ground_drone_unit") {
        return var_acab4b4ccc64dea8;
      }

      if(isDefined(equipref) && eattacker === self && equipref == "equip_molotov") {
        return var_acab4b4ccc64dea8;
      }

      if(eattacker === self && isarray(level.rockablecars.cars) && einflictor && arraycontains(level.rockablecars.cars, einflictor)) {
        return var_acab4b4ccc64dea8;
      }

      if(!isDefined(equipref) && isDefined(objweapon) && objweapon.basename == "t10_ied_mp" && eattacker === self) {
        return var_acab4b4ccc64dea8;
      }

      break;
    case #"hash_ae0707fb5f8f9655":
    case #"hash_d8646db4e6ee3658":
      if(eattacker === self && einflictor.classname == "grenade" || var_cf6abaccafe3cfbe && self issprintsliding()) {
        return var_acab4b4ccc64dea8;
      }

      break;
    case #"hash_daad53adb4557616":
      isoob = outofbounds::isoob(self);
      var_b8fccbfa62bc6dd6 = istrue(utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", self.origin));

      if(var_cf6abaccafe3cfbe && !isoob && var_b8fccbfa62bc6dd6 && self issprintsliding()) {
        return var_acab4b4ccc64dea8;
      }

      break;
    case #"hash_f20a45acf43bdb30":
      if(objweapon.classname == "grenade") {
        return var_acab4b4ccc64dea8;
      }

      break;
  }
}

function function_e01b371de259b8bc(attacker, var_51ef870503967f06, var_208308e2c81ad9ac, params) {
  attacker callback::callback(#"hash_9456270bf9577eb1");
  bundle = level.perkbundles["specialty_phd_flopper"];

  if(isDefined(params)) {
    var_5bf1f0a82f5a9be = params.var_2078421290bec183 ?? 96;
    var_71e17ebadcca4cd7 = params.var_e212c834d0f0a34e ?? 300;
    var_349d86d21f41eaa0 = params.var_1f7f873953586227 ?? 300;
    var_edde811fb15b364d = params.var_5bf53f6ee0902888 ?? 300;
    var_4e834b647df3fda5 = params.var_578d71b7c00fc4ba ?? 150;
    var_b85fd4acf4359eb1 = params.var_f7072d9ee1a9560c ?? 32;
    var_819179036b29a40b = params.var_b3887e1ce877587e ?? 50;
    var_ac0ea1d886c8c48 = params.var_f33b565bf9a122f ?? "HEIGHT";
    var_b735e7458084cc99 = params.var_39ecda32e4c28d46 ?? 2;
    var_5c2b49b1577449ea = params.var_9337ca1f5997e90f ?? 4;
    var_7a0fdf619e527e52 = params.var_f6277cfd2e9ec466 ?? "perk_phd_explode_sm";
    var_b5ec61eeadb4d23f = params.var_f6277cfd2e9ec466 ?? "perk_phd_explode_md";
    var_c384e4882469592f = params.var_f6277cfd2e9ec466 ?? "perk_phd_explode_lg";
    var_d8090d993befb27c = params.smeansofdeath ?? "MOD_EXPLOSIVE";
  } else {
    var_5bf1f0a82f5a9be = bundle.var_780c4632c0f4b55f ?? 96;
    var_71e17ebadcca4cd7 = bundle.var_f84b315c44aff282 ?? 300;
    var_349d86d21f41eaa0 = 300;
    var_edde811fb15b364d = 300;
    var_4e834b647df3fda5 = bundle.var_76d0bf6ffba85b41 ?? 150;
    var_b85fd4acf4359eb1 = bundle.var_e5111f927a5a5d8d ?? 32;
    var_819179036b29a40b = bundle.var_bd5f0d79b9988ba7 ?? 50;
    var_ac0ea1d886c8c48 = "HEIGHT";
    var_b735e7458084cc99 = 2;
    var_5c2b49b1577449ea = 4;
    var_7a0fdf619e527e52 = "perk_phd_explode_sm";
    var_b5ec61eeadb4d23f = "perk_phd_explode_md";
    var_c384e4882469592f = "perk_phd_explode_lg";
    var_d8090d993befb27c = params.smeansofdeath ?? "MOD_EXPLOSIVE";
  }

  if(var_208308e2c81ad9ac == #"phdflopper_explosive_fall") {
    var_5bf1f0a82f5a9be = level.zombie_augments[#"phdflopper_explosive_fall"].var_d081481e85881d0b ?? 120;
  } else if(params.var_ac24682c4931cf3b) {
    var_5bf1f0a82f5a9be = params.var_ac24682c4931cf3b;
  }

  if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"phdflopper_hair_trigger")) {
    var_b9e8363f5ee96839 = level.zombie_augments[#"phdflopper_hair_trigger"].var_eed2e5e9c5ecd5ff ?? 0.15;
    var_e9d371eec8177d97 = var_5bf1f0a82f5a9be * var_b9e8363f5ee96839;
    var_5bf1f0a82f5a9be = int(clamp(var_5bf1f0a82f5a9be - var_e9d371eec8177d97, 0, var_5bf1f0a82f5a9be));
  }

  if(var_ac0ea1d886c8c48 == "HEIGHT") {
    if(var_208308e2c81ad9ac == #"phdflopper_slider") {
      if(var_51ef870503967f06 < 128) {
        n_radius = var_71e17ebadcca4cd7;
        var_309d3d200b85f4ed = var_4e834b647df3fda5;
        var_1f43a1a5ec69808 = 5000;
        fx = utility::getfx(var_7a0fdf619e527e52);
      } else if(var_51ef870503967f06 >= 128) {
        n_radius = var_71e17ebadcca4cd7 * var_b735e7458084cc99;
        var_309d3d200b85f4ed = var_4e834b647df3fda5 + var_819179036b29a40b;
        var_1f43a1a5ec69808 = 8000;
        fx = utility::getfx(var_b5ec61eeadb4d23f);
      }
    } else if(var_208308e2c81ad9ac == #"phdflopper_wall_flopper") {
      n_radius = 200;
      var_309d3d200b85f4ed = var_4e834b647df3fda5 + var_819179036b29a40b;
      var_1f43a1a5ec69808 = 8000;
      fx = utility::getfx(var_7a0fdf619e527e52);
    } else if(var_51ef870503967f06 < var_5bf1f0a82f5a9be) {
      n_radius = var_71e17ebadcca4cd7;
      var_309d3d200b85f4ed = var_4e834b647df3fda5;
      var_1f43a1a5ec69808 = 5000;
      fx = utility::getfx(var_7a0fdf619e527e52);
    } else if(var_51ef870503967f06 >= var_5bf1f0a82f5a9be && var_51ef870503967f06 < var_5bf1f0a82f5a9be * 3) {
      n_radius = var_71e17ebadcca4cd7 * var_b735e7458084cc99;
      var_309d3d200b85f4ed = var_4e834b647df3fda5 + var_819179036b29a40b;
      var_1f43a1a5ec69808 = 8000;
      fx = utility::getfx(var_b5ec61eeadb4d23f);
    } else {
      n_radius = var_71e17ebadcca4cd7 * var_5c2b49b1577449ea;
      var_309d3d200b85f4ed = var_4e834b647df3fda5 + var_819179036b29a40b * 2;
      var_1f43a1a5ec69808 = 15000;
      fx = utility::getfx(var_c384e4882469592f);
    }
  } else if(var_ac0ea1d886c8c48 == "RADIUS") {
    var_309d3d200b85f4ed = var_4e834b647df3fda5;

    if(var_208308e2c81ad9ac == #"phdflopper_slider") {
      n_radius = var_edde811fb15b364d;
    } else {
      n_radius = var_349d86d21f41eaa0;
    }

    if(n_radius <= 50) {
      var_1f43a1a5ec69808 = 5000;
      fx = utility::getfx(var_7a0fdf619e527e52);
    } else if(n_radius <= 65) {
      var_1f43a1a5ec69808 = 6500;
      fx = utility::getfx(var_b5ec61eeadb4d23f);
    } else if(n_radius <= 80) {
      var_1f43a1a5ec69808 = 8000;
      fx = utility::getfx(var_b5ec61eeadb4d23f);
    } else {
      var_1f43a1a5ec69808 = 15000;
      fx = utility::getfx(var_c384e4882469592f);
    }
  }

  fx = params.var_57961d2e1c38e320 ?? fx;
  println("<dev string:x24>" + var_51ef870503967f06 + "<dev string:x34>" + n_radius + "<dev string:x3c>");
  v_origin = attacker gettagorigin("tag_eye") + anglesToForward((0, attacker getplayerangles()[1], 0)) * 60;

  if(var_208308e2c81ad9ac == #"phdflopper_explosive_fall" || params.var_4f01795ea3050b70) {
    v_origin = attacker.origin;
  } else if(var_208308e2c81ad9ac == #"phdflopper_slider") {
    var_ef4f5ee03ea83a42 = attacker getvelocity();
    var_ef4f5ee03ea83a42 = vectorNormalize(var_ef4f5ee03ea83a42);
    v_origin = attacker gettagorigin("j_ankle_ri") + var_ef4f5ee03ea83a42 * 60;
  }

  playFX(fx, v_origin);
  attacker thread function_1dc603c111c571f(v_origin, n_radius, var_309d3d200b85f4ed, var_d8090d993befb27c, var_1f43a1a5ec69808, bundle, var_208308e2c81ad9ac, params);

  if(!params.var_da2505a8cf14a513 && attacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_double_whammy")) {
    attacker thread function_9e2d8bd2caf00598(fx, v_origin, n_radius, var_309d3d200b85f4ed, var_1f43a1a5ec69808, bundle, var_208308e2c81ad9ac, params);
  }

  if(params.var_56222268cad7065f) {
    playsoundatpos(v_origin, params.var_56222268cad7065f);
  }

  if(params.var_656a72993752979f && params.var_5603a67f23e5e542 && params.var_8e8ed638a48f555c) {
    earthquake(params.var_656a72993752979f, params.var_5603a67f23e5e542, v_origin, params.var_8e8ed638a48f555c);
  }
}

function function_9e2d8bd2caf00598(fx, v_origin, n_radius, var_309d3d200b85f4ed, var_1f43a1a5ec69808, bundle, var_208308e2c81ad9ac, params) {
  self endon(#"death_or_disconnect");
  wait 0.75;
  var_d8090d993befb27c = params.smeansofdeath ?? "MOD_EXPLOSIVE";
  v_origin = self gettagorigin("tag_eye") + anglesToForward((0, self getplayerangles()[1], 0)) * 60;
  playFX(fx, v_origin);
  thread function_1dc603c111c571f(v_origin, n_radius, var_309d3d200b85f4ed, var_d8090d993befb27c, var_1f43a1a5ec69808, bundle, var_208308e2c81ad9ac, params);
}

function function_1dc603c111c571f(origin, radius, var_578d71b7c00fc4ba, var_b3cbd266eebbbb50, var_1f43a1a5ec69808, bundle, var_208308e2c81ad9ac, params) {
  self endon(#"disconnect");
  utility::ent_flag_set("is_phd_flopping");
  function_d442aa33e9d708f4(origin, radius, params.var_b1efbe8423eff7e, var_b3cbd266eebbbb50, var_1f43a1a5ec69808, bundle, var_208308e2c81ad9ac, params);

  if(params.var_f0eb6a76134372d9) {
    glassradiusdamage(origin, radius, var_578d71b7c00fc4ba, var_578d71b7c00fc4ba);
  }

  if(params.var_8880111ae981c5c2) {
    halfheight = params.var_81f2b8482f9b5294;
    assert(halfheight, "<dev string:x3f>");
    var_b359163dae3b3aaa = (0, 0, params.var_8191cca50e08a247 ?? 0);
    cylinder_origin = origin + var_b359163dae3b3aaa;
    a_ai = function_51b8ce76eb43aed5(cylinder_origin, radius, halfheight);

    if(getdvarint(@ "hash_e14db71b15fea9c9", 0) == 1) {
      var_d4618b70ea2e3eee = 200;
      debugstar(origin, (1, 1, 1), var_d4618b70ea2e3eee, "<dev string:x72>");
      line(origin, cylinder_origin, (1, 1, 1), 1, 0, var_d4618b70ea2e3eee);
      debugstar(cylinder_origin, (1, 1, 1), var_d4618b70ea2e3eee, "<dev string:x80>");
      cylinder(cylinder_origin - (0, 0, halfheight), cylinder_origin + (0, 0, halfheight), radius, (1, 0, 0), 0, var_d4618b70ea2e3eee);
    }
  } else {
    a_ai = getplayersandaiarrayinradius(origin, radius);
  }

  var_6f5c0bece5deb66e = [];

  foreach(ai in a_ai) {
    if(ai.team == self.team || ai.team == "neutral") {
      continue;
    }

    var_6f5c0bece5deb66e[var_6f5c0bece5deb66e.size] = ai;
  }

  if(params.var_8fa7bfe3e393854f) {
    var_6f5c0bece5deb66e = function_36182da959b473ce(var_6f5c0bece5deb66e);
  }

  var_375c3e35770652f = 0;
  var_59419e7814190b1d = 0;
  radiusdamage(origin, radius, 1, 1, self, undefined, undefined, 1, 1);

  for(i = 0; i < var_6f5c0bece5deb66e.size; i++) {
    var_4ce3921a39b02032 = var_6f5c0bece5deb66e[i];
    var_ec9ab0b29c0db98b = params.var_ec9ab0b29c0db98b ?? var_4ce3921a39b02032.maxhealth;

    if(!isalive(var_4ce3921a39b02032)) {
      continue;
    }

    damage = 0;
    var_a7665b04e13f421d = isPlayer(var_4ce3921a39b02032);

    if(var_4ce3921a39b02032.type == "human") {
      damage = params.var_3e786258d33d4042 ?? bundle.var_b994e6f33d79a72;
    }

    if(var_a7665b04e13f421d) {
      damage = params.var_3ee726f82780ea1 ?? bundle.var_b994e6f33d79a72;
    }

    if(var_a7665b04e13f421d && params.var_b99b620b858cb1c5) {
      damage *= params.var_b99b620b858cb1c5;
    }

    if(damage == 0 && isDefined(var_4ce3921a39b02032.aicategory)) {
      var_ec9ab0b29c0db98b = params.var_d988de028a0c0c19 ?? var_ec9ab0b29c0db98b;

      switch (var_4ce3921a39b02032.aicategory) {
        case #"hash_84fcf5e68d7230b2":
          damage = var_ec9ab0b29c0db98b;
          break;
        case #"hash_8c089e813083e510":
          damage = var_ec9ab0b29c0db98b * function_94cd6db602aa4b23(bundle, params);
          break;
        case #"hash_7b0e2f2ed84f34":
        case #"hash_4e47eb6c32f5b165":
          damage = var_ec9ab0b29c0db98b * function_51dafa789530df86(bundle, params);
          break;
        case #"hash_7e8a002ed096276c":
          damage = var_ec9ab0b29c0db98b * function_8569ca9a8073ce3b(bundle, params);
          break;
      }
    }

    if(damage == 0) {
      var_38ef4250e4e2c082 = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(var_4ce3921a39b02032.origin);
      damage = namespace_35d7a88a59082733::function_4a6cf9bafc91e53(var_578d71b7c00fc4ba, var_38ef4250e4e2c082, "frag_grenade", var_4ce3921a39b02032.aicategory, var_4ce3921a39b02032.maxhealth, var_4ce3921a39b02032.var_a03f571fe06a52b8);
    }

    v_dir = vectorNormalize(var_4ce3921a39b02032.origin - self.origin);
    var_f787c4352c571edd = var_4ce3921a39b02032.aicategory;
    var_b224b23a0e5acc9d = var_4ce3921a39b02032.subclass;
    var_4ce3921a39b02032.var_d0b858d417b2fc81 = 1;

    if(var_208308e2c81ad9ac == #"phdflopper_slider") {
      var_4ce3921a39b02032.var_bc48b971394e713e = 1;
    }

    if(params.var_7eee66147ac9da4f) {
      var_4ce3921a39b02032.var_fcc1a9a5df505ec1 = 1;
    }

    var_4ce3921a39b02032 dodamage(damage, var_4ce3921a39b02032.origin, self, self, var_b3cbd266eebbbb50, "<explicitweaponnone>", "torso_upper");

    if(!isalive(var_4ce3921a39b02032) && !var_4ce3921a39b02032.var_33df89471a965163) {
      var_4ce3921a39b02032.var_33df89471a965163 = 1;
      var_24ed309d808c077a = var_4ce3921a39b02032 getcorpseentity();
      var_b19ce51dfc12b7f8 = spawnStruct();
      var_b19ce51dfc12b7f8.player = self;
      var_b19ce51dfc12b7f8.var_208308e2c81ad9ac = var_208308e2c81ad9ac;
      var_b19ce51dfc12b7f8.var_f787c4352c571edd = var_f787c4352c571edd;
      var_b19ce51dfc12b7f8.var_b224b23a0e5acc9d = var_b224b23a0e5acc9d;
      var_4ce3921a39b02032 callback::callback("phd_flopper_killed", var_b19ce51dfc12b7f8);
      var_59419e7814190b1d++;
      callback::callback("perk_stats_track", {
        #stats: "kills", #var_ffc1674def575bfa: "specialty_phd_flopper"});

      if(var_208308e2c81ad9ac == #"phdflopper_slider") {
        if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
          utility::callsharedfunc(#"medal", #"track_rapid_kill", "phdflopper_augment_s");
        }
      }

      if(var_375c3e35770652f < 5) {
        if(isDefined(var_24ed309d808c077a)) {
          var_12bed86b076c8833 = clamp(v_dir[0] * var_1f43a1a5ec69808, -5000, 5000);
          var_12bed76b076c8600 = clamp(v_dir[1] * var_1f43a1a5ec69808, -5000, 5000);
          var_12beda6b076c8c99 = clamp((v_dir[2] + 150) * var_1f43a1a5ec69808, 0, 5000);
          v_launch = (var_12bed86b076c8833, var_12bed76b076c8600, var_12beda6b076c8c99);
          var_24ed309d808c077a startragdollfromimpact("torso_lower", v_launch);
          var_375c3e35770652f++;
        }
      }
    }

    if(isalive(var_4ce3921a39b02032)) {
      if(var_208308e2c81ad9ac == #"phdflopper_slider") {
        var_4ce3921a39b02032.var_bc48b971394e713e = undefined;
      }

      var_4ce3921a39b02032.var_d0b858d417b2fc81 = undefined;

      if(params.var_7eee66147ac9da4f) {
        var_4ce3921a39b02032.var_fcc1a9a5df505ec1 = undefined;
      }
    }

    throttle::throttle_wait_in_queue(level.var_3a9db71e3ab2a473, var_4ce3921a39b02032);
  }

  if(var_59419e7814190b1d >= 5) {
    callback::callback("perk_stats_track", {
      #stats: "multi_kills", #var_ffc1674def575bfa: "specialty_phd_flopper"});
  }

  utility::ent_flag_clear("is_phd_flopping");
}

function function_fb78d8c794488295(params) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_2e591495c8718b75");
  var_aefadcf3309d2807 = 0;
  var_20f9de4434ce659 = 0;
  var_9434569aea988c3 = 0;
  var_bf227e93244da01c = undefined;
  var_96f68dad4590a19e = undefined;

  while(true) {
    var_911706cb675b75a6 = undefined;

    if(!var_9434569aea988c3 && !self isonground()) {
      if(!var_9434569aea988c3) {
        var_9434569aea988c3 = 1;
        var_96f68dad4590a19e = self.origin[2];
      }
    }

    if(var_9434569aea988c3 && self isactiverolling() && !var_aefadcf3309d2807 && !params.var_746edbdabdf64773) {
      var_911706cb675b75a6 = var_96f68dad4590a19e - self.origin[2];
      level function_e01b371de259b8bc(self, var_911706cb675b75a6, undefined, params);
      var_96f68dad4590a19e = undefined;

      while(self isactiverolling()) {
        wait 0.1;
      }

      var_9434569aea988c3 = 0;
      continue;
    }

    if(self isdiving() && !params.var_2f4fcf4e4190c74f) {
      if(!var_aefadcf3309d2807) {
        var_aefadcf3309d2807 = 1;
        var_bf227e93244da01c = self.origin[2];
      }

      if(self isonground() && var_aefadcf3309d2807 && !self.swim.underwater && isDefined(var_bf227e93244da01c)) {
        var_911706cb675b75a6 = var_bf227e93244da01c - self.origin[2];
        level function_e01b371de259b8bc(self, var_911706cb675b75a6, undefined, params);
        var_bf227e93244da01c = undefined;
        var_aefadcf3309d2807 = 0;

        while(self isdiving()) {
          wait 0.1;
        }
      }
    } else {
      var_4f01795ea3050b70 = params.var_4f01795ea3050b70 ?? istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"phdflopper_explosive_fall"));
      var_75100b10413c798 = self isparachuting() || self isinfreefall();
      var_71eceabfcce089ed = var_75100b10413c798 || self.swim.underwater || vehicle::is_in_vehicle(1) || self.isjuggernaut;

      if(params.var_99dd695670e3f5b3) {
        var_71eceabfcce089ed = var_71eceabfcce089ed || self isonascender();
      }

      if(var_71eceabfcce089ed) {
        if(self.swim.underwater) {
          var_20f9de4434ce659 = 0;
        }

        if(params.var_db4ca47bfdadd17c && var_75100b10413c798 && var_4f01795ea3050b70 && !self isonground()) {
          var_20f9de4434ce659 = 1;

          if(!isDefined(var_bf227e93244da01c) || self.origin[2] > var_bf227e93244da01c) {
            var_bf227e93244da01c = self.origin[2];
          }
        } else {
          var_bf227e93244da01c = undefined;
        }

        var_aefadcf3309d2807 = 0;
      } else if(var_aefadcf3309d2807 && isDefined(var_bf227e93244da01c)) {
        var_911706cb675b75a6 = var_bf227e93244da01c - self.origin[2];
        level function_e01b371de259b8bc(self, var_911706cb675b75a6, undefined, params);
        var_bf227e93244da01c = undefined;
        var_aefadcf3309d2807 = 0;
      } else if(!var_20f9de4434ce659 && !self isonground() && var_4f01795ea3050b70) {
        if(!var_20f9de4434ce659) {
          var_20f9de4434ce659 = 1;
          var_bf227e93244da01c = self.origin[2];
        }
      } else if(var_20f9de4434ce659) {
        if(!isDefined(var_bf227e93244da01c) || self.origin[2] > var_bf227e93244da01c) {
          var_bf227e93244da01c = self.origin[2];
        }

        if(var_bf227e93244da01c) {
          var_911706cb675b75a6 = var_bf227e93244da01c - self.origin[2];
          var_73f15cdb6840b80d = params.var_ac24682c4931cf3b ?? level.zombie_augments[#"phdflopper_explosive_fall"].var_d081481e85881d0b ?? 120;

          if(params.var_8fee2f14e90784df && params.var_d4011240b855eb2e && !self.var_c7b08e28a6f1989b) {
            var_a794fcf3cf1c0f92 = 0;
            raytrace_contents = physics_createcontents(["physicscontents_clipshot", "physicscontents_itemclip", "physicscontents_water", "physicscontents_vehicle"]);
            trace = trace::ray_trace(self.origin, self.origin + (0, 0, -10000), undefined, raytrace_contents);

            if(trace["fraction"] < 1) {
              var_a794fcf3cf1c0f92 = abs(trace["position"][2] - self.origin[2]);

              if(var_a794fcf3cf1c0f92 > var_73f15cdb6840b80d) {
                self.var_c7b08e28a6f1989b = 1;
                playFXOnTag(params.var_8fee2f14e90784df, self, params.var_d4011240b855eb2e);
              }
            }
          }

          if(self isonground()) {
            if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"phdflopper_hair_trigger")) {
              var_b9e8363f5ee96839 = level.zombie_augments[#"phdflopper_hair_trigger"].var_eed2e5e9c5ecd5ff ?? 0.15;
              var_e9d371eec8177d97 = var_73f15cdb6840b80d * var_b9e8363f5ee96839;
              var_73f15cdb6840b80d = int(clamp(var_73f15cdb6840b80d - var_e9d371eec8177d97, 0, var_73f15cdb6840b80d));
            }

            if(var_911706cb675b75a6 > var_73f15cdb6840b80d) {
              level function_e01b371de259b8bc(self, var_911706cb675b75a6, #"phdflopper_explosive_fall", params);
            }

            if(self.var_c7b08e28a6f1989b) {
              stopFXOnTag(params.var_8fee2f14e90784df, self, params.var_d4011240b855eb2e);
              self.var_c7b08e28a6f1989b = undefined;
            }

            var_bf227e93244da01c = undefined;
            var_20f9de4434ce659 = 0;
          }
        }
      }
    }

    waitframe();
  }
}

function function_94cd6db602aa4b23(bundle, params) {
  return params.var_c0620c080291fa7e ?? bundle.var_57ba101772bb2898;
}

function function_51dafa789530df86(bundle, params) {
  return params.var_9ca502d06aa386ac ?? bundle.var_5cf6c2ec27e0663c;
}

function function_8569ca9a8073ce3b(bundle, params) {
  return params.var_14a03f706f832132 ?? bundle.var_61910efe1da8e2d4;
}

function private function_d442aa33e9d708f4(origin, radius, damage, var_b3cbd266eebbbb50, var_1f43a1a5ec69808, bundle, var_208308e2c81ad9ac, params) {
  if(!damage) {
    return;
  }

  var_39d723349679a97b = function_58ec2d2f2ecbcddb(origin, radius);

  foreach(var_551a793df8743ea in var_39d723349679a97b) {
    if(isent(var_551a793df8743ea)) {
      var_551a793df8743ea dodamage(damage, var_551a793df8743ea.origin, self, self, var_b3cbd266eebbbb50, "<explicitweaponnone>");
      continue;
    }

    if(var_551a793df8743ea.classname == "scriptable") {
      var_551a793df8743ea scriptabledodamage(damage, self, self, undefined, undefined);
    }
  }
}

function private function_58ec2d2f2ecbcddb(origin, radius) {
  var_a05788ecf87ec556 = level.activekillstreaks;
  var_cb22c35e3c5f04e4 = [[level.getactiveequipmentarray]]();
  turrets = getEntArray("misc_turret", #classname);
  mines = weapon::function_3aafcaf7ff6dea9e();
  var_9f3d72016a8b1747 = level.aisentryturrets.spawnedturrets;
  var_39d723349679a97b = arraycombineunique(var_a05788ecf87ec556, var_cb22c35e3c5f04e4, turrets, mines, var_9f3d72016a8b1747);
  var_3bb76653241dfeb9 = function_98d066e899de07f3(origin, radius, var_39d723349679a97b);
  return var_3bb76653241dfeb9;
}

function private function_98d066e899de07f3(origin, radius, var_1a3360c0c0b637b9) {
  radiussq = radius * radius;
  var_3bb76653241dfeb9 = [];

  foreach(var_551a793df8743ea in var_1a3360c0c0b637b9) {
    if(!player_utility::playersareenemies(self, var_551a793df8743ea)) {
      continue;
    }

    dist = distance2dsquared(origin, var_551a793df8743ea.origin);

    if(dist <= radiussq) {
      var_3bb76653241dfeb9[var_3bb76653241dfeb9.size] = var_551a793df8743ea;
    }
  }

  return var_3bb76653241dfeb9;
}

function private function_36182da959b473ce(allai) {
  start = self getEye();
  result = [];
  var_792e11054502c04b = [];

  if(getdvarint(@ "hash_8a928550763f7683", 0) == 1) {
    debug_data = {
      #debug_color: (0, 1, 1), #var_d4618b70ea2e3eee: 200, #var_19a11e8f8a4d1fa3: 0
    };
  }

  foreach(ai in allai) {
    if(ai == self) {
      continue;
    }

    entity_id = ai getentitynumber();

    if(var_792e11054502c04b[entity_id]) {
      continue;
    }

    var_7e1b047f99fdece2 = function_1c1f23a4ca6ef855(ai, start, debug_data);

    foreach(var_814dd4e8d07b90b2 in var_7e1b047f99fdece2) {
      result[result.size] = var_814dd4e8d07b90b2;
      var_792e11054502c04b[var_814dd4e8d07b90b2 getentitynumber()] = 1;
    }
  }

  if(getdvarint(@ "hash_8a928550763f7683", 0) == 1) {
    msg = "<dev string:x90>" + allai.size + "<dev string:xa6>";
    msg += "<dev string:xa8>" + debug_data.var_19a11e8f8a4d1fa3 + "<dev string:xa6>";
    msg += "<dev string:xba>" + result.size + "<dev string:xa6>";
    printtoscreen2d(300, 300, msg, debug_data.debug_color, 2, debug_data.var_d4618b70ea2e3eee);
  }

  return result;
}

function private function_1c1f23a4ca6ef855(ai, var_b7c07d8c6779e332, debug_data) {
  if(function_1634d44f0fbc0199(ai, debug_data)) {
    return [ai];
  }

  var_2535f195507fe72b = [ai getEye(), ai getcentroid(), ai.origin];

  foreach(var_492cffe6cd373f5a in var_2535f195507fe72b) {
    if(debug_data) {
      debug_data.var_19a11e8f8a4d1fa3++;
    }

    var_7e1b047f99fdece2 = function_33c92c9598fd9161(var_b7c07d8c6779e332, var_492cffe6cd373f5a, debug_data);

    if(var_7e1b047f99fdece2.size > 0) {
      return var_7e1b047f99fdece2;
    }
  }

  return [];
}

function private function_1634d44f0fbc0199(ai, debug_data) {
  var_83904e60aea08e43 = !navtrace(self.origin, ai.origin, self, 0);

  if(var_83904e60aea08e43) {
    if(getdvarint(@ "hash_8a928550763f7683", 0) == 1) {
      color = debug_data.debug_color;
      line(self.origin, ai.origin, color, 1, 1, debug_data.var_d4618b70ea2e3eee);
      debugstar(ai.origin, color, debug_data.var_d4618b70ea2e3eee, "<dev string:xd0>");
    }
  }

  return var_83904e60aea08e43;
}

function private function_33c92c9598fd9161(var_b7c07d8c6779e332, var_492cffe6cd373f5a, debug_data) {
  trace_result = trace::ray_trace_get_all_results(var_b7c07d8c6779e332, var_492cffe6cd373f5a, self);

  if(trace_result[0]["hittype"] == "hittype_world") {
    function_63b14a3ccde334c9(debug_data, var_b7c07d8c6779e332, var_492cffe6cd373f5a, trace_result[0]["<dev string:xea>"], "<dev string:xf3>", (1, 0, 0));

    return [];
  }

  var_7e1b047f99fdece2 = function_84923c763d49c54d(trace_result);

  function_63b14a3ccde334c9(debug_data, var_b7c07d8c6779e332, var_492cffe6cd373f5a, trace_result[0]["<dev string:xea>"], "<dev string:x106>" + var_7e1b047f99fdece2.size);

  return var_7e1b047f99fdece2;
}

function private function_84923c763d49c54d(trace_result) {
  result = [];

  foreach(hit in trace_result) {
    var_43f442316cce824b = hit["entity"];

    if(var_43f442316cce824b) {
      result = arraycombineunique(result, [var_43f442316cce824b]);
    }
  }

  return result;
}

function private function_63b14a3ccde334c9(debug_data, var_b7c07d8c6779e332, var_6fafe32872618441, var_68a4c77a75e77160, message, var_4e4ba64d7fa37394) {
  if(!debug_data) {
    return;
  }

  if(getdvarint(@ "hash_8a928550763f7683", 0) == 1) {
    color = var_4e4ba64d7fa37394 ?? debug_data.debug_color;
    line(var_b7c07d8c6779e332, var_6fafe32872618441, color, 1, 1, debug_data.var_d4618b70ea2e3eee);
    debugstar(var_68a4c77a75e77160, color, debug_data.var_d4618b70ea2e3eee, message);
  }
}

# /