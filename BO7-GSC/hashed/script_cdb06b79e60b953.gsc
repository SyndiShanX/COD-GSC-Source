/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_cdb06b79e60b953.gsc
*********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using script_5fdf68c7957b0d13;
#using script_734dce84c468439b;
#using script_7b1e082b2533e255;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_32a658caab52c73e;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"taser_shock", &init);
}

function init() {
  utility::registersharedfunc(#"taser_shock", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"taser_shock", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"taser_shock", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"taser_shock", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_5ae877ae67b55c63) {
    var_337abaf6a67108d0.var_74e61775a7374cdb = var_337abaf6a67108d0.var_5ae877ae67b55c63 * 1000;
  }

  if(var_337abaf6a67108d0.var_c9addbeaa0d2b76a) {
    var_337abaf6a67108d0.var_e361594ec2da7c62 = var_337abaf6a67108d0.var_c9addbeaa0d2b76a * 1000;
  }

  if(var_337abaf6a67108d0.var_d78bd03edcc50b78) {
    fx_id = "vfx_taser_shock_victim_sparks_" + var_337abaf6a67108d0.skilllevel;
    level._effect[fx_id] = loadfxasset(var_337abaf6a67108d0.var_d78bd03edcc50b78);
    var_337abaf6a67108d0.var_5520c3b23f123165 = fx_id;
  }

  if(var_337abaf6a67108d0.var_f6fa2645710a024c) {
    fx_id = "vfx_taser_shock_on_damage_victim_sparks_" + var_337abaf6a67108d0.skilllevel;
    level._effect[fx_id] = loadfxasset(var_337abaf6a67108d0.var_f6fa2645710a024c);
    var_337abaf6a67108d0.var_48928bc580f8f6c1 = fx_id;
  }

  if(var_337abaf6a67108d0.var_b88e2f6d739e8b15) {
    fx_id = "vfx_taser_shock_on_damage_attacker_sparks_" + var_337abaf6a67108d0.skilllevel;
    level._effect[fx_id] = loadfxasset(var_337abaf6a67108d0.var_b88e2f6d739e8b15);
    var_337abaf6a67108d0.var_81a469a83aee3c70 = fx_id;
  }
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.var_382a99364f810ca8];
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_dc4a17391c356ce5, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_f1b7479d2fc17e37, "<dev string:x4e>");
  assert(var_337abaf6a67108d0.var_4084a35413695689, "<dev string:x7d>");
  assert(var_337abaf6a67108d0.var_2b3385755f1b80c5, "<dev string:xa9>");
  assert(var_337abaf6a67108d0.var_b7d27aad072df4ba, "<dev string:xdb>");
  assert(var_337abaf6a67108d0.var_7f509dba190657ab, "<dev string:x10b>");
  var_3c793eed5f22ab1a = {
    #var_35432dda4c4b63e8: 0, #var_1017e28c7d8f86ed: 0, #bundle: var_337abaf6a67108d0
  };
  assert(!callback::exists(#"hash_2f7a081cd065e655", &function_337e7b0e560736c, var_3c793eed5f22ab1a, 1));
  callback::add(#"hash_2f7a081cd065e655", &function_337e7b0e560736c, var_3c793eed5f22ab1a);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  assert(callback::exists(#"hash_2f7a081cd065e655", &function_337e7b0e560736c, undefined, 1));
  callback::remove(#"hash_2f7a081cd065e655", &function_337e7b0e560736c);
}

function private function_7054cbfc2446423c(var_fbf1df48ead5af97, var_d805eec33be1154a) {
  if(self.var_ca4816fc2d60d8d1) {
    foreach(tag in self.var_ca4816fc2d60d8d1) {
      if(var_d805eec33be1154a && var_fbf1df48ead5af97.body tagexists(tag)) {
        thread function_c04ca285d44309f4(var_fbf1df48ead5af97.body, tag, var_d805eec33be1154a);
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

function private function_337e7b0e560736c(params, var_da55798eb12048a0) {
  bundle = var_da55798eb12048a0.bundle;

  if(function_5df395b64494dd63(params, var_da55798eb12048a0, bundle)) {
    for(i = 0; i < bundle.var_f1b7479d2fc17e37; i++) {
      params.victim thread function_23bf937ac56871f7(self, params, bundle);
    }
  }
}

function private function_5df395b64494dd63(params, var_da55798eb12048a0, bundle) {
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

  if(params.victim ai::get_ignoreme()) {
    return false;
  }

  if(!function_4de5a741f5baa1c4(params.victim, bundle)) {
    return false;
  }

  if(!function_5b0696cfd645fff9(params.victim, params.partname, bundle)) {
    return false;
  }

  if(getdvarint(@ "hash_c76f1d80ea7ae86a", 0)) {
    return true;
  }

  now = gettime();

  if(function_f24cb827ddded220(var_da55798eb12048a0, bundle, now)) {
    return false;
  }

  var_da55798eb12048a0.var_1017e28c7d8f86ed = now + (bundle.var_74e61775a7374cdb ?? 0);

  if(!utility::percent_chance(bundle.var_dc4a17391c356ce5)) {
    return false;
  }

  var_da55798eb12048a0.var_35432dda4c4b63e8 = now + (bundle.var_e361594ec2da7c62 ?? 0);
  return true;
}

function private function_4de5a741f5baa1c4(victim, bundle) {
  if(!player_utility::playersareenemies(self, victim)) {
    return false;
  }

  if(victim.type == "zombie") {
    var_c04e417f8531bdb5 = bundle.var_39d330a32d3136c7;
  } else if(victim.type == "human") {
    var_c04e417f8531bdb5 = bundle.var_a3b4c809e819e79a;
  }

  if(var_c04e417f8531bdb5) {
    var_fc2507aca41973ca = victim namespace_56c17948148b183f::function_93ea8042dfa88681();
    assert(var_fc2507aca41973ca, "<dev string:x13a>");

    if(var_fc2507aca41973ca > var_c04e417f8531bdb5) {
      return false;
    }
  }

  return true;
}

function private function_5b0696cfd645fff9(victim, tag, bundle) {
  if(bundle.var_b969c36981933eed && victim.var_ca4816fc2d60d8d1.size >= bundle.var_b969c36981933eed) {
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

function private function_f24cb827ddded220(var_da55798eb12048a0, bundle, now) {
  if(bundle.var_e361594ec2da7c62 && now < var_da55798eb12048a0.var_35432dda4c4b63e8) {
    return true;
  }

  if(bundle.var_74e61775a7374cdb && now < var_da55798eb12048a0.var_1017e28c7d8f86ed) {
    return true;
  }

  return false;
}

function private function_23bf937ac56871f7(attacker, params, bundle) {
  level endon(#"game_ended");
  self endon(#"death");
  tag = params.partname;
  var_3033f8c85bed01df = {
    #originalangles: params.victim.angles, #var_9e36a9b603d3cba4: params.vdir
  };

  if(!isDefined(self.var_ca4816fc2d60d8d1)) {
    self.var_ca4816fc2d60d8d1 = [];
  }

  var_ab44c4a15c5da65d = !function_f2448ab6b6514be1(tag);
  self.var_ca4816fc2d60d8d1[self.var_ca4816fc2d60d8d1.size] = tag;

  if(getdvarint(@ "hash_56edd46144f4364e", 0)) {
    iprintlnbold("<dev string:x15b>" + self.var_ca4816fc2d60d8d1.size);
  }

  if(self.type == "zombie") {
    damage = bundle.var_b7d27aad072df4ba;
  } else if(self.type == "human") {
    damage = bundle.var_7f509dba190657ab;
  }

  assert(damage, "<dev string:x18c>" + self.type);

  if(var_ab44c4a15c5da65d) {
    function_72181b270c141263(bundle, tag);
  }

  attacker function_4abaf817b8c5d1f4(bundle.var_81a469a83aee3c70, bundle.var_e2eaa86d923ee312, "tag_flash", attacker.origin);

  if(bundle.var_cd0bbe4dd544b119) {
    attacker function_fd928c67b484298d(self, bundle);
  }

  interval = bundle.var_2b3385755f1b80c5;
  var_3acd113c32d5235b = int(bundle.var_4084a35413695689 / interval);

  for(i = 0; i < var_3acd113c32d5235b; i++) {
    msg = utility::waittill_any_timeout(interval, "taser_shock_turned");

    if(msg == "taser_shock_turned") {
      break;
    }

    if(!self tagexists(tag)) {
      break;
    }

    var_a1f4f35702e48590 = self gettagorigin(tag);
    callback::add(#"hash_70c49d15a6f8da89", &function_556a0424588b0426, var_3033f8c85bed01df);
    self dodamage(damage, var_a1f4f35702e48590, attacker, attacker, "MOD_ELEMENTAL_ELEC", bundle.var_382a99364f810ca8, "torso_upper");
    callback::remove(#"hash_70c49d15a6f8da89", &function_556a0424588b0426);
    function_4abaf817b8c5d1f4(bundle.var_48928bc580f8f6c1, bundle.var_cc9ead45526bdd4f, tag, var_a1f4f35702e48590);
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
    assert(callback::exists("<dev string:x1c2>", &function_7054cbfc2446423c, undefined, 1));
    callback::remove("killed_body_cloned", &function_7054cbfc2446423c);
    assert(callback::exists("<dev string:x1d5>", &on_turned));
    callback::remove("on_turned", &on_turned);
    self.var_ca4816fc2d60d8d1 = undefined;
  }

  if(!function_f2448ab6b6514be1(tag)) {
    self notify("taser_shock_removed_" + tag, tag);
  }
}

function private function_fd928c67b484298d(victim, bundle) {
  assert(bundle.var_645aabe511cc7eb5);

  if(victim.var_cc997278e6e6e01[#"taser_shock"]) {
    return;
  }

  if(utility::issharedfuncdefined(#"zombie_utils", #"hash_ed46e37d3efd53d3") && victim utility::callsharedfunc(#"zombie_utils", #"hash_ed46e37d3efd53d3")) {
    return;
  }

  if(bundle.var_886d2e0ac0b783f) {
    var_d7437a31e5bc7bb3 = victim namespace_56c17948148b183f::function_93ea8042dfa88681();

    if(var_d7437a31e5bc7bb3 && var_d7437a31e5bc7bb3 > bundle.var_886d2e0ac0b783f) {
      return;
    }
  }

  if(!utility::percent_chance(bundle.var_cd0bbe4dd544b119)) {
    return;
  }

  var_e3aa705aa59671ab = {
    #aistunduration: bundle.var_645aabe511cc7eb5, #source: #"taser_shock", #var_794fc2a038c4bc78: victim.origin
  };
  thread namespace_1737a6b20b5b89c4::function_c4c4f539eb76482f(var_e3aa705aa59671ab, victim);
}

function private function_4abaf817b8c5d1f4(var_dc49f85c9e3a42de, var_6154b136827fcee6, tag, var_fc556adf6144d481) {
  var_d805eec33be1154a = var_dc49f85c9e3a42de ? utility::getfx(var_dc49f85c9e3a42de) : undefined;

  if(var_d805eec33be1154a && self tagexists(tag)) {
    playFXOnTag(var_d805eec33be1154a, self, tag);
  }

  if(var_6154b136827fcee6) {
    playsoundatpos(var_fc556adf6144d481, var_6154b136827fcee6);
  }
}

function private function_72181b270c141263(bundle, tag) {
  var_d805eec33be1154a = bundle.var_5520c3b23f123165 ? utility::getfx(bundle.var_5520c3b23f123165) : undefined;

  if(var_d805eec33be1154a) {
    playFXOnTag(var_d805eec33be1154a, self, tag);
  }

  var_bf85a5dab2565c23 = self.var_ca4816fc2d60d8d1.size == 1;

  if(var_bf85a5dab2565c23) {
    if(bundle.var_20299f3f1206e763) {
      self playLoopSound(bundle.var_20299f3f1206e763);
    }

    assert(!callback::exists("<dev string:x1c2>", &function_7054cbfc2446423c, undefined, 1));
    callback::add("killed_body_cloned", &function_7054cbfc2446423c, var_d805eec33be1154a);
    assert(!callback::exists("<dev string:x1d5>", &on_turned));
    callback::add("on_turned", &on_turned);
  }

  thread function_91e1023158b59d33(var_d805eec33be1154a, bundle.var_20299f3f1206e763, tag);
}

function private function_91e1023158b59d33(var_d805eec33be1154a, var_a19d5d0e7a3d5227, tag) {
  self endon(#"death");
  self endon(#"game_ended");
  self waittill("taser_shock_removed_" + tag);

  if(var_d805eec33be1154a && self tagexists(tag)) {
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

function private function_556a0424588b0426(params, var_3033f8c85bed01df) {
  return [var_3033f8c85bed01df];
}