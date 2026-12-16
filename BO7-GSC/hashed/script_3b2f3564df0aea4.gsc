/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3b2f3564df0aea4.gsc
*********************************************/

#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_beam_attack.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_summon.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_leg.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_move.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_audio.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_missile.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_aetheric_energy.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_metabones.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_vehicle.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;

#namespace namespace_35eb954620186d13;

function precache(classname, aitypescriptbundle) {
  namespace_cd094b8e28ba2620::function_c656aff8b16e1569(aitypescriptbundle);
  var_4b4d72d84afd1ebd = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(var_4b4d72d84afd1ebd)) {
    utility::add_fx("hermes_immune_impact_vfx", var_4b4d72d84afd1ebd.var_5795287ff8e00e8b);
    utility::add_fx("hermes_immune_produce_energy_impact_vfx", var_4b4d72d84afd1ebd.var_95df9001529e820d);
  }
}

function private function_358c64f6ac74e0d3(params) {
  namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
  namespace_899cc3c11244cf86::function_bb4e848c26927853();
  namespace_d1e0088068405af1::function_9950dcd423bda79c();
  namespace_634706d56e26442c::function_b963907716ab4fd();
  namespace_9b10f981ac7b297e::function_7d58d6c5ab44526f();
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_fb927249bfe03afa);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_146454a55fe8ecba);
  callback::get_template(self.animsetname) callback::add("pre_killed_body_cloned", &function_4ada7eeb6c33ac49);
}

function function_b3311d566fd42efc(taskid) {
  profilestart();
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  callback::add("on_first_ai_init", &function_358c64f6ac74e0d3);
  self.var_33d9fb83f023e633 = 1;
  self.nocorpse = 1;
  namespace_634706d56e26442c::function_bee380dc920275a9();
  namespace_a98ca53d1bd456c0::function_66acb6346f3dee15();
  namespace_c63bb7fefb81629c::function_2ac61e94b3aca8d();
  namespace_cd094b8e28ba2620::function_3b8941826f6f2e84();
  namespace_d1e0088068405af1::function_a4ba33c958ed862();
  namespace_899cc3c11244cf86::function_1b71a5e6f3fa076b();
  namespace_1f09b8ce1a35ed60::function_e2f429afad625319();
  namespace_546589ffe99e2ae7::function_5e86efa0ac721b24();
  self.var_13518fb33ec73cc = 30;
  thread namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  var_2de9031f0bd6faa9 = getdvarfloat(@ "hash_cb61fa75cf8e08a0", 1);

  if(var_2de9031f0bd6faa9 < 1) {
    ai::function_38dbe69f03da5207(int(self.maxhealth * var_2de9031f0bd6faa9));
    self.var_9dd11279d5e371c7 *= var_2de9031f0bd6faa9;
    self.health = self.maxhealth;
  }

  self.var_69406e4f2cb0fc30 = var_2de9031f0bd6faa9;

  foreach(player in level.players) {
    player thread namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("zombie_hermes_healthbar", self);
  }

  zombie_utils::function_dfae6a5bd222c586(&function_dc6186ac56c4553b);
  self function_43a971093c992365(1);
  thread function_4a475f19d779822a();
  thread initscriptable();
  profilestop();
  return anim.success;
}

function private initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");
  utility::function_7c10ea82c1e305b8("base", "base_on");
}

function private function_dc6186ac56c4553b(params) {
  damage = params.idamage;
  var_62310dfbe87c8cec = 0;
  var_5ab00baee678502d = 0;

  if(namespace_634706d56e26442c::function_183caf1fd798f962(params)) {
    var_5388b58d351935f4 = utility::ent_flag("hit_by_vehicle_recently");
    utility::ent_flag_set("hit_by_vehicle_recently");
    utility::delaythreadendon(2, "hit_by_vehicle_recently", &utility::ent_flag_clear, "hit_by_vehicle_recently");
    params.eattacker utility::ent_flag_set("vehicle_collision_missile_protection");
    params.eattacker thread utility::ent_flag_clear_delayed("vehicle_collision_missile_protection", self.var_142f5d7f5981c58d ?? 5);

    if(var_5388b58d351935f4) {
      damage *= 0.001;
      params.var_d20799805edf0194 = 1;
    } else if(params.eattacker.var_b6a3f46ec4332fd8) {
      var_5ab00baee678502d = params.eattacker utility::ent_flag("aetheric_energy_imbued");
      damage_multiplier = namespace_634706d56e26442c::function_3b675e9a0c959e1d(self, params.eattacker, params);
      damage *= damage_multiplier;
      var_62310dfbe87c8cec = 1;
    } else {
      namespace_634706d56e26442c::function_3b675e9a0c959e1d(self, params.eattacker, params);
    }
  } else if(params.eattacker.vehicletype) {
    params.var_d20799805edf0194 = 1;
  }

  if(issubstr(params.sweapon.basename, "pluto_dg2") && params.eattacker.vehicle) {
    var_460991a6edf2e9bf = vehicle_occupancy::instance_is_registered(params.eattacker.vehicle) ? vehicle_occupancy::function_338f50d73ebf6fe4(params.eattacker.vehicle, params.eattacker) : undefined;

    if(var_460991a6edf2e9bf == "gunner") {
      damage *= getdvarfloat(@ "hash_2167c15972a53505", 4);
    }
  }

  var_fa73e4e06a81b041 = 0.8;
  var_cee395575559ddb9 = 3;

  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    paplevel = params.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.sweapon);

    if(paplevel >= var_cee395575559ddb9) {
      damage *= var_fa73e4e06a81b041;
    }

    if(paplevel >= 4) {
      damage *= 0.6;
    }
  }

  var_463a0a075d25ab80 = weapon::iswonderweapon(params.sweapon);

  if(utility::issharedfuncdefined(#"zombie", #"getplayerweaponrarity") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    rarity = params.eattacker namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(params.sweapon);

    if(rarity == 5 && !var_463a0a075d25ab80) {
      damage *= 0.8;
    }
  }

  if(var_463a0a075d25ab80) {
    damage *= getdvarfloat(@ "hash_1344da215a9d3218", 2);

    if(issubstr(params.sweapon.basename, "ww_firefly")) {
      damage *= getdvarfloat(@ "hash_d2b327d69aa59ee2", 1);
    }
  }

  if(issubstr(params.sweapon.basename, "liquid")) {
    damage *= getdvarfloat(@ "hash_70eeb3c6282166e1", 0.5);
  }

  if(arraycontains(["rocketlauncher"], params.sweapon.classname)) {
    damage *= 0.25;
  }

  if(arraycontains(["spread"], params.sweapon.classname)) {
    damage *= 1;
  }

  if(arraycontains(["dark_flare"], params.sweapon.basename)) {
    damage *= 0.5;
  }

  if(arraycontains(["turret"], params.sweapon.classname)) {
    damage *= 0.25;

    if(params.biscritical && isexplosivedamagemod(params.smeansofdeath)) {
      damage *= getdvarfloat(@ "hash_9888037acf1fedd4", 0.4);
    }
  } else if(params.biscritical && isexplosivedamagemod(params.smeansofdeath) && params.sweapon.damagemodcategory != #"lethal") {
    damage *= getdvarfloat(@ "hash_53ae9969f80d0173", 0.35);
  }

  if(issubstr(params.sweapon.basename, "warmachine")) {
    damage *= 0.5;
  }

  if(params.smeansofdeath == "MOD_MELEE" || params.sweapon.ismelee) {
    damage *= getdvarfloat(@ "hash_981c0b183e1549f2", 0.35);
  }

  if(self.var_b662c3ab73c360ee) {
    if(self.var_b662c3ab73c360ee.head === params.metabonename && !utility::time_has_passed(self.var_b662c3ab73c360ee.time, 4) && params.sweapon.classname === "grenade") {
      damage *= getdvarfloat(@ "hash_e24f72f035c65572", 5);
      params.biscritical = 1;
    }
  }

  var_e2c1af57196c0b57 = isPlayer(params.eattacker) ? params.eattacker getmovingplatformparent() : undefined;
  var_e88477d7eb370d4a = params.eattacker.vehicle || var_e2c1af57196c0b57.vehicletype;

  if(!var_e88477d7eb370d4a) {
    damage *= getdvarfloat(@ "hash_32ea6921f5323f2d", 0.75);
  }

  var_339d6cc1cd302213 = !namespace_899cc3c11244cf86::is_stunned(self) || namespace_899cc3c11244cf86::function_b28a26005b660b6b(self);
  var_60c99a09945a608e = namespace_899cc3c11244cf86::function_798e83d6bf762949(self) && var_339d6cc1cd302213 || utility::ent_flag("hermes_gamera_spin_immune");

  if(params.metabonename == "belly") {
    var_60c99a09945a608e = 0;
  }

  if(!var_60c99a09945a608e && damage >= self.health && self.health <= params.var_ff33243f5be1fe3b * self.maxhealth || getdvarint(@ "hash_80207547d0b458f3", 0) > 0) {
    damage = 1;
    thread function_405bbb5687625a77(params);
    return damage;
  }

  if(var_60c99a09945a608e) {
    if(!namespace_899cc3c11244cf86::function_b28a26005b660b6b(self)) {
      namespace_899cc3c11244cf86::function_8f74d1df92413c95(self, damage);
    }

    if(var_62310dfbe87c8cec) {
      if(var_5ab00baee678502d) {
        lower_bound = namespace_899cc3c11244cf86::function_c11303ef88c3dd(self);
        var_56773ce0b3d97ded = self.health - damage;

        if(var_56773ce0b3d97ded < lower_bound) {
          return int(max(self.health - lower_bound - 2000, 100));
        }

        return damage;
      }

      return 100;
    }

    return 0;
  } else if(!namespace_899cc3c11244cf86::is_stunned(self)) {
    var_56773ce0b3d97ded = self.health - damage;
    var_221fbd2cec98d5a9 = namespace_899cc3c11244cf86::function_98915705b8e6f7f5(self);

    if(var_56773ce0b3d97ded < var_221fbd2cec98d5a9 && !utility::ent_flag("hermes_gamera_spin")) {
      level callback::callback("vo_hermes_invulnerable", {
        #phase: namespace_899cc3c11244cf86::function_1421ccc41884851d(self)
      });
      thread namespace_d1e0088068405af1::function_7115fba9ef789d9(self);
    }

    var_54b058ef6c2aaca = namespace_899cc3c11244cf86::function_84e20c26b0bfba86(self);

    if(self.health - damage < var_54b058ef6c2aaca) {
      return int(max(self.health - var_54b058ef6c2aaca, 0));
    }
  }

  return damage;
}

function private function_fb927249bfe03afa(params) {
  if(isDefined(params.metabonename)) {
    if(namespace_1f09b8ce1a35ed60::function_343158931a6545a6(params.metabonename) || params.metabonename == "belly") {
      utility::function_32b24db3127bff40(params.metabonename + "_impact", "impact");

      if(isDefined(self.var_3c8a3678a0a31bdb)) {
        self.var_3c8a3678a0a31bdb += params.idamage;
      }
    }
  }

  var_f45c069c1f9834ba = arraycontains(["MOD_CRUSH"], params.smeansofdeath) && params.eattacker.vehicletype;

  if(!var_f45c069c1f9834ba && params.idamage > 1000 && params.smeansofdeath != "MOD_MELEE") {
    if(!isDefined(self.var_becf6aec57a489d8) || gettime() > self.var_becf6aec57a489d8) {
      self.var_becf6aec57a489d8 = gettime() + utility::function_4b74c15943231980(5);
      var_775686dcd1ed728d = 1;
      self function_6ecae54580d8f0aa(1, var_775686dcd1ed728d);
      zombie_vox::function_5ac4bed4a907abf5("pain_vox");
      utility::delaycallendon(5, "death", &function_6ecae54580d8f0aa, 0, 0);
    }
  }

  if(namespace_899cc3c11244cf86::function_4fd93d1d3fcae3e6(self)) {
    playFX(utility::getfx("hermes_immune_produce_energy_impact_vfx"), params.vpoint);
  } else if(utility::ent_flag("hermes_gamera_spin")) {
    playFX(utility::getfx("hermes_immune_impact_vfx"), params.vpoint);
  }

  namespace_1f09b8ce1a35ed60::function_a5583f43b9b86ee(params);
}

function private function_146454a55fe8ecba(params) {
  self.var_bf3c9fab13c40a37 = namespace_1f09b8ce1a35ed60::function_988400f6cf785828(self);
  self.var_a1cd695adbaaaa4e = namespace_1f09b8ce1a35ed60::function_a2c92859bf1bf97(self);
  namespace_1f09b8ce1a35ed60::function_3bcda9006a018fdc(self);
}

function private function_7967b606bd03ebf0(params) {
  var_7c5a818d43af69aa = self.var_bf3c9fab13c40a37;
  var_5e281b6e450433f = self.var_a1cd695adbaaaa4e;

  if(params.body) {
    params.body function_dd258a3da9a2b4a1(10);

    foreach(head in var_5e281b6e450433f) {
      params.body utility::function_32b24db3127bff40(head, "exposed");
    }
  }

  waitframe();

  if(params.body) {
    foreach(head in var_7c5a818d43af69aa) {
      params.body utility::function_32b24db3127bff40(head, "destroyed");
    }
  }

  wait 10;

  if(params.body) {
    params.body delete();
  }
}

function private function_4ada7eeb6c33ac49(params) {
  self.iscorpsefalling = 0;
}

function private function_4a475f19d779822a() {
  self endon(#"death");
  waitframe();

  if(isDefined(level.var_1e1564f4cf6aa674) || getdvarint(@ "hash_6dc3ee14c4a05c36", 0)) {
    var_2c360ac214485358 = 0.3;
    ai::function_38dbe69f03da5207(int(self.maxhealth * var_2c360ac214485358));
    self.var_9dd11279d5e371c7 *= var_2c360ac214485358;
    self.health = self.maxhealth;
    self.var_15b3c7c5e5bc403a = 0.17;
    self.var_bba8c3d43b9de7d7 = 1;

    if(level.players.size == 1) {
      self.var_1f06e3db65f4de8c = 0.5;
    }

    return;
  }

  var_6be53acd0b1cd70a = level.var_81dc9de2fda86a3f;
  round_difficulty = zombie_utils::function_4bf8f8029470b1a();

  if(round_difficulty < 50) {
    if(!var_6be53acd0b1cd70a) {
      self.var_bba8c3d43b9de7d7 = 1;
      self.var_15b3c7c5e5bc403a = 0.17;

      if(level.players.size == 1) {
        self.var_1f06e3db65f4de8c = 0.8;
      }

      self.var_142f5d7f5981c58d = 5;
      self.var_45dd78b65ba72097 = 0.25;
      self.var_f290c89ef95473b8 = 1;
    }

    return;
  }

  if(round_difficulty >= 50 && round_difficulty < 100) {
    self.var_3fb70b08726a5da0 = [0.85, 0.42, 0.07];
    self.var_1a69b6b0a7582d0c = [1, 0.78, 0.35];

    if(!var_6be53acd0b1cd70a) {
      self.var_bba8c3d43b9de7d7 = 1;
      self.var_15b3c7c5e5bc403a = 0.17;

      if(level.players.size == 1) {
        self.var_1f06e3db65f4de8c = 0.8;
      }

      self.var_142f5d7f5981c58d = 5;
      self.var_45dd78b65ba72097 = 0.25;
      self.var_f290c89ef95473b8 = 1;
    }

    return;
  }

  if(round_difficulty >= 100) {
    self.var_3fb70b08726a5da0 = [0.9, 0.5, 0.07];
    self.var_1a69b6b0a7582d0c = [1, 0.83, 0.43];
    self.var_bd523ebcb3040531 = 1;
    self.var_c036c75be54bf29f = 1.5;
  }
}

function private function_405bbb5687625a77(dmg_struct) {
  self notify(#"fake_death");
  self notify(#"hash_ce9a5bbc5b4c6bd");
  self.var_1480bf6f03b7e0be = dmg_struct;
  utility::ent_flag_set("marked_for_death");
  self function_786bb6aa1b76c7ee("marked_for_death", 1);
  level thread namespace_1f09b8ce1a35ed60::function_3bcda9006a018fdc(self);

  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
  }

  val::set("hermes_death", "damage", 0);
  val::set("hermes_death", "ignoreall", 1);
  asm::asm_setstate("death");
  utility::waittill_notify_or_timeout("end_fake_death", 18);

  if(isalive(self)) {
    self.var_b6fba264632f0984 = "hermes_fake_death";

    if(dmg_struct.eattacker) {
      self kill(self.origin, dmg_struct.eattacker, dmg_struct.einflictor, dmg_struct.smeansofdeath, dmg_struct.sweapon);
      return;
    }

    self kill();
  }
}