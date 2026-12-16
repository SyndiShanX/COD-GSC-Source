/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58a9f34b924fd1d3.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_e2c3b1b5ee66c67e;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"hit_reactions", &init);
}

function init() {
  utility::registersharedfunc(#"hit_reactions", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"hit_reactions", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"hit_reactions", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"player_damaged", &function_d6ca434eb1a4b739);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_76ec751bc2114097) {
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_76ec751bc2114097);
    fx_id = "hit_reactions_vfx_" + var_337abaf6a67108d0.skilllevel;
    level._effect[fx_id] = var_79c19d93af41a9e7;
    var_337abaf6a67108d0.var_6e1095f18510989a = fx_id;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_6d8a513f53f8c3b8 = {
    #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_6d8a513f53f8c3b8 = undefined;
}

function private function_242d14352c43a777(params) {
  attacker = params.attacker ?? params.eattacker;
  var_da55798eb12048a0 = self.var_6d8a513f53f8c3b8;

  if(!isalive(attacker) || !var_da55798eb12048a0 || !isalive(self) || isPlayer(attacker) || !isagent(attacker)) {
    return;
  }

  bundle = var_da55798eb12048a0.bundle;
  data = {
    #var_30d1e904fc7d78db: #"hit_reactions", #cooldown: bundle.var_d752948964122c81, #var_3b55b60765b98d29: [], #var_b8f3721c1cf18fb7: {
      #var_4ffaa10c855d8342: 1, #var_9aac268dc1b55d9b: bundle.var_a1fdd168f493eebd, #var_224f265fd5efc9ff: "shadow_vortex_special_impact_fx", #var_e085937a3498110c: "shadow_vortex_teleport_trail", #var_75653cbca1a6c623: "shadow_vortex_warp_air_fx", #var_ea11f196c7e0e9a4: "shadow_vortex_warp_ground_fx", #var_ad5d8364fc4272f: bundle.var_73679764546fd50f, #var_20baf5221f9d6a68: bundle.var_a8661127cca921bc, #var_20de0b221fc3e282: bundle.var_a888ff27cccf41de, #var_e20efab7b51bd48c: bundle.var_94eaa27ec2ce6428, #var_777af2c647c3599e: bundle.var_286655dfc679872a, #var_b2dd3f86af2d2115: bundle.var_22b35ca0f9d0d96c, #var_72a90f364689c62e: 0
    }, #var_37be93f6c213c614: bundle.var_48ba2410934772a2, #objweapon: params.objweapon, #partname: params.partname, #modelindex: params.modelindex, #timeoffset: params.timeoffset, #shitloc: params.shitloc, #vdir: params.vdir, #vpoint: params.vpoint, #idflags: params.idflags, #idamage: params.idamage, #inflictor: params.inflictor, #probability: bundle.var_49a88b549c3413b4, #player: self
  };
  var_46629f9a8025bc14 = bundle.var_aaeb04191eaca117;

  if(var_46629f9a8025bc14) {
    if(var_46629f9a8025bc14 >= 1) {
      data.var_3b55b60765b98d29[data.var_3b55b60765b98d29.size] = 1;
    }

    if(var_46629f9a8025bc14 >= 2) {
      data.var_3b55b60765b98d29[data.var_3b55b60765b98d29.size] = 2;
    }

    if(var_46629f9a8025bc14 >= 3) {
      data.var_3b55b60765b98d29[data.var_3b55b60765b98d29.size] = 3;
    }
  }

  assert(data.var_3b55b60765b98d29.size > 0, "<dev string:x24>");

  if(utility::issharedfuncdefined(#"skills", #"hash_79530ea7319d30d6")) {
    result = attacker utility::callsharedfunc(#"skills", #"hash_79530ea7319d30d6", data);

    if(result) {
      effect_id = utility::getfx(bundle.var_6e1095f18510989a);

      if(!effect_id) {
        return;
      }

      playFXOnTag(effect_id, self, "j_spine4");
    }
  }
}

function private function_f6437143ea4683f9(dmg_struct) {
  var_da55798eb12048a0 = self.var_6d8a513f53f8c3b8;

  if(!var_da55798eb12048a0) {
    return false;
  }

  bundle = var_da55798eb12048a0.bundle;

  if(!bundle.var_f712ab5e6d421ed5 && !bundle.var_f4a487a85d32e9b4) {
    assertmsg("<dev string:x91>");
    return false;
  }

  var_f3a9ef79b8236afe = utility::ismeleedamage(dmg_struct.smeansofdeath);
  var_79ac4b022ebc2f9b = var_f3a9ef79b8236afe && !bundle.var_f712ab5e6d421ed5;
  var_b8df8c22f3fe302 = !var_f3a9ef79b8236afe && !bundle.var_f4a487a85d32e9b4;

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