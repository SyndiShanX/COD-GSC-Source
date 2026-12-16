/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_26d1e98db2998df3.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_459d37d348a75c7f;
#using script_5bb3a0801b10adf3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\weapon;

#namespace namespace_32a658caab52c73e;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"taser_shock", &init);
}

function init() {
  utility::registersharedfunc(#"taser_shock", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"taser_shock", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  function_dae30526b3926999();
}

function private function_dae30526b3926999() {
  var_7c34069d474e21b9 = level.var_5ff959d4abc65644[#"taser_shock"];

  foreach(rarity, var_337abaf6a67108d0 in var_7c34069d474e21b9) {
    if(var_337abaf6a67108d0.var_d78bd03edcc50b78) {
      level._effect["vfx_taser_shock_victim_sparks_" + rarity] = loadfxasset(var_337abaf6a67108d0.var_d78bd03edcc50b78);
    }

    if(var_337abaf6a67108d0.var_f6fa2645710a024c) {
      level._effect["vfx_taser_shock_on_damage_victim_sparks_" + rarity] = loadfxasset(var_337abaf6a67108d0.var_f6fa2645710a024c);
    }

    if(var_337abaf6a67108d0.var_b88e2f6d739e8b15) {
      level._effect["vfx_taser_shock_on_damage_attacker_sparks_" + rarity] = loadfxasset(var_337abaf6a67108d0.var_b88e2f6d739e8b15);
    }
  }
}

function private function_9fa013dd9c4681cb(rarity) {
  var_3c793eed5f22ab1a = function_6dd475f2f5ef6d40(rarity);
  assert(!callback::exists(#"hash_2f7a081cd065e655", &function_337e7b0e560736c, var_3c793eed5f22ab1a, 1));
  callback::add(#"hash_2f7a081cd065e655", &function_337e7b0e560736c, var_3c793eed5f22ab1a);
  return true;
}

function private function_c51f1692ecb73bfe() {
  assert(callback::exists(#"hash_2f7a081cd065e655", &function_337e7b0e560736c, undefined, 1));
  callback::remove(#"hash_2f7a081cd065e655", &function_337e7b0e560736c);
}

function private function_6dd475f2f5ef6d40(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"taser_shock"][rarity];
  return {
    #var_d0525238b560327d: {
      #var_35432dda4c4b63e8: 0, #var_1017e28c7d8f86ed: 0, #var_c3e3f7dab8dac830: var_337abaf6a67108d0.var_886d2e0ac0b783f, #stunduration: var_337abaf6a67108d0.var_645aabe511cc7eb5, #var_a8a5536a666dfa66: var_337abaf6a67108d0.var_cd0bbe4dd544b119, #var_7b440beb9b4d820e: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_7f509dba190657ab, "taserShockHumanDamage is not defined in bundle"), #var_8c8053897439f1e9: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_b7d27aad072df4ba, "taserShockZombieDamage is not defined in bundle"), #interval: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_2b3385755f1b80c5, "taserShockDamageInterval is not defined in bundle"), #duration: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_4084a35413695689, "taserShockDuration is not defined in bundle"), #var_16d03d7b745f1711: var_337abaf6a67108d0.var_a3b4c809e819e79a, #var_37f169514477bd06: var_337abaf6a67108d0.var_39d330a32d3136c7, #var_d0ffe384b68ae06c: var_337abaf6a67108d0.var_b969c36981933eed, #var_3c8ce595ee20aeba: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_f1b7479d2fc17e37, "taserShockAttachCount is not defined in bundle"), #var_4fa5e4465ca668cb: (var_337abaf6a67108d0.var_c9addbeaa0d2b76a ?? 0) * 1000, #var_4868407632ab247a: (var_337abaf6a67108d0.var_5ae877ae67b55c63 ?? 0) * 1000, #chance: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_dc4a17391c356ce5, "taserShockChance is not defined in bundle")
    }, #fx: {
      #sfx: {
        #var_1ee6dc153aa962d4: var_337abaf6a67108d0.var_e2eaa86d923ee312, #var_c7b9df2061a65587: var_337abaf6a67108d0.var_cc9ead45526bdd4f, #var_faeb195e748c72bd: var_337abaf6a67108d0.var_20299f3f1206e763
      }, #vfx: {
        #var_f48a63151c090ad7: var_337abaf6a67108d0.var_b88e2f6d739e8b15 ? utility::getfx("vfx_taser_shock_on_damage_attacker_sparks_" + rarity) : undefined, #var_f32f5820817b1e44: var_337abaf6a67108d0.var_f6fa2645710a024c ? utility::getfx("vfx_taser_shock_on_damage_victim_sparks_" + rarity) : undefined, #var_2547925e932ccaba: var_337abaf6a67108d0.var_d78bd03edcc50b78 ? utility::getfx("vfx_taser_shock_victim_sparks_" + rarity) : undefined
      }
    }
  };
}

function private function_7054cbfc2446423c(var_fbf1df48ead5af97, var_4492e9dae1aa746f) {
  if(self.var_ca4816fc2d60d8d1) {
    var_d805eec33be1154a = var_4492e9dae1aa746f.var_2547925e932ccaba;

    foreach(tag in self.var_ca4816fc2d60d8d1) {
      if(var_d805eec33be1154a && var_fbf1df48ead5af97.body tagexists(tag)) {
        function_c04ca285d44309f4(var_fbf1df48ead5af97.body, tag, var_d805eec33be1154a);
      }
    }
  }
}

function private function_c04ca285d44309f4(corpse, tag, var_d805eec33be1154a) {
  stopFXOnTag(var_d805eec33be1154a, corpse, tag);
  wait 0.5;

  if(corpse) {
    stopFXOnTag(var_d805eec33be1154a, corpse, tag);
  }
}

function private function_337e7b0e560736c(params, var_3c793eed5f22ab1a) {
  if(function_5df395b64494dd63(params, var_3c793eed5f22ab1a.var_d0525238b560327d)) {
    for(i = 0; i < var_3c793eed5f22ab1a.var_d0525238b560327d.var_3c8ce595ee20aeba; i++) {
      params.victim thread function_23bf937ac56871f7(self, params.partname, var_3c793eed5f22ab1a.fx, var_3c793eed5f22ab1a.var_d0525238b560327d);
    }
  }
}

function private function_5df395b64494dd63(params, var_686b5547b5318646) {
  if(self.inlaststand) {
    return false;
  }

  if(!isalive(params.victim)) {
    return false;
  }

  if(!utility::isbulletdamage(params.smeansofdeath)) {
    return false;
  }

  if(weapon::issuperweapon(params.objweapon.basename)) {
    return false;
  }

  if(!params.partname) {
    return false;
  }

  if(!function_4de5a741f5baa1c4(params.victim, var_686b5547b5318646)) {
    return false;
  }

  if(!function_5b0696cfd645fff9(params.victim, params.partname, var_686b5547b5318646)) {
    return false;
  }

  if(getdvarint(@ "hash_c76f1d80ea7ae86a", 0)) {
    return true;
  }

  now = gettime();

  if(function_f24cb827ddded220(var_686b5547b5318646, now)) {
    return false;
  }

  var_686b5547b5318646.var_1017e28c7d8f86ed = now + var_686b5547b5318646.var_4868407632ab247a;

  if(!utility::percent_chance(var_686b5547b5318646.chance)) {
    return false;
  }

  var_686b5547b5318646.var_35432dda4c4b63e8 = now + var_686b5547b5318646.var_4fa5e4465ca668cb;
  return true;
}

function private function_4de5a741f5baa1c4(victim, var_686b5547b5318646) {
  if(!player_utility::playersareenemies(self, victim)) {
    return false;
  }

  if(victim.type == "zombie") {
    var_c04e417f8531bdb5 = var_686b5547b5318646.var_37f169514477bd06;
  } else if(victim.type == "human") {
    var_c04e417f8531bdb5 = var_686b5547b5318646.var_16d03d7b745f1711;
  }

  if(var_c04e417f8531bdb5) {
    var_fc2507aca41973ca = victim namespace_56c17948148b183f::function_93ea8042dfa88681();
    assert(var_fc2507aca41973ca, "<dev string:x24>");

    if(var_fc2507aca41973ca > var_c04e417f8531bdb5) {
      return false;
    }
  }

  return true;
}

function private function_5b0696cfd645fff9(victim, tag, var_686b5547b5318646) {
  if(var_686b5547b5318646.var_d0ffe384b68ae06c && victim.var_ca4816fc2d60d8d1.size >= var_686b5547b5318646.var_d0ffe384b68ae06c) {
    return false;
  }

  if(victim.var_ca4816fc2d60d8d1) {
    foreach(var_d8c451ec54e7a8fd in victim.var_ca4816fc2d60d8d1) {
      if(var_d8c451ec54e7a8fd == tag) {
        return false;
      }
    }
  }

  return true;
}

function private function_f24cb827ddded220(var_686b5547b5318646, now) {
  if(var_686b5547b5318646.var_4fa5e4465ca668cb && now < var_686b5547b5318646.var_35432dda4c4b63e8) {
    return true;
  }

  if(var_686b5547b5318646.var_4868407632ab247a && now < var_686b5547b5318646.var_1017e28c7d8f86ed) {
    return true;
  }

  return false;
}

function private function_23bf937ac56871f7(attacker, tag, var_1ed954dcf6cc74e9, var_686b5547b5318646) {
  level endon(#"game_ended");
  self endon(#"death");

  if(!isDefined(self.var_ca4816fc2d60d8d1)) {
    self.var_ca4816fc2d60d8d1 = [];
  }

  var_ab44c4a15c5da65d = !function_f2448ab6b6514be1(tag);
  self.var_ca4816fc2d60d8d1[self.var_ca4816fc2d60d8d1.size] = tag;

  if(getdvarint(@ "hash_56edd46144f4364e", 0)) {
    iprintlnbold("<dev string:x45>" + self.var_ca4816fc2d60d8d1.size);
  }

  if(self.type == "zombie") {
    damage = var_686b5547b5318646.var_8c8053897439f1e9;
  } else if(self.type == "human") {
    damage = var_686b5547b5318646.var_7b440beb9b4d820e;
  }

  assert(damage, "<dev string:x76>" + self.type);

  if(var_ab44c4a15c5da65d) {
    function_72181b270c141263(var_1ed954dcf6cc74e9, tag);
  }

  attacker function_4abaf817b8c5d1f4(var_1ed954dcf6cc74e9.vfx.var_f48a63151c090ad7, var_1ed954dcf6cc74e9.sfx.var_1ee6dc153aa962d4, "tag_flash", attacker.origin);

  if(var_686b5547b5318646.var_a8a5536a666dfa66) {
    attacker function_fd928c67b484298d(self, var_686b5547b5318646);
  }

  interval = var_686b5547b5318646.interval;
  var_3acd113c32d5235b = int(var_686b5547b5318646.duration / interval);

  for(i = 0; i < var_3acd113c32d5235b; i++) {
    msg = utility::waittill_any_timeout(interval, "taser_shock_turned");

    if(msg == "taser_shock_turned") {
      break;
    }

    var_a1f4f35702e48590 = self gettagorigin(tag);
    self dodamage(damage, var_a1f4f35702e48590, attacker, attacker, "MOD_ELEMENTAL_ELEC", "<explicitweaponnone>");
    function_4abaf817b8c5d1f4(var_1ed954dcf6cc74e9.vfx.var_f32f5820817b1e44, var_1ed954dcf6cc74e9.sfx.var_c7b9df2061a65587, tag, var_a1f4f35702e48590);
  }

  foreach(index, entry in self.var_ca4816fc2d60d8d1) {
    if(entry == tag) {
      self.var_ca4816fc2d60d8d1[index] = undefined;

      if(isint(index)) {
        function_cdc669dbc8ea2101(self.var_ca4816fc2d60d8d1);
      }

      break;
    }
  }

  if(self.var_ca4816fc2d60d8d1.size == 0) {
    assert(callback::exists("<dev string:xac>", &function_7054cbfc2446423c, undefined, 1));
    callback::remove("killed_body_cloned", &function_7054cbfc2446423c);
    assert(callback::exists("<dev string:xbf>", &on_turned));
    callback::remove("on_turned", &on_turned);
    self.var_ca4816fc2d60d8d1 = undefined;
  }

  if(!function_f2448ab6b6514be1(tag)) {
    self notify("taser_shock_removed_" + tag, tag);
  }
}

function private function_fd928c67b484298d(victim, var_686b5547b5318646) {
  assert(var_686b5547b5318646.stunduration);

  if(victim.var_cc997278e6e6e01[#"taser_shock"]) {
    return;
  }

  if(var_686b5547b5318646.var_c3e3f7dab8dac830) {
    var_d7437a31e5bc7bb3 = victim namespace_56c17948148b183f::function_93ea8042dfa88681();

    if(var_d7437a31e5bc7bb3 && var_d7437a31e5bc7bb3 > var_686b5547b5318646.var_c3e3f7dab8dac830) {
      return;
    }
  }

  if(!utility::percent_chance(var_686b5547b5318646.var_a8a5536a666dfa66)) {
    return;
  }

  var_e3aa705aa59671ab = {
    #aistunduration: var_686b5547b5318646.stunduration, #source: #"taser_shock", #var_794fc2a038c4bc78: victim.origin
  };
  thread namespace_1737a6b20b5b89c4::function_c4c4f539eb76482f(var_e3aa705aa59671ab, victim);
}

function private function_4abaf817b8c5d1f4(var_dc49f85c9e3a42de, var_6154b136827fcee6, tag, var_fc556adf6144d481) {
  if(var_dc49f85c9e3a42de && self tagexists(tag)) {
    playFXOnTag(var_dc49f85c9e3a42de, self, tag);
  }

  if(var_6154b136827fcee6) {
    playsoundatpos(var_fc556adf6144d481, var_6154b136827fcee6);
  }
}

function private function_72181b270c141263(var_1ed954dcf6cc74e9, tag) {
  var_4492e9dae1aa746f = var_1ed954dcf6cc74e9.vfx;

  if(var_4492e9dae1aa746f.var_2547925e932ccaba) {
    var_d805eec33be1154a = var_4492e9dae1aa746f.var_2547925e932ccaba;

    if(var_d805eec33be1154a) {
      playFXOnTag(var_d805eec33be1154a, self, tag);
    }
  }

  var_b1db3f7ca0b117da = var_1ed954dcf6cc74e9.sfx;
  var_bf85a5dab2565c23 = self.var_ca4816fc2d60d8d1.size == 1;

  if(var_bf85a5dab2565c23) {
    if(var_b1db3f7ca0b117da.var_faeb195e748c72bd) {
      self playLoopSound(var_b1db3f7ca0b117da.var_faeb195e748c72bd);
    }

    assert(!callback::exists("<dev string:xac>", &function_7054cbfc2446423c, undefined, 1));
    callback::add("killed_body_cloned", &function_7054cbfc2446423c, var_4492e9dae1aa746f);
    assert(!callback::exists("<dev string:xbf>", &on_turned));
    callback::add("on_turned", &on_turned);
  }

  thread function_91e1023158b59d33(var_d805eec33be1154a, var_b1db3f7ca0b117da.var_faeb195e748c72bd, tag);
}

function private function_91e1023158b59d33(var_d805eec33be1154a, var_a19d5d0e7a3d5227, tag) {
  self endon(#"death");
  self endon(#"game_ended");
  self waittill("taser_shock_removed_" + tag);

  if(var_d805eec33be1154a) {
    stopFXOnTag(var_d805eec33be1154a, self, tag);
  }

  if(!self.var_ca4816fc2d60d8d1 && var_a19d5d0e7a3d5227) {
    self stoploopsound(var_a19d5d0e7a3d5227);
  }
}

function private function_f2448ab6b6514be1(tag) {
  if(self.var_ca4816fc2d60d8d1) {
    foreach(var_d8c451ec54e7a8fd in self.var_ca4816fc2d60d8d1) {
      if(var_d8c451ec54e7a8fd == tag) {
        return true;
      }
    }
  }

  return false;
}

function private on_turned(params) {
  self notify(#"taser_shock_turned");
}