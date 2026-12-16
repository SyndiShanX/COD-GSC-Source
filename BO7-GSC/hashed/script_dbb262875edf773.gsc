/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_dbb262875edf773.gsc
*********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_e2c3b1b5ee66c67e;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"hit_reactions", &init);
}

function init() {
  utility::registersharedfunc(#"hit_reactions", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"hit_reactions", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"player_damaged", &function_d6ca434eb1a4b739);
  function_dae30526b3926999();
}

function private function_dae30526b3926999() {
  var_7c34069d474e21b9 = level.var_5ff959d4abc65644[#"hit_reactions"];

  foreach(rarity, var_337abaf6a67108d0 in var_7c34069d474e21b9) {
    if(var_337abaf6a67108d0.var_76ec751bc2114097) {
      var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_76ec751bc2114097);
      var_2b1f270043cc62d2 = "hit_reactions_vfx_" + rarity;
      level._effect[var_2b1f270043cc62d2] = var_79c19d93af41a9e7;
    }
  }
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"hit_reactions"][rarity];
  var_2b1f270043cc62d2 = "hit_reactions_vfx_" + rarity;
  self.var_500da28de5e612db = {
    #var_aaeb04191eaca117: var_337abaf6a67108d0.var_aaeb04191eaca117, #var_6a188e30b2349ea1: {
      #var_9aac268dc1b55d9b: var_337abaf6a67108d0.var_a1fdd168f493eebd, #var_224f265fd5efc9ff: "shadow_vortex_special_impact_fx", #var_e085937a3498110c: "shadow_vortex_teleport_trail", #var_75653cbca1a6c623: "shadow_vortex_warp_air_fx", #var_ea11f196c7e0e9a4: "shadow_vortex_warp_ground_fx", #var_ad5d8364fc4272f: var_337abaf6a67108d0.var_73679764546fd50f, #var_20baf5221f9d6a68: var_337abaf6a67108d0.var_a8661127cca921bc, #var_20de0b221fc3e282: var_337abaf6a67108d0.var_a888ff27cccf41de, #var_e20efab7b51bd48c: var_337abaf6a67108d0.var_94eaa27ec2ce6428, #var_777af2c647c3599e: var_337abaf6a67108d0.var_286655dfc679872a, #var_b2dd3f86af2d2115: var_337abaf6a67108d0.var_22b35ca0f9d0d96c, #var_72a90f364689c62e: 0
    }, #var_33a81572121674d7: var_337abaf6a67108d0.var_f4a487a85d32e9b4, #var_3375e7e91fa9af50: var_337abaf6a67108d0.var_f712ab5e6d421ed5, #vfx: var_2b1f270043cc62d2, #var_5f82072b15291be9: var_337abaf6a67108d0.var_d752948964122c81, #var_b2d856041e0088e: var_337abaf6a67108d0.var_48ba2410934772a2, #var_ca4aeaae268e48c2: var_337abaf6a67108d0.var_49a88b549c3413b4, #enable: 1
  };
  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_500da28de5e612db = undefined;
}

function private function_242d14352c43a777(params) {
  attacker = params.attacker ?? params.eattacker;

  if(!isalive(attacker) || !self.var_500da28de5e612db.enable || !isalive(self) || isPlayer(attacker) || !isagent(attacker)) {
    return;
  }

  data = {
    #var_30d1e904fc7d78db: #"hit_reactions", #cooldown: self.var_500da28de5e612db.var_5f82072b15291be9, #var_3b55b60765b98d29: [], #var_b8f3721c1cf18fb7: self.var_500da28de5e612db.var_6a188e30b2349ea1, #var_37be93f6c213c614: self.var_500da28de5e612db.var_b2d856041e0088e, #objweapon: params.objweapon, #partname: params.partname, #modelindex: params.modelindex, #timeoffset: params.timeoffset, #shitloc: params.shitloc, #vdir: params.vdir, #vpoint: params.vpoint, #idflags: params.idflags, #idamage: params.idamage, #inflictor: params.inflictor, #probability: self.var_500da28de5e612db.var_ca4aeaae268e48c2, #player: self
  };

  if(self.var_500da28de5e612db.var_aaeb04191eaca117) {
    if(self.var_500da28de5e612db.var_aaeb04191eaca117 >= 1) {
      data.var_3b55b60765b98d29[data.var_3b55b60765b98d29.size] = 1;
    }

    if(self.var_500da28de5e612db.var_aaeb04191eaca117 >= 2) {
      data.var_3b55b60765b98d29[data.var_3b55b60765b98d29.size] = 2;
    }

    if(self.var_500da28de5e612db.var_aaeb04191eaca117 >= 3) {
      data.var_3b55b60765b98d29[data.var_3b55b60765b98d29.size] = 3;
    }
  }

  assert(data.var_3b55b60765b98d29.size > 0, "<dev string:x24>");

  if(utility::issharedfuncdefined(#"skills", #"hash_79530ea7319d30d6")) {
    result = attacker utility::callsharedfunc(#"skills", #"hash_79530ea7319d30d6", data);

    if(result) {
      effect_id = utility::getfx(self.var_500da28de5e612db.vfx);

      if(!effect_id) {
        return;
      }

      playFXOnTag(effect_id, self, "j_spine4");
    }
  }
}

function private function_f6437143ea4683f9(dmg_struct) {
  var_a37e1ea8175b17f5 = self.var_500da28de5e612db;

  if(!var_a37e1ea8175b17f5) {
    return false;
  }

  if(!var_a37e1ea8175b17f5.var_3375e7e91fa9af50 && !var_a37e1ea8175b17f5.var_33a81572121674d7) {
    assertmsg("<dev string:x91>");
    return false;
  }

  var_f3a9ef79b8236afe = utility::ismeleedamage(dmg_struct.smeansofdeath);
  var_79ac4b022ebc2f9b = var_f3a9ef79b8236afe && !var_a37e1ea8175b17f5.var_3375e7e91fa9af50;
  var_b8df8c22f3fe302 = !var_f3a9ef79b8236afe && !var_a37e1ea8175b17f5.var_33a81572121674d7;

  if(var_79ac4b022ebc2f9b || var_b8df8c22f3fe302) {
    return false;
  }

  return true;
}

function private function_d6ca434eb1a4b739(dmg_struct) {
  if(!function_f6437143ea4683f9(dmg_struct)) {
    return;
  }

  function_242d14352c43a777(dmg_struct);
}