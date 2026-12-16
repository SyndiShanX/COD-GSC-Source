/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_37d2872c44ae965.gsc
*********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\supers;

#namespace namespace_1b023c2368b39868;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"equipment_pop", &init);
}

function init() {
  utility::registersharedfunc(#"equipment_pop", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"equipment_pop", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"on_ai_damaged", &function_e6d3aa1da950bd63);
  level callback::add(#"on_ai_killed", &function_5c1cbf37de0d859c);
  function_dae30526b3926999();
}

function private function_dae30526b3926999() {
  var_7c34069d474e21b9 = level.var_5ff959d4abc65644[#"equipment_pop"];

  foreach(rarity, var_337abaf6a67108d0 in var_7c34069d474e21b9) {
    if(var_337abaf6a67108d0.var_7c8bbd1c44f89693) {
      var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_7c8bbd1c44f89693);
      var_2b1f270043cc62d2 = "equipment_pop_vfx_" + rarity;
      level._effect[var_2b1f270043cc62d2] = var_79c19d93af41a9e7;
    }
  }
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"equipment_pop"][rarity];
  var_2b1f270043cc62d2 = "equipment_pop_vfx_" + rarity;
  self.var_2f5de546143fc7b5 = {
    #var_868ac04607d3be64: var_337abaf6a67108d0.var_d860eea14b9a1ee5, #var_9d0dc6bc5c8bf790: (var_337abaf6a67108d0.var_62d1258ee9a7f587 ?? 0) * 1000, #var_ef8ca4c7d696075b: var_337abaf6a67108d0.var_ef8ca4c7d696075b, #vfx: var_2b1f270043cc62d2, #var_b2d856041e0088e: var_337abaf6a67108d0.var_c6fe186ad8aa3e66, #probability: var_337abaf6a67108d0.var_26c0fd7eff8da3a8
  };
  assert(!callback::exists(#"hash_b99dff90394eb45e", &function_e6d3aa1da950bd63));
  assert(!callback::exists(#"hash_d17849261acc0f51", &function_e6d3aa1da950bd63));
  callback::add(#"hash_b99dff90394eb45e", &function_e6d3aa1da950bd63);
  callback::add(#"hash_d17849261acc0f51", &function_e6d3aa1da950bd63);
  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_2f5de546143fc7b5 = undefined;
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

  if(victim function_731392e441f8fd56(original_attacker, attacker, weapon, var_40d49da6a16c69ad, inflictor)) {
    var_7bf66648a3f62aa9 = {
      #var_3b55b60765b98d29: [], #var_37be93f6c213c614: attacker.var_2f5de546143fc7b5.var_b2d856041e0088e, #objweapon: params.objweapon, #partname: params.partname, #modelindex: params.modelindex, #timeoffset: params.timeoffset, #shitloc: params.shitloc, #vdir: params.vdir, #vpoint: params.vpoint, #idflags: params.idflags, #idamage: params.idamage, #inflictor: attacker, #probability: attacker.var_2f5de546143fc7b5.probability, #player: attacker
    };

    if(attacker.var_2f5de546143fc7b5.var_ef8ca4c7d696075b) {
      var_c04e417f8531bdb5 = attacker.var_2f5de546143fc7b5.var_ef8ca4c7d696075b;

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
        effect_id = utility::getfx(attacker.var_2f5de546143fc7b5.vfx);

        if(!effect_id) {
          return;
        }

        playFXOnTag(effect_id, attacker, "j_spine4");
        attacker function_b01a7648f257a5ef(inflictor);
      }
    }
  }

  return params.idamage;
}

function private function_17dc33a346056044(inflictor) {
  if(!inflictor || !self.var_2f5de546143fc7b5.var_868ac04607d3be64 || !self.var_2f5de546143fc7b5.var_1132b60cd0d9bf92[inflictor.birthtime]) {
    return true;
  }

  return self.var_2f5de546143fc7b5.var_1132b60cd0d9bf92[inflictor.birthtime] < self.var_2f5de546143fc7b5.var_868ac04607d3be64;
}

function private function_6d5dfde0e8a91d01() {
  var_6d66ddd55deaa0c7 = gettime();

  if(!self.var_2f5de546143fc7b5.var_1132b60cd0d9bf92.size || self.var_2f5de546143fc7b5.var_f3d1266e5454bfe8 && var_6d66ddd55deaa0c7 - self.var_2f5de546143fc7b5.var_f3d1266e5454bfe8 < 60000) {
    return;
  }

  foreach(var_d8a6b92de85c7a63, _ in self.var_2f5de546143fc7b5.var_1132b60cd0d9bf92) {
    var_d650347093de2a6 = var_6d66ddd55deaa0c7 - var_d8a6b92de85c7a63;

    if(var_d650347093de2a6 >= 60000) {
      self.var_2f5de546143fc7b5.var_1132b60cd0d9bf92[var_d8a6b92de85c7a63] = undefined;
    }
  }

  self.var_2f5de546143fc7b5.var_f3d1266e5454bfe8 = var_6d66ddd55deaa0c7;
}

function private function_b01a7648f257a5ef(inflictor) {
  function_6d5dfde0e8a91d01();

  if(!inflictor || isPlayer(inflictor)) {
    return;
  }

  if(!isDefined(self.var_2f5de546143fc7b5.var_1132b60cd0d9bf92)) {
    self.var_2f5de546143fc7b5.var_1132b60cd0d9bf92 = [];
  }

  if(!isDefined(self.var_2f5de546143fc7b5.var_1132b60cd0d9bf92[inflictor.birthtime])) {
    self.var_2f5de546143fc7b5.var_1132b60cd0d9bf92[inflictor.birthtime] = 0;
  }

  self.var_2f5de546143fc7b5.var_1132b60cd0d9bf92[inflictor.birthtime]++;
}

function private function_ef01d966d84d672b() {
  cooldown_ms = self.var_2f5de546143fc7b5.var_9d0dc6bc5c8bf790;
  var_241a160eac6a925 = self.var_2f5de546143fc7b5.var_827b6a0825d4e729;

  if(!cooldown_ms || !var_241a160eac6a925) {
    return false;
  }

  return gettime() - var_241a160eac6a925 < cooldown_ms;
}

function private function_731392e441f8fd56(original_attacker, attacker, weapon, var_40d49da6a16c69ad, inflictor) {
  if(!attacker.var_2f5de546143fc7b5 || !isalive(attacker) || !isagent(self)) {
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

  if(!attacker function_17dc33a346056044(inflictor)) {
    return false;
  }

  if(attacker function_ef01d966d84d672b()) {
    return false;
  }

  attacker.var_2f5de546143fc7b5.var_827b6a0825d4e729 = gettime();
  return true;
}