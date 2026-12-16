/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3c850b8fd986e1f.gsc
*********************************************/

#using script_2fe74ee229c972c3;
#using scripts\mp\common\perks\zombie\perk_w_mod.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_7970583d5cdbd5da;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"w_mod", &init);
}

function init() {
  utility::registersharedfunc(#"w_mod", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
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

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_b13c6b8290c43a30) {
    var_337abaf6a67108d0.var_ab4c1afe21ac069c = utility::function_4b74c15943231980(var_337abaf6a67108d0.var_b13c6b8290c43a30);
  }

  if(var_337abaf6a67108d0.var_ce1ac47f686dfaf4) {
    var_337abaf6a67108d0.var_30c61e6b937c0b98 = utility::function_4b74c15943231980(var_337abaf6a67108d0.var_ce1ac47f686dfaf4);
  }

  var_337abaf6a67108d0.var_5b2e4750bfb318c = {
    #var_112369a470e1652: 1, #var_cb7b53471c8f3170: var_337abaf6a67108d0.var_59cbe83d8d3e430c, #var_f289150eafcfea7e: 1, #var_a7c29cfa649167e0: var_337abaf6a67108d0.var_fbe49475015973ae, #var_7892c5262ff4f631: var_337abaf6a67108d0.var_4e6632480cfff133, #var_faffb31392787da0: var_337abaf6a67108d0.var_43ca8673c4e4f107, #var_b99b620b858cb1c5: var_337abaf6a67108d0.var_990ae4ab6dffedb6, #var_efdbf10c02afb60d: var_337abaf6a67108d0.var_a3ea15f1c39b0ee0, #var_824f15a6c14f90ee: var_337abaf6a67108d0.var_547b9cc4b23498d, #var_713046cb6ef620e7: var_337abaf6a67108d0.var_ceea2c6379d57af0, #var_c2613e85d84857b: var_337abaf6a67108d0.var_e5b71c71413a6e94, #var_50e57d8d479062f6: var_337abaf6a67108d0.var_dd48f9b991f5732b, #var_1d14185e5468202d: var_337abaf6a67108d0.var_61db20a999482609, #var_29b893244d6d4008: var_337abaf6a67108d0.var_bb035c0551548452, #var_fdb6168f1d68ffcf: var_337abaf6a67108d0.var_bb063e46d21339cf, #var_ce39d34f17909473: var_337abaf6a67108d0.var_b13c6b8290c43a30, #cooldown: var_337abaf6a67108d0.var_ce1ac47f686dfaf4, #var_941a9af8f5b5611d: var_337abaf6a67108d0.var_8c49731557408243, #scriptable: var_337abaf6a67108d0.var_a7fdaf655114f51a
  };
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  override_vfx = level._effect[#"hash_8efbce72bda25a2"];
  assert(override_vfx, "<dev string:x87>");
  assert(var_337abaf6a67108d0, "<dev string:xaa>");
  self.var_c55a23d7402c588c = {
    #firstspawn: 1, #var_38ab74b0227b60d6: [], #bundle: var_337abaf6a67108d0
  };
  self.var_3f4ab11e0fd7c0e6 = 0;
  self.var_d20938c9e42e667d = var_337abaf6a67108d0.var_3339ea1a6ce40378;
  self.var_f719974045aab983 = var_337abaf6a67108d0.var_abfe679e2bb4f63b;
  namespace_3b70075e85173edb::function_8266614527308805(override_vfx);
  namespace_3b70075e85173edb::function_bde7ad132a5210c7(override_vfx);
  namespace_3b70075e85173edb::function_8b4439e8e8b05190(override_vfx);
  return true;
}

function private function_27e23881e5a37b5c(params) {
  attacker = params.attacker ?? params.eattacker;
  var_da55798eb12048a0 = attacker.var_c55a23d7402c588c;

  if(attacker.var_4fd5ac47a9bd8c18 || !var_da55798eb12048a0) {
    return;
  }

  bundle = var_da55798eb12048a0.bundle;
  current_time = gettime();
  var_da55798eb12048a0.var_38ab74b0227b60d6[var_da55798eb12048a0.var_38ab74b0227b60d6.size] = current_time;

  if(bundle.var_ab4c1afe21ac069c) {
    var_d30e5c3d1ae57c0d = current_time - bundle.var_ab4c1afe21ac069c;
    var_d6c77036808a7aa = [];

    foreach(timestamp in var_da55798eb12048a0.var_38ab74b0227b60d6) {
      if(timestamp >= var_d30e5c3d1ae57c0d) {
        var_d6c77036808a7aa[var_d6c77036808a7aa.size] = timestamp;
      }
    }

    var_da55798eb12048a0.var_38ab74b0227b60d6 = var_d6c77036808a7aa;
  }

  cooldown = bundle.var_30c61e6b937c0b98 ?? 0;
  var_70e604b5fe408dad = var_da55798eb12048a0.var_38ab74b0227b60d6.size >= bundle.var_8c49731557408243;
  var_1ae0f22a97bcf470 = var_da55798eb12048a0.firstspawn || current_time >= attacker.var_3f4ab11e0fd7c0e6 + cooldown;

  if(var_70e604b5fe408dad && var_1ae0f22a97bcf470) {
    attacker thread namespace_3b70075e85173edb::function_d46674d3b5d32438(bundle.var_5b2e4750bfb318c);
    var_da55798eb12048a0.var_38ab74b0227b60d6 = [];
    var_da55798eb12048a0.firstspawn = 0;
  }
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_ab824d5918dfb5a5");

  if(self.var_4fd5ac47a9bd8c18) {
    self.var_4fd5ac47a9bd8c18 thread namespace_3b70075e85173edb::function_4445ffadece93a9(self);
  }

  self.var_c55a23d7402c588c = undefined;
  self.var_3f4ab11e0fd7c0e6 = undefined;
  namespace_3b70075e85173edb::function_1c2aa29489437190();
  namespace_3b70075e85173edb::function_e9cfd9ce98cc289b();
  namespace_3b70075e85173edb::function_1ff2345cd091e1cc();
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.var_59cbe83d8d3e430c];
}

function private function_d195fa39d4938a85() {
  var_614fea39bca8344f = function_c042ab1117064e8a();

  if(!var_614fea39bca8344f.var_c55a23d7402c588c) {
    var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"w_mod"][0];
    var_614fea39bca8344f function_9fa013dd9c4681cb(var_337abaf6a67108d0);
    var_614fea39bca8344f thread namespace_3b70075e85173edb::function_d46674d3b5d32438(var_337abaf6a67108d0.var_5b2e4750bfb318c);
  }
}

function private function_778f38ddf231b5e0() {
  var_614fea39bca8344f = function_c042ab1117064e8a();

  if(var_614fea39bca8344f.var_c55a23d7402c588c) {
    var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"w_mod"][0];
    var_614fea39bca8344f function_c51f1692ecb73bfe(var_337abaf6a67108d0);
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