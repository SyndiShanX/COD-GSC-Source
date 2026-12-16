/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_phobos\zombie_phobos.gsc
*********************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_jumpout.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_puke.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_melee.gsc;
#using scripts\mp\agents\nearby_player_scaling.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_collision.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_audio.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_spithose.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_tail_slam.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_head.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_leap.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_spit.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_move.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_roar.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_enraged.gsc;
#using scripts\common\ai;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_metabones;
#using scripts\common\callbacks;
#using scripts\common\metabone;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\visibility_mode;

#namespace zombie_phobos;

function precache(classname, aitypescriptbundle) {
  var_4b4d72d84afd1ebd = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(var_4b4d72d84afd1ebd)) {
    namespace_a7c522310deff703::function_f07df5f77bb2a165(var_4b4d72d84afd1ebd);
    namespace_ceebfa1b9f69f3a9::function_c7ce84b91493e6bf(var_4b4d72d84afd1ebd);
    namespace_2d0a57ffee9b23a0::function_f252f41a4c0efa0a(var_4b4d72d84afd1ebd);
    namespace_fd2d2fbc48dff5d5::function_e2f06c2d94b763ef(var_4b4d72d84afd1ebd);
    namespace_b0c007e629005afd::function_e0fd57a28c8b99cb(var_4b4d72d84afd1ebd);
    utility::add_fx("attached_zombie_impact_vfx", var_4b4d72d84afd1ebd.var_4c309f7c55b74272);
    utility::add_fx("oob_incoming_impact_vfx", var_4b4d72d84afd1ebd.var_cd1bc3f20ef66a0c);
  }
}

function private function_ef1baed3c21a54e0(params) {
  namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
  namespace_a7c522310deff703::function_9617329bae4ffaf4();
  namespace_ceebfa1b9f69f3a9::function_7190f4797876d15c();
  namespace_2d0a57ffee9b23a0::function_b688e1b873f45f93();
  namespace_fd2d2fbc48dff5d5::function_54867ff0ab30fc90();
  namespace_7e1f292ab5d9b01c::function_115f39adad17c83b();
  namespace_55a2faa9c153afbd::function_929bce1856d7c942();
  namespace_ca9978cebbb3215f::function_854c976a13f0454a();
  namespace_6c4d6141d1639ba9::function_6730a542a916ec66();
  namespace_9b5133e30c53a4d3::function_2487cd4ddfbb9cdc();
  namespace_b0c007e629005afd::function_7eeb3762f93011e();
  namespace_bb14c6e3fde48357::function_41f16ac1f5cce9f4();
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_45e6e16469c10a7f);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_319113490768e031);
}

function function_c2c68cdfecacff49(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  callback::add("on_first_ai_init", &function_ef1baed3c21a54e0);
  self.script_noragdoll = 1;
  self.allowfriendlyfire = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.var_13518fb33ec73cc = 30;
  self enabletraversals(0);
  self pushplayer(1);
  self function_66dc8b6ae969f66d(1);
  val::set("zombie_phobos_init", "high_net_lod", 1);
  self function_43a971093c992365(1);
  thread function_8d1976c3a1c610ff();
  namespace_a7c522310deff703::function_ff8ef10501240e6b();
  namespace_ceebfa1b9f69f3a9::function_aae67ffa93038822();
  namespace_2d0a57ffee9b23a0::function_806096f05c885258();
  namespace_fd2d2fbc48dff5d5::function_44bbfeb13acdc6b6();
  namespace_7e1f292ab5d9b01c::function_d8cebb9480b83583();
  namespace_55a2faa9c153afbd::function_3e1329d14155b4c();
  zombie_phobos_metabones::function_3da045e0b55b8624();
  namespace_ca9978cebbb3215f::function_69ef059d45b92064();
  namespace_4b1486fcece7bdc2::function_3094f70cd18ac6fd();
  namespace_d1ff8db911414941::function_af13db9806110652();
  namespace_6c4d6141d1639ba9::function_5daa33716317b8e0();
  namespace_9b5133e30c53a4d3::function_4b6b0082c790c2a2();
  namespace_b0c007e629005afd::function_2dc32514650981e8();
  utility::registersharedfunc(#"zombie_phobos", #"hash_9fb97592f200801e", &function_dc169a4b0c87f34d);
  zombie_utils::function_dfae6a5bd222c586(&function_724896e630cbef00);
  namespace_b58ecb41379ae0b1::function_fa733ec969f8f024();
  function_4a475f19d779822a();
  thread initscriptable();
  return anim.success;
}

function private function_8d1976c3a1c610ff() {
  level endon(#"game_ended");
  utility::ent_flag_wait_or_timeout("zombie_asm_init_finished", 3);
  namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();

  if(!level.var_15ce4166f92c5163) {
    foreach(player in level.players) {
      player namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("zombie_phobos_healthbar", self);
    }
  }
}

function private initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");
  utility::function_32b24db3127bff40("base", "base_on");
  zombie_phobos_metabones::function_b6fd756e481363de(self);
}

function private function_4a475f19d779822a() {
  if(isDefined(level.var_1e1564f4cf6aa674) || getdvarint(@ "hash_569f82d63bbcabcd", 0)) {
    ai::function_38dbe69f03da5207(int(self.maxhealth * 0.3));
    self.health = self.maxhealth;
    self.var_f6120eeb2c3892c1 = 0.3;
    self.var_fb527efaf58c60f3 = 1;
    return;
  }

  self.var_f6120eeb2c3892c1 = 1;
  round_difficulty = zombie_utils::function_4bf8f8029470b1a();
  self.var_29a30f491fe7cb9c = 0.7;

  if(round_difficulty >= 50 && round_difficulty < 100) {
    self.var_ff7e45f3eaf68ef1 = 1.5;
    self.var_bf863109d9eae9d = 0.7;
    self.var_29a30f491fe7cb9c = 0.5;
    return;
  }

  if(round_difficulty >= 100) {
    self.var_ff7e45f3eaf68ef1 = 2;
    self.var_bf863109d9eae9d = 0.7;
    self.var_29a30f491fe7cb9c = 0.1;
  }
}

function private function_ab2594117968a5e7(phobos, scene_struct) {
  bonedeathscene = phobos.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.bonedeathscene;
  scene_struct thread scene::play(undefined, undefined, bonedeathscene, getdvarfloat(@ "hash_ee53b68d4b6ad5c6", 0.01));
  var_7053e5f161b39662 = scene_struct scene::get_entity(0);
  return var_7053e5f161b39662;
}

function private function_484f1af303125d30(scene_struct) {
  scene_struct thread scene::stop();
  scene_struct scene::cleanup(1);
}

function private function_7967b606bd03ebf0(params) {
  if(isDefined(params.body)) {
    var_23785c82e407b454 = 0;

    while(var_23785c82e407b454 < 8) {
      params.body utility::function_7c10ea82c1e305b8("attached_zombie_" + var_23785c82e407b454 + 1, "destroyed");
      var_23785c82e407b454 += 1;
    }

    if(self.var_56bbd9da2c5ef389) {
      params.body utility::function_7c10ea82c1e305b8("enraged", "on");
      params.body utility::function_7c10ea82c1e305b8("eye", "enraged");
    }

    var_7c136433ed463c0 = params.body.origin;
    var_e002551eb767cefa = params.body.angles;
    scene_struct = {
      #angles: var_e002551eb767cefa, #origin: var_7c136433ed463c0
    };
    var_7053e5f161b39662 = function_ab2594117968a5e7(self, scene_struct);
    var_594ca39ac83f2a6d = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_66709bf1eb94854d;
    var_f1071446c95d413b = self.var_f1071446c95d413b ?? 60;
    visibility_mode::function_4e6c654251b854e0(var_7053e5f161b39662);
    var_7053e5f161b39662 hide();
    params.body function_dd258a3da9a2b4a1(20);
    params.body utility::waittill_notify_or_timeout("dissolve", 20);
    var_7053e5f161b39662 show();

    if(!isDefined(params.body)) {
      return;
    }

    params.body utility::function_7c10ea82c1e305b8("death_reveal", "death_reveal");
    params.body utility::function_7c10ea82c1e305b8("eye", "off");
    params.body utility::function_7c10ea82c1e305b8("enraged", "off");
    params.body utility::waittill_notify_or_timeout("hit_ground", 20);
    var_ab7257243c9dae4 = var_7c136433ed463c0 + anglesToForward(var_e002551eb767cefa) * 400;
    nearby_players = getplayersinradius(var_ab7257243c9dae4, 500);

    foreach(player in nearby_players) {
      player utility::knockback_flat(player.origin - var_ab7257243c9dae4, 1500);
    }

    wait 1;
    var_c312fb9b6b252cd0 = getdvarfloat(@ "hash_c768c1194006bd17", 45) * anglesToForward(var_e002551eb767cefa) + getdvarfloat(@ "hash_c768c0194006bae4", -45) * anglestoright(var_e002551eb767cefa);
    scriptable = spawnscriptable(var_594ca39ac83f2a6d, var_7c136433ed463c0 + var_c312fb9b6b252cd0, var_e002551eb767cefa);
    wait var_f1071446c95d413b;

    if(isDefined(scriptable)) {
      scriptable freescriptable();
    }

    if(level.var_405b4ed476bec54e) {
      function_484f1af303125d30(scene_struct);

      if(isent(params.body)) {
        params.body hide();
      }
    }
  }
}

function private function_724896e630cbef00(params) {
  if(self.var_cffd4250b352cef4) {
    return 0;
  }

  var_fa73e4e06a81b041 = 0.8;
  var_cee395575559ddb9 = 3;
  damage = params.idamage;

  if(issubstr(params.sweapon.basename, "rcxd")) {
    damage *= 0.01;
  }

  if(damage >= self.health && self.health <= params.var_ff33243f5be1fe3b * self.maxhealth) {
    damage = self.health - 1;

    if(params.eattacker.var_df04ece37c267e7a) {
      return damage;
    }

    self.var_1480bf6f03b7e0be = params;
    utility::ent_flag_set("marked_for_death");
    self function_786bb6aa1b76c7ee("marked_for_death", 1);
    utility::delaycallendon(45, "death", &kill);
    val::set("phobos_death", "damage", 0);
    function_dc169a4b0c87f34d(self);
    thread function_73d0ea342093a003();
    return damage;
  }

  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    paplevel = params.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.sweapon);

    if(paplevel >= var_cee395575559ddb9) {
      damage *= var_fa73e4e06a81b041;
    }

    if(arraycontains(["mg", "smg", "rifle"], params.sweapon.classname)) {
      damage *= 1;
    }

    if(arraycontains(["rocketlauncher"], params.sweapon.classname)) {
      damage *= 0.25;
    }

    if(arraycontains(["turret"], params.sweapon.classname)) {
      damage *= 0.25;

      if(params.biscritical && isexplosivedamagemod(params.smeansofdeath)) {
        damage *= getdvarfloat(@ "hash_da24f5f05d502853", 0.4);
      }
    } else if(params.biscritical && isexplosivedamagemod(params.smeansofdeath) && params.sweapon.damagemodcategory != #"lethal") {
      damage *= getdvarfloat(@ "hash_4709c1735dcffcf6", 0.35);
    }

    if(params.smeansofdeath == "MOD_BLEEDOUT") {
      damage *= self.var_29a30f491fe7cb9c ?? 1;
    }

    if(issubstr(params.sweapon.basename, "warmachine")) {
      damage *= 0.5;
    }

    if(params.smeansofdeath == "MOD_MELEE" || params.sweapon.ismelee) {
      damage *= getdvarfloat(@ "hash_5c5085becddc573b", 0.35);
    }
  }

  var_f7e93a7ad7662453 = namespace_9d8e359c3b1041e5::function_870440d8340968c0(self.subclass, zombie_utils::function_4bf8f8029470b1a(), 1);
  var_eae3ad2ac04a4d88 = isDefined(params.sweapon.basename) && (issubstr(params.sweapon.basename, "mark2") || issubstr(params.sweapon.basename, "dg2"));
  var_bafee8347bff2d71 = isDefined(params.sweapon.basename) && issubstr(params.sweapon.basename, "mark2r");
  var_3235adf7fdb75fec = var_eae3ad2ac04a4d88 && issubstr(params.sweapon.basename, "dg2");
  var_665632a35c91583d = issubstr(params.sweapon.basename, "raygun");
  var_f27162ef1912d024 = 0.075 * var_f7e93a7ad7662453 / self.maxhealth;
  var_349f4a5358b2b613 = getDvar(@ "hash_97f4350b8f96f108", "") != "" && issubstr(params.sweapon.basename, getDvar(@ "hash_97f4350b8f96f108", ""));

  if(isDefined(params.metabonename)) {
    var_7eb81777a4d4ad6c = metabone::function_906751e54d1bf5b3(params.metabonename);

    if((damage > var_7eb81777a4d4ad6c || var_eae3ad2ac04a4d88) && issubstr(params.metabonename, "attached")) {
      var_2f6ed935c7893f08 = 0.01;
      var_f27162ef1912d024 = var_2f6ed935c7893f08 * var_f7e93a7ad7662453 / self.maxhealth;

      if(damage < self.maxhealth * var_f27162ef1912d024) {
        if(var_eae3ad2ac04a4d88) {
          var_2f6ed935c7893f08 *= 2;
          damage *= 2000;
        }

        damage *= 10;
      } else {
        var_f27162ef1912d024 = params.var_ff33243f5be1fe3b;
      }

      params.biscritical = 1;
    }
  } else {
    if(var_3235adf7fdb75fec) {
      damage *= getdvarfloat(@ "hash_a8dcd8613a5d590e", 0.35);
    } else if(var_eae3ad2ac04a4d88) {
      damage *= getdvarfloat(@ "hash_dc66cce76f2df05a", 0.5);
    } else if(var_349f4a5358b2b613) {
      damage *= getdvarfloat(@ "hash_e1ffeaf2f9b0e71", 1);
    }

    if(var_bafee8347bff2d71) {
      damage *= 2.5;
    }
  }

  if(var_665632a35c91583d && !var_eae3ad2ac04a4d88) {
    damage *= 4;
  }

  params.var_ff33243f5be1fe3b = min(params.var_ff33243f5be1fe3b, var_f27162ef1912d024);
  return damage;
}

function private function_dc169a4b0c87f34d(phobos) {
  zombie_phobos_metabones::function_dc169a4b0c87f34d(phobos);
}

function private function_319113490768e031(params) {
  if(!level.var_15ce4166f92c5163) {
    thread function_73d0ea342093a003();
  }

  function_dc169a4b0c87f34d(self);
  self.var_56bbd9da2c5ef389 = namespace_9b5133e30c53a4d3::is_enraged();
}

function private function_73d0ea342093a003() {
  level endon(#"game_ended");

  if(self.var_5c986686a4df80fc) {
    utility::flag_wait_or_timeout("space_to_die", 20);
  }

  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
  }
}

function private function_45e6e16469c10a7f(params) {
  if(isDefined(params.metabonename)) {
    utility::function_7c10ea82c1e305b8(params.metabonename + "_impact", "weakpoint_impact");

    if(issubstr(params.metabonename, "attached")) {
      playFX(utility::getfx("attached_zombie_impact_vfx"), params.vpoint);
    }
  }

  if(self.var_cffd4250b352cef4) {
    playFX(utility::getfx("oob_incoming_impact_vfx"), params.vpoint);
  }

  if(params.idamage > 500 && params.smeansofdeath != "MOD_MELEE" && params.biscritical) {
    if(!isDefined(self.var_becf6aec57a489d8) || gettime() > self.var_becf6aec57a489d8) {
      self.var_becf6aec57a489d8 = gettime() + utility::function_4b74c15943231980(5);
      var_48fec4c3728ccce9 = params.shitloc == "head";
      var_246c0251dad1fee = params.shitloc == "torso_upper" || params.shitloc == "torso_lower";

      if(var_48fec4c3728ccce9 || var_246c0251dad1fee) {
        var_7fbc9caba037d6af = 0;
        angles = self.angles;
        origin = self.origin;

        if(var_48fec4c3728ccce9) {
          angles = self gettagangles("j_head");
          origin = self gettagorigin("j_head");
        }

        sphere(params.vpoint, 10);
        line(params.vpoint, origin);

        to_point = params.vpoint - origin;
        right = anglestoright(angles);
        dot = vectordot(to_point, right);

        if(dot > 0) {
          var_7fbc9caba037d6af = 1;
        }

        var_775686dcd1ed728d = ((var_48fec4c3728ccce9 ? 1 : 0) << 1 | (var_7fbc9caba037d6af ? 1 : 0)) + 1;
        self function_6ecae54580d8f0aa(1, var_775686dcd1ed728d);
        zombie_vox::function_5ac4bed4a907abf5("pain_vox");
        utility::delaycallendon(5, "death", &function_6ecae54580d8f0aa, 0, 0);
      }
    }
  }

  if(params.smeansofdeath == "MOD_MELEE" || getdvarint(@ "hash_affb07c0e2c908be", 1) > 0) {
    if(namespace_b0c007e629005afd::function_3b8d51841b7173d3(params.eattacker)) {
      namespace_b0c007e629005afd::function_c1f2696a8edc6e5c(self, params.eattacker);
      var_8decb5683644dc2f = self.var_b331e173161548c3;
      level thread function_3512264834e2b52d(var_8decb5683644dc2f, self);
    }
  }
}

function private function_3512264834e2b52d(var_8decb5683644dc2f, phobos) {
  self notify(#"hash_f18ad8723a2b604e");
  self endon(#"hash_f18ad8723a2b604e");
  utility::waittill_any_timeout(level.framedurationseconds, "marked_for_death");

  if(phobos utility::ent_flag("marked_for_death")) {
    foreach(player in var_8decb5683644dc2f) {
      if(isPlayer(player)) {
        callback::callback(#"hash_f994b5010602c07d", {
          #player: player
        });
      }
    }
  }
}