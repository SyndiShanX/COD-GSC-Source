/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5133662c03df44bf.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using script_660cd0e680a62f18;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_7970583d5cdbd5da;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"w_mod", &init);
}

function init() {
  utility::registersharedfunc(#"w_mod", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"w_mod", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"w_mod", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
  callback::add(#"on_ai_killed", &function_27e23881e5a37b5c);
  callback::add(#"player_death", &function_27e23881e5a37b5c);
  level._effect[#"hash_8efbce72bda25a2"] = loadfxasset("vfx_sat_coop_conjuration_off");

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4a>", "<dev string:x56>", &function_d195fa39d4938a85, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x68>", "<dev string:x74>", &function_778f38ddf231b5e0, 0);
  devgui::function_77df7fe7dd273e10();
}

function private function_9fa013dd9c4681cb(rarity) {
  override_vfx = level._effect[#"hash_8efbce72bda25a2"];
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"w_mod"][rarity];
  assert(override_vfx, "<dev string:x87>");
  assert(var_337abaf6a67108d0, "<dev string:xaa>");

  if(!isDefined(self.var_cc8639ccb281d1cd)) {
    self.var_cc8639ccb281d1cd = function_734a525a9edf873d(var_337abaf6a67108d0);
  }

  self.var_3f4ab11e0fd7c0e6 = 0;
  self.var_863590db73e8f0b4 = [];
  self.var_c41c0e235089f7c3 = 1;
  self.var_d20938c9e42e667d = var_337abaf6a67108d0.var_3339ea1a6ce40378;
  self.var_f719974045aab983 = var_337abaf6a67108d0.var_abfe679e2bb4f63b;
  namespace_3b70075e85173edb::function_8266614527308805(override_vfx);
  namespace_3b70075e85173edb::function_bde7ad132a5210c7(override_vfx);
  namespace_3b70075e85173edb::function_8b4439e8e8b05190(override_vfx);
  return true;
}

function private function_27e23881e5a37b5c(params) {
  attacker = params.attacker ?? params.eattacker;
  data = attacker.var_cc8639ccb281d1cd;

  if(attacker.var_4fd5ac47a9bd8c18 || !data) {
    return;
  }

  current_time = gettime();
  attacker.var_863590db73e8f0b4[attacker.var_863590db73e8f0b4.size] = current_time;

  if(data.var_ce39d34f17909473) {
    var_d30e5c3d1ae57c0d = current_time - utility::function_4b74c15943231980(data.var_ce39d34f17909473);
    var_d6c77036808a7aa = [];

    foreach(timestamp in attacker.var_863590db73e8f0b4) {
      if(timestamp >= var_d30e5c3d1ae57c0d) {
        var_d6c77036808a7aa[var_d6c77036808a7aa.size] = timestamp;
      }
    }

    attacker.var_863590db73e8f0b4 = var_d6c77036808a7aa;
  }

  if(data.cooldown) {
    cooldown = utility::function_4b74c15943231980(data.cooldown);
  } else {
    cooldown = 0;
  }

  var_70e604b5fe408dad = attacker.var_863590db73e8f0b4.size >= data.var_941a9af8f5b5611d;
  var_1ae0f22a97bcf470 = attacker.var_c41c0e235089f7c3 || current_time >= attacker.var_3f4ab11e0fd7c0e6 + cooldown;

  if(var_70e604b5fe408dad && var_1ae0f22a97bcf470) {
    attacker thread namespace_3b70075e85173edb::function_d46674d3b5d32438(attacker.var_cc8639ccb281d1cd);
    attacker.var_863590db73e8f0b4 = [];
    attacker.var_c41c0e235089f7c3 = 0;
  }
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_ab824d5918dfb5a5");

  if(self.var_4fd5ac47a9bd8c18) {
    self.var_4fd5ac47a9bd8c18 thread namespace_3b70075e85173edb::function_4445ffadece93a9(self);
  }

  self.var_cc8639ccb281d1cd = undefined;
  self.var_3f4ab11e0fd7c0e6 = undefined;
  self.var_863590db73e8f0b4 = undefined;
  self.var_c41c0e235089f7c3 = undefined;
  namespace_3b70075e85173edb::function_1c2aa29489437190();
  namespace_3b70075e85173edb::function_e9cfd9ce98cc289b();
  namespace_3b70075e85173edb::function_1ff2345cd091e1cc();
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.var_59cbe83d8d3e430c];
}

function private function_734a525a9edf873d(bundle) {
  params = {
    #var_112369a470e1652: 1, #var_cb7b53471c8f3170: bundle.var_59cbe83d8d3e430c, #var_f289150eafcfea7e: 1, #var_a7c29cfa649167e0: bundle.var_fbe49475015973ae, #var_7892c5262ff4f631: bundle.var_4e6632480cfff133, #var_faffb31392787da0: bundle.var_43ca8673c4e4f107, #var_b99b620b858cb1c5: bundle.var_990ae4ab6dffedb6, #var_efdbf10c02afb60d: bundle.var_a3ea15f1c39b0ee0, #var_824f15a6c14f90ee: bundle.var_547b9cc4b23498d, #var_713046cb6ef620e7: bundle.var_ceea2c6379d57af0, #var_c2613e85d84857b: bundle.var_e5b71c71413a6e94, #var_50e57d8d479062f6: bundle.var_dd48f9b991f5732b, #var_1d14185e5468202d: bundle.var_61db20a999482609, #var_29b893244d6d4008: bundle.var_bb035c0551548452, #var_fdb6168f1d68ffcf: bundle.var_bb063e46d21339cf, #var_ce39d34f17909473: bundle.var_b13c6b8290c43a30, #cooldown: bundle.var_ce1ac47f686dfaf4, #var_941a9af8f5b5611d: bundle.var_8c49731557408243, #scriptable: bundle.var_a7fdaf655114f51a
  };
  return params;
}

function private function_d195fa39d4938a85() {
  var_614fea39bca8344f = function_c042ab1117064e8a();

  if(!var_614fea39bca8344f.var_cc8639ccb281d1cd) {
    var_614fea39bca8344f function_9fa013dd9c4681cb(0);
    var_614fea39bca8344f thread namespace_3b70075e85173edb::function_d46674d3b5d32438(var_614fea39bca8344f.var_cc8639ccb281d1cd);
  }
}

function private function_778f38ddf231b5e0() {
  var_614fea39bca8344f = function_c042ab1117064e8a();

  if(var_614fea39bca8344f.var_cc8639ccb281d1cd) {
    var_614fea39bca8344f function_c51f1692ecb73bfe();
  }
}

function private function_c042ab1117064e8a() {
  var_563ec056c39dc8d9 = getDvar(@ "hash_6680968c4b8d69c3");

  if(var_563ec056c39dc8d9 != "<dev string:xd0>") {
    foreach(player in level.players) {
      if(player.name == var_563ec056c39dc8d9) {
        return player;
      }
    }
  }
}

# /