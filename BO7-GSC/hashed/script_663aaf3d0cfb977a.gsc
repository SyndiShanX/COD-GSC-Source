/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_663aaf3d0cfb977a.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_5fdf68c7957b0d13;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_c490248749696e04;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"drone_launcher_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"drone_launcher_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"drone_launcher_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc("super_drone_launcher", #"hash_3e5d87be73b16451", &function_bb5f86f3d3df0f08);
  utility::registersharedfunc("super_drone_launcher", #"hash_a7193167626b402f", &function_5f2e9426f20524da);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_27f1abdf2db225c = {
    #bundle: var_337abaf6a67108d0
  };

  if(var_337abaf6a67108d0.var_e0fe40d39aaa6d41) {
    callback::add("drone_destroyed", &function_d9362481f1713086);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_e0fe40d39aaa6d41) {
    callback::remove("drone_destroyed", &function_d9362481f1713086);
  }

  self.var_27f1abdf2db225c = undefined;
}

function private function_d9362481f1713086(params) {
  drone = params.drone;

  if(!drone.issuper) {
    return;
  }

  bundle = self.var_27f1abdf2db225c.bundle;

  if(utility::percent_chance(bundle.var_f9ca3a9a7a2ddc69)) {
    var_5e243bf66254dc2e = {
      #var_794fc2a038c4bc78: params.origin, #var_c27a2418f1d8f32d: 1, #aistunduration: bundle.var_193f319acc2a62c3, #playersstunduration: bundle.var_7495cacd1160e558, #var_e5ce0701eab1c69c: bundle.var_da081784097154eb, #source: #"drone_launcher_upgrade"};
    thread namespace_1737a6b20b5b89c4::function_f3eb76017907e72f(var_5e243bf66254dc2e);
  }
}

function private function_5f2e9426f20524da(params) {
  bundle = self.var_27f1abdf2db225c.bundle;

  if(!bundle.var_1038788080958c07) {
    return;
  }

  if(params.var_8e3ed6aa3ecbadb >= bundle.var_1038788080958c07) {
    return;
  }

  if(!utility::issharedfuncdefined(#"skills", #"hash_79530ea7319d30d6")) {
    return;
  }

  var_8c0d11c9de8756ae = [];
  var_c04e417f8531bdb5 = bundle.var_1bdd357823734b60;

  if(var_c04e417f8531bdb5 >= 1) {
    var_8c0d11c9de8756ae[var_8c0d11c9de8756ae.size] = 1;
  }

  if(var_c04e417f8531bdb5 >= 2) {
    var_8c0d11c9de8756ae[var_8c0d11c9de8756ae.size] = 2;
  }

  if(var_c04e417f8531bdb5 >= 3) {
    var_8c0d11c9de8756ae[var_8c0d11c9de8756ae.size] = 3;
  }

  if(var_c04e417f8531bdb5 >= 4) {
    var_8c0d11c9de8756ae[var_8c0d11c9de8756ae.size] = 4;
  }

  var_9045e728c524cdd = {
    #var_30d1e904fc7d78db: #"drone_launcher_upgrade", #cooldown: 0, #var_3b55b60765b98d29: var_8c0d11c9de8756ae, #var_37be93f6c213c614: bundle.var_5c4be6c482c3dd21, #shitloc: "", #vpoint: params.origin, #idamage: 0, #inflictor: self, #probability: bundle.var_16c8c1306b860bf1, #player: self
  };
  enemies = getaiarrayinradius(params.origin, params.damage_radius);

  foreach(enemy in enemies) {
    if(!function_4de5a741f5baa1c4(enemy)) {
      continue;
    }

    enemy utility::callsharedfunc(#"skills", #"hash_79530ea7319d30d6", var_9045e728c524cdd);
  }
}

function private function_4de5a741f5baa1c4(agent) {
  if(!isalive(agent)) {
    return false;
  }

  if(agent.team == self.team) {
    return false;
  }

  return true;
}

function private function_bb5f86f3d3df0f08() {
  return self.var_27f1abdf2db225c.bundle.var_6cb7606ff75756d6;
}