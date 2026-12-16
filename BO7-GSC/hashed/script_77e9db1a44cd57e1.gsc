/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_77e9db1a44cd57e1.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\utility;

#namespace namespace_51d2eeb1ec48337b;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"cradle_gas_grenade_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"cradle_gas_grenade_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"cradle_gas_grenade_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc("equip_gas_grenade", #"hash_6ab81a5a8df063b1", &function_f6b1775fdb1ea792);
  utility::registersharedfunc("equip_gas_grenade", #"hash_8921a2c5511486bf", &function_9d0384098897fe99);
  utility::registersharedfunc("equip_gas_grenade", #"hash_6e74e253192225cb", &function_72a8e488e7ee283f);
  level callback::add("on_brainrot_end", &on_brainrot_end);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"cradle_gas_grenade_upgrade"][rarity];
  self.var_dd3dbbabd2b1b381 = {
    #var_9196609f1750d0d: var_337abaf6a67108d0.var_3e4a5617c464977a, #var_fb62509858300571: var_337abaf6a67108d0.var_8543050f0c2bc360, #var_887656b724061a03: var_337abaf6a67108d0.var_bcf784a619b37215, #var_e508698577405750: var_337abaf6a67108d0.var_d74c3283d81833f9, #var_df24e0f7a7450aa6: var_337abaf6a67108d0.var_4e4ce3f4cd598b40, #var_72a8e488e7ee283f: var_337abaf6a67108d0.var_6d8fbffebe721415, #var_fe96684d8a9d0fba: var_337abaf6a67108d0.var_bb3614286810c4ac, #var_c5d8b99bb20542a8: var_337abaf6a67108d0.var_3d25bebacd72faf5
  };

  if(function_830b825871414d2e()) {
    assert(!callback::exists(#"hash_2f7a081cd065e655", &function_daa3204372b061f8));
    callback::add(#"hash_2f7a081cd065e655", &function_daa3204372b061f8);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  if(function_830b825871414d2e()) {
    assert(callback::exists(#"hash_2f7a081cd065e655", &function_daa3204372b061f8));
    callback::remove(#"hash_2f7a081cd065e655", &function_daa3204372b061f8);
  }

  self.var_dd3dbbabd2b1b381 = undefined;
}

function private function_f6b1775fdb1ea792() {
  return self.var_dd3dbbabd2b1b381.var_c5d8b99bb20542a8;
}

function private function_9d0384098897fe99() {
  return self.var_dd3dbbabd2b1b381.var_fe96684d8a9d0fba;
}

function private function_72a8e488e7ee283f() {
  return self.var_dd3dbbabd2b1b381.var_72a8e488e7ee283f;
}

function private function_daa3204372b061f8(params) {
  var_5b51aee23081d463 = params.eattacker;
  player = var_5b51aee23081d463.var_fb2e0070ae6f04e4;

  if(self != player) {
    return;
  }

  if(!player function_830b825871414d2e()) {
    return;
  }

  if(!var_5b51aee23081d463.var_c6b47e122e01ba61) {
    var_5b51aee23081d463.var_c6b47e122e01ba61 = 1;

    if(player.var_dd3dbbabd2b1b381.var_887656b724061a03 && player.var_dd3dbbabd2b1b381.var_fb62509858300571) {
      var_5b51aee23081d463 setscriptablepartstate(player.var_dd3dbbabd2b1b381.var_887656b724061a03, player.var_dd3dbbabd2b1b381.var_fb62509858300571, 0);
      var_5b51aee23081d463.var_40cec5c19db4977c = player.var_dd3dbbabd2b1b381.var_887656b724061a03;
      var_5b51aee23081d463.var_f7ef7e5648bac740 = player.var_dd3dbbabd2b1b381.var_9196609f1750d0d;
    }

    radius = player.var_dd3dbbabd2b1b381.var_df24e0f7a7450aa6;
    duration = player.var_dd3dbbabd2b1b381.var_e508698577405750;

    if(getdvarint(@ "hash_35a35b392741f8e3", 0)) {
      debug::sphere(var_5b51aee23081d463, radius, (0, 1, 0), duration);
    }

    var_5b51aee23081d463 thread function_3a1836d2b0344320(duration, radius, player);
  }
}

function private function_3a1836d2b0344320(duration, radius, player) {
  self.var_c7a1305a98003d53 = function_d51b4d2bee3ead3b(radius);

  foreach(enemy in self.var_c7a1305a98003d53) {
    player function_d8d46889d415e470(enemy, duration);
  }
}

function private function_d51b4d2bee3ead3b(radius) {
  enemies_in_range = [];
  var_683b5ad3ab170b76 = getaiarrayinradius(self.origin, radius);

  foreach(agent in var_683b5ad3ab170b76) {
    if(!isalive(agent)) {
      utility::callsharedfunc(#"skills", #"hash_1b1f0da753019fa9", #"cradle_gas_grenade_upgrade");
    }

    if(isalive(agent) && !agent zombie_utils::function_bf1464d09f4e4b40() && !agent.var_c6b47e122e01ba61) {
      enemies_in_range[enemies_in_range.size] = agent;
    }
  }

  return enemies_in_range;
}

function private function_d8d46889d415e470(enemy, duration) {
  if(enemy.type == "zombie") {
    enemy utility::callsharedfunc(#"zombie", #"stunzombie", duration, "stunned_on");
  } else {
    enemy notify(#"flashbang", enemy.origin, 1, undefined, self, self.team, duration);
  }

  enemy.var_c6b47e122e01ba61 = 1;
}

function private function_830b825871414d2e() {
  return self.var_dd3dbbabd2b1b381.var_df24e0f7a7450aa6 && self.var_dd3dbbabd2b1b381.var_e508698577405750;
}

function private on_brainrot_end(params) {
  if(!self.var_c7a1305a98003d53) {
    return;
  }

  if(self.var_40cec5c19db4977c && self.var_f7ef7e5648bac740) {
    self setscriptablepartstate(self.var_40cec5c19db4977c, self.var_f7ef7e5648bac740, 0);
  }

  foreach(enemy in self.var_c7a1305a98003d53) {
    if(isalive(enemy)) {
      enemy.var_c6b47e122e01ba61 = 0;
    }
  }
}