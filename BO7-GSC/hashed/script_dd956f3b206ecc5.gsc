/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_dd956f3b206ecc5.gsc
*********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\supers;

#namespace namespace_1b023c2368b39868;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"equipment_pop", &init);
}

function init() {
  utility::registersharedfunc(#"equipment_pop", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"equipment_pop", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"equipment_pop", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"on_ai_damaged", &function_e6d3aa1da950bd63);
  level callback::add(#"on_ai_killed", &function_5c1cbf37de0d859c);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_62d1258ee9a7f587) {
    var_337abaf6a67108d0.var_2c3acd5ab20ac37 = var_337abaf6a67108d0.var_62d1258ee9a7f587 * 1000;
  }

  if(var_337abaf6a67108d0.var_7c8bbd1c44f89693) {
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_7c8bbd1c44f89693);
    fx_id = "equipment_pop_vfx_" + var_337abaf6a67108d0.skilllevel;
    level._effect[fx_id] = var_79c19d93af41a9e7;
    var_337abaf6a67108d0.var_1ef7771135ecdade = fx_id;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_da9e9ea52c3a20fc = {
    #var_827b6a0825d4e729: undefined, #var_f3d1266e5454bfe8: undefined, #var_1132b60cd0d9bf92: undefined, #bundle: var_337abaf6a67108d0
  };
  assert(!callback::exists(#"hash_b99dff90394eb45e", &function_e6d3aa1da950bd63));
  assert(!callback::exists(#"hash_d17849261acc0f51", &function_e6d3aa1da950bd63));
  callback::add(#"hash_b99dff90394eb45e", &function_e6d3aa1da950bd63);
  callback::add(#"hash_d17849261acc0f51", &function_e6d3aa1da950bd63);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_da9e9ea52c3a20fc = undefined;
  assert(callback::exists(#"hash_b99dff90394eb45e", &function_e6d3aa1da950bd63));
  assert(callback::exists(#"hash_d17849261acc0f51", &function_e6d3aa1da950bd63));
  callback::remove(#"hash_b99dff90394eb45e", &function_e6d3aa1da950bd63);
  callback::remove(#"hash_d17849261acc0f51", &function_e6d3aa1da950bd63);
}

function private function_e6d3aa1da950bd63(params) {
  return function_476907648f24b616(params, 1);
}

function private function_5c1cbf37de0d859c(params) {
  return function_476907648f24b616(params, 0);
}

function private function_476907648f24b616(params, var_40d49da6a16c69ad) {
  victim = params.victim ?? self;
  original_attacker = params.attacker ?? params.eattacker;
  attacker = original_attacker.owner ?? original_attacker;
  weapon = params.objweapon ?? params.sweapon;
  inflictor = params.einflictor ?? params.inflictor;
  var_da55798eb12048a0 = attacker.var_da9e9ea52c3a20fc;
  bundle = var_da55798eb12048a0.bundle;

  if(victim function_731392e441f8fd56(original_attacker, attacker, weapon, var_40d49da6a16c69ad, inflictor, var_da55798eb12048a0, bundle)) {
    var_7bf66648a3f62aa9 = {
      #var_3b55b60765b98d29: [], #var_37be93f6c213c614: bundle.var_c6fe186ad8aa3e66, #objweapon: params.objweapon, #partname: params.partname, #modelindex: params.modelindex, #timeoffset: params.timeoffset, #shitloc: params.shitloc, #vdir: params.vdir, #vpoint: params.vpoint, #idflags: params.idflags, #idamage: params.idamage, #inflictor: attacker, #probability: bundle.var_26c0fd7eff8da3a8, #player: attacker
    };

    if(bundle.var_ef8ca4c7d696075b) {
      var_c04e417f8531bdb5 = bundle.var_ef8ca4c7d696075b;

      if(var_c04e417f8531bdb5 >= 1) {
        var_7bf66648a3f62aa9.var_3b55b60765b98d29[var_7bf66648a3f62aa9.var_3b55b60765b98d29.size] = 1;
      }

      if(var_c04e417f8531bdb5 >= 2) {
        var_7bf66648a3f62aa9.var_3b55b60765b98d29[var_7bf66648a3f62aa9.var_3b55b60765b98d29.size] = 2;
      }

      if(var_c04e417f8531bdb5 >= 3) {
        var_7bf66648a3f62aa9.var_3b55b60765b98d29[var_7bf66648a3f62aa9.var_3b55b60765b98d29.size] = 3;
      }
    }

    assert(var_7bf66648a3f62aa9.var_3b55b60765b98d29.size > 0, "<dev string:x24>");

    if(utility::issharedfuncdefined(#"skills", #"hash_79530ea7319d30d6")) {
      result = victim utility::callsharedfunc(#"skills", #"hash_79530ea7319d30d6", var_7bf66648a3f62aa9);

      if(result) {
        effect_id = utility::getfx(bundle.var_1ef7771135ecdade);

        if(!effect_id) {
          return;
        }

        playFXOnTag(effect_id, attacker, "j_spine4");
        attacker function_b01a7648f257a5ef(var_da55798eb12048a0, inflictor);
      }
    }
  }

  return params.idamage;
}

function private function_17dc33a346056044(var_da55798eb12048a0, bundle, inflictor) {
  if(!inflictor || !bundle.var_d860eea14b9a1ee5 || !var_da55798eb12048a0.var_1132b60cd0d9bf92[inflictor.birthtime]) {
    return true;
  }

  return var_da55798eb12048a0.var_1132b60cd0d9bf92[inflictor.birthtime] < bundle.var_d860eea14b9a1ee5;
}

function private function_6d5dfde0e8a91d01(var_da55798eb12048a0) {
  var_6d66ddd55deaa0c7 = gettime();

  if(!var_da55798eb12048a0.var_1132b60cd0d9bf92.size || var_da55798eb12048a0.var_f3d1266e5454bfe8 && var_6d66ddd55deaa0c7 - var_da55798eb12048a0.var_f3d1266e5454bfe8 < 60000) {
    return;
  }

  foreach(var_d8a6b92de85c7a63, _ in var_da55798eb12048a0.var_1132b60cd0d9bf92) {
    var_d650347093de2a6 = var_6d66ddd55deaa0c7 - var_d8a6b92de85c7a63;

    if(var_d650347093de2a6 >= 60000) {
      var_da55798eb12048a0.var_1132b60cd0d9bf92[var_d8a6b92de85c7a63] = undefined;
    }
  }

  var_da55798eb12048a0.var_f3d1266e5454bfe8 = var_6d66ddd55deaa0c7;
}

function private function_b01a7648f257a5ef(var_da55798eb12048a0, inflictor) {
  function_6d5dfde0e8a91d01(var_da55798eb12048a0);

  if(!inflictor || isPlayer(inflictor)) {
    return;
  }

  if(!isDefined(var_da55798eb12048a0.var_1132b60cd0d9bf92)) {
    var_da55798eb12048a0.var_1132b60cd0d9bf92 = [];
  }

  if(!isDefined(var_da55798eb12048a0.var_1132b60cd0d9bf92[inflictor.birthtime])) {
    var_da55798eb12048a0.var_1132b60cd0d9bf92[inflictor.birthtime] = 0;
  }

  var_da55798eb12048a0.var_1132b60cd0d9bf92[inflictor.birthtime]++;
}

function private function_ef01d966d84d672b(var_da55798eb12048a0, bundle) {
  cooldown_ms = bundle.var_2c3acd5ab20ac37 ?? 0;
  var_241a160eac6a925 = var_da55798eb12048a0.var_827b6a0825d4e729;

  if(!cooldown_ms || !var_241a160eac6a925) {
    return false;
  }

  return gettime() - var_241a160eac6a925 < cooldown_ms;
}

function private function_731392e441f8fd56(original_attacker, attacker, weapon, var_40d49da6a16c69ad, inflictor, var_da55798eb12048a0, bundle) {
  if(!var_da55798eb12048a0 || !isalive(attacker) || !isagent(self)) {
    return false;
  }

  if(self.var_1b42fde5e2f63855) {
    return false;
  }

  if(var_40d49da6a16c69ad && !isalive(self)) {
    return false;
  }

  if(!original_attacker.isequipment && !weapon::isweaponequipment(weapon)) {
    return false;
  }

  if(supers_mp::getsuperrefforsuperweapon(weapon)) {
    return false;
  }

  if(utility::callsharedfunc(#"skill", #"hash_51e6fd623b95a9a9", weapon, bundle.var_4113c7e6aaa938aa ?? [])) {
    return false;
  }

  if(!attacker function_17dc33a346056044(var_da55798eb12048a0, bundle, inflictor)) {
    return false;
  }

  if(attacker function_ef01d966d84d672b(var_da55798eb12048a0, bundle)) {
    return false;
  }

  var_da55798eb12048a0.var_827b6a0825d4e729 = gettime();
  return true;
}