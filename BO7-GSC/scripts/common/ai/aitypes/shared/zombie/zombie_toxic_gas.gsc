/************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_toxic_gas.gsc
************************************************************************/

#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_c64d7b3dd0a8ccd6;

function function_406853fa76ebcedb(owner, origin, angles, id, time_limit, radius, height, var_ee3f4c4e2d0abb32, var_c5240dcad50a305b, var_adabf6abaf2ef311, var_b86fbe82414250d4, var_ed1e8748eaf4af04, var_9e573b758f2fd1f4) {
  settings = var_b86fbe82414250d4 ?? owner.var_d6894f01a36b4ff3;
  scriptable = settings.var_fda156cf6c87580d;

  if(!isDefined(scriptable)) {
    return;
  }

  toxic_gas = spawnscriptable(scriptable, origin, angles);

  if(!isDefined(toxic_gas)) {
    return;
  }

  toxic_gas.var_de80f1299517bfab = !isDefined(time_limit);
  toxic_gas.birthtime = gettime();
  toxic_gas.id = id;
  toxic_gas.var_51cf687c0934f7b3 = settings.var_daeac9b9c25be92e;
  toxic_gas.var_154ae54fe81648eb = settings.var_b925ce26d4355322;
  toxic_gas.var_e775fce2d39c7d52 = settings.var_50dff0e4a666eb78;
  toxic_gas.var_465d5e906a44f6b = settings.var_224b8ea7b39db70f;
  toxic_gas.var_e75b9985fcbae5ed = settings.var_459ee696dfd8814a;
  toxic_gas.var_965a2558ead863f4 = settings.var_28bf3e2551be542c;
  toxic_gas.var_c65714fa25d48f1c = settings.var_6270243427c9d95d;
  toxic_gas.radius = radius;
  toxic_gas.height = height;
  toxic_gas.var_c5240dcad50a305b = var_c5240dcad50a305b ?? 0;
  toxic_gas.team = owner.team;
  toxic_gas.var_adabf6abaf2ef311 = var_adabf6abaf2ef311;
  toxic_gas.var_ed1e8748eaf4af04 = var_ed1e8748eaf4af04;
  toxic_gas.var_9e573b758f2fd1f4 = var_9e573b758f2fd1f4;
  thread utility::function_51a662d7927dccc7(toxic_gas);
  callback::callback("zombie_toxic_gas_spawned", {
    #toxic_gas: toxic_gas
  });
  toxic_gas thread function_c562014685ace753(owner, toxic_gas);

  if(isDefined(time_limit)) {
    if(isDefined(radius)) {
      toxic_gas utility::function_7c10ea82c1e305b8("base", "on_" + radius);
    }

    toxic_gas thread function_786a431ef0a68605(toxic_gas, owner, var_ee3f4c4e2d0abb32, time_limit);
  } else {
    toxic_gas utility::function_7c10ea82c1e305b8("base", "on_" + toxic_gas.radius);
  }

  return toxic_gas;
}

function private function_786a431ef0a68605(toxic_gas, owner, var_ee3f4c4e2d0abb32, time) {
  toxic_gas endon(#"death");

  if(isDefined(var_ee3f4c4e2d0abb32)) {
    owner waittill(var_ee3f4c4e2d0abb32);
  }

  wait time;

  if(isDefined(toxic_gas)) {
    thread function_ec0d892977574f26(toxic_gas);
  }
}

function function_ec0d892977574f26(toxic_gas) {
  toxic_gas utility::ent_flag_set("toxic_gas_despawn");

  if(toxic_gas getscriptableparthasstate("base", "off_" + toxic_gas.radius)) {
    toxic_gas endon(#"death");
    toxic_gas utility::function_7c10ea82c1e305b8("base", "off_" + toxic_gas.radius);
    wait 5;
  }

  if(isDefined(toxic_gas)) {
    toxic_gas freescriptable();
  }
}

function private function_c562014685ace753(owner, toxic_gas) {
  toxic_gas endon(#"death");

  if(isDefined(owner)) {
    owner endon(#"death");
  }

  var_150b2a2b2471e6da = toxic_gas.var_ed1e8748eaf4af04;

  if(!var_150b2a2b2471e6da) {
    current_round = owner.round_number ?? (isai(owner) ? owner zombie_utils::function_4bf8f8029470b1a() : namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(toxic_gas.origin));
    var_150b2a2b2471e6da = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", current_round);
  }

  var_33e3fd370908c00b = owner.var_6246066f668ccf57 ?? 1;
  target_radius = toxic_gas.radius;
  radius = 0;
  start_time = gettime();
  var_13ce4e051de46d67 = 1000;
  end_time = gettime() + var_13ce4e051de46d67;

  while(isDefined(toxic_gas) && !toxic_gas utility::ent_flag("toxic_gas_despawn")) {
    var_45549fd77a8228c8 = clamp(math::lerp_fraction(start_time, end_time, gettime()), 0, 1);
    radius = math::lerp(0, target_radius, var_45549fd77a8228c8);
    targets = getplayersandaiarrayinradius(toxic_gas.origin, radius);

    foreach(target in targets ?? []) {
      if(target.team == owner.team && !toxic_gas.var_9722f23c01877fa2) {
        continue;
      }

      if(target.subclass == owner.subclass) {
        continue;
      }

      if(abs(target.origin[2] - toxic_gas.origin[2]) > toxic_gas.height) {
        continue;
      }

      if(target utility::isusingremote()) {
        continue;
      }

      function_2815e373fde0ad0e(owner, target, var_150b2a2b2471e6da, toxic_gas, var_33e3fd370908c00b, isDefined(toxic_gas.var_ed1e8748eaf4af04));
    }

    if(function_2d7e251dbc1ad2ff()) {
      cylinder(toxic_gas.origin - (0, 0, toxic_gas.height), toxic_gas.origin + (0, 0, toxic_gas.height), radius, (0.2, 1, 0.2));

      if(toxic_gas.var_de80f1299517bfab) {
        print3d(toxic_gas.origin, "<dev string:x24>", (0.2, 1, 0.2));
      }
    }

    waitframe();
  }
}

function private function_1d7bdbbfb9ba3666(target) {
  return target utility::ent_flag("in_toxic_gas");
}

function private function_2815e373fde0ad0e(owner, target, var_150b2a2b2471e6da, toxic_gas, var_33e3fd370908c00b, var_d1f6bea2f31a92ae) {
  if(target.var_ee697eaba1724382) {
    return;
  }

  if(!target utility::ent_flag("in_toxic_gas")) {
    if(isPlayer(target)) {
      var_4885ec6aa42e2792 = istrue(target utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide"));
      target utility::function_7c10ea82c1e305b8("phobos_toxic_gas", "on");

      if(isDefined(toxic_gas.var_51cf687c0934f7b3)) {
        pbgpostfxbundlestart(target, toxic_gas.var_51cf687c0934f7b3);
      }

      if(!var_4885ec6aa42e2792 && toxic_gas.var_c5240dcad50a305b == 0) {
        target val::set("toxic_gas", "sprint", 0);
      }
    }

    target utility::ent_flag_set("in_toxic_gas");
    target thread function_65de6860e48c74bb(toxic_gas);
  } else {
    target notify(#"reapply_toxic_gas");
  }

  target utility::delaythreadendon(level.framedurationseconds * 5, "reapply_toxic_gas", &utility::ent_flag_clear, "in_toxic_gas");

  if(isDefined(toxic_gas.var_965a2558ead863f4) && isDefined(toxic_gas.var_c65714fa25d48f1c)) {
    if(!target utility::ent_flag("toxic_gas_damaged_audio")) {
      target utility::ent_flag_set("toxic_gas_damaged_audio");
      target thread utility::ent_flag_clear_delayed("toxic_gas_damaged_audio", toxic_gas.var_c65714fa25d48f1c);
      target playlocalsound(toxic_gas.var_965a2558ead863f4);
    }
  }

  if(!target utility::ent_flag("toxic_gas_damaged")) {
    target utility::ent_flag_set("toxic_gas_damaged");
    target thread utility::ent_flag_clear_delayed("toxic_gas_damaged", toxic_gas.var_154ae54fe81648eb);

    if(isai(target)) {
      var_ab98a896c3190bf9 = toxic_gas.var_9e573b758f2fd1f4[target.type] ?? var_150b2a2b2471e6da;
      damage = function_f141034519d9e088(target, toxic_gas.var_e75b9985fcbae5ed, var_ab98a896c3190bf9);
    } else {
      if(!isDefined(target.var_c35539f716ad7430)) {
        target.var_c35539f716ad7430 = 0;
      }

      if(!isDefined(target.var_c1a0a5eb60f87a04)) {
        target.var_c1a0a5eb60f87a04 = 0;
      }

      var_44295dcc0b7398bb = gettime() - target.var_c35539f716ad7430;

      if(var_44295dcc0b7398bb > utility::function_4b74c15943231980(toxic_gas.var_e775fce2d39c7d52) || target.inlaststand) {
        target.var_c1a0a5eb60f87a04 = gettime();
      }

      target.var_c35539f716ad7430 = gettime();
      var_2e5e2b7a7afe4598 = utility::function_6f5d2e1f1ff70482(gettime() - target.var_c1a0a5eb60f87a04);
      var_69bfe2e847e6040b = undefined;

      foreach(pair in toxic_gas.var_465d5e906a44f6b) {
        if(!isDefined(pair.var_a95ee436898b4a2f)) {
          pair.var_a95ee436898b4a2f = 0;
        }

        if(!isDefined(var_69bfe2e847e6040b) || pair.var_a95ee436898b4a2f < var_2e5e2b7a7afe4598 && pair.var_a95ee436898b4a2f > var_69bfe2e847e6040b.var_a95ee436898b4a2f) {
          var_69bfe2e847e6040b = pair;
        }
      }

      damage = var_69bfe2e847e6040b.damagetick * var_33e3fd370908c00b;
    }

    var_e81103e2661fcffb = owner;

    if(!isalive(var_e81103e2661fcffb)) {
      if(!isDefined(toxic_gas.var_e81103e2661fcffb)) {
        toxic_gas.var_e81103e2661fcffb = utility::spawn_script_origin(toxic_gas.origin, toxic_gas.angles);
        assert(isDefined(toxic_gas.var_e81103e2661fcffb));
        toxic_gas thread utility::delete_on_death(toxic_gas.var_e81103e2661fcffb);
        toxic_gas.var_e81103e2661fcffb.team = toxic_gas.team;
      }

      var_e81103e2661fcffb = toxic_gas.var_e81103e2661fcffb;
    }

    toxic_gas.team = utility::get_enemy_team(target.team);
    var_4885ec6aa42e2792 = 0;

    if(isPlayer(target)) {
      var_4885ec6aa42e2792 = istrue(target utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide"));
    }

    var_dd1609612609230e = var_4885ec6aa42e2792 && target issprintsliding();
    var_50780cffb1e9be07 = 1073741824;

    if(!var_d1f6bea2f31a92ae) {
      var_50780cffb1e9be07 |= 65536;
    }

    target dodamage(damage, toxic_gas.origin, var_e81103e2661fcffb, toxic_gas.var_adabf6abaf2ef311 ?? toxic_gas, "MOD_ELEMENTAL_TOXIC", isalive(owner) ? owner.grenadeweapon : undefined, "none", undefined, var_50780cffb1e9be07);
  }
}

function private function_93c24e32daa6b491(tier) {
  switch (tier) {
    case 1:
      return "normal";
    case 2:
      return "special";
    case 3:
      return "elite";
    case 4:
      return "boss";
    default:
      assertmsg("<dev string:x2e>" + tier);
      break;
  }

  return "normal";
}

function private function_f141034519d9e088(target, var_e75b9985fcbae5ed, var_ab98a896c3190bf9) {
  damage = int(var_ab98a896c3190bf9 * 0.05);

  if(target.type == "zombie") {
    var_a5500c9a4db230a4 = target.aicategory;
  } else if(target.type == "human") {
    var_8fda4a0b6ae538e4 = target namespace_56c17948148b183f::function_93ea8042dfa88681();

    if(var_8fda4a0b6ae538e4) {
      var_a5500c9a4db230a4 = function_93c24e32daa6b491(var_8fda4a0b6ae538e4);
    }
  }

  foreach(pair in var_e75b9985fcbae5ed) {
    if(pair.damagecategory == var_a5500c9a4db230a4) {
      if(pair.damagetick > 1) {
        damage = int(pair.damagetick);
      } else {
        damage = int(var_ab98a896c3190bf9 * pair.damagetick);
      }

      break;
    }
  }

  return damage;
}

function private function_65de6860e48c74bb(toxic_gas) {
  self endon(#"death");
  var_d58c09e12a8065c4 = toxic_gas.var_51cf687c0934f7b3;
  thread function_4b80b0cdbd1ae46a(var_d58c09e12a8065c4);

  while(utility::ent_flag("in_toxic_gas")) {
    utility::function_adae3a467e19ce3("in_toxic_gas");
    waitframe();
    waittillframeend();
  }

  val::reset_all("toxic_gas");

  if(isPlayer(self) && isDefined(var_d58c09e12a8065c4)) {
    pbgpostfxbundleend(self, var_d58c09e12a8065c4);
  }

  utility::function_7c10ea82c1e305b8("phobos_toxic_gas", "deactivate");
  utility::function_7c10ea82c1e305b8("phobos_toxic_gas", "off");
  self notify(#"hash_61d160c6bfe37bdc");
}

function private function_4b80b0cdbd1ae46a(var_d58c09e12a8065c4) {
  self endon(#"disconnect");
  self endon(#"hash_61d160c6bfe37bdc");
  self waittill(#"death");

  if(isPlayer(self) && isDefined(var_d58c09e12a8065c4)) {
    pbgpostfxbundleend(self, var_d58c09e12a8065c4);
  }
}

function private function_2d7e251dbc1ad2ff() {
  return getdvarint(@ "hash_5fb50782171a59ca", 0) > 0;
}

# /