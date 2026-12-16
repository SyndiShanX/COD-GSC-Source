/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3194249514e31f6b.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using script_46770d2f87eb2745;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_ad1874c2491b0e65;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"grappling_hook_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"grappling_hook_upgrade", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"grappling_hook_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"grappling_hook_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc("super_grappling_hook", #"hash_14c5c7f6eecd5b36", &function_b0e42dcb8494dda8);
  utility::registersharedfunc("super_grappling_hook", #"hash_ae0f197de9d113e2", &function_be78b22d2b5c7b0);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_dbd327aba4c43eb1) {
    fx_id = "grappling_hook_vfx_" + var_337abaf6a67108d0.skilllevel;
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_dbd327aba4c43eb1);
    level._effect[fx_id] = var_79c19d93af41a9e7;
    var_337abaf6a67108d0.var_8313dd4a6b577c84 = fx_id;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_6405858f633c0a5f = {
    #bundle: var_337abaf6a67108d0
  };

  if(var_337abaf6a67108d0.var_d9153e018b47cb57) {
    assert(var_337abaf6a67108d0.var_46816373df6bc23, "<dev string:x24>");
    assert(!callback::exists(#"hash_38e04a6ab5e82438", &function_d0b45884e12e0e54));
    callback::add(#"hash_38e04a6ab5e82438", &function_d0b45884e12e0e54);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_9253361a20eeeecb");

  if(var_337abaf6a67108d0.var_d9153e018b47cb57) {
    assert(callback::exists(#"hash_38e04a6ab5e82438", &function_d0b45884e12e0e54));
    callback::remove(#"hash_38e04a6ab5e82438", &function_d0b45884e12e0e54);
  }

  self.var_6405858f633c0a5f = undefined;
}

function private function_b0e42dcb8494dda8() {
  return self.var_6405858f633c0a5f.bundle.var_aae248587fab2df7;
}

function private function_be78b22d2b5c7b0() {
  return self.var_6405858f633c0a5f.bundle.var_8c11963cb777d4d7;
}

function private function_d0b45884e12e0e54(callbackparams) {
  bundle = self.var_6405858f633c0a5f.bundle;

  if(!bundle.var_d9153e018b47cb57) {
    return;
  }

  origin = callbackparams.origin;
  duration = bundle.var_46816373df6bc23;
  radius = bundle.var_daf4ff792bf505f6;

  if(!radius) {
    return;
  }

  enemies_in_range = function_2204f93de864f18d(origin, radius, bundle);

  foreach(enemy in enemies_in_range) {
    enemy namespace_756f197ace00fa07::function_b9db4da0435f78c6(self, duration);
    enemy thread namespace_756f197ace00fa07::shock_fx(self, duration);
  }

  effect_id = utility::getfx(bundle.var_8313dd4a6b577c84);
  playFX(effect_id, origin);
  playsoundatpos(origin, bundle.var_937c58ab6fd12536);
}

function private function_2204f93de864f18d(origin, range, bundle) {
  enemies_in_range = [];
  var_683b5ad3ab170b76 = getaiarrayinradius(origin, range);

  foreach(agent in var_683b5ad3ab170b76) {
    if(!function_4de5a741f5baa1c4(agent, bundle)) {
      continue;
    }

    enemies_in_range[enemies_in_range.size] = agent;
  }

  return enemies_in_range;
}

function private function_4de5a741f5baa1c4(agent, bundle) {
  if(!isalive(agent)) {
    return false;
  }

  if(agent.team == self.team) {
    return false;
  }

  var_d7437a31e5bc7bb3 = agent namespace_56c17948148b183f::function_93ea8042dfa88681();

  if(!var_d7437a31e5bc7bb3 || var_d7437a31e5bc7bb3 > bundle.var_fbbf6ed88018f5d) {
    return false;
  }

  if(agent zombie_utils::function_bf1464d09f4e4b40()) {
    return false;
  }

  return true;
}