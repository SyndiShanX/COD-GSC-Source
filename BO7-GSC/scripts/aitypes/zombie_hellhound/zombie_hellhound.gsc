/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_hellhound\zombie_hellhound.gsc
*****************************************************************/

#using script_16ea1b94f0f381b3;
#using script_1b396f50949abc02;
#using scripts\aitypes\zombie_hellhound\zombie_hellhound_audio.gsc;
#using script_23b580b08abe064f;
#using scripts\aitypes\zombie_hellhound\zombie_hellhound_knockdown.gsc;
#using script_38c251115537f16e;
#using script_3b78d23dad7ec5be;
#using script_3badb8914eb5ac16;
#using script_7edf952f8921aa6b;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\status_effects\status_effects;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\equipment\molotov;
#using scripts\mp\rank;

#namespace zombie_hellhound;

function precache(classname, aitypescriptbundle) {
  function_2b0aa6cc3a3b2c8b(aitypescriptbundle);
}

function private function_cfbb84b3d7bc65b8(params) {
  namespace_e277f4152f404bbd::function_6f39238c8dd13230();
  zombie_melee::function_7919d25c0559f49a();
  callback::get_template(self.animsetname) callback::add("on_turned", &function_fd7643c56d126ffd);
  callback::get_template(self.animsetname) callback::add("shocked", &function_ce4fe5b7b95b73f6);
  callback::get_template(self.animsetname) callback::add("shocked_end", &function_f8cbef2738adcd18);
  callback::get_template(self.animsetname) callback::add("burned", &function_2080c9a8a657bc17);
  callback::get_template(self.animsetname) callback::add("burned_end", &function_ef6cb4c9a207699d);
  callback::get_template(self.animsetname) callback::add("napalm_burned", &function_2b8879e19ccaeef3);
  callback::get_template(self.animsetname) callback::add("napalm_burned_thermite", &function_aa4be0297708a8fa);
  callback::get_template(self.animsetname) callback::add("napalm_burned_end", &function_8b959aabb4069e99);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("spawn_animscripted", &function_e7fe1f8d4410ffd7);
  callback::get_template(self.animsetname) callback::add("zombie_melee", &function_82c00b437547d531);

  function_a6ef1977244d3fe2();
}

function function_cc6153da512d645(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  callback::add("on_first_ai_init", &function_cfbb84b3d7bc65b8);
  zombie_melee::function_2cc3729a3cdeadbf("walk", 64);
  zombie_melee::function_2cc3729a3cdeadbf("run", 160);
  zombie_melee::function_2cc3729a3cdeadbf("sprint", 220);
  zombie_melee::function_2cc3729a3cdeadbf("super_sprint", 220);
  zombie_utils::function_dfae6a5bd222c586(&function_6e88765a62e61d6b);
  self.allowstrafe = 0;
  self.var_7bd2fc702f01b407 = 1;

  if(getdvarint(@ "hash_e21e718cfe10e8c2") == 1) {
    if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.diggingenabled) {
      if(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.diggingitemspawnlist)) {
        thread function_15239deae51ca70b();
      }
    }
  }

  namespace_cb5e5accb77b91c7::function_578cd83f268c0cc3();
  zombie_melee::function_81d434ad7966b6f4();
  namespace_e277f4152f404bbd::function_d98d7202fbf6fc96();
  namespace_96f746e657c877bf::function_db81cd93849689a8();
  thread initscriptable();

  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_711f7fcb28081a9a) {
    thread function_14d919b1a01e1cd1();
  }

  return anim.success;
}

function initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();

  if(self isscriptable()) {
    var_cb29ce98f3e8a42f = 0;

    if(self getscriptablehaspart("cryofreeze") && self getscriptablepartstate("cryofreeze") == "cryofreeze_on") {
      var_cb29ce98f3e8a42f = 1;
    }

    if(!var_cb29ce98f3e8a42f) {
      utility::function_32b24db3127bff40("base", "base_on");
    }
  }
}

function private function_2b0aa6cc3a3b2c8b(aitypescriptbundle) {
  var_d6894f01a36b4ff3 = getscriptbundle("zombieaisettings:" + aitypescriptbundle.zombieaisetting);
  var_8be51e1b9af4b208 = getscriptbundle(var_d6894f01a36b4ff3.var_394d3c5e6fa40c50);
  utility::add_fx("hellhound_spawn_flash_fx", var_8be51e1b9af4b208.spawnvfx);
  utility::add_fx("hellhound_spawn_in_fx", var_8be51e1b9af4b208.var_11aeb5871ee9f669);
}

function private function_7967b606bd03ebf0(params) {
  if(utility::ent_flag("burned")) {
    if(isDefined(params.body)) {
      params.body utility::function_32b24db3127bff40("burned", "burned_on");
      params.body thread function_fc12a24729ef4e67();
    }
  } else if(utility::ent_flag("napalm_burned")) {
    if(isDefined(params.body)) {
      params.body utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
      params.body thread function_a67c6606a684a2dd();
    }
  } else if(utility::ent_flag("locust_ww_burned")) {
    params.body utility::function_32b24db3127bff40("burned_locust_ww", "burned_dead");
  } else if(utility::ent_flag("locust_ww_burned_pap")) {
    params.body utility::function_32b24db3127bff40("burned_locust_ww_pap", "burned_dead");
  }

  if(isDefined(self.var_662258bbac372f4d)) {
    self thread[[self.var_662258bbac372f4d]](params);
    return;
  }

  thread death_explode(params.body, params.eattacker);
}

function private function_fc12a24729ef4e67() {
  wait 3;

  if(isDefined(self)) {
    utility::function_7c10ea82c1e305b8("burned", "burned_off");
  }
}

function private function_a67c6606a684a2dd() {
  wait 3;

  if(isDefined(self)) {
    utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
  }
}

function private function_ce4fe5b7b95b73f6(var_e413418973ad5ea2) {
  utility::function_32b24db3127bff40("shocked", "shocked_on");
}

function private function_f8cbef2738adcd18(var_e413418973ad5ea2) {
  utility::function_7c10ea82c1e305b8("shocked", "shocked_off");
}

function private function_2080c9a8a657bc17(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_32b24db3127bff40("burned" + var_7dddc60e0205506b, "burned_on");
}

function private function_ef6cb4c9a207699d(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_32b24db3127bff40("burned" + var_7dddc60e0205506b, "burned_off");
}

function private function_2b8879e19ccaeef3(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
}

function private function_aa4be0297708a8fa(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on_thermite");
}

function private function_8b959aabb4069e99(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("napalm_burned");
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}

function private function_fd7643c56d126ffd(var_75e7c1be4fd022be) {
  zombie_utils::function_a8ce00e0448cb6f0("sprint", "turned", 26);
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");
}

function private death_explode(body, attacker) {
  level endon(#"game_ended");
  utility::function_32b24db3127bff40("base", "base_off");
  body utility::function_32b24db3127bff40("base", "base_on");
  var_e4608505a7697681 = 0.5;

  if(isDefined(self.asmname)) {
    statename = self asmgetcurrentstate(self.asmname);
    animid = asm::asm_getanim(self.asmname, statename);
    xanim = asm::asm_getxanim(statename, animid);

    if(isanimation(xanim)) {
      animlength = getanimlength(xanim);

      if(animhasnotetrack(xanim, "zombie_dog_explode")) {
        var_adbcd06227e8326f = getnotetracktimes(xanim, "zombie_dog_explode")[0];
        var_e4608505a7697681 = animlength * var_adbcd06227e8326f;
      }
    }
  }

  var_301d850c6dd9cd63 = spawnStruct();
  var_301d850c6dd9cd63.var_a7d48a95bf00eb0f = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a9eba73b4db0aec2;
  var_301d850c6dd9cd63.var_26d60828d52dbe5e = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_534e039a3993efd5;
  var_301d850c6dd9cd63.var_11e56719b4a07f70 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9a69d405c47f8b4d;
  var_301d850c6dd9cd63.var_e53f6343f1d63f7a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.flameduration;
  var_301d850c6dd9cd63.round_number = zombie_utils::function_4bf8f8029470b1a();
  wait var_e4608505a7697681;

  if(isDefined(body)) {
    blast_radius = 65;
    var_1f8653d34a5f6c99 = 17;
    var_ac81590c2cfb398c = 7;
    var_8979b52ef877cd78 = 0.1;
    body utility::function_32b24db3127bff40("death", "explode_on");
    tag = "j_spine2";
    var_b7b609abde6844aa = body gettagorigin(tag);
    var_b7b609abde6844aa = utility::groundpos(var_b7b609abde6844aa);
    var_a2ed83ab36ec43c8 = spawn("script_model", var_b7b609abde6844aa);

    if(!isDefined(var_a2ed83ab36ec43c8)) {
      var_a2ed83ab36ec43c8 = body;
      body function_dd258a3da9a2b4a1(var_301d850c6dd9cd63.var_e53f6343f1d63f7a + var_8979b52ef877cd78);
    }

    var_a2ed83ab36ec43c8.owner = attacker;
    var_a2ed83ab36ec43c8.weapon_name = "hellhound_molotov";
    var_a2ed83ab36ec43c8.weapon_object = nullweapon();
    var_a2ed83ab36ec43c8.prevent_knockdown = 1;
    var_a2ed83ab36ec43c8.var_d7594a5edcf54e30 = &function_d7594a5edcf54e30;
    level thread function_5c56e2d2591ca372(var_b7b609abde6844aa, blast_radius, var_1f8653d34a5f6c99, var_ac81590c2cfb398c, attacker, body, "MOD_EXPLOSIVE", var_301d850c6dd9cd63, var_a2ed83ab36ec43c8);
    level thread function_30461691650a2a72(var_b7b609abde6844aa, blast_radius, body);
    body thread function_e481cca7a0ef32b6(var_b7b609abde6844aa, var_301d850c6dd9cd63.var_e53f6343f1d63f7a, attacker, var_a2ed83ab36ec43c8);
    wait var_8979b52ef877cd78;

    if(!isDefined(body)) {
      return;
    }

    body hide();
    wait var_301d850c6dd9cd63.var_e53f6343f1d63f7a;

    if(isDefined(body)) {
      body delete();
    }

    if(isDefined(var_a2ed83ab36ec43c8)) {
      var_a2ed83ab36ec43c8 delete();
    }
  }
}

function private function_5c56e2d2591ca372(origin, radius, var_a45682402aaf604e, var_d795e8197507b57b, attacker, exploder, means_of_death, var_301d850c6dd9cd63, var_a2ed83ab36ec43c8) {
  level endon(#"game_ended");
  potential_targets = [];
  potential_targets = getaiarrayinradius(origin, radius);

  if(isDefined(exploder.team)) {
    players = getplayersinradius(origin, radius);
    var_aeacddf87ef52029 = [];

    foreach(player in players) {
      if(exploder.team != player.team) {
        var_aeacddf87ef52029[var_aeacddf87ef52029.size] = player;
      }
    }

    if(var_aeacddf87ef52029.size) {
      potential_targets = arraycombine(potential_targets, var_aeacddf87ef52029);
    }
  }

  if(!isDefined(attacker)) {
    attacker = var_a2ed83ab36ec43c8;
  }

  foreach(target in potential_targets) {
    if(!isalive(target) || target == exploder) {
      continue;
    }

    var_65c55325765f1984 = mapfloat(0, radius, var_a45682402aaf604e, var_d795e8197507b57b, distance(target.origin, origin));

    if(isai(target)) {
      n_round = var_301d850c6dd9cd63.round_number;

      if(n_round >= var_301d850c6dd9cd63.var_a7d48a95bf00eb0f) {
        if(n_round > var_301d850c6dd9cd63.var_26d60828d52dbe5e) {
          n_round = var_301d850c6dd9cd63.var_26d60828d52dbe5e;
        }

        var_884e66a2b9ea21cb = n_round - var_301d850c6dd9cd63.var_a7d48a95bf00eb0f + 1;
        var_b5ea3be9d1a829aa = 1 + var_301d850c6dd9cd63.var_11e56719b4a07f70;
        var_7d1e526fec068901 = pow(var_b5ea3be9d1a829aa, var_884e66a2b9ea21cb);
        var_65c55325765f1984 = int(var_65c55325765f1984 * var_7d1e526fec068901);
      }
    }

    var_65c55325765f1984 = int(var_65c55325765f1984);
    target dodamage(var_65c55325765f1984, origin, attacker, var_a2ed83ab36ec43c8, means_of_death, undefined, "torso_lower");
  }
}

function private function_30461691650a2a72(origin, radius, exploder) {
  potential_targets = getaiarrayinradius(origin, radius);

  foreach(target in potential_targets) {
    if(!isalive(target) || target == exploder) {
      continue;
    }

    if(target.aicategory == "normal" && !issubstr(target.subclass, "zombie_base_armored") && !target zombie_knockdown::function_19d6107cb6bdff5c()) {
      target zombie_knockdown::function_6fc167d4a3590991(origin);
    }
  }
}

function private function_e481cca7a0ef32b6(var_f6a15c4c4115faa8, duration, attacker, var_a2ed83ab36ec43c8) {
  if(!isDefined(attacker)) {
    return;
  }

  if(isDefined(level.var_3e74032bbe4a375f)) {
    burnbundle = level.var_3e74032bbe4a375f;
  } else {
    burnbundle = spawnStruct();
    burnbundle.var_c3f25b11c2247a29 = 2;
    burnbundle.var_7ceb375188b38c13 = 2;
    burnbundle.var_78880e1476d45684 = 2;
    burnbundle.var_29dd3c8b7a515774 = 0.2;
    burnbundle.var_61041a515545d346 = "";
    burnbundle.var_35807474702938c6 = 1;
  }

  var_a2ed83ab36ec43c8.var_5b038f631de3ad97 = burnbundle;
  var_a2ed83ab36ec43c8.blueprintdefindex = 0;
  var_a2ed83ab36ec43c8.var_97012a1fe11397 = burnbundle.var_97012a1fe11397;
  var_a2ed83ab36ec43c8.var_8ff93b06c28b78e2 = burnbundle.var_8ff93b06c28b78e2;
  var_234cdf722852c327 = level.equipment.table["equip_molotov_hellhound"] ?? level.equipment.table["equip_molotov"];

  if(var_234cdf722852c327.objweapon) {
    burnbundle.useweapon = var_234cdf722852c327.objweapon;
  }

  thread molotov::molotov_simulate_impact(var_a2ed83ab36ec43c8, var_f6a15c4c4115faa8, (0, 0, 1), undefined, (0, 0, 100), gettime(), "equip_molotov_hellhound_pool_mp_p");
  thread function_2a503525676c57e(var_f6a15c4c4115faa8);
}

function private function_2a503525676c57e(position) {
  self endon(#"death");
  ignore = undefined;

  if(isalive(ignore)) {
    ignore = self;
  }

  trace = trace::_bullet_trace(position + (0, 0, 20), position, 0, ignore);
  var_3051911490153b0c = trace["surfacetype"] == "surftype_water";

  if(!var_3051911490153b0c) {
    if(isDefined(self)) {
      utility::function_32b24db3127bff40("death_impact", "impact_on");
    }
  }
}

function private function_6e88765a62e61d6b(params) {
  if(isDefined(params.einflictor) && params.einflictor.weapon_name == "hellhound_molotov") {
    params.var_d20799805edf0194 = 1;
    return 0;
  }

  if(isDefined(self.var_ef6139ebe4f0f95a)) {
    newdamage = self[[self.var_ef6139ebe4f0f95a]](params);

    if(isDefined(newdamage)) {
      return newdamage;
    }
  }

  return params.idamage;
}

function private function_e7fe1f8d4410ffd7(params) {
  level endon(#"game_ended");
  self endon(#"death");
  var_9be9559dfb0f242c = "show_hound";
  val::set("spawn_anim", "hide", 1);
  thread function_87bce3edb6e5351e();
  scriptable = undefined;

  if(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.spawnscriptable)) {
    scriptable = spawnscriptable(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.spawnscriptable, self.origin + (0, 0, 90), self.angles);
    scriptable setscriptablepartstate("spawn_fx", "spawn_loop");
  }

  thread function_e5990b59d48c79e2(scriptable, var_9be9559dfb0f242c);
  waitframe();
  show_time = 2;

  if(isDefined(self.asmname)) {
    var_377c4a4461cc5c49 = undefined;

    if(isDefined(params) && isDefined(params.aliasname)) {
      var_377c4a4461cc5c49 = [params.aliasname];
    }

    statename = self asmgetcurrentstate(self.asmname);
    animid = asm::asm_getanim(self.asmname, statename, var_377c4a4461cc5c49);
    xanim = asm::asm_getxanim(statename, animid);
    animlength = getanimlength(xanim);

    if(animhasnotetrack(xanim, var_9be9559dfb0f242c)) {
      frac = getnotetracktimes(xanim, var_9be9559dfb0f242c)[0];
      show_time = animlength * frac;
    }
  }

  wait show_time;
  self notify(var_9be9559dfb0f242c);

  if(isalive(self)) {
    self notify(#"hash_a9833738d9de1b00");
    thread function_f1e27f3adf7be233();

    if(isalive(self)) {
      val::reset_all("spawn_anim");
    }
  }
}

function private function_87bce3edb6e5351e() {
  wait 10;

  if(isalive(self)) {
    val::reset_all("spawn_anim");
  }
}

function private function_e5990b59d48c79e2(scriptable, end_note) {
  level endon(#"game_ended");
  utility::waittill_any(end_note, "death");

  if(isDefined(scriptable)) {
    scriptable freescriptable();
  }
}

function private function_f1e27f3adf7be233() {
  utility::function_32b24db3127bff40("spawn_fx", "spawn_flash");
}

function function_61183ed213dc12ae(item_count) {
  self endon(#"death");
  level endon(#"game_ended");

  if(!isDefined(item_count)) {
    item_count = 1;
  }

  thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("dig", "hellhound_dig_complete", undefined, undefined, undefined);
  utility::function_32b24db3127bff40("digging", "digging_on");
  self waittill(#"hellhound_dig_complete");
  utility::function_32b24db3127bff40("digging", "digging_off");

  if(isDefined(self.var_bd22ba6c600a23a3)) {
    closestplayer = namespace_73f2f17a4719eb02::function_6c0182e951281eab();

    if(distancesquared(closestplayer.origin, self.origin) > 40000) {
      self waittill(#"hash_383911d9e31b7523");
    }

    wait 0.75;
    var_f06c3d8143b76949 = self gettagorigin("j_head");
    item = namespace_9d8e359c3b1041e5::spawnpickupfromlistsharedfunc(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.diggingitemspawnlist, item_count, var_f06c3d8143b76949);
  } else {
    item = namespace_9d8e359c3b1041e5::spawnpickupfromlistsharedfunc(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.diggingitemspawnlist, item_count, self.origin);
  }

  self.var_2723dd9262a6181d = 0;
}

function private function_15239deae51ca70b() {
  self endon(#"death");
  level endon(#"game_ended");
  self.var_2723dd9262a6181d = 0;
  var_6d385136f6bf8e72 = 30;

  while(true) {
    wait randomfloat(var_6d385136f6bf8e72);

    if(randomfloat(1) < 0.5) {
      var_dd3887f0e9e7ff79 = 0;

      if(status_effects::function_98e705c3c729bbbc("charm")) {
        var_dd3887f0e9e7ff79 = 1;
      }

      if(!self.var_2723dd9262a6181d) {
        if(var_dd3887f0e9e7ff79) {
          if(!isDefined(self.enemy) && !self.petting) {
            self.var_2723dd9262a6181d = 1;
            thread function_61183ed213dc12ae(1);
          }
        } else if(!isDefined(self.enemy)) {
          self.var_2723dd9262a6181d = 1;
          thread function_61183ed213dc12ae(1);
        }
      }
    }

    wait var_6d385136f6bf8e72;
  }
}

function private function_14d919b1a01e1cd1() {
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"hash_b5ac6afcb3d4d749");
    thread function_d6bcabb27859c9bf();
  }
}

function private function_d6bcabb27859c9bf() {
  var_9a5568d8b174bdf0 = 1;
  level endon(#"game_ended");
  self endon(#"death");
  self notify(#"hash_cb99671fc16ed10a");
  self endon(#"hash_cb99671fc16ed10a");
  zombie_utils::function_a8ce00e0448cb6f0("walk", "chase_slowdown", 15);
  wait var_9a5568d8b174bdf0;
  zombie_utils::function_a8ce00e0448cb6f0(undefined, "chase_slowdown");
}

function private function_82c00b437547d531(params) {
  if(isPlayer(params.var_2d2aab21299551f8)) {
    params.var_2d2aab21299551f8 utility::function_32b24db3127bff40("hellhoundMeleeVFX", "hit_fx");
  }
}

function private function_d7594a5edcf54e30() {
  attacker = self.owner;

  if(!isPlayer(attacker)) {
    return;
  }

  if(!isDefined(self.var_4ce2be89357100be)) {
    self.var_4ce2be89357100be = 0;
  }

  self.var_4ce2be89357100be++;
  attacker function_2f5f877a93fdf0d5(self.var_4ce2be89357100be);
}

function private function_2f5f877a93fdf0d5(var_4ce2be89357100be) {
  attacker = self;

  if(isPlayer(attacker) && var_4ce2be89357100be == 5) {
    points = rank::getscoreinfovalue(#"hash_22a1f2d8240d594d");

    if(isDefined(points)) {
      attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_22a1f2d8240d594d");
    }
  }
}

function private function_a6ef1977244d3fe2() {
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x35>", "<dev string:x54>", &function_774ff043bde4185e);
  devgui::function_77df7fe7dd273e10();
}

function private function_774ff043bde4185e(params) {
  player = level.players[0];
  ai_array = getaiarrayinradius(player.origin, 500);

  foreach(ai in ai_array) {
    if(!isalive(ai) || isDefined(ai.subclass) && !issubstr(ai.subclass, "<dev string:x66>")) {
      continue;
    }

    if(ai asmhasstate(ai.asmname, "<dev string:x77>")) {
      ai startliveragdoll();
      ai asm::function_7256f5ba459c840b("<dev string:x77>");
    }
  }
}

# /